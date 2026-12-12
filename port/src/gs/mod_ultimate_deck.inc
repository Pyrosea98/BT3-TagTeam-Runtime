#include "ultimate_deck.h"
#include "mod_ultimate_card.inc"

static std::atomic<unsigned> sUltimateDeck{};
static std::mutex sUltimateDeckListLock;
static UltimateDeckList sUltimateDeckList{};
static UltimateResultView sUltimateResult{};

extern "C" void Port_UltimateResult(const UltimateResultView *result) {
    std::lock_guard<std::mutex> lock(sUltimateDeckListLock);
    sUltimateResult = result ? *result : UltimateResultView{};
}

extern "C" void Port_UltimateDeckList(const UltimateDeckList *list) {
    std::lock_guard<std::mutex> lock(sUltimateDeckListLock);
    sUltimateDeckList = list ? *list : UltimateDeckList{};
}


extern "C" void Port_UltimateDeckPublish(UltimateDeckScreen screen, int fade) {
    sUltimateDeck.store((unsigned)screen | ((unsigned)ImClamp(fade, 0, 128) << 8),
                        std::memory_order_release);
}

extern "C" void Ui_UltimateDeckPresent(int sw, int sh, float aspect, int *x, int *y, int *w, int *h) {
    if (!(sUltimateDeck.load(std::memory_order_acquire) & 255u) || sw < 16 || sh < 16)
        return;
    // Limit the menu column so the laboratory guide has space at every aspect.
    aspect = ImMin(aspect, 16.f / 9.f);
    const int left = ImMax(1, sh / 36);
    const int widthLimit = ImMax(1, sw * 76 / 100 - left);
    *h = ImMax(1, ImMin(sh * 78 / 100, (int)(widthLimit / aspect)));
    *w = ImMax(1, (int)(*h * aspect));
    *x = left + (widthLimit - *w) / 2;
    *y = (sh - *h) / 2 + sh / 36;
}

static void ultimate_deck_list(ImDrawList *d, const UltimateDeckList &list, bool rankings,
                               bool es, ImFont *font, ImVec2 a, ImVec2 b, float k) {
    const ImU32 white = IM_COL32(251, 248, 238, 255);
    const ImU32 gold = IM_COL32(255, 217, 132, 255);
    const ImU32 muted = IM_COL32(221, 220, 231, 255);
    d->AddRectFilled(a, b, IM_COL32(19, 22, 38, 241), 8 * k);
    const float gap = 7 * k, pad = 16 * k, hintHeight = 44 * k;
    const float height = (b.y - a.y - 2 * pad - hintHeight - 4 * gap) / ULTIMATE_DECK_ROWS;
    static const char *const courses[] = {
        "Ginyu Force", "Android 103", "Kakarot Road", "Saiyan Blood", "Ultimate Dragon"
    };
    auto text = [&](const char *value, float x, float y, float fs, float limit, ImU32 color) {
        float width = font->CalcTextSizeA(fs, FLT_MAX, 0, value).x;
        if (width > limit) fs *= limit / width;
        d->AddText(font, fs, ImVec2(x, y), color, value);
    };
    for (int i = 0; i < ULTIMATE_DECK_ROWS; ++i) {
        const bool selected = i == list.selection;
        const float x = a.x + pad, y = a.y + pad + i * (height + gap);
        const float width = b.x - a.x - 2 * pad;
        d->AddRectFilled(ImVec2(x, y), ImVec2(x + width, y + height),
                         selected ? IM_COL32(127, 82, 43, 255) : IM_COL32(43, 47, 65, 249), 6 * k);
        char info[64];
        const char *name = courses[i];
        float labelX = x + 14 * k;
        if (rankings) {
            snprintf(info, sizeof info, "%d", list.detail[i]);
            text(info, labelX, y + (height - 26 * k) * .5f, 25 * k, 58 * k, gold);
            const float side = ImMin(height - 12 * k, 45 * k);
            ub_portrait(d, list.item[i], list.foeCostumes[i],
                        ImVec2(x + 60 * k, y + (height - side) * .5f),
                        ImVec2(x + 60 * k + side, y + (height + side) * .5f));
            labelX += 119 * k;
            static thread_local char fighterName[96];
            ub_name(list.item[i], fighterName, sizeof fighterName);
            name = fighterName;
            snprintf(info, sizeof info, "%s",
                     list.detail[i] == list.playerPlace ? (es ? "Tu puesto" : "Your place") : "");
        } else if (list.item[i]) {
            snprintf(info, sizeof info, es ? "%d puntos" : "%d pts", list.detail[i]);
        } else {
            snprintf(info, sizeof info, "%s", es ? "Sin marca" : "No record");
        }
        text(name, labelX, y + (height - 27 * k) * .5f, 26 * k, width - (labelX - x) - 140 * k, white);
        const float infoWidth = font->CalcTextSizeA(18 * k, FLT_MAX, 0, info).x;
        text(info, x + width - 14 * k - infoWidth, y + (height - 18 * k) * .5f, 18 * k, 115 * k, muted);
    }
    const ModPadHint hints[] = {
        {MP_UD, es ? "Seleccionar" : "Select"},
        {MP_CROSS, rankings ? (es ? "Desafiar" : "Challenge") : (es ? "Ver circuito" : "Course details")},
        {MP_TRIANGLE, es ? "Volver" : "Back"}
    };
    float x = a.x + pad + 7 * k;
    const float y = b.y - hintHeight;
    for (const auto &hint : hints) {
        mod_pad_glyph(d, hint.button, ImVec2(x + 8 * k, y + 9 * k), k);
        x += 24 * k;
        text(hint.label, x, y, 18 * k, 165 * k, white);
        x += font->CalcTextSizeA(18 * k, FLT_MAX, 0, hint.label).x + 18 * k;
    }
}

static void ultimate_rank_match(ImDrawList *d, ImFont *font, const UltimateDeckList &list,
                                float x, float y, float width, float height, float k, float elapsed, bool motion) {
    if (list.foeCount != 2) return;
    const float cx = x+width*.5f, cy = y+height*.5f;
    const float w = ImMin(width*.40f,270*k);
    const float gap = 51*k;
    const float entry = ImClamp(elapsed/.34f,0.f,1.f);
    const float slide = motion ? powf(1.f-entry,2.6f)*width*.27f : 0.f;
    const float strike = elapsed-.31f;
    const float recoil = motion && strike>=0 ? sinf(strike*22.f)*expf(-strike*9.f)*20*k : 0.f;
    const float offset = slide+recoil;
    d->PushClipRect(ImVec2(x,y),ImVec2(x+width,y+height),true);
    ultimate_match_card(d,font,ImVec2(cx-gap-w-offset,y),w,height,k,list.foes[0],list.foeCostumes[0],
                        IM_COL32(104,207,255,255));
    ultimate_match_card(d,font,ImVec2(cx+gap+offset,y),w,height,k,list.foes[1],list.foeCostumes[1],
                        IM_COL32(255,155,107,255));
    if (motion && strike>=0 && strike<.43f) {
        const float a = expf(-strike*6.5f);
        esencia_glow(d,ImVec2(cx,cy),105*k,255,174,78,(int)(23*a));
        for (int i=0;i<11;++i) {
            const float angle = i*2.399963f;
            const float dx = cosf(angle), dy = sinf(angle);
            const float near = (12+strike*105)*k, far = (44+i%4*9+strike*158)*k;
            const ImVec2 path[] = {
                ImVec2(cx+dx*near,cy+dy*near),
                ImVec2(cx+dx*far*.61f-dy*11*k,cy+dy*far*.61f+dx*11*k),
                ImVec2(cx+dx*far,cy+dy*far)
            };
            d->AddPolyline(path,3,i%2 ? IM_COL32(164,219,255,(int)(225*a)) :
                                          IM_COL32(255,203,117,(int)(225*a)),0,ImMax(1.f,2*k*a));
        }
    }
    ub_impact(d,font,ImVec2(cx,cy),2*gap,.64f*k,"VS",true,ImMax(0.f,strike),motion && strike>=0);
    d->PopClipRect();
}

static bool ultimate_deck_draw() {
    const unsigned view = sUltimateDeck.load(std::memory_order_acquire);
    const unsigned screen = view & 255u;
    if (!screen || gUiPresentW <= 0 || gUiPresentH <= 0)
        return false;

    const auto &io = ImGui::GetIO();
    const ImVec2 size = io.DisplaySize;
    const float fx = io.DisplayFramebufferScale.x, fy = io.DisplayFramebufferScale.y;
    const ImVec2 a(gUiPresentX / fx, gUiPresentY / fy);
    const ImVec2 b((gUiPresentX + gUiPresentW) / fx, (gUiPresentY + gUiPresentH) / fy);
    const float k = size.y / 720.f;
    const bool es = Port_Setting("mod_language", 1) == 1;
    const bool motion = Port_Setting("mod_title_motion", 1) != 0;
    const double t = motion ? ImGui::GetTime() : 0.0;
    const bool android18 = screen == ULTIMATE_SIM;
    UltimateDeckList list{};
    UltimateResultView result{};
    const bool results = screen >= ULTIMATE_MISSION && screen <= ULTIMATE_DISC_COURSE_RESULT;
    {
        std::lock_guard<std::mutex> lock(sUltimateDeckListLock);
        list = sUltimateDeckList;
        result = sUltimateResult;
    }
    const int frame = motion ? (int)fmod(t * 16.0, 24.0) : 0;
    const float zoom = android18 && motion ? 1.08f + .018f*sinf((float)t*.43f) : 1.08f;
    const float scale = ImMax(size.x / 1983.f, size.y / 793.f) * zoom;
    const float room = size.x - b.x;
    const ImVec2 labMin((size.x - 1983.f * scale) * (android18 ? .92f : .69f),
                        (size.y - 793.f * scale) * .58f);
    const ImVec2 labMax(labMin.x + 1983.f * scale, labMin.y + 793.f * scale);

    static auto *lab = esencia_title_tex("m100-lab");
    static auto *guide17 = esencia_title_tex("m100-101");
    static auto *guide18 = esencia_title_tex("m100-102");
    auto *guide = android18 ? guide18 : guide17;
    auto *d = ImGui::GetBackgroundDrawList();
    auto paintSurround = [&](ImVec2 min, ImVec2 max) {
        if (max.x <= min.x || max.y <= min.y) return;
        d->PushClipRect(min, max, true);
        d->AddRectFilled(min, max, IM_COL32(24, 29, 42, 255));
        if (lab) d->AddImage(ImTextureRef((ImTextureID)(intptr_t)lab), labMin, labMax);
        d->AddRectFilledMultiColor(min, max, IM_COL32(13, 18, 32, 175),
                                  IM_COL32(13, 18, 32, 104), IM_COL32(13, 18, 32, 104),
                                  IM_COL32(13, 18, 32, 175));
        auto lampPoint = [&](float x, float y) { return ImVec2(labMin.x+x*scale,labMin.y+y*scale); };
        if (!android18) ultimate_lab_lights(d,lampPoint,scale,t,motion);
        else {
            const int lamps[][2] = {{815,154},{1179,177},{1603,255},{1388,138},{1654,45}};
            for (int i=0;i<IM_ARRAYSIZE(lamps);++i) {
                const int alpha = 38 + (int)(motion ? 17*sinf((float)t*(3.f+.4f*i)+i) : 0);
                d->AddEllipseFilled(lampPoint(lamps[i][0],lamps[i][1]),ImVec2(23*scale,8*scale),
                                    IM_COL32(255,194,101,alpha));
            }
        }
        d->PopClipRect();
    };
    paintSurround(ImVec2(0, 0), size);
    ImVec2 head(b.x + room * .5f, 190 * k);
    if (guide && room > 20 * k) {
        const float ratio = android18 ? 189.f / 496.f : 177.f / 496.f;
        const float h = ImMin(466 * k, (room - 20 * k) / ratio);
        const float half = h * ratio * .5f, center = b.x + room * .5f;
        const float floor = ImMin(size.y - 32 * k, b.y - 5 * k);
        head = ImVec2(center, floor - h);
        d->AddEllipseFilled(ImVec2(center, floor), ImVec2(half * .84f, 8 * k), IM_COL32(9, 12, 20, 160));
        d->AddImage(ImTextureRef((ImTextureID)(intptr_t)guide),
                    ImVec2(center - half, floor - h), ImVec2(center + half, floor),
                    ImVec2((frame % 6 + .002f) / 6, (frame / 6 + .002f) / 4),
                    ImVec2((frame % 6 + .998f) / 6, (frame / 6 + .998f) / 4));
    }

    static const char *const names[][2] = {
        {"", ""}, {"Mission 100", "Misi\xC3\xB3n 100"}, {"Survival", "Supervivencia"},
        {"Sim Dragon", "Sim Dragon"}, {"Ranking Battle", "Batalla de clasificaci\xC3\xB3n"},
        {"Course Battle", "Combate de circuitos"}, {"Rankings", "Clasificaci\xC3\xB3n"},
        {"Courses", "Circuitos"},
    };
    ImFont *font = Ui_FontBold();
    if (!font) font = ImGui::GetFont();
    static unsigned previousScreen;
    static int previousPhase = -1;
    static double phaseStarted;
    static int peakScore;
    static bool previousRankingMatch;
    static double rankMatchStarted;
    const bool rankingMatch = screen == ULTIMATE_DISC_RANK && !list.active &&
                              list.phase >= 2 && list.phase <= 4;
    if (rankingMatch && !previousRankingMatch) rankMatchStarted = t;
    previousRankingMatch = rankingMatch;

    static bool previousRecord;
    static double recordStarted;
    const int phase = results ? result.phase : list.phase;
    if (previousScreen != screen || (results && phase == ULTIMATE_INTRO && previousPhase != phase)) {
        peakScore = 0;
        previousRecord = false;
    }
    if (previousScreen != screen || previousPhase != phase) {
        previousScreen = screen;
        previousPhase = phase;
        phaseStarted = ImGui::GetTime();
    }
    const bool record = results && result.rankVisible && result.record;
    if (record && !previousRecord) recordStarted = ImGui::GetTime();
    previousRecord = record;
    if (results) {
        peakScore = ImMax(peakScore, result.total);
        ub_result_card(d, font, a, b, k, result, peakScore, es, motion, (float)(t - phaseStarted), (float)(t - recordStarted));
    } else if (list.active) {
        ultimate_deck_list(d, list, screen == ULTIMATE_DISC_RANK, es, font, a, b, k);
    } else {
        const float x = a.x + 23 * k, y = a.y + 28 * k, width = b.x - x - 23 * k;
        d->AddRectFilled(a, b, ubInk, 8 * k);
        if (screen == ULTIMATE_DISC_COURSES) {
            const char *const courses[] = {"Ginyu Force","Android 103","Kakarot Road","Saiyan Blood","Ultimate Dragon"};
            ub_text(d, font, 32 * k, ImVec2(x, y), width, ubGold, courses[ImClamp(list.selection,0,4)]);
            ub_foes(d,font,x,y+72*k,width,k,list.foeCount,list.foes,list.foeCostumes,es);
            char best[128];
            snprintf(best, sizeof best, "%s  %s     %02d:%02d:%02d     %d",
                es ? "Mejor marca" : "Personal best", ub_rank(list.bestRank),
                list.time[0],list.time[1],list.time[2],list.detail[ImClamp(list.selection,0,4)]);
            ub_text(d,font,21*k,ImVec2(x,y+276*k),width,ubWhite,best);
            mod_pad_glyph(d,MP_CROSS,ImVec2(x+8*k,b.y-40*k),k);
            ub_text(d,font,18*k,ImVec2(x+24*k,b.y-49*k),width*.45f,ubWhite,es?"Iniciar combate":"Start battle");
            mod_pad_glyph(d,MP_TRIANGLE,ImVec2(x+203*k,b.y-40*k),k);
            ub_text(d,font,18*k,ImVec2(x+220*k,b.y-49*k),width*.4f,ubWhite,es?"Volver":"Back");
        } else {
            char place[64];
            snprintf(place,sizeof place,es?"Tu puesto  #%d":"Your place  #%d",list.playerPlace);
            const bool returned = list.phase == 5 || list.phase == 6;
            const char *heading = returned
                ? (list.won ? (es ? "Victoria en la clasificación" : "Ranking victory") : (es ? "Derrota" : "Defeat"))
                : list.phase == 1 ? (es ? "¡Un intruso!" : "Intruder!") : (es ? "Cara a cara" : "Head to head");
            if (returned)
                ub_impact(d,font,ImVec2(x+width*.25f,y+18*k),width*.5f,.49f*k,heading,list.won,
                          (float)(t-phaseStarted),motion);
            else
                ub_text(d,font,32*k,ImVec2(x,y),width,ubGold,heading);
            ub_text(d,font,20*k,ImVec2(x,y+62*k),width*.43f,ubWhite,place);
            if (list.rivalPlace) {
                snprintf(place,sizeof place,es?"Puesto desafiado  #%d":"Challenged place  #%d",list.rivalPlace);
                ub_text(d,font,20*k,ImVec2(x+width*.49f,y+62*k),width*.49f,ubWhite,place);
            }
            if (rankingMatch)
                ultimate_rank_match(d,font,list,x,y+99*k,width,ImMin(302*k,b.y-y-165*k),k,
                                    (float)(t-rankMatchStarted),motion);
            else
                ub_foes(d,font,x,y+115*k,width,k,list.foeCount,list.foes,list.foeCostumes,es,false);
            mod_pad_glyph(d,MP_CROSS,ImVec2(x+8*k,b.y-40*k),k);
            ub_text(d,font,18*k,ImVec2(x+24*k,b.y-49*k),width*.7f,ubWhite,es?"Confirmar":"Confirm");
        }
    }
    const int speech = results ? result.speech : list.speech;
    if (speech > 0 && speech <= IM_ARRAYSIZE(ultimateSpeech)) {
        const char *phrase = ultimateSpeech[speech - 1][es];
        ImFont *body = ImGui::GetFont();
        const float fs = 17*k, wrap = ImMin(310*k, size.x*.34f);
        const auto measure = body->CalcTextSizeA(fs, FLT_MAX, wrap, phrase);
        const float bw = measure.x+28*k, bh = measure.y+18*k;
        const float x = ImClamp(head.x-bw*.55f, 12*k, size.x-bw-12*k);
        const float y = ImMax(10*k,head.y-bh-11*k);
        const ImU32 shade = IM_COL32(20,25,38,234);
        d->AddRectFilled(ImVec2(x,y), ImVec2(x+bw,y+bh), shade, 7*k);
        const float tail = ImClamp(head.x,x+12*k,x+bw-12*k);
        d->AddTriangleFilled(ImVec2(tail-6*k,y+bh),ImVec2(tail+6*k,y+bh),ImVec2(tail,y+bh+7*k),shade);
        d->AddText(body,fs,ImVec2(x+14*k,y+9*k),ubWhite,phrase,nullptr,wrap);
    }
    const char *title = names[screen][es];
    const float titleSize = 33 * k;
    const ImVec2 textSize = font->CalcTextSizeA(titleSize, FLT_MAX, 0, title);
    const float titleY = ImMax(2 * k, a.y - textSize.y - 10 * k);
    d->AddLine(ImVec2(a.x, titleY + textSize.y + 4 * k),
               ImVec2(ImMax(a.x + textSize.x, b.x), titleY + textSize.y + 4 * k),
               IM_COL32(224, 169, 99, 178), k);
    d->AddText(font, titleSize, ImVec2(a.x + k, titleY + k), IM_COL32(6, 9, 16, 230), title);
    d->AddText(font, titleSize, ImVec2(a.x, titleY), IM_COL32(255, 224, 165, 255), title);

    const int fade = (int)(((view >> 8) & 255u) * 255 / 128);
    if (fade) d->AddRectFilled(ImVec2(0, 0), size, IM_COL32(0, 0, 0, fade));
    return true;
}
