/* Profile data belongs to Sim Dragon. The native memory card stays compatible. */
#include <algorithm>
#include <cmath>
#include <cstdint>
#include <vector>
extern "C" long long Port_CharaPowerValue(int,int);
extern "C" int Port_ModSelectCostumeOk(int,int);
struct DragonRecord { int fighter, wins, points; };
struct DragonRun {
    int wins, member[12], state[14], fatigue, potential, lastEvent, repeat;
    int64_t power, base;
};
struct DragonProfile {
    uint32_t version, checksum;
    int checkpoint, classic, best, count;
    DragonRun run;
    DragonRecord records[384];
};
static DragonProfile dragonProfile{};
static DragonRun dragonRun{};
static int dragonStrength[2];
static int64_t dragonDayChange;
static bool dragonHasDayChange;
static void dragonResetFight(){dragonStrength[0]=dragonStrength[1]=0;}
extern "C" void Port_DragonEndFight(){dragonResetFight();}
extern "C" int Port_DragonStrength(int side){return side>=0 && side<2?dragonStrength[side]:0;}
static bool dragonActive, dragonStarting, dragonSaveError;
static std::vector<int> dragonEnemies;
static std::mutex dragonProfileLock;
static char dragonPath[1024];
static uint32_t dragonChecksum(const DragonProfile& p) {
    return SDL_crc32(0,&p.checkpoint,sizeof(p)-offsetof(DragonProfile,checkpoint));
}
static void dragonWrite() {
    dragonProfile.version=1;
    dragonProfile.checksum=dragonChecksum(dragonProfile);
    char tmp[1060]; snprintf(tmp,sizeof(tmp),"%s.tmp",dragonPath);
    dragonSaveError=!(SDL_SaveFile(tmp,&dragonProfile,sizeof(dragonProfile)) && SDL_RenamePath(tmp,dragonPath));
    if(dragonSaveError) SDL_Log("Sim Dragon checkpoint: %s",SDL_GetError());
}
extern "C" void Port_DragonHub(int nativeClear) {
    std::lock_guard<std::mutex> guard(dragonProfileLock);
    const char *dir=SDL_getenv("BT3_SAVES");
    if(!dir || !*dir) dir="saves";
    SDL_CreateDirectory(dir);
    snprintf(dragonPath,sizeof(dragonPath),"%s/sim-dragon-v1.dat",dir);
    if(dragonSaveError) dragonWrite();
    if(!dragonSaveError) {
        DragonProfile loaded{}; size_t bytes=0;
        void *raw=SDL_LoadFile(dragonPath,&bytes);
        if(raw && bytes==sizeof(loaded)) memcpy(&loaded,raw,bytes);
        SDL_free(raw);
        if(loaded.version==1 && loaded.checksum==dragonChecksum(loaded) && loaded.count>=0 &&
           loaded.count<=384 && loaded.run.wins>=0 && loaded.run.wins<=100)
            dragonProfile=loaded;
        else dragonProfile={};
    }
    (void)nativeClear;
    dragonActive=false; dragonStarting=false; dragonResetFight();
}
extern "C" int Port_DragonLastRow(){return std::max(0,dragonProfile.count-6);}
extern "C" int Port_DragonHasSave(){return dragonProfile.checkpoint;}
extern "C" void Port_DragonMode(int mode){
    std::lock_guard<std::mutex> guard(dragonProfileLock);
    dragonActive=mode!=0; dragonStarting=mode==1;
    if(mode==2) dragonRun=dragonProfile.run;
}
extern "C" int Port_DragonLevel(){return dragonActive ? dragonRun.wins+1 : 0;}
static void dragonCheckpoint(const void *member,const void *state) {
    memcpy(dragonRun.member,member,sizeof(dragonRun.member));
    memcpy(dragonRun.state,state,sizeof(dragonRun.state));
    dragonProfile.run=dragonRun; dragonProfile.checkpoint=dragonRun.wins<100;
    dragonWrite();
}
extern "C" void Port_DragonEnter(void *member,void *state){
    if(!dragonActive)return;
    std::lock_guard<std::mutex> guard(dragonProfileLock);
    dragonResetFight(); dragonDayChange=0; dragonHasDayChange=false;
    if(dragonStarting){
        dragonRun={}; dragonRun.lastEvent=-1; dragonStarting=false;
        const int *m=(const int*)member;
        dragonRun.base=std::max(1LL,Port_CharaPowerValue(m[7],m[6]));
        dragonRun.power=dragonRun.base;dragonRun.potential=100;
        dragonCheckpoint(member,state);
    } else {
        dragonRun=dragonProfile.run;
        dragonRun.potential=std::clamp(dragonRun.potential,100,180);
        memcpy(member,dragonRun.member,sizeof(dragonRun.member));
        memcpy(state,dragonRun.state,sizeof(dragonRun.state));
    }
}
static void dragonRoster(){
    if(!dragonEnemies.empty())return;
    /* Named identities from the local roster, across DB, Z, films, GT, Daima and Super. */
    const int cast[]={11,66,148,68,70,69,152,150,154,155,187,280,0,13,22,25,26,27,28,301,
      77,80,29,73,75,71,118,120,121,86,87,88,89,90,82,84,85,91,92,93,94,96,97,99,
      100,101,102,103,104,105,106,107,108,125,126,127,128,129,130,131,132,133,134,135,136,
      20,14,15,16,17,21,31,34,37,39,41,42,47,48,50,51,52,53,55,56,58,61,110,111,112,
      113,114,115,116,117,137,138,139,317,7,10,64,72,74,76,81,140,144,145,146,161,
      170,177,185,260,287,288,194,247,214,234,291,294,240,249,250,265,272};
    for(int id:cast){
        const auto power=Port_CharaPowerValue(id,0);
        if(power>260 && power<INT64_MAX && Port_ModSelectCostumeOk(id,0)) dragonEnemies.push_back(id);
    }
    std::stable_sort(dragonEnemies.begin(),dragonEnemies.end(),[](int a,int b){
        return Port_CharaPowerValue(a,0)<Port_CharaPowerValue(b,0);});
}
extern "C" int Port_DragonOpponent(){
    static const int opening[]={152,69,150,11,66,70,148,68,154,155};
    if(dragonRun.wins<10)return opening[dragonRun.wins];
    if(dragonRun.wins==99)return 164;
    dragonRoster();
    if(dragonEnemies.empty())return 11;
    return dragonEnemies[(dragonRun.wins-10)*(dragonEnemies.size()-1)/88];
}
// The campaign rating belongs to this particular fight, regardless of the costume's catalog label.
static int64_t dragonTarget(int wins){
    static const int opening[]={67,70,71,86,90,104,110,123,137,260};
    if(wins<10)return opening[std::max(0,wins)];
    if(wins>=99)return INT64_MAX;
    return (int64_t)std::round(260.*std::exp(std::log(double(INT64_MAX)/260.)*(wins-9)/90.));
}
extern "C" void Port_DragonPrepareFight(){
    double gap=std::log(double(dragonRun.power)/dragonTarget(dragonRun.wins));
    // Comparable fighters meet on equal terms. The bounded advantage preserves playable fights.
    double edge=.36*std::tanh(gap/2.);
    dragonStrength[0]=(int)std::round(1000.*std::exp(edge));
    dragonStrength[1]=(int)std::round(1000.*std::exp(-edge));
}
extern "C" int Port_DragonTrain(int event,int *stats){
    std::lock_guard<std::mutex> guard(dragonProfileLock);
    const int64_t before=dragonRun.power;
    const double room=std::clamp(1.-std::log(double(dragonRun.base))/std::log(double(INT64_MAX)),0.,1.);
    const double behind=std::clamp(std::log(double(dragonTarget(dragonRun.wins))/before),0.,2.);
    const bool lucky=(event==29 || event==28 || event==32 || event==34) &&
        (stats[3]>dragonRun.state[4] || stats[0]>dragonRun.state[1] || stats[1]>dragonRun.state[2]);
    double rate=0.;
    if(event>=0 && event<=2){
        const double recovery=dragonRun.fatigue<=2?1.:dragonRun.fatigue<5?.65:.30;
        const double potential=std::min(dragonRun.potential,180)/100.;
        rate=(.003+.012*room+.105*behind)*potential*recovery*(event==2?1.25:1.);
        rate=std::min(rate,.12);
        if(event==2)stats[2]=std::max(1,stats[2]-int(3+6*(1.-room)));
        dragonRun.fatigue=std::min(6,dragonRun.fatigue+1+(event==2));
    } else if(event==3 || event==4){
        if(!dragonRun.fatigue)rate=-.008*room;
        dragonRun.fatigue=std::max(0,dragonRun.fatigue-3);
    } else if(lucky){
        dragonRun.potential=std::max(dragonRun.potential,std::min(180,dragonRun.potential+2+int(6*room)));
        rate=.006+.018*room;
    }
    double next=double(before)*(1.+rate);
    if(rate!=0.){
        dragonRun.power=next>=double(INT64_MAX)?INT64_MAX:std::max(dragonRun.base,(int64_t)std::round(next));
        if(rate>0 && dragonRun.power==before && before<INT64_MAX)++dragonRun.power;
    }
    dragonDayChange=dragonRun.power-before; dragonHasDayChange=true;
    return 0; // The battle tables apply the trained power independently of ATK/DEF items.
}
extern "C" void Port_DragonDay(void *member,void *state,int lastEvent,int repeat){
    std::lock_guard<std::mutex> guard(dragonProfileLock);
    dragonRun.lastEvent=lastEvent;dragonRun.repeat=repeat;
    dragonCheckpoint(member,state);
}
extern "C" void Port_DragonHistory(int *last,int *repeat){
    *last=dragonRun.lastEvent;*repeat=dragonRun.repeat;
}
extern "C" void Port_DragonResult(int won,int classicFinal,void *member,void *state,int health){
    std::lock_guard<std::mutex> guard(dragonProfileLock);
    if(!dragonActive){
        (void)classicFinal;
        return;
    }
    if(!won)return;
    ++dragonRun.wins;dragonRun.lastEvent=-1;dragonRun.repeat=0;
    int sim[14]; memcpy(sim,state,sizeof(sim)); sim[3]=std::clamp(health,1,100);
    sim[10]=std::min(6,dragonRun.wins*7/100)*10;
    if(sim[12]>0)--sim[12];
    int fighter=((int*)member)[7],i=0;
    while(i<dragonProfile.count && dragonProfile.records[i].fighter!=fighter)++i;
    if(i==dragonProfile.count && i<384)++dragonProfile.count;
    if(i<384){
        auto &best=dragonProfile.records[i];
        if(dragonRun.wins>best.wins || (dragonRun.wins==best.wins && sim[4]>best.points))
            best={fighter,dragonRun.wins,sim[4]};
    }
    dragonProfile.best=std::max(dragonProfile.best,dragonRun.wins);
    dragonCheckpoint(member,sim);
}
