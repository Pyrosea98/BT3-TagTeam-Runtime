/* Times and atlas cells from the approved salon dance. */
static constexpr unsigned kDanceFrameAt[] = {
    900,950,1000,1050,1100,1150,1200,1250,1750,1800,2300,2350,2400,2450,2500
};
static constexpr unsigned kDanceBeats[] = {4,8,13};
static constexpr unsigned kDanceKeys[] = {0x8000,0x1000,0x4000};
static Uint64 sDanceStart, sDanceNext, sDanceContact;
static std::atomic<int> sDanceElapsed, sDanceImpactAge;
static std::atomic<unsigned> sDanceMissReason;
static unsigned sDanceMissCode;
static unsigned sDanceStep, sDanceSequence, sDanceRound, sDanceStreak, sDanceBest;
static unsigned sDanceResult;
static bool sDanceKids;

static void arcade_dance_round(Uint64 now) {
    sDanceStart = now;
    sDanceStep = sDanceResult = sDanceSequence = sDanceMissCode = 0;
    sDanceKids = (SDL_rand(2) == 1);
    for (unsigned i = 0; i < 3; ++i)
        sDanceSequence |= (unsigned)SDL_rand(3) << (i*2);
    sDanceRound = (sDanceRound + 1) & 63;
}

static unsigned arcade_dance_tick(Uint64 now, unsigned pressed, int session) {
    if (sDanceResult && now >= sDanceNext) arcade_dance_round(now);
    const int age = (int)(now-sDanceStart);
    unsigned frame = 0;
    while (frame < 13 && age >= (int)kDanceFrameAt[frame+1]) ++frame;
    if (!sDanceResult) {
        const int delta = age-(int)kDanceFrameAt[kDanceBeats[sDanceStep]];
        const int tolerance = ImMax(80, 135-(int)sDanceStreak*4);
        const unsigned input = pressed & (kDanceKeys[0]|kDanceKeys[1]|kDanceKeys[2]);
        const unsigned wanted = kDanceKeys[(sDanceSequence >> (sDanceStep*2)) & 3];
        if (delta > tolerance || (input && (input != wanted || delta < -tolerance))) {
            sDanceResult = 2;
            sDanceMissCode = delta>tolerance?1:input!=wanted?2:3;
            sDanceContact = now;
            sDanceStreak = 0;
            sDanceNext = now+1080;
        } else if (input && ++sDanceStep == 3) {
            sDanceResult = 1;
            ++sDanceStreak;
            sDanceBest = ImMax(sDanceBest,sDanceStreak);
            sDanceContact = sDanceStart+kDanceFrameAt[14];
            sDanceNext = sDanceContact+1080;
            if (session != 2 && sDanceStreak == 10) Port_AchievementSubmitId(MA_MINIGAME_FIRST+1);
            if (session == 1 && sDanceStreak == 20) Port_AchievementSubmitId(MA_MINIGAME_FIRST+4);
        }
    }
    sDanceElapsed.store(age,std::memory_order_relaxed);
    sDanceImpactAge.store(sDanceResult?(int)((Sint64)now-(Sint64)sDanceContact):0,std::memory_order_relaxed);
    sDanceMissReason.store(sDanceMissCode,std::memory_order_relaxed);
    return (frame << 5) | (sDanceStep << 9) | (sDanceSequence << 11) |
           ((unsigned)sDanceKids << 17) | (sDanceResult << 18) |
           ((sDanceRound & 15) << 20) | (ImMin(sDanceStreak,255u) << 24);
}

static void arcade_dance_shockwave(ImDrawList *dl, ImVec2 size, float k, int age) {
    const float mid=size.x*.5f, base=size.y*(308.f/432.f);
    dl->PushClipRect(ImVec2(0,size.y*(128.f/432.f)),ImVec2(size.x,size.y*(338.f/432.f)),true);
    for (int delay:{0,175}) {
        const float t=(age-delay)/850.f;
        if(t<0.f||t>=1.f)continue;
        const float radius=18+480*(1-(1-t)*(1-t));
        const int alpha=(int)(255*powf(1-t,.7f));
        const ImVec2 diameter(radius*k,(4+radius*.12f)*k);
        dl->AddEllipse(ImVec2(mid,base),diameter,IM_COL32(226,155,76,alpha),0,0,8*k);
        dl->AddEllipse(ImVec2(mid,base),diameter,IM_COL32(255,248,213,alpha),0,0,3*k);
    }
    const float t=ImMin(1.f,age/1080.f);
    const int alpha=(int)(255*ImMin(1.f,age/65.f)*ImMin(1.f,(1-t)*4));
    for(int i=0;i<44;++i){
        const int side=i%2?1:-1;
        const float x=mid+side*(22+(140+(i*47)%310)*t+(i*19)%75)*k;
        const float y=base+(4+i%13-(12+(i*17)%35)*sinf(3.1415927f*t))*k;
        const float r=(3+t*(6+i%10))*k;
        dl->AddEllipseFilled(ImVec2(x,y),ImVec2(r*1.6f,r),IM_COL32(188,145,108,alpha));
        dl->AddEllipseFilled(ImVec2(x-side*2*k,y-r*.4f),ImVec2(r*1.45f,r*.72f),IM_COL32(240,216,173,alpha));
    }
    for(int i=0;i<18;++i){
        const int side=i%2?1:-1;
        const float x=mid+side*(68+i*5+t*(160+i*9))*k;
        const float y=base+(-9-sinf(t*2.7f)*(48+(i*31)%120)+6*sinf(i+12*t))*k;
        const ImU32 color=i%3?IM_COL32(68,108,55,alpha):IM_COL32(129,156,70,alpha);
        dl->AddEllipseFilled(ImVec2(x,y),ImVec2(6*k,2.4f*k),color,i+8*t);
    }
    dl->PopClipRect();
}

static bool arcade_dance_draw(unsigned view, bool es, bool loading, ImVec2 size) {
    static auto *temple = arcade_texture("templo-kami");
    static auto *dancers = arcade_texture("danza-tandas");
    static auto *fusion = arcade_texture("fusion-v5");
    if (!temple || !dancers || !fusion) return false;
    auto *dl = ImGui::GetBackgroundDrawList();
    auto tex = [](SDL_GPUTexture *t) { return ImTextureRef((ImTextureID)(intptr_t)t); };
    arcade_panorama(dl,temple,size,768.f/242.f);
    const float k = ImMin(size.x/576.f,size.y/432.f), mid = size.x*.5f;
    const unsigned frame = (view >> 5) & 15, step = (view >> 9) & 3;
    const unsigned sequence = (view >> 11) & 63, kids = (view >> 17) & 1;
    const unsigned result = (view >> 18) & 3;
    const int elapsed=sDanceElapsed.load(std::memory_order_relaxed);
    const int age=sDanceImpactAge.load(std::memory_order_relaxed);
    const bool impact=result==1&&age>=0;
    const bool motion=Port_Setting("mod_title_motion",1)!=0;
    const float ground=size.y*309.f/432.f;
    if (impact && motion && age<600) {
        dl->AddRectFilled(ImVec2(0,size.y*.1f),ImVec2(size.x,size.y*.66f),
            IM_COL32(255,199,84,(int)(115*(1-age/600.f))));

    }
    static constexpr int feet[2][14][2]={
        {{62,244},{63,244},{65,246},{68,240},{70,242},{75,231},{77,236},{78,236},{91,211},{91,211},{91,211},{91,211},{78,228},{84,223}},
        {{62,243},{64,243},{62,244},{68,240},{68,244},{80,231},{83,228},{84,226},{90,218},{90,218},{90,218},{90,218},{98,216},{104,210}}
    };
    const auto cell=[&](SDL_GPUTexture *sheet,int col,int row,int cols,int rows,ImVec2 a,ImVec2 b){
        dl->AddImage(tex(sheet),a,b,ImVec2((float)col/cols,(float)row/rows),
                     ImVec2((float)(col+1)/cols,(float)(row+1)/rows));
    };
    if (!result||(result==1&&age<125)) {
        for(int foot:feet[kids][frame]) dl->AddEllipseFilled(ImVec2(mid+(foot-154)*1.12f*k,ground),
            ImVec2(26*k,6*k),IM_COL32(32,20,29,115));
        cell(dancers,frame%7,kids*2+frame/7,7,4,ImVec2(mid-173*k,ground-158*k),ImVec2(mid+173*k,ground+17*k));
    } else if (age<820) {
        dl->AddEllipseFilled(ImVec2(mid,ground),ImVec2(38*k,8*k),IM_COL32(32,20,29,125));
        if (result==1) {
            const int stage=age-125;
            const int pose=stage<85?0:stage<185?1:stage<385?2:3;
            if (motion && stage>=185 && stage<605)
                arcade_ki_flame(dl,ImVec2(mid,ground),k,(unsigned)(92*(605-stage)/420),1,ImGui::GetTime(),true);
            cell(fusion,pose,kids?3:2,4,5,ImVec2(mid-166*k,ground-204*k),ImVec2(mid+166*k,ground+8*k));
        } else {
            const int wobble=motion&&age<550?(age/145)%2:0;
            cell(fusion,(kids?2:0)+wobble,4,4,5,ImVec2(mid-166*k,ground-204*k),ImVec2(mid+166*k,ground+8*k));
        }
    } else {
        const float spread=motion?41.f*ImClamp((age-820)/235.f,0.f,1.f):0.f;
        for(int side=0;side<2;++side){
            const float x=mid+(side?spread:-spread)*k+(side?0:-98*k);
            dl->AddImage(tex(fusion),ImVec2(x,ground-185*k),ImVec2(x+98*k,ground-5*k),
                ImVec2(side/8.f,kids/5.f),ImVec2((side+1)/8.f,(kids+1)/5.f));
        }
        if (motion && age<865) dl->AddRectFilled(ImVec2(0,size.y*.11f),ImVec2(size.x,size.y*.66f),IM_COL32(236,245,255,255));
    }
    if(impact&&motion&&age<1080) arcade_dance_shockwave(dl,size,k,age);
    dl->AddRectFilled(ImVec2(0,size.y*.1f),ImVec2(size.x,size.y*.173f),IM_COL32(15,24,42,165));
    const char *pair=kids?"Goten y Trunks":"Goku y Vegeta";
    dl->AddText(ImGui::GetFont(),18*k,ImVec2(24*k,size.y*.12f),IM_COL32_WHITE,pair);
    char score[80];
    const unsigned streak=view>>24;
    const int record=ImMax((int)streak,Port_Setting(loading?"arcade_fusion_load_best":"arcade_fusion_free_best",0));
    snprintf(score,sizeof(score),es?"Racha %u · Récord %d":"Streak %u · Best %d",streak,record);
    const float scoreWidth=ImGui::GetFont()->CalcTextSizeA(18*k,FLT_MAX,0.f,score).x;
    dl->AddText(ImGui::GetFont(),18*k,ImVec2(size.x-scoreWidth-24*k,size.y*.12f),IM_COL32_WHITE,score);
    arcade_chip(dl,arcade_context_label(view,es),size.x-12*k,18*k,k,true);
    const float y = size.y-78*k;
    esencia_menu_card(dl,mid-157*k,y,314*k,57*k,k,false);
    const int glyphs[] = {MP_SQUARE,MP_TRIANGLE,MP_CROSS};
    for (unsigned i = 0; i < 3; ++i) {
        const float x = mid+(int(i)-1)*79*k;
        const bool active = i == step && !result;
        if (active) {
            const int delta=(int)kDanceFrameAt[kDanceBeats[i]]-elapsed;
            const int tolerance=ImMax(80,135-(int)(view>>24)*4);
            const float radius=motion?20+ImClamp(delta/630.f,-.18f,1.f)*17:20.f;
            dl->AddCircle(ImVec2(x,y+28*k),radius*k,abs(delta)<=tolerance?
                IM_COL32(255,243,180,255):IM_COL32(227,167,77,255),32,(abs(delta)<48?4.f:2.f)*k);
        }
        mod_pad_glyph(dl,glyphs[(sequence >> (i*2)) & 3],ImVec2(x,y+28*k),1.3f*k);
        if(i<step) dl->AddCircleFilled(ImVec2(x+15*k,y+16*k),3*k,IM_COL32(138,255,179,255));
    }
    const unsigned miss=sDanceMissReason.load(std::memory_order_relaxed);
    const char *const misses[2][4]={{"Missed beat","Late","Wrong button","Early"},{"Fuera de ritmo","Tarde","Botón incorrecto","Pronto"}};
    const char *status = result == 1 ? (kids?"Gotenks SSJ3":"Gogeta SSJ") :
                         result == 2 ? misses[es][miss&3] :
                         loading ? arcade_load_label(es) :
                         (es ? "START para volver" : "START to return");
    const auto width = ImGui::GetFont()->CalcTextSizeA(17*k,FLT_MAX,0.f,status).x;
    if(result) arcade_chip(dl,status,mid-width*.5f-9*k,y+69*k,k,false,17.f);
    if((view&3)==1) arcade_chip(dl,es?"20 fusiones seguidas":"20 consecutive fusions",16*k,size.y-12*k,k,false,12.f);
    sArcadeAudioLive = true;
    static int lastRound=-1;
    static unsigned voice, lastStep, lastResult;
    static double roundAt;
    const double now=ImGui::GetTime();
    const int round=(view>>20)&15;
    if (round!=lastRound) {
        lastRound=round;
        voice=lastStep=lastResult=0;
        roundAt=now;
    }
    const float se=ImClamp(gPortSePercent,0,100)/100.f;
    if (result!=2 && step>lastStep) arcade_cue(sDanceBeat,"beat",se);
    if (result && !lastResult) {
        arcade_cue(result==1?sDanceHit:sDanceMiss,result==1?"fusion-hit":"miss",se);
        if (result==2) for (auto &clip:sDanceVoice[kids])
            if (clip.stream) SDL_ClearAudioStream(clip.stream);
    }
    lastResult=result;
    lastStep=step;
    const double cues[]={kids?.754:1.045,1.750,2.450};
    const char *const voices[2][3]={{"adult0","adult1","adult2"},{"kids0","kids1","kids2"}};
    if (result!=2 && voice<3 && now-roundAt>=cues[voice]) {
        arcade_cue(sDanceVoice[kids][voice],voices[kids][voice],.91f*ImClamp(gPortVoicePercent,0,100)/100.f);
        ++voice;
    }
    arcade_music(sArcadeTracks[1],"fusion");
    return true;
}
