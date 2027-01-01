// Persistent native teams. Mutated only by the game thread, including pad reads.
#include "../../include/tag_tournament_port.h"
#include <string.h>
#include <stdio.h>
#include <atomic>

#include <climits>
#include <cstdint>
#include <cstdlib>
extern "C" {
#include "../../include/plat_stages.h"
}
extern "C" uint64_t SDL_GetPerformanceCounter(void);
static std::atomic<int> worldAncient{0};
static int worldStages[2]={4,27};

static void select_world_venue() {
    int ancient[2]={-1,-1};
    for(int i=0;i<gPortExtraStageCount;i++){
        int id=gPortExtraStages[i];
        const char *file=PortStages_File(id);
        if(!strcmp(file,"Torneo_Antiguo_Dia.unk"))ancient[0]=id;
        if(!strcmp(file,"Torneo_Antiguo.unk"))ancient[1]=id;
    }
    const uint64_t tick=SDL_GetPerformanceCounter();
    bool picked=((tick^(tick>>13)^(tick>>24))&1u)!=0;
    const char *qa=getenv("BT3_TEST_WORLD_VENUE");
    if(qa&&!strcmp(qa,"ancient"))picked=true;
    if(qa&&!strcmp(qa,"modern"))picked=false;
    picked=picked&&ancient[0]>=0&&ancient[1]>=0;
    worldStages[0]=picked?ancient[0]:4;
    worldStages[1]=picked?ancient[1]:27;
    worldAncient.store(picked,std::memory_order_release);
    fprintf(stderr,"bt3: World Tournament venue %s, day=%d final=%d\n",picked?"ancient":"modern",worldStages[0],worldStages[1]);
}
extern "C" int Port_WorldAncient(void){return worldAncient.load(std::memory_order_acquire);}
extern "C" int Port_WorldStage(int final){return worldStages[final!=0];}
extern "C" int Port_NetActive(void);
static TTState state;
static std::atomic<int> active{0},configView[5],views{0};
#include "world_final.inc"
static int draftOwner=-1;
static bool tourBattleInput=false;
static TTRandomChoice randomPool[TT_RANDOM_MAX];static int randomCount;static unsigned randomSeed;
static uint32_t tournamentRandom;
extern "C" unsigned Port_TagTourRandomIndex(unsigned count){
    tournamentRandom ^= tournamentRandom<<13;
    tournamentRandom ^= tournamentRandom>>17;
    tournamentRandom ^= tournamentRandom<<5;
    return count?tournamentRandom%count:0;
}
static void startTournamentDraw(){
    const uint64_t tick=SDL_GetPerformanceCounter();
    tournamentRandom^=uint32_t(tick)^uint32_t(tick>>32);
    if(!tournamentRandom)tournamentRandom=0x6d2b79f5u;
}
extern "C" long long Port_CharaPowerValue(int,int);
static long long tournament_distance(long long power,int level){
    const long long low[]={1,1000001LL,100000000000LL};
    const long long high[]={1000000LL,1000000000000LL,LLONG_MAX};
    if(power<=0 || level<0 || level>2)return LLONG_MAX;
    if(power<low[level])return low[level]-power;
    if(power>high[level])return power-high[level];
    return 0;
}
#include "grand_individual.inc"
static bool leaveWatchedTournament;
extern "C" int Port_TagTourObserving(void){
    return state.active && (Grand_Count() ? !Grand_Human(0) : views.load()==0);
}
extern "C" void Port_TagTourSurrender(void){
    if(!state.active)return;
    if(Grand_Count() && Grand_Human(0))grand.eliminated=1;
    else if(Port_TagTourObserving())leaveWatchedTournament=true;
}
extern "C" int Port_TagTourLeaveRequested(void){return leaveWatchedTournament;}
extern "C" int Port_TagTourBegin(const TTConfig *config){if(Port_NetActive())return 0;tourBattleInput=false;draftOwner=-1;int ok=TT_Begin(&state,config);if(ok&&state.config.difficulty>2)state.config.difficulty=2; /* Very hard (3) only raises CPU levels via Port_TagTourConfig(3); power bands and finals use Hard */
 if(ok){worldFinalTeam=-1;leaveWatchedTournament=false;startTournamentDraw();if(config->type==0)select_world_venue();randomCount=0;configView[0].store(config->players);configView[1].store(config->team_size);configView[2].store(config->type);configView[3].store(config->difficulty);configView[4].store(state.draft_count);active.store(1,std::memory_order_release);views.store(0);}if(ok)fprintf(stderr,"bt3: tag tournament begin: players=%d team=%d type=%d level=%d\n",config->players,config->team_size,config->type,config->difficulty);return ok;}
extern "C" void Port_TagTourCancel(void){Grand_Configure(0);active.store(0,std::memory_order_release);views.store(0);TT_Cancel(&state);tourBattleInput=false;draftOwner=-1;}
extern "C" int Port_TagTourActive(void){return active.load(std::memory_order_acquire);}
extern "C" int Port_TagTourConfig(int f){return active.load(std::memory_order_acquire)&&f>=0&&f<5?configView[f].load():-1;}
extern "C" int Port_TagTourDraftTeam(void){return TT_DraftTeam(&state);}
extern "C" int Port_TagTourDraftPos(void){return TT_DraftPos(&state);}
extern "C" int Port_TagTourDraftCount(void){return TT_DraftCount(&state);}
extern "C" void Port_TagTourDraftFinish(void){TT_DraftFinish(&state);}
extern "C" void Port_TagTourDraftCursor(int member){draftOwner=TT_DraftOwner(&state,member<state.config.team_size?member:0);Port_TagTourHudState(TT_DraftTeam(&state),member,draftOwner,0);}
extern "C" void Port_TagTourDraftStop(void){draftOwner=-1;}
extern "C" int Port_TagTourDraftMember(int member,int character,int costume,const unsigned short *items){TTFighter f={};f.character=character;f.costume=costume;if(items)memcpy(f.items,items,sizeof(f.items));return TT_SetMember(&state,TT_DraftTeam(&state),member,&f);}
extern "C" int Port_TagTourCommit(void){draftOwner=-1;return TT_CommitDraft(&state);}
extern "C" long long Port_CharaPowerValue(int character,int costume);
extern "C" int Port_TournamentEligible(int character,int costume){
    if(character==164 || character<0 || character>=TT_CHARACTERS)return 0;
    if(!Grand_Count()){
        const auto *reserved=finalLineup();
        for(int i=0;i<state.config.team_size;i++)
            if(grand_family(reserved[i].character)==grand_family(character))return 0;
    }
    return tournament_distance(Port_CharaPowerValue(character,costume),state.config.difficulty)==0;
}
extern "C" int Port_TagTourRandomCatalog(const TTRandomChoice*p,int n,unsigned seed){
 if(!state.active||state.config.type!=4||!p||n<1||n>TT_RANDOM_MAX)return 0;
 for(int i=0;i<n;i++)if(p[i].family<0||p[i].family>=TT_CHARACTERS||p[i].character<0||p[i].character>=TT_CHARACTERS||p[i].costume<0||p[i].costume>=8)return 0;
 memcpy(randomPool,p,n*sizeof(*p));randomCount=n;randomSeed=seed^Port_TagTourRandomIndex(0xffffffffu);if(!randomSeed)randomSeed=1;fprintf(stderr,"bt3: Yamcha random catalog: %d valid family/form/costume combinations\n",n);return 1;
}
extern "C" int Port_TagTourRandomFighter(const int*characters,int n,TTFighter*out){
 int family[5];if(!state.active||state.config.type!=4||n<0||n>5||(!characters&&n))return 0;
 for(int i=0;i<n;i++){family[i]=characters[i];for(int j=0;j<randomCount;j++)if(randomPool[j].character==characters[i]){family[i]=randomPool[j].family;break;}}
 return TT_DrawFighter(randomPool,randomCount,family,n,&randomSeed,out);
}
// Draw from distinct identities. Only reach outside the difficulty band when all
// in-band families are excluded. Keep costumes attached to their actual entries.
struct TourOption {int id,costume,family;long long distance;};
static TourOption tourOptions[TT_RANDOM_MAX];
static int tourOptionCount, tourUses[TT_CHARACTERS];
static bool tourFinal[TT_CHARACTERS];
static void tour_reset(){
    tourOptionCount=0;memset(tourUses,0,sizeof tourUses);memset(tourFinal,0,sizeof tourFinal);
    const auto *line=finalLineup();
    for(int m=0;m<state.config.team_size;m++)tourFinal[grand_family(line[m].character)]=true;
    for(const auto &team:state.team)if(team.human)
        for(int m=0;m<team.count;m++)if(team.fighter[m].character>=0)
            ++tourUses[grand_family(team.fighter[m].character)];
}
static void tour_add(int id,int costume){
    if(id<0 || id>=TT_CHARACTERS || id==164 || tourOptionCount>=TT_RANDOM_MAX)return;
    long long d=tournament_distance(Port_CharaPowerValue(id,costume),state.config.difficulty);
    if(d!=LLONG_MAX)tourOptions[tourOptionCount++]={id,costume,grand_family(id),d};
}
static bool tour_pick(const bool *used,TTFighter &out){
    long long distance=LLONG_MAX;int uses=INT_MAX,seen[TT_CHARACTERS]={},choices[TT_CHARACTERS],families[TT_CHARACTERS],n=0;
    for(int i=0;i<tourOptionCount;i++){
        const auto &o=tourOptions[i];int f=o.family;
        if(used[f] || tourFinal[f])continue;
        if(o.distance>distance || (o.distance==distance && tourUses[f]>uses))continue;
        if(o.distance<distance || tourUses[f]<uses){
            distance=o.distance;uses=tourUses[f];n=0;memset(seen,0,sizeof seen);
        }
        if(!seen[f])families[n++]=f;
        if(!Port_TagTourRandomIndex(++seen[f]))choices[f]=i;
    }
    if(!n)return false;
    const auto &o=tourOptions[choices[families[Port_TagTourRandomIndex(n)]]];
    out={};out.character=o.id;out.costume=o.costume;++tourUses[o.family];return true;
}
static bool tour_fill(bool fillEmpty){
    for(auto &team:state.team){
        bool used[TT_CHARACTERS]={};
        if(team.human){
            for(int m=0;m<team.count;m++)if(team.fighter[m].character>=0)
                used[grand_family(team.fighter[m].character)]=true;
            if(!fillEmpty)continue;
        }
        for(int m=0;m<state.config.team_size;m++){
            auto &f=team.fighter[m];
            if(team.human && f.character>=0)continue;
            if(!tour_pick(used,f))return false;
            used[grand_family(f.character)]=true;
        }
    }
    return true;
}
extern "C" int Port_TagTourSeed(const TTFighter *roster,int count,unsigned seed){
    if(state.config.type!=4)return TT_FillCpuTeams(&state,roster,count,seed);
    if(!state.active || state.draft_pos!=state.draft_count || !randomCount)return 0;
    tour_reset();
    for(int i=0;i<randomCount;i++)tour_add(randomPool[i].character,randomPool[i].costume);
    if(!tour_fill(true))return 0;
    state.ready=1;return 1;
}
extern "C" int Port_TournamentCompose(const int *ids,int count){
    if(!ids || count<1 || count>TT_CHARACTERS)return 0;
    tour_reset();
    for(int i=0;i<count;i++)tour_add(ids[i],0);
    return tour_fill(false);
}
// Reconcile a pairing once its actual survivors are known, before publishing
// their cards. Human drafts and the authored boss have priority over CPU slots.
extern "C" void Port_TourPair(int left,int right){
    if(Grand_Count() || !state.active || !state.ready || !tourOptionCount ||
       left<0 || left>=TT_TEAMS || right<0 || right>=TT_TEAMS || left==right)return;
    if(state.team[left].eliminated || state.team[right].eliminated)return;
    bool used[TT_CHARACTERS]={};
    const int pair[]={left,right};
    for(int pass=0;pass<3;pass++)for(int id:pair){
        auto &team=state.team[id];
        int priority=team.human?0:(id==worldFinalTeam?1:2);
        if(priority!=pass)continue;
        for(int m=0;m<team.count;m++){
            auto &f=team.fighter[m];
            if(f.character<0 || f.character>=TT_CHARACTERS)continue;
            int family=grand_family(f.character);
            if(!team.human && used[family] && tour_pick(used,f))family=grand_family(f.character);
            used[family]=true;
        }
    }
}
extern "C" int Port_TagTourTeam(int team,TTTeam *out){if(!state.active||team<0||team>=TT_TEAMS||!out)return 0;*out=state.team[team];return 1;}
extern "C" int Port_TagTourMatch(int left,int right,int swap){Port_TourPair(left,right);int ok=TT_PrepareMatch(&state,left,right,swap);if(ok){if(state.watch_pending)TT_AnswerWatch(&state,1);int n=0;for(int p=0;p<4;p++)if(state.pad_route[p]>=0)n++;views.store(n,std::memory_order_release);
 if(n)fprintf(stderr,"bt3: tour draw left=%d right=%d swap=%d views=%d sides=%d,%d fighters=%d,%d\n",left,right,swap,n,state.side_team[0],state.side_team[1],state.team[state.side_team[0]].fighter[0].character,state.team[state.side_team[1]].fighter[0].character);}return ok;}
extern "C" int Port_TagTourMemberPad(int side,int member){return state.active&&state.match_armed&&side>=0&&side<2&&member>=0&&member<TT_MEMBERS?state.member_pad[side][member]:-1;}
// Pairing a match does not hand bracket controls to a participant.
// Draft selection keeps its owner. Only Battle_Main enables fighter input.
extern "C" int Port_TagTourPadRoute(int socket){
 if(!state.active||socket<0||socket>=4)return socket;
 if(draftOwner>=0)return socket==0?draftOwner:-1;
 if(!state.ready)return socket; // Modern Select polls each participant directly.
 if(tourBattleInput && state.match_armed && Port_TagTourViews()>0)
     return state.pad_route[socket];
 return socket==0?0:-1;
}
extern "C" void Port_TourBattleInput(int on){
 tourBattleInput=on && state.active && state.match_armed;
 if(!state.active)return;
 fprintf(stderr,"bt3: tour %s socket owners (zero-based) %d %d %d %d\n",
    tourBattleInput?"battle":"bracket",Port_TagTourPadRoute(0),Port_TagTourPadRoute(1),
    Port_TagTourPadRoute(2),Port_TagTourPadRoute(3));
}
extern "C" int Port_TagTourResult(int side){int winner=TT_RecordResult(&state,side);if(winner>=0){tourBattleInput=false;views.store(0,std::memory_order_release);}if(winner>=0)fprintf(stderr,"bt3: tag tournament result: side=%d team=%d\n",side,winner);return winner;}

extern "C" int Port_TagTourViews(void){return views.load(std::memory_order_acquire);}

