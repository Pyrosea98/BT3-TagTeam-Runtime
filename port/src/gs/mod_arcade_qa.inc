/* Private fixture. Drives the same update functions with controller inputs and a fixed clock.
   Starts Cooler at wave five to exercise two real boss fights without replaying early waves. */
static void arcade_run_advanced_qa() {
    static bool ran;
    if (ran || !getenv("BT3_ARCADE_QA")) return;
    ran=true;
    const auto check=[](const char *name,bool pass,int result) {
        fprintf(stderr,"arcade advanced: %s %s (%d)\n",name,pass?"PASS":"FAIL",result);
    };
    constexpr Uint64 start=1000;
    sArcadeSession=2; // QA can inspect outcomes without awarding trophies to the profile.
    arcade_reset_ki();
    sArcadeTap=start;
    for(Uint64 now=start;now<start+9000;now+=16)
        arcade_ki_tick(now,.016f,(now-start)%80==0?kArcadeCross:0);
    check("ki peak 100 and 3 seconds",sArcadePeak>=99.99f && sArcadeBestHeld>=3.f,(int)(sArcadeBestHeld*1000));

    unsigned kids=0;
    sDanceStreak=sDanceBest=0;
    arcade_dance_round(start);
    for(unsigned round=0;round<20;++round){
        kids|=1u<<sDanceKids;
        for(unsigned step=0;step<3;++step){
            const unsigned code=(sDanceSequence>>(2*step))&3;
            arcade_dance_tick(sDanceStart+kDanceFrameAt[kDanceBeats[step]],kDanceKeys[code],2);
        }
        if(sDanceResult!=1)break;
        if(round!=19)arcade_dance_tick(sDanceNext,0,2);
    }
    check("fusion 20 matches both casts",sDanceBest==20 && kids==3,(int)sDanceBest);
    arcade_dance_tick(sDanceNext,0,2);
    arcade_dance_tick(sDanceStart+500,kDanceKeys[sDanceSequence&3],2);
    check("fusion early resets streak",sDanceResult==2 && sDanceMissCode==3 && sDanceStreak==0,(int)sDanceMissCode);

    int giants=0;
    bool retried=false;
    bool skippedIntermediates=false;
    for(unsigned attempt=0;attempt<36 && giants<2;++attempt) {
        arcade_shooter_begin(false);
        sShooter.wave=5;
        const Uint64 begin=start+attempt*773;
        for(Uint64 now=begin;now<begin+150000 && !sShooter.dead && sShooter.giants<2;now+=16) {
            const auto &g=sShooter;
            float aim=384.f, nearest=10000.f;
            for(const auto &e:g.enemies)if(e.hp>0) {
                const float distance=fabsf(e.x-15-g.x);
                if(distance<nearest){nearest=distance;aim=e.x-15;}
                if(attempt%3==0)break;
            }
            const float altitude=235.f+float(attempt%6)*22.f;
            const float safety=attempt%2?36.f:45.f;
            float bestScore=-1.e20f;
            unsigned chosen=kArcadeCross;
            for(int y=-1;y<=1;++y)for(int x=-1;x<=1;++x){
                const float vx=x*260.f,vy=y*260.f;
                const float px=ImClamp(g.x+vx*.13f,17.f,751.f),py=ImClamp(g.y+vy*.13f,105.f,357.f);
                float score=-fabsf(px-aim)*.32f-fabsf(py-altitude)*.16f;
                for(const auto &b:g.bullets)if(b.live) {
                    const float rx=b.x-g.x,ry=b.y-g.y;
                    if(fabsf(rx)>180.f || fabsf(ry)>180.f)continue;
                    const float dx=b.vx-vx,dy=b.vy-vy;
                    const float t=ImClamp(-(rx*dx+ry*dy)/ImMax(1.f,dx*dx+dy*dy),0.f,.32f);
                    const float distance=hypotf(rx+dx*t,ry+dy*t);
                    if(distance<safety)score-=(safety-distance)*(safety-distance)*.37f;
                }
                if(score>bestScore){
                    bestScore=score;
                    chosen=kArcadeCross|(x<0?kArcadeDpad[0]:x>0?kArcadeDpad[3]:0)|
                        (y<0?kArcadeDpad[1]:y>0?kArcadeDpad[2]:0);
                }
            }
            arcade_shooter_tick(2,now,.016f,chosen,0);
            if(attempt>=32 && sShooter.giants==1 && sShooter.wave==6){
                sShooter.wave=11;
                skippedIntermediates=true;
            }
        }
        giants=ImMax(giants,sShooter.giants);
        if(sShooter.dead){
            arcade_shooter_tick(2,begin+150000,.016f,0,kArcadeCross);
            retried|=!sShooter.dead&&sShooter.giants==0;
        }
    }
    check(skippedIntermediates?"cooler two giants same life (waves 6 and 12 seeded)":
         "cooler two giants same life (full intervening waves)",giants>=2,giants);
    if(!retried){
        // Separately exercise a projectile collision and the real retry input.
        arcade_shooter_begin(false);
        arcade_shooter_projectile(sShooter.bullets,sShooter.x,sShooter.y,0,0,start);
        arcade_shooter_tick(2,start,.016f,0,0);
        const bool dead=sShooter.dead;
        arcade_shooter_tick(2,start+16,.016f,0,kArcadeCross);
        retried=dead&&!sShooter.dead&&sShooter.giants==0;
    }
    check("cooler retry clears life",retried,retried?1:0);
    arcade_challenge_begin(3,start);
    unsigned feints=0;
    for(Uint64 now=start;now<start+35000 && sChallenge.best<5;now+=16){
        const auto &g=sChallenge;
        const float angle=atan2f(sinf(g.monkey-g.runner),cosf(g.monkey-g.runner));
        const unsigned steer=angle>=0?kArcadeDpad[3]:kArcadeDpad[0];
        const unsigned capture=!g.feedback && fabsf(angle)<.025f?kArcadeCross:0;
        arcade_challenge_tick(3,2,now,.016f,steer,capture);
        feints=ImMax(feints,(unsigned)sChallengeFeints);
    }
    check("bubbles five captures with feints",sChallenge.best==5 && feints>0,sChallenge.best);

    arcade_challenge_begin(4,start);
    const unsigned reveal=arcade_challenge_tick(4,2,start,0,0,0)>>5;
    check("tien distinct slots during reveal",(reveal&0xffffu)==0xfa50u,(int)(reveal&0xffffu));
    for(int round=0;round<7;++round){
        int slots[]={0,1,2,3};
        for(int i=0;i<sChallenge.count;++i) std::swap(slots[sChallenge.swaps[i]],slots[sChallenge.swaps[i]+1]);
        int correct=0;
        while(slots[correct]!=sChallenge.original)++correct;
        const Uint64 solve=sChallenge.started+1250+sChallenge.time;
        arcade_challenge_tick(4,2,solve,0,0,kArcadeDpad[correct]);
        if(sChallenge.feedback!=1)break;
        if(round!=6)arcade_challenge_tick(4,2,sChallenge.next,0,0,0);
    }
    check("tien seven originals",sChallenge.best==7,sChallenge.best);

    arcade_challenge_begin(5,start);
    int doubles=0;
    for(int round=0;round<12;++round){
        arcade_challenge_tick(5,2,sChallenge.next,0,kArcadeDpad[sChallenge.high?1:2],0x8000);
        if(sChallenge.feedback!=1)break;
        if(sChallenge.second)++doubles;
        if(round!=11)arcade_challenge_tick(5,2,sChallenge.next,0,0,0);
    }
    check("trunks twelve perfect cuts two doubles",sChallenge.best==12 && doubles==2,sChallenge.best);
}

static void arcade_qa_live(int pick,Uint64 now,unsigned &held,unsigned &pressed) {
    const char *mode=getenv("BT3_ARCADE_SHOWCASE");
    if(!mode || *mode-'0'!=pick)return;
    if(pick==1 && !sDanceResult){
        const unsigned step=sDanceStep;
        if(now>=sDanceStart+kDanceFrameAt[kDanceBeats[step]]) {
            pressed|=kDanceKeys[(sDanceSequence>>(2*step))&3];
        }
    }else if(pick==4 && !sChallenge.feedback && now>=sChallenge.started+1250+sChallenge.time){
        int slots[]={0,1,2,3};
        for(int i=0;i<sChallenge.count;++i)std::swap(slots[sChallenge.swaps[i]],slots[sChallenge.swaps[i]+1]);
        for(int i=0;i<4;++i)if(slots[i]==sChallenge.original){pressed|=kArcadeDpad[i];break;}
    }else if(pick==5 && !sChallenge.feedback){
        held|=kArcadeDpad[sChallenge.high?1:2];
        if(now>=sChallenge.next)pressed|=0x8000u;
    }
}
