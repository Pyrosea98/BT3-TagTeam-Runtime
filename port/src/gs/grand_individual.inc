#include "../../include/grand_individual.h"
#define GRAND_IDS 2048 /* all character ids (stock, natives, Beta 2.5, Multiverse, Super Expansion) */
// The game thread owns the draw. Only the immutable bracket snapshot reaches the renderer.
enum GrandRound { GrandGroups=0, GrandSemifinal=3, GrandChampionship=4 };
static struct GrandDraw {
    int count, group, round, winner, eliminated;
    TTFighter entrants[GRAND_GROUP_MAX*(GRAND_GROUP_MAX+1)];
    int qualified[GRAND_GROUP_MAX];
    int catalog[GRAND_IDS], catalogCount, uses[GRAND_IDS];
    long long distances[GRAND_IDS];
    unsigned seed;
} grand;
static std::atomic<int> grandCountView{0};
extern "C" void Grand_Configure(int rivals){
    memset(&grand,0,sizeof(grand));
    grand.count=rivals>=1 && rivals<GRAND_GROUP_MAX?rivals+1:0;
    grand.winner=-1;grandCountView.store(grand.count,std::memory_order_release);
}
extern "C" int Grand_Count(){return grandCountView.load(std::memory_order_acquire);}
extern "C" int Grand_IsFinal(){return grand.round==GrandChampionship;}
extern "C" int Grand_Round(){return grand.round;}
extern "C" int Grand_Eliminated(){return grand.eliminated;}
static int grand_id(int slot){
    if(grand.round==GrandChampionship)return slot==0?grand.qualified[0]:grand.count*grand.count+slot;
    if(grand.round==GrandSemifinal)return grand.qualified[slot];
    return grand.group*grand.count+slot;
}
extern "C" int Grand_Human(int slot){return grand.count && slot>=0 && slot<grand.count && grand_id(slot)==0;}
extern "C" int Grand_Fighter(int slot,TTFighter *out){
    if(!out || slot<0 || slot>=grand.count)return 0;
    *out=grand.entrants[grand_id(slot)];return 1;
}
// Roster identities. A fusion owns its forms independently of its components.
#include "mod_r135_roster.h"
static int grand_family(int id){
    id=r135_twin(id);
    switch(id){
    case 0: case 1: case 2: case 3: case 4: case 5: case 6: case 7: case 8: case 9: case 10: case 11: case 20: case 57: case 161: case 231: case 232: case 302: case 303: case 304: case 305: return 0;
    case 13: case 14: case 15: case 16: case 17: case 18: case 19: case 21: case 72: case 159: case 160: case 163: case 182: case 281: case 284: return 13;
    case 22: case 23: case 167: return 22;
    case 12: case 29: case 30: case 31: case 32: case 33: case 34: case 35: case 36: case 37: case 38: case 122: case 170: case 244: case 306: case 307: case 308: case 309: case 310: case 318: return 12;
    case 39: case 40: case 41: case 42: case 43: case 44: case 45: case 312: case 313: return 39;
    case 46: case 47: case 81: return 46;
    case 48: case 49: case 50: return 48;
    case 51: case 52: case 59: case 149: case 166: case 215: case 220: case 221: case 222: case 223: return 51;
    case 53: case 54: case 110: return 53;
    case 224: case 225: case 226: case 229: case 230: case 234: case 235: case 238: case 239: case 241: return 224;
    case 214: case 216: case 218: case 219: return 214;
    case 140: case 141: case 142: case 143: case 272: case 311: return 140;
    case 112: case 113: case 114: case 115: case 116: case 117: case 291: case 292: case 293: case 294: return 112;
    case 64: case 65: case 181: return 64;
    case 66: case 67: return 66;
    case 77: case 78: return 77;
    case 82: case 83: return 82;
    case 91: case 92: case 93: case 94: case 95: case 96: case 295: return 91;
    case 97: case 296: case 297: case 298: case 299: return 97;
    case 71: case 228: return 71;
    case 105: case 106: case 107: case 108: return 105;
    case 73: case 176: case 199: case 314: case 315: case 329: return 73;
    case 118: case 119: return 118;
    case 260: case 287: case 289: return 260;
    case 123: case 124: return 123;
    case 126: case 127: case 128: return 126;
    case 129: case 130: return 129;
    case 131: case 132: case 133: case 267: return 131;
    case 135: case 136: return 135;
    case 269: case 286: case 290: return 269;
    case 137: case 138: return 137;
    case 146: case 147: return 146;
    case 213: case 245: return 213;
    case 178: case 282: case 283: return 178;
    case 183: case 300: return 183;
    case 190: case 328: return 190;
    case 63: case 186: return 63;
    case 101: case 144: return 101;
    default: return id;
    }
}

static unsigned grand_random(unsigned count){
    grand.seed=1664525u*grand.seed+1013904223u;
    return (grand.seed>>8)%count;
}
// Draw a family first, then one eligible form from that family.
static int grand_pick(const bool *used,const bool *reserved){
    int forms[GRAND_IDS]={}, counts[GRAND_IDS]={}, families[GRAND_IDS], size=0;
    long long bestDistance=LLONG_MAX;int bestUses=INT_MAX;
    for(int i=0;i<grand.catalogCount;i++){
        const int id=grand.catalog[i], family=grand_family(id);
        if(used[family] || (reserved && reserved[family]))continue;
        const long long distance=grand.distances[i];int uses=grand.uses[family];
        if(distance>bestDistance || (distance==bestDistance && uses>bestUses))continue;
        if(distance<bestDistance || uses<bestUses){
            size=0;memset(counts,0,sizeof counts);bestDistance=distance;bestUses=uses;
        }
        if(!counts[family])families[size++]=family;
        if(!grand_random(++counts[family]))forms[family]=id;
    }
    return size?forms[families[grand_random(size)]]:-1;
}
static bool grand_fill_group(){
    bool used[GRAND_IDS]={},reserved[GRAND_IDS]={};
    const int n=grand.count, offset=grand.group*n;
    for(int i=0;i<grand.group;i++)
        used[grand_family(grand.entrants[grand.qualified[i]].character)]=true;
    for(int i=1;i<n;i++)reserved[grand_family(grand.entrants[n*n+i].character)]=true;
    if(!grand.group)used[grand_family(grand.entrants[0].character)]=true;
    for(int slot=grand.group?0:1;slot<n;slot++){
        int id=grand_pick(used,reserved);
        if(id<0)id=grand_pick(used,nullptr);
        if(id<0)return false;
        ++grand.uses[grand_family(id)];
        used[grand_family(id)]=true;
        grand.entrants[offset+slot].character=id;
    }
    return true;
}
extern "C" void Grand_Seed(const int *catalog,int count,unsigned seed){
    if(grand.count<2 || !catalog || count<1 || count>GRAND_IDS){Grand_Configure(0);return;}
    const int guests[3][4]={{55,25,27,23},{14,39,31,23},{2,32,40,16}};
    const int level=state.config.difficulty;
    grand.entrants[0]=state.team[0].fighter[0];
    for(int slot=1;slot<grand.count;slot++){
        int index=slot-1;
        int id=index<5 ? seriesFinals[0][1][index].character : guests[level][index-5];
        if(index==0 && level==2)id=136;
        TTFighter& finalist=grand.entrants[grand.count*grand.count+slot];
        finalist={};finalist.character=id;
    }
    grand.seed=seed;
    for(int i=0;i<count;i++)if(catalog[i]>=0 && catalog[i]<GRAND_IDS && catalog[i]!=164){
        long long d=tournament_distance(Port_CharaPowerValue(catalog[i],0),level);
        if(d==LLONG_MAX)continue;
        grand.distances[grand.catalogCount]=d;
        grand.catalog[grand.catalogCount++]=catalog[i];
    }
    if(!grand_fill_group()){Grand_Configure(0);return;}
    fprintf(stderr,"bt3: individual draw %d groups x %d participants\n",grand.count,grand.count);
}
// Returns the native result flag for the battle wrapper. The actual winning slot stays here.
extern "C" int Grand_CheckAlive(int alive){
    if(!grand.count)return 0;
    if(Grand_Human(0) && !(alive&1)){grand.eliminated=1;fprintf(stderr,"bt3: individual player eliminated, survivors mask %x, tournament ends\n",alive);return 2;}
    if(alive && !(alive&(alive-1))){
        int slot=0;while(!(alive&(1<<slot)))slot++;
        grand.winner=slot;
        fprintf(stderr,"bt3: individual survivor group %d slot %d entrant %d\n",grand.group,slot,grand_id(slot));
        return slot==0?1:2;
    }
    return alive?0:2; // Simultaneous CPU elimination replays this group.
}
extern "C" int Grand_Advance(){
    if(grand.eliminated)return -1;
    if(grand.winner<0)return 0;
    if(grand.round==GrandChampionship)return Grand_Human(grand.winner)?1:-1;
    if(grand.round==GrandSemifinal){
        grand.qualified[0]=grand_id(grand.winner);
        // Keep the semifinal winner and the authored final whenever their families differ.
        bool used[GRAND_IDS]={},fixed[GRAND_IDS]={};
        used[grand_family(grand.entrants[grand.qualified[0]].character)]=true;
        for(int slot=1;slot<grand.count;slot++)
            fixed[grand_family(grand.entrants[grand.count*grand.count+slot].character)]=true;
        for(int slot=1;slot<grand.count;slot++){
            auto &fighter=grand.entrants[grand.count*grand.count+slot];
            if(used[grand_family(fighter.character)]){
                int replacement=grand_pick(used,fixed);
                if(replacement<0)replacement=grand_pick(used,nullptr);
                if(replacement<0)return -1;
                fighter={};fighter.character=replacement;
            }
            used[grand_family(fighter.character)]=true;
        }
        grand.round=GrandChampionship;grand.winner=-1;
        return 0;
    }
    grand.qualified[grand.group]=grand_id(grand.winner);
    grand.winner=-1;
    if(++grand.group==grand.count){grand.round=GrandSemifinal;grand.group=0;}
    else {
        while(grand.group<grand.count){
            if(!grand_fill_group())return -1;
            int best=0;long long power=-1;
            for(int slot=0;slot<grand.count;slot++){
                const auto &fighter=grand.entrants[grand.group*grand.count+slot];
                long long value=Port_CharaPowerValue(fighter.character,fighter.costume);
                if(value>power){power=value;best=slot;}
            }
            grand.qualified[grand.group]=grand.group*grand.count+best;
            fprintf(stderr,"bt3: individual CPU group %d resolved, survivor %d power %lld\n",grand.group,best,power);
            ++grand.group;
        }
        grand.round=GrandSemifinal;grand.group=0;
    }
    return 0;
}
extern "C" void Grand_View(GrandGroupView *out){
    out->count=grand.count;out->group=grand.group;out->round=grand.round;
    out->winner=grand.winner;out->eliminated=grand.eliminated;
    for(int i=0;i<grand.count;i++)Grand_Fighter(i,&out->fighter[i]);
}
