extern void Port_Dbg3(const char*,int,int,int,int);static int dfBasePending=-1,dfBaseReady=-1;
# 1 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_char_mgr.c"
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
# 1 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_char_mgr.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_char_mgr.c" 2

extern int Port_StoryHeld(int);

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
# 6 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_char_mgr.c" 2
# 1 "include/battle/battle_setup.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/battle_setup.h" 2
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
# 7 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_char_mgr.c" 2
# 1 "include/battle/btl_char_mgr.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/btl_char_mgr.h" 2
# 34 "include/battle/btl_char_mgr.h"
typedef struct BtlMgrGauge {
               s32 health;
               s32 healthMax;
               s32 unk8;
               s32 ki;
               s32 kiMax;
               s32 blast;
               s32 blastMax;
               s32 unk1C;
               s32 unk20;
               s32 lowHealth;
               s32 lowHealthIdle;
               s32 unk2C;
               s32 unk30;
               s32 unk34;
} BtlMgrGauge;


typedef struct BtlMgrMember {
               s32 chara;
               s32 costume;
               s32 present;
               s32 bonus[7];
               s32 ability[4];
               s32 cpuLevel;
               s32 aiType;
               BtlMgrGauge gauge;
               u8 unk78[0xA4 - 0x78];
} BtlMgrMember;


typedef struct BtlMgrPose {
               u64 unk0[6];
               u64 unk30[2];
               u64 unk40[2];
               u64 unk50[10];
               s32 unkA0;
               s32 unkA4;
               u64 unkA8[9];
} BtlMgrPose;


typedef struct BtlMgrBytes9 {
    s8 b[9];
} BtlMgrBytes9;


typedef struct BtlMgrObj {
                 u8 unk0[0xA4];
                 u32 * __ptr32 __uptr file[3];
                 u8 unkB0[0xA40 - 0xB0];
                 u32 flags;

                 u8 unkA44[0x1660 - 0xA44];
                 u8 * __ptr32 __uptr unk1660;
} BtlMgrObj;


typedef struct BtlMgrChr {
                 s32 side;
                 s32 pad;
                 s32 index;
                 s32 objId;
                 BtlMgrPose pose;
                 BtlMgrPose prevPose;
                 u8 unk1F0[0x2E0 - 0x1F0];
                 u8 unk2E0[0x49C - 0x2E0];
                 s32 optA;
                 u8 unk4A0[0x4B8 - 0x4A0];
                 s32 optBOff;
                 u8 unk4BC[0x948 - 0x4BC];
                 s32 action;
                 s32 unk94C;
                 s32 prevAction;
                 u8 unk954[0x964 - 0x954];
                 s32 unk964;
                 s32 prev964;
                 u8 unk96C[0x974 - 0x96C];
                 s32 unk974;
                 s32 unk978;
                 s32 prev974;
                 s32 unk980;
                 u8 unk984[0x994 - 0x984];
                 s32 curMember;
                 s32 memberCount;
                 s32 unk99C;
                 s32 unk9A0;
                 BtlMgrMember members[5];
                 s32 nextMember;
                 u8 unkCDC[0xCF4 - 0xCDC];
                 s32 unkCF4;
                 u8 unkCF8[0xD40 - 0xCF8];
                 s32 unkD40;
                 s32 unkD44;
                 s32 unkD48;
                 s32 unkD4C;
                 s32 unkD50;
                 s32 unkD54;
                 f32 unkD58;
                 f32 unkD5C;
                 u8 unkD60[0xD68 - 0xD60];
                 s32 unkD68;
                 s32 unkD6C;
                 s32 unkD70;
                 s32 unkD74;
                 u8 unkD78[0xE00 - 0xD78];
                 s32 unkE00[5];
                 s32 unkE14;
                 s32 unkE18;
                 u8 unkE1C[0xF30 - 0xE1C];
                 u64 unkF30[2];
                 u8 unkF40[0xFB0 - 0xF40];
                 s32 unkFB0;
                 u8 unkFB4[0x1262 - 0xFB4];
                 BtlMgrBytes9 unk1262;
                 BtlMgrBytes9 prev1262;
                 u8 unk1274[0x1278 - 0x1274];
                 s32 injectOn;
                 u8 unk127C[0x12D0 - 0x127C];
                 s32 newChara;
                 s32 newCostume;
                 u8 unk12D8[0x12E0 - 0x12D8];
                 s32 new20;
                 u8 unk12E4[0x12F8 - 0x12E4];
                 s32 fusionMember;
                 s32 unk12FC;
                 s32 unk1300;
                 u8 unk1304[0x1310 - 0x1304];
                 u64 unk1310[2];
                 s32 freeze;
                 s32 freezeNext;
                 s32 freezeDelay;
                 s32 unk132C;
                 s32 unk1330;
                 u8 unk1334[0x1538 - 0x1334];
                 u64 frameBits;
                 u8 unk1540[0x1590 - 0x1540];
                 s32 unk1590;
                 s32 unk1594;
                 u8 unk1598[0x15D0 - 0x1598];
                 s32 padFlagA;
                 s32 unk15D4[5];
                 u32 * __ptr32 __uptr objTbl[3];
                 u8 unk15F4[0x1600 - 0x15F4];
} BtlMgrChr;


typedef struct BtlCharMgr {
                s32 count;
                BtlMgrChr * __ptr32 __uptr chars;
                void * __ptr32 __uptr unk8;
                void * __ptr32 __uptr unkC;
                s32 flags;
                s32 frame;
                s32 unk18;
                s32 unk1C;
                u32 * __ptr32 __uptr tbl[6];
                u8 unk38[8];
                u8 unk40[0x60];
                u8 unkA0[0x90];
                u64 unk130;
                u8 unk138[0x140];
                u8 unk278[8];
} BtlCharMgr;

extern BtlCharMgr * __ptr32 __uptr gBtlChars;

void BtlChar_BindObject(BtlMgrChr *chr);
void BtlChar_CopyMemberBonus(BtlMgrChr *chr, s32 idx);
void BtlChar_CopyAllBonus(BtlMgrChr *chr);
void BtlChar_CopyMemberAbility(BtlMgrChr *chr, s32 idx);
void BtlChar_CopyAllAbility(BtlMgrChr *chr);
void BtlChar_Reset(BtlMgrChr *chr);
void BtlChar_OnModelLoaded(BtlMgrChr *chr);
void BtlChar_OnStageLoaded(BtlMgrChr *chr);
void BtlChar_ResetRound(BtlMgrChr *chr);
void BtlChar_ResetObjWork(BtlMgrChr *chr);
void BtlChars_UpdateFreeze(void);
void BtlChars_UpdateObjFlag2(void);
void BtlChars_ClearObjFlag2(void);
void BtlChars_UpdateCollision(void);
void BtlChar_RaiseEvents(BtlMgrChr *chr);
void BtlChars_CheckRoundReset(void);
void BtlChar_ApplyBonusRequests(BtlMgrChr *chr);
void BtlChar_ApplyAbilityRequests(BtlMgrChr *chr);
void BtlChar_SampleInput(BtlMgrChr *chr);
void BtlChar_BeginFrame(BtlMgrChr *chr);
void BtlChar_UpdateSeqFlags(BtlMgrChr *chr);
void BtlChar_UpdateMotion(BtlMgrChr *chr);
void BtlChar_UpdateStage6(BtlMgrChr *chr);
void BtlChar_UpdateStage7(BtlMgrChr *chr);
void BtlChar_UpdateStage8(BtlMgrChr *chr);
void BtlChar_UpdateStage9(BtlMgrChr *chr);
void BtlChar_UpdateCamera(BtlMgrChr *chr);
void BtlChar_UpdateStage10(BtlMgrChr *chr);
void BtlChar_PostScene(BtlMgrChr *chr);
void BtlChar_UpdateLate(BtlMgrChr *chr);
void BtlChar_EndFrame(BtlMgrChr *chr);
void BtlChar_AllocAll(s32 count);
void BtlChar_FreeAll(void);
void BtlChar_ResetAll(void);
void BtlChars_OnModelLoaded(s32 side);
void BtlChars_OnStageLoaded(void);
void BtlChars_SampleInput(void);
s32 BtlChars_CheckStart(void);
void BtlChars_UpdateInput(void);
void BtlChars_UpdateMain(void);
void BtlChars_PostScene(void);
void BtlChars_EndFrame(void);
# 8 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_char_mgr.c" 2
# 1 "include/battle/btl_scene.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/btl_scene.h" 2
# 83 "include/battle/btl_scene.h"
typedef struct BtlTaskClass {
               void (* __ptr32 __uptr update)(void *task);
               void (* __ptr32 __uptr init)(void *task, void *arg);
               void (* __ptr32 __uptr term)(void *task);
               void (* __ptr32 __uptr postUpdate)(void *task);
               void (* __ptr32 __uptr reset)(void *task);
               void (* __ptr32 __uptr draw)(void *task);
} BtlTaskClass;


typedef struct BtlSceneRate {
               f32 rate[6];
               f32 scale;
} BtlSceneRate;


typedef struct BtlScene {
               void * __ptr32 __uptr root;
               void * __ptr32 __uptr group;
               void * __ptr32 __uptr layer[5];
               s32 layerMask;
               s32 notFirstView;
               s32 singleView;
               s32 flags;
               BtlSceneRate * __ptr32 __uptr rates;
               u32 randState;
} BtlScene;


typedef struct BtlBlastRec {
               s32 objId;
               s32 unk4[2];
               s32 active;
               u8 unk10[0x40];
               s32 flags;
               u8 unk54[0x13C];
} BtlBlastRec;

typedef struct BtlBlastList {
                 BtlBlastRec rec[64];
                 s32 count;
} BtlBlastList;

extern BtlScene * __ptr32 __uptr gBtlScene;
extern s32 gBtlSceneCharCount;

void BtlScene_Init(s32 layerMask);
void BtlScene_Term(void);
void BtlScene_Update(void);
void BtlScene_PostUpdate(void);
void BtlScene_Reset(s32 mode);
void BtlScene_Draw(s32 first);

s32 *BtlScene_GetCommonEntry(s32 idx);
s32 *BtlScene_GetPackEntry(s32 *base, s32 idx);
s32 BtlScene_GetPackEntrySize(s32 *base, s32 idx);
s32 BtlScene_TestCharPackBit(s32 side, s32 bit);
s32 *BtlScene_GetCharPackEntry(s32 side, s32 idx);
s32 BtlScene_GetStageData(void);

s32 BtlScene_IsTimeStopped(void);
s32 BtlScene_IsCharStopped(s32 objId);
s32 BtlScene_IsAnyCharStopped(void);
void BtlScene_SetCharCount(s32 count);
s32 BtlScene_GetCharCount(void);
s32 BtlScene_IsSecondView(void);
s32 BtlScene_IsCharInView(s32 objId);
s32 BtlScene_IsStageFlagOn(void);
s32 BtlScene_GetStageFlag(void);
void BtlScene_SetSingleView(s32 singleView);
s32 BtlScene_IsSingleView(void);

void BtlScene_FreeLayer0(void);
void BtlScene_CreateLayer0(void);
void *BtlScene_GetGroup(void);
void BtlScene_FreeCharLayer2(s32 chr);
void BtlScene_CreateCharLayer2(s32 chr);
void BtlScene_FreeChar(s32 chr);
void BtlScene_CreateChar(s32 chr);

s32 BtlScene_IsEffectStopped(s32 objId, s32 kind);
s32 BtlScene_IsEffectHidden(s32 objId, s32 kind);

void BtlScene_RequestStageChange(void);
s32 BtlScene_IsStageChangeRequested(void);
void BtlScene_ClearStageChangeRequest(void);
void BtlScene_CheckStageChange(void);

void BtlScene_InitRates(void);
void BtlScene_TermRates(void);
void BtlScene_SetCharRate(s32 chr, s32 slot, f32 value);
f32 BtlScene_GetCharRate(s32 chr, s32 slot);
void BtlScene_UpdateAllCharScales(void);
void BtlScene_UpdateCharScales(void);
f32 BtlScene_GetCharScale(s32 chr);

void BtlSceneRoot_Init(void *task);
void BtlSceneRoot_Term(void);
void BtlSceneRoot_Update(void);
void BtlScene_CreateLayers(void *group);
void BtlScene_FreeLayers(void);

s32 BtlScene_Rand(void);
f32 BtlScene_RandF(void);
f32 BtlScene_RandRangeF(f32 a, f32 b);
s32 BtlScene_RandRange(s32 a, s32 b);
void BtlScene_UpdateRecords(void);
# 9 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_char_mgr.c" 2
# 1 "include/battle/btl_seq.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/btl_seq.h" 2

# 1 "include/sys/ramp.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/ramp.h" 2
# 30 "include/sys/ramp.h"
typedef struct Ramp {
               s32 unk0;
               s32 state;
               f32 frames;
               f32 step;
               f32 value;
               f32 target;
} Ramp;

void Ramp_Stop(Ramp *ramp);
void Ramp_Start(Ramp *ramp, f32 seconds, f32 from, f32 to);
s32 Ramp_Step(Ramp *ramp);
# 7 "include/battle/btl_seq.h" 2
# 44 "include/battle/btl_seq.h"
enum {
    BTL_SEQ_STAGE_INTRO = 0,
    BTL_SEQ_INTRO_TALK = 1,
    BTL_SEQ_READY = 2,
    BTL_SEQ_FIGHT = 3,
    BTL_SEQ_FINISH = 4,
    BTL_SEQ_WIN_TALK = 5,
    BTL_SEQ_END = 6,
    BTL_SEQ_STATE_COUNT = 7,
    BTL_SEQ_EXIT = 99
};


typedef s32 (* __ptr32 __uptr BtlSeqFunc)(void *ctx);

typedef s32 (* __ptr32 __uptr BtlSeqPollFunc)(void);


typedef struct BtlSeqState {
               BtlSeqFunc enter;
               BtlSeqFunc preUpdate;
               BtlSeqFunc update;
               BtlSeqFunc exit;
               BtlSeqFunc extra;
               BtlSeqPollFunc poll;
} BtlSeqState;


typedef Ramp BtlSeqTimer;


typedef struct BtlSeqWaitCtx {
               BtlSeqPollFunc poll;
               s32 step;
               BtlSeqTimer timer;
} BtlSeqWaitCtx;


typedef struct BtlSeqTalkCtx {
               BtlSeqPollFunc poll;
               s32 step;
               s32 side[2];
               s32 line[2];
               s32 chara[2];
               BtlSeqTimer timer;
               s32 skip;
} BtlSeqTalkCtx;

typedef struct BtlSeq {
                s32 state;
                union {
        BtlSeqPollFunc poll;
        BtlSeqWaitCtx wait;
        BtlSeqTalkCtx talk;
        u8 raw[0x100];
    } ctx;
                BtlSeqState * __ptr32 __uptr table;
                BtlClock clock;
                BtlClock subClock;
                s32 endCheckOff;
} BtlSeq;

extern BtlSeq * __ptr32 __uptr gBtlSeq;
extern BtlSeqState gBtlSeqTblDefault[BTL_SEQ_STATE_COUNT];
extern BtlSeqState gBtlSeqTblMode1[BTL_SEQ_STATE_COUNT];
extern BtlSeqState gBtlSeqTblMode5to7[BTL_SEQ_STATE_COUNT];

s32 BtlSeq_FirstState(BtlSeqState *table);
s32 BtlSeq_Call(BtlSeqFunc func, s32 state);
s32 BtlSeq_Reset(void);
s32 BtlSeq_Init(void);
void BtlSeq_Term(void);
s32 BtlSeq_PreUpdate(void);
s32 BtlSeq_Update(void);
BtlClock *BtlSeq_GetClock(void);
BtlClock *BtlSeq_GetSubClock(void);
s32 BtlSeq_GetState(void);
s32 BtlSeq_IsFighting(void);
s32 BtlSeq_IsFinish(void);
s32 BtlSeq_CallExtra(void);
void BtlSeq_SetEndCheckOff(s32 off);
s32 BtlSeq_GetEndCheckOff(void);
void BtlClock_Clear(BtlClock *clock);
s32 BtlClock_Tick(BtlClock *clock);
void BtlSeq_ResetClocks(void);
s32 BtlSeq_TickClocks(void);
void BtlSeq_ResetSubClock(void);
s32 BtlSeq_GetTimeLeft(void);
void BtlSeq_StopTalk(void);
s32 BtlSeq_CheckBattleEnd(void);







typedef struct BtlTextList {
               s32 pages;
               s32 count[10];
               s32 page;
               s32 scroll[10];
               s32 cursor[10];
} BtlTextList;


typedef struct BtlTextWork {
               u8 unk0[0xC];
               s32 side;
               s32 unk10;
               s32 unk14;
               u16 * __ptr32 __uptr text;
               u16 * __ptr32 __uptr text2;
               BtlTextList list[2];
} BtlTextWork;

void BtlText_DrawPart(void *pkt, s32 x, s32 y, s32 w, s32 h, s32 part);
void BtlText_DrawPageIcon(void *pkt, s32 x, s32 y, u16 digit);
s32 BtlText_CheckLineMask(u16 * __ptr32 __uptr *cursor, s32 side);
s32 BtlText_CheckUnlock(u16 * __ptr32 __uptr *cursor);
void BtlText_DrawList(void *pkt, s32 x0, s32 x1, s32 y0, s32 y1, s32 mode);
void BtlText_DrawScrollBar(void *pkt, s32 unused, s32 x, s32 y0, s32 y1);
void BtlText_CountEntries(void);
u16 *BtlText_FindEntry(s32 n);
void BtlText_DrawEntryName(s32 x, s32 y, s32 n, s32 align, f32 alpha);
# 10 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_char_mgr.c" 2
# 1 "include/sys/common.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/common.h" 2
# 14 "include/sys/common.h"
typedef struct CommonRes {
               void * __ptr32 __uptr boot;
               void * __ptr32 __uptr data[3];
               s32 unk10;
               s32 size[3];
               u8 unk20[0x50];
} CommonRes;

extern CommonRes * __ptr32 __uptr gCommonRes;

void Common_LoadBoot(void);
void Common_Reload(void);
void Common_Init(void);
# 11 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_char_mgr.c" 2
# 1 "include/sys/heap.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/heap.h" 2






typedef struct HeapBlock {
               u32 magic;
               s32 used;
               s32 fromTail;
               u32 align;
               s32 size;
               u32 data;
               s32 dataSize;
               s32 unk1C;
} HeapBlock;

void Heap_Init(void);
void *Heap_Alloc(s32 size, u32 align, s32 fromTail, s32 heap);
void Heap_Free(void *ptr);
# 12 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_char_mgr.c" 2
# 1 "include/sys/save.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/save.h" 2
# 25 "include/sys/save.h"
s32 Save_GetStoryRank(s32 chapter);
void Save_RaiseStoryRank(s32 chapter, s32 rank);
# 59 "include/sys/save.h"
typedef struct SaveSlot {
               s32 flags;
               s32 val[3];
} SaveSlot;


typedef struct SaveCustom {
               u16 item[3][8];
               s32 unk30;
               u16 level;
               u16 unk36;
} SaveCustom;
# 81 "include/sys/save.h"
typedef struct SaveRec {
               u8 unk0[0x14];
               u16 level;
               u16 unk16;
               s32 chara;
} SaveRec;

typedef struct SaveData {
                 s32 unk0;
                 s32 unk4;
                 s32 unlockFlags;
                 s32 unkC;
                 SaveSlot slot[9];
                 u8 unkA0[0x208 - 0xA0];
                 s32 unk208;
                 s32 unk20C;
                 u8 unk210[0x77C - 0x210];
                 s32 unk77C;
                 u8 unk780[0xA08 - 0x780];
                 s32 unkA08;
                 s32 unkA0C;
                 s32 unkA10;
                 u8 unkA14[0xC10 - 0xA14];
                 u64 charaBits[3];
                 u64 stageBits;
                 u32 bgmBits;
                 s32 rule[6];
                 u8 unkC4C[0x1008 - 0xC4C];
                 s32 unk1008;
                 s32 unk100C;
                 u8 unk1010[0x1208 - 0x1010];
                 s32 unk1208;
                 u8 unk120C[0x1608 - 0x120C];
                 s32 flags;
                 s32 key[2][8];
                 s32 keyEdit[2][8];
                 s32 unk168C[2];
                 s32 unk1694;
                 s32 unk1698;
                 s32 screenX;
                 s32 screenY;
                 s32 soundMode;
                 s32 bgmVolume;
                 s32 seVolume;
                 u8 unk16B0[0x1808 - 0x16B0];
                 SaveCustom custom[97];
                 SaveRec rec[14];
                 u8 item[350];
                 u8 unk3026[2];
                 s32 money;
                 u8 unk302C[0x4000 - 0x302C];
} SaveData;


typedef struct ItemFile {
               s32 unk0;
               u32 charaOffset;
               u32 itemOffset;
} ItemFile;

typedef struct ItemInfo {
               u8 unk0[0x14];
               s32 flags;
               u8 unk18[0x10];
} ItemInfo;

extern SaveData * __ptr32 __uptr gSaveData;





void Save_UnlockAll(SaveData *opt);
void Save_SetDefaults(SaveData *opt);
void Save_Stub266600(SaveData *opt);
void Save_Init(void);
void Save_AddItem(s32 idx);
void Save_AddMoney(s32 amount);
void Save_ResetRules(void);
# 13 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_char_mgr.c" 2
# 103 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_char_mgr.c"
extern void *memset(void *dst, s32 c, u32 n);

extern s32 BtlChar_GetCount(void);
extern BtlMgrChr *BtlChar_Get(s32 idx);
extern void BtlChar_SetFlag(BtlMgrChr *chr, s32 flag);
extern s32 BtlChar_TestFlag(BtlMgrChr *chr, s32 flag);
extern void BtlChar_SetHeldFlag(BtlMgrChr *chr, s32 flag);
extern void BtlChar_ClearFlag(BtlMgrChr *chr, s32 flag);
extern void BtlInput_Init(BtlMgrChr *chr);
extern void BtlInput_Sample(BtlMgrChr *chr);
extern void BtlInput_Update(BtlMgrChr *chr);
extern void BtlInput_Stub(BtlMgrChr *chr);
extern s32 BtlInput_IsPressed(BtlMgrChr *chr, u32 mask);
extern s32 BtlCtrl_CanAct(s32 side);

extern void Vec4_SetZero(void *vec);
extern void BtlBodyHit_Update(void);
extern void StgGround_UpdateFighter(BtlMgrObj *obj);
extern void StgCol_UpdateFighter(BtlMgrObj *obj, s32 arg1, s32 arg2);
extern void BtlStat_ClearFrameMods(BtlMgrChr *chr);
extern void BtlStat_Reset(BtlMgrChr *chr);
extern void BtlStat_SetFrameMod(BtlMgrChr *chr, s32 idx, s32 val, s32 add);
extern void BtlAnim_Play(BtlMgrChr *chr, s32 arg1, f32 arg2);
extern void BtlAnim_FlushRequest(BtlMgrChr *chr);
extern void BtlAnim_SetObjRate(BtlMgrChr *chr, f32 rate);
extern void BtlAnim_SetRate(BtlMgrChr *chr, f32 rate);
extern s32 BtlAnim_GetId(BtlMgrChr *chr);
extern s32 BtlAnim_GetFlags(s32 idx);
extern void ChrCam_UpdateInput(BtlMgrChr *chr);
extern void ChrCam_Update(BtlMgrChr *chr);
extern void ChrCam_UpdateDemo(BtlMgrChr *chr);
extern void ChrCam_StartCut(BtlMgrChr *chr);
extern void BtlColl_Update(void);
extern void BtlColl_UpdateFrozen(BtlMgrChr *chr);
extern void BtlColl_UpdateGround(BtlMgrChr *chr);
extern void BtlColl_ClearActionBits(BtlMgrChr *chr);
extern void BtlMember_LoadParams(BtlMgrChr *chr, s32 member, s32 init, f32 health, s32 variant);
extern BtlMgrMember *BtlMember_Get(BtlMgrChr *chr, s32 idx);
extern BtlMgrMember *BtlMember_GetActive(BtlMgrChr *chr);
extern BtlMgrGauge *BtlMember_GetActiveGauge(BtlMgrChr *chr);
extern void BtlMember_SetActiveIndex(BtlMgrChr *chr, s32 member);
extern s32 BtlMember_CountAlive(BtlMgrChr *chr);
extern s32 BtlMember_GetActiveIndex(BtlMgrChr *chr);
extern s32 BtlMember_GetSwitchTarget(BtlMgrChr *chr);
extern void BtlMember_AddHealth(BtlMgrChr *chr, s32 amount);
extern f32 BtlMember_GetHealthRatio(BtlMgrChr *chr);
extern f32 BtlMember_GetTeamHealthRatio(BtlMgrChr *chr);
extern s32 BtlMember_HasAbility(BtlMgrChr *chr, s32 ability);
extern void BtlMembers_UpdateQueuedDamage(void);
extern void BtlFx_UpdateObjEvents(BtlMgrChr *chr);
extern void BtlFx_UpdateAll(BtlMgrChr *chr);
extern void BtlFx_UpdateAfterHits(BtlMgrChr *chr);
extern void BtlFx_UpdatePostScene(BtlMgrChr *chr);
extern void BtlFx_UpdateLate(BtlMgrChr *chr);
extern void BtlFx_UpdateRoster(void);
extern void BtlPartner_Release(BtlMgrChr *chr);
extern void BtlPartner_Update(BtlMgrChr *chr);
extern void BtlPartner_UpdateEvents(BtlMgrChr *chr);
extern void BtlChange_Reset(void);
extern void BtlChange_Update(void);

extern void Port_ExtraFusionConsume(int side, int member);

extern s32 BtlChars_IsTimeStopped(void);
extern void BtlChar_ResetLook(BtlMgrChr *chr);
extern void BtlChar_UpdateLookOffset(BtlMgrChr *chr);
extern void BtlChar_SetLookEnabled(BtlMgrChr *chr, s32 arg1);
extern void BtlChar_UpdateHead(BtlMgrChr *chr);
extern void BtlChar_ObjToPose(BtlMgrChr *chr);
extern void BtlChar_PoseToObj(BtlMgrChr *chr, s32 arg1);
extern void BtlChar_UpdateLean(BtlMgrChr *chr);
extern void BtlChar_PlaceAtStart(BtlMgrChr *chr);
extern void BtlChar_PlaceRestart(BtlMgrChr *chr);
extern void BtlChar_PlaceCenter(BtlMgrChr *chr);
extern void BtlChar_PlaceRelative(BtlMgrChr *chr);
extern void BtlChar_PlaceOnPath(BtlMgrChr *chr);
extern void BtlChar_PlaceCenterHigh(BtlMgrChr *chr);
extern void BtlChar_PlaceSaved(BtlMgrChr *chr);
extern void BtlChar_PlaceWarp(BtlMgrChr *chr);
extern void BtlChars_UpdateHold(void);
extern void BtlChar_ClearSnapshots(BtlMgrChr *chr);
extern void BtlChars_Snapshot(s32 pass);
extern void BtlChar_GetSnapDelta(BtlMgrChr *chr, void *vec, s32 arg2, s32 arg3);
extern void BtlChar_GetMoveSince(BtlMgrChr *chr, void *vec, s32 arg2);
extern void BtlReplay_Rewind(BtlMgrChr *chr);
extern void BtlReplay_ResetViewer(void);
extern void BtlReplay_UpdateViewer(void);
extern void BtlClash_Update(void);
extern void BtlCharSnd_Init(void);
extern void BtlCharSnd_ClearRequests(void);
extern void BtlCharSnd_PlayRequests(void);
extern void BtlCharSnd_PlayTechSounds(BtlMgrChr *chr);
extern void BtlChar_SetStage(BtlMgrChr *chr, s32 stage);
extern void BtlChar_ClearFlagRange(BtlMgrChr *chr, s32 first, s32 last);
extern s32 BtlChar_IsFlagRaised(BtlMgrChr *chr, s32 flag);
extern s32 BtlChar_IsFlagDropped(BtlMgrChr *chr, s32 flag);
extern void BtlChar_UpdateLockOn(BtlMgrChr *chr);
extern void BtlChars_UpdateSightFlag(void);
extern void BtlChar_SetFrameBits(BtlMgrChr *chr, u64 bits);
extern s32 BtlOpp_GetPlayer(BtlMgrChr *chr);
extern void BtlOpp_MirrorFlags(BtlMgrChr *chr);
extern s32 BtlUtil_Clamp(s32 val, s32 lo, s32 hi);
extern s32 BtlUtil_Max(s32 a, s32 b);
extern BtlMgrObj *BtlChar_GetObj(BtlMgrChr *chr);
extern BtlMgrPose *BtlChar_GetPos(BtlMgrChr *chr);
extern s32 BtlChar_IsFrozen(BtlMgrChr *chr);
extern s32 BtlChar_TestMemberUnk70(BtlMgrChr *chr);
extern void BtlChar_UpdateVibration(BtlMgrChr *chr);
extern void BtlChar_StopVoiceOnFlag(BtlMgrChr *chr);
extern void BtlChar_TickVoiceTimers(BtlMgrChr *chr);
extern void BtlMove_UpdateAnimVoice(BtlMgrChr *chr);
extern void BtlMove_UpdateAction(BtlMgrChr *chr);
extern void BtlMove_ClampToStage(BtlMgrChr *chr);
extern void BtlMove_ApplyOrbit(BtlMgrChr *chr);
extern void BtlMove_PushOut(BtlMgrChr *chr);
extern void BtlAct_ClearQueue(BtlMgrChr *chr);
extern s32 BtlAct_GetCurrent(BtlMgrChr *chr);
extern s32 BtlAct_GetCurrentClass(BtlMgrChr *chr);
extern s32 BtlCharApi_EnteredTechnique(s32 objId);
extern s32 BtlCharApi_IsSkillStart(s32 objId);
extern s32 BtlCharApi_IsChanging(s32 objId);
extern s32 BtlAtk_GetId(BtlMgrChr *chr);
extern s32 BtlParam_GetUnk0(BtlMgrChr *chr);
extern s32 BtlParam_GetUnkAD(BtlMgrChr *chr);
extern s32 BtlParam_GetAuraKind(BtlMgrChr *chr);
extern s32 BtlParam_GetUnk70(BtlMgrChr *chr);
extern s32 BtlParam_GetUnk72(BtlMgrChr *chr);
extern void BtlObjAnim_SamplePose(BtlMgrObj *obj);
extern void BtlObjAnim_UpdateEvents(BtlMgrObj *obj);
extern void BtlObjBody_Warp(BtlMgrObj *obj, void *vec);
extern void BtlObjHit_BuildVolumes(BtlMgrObj *obj);
extern void BtlObjPose_CalcMatrices(BtlMgrObj *obj);
extern void BtlObj_SetColorPreset(BtlMgrObj *obj, s32 arg1, s32 arg2);
extern void BtlObj_BindCommonTables(BtlMgrObj *obj);
extern void BtlObj_SaveNodePositions(BtlMgrObj *obj, s32 arg1);
extern void BtlObj_SetMoveVec(BtlMgrObj *obj, void *vec);
extern void BtlObj_InitChains(BtlMgrObj *obj);
extern void BtlObj_UpdateChains(BtlMgrObj *obj);
# 249 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_char_mgr.c"
void BtlChar_BindObject(BtlMgrChr *chr) {
    BtlMgrObj * __ptr32 __uptr obj;
    s32 i;

    chr->objId = BattleSide_GetObjId(chr->side);

    {
        extern int gPortExtraObj[];
        if (chr->side >= 2) {
            chr->objId = gPortExtraObj[chr->side - 2];
        }
    }

    obj = BtlChar_GetObj(chr);
    chr->unk980 = -1;
    for (i = 0; i < 3; i++) {
        if (obj->file[i] != 0) {
            chr->objTbl[i] = ((u32 * __ptr32 __uptr )(obj->file[i]) + ((u32 * __ptr32 __uptr )(obj->file[i]))[3] / 4);
        }
    }
    BtlChar_ClearFlag(chr, 0xBE);
    BtlChar_ClearFlagRange(chr, 0x98, 0x99);
    BtlObj_InitChains(obj);
    memset(chr->unkE00, 0, 0x40);
    BtlStat_Reset(chr);
    (*(s32 * __ptr32 __uptr )((obj)->unk1660 + 0x18028)) = 0;
}


void BtlChar_CopyMemberBonus(BtlMgrChr *chr, s32 idx) {
    BtlMgrMember * __ptr32 __uptr dst = &chr->members[idx];
    BattleMember * __ptr32 __uptr src = BattleSide_GetMember(chr->side, idx);

    dst->bonus[0] = src->bonus[1];
    dst->bonus[1] = src->bonus[2];
    dst->bonus[2] = src->bonus[3];
    dst->bonus[3] = src->bonus[4];
    dst->bonus[4] = src->bonus[5];
    dst->bonus[5] = src->bonus[6];
    dst->bonus[6] = src->bonus[7];
}


void BtlChar_CopyAllBonus(BtlMgrChr *chr) {
    s32 i;

    for (i = 0; i < chr->memberCount; i++) {
        BtlChar_CopyMemberBonus(chr, i);
    }
}


void BtlChar_CopyMemberAbility(BtlMgrChr *chr, s32 idx) {
    BtlMgrMember * __ptr32 __uptr dst = &chr->members[idx];
    BattleMember * __ptr32 __uptr src = BattleSide_GetMember(chr->side, idx);
    s32 i;

    for (i = 0; i < 4; i++) {
        dst->ability[i] = src->ability[i];
    }
}


void BtlChar_CopyAllAbility(BtlMgrChr *chr) {
    s32 i;

    for (i = 0; i < chr->memberCount; i++) {
        BtlChar_CopyMemberAbility(chr, i);
    }
}





static void Port_CopyMemberItems(BtlMgrChr *chr, BattleMember *src) {
    BtlMgrMember * __ptr32 __uptr dst = &chr->members[0];
    s32 i;

    for (i = 0; i < 7; i++) {
        dst->bonus[i] = src->bonus[i + 1];
    }
    for (i = 0; i < 4; i++) {
        dst->ability[i] = src->ability[i];
    }
}



# 1 "port/include/mod_shadow_balance.h" 1



# 1 "/usr/lib/llvm-22/lib/clang/22/include/stdint.h" 1 3
# 56 "/usr/lib/llvm-22/lib/clang/22/include/stdint.h" 3
# 1 "/usr/x86_64-w64-mingw32/include/stdint.h" 1 3
# 28 "/usr/x86_64-w64-mingw32/include/stdint.h" 3
# 1 "/usr/x86_64-w64-mingw32/include/crtdefs.h" 1 3
# 10 "/usr/x86_64-w64-mingw32/include/crtdefs.h" 3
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
# 11 "/usr/x86_64-w64-mingw32/include/crtdefs.h" 2 3
# 29 "/usr/x86_64-w64-mingw32/include/stdint.h" 2 3



# 1 "/usr/lib/llvm-22/lib/clang/22/include/stddef.h" 1 3
# 103 "/usr/lib/llvm-22/lib/clang/22/include/stddef.h" 3
# 1 "/usr/lib/llvm-22/lib/clang/22/include/__stddef_wchar_t.h" 1 3
# 24 "/usr/lib/llvm-22/lib/clang/22/include/__stddef_wchar_t.h" 3
typedef unsigned short wchar_t;
# 104 "/usr/lib/llvm-22/lib/clang/22/include/stddef.h" 2 3
# 135 "/usr/lib/llvm-22/lib/clang/22/include/stddef.h" 3
# 1 "/usr/lib/llvm-22/lib/clang/22/include/__stddef_wint_t.h" 1 3
# 136 "/usr/lib/llvm-22/lib/clang/22/include/stddef.h" 2 3
# 33 "/usr/x86_64-w64-mingw32/include/stdint.h" 2 3


typedef signed char int8_t;
typedef unsigned char uint8_t;
typedef short int16_t;
typedef unsigned short uint16_t;
typedef int int32_t;
typedef unsigned uint32_t;
__extension__ typedef long long int64_t;
__extension__ typedef unsigned long long uint64_t;


typedef signed char int_least8_t;
typedef unsigned char uint_least8_t;
typedef short int_least16_t;
typedef unsigned short uint_least16_t;
typedef int int_least32_t;
typedef unsigned uint_least32_t;
__extension__ typedef long long int_least64_t;
__extension__ typedef unsigned long long uint_least64_t;





typedef signed char int_fast8_t;
typedef unsigned char uint_fast8_t;
typedef short int_fast16_t;
typedef unsigned short uint_fast16_t;
typedef int int_fast32_t;
typedef unsigned int uint_fast32_t;
__extension__ typedef long long int_fast64_t;
__extension__ typedef unsigned long long uint_fast64_t;


__extension__ typedef long long intmax_t;
__extension__ typedef unsigned long long uintmax_t;
# 57 "/usr/lib/llvm-22/lib/clang/22/include/stdint.h" 2 3
# 5 "port/include/mod_shadow_balance.h" 2
static const int sShadowMelee[163][2]={
{15761,0},
{15761,0},
{15761,0},
{14544,0},
{14544,0},
{14544,0},
{43459,0},
{43459,0},
{23832,0},
{23832,0},
{23832,0},
{23832,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{0,0},
{14461,0},
{14461,0},
{14461,0},
{14461,0},
{14461,0},
{14461,0},
{14461,0},
{14461,0},
{14461,0},
{14461,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0},
{28922,0}};
static const int sShadowKi[13][2]={
{15148,7574},
{75829,37914},
{75829,37914},
{75829,37914},
{75829,37914},
{75829,37914},
{1674,504},
{75829,37914},
{75829,37914},
{75829,37914},
{1674,504},
{75829,37914},
{207,45}};
static const int sShadowSuper[3][2]={
{345600,172800},
{336600,163800},
{691200,345600}};
static void SB_Write16(unsigned char*p,int value){p[0]=(unsigned char)value;p[1]=(unsigned char)((unsigned)value>>8);}
static void SB_Write32(unsigned char*p,int value){unsigned v=(unsigned)value;p[0]=v;p[1]=v>>8;p[2]=v>>16;p[3]=v>>24;}
static void SB_Apply(int chara,void*param,void*melee,void*ki,void*super){
 int i;if(chara!=261&&chara!=275&&chara!=276)return;
 if(param){union {float f;uint32_t u;}value;value.f=0xaa0000p-27f;SB_Write32((unsigned char*)param+0x7c,(int)value.u);}
 if(melee)for(i=0;i<163;i++){SB_Write16((unsigned char*)melee+i*48+4,sShadowMelee[i][0]);SB_Write16((unsigned char*)melee+i*48+6,sShadowMelee[i][1]);}
 if(ki)for(i=0;i<13;i++){SB_Write32((unsigned char*)ki+i*52+4,sShadowKi[i][0]);SB_Write32((unsigned char*)ki+i*52+8,sShadowKi[i][1]);}
 if(super)for(i=0;i<3;i++){SB_Write32((unsigned char*)super+0x184+i*4,sShadowSuper[i][0]);SB_Write32((unsigned char*)super+0x190+i*4,sShadowSuper[i][1]);}
}
# 339 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_char_mgr.c" 2

# 1 "port/include/mod_dragon_absorb.h" 1





static void DA_Merge(int *dst,const int *donor){
 static const int slots[]={1,2,5,6};int i;
 for(i=0;i<4;i++){int k=slots[i];long long v=(long long)dst[k]+5+(donor[k]>0?donor[k]:0);dst[k]=v>40?40:v< -20?-20:(int)v;}
}
# 341 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_char_mgr.c" 2
static int sEggDragonHeal[16];
void Port_EggDragonAbsorbBegin(int who,int count){if(who>=0&&who<16)sEggDragonHeal[who]=count;}


void Port_EggMergeDragonBonus(int who,int donor){
 BtlMgrChr * __ptr32 __uptr c=BtlChar_Get(who),* __ptr32 __uptr d=BtlChar_Get(donor);BtlMgrMember * __ptr32 __uptr m,* __ptr32 __uptr other;
 if(!c||!d||who==donor)return;m=BtlMember_GetActive(c);other=BtlMember_GetActive(d);
 if(!m||!other||m->chara!=146)return;
 DA_Merge(m->bonus,other->bonus);
}
static void Port_PatchFighterSkillData(BtlMgrChr *chr){
    extern void Port_PatchSkillText(int,int,void*,void*);
    BtlMgrObj * __ptr32 __uptr obj=BtlChar_GetObj(chr);BtlMgrMember * __ptr32 __uptr m=BtlMember_GetActive(chr);
    if(obj&&m){
        extern void Port_Beta8Ssj4Load(int,int,void*);
        Port_Beta8Ssj4Load(chr->objId,m->chara,*(void* __ptr32 __uptr * __ptr32 __uptr )((u8* __ptr32 __uptr )obj+0x91c));
        Port_PatchSkillText(m->chara,m->costume,*(void* __ptr32 __uptr * __ptr32 __uptr )((u8* __ptr32 __uptr )obj+0x91c),(u8* __ptr32 __uptr )obj+0xbc);
        SB_Apply(m->chara,*(void* __ptr32 __uptr * __ptr32 __uptr )((u8* __ptr32 __uptr )obj+0x91c),*(void* __ptr32 __uptr * __ptr32 __uptr )((u8* __ptr32 __uptr )obj+0x920),*(void* __ptr32 __uptr * __ptr32 __uptr )((u8* __ptr32 __uptr )obj+0x924),*(void* __ptr32 __uptr * __ptr32 __uptr )((u8* __ptr32 __uptr )obj+0x92c));

        {extern void Port_BattleScaleObjectChanged(void*);Port_BattleScaleObjectChanged(obj);}
    }
}




# 1 "/usr/x86_64-w64-mingw32/include/stdio.h" 1 3








# 1 "/usr/x86_64-w64-mingw32/include/corecrt_stdio_config.h" 1 3
# 10 "/usr/x86_64-w64-mingw32/include/stdio.h" 2 3

#pragma pack(push,8)
# 24 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
  struct _iobuf {
    char *_ptr;
    int _cnt;
    char *_base;
    int _flag;
    int _file;
    int _charbuf;
    int _bufsiz;
    char *_tmpfname;
  };
  typedef struct _iobuf FILE;
# 78 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
# 1 "/usr/x86_64-w64-mingw32/include/_mingw_off_t.h" 1 3




  typedef long _off_t;

  typedef long off32_t;





  __extension__ typedef long long _off64_t;

  __extension__ typedef long long off64_t;
# 26 "/usr/x86_64-w64-mingw32/include/_mingw_off_t.h" 3
typedef off32_t off_t;
# 79 "/usr/x86_64-w64-mingw32/include/stdio.h" 2 3

__attribute__ ((__dllimport__)) FILE *__cdecl __acrt_iob_func(unsigned index);


  __attribute__ ((__dllimport__)) FILE *__cdecl __iob_func(void);
# 102 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
  __extension__ typedef long long fpos_t;
# 142 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
extern
  __attribute__((__format__ (gnu_scanf, 2, 3))) __attribute__ ((__nonnull__ (2)))
  int __cdecl __mingw_sscanf(const char * __restrict__ _Src,const char * __restrict__ _Format,...);
extern
  __attribute__((__format__ (gnu_scanf, 2, 0))) __attribute__ ((__nonnull__ (2)))
  int __cdecl __mingw_vsscanf (const char * __restrict__ _Str,const char * __restrict__ Format,va_list argp);
extern
  __attribute__((__format__ (gnu_scanf, 1, 2))) __attribute__ ((__nonnull__ (1)))
  int __cdecl __mingw_scanf(const char * __restrict__ _Format,...);
extern
  __attribute__((__format__ (gnu_scanf, 1, 0))) __attribute__ ((__nonnull__ (1)))
  int __cdecl __mingw_vscanf(const char * __restrict__ Format, va_list argp);
extern
  __attribute__((__format__ (gnu_scanf, 2, 3))) __attribute__ ((__nonnull__ (2)))
  int __cdecl __mingw_fscanf(FILE * __restrict__ _File,const char * __restrict__ _Format,...);
extern
  __attribute__((__format__ (gnu_scanf, 2, 0))) __attribute__ ((__nonnull__ (2)))
  int __cdecl __mingw_vfscanf (FILE * __restrict__ fp, const char * __restrict__ Format,va_list argp);

extern
  __attribute__((__format__ (gnu_printf, 3, 0))) __attribute__ ((__nonnull__ (3)))
  int __cdecl __mingw_vsnprintf(char * __restrict__ _DstBuf,size_t _MaxCount,const char * __restrict__ _Format,
                               va_list _ArgList);
extern
  __attribute__((__format__ (gnu_printf, 3, 4))) __attribute__ ((__nonnull__ (3)))
  int __cdecl __mingw_snprintf(char * __restrict__ s, size_t n, const char * __restrict__ format, ...);
extern
  __attribute__((__format__ (gnu_printf, 1, 2))) __attribute__ ((__nonnull__ (1)))
  int __cdecl __mingw_printf(const char * __restrict__ , ... ) __attribute__ ((__nothrow__));
extern
  __attribute__((__format__ (gnu_printf, 1, 0))) __attribute__ ((__nonnull__ (1)))
  int __cdecl __mingw_vprintf (const char * __restrict__ , va_list) __attribute__ ((__nothrow__));
extern
  __attribute__((__format__ (gnu_printf, 2, 3))) __attribute__ ((__nonnull__ (2)))
  int __cdecl __mingw_fprintf (FILE * __restrict__ , const char * __restrict__ , ...) __attribute__ ((__nothrow__));
extern
  __attribute__((__format__ (gnu_printf, 2, 0))) __attribute__ ((__nonnull__ (2)))
  int __cdecl __mingw_vfprintf (FILE * __restrict__ , const char * __restrict__ , va_list) __attribute__ ((__nothrow__));
extern
  __attribute__((__format__ (gnu_printf, 2, 3))) __attribute__ ((__nonnull__ (2)))
  int __cdecl __mingw_sprintf (char * __restrict__ , const char * __restrict__ , ...) __attribute__ ((__nothrow__));
extern
  __attribute__((__format__ (gnu_printf, 2, 0))) __attribute__ ((__nonnull__ (2)))
  int __cdecl __mingw_vsprintf (char * __restrict__ , const char * __restrict__ , va_list) __attribute__ ((__nothrow__));
extern
  __attribute__((__format__ (gnu_printf, 2, 3))) __attribute__((nonnull (1,2)))
  int __cdecl __mingw_asprintf(char ** __restrict__ , const char * __restrict__ , ...) __attribute__ ((__nothrow__));
extern
  __attribute__((__format__ (gnu_printf, 2, 0))) __attribute__((nonnull (1,2)))
  int __cdecl __mingw_vasprintf(char ** __restrict__ , const char * __restrict__ , va_list) __attribute__ ((__nothrow__));

extern
  __attribute__((__format__ (ms_scanf, 2, 3))) __attribute__ ((__nonnull__ (2)))
  int __cdecl __ms_sscanf(const char * __restrict__ _Src,const char * __restrict__ _Format,...);
extern
  __attribute__((__format__ (ms_scanf, 1, 2))) __attribute__ ((__nonnull__ (1)))
  int __cdecl __ms_scanf(const char * __restrict__ _Format,...);
extern
  __attribute__((__format__ (ms_scanf, 2, 3))) __attribute__ ((__nonnull__ (2)))
  int __cdecl __ms_fscanf(FILE * __restrict__ _File,const char * __restrict__ _Format,...);

extern
  __attribute__((__format__ (ms_printf, 1, 2))) __attribute__ ((__nonnull__ (1)))
  int __cdecl __ms_printf(const char * __restrict__ , ... ) __attribute__ ((__nothrow__));
extern
  __attribute__((__format__ (ms_printf, 1, 0))) __attribute__ ((__nonnull__ (1)))
  int __cdecl __ms_vprintf (const char * __restrict__ , va_list) __attribute__ ((__nothrow__));
extern
  __attribute__((__format__ (ms_printf, 2, 3))) __attribute__ ((__nonnull__ (2)))
  int __cdecl __ms_fprintf (FILE * __restrict__ , const char * __restrict__ , ...) __attribute__ ((__nothrow__));
extern
  __attribute__((__format__ (ms_printf, 2, 0))) __attribute__ ((__nonnull__ (2)))
  int __cdecl __ms_vfprintf (FILE * __restrict__ , const char * __restrict__ , va_list) __attribute__ ((__nothrow__));
extern
  __attribute__((__format__ (ms_printf, 2, 3))) __attribute__ ((__nonnull__ (2)))
  int __cdecl __ms_sprintf (char * __restrict__ , const char * __restrict__ , ...) __attribute__ ((__nothrow__));
extern
  __attribute__((__format__ (ms_printf, 2, 0))) __attribute__ ((__nonnull__ (2)))
  int __cdecl __ms_vsprintf (char * __restrict__ , const char * __restrict__ , va_list) __attribute__ ((__nothrow__));
# 560 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
  __attribute__((__format__ (ms_printf, 2, 3))) __attribute__ ((__nonnull__ (2)))
  int __cdecl fprintf(FILE * __restrict__ _File,const char * __restrict__ _Format,...);
  __attribute__((__format__ (ms_printf, 1, 2))) __attribute__ ((__nonnull__ (1)))
  int __cdecl printf(const char * __restrict__ _Format,...);
  __attribute__((__format__ (ms_printf, 2, 3))) __attribute__ ((__nonnull__ (2)))
  int __cdecl sprintf(char * __restrict__ _Dest,const char * __restrict__ _Format,...) ;

  __attribute__((__format__ (ms_printf, 2, 0))) __attribute__ ((__nonnull__ (2)))
  int __cdecl vfprintf(FILE * __restrict__ _File,const char * __restrict__ _Format,va_list _ArgList);
  __attribute__((__format__ (ms_printf, 1, 0))) __attribute__ ((__nonnull__ (1)))
  int __cdecl vprintf(const char * __restrict__ _Format,va_list _ArgList);
  __attribute__((__format__ (ms_printf, 2, 0))) __attribute__ ((__nonnull__ (2)))
  int __cdecl vsprintf(char * __restrict__ _Dest,const char * __restrict__ _Format,va_list _Args) ;

  __attribute__((__format__ (ms_scanf, 2, 3))) __attribute__ ((__nonnull__ (2)))
  int __cdecl fscanf(FILE * __restrict__ _File,const char * __restrict__ _Format,...) ;
  __attribute__((__format__ (ms_scanf, 1, 2))) __attribute__ ((__nonnull__ (1)))
  int __cdecl scanf(const char * __restrict__ _Format,...) ;
  __attribute__((__format__ (ms_scanf, 2, 3))) __attribute__ ((__nonnull__ (2)))
  int __cdecl sscanf(const char * __restrict__ _Src,const char * __restrict__ _Format,...) ;






#pragma GCC diagnostic push
#pragma GCC diagnostic ignored "-Wshadow"


  __attribute__((__format__ (ms_scanf, 1, 0))) __attribute__ ((__nonnull__ (1)))
  int __cdecl __ms_vscanf(const char * __restrict__ Format, va_list argp);
  __attribute__((__format__ (ms_scanf, 2, 0))) __attribute__ ((__nonnull__ (2)))
  int __cdecl __ms_vfscanf (FILE * __restrict__ fp, const char * __restrict__ Format,va_list argp);
  __attribute__((__format__ (ms_scanf, 2, 0))) __attribute__ ((__nonnull__ (2)))
  int __cdecl __ms_vsscanf (const char * __restrict__ _Str,const char * __restrict__ Format,va_list argp);

  static __attribute__ ((__unused__)) __inline__ __cdecl
  __attribute__((__format__ (ms_scanf, 2, 0))) __attribute__ ((__nonnull__ (2)))
  int vfscanf (FILE *__stream, const char *__format, __builtin_va_list __local_argv)
  {
    return __ms_vfscanf (__stream, __format, __local_argv);
  }

  static __attribute__ ((__unused__)) __inline__ __cdecl
  __attribute__((__format__ (ms_scanf, 2, 0))) __attribute__ ((__nonnull__ (2)))
  int vsscanf (const char * __restrict__ __source, const char * __restrict__ __format, __builtin_va_list __local_argv)
  {
    return __ms_vsscanf( __source, __format, __local_argv );
  }
  static __attribute__ ((__unused__)) __inline__ __cdecl
  __attribute__((__format__ (ms_scanf, 1, 0))) __attribute__ ((__nonnull__ (1)))
  int vscanf(const char *__format, __builtin_va_list __local_argv)
  {
    return __ms_vscanf (__format, __local_argv);
  }


#pragma GCC diagnostic pop






  __attribute__ ((__dllimport__)) int __cdecl _filbuf(FILE *_File);
  __attribute__ ((__dllimport__)) int __cdecl _flsbuf(int _Ch,FILE *_File);



  __attribute__ ((__dllimport__)) FILE *__cdecl _fsopen(const char *_Filename,const char *_Mode,int _ShFlag);

  void __cdecl clearerr(FILE *_File);
  int __cdecl fclose(FILE *_File);
  __attribute__ ((__dllimport__)) int __cdecl _fcloseall(void);



  __attribute__ ((__dllimport__)) FILE *__cdecl _fdopen(int _FileHandle,const char *_Mode);

  int __cdecl feof(FILE *_File);
  int __cdecl ferror(FILE *_File);
  int __cdecl fflush(FILE *_File);
  int __cdecl fgetc(FILE *_File);
  __attribute__ ((__dllimport__)) int __cdecl _fgetchar(void);
  int __cdecl fgetpos(FILE * __restrict__ _File ,fpos_t * __restrict__ _Pos);
  int __cdecl fgetpos64(FILE * __restrict__ _File ,fpos_t * __restrict__ _Pos);
  char *__cdecl fgets(char * __restrict__ _Buf,int _MaxCount,FILE * __restrict__ _File);
  __attribute__ ((__dllimport__)) int __cdecl _fileno(FILE *_File);



  __attribute__ ((__dllimport__)) char *__cdecl _tempnam(const char *_DirName,const char *_FilePrefix);
  __attribute__ ((__dllimport__)) int __cdecl _flushall(void);
  FILE *__cdecl fopen(const char * __restrict__ _Filename,const char * __restrict__ _Mode) ;
  FILE *fopen64(const char * __restrict__ filename,const char * __restrict__ mode);
  int __cdecl fputc(int _Ch,FILE *_File);
  __attribute__ ((__dllimport__)) int __cdecl _fputchar(int _Ch);
  int __cdecl fputs(const char * __restrict__ _Str,FILE * __restrict__ _File);
  size_t __cdecl fread(void * __restrict__ _DstBuf,size_t _ElementSize,size_t _Count,FILE * __restrict__ _File);
  FILE *__cdecl freopen(const char * __restrict__ _Filename,const char * __restrict__ _Mode,FILE * __restrict__ _File) ;
  int __cdecl fsetpos(FILE *_File,const fpos_t *_Pos);
  int __cdecl fsetpos64(FILE *_File,const fpos_t *_Pos);
  int __cdecl fseek(FILE *_File,long _Offset,int _Origin);
  long __cdecl ftell(FILE *_File);



  __attribute__ ((__dllimport__)) int __cdecl _fseeki64(FILE *_File,long long _Offset,int _Origin);
  __attribute__ ((__dllimport__)) long long __cdecl _ftelli64(FILE *_File);
# 684 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
  int fseeko64(FILE* stream, _off64_t offset, int whence);
  int fseeko(FILE* stream, _off_t offset, int whence);

  _off_t ftello(FILE * stream);
  _off64_t ftello64(FILE * stream);
# 705 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
  size_t __cdecl fwrite(const void * __restrict__ _Str,size_t _Size,size_t _Count,FILE * __restrict__ _File);
  int __cdecl getc(FILE *_File);
  int __cdecl getchar(void);
  __attribute__ ((__dllimport__)) int __cdecl _getmaxstdio(void);
  char *__cdecl gets(char *_Buffer) ;
  int __cdecl _getw(FILE *_File);


  void __cdecl perror(const char *_ErrMsg);


  __attribute__ ((__dllimport__)) int __cdecl _pclose(FILE *_File);
  __attribute__ ((__dllimport__)) FILE *__cdecl _popen(const char *_Command,const char *_Mode);





  int __cdecl putc(int _Ch,FILE *_File);
  int __cdecl putchar(int _Ch);
  int __cdecl puts(const char *_Str);
  __attribute__ ((__dllimport__)) int __cdecl _putw(int _Word,FILE *_File);


  int __cdecl remove(const char *_Filename);
  int __cdecl rename(const char *_OldFilename,const char *_NewFilename);
  __attribute__ ((__dllimport__)) int __cdecl _unlink(const char *_Filename);

  int __cdecl unlink(const char *_Filename) ;


  void __cdecl rewind(FILE *_File);
  __attribute__ ((__dllimport__)) int __cdecl _rmtmp(void);
  void __cdecl setbuf(FILE * __restrict__ _File,char * __restrict__ _Buffer) ;
  __attribute__ ((__dllimport__)) int __cdecl _setmaxstdio(int _Max);
  __attribute__ ((__dllimport__)) unsigned int __cdecl _set_output_format(unsigned int _Format);
  __attribute__ ((__dllimport__)) unsigned int __cdecl _get_output_format(void);
  int __cdecl setvbuf(FILE * __restrict__ _File,char * __restrict__ _Buf,int _Mode,size_t _Size);
# 765 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
  __attribute__ ((__dllimport__)) int __cdecl _scprintf(const char * __restrict__ _Format,...);
  __attribute__ ((__dllimport__)) int __cdecl _snscanf(const char * __restrict__ _Src,size_t _MaxCount,const char * __restrict__ _Format,...) ;

  FILE *__cdecl tmpfile(void) ;
  char *__cdecl tmpnam(char *_Buffer);
  int __cdecl ungetc(int _Ch,FILE *_File);
# 787 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
  __attribute__((__format__ (ms_printf, 3, 4))) __attribute__ ((__nonnull__ (3)))
  __attribute__ ((__dllimport__)) int __cdecl _snprintf(char * __restrict__ _Dest,size_t _Count,const char * __restrict__ _Format,...) ;
  __attribute__((__format__ (ms_printf, 3, 0))) __attribute__ ((__nonnull__ (3)))
  __attribute__ ((__dllimport__)) int __cdecl _vsnprintf(char * __restrict__ _Dest,size_t _Count,const char * __restrict__ _Format,va_list _Args) ;
# 854 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
#pragma GCC diagnostic push
#pragma GCC diagnostic ignored "-Wshadow"






  __attribute__((__format__ (ms_printf, 3, 0))) __attribute__ ((__nonnull__ (3)))
  int __cdecl __ms_vsnprintf(char * __restrict__ d,size_t n,const char * __restrict__ format,va_list arg)
                                                                         ;

  static __attribute__ ((__unused__)) __inline__ __cdecl
  __attribute__((__format__ (ms_printf, 3, 0))) __attribute__ ((__nonnull__ (3)))
  int vsnprintf (char * __restrict__ __stream, size_t __n, const char * __restrict__ __format, va_list __local_argv)
  {



    return __ms_vsnprintf (__stream, __n, __format, __local_argv);
  }

  __attribute__((__format__ (ms_printf, 3, 4))) __attribute__ ((__nonnull__ (3)))
  int __cdecl __ms_snprintf(char * __restrict__ s, size_t n, const char * __restrict__ format, ...);
# 892 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
static __attribute__ ((__unused__)) __inline__ __cdecl
__attribute__((__format__ (ms_printf, 3, 4))) __attribute__ ((__nonnull__ (3)))
int snprintf (char * __restrict__ __stream, size_t __n, const char * __restrict__ __format, ...)
{
  int __retval;
  __builtin_va_list __local_argv; __builtin_va_start( __local_argv, __format );
  __retval = __ms_vsnprintf (__stream, __n, __format, __local_argv);
  __builtin_va_end( __local_argv );
  return __retval;
}
# 947 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
#pragma GCC diagnostic pop




  __attribute__ ((__dllimport__)) int __cdecl _vscprintf(const char * __restrict__ _Format,va_list _ArgList);

  __attribute__ ((__dllimport__)) int __cdecl _set_printf_count_output(int _Value);
  __attribute__ ((__dllimport__)) int __cdecl _get_printf_count_output(void);




                                                     __attribute__ ((__nonnull__ (2)))
  int __cdecl __mingw_swscanf(const wchar_t * __restrict__ _Src,const wchar_t * __restrict__ _Format,...);
                                                     __attribute__ ((__nonnull__ (2)))
  int __cdecl __mingw_vswscanf (const wchar_t * __restrict__ _Str,const wchar_t * __restrict__ Format,va_list argp);
                                                     __attribute__ ((__nonnull__ (1)))
  int __cdecl __mingw_wscanf(const wchar_t * __restrict__ _Format,...);
                                                     __attribute__ ((__nonnull__ (1)))
  int __cdecl __mingw_vwscanf(const wchar_t * __restrict__ Format, va_list argp);
                                                     __attribute__ ((__nonnull__ (2)))
  int __cdecl __mingw_fwscanf(FILE * __restrict__ _File,const wchar_t * __restrict__ _Format,...);
                                                     __attribute__ ((__nonnull__ (2)))
  int __cdecl __mingw_vfwscanf (FILE * __restrict__ fp, const wchar_t * __restrict__ Format,va_list argp);

                                                      __attribute__ ((__nonnull__ (2)))
  int __cdecl __mingw_fwprintf(FILE * __restrict__ _File,const wchar_t * __restrict__ _Format,...);
                                                      __attribute__ ((__nonnull__ (1)))
  int __cdecl __mingw_wprintf(const wchar_t * __restrict__ _Format,...);
                                                     __attribute__ ((__nonnull__ (2)))
  int __cdecl __mingw_vfwprintf(FILE * __restrict__ _File,const wchar_t * __restrict__ _Format,va_list _ArgList);
                                                     __attribute__ ((__nonnull__ (1)))
  int __cdecl __mingw_vwprintf(const wchar_t * __restrict__ _Format,va_list _ArgList);
                                                      __attribute__ ((__nonnull__ (3)))
  int __cdecl __mingw_snwprintf (wchar_t * __restrict__ s, size_t n, const wchar_t * __restrict__ format, ...);
                                                      __attribute__ ((__nonnull__ (3)))
  int __cdecl __mingw_vsnwprintf (wchar_t * __restrict__ , size_t, const wchar_t * __restrict__ , va_list);
                                                      __attribute__ ((__nonnull__ (2)))
  int __cdecl __mingw_swprintf(wchar_t * __restrict__ , const wchar_t * __restrict__ , ...);
                                                      __attribute__ ((__nonnull__ (2)))
  int __cdecl __mingw_vswprintf(wchar_t * __restrict__ , const wchar_t * __restrict__ ,va_list);

                                                    __attribute__ ((__nonnull__ (2)))
  int __cdecl __ms_swscanf(const wchar_t * __restrict__ _Src,const wchar_t * __restrict__ _Format,...);
                                                    __attribute__ ((__nonnull__ (1)))
  int __cdecl __ms_wscanf(const wchar_t * __restrict__ _Format,...);
                                                    __attribute__ ((__nonnull__ (2)))
  int __cdecl __ms_fwscanf(FILE * __restrict__ _File,const wchar_t * __restrict__ _Format,...);

                                                     __attribute__ ((__nonnull__ (2)))
  int __cdecl __ms_fwprintf(FILE * __restrict__ _File,const wchar_t * __restrict__ _Format,...);
                                                     __attribute__ ((__nonnull__ (1)))
  int __cdecl __ms_wprintf(const wchar_t * __restrict__ _Format,...);
                                                    __attribute__ ((__nonnull__ (2)))
  int __cdecl __ms_vfwprintf(FILE * __restrict__ _File,const wchar_t * __restrict__ _Format,va_list _ArgList);
                                                    __attribute__ ((__nonnull__ (1)))
  int __cdecl __ms_vwprintf(const wchar_t * __restrict__ _Format,va_list _ArgList);
                                                     __attribute__ ((__nonnull__ (2)))
  int __cdecl __ms_swprintf(wchar_t * __restrict__ , const wchar_t * __restrict__ , ...);
                                                     __attribute__ ((__nonnull__ (2)))
  int __cdecl __ms_vswprintf(wchar_t * __restrict__ , const wchar_t * __restrict__ ,va_list);
# 1239 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
  int __cdecl fwscanf(FILE * __restrict__ _File,const wchar_t * __restrict__ _Format,...) ;
  int __cdecl swscanf(const wchar_t * __restrict__ _Src,const wchar_t * __restrict__ _Format,...) ;
  int __cdecl wscanf(const wchar_t * __restrict__ _Format,...) ;

  int __cdecl __ms_vwscanf (const wchar_t * __restrict__ , va_list);
  int __cdecl __ms_vfwscanf (FILE * __restrict__ ,const wchar_t * __restrict__ ,va_list);
  int __cdecl __ms_vswscanf (const wchar_t * __restrict__ ,const wchar_t * __restrict__ ,va_list);

  static __attribute__ ((__unused__)) __inline__ __cdecl
  __attribute__ ((__nonnull__ (2)))
  int vfwscanf (FILE *__stream, const wchar_t *__format, __builtin_va_list __local_argv)
  {
    return __ms_vfwscanf (__stream, __format, __local_argv);
  }

  static __attribute__ ((__unused__)) __inline__ __cdecl
  __attribute__ ((__nonnull__ (2)))
  int vswscanf (const wchar_t * __restrict__ __source, const wchar_t * __restrict__ __format, __builtin_va_list __local_argv)
  {
    return __ms_vswscanf( __source, __format, __local_argv );
  }
  static __attribute__ ((__unused__)) __inline__ __cdecl
  __attribute__ ((__nonnull__ (1)))
  int vwscanf(const wchar_t *__format, __builtin_va_list __local_argv)
  {
    return __ms_vwscanf (__format, __local_argv);
  }



  int __cdecl fwprintf(FILE * __restrict__ _File,const wchar_t * __restrict__ _Format,...);
  int __cdecl wprintf(const wchar_t * __restrict__ _Format,...);
  int __cdecl vfwprintf(FILE * __restrict__ _File,const wchar_t * __restrict__ _Format,va_list _ArgList);
  int __cdecl vwprintf(const wchar_t * __restrict__ _Format,va_list _ArgList);
# 1283 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
  __attribute__ ((__dllimport__)) FILE *__cdecl _wfsopen(const wchar_t *_Filename,const wchar_t *_Mode,int _ShFlag);


  wint_t __cdecl fgetwc(FILE *_File);
  __attribute__ ((__dllimport__)) wint_t __cdecl _fgetwchar(void);
  wint_t __cdecl fputwc(wchar_t _Ch,FILE *_File);
  __attribute__ ((__dllimport__)) wint_t __cdecl _fputwchar(wchar_t _Ch);
  wint_t __cdecl getwc(FILE *_File);
  wint_t __cdecl getwchar(void);
  wint_t __cdecl putwc(wchar_t _Ch,FILE *_File);
  wint_t __cdecl putwchar(wchar_t _Ch);
  wint_t __cdecl ungetwc(wint_t _Ch,FILE *_File);
  wchar_t *__cdecl fgetws(wchar_t * __restrict__ _Dst,int _SizeInWords,FILE * __restrict__ _File);
  int __cdecl fputws(const wchar_t * __restrict__ _Str,FILE * __restrict__ _File);
  __attribute__ ((__dllimport__)) wchar_t *__cdecl _getws(wchar_t *_String) ;
  __attribute__ ((__dllimport__)) int __cdecl _putws(const wchar_t *_Str);
# 1365 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
  __attribute__ ((__dllimport__)) int __cdecl _scwprintf(const wchar_t * __restrict__ _Format,...);
  __attribute__ ((__dllimport__)) int __cdecl _swprintf_c(wchar_t * __restrict__ _DstBuf,size_t _SizeInWords,const wchar_t * __restrict__ _Format,...);
  __attribute__ ((__dllimport__)) int __cdecl _vswprintf_c(wchar_t * __restrict__ _DstBuf,size_t _SizeInWords,const wchar_t * __restrict__ _Format,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _snwprintf(wchar_t * __restrict__ _Dest,size_t _Count,const wchar_t * __restrict__ _Format,...) ;
  __attribute__ ((__dllimport__)) int __cdecl _vsnwprintf(wchar_t * __restrict__ _Dest,size_t _Count,const wchar_t * __restrict__ _Format,va_list _Args) ;
  __attribute__ ((__dllimport__)) int __cdecl _vscwprintf(const wchar_t * __restrict__ _Format,va_list _ArgList);
# 1379 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
  int __cdecl __ms_snwprintf (wchar_t * __restrict__ s, size_t n, const wchar_t * __restrict__ format, ...);
  int __cdecl __ms_vsnwprintf (wchar_t * __restrict__ , size_t, const wchar_t * __restrict__ , va_list);
  static __attribute__ ((__unused__)) __inline__ __cdecl
  int snwprintf (wchar_t * __restrict__ s, size_t n, const wchar_t * __restrict__ format, ...)
  {
    int r;
    va_list argp;
    __builtin_va_start (argp, format);
    r = _vsnwprintf (s, n, format, argp);
    __builtin_va_end (argp);
    return r;
  }
  static __attribute__ ((__unused__)) __inline__ __cdecl
  int __cdecl vsnwprintf (wchar_t * __restrict__ s, size_t n, const wchar_t * __restrict__ format, va_list arg)
  {
    return _vsnwprintf(s,n,format,arg);
  }





  __attribute__ ((__dllimport__)) int __cdecl _swprintf(wchar_t * __restrict__ _Dest,const wchar_t * __restrict__ _Format,...);
  __attribute__ ((__dllimport__)) int __cdecl _vswprintf(wchar_t * __restrict__ _Dest,const wchar_t * __restrict__ _Format,va_list _Args);



# 1 "/usr/x86_64-w64-mingw32/include/swprintf.inl" 1 3
# 10 "/usr/x86_64-w64-mingw32/include/swprintf.inl" 3
# 1 "/usr/lib/llvm-22/lib/clang/22/include/vadefs.h" 1 3
# 11 "/usr/x86_64-w64-mingw32/include/swprintf.inl" 2 3
# 25 "/usr/x86_64-w64-mingw32/include/swprintf.inl" 3
static __attribute__ ((__unused__)) __inline__ __cdecl
                                                      __attribute__ ((__nonnull__ (3)))
int vswprintf (wchar_t *__stream, size_t __count, const wchar_t *__format, __builtin_va_list __local_argv)
{
  return vsnwprintf( __stream, __count, __format, __local_argv );
}

static __attribute__ ((__unused__)) __inline__ __cdecl
                                                      __attribute__ ((__nonnull__ (3)))
int swprintf (wchar_t *__stream, size_t __count, const wchar_t *__format, ...)
{
  int __retval;
  __builtin_va_list __local_argv;

  __builtin_va_start( __local_argv, __format );
  __retval = vswprintf( __stream, __count, __format, __local_argv );
  __builtin_va_end( __local_argv );
  return __retval;
}
# 1407 "/usr/x86_64-w64-mingw32/include/stdio.h" 2 3
# 1416 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
  __attribute__ ((__dllimport__)) wchar_t *__cdecl _wtempnam(const wchar_t *_Directory,const wchar_t *_FilePrefix);
  __attribute__ ((__dllimport__)) int __cdecl _snwscanf(const wchar_t * __restrict__ _Src,size_t _MaxCount,const wchar_t * __restrict__ _Format,...);
  __attribute__ ((__dllimport__)) FILE *__cdecl _wfdopen(int _FileHandle ,const wchar_t *_Mode);
  __attribute__ ((__dllimport__)) FILE *__cdecl _wfopen(const wchar_t * __restrict__ _Filename,const wchar_t *__restrict__ _Mode) ;
  __attribute__ ((__dllimport__)) FILE *__cdecl _wfreopen(const wchar_t * __restrict__ _Filename,const wchar_t * __restrict__ _Mode,FILE * __restrict__ _OldFile) ;



  __attribute__ ((__dllimport__)) void __cdecl _wperror(const wchar_t *_ErrMsg);

  __attribute__ ((__dllimport__)) FILE *__cdecl _wpopen(const wchar_t *_Command,const wchar_t *_Mode);




  __attribute__ ((__dllimport__)) int __cdecl _wremove(const wchar_t *_Filename);
  __attribute__ ((__dllimport__)) wchar_t *__cdecl _wtmpnam(wchar_t *_Buffer);
  __attribute__ ((__dllimport__)) wint_t __cdecl _fgetwc_nolock(FILE *_File);
  __attribute__ ((__dllimport__)) wint_t __cdecl _fputwc_nolock(wchar_t _Ch,FILE *_File);
  __attribute__ ((__dllimport__)) wint_t __cdecl _ungetwc_nolock(wint_t _Ch,FILE *_File);
# 1472 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
  __attribute__ ((__dllimport__)) void __cdecl _lock_file(FILE *_File);
  __attribute__ ((__dllimport__)) void __cdecl _unlock_file(FILE *_File);
  __attribute__ ((__dllimport__)) int __cdecl _fclose_nolock(FILE *_File);
  __attribute__ ((__dllimport__)) int __cdecl _fflush_nolock(FILE *_File);
  __attribute__ ((__dllimport__)) size_t __cdecl _fread_nolock(void * __restrict__ _DstBuf,size_t _ElementSize,size_t _Count,FILE * __restrict__ _File);
  __attribute__ ((__dllimport__)) int __cdecl _fseek_nolock(FILE *_File,long _Offset,int _Origin);
  __attribute__ ((__dllimport__)) long __cdecl _ftell_nolock(FILE *_File);
  __extension__ __attribute__ ((__dllimport__)) int __cdecl _fseeki64_nolock(FILE *_File,long long _Offset,int _Origin);
  __extension__ __attribute__ ((__dllimport__)) long long __cdecl _ftelli64_nolock(FILE *_File);
  __attribute__ ((__dllimport__)) size_t __cdecl _fwrite_nolock(const void * __restrict__ _DstBuf,size_t _Size,size_t _Count,FILE * __restrict__ _File);
  __attribute__ ((__dllimport__)) int __cdecl _ungetc_nolock(int _Ch,FILE *_File);





  char *__cdecl tempnam(const char *_Directory,const char *_FilePrefix) ;
  int __cdecl fcloseall(void) ;
  FILE *__cdecl fdopen(int _FileHandle,const char *_Format) ;
  int __cdecl fgetchar(void) ;
  int __cdecl fileno(FILE *_File) ;
  int __cdecl flushall(void) ;
  int __cdecl fputchar(int _Ch) ;
  int __cdecl getw(FILE *_File) ;
  int __cdecl putw(int _Ch,FILE *_File) ;
  int __cdecl rmtmp(void) ;
# 1514 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
int __cdecl __mingw_str_wide_utf8 (const wchar_t * const wptr, char **mbptr, size_t * buflen);
# 1528 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
int __cdecl __mingw_str_utf8_wide (const char *const mbptr, wchar_t ** wptr, size_t * buflen);
# 1537 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
void __cdecl __mingw_str_free(void *ptr);






  __attribute__ ((__dllimport__)) intptr_t __cdecl _wspawnl(int _Mode,const wchar_t *_Filename,const wchar_t *_ArgList,...);
  __attribute__ ((__dllimport__)) intptr_t __cdecl _wspawnle(int _Mode,const wchar_t *_Filename,const wchar_t *_ArgList,...);
  __attribute__ ((__dllimport__)) intptr_t __cdecl _wspawnlp(int _Mode,const wchar_t *_Filename,const wchar_t *_ArgList,...);
  __attribute__ ((__dllimport__)) intptr_t __cdecl _wspawnlpe(int _Mode,const wchar_t *_Filename,const wchar_t *_ArgList,...);
  __attribute__ ((__dllimport__)) intptr_t __cdecl _wspawnv(int _Mode,const wchar_t *_Filename,const wchar_t *const *_ArgList);
  __attribute__ ((__dllimport__)) intptr_t __cdecl _wspawnve(int _Mode,const wchar_t *_Filename,const wchar_t *const *_ArgList,const wchar_t *const *_Env);
  __attribute__ ((__dllimport__)) intptr_t __cdecl _wspawnvp(int _Mode,const wchar_t *_Filename,const wchar_t *const *_ArgList);
  __attribute__ ((__dllimport__)) intptr_t __cdecl _wspawnvpe(int _Mode,const wchar_t *_Filename,const wchar_t *const *_ArgList,const wchar_t *const *_Env);
# 1568 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
  __attribute__ ((__dllimport__)) intptr_t __cdecl _spawnv(int _Mode,const char *_Filename,const char *const *_ArgList);
  __attribute__ ((__dllimport__)) intptr_t __cdecl _spawnve(int _Mode,const char *_Filename,const char *const *_ArgList,const char *const *_Env);
  __attribute__ ((__dllimport__)) intptr_t __cdecl _spawnvp(int _Mode,const char *_Filename,const char *const *_ArgList);
  __attribute__ ((__dllimport__)) intptr_t __cdecl _spawnvpe(int _Mode,const char *_Filename,const char *const *_ArgList,const char *const *_Env);







#pragma pack(pop)

# 1 "/usr/x86_64-w64-mingw32/include/sec_api/stdio_s.h" 1 3








# 1 "/usr/x86_64-w64-mingw32/include/stdio.h" 1 3
# 10 "/usr/x86_64-w64-mingw32/include/sec_api/stdio_s.h" 2 3
# 29 "/usr/x86_64-w64-mingw32/include/sec_api/stdio_s.h" 3
  __attribute__ ((__dllimport__)) errno_t __cdecl clearerr_s(FILE *_File);

  size_t __cdecl fread_s(void *_DstBuf,size_t _DstSize,size_t _ElementSize,size_t _Count,FILE *_File);
# 494 "/usr/x86_64-w64-mingw32/include/sec_api/stdio_s.h" 3
  int __cdecl fprintf_s(FILE *_File,const char *_Format,...);
  __attribute__ ((__dllimport__)) int __cdecl _fscanf_s_l(FILE *_File,const char *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl fscanf_s(FILE *_File, const char *_Format, ...);
  int __cdecl printf_s(const char *_Format,...);
  __attribute__ ((__dllimport__)) int __cdecl _scanf_l(const char *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _scanf_s_l(const char *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl scanf_s(const char *_Format, ...);
  __attribute__ ((__dllimport__)) int __cdecl _snprintf_c(char *_DstBuf,size_t _MaxCount,const char *_Format,...);
  __attribute__ ((__dllimport__)) int __cdecl _vsnprintf_c(char *_DstBuf,size_t _MaxCount,const char *_Format,va_list _ArgList);

  __attribute__ ((__dllimport__)) int __cdecl _fscanf_l(FILE *_File,const char *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _sscanf_l(const char *_Src,const char *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _sscanf_s_l(const char *_Src,const char *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl sscanf_s(const char *_Src,const char *_Format,...);
  __attribute__ ((__dllimport__)) int __cdecl _snscanf_s(const char *_Src,size_t _MaxCount,const char *_Format,...);
  __attribute__ ((__dllimport__)) int __cdecl _snscanf_l(const char *_Src,size_t _MaxCount,const char *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _snscanf_s_l(const char *_Src,size_t _MaxCount,const char *_Format,_locale_t _Locale,...);
  int __cdecl vfprintf_s(FILE *_File,const char *_Format,va_list _ArgList);
  int __cdecl vprintf_s(const char *_Format,va_list _ArgList);

  int __cdecl vsnprintf_s(char *_DstBuf,size_t _DstSize,size_t _MaxCount,const char *_Format,va_list _ArgList);

  __attribute__ ((__dllimport__)) int __cdecl _vsnprintf_s(char *_DstBuf,size_t _DstSize,size_t _MaxCount,const char *_Format,va_list _ArgList);

  __declspec(dllimport) int __cdecl vsprintf_s(char *_DstBuf,size_t _Size,const char *_Format,va_list _ArgList);

  __declspec(dllimport) int __cdecl sprintf_s(char *_DstBuf,size_t _DstSize,const char *_Format,...);

  __attribute__ ((__dllimport__)) int __cdecl _snprintf_s(char *_DstBuf,size_t _DstSize,size_t _MaxCount,const char *_Format,...);

  __attribute__ ((__dllimport__)) int __cdecl _fprintf_p(FILE *_File,const char *_Format,...);
  __attribute__ ((__dllimport__)) int __cdecl _printf_p(const char *_Format,...);
  __attribute__ ((__dllimport__)) int __cdecl _sprintf_p(char *_Dst,size_t _MaxCount,const char *_Format,...);
  __attribute__ ((__dllimport__)) int __cdecl _vfprintf_p(FILE *_File,const char *_Format,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _vprintf_p(const char *_Format,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _vsprintf_p(char *_Dst,size_t _MaxCount,const char *_Format,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _scprintf_p(const char *_Format,...);
  __declspec(dllimport) int __cdecl _vscprintf_p(const char *_Format,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _printf_l(const char *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _printf_p_l(const char *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _vprintf_l(const char *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _vprintf_p_l(const char *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _fprintf_l(FILE *_File,const char *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _fprintf_p_l(FILE *_File,const char *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _vfprintf_l(FILE *_File,const char *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _vfprintf_p_l(FILE *_File,const char *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _sprintf_l(char *_DstBuf,const char *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _sprintf_p_l(char *_DstBuf,size_t _MaxCount,const char *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _vsprintf_l(char *_DstBuf,const char *_Format,_locale_t,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _vsprintf_p_l(char *_DstBuf,size_t _MaxCount,const char *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _scprintf_l(const char *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _scprintf_p_l(const char *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _vscprintf_l(const char *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _vscprintf_p_l(const char *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _printf_s_l(const char *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _vprintf_s_l(const char *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _fprintf_s_l(FILE *_File,const char *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _vfprintf_s_l(FILE *_File,const char *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _sprintf_s_l(char *_DstBuf,size_t _DstSize,const char *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _vsprintf_s_l(char *_DstBuf,size_t _DstSize,const char *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _snprintf_s_l(char *_DstBuf,size_t _DstSize,size_t _MaxCount,const char *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _vsnprintf_s_l(char *_DstBuf,size_t _DstSize,size_t _MaxCount,const char *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _snprintf_l(char *_DstBuf,size_t _MaxCount,const char *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _snprintf_c_l(char *_DstBuf,size_t _MaxCount,const char *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _vsnprintf_l(char *_DstBuf,size_t _MaxCount,const char *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _vsnprintf_c_l(char *_DstBuf,size_t _MaxCount,const char *,_locale_t _Locale,va_list _ArgList);
# 568 "/usr/x86_64-w64-mingw32/include/sec_api/stdio_s.h" 3
  __attribute__ ((__dllimport__)) errno_t __cdecl fopen_s(FILE **_File,const char *_Filename,const char *_Mode);
  __attribute__ ((__dllimport__)) errno_t __cdecl freopen_s(FILE** _File, const char *_Filename, const char *_Mode, FILE *_Stream);

  __attribute__ ((__dllimport__)) char* __cdecl gets_s(char*,rsize_t);


  __attribute__ ((__dllimport__)) errno_t __cdecl tmpnam_s(char*,rsize_t);





  __attribute__ ((__dllimport__)) wchar_t *__cdecl _getws_s(wchar_t *_Str,size_t _SizeInWords);
# 786 "/usr/x86_64-w64-mingw32/include/sec_api/stdio_s.h" 3
  int __cdecl fwprintf_s(FILE *_File,const wchar_t *_Format,...);
  int __cdecl wprintf_s(const wchar_t *_Format,...);
  int __cdecl vfwprintf_s(FILE *_File,const wchar_t *_Format,va_list _ArgList);
  int __cdecl vwprintf_s(const wchar_t *_Format,va_list _ArgList);

  int __cdecl vswprintf_s(wchar_t *_Dst,size_t _SizeInWords,const wchar_t *_Format,va_list _ArgList);

  int __cdecl swprintf_s(wchar_t *_Dst,size_t _SizeInWords,const wchar_t *_Format,...);

  __attribute__ ((__dllimport__)) int __cdecl _vsnwprintf_s(wchar_t *_DstBuf,size_t _DstSizeInWords,size_t _MaxCount,const wchar_t *_Format,va_list _ArgList);

  __attribute__ ((__dllimport__)) int __cdecl _snwprintf_s(wchar_t *_DstBuf,size_t _DstSizeInWords,size_t _MaxCount,const wchar_t *_Format,...);


  __attribute__ ((__dllimport__)) int __cdecl _wprintf_s_l(const wchar_t *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _vwprintf_s_l(const wchar_t *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _fwprintf_s_l(FILE *_File,const wchar_t *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _vfwprintf_s_l(FILE *_File,const wchar_t *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _swprintf_s_l(wchar_t *_DstBuf,size_t _DstSize,const wchar_t *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _vswprintf_s_l(wchar_t *_DstBuf,size_t _DstSize,const wchar_t *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _snwprintf_s_l(wchar_t *_DstBuf,size_t _DstSize,size_t _MaxCount,const wchar_t *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _vsnwprintf_s_l(wchar_t *_DstBuf,size_t _DstSize,size_t _MaxCount,const wchar_t *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _fwscanf_s_l(FILE *_File,const wchar_t *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl fwscanf_s(FILE *_File, const wchar_t *_Format, ...);
  __attribute__ ((__dllimport__)) int __cdecl _swscanf_s_l(const wchar_t *_Src,const wchar_t *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl swscanf_s(const wchar_t *_Src,const wchar_t *_Format,...);
  __attribute__ ((__dllimport__)) int __cdecl _snwscanf_s(const wchar_t *_Src,size_t _MaxCount,const wchar_t *_Format,...);
  __attribute__ ((__dllimport__)) int __cdecl _snwscanf_s_l(const wchar_t *_Src,size_t _MaxCount,const wchar_t *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _wscanf_s_l(const wchar_t *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl wscanf_s(const wchar_t *_Format, ...);







  __attribute__ ((__dllimport__)) errno_t __cdecl _wfopen_s(FILE **_File,const wchar_t *_Filename,const wchar_t *_Mode);
  __attribute__ ((__dllimport__)) errno_t __cdecl _wfreopen_s(FILE **_File,const wchar_t *_Filename,const wchar_t *_Mode,FILE *_OldFile);

  __attribute__ ((__dllimport__)) errno_t __cdecl _wtmpnam_s(wchar_t *_DstBuf,size_t _SizeInWords);



  __attribute__ ((__dllimport__)) int __cdecl _fwprintf_p(FILE *_File,const wchar_t *_Format,...);
  __attribute__ ((__dllimport__)) int __cdecl _wprintf_p(const wchar_t *_Format,...);
  __attribute__ ((__dllimport__)) int __cdecl _vfwprintf_p(FILE *_File,const wchar_t *_Format,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _vwprintf_p(const wchar_t *_Format,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _swprintf_p(wchar_t *_DstBuf,size_t _MaxCount,const wchar_t *_Format,...);
  __declspec(dllimport) int __cdecl _vswprintf_p(wchar_t *_DstBuf,size_t _MaxCount,const wchar_t *_Format,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _scwprintf_p(const wchar_t *_Format,...);
  __declspec(dllimport) int __cdecl _vscwprintf_p(const wchar_t *_Format,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _wprintf_l(const wchar_t *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _wprintf_p_l(const wchar_t *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _vwprintf_l(const wchar_t *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _vwprintf_p_l(const wchar_t *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _fwprintf_l(FILE *_File,const wchar_t *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _fwprintf_p_l(FILE *_File,const wchar_t *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _vfwprintf_l(FILE *_File,const wchar_t *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _vfwprintf_p_l(FILE *_File,const wchar_t *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _swprintf_c_l(wchar_t *_DstBuf,size_t _MaxCount,const wchar_t *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _swprintf_p_l(wchar_t *_DstBuf,size_t _MaxCount,const wchar_t *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _vswprintf_c_l(wchar_t *_DstBuf,size_t _MaxCount,const wchar_t *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _vswprintf_p_l(wchar_t *_DstBuf,size_t _MaxCount,const wchar_t *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _scwprintf_l(const wchar_t *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _scwprintf_p_l(const wchar_t *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _vscwprintf_p_l(const wchar_t *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _snwprintf_l(wchar_t *_DstBuf,size_t _MaxCount,const wchar_t *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _vsnwprintf_l(wchar_t *_DstBuf,size_t _MaxCount,const wchar_t *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl __swprintf_l(wchar_t *_Dest,const wchar_t *_Format,_locale_t _Plocinfo,...);
  __attribute__ ((__dllimport__)) int __cdecl __vswprintf_l(wchar_t *_Dest,const wchar_t *_Format,_locale_t _Plocinfo,va_list _Args);
  __attribute__ ((__dllimport__)) int __cdecl _vscwprintf_l(const wchar_t *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _fwscanf_l(FILE *_File,const wchar_t *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _swscanf_l(const wchar_t *_Src,const wchar_t *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _snwscanf_l(const wchar_t *_Src,size_t _MaxCount,const wchar_t *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _wscanf_l(const wchar_t *_Format,_locale_t _Locale,...);





  __attribute__ ((__dllimport__)) size_t __cdecl _fread_nolock_s(void *_DstBuf,size_t _DstSize,size_t _ElementSize,size_t _Count,FILE *_File);
# 1582 "/usr/x86_64-w64-mingw32/include/stdio.h" 2 3
# 368 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_char_mgr.c" 2
static void Port_EggDragonAbsorbFinish(BtlMgrChr *chr){
    if(chr->side>=0&&chr->side<16&&sEggDragonHeal[chr->side]){
        BtlMgrMember * __ptr32 __uptr absorber=BtlMember_GetActive(chr);
        if(absorber&&absorber->chara==147){
            absorber->gauge.health=absorber->gauge.healthMax;
            absorber->gauge.lowHealth=absorber->gauge.lowHealthIdle=0;
            ({ __auto_type __r2l1 = (absorber->bonus[6]); __auto_type __r2l2 = (absorber->bonus[5]); __auto_type __r2l3 = (absorber->bonus[2]); __auto_type __r2l4 = (absorber->bonus[1]); __auto_type __r2l5 = (absorber->gauge.healthMax); __auto_type __r2l6 = (absorber->gauge.health); __auto_type __r2l7 = (sEggDragonHeal[chr->side]); __auto_type __r2l8 = (chr->side); __auto_type __r2l9 = ("bt3: Omega absorption actor%d siblings%d HP%d/%d bonus melee%d defence%d beam%d ultimate%d\n"); __auto_type __r2l10 = ((__acrt_iob_func(2))); fprintf(__r2l10, __r2l9, __r2l8, __r2l7, __r2l6, __r2l5, __r2l4, __r2l3, __r2l2, __r2l1); });
            sEggDragonHeal[chr->side]=0;
        }
    }
}
# 1 "port/include/mod_fusion_combat_trace.inc" 1


extern s32 BtlAtk_GetId(BtlMgrChr*);
extern s32 BtlAnim_GetId(BtlMgrChr*);
static void Port_FusionCombatTrace(BtlMgrChr*chr,const char*phase){
 static int armed,count,last[12][9],seen[12],ticks[12];static FILE*log;
 BtlMgrMember*m;BtlMgrObj*obj;u32 param,atk,body,entry1,expectedParam=0,expectedAtk=0;int state[9],i,changed=0,heartbeat,who;
 if(!chr||count>=512)return;who=chr->side;if(who<0||who>=12)return;
 m=BtlMember_GetActive(chr);obj=BtlChar_GetObj(chr);if(!m||!obj)return;
 if(m->chara>=224&&m->chara<=241)armed=1;if(!armed)return;
 {extern int Port_FusionConsumedActor(int);state[0]=m->chara;state[1]=chr->action;state[2]=phase[0]=='t'?BtlAtk_GetId(chr):-1;state[3]=*(s32*)((u8*)chr+0xfb0);state[4]=*(s32*)((u8*)chr+0xf40);state[5]=BtlChar_TestFlag(chr,0xbe);state[6]=m->gauge.unk20;state[7]=chr->objId;state[8]=Port_FusionConsumedActor(who);}
 heartbeat=(++ticks[who]%120)==0;for(i=0;i<9;i++)changed|=last[who][i]!=state[i];
 if(phase[0]=='t'&&seen[who]&&!changed&&!heartbeat)return;
 for(i=0;i<9;i++)last[who][i]=state[i];seen[who]=1;
 param=*(u32*)((u8*)obj+0x91c);atk=*(u32*)((u8*)obj+0x920);entry1=*(u32*)((u8*)obj+0x50);body=*(u32*)((u8*)obj+0x54);
 if(obj->file[0]&&obj->file[0][0]>=80&&obj->file[0][0]<65536){expectedParam=(u32)obj->file[0]+(obj->file[0][18]&~3u);expectedAtk=(u32)obj->file[0]+(obj->file[0][19]&~3u);}
 if(!log){log=fopen("bt3_fusion_combat.log","a");if(log)setvbuf(log,0,0x0000,16384);}count++;
 if(log){fprintf(log,"fusion-combat phase=%s actor=%d object=%d chara=%d costume=%d fused=%d variant=%d action=%x anim=%x atk_id=%d reaction=%d pending_target=%d flagBE=%d consumed=%d param=%08x expected_param=%08x atk=%08x expected_atk=%08x atk_match=%d entry1=%08x body=%08x\n",phase,who,chr->objId,m->chara,m->costume,m->gauge.unk34,m->gauge.unk20,chr->action,BtlAnim_GetId(chr),state[2],state[3],state[4],state[5],state[8],param,expectedParam,atk,expectedAtk,expectedAtk?(atk==expectedAtk):-1,entry1,body);
  if(phase[0]!='t'||heartbeat||count%32==0)fflush(log);if(count==512){fclose(log);log=0;}}
}
# 380 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_char_mgr.c" 2


void BtlChar_Reset(BtlMgrChr *chr) {
    s32 side = chr->side;
    s32 i;
    BtlMgrObj * __ptr32 __uptr obj;
    BattleMember * __ptr32 __uptr m;
    BtlMgrMember * __ptr32 __uptr mem;
    BattleResult * __ptr32 __uptr res;


    if(chr->side>=0&&chr->side<16)sEggDragonHeal[chr->side]=0;

    BtlChar_SetStage(chr, 1);
    chr->optA = BattleSide_GetOptionA(side);
    chr->optBOff = BattleSide_GetOptionB(side) == 0;

    chr->padFlagA = (gSaveData->flags & (2 << (chr->pad < 2 ? chr->pad : 0))) != 0;



    chr->unk1590 = -1;
    chr->unk1594 = -1;
    BtlInput_Init(chr);
    BtlAct_ClearQueue(chr);
    chr->injectOn = BattleSide_IsCpu(side);

    {
        extern int Port_ThirdAi(void);
        extern int Port_FightPad(int k);
        if (side >= 2) {
            chr->injectOn = Port_FightPad(side - 2) >= 0 ? 0 : Port_ThirdAi();
        }
        {
            extern void Port_PlayerLog(int fighter, int pad, int cpu);
            Port_PlayerLog(side, chr->pad, chr->injectOn);
        }
    }


    {extern void Port_TakeoverApply(void*);Port_TakeoverApply(chr);}

    BtlChar_PlaceAtStart(chr);
    BtlReplay_Rewind(chr);
    BtlChar_ResetLook(chr);
    BtlChar_SetHeldFlag(chr, 5);
    obj = BtlChar_GetObj(chr);
    BtlChar_PoseToObj(chr, 1);
    BtlAnim_Play(chr, 0, 0x0p0f);
    BtlObjAnim_SamplePose(obj);
    BtlObjPose_CalcMatrices(obj);
    chr->memberCount = BattleSide_GetMemberCount(side);
    chr->unk1300 = BattleSide_GetUnk1FC(side);
    chr->unkCF4 = BattleSide_GetUnk200(side);
    BtlChar_CopyAllBonus(chr);
    BtlChar_CopyAllAbility(chr);
    for (i = 0; i < chr->memberCount; i++) {
        mem = &chr->members[i];
        mem->present = 1;
        mem->chara = BattleSide_GetMemberChara(side, i);
        mem->costume = BattleSide_GetMemberCostume(side, i);
        mem->cpuLevel = BattleSide_GetMember(side, i)->cpuLevel;
        mem->aiType = BattleSide_GetMember(side, i)->aiType;
        m = BattleSide_GetMember(side, i);

        if (side >= 2) {




            extern int Port_FightChara(int k), Port_FightCostume(int k), Port_FightMember(int k);
            s32 from = Port_FightMember(side - 2);

            chr->memberCount = 1;
            mem->chara = Port_FightChara(side - 2);
            mem->costume = Port_FightCostume(side - 2);
            if (from >= 0) {


                m = BattleSide_GetMember(from >> 3, from & 7);
                mem->aiType = m->aiType;
                Port_CopyMemberItems(chr, m);
            }
            {
                extern int Port_ModSelectItems(int,unsigned short*);BattleItemSet set;
                if(Port_ModSelectItems(side,set.id)){BattleMember custom;BtlMember_Init(&custom,mem->chara,mem->costume,0,m->cpuLevel,m->health,&set);Port_CopyMemberItems(chr,&custom);mem->aiType=custom.aiType;}
            }
            BtlMember_LoadParams(chr, i, 1, m->health, 0);
            continue;
        }

        ({ __auto_type __r2l11 = (BattleSide_GetMemberVariant(side, i)); __auto_type __r2l12 = (m->health); __auto_type __r2l13 = (i); __auto_type __r2l14 = (chr); BtlMember_LoadParams(__r2l14, __r2l13, 1, __r2l12, __r2l11); });
    }
    chr->unk99C = 0;
    if (BtlMember_HasAbility(chr, 0x1B)) {
        chr->unk99C = 100000;
    }
    res = BattleResult_GetPtr();
    res->unk1C[chr->side] = 0;
    res->unk24[chr->side] = 0;
    if (BtlMember_GetActiveGauge(chr)->unk20 != 0) {
        BtlChar_GetObj(chr)->flags |= 0x40000000;
    }

    Port_PatchFighterSkillData(chr);
    {extern void Port_StoryCombatBind(void*,int);Port_StoryCombatBind(chr,1);}
    Port_FusionCombatTrace(chr,"bind");

}




static int Port_GtBaseClosingReload(BtlMgrChr *chr) {
    BtlMgrMember * __ptr32 __uptr m = BtlMember_GetActive(chr);
    s32 action = BtlAct_GetCurrent(chr);
    return m && m->chara != chr->newChara &&
           (action == 0xF1 || action == 0xF2);
}


void Port_FusionReloadCheckpoint(int who, const char *stage) {
    BtlMgrChr * __ptr32 __uptr c = BtlChar_Get(who);
    extern void Port_FusionStageLog(const char*,int,int,int,int,int,int,int,int);
    int action;
    if (!c) return;
    action = BtlAct_GetCurrent(c);
    if (action != 0xF1 && action != 0xF2) return;
    ({ __auto_type __r2l15 = (c->fusionMember); __auto_type __r2l16 = (c->newChara); __auto_type __r2l17 = (c->objId); __auto_type __r2l18 = (BtlAnim_GetId(c)); __auto_type __r2l19 = (*(s32* __ptr32 __uptr )((u8* __ptr32 __uptr )c+0x964)); __auto_type __r2l20 = (action); __auto_type __r2l21 = (who); __auto_type __r2l22 = (stage); Port_FusionStageLog(__r2l22, __r2l21, __r2l20, __r2l19, __r2l18, -1, __r2l17, __r2l16, __r2l15); });
}



void BtlChar_OnModelLoaded(BtlMgrChr *chr) {
    BtlMgrObj * __ptr32 __uptr obj;
    BtlMgrMember * __ptr32 __uptr m;
    BtlMgrGauge * __ptr32 __uptr g;
    BtlMgrMember * __ptr32 __uptr other;
    BtlMgrGauge * __ptr32 __uptr og;
    f32 ratio;
    s32 i;

    s32 gtBaseClosing = Port_GtBaseClosingReload(chr),storyOutfitLoaded=0;


    { extern int Port_ChangeWaited(s32); extern void Port_FusionStageLog(const char*,int,int,int,int,int,int,int,int);
      s32 p = *(s32* __ptr32 __uptr )chr;
      if (p >= 0 && p < 16) {
          ({ __auto_type __r2l23 = (Port_ChangeWaited(p)); __auto_type __r2l24 = (BtlAct_GetCurrent(chr)); __auto_type __r2l25 = (p); __auto_type __r2l26 = ("change-wait"); Port_FusionStageLog(__r2l26, __r2l25, __r2l24, __r2l23, 0, 0, 0, 0, -1); });
      } }



    {extern void Port_BodyChangeBeforeLoaded(void*);Port_BodyChangeBeforeLoaded(chr);}

    BtlChar_BindObject(chr);

    {extern int Port_StoryNappaOutfitLoaded(void*,int);
     storyOutfitLoaded=Port_StoryNappaOutfitLoaded(chr,chr->side);
 if(dfBasePending==chr->side){
   extern void BtlChange_SetDone(int),BtlChange_GetArgs(int*,int*,int*,int*,int*,int*,int*);
   int id=-1,suit=-1,worn=-1;BtlChange_GetArgs(&id,&suit,&worn,0,0,0,0);
   if(id==14){
    BtlMgrMember *member=BtlMember_GetActive(chr);member->chara=14;member->costume=suit;member->gauge.unk20=worn;Port_Dbg3("DF38 loaded actor base suit worn",chr->side,14,suit,worn);
    dfBaseReady=chr->side;dfBasePending=-1;storyOutfitLoaded=1;BtlChange_SetDone(chr->side);
    Port_Dbg3("DF base loaded",chr->side,id,member->chara,0);
   }
 }}

    obj = BtlChar_GetObj(chr);
    BtlChar_SetFlag(chr, 0x12B);

    if (storyOutfitLoaded) BtlAnim_Play(chr, 0, 0x0p0f); else
    if (gtBaseClosing) BtlAnim_Play(chr, 0x1A4, 0x0p0f); else

    BtlAnim_FlushRequest(chr);
    BtlObjAnim_SamplePose(obj);
    BtlChar_PoseToObj(chr, 1);
    BtlObjPose_CalcMatrices(obj);
    switch (BtlAct_GetCurrent(chr)) {
    case 0xEC:
    case 0xED:
    case 0xEE:
    case 0xEF:
    case 0xF0:

        m = BtlMember_GetActive(chr);
        m->chara = chr->newChara;
        g = &m->gauge;
        m->costume = chr->newCostume;
        g->unk20 = chr->new20;

        s32 scenarioHp = 0;
        {extern int Port_ScenarioWeak(int);
         if(Port_ScenarioWeak(chr->side))scenarioHp=g->health;}

        ratio = BtlMember_GetHealthRatio(chr);
        ({ __auto_type __r2l27 = (0x0p0f); __auto_type __r2l28 = (BtlMember_GetActiveIndex(chr)); __auto_type __r2l29 = (chr); BtlMember_LoadParams(__r2l29, __r2l28, 0, __r2l27, 0); });
        g->health = (f32)g->healthMax * ratio + 0x800000p-24f;
        if (BtlParam_GetUnkAD(chr) & 1) {
            g->health += 5000;
        }
        if (BtlParam_GetUnkAD(chr) & 2) {
            g->health += 10000;
        }
        if (BtlParam_GetUnkAD(chr) & 4) {
            g->ki = g->kiMax;
        }
        g->health = BtlUtil_Clamp(g->health, 1, g->healthMax);


        if(scenarioHp>0&&g->health>scenarioHp)g->health=scenarioHp;

        g->blast = BtlUtil_Clamp(g->blast, 0, g->blastMax);
        break;
    case 0xF3:
    case 0xF4:
    case 0xF5:
    case 0xF6:
    case 0xF7:
    case 0xF8:

        BtlMember_SetActiveIndex(chr, chr->nextMember);
        BtlMember_GetSwitchTarget(chr);
        chr->unk99C = 0;
        g = &BtlMember_GetActive(chr)->gauge;
        if (BtlMember_HasAbility(chr, 0x43)) {
            BtlChar_SetHeldFlag(chr, 6);
            g->unk1C = 30000;
            g->ki = g->kiMax;
        } else {
            BtlChar_ClearFlag(chr, 6);
            g->unk1C = 0;
        }
        if (BtlMember_HasAbility(chr, 0x61)) {
            g->blast = g->blastMax;
        }
        if (BtlChar_TestMemberUnk70(chr)) {
            BtlObj_BindCommonTables(obj);
        }
        break;
    case 0xF1:
    case 0xF2:


        { extern void Port_FusionControlsCapture(void*,int);extern void Port_FusionClockCapture(void*,int,int);Port_FusionControlsCapture(chr,chr->fusionMember);({ __auto_type __r2l30 = (BtlAct_GetCurrent(chr)); __auto_type __r2l31 = (chr->fusionMember); __auto_type __r2l32 = (chr); Port_FusionClockCapture(__r2l32, __r2l31, __r2l30); }); }

        m = BtlMember_GetActive(chr);
        g = &m->gauge;
        other = BtlMember_Get(chr, chr->fusionMember);
        if (other != 0) {
            og = &other->gauge;
            m->bonus[0] = BtlUtil_Clamp(m->bonus[0] + other->bonus[0], -20, 40);
            m->bonus[1] = BtlUtil_Clamp(m->bonus[1] + other->bonus[1], -20, 40);
            m->bonus[2] = BtlUtil_Clamp(m->bonus[2] + other->bonus[2], -20, 40);
            m->bonus[3] = BtlUtil_Clamp(m->bonus[3] + other->bonus[3], -20, 40);
            m->bonus[4] = BtlUtil_Clamp(m->bonus[4] + other->bonus[4], -20, 40);
            m->bonus[5] = BtlUtil_Clamp(m->bonus[5] + other->bonus[5], -20, 40);
            m->bonus[6] = BtlUtil_Clamp(m->bonus[6] + other->bonus[6], -20, 40);
            for (i = 0; i < 4; i++) {
                m->ability[i] |= other->ability[i];
            }
            g->health += og->health;
            g->healthMax += og->healthMax;
            g->blastMax = gBtlChars->tbl[4][m->chara * 4 + 3] * 100000;
            if (BtlParam_GetUnkAD(chr) & 1) {
                g->health += 5000;
            }
            if (BtlParam_GetUnkAD(chr) & 2) {
                g->health += 10000;
            }
            if (BtlParam_GetUnkAD(chr) & 4) {
                g->ki = g->kiMax;
            }
            if (BtlParam_GetUnkAD(chr) & 8) {
                BtlChar_SetHeldFlag(chr, 6);
                g->unk1C = 30000;
                g->ki = g->kiMax;
            }
            g->health = BtlUtil_Clamp(g->health, 1, g->healthMax);
            g->blast = BtlUtil_Clamp(g->blast, 0, g->blastMax);
            other->present = 0;
            og->health = 0;



            Port_ExtraFusionConsume(chr->side, chr->fusionMember);

        }
        g->unk34 = 1;
        m->chara = chr->newChara;
        m->costume = chr->newCostume;
        g->unk20 = chr->new20;
        break;
    case 0x104:
    case 0x106:
    case 0x107:
    case 0x108:
    case 0x12D:
    case 0x12E:
    case 0x12F:
    case 0x139:
    case 0x13A:
    case 0x13B:
        m = BtlMember_GetActive(chr);
        m->chara = chr->newChara;
        g = &m->gauge;
        m->costume = chr->newCostume;
        g->unk20 = chr->new20;
        if (BtlChar_TestFlag(chr, 0xA6)) {
            g->unk30 = 1;
            BtlObj_BindCommonTables(obj);
            ({ __auto_type __r2l33 = (0x0p0f); __auto_type __r2l34 = (BtlMember_GetActiveIndex(chr)); __auto_type __r2l35 = (chr); BtlMember_LoadParams(__r2l35, __r2l34, 0, __r2l33, 0); });
            g->health = g->healthMax;
        }
        break;
    }
    ({ __auto_type __r2l36 = (BtlParam_GetAuraKind(chr)); __auto_type __r2l37 = (obj); BtlObj_SetColorPreset(__r2l37, __r2l36, -1); });
    if (BtlMember_GetActiveGauge(chr)->unk20 != 0) {
        obj->flags |= 0x40000000;
    } else {
        obj->flags &= ~0x40000000;
    }

    Port_PatchFighterSkillData(chr);
    Port_EggDragonAbsorbFinish(chr);
    {extern void Port_StoryCombatBind(void*,int);extern int Port_StoryEraPower(int,int),Port_StoryEraHealth(int,int),Port_StoryTune(int,int*,int*,int*);
     BtlMgrMember* __ptr32 __uptr sm=BtlMember_GetActive(chr);Port_StoryCombatBind(chr,1);
     if(sm&&Port_StoryEraPower(chr->side,sm->chara)>0){int hp=100,atk=0,def=0,k;static const int slots[]={1,5,6};long long max;float ratio;
      BtlMgrGauge* __ptr32 __uptr sg=&sm->gauge;ratio=sg->healthMax>0?(float)sg->health/sg->healthMax:0;
      Port_StoryTune(chr->side,&hp,&atk,&def);max=(long long)Port_StoryEraHealth(chr->side,sg->healthMax)*hp/100;
      if(max<10000)max=10000;if(max>2000000000)max=2000000000;sg->healthMax=(int)max;sg->health=(int)(max*ratio+0x800000p-24f);
      for(k=0;k<3;k++)sm->bonus[slots[k]]=atk;sm->bonus[2]=def;
     }}
    {extern void Port_ScenarioObserve(int,int);({ __auto_type __r2l38 = (BtlMember_GetActive(chr)->chara); __auto_type __r2l39 = (chr->side); Port_ScenarioObserve(__r2l39, __r2l38); });}
    Port_FusionCombatTrace(chr,"bind");
    {extern void Port_BodyChangeLoaded(void*);Port_BodyChangeLoaded(chr);}


    { extern void Port_FusionClockOnReload(void*);Port_FusionClockOnReload(chr); }


}


void BtlChar_OnStageLoaded(BtlMgrChr *chr) {
    BtlMgrObj * __ptr32 __uptr obj = BtlChar_GetObj(chr);

    memset(&chr->pose, 0, 0x2D0);
    BtlChar_PlaceAtStart(chr);
    BtlChar_ClearFlag(chr, 0xE);
    BtlChar_SetHeldFlag(chr, 0xF);
    chr->unk15D4[0] = 0;
    chr->unk15D4[1] = 0;
    chr->unk15D4[2] = 0;
    chr->unk15D4[3] = 0;
    chr->unk15D4[4] = 0;
    BtlChar_ResetLook(chr);
    BtlChar_PoseToObj(chr, 1);
    if ((BtlAnim_GetFlags(BtlAnim_GetId(chr)) & 0x10) || chr->unkFB0 >= 3) {
        BtlChar_SetHeldFlag(chr, 0x13A);
    } else {
        BtlChar_SetHeldFlag(chr, 0x139);
    }
    chr->unkFB0 = 1;
    BtlAnim_Play(chr, 0, 0x0p0f);
    BtlObjAnim_SamplePose(obj);
    BtlObjPose_CalcMatrices(obj);
}


void BtlChar_ResetRound(BtlMgrChr *chr) {
    s32 prev;

    if (chr->unk1330 != 0) {
        BtlPartner_Release(chr);
    }
    BtlChar_ClearFlag(chr, 0xE);
    BtlChar_SetHeldFlag(chr, 0xF);
    BtlChar_SetHeldFlag(chr, 5);
    BtlChar_ClearFlag(chr, 0x125);
    BtlChar_PlaceAtStart(chr);
    chr->prevAction = chr->action;
    chr->action = 0xF9;
    chr->unk94C = -1;
    BtlAct_ClearQueue(chr);
    chr->unkFB0 = 1;
    chr->unkD58 = 0x800000p-24f;
    chr->unkD5C = 0xfa0000p-15f;
    chr->freezeNext = 0;
    chr->freezeDelay = 0;
    chr->freeze = 0;
    BtlChar_ResetLook(chr);
    if (Battle_GetMode() == 3 && chr->side == 0) {
        BtlMember_AddHealth(chr, 10000);
    }
}


void BtlChar_ResetObjWork(BtlMgrChr *chr) {
    BtlObj_InitChains(BtlChar_GetObj(chr));
}



extern int Port_DefusionPresenting(int);
int Port_FormPresentationOwner(void){
 extern int Port_NetActive(void),BattleReplay_IsActive(void),Port_DefusionPresenting(int);
 static const int pending[5]={0x94c,0x954,0x958,0x95c,0x960};
 int i,pass,n=BtlChar_GetCount(),loadOwner;extern s32 Port_ChangeOwner(void);
 if(Port_NetActive()||BattleReplay_IsActive()||n<3)return -1;


 loadOwner=Port_ChangeOwner();
 for(pass=0;pass<6;pass++)for(i=0;i<n&&i<16;i++){
  BtlMgrChr* __ptr32 __uptr c=BtlChar_Get(i);int a;if(!c)continue;
  if(!pass&&Port_DefusionPresenting(i))return loadOwner>=0&&loadOwner<n?loadOwner:i;
  a=pass?*(s32* __ptr32 __uptr )((u8* __ptr32 __uptr )c+pending[pass-1]):BtlAct_GetCurrent(c);
  if(a>=0xEC&&a<=0xF2)return loadOwner>=0&&loadOwner<n?loadOwner:i;
 }return -1;
}



void BtlChars_UpdateFreeze(void) {

    extern int Port_StoryActive(void),Port_StoryBeamPairActor(int);


    s32 level[16];
    s32 local[16];
    extern s32 Port_AboutPlayer(s32 i);
    extern s32 gPortTarget[];



    s32 i;
    s32 max;
    u8 * __ptr32 __uptr bytes;
    BtlMgrChr * __ptr32 __uptr chr;

    max = 0;
    bytes = (u8 * __ptr32 __uptr )level;
    memset(bytes, 0, sizeof(level));
    for (i = 0; i < BtlChar_GetCount(); i++) {
        chr = BtlChar_Get(i);



        {extern int Port_StorySceneParked(int);
         if(Port_StorySceneParked(i)){local[i]=0;continue;}}

        if (BtlChar_TestFlag(chr, 0x125)) {
            level[i] = 2;
        } else if (BtlChar_TestFlag(chr, 0x126)) {
            level[i] = 1;
        }

        {


            extern s32 Port_ChangeOwner(void);
            if (level[i] != 0 && BtlChar_GetCount() > 2 && Port_ChangeOwner() >= 0 && Port_ChangeOwner() != i) {
                level[i] = 0;
            }






            local[i] = 0;
            if (level[i] != 0 && BtlChar_GetCount() > 2 && !Port_StoryActive()) {
                local[i] = level[i];
                level[i] = 0;
            }
        }

        if (max < level[i]) {
            max = level[i];
        }
    }

    {
        extern void Port_FreezeLog(int i, int level, int action, int frozen, int count);
        for (i = 0; i < BtlChar_GetCount(); i++) {
            chr = BtlChar_Get(i);
            ({ __auto_type __r2l40 = (BtlChar_GetCount()); __auto_type __r2l41 = (chr->freezeNext); __auto_type __r2l42 = (chr->action); __auto_type __r2l43 = (level[i]); __auto_type __r2l44 = (i); Port_FreezeLog(__r2l44, __r2l43, __r2l42, __r2l41, __r2l40); });
        }
    }

    if (max > 0) {
        for (i = 0; i < BtlChar_GetCount(); i++) {
            chr = BtlChar_Get(i);
            chr->freezeNext = 1;
            chr->freezeDelay = 0;
        }
        for (i = 0; i < BtlChar_GetCount(); i++) {
            chr = BtlChar_Get(i);
            if (max == level[i]) {
                chr->freezeNext = 0;
                chr->freezeDelay = 0;
                if (max >= 2) {
                    break;
                }
            }
            if (BtlChar_TestFlag(chr, 0x127)) {
                if (max == 1) {
                    chr->freezeNext = 0;
                    chr->freezeDelay = 0;
                }
            }
        }
    }

    for (i = 0; i < BtlChar_GetCount() && i < 16; i++) {
        s32 t = gPortTarget[i];

        if (local[i] > 0 && (u32)t < (u32)BtlChar_GetCount() && t != i && level[t] + local[t] < local[i]) {
            chr = BtlChar_Get(t);



            if (!BtlChar_TestFlag(chr, 0x127)) {
                extern void Port_HoldLog(int fighter, int target, int level);
                chr->freezeNext = 1;
                chr->freezeDelay = 0;
                Port_HoldLog(i, t, local[i]);
            }
        }
    }


    { int owner=Port_FormPresentationOwner();
      if(owner>=0&&!Port_DefusionPresenting(owner))for(i=0;i<BtlChar_GetCount()&&i<16;i++){
       chr=BtlChar_Get(i);chr->freezeNext=i!=owner;chr->freezeDelay=0;
      }
    }




    extern int DFPairFree37(int);for(i=0;i<BtlChar_GetCount()&&i<16;i++)if(DFPairFree37(i)||Port_StoryBeamPairActor(i)){
      chr=BtlChar_Get(i);chr->freezeNext=chr->freezeDelay=chr->freeze=0;
    }


    {
        extern void Port_FreezeCount(int held, int count);
        s32 held = 0;
        for (i = 0; i < BtlChar_GetCount(); i++) {
            held += BtlChar_Get(i)->freezeNext != 0;
        }
        ({ __auto_type __r2l45 = (BtlChar_GetCount()); __auto_type __r2l46 = (held); Port_FreezeCount(__r2l46, __r2l45); });
    }

    for (i = 0; i < BtlChar_GetCount(); i++) {
        chr = BtlChar_Get(i);
        if (chr->freeze > 0) {
            s32 v = chr->freeze - 1;

            if (v < 0) {
                v = 0;
            }
            chr->freeze = v;
        }
        if (chr->freezeNext != 0) {
            if (chr->freezeDelay != 0) {
                chr->freezeDelay--;
            } else {
                chr->freeze = chr->freezeNext;
                chr->freezeNext = 0;
            }
        }
    }
}


void BtlChars_UpdateObjFlag2(void) {
    s32 i;
    s32 found = -1;
    BtlMgrChr * __ptr32 __uptr chr;
# 961 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_char_mgr.c"
    extern int DFSceneOn(void);if (BtlChar_GetCount() > 2||DFSceneOn()) {
        extern s32 gPortTarget[];
        extern s32 Port_AboutPlayer(s32 i);
        extern int Port_FormPresentationOwner(void);
        u8 hide[16];
        s32 owner = Port_FormPresentationOwner();

        memset(hide, 0, sizeof(hide));
        for (i = 0; i < BtlChar_GetCount() && i < 16; i++) {
            s32 t = gPortTarget[i];
            s32 a;

            if (!({ __auto_type __r2l47 = (BtlChar_Get(i)); BtlChar_TestFlag(__r2l47, 0x12A); }) || !Port_AboutPlayer(i)) {
                continue;
            }
            if ((u32)t >= (u32)BtlChar_GetCount() || t >= 16 || t == i || t == owner) {
                continue;
            }
            chr = BtlChar_Get(t);
            a = BtlAct_GetCurrent(chr);
            if (!BtlChar_TestFlag(chr, 0x12A) && !(a >= 0xEC && a <= 0xF8)) {
                hide[t] = 1;
            }
        }
        for (i = 0; i < BtlChar_GetCount(); i++) {
            extern s32 Port_TeamShotVisibility(s32 actor);
            extern int Port_FusionPresentationPartner(int);
            s32 visible = Port_TeamShotVisibility(i);
            if(Port_FusionPresentationPartner(i))visible=0;
            chr = BtlChar_Get(i);
            if (visible >= 0) {
                if (visible) BtlChar_GetObj(chr)->flags |= 2;
                else BtlChar_GetObj(chr)->flags &= ~2;
                continue;
            }
            if ((i < 16 && hide[i]) || BtlChar_TestFlag(chr, 0x30) || BtlChar_TestFlag(chr, 0xB)) {
                BtlChar_GetObj(chr)->flags &= ~2;
            } else {
                BtlChar_GetObj(chr)->flags |= 2;
            }
        }
        goto qte;
    }


    for (i = 0; i < BtlChar_GetCount(); i++) {


        extern s32 Port_AboutPlayer(s32 i);
        if (({ __auto_type __r2l48 = (BtlChar_Get(i)); BtlChar_TestFlag(__r2l48, 0x12A); }) && Port_AboutPlayer(i)) {



            found = i;
            break;
        }
    }
    if (found < 0) {
        for (i = 0; i < BtlChar_GetCount(); i++) {
            chr = BtlChar_Get(i);
            if (BtlChar_TestFlag(chr, 0x30) || BtlChar_TestFlag(chr, 0xB)) {
                BtlChar_GetObj(chr)->flags &= ~2;
            } else {
                BtlChar_GetObj(chr)->flags |= 2;
            }
        }
    } else {
        for (i = 0; i < BtlChar_GetCount(); i++) {
            chr = BtlChar_Get(i);
            if (i == found) {
                if (BtlChar_TestFlag(chr, 0x30) || BtlChar_TestFlag(chr, 0xB)) {
                    BtlChar_GetObj(chr)->flags &= ~2;
                } else {
                    BtlChar_GetObj(chr)->flags |= 2;
                }
            } else {
                BtlChar_GetObj(chr)->flags &= ~2;
            }
        }
    }

qte:


    {extern s32 Port_StorySceneActorShown(s32 side);
     for(i=0;i<BtlChar_GetCount();i++)if(Port_StorySceneActorShown(i))
       BtlChar_GetObj(BtlChar_Get(i))->flags|=2;}


    {extern int DFDeparted(int);for(i=0;i<BtlChar_GetCount();i++)if(DFDeparted(i))BtlChar_GetObj(BtlChar_Get(i))->flags&=~2;}
    {extern int Port_StoryHiddenAttackHelper(int);
     for(i=0;i<BtlChar_GetCount();i++)if(Port_StoryHiddenAttackHelper(i))
       BtlChar_GetObj(BtlChar_Get(i))->flags&=~2;}


    {extern int Port_AssistQteLeader(int);int leader;
     for(i=0;i<BtlChar_GetCount();i++){
      chr=BtlChar_Get(i);leader=Port_AssistQteLeader(chr->objId);
      if(leader>=0&&({ __auto_type __r2l49 = (BtlChar_Get(leader)); BtlChar_TestFlag(__r2l49, 0xB); }))
       BtlChar_GetObj(chr)->flags&=~2;
     }}

}


void BtlChars_ClearObjFlag2(void) {
    s32 i;

    for (i = 0; i < BtlChar_GetCount(); i++) {
        BtlChar_GetObj(BtlChar_Get(i))->flags &= ~2;
    }
}





static void st_rush_collision_audit(int nobodyFrozen){
 static int ticks,reports;int a,b,i,mask=0;extern int Port_StoryAuthoredVictim(int,int,int);
 extern int Port_StoryActive(void);extern int BtlMove_IsBlockedByOpponent(void*);
 if(!Port_StoryActive()){ticks=reports=0;return;}
 if(reports>=48)return;
 for(a=0;a<BtlChar_GetCount();a++)for(b=0;b<BtlChar_GetCount();b++){
  BtlMgrChr* __ptr32 __uptr x,* __ptr32 __uptr y;BtlMgrMember* __ptr32 __uptr m;
  if(!Port_StoryAuthoredVictim(a,b,3))continue;
  if(++ticks%15)return;reports++;x=BtlChar_Get(a);y=BtlChar_Get(b);m=BtlMember_GetActive(y);
  for(i=0;i<BtlChar_GetCount()&&i<16;i++)if(BtlChar_IsFrozen(BtlChar_Get(i)))mask|=1<<i;
  ({ __auto_type __r2l50 = (BtlChar_TestFlag(y,0x46)); __auto_type __r2l51 = (BtlChar_TestFlag(y,0x42)); __auto_type __r2l52 = (BtlChar_TestFlag(x,0x3F)); __auto_type __r2l53 = (BtlMove_IsBlockedByOpponent(x)); __auto_type __r2l54 = (BtlChar_TestFlag(x,0x49)); __auto_type __r2l55 = (mask); __auto_type __r2l56 = (nobodyFrozen); __auto_type __r2l57 = (m?m->gauge.unk20:-1); __auto_type __r2l58 = (m?m->costume:-1); __auto_type __r2l59 = (BtlAct_GetCurrent(y)); __auto_type __r2l60 = (BtlAct_GetCurrent(x)); __auto_type __r2l61 = (b); __auto_type __r2l62 = (a); __auto_type __r2l63 = ("bt3: story rush admission by%d at%d actions%d/%d victimCostume%d damage%d meleePass%d frozenMask%X rush%d blocked%d warp%d victim42%d victim46%d\n"); __auto_type __r2l64 = ((__acrt_iob_func(2))); fprintf(__r2l64, __r2l63, __r2l62, __r2l61, __r2l60, __r2l59, __r2l58, __r2l57, __r2l56, __r2l55, __r2l54, __r2l53, __r2l52, __r2l51, __r2l50); });
  return;
 }
}



void BtlChars_UpdateCollision(void) {
    s32 i;
    s32 nobodyFrozen = 1;

    for (i = 0; i < BtlChar_GetCount(); i++) {



        {extern int Port_FusionConsumedActor(int);if(Port_FusionConsumedActor(i))continue;}

        if (BtlChar_IsFrozen(BtlChar_Get(i))) {
            nobodyFrozen = 0;
            break;
        }
    }

    st_rush_collision_audit(nobodyFrozen);

    if (nobodyFrozen) {
        BtlBodyHit_Update();
        BtlColl_Update();
    } else {
        for (i = 0; i < BtlChar_GetCount(); i++) {
            BtlColl_UpdateFrozen(BtlChar_Get(i));
        }
    }
}


void BtlChar_RaiseEvents(BtlMgrChr *chr) {
    BtlMgrGauge * __ptr32 __uptr g = BtlMember_GetActiveGauge(chr);
    s32 lost = g->healthMax - g->health;
    s32 tech;

    if (lost >= 70000) {
        BtlEvent_Raise(chr->side, 0x1C);
    } else if (lost >= 60000) {
        BtlEvent_Raise(chr->side, 0x1B);
    } else if (lost >= 50000) {
        BtlEvent_Raise(chr->side, 0x1A);
    } else if (lost >= 40000) {
        BtlEvent_Raise(chr->side, 0x19);
    } else if (lost >= 30000) {
        BtlEvent_Raise(chr->side, 0x18);
    } else if (lost >= 20000) {
        BtlEvent_Raise(chr->side, 0x17);
    } else if (lost >= 10000) {
        BtlEvent_Raise(chr->side, 0x16);
    }
    if (g->ki == g->kiMax) {
        BtlEvent_Raise(chr->side, 0x1D);
    }
    if (g->blast == g->blastMax) {
        BtlEvent_Raise(chr->side, 0x1E);
    }
    if (BtlChar_IsFlagRaised(chr, 6)) {
        BtlEvent_Raise(chr->side, 0x1F);
    }
    if (BtlCharApi_EnteredTechnique(chr->objId)) {
        switch (BtlAct_GetCurrentClass(chr)) {
        case 2:
            BtlEvent_Raise(chr->side, 0x26);
            break;
        case 3:
            BtlEvent_Raise(chr->side, 0x27);
            break;
        case 4:
            BtlEvent_Raise(chr->side, 0x28);
            break;
        }
    }
    if (BtlCharApi_IsSkillStart(chr->objId)) {
        switch (BtlAct_GetCurrentClass(chr)) {
        case 0:
            BtlEvent_Raise(chr->side, 0x24);
            break;
        case 1:
            BtlEvent_Raise(chr->side, 0x25);
            break;
        }
    }
    if (BtlChar_TestFlag(chr, 8)) {
        switch (BtlAct_GetCurrent(chr)) {
        case 0x130:
        case 0x131:
        case 0x132:
            BtlEvent_Raise(chr->side, 0x14);
            break;
        case 0x89:
        case 0x8A:
        case 0x8B:
        case 0x8C:
            BtlEvent_Raise(chr->side, 0x42);
            break;
        case 0x41:
            BtlEvent_Raise(chr->side, 0x44);
            break;
        case 0x42:
            BtlEvent_Raise(chr->side, 0x45);
            break;
        case 0x19:
            if (chr->unkD68 > 0) {
                BtlEvent_Raise(chr->side, 0x31);
            }
            break;
        case 0xFA:
        case 0xFC:
            BtlEvent_Raise(chr->side, 0x15);
            break;
        case 0x43:
            BtlEvent_Raise(chr->side, 0x21);
            break;
        }
    }
    if (BtlChar_IsFlagRaised(chr, 0x5B)) {
        tech = BtlAtk_GetId(chr);
        switch (tech) {
        case 0x00:
        case 0x01:
        case 0x02:
        case 0x03:
        case 0x04:
        case 0x05:
        case 0x06:
        case 0x07:
        case 0x08:
        case 0x09:
        case 0x0A:
            BtlEvent_Raise(chr->side, 0x3D);
            break;
        case 0x67:
        case 0x68:
        case 0x69:
        case 0x6A:
        case 0x6B:
            BtlEvent_Raise(chr->side, 0x34);
            break;
        case 0x3E:
        case 0x3F:
        case 0x40:
        case 0x41:
        case 0x42:
            BtlEvent_Raise(chr->side, 0x3E);
            BtlChar_SetFrameBits(chr, 0x20);
            if (chr->unkD70 > 0) {
                BtlChar_SetFrameBits(chr, 0x100000);
            }
            break;
        case 0x43:
        case 0x44:
        case 0x45:
        case 0x46:
            BtlEvent_Raise(chr->side, 0x32);
            BtlChar_SetFrameBits(chr, 0x20);
            if (chr->unkD68 > 0) {
                BtlChar_SetFrameBits(chr, 0x100000);
            }
            break;
        case 0x55:
            BtlEvent_Raise(chr->side, 0x33);
            break;
        case 0x23:
        case 0x25:
        case 0x27:
            BtlEvent_Raise(chr->side, 0x40);
            break;
        case 0x29:
        case 0x2B:
        case 0x2D:
            BtlEvent_Raise(chr->side, 0x56);
            break;
        case 0x8A:
            BtlEvent_Raise(chr->side, 0x3F);
            break;
        case 0x53:
            BtlEvent_Raise(chr->side, 0x4B);
            BtlChar_SetFrameBits(chr, 0x80000);
            break;
        case 0x10:
        case 0x52:
        case 0x58:
        case 0x60:
        case 0x65:
        case 0x6F:
        case 0x72:
        case 0x74:
        case 0x7B:
        case 0x7D:
        case 0x90:
        case 0x92:
            BtlEvent_Raise(chr->side, 0x4B);
            break;
        case 0x75:
        case 0x76:
        case 0x77:
        case 0x78:
            BtlChar_SetFrameBits(chr, 0x2000000);
            break;
        }
        switch (tech) {
        case 0x1D:
        case 0x3E:
        case 0x67:
            BtlEvent_Raise(chr->side, 0x37);
            break;
        case 0x1E:
        case 0x3F:
        case 0x68:
            BtlEvent_Raise(chr->side, 0x38);
            break;
        case 0x1F:
        case 0x40:
        case 0x69:
            BtlEvent_Raise(chr->side, 0x39);
            break;
        case 0x20:
        case 0x41:
        case 0x6A:
            BtlEvent_Raise(chr->side, 0x3A);
            break;
        case 0x21:
        case 0x42:
        case 0x6B:
            BtlEvent_Raise(chr->side, 0x3B);
            break;
        }
    }
    if (BtlChar_TestFlag(chr, 0x70)) {
        BtlEvent_Raise(chr->side, 0x43);
    }
    if (BtlChar_IsFlagRaised(chr, 0xBE)) {
        BtlEvent_Raise(chr->side, 0x23);
    }
    if (BtlChar_TestFlag(chr, 0xBF)) {
        BtlEvent_Raise(chr->side, 0x47);
    }
    if (BtlChar_TestFlag(chr, 0xC1)) {
        BtlEvent_Raise(chr->side, 0x46);
        BtlChar_SetFrameBits(chr, 0x800000);
    }
    if (BtlChar_TestFlag(chr, 0x6C)) {
        BtlEvent_Raise(chr->side, 0x57);
    }
    if (BtlChar_TestFlag(chr, 3)) {
        BattleResult * __ptr32 __uptr res = BattleResult_GetPtr();
        s32 opp = BtlOpp_GetPlayer(chr);

        if (res->unk1C[opp] < chr->unkD40) {
            res->unk1C[opp] = chr->unkD40;
        }
        if (res->unk24[opp] < chr->unkD44) {
            res->unk24[opp] = chr->unkD44;
        }
        res->health[chr->side] = BtlMember_GetTeamHealthRatio(chr) * 0xc80000p-17f;
        if (BtlMember_GetActiveGauge(chr)->health == 1) {
            if (BtlMember_CountAlive(BtlChar_Get(BtlOpp_GetPlayer(chr))) <= 0) {
                BtlEvent_Raise(chr->side, 0x54);
            }
        }
    }
    if (BtlInput_IsPressed(chr, 0x2000) && BtlCtrl_CanAct(chr->side)) {
        BtlEvent_Raise(chr->side, 0x50);
    }
    if (BtlChar_TestFlag(chr, 7)) {
        BtlEvent_Raise(chr->side, 0x49);
    }
    if (BtlChar_IsFlagRaised(chr, 0x84)) {
        BtlChar_SetFrameBits(chr, 0x4000000);
    }
    if (BtlChar_IsFlagRaised(chr, 0xA4)) {
        BtlChar_SetFrameBits(chr, 0x1000000);
    }
}


void BtlChars_CheckRoundReset(void) {
    s32 i;
    s32 any = 0;

    for (i = 0; i < BtlChar_GetCount(); i++) {
        if (({ __auto_type __r2l65 = (BtlChar_Get(i)); BtlChar_TestFlag(__r2l65, 0xF9); })) {
            any = 1;
            break;
        }
    }
    if (any) {
        for (i = 0; i < BtlChar_GetCount(); i++) {
            BtlChar_ResetRound(BtlChar_Get(i));
        }
        BtlScene_Reset(4);
    }
}


void BtlChar_ApplyBonusRequests(BtlMgrChr *chr) {
    s32 i;

    for (i = 0; i < 5; i++) {
        if (BtlChar_TestFlag(chr, i + 0x103)) {
            BtlChar_CopyMemberBonus(chr, i);
            BtlChar_ClearFlag(chr, i + 0x103);
        }
    }
}


void BtlChar_ApplyAbilityRequests(BtlMgrChr *chr) {
    s32 i;

    for (i = 0; i < 5; i++) {
        if (BtlChar_TestFlag(chr, i + 0x108)) {
            BtlChar_CopyMemberAbility(chr, i);
            BtlChar_ClearFlag(chr, i + 0x108);
        }
    }
}


void BtlChar_SampleInput(BtlMgrChr *chr) {
    if (!BtlChar_IsFrozen(chr)) {
        BtlChar_SetStage(chr, 2);
        BtlInput_Sample(chr);
    }
}


void BtlChar_BeginFrame(BtlMgrChr *chr) {
    if (BtlChar_IsFrozen(chr)) {
        BtlInput_Stub(chr);
        return;
    }
    BtlChar_SetStage(chr, 3);
    chr->prevPose = chr->pose;
    BtlChar_ObjToPose(chr);
    BtlChar_GetPos(chr)->unkA0 = 0;
    BtlChar_GetPos(chr)->unkA4 = 0;
    BtlChar_ClearSnapshots(chr);
    chr->prevAction = chr->action;
    chr->prev964 = chr->unk964;
    chr->prev974 = chr->unk974;
    BtlAnim_SetObjRate(chr, 0x800000p-23f);
    BtlAnim_SetRate(chr, 0x800000p-23f);
    chr->unkD4C = 0;
    chr->unkD50 = 0;
    BtlChar_SetLookEnabled(chr, 0);
    BtlChar_TickVoiceTimers(chr);
    BtlColl_ClearActionBits(chr);
    chr->prev1262 = chr->unk1262;
    memset(&chr->unk1262, 0, sizeof(chr->unk1262));
    if (BtlChar_TestFlag(chr, 6)) {
        chr->unkD6C = BtlParam_GetUnk70(chr);
        chr->unkD74 = BtlParam_GetUnk72(chr);
    } else {
        chr->unkD6C = 1;
        chr->unkD74 = 1;
    }
    if (BtlMember_HasAbility(chr, 1)) {
        chr->unkD6C += 2;
    } else if (BtlMember_HasAbility(chr, 0)) {
        chr->unkD6C += 1;
    }
    if (BtlMember_HasAbility(chr, 3)) {
        chr->unkD74 += 2;
    } else if (BtlMember_HasAbility(chr, 2)) {
        chr->unkD74 += 1;
    }
    chr->frameBits = 0;
    chr->unk1590 = -1;
    chr->unk1594 = -1;
    BtlInput_Update(chr);
    BtlChar_ApplyBonusRequests(chr);
    BtlChar_ApplyAbilityRequests(chr);
}


void BtlChar_UpdateSeqFlags(BtlMgrChr *chr) {
    if (BtlChar_IsFrozen(chr)) {
        return;
    }
    BtlChar_ClearFlag(chr, 1);
    BtlChar_ClearFlag(chr, 2);
    BtlChar_ClearFlag(chr, 3);
    BtlChar_ClearFlag(chr, 4);
    switch (BtlSeq_GetState()) {
    case 0:
    case 1:
        BtlChar_SetHeldFlag(chr, 1);
        break;
    case 2:
        BtlChar_SetHeldFlag(chr, 2);
        break;
    case 3:
        BtlChar_SetHeldFlag(chr, 3);
        break;
    case 4:
    case 5:
    case 6:
        BtlChar_SetHeldFlag(chr, 4);
        break;
    }
    BtlChar_UpdateLockOn(chr);
    if (BtlChars_IsTimeStopped()) {
        BtlChar_SetHeldFlag(chr, 0x135);
    } else {
        BtlChar_ClearFlag(chr, 0x135);
    }
    if (BtlChar_IsFlagDropped(chr, 0x135)) {
        BtlChar_ResetObjWork(chr);
    }
    if (!BtlChar_TestFlag(chr, 0xAF)) {
        BtlChar_ClearFlag(chr, 0x80);
    }
}


void BtlChar_UpdateMotion(BtlMgrChr *chr) {
    BtlMgrObj * __ptr32 __uptr obj = BtlChar_GetObj(chr);

    if (BtlChar_IsFrozen(chr)) {
        return;
    }




    { u64 at[2];int held=Port_StoryHeld(chr->side);
      if(held)({ __auto_type __r2l66 = (sizeof(at)); __auto_type __r2l67 = (BtlChar_GetPos(chr)); __auto_type __r2l68 = (at); memcpy(__r2l68, __r2l67, __r2l66); });
      {extern float Port_StoryAnimRate(int);float r=Port_StoryAnimRate(chr->side);if(r>0){BtlAnim_SetObjRate(chr,r); }}
      BtlMove_UpdateAction(chr);
      if(held)({ __auto_type __r2l69 = (sizeof(at)); __auto_type __r2l70 = (at); __auto_type __r2l71 = (BtlChar_GetPos(chr)); memcpy(__r2l71, __r2l70, __r2l69); });
      {static int trace=-1,tick[16];extern char*getenv(const char*);extern void Port_Dbg3(const char*,int,int,int,int);extern float BtlAnim_GetProgress(BtlMgrChr*);
       if(trace<0)trace=getenv("BT3_STORY_SCENE_LOG")!=0;
       if(trace&&held&&chr->side>=0&&chr->side<16&&++tick[chr->side]%15==0)
         ({ __auto_type __r2l72 = ((int)(BtlAnim_GetProgress(chr)*1000)); __auto_type __r2l73 = (BtlAnim_GetId(chr)); __auto_type __r2l74 = (BtlAct_GetCurrent(chr)); __auto_type __r2l75 = (chr->side); __auto_type __r2l76 = ("story held animation"); Port_Dbg3(__r2l76, __r2l75, __r2l74, __r2l73, __r2l72); });}
    }



    if (BtlChar_TestFlag(chr, 0x2B)) {
        BtlObj_SaveNodePositions(obj, 1);
    } else {
        BtlObj_SaveNodePositions(obj, 0);
    }
    BtlChar_PlaceRestart(chr);
    BtlChar_PlaceCenter(chr);
    BtlChar_PlaceRelative(chr);
    BtlChar_PlaceOnPath(chr);
    BtlChar_PlaceCenterHigh(chr);
    BtlChar_PlaceSaved(chr);
    BtlChar_PlaceWarp(chr);

    {extern void Port_StoryRestoreEndingPlacement(int);Port_StoryRestoreEndingPlacement(chr->side);}

    BtlChar_PoseToObj(chr, 1);
    BtlObjAnim_SamplePose(obj);
    BtlObjAnim_UpdateEvents(obj);
    BtlChar_UpdateLean(chr);
    BtlFx_UpdateObjEvents(chr);
    BtlObjPose_CalcMatrices(obj);
    BtlChar_ObjToPose(chr);
    BtlChar_UpdateLookOffset(chr);
}


void BtlChar_UpdateStage6(BtlMgrChr *chr) {
    if (!BtlChar_IsFrozen(chr)) {
        BtlChar_SetStage(chr, 6);
        BtlOpp_MirrorFlags(chr);
        BtlPartner_Update(chr);
    }
}


void BtlChar_UpdateStage7(BtlMgrChr *chr) {
    BtlMgrObj * __ptr32 __uptr obj = BtlChar_GetObj(chr);

    if (!BtlChar_IsFrozen(chr)

        && !Port_StoryHeld(chr->side)

    ) {
        BtlChar_SetStage(chr, 7);
        BtlMove_PushOut(chr);
        BtlMove_ApplyOrbit(chr);
        BtlChar_PoseToObj(chr, 0);
        BtlObjPose_CalcMatrices(obj);
        BtlChar_ObjToPose(chr);
    }
}


void BtlChar_UpdateStage8(BtlMgrChr *chr) {
    BtlMgrObj * __ptr32 __uptr obj;
    s32 flag = 1;
    s32 started;

    obj = BtlChar_GetObj(chr);
    if (BtlChar_IsFrozen(chr)) {
        return;
    }

    if(Port_StoryHeld(chr->side)){
      extern void Port_StorySyncHeldBody(void*);
      BtlChar_SetStage(chr,8);
      BtlChar_PoseToObj(chr,0);BtlObjPose_CalcMatrices(obj);
      Port_StorySyncHeldBody(obj);
      return;
    }

    BtlChar_SetStage(chr, 8);
    BtlMove_ClampToStage(chr);
    BtlChar_PoseToObj(chr, 0);
    BtlObjPose_CalcMatrices(obj);
    if (BtlChar_TestFlag(chr, 0x55)) {
        BtlObjBody_Warp(obj, chr->unk1310);
        flag = 0;
    }
    started = 0;
    if (gBtlChars->flags & 1) {
        started = 1;
    }
    if (BtlChars_IsTimeStopped()) {
        started = 0;
    }
    ({ __auto_type __r2l77 = (BtlCharApi_IsChanging(chr->objId) ? 0 : started); __auto_type __r2l78 = (flag); __auto_type __r2l79 = (obj); StgCol_UpdateFighter(__r2l79, __r2l78, __r2l77); });
    StgGround_UpdateFighter(obj);
    BtlChar_ObjToPose(chr);
}




static struct {
    f32 pos[3];
    unsigned int frame;
    unsigned int until;
    unsigned int fxAt;
    unsigned int impactAt;
    int phase;
    int technique;
    int landing;
    int rising;
    int followingDown;
    int supportObject;
    f32 launchClearance;
    f32 rawY;
    int fxStage;
    int valid;
} sCase06Root[16];

extern int Port_Case06Support(const f32 *pos, f32 referenceY, f32 *floorY, int *object);
extern int Port_LocalCinematicsEnabled(void);

void Port_Case06BlendPhase(int object, unsigned int frame, int technique, int phase, int attacker) {
    if (Port_LocalCinematicsEnabled() && (u32)object < 16 && sCase06Root[object].valid &&
        frame - sCase06Root[object].frame <= 1 &&
        sCase06Root[object].until != frame + 18) {
        sCase06Root[object].until = frame + 18;
        sCase06Root[object].fxStage = 0;
        sCase06Root[object].technique = technique;
        sCase06Root[object].phase = phase;
        if (phase <= 1) {
            f32 floorY;
            const f32 * __ptr32 __uptr pos = sCase06Root[object].pos;
            sCase06Root[object].landing = 0;
            sCase06Root[object].rising = 0;
            sCase06Root[object].followingDown = 0;
            sCase06Root[object].supportObject = -1;
            sCase06Root[object].impactAt = 0;
            sCase06Root[object].launchClearance = (-0x800000p-23f);
            if (technique == 698 && attacker && Port_Case06Support(pos, pos[1], &floorY, 0))
                sCase06Root[object].launchClearance = floorY - pos[1];
        }
    }
}

void Port_Case06TurlesFloorImpact(unsigned int frame) {
    int object;
    for (object = 0; object < 16; object++) {
        if (sCase06Root[object].technique == 698 && sCase06Root[object].phase == 4 &&
            frame - sCase06Root[object].frame <= 1 && !sCase06Root[object].impactAt)
            sCase06Root[object].impactAt = frame;
    }
}

int Port_Case06TurlesBodyContact(int object) {
    extern BtlMgrChr *BtlChar_FindByObjId(s32);
    BtlMgrChr * __ptr32 __uptr chr;
    int action, stage;
    if ((u32)object >= 16 || sCase06Root[object].technique != 698 ||
        !Port_LocalCinematicsEnabled())
        return 0;
    stage = Battle_GetStage();
    if (stage != 1 && stage != 5 && stage != 10)
        return 0;
    chr = BtlChar_FindByObjId(object);
    if (!chr)
        return 0;
    action = BtlAct_GetCurrent(chr);
    return action >= 0x12D && action <= 0x12F;
}

static void case06_continue_turles_height(BtlMgrChr *chr, int object, int action, f32 *pos) {
    extern unsigned int gGsFrame;
    extern void Port_Dbg3(const char *, int, int, int, int);
    const int phase = sCase06Root[object].phase;
    const f32 previous = sCase06Root[object].pos[1];
    const f32 raw = pos[1];
    f32 floorY;
    int supportObject;
    if (!Port_Case06Support(pos, raw < previous ? raw : previous, &floorY, &supportObject)) {
        sCase06Root[object].landing = 0;
        return;
    }
    if (action >= 0x139 && action <= 0x13B && phase >= 2) {
        if (!sCase06Root[object].landing && phase == 2 && raw > previous + 0x800000p-22f) {
            sCase06Root[object].landing = 1;
            Port_Dbg3("case06 continuous descent frame object y100 floor100",
                      gGsFrame, object, (int)(raw * 0xc80000p-17f), (int)(floorY * 0xc80000p-17f));
        }
        if (sCase06Root[object].landing) {
            const f32 change = raw - sCase06Root[object].rawY;
            if (sCase06Root[object].impactAt && gGsFrame > sCase06Root[object].impactAt) {

                pos[1] = previous + (change < (-0x900000p-19f) ? (-0x900000p-19f) : change);
            } else if (raw < previous) {
                pos[1] = previous;
            }
            if (pos[1] > floorY)
                pos[1] = floorY;
        }
    }
    if (action >= 0x12D && action <= 0x12F && phase >= 2) {
        const f32 launchClearance = sCase06Root[object].launchClearance;
        f32 goalY = floorY;
        int followsFall = 0;
        if (!sCase06Root[object].followingDown && (launchClearance > 0x800000p-20f || phase == 4)) {
            BtlMgrChr * __ptr32 __uptr target = BtlChar_Get(BtlOpp_GetPlayer(chr));
            if (target && target != chr) {
                const f32 * __ptr32 __uptr targetPos = (const f32 * __ptr32 __uptr )BtlChar_GetPos(target);
                const f32 dx = targetPos[0] - pos[0];
                const f32 dz = targetPos[2] - pos[2];
                const int targetId = target->objId;
                f32 targetFloor;
                if ((u32)targetId < 16 && dx * dx + dz * dz <= 0xe10000p-10f &&
                    (phase == 4 || (sCase06Root[targetId].technique == 698 &&
                                    sCase06Root[targetId].landing)) &&
                    Port_Case06Support(targetPos, targetPos[1], &targetFloor, 0)) {
                    const f32 clearance = targetFloor - targetPos[1];
                    if (clearance >= (-0x800000p-22f) && clearance <= 0xc00000p-18f) {
                        sCase06Root[object].followingDown = 1;
                        Port_Dbg3("case06 follows target down frame actor y100 floor100",
                                  gGsFrame, object, (int)(previous * 0xc80000p-17f), (int)(floorY * 0xc80000p-17f));
                    } else if (clearance > 0xc00000p-18f && launchClearance > 0x800000p-20f && phase < 4) {

                        goalY = targetPos[1] - 0xc00000p-21f;
                        followsFall = 1;
                    }
                }
            }
        }
        if (sCase06Root[object].supportObject != supportObject) {
            sCase06Root[object].supportObject = supportObject;
            Port_Dbg3("case06 caster support frame object surfaceY100 prop",
                      gGsFrame, object, (int)(floorY * 0xc80000p-17f), supportObject);
        }
        if (sCase06Root[object].followingDown ||
            (phase == 4 && launchClearance >= 0x0p0f && launchClearance <= 0x800000p-20f)) {
            extern int Port_Case06BreakSupport(const f32 *, f32, f32, int);

            pos[1] = previous + 0xc00000p-21f;
            if (supportObject >= 0 && pos[1] >= floorY &&
                Port_Case06BreakSupport(pos, previous, pos[1], supportObject) &&
                !Port_Case06Support(pos, previous, &floorY, 0))
                floorY = previous;
            if (pos[1] > floorY)
                pos[1] = floorY;
            if (pos[1] == floorY && (previous < floorY - 0xccccccp-27f || previous > floorY + 0xccccccp-27f))
                Port_Dbg3("case06 attacker support frame object floor100 previous100",
                          gGsFrame, object, (int)(floorY * 0xc80000p-17f), (int)(previous * 0xc80000p-17f));
        } else if (followsFall) {
            pos[1] = previous;
            if (goalY > previous)
                pos[1] = goalY < previous + 0x800000p-20f ? goalY : previous + 0x800000p-20f;
            if (pos[1] > floorY)
                pos[1] = floorY;
        } else if (launchClearance > 0x800000p-20f) {

            const f32 limit = floorY - 0xe66666p-24f * launchClearance;
            if (pos[1] > limit) {
                if (previous > limit + 0xc00000p-21f)
                    pos[1] = previous - 0xc00000p-21f;
                else
                    pos[1] = limit;
            }
            if (pos[1] > previous + 0xc00000p-20f)
                pos[1] = previous + 0xc00000p-20f;
        }
    }
    sCase06Root[object].rawY = raw;
}

static void case06_show_fast_step(int object, unsigned int frame, int accelerated) {
    extern s32 Port_EftShotFx_StartCinematic(s32, u8);
    extern void Port_Dbg3(const char *, int, int, int, int);
    if (sCase06Root[object].technique != 698)
        return;
    if (accelerated && sCase06Root[object].fxStage == 0) {
        if (Port_EftShotFx_StartCinematic(object, 0)) {
            sCase06Root[object].fxStage = 1;
            sCase06Root[object].fxAt = frame;
            Port_Dbg3("case06 native vanish frame object kind accelerated", frame, object, 0, accelerated);
        }
    } else if (sCase06Root[object].fxStage == 1) {
        unsigned int age = frame - sCase06Root[object].fxAt;
        if (age >= 4 && (!accelerated || age >= 8) && Port_EftShotFx_StartCinematic(object, 1)) {
            sCase06Root[object].fxStage = 2;
            Port_Dbg3("case06 native vanish frame object kind accelerated", frame, object, 1, accelerated);
        }
    }
}

static void case06_update_phase_root(BtlMgrChr *chr) {
    extern unsigned int gGsFrame;
    extern f32 Port_sqrtf(f32);
    const int object = chr->objId;
    f32 * __ptr32 __uptr pos;
    int axis;
    if (!Port_LocalCinematicsEnabled() || (u32)object >= 16)
        return;
    pos = (f32 * __ptr32 __uptr )BtlChar_GetPos(chr);
    if (sCase06Root[object].valid && gGsFrame - sCase06Root[object].frame <= 1 &&
        sCase06Root[object].until >= gGsFrame) {
        f32 delta[3];
        f32 length2 = 0x0p0f;
        int action = BtlAct_GetCurrent(chr);
        if ((action >= 0x12D && action <= 0x12F) || (action >= 0x139 && action <= 0x13B)) {
            for (axis = 0; axis < 3; axis++) {
                delta[axis] = pos[axis] - sCase06Root[object].pos[axis];
                length2 += delta[axis] * delta[axis];
            }

            if (action >= 0x12D && action <= 0x12F)
                case06_show_fast_step(object, gGsFrame, length2 > 0xa20000p-15f);
            if (length2 > 0xa20000p-15f) {
                const f32 rate = 0x900000p-19f / Port_sqrtf(length2);
                for (axis = 0; axis < 3; axis++)
                    pos[axis] = sCase06Root[object].pos[axis] + delta[axis] * rate;
            }
        } else {
            sCase06Root[object].until = 0;
        }
    }
    if (sCase06Root[object].technique == 616 &&
        gGsFrame - sCase06Root[object].frame <= 1) {
        const int action = BtlAct_GetCurrent(chr);
        if (action >= 0x139 && action <= 0x13B) {
            const f32 previous = sCase06Root[object].pos[1];
            if (pos[1] < previous - 0x800000p-22f)
                sCase06Root[object].rising = 1;
            if (sCase06Root[object].rising && pos[1] > previous)
                pos[1] = previous;
        } else if (action >= 0x12D && action <= 0x12F) {
            f32 floorY;


            pos[1] = sCase06Root[object].pos[1];
            if (Port_Case06Support(pos, pos[1], &floorY, 0) && pos[1] > floorY)
                pos[1] = floorY;
        } else {
            sCase06Root[object].technique = 0;
        }
    }
    if (sCase06Root[object].technique == 698 &&
        gGsFrame - sCase06Root[object].frame <= 1 &&
        (Battle_GetStage() == 1 || Battle_GetStage() == 5 || Battle_GetStage() == 10)) {
        const int action = BtlAct_GetCurrent(chr);
        if ((action >= 0x12D && action <= 0x12F) || (action >= 0x139 && action <= 0x13B))
            case06_continue_turles_height(chr, object, action, pos);
        else
            sCase06Root[object].technique = 0;
    }
    for (axis = 0; axis < 3; axis++)
        sCase06Root[object].pos[axis] = pos[axis];
    sCase06Root[object].frame = gGsFrame;
    sCase06Root[object].valid = 1;
}


void BtlChar_UpdateStage9(BtlMgrChr *chr) {
    BtlMgrObj * __ptr32 __uptr obj = BtlChar_GetObj(chr);

    if (!BtlChar_IsFrozen(chr)) {
        BtlChar_SetStage(chr, 9);



        {extern int Port_StoryScenePlacementOwned(int);
         if(!Port_StoryScenePlacementOwned(chr->side))BtlColl_UpdateGround(chr);}



        {

          extern void Port_StoryRestoreEndingPlacement(int);Port_StoryRestoreEndingPlacement(chr->side);

        }

        case06_update_phase_root(chr);

        BtlChar_PoseToObj(chr, 0);
        BtlObjPose_CalcMatrices(obj);
    }
}


void BtlChar_UpdateCamera(BtlMgrChr *chr) {
    BtlMgrObj * __ptr32 __uptr obj = BtlChar_GetObj(chr);

    if (!BtlChar_IsFrozen(chr)) {
        ChrCam_StartCut(chr);
        ChrCam_UpdateDemo(chr);

        {

            extern s32 gPortCamOf;
            gPortCamOf = chr->side;
            ChrCam_UpdateInput(chr);
            gPortCamOf = -1;
        }



        ({ __auto_type __r2l80 = (BtlChar_GetPos(chr)->unk30); __auto_type __r2l81 = (obj); BtlObj_SetMoveVec(__r2l81, __r2l80); });
        BtlObj_UpdateChains(obj);
        BtlChar_UpdateHead(chr);
        BtlObjPose_CalcMatrices(obj);

        {extern void Port_StoryFxFrame(int);Port_StoryFxFrame(chr->side);}

        BtlFx_UpdateAll(chr);
        BtlObjHit_BuildVolumes(obj);
    }
}


void BtlChar_UpdateStage10(BtlMgrChr *chr) {
    if (!BtlChar_IsFrozen(chr)) {
        BtlChar_SetStage(chr, 10);
        BtlPartner_UpdateEvents(chr);
        BtlFx_UpdateAfterHits(chr);
    }
}


void BtlChar_PostScene(BtlMgrChr *chr) {
    BtlMgrChr * __ptr32 __uptr opp;

    if (BtlChar_IsFrozen(chr)) {
        return;
    }
    BtlChar_ObjToPose(chr);

    {
        extern s32 gPortCamOf;
        gPortCamOf = chr->side;
        ChrCam_Update(chr);
        gPortCamOf = -1;
    }



    BtlFx_UpdatePostScene(chr);
    if (BtlMember_GetActiveGauge(chr)->health < 10000) {
        BtlMember_GetActiveGauge(chr)->lowHealth = 1;
        if (!(BtlParam_GetUnk0(chr) & 0x80) && chr->unkE14 <= 0 && chr->unkE18 <= 0 && !BtlChar_TestFlag(chr, 6)) {
            BtlMember_GetActiveGauge(chr)->lowHealthIdle = 1;
        } else {
            BtlMember_GetActiveGauge(chr)->lowHealthIdle = 0;
        }
    } else {
        BtlMember_GetActiveGauge(chr)->lowHealthIdle = 0;
        BtlMember_GetActiveGauge(chr)->lowHealth = 0;
    }
    opp = BtlChar_Get(BtlOpp_GetPlayer(chr));
    if (BtlChar_TestFlag(chr, 0x97)) {
        if (!BtlChar_TestFlag(chr, 0x30)) {
            BtlChar_GetSnapDelta(chr, opp->unkF30, 1, 4);
        } else {
            Vec4_SetZero(opp->unkF30);
        }
    } else {
        Vec4_SetZero(opp->unkF30);
    }
}


void BtlChar_UpdateLate(BtlMgrChr *chr) {
    BtlMgrObj * __ptr32 __uptr obj = BtlChar_GetObj(chr);

    if (BtlChar_IsFrozen(chr)) {
        return;
    }
    BtlFx_UpdateLate(chr);
    BtlChar_StopVoiceOnFlag(chr);
    BtlCharSnd_PlayTechSounds(chr);
    BtlMove_UpdateAnimVoice(chr);
    BtlStat_ClearFrameMods(chr);
    if (BtlChar_TestMemberUnk70(chr)) {
        (*(s32 * __ptr32 __uptr )((obj)->unk1660 + 0x18028)) = 1;
        BtlStat_SetFrameMod(chr, 0, -10, 1);
        BtlStat_SetFrameMod(chr, 1, -10, 1);
        BtlStat_SetFrameMod(chr, 2, -10, 1);
        BtlStat_SetFrameMod(chr, 3, -10, 1);
    } else {
        (*(s32 * __ptr32 __uptr )((obj)->unk1660 + 0x18028)) = 0;
    }
}


void BtlChar_EndFrame(BtlMgrChr *chr) {
    BtlMgrPose * __ptr32 __uptr pose = BtlChar_GetPos(chr);

    if (BtlChar_IsFrozen(chr)) {
        return;
    }

    Port_FusionCombatTrace(chr,"tick");

    BtlChar_SetStage(chr, 11);
    if (!BtlChar_TestFlag(chr, 0x24)) {
        BtlChar_GetSnapDelta(chr, pose->unk30, 0, 1);
        BtlChar_GetMoveSince(chr, pose->unk40, 0);
    } else {
        Vec4_SetZero(pose->unk30);
        Vec4_SetZero(pose->unk40);
    }
    BtlChar_RaiseEvents(chr);
    BtlChar_UpdateVibration(chr);
    BtlChar_SetStage(chr, 12);
}


void BtlChar_AllocAll(s32 count) {
    gBtlChars = Heap_Alloc(sizeof(BtlCharMgr), 0x20, 0, 2);
    memset(gBtlChars, 0, sizeof(BtlCharMgr));
    gBtlChars->chars = Heap_Alloc(count * 0x1600, 0x20, 0, 2);
    memset(gBtlChars->chars, 0, count * 0x1600);
    gBtlChars->unk8 = Heap_Alloc(count * 0x34, 0x20, 0, 2);
    memset(gBtlChars->unk8, 0, count * 0x34);
    gBtlChars->unkC = Heap_Alloc(count * 0x34, 0x20, 0, 2);
    memset(gBtlChars->unkC, 0, count * 0x34);
    gBtlChars->count = count;
    gBtlChars->tbl[0] = ((u32 * __ptr32 __uptr )(gCommonRes->data[0]) + ((u32 * __ptr32 __uptr )(gCommonRes->data[0]))[3] / 4);
    gBtlChars->tbl[1] = ((u32 * __ptr32 __uptr )(gCommonRes->data[0]) + ((u32 * __ptr32 __uptr )(gCommonRes->data[0]))[5] / 4);
    gBtlChars->tbl[2] = ((u32 * __ptr32 __uptr )(gCommonRes->data[0]) + ((u32 * __ptr32 __uptr )(gCommonRes->data[0]))[6] / 4);
    gBtlChars->tbl[3] = ((u32 * __ptr32 __uptr )(gCommonRes->data[0]) + ((u32 * __ptr32 __uptr )(gCommonRes->data[0]))[7] / 4);
    gBtlChars->tbl[4] = ((u32 * __ptr32 __uptr )(gCommonRes->data[0]) + ((u32 * __ptr32 __uptr )(gCommonRes->data[0]))[8] / 4);
    gBtlChars->tbl[5] = ((u32 * __ptr32 __uptr )(gCommonRes->data[0]) + ((u32 * __ptr32 __uptr )(gCommonRes->data[0]))[9] / 4);

    {
        extern void Port_InitMemberStats(void **,void *,int);
        extern int *Port_Beta8MultiverseGaugeRows(int *,int);
        extern int Port_IsBeta25(void);
        void *nativeRows=gBtlChars->tbl[4];
        void *rows=0;
        long long bytes=(long long)(unsigned long long)gBtlChars->tbl[5]-(long long)(unsigned long long)nativeRows;
        if(nativeRows && bytes>=16 && bytes<=320*16 && bytes%16==0){
            int count=(int)(bytes/16);
            Port_InitMemberStats(&rows,nativeRows,count);
            if(rows && !Port_IsBeta25()) rows=Port_Beta8MultiverseGaugeRows((int*)rows,1024);
            if(rows) gBtlChars->tbl[4]=rows;
        }
    }

    BtlChar_ResetAll();
    BtlCharSnd_Init();
}


void BtlChar_FreeAll(void) {

    {extern void Port_StorySbcReleaseRetained(void);Port_StorySbcReleaseRetained();}

    Heap_Free(gBtlChars->unkC);
    Heap_Free(gBtlChars->unk8);
    Heap_Free(gBtlChars->chars);
    Heap_Free(gBtlChars);
    gBtlChars = 0;
}


void BtlChar_ResetAll(void) {

    {extern void Port_StorySbcReleaseRetained(void);Port_StorySbcReleaseRetained();}


    { extern void Port_FusionClockReset(void),Port_ExtraRoundReset(void);Port_FusionClockReset();Port_ExtraRoundReset();{extern void Port_TakeoverReset(void);Port_TakeoverReset();{extern void Port_TrainingHealthReset(void);Port_TrainingHealthReset();}}{extern void Port_AssistReset(void);Port_AssistReset();}{extern void Port_ReviveReset(void);Port_ReviveReset();{extern void Port_CpuTacticsReset(void);Port_CpuTacticsReset();}} }

    s32 i;
    BtlMgrChr * __ptr32 __uptr chr;
    s32 pad;

    for (i = 0; i < BtlChar_GetCount(); i++) {
        BtlPartner_Release(BtlChar_Get(i));
    }

    {extern void Port_ScenarioRoundReset(void),Port_StoryCombatReset(void);Port_ScenarioRoundReset();Port_StoryCombatReset();}

    gBtlChars->frame = 0;
    gBtlChars->unk18 = 0;
    gBtlChars->flags = 0;
    gBtlChars->unk1C = 0;
    memset(gBtlChars->unkA0, 0, 0x90);
    memset(gBtlChars->unk138, 0, 0x140);
    memset(gBtlChars->unk40, 0, 0x60);
    gBtlChars->unk130 = 0;
    ({ __auto_type __r2l82 = (BtlChar_GetCount() * 0x1600); __auto_type __r2l83 = (gBtlChars->chars); memset(__r2l83, 0, __r2l82); });
    BtlChange_Reset();
    BtlReplay_ResetViewer();
    for (i = 0; i < BtlChar_GetCount(); i++) {
        chr = BtlChar_Get(i);
        chr->side = i;
        pad = BattleSide_GetPad(i);
        chr->index = i;
        chr->pad = pad;

        if (i >= 2) {



            extern int Port_FightPad(int k);
            chr->index = 1;
            if (Port_FightPad(i - 2) >= 0) {
                chr->pad = Port_FightPad(i - 2);
            }
        }

        BtlChar_BindObject(chr);
        BtlChar_Reset(chr);

        {extern int Port_ScenarioWeak(int);extern void Port_ScenarioObserve(int,int);BtlMgrGauge* __ptr32 __uptr g=BtlMember_GetActiveGauge(chr);
         if(Port_ScenarioWeak(i))g->health=g->healthMax<25000?g->healthMax:25000;



         {extern int Port_StoryTune(int,int*,int*,int*);int hp,atk,def,j;
          if(Port_StoryTune(i,&hp,&atk,&def)){static const int slot[]={1,5,6};BtlMgrMember* __ptr32 __uptr mm=BtlMember_GetActive(chr);long long v=(long long)g->healthMax*hp/100;
           v=(v+500)/1000*1000;if(v<10000)v=10000;if(v>2000000000)v=2000000000;g->healthMax=(int)v;g->health=(int)v;
           for(j=0;j<3;j++){int b=mm->bonus[slot[j]]+atk;{extern int Port_StoryChapter(void);if(Port_StoryChapter()>=0)b=atk;}mm->bonus[slot[j]]=b<-20?-20:b>40?40:b;}
           {int b=mm->bonus[2]+def;{extern int Port_StoryChapter(void);if(Port_StoryChapter()>=0)b=def;}mm->bonus[2]=b<-20?-20:b>40?40:b;}
           ({ __auto_type __r2l84 = (def); __auto_type __r2l85 = (atk); __auto_type __r2l86 = (g->healthMax); __auto_type __r2l87 = (i); __auto_type __r2l88 = ("bt3: story tune actor %d health %d attack %+d defence %+d\n"); __auto_type __r2l89 = ((__acrt_iob_func(2))); fprintf(__r2l89, __r2l88, __r2l87, __r2l86, __r2l85, __r2l84); });}}
         {extern int Port_ScenarioBossBuff(int);if(Port_ScenarioBossBuff(i)){static const int slots[]={1,2,5,6};BtlMgrMember* __ptr32 __uptr m=BtlMember_GetActive(chr);int j;for(j=0;j<4;j++){int value=m->bonus[slots[j]]+10;m->bonus[slots[j]]=value>40?40:value;}({ __auto_type __r2l90 = (g->healthMax); __auto_type __r2l91 = (g->health); __auto_type __r2l92 = ("bt3: Scenario Cell boss HP%d/%d, attack/defence/techniques +10 native levels\n"); __auto_type __r2l93 = ((__acrt_iob_func(2))); fprintf(__r2l93, __r2l92, __r2l91, __r2l90); });}}
         ({ __auto_type __r2l94 = (BtlMember_GetActive(chr)->chara); __auto_type __r2l95 = (i); Port_ScenarioObserve(__r2l95, __r2l94); });}

    }
}


void BtlChars_OnModelLoaded(s32 side) {
    BtlMgrChr * __ptr32 __uptr chr = BtlChar_Get(side);

    if (chr != 0) {
        BtlChar_OnModelLoaded(chr);



        {extern s32 Port_StoryRetired(s32),Port_StorySceneParked(s32);extern void BtlChange_SetDone(s32);
         if(Port_StoryRetired(side)||Port_StorySceneParked(side))BtlChange_SetDone(side);}

    }
}


void BtlChars_OnStageLoaded(void) {
    s32 i;

    for (i = 0; i < BtlChar_GetCount(); i++) {
        BtlChar_OnStageLoaded(BtlChar_Get(i));
    }
}


void BtlChars_SampleInput(void) {
    s32 i;

    if (Battle_GetWork()->flags & 0x100) {
        return;
    }
    if (Battle_GetWork()->flags & 0x2000) {
        return;
    }
    for (i = 0; i < BtlChar_GetCount(); i++) {
        BtlChar_SampleInput(BtlChar_Get(i));
    }
}


s32 BtlChars_CheckStart(void) {
    s32 ret = 0;

    if (BtlSeq_GetState() == 2 || BtlSeq_GetState() == 3) {
        if (!(gBtlChars->flags & 1)) {
            if (Battle_GetMode() != 1) {



                extern int Port_StoryActive(void);extern unsigned Port_StoryEvents(void);
                if(!(Port_StoryActive()&&Port_StoryEvents()!=0))

                {BtlChar_ResetAll();ret=1;}
            }
        }
        gBtlChars->flags |= 1;
    }
    return ret;
}


void BtlChars_UpdateInput(void) {
    s32 i;

    if (Battle_GetWork()->flags & 0x100) {
        return;
    }
    if (Battle_GetWork()->flags & 0x2000) {
        BtlChars_ClearObjFlag2();
        return;
    }
    if ((gBtlChars->flags & 1) && !BtlChars_IsTimeStopped()) {
        gBtlChars->frame++;
        gBtlChars->frame &= 0x3FFFFFFF;
        gBtlChars->unk1C = BtlUtil_Max(gBtlChars->unk1C - 1, 0);
    }
    BtlChars_CheckRoundReset();
    BtlChars_UpdateFreeze();
 {extern void TimeStep(int);TimeStep(BtlChars_IsTimeStopped());}
    BtlCharSnd_ClearRequests();
    for (i = 0; i < BtlChar_GetCount(); i++) {
        BtlChar_BeginFrame(BtlChar_Get(i));
    }
    BtlChars_Snapshot(0);
    BtlChars_UpdateSightFlag();
    for (i = 0; i < BtlChar_GetCount(); i++) {
        BtlChar_UpdateSeqFlags(BtlChar_Get(i));
    }
}



extern void Port_UpdateTarget(void);

s32 Port_FighterObjId(s32 i) {
    return i >= 0 && i < BtlChar_GetCount() ? BtlChar_Get(i)->objId : -1;
}


void BtlChars_UpdateMain(void) {
    s32 i;


    Port_UpdateTarget();
    {

        extern void Port_Dbg3(const char *what, int a, int b, int c, int d);
        extern s32 BtlAct_GetCurrent(BtlMgrChr *chr);
        extern s32 BtlAnim_GetId(BtlMgrChr *chr);
        extern s32 BtlAct_GetPrev(BtlMgrChr *chr);
        extern s32 gPortTarget[];
        static s32 n;
        static s32 lost;
        for (i = 0; i < BtlChar_GetCount(); i++) {
            BtlMgrChr * __ptr32 __uptr c = BtlChar_Get(i);
            f32 * __ptr32 __uptr at = (f32 * __ptr32 __uptr )BtlChar_GetPos(c);
            if (!(lost & (1 << i)) && !(at[0] > (-0xf42400p-4f) && at[0] < 0xf42400p-4f && at[1] > (-0xf42400p-4f) && at[1] < 0xf42400p-4f && at[2] > (-0xf42400p-4f) && at[2] < 0xf42400p-4f)) {
                lost |= 1 << i;
                ({ __auto_type __r2l96 = (BtlAct_GetCurrent(BtlChar_Get(gPortTarget[i]))); __auto_type __r2l97 = (gPortTarget[i]); __auto_type __r2l98 = (BtlAct_GetCurrent(c)); __auto_type __r2l99 = (i); __auto_type __r2l100 = ("a fighter's place is not on the map: fighter / action / its target / that one's action"); Port_Dbg3(__r2l100, __r2l99, __r2l98, __r2l97, __r2l96); });
                ({ __auto_type __r2l101 = (BtlAct_GetPrev(c)); __auto_type __r2l102 = (BtlAnim_GetId(c)); __auto_type __r2l103 = (n); __auto_type __r2l104 = ("... frame / its animation / previous action / -"); Port_Dbg3(__r2l104, __r2l103, __r2l102, __r2l101, 0); });
            }
        }
        if (++n % 150 == 0) {
            for (i = 0; i < BtlChar_GetCount(); i++) {
                BtlMgrChr * __ptr32 __uptr c = BtlChar_Get(i);
                ({ __auto_type __r2l105 = (BtlChar_IsFrozen(c)); __auto_type __r2l106 = (BtlAnim_GetId(c)); __auto_type __r2l107 = (BtlAct_GetCurrent(c)); __auto_type __r2l108 = (i); __auto_type __r2l109 = ("fighter / action / animation / frozen"); Port_Dbg3(__r2l109, __r2l108, __r2l107, __r2l106, __r2l105); });
                {static int probe=-1;extern char*getenv(const char*);if(probe<0)probe=getenv("BT3_STORY_WAVE_PROBE")!=0;
                 if(probe){int f,mask=0;BtlMgrMember* __ptr32 __uptr m=BtlMember_GetActive(c);
                  const int bits[]={3,0x42,0x43,0x44,0x45,0x46,0x128,0xFA,0xFB};
                  for(f=0;f<9;f++)if(BtlChar_TestFlag(c,bits[f]))mask|=1<<f;
                  Port_Dbg3("story wave flags/hp/target",i,mask,m?m->gauge.health:-1,gPortTarget[i]);}}

            }
            ({ __auto_type __r2l110 = (BtlChars_IsTimeStopped()); __auto_type __r2l111 = (gPortTarget[2]); __auto_type __r2l112 = (gPortTarget[1]); __auto_type __r2l113 = (gPortTarget[0]); __auto_type __r2l114 = ("targets of 0, 1, 2 / time stopped"); Port_Dbg3(__r2l114, __r2l113, __r2l112, __r2l111, __r2l110); });
            ({ __auto_type __r2l115 = (BtlSeq_GetState()); __auto_type __r2l116 = ((s32)Battle_GetWork()->flags); __auto_type __r2l117 = (BtlChar_GetCount()); __auto_type __r2l118 = ("fighters / the battle's flags / the sequence's state / -"); Port_Dbg3(__r2l118, __r2l117, __r2l116, __r2l115, 0); });
            {
                extern int Port_HeapFree(int *largest);
                s32 largest = 0;
                s32 all = Port_HeapFree(&largest);
                ({ __auto_type __r2l119 = (largest); __auto_type __r2l120 = (all); __auto_type __r2l121 = (BtlChar_GetCount()); __auto_type __r2l122 = ("the heap: fighters / free in all, bytes / the largest free block"); Port_Dbg3(__r2l122, __r2l121, __r2l120, __r2l119, 0); });
            }
        }
    }
    {



        extern int Port_ThirdDamagedDue(int frame);
        extern s32 BtlChar_FrameMod(s32 n);
        if (BtlChar_GetCount() > 2 && Port_ThirdDamagedDue(BtlChar_FrameMod(0x7FFFFFFF))) {
            ({ __auto_type __r2l123 = (BtlChar_Get(2)); BtlChar_SetHeldFlag(__r2l123, 0xAB); });
        }
    }

    if (Battle_GetWork()->flags & 0x100) {
        return;
    }
    if (Battle_GetWork()->flags & 0x2000) {
        return;
    }
    for (i = 0; i < BtlChar_GetCount(); i++) {
        {extern int DFHold(int);extern int DFHist(int);if(DFHist(i)){BtlMgrChr *c=BtlChar_Get(i);if(DFHist(i)==2)BtlChar_UpdateMotion(c);BtlChar_PoseToObj(c,1);BtlObjAnim_SamplePose(BtlChar_GetObj(c));BtlObjPose_CalcMatrices(BtlChar_GetObj(c));}else if(!DFHold(i))BtlChar_UpdateMotion(BtlChar_Get(i));}
    }
    for (i = 0; i < BtlChar_GetCount(); i++) {
        BtlChar_UpdateStage6(BtlChar_Get(i));
    }
    BtlChars_UpdateHold();
    BtlChars_Snapshot(1);
    for (i = 0; i < BtlChar_GetCount(); i++) {
        BtlChar_UpdateStage7(BtlChar_Get(i));
    }
    BtlChars_Snapshot(2);
    for (i = 0; i < BtlChar_GetCount(); i++) {
        BtlChar_UpdateStage8(BtlChar_Get(i));
    }
    BtlChars_Snapshot(3);
    for (i = 0; i < BtlChar_GetCount(); i++) {
        BtlChar_UpdateStage9(BtlChar_Get(i));
    }
    BtlChars_Snapshot(4);
    for (i = 0; i < BtlChar_GetCount(); i++) {
        BtlChar_UpdateCamera(BtlChar_Get(i));
    }

    {extern void Port_StoryFinalizePairs(void);Port_StoryFinalizePairs();}

    BtlReplay_UpdateViewer();
    BtlFx_UpdateRoster();
    BtlMembers_UpdateQueuedDamage();
    {extern int TimeContact(void);if(!TimeContact())BtlChars_UpdateCollision();}
    for (i = 0; i < BtlChar_GetCount(); i++) {
        BtlChar_UpdateStage10(BtlChar_Get(i));
    }
    BtlClash_Update();

    {


        extern void Port_ExtraConsumedUpdate(void);
        Port_ExtraConsumedUpdate();
        { extern void Port_FusionClockTick(void),Port_FusionControlsTick(void);Port_FusionClockTick();Port_FusionControlsTick();{extern void Port_FusionConsentTick(void);Port_FusionConsentTick();}{extern void Port_ReviveTick(void);Port_ReviveTick();{extern void Port_CpuTacticsTick(void);Port_CpuTacticsTick();{extern void Port_AssistTick(void);Port_AssistTick();{extern void Port_TrainingHealthTick(void);Port_TrainingHealthTick();{extern void Port_FormExhaustionTick(void);Port_FormExhaustionTick();}}}}} }
    }

}


void BtlChars_PostScene(void) {
    s32 i;

    if (Battle_GetWork()->flags & 0x100) {
        return;
    }
    if (Battle_GetWork()->flags & 0x2000) {
        return;
    }
    for (i = 0; i < BtlChar_GetCount(); i++) {
        BtlChar_PostScene(BtlChar_Get(i));
    }
}


void BtlChars_EndFrame(void) {
    s32 i;

    if (Battle_GetWork()->flags & 0x2000) {
        return;
    }
    BtlChange_Update();
    if(dfBasePending>=0){
       extern int BtlChange_IsLoadedFor(int);extern void BtlChange_SetReady(int);
       if(BtlChange_IsLoadedFor(dfBasePending))BtlChange_SetReady(dfBasePending);
    }
    if (Battle_GetWork()->flags & 0x100) {
        return;
    }
    for (i = 0; i < BtlChar_GetCount(); i++) {
        BtlChar_UpdateLate(BtlChar_Get(i));
    }
    BtlChars_UpdateObjFlag2();
    BtlCharSnd_PlayRequests();
    for (i = 0; i < BtlChar_GetCount(); i++) {
        BtlChar_EndFrame(BtlChar_Get(i));
    }
    {extern void DFLate(void);DFLate();} BtlChars_Snapshot(5);
}


s32 Port_AssistCommitPosition(s32 who,const f32*position,f32 yaw){
 BtlMgrChr* __ptr32 __uptr c;BtlMgrObj* __ptr32 __uptr obj;f32* __ptr32 __uptr p;s32 j;if(who<0||who>=BtlChar_GetCount())return 0;
 c=BtlChar_Get(who);if(!c||BtlChar_IsFrozen(c))return 0;obj=BtlChar_GetObj(c);if(!obj)return 0;
 for(j=0;j<3;j++)if(!(position[j]>=-1000000&&position[j]<=1000000))return 0;if(!(yaw>=-1000000&&yaw<=1000000))return 0;
 p=(f32* __ptr32 __uptr )BtlChar_GetPos(c);for(j=0;j<3;j++)p[j]=position[j];p[3]=1;p[5]=yaw;p[0x98/4]=p[0x9c/4]=0;
 BtlMove_ClampToStage(c);BtlChar_PoseToObj(c,0);BtlObjPose_CalcMatrices(obj);return 1;
}





void Port_DefusionBurst(int who){
 extern int BtlObjFlash_Start(BtlMgrObj*,int),ScrWarp_Spawn(int,void*,float,float,float,float,float);
 extern void BtlCharApi_GetNodePos(int,int,void*);BtlMgrChr* __ptr32 __uptr c;BtlMgrObj* __ptr32 __uptr obj;float point[4];int j;
 if(who<0||who>=BtlChar_GetCount())return;c=BtlChar_Get(who);obj=BtlChar_GetObj(c);if(!obj)return;
 BtlObjFlash_Start(obj,1);BtlCharApi_GetNodePos(c->objId,3,point);
 for(j=0;j<3;j++)if(!(point[j]>=-1000000&&point[j]<=1000000))return;
 ScrWarp_Spawn(c->objId,point,0x8cccccp-24f,0xc00000p-21f,0x800000p-18f,0x800000p-20f,0x999999p-26f);
}




int Port_AssistQteSample(int objectId,int*anim,float*ratio){
 extern int Port_AssistQteLeader(int),BtlAnim_GetId(BtlMgrChr*);
 extern float BtlAnim_GetProgress(BtlMgrChr*);
 int leader=Port_AssistQteLeader(objectId),a;float p;BtlMgrChr* __ptr32 __uptr c;
 if(leader<0)return 0;c=BtlChar_Get(leader);a=BtlAnim_GetId(c);
 if(a!=0xF6&&a!=0x4C&&a!=0x3B&&a!=0x4F&&a!=0x40)return 0;
 p=BtlAnim_GetProgress(c);if(!(p>=0&&p<=1000000))return 0;
 *anim=a;*ratio=p>1?1:p;return 1;
}


int Port_ScenarioActorForm(int who){BtlMgrChr* __ptr32 __uptr c=who>=0&&who<BtlChar_GetCount()?BtlChar_Get(who):0;return c?BtlMember_GetActive(c)->chara:-1;}

void DFActScene(int i,int m){void *c=BtlChar_Get(i);if(BtlAnim_GetId(c)!=m)BtlAnim_Play(c,m,0.f);} void DFNeutral(int a){BtlAnim_Play(BtlChar_Get(a),0,0.f);} void DFStand(int a){BtlAnim_Play(BtlChar_Get(a),0x183,0.f);} void DFWin(int a){BtlAnim_Play(BtlChar_Get(a),0x182,0.f);} void DFNext(int a,int tick){extern float BtlAnim_GetFrame(void*),BtlAnim_GetLength(void*);void *c=BtlChar_Get(a);int m=BtlAnim_GetId(c);if(!(tick%5))Port_Dbg3("DF motion tick id frame length",tick,m,(int)BtlAnim_GetFrame(c),(int)BtlAnim_GetLength(c));if(m==0x182&&BtlAnim_GetFrame(c)>=BtlAnim_GetLength(c)-1.f)DFStand(a);} int DFAnim(int a){return BtlAnim_GetId(BtlChar_Get(a));} int DFModelHidden(int a){return BtlChar_TestFlag(BtlChar_Get(a),0x30);} int DFTpHidden(int a){extern float BtlAnim_GetFrame(void*),BtlAnim_GetLength(void*);void *c=BtlChar_Get(a);return BtlChar_TestFlag(c,0x30)||(BtlAnim_GetId(c)==0x182&&BtlAnim_GetLength(c)>1.f&&BtlAnim_GetFrame(c)>=BtlAnim_GetLength(c)-3.f);}

void DFBase37(int i){
 extern void BtlChange_RequestChara(int,int,int,int,int,int,int);
 BtlMgrMember *m=BtlMember_GetActive(BtlChar_Get(i));
 if(!m)return;
 dfBasePending=i;dfBaseReady=-1;
 Port_Dbg3("DF38 original actor form suit worn",i,m->chara,m->costume,m->gauge.unk20);
 BtlChange_RequestChara(i,14,m->costume,m->gauge.unk20,14,14,14);
 Port_Dbg3("DF37 request base",i,0,0,0);
}
void DFStoryFall(int i,int tick){
 extern void BtlChange_RequestChara(int,int,int,int,int,int,int),DFClearPose(void);
 extern int BtlAnim_Advance(BtlMgrChr*,int);extern float BtlAnim_GetFrame(void*),BtlAnim_GetLength(void*),BtlCharApi_GetGroundY(int);
 BtlMgrChr *c=BtlChar_Get(i);if(!c)return;
 static int phase,prior;
 if(tick==1){
  DFClearPose();dfBaseReady=-1;dfBasePending=-1;phase=0;prior=-1;
 }
 if(tick==34&&prior!=34){
  dfBasePending=i;
  DFBase37(i);
  Port_Dbg3("DF base requested",i,tick,c->objId,0);
 }
 if(tick<=1||tick==prior)return;prior=tick;
 if(tick%15==0)Port_Dbg3("DF fall tick ready motion frame",tick,dfBaseReady,BtlAnim_GetId(c),(int)BtlAnim_GetFrame(c));
 if(tick<15)return;
 f32 *pos=(f32*)BtlChar_GetPos(c);pos[1]=BtlCharApi_GetGroundY(c->objId);
 int m=388;
 int stage=m+(dfBaseReady==i?1000:0);if(stage!=phase||BtlAnim_GetId(c)!=m){phase=stage;BtlAnim_Play(c,m,0.f);}
 else if(BtlAnim_GetFrame(c)<BtlAnim_GetLength(c)-1)BtlAnim_Advance(c,0);
 extern void DFSetFallFrame(void*,int);DFSetFallFrame(BtlChar_GetObj(c),2*(tick-20));
 BtlObjAnim_SamplePose(BtlChar_GetObj(c));BtlChar_PoseToObj(c,0);BtlObjPose_CalcMatrices(BtlChar_GetObj(c));
}
