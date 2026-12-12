static std::atomic<int> sPrivateLoadState{0};
extern "C" void PrivateLoad_State(int state){
    int previous=sPrivateLoadState.exchange(state);
    if(previous!=state && getenv("BT3_SND_VERBOSE"))fprintf(stderr,"esencia: blocking load %d -> %d\n",previous,state);
}
static const char *arcade_load_label(bool es){return sPrivateLoadState.load()==2?(es?"Combate listo":"Battle ready"):(es?"Cargando combate":"Loading battle");}
#include "mod_arcade_ki_ui.inc"
#include "mod_arcade_fusion_ui.inc"
#include "mod_arcade_challenges_ui.inc"
#include "mod_arcade_shooter_ui.inc"
/* Invoked by the game thread. The renderer reads only the published scene. */
static std::atomic<unsigned> sArcadeView{0};
static constexpr unsigned kArcadeStart = 0x0008; // Pad.pressed, PAD_START
static constexpr unsigned kArcadeCross = 0x4000; // Pad.pressed, PAD_CROSS
static int sArcadePick, sArcadeSession, sArcadeNext;
static unsigned sArcadeLoadingDanceStreak;
static float sArcadeKi, sArcadeMaxHeld, sArcadePeak, sArcadeBestHeld;
static unsigned sArcadeForm, sArcadeTapCount, sArcadeRun;
static bool sArcadeMuted;
extern "C" void Port_ArcadeBgmMute(int on);
extern "C" void Port_SettingsWrite(void);

static void arcade_reset_ki() {
    sArcadeKi = sArcadeMaxHeld = sArcadePeak = sArcadeBestHeld = 0.f;
    sArcadeForm = sArcadeTapCount = 0;
    sArcadeRun = (sArcadeRun + 1) & 511;
}
static Uint64 sArcadeTick, sArcadeTap;

extern "C" void PrivatePad_Release(void);

extern "C" void PrivateLoad_Begin(void) {
    sArcadePick = sArcadeNext;
    sArcadeNext = (sArcadeNext + 1) % 6;
    arcade_reset_ki();
    sArcadeTick = sArcadeTap = SDL_GetTicks();
    if (sArcadePick == 1) {
        sDanceStreak = sDanceBest = sArcadeSession ? 0 : sArcadeLoadingDanceStreak;
        arcade_dance_round(sArcadeTick);
    } else if (sArcadePick == 2) {
        arcade_shooter_begin(false);
    } else if (sArcadePick >= 3) {
        arcade_challenge_begin(sArcadePick,sArcadeTick);
    }
}

static void arcade_ki_tick(Uint64 now,float dt,unsigned pressed) {
    if (pressed & kArcadeCross) {
        sArcadeKi += sArcadeForm == 4 ? 2.5f : 3.3f;
        sArcadeTap = now;
        ++sArcadeTapCount;
    }
    if (sArcadeForm == 4) sArcadeKi -= 13.f * dt;
    else if (now - sArcadeTap > 180) sArcadeKi -= 21.f * dt;
    sArcadeKi = ImClamp(sArcadeKi, 0.f, 100.f);
    sArcadeForm = (sArcadeKi >= 19.f) + (sArcadeKi >= 38.f) +
                  (sArcadeKi >= 57.f) + (sArcadeKi >= 76.f);
    sArcadeMaxHeld = sArcadeKi >= 97.f ? sArcadeMaxHeld + dt : 0.f;
    sArcadePeak = ImMax(sArcadePeak, sArcadeKi);
    sArcadeBestHeld = ImMax(sArcadeBestHeld, sArcadeMaxHeld);
    if (sArcadeSession != 2 && sArcadeKi >= 99.99f)
        Port_AchievementSubmitId(MA_MINIGAME_FIRST);
    if (sArcadeSession == 1 && sArcadeMaxHeld >= 3.f)
        Port_AchievementSubmitId(MA_MINIGAME_FIRST + 3);
}

#include "mod_arcade_qa.inc"

extern "C" void PrivateLoad_Tick(unsigned held, unsigned pressed) {
    const Uint64 now = SDL_GetTicks();
    if (sArcadeSession == 1) arcade_qa_live(sArcadePick,now,held,pressed);
    const float dt = ImMin(.05f, (now - sArcadeTick) * .001f);
    if (sArcadePick == 0) arcade_ki_tick(now,dt,pressed);
    if (!sArcadeMuted && sArcadeMusicReady.load(std::memory_order_acquire)) {
        Port_ArcadeBgmMute(1);
        sArcadeMuted = true;
    }
    sArcadeTick = now;
    const unsigned context = sArcadeSession ? (unsigned)sArcadeSession : 3u;
    const unsigned view = context | ((unsigned)sArcadePick << 2) | ((unsigned)sArcadeKi << 5) |
                           (sArcadeForm << 12) | ((sArcadeTapCount & 255) << 15) | (sArcadeRun << 23);
    unsigned scene = context | ((unsigned)sArcadePick << 2);
    if (sArcadePick == 0) scene = view;
    else if (sArcadePick == 1) scene |= arcade_dance_tick(now,pressed,sArcadeSession);
    else if (sArcadePick == 2) arcade_shooter_tick(sArcadeSession,now,dt,held,pressed);
    else scene |= arcade_challenge_tick(sArcadePick,sArcadeSession,now,dt,held,pressed);
    sArcadeView.store(scene, std::memory_order_release);
}

extern "C" void PrivateLoad_End(void) {
    const auto previous = sArcadeView.exchange(0, std::memory_order_acq_rel);
    if (previous && sArcadePick == 0 && sArcadeSession != 2) {
        const char *key = sArcadeSession == 1 ? "arcade_ki_free_peak" : "arcade_ki_load_peak";
        if ((int)sArcadePeak > Port_Setting(key, 0)) Port_SettingSave(key, (int)sArcadePeak);
        if (sArcadeSession == 1) {
            const int tenths = (int)(10.f * sArcadeBestHeld);
            if (tenths > Port_Setting("arcade_ki_free_max_tenths", 0))
                Port_SettingSave("arcade_ki_free_max_tenths", tenths);
        }
    }
    if (previous && sArcadePick == 1 && sArcadeSession != 2) {
        if (!sArcadeSession) sArcadeLoadingDanceStreak = sDanceStreak;
        const char *key = sArcadeSession == 1 ? "arcade_fusion_free_best" : "arcade_fusion_load_best";
        if ((int)sDanceBest > Port_Setting(key,0)) Port_SettingSave(key,(int)sDanceBest);
    }
    if (previous && sArcadePick >= 2 && sArcadeSession != 2) {
        const char *const modes[] = {"shooter","bubbles","tien","trunks"};
        char key[64];
        snprintf(key,sizeof(key),"arcade_%s_%s_best",modes[sArcadePick-2],sArcadeSession==1?"free":"load");
        const int best=sArcadePick==2?sShooterBest:sChallenge.best;
        if (best>Port_Setting(key,0)) Port_SettingSave(key,best);
    }
    if (previous && sArcadeSession != 2) Port_SettingsWrite();
    if (sArcadeMuted) {
        Port_ArcadeBgmMute(0);
        sArcadeMuted = false;
    }
}

extern "C" void PrivateSession_Start(int pick, int idle) {
    if (pick >= 6) return;
    arcade_run_advanced_qa();
    sArcadeSession = idle ? 2 : 1;
    sArcadePick = pick < 0 ? sArcadeNext : pick;
    if (pick < 0) sArcadeNext = (sArcadeNext + 1) % 6;
    arcade_reset_ki();
    sArcadeTick = sArcadeTap = SDL_GetTicks();
    if (sArcadePick == 1) {
        sDanceStreak = sDanceBest = sArcadeSession ? 0 : sArcadeLoadingDanceStreak;
        arcade_dance_round(sArcadeTick);
    } else if (sArcadePick == 2) {
        arcade_shooter_begin(false);
    } else if (sArcadePick >= 3) {
        arcade_challenge_begin(sArcadePick,sArcadeTick);
    }
    PrivatePad_Release();
    PrivateLoad_Tick(0, 0);
}

extern "C" int PrivateSession_Tick(unsigned held, unsigned pressed) {
    if (!sArcadeSession) return 0;
    if (pressed & kArcadeStart) {
        PrivateLoad_End();
        sArcadeSession = 0;
        PrivatePad_Release();
    } else {
        PrivateLoad_Tick(held, pressed);
    }
    return 1;
}

static void native_arcade_draw(unsigned view) {
    static const char *const titles[2][6] = {
        {"Ki Charge", "Fusion Dance", "Metal Cooler", "Catch Bubbles", "Tien's Copies", "Trunks' Cut"},
        {"Carga de Ki", "Danza de fusión", "Metal Cooler", "Atrapa a Bubbles", "Las copias de Tenshinhan", "El corte de Trunks"}
    };
    const bool es = Port_Setting("mod_language", 1) == 1;
    const int pick = (view >> 2) & 7;
    const bool loading = (view & 3) == 3;
    const ImVec2 size = ImGui::GetIO().DisplaySize;
    if (size.x <= 0 || size.y <= 0 || pick >= 6) return;
    if ((pick == 0 && arcade_ki_draw(view, es, loading, size)) ||
        (pick == 1 && arcade_dance_draw(view, es, loading, size)) ||
        (pick == 2 && arcade_shooter_draw(view,es,loading,size)) ||
        (pick >= 3 && arcade_challenge_draw(pick,view,es,loading,size))) {
        esencia_weather_stop();
        return;
    }
    ImDrawList *dl = ImGui::GetBackgroundDrawList();
    if (!esencia_menu_backdrop(dl, size)) {
        dl->AddRectFilledMultiColor(ImVec2(0, 0), size, IM_COL32(26, 15, 44, 255),
            IM_COL32(26, 15, 44, 255), IM_COL32(9, 8, 17, 255), IM_COL32(9, 8, 17, 255));
    }

    const float k = ImMin(size.x / 640.f, size.y / 360.f);
    const float x = (size.x - 440.f*k) * .5f;
    const float y = (size.y - 126.f*k) * .5f;
    esencia_menu_card(dl, x, y, 440.f*k, 126.f*k, k, false);
    dl->AddText(ImGui::GetFont(), 26.f*k, ImVec2(x + 22.f*k, y + 16.f*k),
        IM_COL32(255, 226, 147, 255), titles[es][pick]);
    const char *status = loading ? arcade_load_label(es) :
        (es ? "START para volver" : "START to return");
    dl->AddText(ImGui::GetFont(), 15.f*k, ImVec2(x + 22.f*k, y + 94.f*k),
        IM_COL32(237, 225, 245, 255), status);
}
