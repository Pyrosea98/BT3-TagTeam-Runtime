# 1 "/src/port/build/gen/src/src/battle/btl_scene.c"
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
# 1 "/src/port/build/gen/src/src/battle/btl_scene.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/port/build/gen/src/src/battle/btl_scene.c" 2
# 1 "include/battle/eft_owner.h" 1
# 3 "/src/port/build/gen/src/src/battle/btl_scene.c" 2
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
# 4 "/src/port/build/gen/src/src/battle/btl_scene.c" 2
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
# 5 "/src/port/build/gen/src/src/battle/btl_scene.c" 2
# 1 "include/battle/btl_pool.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/btl_pool.h" 2
# 24 "include/battle/btl_pool.h"
typedef struct BtlPoolSlot {
               u8 * __ptr32 __uptr base;
               u8 * __ptr32 __uptr cur;
               s32 size;
               s32 used;
} BtlPoolSlot;


typedef struct BtlPool {
               BtlPoolSlot slots[37];
               u8 * __ptr32 __uptr arenaMem;
               s32 current;

    u64 arenaMask;



} BtlPool;

void BtlPool_Init(s32 arg);
void BtlPool_Term(void);
void *BtlPool_Alloc(s32 slot, s32 size);
void BtlPool_Free(s32 slot, void *ptr);
void BtlPool_Reset(s32 slot);
void BtlPool_SetCurrent(s32 slot);
s32 BtlPool_GetCurrent(void);
void BtlPool_SetInitArg(s32 arg);
s32 BtlPool_AlignUp32(s32 size);
# 6 "/src/port/build/gen/src/src/battle/btl_scene.c" 2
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
# 7 "/src/port/build/gen/src/src/battle/btl_scene.c" 2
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
# 8 "/src/port/build/gen/src/src/battle/btl_scene.c" 2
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
# 9 "/src/port/build/gen/src/src/battle/btl_scene.c" 2
# 53 "/src/port/build/gen/src/src/battle/btl_scene.c"
extern void *memset(void *dst, s32 c, u32 n);

extern BtlTaskClass gBtlSceneRootClass;
extern BtlTaskClass D_002C3550;
extern BtlTaskClass D_002C35D0;
extern BtlTaskClass D_002C36D0;
extern BtlTaskClass gEftCharRootClass;
extern BtlTaskClass gEftLayer3Class;


extern void BtlTaskList_Update(void *list);
extern void BtlTaskList_PostUpdate(void *list);
extern void BtlTaskList_Reset(void *list, s32 flag);
extern void BtlTaskList_Draw(void *list);
extern void *BtlTask_CreateChildList(void *task, s32 capacity, s32 workSize);
extern void *BtlTaskList_Create(void *parent, s32 capacity, s32 workSize);
extern void BtlTaskList_Destroy(void *list);
extern void *BtlTaskList_AddFirst(void *list, BtlTaskClass *cls, void *arg);
extern void *BtlTaskList_AddHead(void *list, BtlTaskClass *cls, void *arg);
extern void *BtlTaskList_AddTail(void *list, BtlTaskClass *cls, void *arg);
extern void BtlTask_Kill(void *task);

extern s32 BtlStage_IsReady(void);

extern void EftHit_Init(void);
extern void EftHit_Term(void);
extern void EftHit_BeginFrame(void);
extern void EftHit_Clear(void);
extern BtlBlastList *EftHit_GetList(void);
extern s32 EftHit_GetTaskFlags(s32 idx);
extern void EftHit_SpawnImpacts(void);
extern s32 EftHit_HasDefFlag200000(BtlBlastRec *rec);
extern void EftHit_ClampToStage(void);
extern void EftHit_UpdateResults(void);
extern void EftCam_Init(void);
extern void EftCam_Term(void);
extern void EftCam_Clear(void);
extern s32 EftCam_IsActive(void);
extern void EftCam_Update(void);
extern void EftGfx_UpdateClipPlanes(void);
extern void EftBubble_OnBlastRecord(BtlBlastRec *rec);
extern void EftSurf_BuildPalettes(void);
extern void EftWater_UpdateBlast(BtlBlastRec *rec);
extern void EftShot_DestroyChar(s32 chr);
extern void EftShot_CreateChar(s32 chr);
extern void EftChar_Kill(s32 chr);
extern void EftChar_Create(s32 chr);
extern void EftSprAnim_InitPool(void);
extern void EftSprAnim_TermPool(void);
extern void EftVram_Init(void);
extern void EftVram_Term(void);
extern void EftVram_UploadAll(void);
extern void EftVram_Reset(void);
extern s32 BtlChars_IsTimeStopped(void);
extern f32 BtlCharApi_GetHeight(s32 objId);
extern s32 BtlCharApi_IsFighter(s32 objId);
extern s32 BtlCharApi_GetOpponentObjId(s32 objId);
extern s32 *BtlCharApi_GetPlayerObjUnk58(s32 side);
extern s32 BtlCharApi_IsHidden(s32 objId);
extern s32 BtlCharApi_IsFrozen(s32 objId);
extern s32 BtlCharApi_AnyFrozen(void);
extern s32 BtlCharApi_IsInRushSequence(s32 objId);
extern s32 BtlCharApi_IsChanging(s32 objId);
extern void BtlCharApi_SetHeldFlagAB(s32 objId);
extern s32 BtlCharApi_IsTargetBelowHalfHp(s32 objId, s32 targetId);
extern s32 BtlCharApi_CanTechniqueFinish(s32 objId, s32 targetId);
extern s32 BtlCharApi_IsCamShown(s32 objId);
extern s32 BtlCharApi_AnyCamPriority(void);
extern s32 BtlGame_IsFighting(void);
extern void BtlStage_RequestChange(void);
extern u8 *StgTint_GetWork(void);


void BtlScene_Init(s32 layerMask) {

 {extern void Port_GroundChargeReset(void);Port_GroundChargeReset();}

    gBtlScene = Heap_Alloc(sizeof(BtlScene), 0x20, 0, 2);
    memset(gBtlScene, 0, sizeof(BtlScene));
    gBtlScene->layerMask = layerMask;
    if (layerMask == 0) {
        gBtlScene->layerMask = 0x1F;
    }

    {



        extern int gPortExtraObjs;
        BtlScene_SetCharCount(2 + gPortExtraObjs);
    }



    if (Battle_IsSplitScreen()) {
        BtlScene_SetSingleView(0);
    } else {
        BtlScene_SetSingleView(1);
    }
    BtlPool_Init(0);
    EftVram_Init();
    EftHit_Init();
    EftCam_Init();
    BtlScene_InitRates();
    EftSprAnim_InitPool();
    gBtlScene->root = BtlTaskList_Create(0, 1, 0);
    BtlTaskList_AddFirst(gBtlScene->root, &gBtlSceneRootClass, 0);
}


void BtlScene_Term(void) {
    BtlScene_Reset(0);
    BtlTaskList_Destroy(gBtlScene->root);
    EftHit_Term();
    EftCam_Term();
    EftVram_Term();
    BtlScene_TermRates();
    EftSprAnim_TermPool();
    BtlPool_Term();
    BtlPool_SetInitArg(0);
    if (gBtlScene != 0) {
        Heap_Free(gBtlScene);
        gBtlScene = 0;
    }
}


void BtlScene_Update(void) {

 {extern void Port_GroundChargeTick(void);Port_GroundChargeTick();}

    EftHit_BeginFrame();
    EftCam_Update();
    BtlScene_UpdateCharScales();
    BtlTaskList_Update(gBtlScene->root);
    EftHit_ClampToStage();
}


void BtlScene_PostUpdate(void) {
    EftHit_UpdateResults();
    BtlTaskList_PostUpdate(gBtlScene->root);
    BtlScene_UpdateRecords();
    EftHit_SpawnImpacts();
}







extern int gPortExtraObjs;
extern s32 Port_EftCamOwner(void);
extern void DemoCam_Stop(void);
static s32 Port_SceneResetCam(s32 mode) {
    s32 owner = mode == 2 ? 0 : mode == 3 ? 1 : mode >= 5 ? mode - 3 : -1;

    if (gPortExtraObjs <= 0 || Port_EftCamOwner() < 0) {
        return 1;
    }
    if (owner >= 0 && Port_EftCamOwner() != owner) {
        return 0;
    }
    DemoCam_Stop();
    return 1;
}



void BtlScene_Reset(s32 mode) {

 if(mode==0||mode==1){extern void Port_GroundChargeReset(void);Port_GroundChargeReset();}


    if (Port_SceneResetCam(mode))

    EftCam_Clear();
    BtlScene_ClearStageChangeRequest();
    gBtlScene->randState = 0;
    switch (mode) {
    case 0:
        BtlTaskList_Reset(gBtlScene->root, 0);
        EftHit_Clear();
        break;
    case 1:
        BtlTaskList_Reset(gBtlScene->root, 0);
        BtlScene_FreeLayers();
        BtlScene_CreateLayers(gBtlScene->group);
        break;
    case 2:
        BtlTaskList_Reset(gBtlScene->root, 0x800);
        break;
    case 3:
        BtlTaskList_Reset(gBtlScene->root, 0x1000);
        break;
    case 4:
        BtlTaskList_Reset(gBtlScene->root, 0x2000);
        break;

    default:
        if (mode >= 5 && mode < 19) {
            BtlTaskList_Reset(gBtlScene->root, ((mode - 3)==0 ? 0x800u : ((unsigned)(mode - 3)-2<14) ? ((unsigned)((mode - 3)-1)<<20) : 0x1000u));
        }
        break;

    }
}


void BtlScene_Draw(s32 first) {
    gBtlScene->notFirstView = first != 1;
    if (first) {
        extern int TimeWorld(void);
        extern void TimeKeep(int);
        TimeKeep(TimeWorld());
        EftSurf_BuildPalettes();
        if (BtlStage_IsReady()) {

            {extern void Port_GroundChargePrepare(void);Port_GroundChargePrepare();}

            EftVram_UploadAll();
        }
        EftVram_Reset();
    }
    EftGfx_UpdateClipPlanes();
    BtlTaskList_Draw(gBtlScene->root);

 {extern void Port_GroundChargeDraw(void);Port_GroundChargeDraw();}

}


s32 *BtlScene_GetCommonEntry(s32 idx) {
    s32 * __ptr32 __uptr base = gCommonRes->data[1];

    return (s32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )base + ((u32)base[idx] >> 2 << 2));
}


s32 *BtlScene_GetPackEntry(s32 *base, s32 idx) {
    return (s32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )base + ((u32)base[idx] >> 2 << 2));
}


s32 BtlScene_GetPackEntrySize(s32 *base, s32 idx) {
    return base[idx + 1] - base[idx];
}





s32 BtlScene_TestCharPackBit(s32 side, s32 bit) {
    s32 * __ptr32 __uptr pack = BtlScene_GetCharPackEntry(side, 1);
    u32 mask = 1 << (bit - 1);
    u32 * __ptr32 __uptr flags = (u32 * __ptr32 __uptr )BtlScene_GetPackEntry(pack, 1);

    return (*flags & mask) != 0;
}


s32 *BtlScene_GetCharPackEntry(s32 side, s32 idx) {



    {extern int Port_StoryTechniqueDonor(int);int donor=Port_StoryTechniqueDonor(side);
     if(donor>=0&&idx>=1&&idx<=11)side=donor;}

    s32 * __ptr32 __uptr base = BtlCharApi_GetPlayerObjUnk58(side);
    /* Optional absorption emitters. A short directory may have no end
       sentinel. Never follow a backward offset into the preceding texture. */
    if (base && idx == 11) {
        int first = base[1] & ~3;
        if (base[0] < 11 || first < 48) return 0;
        int off = base[11] & ~3;
        if (off < first || off < (base[10] & ~3)) return 0;
        if (first >= 52 && off > (base[12] & ~3)) return 0;
    }


    if (base != 0) {
        return (s32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )base + ((u32)base[idx] >> 2 << 2));
    }
    return base;
}


s32 BtlScene_GetStageData(void) {
    return *(s32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )gCommonRes + 0x24);
}


s32 BtlScene_IsTimeStopped(void) {
    s32 result = 1;
    s32 paused = 0;

    if (Battle_GetWork()->flags & 0x100) {
        paused = 1;
    }
    if (BtlStage_IsReady()) {
        if (!paused) {
            result = 0;
        }
    }
    return result;
}


s32 BtlScene_IsCharStopped(s32 objId) {
    s32 paused = 1;
    s32 result = BtlCharApi_IsFrozen(objId) != 0;

    if (Battle_GetWork()->flags & 0x100) {
        result = paused;
    }
    return result;
}


s32 BtlScene_IsAnyCharStopped(void) {
    s32 result = BtlCharApi_AnyFrozen() != 0;


    {
        extern s32 BtlChar_GetCount(void);
        extern s32 Port_WatchedStopped(void);
        if (BtlChar_GetCount() > 2) {
            return Port_WatchedStopped() || (Battle_GetWork()->flags & 0x100) != 0;
        }
    }

    if (Battle_GetWork()->flags & 0x100) {
        result = 1;
    }
    if (BtlCharApi_IsInRushSequence(0)) {
        result = 1;
    } else if (BtlCharApi_IsInRushSequence(1)) {
        result = 1;
    }
    return result;
}


void BtlScene_SetCharCount(s32 count) {
    gBtlSceneCharCount = count;
}


s32 BtlScene_GetCharCount(void) {
    return gBtlSceneCharCount;
}


s32 BtlScene_IsSecondView(void) {
    return gBtlScene->notFirstView;
}



extern int Port_NetView(void);
extern s32 BtlCam_GetPriorityView(void);

s32 BtlScene_IsCharInView(s32 objId) {
    if (Battle_IsSplitScreen()) {
        if (BtlScene_IsSingleView()) {
            if (EftCam_IsActive()) {
                return 1;
            }







            if (Port_NetView() >= 0 && BtlCam_GetPriorityView() < 0) {
                return objId == Port_NetView();
            }

            return BtlCharApi_IsCamShown(objId);
        }
        return BtlScene_IsSecondView() == objId;
    }
    return BtlCharApi_IsCamShown(objId);
}


s32 BtlScene_IsStageFlagOn(void) {
    u8 * __ptr32 __uptr p;

    switch (Battle_GetStage()) {
    case 3:
    case 15:
    case 16:
    case 24:
    case 26:
    case 30:
    case 32:
        return 1;
    default:
        p = StgTint_GetWork();
        if (p != 0) {
            return p[0x58] != 0;
        }
        return 0;
    }
}


s32 BtlScene_GetStageFlag(void) {
    u8 * __ptr32 __uptr p = StgTint_GetWork();

    if (p != 0) {
        return p[0x58] != 0;
    }
    return 0;
}


void BtlScene_SetSingleView(s32 singleView) {
    gBtlScene->singleView = singleView;
}


s32 BtlScene_IsSingleView(void) {
    if (!Battle_IsSplitScreen()) {
        return 1;
    }
    return gBtlScene->singleView;
}


void BtlScene_FreeLayer0(void) {
    BtlPool_SetCurrent(2);
    BtlTask_Kill(gBtlScene->layer[0]);
    gBtlScene->layer[0] = 0;
    BtlPool_Reset(2);
}


void BtlScene_CreateLayer0(void) {
    if (gBtlScene->layer[0] == 0) {
        gBtlScene->layer[0] = BtlTaskList_AddHead(gBtlScene->group, &D_002C3550, 0);
    }
}


void *BtlScene_GetGroup(void) {
    return gBtlScene->group;
}


void BtlScene_FreeCharLayer2(s32 chr) {
    EftChar_Kill(chr);
}


void BtlScene_CreateCharLayer2(s32 chr) {
    EftChar_Create(chr);
}


void BtlScene_FreeChar(s32 chr) {
    BtlScene_FreeCharLayer2(chr);
    EftShot_DestroyChar(chr);
}


void BtlScene_CreateChar(s32 chr) {
    EftShot_CreateChar(chr);
    BtlScene_CreateCharLayer2(chr);
}


s32 BtlScene_IsEffectStopped(s32 objId, s32 kind) {
    extern int TimeCastOwner(void);
    int source=TimeCastOwner();
    if(source>=0&&(unsigned)objId<16&&objId!=source)return 1;
    s32 result = 0;

    switch (kind) {
    case 0:
        if (BtlScene_IsAnyCharStopped()) {
            result = 1;
        }
        break;
    case 1:
        if (BtlScene_IsCharStopped(objId)) {
            result = 1;
        }
        break;
    case 3:
        if (BtlScene_IsTimeStopped()) {
            result = 1;
        }
        break;
    case 6:
        if (BtlScene_IsTimeStopped()) {
            result = 1;
        }
        break;
    case 4:
        if (BtlScene_IsTimeStopped()) {
            result = 1;
        } else if (BtlCharApi_IsInRushSequence(objId)) {
            result = 1;
        }
        break;
    default:
        result = BtlScene_IsTimeStopped() != 0;
        break;
    }
    return result;
}
# 582 "/src/port/build/gen/src/src/battle/btl_scene.c"
s32 BtlScene_IsEffectHidden(s32 objId, s32 kind) {
    s32 result = 0;



    {extern int Port_StoryChargeHandActive(int);if(kind==0&&Port_StoryChargeHandActive(objId))return 0;}


    if (BtlCharApi_IsHidden(objId)) {
        switch (kind) {
        case 0:
            if (BtlCharApi_AnyFrozen()) {
                result = 1;
            }
            break;
        case 1:
            if (!BtlCharApi_IsInRushSequence(objId)) {
                result = 1;
            }
            break;
        case 3:
        case 6:
            result = 1;
            break;
        default:
            if (BtlCharApi_IsFrozen(objId)) {
                result = 1;
            }
            if (!BtlStage_IsReady()) {
                result = 1;
            }
            break;
        }
    }
    if (kind == 4) {
        if (BtlCharApi_IsHidden(objId)) {
            result = 1;
        } else if (BtlCharApi_IsInRushSequence(objId)) {
            result = 1;
        }
    }
    if (BtlCharApi_IsChanging(objId)) {
        switch (kind) {
        case 5:
        case 6:
            break;
        default:
            result = 1;
            break;
        }
    }
    if (kind == 0) {
        if (BtlCharApi_AnyCamPriority()) {
            result = 1;
        } else if (BtlChar_GetCount() > 2) {
            extern s32 Port_WatchedStopped(void);
            result = Port_WatchedStopped();
        } else if (BtlCharApi_IsInRushSequence(0)) {
            result = 1;
        } else if (BtlCharApi_IsInRushSequence(1)) {
            result = 1;
        }
    }
    return result;
}

                                                                         ;


void BtlScene_RequestStageChange(void) {
    gBtlScene->flags |= 1;
}


s32 BtlScene_IsStageChangeRequested(void) {
    if (gBtlScene->flags & 1) {
        return 1;
    }
    return 0;
}


void BtlScene_ClearStageChangeRequest(void) {
    gBtlScene->flags &= ~1;
}
# 677 "/src/port/build/gen/src/src/battle/btl_scene.c"
void BtlScene_CheckStageChange(void) {
    s32 hit = 0;
    s32 target = -1;
    s32 found = 0;
    BtlBlastList * __ptr32 __uptr list = EftHit_GetList();
    BtlBlastRec * __ptr32 __uptr rec;
    s32 i;
    s32 attr;
    s32 mode;

    if (list == 0) {
        return;
    }
    mode = Battle_GetMode();
    if (mode < 8) {
        if (mode >= 4) {
            return;
        }
    }
    if (!Battle_IsTimeLimitOff() && Battle_GetTimeLimit() < 10) {
        return;
    }
    if (!BtlGame_IsFighting()) {
        return;
    }
    for (i = 0; i < list->count; i++) {
        rec = &list->rec[i];
        hit = 0;
        target = BtlCharApi_GetOpponentObjId(rec->objId);
        attr = EftHit_GetTaskFlags(i);
        if (rec->active != 0) {
            if (Battle_GetRuleUnk10() && EftHit_HasDefFlag200000(rec) && BtlCharApi_IsTargetBelowHalfHp(rec->objId, target)) {
                hit = 1;
            } else if (BtlCharApi_CanTechniqueFinish(rec->objId, target)) {
                extern int Port_PowerArmorProtectsObjectFinish(int,int);
                if(Port_PowerArmorProtectsObjectFinish(rec->objId,target))continue;
                hit = 2;
            } else {
                hit = 0;
            }
            if (hit != 0) {
                if ((attr & 3) == 1) {
                    if (attr & 0x4000) {
                        if (rec->flags & 0x10) {
                            found = 1;
                            if (hit == 1) {
                                rec->flags |= 2;
                                rec->flags |= 8;
                            }
                            break;
                        }
                    } else {
                        found = 1;
                        if (hit == 1) {
                            rec->flags |= 2;
                            rec->flags |= 8;
                        }
                        break;
                    }
                }
            }
        }
    }
    if (BtlScene_IsStageChangeRequested()) {
        BtlScene_ClearStageChangeRequest();
        hit = 1;
        found = 1;
    }
    if (found) {
        if (hit == 1) {
            BtlStage_RequestChange();
        } else if (hit == 2) {
            BtlCharApi_SetHeldFlagAB(target);
        }
    }
}


void BtlScene_InitRates(void) {
    s32 size = gBtlSceneCharCount * sizeof(BtlSceneRate);
    s32 i;
    s32 j;

    gBtlScene->rates = ({ __auto_type __r2l1 = (size); __auto_type __r2l2 = (BtlPool_GetCurrent()); BtlPool_Alloc(__r2l2, __r2l1); });
    memset(gBtlScene->rates, 0, size);
    for (i = 0; i < gBtlSceneCharCount; i++) {
        for (j = 0; j < 6; j++) {
            BtlScene_SetCharRate(i, j, 0x800000p-23f);
        }
    }
}


void BtlScene_TermRates(void) {
    if (gBtlScene->rates != 0) {
        ({ __auto_type __r2l3 = (gBtlScene->rates); __auto_type __r2l4 = (BtlPool_GetCurrent()); BtlPool_Free(__r2l4, __r2l3); });
        gBtlScene->rates = 0;
    }
}


void BtlScene_SetCharRate(s32 idx, s32 slot, f32 value) {
    BtlSceneRate * __ptr32 __uptr rate;

    if (idx >= 0 && idx <= gBtlSceneCharCount - 1) {
        rate = &gBtlScene->rates[idx];
        rate->rate[slot] = value;
    }
}


f32 BtlScene_GetCharRate(s32 idx, s32 slot) {
    BtlSceneRate * __ptr32 __uptr rate;

    if (idx < 0 || idx > gBtlSceneCharCount - 1) {
        return 0x800000p-23f;
    }
    rate = &gBtlScene->rates[idx];
    return rate->rate[slot];
}


void BtlScene_UpdateAllCharScales(void) {
    BtlSceneRate * __ptr32 __uptr rate;
    s32 i;

    for (i = 0; i < gBtlSceneCharCount; i++) {
        rate = &gBtlScene->rates[i];
        rate->scale = BtlCharApi_GetHeight(i) / 0x9accccp-19f;
    }
}


void BtlScene_UpdateCharScales(void) {
    BtlSceneRate * __ptr32 __uptr rate;
    s32 i;

    if (gBtlScene->layerMask != 8) {
        for (i = 0; i < gBtlSceneCharCount; i++) {
            if (BtlCharApi_IsFighter(i) && !BtlCharApi_IsChanging(i)) {
                rate = &gBtlScene->rates[i];
                rate->scale = BtlCharApi_GetHeight(i) / 0x9accccp-19f;
            }
        }
    }
}


f32 BtlScene_GetCharScale(s32 idx) {
    BtlSceneRate * __ptr32 __uptr rate;

    if (idx < 0 || idx > gBtlSceneCharCount - 1) {
        return 0x800000p-23f;
    }
    rate = &gBtlScene->rates[idx];
    return rate->scale;
}


void BtlSceneRoot_Init(void *task) {
    gBtlScene->group = BtlTask_CreateChildList(task, 5, 0);
    BtlScene_CreateLayers(gBtlScene->group);
}


void BtlSceneRoot_Term(void) {
}


void BtlSceneRoot_Update(void) {
}


void BtlScene_CreateLayers(void *group) {
    if (gBtlScene->layerMask & 8) {
        gBtlScene->layer[0] = BtlTaskList_AddTail(gBtlScene->group, &D_002C3550, 0);
    }
    if (gBtlScene->layerMask & 4) {
        gBtlScene->layer[1] = BtlTaskList_AddTail(gBtlScene->group, &D_002C36D0, 0);
    }
    if (gBtlScene->layerMask & 2) {
        gBtlScene->layer[2] = BtlTaskList_AddTail(gBtlScene->group, &gEftCharRootClass, 0);
    }
    if (gBtlScene->layerMask & 1) {
        gBtlScene->layer[3] = BtlTaskList_AddTail(gBtlScene->group, &gEftLayer3Class, 0);
    }
    if (gBtlScene->layerMask & 0x10) {
        gBtlScene->layer[4] = BtlTaskList_AddTail(gBtlScene->group, &D_002C35D0, 0);
    }
}


void BtlScene_FreeLayers(void) {
    if (gBtlScene->layerMask & 1) {
        BtlTask_Kill(gBtlScene->layer[3]);
        gBtlScene->layer[3] = 0;
    }
    if (gBtlScene->layerMask & 2) {
        BtlTask_Kill(gBtlScene->layer[2]);
        gBtlScene->layer[2] = 0;
    }
    if (gBtlScene->layerMask & 4) {
        BtlTask_Kill(gBtlScene->layer[1]);
        gBtlScene->layer[1] = 0;
    }
    if (gBtlScene->layerMask & 8) {
        BtlTask_Kill(gBtlScene->layer[0]);
        gBtlScene->layer[0] = 0;
    }
    if (gBtlScene->layerMask & 0x10) {
        BtlTask_Kill(gBtlScene->layer[4]);
        gBtlScene->layer[4] = 0;
    }
}


s32 BtlScene_Rand(void) {
    u64 state = gBtlScene->randState;
    s32 next = (state * 714025 + 0x1000) % 150889;

    if (!BtlChars_IsTimeStopped()) {
        gBtlScene->randState = next;
    }
    return next;
}


f32 BtlScene_RandF(void) {
    return (f32)(u32)BtlScene_Rand() / 0x935a40p-6f;
}


f32 BtlScene_RandRangeF(f32 a, f32 b) {
    f32 tmp;

    if (b == a) {
        return b;
    }
    if (b < a) {
        tmp = a;
        a = b;
        b = tmp;
    }
    return a + BtlScene_RandF() * (b - a);
}


s32 BtlScene_RandRange(s32 a, s32 b) {
    s32 tmp;

    if (b == a) {
        return a;
    }
    if (b < a) {
        tmp = a;
        a = b;
        b = tmp;
    }
    return a + (u32)BtlScene_Rand() % (u32)(b - a + 1);
}


void BtlScene_UpdateRecords(void) {
    BtlBlastList * __ptr32 __uptr list = EftHit_GetList();
    s32 i;

    if (list != 0) {
        for (i = 0; i < list->count; i++) {
            EftWater_UpdateBlast(&list->rec[i]);
            EftBubble_OnBlastRecord(&list->rec[i]);
        }
    }
}

/* Examine the previous physics tick before EftHit_BeginFrame clears it.
   EftHitRec.pos and prevPos are at 0x20 and 0x30 in the shared record. */
int TimeIncoming(int owner,float x,float y,float z){
 BtlBlastList *list=EftHit_GetList();
 if(!list||list->count<1||list->count>64)return 0;
 for(int k=0;k<list->count;k++){
  BtlBlastRec *r=&list->rec[k];
  if(r->objId!=owner||r->active!=0||(r->flags&0x40))continue;
  float p[8];__builtin_memcpy(p,((unsigned char*)r)+32,sizeof p);
  float u=p[0]-p[4],v=p[1]-p[5],w=p[2]-p[6];
  float a=x-p[0],b=y-p[1],c=z-p[2],speed=u*u+v*v+w*w;
  if(!(speed>1.f&&speed<250000.f))continue;
  float t=(u*a+v*b+w*c)/speed;
  if(!(t>0.f&&t<=9.f))continue;
  a-=t*u;b-=t*v;c-=t*w;
  if(a*a+b*b+c*c<144.f)return 1;
 }
 return 0;
}


void TimeCastTest(int before){
 extern int TimeCastOwner(void);
 extern void TimeCastTesting(int),TimeSpecialEnd(int);
 int owner=TimeCastOwner();
 BtlBlastList *list;
 int j;
 TimeCastTesting(before&&owner>=0);
 if(before||owner<0)return;
 list=EftHit_GetList();
 if(!list||list->count<1||list->count>64)return;
 for(j=0;j<list->count;j++){
  if(list->rec[j].objId==owner&&(EftHit_GetTaskFlags(j)&0x80ef)){
   TimeSpecialEnd(-1);return;
  }
 }
}
