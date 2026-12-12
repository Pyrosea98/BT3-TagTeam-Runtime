#include "sim_dragon_view.h"
#include "sim_campaign.inc"



extern "C" unsigned Port_GameBigAlloc(int);

extern "C" int Port_SimReadModel(int face,int *size) {

    char name[1024];

    if (face == -1) snprintf(name,sizeof name,"%smundo.unk",SDL_GetBasePath());
    else snprintf(name,sizeof name,"%sinvitados/%d.bin",SDL_GetBasePath(),face);

    size_t n=0;

    void *source=SDL_LoadFile(name,&n);

    if (!source) return 0;

    unsigned addr = n >= 1020 && n < 8388608 ? Port_GameBigAlloc((int)n) : 0;

    if (addr) { memcpy((void *)(uintptr_t)addr,source,n); *size=(int)n; }

    SDL_free(source);

    return (int)addr;

}

extern "C" int Port_SimClock(void) {return (int)SDL_GetTicks();}

extern "C" void Port_SimTiming(int face,int stage,int elapsed) {

    if (SDL_getenv("BT3_SIM_TIMING")) fprintf(stderr,"SIM_VISIT face=%d stage=%d ms=%d\n",face,stage,elapsed);

}

static std::mutex simDragonLock;

static SimDragonView simDragonView{};



extern "C" void Port_SimDragonPublish(const SimDragonView *view) {

    std::lock_guard<std::mutex> lock(simDragonLock);

    simDragonView = view ? *view : SimDragonView{};

}



static SimDragonView sim_dragon_snapshot() {

    std::lock_guard<std::mutex> lock(simDragonLock);

    return simDragonView;

}



#include "sim_lab_style.inc"
static void sim_lab_scene(int speech);
static void sim_dragon_draw(const SimDragonView &view) {

    auto *draw = ImGui::GetForegroundDrawList();

    auto size = ImGui::GetIO().DisplaySize;

    const float scale = size.y / 720.f;

    const float width = size.x / scale;

    const float left = (width - ImMin(width - 56.f, 1300.f)) * .5f;

    const float inner = width - left * 2.f;

    const float actions = inner * .44f;

    const float profileX = left + actions + 20.f;

    const float profileW = inner - actions - 20.f;

    const bool es = Port_Setting("mod_language", 1) == 1;

    const bool training = view.screen == SIM_DRAGON_TRAINING;

    auto tr = [es](const char *spanish, const char *english) { return es ? spanish : english; };

    auto point = [scale](float x, float y) { return ImVec2(x * scale, y * scale); };

    auto rect = [&](float x, float y, float w, float h, ImU32 color, float radius = 0.f) {

        draw->AddRectFilled(point(x, y), point(x + w, y + h), color, radius * scale);

    };

    ImFont *font = Ui_FontBold();

    if (!font) font = ImGui::GetFont();

    auto label = [&](const char *text, float x, float y, float height, float limit, ImU32 color) {

        const float measured = font->CalcTextSizeA(height * scale, FLT_MAX, 0, text).x;

        if (measured > limit * scale) height *= limit * scale / measured;

        draw->AddText(font, height * scale, point(x, y), color, text);

    };

    const ImU32 white = IM_COL32(247, 251, 249, 255);

    const ImU32 muted = IM_COL32(157, 195, 192, 255);

    const ImU32 mint = IM_COL32(250, 202, 111, 255);

    const ImU32 panel = IM_COL32(20, 23, 39, 223);

    const ImU32 line = IM_COL32(44, 91, 86, 255);



    const SimLabStyle lab{draw,font,scale};
#include "sim_campaign_menu.inc"
#include "sim_result_menu.inc"
    static SDL_GPUTexture *atlas = []() {

        char file[1024];

        snprintf(file, sizeof file, "%ssim-dragon-atlas.png", SDL_GetBasePath());

        SDL_PathInfo info{};

        return SDL_GetPathInfo(file,&info) ? bar_texture(file,nullptr,0,nullptr) : nullptr;

    }();

    auto icon = [&](int id, float x, float y, float side) {

        if (atlas) draw->AddImage(ImTextureRef((ImTextureID)(intptr_t)atlas),point(x,y),point(x+side,y+side),

            ImVec2((id%8+.002f)/8,(id/8+.002f)/4),ImVec2((id%8+.998f)/8,(id/8+.998f)/4));

    };

    if (view.screen == SIM_DRAGON_ROUND) {

        char stage[60];

        snprintf(stage,sizeof stage,tr("Combate de la ronda %d","Round %d battle"),view.round);

        rect(left,432,inner,246,panel,10);

        label(stage,left+22,454,34,inner-44,mint);

        label(Port_CharaName(view.fighter),left+22,537,27,inner*.38f,white);

        label("VS",left+inner*.45f,532,30,inner*.1f,mint);

        label(Port_CharaName(view.opponent),left+inner*.56f,537,27,inner*.41f,white);

        ModPadHint enter{MP_CROSS,tr("Combatir","Fight")};

        mod_pad_hints(draw,point(left+22,624),inner*scale,scale,&enter,1,20);

        return;

    }

    if (view.screen == SIM_DRAGON_MENU || view.screen == SIM_DRAGON_ITEMS) {

        bool inventory = view.screen == SIM_DRAGON_ITEMS;

        const char *options[] = {tr("Seguir entrenando","Resume training"),tr("Objetos Z","Z Items"),

            view.campaign ? tr("Guardar y salir","Save and quit") : tr("Finalizar Sim Dragon","End Sim Dragon")};

        rect(left,242,actions,350,panel,10);

        label(inventory ? options[1] : "Sim Dragon",left+20,260,31,actions-40,mint);

        for (int i=0; i < (inventory ? view.items : 3); ++i) {

            float y=324.f+70*i;

            rect(left+14,y,actions-28,56,(!inventory && i==view.selected) ? IM_COL32(117,75,42,255) : line,6);

            if (inventory) icon(16,left+18,y+7,42);

            label(inventory ? view.carried[i] : options[i],left+(inventory?65:30),y+13,24,actions-85,

                  !inventory && i==1 && !view.items ? muted : white);

        }

        ModPadHint hint{MP_CROSS, inventory ? tr("Volver","Back") : tr("Confirmar","Confirm")};

        mod_pad_hints(draw,point(left+20,549),actions*scale,scale,&hint,1,18);

        return;

    }

    if (view.screen == SIM_DRAGON_EVENT || view.screen == SIM_DRAGON_CONFIRM) {

        static const char *const spanish[] = {

#include "sim_dialogue_es.inc"

        };

        const char *msg = es && view.line >= 87 && view.line <= 215 ? spanish[view.line - 87] : view.message;

        if (view.line == 98) msg = tr("Explorando la Tierra...", "Exploring Earth...");
        static const char *const visitText130[][2]={

            {"Te has encontrado con Kamisama.","You met Kami."},

            {"Kamisama — Has recorrido un largo camino hasta mi templo. Acércate.","Kami — You have come a long way to reach my lookout. Come closer."},

            {"Kamisama ha restaurado toda tu salud.","Kami restored all your health."},

            {"Kamisama — Ve en paz.","Kami — Go in peace."},

            {"Kamisama — La constancia da fruto. Repite una rutina para dominarla.","Kami — Perseverance bears fruit. Repeat a routine to master it."},

            {"Kamisama — Solo puedes llevar tres objetos Z. Piensa cuál necesitarás mañana.","Kami — You can carry only three Z Items. Think about what you will need tomorrow."},

            {"Kamisama — Al ganar puntos también crece el límite de tu poder.","Kami — As you earn points, the limit of your power grows."},

            {"Kamisama — Con la salud tan baja, un día de descanso apenas te repondrá.","Kami — With so little health, a day of rest will barely help you recover."},

        };

        if (view.line >= 130 && view.line < 138) msg = visitText130[view.line-130][es?0:1];

        static const char *const visitText164[][2]={

            {"Te has encontrado con Kaioshin.","You met the Supreme Kai."},

            {"Kaioshin — Bienvenido al Planeta Supremo.","Supreme Kai — Welcome to my world."},

            {"Kaioshin — Siento una fuerza latente en ti. Puedo ayudarte a despertarla.","Supreme Kai — I sense a power sleeping within you. I can help you awaken it."},

            {"Kaioshin — ¿Meditamos juntos?","Supreme Kai — Will you meditate with me?"},

            {"Kaioshin — Comprendo. Sigue tu propio camino.","Supreme Kai — I understand. Follow your own path."},

            {"Kaioshin — Siéntate y cierra los ojos.","Supreme Kai — Sit down and close your eyes."},

            {"Kaioshin — Respira despacio.","Supreme Kai — Breathe slowly."},

            {"Kaioshin — Ahora concentra tu ki.","Supreme Kai — Now focus your energy."},

            {"Kaioshin — Abre los ojos. ¿Lo sientes?","Supreme Kai — Open your eyes. Can you feel it?"},

            {"¡La meditación con Kaioshin ha aumentado tu poder!","Meditating with the Supreme Kai increased your power!"},

            {"Kaioshin — Confío en ti.","Supreme Kai — I have faith in you."},

        };

        if (view.line >= 164 && view.line < 175) msg = visitText164[view.line-164][es?0:1];

        if (view.screen == SIM_DRAGON_CONFIRM)

            msg = tr("¿Salir de Sim Dragon? Si sales ahora, perderás los puntos Z de esta partida.",

                     "Leave Sim Dragon? If you quit now, you will earn no Z Points for this run.");

        rect(left, 526, inner, 176, panel, 10);

        rect(left, 526, 5, 176, mint, 2);

        if (view.changeKind >= 1 && view.changeKind <= 4) {

            char delta[64];

            const char *stats[] = {tr("Ataque","Attack"), tr("Defensa","Defense"), tr("Salud","Health"),tr("Puntos","Points")};

            const int ids[] = {14,15,30,31};

            snprintf(delta,sizeof delta,"%s  %+d",stats[view.changeKind-1],view.changeAmount);

            rect(left,448,244,64,panel,8);

            icon(ids[view.changeKind-1],left+8,455,50);

            label(delta,left+66,463,27,168,view.changeAmount<0 ? IM_COL32(255,155,145,255) : mint);

        }

        if(view.screen==SIM_DRAGON_CONFIRM && view.campaign)
            msg=tr("Salir al menú. Podrás continuar desde el último día guardado.","Return to the menu. You can continue from the last saved day.");
        const bool guest = !view.guest3d && view.hasFace && view.face >= 0 && view.face < 12 && view.face != 9 && view.face != 5 && atlas;

        if (guest) icon(18 + view.face,left+12,539,115);

        const float inset = guest ? 140.f : 22.f;

        float messageY = 541;

        if (view.guest3d > 0 && view.guest3d <= 10) {

            const char *names[] = {tr("Kaio del Norte","King Kai"),tr("Karin","Korin"),

                tr("Lunch","Launch"),tr("Lunch","Launch"),tr("Señor Popo","Mr. Popo"),

                tr("Kamisama","Kami"),"Bulma",tr("Milk","Chi-Chi"),tr("Uranai Baba","Fortuneteller Baba"),

                tr("Kaioshin","Supreme Kai")};

            label(names[view.guest3d-1],left+inset,540,20,inner-inset-24,mint);

            messageY = 571;

            const char *separator = strstr(msg," — ");

            if (separator && separator-msg < 32) msg=separator+strlen(" — ");

            if (view.levelUp) {

                rect(left,373,310,58,panel,8);

                label(tr("Límite aumentado","Stat limit increased"),left+14,386,22,280,mint);

            }

        }

        draw->AddText(font, 23 * scale, point(left + inset, messageY), white, msg, nullptr, (inner - inset - 24) * scale);

        if (view.choice) {

            label(tr("Sí", "Yes"), left + 25, 654, 23, 80, view.choice == 1 ? mint : muted);

            label("No", left + 140, 654, 23, 80, view.choice == 2 ? mint : muted);

            rect(left + (view.choice == 1 ? 25 : 140), 685, 44, 3, mint);

        } else if (view.waitKey) {

            if (view.line == 98) {
                const ModPadHint flight[] = {{MP_DPAD,tr("Velocidad","Speed")},{MP_CROSS,tr("Continuar","Continue")}};
                mod_pad_hints(draw,point(left+22,663),inner*scale,scale,flight,2,18);
                return;
            }
            ModPadHint hint{MP_CROSS, tr("Continuar", "Continue")};

            mod_pad_hints(draw,point(left+22,663),inner*scale,scale,&hint,1,18);

        }

        return;

    }

    rect(left, 12, actions, 96, panel, 8);

    label("SIM DRAGON", left+16, 24, 39, actions, white);

    char text[96];

    snprintf(text, sizeof text, tr("Ronda %d  /  Día %d de %d", "Round %d  /  Day %d of %d"),

        view.round, view.day, view.daysPerRound);

    if(view.campaign)
        snprintf(text,sizeof text,tr("Pelea %d/100  |  Día %d/1000","Fight %d/100  |  Day %d/1000"),view.round,(view.round-1)*10+view.day);
    label(text, left+16, 75, 22, actions, mint);

    const float gap = 5.f;

    const float tick = ((view.campaign ? actions : profileW + actions + 20.f) - gap * (view.daysPerRound - 1)) / view.daysPerRound;

    for (int day = 1; day <= view.daysPerRound; ++day) {

        const ImU32 color = day < view.day ? line : day == view.day ? mint :

            day == view.daysPerRound ? IM_COL32(225, 158, 84, 255) : IM_COL32(29, 58, 62, 255);

        rect(left + (day - 1) * (tick + gap), 111, tick, 5, color, 2);

    }



    struct Action {

        const char *name;

        const char *detail;

    };

    const Action board[] = {

        {tr("Entrenar", "Train"), tr("Elige una rutina de entrenamiento.", "Choose a training routine.")},

        {tr("Explorar", "Explore"), tr("Busca objetos y encuentra a otros viajeros.", "Search for items and meet other travelers.")},

        {tr("Descansar", "Rest"), tr("Recuperas salud a cambio de ataque y defensa.", "Recover health at the cost of attack and defense.")},

        {tr("Semilla del ermitaño", "Senzu bean"), tr("Recuperas toda la salud. Deberás esperar para usar otra.", "Restore all health. You must wait before using another.")}

    };

    const Action routines[] = {

        {tr("Ataque", "Attack"), tr("El resultado puede cambiar tus estadísticas.", "The result can change your stats.")},

        {tr("Defensa", "Defense"), tr("El resultado puede cambiar tus estadísticas.", "The result can change your stats.")},

        {tr("Al límite", "To the limit"), tr("El resultado puede cambiar tus estadísticas.", "The result can change your stats.")}

    };

    const Action *rows = training ? routines : board;

    const int count = training ? IM_ARRAYSIZE(routines) : IM_ARRAYSIZE(board);

    const int selected = ImClamp(view.selected, 0, count - 1);



    rect(left, 139, actions, 494, panel, 12);

    label(training ? tr("Entrenamiento", "Training") : tr("¿Qué harás hoy?", "What will you do today?"),

        left + 24, 159, 27, actions - 48, white);

    for (int i = 0; i < count; ++i) {

        const float y = 207.f + 72.f * i;

        const bool disabled = !training && ((view.disabled >> i) & 1u);

        rect(left + 18, y, actions - 36, 62, i == selected ? IM_COL32(117, 75, 42, 255) :

            IM_COL32(42, 44, 62, 255), 7);

        if (i == selected) rect(left + 18, y + 8, 4, 46, mint, 2);

        const int ids[] = {0,2,4,6}, trainIds[] = {8,10,12};

        icon((training ? trainIds[i] : ids[i]) + (i == selected),left+32,y+7,47);

        label(rows[i].name, left + 87, y + 16, 24, actions - 110, disabled ? muted : white);

    }

    rect(left + 18, 512, actions - 36, 1, line);

    draw->AddText(font, 23 * scale, point(left + 25, 533), muted, rows[selected].detail, nullptr,

        (actions - 50) * scale);

    if (training && view.healthPreview) {

        if (view.minHealthChange == view.maxHealthChange)

            snprintf(text, sizeof text, tr("Salud: %+d pp", "Health: %+d pp"), view.minHealthChange);

        else

            snprintf(text, sizeof text, tr("Salud posible: %+d a %+d pp", "Possible health change: %+d to %+d pp"),

                view.minHealthChange, view.maxHealthChange);

        label(text, left + 25, 586, 20, actions - 50, mint);

    } else if (!training && selected == 1) {

        snprintf(text, sizeof text, tr("Objetos en la partida: %d", "Items held this run: %d"), view.items);

        label(text, left + 25, 586, 20, actions - 120, mint);

        for(int i=0;i<view.items;++i) icon(16,left+actions-92+24*i,584,22);

    }



    if (view.campaign) {
        std::lock_guard<std::mutex> guard(dragonProfileLock);
        rect(profileX, 12, profileW, 192, IM_COL32(14,19,34,226), 10);
        label(Port_CharaName(view.fighter),profileX+16,16,25,profileW*.48f,white);
        char number[64];
        Port_FormatPowerInteger(dragonRun.power,number,sizeof number);
        snprintf(text,sizeof text,tr("Poder %s","Power %s"),number);
        label(text,profileX+profileW*.52f,18,20,profileW*.45f,mint);
        const float barW=(profileW-48)*.5f;
        auto meter=[&](float x,float y,const char *caption,double fraction,ImU32 color){
            label(caption,x,y,18,barW,white);
            rect(x,y+23,barW,5,line,2);
            float filled=barW*std::clamp(fraction,0.,1.);
            if(filled>=1)rect(x,y+23,filled,5,color,2);
        };
        snprintf(text,sizeof text,tr("Salud  %d%%","Health  %d%%"),view.health);
        meter(profileX+16,47,text,view.health/100.,mint);
        meter(profileX+32+barW,47,tr("Nivel de poder","Power level"),
              log10((double)dragonRun.power)/log10((double)INT64_MAX),IM_COL32(247,178,87,255));
        const double limit=std::max(1,view.limit);
        snprintf(text,sizeof text,tr("Ataque  %+d/%d","Attack  %+d/%d"),view.attack,view.limit);
        meter(profileX+16,85,text,(view.attack+limit)/(2*limit),IM_COL32(247,178,87,255));
        snprintf(text,sizeof text,tr("Defensa  %+d/%d","Defense  %+d/%d"),view.defense,view.limit);
        meter(profileX+32+barW,85,text,(view.defense+limit)/(2*limit),mint);
        snprintf(text,sizeof text,tr("Potencial %d%%   ·   Fatiga %d/6","Potential %d%%   ·   Fatigue %d/6"),dragonRun.potential,dragonRun.fatigue);
        label(text,profileX+16,120,17,profileW-32,muted);
        char target[64];
        Port_FormatPowerInteger(std::max(1LL,Port_CharaPowerValue(view.opponent,0)),target,sizeof target);
        snprintf(text,sizeof text,tr("Rival: %s  ·  Poder %s","Opponent: %s  ·  Power %s"),Port_CharaName(view.opponent),target);
        label(text,profileX+16,145,17,profileW-32,white);
        if(dragonHasDayChange){
            Port_FormatPowerInteger(std::abs(dragonDayChange),number,sizeof number);
            snprintf(text,sizeof text,tr("Última acción: %s%s de poder","Last action: %s%s power"),dragonDayChange>0?"+":"-",number);
            if(!dragonDayChange)snprintf(text,sizeof text,"%s",tr("Poder sin cambios","Power unchanged"));
            label(text,profileX+16,169,17,profileW-32,mint);
        }
    } else {
    rect(profileX, 12, profileW, 92, IM_COL32(14, 19, 34, 226), 10);

    label(Port_CharaName(view.fighter), profileX + 16, 16, 25, profileW*.55f, white);

    snprintf(text, sizeof text, tr("Salud  %d%%", "Health  %d%%"), view.health);

    label(text, profileX + 16, 48, 20, profileW - 40, mint);

    rect(profileX + 16, 86, profileW - 40, 8, line, 4);

    rect(profileX + 16, 86, (profileW - 40) * ImClamp(view.health, 0, 100) * .01f, 8, mint, 4);

    snprintf(text, sizeof text, tr("Ataque  %+d/%d    Defensa  %+d/%d", "Attack  %+d/%d    Defense  %+d/%d"),

        view.attack, view.limit, view.defense, view.limit);

    label(text, profileX + profileW*.35f, 49, 21, profileW*.62f, white);

    snprintf(text, sizeof text, tr("Puntos  %d", "Points  %d"), view.points);

        label(text, profileX + profileW*.60f, 18, 20, profileW*.38f, muted);
    }

    const ModPadHint hints[] = {

        {MP_DPAD, tr("Seleccionar", "Select")},

        {MP_CROSS, tr("Confirmar", "Confirm")},

        {training ? MP_TRIANGLE : MP_START, training ? tr("Volver", "Back") : tr("Menú", "Menu")}

    };

    mod_pad_hints(draw, point(left, 664), inner * scale, scale, hints, IM_ARRAYSIZE(hints), 19);

}

