# 1 "/tmp/bulma-ref/src/menu/bulma_rules.c"
# 1 "<built-in>" 1
# 1 "<built-in>" 3
# 395 "<built-in>" 3
# 1 "<command line>" 1
# 1 "<built-in>" 2
# 1 "port/include/port_libm.h" 1




float Port_sinf(float);
float Port_cosf(float);
float Port_tanf(float);
float Port_asinf(float);
float Port_acosf(float);
float Port_atanf(float);
float Port_sqrtf(float);
float Port_floorf(float);
float Port_ceilf(float);
float Port_fabsf(float);
float Port_expf(float);
float Port_logf(float);
float Port_atan2f(float, float);
float Port_powf(float, float);
float Port_fmodf(float, float);
double Port_pow(double, double);
# 2 "<built-in>" 2
# 1 "port/include/port_compat.h" 1
# 13 "port/include/port_compat.h"
typedef signed char s8;
typedef unsigned char u8;
typedef short s16;
typedef unsigned short u16;
typedef int s32;
typedef unsigned int u32;
typedef long long s64;
typedef unsigned long long u64;
typedef float f32;
# 3 "<built-in>" 2
# 1 "/tmp/bulma-ref/src/menu/bulma_rules.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/tmp/bulma-ref/src/menu/bulma_rules.c" 2
# 1 "include/battle/btl_char_member.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/btl_char_member.h" 2
# 1 "include/sys/math3d.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/math3d.h" 2



typedef struct Vec4 {
               float x;
               float y;
               float z;
               float w;
} Vec4;


typedef struct Quat {
               float x;
               float y;
               float z;
               float w;
} Quat;



typedef struct Mtx44 {
               float m[4][4];
} Mtx44;

void Vec3_Hermite(Vec4 *out, Vec4 *p0, Vec4 *p1, Vec4 *t0, Vec4 *t1, float t);
void Quat_SetIdentity(Quat *q);
void Quat_FromAxisAngle(Quat *out, float x, float y, float z, float angle);
void Quat_FromVectors(Quat *out, Vec4 *from, Vec4 *to, float t);
float Quat_LengthSq(Quat *q);
float Quat_Length(Quat *q);
void Quat_SlerpIdentity(Quat *out, Quat *q, float t);
float Quat_GetAngle(Quat *q);
void Quat_Conjugate(Quat *out, Quat *q);
void Quat_Inverse(Quat *out, Quat *q);
void Quat_Mul(Quat *out, Quat *a, Quat *b);
void Quat_Slerp(Quat *out, Quat *a, Quat *b, float t);
void Quat_ConjugateBy(Quat *out, Quat *q, Quat *r);
void Quat_LimitAngle(Quat *out, Quat *q, float maxAngle);
void Quat_Normalize(Quat *out, Quat *q);
u64 Quat_Pack(Quat *q);
void Quat_Unpack(Quat *out, u64 packed);
void Quat_ToMtx(Mtx44 *out, Quat *q);
void Quat_FromEuler(Quat *out, Vec4 *angles);
void Mtx_ToEuler(Vec4 *out, Mtx44 *m);
void Quat_ToEuler(Vec4 *out, Quat *q);
void Quat_FromMtx(Quat *out, Mtx44 *m);
# 6 "include/battle/btl_char_member.h" 2
# 40 "include/battle/btl_char_member.h"
typedef struct BtlMemberGauge {
               s32 health;
               s32 healthMax;
               s32 unk8;
               s32 ki;
               s32 kiMax;
               s32 blast;
               s32 blastMax;
               s32 maxPower;
               s32 variant;
               s32 unk24;
               s32 unk28;
               s32 unk2C;
               s32 unk30;
               s32 fused;
} BtlMemberGauge;


typedef struct BtlMember {
               s32 chara;
               s32 costume;
               s32 present;
               s32 bonus[7];
               s32 ability[4];
               s32 cpuLevel;
               s32 aiType;
               BtlMemberGauge gauge;
               u8 unk78[0xA4 - 0x78];
} BtlMember;


typedef struct BtlMemberCombo {
               s32 damage;
               s32 hits;
               s32 timer;
               s32 newHit;
               s32 changed;
               s32 drain;
} BtlMemberCombo;


typedef struct BtlMemberQueue {
               s32 unk0;
               s32 total;
               s32 perHit;
               s32 hits;
               s32 flags;
               s32 unk14;
               s32 drainHealth;
               s32 drainHealthStep;
               s32 unk20;
               s32 drainKi;
               s32 drainKiStep;
               s32 drainFrom;
} BtlMemberQueue;


typedef struct BtlMemberChr {
                 s32 side;
                 s32 pad;
                 s32 index;
                 s32 objId;
                 u8 unk10[0x994 - 0x10];
                 s32 active;
                 s32 memberCount;
                 s32 unk99C;
                 s32 switchTarget;
                 BtlMember members[5];
                 u8 unkCD8[0xD40 - 0xCD8];
                 BtlMemberCombo combo;
                 u8 unkD58[0xD94 - 0xD58];
                 BtlMemberQueue queue;
                 u8 unkDC4[0xFE0 - 0xDC4];
                 s32 unkFE0;
                 s32 unkFE4;
                 u8 unkFE8[0x1262 - 0xFE8];
                 u8 fxBits[9];
                 u8 prevFxBits[9];
                 u8 unk1274[0x12DC - 0x1274];
                 s32 unk12DC;
                 u8 unk12E0[0x1600 - 0x12E0];
} BtlMemberChr;


typedef struct BtlMemberParam {
              s32 healthMax;
              s32 kiStart;
              s32 unk8;
              s32 blastStocks;
} BtlMemberParam;


typedef struct BtlMemberRoster {
               u8 unk0[0x30];
               BtlMemberParam * __ptr32 __uptr paramTbl;
} BtlMemberRoster;


typedef struct BtlMemberSetup {
               s32 chara;
               s32 costume;
               s32 variant;
               s32 cpuLevel;
               f32 health;
               u8 unk14[0x24 - 0x14];
               s32 bonus[8];
               s32 aiType;
               s32 ability[4];
} BtlMemberSetup;


typedef struct BtlMemberObj {
                u8 unk0[0xA24];
                s32 unkA24;
                u8 unkA28[0xC9C - 0xA28];
                u32 unkC9C;
} BtlMemberObj;


typedef struct BtlMemberPose {
               Vec4 pos;
               f32 unk10;
               f32 unk14;
               u8 unk18[0x94 - 0x18];
               f32 yaw;
} BtlMemberPose;


typedef struct BtlMemberAuraReq {
               s32 objId;
               s32 kind;
               s32 unk8;
               f32 unkC;
               f32 unk10;
               f32 unk14;
               f32 unk18;
} BtlMemberAuraReq;


typedef struct BtlMemberFx0Req {
               s32 objId;
               s32 kind;
} BtlMemberFx0Req;


typedef struct BtlMemberHitFxReq {
               Vec4 pos;
               Vec4 dir;
               s32 kind;
               s32 objId;
               s32 unk28;
} BtlMemberHitFxReq;


void BtlMember_LoadParams(BtlMemberChr *chr, s32 member, s32 init, f32 healthPct, s32 variant);
BtlMember *BtlMember_Get(BtlMemberChr *chr, s32 n);
BtlMember *BtlMember_GetActive(BtlMemberChr *chr);
BtlMember *BtlMember_FindPresent(BtlMemberChr *chr, s32 chara);
s32 BtlMember_FindPresentIndex(BtlMemberChr *chr, s32 chara);
BtlMemberGauge *BtlMember_GetGauge(BtlMemberChr *chr, s32 n);
BtlMemberGauge *BtlMember_GetActiveGauge(BtlMemberChr *chr);
s32 BtlMember_Replace(BtlMemberChr *chr, BtlMemberSetup *src);
s32 BtlMember_FindIndex(BtlMemberChr *chr, s32 chara);
void BtlMember_SetActiveIndex(BtlMemberChr *chr, s32 n);
s32 BtlMember_CountAlive(BtlMemberChr *chr);
s32 BtlMember_GetActiveIndex(BtlMemberChr *chr);
s32 BtlMember_GetSwitchTarget(BtlMemberChr *chr);
s32 BtlMember_SetSwitchTarget(BtlMemberChr *chr, s32 n);
void BtlMember_NextSwitchTarget(BtlMemberChr *chr);
void BtlMember_PrevSwitchTarget(BtlMemberChr *chr);
s32 BtlMember_Damage(BtlMemberChr *chr, s32 amount, s32 flags);
void BtlMember_AddHealth(BtlMemberChr *chr, s32 amount);
s32 BtlMember_HasHealth(BtlMemberChr *chr, s32 amount);
s32 BtlMember_AddKi(BtlMemberChr *chr, s32 amount);
s32 BtlMember_HasKi(BtlMemberChr *chr, s32 amount);
s32 BtlMember_SpendKi(BtlMemberChr *chr, s32 amount, s32 force);
s32 BtlMember_DrainKi(BtlMemberChr *chr, s32 amount);
void BtlMember_AddBlast(BtlMemberChr *chr, s32 amount);
s32 BtlMember_HasBlast(BtlMemberChr *chr, s32 amount);
void BtlMember_SubBlast(BtlMemberChr *chr, s32 amount);
void BtlMember_AddMaxPower(BtlMemberChr *chr, s32 amount);
void BtlMember_SubMaxPower(BtlMemberChr *chr, s32 amount);
void BtlMember_SetMaxPower(BtlMemberChr *chr, s32 value);
f32 BtlMember_GetHealthRatio(BtlMemberChr *chr);
f32 BtlMember_GetTeamHealthRatio(BtlMemberChr *chr);
f32 BtlMember_GetKiRatio(BtlMemberChr *chr);
s32 BtlMember_IsHealthFull(BtlMemberChr *chr);
s32 BtlMember_IsKiFull(BtlMemberChr *chr);
s32 BtlMember_IsMaxPowerFull(BtlMemberChr *chr);
s32 BtlMember_IsHealthEmpty(BtlMemberChr *chr);
s32 BtlMember_IsKiEmpty(BtlMemberChr *chr);
s32 BtlMember_IsMaxPowerEmpty(BtlMemberChr *chr);
s32 BtlMember_HasAbility(BtlMemberChr *chr, s32 n);
s32 BtlMember_HasAbilityOf(BtlMemberChr *chr, s32 member, s32 n);
s32 BtlMember_HasAnyListedAbility(BtlMemberChr *chr);
void BtlMembers_UpdateQueuedDamage(void);
void BtlChar_SetFxBit(BtlMemberChr *chr, s32 n);
void BtlChar_ClearFxBit(BtlMemberChr *chr, s32 n);
s32 BtlChar_TestFxBit(BtlMemberChr *chr, s32 n);
s32 BtlChar_TestPrevFxBit(BtlMemberChr *chr, s32 n);
s32 BtlChar_IsFxBitNew(BtlMemberChr *chr, s32 n);
s32 BtlChar_IsFxBitEnded(BtlMemberChr *chr, s32 n);
s32 BtlChar_GetHitSoundLine(s32 kind);
void BtlChar_SpawnFxBits3C(BtlMemberChr *chr);
void BtlChar_SpawnFxBits0(BtlMemberChr *chr);
void BtlChar_SpawnHitFx(BtlMemberChr *chr);
# 3 "/tmp/bulma-ref/src/menu/bulma_rules.c" 2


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
    BtlMemberChr * __ptr32 __uptr actor=victim;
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
        Vec4 here;({ __auto_type __r2l1 = (&here); __auto_type __r2l2 = (Port_FighterObjId(i)); BtlCharApi_GetPos(__r2l2, __r2l1); });
        for(int j=0;j<count;j++)if(team[i]!=team[j] && health[j]>0 && !Port_FusionConsumedActor(j)){
            Vec4 at;({ __auto_type __r2l3 = (&at); __auto_type __r2l4 = (Port_FighterObjId(j)); BtlCharApi_GetPos(__r2l4, __r2l3); });
            float x=at.x-here.x,y=at.y-here.y,z=at.z-here.z,dist=x*x+y*y+z*z;
            if(target<0||dist<near){target=j;near=dist;}
        }
        if(target>=0){gPortTarget[i]=target;Port_Dbg3("Switcharoo focus: actor/old/new/team",i,old,target,team[target]);}
    }
    Port_Dbg3("Switcharoo exchange: actor/HP/actor/HP",a,health[a],b,health[b]);
}
static void placeGuest(int target,int park){
    Vec4 pos,rot={0,0,0,1};
    ({ __auto_type __r2l5 = (&pos); __auto_type __r2l6 = (Port_FighterObjId(target)); BtlCharApi_GetPos(__r2l6, __r2l5); });
    pos.z+=park?0x8ca000p-11f:0x8c0000p-17f;
    pos.y-=park?0xbb8000p-12f:0xc00000p-20f;
    rot.y=0xc90fdap-22f;
    Port_TeamShotPlace(guest,&pos,&rot);
    Port_StoryCommitSampledRoot(guest);
}
extern void BtlFacade_SetFixedCamera(Vec4 *,Vec4 *),BtlFacade_ClearFixedCamera(void);
extern float BtlCharApi_GetHeight(int),Port_atan2f(float,float);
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
    focus.y-=h*0x8cccccp-24f;
    eye=focus;eye.x+=h*0xa00000p-23f;eye.z-=h*0x933333p-23f;eye.y-=h*0x851eb8p-26f;
    angle.y=Port_atan2f(focus.x-eye.x,focus.z-eye.z);
    angle.x=Port_atan2f(eye.y-focus.y,h*0xd99999p-23f);
    BtlFacade_SetFixedCamera(&eye,&angle);
    cameraOwned=1;
}
static void beginCast(void){
    BtlMemberChr * __ptr32 __uptr actor=BtlChar_Get(guest);
    if(!actor)return;
    castHit=judged=0;
    castTarget=marked;
    placeGuest(castTarget,0);
    gPortTarget[guest]=castTarget;
    BtlMemberGauge * __ptr32 __uptr g=BtlMember_GetActiveGauge(actor);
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
        if(marked<0||(!castTicks&&health[marked]<=0)){marked=pickMark();({ __auto_type __r2l7 = (Port_FighterObjId(marked)); __auto_type __r2l8 = (stamp); __auto_type __r2l9 = (billTime); __auto_type __r2l10 = (marked); __auto_type __r2l11 = ("Bills draw: actor/clock/stamp/object"); Port_Dbg3(__r2l11, __r2l10, __r2l9, __r2l8, __r2l7); });}
        if(guest>=2 && marked>=0){
            if(castTicks){gPortTarget[guest]=castTarget;if(castTicks>85)showCast();else releaseCamera();if(castTicks==105 && !castHit && health[castTarget]>0){
                int damage=({ __auto_type __r2l12 = (BtlChar_Get(guest)); BtlSuper_GetDamage(__r2l12, 4, 0, 0); });
                int before=BtlCharApi_GetHp(Port_FighterObjId(castTarget));
                if(damage>0){({ __auto_type __r2l13 = (damage); __auto_type __r2l14 = (BtlChar_Get(castTarget)); BtlMember_Damage(__r2l14, __r2l13, 0x2000100); });judged=1;}
                ({ __auto_type __r2l15 = (damage); __auto_type __r2l16 = (BtlCharApi_GetHp(Port_FighterObjId(castTarget))); __auto_type __r2l17 = (before); __auto_type __r2l18 = (castTarget); __auto_type __r2l19 = ("Bills judgement: target/before/after/base"); Port_Dbg3(__r2l19, __r2l18, __r2l17, __r2l16, __r2l15); });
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
