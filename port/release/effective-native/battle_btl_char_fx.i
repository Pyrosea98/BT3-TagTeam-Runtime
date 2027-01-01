# 1 "/tmp/mega-install13/src/battle/btl_char_fx.c"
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
# 1 "/tmp/mega-install13/src/battle/btl_char_fx.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/tmp/mega-install13/src/battle/btl_char_fx.c" 2

# 1 "port/include/plat_beta8.h" 1






int Port_Beta8CostumeSelectable(int,int);
int Port_Beta8NextCostume(int,int,int,int);
int Port_Beta8CostumeCount(int chara,int *costume);
int Port_Beta8FileId(int chara, int costume, int damaged, int kind);

int Port_Beta8VoiceFileId(int chara,int language);
int Port_Beta8ResolveFile(int chara,int costume,int damaged,int kind,int stock_id);
int Port_Beta8CharacterForModel(int file_id);
int Port_Beta8PortraitFileId(int chara,int costume);
int Port_Beta8PortraitResolve(int chara,int costume,int legacy_id);
int Port_Beta8HasCharacter(int chara);
int Port_Beta8HasEntry(int chara);
int Port_Beta8SizeClass(int chara,int costume);
int Port_Beta8HasParam(int chara);
int Port_Beta8IsTransform(int source, int target);
int Port_Beta8IsAnyTransform(int target);
int Port_Beta8MemberFileId(int chara,int side);
void *Port_Beta8LoadSmallPortrait(int chara,int costume);
void Port_Beta8FreeSmallPortrait(void *data);
void *Port_Beta8LoadChipBundle(int chara);
void Port_Beta8FreeChipBundle(void *data);
int Port_Beta8StockAlias(int chara);
void Port_Beta8PowerIdentity(int *chara,int *costume);
int Port_Beta8FormAllowed(int base,int costume,int target);
int Port_Beta8FormList(int id, int *out, int max);
int Port_Beta8PatchFormParam(int chara, void *param);
int Port_Beta8FormTarget(int source, int target);
int Port_Beta8FormSlotTarget(int source, int slot, int target);
int Port_Beta8FusionResult(int source, int scost, int partner, int pcost, int result);
int Port_Beta8FusionStockId(int chara);
int Port_Beta8FusionPartnerAlias(int stock);
int Port_Beta8AppendSelectForms(int chara,int *forms,int count,int capacity);
void Port_Beta8PatchPowerText(void *section);
void Port_Beta8ApplyMemberStats(void *rows,int count);
int Port_Beta8UsesMemberStats(int chara);
int Port_Beta8EffectTier(int chara);
float Port_Beta8AuraMultiplier(int chara);
void Port_Beta8ChargeReset(void);
float Port_Beta8ChargeUpdate(int player,int obj,int chara,int charging);
float Port_Beta8ChargeScale(int obj);
int Port_Beta8Ssj4Object(int obj);
void Port_Beta8Ssj4Load(int obj,int chara,void*param);
void Port_Beta8Ssj4TraceAura(int obj,int flags);
int Port_Beta8CostumeIdentity(int,int);
int Port_Beta8SelectFormOwner(int);
int Port_Beta8HasFormPolicy(int,int);
void Port_Beta8PatchCostumeFormParam(int,int,void*);
int Port_Beta8CostumeFormTarget(int,int,int);
int Port_Beta8FormSlotTargetForCostume(int,int,int,int);
int Port_Beta8TransformCostume(int,int,int);

const char *Port_Beta8DragonName(int);
void Port_Beta8PatchDragonNames(void*);
int Port_Beta8ExtraFormField(int,int,int,int);
# 4 "/tmp/mega-install13/src/battle/btl_char_fx.c" 2
# 1 "port/include/mega_power_fx.inc" 1

extern long long Port_CharaPowerValue(int,int);
extern int BtlCharApi_GetCostume(int),Port_NetActive(void),BattleReplay_IsActive(void);
static int FxPowerBand(long long p){
 if(p>=1000000000000000000LL)return 5;
 if(p>=100000000000000000LL)return 4;
 if(p>=1000000000000000LL)return 3;
 if(p>=100000000000000LL)return 2;
 return p>=10000000000000LL;
}
static int FxActive(int obj,int c){
 if(obj<0||c<0||Port_NetActive()||BattleReplay_IsActive())return 0;
 return FxPowerBand(Port_CharaPowerValue(c,BtlCharApi_GetCostume(obj)));
}

static int FxShakeBand(int obj,int c){
 int t=Port_Beta8EffectTier(c),b=FxActive(obj,c);
 int floor=t==2?5:t==1?2:0;
 return b>floor?b:floor;
}
static float FxShake(int b,int burst){
 static const float sustained[6]={0xc00000p-23f,0xc00000p-23f,0x800000p-22f,0xa00000p-22f,0xc00000p-22f,0xe00000p-22f};
 static const float instant[6]={0x0p0f,0x800000p-23f,0xc00000p-23f,0x800000p-22f,0xa00000p-22f,0xc00000p-22f};
 return burst?instant[b]:sustained[b];
}
static float FxAura(int obj,int c){
 static const float scale[6]={0x800000p-23f,0x8cccccp-23f,0x999999p-23f,0xacccccp-23f,0xb99999p-23f,0xc00000p-23f};
 float special=Port_Beta8AuraMultiplier(c),general=scale[FxActive(obj,c)];
 return special>general?special:general;
}
# 5 "/tmp/mega-install13/src/battle/btl_char_fx.c" 2
extern s32 BtlCharApi_GetChara(s32);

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
# 8 "/tmp/mega-install13/src/battle/btl_char_fx.c" 2

# 1 "include/battle/battle_setup.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/battle_setup.h" 2
# 1 "include/battle/battle.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/battle.h" 2
# 76 "include/battle/battle.h"
enum {
    BTL_MODE_VERSUS = 0,
    BTL_MODE_SCRIPT = 1,
    BTL_MODE_2 = 2,
    BTL_MODE_POOL = 3,
    BTL_MODE_4 = 4,
    BTL_MODE_5 = 5,
    BTL_MODE_TRAINING = 6,
    BTL_MODE_DEMO = 7,
    BTL_MODE_8 = 8,
    BTL_MODE_9 = 9
};
# 116 "include/battle/battle.h"
typedef struct BtlClock {
               u32 ticks;
               s16 hours;
               s16 minutes;
               s16 seconds;
               s16 ms;
               s16 timeLeft;
               s16 unkE;
} BtlClock;


typedef struct BattleItemSet {
               u16 id[8];
} BattleItemSet;


typedef struct BattleMember {
               s32 chara;
               s32 costume;
               s32 variant;
               s32 cpuLevel;
               f32 health;
               BattleItemSet items;
               s32 bonus[8];

               s32 aiType;

               s32 ability[4];
               void * __ptr32 __uptr data;

               void * __ptr32 __uptr buf[2];
} BattleMember;


typedef struct BattleForm {
               s32 chara;
               s32 costume;
               s32 variant;
} BattleForm;


typedef struct BattleCharaBits {
               u64 bits[8];
} BattleCharaBits;


typedef struct BattleSide {
                s32 memberCount;
                BattleMember members[5];
                s32 lead;
                s32 unk1FC;
                s32 unk200;
                s32 pad;
                s32 control;
                s32 unk20C;
                BattleCharaBits charaBits;
                BattleForm startForm;
                BattleForm form;
                s32 objId;
                s32 modelSlot;
} BattleSide;


typedef struct BattleRule {
               s32 mode;
               s32 bgm;
               s32 timeLimit;
               s32 announcer;
               s32 unk10;
               s32 stage;
               s32 unk18;
               s32 screenMode;
               s32 curStage;
} BattleRule;


typedef struct BattleOption {
               s32 isSet;
               s32 optA[2];
               s32 optB[2];
               s32 unk14;
               u8 unk18[0x78];
} BattleOption;


typedef struct BattleSetup {
                u8 magic[4];
                s32 version;
                BattleRule rule;
                BattleOption option;
                s32 script;
                BattleSide sides[2];
                s32 unk5A0;
                s32 unk5A4;
} BattleSetup;


typedef struct BattleMemberPool {
               s32 cur;
               s32 count;
               BattleMember members[50];
} BattleMemberPool;



typedef struct BattleResult {
               s32 winner;
               s32 reason;
               s32 unk8;
               s32 unkC;
               u64 eventSummary;
               s32 frames;
               s32 unk1C[2];
               s32 unk24[2];
               f32 health[2];
               BtlClock clock;
               s32 unk44;
} BattleResult;


typedef struct BattleEventSet {
               u64 now[2];
               u64 prev[2];
               u64 held[2];
} BattleEventSet;


typedef struct BattleEvents {
               s32 script;
               s32 unk4;
               BattleEventSet set[2];
               s32 interrupt;
               s32 waitFlag;
} BattleEvents;


typedef struct BattleWork {
                 BattleSetup setup;
                 BattleMemberPool pool;
                 BattleResult result;
                 BattleEvents events;
                 u64 flags;
                 s32 running;
                 s32 unk19FC;
} BattleWork;


BattleWork *Battle_GetWork(void);
BattleSetup *Battle_GetSetup(void);
BattleResult *Battle_GetResult(void);
BattleEvents *Battle_GetEventWork(void);
BattleMemberPool *Battle_GetWork5A8(void);

s32 Battle_IsSplitScreen(void);
s32 Battle_GetMode(void);

s32 Battle_Restart(void);
s32 Battle_Init(void);
s32 Battle_Term(void);
s32 Battle_Update(void);
s32 Battle_Draw(void);
s32 Battle_DrawSplit(void);
void Battle_Loop(void);
s32 Battle_Main(void);
# 6 "include/battle/battle_setup.h" 2
# 73 "include/battle/battle_setup.h"
typedef struct BtlReplayData {
                  u64 unk0[0x1A5F0 / 8];
} BtlReplayData;


typedef struct BtlReplayRec {
                  BtlReplayData data;
                  s32 flags;
} BtlReplayRec;

typedef struct BtlReplay {
                  BattleSetup setup;
                  BtlReplayData data;
                  s32 flags;
                  s32 active;
                  s32 loaded;
                  s32 unk1ABA4;
} BtlReplay;

extern BtlReplay gBattleReplay;
extern s16 gBattleTimeLimitTbl[8];

void BattleResult_CountFrame(void);
void BattleResult_Stub1291B8(void);
void BattleResult_Finish(void);
s32 BattleResult_GetFlags(void);
s32 BattleResult_GetReason(void);
u64 BattleResult_GetEventSummary(void);
BattleResult *BattleResult_GetPtr(void);
s32 BtlClock_ToSeconds(BtlClock *clock);

void BtlEvent_RaiseTimeEvents(void);
void BtlEvent_UpdateRequests(void);
void BtlEventSet_Rotate(BattleEventSet *set);
void BtlEvent_SetBit(u64 *bits, s32 n);
s32 BtlEventSet_IsNew(BattleEventSet *set, s32 n);
s32 BtlEventSet_WasRaised(BattleEventSet *set, s32 n);
void BtlEvent_ClearAll(void);
void BtlEvent_Reset(void);
void BtlEvent_Raise(s32 side, s32 ev);
s32 BtlEvent_IsNew(s32 side, s32 ev);
s32 BtlEvent_WasRaised(s32 side, s32 ev);
void BtlEvent_Update(void);
void BtlEvent_BeginInterrupt(void);
void BtlEvent_EndInterrupt(void);
void BtlEvent_SetWaitOff(s32 off);
s32 BtlEvent_IsWaitOff(void);

void BtlMember_ClampBonus(BattleMember *m, s32 wide);
void BtlMember_ApplyItems(BattleMember *m);
void BtlMember_Init(BattleMember *m, s32 chara, s32 costume, s32 variant, s32 cpuLevel, f32 health, BattleItemSet *items);

void BattleSetup_FixForMode(void);
void BattleSetup_InitCharaBits(BattleCharaBits *dst, BattleCharaBits *src);
void BattleSetup_DefaultOptions(void);
void BattleSetup_Clear(void);
void BattleReplay_ClearDataFlag(void);
void BattleSetup_SetScript(s32 script);
void BattleSetup_SetOptions(s32 optA0, s32 optA1, s32 optB0, s32 optB1);
void BattleSetup_SetOption14(s32 val);
void BattleSetup_SetRule(s32 screenMode, s32 mode, s32 bgm, s32 timeLimit, s32 announcer, s32 stage, s32 unk10);
void BattleSetup_SetSide(s32 sideNo, s32 control, s32 pad, s32 memberCount, s32 unk1FC, s32 unk200, s32 lead,
                         BattleCharaBits *bits);
void BattleSetup_SetMemberByItemIds(s32 sideNo, s32 idx, s32 chara, s32 costume, s32 variant, s32 cpuLevel,
                                    f32 health, u32 *itemIds);
void BattleSetup_SetMember(s32 sideNo, s32 idx, s32 chara, s32 costume, s32 variant, s32 cpuLevel, f32 health,
                           BattleItemSet *items);
void BattleSetup_SetPoolMember(s32 count, s32 idx, s32 chara, s32 costume, s32 variant, s32 cpuLevel, f32 health,
                               BattleItemSet *items);
void BattleSetup_Finish(void);
void BattleSetup_FinishEx(s32 wide);

BtlReplay *BattleReplay_GetBuffer(s32 *size);
s32 BattleReplay_Load(BtlReplay *buf, s32 size);
s32 BattleReplay_IsActive(void);
s32 BattleReplay_IsLoaded(void);
BtlReplayRec *BattleReplay_GetData(void);
s32 BattleReplay_TestDataFlag(void);
void BattleReplay_SetActive(s32 active);

s32 Battle_GetHumanSide(void);
s32 Battle_GetOption14(void);
s32 Battle_GetScript(void);
s32 Battle_GetTimeLimit(void);
s32 Battle_IsTimeLimitOff(void);
s32 Battle_GetAnnouncer(void);
s32 Battle_GetBgm(void);
s32 Battle_GetStartStage(void);
s32 Battle_GetStage(void);
void Battle_SetBgm(s32 bgm);
void Battle_SetStartStage(s32 stage);
void Battle_SetStage(s32 stage);
s32 Battle_IsStageChanged(void);
void Battle_ResetStage(void);
s32 Battle_GetRuleUnk10(void);

s32 BattleSide_GetOptionA(s32 side);
s32 BattleSide_GetOptionB(s32 side);
s32 BattleSide_GetPad(s32 side);
s32 BattleSide_GetControl(s32 side);
s32 BattleSide_IsCpu(s32 side);
s32 BattleSide_GetUnk200(s32 side);
s32 BattleSide_GetUnk1FC(s32 side);
s32 BattleSide_GetStartChara(s32 side);
s32 BattleSide_GetStartCostume(s32 side);
s32 BattleSide_GetStartVariant(s32 side);
s32 BattleSide_GetChara(s32 side);
void BattleSide_SetChara(s32 side, s32 chara);
s32 BattleSide_IsCharaChanged(s32 side);
void BattleSide_ResetChara(s32 side);
s32 BattleSide_GetMemberChara(s32 side, s32 idx);
s32 BattleSide_GetMemberCostume(s32 side, s32 idx);
s32 BattleSide_GetMemberVariant(s32 side, s32 idx);
s32 BattleSide_GetMemberCount(s32 side);
s32 BattleSide_GetObjId(s32 side);
s32 BattleSide_GetModelSlot(s32 side);
void BattleSide_SetObjId(s32 side, s32 objId);
void BattleSide_SetModelSlot(s32 side, s32 slot);
void BattleSide_SetForm(s32 side, s32 chara, s32 costume, s32 variant);
s32 BattleSide_IsFormChanged(s32 side);
BattleMember *BattleSide_GetMember(s32 side, s32 idx);
void BattleSide_SetMemberItems(s32 side, s32 idx, BattleItemSet *items);
s32 BattleSide_IsCharaUsable(s32 side, s32 chara);
# 10 "/tmp/mega-install13/src/battle/btl_char_fx.c" 2
extern BtlMemberChr *BtlChar_Get(s32);
extern void BtlChar_ClearFlag(BtlMemberChr*,s32);
# 1 "port/include/mod_big_beam_probe.inc" 1




# 1 "/usr/x86_64-w64-mingw32/include/stdlib.h" 1 3








# 1 "/usr/x86_64-w64-mingw32/include/corecrt.h" 1 3
# 10 "/usr/x86_64-w64-mingw32/include/corecrt.h" 3
# 1 "/usr/x86_64-w64-mingw32/include/_mingw.h" 1 3
# 10 "/usr/x86_64-w64-mingw32/include/_mingw.h" 3
# 1 "/usr/x86_64-w64-mingw32/include/_mingw_mac.h" 1 3
# 11 "/usr/x86_64-w64-mingw32/include/_mingw.h" 2 3
# 1 "/usr/x86_64-w64-mingw32/include/_mingw_secapi.h" 1 3
# 12 "/usr/x86_64-w64-mingw32/include/_mingw.h" 2 3
# 283 "/usr/x86_64-w64-mingw32/include/_mingw.h" 3
# 1 "/usr/lib/llvm-22/lib/clang/22/include/vadefs.h" 1 3
# 12 "/usr/lib/llvm-22/lib/clang/22/include/vadefs.h" 3
# 1 "/usr/x86_64-w64-mingw32/include/vadefs.h" 1 3








# 1 "/usr/x86_64-w64-mingw32/include/_mingw.h" 1 3
# 609 "/usr/x86_64-w64-mingw32/include/_mingw.h" 3
# 1 "/usr/x86_64-w64-mingw32/include/sdks/_mingw_ddk.h" 1 3
# 610 "/usr/x86_64-w64-mingw32/include/_mingw.h" 2 3
# 10 "/usr/x86_64-w64-mingw32/include/vadefs.h" 2 3




#pragma pack(push,8)
# 24 "/usr/x86_64-w64-mingw32/include/vadefs.h" 3
  typedef __builtin_va_list __gnuc_va_list;






  typedef __gnuc_va_list va_list;
# 103 "/usr/x86_64-w64-mingw32/include/vadefs.h" 3
#pragma pack(pop)
# 13 "/usr/lib/llvm-22/lib/clang/22/include/vadefs.h" 2 3
# 284 "/usr/x86_64-w64-mingw32/include/_mingw.h" 2 3
# 589 "/usr/x86_64-w64-mingw32/include/_mingw.h" 3
const char *__mingw_get_crt_info (void);
# 11 "/usr/x86_64-w64-mingw32/include/corecrt.h" 2 3




#pragma pack(push,8)
# 40 "/usr/x86_64-w64-mingw32/include/corecrt.h" 3
__extension__ typedef unsigned long long size_t;
# 50 "/usr/x86_64-w64-mingw32/include/corecrt.h" 3
__extension__ typedef long long ssize_t;






typedef size_t rsize_t;
# 67 "/usr/x86_64-w64-mingw32/include/corecrt.h" 3
__extension__ typedef long long intptr_t;
# 80 "/usr/x86_64-w64-mingw32/include/corecrt.h" 3
__extension__ typedef unsigned long long uintptr_t;
# 93 "/usr/x86_64-w64-mingw32/include/corecrt.h" 3
__extension__ typedef long long ptrdiff_t;
# 103 "/usr/x86_64-w64-mingw32/include/corecrt.h" 3
typedef unsigned short wchar_t;







typedef unsigned short wint_t;
typedef unsigned short wctype_t;





typedef int errno_t;




typedef long __time32_t;




__extension__ typedef long long __time64_t;
# 143 "/usr/x86_64-w64-mingw32/include/corecrt.h" 3
typedef __time64_t time_t;
# 435 "/usr/x86_64-w64-mingw32/include/corecrt.h" 3
struct threadlocaleinfostruct;
struct threadmbcinfostruct;
typedef struct threadlocaleinfostruct *pthreadlocinfo;
typedef struct threadmbcinfostruct *pthreadmbcinfo;
struct __lc_time_data;

typedef struct localeinfo_struct {
  pthreadlocinfo locinfo;
  pthreadmbcinfo mbcinfo;
} _locale_tstruct,*_locale_t;



typedef struct tagLC_ID {
  unsigned short wLanguage;
  unsigned short wCountry;
  unsigned short wCodePage;
} LC_ID,*LPLC_ID;




typedef struct threadlocaleinfostruct {





  int refcount;
  unsigned int lc_codepage;
  unsigned int lc_collate_cp;
  unsigned long lc_handle[6];
  LC_ID lc_id[6];
  struct {
    char *locale;
    wchar_t *wlocale;
    int *refcount;
    int *wrefcount;
  } lc_category[6];
  int lc_clike;
  int mb_cur_max;
  int *lconv_intl_refcount;
  int *lconv_num_refcount;
  int *lconv_mon_refcount;
  struct lconv *lconv;
  int *ctype1_refcount;
  unsigned short *ctype1;
  const unsigned short *pctype;
  const unsigned char *pclmap;
  const unsigned char *pcumap;
  struct __lc_time_data *lc_time_curr;

} threadlocinfo;
# 506 "/usr/x86_64-w64-mingw32/include/corecrt.h" 3
#pragma pack(pop)
# 10 "/usr/x86_64-w64-mingw32/include/stdlib.h" 2 3
# 1 "/usr/x86_64-w64-mingw32/include/corecrt_wstdlib.h" 1 3
# 15 "/usr/x86_64-w64-mingw32/include/corecrt_wstdlib.h" 3
  __attribute__ ((__dllimport__)) errno_t __cdecl _itow_s (int _Val,wchar_t *_DstBuf,size_t _SizeInWords,int _Radix);


  __attribute__ ((__dllimport__)) errno_t __cdecl _ltow_s (long _Val,wchar_t *_DstBuf,size_t _SizeInWords,int _Radix);


  __attribute__ ((__dllimport__)) errno_t __cdecl _ultow_s (unsigned long _Val,wchar_t *_DstBuf,size_t _SizeInWords,int _Radix);


  __attribute__ ((__dllimport__)) errno_t __cdecl _wgetenv_s(size_t *_ReturnSize,wchar_t *_DstBuf,size_t _DstSizeInWords,const wchar_t *_VarName);


  __attribute__ ((__dllimport__)) errno_t __cdecl _wdupenv_s(wchar_t **_Buffer,size_t *_BufferSizeInWords,const wchar_t *_VarName);
  __attribute__ ((__dllimport__)) errno_t __cdecl _i64tow_s(long long _Val,wchar_t *_DstBuf,size_t _SizeInWords,int _Radix);
  __attribute__ ((__dllimport__)) errno_t __cdecl _ui64tow_s(unsigned long long _Val,wchar_t *_DstBuf,size_t _SizeInWords,int _Radix);

  __attribute__ ((__dllimport__)) errno_t __cdecl _wmakepath_s(wchar_t *_PathResult,size_t _SizeInWords,const wchar_t *_Drive,const wchar_t *_Dir,const wchar_t *_Filename,const wchar_t *_Ext);


  __attribute__ ((__dllimport__)) errno_t __cdecl _wputenv_s(const wchar_t *_Name,const wchar_t *_Value);

  __attribute__ ((__dllimport__)) errno_t __cdecl _wsearchenv_s(const wchar_t *_Filename,const wchar_t *_EnvVar,wchar_t *_ResultPath,size_t _SizeInWords);


  __attribute__ ((__dllimport__)) errno_t __cdecl _wsplitpath_s(const wchar_t *_FullPath,wchar_t *_Drive,size_t _DriveSizeInWords,wchar_t *_Dir,size_t _DirSizeInWords,wchar_t *_Filename,size_t _FilenameSizeInWords,wchar_t *_Ext,size_t _ExtSizeInWords);
# 11 "/usr/x86_64-w64-mingw32/include/stdlib.h" 2 3
# 1 "/usr/lib/llvm-22/lib/clang/22/include/limits.h" 1 3
# 25 "/usr/lib/llvm-22/lib/clang/22/include/limits.h" 3
# 1 "/usr/x86_64-w64-mingw32/include/limits.h" 1 3





# 1 "/usr/x86_64-w64-mingw32/include/crtdefs.h" 1 3
# 7 "/usr/x86_64-w64-mingw32/include/limits.h" 2 3
# 26 "/usr/lib/llvm-22/lib/clang/22/include/limits.h" 2 3
# 12 "/usr/x86_64-w64-mingw32/include/stdlib.h" 2 3
# 26 "/usr/x86_64-w64-mingw32/include/stdlib.h" 3
#pragma pack(push,8)
# 50 "/usr/x86_64-w64-mingw32/include/stdlib.h" 3
  typedef int (__cdecl *_onexit_t)(void);
# 60 "/usr/x86_64-w64-mingw32/include/stdlib.h" 3
  typedef struct _div_t {
    int quot;
    int rem;
  } div_t;

  typedef struct _ldiv_t {
    long quot;
    long rem;
  } ldiv_t;





#pragma pack(4)
  typedef struct {
    unsigned char ld[10];
  } _LDOUBLE;
#pragma pack()



  typedef struct {
    double x;
  } _CRT_DOUBLE;

  typedef struct {
    float f;
  } _CRT_FLOAT;




  typedef struct {
    long double x;
  } _LONGDOUBLE;



#pragma pack(4)
  typedef struct {
    unsigned char ld12[12];
  } _LDBL12;
#pragma pack()
# 116 "/usr/x86_64-w64-mingw32/include/stdlib.h" 3
  extern int * __imp___mb_cur_max;




__attribute__ ((__dllimport__)) int __cdecl ___mb_cur_max_func(void);
# 143 "/usr/x86_64-w64-mingw32/include/stdlib.h" 3
  typedef void (__cdecl *_purecall_handler)(void);

  __attribute__ ((__dllimport__)) _purecall_handler __cdecl _set_purecall_handler(_purecall_handler _Handler);
  __attribute__ ((__dllimport__)) _purecall_handler __cdecl _get_purecall_handler(void);

  typedef void (__cdecl *_invalid_parameter_handler)(const wchar_t *,const wchar_t *,const wchar_t *,unsigned int,uintptr_t);
  __attribute__ ((__dllimport__)) _invalid_parameter_handler __cdecl _set_invalid_parameter_handler(_invalid_parameter_handler _Handler);
  __attribute__ ((__dllimport__)) _invalid_parameter_handler __cdecl _get_invalid_parameter_handler(void);



  __attribute__ ((__dllimport__)) extern int *__cdecl _errno(void);

  errno_t __cdecl _set_errno(int _Value);
  errno_t __cdecl _get_errno(int *_Value);

  __attribute__ ((__dllimport__)) unsigned long *__cdecl __doserrno(void);

  errno_t __cdecl _set_doserrno(unsigned long _Value);
  errno_t __cdecl _get_doserrno(unsigned long *_Value);
# 173 "/usr/x86_64-w64-mingw32/include/stdlib.h" 3
  extern __declspec(dllimport) char *_sys_errlist[1];
  extern __declspec(dllimport) int _sys_nerr;





  __attribute__ ((__dllimport__)) char ***__cdecl __p___argv(void);
  __attribute__ ((__dllimport__)) int *__cdecl __p__fmode(void);
# 191 "/usr/x86_64-w64-mingw32/include/stdlib.h" 3
  errno_t __cdecl _get_pgmptr(char **_Value);
  errno_t __cdecl _get_wpgmptr(wchar_t **_Value);
  __attribute__ ((__dllimport__)) errno_t __cdecl _set_fmode(int _Mode);
  __attribute__ ((__dllimport__)) errno_t __cdecl _get_fmode(int *_PMode);
# 282 "/usr/x86_64-w64-mingw32/include/stdlib.h" 3
  extern int * __imp___argc;



  extern char *** __imp___argv;



  extern wchar_t *** __imp___wargv;
# 322 "/usr/x86_64-w64-mingw32/include/stdlib.h" 3
  extern char *** __imp__environ;




  extern wchar_t *** __imp__wenviron;






  extern char ** __imp__pgmptr;




  extern wchar_t ** __imp__wpgmptr;




  extern unsigned int * __imp__osplatform;




  extern unsigned int * __imp__osver;




  extern unsigned int * __imp__winver;




  extern unsigned int * __imp__winmajor;




  extern unsigned int * __imp__winminor;





  errno_t __cdecl _get_osplatform(unsigned int *_Value);
  errno_t __cdecl _get_osver(unsigned int *_Value);
  errno_t __cdecl _get_winver(unsigned int *_Value);
  errno_t __cdecl _get_winmajor(unsigned int *_Value);
  errno_t __cdecl _get_winminor(unsigned int *_Value);
# 388 "/usr/x86_64-w64-mingw32/include/stdlib.h" 3
  void __cdecl __attribute__ ((__nothrow__)) exit(int _Code) __attribute__ ((__noreturn__));
  void __cdecl __attribute__ ((__nothrow__)) _exit(int _Code) __attribute__ ((__noreturn__));



  void __cdecl _Exit(int) __attribute__ ((__noreturn__));
# 402 "/usr/x86_64-w64-mingw32/include/stdlib.h" 3
  void __cdecl __attribute__ ((__noreturn__)) abort(void);




  __attribute__ ((__dllimport__)) unsigned int __cdecl _set_abort_behavior(unsigned int _Flags,unsigned int _Mask);



  int __cdecl abs(int _X);
  long __cdecl labs(long _X);


  __extension__ long long __cdecl _abs64(long long);

  extern __inline__ __attribute__((__always_inline__,__gnu_inline__)) long long __cdecl _abs64(long long x) {
    return __builtin_llabs(x);
  }


  int __cdecl atexit(void (__cdecl *)(void));


  double __cdecl atof(const char *_String);
  double __cdecl _atof_l(const char *_String,_locale_t _Locale);

  int __cdecl atoi(const char *_Str);
  __attribute__ ((__dllimport__)) int __cdecl _atoi_l(const char *_Str,_locale_t _Locale);
  long __cdecl atol(const char *_Str);
  __attribute__ ((__dllimport__)) long __cdecl _atol_l(const char *_Str,_locale_t _Locale);


  void *__cdecl bsearch(const void *_Key,const void *_Base,size_t _NumOfElements,size_t _SizeOfElements,int (__cdecl *_PtFuncCompare)(const void *,const void *));
  void __cdecl qsort(void *_Base,size_t _NumOfElements,size_t _SizeOfElements,int (__cdecl *_PtFuncCompare)(const void *,const void *));

  unsigned short __cdecl _byteswap_ushort(unsigned short _Short);
  unsigned long __cdecl _byteswap_ulong (unsigned long _Long);
  __extension__ unsigned long long __cdecl _byteswap_uint64(unsigned long long _Int64);
  div_t __cdecl div(int _Numerator,int _Denominator);
  char *__cdecl getenv(const char *_VarName) ;
  __attribute__ ((__dllimport__)) char *__cdecl _itoa(int _Value,char *_Dest,int _Radix);
  __extension__ __attribute__ ((__dllimport__)) char *__cdecl _i64toa(long long _Val,char *_DstBuf,int _Radix) ;
  __extension__ __attribute__ ((__dllimport__)) char *__cdecl _ui64toa(unsigned long long _Val,char *_DstBuf,int _Radix) ;
  __extension__ __attribute__ ((__dllimport__)) long long __cdecl _atoi64(const char *_String);
  __extension__ __attribute__ ((__dllimport__)) long long __cdecl _atoi64_l(const char *_String,_locale_t _Locale);
  __extension__ __attribute__ ((__dllimport__)) long long __cdecl _strtoi64(const char *_String,char **_EndPtr,int _Radix);
  __extension__ __attribute__ ((__dllimport__)) long long __cdecl _strtoi64_l(const char *_String,char **_EndPtr,int _Radix,_locale_t _Locale);
  __extension__ __attribute__ ((__dllimport__)) unsigned long long __cdecl _strtoui64(const char *_String,char **_EndPtr,int _Radix);
  __extension__ __attribute__ ((__dllimport__)) unsigned long long __cdecl _strtoui64_l(const char *_String,char **_EndPtr,int _Radix,_locale_t _Locale);
  ldiv_t __cdecl ldiv(long _Numerator,long _Denominator);
  __attribute__ ((__dllimport__)) char *__cdecl _ltoa(long _Value,char *_Dest,int _Radix) ;
  int __cdecl mblen(const char *_Ch,size_t _MaxCount);
  __attribute__ ((__dllimport__)) int __cdecl _mblen_l(const char *_Ch,size_t _MaxCount,_locale_t _Locale);
  __attribute__ ((__dllimport__)) size_t __cdecl _mbstrlen(const char *_Str);
  __attribute__ ((__dllimport__)) size_t __cdecl _mbstrlen_l(const char *_Str,_locale_t _Locale);
  __attribute__ ((__dllimport__)) size_t __cdecl _mbstrnlen(const char *_Str,size_t _MaxCount);
  __attribute__ ((__dllimport__)) size_t __cdecl _mbstrnlen_l(const char *_Str,size_t _MaxCount,_locale_t _Locale);
  int __cdecl mbtowc(wchar_t * __restrict__ _DstCh,const char * __restrict__ _SrcCh,size_t _SrcSizeInBytes);
  __attribute__ ((__dllimport__)) int __cdecl _mbtowc_l(wchar_t * __restrict__ _DstCh,const char * __restrict__ _SrcCh,size_t _SrcSizeInBytes,_locale_t _Locale);
  size_t __cdecl mbstowcs(wchar_t * __restrict__ _Dest,const char * __restrict__ _Source,size_t _MaxCount);
  __attribute__ ((__dllimport__)) size_t __cdecl _mbstowcs_l(wchar_t * __restrict__ _Dest,const char * __restrict__ _Source,size_t _MaxCount,_locale_t _Locale);
  int __cdecl mkstemp(char *template_name);
  int __cdecl Port_Rand(void);
  __attribute__ ((__dllimport__)) int __cdecl _set_error_mode(int _Mode);
  void __cdecl Port_Srand(unsigned int _Seed);
# 493 "/usr/x86_64-w64-mingw32/include/stdlib.h" 3
  double __cdecl __attribute__ ((__nothrow__)) strtod(const char * __restrict__ _Str,char ** __restrict__ _EndPtr);
  float __cdecl __attribute__ ((__nothrow__)) strtof(const char * __restrict__ nptr, char ** __restrict__ endptr);

  long double __cdecl __attribute__ ((__nothrow__)) strtold(const char * __restrict__ , char ** __restrict__ );


  extern double __cdecl __attribute__ ((__nothrow__))
  __strtod (const char * __restrict__ , char ** __restrict__);







  float __cdecl __mingw_strtof (const char * __restrict__, char ** __restrict__);
  double __cdecl __mingw_strtod (const char * __restrict__, char ** __restrict__);
  long double __cdecl __mingw_strtold(const char * __restrict__, char ** __restrict__);

  __attribute__ ((__dllimport__)) double __cdecl _strtod_l(const char * __restrict__ _Str,char ** __restrict__ _EndPtr,_locale_t _Locale);
  long __cdecl strtol(const char * __restrict__ _Str,char ** __restrict__ _EndPtr,int _Radix);
  __attribute__ ((__dllimport__)) long __cdecl _strtol_l(const char * __restrict__ _Str,char ** __restrict__ _EndPtr,int _Radix,_locale_t _Locale);
  unsigned long __cdecl strtoul(const char * __restrict__ _Str,char ** __restrict__ _EndPtr,int _Radix);
  __attribute__ ((__dllimport__)) unsigned long __cdecl _strtoul_l(const char * __restrict__ _Str,char ** __restrict__ _EndPtr,int _Radix,_locale_t _Locale);


  int __cdecl system(const char *_Command);

  __attribute__ ((__dllimport__)) char *__cdecl _ultoa(unsigned long _Value,char *_Dest,int _Radix) ;
  int __cdecl wctomb(char *_MbCh,wchar_t _WCh) ;
  __attribute__ ((__dllimport__)) int __cdecl _wctomb_l(char *_MbCh,wchar_t _WCh,_locale_t _Locale) ;
  size_t __cdecl wcstombs(char * __restrict__ _Dest,const wchar_t * __restrict__ _Source,size_t _MaxCount) ;
  __attribute__ ((__dllimport__)) size_t __cdecl _wcstombs_l(char * __restrict__ _Dest,const wchar_t * __restrict__ _Source,size_t _MaxCount,_locale_t _Locale) ;



  void *__cdecl calloc(size_t _NumOfElements,size_t _SizeOfElements);
  void __cdecl free(void *_Memory);
  void *__cdecl Port_Malloc(size_t _Size);
  void *__cdecl realloc(void *_Memory,size_t _NewSize);
  __attribute__ ((__dllimport__)) void *__cdecl _recalloc(void *_Memory,size_t _Count,size_t _Size);






  __attribute__ ((__dllimport__)) void __cdecl _aligned_free(void *_Memory);
  __attribute__ ((__dllimport__)) void *__cdecl _aligned_malloc(size_t _Size,size_t _Alignment);



  __attribute__ ((__dllimport__)) void *__cdecl _aligned_offset_malloc(size_t _Size,size_t _Alignment,size_t _Offset);
  __attribute__ ((__dllimport__)) void *__cdecl _aligned_realloc(void *_Memory,size_t _Size,size_t _Alignment);
  __attribute__ ((__dllimport__)) void *__cdecl _aligned_recalloc(void *_Memory,size_t _Count,size_t _Size,size_t _Alignment);
  __attribute__ ((__dllimport__)) void *__cdecl _aligned_offset_realloc(void *_Memory,size_t _Size,size_t _Alignment,size_t _Offset);
  __attribute__ ((__dllimport__)) void *__cdecl _aligned_offset_recalloc(void *_Memory,size_t _Count,size_t _Size,size_t _Alignment,size_t _Offset);





  __attribute__ ((__dllimport__)) wchar_t *__cdecl _itow(int _Value,wchar_t *_Dest,int _Radix) ;
  __attribute__ ((__dllimport__)) wchar_t *__cdecl _ltow(long _Value,wchar_t *_Dest,int _Radix) ;
  __attribute__ ((__dllimport__)) wchar_t *__cdecl _ultow(unsigned long _Value,wchar_t *_Dest,int _Radix) ;

  double __cdecl __mingw_wcstod(const wchar_t * __restrict__ _Str,wchar_t ** __restrict__ _EndPtr);
  float __cdecl __mingw_wcstof(const wchar_t * __restrict__ nptr, wchar_t ** __restrict__ endptr);
  long double __cdecl __mingw_wcstold(const wchar_t * __restrict__, wchar_t ** __restrict__);
# 574 "/usr/x86_64-w64-mingw32/include/stdlib.h" 3
  double __cdecl wcstod(const wchar_t * __restrict__ _Str,wchar_t ** __restrict__ _EndPtr);
  float __cdecl wcstof(const wchar_t * __restrict__ nptr, wchar_t ** __restrict__ endptr);


  long double __cdecl wcstold(const wchar_t * __restrict__, wchar_t ** __restrict__);

  __attribute__ ((__dllimport__)) double __cdecl _wcstod_l(const wchar_t * __restrict__ _Str,wchar_t ** __restrict__ _EndPtr,_locale_t _Locale);
  long __cdecl wcstol(const wchar_t * __restrict__ _Str,wchar_t ** __restrict__ _EndPtr,int _Radix);
  __attribute__ ((__dllimport__)) long __cdecl _wcstol_l(const wchar_t * __restrict__ _Str,wchar_t ** __restrict__ _EndPtr,int _Radix,_locale_t _Locale);
  unsigned long __cdecl wcstoul(const wchar_t * __restrict__ _Str,wchar_t ** __restrict__ _EndPtr,int _Radix);
  __attribute__ ((__dllimport__)) unsigned long __cdecl _wcstoul_l(const wchar_t * __restrict__ _Str,wchar_t ** __restrict__ _EndPtr,int _Radix,_locale_t _Locale);
  __attribute__ ((__dllimport__)) wchar_t *__cdecl _wgetenv(const wchar_t *_VarName) ;


  __attribute__ ((__dllimport__)) int __cdecl _wsystem(const wchar_t *_Command);

  __attribute__ ((__dllimport__)) double __cdecl _wtof(const wchar_t *_Str);
  __attribute__ ((__dllimport__)) double __cdecl _wtof_l(const wchar_t *_Str,_locale_t _Locale);
  __attribute__ ((__dllimport__)) int __cdecl _wtoi(const wchar_t *_Str);
  __attribute__ ((__dllimport__)) int __cdecl _wtoi_l(const wchar_t *_Str,_locale_t _Locale);
  __attribute__ ((__dllimport__)) long __cdecl _wtol(const wchar_t *_Str);
  __attribute__ ((__dllimport__)) long __cdecl _wtol_l(const wchar_t *_Str,_locale_t _Locale);

  __extension__ __attribute__ ((__dllimport__)) wchar_t *__cdecl _i64tow(long long _Val,wchar_t *_DstBuf,int _Radix) ;
  __extension__ __attribute__ ((__dllimport__)) wchar_t *__cdecl _ui64tow(unsigned long long _Val,wchar_t *_DstBuf,int _Radix) ;
  __extension__ __attribute__ ((__dllimport__)) long long __cdecl _wtoi64(const wchar_t *_Str);
  __extension__ __attribute__ ((__dllimport__)) long long __cdecl _wtoi64_l(const wchar_t *_Str,_locale_t _Locale);
  __extension__ __attribute__ ((__dllimport__)) long long __cdecl _wcstoi64(const wchar_t *_Str,wchar_t **_EndPtr,int _Radix);
  __extension__ __attribute__ ((__dllimport__)) long long __cdecl _wcstoi64_l(const wchar_t *_Str,wchar_t **_EndPtr,int _Radix,_locale_t _Locale);
  __extension__ __attribute__ ((__dllimport__)) unsigned long long __cdecl _wcstoui64(const wchar_t *_Str,wchar_t **_EndPtr,int _Radix);
  __extension__ __attribute__ ((__dllimport__)) unsigned long long __cdecl _wcstoui64_l(const wchar_t *_Str ,wchar_t **_EndPtr,int _Radix,_locale_t _Locale);


  __attribute__ ((__dllimport__)) int __cdecl _putenv(const char *_EnvString);
  __attribute__ ((__dllimport__)) int __cdecl _wputenv(const wchar_t *_EnvString);



  __attribute__ ((__dllimport__)) char *__cdecl _fullpath(char *_FullPath,const char *_Path,size_t _SizeInBytes);
  __attribute__ ((__dllimport__)) char *__cdecl _ecvt(double _Val,int _NumOfDigits,int *_PtDec,int *_PtSign) ;
  __attribute__ ((__dllimport__)) char *__cdecl _fcvt(double _Val,int _NumOfDec,int *_PtDec,int *_PtSign) ;
  __attribute__ ((__dllimport__)) char *__cdecl _gcvt(double _Val,int _NumOfDigits,char *_DstBuf) ;
  __attribute__ ((__dllimport__)) int __cdecl _atodbl(_CRT_DOUBLE *_Result,char *_Str);
  __attribute__ ((__dllimport__)) int __cdecl _atoldbl(_LDOUBLE *_Result,char *_Str);
  __attribute__ ((__dllimport__)) int __cdecl _atoflt(_CRT_FLOAT *_Result,char *_Str);
  __attribute__ ((__dllimport__)) int __cdecl _atodbl_l(_CRT_DOUBLE *_Result,char *_Str,_locale_t _Locale);
  __attribute__ ((__dllimport__)) int __cdecl _atoldbl_l(_LDOUBLE *_Result,char *_Str,_locale_t _Locale);
  __attribute__ ((__dllimport__)) int __cdecl _atoflt_l(_CRT_FLOAT *_Result,char *_Str,_locale_t _Locale);
# 637 "/usr/x86_64-w64-mingw32/include/stdlib.h" 3
unsigned long __cdecl _lrotl(unsigned long,int);
unsigned long __cdecl _lrotr(unsigned long,int);





  __attribute__ ((__dllimport__)) void __cdecl _makepath(char *_Path,const char *_Drive,const char *_Dir,const char *_Filename,const char *_Ext);
  _onexit_t __cdecl _onexit(_onexit_t _Func);



  void __cdecl perror(const char *_ErrMsg);





  __extension__ unsigned long long __cdecl _rotl64(unsigned long long _Val,int _Shift);
  __extension__ unsigned long long __cdecl _rotr64(unsigned long long Value,int Shift);






  unsigned int __cdecl _rotr(unsigned int _Val,int _Shift);
  unsigned int __cdecl _rotl(unsigned int _Val,int _Shift);


  __extension__ unsigned long long __cdecl _rotr64(unsigned long long _Val,int _Shift);
  __attribute__ ((__dllimport__)) void __cdecl _searchenv(const char *_Filename,const char *_EnvVar,char *_ResultPath) ;
  __attribute__ ((__dllimport__)) void __cdecl _splitpath(const char *_FullPath,char *_Drive,char *_Dir,char *_Filename,char *_Ext) ;
  __attribute__ ((__dllimport__)) void __cdecl _swab(char *_Buf1,char *_Buf2,int _SizeInBytes);



  __attribute__ ((__dllimport__)) wchar_t *__cdecl _wfullpath(wchar_t *_FullPath,const wchar_t *_Path,size_t _SizeInWords);
  __attribute__ ((__dllimport__)) void __cdecl _wmakepath(wchar_t *_ResultPath,const wchar_t *_Drive,const wchar_t *_Dir,const wchar_t *_Filename,const wchar_t *_Ext);


  __attribute__ ((__dllimport__)) void __cdecl _wperror(const wchar_t *_ErrMsg);

  __attribute__ ((__dllimport__)) void __cdecl _wsearchenv(const wchar_t *_Filename,const wchar_t *_EnvVar,wchar_t *_ResultPath) ;
  __attribute__ ((__dllimport__)) void __cdecl _wsplitpath(const wchar_t *_FullPath,wchar_t *_Drive,wchar_t *_Dir,wchar_t *_Filename,wchar_t *_Ext) ;


  __attribute__ ((__dllimport__)) void __cdecl _beep(unsigned _Frequency,unsigned _Duration) __attribute__ ((__deprecated__));

  __attribute__ ((__dllimport__)) void __cdecl _seterrormode(int _Mode) __attribute__ ((__deprecated__));
  __attribute__ ((__dllimport__)) void __cdecl _sleep(unsigned long _Duration) __attribute__ ((__deprecated__));
# 708 "/usr/x86_64-w64-mingw32/include/stdlib.h" 3
  char *__cdecl ecvt(double _Val,int _NumOfDigits,int *_PtDec,int *_PtSign) ;
  char *__cdecl fcvt(double _Val,int _NumOfDec,int *_PtDec,int *_PtSign) ;
  char *__cdecl gcvt(double _Val,int _NumOfDigits,char *_DstBuf) ;
  char *__cdecl itoa(int _Val,char *_DstBuf,int _Radix) ;
  char *__cdecl ltoa(long _Val,char *_DstBuf,int _Radix) ;
  int __cdecl putenv(const char *_EnvString) ;



  void __cdecl swab(char *_Buf1,char *_Buf2,int _SizeInBytes) ;


  char *__cdecl ultoa(unsigned long _Val,char *_Dstbuf,int _Radix) ;
  _onexit_t __cdecl onexit(_onexit_t _Func);





  typedef struct { __extension__ long long quot, rem; } lldiv_t;

  __extension__ lldiv_t __cdecl lldiv(long long, long long);

  __extension__ long long __cdecl llabs(long long);




  __extension__ long long __cdecl strtoll(const char * __restrict__, char ** __restrict, int);
  __extension__ unsigned long long __cdecl strtoull(const char * __restrict__, char ** __restrict__, int);


  __extension__ long long __cdecl atoll (const char *);


  __extension__ long long __cdecl wtoll (const wchar_t *);
  __extension__ char *__cdecl lltoa (long long, char *, int);
  __extension__ char *__cdecl ulltoa (unsigned long long , char *, int);
  __extension__ wchar_t *__cdecl lltow (long long, wchar_t *, int);
  __extension__ wchar_t *__cdecl ulltow (unsigned long long, wchar_t *, int);
# 766 "/usr/x86_64-w64-mingw32/include/stdlib.h" 3
#pragma pack(pop)

# 1 "/usr/x86_64-w64-mingw32/include/sec_api/stdlib_s.h" 1 3








# 1 "/usr/x86_64-w64-mingw32/include/stdlib.h" 1 3
# 10 "/usr/x86_64-w64-mingw32/include/sec_api/stdlib_s.h" 2 3





  __attribute__ ((__dllimport__)) errno_t __cdecl _dupenv_s(char **_PBuffer,size_t *_PBufferSizeInBytes,const char *_VarName);
  __attribute__ ((__dllimport__)) errno_t __cdecl _itoa_s(int _Value,char *_DstBuf,size_t _Size,int _Radix);

  __attribute__ ((__dllimport__)) errno_t __cdecl _i64toa_s(long long _Val,char *_DstBuf,size_t _Size,int _Radix);
  __attribute__ ((__dllimport__)) errno_t __cdecl _ui64toa_s(unsigned long long _Val,char *_DstBuf,size_t _Size,int _Radix);
  __attribute__ ((__dllimport__)) errno_t __cdecl _ltoa_s(long _Val,char *_DstBuf,size_t _Size,int _Radix);
  __attribute__ ((__dllimport__)) errno_t __cdecl mbstowcs_s(size_t *_PtNumOfCharConverted,wchar_t *_DstBuf,size_t _SizeInWords,const char *_SrcBuf,size_t _MaxCount);
  __attribute__ ((__dllimport__)) errno_t __cdecl _mbstowcs_s_l(size_t *_PtNumOfCharConverted,wchar_t *_DstBuf,size_t _SizeInWords,const char *_SrcBuf,size_t _MaxCount,_locale_t _Locale);
  __attribute__ ((__dllimport__)) errno_t __cdecl _ultoa_s(unsigned long _Val,char *_DstBuf,size_t _Size,int _Radix);
  __attribute__ ((__dllimport__)) errno_t __cdecl _wctomb_s_l(int *_SizeConverted,char *_MbCh,size_t _SizeInBytes,wchar_t _WCh,_locale_t _Locale);
  __attribute__ ((__dllimport__)) errno_t __cdecl wcstombs_s(size_t *_PtNumOfCharConverted,char *_Dst,size_t _DstSizeInBytes,const wchar_t *_Src,size_t _MaxCountInBytes);
  __attribute__ ((__dllimport__)) errno_t __cdecl _wcstombs_s_l(size_t *_PtNumOfCharConverted,char *_Dst,size_t _DstSizeInBytes,const wchar_t *_Src,size_t _MaxCountInBytes,_locale_t _Locale);


  __attribute__ ((__dllimport__)) errno_t __cdecl _ecvt_s(char *_DstBuf,size_t _Size,double _Val,int _NumOfDights,int *_PtDec,int *_PtSign);
  __attribute__ ((__dllimport__)) errno_t __cdecl _fcvt_s(char *_DstBuf,size_t _Size,double _Val,int _NumOfDec,int *_PtDec,int *_PtSign);
  __attribute__ ((__dllimport__)) errno_t __cdecl _gcvt_s(char *_DstBuf,size_t _Size,double _Val,int _NumOfDigits);
  __attribute__ ((__dllimport__)) errno_t __cdecl _makepath_s(char *_PathResult,size_t _Size,const char *_Drive,const char *_Dir,const char *_Filename,const char *_Ext);
  __attribute__ ((__dllimport__)) errno_t __cdecl _putenv_s(const char *_Name,const char *_Value);
  __attribute__ ((__dllimport__)) errno_t __cdecl _searchenv_s(const char *_Filename,const char *_EnvVar,char *_ResultPath,size_t _SizeInBytes);

  __attribute__ ((__dllimport__)) errno_t __cdecl _splitpath_s(const char *_FullPath,char *_Drive,size_t _DriveSize,char *_Dir,size_t _DirSize,char *_Filename,size_t _FilenameSize,char *_Ext,size_t _ExtSize);




  __attribute__ ((__dllimport__)) void __cdecl qsort_s(void *_Base,size_t _NumOfElements,size_t _SizeOfElements,int (__cdecl *_PtFuncCompare)(void *,const void *,const void *),void *_Context);
# 769 "/usr/x86_64-w64-mingw32/include/stdlib.h" 2 3
# 1 "/usr/x86_64-w64-mingw32/include/malloc.h" 1 3
# 11 "/usr/x86_64-w64-mingw32/include/malloc.h" 3
#pragma pack(push,8)
# 46 "/usr/x86_64-w64-mingw32/include/malloc.h" 3
  typedef struct _heapinfo {
    int *_pentry;
    size_t _size;
    int _useflag;
  } _HEAPINFO;


  extern unsigned int _amblksiz;
# 103 "/usr/x86_64-w64-mingw32/include/malloc.h" 3
void * __mingw_aligned_malloc (size_t _Size, size_t _Alignment);
void __mingw_aligned_free (void *_Memory);
void * __mingw_aligned_offset_realloc (void *_Memory, size_t _Size, size_t _Alignment, size_t _Offset);
void * __mingw_aligned_realloc (void *_Memory, size_t _Size, size_t _Offset);




  __attribute__ ((__dllimport__)) int __cdecl _resetstkoflw (void);

  __attribute__ ((__dllimport__)) unsigned long __cdecl _set_malloc_crt_max_wait(unsigned long _NewValue);

  __attribute__ ((__dllimport__)) void *__cdecl _expand(void *_Memory,size_t _NewSize);
  __attribute__ ((__dllimport__)) size_t __cdecl _msize(void *_Memory);






  __attribute__ ((__dllimport__)) size_t __cdecl _get_sbh_threshold(void);
  __attribute__ ((__dllimport__)) int __cdecl _set_sbh_threshold(size_t _NewValue);
  __attribute__ ((__dllimport__)) errno_t __cdecl _set_amblksiz(size_t _Value);
  __attribute__ ((__dllimport__)) errno_t __cdecl _get_amblksiz(size_t *_Value);
  __attribute__ ((__dllimport__)) int __cdecl _heapadd(void *_Memory,size_t _Size);
  __attribute__ ((__dllimport__)) int __cdecl _heapchk(void);
  __attribute__ ((__dllimport__)) int __cdecl _heapmin(void);
  __attribute__ ((__dllimport__)) int __cdecl _heapset(unsigned int _Fill);
  __attribute__ ((__dllimport__)) int __cdecl _heapwalk(_HEAPINFO *_EntryInfo);
  __attribute__ ((__dllimport__)) size_t __cdecl _heapused(size_t *_Used,size_t *_Commit);
  __attribute__ ((__dllimport__)) intptr_t __cdecl _get_heap_handle(void);
# 146 "/usr/x86_64-w64-mingw32/include/malloc.h" 3
  static __inline void *_MarkAllocaS(void *_Ptr,unsigned int _Marker) {
    if(_Ptr) {
      *((unsigned int*)_Ptr) = _Marker;
      _Ptr = (char*)_Ptr + 16;
    }
    return _Ptr;
  }
# 165 "/usr/x86_64-w64-mingw32/include/malloc.h" 3
  static __inline void __cdecl _freea(void *_Memory) {
    unsigned int _Marker;
    if(_Memory) {
      _Memory = (char*)_Memory - 16;
      _Marker = *(unsigned int *)_Memory;
      if(_Marker==0xDDDD) {
 free(_Memory);
      }





    }
  }
# 211 "/usr/x86_64-w64-mingw32/include/malloc.h" 3
#pragma pack(pop)
# 770 "/usr/x86_64-w64-mingw32/include/stdlib.h" 2 3
# 6 "port/include/mod_big_beam_probe.inc" 2
static int sBeamProbe,sBeamProbeSlot,sBeamProbeFrame,sBeamProbeFired;
void Port_BigBeamFixtureSetup(int defender,int attacker,int slot){
    extern int Port_BeamFixtureMode(void);
    const char *outfit=getenv("BT3_COSTUME");
    int costume=outfit?atoi(outfit):0;
    if(defender<0||defender>1023||attacker<0||attacker>1023||slot<2||slot>4)return;
    if(costume<0||costume>7)return;
    Battle_ClearWork();BattleSetup_SetRule(0,Port_BeamFixtureMode(),8,0,7,1,0);
    BattleSetup_SetSide(0,1,0,1,1,1,0,0);
    BattleSetup_SetSide(1,1,1,1,1,1,0,0);
    BattleSetup_SetMember(0,0,defender,costume,0,-1,0xc80000p-17f,0);
    BattleSetup_SetMember(1,0,attacker,0,0,-1,0xc80000p-17f,0);
    BattleSetup_Finish();sBeamProbe=1;sBeamProbeSlot=slot;sBeamProbeFrame=0;sBeamProbeFired=0;
}
static void big_beam_fixture_tick(void){
    extern int BtlSeq_GetState(void),Port_PowerArmorTier(int,int);
    extern s32 BtlCtrl_UseTechnique(s32,s32),BtlAct_GetTechniqueAction(void*,s32);
    extern void BtlAct_Request(void*,s32),Port_Dbg3(const char*,int,int,int,int);
    extern unsigned int gGsFrame;
    extern int Port_BeamFixtureSlot(void),Port_BeamFixtureStock(void);
    BtlMemberChr *by,*def;BtlMemberGauge *a,*d;int f,action;
    {int slot=Port_BeamFixtureSlot();static int lastState=-1;
     if(!slot)return;
     if(!sBeamProbe){sBeamProbe=1;sBeamProbeSlot=slot;sBeamProbeFrame=0;sBeamProbeFired=0;}
     if(BtlSeq_GetState()!=lastState){lastState=BtlSeq_GetState();Port_Dbg3("beam fixture gate active/state/renderFrame/slot",sBeamProbe,lastState,gGsFrame,slot);}
     if(BtlSeq_GetState()!=3)return;}
    by=BtlChar_Get(1);def=BtlChar_Get(0);if(!by||!def)return;
    a=BtlMember_GetActiveGauge(by);d=BtlMember_GetActiveGauge(def);if(!a||!d)return;
    if(sBeamProbeFrame++==0){
        a->blast=300000;d->blast=Port_BeamFixtureStock();a->ki=a->kiMax;d->ki=d->kiMax;
        Port_Dbg3("beam fixture defender/attacker/tier/renderFrame",BtlMember_GetActive(def)->chara,BtlMember_GetActive(by)->chara,Port_PowerArmorTier(1,0),gGsFrame);
    }
    if(sBeamProbeFrame==180&&!sBeamProbeFired){
        a->ki=a->kiMax;
        if(sBeamProbeSlot==4)a->maxPower=30000;
        if(!BtlCtrl_UseTechnique(1,sBeamProbeSlot)){Port_Dbg3("beam fixture technique rejected",sBeamProbeSlot,gGsFrame,0,0);sBeamProbeFired=-1;return;}
        BtlChar_ClearFlag(by,0xFA);BtlChar_ClearFlag(by,0xFB);
        for(f=0x120;f<=0x124;f++)BtlChar_ClearFlag(by,f);
        BtlChar_ClearFlag(by,0x11E);
        action=BtlAct_GetTechniqueAction(by,sBeamProbeSlot);BtlAct_Request(by,action);sBeamProbeFired=1;
        Port_Dbg3("beam fixture fired renderFrame/slot/action/defenderStocks",gGsFrame,sBeamProbeSlot,action,d->blast);
    }
    if(sBeamProbeFrame==220||sBeamProbeFrame==260||sBeamProbeFrame==320)
        Port_Dbg3("beam fixture after frame/stocks/defenderHealth/attackerHealth",gGsFrame,d->blast,d->health,a->health);
    {static int lastA=-1,lastD=-1;
     if(sBeamProbeFired&&sBeamProbeFrame<500&&(lastA!=a->health||lastD!=d->health)){
       lastA=a->health;lastD=d->health;
       Port_Dbg3("beam fixture health change frame/defender/attacker/stock",gGsFrame,d->health,a->health,d->blast);
     }}
}
# 13 "/tmp/mega-install13/src/battle/btl_char_fx.c" 2
# 1 "port/include/mod_blood.h" 1
# 29 "port/include/mod_blood.h"
# 1 "/usr/lib/llvm-22/lib/clang/22/include/stddef.h" 1 3
# 84 "/usr/lib/llvm-22/lib/clang/22/include/stddef.h" 3
# 1 "/usr/lib/llvm-22/lib/clang/22/include/__stddef_header_macro.h" 1 3
# 85 "/usr/lib/llvm-22/lib/clang/22/include/stddef.h" 2 3



# 1 "/usr/lib/llvm-22/lib/clang/22/include/__stddef_ptrdiff_t.h" 1 3
# 18 "/usr/lib/llvm-22/lib/clang/22/include/__stddef_ptrdiff_t.h" 3
typedef long long int ptrdiff_t;
# 89 "/usr/lib/llvm-22/lib/clang/22/include/stddef.h" 2 3




# 1 "/usr/lib/llvm-22/lib/clang/22/include/__stddef_size_t.h" 1 3
# 18 "/usr/lib/llvm-22/lib/clang/22/include/__stddef_size_t.h" 3
typedef long long unsigned int size_t;
# 94 "/usr/lib/llvm-22/lib/clang/22/include/stddef.h" 2 3
# 103 "/usr/lib/llvm-22/lib/clang/22/include/stddef.h" 3
# 1 "/usr/lib/llvm-22/lib/clang/22/include/__stddef_wchar_t.h" 1 3
# 24 "/usr/lib/llvm-22/lib/clang/22/include/__stddef_wchar_t.h" 3
typedef unsigned short wchar_t;
# 104 "/usr/lib/llvm-22/lib/clang/22/include/stddef.h" 2 3




# 1 "/usr/lib/llvm-22/lib/clang/22/include/__stddef_null.h" 1 3
# 109 "/usr/lib/llvm-22/lib/clang/22/include/stddef.h" 2 3
# 128 "/usr/lib/llvm-22/lib/clang/22/include/stddef.h" 3
# 1 "/usr/lib/llvm-22/lib/clang/22/include/__stddef_offsetof.h" 1 3
# 129 "/usr/lib/llvm-22/lib/clang/22/include/stddef.h" 2 3
# 30 "port/include/mod_blood.h" 2

extern const char *Port_CharaName(int chara);

static int blood_lower(int c) {
    return c >= 'A' && c <= 'Z' ? c + 32 : c;
}


static int blood_has(const char *name, const char *key) {
    size_t i, n = 0;
    while(key[n])n++;
    if (name == ((void*)0) || *name == '\0' || n == 0) {
        return 0;
    }
    for (i = 0; name[i] != '\0'; i++) {
        size_t k = 0;
        while (k < n && name[i + k] != '\0' && blood_lower((unsigned char)name[i + k]) == blood_lower((unsigned char)key[k])) {
            k++;
        }
        if (k == n) {
            return 1;
        }
    }
    return 0;
}


static int Blood_None(int chara) {
    const char *n = Port_CharaName(chara);
    if (n == ((void*)0) || *n == '\0') {
        return 0;
    }

    if (blood_has(n, "Baby Goku") || blood_has(n, "Baby Vegeta") || blood_has(n, "Baby-Baby")) {
        return 0;
    }
    if (blood_has(n, "Buu") || blood_has(n, "Boo") || blood_has(n, "Majin Kuu") || blood_has(n, "Majin Duu")) {
        return 1;
    }
    if (blood_has(n, "Baby")) {
        return 1;
    }


    if (blood_has(n, "Super 17") || blood_has(n, "Super #17") || blood_has(n, "Super Android")) {
        return 1;
    }


    if (blood_has(n, "Android") && (blood_has(n, "17") || blood_has(n, "18"))) {
        return 0;
    }
    if (blood_has(n, "Android") || blood_has(n, "Cell Jr")) {
        return 1;
    }

    if (blood_has(n, "Bio-Broly") || blood_has(n, "Bio Broly")) {
        return 1;
    }

    if (blood_has(n, "Gero") || blood_has(n, "Wheelo") || blood_has(n, "Willow") || blood_has(n, "Hatchiyack") ||
        blood_has(n, "Hatchiyak")) {
        return 1;
    }
    if (blood_has(n, "Metal") || blood_has(n, "robot") || blood_has(n, "Lychee") || blood_has(n, "Rilld") ||
        blood_has(n, "Rildo")) {
        return 1;
    }
    if (blood_has(n, "Tamagami") || blood_has(n, "Luud")) {
        return 1;
    }
    return 0;
}


static void Blood_Color(int chara, int *r, int *g, int *b) {
    const char *n = Port_CharaName(chara);
    int R = 172, G = 22, B = 28;
    if (n != ((void*)0)) {
        if (blood_has(n, "Zarbon") || blood_has(n, "Dabura") || blood_has(n, "Ginyu") || blood_has(n, "Guldo") ||
            blood_has(n, "Cooler")) {
            R = 198; G = 126; B = 226;
        } else if (blood_has(n, "Jeice")) {
            R = 255; G = 92; B = 176;
        } else if (blood_has(n, "Burter")) {
            R = 62; G = 96; B = 204;
        } else if (blood_has(n, "Janemba")) {
            R = 124; G = 44; B = 158;
        } else if (blood_has(n, "Piccolo") || blood_has(n, "Piccoro") || blood_has(n, "Cell") || blood_has(n, "Saibam") ||
                   blood_has(n, "Tambourine") || blood_has(n, "Drum") || blood_has(n, "Cymbal") ||
                   blood_has(n, "Slug") || blood_has(n, "Garlic") ||
                   blood_has(n, "Nouva") || blood_has(n, "Nuova") || blood_has(n, "Eis") || blood_has(n, "Syn") || blood_has(n, "Omega")) {
            R = 176; G = 64; B = 202;
        }
    }
    if (r) { *r = R; }
    if (g) { *g = G; }
    if (b) { *b = B; }
}
# 14 "/tmp/mega-install13/src/battle/btl_char_fx.c" 2
# 1 "port/include/plat_fx.h" 1
# 25 "port/include/plat_fx.h"
void Port_Fx_Init(void);
void Port_Fx_Term(void);
int Port_Fx_Enabled(void);



void Port_Fx_Arm(int objId, int kind, int scaleQ8, int spit);

int Port_Fx_Take(int objId, int *kind, float *scale, int *spit);

void Port_Fx_BloodAt(int x, int y, int kind, int scaleQ8, int spit);



void Port_Fx_SetTint(int r, int g, int b);
void Port_Fx_ResetTint(void);

void Port_Fx_WoundSegment(int actor,int mark,const void *start,const void *end,int r,int g,int b);
void Port_Fx_SurfaceState(int actor,int level,int profile,int r,int g,int b);

void Port_Fx_Tick(void);
void Port_Fx_Draw(void);
void Port_Fx_Clear(void);


int Port_Fx_Live(void);
# 15 "/tmp/mega-install13/src/battle/btl_char_fx.c" 2
# 1 "port/include/mod_blood_progress.h" 1




typedef struct { unsigned int member; int level; } BloodProgressEntry;
typedef struct { BloodProgressEntry entry[160]; } BloodProgress;
static int BloodProgress_Get(const BloodProgress *s,unsigned int member){
    int i;for(i=0;i<160;i++)if(member&&s->entry[i].member==member)return s->entry[i].level;return 0;
}
static int BloodProgress_Level(int health,int maximum) {
    long long lost;
    if(maximum<=0)return 0;
    lost=(long long)maximum-health;
    if(lost*100>=maximum*70LL)return 3;
    if(lost*100>=maximum*40LL)return 2;
    if(lost*100>=maximum*15LL)return 1;
    return 0;
}
static void BloodProgress_Clear(BloodProgress *s) {
    int i;for(i=0;i<160;i++){s->entry[i].member=0;s->entry[i].level=0;}
}
static int BloodProgress_Update(BloodProgress *s,unsigned int member,int health,int maximum,int excluded) {
    int i,empty=-1,level;
    if(!member||maximum<=0)return 0;
    for(i=0;i<160;i++) {
        if(s->entry[i].member==member)break;
        if(empty<0&&!s->entry[i].member)empty=i;
    }

    if(i==160){if(empty<0||excluded)return 0;i=empty;s->entry[i].member=member;}
    if(excluded)return 0;
    level=BloodProgress_Level(health,maximum);
    if(level>s->entry[i].level)s->entry[i].level=level;
    return s->entry[i].level;
}
# 16 "/tmp/mega-install13/src/battle/btl_char_fx.c" 2
static BloodProgress blood_progress;
static int blood_logged_level[16];
static int blood_surface_objects[16],blood_surface_native[16];
static unsigned int blood_surface_valid;
int Port_BloodSurfaceActor(int type,int object) {
    int i;(void)type;
    if(object<0)return -1;
    for(i=0;i<16;i++)if((blood_surface_valid&(1u<<i))&&(blood_surface_objects[i]==object||blood_surface_native[i]==object))return i;
    return -1;
}

int Port_RagdollFighter(int i,int *objA,int *objB,int *health,int *healthMax) {
    extern int Port_StoryVisualObjectId(int,int);
    BtlMemberChr * __ptr32 __uptr c;BtlMemberGauge * __ptr32 __uptr g;
    if(i<0||i>=BtlChar_GetCount()||!(c=BtlChar_Get(i)))return 0;
    if(!BtlMember_GetActive(c)||!(g=BtlMember_GetActiveGauge(c))||g->healthMax<=0)return 0;
    *objA=c->objId;*objB=Port_StoryVisualObjectId(i,c->objId);*health=g->health;*healthMax=g->healthMax;
    return 1;
}
void Port_BloodProgressClear(void) {
    blood_surface_valid=0;
    int i;for(i=0;i<16;i++){blood_logged_level[i]=-1;blood_surface_objects[i]=blood_surface_native[i]=-1;}
    BloodProgress_Clear(&blood_progress);
}


// Use only for combat effects. Story camera and scripted poses keep native anchors.
static int bloodBadAnchor(float dx,float dy,float dz,float h){
 return !(dx*dx+dy*dy+dz*dz<=h*h*.0625f);
}
int Port_CombatSpray(int actor,int q,int level){
 extern int Port_StoryMouthPose(int,Vec4*,Vec4*);
 extern void Port_Fx_WorldMouthSpit(const Vec4*,const Vec4*,int);
 extern float BtlCharApi_GetHeight(s32);
 extern void BtlCharApi_GetNodeMtx(s32,s32,Mtx44*);
 extern void Port_Dbg3(const char*,int,int,int,int);
 extern BtlMemberChr*BtlChar_Get(s32);
 Vec4 p,d;Mtx44 head;
 if(!Port_Fx_Enabled()||!Port_StoryMouthPose(actor,&p,&d))return 0;
 BtlMemberChr *c=BtlChar_Get(actor);
 float h=BtlCharApi_GetHeight(c->objId);
 if(!(h>0&&h<2048))return 0;
 // Use the same visible skeleton as Port_StoryMouthPose. Missing nodes
 // yield identity matrices, which can look valid close to world origin.
 extern void *BtlObj_Get(s32);
 extern s32 BtlObj_HasNode(void*,s32);
 extern int Port_StoryVisualObjectId(int,int);
 int object=Port_StoryVisualObjectId(actor,c->objId);
 void *body=BtlObj_Get(object);
 if(!body||!BtlObj_HasNode(body,47))return 0;
 BtlCharApi_GetNodeMtx(object,47,&head);
 Vec4 center=*(Vec4*)&head.m[3];
 int repaired=!BtlObj_HasNode(body,49)||bloodBadAnchor(p.x-center.x,p.y-center.y,p.z-center.z,h);
 if(repaired){
    p.x=center.x+d.x*h*.045f;p.y=center.y+d.y*h*.045f;p.z=center.z+d.z*h*.045f;
 }
 Port_Fx_WorldMouthSpit(&p,&d,(int)(h*q));
 Port_Dbg3("combat spray actor level scale anchorFallback",actor,level,q,repaired);
 return 1;
}

void Port_BloodProgressTick(void) {
    extern int Port_BloodReviewEnabled(int);
    extern BtlMemberChr *BtlChar_Get(s32);
    extern int Port_StoryMouthPose(int,Vec4*,Vec4*);
    extern int Port_StorySceneActor(int);
    int i;
    big_beam_fixture_tick();
    for(i=0;i<16;i++) {
        BtlMemberChr * __ptr32 __uptr c;BtlMember * __ptr32 __uptr m;BtlMemberGauge * __ptr32 __uptr g;int level=0,prior,r,b,green;Vec4 p,d;float h;
        Port_Fx_SurfaceState(i,0,0,0,0,0);
        blood_surface_objects[i]=blood_surface_native[i]=-1;
        blood_surface_valid&=~(1u<<i);
        if(!Port_BloodReviewEnabled(0))continue;
        if(i>=BtlChar_GetCount()||!(c=BtlChar_Get(i)))continue;
        m=BtlMember_GetActive(c);g=BtlMember_GetActiveGauge(c);
        if(!m||!g||g->healthMax<=0)continue;
        {extern unsigned int gGsFrame;extern int Port_BloodFixtureLevel(int);int review=Port_BloodFixtureLevel(gGsFrame);
         if(review) {
             extern int Port_BloodFixtureDamageAt(int);
             extern void BtlChar_SetHeldFlag(BtlMemberChr*,s32);
             g->health=(int)((long long)g->healthMax*(review==1?85:review==2?60:30)/100);

             if(i==0&&Port_BloodFixtureDamageAt(gGsFrame)&&g->variant==0)
                 BtlChar_SetHeldFlag(c,0xAB);
         }}
        prior=BloodProgress_Get(&blood_progress,(u32)m);


        if(g->health<=0&&Port_StorySceneActor(i))
            level=Blood_None(m->chara)?0:prior;
        else
            level=({ __auto_type __r2l1 = (Blood_None(m->chara)); __auto_type __r2l2 = (g->healthMax); __auto_type __r2l3 = (g->health); __auto_type __r2l4 = ((u32)m); __auto_type __r2l5 = (&blood_progress); BloodProgress_Update(__r2l5, __r2l4, __r2l3, __r2l2, __r2l1); });
        if(level!=blood_logged_level[i]){
            extern void Port_Dbg3(const char*,int,int,int,int);
            Port_Dbg3("blood progress actor/health/max/level",i,g->health,g->healthMax,level);
            blood_logged_level[i]=level;
        }
        if(!Port_Fx_Enabled()||!level)continue;
        Blood_Color(m->chara,&r,&green,&b);
        {const char * __ptr32 __uptr name=Port_CharaName(m->chara);int profile=0;
         if(blood_has(name,"Piccolo")||blood_has(name,"Piccoro"))profile=1;
         if(blood_has(name,"Raditz"))profile=2;
         if(blood_has(name,"Goku"))profile=3;
         if(blood_has(name,"Krillin")||blood_has(name,"Krilin"))profile=4;
         if(blood_has(name,"Gohan")||blood_has(name,"Vegeta"))profile=5;
         if(!profile&&(m->chara==22||m->chara==23||m->chara==155||m->chara==167))profile=1;
         if(!profile&&(m->chara==57))profile=3;
         if(!profile&&(m->chara==3||m->chara==7||m->chara==12||m->chara==13||m->chara==29||m->chara==30||m->chara==31||m->chara==32||m->chara==33||m->chara==34||m->chara==35||m->chara==36||m->chara==37||m->chara==38||m->chara==46||m->chara==71||m->chara==122||m->chara==161||m->chara==182||m->chara==202||m->chara==236||m->chara==240||m->chara==244||m->chara==309||m->chara==316))profile=5;
         Port_Fx_SurfaceState(i,level,profile,r,green,b);}
        {extern int Port_StoryVisualObjectId(int,int);
         blood_surface_native[i]=c->objId;
         blood_surface_objects[i]=Port_StoryVisualObjectId(i,c->objId);
         blood_surface_valid|=1u<<i;}


        if(level<=prior)continue;
        {extern int Port_StoryActive(void),Port_ScenarioActive(void);
         if(!Port_StoryActive()&&!Port_ScenarioActive()){
            Port_Fx_SetTint(r,green,b);
            Port_CombatSpray(i,level==1?48:level==2?76:104,level);
            Port_Fx_ResetTint();
            continue;
         }}
        if(!Port_StoryMouthPose(i,&p,&d))continue;
        {extern float BtlCharApi_GetHeight(s32);h=BtlCharApi_GetHeight(c->objId);}
        if(level>=2&&prior<2){
            extern void Port_Fx_WorldMouthSpit(const Vec4*,const Vec4*,int);
            Vec4 left=d,right=d;
            left.x=d.x*0xfeb898p-24f+d.z*0xcc7574p-27f;left.z=d.z*0xfeb898p-24f-d.x*0xcc7574p-27f;
            right.x=d.x*0xfeb898p-24f-d.z*0xcc7574p-27f;right.z=d.z*0xfeb898p-24f+d.x*0xcc7574p-27f;
            Port_Fx_SetTint(r,green,b);
            Port_Fx_WorldMouthSpit(&p,&left,(int)(h*64));
            Port_Fx_WorldMouthSpit(&p,&right,(int)(h*64));
            Port_Fx_ResetTint();
        }
    }
}


extern void BtlCharApi_ShakeCamsNear(Vec4*,f32,f32,f32,f32);
# 130 "/tmp/mega-install13/src/battle/btl_char_fx.c"
extern void *memset(void *dst, s32 c, u32 n);
extern s32 BtlUtil_Clamp(s32 v, s32 lo, s32 hi);
extern s32 BtlUtil_Min(s32 a, s32 b);
extern s32 BtlUtil_Max(s32 a, s32 b);
extern f32 BtlUtil_WrapAngle(f32 a);
extern s32 BtlChar_GetCount(void);
extern BtlMemberChr *BtlChar_Get(s32 i);
extern BtlMemberObj *BtlChar_GetObj(BtlMemberChr *chr);
extern BtlMemberPose *BtlChar_GetPos(BtlMemberChr *chr);
extern s32 BtlChar_IsFrozen(BtlMemberChr *chr);
extern s32 BtlChar_FrameMod(s32 n);
extern void BtlChar_Vibrate(BtlMemberChr *chr, f32 power, f32 seconds);
extern s32 BtlChar_TestFlag(BtlMemberChr *chr, s32 bit);
extern void BtlChar_ClearFlag(BtlMemberChr *chr, s32 bit);
extern void BtlEvent_Raise(s32 side, s32 ev);
extern s32 Battle_GetMode(void);
extern f32 BtlCharApi_GetChargedUnkC78(s32 objId);
extern f32 Mathf_Sin(f32 angle);
extern f32 Mathf_Cos(f32 angle);
extern s32 BtlAnim_GetId(BtlMemberChr *chr);
extern s32 BtlAnim_GetFlags(s32 state);
extern f32 BtlAnim_GetFrame(BtlMemberChr *chr);
extern s32 BtlAnim_TestAttr(BtlMemberChr *chr, u64 mask);
extern f32 BtlStat_GetScale7(BtlMemberChr *chr);
extern s32 BtlOpp_GetPlayer(BtlMemberChr *chr);
extern s32 BtlOpp_HasAbility(BtlMemberChr *chr, s32 n);
extern f32 BtlParam_GetDamageTakenScale(BtlMemberChr *chr);
extern s32 BtlCharApi_IsInTechnique(s32 objId);
extern s32 BtlCharApi_IsInRushSequence(s32 objId);

extern f32 BtlSkill_GetShotUnk30(BtlMemberChr *chr, s32 kind);
extern f32 BtlSkill_GetShotTime(BtlMemberChr *chr, s32 kind);
extern f32 BtlSkill_GetShotSpeed(BtlMemberChr *chr, s32 kind);
extern f32 BtlSkill_GetShotTurnRate(BtlMemberChr *chr, s32 kind);
extern f32 BtlSuper_GetShotUnk6C(BtlMemberChr *chr, s32 kind);
extern f32 BtlSuper_GetShotTime(BtlMemberChr *chr, s32 kind);
extern f32 BtlSuper_GetShotSpeed(BtlMemberChr *chr, s32 kind);
extern f32 BtlSuper_GetShotTurnRate(BtlMemberChr *chr, s32 kind);
extern void EftShot_Request(BtlMemberAuraReq *req);
extern void EftTransform_Start(BtlMemberFx0Req *req);
extern void EftTransform_Flash(void);
extern void EftTransform_End(void);
extern s32 BtlAtk_GetHitFxKind(BtlMemberChr *chr);
extern s32 BtlAtk_GetHitSoundLevel(BtlMemberChr *chr);
extern s32 BtlCharApi_HasWeaponOut(s32 objId);
extern s32 BtlAtk_GetFlags(BtlMemberChr *chr);
extern f32 BtlAtk_GetLaunchAngleA(BtlMemberChr *chr);
extern f32 BtlAtk_GetLaunchAngleB(BtlMemberChr *chr);
extern void BtlOpp_GetTargetPos(BtlMemberChr *chr, Vec4 *out);
extern f32 BtlOpp_GetRadius(BtlMemberChr *chr);
extern void EftImpact_SpawnHit(BtlMemberHitFxReq *req);
extern f32 BtlCharApi_GetHeight(s32 objId);
extern u32 BtlObjAnim_QueryEvent(BtlMemberObj *obj, u64 a, s32 b, s32 c);
extern s32 BtlObjAnim_MaskToNode(u32 mask);
extern void BtlCharApi_GetNodePos(s32 objId, s32 node, Vec4 *out);
extern void BtlCharSnd_PlayCommon(BtlMemberChr *chr, s32 line);
extern void Vec4_Add(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec4_Scale(Vec4 *dst, Vec4 *src, f32 scale);
extern f32 Vec3_Dot(Vec4 *a, Vec4 *b);

extern BtlMemberRoster * __ptr32 __uptr gBtlChars;


void BtlChar_SetFxBit(BtlMemberChr *chr, s32 n) {
    chr->fxBits[n >> 3] |= 1 << (n & 7);
}


void BtlChar_ClearFxBit(BtlMemberChr *chr, s32 n) {
    u8 mask = 1 << (n & 7);

    chr->fxBits[n >> 3] &= ~mask;
}


s32 BtlChar_TestFxBit(BtlMemberChr *chr, s32 n) {
    u8 mask = 1 << (n & 7);

    return (chr->fxBits[n >> 3] & mask) != 0;
}


s32 BtlChar_TestPrevFxBit(BtlMemberChr *chr, s32 n) {
    u8 mask = 1 << (n & 7);

    return (chr->prevFxBits[n >> 3] & mask) != 0;
}


s32 BtlChar_IsFxBitNew(BtlMemberChr *chr, s32 n) {
    s32 r = 0;

    if (BtlChar_TestFxBit(chr, n)) {
        r = BtlChar_TestPrevFxBit(chr, n) == 0;
    }
    return r;
}


s32 BtlChar_IsFxBitEnded(BtlMemberChr *chr, s32 n) {
    s32 r = 0;

    if (!BtlChar_TestFxBit(chr, n)) {
        r = BtlChar_TestPrevFxBit(chr, n) != 0;
    }
    return r;
}


s32 BtlChar_GetHitSoundLine(s32 kind) {
    switch (kind) {
    case 0:
        break;
    case 1:
    case 2:
    case 3:
    case 4:
        return BtlChar_FrameMod(2);
    case 5:
    case 9:
    case 10:
    case 11:
    case 12:
        return BtlChar_FrameMod(3) + 6;
    case 6:
        return 0x28;
    case 7:
        return 0x29;
    case 8:
        return 0x2A;
    }
    return -1;
}


void BtlChar_SpawnFxBits3C(BtlMemberChr *chr) {
    BtlMemberAuraReq req;
    s32 kind = -1;

    if (BtlChar_TestFxBit(chr, 0x3C)) {
        kind = 0;
    }
    if (BtlChar_TestFxBit(chr, 0x3D)) {
        kind = 1;
    }
    if (BtlChar_TestFxBit(chr, 0x3E)) {
        kind = 2;
    }
    if (BtlChar_TestFxBit(chr, 0x3F)) {
        kind = 3;
    }
    if (BtlChar_TestFxBit(chr, 0x40)) {
        kind = 4;
    }
    if (kind >= 0) {
        s32 unkA24;

        req.objId = chr->objId;
        unkA24 = BtlChar_GetObj(chr)->unkA24;
        req.kind = kind;
        req.unk8 = unkA24;
        switch (kind) {
        case 0:
        case 1:
            req.unkC = BtlSkill_GetShotUnk30(chr, kind);
            req.unk10 = BtlSkill_GetShotTime(chr, kind);
            req.unk14 = BtlSkill_GetShotSpeed(chr, kind);
            req.unk18 = BtlSkill_GetShotTurnRate(chr, kind);
            break;
        case 2:
        case 3:
        case 4:
            req.unkC = BtlSuper_GetShotUnk6C(chr, kind);
            req.unk10 = BtlSuper_GetShotTime(chr, kind);
            req.unk14 = BtlSuper_GetShotSpeed(chr, kind);
            req.unk18 = BtlSuper_GetShotTurnRate(chr, kind);
            break;
        }
        EftShot_Request(&req);
    }
}


void BtlChar_SpawnFxBits0(BtlMemberChr *chr) {
    BtlMemberFx0Req req;

    if (BtlChar_TestFxBit(chr, 0)) {
        req.objId = chr->objId;
        req.kind = -1;
        switch (chr->unk12DC) {
        case 0:
            req.kind = -1;
            break;
        case 1:
            req.kind = 1;
            break;
        case 2:
            req.kind = 0;
            break;
        case 3:
            req.kind = 5;
            break;
        case 4:
            req.kind = 6;
            break;
        case 5:
            req.kind = 2;
            break;
        case 6:
            req.kind = 3;
            break;
        case 7:
            req.kind = 4;
            break;
        case 8:
            req.kind = 7;
            break;
        case 9:
            req.kind = 8;
            break;
        case 10:
            req.kind = 9;
            break;
        case 11:
            req.kind = 10;
            break;
        }
        if (req.kind >= 0) {
            EftTransform_Start(&req);
        }
    }
    if (BtlChar_TestFxBit(chr, 1) && chr->unk12DC != 0) {
        EftTransform_Flash();
    }
    if (BtlChar_TestFxBit(chr, 2) && chr->unk12DC != 0) {
        EftTransform_End();
    }
}






extern int Port_Fx_Take(int objId, int *kind, float *scale, int *spit);
extern void Port_Fx_BloodAt(int x, int y, int kind, int scaleQ8, int spit);
extern s32 Port_ProjectPoint(Vec4 *pos, s32 *x, s32 *y);

static void port_blood_at_hit(BtlMemberChr *chr, Vec4 *pos) {
    s32 x, y;
    int kind, spit;
    float scale;

    if (pos == ((void* __ptr32 __uptr )0) || !Port_Fx_Take(chr->objId, &kind, &scale, &spit)) {
        return;
    }
    if (!Port_ProjectPoint(pos, &x, &y)) {
        return;
    }


    {Vec4 rot,dir;extern void Port_Fx_WorldSpit(const Vec4*,const Vec4*,int);
     extern float BtlCharApi_GetHeight(s32),BtlCharApi_GetGroundY(s32);
     BtlCharApi_GetRot(chr->objId,&rot);dir.x=Port_sinf(rot.y);dir.y=0;dir.z=Port_cosf(rot.y);dir.w=BtlCharApi_GetGroundY(chr->objId);
     ({ __auto_type __r2l6 = ((int)(BtlCharApi_GetHeight(chr->objId)*scale*(spit?0x800000p-23f:0xe66666p-25f)*0x800000p-15f)); __auto_type __r2l7 = (&dir); __auto_type __r2l8 = (pos); Port_Fx_WorldSpit(__r2l8, __r2l7, __r2l6); });
    }
}


void BtlChar_SpawnHitFx(BtlMemberChr *chr) {
    BtlMemberHitFxReq req;
    s32 sound = -1;
    BtlMemberPose * __ptr32 __uptr pose = BtlChar_GetPos(chr);
    BtlMemberObj * __ptr32 __uptr obj = BtlChar_GetObj(chr);

    req.kind = -1;
    req.objId = chr->objId;
    req.unk28 = 0;
    if (BtlChar_TestFxBit(chr, 0x1B)) {
        s32 guarded = 0;
        s32 level;

        switch (BtlAtk_GetHitFxKind(chr)) {
        case 1:
            req.kind = 0;
            break;
        case 2:
            req.kind = 2;
            break;
        case 3:
            req.kind = 2;
            break;
        case 4:
            req.kind = 1;
            break;
        case 5:
            req.kind = 2;
            break;
        case 6:
            req.kind = 3;
            break;
        case 7:
            req.kind = 0xC;
            break;
        case 8:
            req.kind = 7;
            break;
        case 9:
            req.kind = 8;
            break;
        case 10:
            req.kind = 0xD;
            break;
        }
        level = BtlAtk_GetHitSoundLevel(chr);
        if (BtlCharApi_HasWeaponOut(chr->objId) && !(BtlAtk_GetFlags(chr) & 0x2000)) {
            guarded = 1;
        }
        if (guarded) {
            if (req.kind < 3) {
                req.kind = 9;
            } else {
                req.kind = 10;
            }
            sound = level < 5 ? 0x4D : 0x36;
        } else {
            switch (level) {
            case 1:
                sound = BtlChar_FrameMod(2) + 2;
                break;
            case 2:
                sound = 0x19;
                break;
            case 3:
                sound = 0x22;
                break;
            case 4:
                sound = 0x45;
                break;
            case 5:
                sound = BtlChar_FrameMod(2) + 9;
                break;
            case 6:
                sound = 0x25;
                break;
            case 7:
                sound = 0x26;
                break;
            case 8:
                sound = 0x27;
                break;
            case 9:
                sound = 0x49;
                break;
            case 10:
                sound = 0x4E;
                break;
            case 11:
                sound = 0x50;
                break;
            case 12:
                sound = 0x4F;
                break;
            case 13:
                sound = 0x4B;
                break;
            case 14:
                sound = 0xE;
                break;
            }
        }
    }
    if (BtlChar_TestFxBit(chr, 0x1C)) {
        req.kind = 6;
        if (BtlAtk_GetHitSoundLevel(chr) < 5) {
            sound = BtlChar_FrameMod(2) + 4;
        } else {
            sound = BtlChar_FrameMod(2) + 0xC;
        }
    }
    if (BtlChar_TestFxBit(chr, 0x21)) {
        sound = 0x24;
        req.kind = 6;
    }
    if (BtlChar_TestFxBit(chr, 0x24)) {
        sound = 0x42;
        req.kind = 6;
    }
    if (BtlChar_TestFxBit(chr, 0x22)) {
        if (BtlAtk_GetHitFxKind(chr) < 4) {
            req.kind = 4;
            sound = BtlChar_FrameMod(2) + 0xC;
        } else {
            sound = 0x24;
            req.kind = 5;
        }
    }
    if (req.kind >= 0) {
        f32 yaw = BtlUtil_WrapAngle(pose->yaw + BtlAtk_GetLaunchAngleA(chr));
        f32 pitch = BtlAtk_GetLaunchAngleB(chr);
        f32 sinYaw = Mathf_Sin(yaw);
        f32 cosYaw = Mathf_Cos(yaw);
        f32 sinPitch = Mathf_Sin(pitch);
        f32 cosPitch = Mathf_Cos(pitch);

        req.dir.x = cosPitch * sinYaw;
        req.dir.y = -sinPitch;
        req.dir.z = cosPitch * cosYaw;
        req.dir.w = 0x0p0f;
        if (BtlChar_TestFxBit(chr, 0x25)) {
            Vec4 target;

            BtlOpp_GetTargetPos(chr, &target);
            req.pos.x = target.x - Mathf_Sin(pose->yaw) * BtlOpp_GetRadius(chr);
            req.pos.y = BtlChar_GetPos(chr)->pos.y;
            req.pos.z = target.z - Mathf_Cos(pose->yaw) * BtlOpp_GetRadius(chr);
            req.pos.w = 0x800000p-23f;
            EftImpact_SpawnHit(&req);
        } else if (BtlChar_TestFxBit(chr, 0x26)) {
            Vec4 target;

            BtlOpp_GetTargetPos(chr, &target);
            req.pos.x = target.x - Mathf_Sin(pose->yaw) * BtlOpp_GetRadius(chr);
            req.pos.y = BtlChar_GetPos(chr)->pos.y;
            req.pos.z = target.z - Mathf_Cos(pose->yaw) * BtlOpp_GetRadius(chr);
            req.pos.w = 0x800000p-23f;
            req.pos.y -= BtlCharApi_GetHeight(chr->objId) * 0x800000p-24f;
            EftImpact_SpawnHit(&req);
        } else if (BtlChar_TestFxBit(chr, 0x27)) {
            Vec4 target;

            BtlOpp_GetTargetPos(chr, &target);
            req.pos.x = target.x - Mathf_Sin(pose->yaw) * BtlOpp_GetRadius(chr);
            req.pos.y = BtlChar_GetPos(chr)->pos.y;
            req.pos.z = target.z - Mathf_Cos(pose->yaw) * BtlOpp_GetRadius(chr);
            req.pos.w = 0x800000p-23f;
            req.pos.y -= BtlCharApi_GetHeight(chr->objId);
            EftImpact_SpawnHit(&req);
        } else {
            s32 masks[9] = { 0x40000, 0x800, 0x100, 0x400, 0x80, 0x20, 8, 0x10, 4 };
            u32 bits = obj->unkC9C;
            u32 hit;
            s32 i;
            Vec4 fwd;
            Vec4 point;
            Vec4 tmp;

            if (bits == 0) {
                bits = BtlObjAnim_QueryEvent(obj, 1, 0, 6);
            }
            for (i = 0; i < 9; i++) {
                hit = bits & masks[i];
                if (hit != 0) {
                    break;
                }
            }
            if (hit == 0) {
                for (i = 0; i < 0x13; i++) {
                    hit = bits & (1 << i);
                    if (hit != 0) {
                        break;
                    }
                }
            }
            if (hit != 0) {
                f32 d;

                ({ __auto_type __r2l9 = (&req.pos); __auto_type __r2l10 = (BtlObjAnim_MaskToNode(hit)); __auto_type __r2l11 = (chr->objId); BtlCharApi_GetNodePos(__r2l11, __r2l10, __r2l9); });
                fwd.x = Mathf_Sin(pose->unk14);
                fwd.y = 0x0p0f;
                fwd.z = Mathf_Cos(pose->unk14);
                Vec4_Scale(&tmp, &fwd, 0xa00000p-21f);
                Vec4_Add(&point, &pose->pos, &tmp);
                fwd.w = -Vec3_Dot(&fwd, &point);
                d = Vec3_Dot(&fwd, &req.pos) + fwd.w;
                if (d < 0x0p0f) {
                    Vec4_Scale(&tmp, &fwd, -d);
                    Vec4_Add(&req.pos, &req.pos, &tmp);
                }
                req.pos.w = 0x800000p-23f;
                EftImpact_SpawnHit(&req);
            }
        }
    }
    if (sound >= 0) {
        BtlCharSnd_PlayCommon(chr, sound);
    }

    if(req.kind>=0)port_blood_at_hit(chr,&req.pos);
    else port_blood_at_hit(chr,((void* __ptr32 __uptr )0));

}




void Port_StoryBloodImpact(s32 actor,float scale){
 extern void Port_StoryMouthBlood(int,int);
 Port_StoryMouthBlood(actor,(int)(scale*0x800000p-15f));
}




void Port_StoryBodyImpact(int actor){
 extern BtlMemberChr*BtlChar_Get(s32);BtlMemberChr* __ptr32 __uptr c;BtlMemberHitFxReq req;
 if(actor<0||actor>=16||(c=BtlChar_Get(actor))==((void* __ptr32 __uptr )0))return;memset(&req,0,sizeof(req));req.objId=c->objId;req.kind=2;
 BtlCharApi_GetNodePos(c->objId,0x10,&req.pos);req.dir.z=0x800000p-23f;EftImpact_SpawnHit(&req);
}
int Port_StoryMouthPose(int actor,Vec4*out,Vec4*forward){
 extern BtlMemberChr*BtlChar_Get(s32);BtlMemberChr* __ptr32 __uptr c;Vec4 mouth,dir;Mtx44 jaw,head;float h,len;int object;extern int Port_StoryVisualObjectId(int,int);
 extern void BtlCharApi_GetNodeMtx(s32,s32,Mtx44*);
 extern float BtlCharApi_GetHeight(s32),BtlCharApi_GetGroundY(s32);
 if(actor<0||actor>=16||(c=BtlChar_Get(actor))==((void* __ptr32 __uptr )0))return 0;


 object=Port_StoryVisualObjectId(actor,c->objId);
 BtlCharApi_GetNodeMtx(object,0x31,&jaw);BtlCharApi_GetNodeMtx(object,0x2F,&head);
 mouth=*(Vec4* __ptr32 __uptr )&jaw.m[3];h=BtlCharApi_GetHeight(c->objId);
 dir.x=-head.m[2][0];dir.y=-head.m[2][1];dir.z=-head.m[2][2];
 len=Port_sqrtf(dir.x*dir.x+dir.y*dir.y+dir.z*dir.z);if(!(len>0x83126ep-33f))return 0;
 dir.x/=len;dir.y/=len;dir.z/=len;dir.w=BtlCharApi_GetGroundY(c->objId);


 {float dy=Port_sqrtf(head.m[1][0]*head.m[1][0]+head.m[1][1]*head.m[1][1]+head.m[1][2]*head.m[1][2]);
  if(dy>0x83126ep-33f){mouth.x+=head.m[1][0]/dy*h*0xa3d70ap-27f;mouth.y+=head.m[1][1]/dy*h*0xa3d70ap-27f;mouth.z+=head.m[1][2]/dy*h*0xa3d70ap-27f;}}
 mouth.x+=dir.x*h*0x8f5c28p-28f;mouth.y+=dir.y*h*0x8f5c28p-28f;mouth.z+=dir.z*h*0x8f5c28p-28f;mouth.w=0x800000p-23f;
 *out=mouth;*forward=dir;return 1;
}
void Port_StoryMouthBlood(int actor,int scaleQ8){
 Vec4 p,d;extern void Port_Fx_WorldMouthSpit(const Vec4*,const Vec4*,int);
 extern float BtlCharApi_GetHeight(s32);extern BtlMemberChr*BtlChar_Get(s32);
 if(!Port_Fx_Enabled()||!Port_StoryMouthPose(actor,&p,&d))return;
 {extern void Port_StoryFaceFrame(int,int);Port_StoryFaceFrame(actor,10);}
 ({ __auto_type __r2l12 = ((int)(BtlCharApi_GetHeight(BtlChar_Get(actor)->objId)*scaleQ8)); __auto_type __r2l13 = (&d); __auto_type __r2l14 = (&p); Port_Fx_WorldMouthSpit(__r2l14, __r2l13, __r2l12); });
}

void Port_StoryHitFx(s32 actor){
 extern BtlMemberChr *BtlChar_Get(s32);
 BtlMemberChr* __ptr32 __uptr c=BtlChar_Get(actor);BtlMemberHitFxReq req;
 if(!c)return;memset(&req,0,sizeof(req));req.objId=c->objId;req.kind=6;
 BtlCharApi_GetNodePos(c->objId,3,&req.pos);req.dir.z=0x800000p-23f;
 EftImpact_SpawnHit(&req);
}





# 1 "include/battle/btl_char_fx.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/btl_char_fx.h" 2
# 14 "include/battle/btl_char_fx.h"
typedef struct FxPose {
                       Vec4 pos;
                       Vec4 rot;
                       u8 unk20[0x40 - 0x20];
                       Vec4 vel;
                       u8 unk50[0x80 - 0x50];
                       Vec4 unk80;
                       f32 unk90;
                       f32 yaw;
                       f32 unk98;
                       u8 unk9C[0xB0 - 0x9C];
                       Vec4 unkB0;
                       Vec4 unkC0;
                       u32 unkD0;
} FxPose;


typedef struct FxGauge {
               s32 health;
               s32 healthMax;
               s32 unk8;
               s32 ki;
               s32 kiMax;
} FxGauge;


typedef struct FxObjAction {
               u8 unk0[0x10];
               u32 attr;
} FxObjAction;


typedef struct FxAnimHead {
              u16 unk0;
              u16 unk2;
} FxAnimHead;


typedef struct FxObjAnim {
                        FxAnimHead * __ptr32 __uptr head;
                        f32 end;
                        u8 unk8[0x130 - 0x8];
                        s32 unk130;
                        s32 unk134;
                        f32 frame;
                        f32 prevFrame;
                        f32 step;
} FxObjAnim;
# 74 "include/battle/btl_char_fx.h"
typedef struct FxObj {
                u8 unk0[0xC];
                s32 chara;
                s32 id;
                u8 unk14[0x91C - 0x14];
                FxObjAction * __ptr32 __uptr action;
                u8 unk920[0x950 - 0x920];
                Vec4 pos;
                Vec4 rot;
                u8 unk970[0x9A0 - 0x970];
                u8 mtx[0x40];
                u8 unk9E0[0xA24 - 0x9E0];
                s32 unkA24;
                u8 unkA28[0xA40 - 0xA28];
                u32 flags;

                u8 unkA44[0xB40 - 0xA44];
                FxObjAnim anim;
} FxObj;


typedef struct FxPartner {
              s32 active;
              s32 res;
              s32 objId;
} FxPartner;


typedef struct FxChr {
                 s32 player;
                 s32 pad;
                 s32 side;
                 s32 objId;
                 u8 unk10[0x494 - 0x10];
                 s32 camTrace;
                 u8 unk498[0x4A0 - 0x498];
                 f32 camYaw;
                 u8 unk4A4[0xDD0 - 0x4A4];
                 Vec4 hitPos;
                 u8 unkDE0[0xDF0 - 0xDE0];
                 s32 hitKind;
                 u8 unkDF4[0x1330 - 0xDF4];
                 FxPartner partner;
                 s32 unk133C;
                 f32 filter;
                 s32 unk1344;
                 s32 charaFxOn;
                 s32 trigger1E;
                 s32 trigger1F;
                 s32 unk1354;
                 u8 unk1358[0x1360 - 0x1358];
                 Vec4 unk1360;
} FxChr;


typedef struct FxPosArg {
               Vec4 pos;
               Vec4 pos2;
               s32 kind;
               s32 objId;
               s32 unk28;
               s32 unk2C;
} FxPosArg;


typedef struct FxHitArg {
               Vec4 pos;
               s32 objId;
               s32 kind;
               s32 unk18;
               f32 scale;
} FxHitArg;


typedef struct FxHitArg2 {
               Vec4 pos;
               u16 objId;
               u16 objId2;
               u16 code;
               u16 unk16;
               s16 level;
               u8 type;
               u8 unk1B;
               s16 unk1C;
               f32 unk20;
               f32 unk24;
               f32 unk28;
               f32 unk2C;
               s32 size;
               s32 unk34;
               s32 unk38;
               s32 unk3C;
               u8 unk40;
               u8 unk41;
               u8 unk42[0xE];
} FxHitArg2;


typedef struct FxArg3 {
              s32 objId;
              s32 unk4;
              f32 scale;
              s32 unkC;
} FxArg3;


typedef struct FxArg2 {
              s32 objId;
              f32 scale;
              s32 unk8[2];
} FxArg2;


typedef struct FxDirArg {
               Vec4 dir;
               s32 objId;
               s32 unk14;
               f32 scale;
               s32 unk1C;
} FxDirArg;


typedef struct FxLineArg {
               Vec4 pos;
               s32 r;

               s32 gba[3];
               f32 unk20;
               f32 unk24;
               f32 unk28;
               f32 unk2C;
               f32 unk30;
               s32 unk34;
               s32 unk38;
               s32 objId;
               s32 unk40;
               s32 unk44;
               s32 unk48;
               s32 unk4C;
               s32 unk50;
} __attribute__((aligned(16))) FxLineArg;


typedef struct FxSave {
                 u8 unk0[0x1608];
                 s32 flags;
} FxSave;


void BtlFx_SpawnFlashReq20(FxChr *chr);
void BtlFx_SpawnFlashReq2B(FxChr *chr);
void BtlFx_SpawnHitSparkReq17(FxChr *chr);
s32 BtlFx_UpdateAura(FxChr *chr);
void BtlFx_UpdateChargeFx(FxChr *chr);
s32 BtlFx_UpdatePowerUpLook(FxChr *chr);
void BtlFx_SpawnReq6(FxChr *chr);
void BtlFx_UpdateScreenFilter(FxChr *chr);
void BtlFx_SpawnBurstReqC(FxChr *chr);
void BtlFx_SpawnFastMoveFx(FxChr *chr);
void BtlFx_SpawnSpeedLines(FxChr *chr);


void BtlFx_SpawnReq18(FxChr *chr);
void BtlFx_UpdateGroundFx(FxChr *chr);
void BtlFx_UpdateWaterFx(FxChr *chr);
void BtlFx_UpdateAimedFxReq28(FxChr *chr);
void BtlFx_UpdateReq1A(FxChr *chr);
void BtlFx_UpdateReq38(FxChr *chr);
void BtlFx_SpawnReq37(FxChr *chr);
void BtlFx_SpawnFlashReq2E(FxChr *chr);
void BtlFx_UpdateCharaFx(FxChr *chr);
void BtlFx_SpawnClashFlash(FxChr *chr);
void BtlFx_TriggerObjReq1D(FxChr *chr);
void BtlFx_TriggerObjReq1E(FxChr *chr);
void BtlFx_TriggerObjReq1F(FxChr *chr);
void BtlFx_UpdateObjFlagReq3(FxChr *chr);
void BtlFx_UpdateOccludedFlag(FxChr *chr);
void BtlFx_UpdateObjCmdFlag137(FxChr *chr);
void BtlFx_UpdateSubStateFlag96(FxChr *chr);
void BtlFx_UpdateObjFlag80(FxChr *chr);
void BtlFx_FireKiBlast(FxChr *chr);


void BtlFx_HandleImpactEvents(FxChr *chr);
void BtlFx_HandleEvent1(FxChr *chr);
void BtlFx_HandleFlag30Events(FxChr *chr);
void BtlFx_PlaySwingSound(FxChr *chr);
void BtlFx_SpawnPartFxEvent8(FxChr *chr);
void BtlFx_SpawnPartFlashes(FxChr *chr);
s32 BtlFx_PushBackOnEvent400(FxChr *chr);
s32 BtlFx_SetObjMaskOnEvent400(FxChr *chr);
void BtlFx_ShakeCamOnEvent(FxChr *chr);
void BtlFx_VibrateOnEvent(FxChr *chr);
void BtlFxObj_HandleFlagEvents(FxObj *obj);
void BtlFxObj_PlayEventSounds(FxObj *obj);
void BtlFxObj_HandleSubStateEvents(FxObj *obj);
void BtlFx_UpdateObjEvents(FxChr *chr);
void BtlFx_UpdateAll(FxChr *chr);
void BtlFx_UpdateAfterHits(FxChr *chr);
void BtlFx_UpdatePostScene(FxChr *chr);
void BtlFx_UpdateLate(FxChr *chr);
void BtlFx_UpdateStageFxRequest(FxChr *chr);
void BtlFx_UpdateStageFx(void);
void BtlFx_UpdateRoster(void);
void BtlFxObj_Place(FxObj *obj, Vec4 *pos, Vec4 *rot);
void BtlPartner_HandleEvents(FxObj *obj, FxChr *chr);
s32 BtlPartner_IsActive(FxChr *chr);
void BtlPartner_Attach(FxChr *chr, s32 res, s32 objId);
void BtlPartner_Release(FxChr *chr);
void BtlPartner_Update(FxChr *chr);
void BtlPartner_UpdateEvents(FxChr *chr);
void BtlPartner_PlayAnim(FxChr *chr, s32 anim);
s32 BtlPartner_StepAnim(FxChr *chr);
void BtlPartner_SetFlag10(FxChr *chr, s32 on);
void BtlPartner_LinkToOwner(FxChr *chr);
FxObj *BtlPartner_GetObj(FxChr *chr);
void BtlPartner_PushAngle(FxChr *chr, f32 yaw, f32 speed, f32 arg);
void BtlPartner_PushDir(FxChr *chr, Vec4 *dir, f32 speed, f32 arg);
void BtlPartner_SetObjFloats(FxChr *chr, f32 a, f32 b);
void BtlPartner_SetFlag80(FxChr *chr, s32 on);
# 680 "/tmp/mega-install13/src/battle/btl_char_fx.c" 2
# 692 "/tmp/mega-install13/src/battle/btl_char_fx.c"
extern void *memset(void *dst, s32 c, u32 n);
extern f32 Port_atan2f(f32 y, f32 x);
extern void Vec4_Copy(Vec4 *dst, Vec4 *src);
extern f32 Vec3_Length(Vec4 *v);
extern f32 BtlUtil_WrapAngle(f32 a);


extern s32 BtlChar_TestMemberUnk70(FxChr *chr);





extern void BtlCharApi_GetNodePos(s32 objId, s32 part, Vec4 *out);

extern void BtlOpp_GetDelta(FxChr *chr, Vec4 *out);
extern s32 BtlParam_GetFlags(FxChr *chr);
extern void BtlParam_GetUnk0(FxChr *chr);

extern void ChrCam_AddShake(FxChr*,f32,f32);
extern int Port_NetActive(void),BattleReplay_IsActive(void);

extern s32 BtlKiBlast_GetType(FxChr *chr);
extern s32 BtlKiBlast_GetUnk3(FxChr *chr);
extern void BtlObj_SetColorMode(FxObj *obj, s32 bit, s32 on);
extern s32 BtlObj_GetNodeSide(s32 kind);
extern void EftSpdLine_SpawnBodyTrails(s32 objId);
extern void EftAura_SetLevel(s32 objId, f32 level);
extern void EftAura_Command(s32 objId, s32 cmd);
extern void EftDisc_SpawnHeld(FxHitArg *arg, s32 kind);
extern void EftGlow_Request(s32 player, s32 cmd);
extern s32 EftCharge_IsActive(s32 objId);
extern void EftCharge_Start(s32 *arg);
extern void EftCharge_Burst(s32 objId);
extern void EftCharge_Stop(s32 objId);
extern s32 EftBlastCharge_Start(FxHitArg *arg);

extern void EftRay_CreateByValue(FxLineArg arg);




extern void EftShotFx_Start(s32 objId, s32 kind);

extern void EftShock_Start(s32 *arg);
extern void StgBlur_SetPasses(s32 view, s32 mode);
extern void StgBlur_SetCenter(s32 view, Vec4 *pos, s32 arg);
extern void StgBlur_SetColor0Rgba(s32 view, s32 r, s32 g, s32 b, s32 a);
extern void StgBlur_SetColor1Rgba(s32 view, s32 r, s32 g, s32 b, s32 a);
extern void StgBlur_SetColor2Rgba(s32 view, s32 r, s32 g, s32 b, s32 a);
extern void StgBlur_SetColor3Rgba(s32 view, s32 r, s32 g, s32 b, s32 a);


void BtlFx_SpawnFlashReq20(FxChr *chr) {
    FxPosArg arg;

    if (((__typeof__(*(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_TestFxBit))) *)(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_TestFxBit)))(chr, 0x20)) {
        arg.kind = 0xE;
        arg.objId = chr->objId;
        arg.unk28 = 0;
        BtlCharApi_GetNodePos(chr->objId, 0x2E, &arg.pos);
        ({ __auto_type __r2l15 = (&((__typeof__(*(((FxPose * __ptr32 __uptr (* __ptr32 __uptr )(FxChr *chr))BtlChar_GetPos))) *)(((FxPose * __ptr32 __uptr (* __ptr32 __uptr )(FxChr *chr))BtlChar_GetPos)))(chr)->unk80); __auto_type __r2l16 = (&arg.pos2); Vec4_Copy(__r2l16, __r2l15); });
        ((__typeof__(*(((void (* __ptr32 __uptr )(FxPosArg *arg))EftImpact_SpawnHit))) *)(((void (* __ptr32 __uptr )(FxPosArg *arg))EftImpact_SpawnHit)))(&arg);
        ((__typeof__(*(((void (* __ptr32 __uptr )(FxChr *chr, s32 sound))BtlCharSnd_PlayCommon))) *)(((void (* __ptr32 __uptr )(FxChr *chr, s32 sound))BtlCharSnd_PlayCommon)))(chr, 0x46);
    }
}


void BtlFx_SpawnFlashReq2B(FxChr *chr) {
    FxPosArg arg;

    if (((__typeof__(*(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_TestFxBit))) *)(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_TestFxBit)))(chr, 0x2B)) {
        arg.kind = 0xD;
        arg.objId = chr->objId;
        arg.unk28 = 0;
        ({ __auto_type __r2l17 = (&((__typeof__(*(((FxPose * __ptr32 __uptr (* __ptr32 __uptr )(FxChr *chr))BtlChar_GetPos))) *)(((FxPose * __ptr32 __uptr (* __ptr32 __uptr )(FxChr *chr))BtlChar_GetPos)))(chr)->unk80); __auto_type __r2l18 = (&arg.pos2); Vec4_Copy(__r2l18, __r2l17); });
        BtlCharApi_GetNodePos(chr->objId, 0x10, &arg.pos);
        ((__typeof__(*(((void (* __ptr32 __uptr )(FxPosArg *arg))EftImpact_SpawnHit))) *)(((void (* __ptr32 __uptr )(FxPosArg *arg))EftImpact_SpawnHit)))(&arg);
    }
}


void BtlFx_SpawnHitSparkReq17(FxChr *chr) {
    FxHitArg arg;
    s32 type;

    if (((__typeof__(*(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_TestFxBit))) *)(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_TestFxBit)))(chr, 0x17)) {
        type = BtlKiBlast_GetType(chr);
        Vec4_Copy(&arg.pos, &chr->hitPos);
        arg.objId = chr->objId;
        arg.kind = chr->hitKind;
        arg.unk18 = BtlKiBlast_GetUnk3(chr);
        arg.scale = 0x800000p-23f;
        if (BtlChar_TestMemberUnk70(chr)) {
            type = 1;
        }
        if (arg.kind == 0x15) {
            arg.kind = 0x1F;
        }
        if (arg.kind == 0x23) {
            arg.kind = 0x2D;
        }
        if (type == 5) {
        } else if (type == 4) {
            ({ __auto_type __r2l19 = (BtlObj_GetNodeSide(arg.kind)); __auto_type __r2l20 = (&arg); EftDisc_SpawnHeld(__r2l20, __r2l19); });
        } else if (type == 2) {
        } else if (type == 3) {
        } else {
            EftBlastCharge_Start(&arg);
        }
    }
}






s32 BtlFx_UpdateAura(FxChr *chr) {
    FxObj * __ptr32 __uptr obj = ((__typeof__(*(((FxObj * __ptr32 __uptr (* __ptr32 __uptr )(FxChr *chr))BtlChar_GetObj))) *)(((FxObj * __ptr32 __uptr (* __ptr32 __uptr )(FxChr *chr))BtlChar_GetObj)))(chr);
    FxGauge * __ptr32 __uptr g = ((__typeof__(*(((FxGauge * __ptr32 __uptr (* __ptr32 __uptr )(FxChr *chr))BtlMember_GetActiveGauge))) *)(((FxGauge * __ptr32 __uptr (* __ptr32 __uptr )(FxChr *chr))BtlMember_GetActiveGauge)))(chr);
    f32 level;

    if (g->kiMax > 0) {
        level = (f32)g->ki / (f32)g->kiMax;
        if (level < 0x800000p-24f) {
            level = 0x0p0f;
        }
    } else {
        level = 0x0p0f;
    }
    if (BtlParam_GetFlags(chr) & 0x10) {
        if (!((__typeof__(*(((s32 (* __ptr32 __uptr )(FxChr *chr))BtlMember_HasAnyListedAbility))) *)(((s32 (* __ptr32 __uptr )(FxChr *chr))BtlMember_HasAnyListedAbility)))(chr)) {
            level = 0x0p0f;
        }
    }
    if (obj->flags & 0x40000) {
        level = 0x800000p-23f;
    }
    if (((__typeof__(*(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_TestFxBit))) *)(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_TestFxBit)))(chr, 0x13)) {
        level = 0x800000p-23f;
    }
    if (((__typeof__(*(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_TestFxBit))) *)(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_TestFxBit)))(chr, 0x14)) {
        level = 0x0p0f;
        EftAura_Command(chr->objId, 7);
    }

    {int c=BtlCharApi_GetChara(chr->objId),tier=FxShakeBand(chr->objId,c);
     int held=((__typeof__(*(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_TestFxBit))) *)(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_TestFxBit)))(chr,7)&&!((__typeof__(*(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_TestFxBit))) *)(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_TestFxBit)))(chr,0x14);
     float amount=Port_Beta8ChargeUpdate(chr->player,chr->objId,c,held);
     if(amount>0&&!((__typeof__(*(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_TestFxBit))) *)(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_TestFxBit)))(chr,0x14)){
      float charging=0x800000p-24f+0x800000p-24f*amount;if(level<charging)level=charging;
      if(held)({ __auto_type __r2l21 = (0xccccccp-26f); __auto_type __r2l22 = (FxShake(tier,0)*amount); __auto_type __r2l23 = (chr); ChrCam_AddShake(__r2l23, __r2l22, __r2l21); });
     }}

    if (level > 0x0p0f) {
        EftAura_Command(chr->objId, 0);
        EftAura_SetLevel(chr->objId, level);
    } else {
        EftAura_Command(chr->objId, 1);
    }
    if (!(BtlParam_GetFlags(chr) & 0x10)) {



        if(((__typeof__(*(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_TestFxBit))) *)(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_TestFxBit)))(chr,7)&&!((__typeof__(*(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_TestFxBit))) *)(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_TestFxBit)))(chr,8)&&!((__typeof__(*(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_TestFxBit))) *)(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_TestFxBit)))(chr,0x14)&&!Port_NetActive()&&!BattleReplay_IsActive()){
            int c=BtlCharApi_GetChara(chr->objId);
            if(FxShakeBand(chr->objId,c)||c==224||c==234){extern void Port_EftAuraHoldCharge(int);Port_EftAuraHoldCharge(chr->objId);}
        }

        if (((__typeof__(*(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_IsFxBitNew))) *)(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_IsFxBitNew)))(chr, 7)) {
            EftAura_Command(chr->objId, 2);

            { int tier=({ __auto_type __r2l24 = (BtlCharApi_GetChara(chr->objId)); __auto_type __r2l25 = (chr->objId); FxShakeBand(__r2l25, __r2l24); });
              if(tier&&!Port_NetActive()&&!BattleReplay_IsActive())({ __auto_type __r2l26 = (0xccccccp-26f); __auto_type __r2l27 = (FxShake(tier,1)); __auto_type __r2l28 = (chr); ChrCam_AddShake(__r2l28, __r2l27, __r2l26); }); }

            BtlParam_GetUnk0(chr);
        }
        if (((__typeof__(*(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_IsFxBitEnded))) *)(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_IsFxBitEnded)))(chr, 7)) {
            EftAura_Command(chr->objId, 3);
            BtlParam_GetUnk0(chr);
        }
        if (((__typeof__(*(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_TestFxBit))) *)(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_TestFxBit)))(chr, 8)) {
            EftAura_Command(chr->objId, 4);
            BtlParam_GetUnk0(chr);
        }
    }
}


void BtlFx_UpdateChargeFx(FxChr *chr) {
    s32 arg[4];

    if (((__typeof__(*(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_TestFxBit))) *)(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_TestFxBit)))(chr, 7)) {
        if (!EftCharge_IsActive(chr->objId)) {
            arg[0] = chr->objId;
            EftCharge_Start(arg);
        }
    } else if (EftCharge_IsActive(chr->objId)) {
        EftCharge_Stop(chr->objId);
    }
    if (((__typeof__(*(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_TestFxBit))) *)(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_TestFxBit)))(chr, 8)) {
        EftCharge_Burst(chr->objId);

        if(((__typeof__(*(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_IsFxBitNew))) *)(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_IsFxBitNew)))(chr,8)){int tier=({ __auto_type __r2l29 = (BtlCharApi_GetChara(chr->objId)); __auto_type __r2l30 = (chr->objId); FxShakeBand(__r2l30, __r2l29); });if(tier&&!Port_NetActive()&&!BattleReplay_IsActive())({ __auto_type __r2l31 = (0xccccccp-26f); __auto_type __r2l32 = (FxShake(tier,1)); __auto_type __r2l33 = (chr); ChrCam_AddShake(__r2l33, __r2l32, __r2l31); });}

    }
}


s32 BtlFx_UpdatePowerUpLook(FxChr *chr) {
    FxObj * __ptr32 __uptr obj = ((__typeof__(*(((FxObj * __ptr32 __uptr (* __ptr32 __uptr )(FxChr *chr))BtlChar_GetObj))) *)(((FxObj * __ptr32 __uptr (* __ptr32 __uptr )(FxChr *chr))BtlChar_GetObj)))(chr);

    if (!(BtlParam_GetFlags(chr) & 0x10) || ((__typeof__(*(((s32 (* __ptr32 __uptr )(FxChr *chr))BtlMember_HasAnyListedAbility))) *)(((s32 (* __ptr32 __uptr )(FxChr *chr))BtlMember_HasAnyListedAbility)))(chr)) {
        if (((__typeof__(*(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_TestFxBit))) *)(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_TestFxBit)))(chr, 5)) {
            EftGlow_Request(chr->player, 2);
            EftAura_Command(chr->player, 5);
            BtlObj_SetColorMode(obj, 6, 0);
        } else {
            if (((__typeof__(*(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_IsFxBitNew))) *)(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_IsFxBitNew)))(chr, 4)) {
                EftGlow_Request(chr->player, 0);
                EftAura_Command(chr->player, 6);
                BtlObj_SetColorMode(obj, 6, 1);
            }
            if (((__typeof__(*(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_IsFxBitEnded))) *)(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_IsFxBitEnded)))(chr, 4)) {
                EftGlow_Request(chr->player, 1);
                EftAura_Command(chr->player, 5);
                BtlObj_SetColorMode(obj, 6, 0);
            }
        }
    }
}


void BtlFx_SpawnReq6(FxChr *chr) {
    s32 arg[4];

    if (((__typeof__(*(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_TestFxBit))) *)(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_TestFxBit)))(chr, 6)) {
        arg[0] = chr->objId;
        EftShock_Start(arg);
    }
}






void BtlFx_UpdateScreenFilter(FxChr *chr) {
    u8 a, b, c;

    if (((__typeof__(*(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_TestFxBit))) *)(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_TestFxBit)))(chr, 9)) {
        chr->filter += 0xaaaaabp-26f;
        if (chr->filter > 0x800000p-23f) {
            chr->filter = 0x800000p-23f;
        }
    } else if (((__typeof__(*(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_TestFxBit))) *)(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_TestFxBit)))(chr, 0xA)) {
        chr->filter = 0x800000p-23f;
    } else {
        chr->filter -= 0xaaaaabp-25f;
        if (chr->filter < 0x0p0f) {
            chr->filter = 0x0p0f;
        }
    }
    a = chr->filter * 0x800000p-20f;
    b = chr->filter * 0x800000p-18f;
    c = chr->filter * 0x800000p-16f;
    StgBlur_SetPasses(chr->side, 3);
    StgBlur_SetColor3Rgba(chr->side, 0x80, 0x80, 0x80, 0x40);
    StgBlur_SetColor0Rgba(chr->side, 0x80, 0x80, 0x80, a);
    StgBlur_SetColor1Rgba(chr->side, 0x80, 0x80, 0x80, b);
    StgBlur_SetColor2Rgba(chr->side, 0x80, 0x80, 0x80, c);
    if (((__typeof__(*(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_TestFxBit))) *)(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_TestFxBit)))(chr, 9)) {
        ({ __auto_type __r2l34 = (&((__typeof__(*(((FxPose * __ptr32 __uptr (* __ptr32 __uptr )(FxChr *chr))BtlChar_GetPos))) *)(((FxPose * __ptr32 __uptr (* __ptr32 __uptr )(FxChr *chr))BtlChar_GetPos)))(chr)->unk80); __auto_type __r2l35 = (chr->side); StgBlur_SetCenter(__r2l35, __r2l34, 0); });
    }
}


void BtlFx_SpawnBurstReqC(FxChr *chr) {
    if (((__typeof__(*(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_TestFxBit))) *)(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_TestFxBit)))(chr, 0xC)) {
        EftShotFx_Start(chr->objId, 0);
    }
    if (((__typeof__(*(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_TestFxBit))) *)(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_TestFxBit)))(chr, 0xD)) {
        EftShotFx_Start(chr->objId, 1);
    }
    if (((__typeof__(*(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_TestFxBit))) *)(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_TestFxBit)))(chr, 0xE)) {
        EftShotFx_Start(chr->objId, 2);
    }
    if (((__typeof__(*(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_TestFxBit))) *)(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_TestFxBit)))(chr, 0xF)) {
        EftShotFx_Start(chr->objId, 3);
    }
}


void BtlFx_SpawnFastMoveFx(FxChr *chr) {
    FxPose * __ptr32 __uptr pose;

    if (((__typeof__(*(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_TestFxBit))) *)(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_TestFxBit)))(chr, 0xB)) {
        pose = ((__typeof__(*(((FxPose * __ptr32 __uptr (* __ptr32 __uptr )(FxChr *chr))BtlChar_GetPos))) *)(((FxPose * __ptr32 __uptr (* __ptr32 __uptr )(FxChr *chr))BtlChar_GetPos)))(chr);
        if (pose->unk98 > 0xa3d70ap-30f) {
            if (Vec3_Length(&pose->vel) / pose->unk98 > 0x800000p-24f) {
                EftSpdLine_SpawnBodyTrails(chr->objId);
            }
        }
    }
}
# 1006 "/tmp/mega-install13/src/battle/btl_char_fx.c"
void BtlFx_SpawnSpeedLines(FxChr *chr) {
    f32 angle;
    f32 eps;

    if (((__typeof__(*(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_TestFxBit))) *)(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_TestFxBit)))(chr, 0x15)) {
        FxLineArg arg = { { 0x0p0f, 0x0p0f, 0x0p0f, 0x800000p-23f }, 0x80, { 0x80, 0x80, 0x40 }, 0x800000p-23f, 0xc80000p-14f, 0xc00000p-23f, 0x0p0f, 0xc80000p-18f,
                          2, 0x30, chr->objId, 1, 1, 0, 0, 1 };
        Vec4 d;

        BtlOpp_GetDelta(chr, &d);
        eps = 0x83126ep-33f;
        angle = 0x0p0f;
        if (__builtin_fabsf(d.x) > eps || __builtin_fabsf(d.z) > eps) {
            angle = BtlUtil_WrapAngle(Port_atan2f(d.x, d.z) - chr->camYaw);
        }
        arg.unk20 = __builtin_fabsf(angle) / 0xc90fdap-22f * 0x800000p-24f + 0x999999p-25f;
        arg.unk2C = (-0xa00000p-19f) - Vec3_Length(&d) * 0xccccccp-27f;
        if (arg.unk2C < (-0xc80000p-18f)) {
            arg.unk2C = (-0xc80000p-18f);
        }
        EftRay_CreateByValue(*(FxLineArg * __ptr32 __uptr )(&arg));
    }
}
# 1037 "/tmp/mega-install13/src/battle/btl_char_fx.c"
extern void *memset(void *dst, s32 c, u32 n);
extern void Vec4_Copy(Vec4 *dst, Vec4 *src);
extern f32 Vec3_Length(Vec4 *v);
extern f32 Mathf_Sin(f32 a);
extern f32 Mathf_Cos(f32 a);
extern f32 BtlUtil_WrapAngle(f32 a);



extern s32 BtlChar_TestMemberUnk70(FxChr *chr);





extern void BtlCharApi_GetNodePos(s32 objId, s32 part, Vec4 *out);

extern s32 BtlChar_TestPrevFlag(FxChr *chr, s32 flag);
extern s32 BtlParam_GetFlags(FxChr *chr);
extern f32 BtlAtk_GetLaunchAngleAOf(FxChr *chr, s32 param);
extern f32 BtlAtk_GetLaunchAngleBOf(FxChr *chr, s32 param);
extern s32 BtlKiBlast_GetType(FxChr *chr);
extern s32 BtlKiBlast_GetUnk3(FxChr *chr);
extern s32 BtlStage_GetWaterLevel(f32 *height);
extern s32 BtlObj_GetNodeSide(s32 kind);
extern void EftBubble_StartBurst(s32 objId);
extern void EftWater_SetWake(s32 objId, s32 off);

extern void EftWater_AddSplashFor(s32 objId, Vec4 pos, s32 arg, f32 speed);




extern void EftAbsorb_Start(FxArg2 *arg);
extern void EftAbsorb_Stop(s32 objId);
extern void EftAbsorb_StartHands(FxArg2 *arg);

extern void EftBodyFx_Start(FxArg3 arg);




extern void EftBodyFx_Stop(s32 objId);
extern void EftRushBurst_Start(FxDirArg *arg);
extern void EftRushBurst_Stage2(s32 objId);
extern void EftRushBurst_Stop(s32 objId);

extern void EftRay_StartHit(s32 objId, Vec4 pos, s32 a, s32 b, s32 c, f32 scale);





extern void EftGndDust_SetSlide(s32 objId, s32 off, f32 scale);
extern void EftGndDust_SetDash(s32 objId, s32 off, f32 scale);
extern void EftGndDust_SpawnBurst(s32 objId, f32 a, f32 b);
extern void EftGndDust_SpawnLanding(s32 objId, Vec4 *pos, Vec4 *normal, f32 scale);
extern void EftGndDust_Stub(s32 objId, f32 scale);
extern void EftGndDust_SpawnImpact(s32 objId, Vec4 *pos, f32 scale);
extern void EftCharaFx_Start(FxArg2 *arg);
extern void EftCharaFx_Stop(s32 objId);
extern void EftImpact_SpawnHitScaled(FxPosArg *arg, f32 size);
extern void Vec4_Lerp(Vec4 *out, Vec4 *a, Vec4 *b, f32 t);
extern s32 BtlOpp_GetObjId(FxChr *chr);
extern s32 BtlCharApi_IsModelNew(s32 objId);


extern void BtlCharApi_ShakeCamsNear(Vec4 *pos, f32 near, f32 far, f32 strength, f32 time);
extern void BtlObjFlash_Start(FxObj *obj, s32 kind);
extern void BtlObj_SetEyeFrame(FxObj *obj, s32 arg);
extern s32 BtlObj_GetMouthMode(FxObj *obj);
extern s32 BtlObj_GetEyeFrame(FxObj *obj);
extern void BtlObj_SetSubState(FxObj *obj, s32 state, s32 arg);

extern f32 BtlOpp_GetDistance(FxChr *chr);
extern void BtlChar_ToggleHeldFlag(FxChr *chr, s32 flag);
extern f32 BtlAct_GetHeight(FxChr *chr);
extern f32 BtlCharApi_GetHeight(s32 objId);
extern s32 BtlKiBlast_GetCurrentKind(FxChr *chr);
extern s32 BtlKiBlast_GetFlags(FxChr *chr);
extern f32 BtlKiBlast_GetSpeed(FxChr *chr);
extern f32 BtlKiBlast_GetTurnRate(FxChr *chr);
extern s32 BtlKiBlast_GetFrames(FxChr *chr);
extern s32 BtlKiBlast_GetUnk31(FxChr *chr);
extern s32 BtlKiBlast_GetHits(FxChr *chr);
extern f32 BtlKiBlast_GetUnk28(FxChr *chr);
extern f32 BtlKiBlast_GetUnk2C(FxChr *chr);
extern s32 BtlObjAnim_GetEventArg(FxObj *obj, u64 mask);


extern void Vec3_Normalize(Vec4 *out, Vec4 *in);
extern void Vec3_RotateAxis(Vec4 *out, Vec4 *a, Vec4 *b, f32 s);
extern void Vec3_RotateY(Vec4 *out, Vec4 *in, f32 s);
extern void EftDisc_Throw(FxHitArg2 *arg);
extern void EftDisc_SpawnFromNode(FxHitArg2 *arg);

extern void EftKiBlast_Fire(FxHitArg2 arg);





extern void EftKiBomb_Fire(FxHitArg2 arg);





extern void EftKiObj_Create(FxHitArg2 arg);




extern f32 BtlChar_RandF(void);
extern s32 BtlChar_FrameMod(s32 n);
extern void BtlChar_SetSmallVibration(FxChr *chr, f32 seconds);


void BtlFx_SpawnReq18(FxChr *chr) {
    Vec4 pos;

    if (((__typeof__(*(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_TestFxBit))) *)(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_TestFxBit)))(chr, 0x18)) {
        BtlCharApi_GetNodePos(chr->objId, 0x11, &pos);
        EftRay_StartHit(chr->objId, *(Vec4 * __ptr32 __uptr )(&pos), 0, 0, 1, 0x800000p-24f);
    }
}
# 1175 "/tmp/mega-install13/src/battle/btl_char_fx.c"
static inline void Fx_FootDust(s32 objId, Vec4 *pos, f32 scale) {
    EftGndDust_SpawnImpact(objId, pos, scale);
}

void BtlFx_UpdateGroundFx(FxChr *chr) {
    Vec4 a;
    Vec4 b;
    f32 water;
    s32 under;

    if (((__typeof__(*(((FxPose * __ptr32 __uptr (* __ptr32 __uptr )(FxChr *chr))BtlChar_GetPos))) *)(((FxPose * __ptr32 __uptr (* __ptr32 __uptr )(FxChr *chr))BtlChar_GetPos)))(chr)->unkD0 & 0x30000065) {
        ((__typeof__(*(((void (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_ClearFxBit))) *)(((void (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_ClearFxBit)))(chr, 0x2F);
        ((__typeof__(*(((void (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_ClearFxBit))) *)(((void (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_ClearFxBit)))(chr, 0x30);
        ((__typeof__(*(((void (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_ClearFxBit))) *)(((void (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_ClearFxBit)))(chr, 0x31);
        ((__typeof__(*(((void (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_ClearFxBit))) *)(((void (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_ClearFxBit)))(chr, 0x32);
        ((__typeof__(*(((void (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_ClearFxBit))) *)(((void (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_ClearFxBit)))(chr, 0x33);
        ((__typeof__(*(((void (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_ClearFxBit))) *)(((void (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_ClearFxBit)))(chr, 0x34);
        ((__typeof__(*(((void (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_ClearFxBit))) *)(((void (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_ClearFxBit)))(chr, 0x35);
        ((__typeof__(*(((void (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_ClearFxBit))) *)(((void (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_ClearFxBit)))(chr, 0x36);
    }

    {extern void Port_GroundChargeTouch(int,void*,void*,int,float,int,long long);extern long long Port_CharaPowerValue(int,int);extern int BtlCharApi_GetCostume(int);extern float BtlCharApi_GetHeight(int);extern int Battle_GetStage(void);extern int BtlAct_GetCurrent(void*),Port_SequencePartner(int),Port_StoryHeld(int),BtlCharApi_IsHidden(int);
     FxPose* __ptr32 __uptr p=((__typeof__(*(((FxPose * __ptr32 __uptr (* __ptr32 __uptr )(FxChr *chr))BtlChar_GetPos))) *)(((FxPose * __ptr32 __uptr (* __ptr32 __uptr )(FxChr *chr))BtlChar_GetPos)))(chr);int wet=BtlStage_GetWaterLevel(&water)&&p->unkB0.y>=water;
     long long power=({ __auto_type __r2l36 = (BtlCharApi_GetCostume(chr->objId)); __auto_type __r2l37 = (BtlCharApi_GetChara(chr->objId)); Port_CharaPowerValue(__r2l37, __r2l36); });
     {extern void Port_GroundChargeAtmosphereTouch(int,long long,int,int,int);
      int eligible=!BtlCharApi_IsHidden(chr->objId)&&!Port_StoryHeld(chr->player)&&Port_SequencePartner(chr->player)<0&&BtlMember_GetHealthRatio((BtlMemberChr* __ptr32 __uptr )chr)>0;
      ({ __auto_type __r2l38 = (eligible); __auto_type __r2l39 = (((__typeof__(*(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 flag))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 flag))BtlChar_TestFlag)))(chr,6)); __auto_type __r2l40 = (BtlAct_GetCurrent(chr)==0x37&&((__typeof__(*(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_TestFxBit))) *)(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_TestFxBit)))(chr,7)); __auto_type __r2l41 = (power); __auto_type __r2l42 = (chr->player); Port_GroundChargeAtmosphereTouch(__r2l42, __r2l41, __r2l40, __r2l39, __r2l38); });}

     int ok=BtlAct_GetCurrent(chr)==0x37&&((__typeof__(*(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_TestFxBit))) *)(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_TestFxBit)))(chr,7)&&((__typeof__(*(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 flag))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 flag))BtlChar_TestFlag)))(chr,0xF)&&!wet&&!BtlCharApi_IsHidden(chr->objId)&&!Port_StoryHeld(chr->player)&&Port_SequencePartner(chr->player)<0;

     {extern int Port_Setting(const char*,int);extern void Port_GroundTrace(const char*,int,int,int,int);static int seen[16];
      if(Port_Setting("ground_charge_fx",0)>0&&BtlAct_GetCurrent(chr)==0x37&&((__typeof__(*(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_TestFxBit))) *)(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_TestFxBit)))(chr,7)&&chr->player>=0&&chr->player<16&&seen[chr->player]++<12){
       int why=(((__typeof__(*(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 flag))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 flag))BtlChar_TestFlag)))(chr,0xF)?1:0)|(wet?2:0)|(BtlCharApi_IsHidden(chr->objId)?4:0)|(Port_StoryHeld(chr->player)?8:0)|(Port_SequencePartner(chr->player)>=0?16:0);
       Port_GroundTrace("admission(actor,ok,flags,normalYx100)",chr->player,ok,why,(int)(p->unkC0.y*100));}}
     ({ __auto_type __r2l43 = (power); __auto_type __r2l44 = (Battle_GetStage()); __auto_type __r2l45 = (BtlCharApi_GetHeight(chr->objId)); __auto_type __r2l46 = (ok); __auto_type __r2l47 = (&p->unkC0); __auto_type __r2l48 = (&p->unkB0); __auto_type __r2l49 = (chr->player); Port_GroundChargeTouch(__r2l49, __r2l48, __r2l47, __r2l46, __r2l45, __r2l44, __r2l43); });
    }

    if (((__typeof__(*(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_IsFxBitNew))) *)(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_IsFxBitNew)))(chr, 0x30)) {
        EftGndDust_SetSlide(chr->objId, 0, 0x800000p-23f);
    }
    if (((__typeof__(*(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_IsFxBitEnded))) *)(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_IsFxBitEnded)))(chr, 0x30)) {
        EftGndDust_SetSlide(chr->objId, 1, 0x800000p-23f);
    }
    if (((__typeof__(*(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_IsFxBitNew))) *)(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_IsFxBitNew)))(chr, 0x33)) {
        EftGndDust_SetDash(chr->objId, 0, 0x800000p-23f);
    }
    if (((__typeof__(*(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_IsFxBitEnded))) *)(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_IsFxBitEnded)))(chr, 0x33)) {
        EftGndDust_SetDash(chr->objId, 1, 0x800000p-23f);
    }
    if (((__typeof__(*(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_TestFxBit))) *)(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_TestFxBit)))(chr, 0x34)) {
        EftGndDust_SpawnBurst(chr->objId, 0x800000p-23f, 0x800000p-23f);
    }
    if (((__typeof__(*(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_TestFxBit))) *)(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_TestFxBit)))(chr, 0x35)) {
        water = 0x0p0f;
        under = 0;
        if (BtlStage_GetWaterLevel(&water)) {
            if (((__typeof__(*(((FxPose * __ptr32 __uptr (* __ptr32 __uptr )(FxChr *chr))BtlChar_GetPos))) *)(((FxPose * __ptr32 __uptr (* __ptr32 __uptr )(FxChr *chr))BtlChar_GetPos)))(chr)->unkB0.y > water) {
                under = 1;
            }
        }
        if (under) {
            EftGndDust_SpawnBurst(chr->objId, 0x800000p-23f, 0x800000p-23f);
        } else {
            ({ __auto_type __r2l50 = (0x800000p-23f); __auto_type __r2l51 = (&((__typeof__(*(((FxPose * __ptr32 __uptr (* __ptr32 __uptr )(FxChr *chr))BtlChar_GetPos))) *)(((FxPose * __ptr32 __uptr (* __ptr32 __uptr )(FxChr *chr))BtlChar_GetPos)))(chr)->unkC0); __auto_type __r2l52 = (&((__typeof__(*(((FxPose * __ptr32 __uptr (* __ptr32 __uptr )(FxChr *chr))BtlChar_GetPos))) *)(((FxPose * __ptr32 __uptr (* __ptr32 __uptr )(FxChr *chr))BtlChar_GetPos)))(chr)->unkB0); __auto_type __r2l53 = (chr->objId); EftGndDust_SpawnLanding(__r2l53, __r2l52, __r2l51, __r2l50); });
        }
    }
    if (((__typeof__(*(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_TestFxBit))) *)(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_TestFxBit)))(chr, 0x31)) {
        EftGndDust_Stub(chr->objId, 0x800000p-23f);
    }
    if (((__typeof__(*(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_TestFxBit))) *)(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_TestFxBit)))(chr, 0x32)) {
        BtlCharApi_GetNodePos(chr->objId, 0xF, &a);
        a.y = ((__typeof__(*(((FxPose * __ptr32 __uptr (* __ptr32 __uptr )(FxChr *chr))BtlChar_GetPos))) *)(((FxPose * __ptr32 __uptr (* __ptr32 __uptr )(FxChr *chr))BtlChar_GetPos)))(chr)->unkB0.y;
        BtlCharApi_GetNodePos(chr->objId, 0xB, &b);
        b.y = ((__typeof__(*(((FxPose * __ptr32 __uptr (* __ptr32 __uptr )(FxChr *chr))BtlChar_GetPos))) *)(((FxPose * __ptr32 __uptr (* __ptr32 __uptr )(FxChr *chr))BtlChar_GetPos)))(chr)->unkB0.y;
        Fx_FootDust(chr->objId, &a, 0x800000p-23f);
        Fx_FootDust(chr->objId, &b, 0x800000p-23f);
    }
}


void BtlFx_UpdateWaterFx(FxChr *chr) {
    Vec4 pos;
    f32 water;
    FxPose * __ptr32 __uptr pose = ((__typeof__(*(((FxPose * __ptr32 __uptr (* __ptr32 __uptr )(FxChr *chr))BtlChar_GetPos))) *)(((FxPose * __ptr32 __uptr (* __ptr32 __uptr )(FxChr *chr))BtlChar_GetPos)))(chr);

    if (((__typeof__(*(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 flag))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 flag))BtlChar_TestFlag)))(chr, 0x11) != BtlChar_TestPrevFlag(chr, 0x11)) {
        if (!((__typeof__(*(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 flag))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 flag))BtlChar_TestFlag)))(chr, 0x24)) {
            if (BtlStage_GetWaterLevel(&water)) {
                pos.x = pose->pos.x;
                pos.y = water;
                pos.z = pose->pos.z;
                pos.w = 0x800000p-23f;
                ({ __auto_type __r2l54 = (((__typeof__(*(((FxPose * __ptr32 __uptr (* __ptr32 __uptr )(FxChr *chr))BtlChar_GetPos))) *)(((FxPose * __ptr32 __uptr (* __ptr32 __uptr )(FxChr *chr))BtlChar_GetPos)))(chr)->vel.y); __auto_type __r2l55 = (*(Vec4 * __ptr32 __uptr )(&pos)); __auto_type __r2l56 = (chr->objId); EftWater_AddSplashFor(__r2l56, __r2l55, 0, __r2l54); });
                if (((__typeof__(*(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 flag))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 flag))BtlChar_TestFlag)))(chr, 0x11)) {
                    ((__typeof__(*(((void (* __ptr32 __uptr )(FxChr *chr, s32 sound))BtlCharSnd_PlayCommon))) *)(((void (* __ptr32 __uptr )(FxChr *chr, s32 sound))BtlCharSnd_PlayCommon)))(chr, 0x3A);
                } else {
                    ((__typeof__(*(((void (* __ptr32 __uptr )(FxChr *chr, s32 sound))BtlCharSnd_PlayCommon))) *)(((void (* __ptr32 __uptr )(FxChr *chr, s32 sound))BtlCharSnd_PlayCommon)))(chr, 0x3B);
                }
                if (((__typeof__(*(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 flag))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 flag))BtlChar_TestFlag)))(chr, 0x11)) {
                    EftBubble_StartBurst(chr->objId);
                }
            }
        }
    }
    if (((__typeof__(*(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 flag))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 flag))BtlChar_TestFlag)))(chr, 0x12)) {
        if (Vec3_Length(&pose->vel) > 0xcf684ap-21f) {
            ((__typeof__(*(((void (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_SetFxBit))) *)(((void (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_SetFxBit)))(chr, 0x19);
        }
    }
    if (((__typeof__(*(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_IsFxBitNew))) *)(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_IsFxBitNew)))(chr, 0x19)) {
        EftWater_SetWake(chr->objId, 0);
    }
    if (((__typeof__(*(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_IsFxBitEnded))) *)(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_IsFxBitEnded)))(chr, 0x19)) {
        EftWater_SetWake(chr->objId, 1);
    }
}


void BtlFx_UpdateAimedFxReq28(FxChr *chr) {
    FxDirArg arg;
    f32 pitch;
    f32 yaw;

    if (((__typeof__(*(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_IsFxBitNew))) *)(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_IsFxBitNew)))(chr, 0x28)) {
        pitch = BtlAtk_GetLaunchAngleBOf(chr, 0x86);
        yaw = BtlUtil_WrapAngle(((__typeof__(*(((FxPose * __ptr32 __uptr (* __ptr32 __uptr )(FxChr *chr))BtlChar_GetPos))) *)(((FxPose * __ptr32 __uptr (* __ptr32 __uptr )(FxChr *chr))BtlChar_GetPos)))(chr)->yaw + BtlAtk_GetLaunchAngleAOf(chr, 0x86));
        memset(&arg, 0, sizeof(arg));
        arg.objId = chr->objId;
        arg.unk14 = chr->unk1354;
        arg.scale = 0x800000p-23f;
        arg.dir.x = Mathf_Cos(pitch) * Mathf_Sin(yaw);
        arg.dir.y = -Mathf_Sin(pitch);
        arg.dir.z = Mathf_Cos(pitch) * Mathf_Cos(yaw);
        EftRushBurst_Start(&arg);
    }
    if (((__typeof__(*(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_IsFxBitNew))) *)(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_IsFxBitNew)))(chr, 0x29)) {
        EftRushBurst_Stage2(chr->objId);
    }
    if (((__typeof__(*(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_IsFxBitNew))) *)(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_IsFxBitNew)))(chr, 0x2A)) {
        EftRushBurst_Stop(chr->objId);
    }
}


void BtlFx_UpdateReq1A(FxChr *chr) {
    FxArg3 arg;

    if (((__typeof__(*(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_IsFxBitNew))) *)(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_IsFxBitNew)))(chr, 0x1A)) {
        arg.objId = chr->objId;
        arg.scale = 0x800000p-23f;
        arg.unk4 = 0;
        EftBodyFx_Start(*(FxArg3 * __ptr32 __uptr )(&arg));
    }
    if (((__typeof__(*(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_IsFxBitEnded))) *)(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_IsFxBitEnded)))(chr, 0x1A)) {
        EftBodyFx_Stop(chr->objId);
    }
}


void BtlFx_UpdateReq38(FxChr *chr) {
    FxArg2 arg;

    if (((__typeof__(*(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_IsFxBitNew))) *)(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_IsFxBitNew)))(chr, 0x38)) {
        arg.objId = chr->objId;
        arg.scale = 0x800000p-23f;
        EftAbsorb_Start(&arg);
    }
    if (((__typeof__(*(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_IsFxBitEnded))) *)(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_IsFxBitEnded)))(chr, 0x38)) {
        EftAbsorb_Stop(chr->objId);
    }
}


void BtlFx_SpawnReq37(FxChr *chr) {
    FxArg2 arg;

    if (((__typeof__(*(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_TestFxBit))) *)(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_TestFxBit)))(chr, 0x37)) {
        arg.objId = chr->objId;
        arg.scale = 0x800000p-23f;
        EftAbsorb_StartHands(&arg);
    }
}


void BtlFx_SpawnFlashReq2E(FxChr *chr) {
    FxPosArg arg;

    if (((__typeof__(*(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_TestFxBit))) *)(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_TestFxBit)))(chr, 0x2E)) {
        arg.kind = 0xB;
        arg.objId = chr->objId;
        arg.unk28 = 0;
        Vec4_Copy(&arg.pos2, &chr->unk1360);
        BtlCharApi_GetNodePos(chr->objId, 0x11, &arg.pos);
        ((__typeof__(*(((void (* __ptr32 __uptr )(FxPosArg *arg))EftImpact_SpawnHit))) *)(((void (* __ptr32 __uptr )(FxPosArg *arg))EftImpact_SpawnHit)))(&arg);
    }
}


void BtlFx_UpdateCharaFx(FxChr *chr) {
    FxArg2 arg;
    s32 on = 0;

    if (!BtlCharApi_IsModelNew(chr->objId)) {
        switch (*((__typeof__(*(((s32 * __ptr32 __uptr (* __ptr32 __uptr )(FxChr *chr))BtlMember_GetActive))) *)(((s32 * __ptr32 __uptr (* __ptr32 __uptr )(FxChr *chr))BtlMember_GetActive)))(chr)) {
        case 0x37:
        case 0x98:
        case 0x99:
            break;
        default:
            return;
        }
        if (((__typeof__(*(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_TestFxBit))) *)(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_TestFxBit)))(chr, 0x3A)) {
            on = 1;
        } else if (!((__typeof__(*(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_TestFxBit))) *)(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_TestFxBit)))(chr, 0x3B)) {
            if (((__typeof__(*(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 flag))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 flag))BtlChar_TestFlag)))(chr, 0xE)) {
                on = !((__typeof__(*(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 flag))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 flag))BtlChar_TestFlag)))(chr, 0x11);
            }
        }
        if (on) {
            if (chr->charaFxOn == 0) {
                arg.objId = chr->objId;
                arg.scale = 0x800000p-23f;
                EftCharaFx_Start(&arg);
            }
            chr->charaFxOn = 1;
            return;
        }
    }
    if (chr->charaFxOn == 1) {
        EftCharaFx_Stop(chr->objId);
    }
    chr->charaFxOn = 0;
}


void BtlFx_SpawnClashFlash(FxChr *chr) {
    FxPosArg arg;
    Vec4 a;
    Vec4 b;
    s32 shake = 0;
    f32 size = (-0x800000p-23f);

    if (((__typeof__(*(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_TestFxBit))) *)(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_TestFxBit)))(chr, 0x2C)) {
        size = 0xc00000p-22f;
    }
    if (((__typeof__(*(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_TestFxBit))) *)(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_TestFxBit)))(chr, 0x2D)) {
        size = 0xc00000p-21f;
        shake = 1;
    }
    if (size > 0x0p0f) {
        BtlCharApi_GetNodePos(chr->objId, 3, &a);
        ({ __auto_type __r2l57 = (&b); __auto_type __r2l58 = (BtlOpp_GetObjId(chr)); BtlCharApi_GetNodePos(__r2l58, 3, __r2l57); });
        Vec4_Lerp(&arg.pos, &a, &b, 0x800000p-24f);
        arg.objId = chr->objId;
        arg.unk28 = 0;
        ({ __auto_type __r2l59 = (&((__typeof__(*(((FxPose * __ptr32 __uptr (* __ptr32 __uptr )(FxChr *chr))BtlChar_GetPos))) *)(((FxPose * __ptr32 __uptr (* __ptr32 __uptr )(FxChr *chr))BtlChar_GetPos)))(chr)->unk80); __auto_type __r2l60 = (&arg.pos2); Vec4_Copy(__r2l60, __r2l59); });
        arg.kind = 6;
        EftImpact_SpawnHitScaled(&arg, size);
        arg.kind = 0xD;
        EftImpact_SpawnHitScaled(&arg, size);
        {
            f32 near = 0xc80000p-16f;
            f32 far = 0xbb8000p-13f;

            if (shake) {
                BtlCharApi_ShakeCamsNear(&arg.pos, near, far, 0xc00000p-21f, 0xccccccp-26f);
            }
        }
    }
}


void BtlFx_TriggerObjReq1D(FxChr *chr) {
    FxObj * __ptr32 __uptr obj = ((__typeof__(*(((FxObj * __ptr32 __uptr (* __ptr32 __uptr )(FxChr *chr))BtlChar_GetObj))) *)(((FxObj * __ptr32 __uptr (* __ptr32 __uptr )(FxChr *chr))BtlChar_GetObj)))(chr);

    if (((__typeof__(*(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_TestFxBit))) *)(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_TestFxBit)))(chr, 0x1D)) {
        BtlObjFlash_Start(obj, 0);
    }
}


void BtlFx_TriggerObjReq1E(FxChr *chr) {
    FxObj * __ptr32 __uptr obj = ((__typeof__(*(((FxObj * __ptr32 __uptr (* __ptr32 __uptr )(FxChr *chr))BtlChar_GetObj))) *)(((FxObj * __ptr32 __uptr (* __ptr32 __uptr )(FxChr *chr))BtlChar_GetObj)))(chr);

    if (((__typeof__(*(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_TestFxBit))) *)(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_TestFxBit)))(chr, 0x1E)) {
        if (chr->trigger1E == 0) {
            BtlObjFlash_Start(obj, 1);
        }
        chr->trigger1E = (chr->trigger1E + 1) % 4;
    } else {
        chr->trigger1E = 0;
    }
}


void BtlFx_TriggerObjReq1F(FxChr *chr) {
    FxObj * __ptr32 __uptr obj = ((__typeof__(*(((FxObj * __ptr32 __uptr (* __ptr32 __uptr )(FxChr *chr))BtlChar_GetObj))) *)(((FxObj * __ptr32 __uptr (* __ptr32 __uptr )(FxChr *chr))BtlChar_GetObj)))(chr);

    if (((__typeof__(*(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_TestFxBit))) *)(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_TestFxBit)))(chr, 0x1F)) {
        if (chr->trigger1F == 0) {
            BtlObjFlash_Start(obj, 2);
        }
        chr->trigger1F = (chr->trigger1F + 1) % 4;
    } else {
        chr->trigger1F = 0;
    }
}


void BtlFx_UpdateObjFlagReq3(FxChr *chr) {
    FxObj * __ptr32 __uptr obj = ((__typeof__(*(((FxObj * __ptr32 __uptr (* __ptr32 __uptr )(FxChr *chr))BtlChar_GetObj))) *)(((FxObj * __ptr32 __uptr (* __ptr32 __uptr )(FxChr *chr))BtlChar_GetObj)))(chr);

    if (((__typeof__(*(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_IsFxBitNew))) *)(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_IsFxBitNew)))(chr, 3)) {
        obj->flags = (obj->flags & 0xFF00FFFF) | 0x80000;
    }
    if (((__typeof__(*(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_IsFxBitEnded))) *)(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 bit))BtlChar_IsFxBitEnded)))(chr, 3)) {
        obj->flags = (obj->flags & 0xFF00FFFF) | 0x10000;
    }
}


void BtlFx_UpdateOccludedFlag(FxChr *chr) {
    FxObj * __ptr32 __uptr obj = ((__typeof__(*(((FxObj * __ptr32 __uptr (* __ptr32 __uptr )(FxChr *chr))BtlChar_GetObj))) *)(((FxObj * __ptr32 __uptr (* __ptr32 __uptr )(FxChr *chr))BtlChar_GetObj)))(chr);
    s32 on = 0;

    if (chr->camTrace != 0) {
        on = !((__typeof__(*(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 flag))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 flag))BtlChar_TestFlag)))(chr, 0x12D);
    }
    if (on) {
        obj->flags |= 0x2000000;
    } else {
        obj->flags &= ~0x2000000;
    }
}


void BtlFx_UpdateObjCmdFlag137(FxChr *chr) {
    FxObj * __ptr32 __uptr obj = ((__typeof__(*(((FxObj * __ptr32 __uptr (* __ptr32 __uptr )(FxChr *chr))BtlChar_GetObj))) *)(((FxObj * __ptr32 __uptr (* __ptr32 __uptr )(FxChr *chr))BtlChar_GetObj)))(chr);

    if (((__typeof__(*(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 flag))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 flag))BtlChar_TestFlag)))(chr, 0x137)) {
        BtlObj_SetEyeFrame(obj, 1);
    } else if (BtlObj_GetEyeFrame(obj) == 1) {
        BtlObj_SetEyeFrame(obj, 9);
    }
}


void BtlFx_UpdateSubStateFlag96(FxChr *chr) {
    FxObj * __ptr32 __uptr obj;
    s32 state;

    if (((__typeof__(*(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 flag))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 flag))BtlChar_TestFlag)))(chr, 0x96)) {
        obj = ((__typeof__(*(((FxObj * __ptr32 __uptr (* __ptr32 __uptr )(FxChr *chr))BtlChar_GetObj))) *)(((FxObj * __ptr32 __uptr (* __ptr32 __uptr )(FxChr *chr))BtlChar_GetObj)))(chr);
        state = BtlObj_GetMouthMode(obj);
        if (state == 0 || state == 4) {
            BtlObj_SetSubState(obj, 5, 0);
        }
    } else {
        obj = ((__typeof__(*(((FxObj * __ptr32 __uptr (* __ptr32 __uptr )(FxChr *chr))BtlChar_GetObj))) *)(((FxObj * __ptr32 __uptr (* __ptr32 __uptr )(FxChr *chr))BtlChar_GetObj)))(chr);
        if (BtlObj_GetMouthMode(obj) == 5) {
            BtlObj_SetSubState(obj, 0, 0);
        }
    }
}


void BtlFx_UpdateObjFlag80(FxChr *chr) {
    FxObj * __ptr32 __uptr obj = ((__typeof__(*(((FxObj * __ptr32 __uptr (* __ptr32 __uptr )(FxChr *chr))BtlChar_GetObj))) *)(((FxObj * __ptr32 __uptr (* __ptr32 __uptr )(FxChr *chr))BtlChar_GetObj)))(chr);
    s32 on = 0;

    if (BtlParam_GetFlags(chr) & 0x200000) {
        on = ((__typeof__(*(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 param))BtlMember_HasAbility))) *)(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 param))BtlMember_HasAbility)))(chr, 0x79) != 0;
    }
    if (on) {
        if ((*(u64 * __ptr32 __uptr )&obj->flags & 0x82) != 0x82) {
            obj->flags |= 0x80;
        }
    } else {
        if ((*(u64 * __ptr32 __uptr )&obj->flags & 0x82) == 0x82) {
            obj->flags &= ~0x80;
        }
    }
}
# 1571 "/tmp/mega-install13/src/battle/btl_char_fx.c"
void BtlFx_FireKiBlast(FxChr *chr) {
    FxHitArg2 arg;
    Vec4 hitPos;
    Vec4 dir;
    s32 code;
    FxObj * __ptr32 __uptr obj = ((__typeof__(*(((FxObj * __ptr32 __uptr (* __ptr32 __uptr )(FxChr *chr))BtlChar_GetObj))) *)(((FxObj * __ptr32 __uptr (* __ptr32 __uptr )(FxChr *chr))BtlChar_GetObj)))(chr);
    s32 react;
    s32 count;
    s32 i;
    f32 speed;

    if (((__typeof__(*(((s32 (* __ptr32 __uptr )(FxChr *chr, u64 mask))BtlAnim_TestAttr))) *)(((s32 (* __ptr32 __uptr )(FxChr *chr, u64 mask))BtlAnim_TestAttr)))(chr, 4)) {
        react = BtlKiBlast_GetUnk31(chr);
        code = ((__typeof__(*(((s32 (* __ptr32 __uptr )(s32 bits))BtlObjAnim_MaskToNode))) *)(((s32 (* __ptr32 __uptr )(s32 bits))BtlObjAnim_MaskToNode)))(BtlObjAnim_GetEventArg(obj, 4));
        Vec4_Copy(&hitPos, &chr->hitPos);
        count = BtlKiBlast_GetHits(chr);
        if (count <= 0) {
            count = 1;
        }
        arg.code = code;
        arg.objId2 = chr->objId;
        arg.objId = chr->objId;
        arg.unk16 = obj->unkA24;
        arg.type = BtlKiBlast_GetType(chr);
        arg.unk1B = BtlKiBlast_GetUnk3(chr);
        arg.level = BtlKiBlast_GetCurrentKind(chr);
        arg.unk1C = BtlKiBlast_GetFrames(chr);
        arg.unk20 = BtlKiBlast_GetSpeed(chr);
        arg.unk24 = BtlKiBlast_GetTurnRate(chr);
        arg.unk28 = BtlKiBlast_GetUnk28(chr);
        arg.unk2C = BtlKiBlast_GetUnk2C(chr);
        arg.unk34 = 1;
        arg.unk38 = 1;
        arg.unk3C = (BtlKiBlast_GetFlags(chr) >> 5) & 1;
        arg.unk41 = ((__typeof__(*(((s32 (* __ptr32 __uptr )(FxObj *obj, u64 a, s32 b, s32 c))BtlObjAnim_QueryEvent))) *)(((s32 (* __ptr32 __uptr )(FxObj *obj, u64 a, s32 b, s32 c))BtlObjAnim_QueryEvent)))(obj, 4, 0, 3);
        switch (arg.level) {
        case 0:
            arg.size = 0;
            break;
        case 1:
            arg.size = 1;
            break;
        case 2:
            arg.size = 2;
            break;
        case 3:
            arg.size = 3;
            break;
        case 4:
            arg.size = 0;
            break;
        case 5:
            arg.size = 1;
            break;
        case 6:
            arg.size = 2;
            break;
        case 7:
            arg.size = 3;
            break;
        case 8:
            arg.size = 0;
            break;
        case 9:
            arg.size = 1;
            break;
        case 10:
            arg.size = 2;
            break;
        case 11:
            arg.size = 3;
            break;
        default:
            arg.size = 0;
            break;
        }
        if (BtlChar_TestMemberUnk70(chr)) {
            switch (arg.level) {
            case 0:
            case 4:
            case 8:
                arg.type = 0;
                break;
            default:
                arg.type = 1;
                break;
            }
        }
        for (i = 0; i < count; i++) {
            Vec4_Copy(&arg.pos, &hitPos);
            switch (react) {
            case 1:
                break;
            case 0:
                speed = BtlAct_GetHeight(chr);
                if (!(BtlCharApi_GetHeight(chr->objId) * 0xc00000p-22f < speed)) {
                    arg.pos.x += (BtlChar_RandF() - 0x800000p-24f) * 0xccccccp-25f;
                    arg.pos.y += (BtlChar_RandF() - 0x800000p-23f) * 0xccccccp-26f;
                } else {
                    arg.pos.x += (BtlChar_RandF() - 0x800000p-24f) * 0xccccccp-25f;
                    arg.pos.y += (BtlChar_RandF() - 0x800000p-24f) * 0xccccccp-25f;
                }
                arg.pos.z += (BtlChar_RandF() - 0x800000p-24f) * 0xccccccp-25f;
                break;
            case 2:
            case 3:
            case 4:
            case 5:
            case 6:
                if (((__typeof__(*(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 flag))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 flag))BtlChar_TestFlag)))(chr, 5)) {
                    f32 d = BtlOpp_GetDistance(chr) * 0xccccccp-24f / arg.unk20 * arg.unk24;

                    d *= 0x800000p-24f;
                    if (d > 0xc00000p-24f) {
                        d = 0xc00000p-24f;
                    }
                    if (d < 0xccccccp-26f) {
                        d = 0xccccccp-26f;
                    }
                    if (react == 2) {
                        dir.x = hitPos.z;
                        dir.y = 0x0p0f;
                        dir.z = -hitPos.x;
                        Vec3_Normalize(&dir, &dir);
                        Vec3_RotateAxis(&arg.pos, &arg.pos, &dir, d);
                    } else {
                        s32 back = 0;

                        switch (react) {
                        case 3:
                            back = ((__typeof__(*(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 flag))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(FxChr *chr, s32 flag))BtlChar_TestFlag)))(chr, 0x8D) != 0;
                            BtlChar_ToggleHeldFlag(chr, 0x8D);
                            break;
                        case 4:
                            back = 1;
                            break;
                        case 5:
                            break;
                        case 6:
                            back = BtlObj_GetNodeSide(code) == 0;
                            break;
                        }
                        if (back) {
                            Vec3_RotateY(&arg.pos, &arg.pos, -d);
                        } else {
                            Vec3_RotateY(&arg.pos, &arg.pos, d);
                        }
                    }
                }
                break;
            }
            if (arg.type == 5) {
                EftDisc_SpawnFromNode(&arg);
            } else if (arg.type == 4) {
                EftDisc_Throw(&arg);
            } else if (arg.type == 2) {
                EftKiObj_Create(*(FxHitArg2 * __ptr32 __uptr )(&arg));
            } else if (arg.type == 3) {
                EftKiBomb_Fire(*(FxHitArg2 * __ptr32 __uptr )(&arg));
            } else {
                EftKiBlast_Fire(*(FxHitArg2 * __ptr32 __uptr )(&arg));
            }
        }
        switch (arg.type) {
        case 2:
        case 3:
            ((__typeof__(*(((void (* __ptr32 __uptr )(FxChr *chr, s32 sound))BtlCharSnd_PlayCommon))) *)(((void (* __ptr32 __uptr )(FxChr *chr, s32 sound))BtlCharSnd_PlayCommon)))(chr, 1);
            break;
        default:
            ({ __auto_type __r2l61 = (BtlChar_FrameMod(2) + 0xF); __auto_type __r2l62 = (chr); ((__typeof__(*(((void (* __ptr32 __uptr )(FxChr *chr, s32 sound))BtlCharSnd_PlayCommon))) *)(((void (* __ptr32 __uptr )(FxChr *chr, s32 sound))BtlCharSnd_PlayCommon)))(__r2l62, __r2l61); });
            break;
        }
        BtlChar_SetSmallVibration(chr, 0xccccccp-27f);
    }
}


extern s32 EftBlastCharge_Stop(s32 objId);
void Port_StoryChargeSpark(s32 actor,s32 on){
 FxChr* __ptr32 __uptr c=(FxChr* __ptr32 __uptr )BtlChar_Get(actor);FxHitArg arg;
 if(!c)return;
 if(!on){EftBlastCharge_Stop(c->objId);return;}
 memset(&arg,0,sizeof(arg));arg.objId=c->objId;arg.kind=0x1F;arg.pos.z=0x800000p-23f;arg.unk18=BtlKiBlast_GetUnk3(c);arg.scale=0x800000p-23f;
 {extern void Port_Dbg3(const char*,int,int,int,int);int ok=EftBlastCharge_Start(&arg);Port_Dbg3("story native hand glow",actor,c->objId,arg.kind,ok);}
}





void Port_StoryPiercingBlood(int actor,int caster){
 extern BtlMemberChr*BtlChar_Get(s32);extern int Port_StoryVisualObjectId(int,int);
 extern float BtlCharApi_GetHeight(s32),BtlCharApi_GetGroundY(s32);
 extern void Port_Fx_WorldSpit(const Vec4*,const Vec4*,int);
 BtlMemberChr* __ptr32 __uptr c,* __ptr32 __uptr by;Vec4 at,from,d,entry,exit;float h,len;int object;
 if(!Port_Fx_Enabled()||!(c=BtlChar_Get(actor))||!(by=BtlChar_Get(caster)))return;
 object=Port_StoryVisualObjectId(actor,c->objId);h=BtlCharApi_GetHeight(c->objId);
 BtlCharApi_GetNodePos(object,3,&at);BtlCharApi_GetNodePos(by->objId,3,&from);
 d.x=at.x-from.x;d.y=at.y-from.y;d.z=at.z-from.z;len=Port_sqrtf(d.x*d.x+d.y*d.y+d.z*d.z);if(len<0x83126ep-33f)return;
 d.x/=len;d.y/=len;d.z/=len;d.w=BtlCharApi_GetGroundY(c->objId);
 entry=exit=at;entry.x-=d.x*h*0xf5c28fp-27f;entry.y-=d.y*h*0xf5c28fp-27f;entry.z-=d.z*h*0xf5c28fp-27f;
 exit.x+=d.x*h*0xf5c28fp-27f;exit.y+=d.y*h*0xf5c28fp-27f;exit.z+=d.z*h*0xf5c28fp-27f;
 Port_Fx_WorldSpit(&exit,&d,(int)(h*0x8c0000p-16f));d.x=-d.x;d.y=-d.y;d.z=-d.z;
 Port_Fx_WorldSpit(&entry,&d,(int)(h*0xc80000p-17f));
}






void Port_StoryGuardImpact(int actor,const Vec4*point){
 extern BtlMemberChr*BtlChar_Get(s32);BtlMemberChr* __ptr32 __uptr c;FxPosArg req;
 if(actor<0||actor>=16||!point||(c=BtlChar_Get(actor))==((void* __ptr32 __uptr )0))return;
 memset(&req,0,sizeof(req));req.objId=c->objId;req.kind=9;req.pos=*point;req.pos2.z=0x800000p-23f;EftImpact_SpawnHitScaled(&req,0x8f5c28p-25f);
}

void DF36Ki(FxChr *chr,int enemy){
 FxHitArg2 arg={0}; Vec4 hand;
 arg.code=21;
 BtlCharApi_GetNodePos(enemy,17,&arg.pos);
 BtlCharApi_GetNodePos(chr->objId,arg.code,&hand);
 arg.pos.x-=hand.x;arg.pos.y-=hand.y;arg.pos.z-=hand.z;arg.pos.w=0;
 Vec3_Normalize(&arg.pos,&arg.pos);
 arg.objId=arg.objId2=chr->objId;arg.unk16=BtlChar_GetObj((BtlMemberChr*)chr)->unkA24;
 arg.type=0;arg.level=0;arg.size=1;arg.unk1B=BtlKiBlast_GetUnk3(chr);arg.unk1C=45;arg.unk20=14.f;arg.unk24=0;arg.unk28=BtlKiBlast_GetUnk28(chr);arg.unk2C=BtlKiBlast_GetUnk2C(chr);arg.unk34=arg.unk38=1;arg.unk3C=(BtlKiBlast_GetFlags(chr)>>5)&1;
 EftKiBlast_Fire(arg);
}
