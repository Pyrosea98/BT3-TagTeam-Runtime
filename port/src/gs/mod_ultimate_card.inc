static constexpr ImU32 ubInk = IM_COL32(16, 22, 37, 230);
static constexpr ImU32 ubWhite = IM_COL32(245, 242, 234, 255);
static constexpr ImU32 ubGold = IM_COL32(255, 213, 131, 255);
static constexpr ImU32 ubMuted = IM_COL32(186, 198, 220, 255);

static void ub_text(ImDrawList *d, ImFont *f, float fs, ImVec2 p, float limit, ImU32 color, const char *text) {
    float w = f->CalcTextSizeA(fs, FLT_MAX, 0, text).x;
    if (w > limit && limit > 0) fs *= limit / w;
    d->AddText(f, fs, p, color, text);
}

static const char *ub_rank(int rank) {
    static const char *const ranks[] = {"—", "C", "B", "A", "Z"};
    return ranks[ImClamp(rank, 0, 4)];
}

static void ub_portrait(ImDrawList *d, int id, int costume, ImVec2 a, ImVec2 b) {
    static auto *atlas = esencia_title_tex("m100-rivales");
    const int count = IM_ARRAYSIZE(ultimateTeam), columns = 16, rows = (count + columns - 1) / columns;
    int index = 0;
    while (index < count && (ultimateTeam[index][0] != id || ultimateTeam[index][1] != costume)) ++index;
    ImVec2 lo(0, 0), hi(1, 1);
    auto *texture = index < count ? atlas : nullptr;
    if (texture) {
        lo = ImVec2((index % columns + .005f) / columns, (index / columns + .005f) / rows);
        hi = ImVec2((index % columns + .995f) / columns, (index / columns + .995f) / rows);
    } else {
        texture = ms_art(Port_Beta8CostumeIdentity(id, costume));
        if (!texture) texture = mh_portrait(id, costume);
    }
    if (texture) d->AddImage(ImTextureRef((ImTextureID)(intptr_t)texture), a, b, lo, hi);
}

static void ub_name(int id, char *out, size_t size) {
    snprintf(out, size, "%s", Port_CharaName(id));
    if (char *suffix = strchr(out, '[')) *suffix = 0;
}

static void ultimate_match_card(ImDrawList *d, ImFont *font, ImVec2 a, float w, float h, float k,
                                int id, int costume, ImU32 edge, bool selectorPortrait) {
    const ImVec2 b(a.x+w,a.y+h);
    const float cx = a.x+w*.5f;
    d->AddRectFilled(a,b,IM_COL32(23,30,47,238),10*k);
    d->AddRect(a,b,edge,10*k,0,2*k);
    float aspect = 1.f;
    auto *portrait = selectorPortrait ? ms_art(Port_Beta8CostumeIdentity(id,costume)) : nullptr;
    if (!portrait) portrait = rb_portrait(id,costume,&aspect);
    const float pictureHeight = h-51*k;
    if (portrait) {
        const float ih = ImMin(pictureHeight,(w-16*k)/ImMax(.1f,aspect));
        const float iw = ih*aspect;
        const float top = a.y+8*k+(pictureHeight-ih)*.5f;
        d->AddImage(ImTextureRef((ImTextureID)(intptr_t)portrait),ImVec2(cx-iw*.5f,top),ImVec2(cx+iw*.5f,top+ih));
    } else {
        const float side = ImMin(w-16*k,pictureHeight);
        const float top = a.y+8*k+(pictureHeight-side)*.5f;
        ub_portrait(d,id,costume,ImVec2(cx-side*.5f,top),ImVec2(cx+side*.5f,top+side));
    }
    char name[120];
    ub_name(id,name,sizeof name);
    ub_text(d,font,21*k,ImVec2(a.x+9*k,b.y-33*k),w-18*k,edge,name);
}

static float ub_foes_height(int count, float k) {
    return count ? (24 + (count > 4 ? 120 : 56))*k : 0.f;
}

static void ub_foes(ImDrawList *d, ImFont *font, float x, float y, float width, float k, int count,
                    const int *ids, const int *costumes, bool es, bool heading = true) {
    if (!count) return;
    const int cols = ImMin(4,count);
    const float gap = 8*k, rowHeight = 56*k;
    const float w = ImMin(210*k,(width-(cols-1)*gap)/cols);
    if (heading) {
        ub_text(d,font,17*k,ImVec2(x,y),width,ubGold,es ? "Rivales" : "Opponents");
        y += 24*k;
    }
    for (int i=0;i<count;++i) {
        const float tx = x+(i%cols)*(w+gap), ty = y+(i/cols)*(rowHeight+gap);
        d->AddRectFilled(ImVec2(tx,ty),ImVec2(tx+w,ty+rowHeight),IM_COL32(48,55,75,240),5*k);
        const float side = ImMin(42*k,w*.37f);
        const ImVec2 a(tx+6*k,ty+(rowHeight-side)*.5f), b(a.x+side,a.y+side);
        ub_portrait(d,ids[i],costumes[i],a,b);
        char name[96];
        ub_name(ids[i],name,sizeof name);
        ub_text(d,font,16*k,ImVec2(tx+side+12*k,ty+19*k),w-side-17*k,ubWhite,name);
    }
}

static void ub_impact(ImDrawList *d, ImFont *f, ImVec2 anchor, float width, float k, const char *label, bool won, float elapsed, bool motion) {
    const float progress = motion ? ImClamp(elapsed * 1.8f, 0.f, 1.f) : 1.f;
    const float decay = 1.f - progress;
    const float fs = (69.f + 26.f * decay * decay) * k;
    const float w = f->CalcTextSizeA(fs, FLT_MAX, 0, label).x;
    const ImVec2 left(anchor.x - w * .5f, anchor.y - fs * .5f + 17 * k * decay);
    const int r = won ? 255 : 107, g = won ? 164 : 168, b = won ? 56 : 255;
    const ImU32 hue = IM_COL32(r, g, b, 255);
    d->PushClipRect(ImVec2(anchor.x - width * .5f, anchor.y - 81 * k),
                    ImVec2(anchor.x + width * .5f, anchor.y + 89 * k), true);
    esencia_glow(d, anchor, 124 * k, r, g, b, (int)(12 + 28 * decay));
    for (int i = 0; i < 17; ++i) {
        const float f = (i + 1) * .381966f;
        const float x = anchor.x + cosf(f * 24) * (w * .33f + width * .32f * progress);
        const float y = anchor.y + sinf(f * 29) * (27 + (i % 5) * 8 * progress) * k;
        d->AddLine(ImVec2(x, y), ImVec2(x - (x - anchor.x) * (motion ? decay * .22f + .035f : .04f), y + (won ? -5 : 5) * k),
                   IM_COL32(r, g, b, (int)(45 + 145 * decay)), (1 + i % 2) * k);
    }
    const float rule = ImMin(width * .42f, (w * .5f + 54 * k) * (.35f + .65f * progress));
    const float ry = anchor.y + 49 * k;
    d->AddRectFilledMultiColor(ImVec2(anchor.x - rule, ry), ImVec2(anchor.x, ry + 2 * k),
                               hue & 0xffffffu, hue, hue, hue & 0xffffffu);
    d->AddRectFilledMultiColor(ImVec2(anchor.x, ry), ImVec2(anchor.x + rule, ry + 2 * k),
                               hue, hue & 0xffffffu, hue & 0xffffffu, hue);
    for (int offset = 4; offset > 0; --offset)
        d->AddText(f, fs, ImVec2(left.x + offset * k, left.y + offset * k), IM_COL32(10, 13, 24, 245), label);
    const int first = d->VtxBuffer.Size;
    d->AddText(f, fs, left, IM_COL32_WHITE, label);
    ImGui::ShadeVertsLinearColorGradientKeepAlpha(d, first, d->VtxBuffer.Size,
        ImVec2(left.x, left.y + fs * .15f), ImVec2(left.x, left.y + fs * .89f),
        won ? IM_COL32(255, 255, 222, 255) : IM_COL32(229, 251, 255, 255), hue);
    if (motion && elapsed < 1.08f) {
        const float sweep = left.x - 44 * k + (w + 88 * k) * ImClamp((elapsed - .22f) / .81f, 0.f, 1.f);
        d->PushClipRect(ImVec2(sweep - 19 * k, left.y), ImVec2(sweep + 19 * k, left.y + fs), true);
        d->AddText(f, fs, left, IM_COL32(255, 255, 250, 231), label);
        d->PopClipRect();
    }
    d->PopClipRect();
}

static void ub_result_card(ImDrawList *d, ImFont *font, ImVec2 a, ImVec2 b, float k,
                           const UltimateResultView &v, int peakScore, bool es, bool motion, float elapsed, float recordElapsed) {
    const float x = a.x + 20 * k, width = b.x - a.x - 40 * k;
    const float y = a.y + 12 * k;
    char scratch[96];
    if (v.outcome == 2) return;
    if (v.phase == ULTIMATE_INTRO) {
        ub_impact(d, font, ImVec2(x + width * .5f, y + 160 * k), width, k,
                  v.outcome == 0 ? (es ? "Victoria" : "Victory") : (es ? "Derrota" : "Defeat"),
                  v.outcome == 0, elapsed, motion);
        ub_foes(d, font, x, y + 320 * k, width, k, v.foeCount, v.foes, v.costumes, es);
        return;
    }
    const bool score = v.phase == ULTIMATE_COUNT || v.phase == ULTIMATE_PAGES;
    const float body = score ? (42 + 37 * ImMin(4,v.count))*k : 143*k;
    const float rosterHeight = ub_foes_height(v.foeCount,k);
    const float panelEnd = ImMin(b.y, y + (*v.title ? 32*k : 0.f) + 78*k + body + rosterHeight + 39*k);
    d->AddRectFilled(a, ImVec2(b.x,panelEnd), ubInk, 8 * k);
    float headerY = y;
    if (*v.title) {
        ub_text(d, font, 25 * k, ImVec2(x, y), width, ubWhite, v.title);
        headerY += 32 * k;
    }
    const int metricCount = v.place ? 4 : 3;
    const float tile = (width - (metricCount - 1) * 7 * k) / metricCount;
    const char *metric[] = {es ? "Rango" : "Rank", es ? "Tiempo" : "Time", es ? "Puntos" : "Score", es ? "Puesto" : "Place"};
    for (int i = 0; i < metricCount; ++i) {
        const float tx = x + i * (tile + 7 * k);
        d->AddRectFilled(ImVec2(tx, headerY), ImVec2(tx + tile, headerY + 62 * k), IM_COL32(43, 50, 72, 247), 5 * k);
        ub_text(d, font, 14 * k, ImVec2(tx + 9 * k, headerY + 5 * k), tile - 18 * k, ubMuted, metric[i]);
        switch (i) {
        case 0: snprintf(scratch, sizeof scratch, "%s", ub_rank(v.rankVisible ? v.rank : 0)); break;
        case 1: snprintf(scratch, sizeof scratch, "%02d:%02d:%02d", v.time[0], v.time[1], v.time[2]); break;
        case 2: snprintf(scratch, sizeof scratch, "%d", peakScore); break;
        default: snprintf(scratch, sizeof scratch, "#%d", v.place); break;
        }
        ub_text(d, font, 25 * k, ImVec2(tx + 9 * k, headerY + 24 * k), tile - 18 * k, i == 0 ? ubGold : ubWhite, scratch);
    }
    float content = headerY + 78 * k;
    if (v.record && v.rankVisible) {
        const char *record = es ? "Nuevo récord" : "New record";
        const float badgeWidth = ImMin(width * .48f, 220*k);
        const float badgeScale = ImMin(.31f*k, badgeWidth/570.f);
        d->PushClipRect(ImVec2(x+width-badgeWidth,content-8*k), ImVec2(x+width,content+29*k),true);
        ub_impact(d, font, ImVec2(x+width-badgeWidth*.5f,content+9*k), badgeWidth,
                  badgeScale, record, true, recordElapsed, motion);
        d->PopClipRect();
    }
    if (score) {
        snprintf(scratch, sizeof scratch, v.page ? (es ? "Bonificaciones  %d/%d" : "Bonuses  %d/%d")
                                                  : (es ? "Estadísticas del combate" : "Battle stats"), v.page, v.pages);
        ub_text(d, font, 20 * k, ImVec2(x, content), width, ubGold, scratch);
        content += 32 * k;
        const char *names[4] = {es ? "Salud" : "Health", es ? "Combo máximo" : "Max combo",
                                es ? "Daño máximo" : "Max damage", es ? "Rivales derrotados" : "Opponents defeated"};
        for (int i = 0; i < ImMin(v.count, 4); ++i, content += 37 * k) {
            d->AddRectFilled(ImVec2(x, content), ImVec2(x + width, content + 32 * k), IM_COL32(48, 56, 79, 223), 4 * k);
            ub_text(d, font, 17 * k, ImVec2(x + 9 * k, content + 5 * k), width * .55f, ubWhite,
                    v.page ? (*v.bonus[i] ? v.bonus[i] : (es ? "Bonificación" : "Bonus")) : names[i]);
            if (!v.page) {
                snprintf(scratch, sizeof scratch, i == 0 ? "%d%%" : "%d", v.value[i]);
                ub_text(d, font, 17 * k, ImVec2(x + width * .63f, content + 5 * k), width * .14f, ubWhite, scratch);
            }
            snprintf(scratch, sizeof scratch, "%d", v.points[i]);
            ub_text(d, font, 17 * k, ImVec2(x + width * .82f, content + 5 * k), width * .16f, ubGold, scratch);
        }
    } else if (v.phase == ULTIMATE_PAY) {
        const char *labels[] = {es ? "Puntos restantes" : "Remaining points",
            es ? "Zeni por abonar" : "Zeni pending", es ? "Saldo de Zeni" : "Zeni balance"};
        const int values[] = {v.total, v.convert, v.money};
        for (int i = 0; i < 3; ++i, content += 42 * k) {
            ub_text(d, font, 20 * k, ImVec2(x + 8 * k, content + 8 * k), width * .57f, ubWhite, labels[i]);
            snprintf(scratch, sizeof scratch, "%d", values[i]);
            ub_text(d, font, 22 * k, ImVec2(x + width * .63f, content + 7 * k), width * .34f, ubGold, scratch);
        }
    } else {
        const char *caption = "";
        switch (v.phase) {
        case ULTIMATE_REWARD: caption = es ? "Recompensa obtenida" : "Reward earned"; break;
        case ULTIMATE_COMPLETE: caption = es ? "Misiones completadas" : "Missions completed"; break;
        case ULTIMATE_CONTINUE: caption = es ? "¿Seguir entrenando?" : "Continue training?"; break;
        case ULTIMATE_GAME_OVER: caption = es ? "Fin del entrenamiento" : "Training ended"; break;
        case ULTIMATE_TRAIN: caption = es ? "Resultados del entrenamiento" : "Training results"; break;
        case ULTIMATE_CLEAR: caption = es ? "Simulación completada" : "Simulation cleared"; break;
        default: break;
        }
        ub_text(d, font, 28 * k, ImVec2(x, content + 13 * k), width, ubGold, caption);
        if (*v.reward) ub_text(d, font, 21 * k, ImVec2(x, content + 54 * k), width, ubWhite, v.reward);
        if (v.phase == ULTIMATE_CONTINUE) {
            for (int i = 0; i < 2; ++i) {
                float cx = x + i * 144 * k, cy = content + 55 * k;
                d->AddRectFilled(ImVec2(cx, cy), ImVec2(cx + 133 * k, cy + 42 * k),
                                 v.choice == i ? IM_COL32(127, 82, 43, 255) : IM_COL32(43, 50, 72, 255), 5 * k);
                ub_text(d, font, 20 * k, ImVec2(cx + 13 * k, cy + 7 * k), 108 * k, ubWhite, i ? "No" : (es ? "Sí" : "Yes"));
            }
        }
    }
    ub_foes(d, font, x, panelEnd - rosterHeight - 35*k, width, k, v.foeCount, v.foes, v.costumes, es);
    const float hintY = panelEnd - 24 * k;
    if (v.phase == ULTIMATE_PAGES || v.phase == ULTIMATE_CONTINUE) {
        mod_pad_glyph(d, MP_UD, ImVec2(x + 8 * k, hintY + 6 * k), k);
        ub_text(d, font, 15 * k, ImVec2(x + 24 * k, hintY), 122 * k, ubMuted,
                v.phase == ULTIMATE_PAGES ? (es ? "Páginas" : "Pages") : (es ? "Elegir" : "Choose"));
    }
    if (v.phase != ULTIMATE_LEAVE) {
        mod_pad_glyph(d, MP_CROSS, ImVec2(x + 132 * k, hintY + 6 * k), k);
        ub_text(d, font, 15 * k, ImVec2(x + 148 * k, hintY), 190 * k, ubWhite,
                v.phase == ULTIMATE_COUNT ? (es ? "Acelerar recuento" : "Speed up tally") : (es ? "Confirmar" : "Confirm"));
    }
}
