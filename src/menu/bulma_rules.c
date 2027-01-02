#include "common.h"
#include "battle/btl_char_member.h"
#include "sys/math3d.h"

extern int Port_Setting(const char *,int), Port_StoryActive(void), Port_NetActive(void);
extern int Port_ScenarioActive(void), Port_TagTourActive(void), Grand_Count(void);
extern int Port_FighterObjId(int), BtlCharApi_GetHp(int), BtlCharApi_GetChara(int);
extern int BtlChar_GetCount(void), BtlSeq_GetState(void), BtlAct_GetCurrent(void *);
extern void BtlCharApi_GetPos(int,Vec4 *), Port_TeamShotPlace(int,Vec4 *,Vec4 *);
extern void Port_StoryCommitSampledRoot(int), BtlAct_Request(void *,int), BtlChar_ClearFlag(void *,int);
extern BtlMemberChr *BtlChar_Get(int);
extern int BtlCtrl_UseTechnique(int,int), BtlAct_GetTechniqueAction(void *,int);
extern int Rand_Range(int), Port_FusionConsumedActor(int), gPortTarget[];
extern void Port_RulesView(int,int,int,int,const int*,const int*,const int*,int);
extern void Port_Dbg3(const char *,int,int,int,int);

extern int BtlSuper_GetDamage(void*,int,int,int);
static int castHit,judged;
static int eligible, rules, initialized, count, guest=-1,marked=-1, castTarget=-1;
static int billTime,swapTime,castTicks,team[16],names[16],health[16], stamp;
extern int __real_Port_ExtraSetup(int,int,int,int,int,int),__real_Port_FightExtras(void);
extern int __real_Port_FightTeam(int),__real_Port_FightChara(int),__real_Port_FightCostume(int);
extern int __real_Port_FightLevel(int),__real_Port_FightMember(int);
extern int __real_Port_StoryTeam(int,int),__real_Port_IsEnemy(int,int);

static void publish(void){
    Port_RulesView(rules,marked,billTime,swapTime,team,names,health,count);
}
int __wrap_Port_ExtraSetup(int mode,int a,int b,int split,int replay,int script){
    eligible=rules=initialized=count=castTicks=0;
    guest=marked=castTarget=-1;
    publish();
    int result=__real_Port_ExtraSetup(mode,a,b,split,replay,script);
    eligible=mode==0 && !replay && !script && !Port_NetActive() && !Port_StoryActive() &&
        !Port_ScenarioActive() && !Port_TagTourActive() && !Grand_Count();
    if(eligible)rules=Port_Setting("bulma_rules",0)&(Port_Setting("bulma_codes",0)>>2)&3;
    return result;
}
int __wrap_Port_FightExtras(void){
    int extra=__real_Port_FightExtras();
    if((rules&1) && extra>=0 && extra<13){
        for(int k=0;k<extra;k++)if(__real_Port_FightTeam(k)>1)return extra;
        guest=2+extra;
        return extra+1;
    }
    return extra;
}
int __wrap_Port_FightTeam(int k){return guest>=2 && k==guest-2 ? 0 : __real_Port_FightTeam(k);}
int __wrap_Port_FightChara(int k){return guest>=2 && k==guest-2 ? 60 : __real_Port_FightChara(k);}
int __wrap_Port_FightCostume(int k){return guest>=2 && k==guest-2 ? 0 : __real_Port_FightCostume(k);}
int __wrap_Port_FightLevel(int k){return guest>=2 && k==guest-2 ? 0 : __real_Port_FightLevel(k);}
int __wrap_Port_FightMember(int k){return guest>=2 && k==guest-2 ? -1 : __real_Port_FightMember(k);}
int BulmaGuest(int actor){return guest>=2 && actor==guest;}
int __wrap_Port_StoryTeam(int actor,int original){
    if(BulmaGuest(actor))return 15;
    if(initialized && actor>=0 && actor<count && (rules&2))return team[actor];
    return __real_Port_StoryTeam(actor,original);
}
int BulmaGuestOpponent(int a,int b){
    return a==guest && castTicks && b==castTarget;
}
int BulmaTechniqueDamage(void *victim,int damage,int flags,int attacker){
    BtlMemberChr *actor=victim;
    if(!BulmaGuest(attacker))return BtlMember_Damage(actor,damage,flags);
    if(!castTicks||judged||actor->side!=castTarget)return 0;
    int old=BtlCharApi_GetHp(Port_FighterObjId(castTarget));
    int result=BtlMember_Damage(actor,damage,flags);
    int after=BtlCharApi_GetHp(Port_FighterObjId(castTarget));
    if(after<old){castHit=1;Port_Dbg3("Bills confirmed hit: target/before/after/tick",castTarget,old,after,stamp);}
    return result;
}
int __wrap_Port_IsEnemy(int a,int b){
    if(BulmaGuest(a)||BulmaGuest(b))return BulmaGuestOpponent(a,b);
    return __real_Port_IsEnemy(a,b);
}
static void transfer(int by,int to){
    if((rules&1) && initialized && !castTicks && by>=0 && by<count && marked==by && to>=0 && to<count && to!=by && team[to]!=team[by]){
        marked=to;
        Port_Dbg3("Bills transfer: from/to/remaining/tick",by,to,billTime,stamp);
        publish();
    }
}
extern void __real_Port_StoryAttackContact(int,int,int),__real_Port_BeamLog(int,int,int);
extern int __real_BtlCtrl_UseTechnique(int,int),__real_Port_ReviveCpuHold(int);
void __wrap_Port_StoryAttackContact(int by,int to,int kind){
    transfer(by,to);
    __real_Port_StoryAttackContact(by,to,kind);
}
void __wrap_Port_BeamLog(int owner,int victim,int primary){
    /* Candidate intersection is logged before dodge/guard resolution; it is not a confirmed hit. */
    __real_Port_BeamLog(owner,victim,primary);
}
/* Confirmed health loss (BtlMember_Damage): the mark passes to the fighter who was hit. */
void BulmaCombatContact(int by,int to){transfer(by,to);}
int __wrap_Port_ReviveCpuHold(int i){return BulmaGuest(i) || __real_Port_ReviveCpuHold(i);}
int __wrap_BtlCtrl_UseTechnique(int i,int slot){
    if(BulmaGuest(i) && !(castTicks==120 && slot==4))return 0;
    return __real_BtlCtrl_UseTechnique(i,slot);
}
static int pickMark(void){
    int choices[16], n=0;
    for(int i=0;i<count;i++)if(health[i]>0 && !Port_FusionConsumedActor(i))choices[n++]=i;
    return n?choices[Rand_Range(n)]:-1;
}
static void rotate(void){
    /* Swap a random pair across sides. Place a downed actor in the draw on
       exactly the same footing as everyone else. Actor slots and HP never move. */
    int left[16],right[16],nl=0,nr=0;
    for(int slot=0;slot<count;slot++){if(team[slot]==0)left[nl++]=slot;else right[nr++]=slot;}
    if(nl<1||nr<1)return;
    int a=left[Rand_Range(nl)],b=right[Rand_Range(nr)];
    team[a]=1;team[b]=0;
    for(int i=0;i<count;i++){
        int old=gPortTarget[i];
        if(health[i]<=0 || Port_FusionConsumedActor(i))continue;
        if(old>=0 && old<count && team[old]!=team[i] && health[old]>0 && !Port_FusionConsumedActor(old))continue;
        int target=-1;float near=0;
        Vec4 here;BtlCharApi_GetPos(Port_FighterObjId(i),&here);
        for(int j=0;j<count;j++)if(team[i]!=team[j] && health[j]>0 && !Port_FusionConsumedActor(j)){
            Vec4 at;BtlCharApi_GetPos(Port_FighterObjId(j),&at);
            float x=at.x-here.x,y=at.y-here.y,z=at.z-here.z,dist=x*x+y*y+z*z;
            if(target<0||dist<near){target=j;near=dist;}
        }
        if(target>=0){gPortTarget[i]=target;Port_Dbg3("Switcharoo focus: actor/old/new/team",i,old,target,team[target]);}
    }
    Port_Dbg3("Switcharoo exchange: actor/HP/actor/HP",a,health[a],b,health[b]);
}
static void placeGuest(int target,int park){
    Vec4 pos,rot={0,0,0,1};
    BtlCharApi_GetPos(Port_FighterObjId(target),&pos);
    pos.z+=park?4500.f:70.f;
    pos.y-=park?3000.f:12.f;
    rot.y=3.14159265f;
    Port_TeamShotPlace(guest,&pos,&rot);
    Port_StoryCommitSampledRoot(guest);
}
extern void BtlFacade_SetFixedCamera(Vec4 *,Vec4 *),BtlFacade_ClearFixedCamera(void);
extern float BtlCharApi_GetHeight(int),atan2f(float,float);
extern int Battle_IsSplitScreen(void);
static int cameraOwned;
static void releaseCamera(void){
    if(cameraOwned){BtlFacade_ClearFixedCamera();cameraOwned=0;}
}
static void showCast(void){
    if(Battle_IsSplitScreen())return;
    Vec4 focus,eye,angle={0,0,0,1};
    int object=Port_FighterObjId(guest);
    float h=BtlCharApi_GetHeight(object);
    if(!(h>1 && h<180))h=28;
    BtlCharApi_GetPos(object,&focus);
    focus.y-=h*.55f;
    eye=focus;eye.x+=h*1.25f;eye.z-=h*1.15f;eye.y-=h*.13f;
    angle.y=atan2f(focus.x-eye.x,focus.z-eye.z);
    angle.x=atan2f(eye.y-focus.y,h*1.7f);
    BtlFacade_SetFixedCamera(&eye,&angle);
    cameraOwned=1;
}
static void beginCast(void){
    BtlMemberChr *actor=BtlChar_Get(guest);
    if(!actor)return;
    castHit=judged=0;
    castTarget=marked;
    placeGuest(castTarget,0);
    gPortTarget[guest]=castTarget;
    BtlMemberGauge *g=BtlMember_GetActiveGauge(actor);
    g->blast=300000;g->ki=g->kiMax;g->maxPower=30000;
    castTicks=120;
    if(!BtlCtrl_UseTechnique(guest,4)){castTicks=0;billTime=30;return;}
    BtlChar_ClearFlag(actor,0xFA);BtlChar_ClearFlag(actor,0xFB);
    for(int flag=0x120;flag<=0x124;flag++)BtlChar_ClearFlag(actor,flag);
    BtlChar_ClearFlag(actor,0x11E);
    int action=BtlAct_GetTechniqueAction(actor,4);
    BtlAct_Request(actor,action);
    showCast();
    Port_Dbg3("Bills ultimate: actor/target/slot/action",guest,castTarget,4,action);
}
void BulmaTick(void){
    if(!rules||!eligible)return;
    if(!initialized){
        count=BtlChar_GetCount()-(guest>=2);
        if(count<2||count>14){rules=0;count=0;publish();return;}
        for(int i=0;i<count;i++){
            team[i]=i<2?i:__real_Port_FightTeam(i-2);
            if(team[i]<0||team[i]>1){rules=0;count=0;publish();return;}
            names[i]=BtlCharApi_GetChara(Port_FighterObjId(i));
        }
        if(count<4)rules&=~2;
        if(guest<2)rules&=~1;
        initialized=1;billTime=600;swapTime=900;stamp=0;
    }
    int alive=0;
    for(int i=0;i<count;i++){
        health[i]=BtlCharApi_GetHp(Port_FighterObjId(i));
        if(health[i]>0&&!Port_FusionConsumedActor(i))alive|=1<<team[i];
    }
    if(alive!=3)return;
    stamp++;
    if(rules&1){
        if(marked<0||(!castTicks&&health[marked]<=0)){marked=pickMark();Port_Dbg3("Bills draw: actor/clock/stamp/object",marked,billTime,stamp,Port_FighterObjId(marked));}
        if(guest>=2 && marked>=0){
            if(castTicks){gPortTarget[guest]=castTarget;if(castTicks>85)showCast();else releaseCamera();if(castTicks==105 && !castHit && health[castTarget]>0){
                int damage=BtlSuper_GetDamage(BtlChar_Get(guest),4,0,0);
                int before=BtlCharApi_GetHp(Port_FighterObjId(castTarget));
                if(damage>0){BtlMember_Damage(BtlChar_Get(castTarget),damage,0x2000100);judged=1;}
                Port_Dbg3("Bills judgement: target/before/after/base",castTarget,before,BtlCharApi_GetHp(Port_FighterObjId(castTarget)),damage);
            }
            if(--castTicks==0){marked=pickMark();billTime=600;}}
            else{placeGuest(marked,1);if(--billTime<=0)beginCast();}
        }
    }
    if((rules&2) && --swapTime<=0){rotate();swapTime=900;}
    publish();
}
void BulmaHide(void){releaseCamera();Port_RulesView(0,-1,0,0,team,names,health,0);}

int BulmaRotating(void){return initialized && (rules&2);}

void BulmaEnd(void){BulmaHide();eligible=initialized=rules=count=0;guest=marked=castTarget=-1;castTicks=0;}
