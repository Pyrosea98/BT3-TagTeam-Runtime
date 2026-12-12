#include "../../include/grand_individual.h"
/* The native last bracket entrant occupies a real team. All selected members
   are present when BattleSetup expands that team into simultaneous actors. */
struct WorldFinalPick { int character, costume; };
static const WorldFinalPick worldFinals[2][3][TT_MEMBERS]={
    { /* current venue */
        {{55,0},{56,0},{210,0},{212,0},{17,2}},
        {{47,0},{45,0},{102,0},{58,0},{23,0}},
        {{6,0},{37,0},{19,0},{50,0},{112,0}}
    },
    { /* old venue */
        {{11,0},{157,0},{156,0},{70,0},{69,0}},
        {{66,1},{189,0},{68,0},{148,0},{27,0}},
        {{0,3},{22,2},{280,0},{155,0},{187,0}}
    }
};
// Tournament menu order: Galactic, Cell, Other World and Yamcha.
static const WorldFinalPick seriesFinals[4][3][TT_MEMBERS]={
    {
        {{55,0},{25,0},{27,0},{23,0},{14,0}},
        {{135,0},{134,0},{257,0},{265,0},{254,0}},
        {{2,0},{32,0},{40,0},{16,0},{136,0}}
    },{
        {{105,0},{103,0},{104,0},{101,0},{102,0}},
        {{107,0},{109,0},{100,0},{101,0},{102,0}},
        {{108,0},{4,0},{40,0},{32,0},{23,0}}
    },{
        {{68,0},{189,0},{280,0},{208,0},{0,0}},
        {{58,0},{320,0},{270,0},{184,0},{6,0}},
        {{61,0},{53,0},{117,0},{137,0},{21,0}}
    },{
        {{155,0},{148,0},{150,0},{154,0},{152,0}},
        {{26,0},{25,0},{66,0},{11,0},{68,0}},
        {{26,0},{79,0},{104,0},{109,0},{157,0}}
    }
};
static const WorldFinalPick* finalLineup(){
    return state.config.type==0 ? worldFinals[Port_WorldAncient()][state.config.difficulty] : seriesFinals[state.config.type-1][state.config.difficulty];
}
static int worldFinalTeam=-1;
extern "C" void Port_WorldFinalSeed(int team){
    if(!state.active || Grand_Count() || state.config.type<0 || state.config.type>4 || team<0 || team>=TT_TEAMS)return;
    TTTeam& entry=state.team[team];
    if(entry.human)return;
    worldFinalTeam=team;
    const auto* roster=finalLineup();
    for(int i=0;i<entry.count;i++){
        entry.fighter[i]={};
        entry.fighter[i].character=roster[i].character;
        entry.fighter[i].costume=roster[i].costume;
    }
}
extern "C" int Port_Team(int);
extern "C" int Port_WorldFinalRank(int actor){
    if(state.active && state.config.type==1 && Grand_Count())
        return Grand_IsFinal() && actor>=0 && actor<Grand_Count() && !Grand_Human(actor) ? state.config.difficulty+1 : 0;
    if(!state.active || !state.match_armed ||
       worldFinalTeam<0 || actor<0 || actor>=16)return 0;
    int side=Port_Team(actor);
    return side>=0 && side<2 && state.side_team[side]==worldFinalTeam ? state.config.difficulty+1 : 0;
}
extern "C" long long Port_CharaPowerValue(int,int);
extern "C" long long Port_WorldFinalPower(int rank,long long nativePower){
    const long long floor[]={0,1000000LL,1000000000000LL,10000000000000LL};
    return rank>=1 && rank<=3 && nativePower<floor[rank]?floor[rank]:nativePower;
}

#include <cmath>
#include <climits>
/* Real reference profiles scale strength by the square root of power. */
extern "C" long long world_final_factor(int rank,long long power,int mode){
    double factor=1024.0;
    if(mode==3 && power>0)
        factor*=std::sqrt(double(Port_WorldFinalPower(rank,power))/double(power));
    return factor>=double(LLONG_MAX)?LLONG_MAX:(long long)(factor+0.5);
}
