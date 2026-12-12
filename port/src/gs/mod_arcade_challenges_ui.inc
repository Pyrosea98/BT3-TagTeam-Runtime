static constexpr unsigned kArcadeDpad[] = {0x10080,0x80010,0x40040,0x20020};
static constexpr const char *kChallengeNames[] = {"bubbles","tien","trunks"};

struct ArcadeChallenge {
    Uint64 started{}, next{}, feint{}, second{};
    float runner{}, monkey{};
    int direction{}, aim{}, feedback{}, chain{}, best{}, original{}, count{}, time{};
    unsigned swaps[7]{};
    bool high{}, secondHigh{};
};
static ArcadeChallenge sChallenge;
static std::atomic<unsigned> sChallengeMotion;
static std::atomic<int> sChallengeFeedbackAge;
static Uint64 sChallengeFeedbackAt;
static int sChallengeSwingDelta, sChallengeLastSwap, sChallengeFeints, sChallengeFacing=1;
static unsigned sChallengeCue, sChallengeCueCount;
static bool sChallengeRun, sChallengeSwung;

static void arcade_challenge_round(int pick, Uint64 now) {
    auto &g = sChallenge;
    g.started = now;
    g.feedback = 0;
    g.aim = -1;
    sChallengeRun=sChallengeSwung=false;
    sChallengeLastSwap=sChallengeFeints=0;
    if (pick == 3) {
        g.runner = 0.f;
        g.monkey = 1.4f;
        g.direction = 1;
        g.feint = now+800;
    } else if (pick == 4) {
        g.original = SDL_rand(4);
        g.time = ImMax(1380,2600-g.chain*115);
        g.count = ImMin(7,3+g.chain/2);
        for (int i=0; i<g.count; ++i) g.swaps[i] = SDL_rand(3);
    } else {
        g.high = SDL_rand(2) == 1;
        g.next = now+(Uint64)(ImMax(640,1550-g.chain*65)*(g.chain%6==5?.78f:1.f));
        g.second = 0;
    }
}

static void arcade_challenge_begin(int pick, Uint64 now) {
    sChallenge = {};
    arcade_challenge_round(pick,now);
}

static void arcade_challenge_result(int pick, int session, Uint64 now, bool success) {
    auto &g = sChallenge;
    g.feedback = success ? 1 : 2;
    sChallengeFeedbackAt=now;
    g.chain = success ? g.chain+1 : 0;
    g.best = ImMax(g.best,g.chain);
    g.next = now+670;
    if (pick == 5 && success && g.chain%6 == 5) {
        g.secondHigh = !g.high;
        g.second = now+670;
        g.next = now+220;
    }
    const int goals[] = {5,7,12};
    if (session == 1 && g.chain == goals[pick-3])
        Port_AchievementSubmitId(MA_MINIGAME_FIRST+pick+3);
}

static unsigned arcade_challenge_tick(int pick, int session, Uint64 now, float dt, unsigned held, unsigned pressed) {
    auto &g = sChallenge;
    if (g.feedback && now >= g.next) {
        if (pick == 5 && g.second) {
            g.feedback = 0;
            g.high = g.secondHigh;
            g.aim = -1;
    sChallengeRun=sChallengeSwung=false;
    sChallengeLastSwap=sChallengeFeints=0;
            g.next = g.second;
            g.second = 0;
        } else arcade_challenge_round(pick,now);
    }
    unsigned picture = 0;
    if (pick == 3) {
        if (!g.feedback) {
            if (now >= g.feint) {
                g.direction = -g.direction;
                ++sChallengeFeints;
                g.feint = now+(g.chain>=4&&sChallengeFeints%2?230:650+SDL_rand(550));
            }
            const int move=!!(held&kArcadeDpad[3])-!!(held&kArcadeDpad[0]);
            sChallengeRun=move!=0;
            if(move) sChallengeFacing=move*cosf(g.runner)>=0?1:-1;
            g.runner += move*dt*2.5f;
            g.monkey += g.direction*dt*(1.05f+ImMin(.75f,g.chain*.13f));
            if (pressed & 0x4000u) {
                sChallengeCue=1;
                ++sChallengeCueCount;
                arcade_challenge_result(pick,session,now,cosf(g.runner-g.monkey)>.974f);
            }
        }
        const float turn = 6.2831853f;
        auto angle = [turn](float value) {
            return (unsigned)(256.f*(value/turn-floorf(value/turn))) & 255;
        };
        picture = angle(g.runner) | (angle(g.monkey)<<8);
    } else if (pick == 4) {
        const int age = (int)(now-g.started);
        const float swaps = ImClamp((age-1250.f)/g.time,0.f,1.f)*g.count;
        int positions[] = {0,1,2,3};
        for (int i=0; i<g.count && i<(int)swaps; ++i)
            std::swap(positions[g.swaps[i]],positions[g.swaps[i]+1]);
        const float time = swaps-(int)swaps;
        const float fraction = time*time*(3-2*time);
        float originalSlot = 0.f;
        for (int i=0; i<4; ++i) {
            float position = (float)i;
            if ((int)swaps < g.count) {
                const unsigned swap = g.swaps[(int)swaps];
                if ((unsigned)i == swap) position += fraction;
                if ((unsigned)i == swap+1) position -= fraction;
            }
            if (positions[i] == g.original) originalSlot = position;
            picture |= (unsigned)(position*5+.5f) << (i*4);
        }
        if ((int)swaps>sChallengeLastSwap) {
            sChallengeLastSwap=(int)swaps;
            sChallengeCue=2;
            ++sChallengeCueCount;
        }
        const bool ready = age >= 1250+g.time;
        if (ready && !g.feedback) {
            for (int i=0; i<4; ++i) if (pressed & kArcadeDpad[i]) {
                arcade_challenge_result(pick,session,now,positions[i]==g.original);
                break;
            }
        }
        if (age<1250 || g.feedback) picture |= ((unsigned)(originalSlot+.5f)<<16) | (1u<<18);
        if (ready) picture |= 1u<<19;
    } else {
        const int delta = (int)((Sint64)now-(Sint64)g.next);
        const bool high = g.high;
        if (!g.feedback) {
            if (held & kArcadeDpad[1]) g.aim = 1;
            else if (held & kArcadeDpad[2]) g.aim = 0;
            if ((pressed & 0x8000u) || delta > 125)
            {
                sChallengeSwung=(pressed&0x8000u)!=0;
                if(sChallengeSwung){sChallengeCue=3;++sChallengeCueCount;}
                sChallengeSwingDelta=delta;
                arcade_challenge_result(pick,session,now,g.aim==(int)high && abs(delta)<=ImMax(55,115-g.chain*4));
            }
        }
        picture = (unsigned)ImClamp(106-(g.feedback?sChallengeSwingDelta:delta)/7,0,255) |
            ((unsigned)high<<8) | ((unsigned)(g.aim+1)<<9);
        if(g.second) picture |= (1u<<11)|((unsigned)g.secondHigh<<12);
    }
    sChallengeFeedbackAge.store(g.feedback?(int)(now-sChallengeFeedbackAt):0,std::memory_order_relaxed);
    sChallengeMotion.store(((sChallengeCueCount&65535)<<8)|(sChallengeCue<<4)|
        (sChallengeSwung?8u:0u)|(sChallengeRun?4u:0u)|(sChallengeFacing<0?2u:0u)|
        (g.direction*cosf(g.monkey)<0?1u:0u),std::memory_order_relaxed);
    return ((picture & 0xfffffu)<<5) | ((unsigned)g.feedback<<25) | ((unsigned)ImMin(31,g.chain)<<27);
}

static void arcade_rotated_cel(ImDrawList *dl,SDL_GPUTexture *texture,ImVec2 pivot,ImVec2 offset,
                               ImVec2 size,int col,int row,int cols,int rows,float angle,bool flip=false) {
    if(!texture)return;
    const float sine=sinf(angle), cosine=cosf(angle);
    const auto point=[&](float x,float y){return ImVec2(pivot.x+x*cosine-y*sine,pivot.y+x*sine+y*cosine);};
    const float x=offset.x,y=offset.y;
    const float u0=(float)(col+flip)/cols,u1=(float)(col+!flip)/cols;
    const float v0=(float)row/rows,v1=(float)(row+1)/rows;
    dl->AddImageQuad(ImTextureRef((ImTextureID)(intptr_t)texture),point(x,y),point(x+size.x,y),
        point(x+size.x,y+size.y),point(x,y+size.y),ImVec2(u0,v0),ImVec2(u1,v0),ImVec2(u1,v1),ImVec2(u0,v1));
}

static void arcade_challenge_draw_cel(ImDrawList *dl, SDL_GPUTexture *texture, float x, float y,
                                     float w, float h, int col, int row, int cols, int rows, bool flip=false) {
    arcade_rotated_cel(dl,texture,ImVec2(x,y),ImVec2(-w*.5f,-h),ImVec2(w,h),col,row,cols,rows,0,flip);
}

static void arcade_ground_shadow(ImDrawList *dl,float x,float y,float radius) {
    dl->AddEllipseFilled(ImVec2(x,y),ImVec2(radius,radius*.18f),IM_COL32(32,26,38,89));
}

static void arcade_challenge_sparks(ImDrawList *dl,ImVec2 center,float phase,int count,float radius,float k,ImU32 color) {
    if(phase<0.f||phase>=1.f)return;
    const auto tint=(color&0x00ffffffu)|((unsigned)(230.f*(1-phase))<<24);
    for(int i=0;i<count;++i){
        const float angle=6.2831853f*i/count;
        const float distance=(5+radius*phase)*(i%2?.78f:1.f)*k;
        const ImVec2 pos(center.x+cosf(angle)*distance,center.y+sinf(angle)*distance*.72f);
        dl->AddCircleFilled(pos,(1+2*(1-phase))*k,tint,8);
    }
}

static void arcade_plank(ImDrawList *dl,float x,float y,float angle,float width,float k) {
    const float sine=sinf(angle),cosine=cosf(angle);
    const auto point=[&](float a,float b){return ImVec2(x+(a*cosine-b*sine)*k,y+(a*sine+b*cosine)*k);};
    const auto stripe=[&](float w,float low,float high,ImU32 color){
        dl->AddQuadFilled(point(-width*.5f,low),point(-width*.5f+w,low),
            point(-width*.5f+w,high),point(-width*.5f,high),color);
    };
    stripe(width,-9,9,IM_COL32(130,76,49,255));
    stripe(width,-7,-3,IM_COL32(232,181,122,255));
    stripe(width*.7f,-1,1,IM_COL32(189,136,88,255));
    stripe(width,5,9,IM_COL32(91,47,36,255));
    const ImVec2 edge[]={point(-width*.5f,-9),point(width*.5f,-9),point(width*.5f,9),point(-width*.5f,9)};
    dl->AddPolyline(edge,4,IM_COL32(50,30,31,255),1.25f*k,ImDrawFlags_Closed);
    for(int i=0;i<3;++i){
        const float x=-width*.42f+i*width*.29f,y=-4.f+i*3.8f;
        dl->AddLine(point(x,y),point(x+width*.19f,y+1.1f),IM_COL32(241,175,106,180),1.1f*k);
    }
}

static bool arcade_challenge_draw(int pick, unsigned view, bool es, bool loading, ImVec2 size) {
    static auto *kaio = arcade_texture("planeta-kaio");
    static auto *earth = arcade_texture("tierra");
    static auto *runner = arcade_texture("goku-carrera");
    static auto *sprites = arcade_texture("retos");
    static auto *trunks = arcade_texture("trunks-cortes");
    auto *background = pick == 3 ? kaio : earth;
    if (!background) return false;
    auto *dl = ImGui::GetBackgroundDrawList();
    arcade_panorama(dl,background,size,pick==3?1200.f/400.f:768.f/222.f);
    const float k = ImMin(size.x/576.f,size.y/432.f), mid = size.x*.5f;
    const unsigned picture = (view>>5)&0xfffff;
    const unsigned feedback = (view>>25)&3;
    const unsigned chain = view>>27;
    const float now = (float)ImGui::GetTime();
    const bool motion = Port_Setting("mod_title_motion",1)!=0;
    const float ground=(pick==3?277.f:pick==4?319.f:324.f)*k;
    dl->AddRectFilled(ImVec2(0,0),size,IM_COL32(29,17,31,54));
    const unsigned movement=sChallengeMotion.load(std::memory_order_relaxed);
    const int feedbackAge=sChallengeFeedbackAge.load(std::memory_order_relaxed);
    const char *help;
    ModPadHint hints[3];int hintCount=0;
    if (pick == 3) {
        const float hero = (picture&255)*.02454369f, monkey = ((picture>>8)&255)*.02454369f;
        float hx=mid+230*k*sinf(hero), hy=ground-60*k*cosf(hero);
        const float mx=mid+230*k*sinf(monkey), my=ground-60*k*cosf(monkey);
        const float phase=motion?ImClamp(feedbackAge/300.f,0.f,1.f):1.f;
        bool flip=(movement&2)!=0;
        if(feedback==1){
            flip=mx<hx;
            const float reach=sinf(ImMin(1.f,phase*1.8f)*1.5707963f);
            hx+=(mx+(flip?23:-23)*k-hx)*reach;
            hy+=(my+4*k-hy)*reach-12*k*sinf(phase*3.1415927f);
        }else if(feedback==2) hx+=(flip?-1:1)*41*k*phase;
        arcade_ground_shadow(dl,hx,hy+2*k,23*k);
        arcade_ground_shadow(dl,mx,my+2*k,15*k);
        const auto heroDraw=[&]{
            const int pose=feedback?feedback+1:motion&&(movement&4)?(int)(now*8.7f)%2:0;
            const float tumble=motion&&pose==3?feedbackAge*.011f:0.f;
            arcade_rotated_cel(dl,runner,ImVec2(hx,hy-24*k),ImVec2(-39*k,-40*k),
                ImVec2(78*k,66*k),pose,0,4,1,tumble,flip);
        };
        const auto monkeyDraw=[&]{arcade_challenge_draw_cel(dl,sprites,mx,my,58*k,58*k,
            feedback?2:motion?(int)(now*6.25f)%2:0,0,3,3,movement&1);};
        if(hy<my){heroDraw();monkeyDraw();}else{monkeyDraw();heroDraw();}
        if(motion&&feedback==1)arcade_challenge_sparks(dl,ImVec2(mx,my-30*k),phase,9,40,k,IM_COL32(255,226,145,255));
        help="";hints[0]={MP_LR,es?"Correr":"Run"};hints[1]={MP_CROSS,es?"Atrapar":"Catch"};hintCount=2;
    } else if (pick == 4) {
        for (unsigned i=0; i<4; ++i) {
            const float slot = ((picture>>(i*4))&15)/5.f;
            const float x=size.x*(.15f+.2333f*slot);
            const float lift=motion?sinf((slot-floorf(slot))*3.1415927f)*(i%2?28:49)*k:0.f;
            const float breath=motion?2*k*sinf(now*1000.f/190.f+i):0.f;
            arcade_ground_shadow(dl,x,ground,ImMax(13*k,26*k-lift*.22f));
            arcade_challenge_draw_cel(dl,sprites,x,ground+7*k-lift,92*k-breath,100*k+breath,lift>3*k?1:0,1,3,3);
            if((picture&(1u<<18)) && i==((picture>>16)&3)){
                const float pulse=motion?(1+sinf(now*1000.f/105.f))*.5f:0.f;
                dl->AddEllipse(ImVec2(x,ground),ImVec2((30+9*pulse)*k,(6+2*pulse)*k),
                    IM_COL32(255,237,139,255),0,0,2.8f*k);
                arcade_chip(dl,es?"Original":"Original",x-36*k,ground-104*k,k);
                if(motion)arcade_challenge_sparks(dl,ImVec2(x,ground-96*k),pulse*.8f,5,12,k,IM_COL32(255,244,179,255));
            }
        }
        const int buttons[]={MP_LEFT,MP_UP,MP_DOWN,MP_RIGHT};
        for(int slot=0;slot<4;slot++){
            const float x=size.x*(.15f+.2333f*slot),y=ground+25*k;
            dl->AddCircleFilled(ImVec2(x,y),15*k,IM_COL32(25,18,34,235),24);
            dl->AddCircle(ImVec2(x,y),15*k,IM_COL32(244,204,113,230),24,1.2f*k);
            mod_pad_glyph(dl,buttons[slot],ImVec2(x,y),1.25f*k);
        }
        if(chain>=3){
            static auto *rocks=arcade_texture("formaciones-rocosas");
            const float width=ImMin(182*k,size.x*.22f);
            for(int side=0;side<2;++side){
                const float x=size.x*(.15f+(.5f+side*2.f)*.2333f);
                const float at=ground+3*k;
                const float u0=(side*160+2.5f)/320.f,u1=(side*160+157.5f)/320.f;
                const float v0=side?5.f/160.f:2.f/160.f,v1=side?155.5f/160.f:152.5f/160.f;
                if(rocks)dl->AddImage(ImTextureRef((ImTextureID)(intptr_t)rocks),
                    ImVec2(x-width*.5f,at-width*(v1-v0)),ImVec2(x+width*.5f,at),ImVec2(u0,v0),ImVec2(u1,v1));
            }
        }

        help = (picture&(1u<<19)) ? (es?"Elige el botón bajo el original":"Press the button below the original") :
                                                (es?"Sigue al original":"Follow the original");
    } else {
        const bool high = picture & 256;
        const float line=mid-(384-266)*k,y=(44+(high?162:235))*k;
        const float pivot=mid-(384-167)*k;
        const float msUntil=((int)(picture&255)-106)*7.f;
        const bool cutting=feedback&&(movement&8)&&feedbackAge<360;
        const unsigned aim=(picture>>9)&3;
        const int pose=cutting?((aim?aim==2:high)?1:2):0;
        const float windup=motion&&!feedback?ImClamp(1.f-msUntil/260.f,0.f,1.f):0.f;
        arcade_ground_shadow(dl,pivot+(cutting?36:21)*k,ground,(cutting?47:30)*k);
        arcade_rotated_cel(dl,trunks,ImVec2(pivot,ground),ImVec2(-40*.56f*k,-270*.56f*k),
            ImVec2(320*.56f*k,280*.56f*k),pose,0,3,1,-.035f*windup);
        dl->AddLine(ImVec2(line,174*k),ImVec2(line,315*k),IM_COL32(255,215,122,255),2*k);
        const float plank=line+msUntil*.27f*k;
        if(feedback==1){
            const float t=ImClamp(feedbackAge/670.f,0.f,1.f);
            arcade_plank(dl,plank-65*t*k,y+(-24*t+65*t*t)*k,motion?-2*t:0,16,k);
            arcade_plank(dl,plank+65*t*k,y+(-44*t+68*t*t)*k,motion?2.4f*t:0,16,k);
            if(motion)arcade_challenge_sparks(dl,ImVec2(plank,y),t/.55f,12,53,k,IM_COL32(255,207,114,255));
        }else arcade_plank(dl,plank,y,motion?sinf(msUntil/200.f)*.15f:0,32,k);
        if(picture&(1u<<11)){
            const float x=line+(670-feedbackAge)*.27f*k;
            const float nextY=(44+((picture&(1u<<12))?162:235))*k;
            arcade_plank(dl,x,nextY,0,32,k);
        }
        help="";hints[0]={MP_UD,es?"Altura":"Aim"};hints[1]={MP_SQUARE,es?"Cortar en la línea":"Cut at the line"};hintCount=2;
    }
    const char *status = feedback==1 ? (es?"¡Perfecto!":"Perfect!") :
                         feedback==2 ? (es?"Inténtalo de nuevo":"Try again") : help;
    const float x = 22*k, y = size.y-65*k;
    esencia_menu_card(dl,x,y,380*k,44*k,k,false);
    if(hintCount && !feedback)mod_pad_hints(dl,ImVec2(x+12*k,y+12*k),356*k,k,hints,hintCount,16);
    else dl->AddText(ImGui::GetFont(),16*k,ImVec2(x+12*k,y+12*k),IM_COL32_WHITE,status);
    char score[48];
    char key[64];
    snprintf(key,sizeof(key),"arcade_%s_%s_best",kChallengeNames[pick-3],loading?"load":"free");
    const int record=ImMax((int)chain,Port_Setting(key,0));
    snprintf(score,sizeof(score),es?"Racha %u · Récord %d":"Streak %u · Best %d",chain,record);
    dl->AddText(ImGui::GetFont(),18*k,ImVec2(x,24*k),IM_COL32(255,226,147,255),score);
    arcade_chip(dl,arcade_context_label(view,es),size.x-12*k,18*k,k,true);
    sArcadeAudioLive = true;
    static unsigned lastFeedback,lastCue;
    static int lastPick=-1;
    const float se=ImClamp(gPortSePercent,0,100)/100.f;
    if(lastCue!=(movement>>8)){
        const unsigned cue=(movement>>4)&3;
        if(cue==1) arcade_cue(sChallengeDash,"dash",se);
        if(cue==2) arcade_cue(sChallengeSwap,"swap",se);
        if(cue==3) arcade_cue(sChallengeSword,"sword",se);
        lastCue=movement>>8;
    }
    if (lastPick==pick && feedback && !lastFeedback)
        arcade_cue(feedback==1?(pick==3?sChallengeCatch:sChallengeHit):sChallengeMiss,feedback==1?(pick==3?"catch":"perfect"):"miss",se);
    lastFeedback=feedback;
    lastPick=pick;
    arcade_music(sArcadeTracks[pick],kChallengeNames[pick-3]);
    return true;
}
