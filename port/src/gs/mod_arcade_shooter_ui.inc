
struct ArcadeEnemy { float x{}, y{}; int hp{}; Uint64 fire{}; bool giant{}; float hover{},bank{}; Uint64 firedAt{}; };
struct ArcadeProjectile { float x{}, y{}, vx{}, vy{}; bool live{}; Uint64 born{}; };
struct ArcadeBurst { float x{}, y{}, size{}; Uint64 start{}, duration{}; };
struct ArcadeShooter {
    float x=384.f, y=359.f, scroll{}, bank{}, hover{};
    Uint64 nextShot{};
    int wave{}, kills{}, giants{}, shotsFired{}, enemiesFired{};
    Uint64 deadAt{};
    ArcadeBurst bursts[12]{};
    unsigned nextBurst{};
    bool dead{}, vegeta{};
    ArcadeEnemy enemies[7]{};
    ArcadeProjectile shots[24]{}, bullets[168]{};
};

static ArcadeShooter sShooter, sShooterView;
static std::mutex sShooterViewMutex;
static int sShooterBest;
static std::atomic<int> sShooterWidth{768};

static ImVec2 arcade_shooter_palm(float x,float y,float bank,float hover,int variant) {
    static constexpr float offsetX[]={17.f,17.5f,23.f};
    static constexpr float offsetY[]={-20.f,-19.5f,-4.8f};
    const float angle=bank*.7f;
    return ImVec2(x+offsetX[variant]*cosf(angle)-offsetY[variant]*sinf(angle),
        y+hover+offsetX[variant]*sinf(angle)+offsetY[variant]*cosf(angle));
}

static void arcade_shooter_begin(bool retry) {
    sShooter = {};
    sShooter.vegeta = SDL_rand(2) == 1;
    if(const char *pilot=getenv("BT3_ARCADE_QA_PILOT")){
        if(strcmp(pilot,"goku")==0)sShooter.vegeta=false;
        else if(strcmp(pilot,"vegeta")==0)sShooter.vegeta=true;
    }
    if (!retry) sShooterBest = 0;
}

static void arcade_shooter_wave(Uint64 now) {
    auto &g=sShooter;
    ++g.wave;
    if (g.wave%6==0) {
        g.enemies[0] = {384,132,36,now+900,true};
        return;
    }
    const int count=ImMin(7,g.wave+2);
    const float width=(float)sShooterWidth.load(std::memory_order_relaxed);
    const float left=(768.f-width)*.5f;
    for (int i=0;i<count;++i)
        g.enemies[i]={left+75.f+i*((width-150.f)/(count-1)),91.f+(i%2)*35.f,1,now+440u+i*180u,false};
}

template<size_t N> static void arcade_shooter_projectile(ArcadeProjectile (&list)[N], float x, float y, float vx, float vy,Uint64 now) {
    for (auto &p:list) if (!p.live) { p={x,y,vx,vy,true,now}; break; }
}

static void arcade_shooter_tick(int session, Uint64 now, float dt, unsigned held, unsigned pressed) {
    auto &g=sShooter;
    if (g.dead && (pressed&0x4000u)) arcade_shooter_begin(true);
    if (!g.dead) {
        g.scroll=fmodf(g.scroll+dt*49.f,1176.f);
        const float width=(float)sShooterWidth.load(std::memory_order_relaxed),left=(768.f-width)*.5f;
        const int side=!!(held&kArcadeDpad[3])-!!(held&kArcadeDpad[0]);
        g.x=ImClamp(g.x+side*dt*260.f,left+17.f,left+width-17.f);
        g.bank+=(side*.19f-g.bank)*ImMin(1.f,dt*10.f);
        g.hover=3*sinf(now/210.f);
        g.y=ImClamp(g.y+(!!(held&kArcadeDpad[2])-!!(held&kArcadeDpad[1]))*dt*260.f,105.f,357.f);
        if ((held&0x4000u) && now>=g.nextShot) {
            const auto palm=arcade_shooter_palm(g.x,g.y,g.bank,g.hover,g.vegeta?1:0);
            arcade_shooter_projectile(g.shots,palm.x,palm.y,0,-460,now);
            g.nextShot=now+105;
            ++g.shotsFired;
        }
        bool alive=false;
        for (const auto &enemy:g.enemies) alive |= enemy.hp>0;
        if (!alive) arcade_shooter_wave(now);
        for (unsigned i=0;i<IM_ARRAYSIZE(g.enemies);++i) {
            auto &e=g.enemies[i];
            if (e.hp<=0) continue;
            e.x+=cosf(now/580.f+i)*dt*45.f;
            e.hover=3*sinf(now/230.f+i);
            e.bank=.08f*cosf(now/580.f+i);
            if (now<e.fire) continue;
            const auto palm=e.giant?ImVec2(e.x-32,e.y+e.hover-40):
                arcade_shooter_palm(e.x,e.y,e.bank,e.hover,2);
            const float x=palm.x,y=palm.y;
            e.firedAt=now;
            const float angle=atan2f(g.y-y,g.x-x), speed=ImMin(300,126+g.wave*13);
            const int spread=e.giant?3:1;
            for (int j=-spread;j<=spread;++j) {
                const float a=angle+j*(e.giant?.26f:.4f);
                arcade_shooter_projectile(g.bullets,x,y,cosf(a)*speed,sinf(a)*speed,now);
            }
            ++g.enemiesFired;
            e.fire=now+ImMax(460,1450-g.wave*90);
        }
        for (auto &shot:g.shots) if (shot.live) {
            if(shot.born!=now)shot.y+=shot.vy*dt;
            if (shot.y<46) { shot.live=false; continue; }
            for (auto &e:g.enemies) if (e.hp>0 && hypotf(e.x-shot.x,e.y+e.hover-shot.y)<(e.giant?43:22)) {
                shot.live=false;
                if (--e.hp==0) {
                    sShooterBest=ImMax(sShooterBest,++g.kills);
                    auto burst=[&](float dx,float dy,float size,Uint64 delay,Uint64 duration){
                        g.bursts[g.nextBurst++%IM_ARRAYSIZE(g.bursts)]={e.x+dx,e.y+e.hover+dy,size,now+delay,duration};
                    };
                    if (e.giant) {
                        burst(-27,-30,80,0,360);
                        burst(24,8,100,85,400);
                        burst(0,-3,176,170,640);
                        ++g.giants;
                        if (session!=2) Port_AchievementSubmitId(MA_MINIGAME_FIRST+2);
                        if (session==1 && g.giants==2) Port_AchievementSubmitId(MA_MINIGAME_FIRST+5);
                    } else burst(0,0,96,0,420);
                }
                break;
            }
        }
        for (auto &bullet:g.bullets) if (bullet.live) {
            if(bullet.born!=now){
                bullet.x+=bullet.vx*dt;
                bullet.y+=bullet.vy*dt;
            }
            bullet.live=bullet.y>42 && bullet.y<432 && bullet.x>left && bullet.x<left+width;
            if (!g.dead && bullet.live && hypotf(g.x-bullet.x,g.y-bullet.y)<10) {
                g.dead=true;
                g.deadAt=now;
            }
        }
    }
    std::lock_guard<std::mutex> lock(sShooterViewMutex);
    sShooterView=g;
}

static SDL_GPUTexture *sShooterArt[5];
static unsigned sShooterArtTried;
static SDL_GPUTexture *sShooterTerrain[3];
static unsigned sShooterTerrainTried;

static unsigned arcade_shooter_aspect(ImVec2 size) {
    const float aspect=size.y>0?size.x/size.y:16.f/9.f;
    return aspect>=2.2f?2:aspect<=1.49f?0:1;
}

static void arcade_shooter_terrain(unsigned index) {
    const unsigned bit=1u<<index;
    if(sShooterTerrainTried&bit)return;
    sShooterTerrainTried|=bit;
    static constexpr const char *names[]={"namek-v2-43","namek-v2-169","namek-v2-219"};
    sShooterTerrain[index]=arcade_texture(names[index],true);
}

static void arcade_shooter_art(unsigned index) {
    const unsigned bit=1u<<index;
    if(sShooterArtTried&bit)return;
    sShooterArtTried|=bit;
    static constexpr const char *hq[]={"namek-vuelo-hq","oleada-vuelo-v5","cooler-gigante-hq","impactos-v4-hq","aura-vuelo-rapido"};
    static constexpr const char *original[]={"namek-vuelo","oleada-disparo","cooler-gigante","impactos-v4",nullptr};
    auto *texture=index==0?arcade_texture(hq[index],true):nullptr;
    if(!texture)texture=arcade_texture(hq[index]);
    if(!texture && original[index])texture=arcade_texture(original[index]);
    sShooterArt[index]=texture;
}

static void arcade_shooter_prewarm() {
    static unsigned next;
    static Uint64 after;
    if(next==IM_ARRAYSIZE(sShooterArt))return;
    const auto now=SDL_GetTicks();
    if(now<after)return;
    if(next==0)arcade_shooter_terrain(arcade_shooter_aspect(ImGui::GetIO().DisplaySize));
    arcade_shooter_art(next++);
    after=now+85;
}

static bool arcade_shooter_draw(unsigned view,bool es, bool loading, ImVec2 size) {
    for(unsigned i=0;i<IM_ARRAYSIZE(sShooterArt);++i)arcade_shooter_art(i);
    const auto format=arcade_shooter_aspect(size);
    arcade_shooter_terrain(format);
    auto *terrain=sShooterTerrain[format];
    auto *namek=terrain?terrain:sShooterArt[0],*army=sShooterArt[1],*giant=sShooterArt[2],*impact=sShooterArt[3];
    if (!namek || !army || !giant || !impact) return false;
    ArcadeShooter g;
    {
        std::lock_guard<std::mutex> lock(sShooterViewMutex);
        g=sShooterView;
    }
    auto *dl=ImGui::GetBackgroundDrawList();
    const bool motion=Port_Setting("mod_title_motion",1)!=0;
    auto tex=ImTextureRef((ImTextureID)(intptr_t)namek);
    const float k=size.y/432.f, logicalWidth=size.x/k, left=(768.f-logicalWidth)*.5f;
    sShooterWidth.store((int)logicalWidth,std::memory_order_relaxed);
    const float widths[]={800.f,928.f,1024.f};
    const float tile=size.x*(terrain?1536.f/widths[format]:3.f);
    const float offset=motion?g.scroll/1176.f*tile:0.f;
    for(float y=offset-tile;y<size.y;y+=tile)
        dl->AddImage(tex,ImVec2(0,y),ImVec2(size.x,y+tile));
    dl->AddRectFilled(ImVec2(0,0),size,IM_COL32(8,16,36,120));
    const auto xOf=[&](float x){return (x-left)*k;};
    const float sy=k;
    const Uint64 now=SDL_GetTicks();
    for (const auto &e:g.enemies) if (e.hp>0) {
        const bool fire=e.firedAt&&now>=e.firedAt&&now-e.firedAt<180;
        if(e.giant) arcade_rotated_cel(dl,giant,ImVec2(xOf(e.x),(e.y+e.hover)*k),
            ImVec2(-56*k,-62*k),ImVec2(112*k,120*k),0,0,1,1,motion?e.bank*1.8f:0.f);
        else {
            const float tilt=e.bank;
            arcade_rotated_cel(dl,army,ImVec2(xOf(e.x),(e.y+e.hover)*k),ImVec2(-32*k,-32*k),ImVec2(64*k,64*k),2,fire?1:0,3,2,motion?tilt*.7f:0.f);
        }
        if(fire&&motion&&now-e.firedAt<55){
            const auto palm=e.giant?ImVec2(e.x-32,e.y+e.hover-40):
                arcade_shooter_palm(e.x,e.y,e.bank,e.hover,2);
            const ImVec2 pos(xOf(palm.x),palm.y*k);
            dl->AddCircleFilled(pos,(now-e.firedAt<24?5.f:3.f)*k,IM_COL32(255,134,205,255),12);
            dl->AddCircleFilled(pos,1.8f*k,IM_COL32_WHITE,10);
        }
    }
    for(const auto &shot:g.shots) if(shot.live){
        const ImVec2 core(xOf(shot.x),shot.y*k);
        dl->AddLine(ImVec2(core.x,core.y+16*k),core,IM_COL32(59,178,250,105),4.2f*k);
        dl->AddCircleFilled(core,6*k,IM_COL32(90,198,255,110),18);
        dl->AddCircleFilled(core,3.8f*k,IM_COL32(112,231,255,242),16);
        dl->AddCircleFilled(core,1.95f*k,IM_COL32(236,254,255,255),14);
    }
    for(const auto &b:g.bullets) if(b.live){
        const ImVec2 core(xOf(b.x),b.y*k);
        const float pulse=motion?.7f*sinf((float)now*.022f+b.x*.03f):0.f;
        const ImVec2 tail(core.x-b.vx*k*.038f,core.y-b.vy*k*.038f);
        dl->AddLine(tail,core,IM_COL32(246,72,176,102),4*k);
        dl->AddCircleFilled(core,(7+pulse)*k,IM_COL32(244,73,186,78),18);
        dl->AddCircleFilled(core,4.2f*k,IM_COL32(255,103,191,235),18);
        dl->AddCircleFilled(ImVec2(core.x-.85f*k,core.y-.85f*k),2.55f*k,IM_COL32(255,224,248,255),14);
    }

    for (const auto &burst:g.bursts) if (burst.duration && now>=burst.start && now-burst.start<burst.duration) {
        const float phase=(now-burst.start)/(float)burst.duration;
        arcade_challenge_draw_cel(dl,impact,xOf(burst.x),burst.y*sy+burst.size*.5f*k,
            burst.size*k,burst.size*k,motion?ImMin(3,(int)(phase*4)):0,0,4,3);
    }
    if (!g.dead) {
        const ImVec2 pilot(xOf(g.x),(g.y+g.hover)*k);
        const bool fire=g.nextShot && now+45<g.nextShot;
        const float tilt=motion?g.bank*.7f:0.f;
        const int auraFrame=motion?(int)(now*24/1000%8):0;
        auto drawAura=[&](int layer){
            if(auto *aura=sShooterArt[4])
                arcade_rotated_cel(dl,aura,pilot,ImVec2(-45*k,-44*k),ImVec2(83*k,83*k),
                    auraFrame,layer,8,2,tilt);
        };
        drawAura(0);
        arcade_rotated_cel(dl,army,pilot,ImVec2(-32*k,-32*k),ImVec2(64*k,64*k),
            g.vegeta?1:0,fire?1:0,3,2,tilt);
        drawAura(1);
        if(fire&&motion){
            const auto palm=arcade_shooter_palm(g.x,g.y,g.bank,g.hover,g.vegeta?1:0);
            const ImVec2 pos(xOf(palm.x),palm.y*k);
            dl->AddCircleFilled(pos,(g.nextShot-now>81?5.f:3.f)*k,IM_COL32(149,250,255,255),12);
            dl->AddCircleFilled(pos,1.8f*k,IM_COL32_WHITE,10);
        }
    } else {
        const Uint64 age=now>=g.deadAt?now-g.deadAt:0;
        const int pose=age<105?0:age<245?1:age<420?2:3;
        const float fall=motion?ImMin(18.f,age/22.f):0.f;
        arcade_challenge_draw_cel(dl,impact,xOf(g.x),ImMin(413.f,g.y+19+fall)*sy,58*k,58*k,pose,g.vegeta?2:1,4,3);
    }
    for(const auto &enemy:g.enemies) if(enemy.hp>0&&enemy.giant){
        const float w=380*k,middle=size.x*.5f,y=66*sy;
        dl->AddRectFilled(ImVec2(middle-w*.5f,y),ImVec2(middle+w*.5f,y+27*k),IM_COL32(21,22,35,255));
        dl->AddText(ImGui::GetFont(),13*k,ImVec2(middle-w*.5f+6*k,y+2*k),IM_COL32_WHITE,
            es?"Cooler Gigante":"Giant Cooler");
        const float left=middle-w*.5f+6*k;
        dl->AddRectFilled(ImVec2(left,y+17*k),ImVec2(left+368*k,y+23*k),IM_COL32(77,53,72,255));
        dl->AddRectFilled(ImVec2(left,y+17*k),ImVec2(left+368*k*enemy.hp/36.f,y+23*k),IM_COL32(255,121,111,255));
        break;
    }
    arcade_chip(dl,"Metal Cooler",12*k,18*k,k);
    arcade_chip(dl,arcade_context_label(view,es),size.x-12*k,18*k,k,true);
    dl->AddRectFilled(ImVec2(0,42*k),ImVec2(size.x,65*k),IM_COL32(27,18,31,219));
    auto text=[&](const char *label,float x,float y,ImU32 color=IM_COL32_WHITE){
        dl->AddText(ImGui::GetFont(),14*k,ImVec2(x,y),color,label);
    };
    char line[96];
    snprintf(line,sizeof(line),es?"%s · Bajas %d":"%s · Defeats %d",g.vegeta?"Vegeta":"Goku",g.kills);
    text(line,14*k,46*k);
    snprintf(line,sizeof(line),es?"Oleada %d":"Wave %d",g.wave);
    float tw=ImGui::GetFont()->CalcTextSizeA(14*k,FLT_MAX,0.f,line).x;
    text(line,(size.x-tw)*.5f,46*k,IM_COL32(255,226,160,255));
    const int record=ImMax(g.kills,Port_Setting(loading?"arcade_shooter_load_best":"arcade_shooter_free_best",0));
    snprintf(line,sizeof(line),es?"Récord %d":"Best %d",record);
    tw=ImGui::GetFont()->CalcTextSizeA(14*k,FLT_MAX,0.f,line).x;
    text(line,size.x-tw-14*k,46*k);
    dl->AddRectFilled(ImVec2(0,390*k),ImVec2(size.x,413*k),IM_COL32(27,18,31,219));
    mod_pad_glyph(dl,MP_LEFT,ImVec2(20*k,401*k),k);
    mod_pad_glyph(dl,MP_RIGHT,ImVec2(41*k,401*k),k);
    text(es?"Mover":"Move",56*k,394*k);
    mod_pad_glyph(dl,MP_CROSS,ImVec2(128*k,401*k),k);
    text(g.dead?(es?"Reintentar":"Retry"):(es?"Disparar":"Shoot"),145*k,394*k);
    if((view&3)==1) arcade_chip(dl,es?"Derrota a dos gigantes en una vida":"Defeat two giants in one life",16*k,428*k,k,false,12.f);
    if(g.dead && now>=g.deadAt+750){
        const float mid=size.x*.5f;
        dl->AddRectFilled(ImVec2(mid-132*k,172*k),ImVec2(mid+132*k,250*k),IM_COL32(16,24,37,255),5*k);
        const char *message=es?"Te alcanzaron":"You were hit";
        tw=ImGui::GetFont()->CalcTextSizeA(23*k,FLT_MAX,0.f,message).x;
        dl->AddText(ImGui::GetFont(),23*k,ImVec2(mid-tw*.5f,197*k),IM_COL32_WHITE,message);
    }
    static int lastShots,lastKills,lastGiants,lastFire;
    static bool wasDead;
    const float gain=ImClamp(gPortSePercent,0,100)/100.f;
    if (g.shotsFired>lastShots) arcade_cue(sShooterShot,"shot",gain);
    if (g.enemiesFired>lastFire) arcade_cue(sShooterEnemy,"enemy",gain);
    if (g.giants>lastGiants) arcade_cue(sShooterGiant,"giant",gain);
    else if (g.kills>lastKills) arcade_cue(sShooterBlast,"blast",gain);
    if (g.dead && !wasDead) arcade_cue(sShooterHurt,"hurt",gain);
    lastFire=g.enemiesFired;
    lastGiants=g.giants;
    wasDead=g.dead;
    lastShots=g.shotsFired;
    lastKills=g.kills;
    sArcadeAudioLive=true;
    arcade_music(sArcadeTracks[2],"shooter");
    return true;
}
