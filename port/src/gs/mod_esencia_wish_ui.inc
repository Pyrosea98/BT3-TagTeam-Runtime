// The game publishes one frame of read-only presentation state for the wish screen.
static std::atomic<unsigned> sEsenciaWishFrame{0};
struct EsenciaWishRow {
    int kind, id, owned;
    Uint16 name[64];
};
struct EsenciaWishList {
    EsenciaWishRow rows[4];
    int cursor;
};
static std::mutex sEsenciaWishMutex;
static EsenciaWishList sEsenciaWishList;

extern "C" void Port_EsenciaWishRows(const EsenciaWishRow *rows, int cursor) {
    std::lock_guard<std::mutex> lock(sEsenciaWishMutex);
    for (int i = 0; i < 4; ++i) sEsenciaWishList.rows[i] = rows[i];
    sEsenciaWishList.cursor = cursor;
}

extern "C" void Port_EsenciaWishFrame(int phase, int granted, int total, int fade) {
    const unsigned frame = unsigned(phase) | (unsigned(granted) << 4) |
        (unsigned(total) << 6) | (unsigned(fade) << 8);
    sEsenciaWishFrame.store(frame, std::memory_order_release);
}

#include "vista.inc"
static void esencia_wish_draw(unsigned frame) {
    WishView view;{std::lock_guard<std::mutex> lock(sEsenciaWishMutex);view=wishView;}
    if(view.dragon>=0){drawWishCatalog(view,(frame>>8)&255);return;}
    const int phase = frame & 15;
    const int remaining = int((frame >> 6) & 3) - int((frame >> 4) & 3);
    const int fade = (frame >> 8)&255;
    if (!phase || fade >= 128 || gUiPresentH <= 0 || gUiPresentW <= 0) return;

    const bool es = Port_Setting("mod_language", 1) == 1;
    const char *heading = es ? "Invocar al dragón" : "Summon the Dragon";
    const char *status = nullptr;
    char count[48];
    switch (phase) {
    case 2:
        snprintf(count, sizeof(count), es ? (remaining == 1 ? "%d deseo restante" : "%d deseos restantes") :
            (remaining == 1 ? "%d wish remaining" : "%d wishes remaining"), remaining);
        status = count;
        break;
    case 3: status = es ? "Confirmar deseo" : "Confirm wish"; break;
    case 4: status = es ? "Recompensa obtenida" : "Reward granted"; break;
    case 5: status = es ? "Detalles del objeto" : "Item details"; break;
    }

    ImFont *title = sModTitleFont ? sModTitleFont : ImGui::GetFont();
    ImFont *body = sModBodyFont ? sModBodyFont : ImGui::GetFont();
    ImDrawList *dl = ImGui::GetForegroundDrawList();
    const float k = gUiPresentH / 720.f;
    const float safeW = SDL_min(gUiPresentW, gUiPresentH * (16.f / 9.f));
    const float x = gUiPresentX + (gUiPresentW - safeW) * .5f + 24*k;
    const float y = gUiPresentY + 23*k;
    const float fs = 25*k;
    const float w = title->CalcTextSizeA(fs, safeW, 0, heading).x + 28*k;
    const float opacity = (128 - fade) / 128.f;
    const auto alpha = [opacity](int a) { return int(a * opacity); };
    const ImU32 gold = IM_COL32(244, 194, 112, alpha(255));
    const float bar = y+(status ? 57 : 36)*k;
    dl->AddRectFilled(ImVec2(x, y), ImVec2(x+w, bar), IM_COL32(15, 12, 21, alpha(222)), 3*k);
    dl->AddText(title, fs, ImVec2(x+14*k, y+4*k), gold, heading);
    if (status) {
        dl->AddText(body, 16*k, ImVec2(x+14*k, y+32*k),
            IM_COL32(249, 237, 223, alpha(255)), status);
    }
    dl->AddLine(ImVec2(x, bar), ImVec2(x+w, bar), gold, 1.5f*k);
    if (Port_Setting("mod_title_motion", 1)) {
        const float phaseTime = float(SDL_GetTicks() % 2600) / 2600.f;
        const float light = x + (w-24*k)*phaseTime;
        dl->AddLine(ImVec2(light, bar), ImVec2(light+24*k, bar),
            IM_COL32(255, 235, 180, alpha(230)), 2.5f*k);
    }
    if (phase == 2) {
        EsenciaWishList list;
        {
            std::lock_guard<std::mutex> lock(sEsenciaWishMutex);
            list = sEsenciaWishList;
        }
        const char *kindNames[][4] = {
            {"Z Item", "Stage", "Character", "Zeni"},
            {"Objeto Z", "Escenario", "Personaje", "Zeni"},
        };
        const float left = gUiPresentX + (gUiPresentW+safeW)*.5f - 334*k;
        const float top = gUiPresentY + (gUiPresentW/gUiPresentH < 1.5f ? 250 : 190)*k;
        for (int i = 0; i < 4; ++i) {
            const EsenciaWishRow &row = list.rows[i];
            const float rowY = top + i*53*k;
            const ImVec2 a(left, rowY), b(left+310*k, rowY+48*k);
            const bool selected = i == list.cursor;
            const ImU32 ink = row.owned ? IM_COL32(194, 179, 187, alpha(255)) : IM_COL32(255, 244, 230, alpha(255));
            dl->AddRectFilled(a, b, selected ? IM_COL32(64, 34, 66, alpha(248)) :
                IM_COL32(20, 14, 28, alpha(230)), 4*k);
            dl->AddRect(a, b, selected ? gold : IM_COL32(106, 85, 113, alpha(200)), 4*k, 0, k);
            if (selected) dl->AddRectFilled(ImVec2(a.x+1*k,a.y+4*k), ImVec2(a.x+4*k,b.y-4*k), gold, 2*k);

            char name[256];
            ImWchar wide[64];
            for (int j = 0; j < 64; ++j) wide[j] = row.name[j];
            ImTextStrToUtf8(name, sizeof(name), wide, wide+64);
            const char *label = name;
            if (row.kind == 3) snprintf(name, sizeof(name), "%d Zeni", row.id);
            if (es && strcmp(name, "Penguin Village") == 0) label = "Villa Pingüino";
            if (es && strcmp(name, "King's Castle") == 0) label = "Castillo del Rey";
            const char *kind = kindNames[es][SDL_clamp(row.kind, 0, 3)];
            dl->AddText(body, 13*k, ImVec2(a.x+13*k,a.y+4*k), gold, kind);
            if (row.owned) {
                const char *owned = es ? "Obtenido" : "Owned";
                const float size = body->CalcTextSizeA(13*k, 300*k, 0, owned).x;
                dl->AddText(body, 13*k, ImVec2(b.x-12*k-size,a.y+4*k), ink, owned);
            }
            const float labelWidth = body->CalcTextSizeA(19*k, 99999.f, 0, label).x;
            const float labelSize = labelWidth > 284*k ? (19*k)*(284*k/labelWidth) : 19*k;
            dl->AddText(body, labelSize, ImVec2(a.x+13*k,a.y+21*k), ink, label);
        }
    }
    const unsigned cue=frame>>16;
    if (cue>0 && cue<12) {
        static const char *captions[][2]={
#include "subtitulos.inc"
        };
        const char *text=captions[cue][es];
        const float size=20*k, pad=14*k;
        const float w=SDL_min(safeW-48*k, body->CalcTextSizeA(size,99999,0,text).x+2*pad);
        const float h=body->CalcTextSizeA(size,99999,w-2*pad+1,text).y+2*pad;
        const float l=gUiPresentX+(gUiPresentW-w)*.5f, b=gUiPresentY+gUiPresentH-24*k;
        dl->AddRectFilled(ImVec2(l,b-h),ImVec2(l+w,b),IM_COL32(15,12,21,alpha(238)),4*k);
        dl->AddLine(ImVec2(l,b-h),ImVec2(l+w,b-h),gold,k);
        dl->AddText(body,size,ImVec2(l+pad,b-h+pad),IM_COL32(249,237,223,alpha(255)),text,nullptr,w-2*pad+1);
    }
    if (fade || phase == 1) return;
    const ModPadHint select[] = {{MP_DPAD, es ? "Elegir" : "Select"}, {MP_CROSS, es ? "Abrir" : "Open"}};
    const ModPadHint confirm[] = {{MP_CROSS, es ? "Aceptar" : "Accept"}, {MP_TRIANGLE, es ? "Volver" : "Back"}};
    const ModPadHint back[] = {{MP_TRIANGLE, es ? "Volver" : "Back"}};
    const ModPadHint next[] = {{MP_CROSS, es ? "Continuar" : "Continue"}};
    const ModPadHint *hints = phase == 2 ? select : phase == 3 ? confirm : phase == 4 ? next : back;
    const int hintCount = phase == 2 || phase == 3 ? 2 : 1;
    mod_pad_hints(dl, ImVec2(x+6*k,y+64*k), safeW-48*k, k, hints, hintCount, 15);
}
