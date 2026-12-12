# 1 "/src/src/battle/btl_facade.c"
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
# 1 "/src/src/battle/btl_facade.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/battle/btl_facade.c" 2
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
# 3 "/src/src/battle/btl_facade.c" 2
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
# 4 "/src/src/battle/btl_facade.c" 2
# 1 "include/battle/battle_work.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/battle_work.h" 2
# 1 "include/sys/list.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/list.h" 2


typedef struct ListNode {
               struct ListNode * __ptr32 __uptr prev;
               struct ListNode * __ptr32 __uptr next;
} ListNode;





typedef struct List {
               ListNode * __ptr32 __uptr head;
               ListNode * __ptr32 __uptr tail;
               union { s32 count; ListNode * __ptr32 __uptr countAlias; };
} List;


typedef struct SListNode {
               struct SListNode * __ptr32 __uptr next;
} SListNode;


typedef struct SList {
               SListNode * __ptr32 __uptr head;
               SListNode * __ptr32 __uptr tail;
               union { s32 count; SListNode * __ptr32 __uptr countAlias; };
} SList;

void List_Copy(List *dst, List *src);
void SList_Copy(SList *dst, SList *src);

void List_Init(List *list);
ListNode *List_GetHead(List *list);
ListNode *List_GetTail(List *list);
s32 List_GetCount(List *list);
void List_PushFront(List *list, ListNode *node);
void List_PushBack(List *list, ListNode *node);
void List_PrependList(List *list, List *other);
void List_AppendList(List *list, List *other);
s32 List_InsertBefore(List *list, ListNode *pos, ListNode *node);
s32 List_InsertAfter(List *list, ListNode *pos, ListNode *node);
ListNode *List_Remove(List *list, ListNode *node);
ListNode *List_PopFront(List *list);
ListNode *List_PopBack(List *list);
ListNode *List_GetPrev(ListNode *node);
ListNode *List_GetNext(ListNode *node);
s32 List_Contains(List *list, ListNode *node);

void SList_Init(SList *list);
SListNode *SList_GetHead(SList *list);
SListNode *SList_GetTail(SList *list);
s32 SList_GetCount(SList *list);
void SList_PushFront(SList *list, SListNode *node);
void SList_PushBack(SList *list, SListNode *node);
void SList_PrependList(SList *list, SList *other);
void SList_AppendList(SList *list, SList *other);
SListNode *SList_PopFront(SList *list);
SListNode *SList_GetNext(SListNode *node);
s32 SList_Contains(SList *list, SListNode *node);
# 6 "include/battle/battle_work.h" 2
# 96 "include/battle/battle_work.h"
typedef struct BattleRes {
               s32 unk0;
               void * __ptr32 __uptr stage;
               void * __ptr32 __uptr unk8;
               void * __ptr32 __uptr bank;
               void * __ptr32 __uptr script;
               void * __ptr32 __uptr transition;
               void * __ptr32 __uptr sndCommon;
               void * __ptr32 __uptr sndStage;
               void * __ptr32 __uptr sndChara[2];
               s32 unk28;
               s32 stageSize;
               s32 unk30;
               s32 bankSize;
               u8 unk38[0x18];
} BattleRes;
# 139 "include/battle/battle_work.h"
typedef struct BtlJob {
               SListNode node;
               s32 (* __ptr32 __uptr step)(struct BtlJob *job);
               s32 state;
               s32 kind;
               s32 side;
               s32 chara;
               s32 animChara;
               s32 unk1C;
               s32 voiceChara;
               s32 costume;
               s32 variant;
               s32 modelOnly;
               s32 initial;
               u8 unk34[0xC];
} BtlJob;


typedef struct BtlJobPool {
                BtlJob jobs[8];
                SList free;
} BtlJobPool;
# 171 "include/battle/battle_work.h"
void Battle_ClearWork(void);
void Battle_ResetWork(void);
void Battle_UpdateWork(void);
s32 Battle_Load(void);
s32 Battle_Unload(void);

BtlJobPool *BtlJob_GetPool(void);
void BtlJob_InitPool(void);
BtlJob *BtlJob_Alloc(void);
s32 BtlJob_Free(BtlJob *job);
s32 BtlJob_GetFreeCount(void);

void BtlLoad_BeginStageSwap(void);
void BtlLoad_EndStageSwap(void);
s32 BtlLoad_StepStageReload(BtlJob *job);
s32 BtlLoad_StepStageChange(BtlJob *job);
s32 BtlLoad_StepObject(BtlJob *job);
s32 BtlLoad_StepChara(BtlJob *job);
s32 BtlLoad_StepInitial(BtlJob *job);
s32 BtlLoad_RequestStageReload(s32 stage);
s32 BtlLoad_RequestStageChange(s32 stage);
void BtlLoad_PollObjectRequest(void);
void BtlLoad_PollCharaRequest(void);
void BtlLoad_Reload(void);
void BtlLoad_PushInitialJob(void);
void BtlLoad_FreeAll(void);

void BattleResult_Clear(void);
void BattleResult_Set(s32 flags, s32 reason);
s32 BattleResult_IsAborted(void);
s32 Battle_IsRematchRequested(void);
s32 BattleResult_HasWinner(void);
s32 BattleResult_IsPlayerWin(void);
s32 BattleResult_IsReasonBit20(void);
s32 BattleResult_GetWinnerSide(void);
s32 BattleResult_IsKo(void);
s32 BattleResult_IsTimeUp(void);
s32 BattleResult_IsReasonBit2(void);
s32 BattleResult_IsReasonBit18(void);
s32 BattleResult_IsReasonBit5or6(void);
s32 BattleResult_IsWinnerEvent59Clear(void);
s32 BattleResult_IsEvent3CSet(s32 side);
void BattleResult_CollectEvents(BattleResult *result);
# 5 "/src/src/battle/btl_facade.c" 2
# 1 "include/battle/btl_facade.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/btl_facade.h" 2
# 43 "include/battle/btl_facade.h"
typedef struct BtlFacadeItem {
               u16 id;
               u16 unk2;
} BtlFacadeItem;







struct Vec4;


s32 BtlFacade_ShakeCamera(f32 time);
void BtlFacade_SetFixedCamera(struct Vec4 *pos, struct Vec4 *rot);
void BtlFacade_GetFixedCamera(struct Vec4 *pos, struct Vec4 *rot);
void BtlFacade_ClearFixedCamera(void);


void BtlFacade_SetObjSubState14(s32 side, s32 arg);
void BtlFacade_EndObjSubState3(s32 side);
void BtlFacade_SetCpuParam8(s32 value);
void BtlFacade_SetCpuParam4(s32 value);


void BtlFacade_SetCharPos(s32 side, struct Vec4 *pos);
void BtlFacade_SetCharRot(s32 side, struct Vec4 *dir);
void BtlFacade_PlayCharMotion(s32 side, s32 type, s32 mode, f32 value);
s32 BtlFacade_IsCharMotionPlaying(s32 side);
s32 BtlFacade_IsCharAction4(s32 side);
void BtlFacade_StopCharMotion(s32 side);
void BtlFacade_SetCtrlFE(s32 side);
void BtlFacade_SetCtrlFF(s32 side);
void BtlFacade_SetCtrl101(s32 side);
void BtlFacade_ClearCtrl101(s32 side);
void BtlFacade_SetCtrl102(s32 side);
void BtlFacade_ClearCtrl100(s32 side);
void BtlFacade_SetCtrl100(s32 side);
void BtlFacade_SetCtrl10D(s32 side);
void BtlFacade_ClearCtrl10D(s32 side);


s32 BtlFacade_GetActiveMember(s32 side);
void BtlFacade_NotifyMemberItems(s32 side, s32 member);
void BtlFacade_SetMemberItems(s32 side, s32 member, BtlFacadeItem *src);
void BtlFacade_AddHp(s32 side, s32 member, f32 ratio);
void BtlFacade_RaiseHp(s32 side, s32 member, f32 ratio);
void BtlFacade_LowerHp(s32 side, s32 member, f32 ratio);
void BtlFacade_AddGaugeC(s32 side, s32 member, s32 value);
void BtlFacade_RaiseGaugeC(s32 side, s32 member, s32 value);
void BtlFacade_LowerGaugeC(s32 side, s32 member, s32 value);
void BtlFacade_AddGauge14(s32 side, s32 member, s32 value);
void BtlFacade_RaiseGauge14(s32 side, s32 member, s32 value);
void BtlFacade_LowerGauge14(s32 side, s32 member, s32 value);
void BtlFacade_SetMaxPower(s32 side, s32 on);


void BtlFacade_Transform(s32 side, s32 id);
void BtlFacade_Fuse(s32 side, s32 id);
void BtlFacade_ChangeMember(s32 side, s32 member);
void BtlFacade_PulseCtrl10D(s32 side);
s32 BtlFacade_AreBothInterruptible(void);
s32 BtlFacade_CanCharAct(s32 side);
void BtlFacade_ForceAction01(s32 side, s32 second);
void BtlFacade_ForceAction23(s32 side, s32 second);
void BtlFacade_ForceAction4(s32 side);
void BtlFacade_Nop(void);
void BtlFacade_ForceBoth111(void);
void BtlFacade_ForceBoth110(void);
void BtlFacade_ForceActions(s32 kind0, s32 kind1);


s32 BtlFacade_CallSeqExtra(void);
s32 BtlFacade_CallSeqExtra2(void);
s32 BtlFacade_ResetSubClock(void);
void BtlFacade_SetEndCheckOff(s32 off);
s32 BtlFacade_GetEndCheckOff(void);
void BtlFacade_RequestStageChange(void);
void BtlFacade_SetFlag200(void);
void BtlFacade_ClearFlag200(void);
void BtlFacade_SetResult(s32 kind);
s32 BtlFacade_IsNotFinished(void);
void BtlFacade_BeginInterrupt(void);
void BtlFacade_EndInterrupt(void);
void BtlFacade_BeginWait(void);
s32 BtlFacade_IsWaitOff(void);
# 6 "/src/src/battle/btl_facade.c" 2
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
# 7 "/src/src/battle/btl_facade.c" 2
# 19 "/src/src/battle/btl_facade.c"
typedef struct Vec4 Vec4;

extern void *memset(void *dst, s32 c, u32 n);
extern void *BtlObj_Get(s32 id);


extern void DemoCam_AddShake(f32 time);
extern void DemoCam_SetFixedPose(Vec4 *pos, Vec4 *rot);
extern void DemoCam_GetFixedPose(Vec4 *pos, Vec4 *rot);
extern void DemoCam_ClearFixed(void);


extern void BtlObj_SetSubState(void *obj, s32 state, s32 arg);
extern s32 BtlObj_GetSubState(void *obj);


extern void BtlAiMgr_SetType(s32 side, s32 value);
extern void BtlAiMgr_SetLevel(s32 side, s32 value);


extern void BtlCtrl_PlayMotion(s32 side, s32 type, s32 mode, f32 value);
extern void BtlCtrl_SetPos(s32 side, Vec4 *pos);
extern void BtlCtrl_SetRot(s32 side, Vec4 *dir);
extern s32 BtlCtrl_GetActiveMember(s32 side);
extern s32 BtlCtrl_IsAction4(s32 side);
extern s32 BtlCtrl_IsMotionPlaying(s32 side);
extern void BtlCtrl_StopMotion(s32 side);
extern void BtlCtrl_SetAuraOn(s32 side);
extern void BtlCtrl_SetAuraOff(s32 side);
extern void BtlCtrl_SetChargeFx(s32 side, s32 on);
extern void BtlCtrl_BurstChargeFx(s32 side);
extern void BtlCtrl_ClearHidden(s32 side);
extern void BtlCtrl_SetHidden(s32 side);
extern void BtlCtrl_ReloadMemberBonus(s32 side, s32 member);
extern void BtlCtrl_ReloadMemberAbilities(s32 side, s32 member);
extern void BtlCtrl_SetFlag10D(s32 side);
extern void BtlCtrl_ClearFlag10D(s32 side);
extern void BtlCtrl_AddHp(s32 side, s32 member, f32 ratio);
extern void BtlCtrl_RaiseHp(s32 side, s32 member, f32 ratio);
extern void BtlCtrl_LowerHp(s32 side, s32 member, f32 ratio);
extern void BtlCtrl_AddKi(s32 side, s32 member, s32 value);
extern void BtlCtrl_RaiseKi(s32 side, s32 member, s32 value);
extern void BtlCtrl_LowerKi(s32 side, s32 member, s32 value);
extern void BtlCtrl_AddBlast(s32 side, s32 member, s32 value);
extern void BtlCtrl_RaiseBlast(s32 side, s32 member, s32 value);
extern void BtlCtrl_LowerBlast(s32 side, s32 member, s32 value);
extern void BtlCtrl_SetMaxPower(s32 side, s32 on);
extern s32 BtlCtrl_Transform(s32 side, s32 id);
extern s32 BtlCtrl_Fuse(s32 side, s32 id);
extern s32 BtlCtrl_ChangeMember(s32 side, s32 member);
extern s32 BtlCtrl_ForceFlag11x(s32 side, s32 kind);
extern s32 BtlCtrl_UseTechnique(s32 side, s32 kind);
extern s32 BtlCtrl_ForceReaction(s32 side, s32 kind);
extern s32 BtlCtrl_IsInterruptible(s32 side);
extern s32 BtlCtrl_CanAct(s32 side);


extern void BtlStage_RequestChange(void);


s32 BtlFacade_ShakeCamera(f32 time) {
    DemoCam_AddShake(time);
    return 1;
}


void BtlFacade_SetFixedCamera(Vec4 *pos, Vec4 *rot) {
    DemoCam_SetFixedPose(pos, rot);
}


void BtlFacade_GetFixedCamera(Vec4 *pos, Vec4 *rot) {
    DemoCam_GetFixedPose(pos, rot);
}


void BtlFacade_ClearFixedCamera(void) {
    DemoCam_ClearFixed();
}


void BtlFacade_SetObjSubState14(s32 side, s32 arg) {
    ({ __auto_type __r2l1 = (arg); __auto_type __r2l2 = (BtlObj_Get(BattleSide_GetObjId(side))); BtlObj_SetSubState(__r2l2, 0xE, __r2l1); });
}


void BtlFacade_EndObjSubState3(s32 side) {
    void * __ptr32 __uptr obj = BtlObj_Get(BattleSide_GetObjId(side));

    if (BtlObj_GetSubState(obj) == 3) {
        BtlObj_SetSubState(obj, 0, -1);
    }
}


void BtlFacade_SetCpuParam8(s32 arg) {
    BtlAiMgr_SetLevel(0, arg);
    BtlAiMgr_SetLevel(1, arg);
}


void BtlFacade_SetCpuParam4(s32 arg) {
    BtlAiMgr_SetType(0, arg);
    BtlAiMgr_SetType(1, arg);
}


void BtlFacade_SetCharPos(s32 side, Vec4 *pos) {
    BtlCtrl_SetPos(side, pos);
}


void BtlFacade_SetCharRot(s32 side, Vec4 *dir) {
    BtlCtrl_SetRot(side, dir);
}


void BtlFacade_PlayCharMotion(s32 side, s32 type, s32 mode, f32 value) {
    BtlCtrl_PlayMotion(side, type, mode, value);
}


s32 BtlFacade_IsCharMotionPlaying(s32 side) {
    return BtlCtrl_IsMotionPlaying(side);
}


s32 BtlFacade_IsCharAction4(s32 side) {
    return BtlCtrl_IsAction4(side);
}


void BtlFacade_StopCharMotion(s32 side) {
    BtlCtrl_StopMotion(side);
}


void BtlFacade_SetCtrlFE(s32 side) {
    BtlCtrl_SetAuraOn(side);
}


void BtlFacade_SetCtrlFF(s32 side) {
    BtlCtrl_SetAuraOff(side);
}


void BtlFacade_SetCtrl101(s32 side) {
    BtlCtrl_SetChargeFx(side, 1);
}


void BtlFacade_ClearCtrl101(s32 side) {
    BtlCtrl_SetChargeFx(side, 0);
}


void BtlFacade_SetCtrl102(s32 side) {
    BtlCtrl_BurstChargeFx(side);
}


void BtlFacade_ClearCtrl100(s32 side) {
    BtlCtrl_ClearHidden(side);
}


void BtlFacade_SetCtrl100(s32 side) {
    BtlCtrl_SetHidden(side);
}


void BtlFacade_SetCtrl10D(s32 side) {
    BtlCtrl_SetFlag10D(side);
}


void BtlFacade_ClearCtrl10D(s32 side) {
    BtlCtrl_ClearFlag10D(side);
}


s32 BtlFacade_GetActiveMember(s32 side) {
    return BtlCtrl_GetActiveMember(side);
}


void BtlFacade_NotifyMemberItems(s32 side, s32 member) {
    BtlCtrl_ReloadMemberBonus(side, member);
    BtlCtrl_ReloadMemberAbilities(side, member);
}


void BtlFacade_SetMemberItems(s32 side, s32 member, BtlFacadeItem *src) {
    u16 buf[8];
    s32 i;

    memset(buf, 0, sizeof(buf));
    for (i = 0; i < 8; i++) {
        buf[i] = src[i].id + 1;
    }
    BattleSide_SetMemberItems(side, member, (BattleItemSet * __ptr32 __uptr )buf);
    if (member == -1) {
        ({ __auto_type __r2l3 = (BtlCtrl_GetActiveMember(side)); __auto_type __r2l4 = (side); BtlFacade_NotifyMemberItems(__r2l4, __r2l3); });
    } else {
        BtlFacade_NotifyMemberItems(side, member);
    }
}


void BtlFacade_AddHp(s32 side, s32 member, f32 value) {
    if (member == -1) {
        ({ __auto_type __r2l5 = (value); __auto_type __r2l6 = (BtlCtrl_GetActiveMember(side)); __auto_type __r2l7 = (side); BtlCtrl_AddHp(__r2l7, __r2l6, __r2l5); });
    } else {
        BtlCtrl_AddHp(side, member, value);
    }
}


void BtlFacade_RaiseHp(s32 side, s32 member, f32 value) {
    if (member == -1) {
        ({ __auto_type __r2l8 = (value); __auto_type __r2l9 = (BtlCtrl_GetActiveMember(side)); __auto_type __r2l10 = (side); BtlCtrl_RaiseHp(__r2l10, __r2l9, __r2l8); });
    } else {
        BtlCtrl_RaiseHp(side, member, value);
    }
}


void BtlFacade_LowerHp(s32 side, s32 member, f32 value) {
    if (value <= 0x0p0f) {
        if (side == 0) {
            BtlEvent_Raise(side, 0x4A);
            BtlEvent_Raise(1, 0x48);
        } else {
            BtlEvent_Raise(0, 0x48);
            BtlEvent_Raise(1, 0x4A);
        }
    }
    if (member == -1) {
        ({ __auto_type __r2l11 = (value); __auto_type __r2l12 = (BtlCtrl_GetActiveMember(side)); __auto_type __r2l13 = (side); BtlCtrl_LowerHp(__r2l13, __r2l12, __r2l11); });
    } else {
        BtlCtrl_LowerHp(side, member, value);
    }
}


void BtlFacade_AddGaugeC(s32 side, s32 member, s32 value) {
    if (member == -1) {
        ({ __auto_type __r2l14 = (value); __auto_type __r2l15 = (BtlCtrl_GetActiveMember(side)); __auto_type __r2l16 = (side); BtlCtrl_AddKi(__r2l16, __r2l15, __r2l14); });
    } else {
        BtlCtrl_AddKi(side, member, value);
    }
}


void BtlFacade_RaiseGaugeC(s32 side, s32 member, s32 value) {
    if (member == -1) {
        ({ __auto_type __r2l17 = (value); __auto_type __r2l18 = (BtlCtrl_GetActiveMember(side)); __auto_type __r2l19 = (side); BtlCtrl_RaiseKi(__r2l19, __r2l18, __r2l17); });
    } else {
        BtlCtrl_RaiseKi(side, member, value);
    }
}


void BtlFacade_LowerGaugeC(s32 side, s32 member, s32 value) {
    if (member == -1) {
        ({ __auto_type __r2l20 = (value); __auto_type __r2l21 = (BtlCtrl_GetActiveMember(side)); __auto_type __r2l22 = (side); BtlCtrl_LowerKi(__r2l22, __r2l21, __r2l20); });
    } else {
        BtlCtrl_LowerKi(side, member, value);
    }
}


void BtlFacade_AddGauge14(s32 side, s32 member, s32 value) {
    if (member == -1) {
        ({ __auto_type __r2l23 = (value); __auto_type __r2l24 = (BtlCtrl_GetActiveMember(side)); __auto_type __r2l25 = (side); BtlCtrl_AddBlast(__r2l25, __r2l24, __r2l23); });
    } else {
        BtlCtrl_AddBlast(side, member, value);
    }
}


void BtlFacade_RaiseGauge14(s32 side, s32 member, s32 value) {
    if (member == -1) {
        ({ __auto_type __r2l26 = (value); __auto_type __r2l27 = (BtlCtrl_GetActiveMember(side)); __auto_type __r2l28 = (side); BtlCtrl_RaiseBlast(__r2l28, __r2l27, __r2l26); });
    } else {
        BtlCtrl_RaiseBlast(side, member, value);
    }
}


void BtlFacade_LowerGauge14(s32 side, s32 member, s32 value) {
    if (member == -1) {
        ({ __auto_type __r2l29 = (value); __auto_type __r2l30 = (BtlCtrl_GetActiveMember(side)); __auto_type __r2l31 = (side); BtlCtrl_LowerBlast(__r2l31, __r2l30, __r2l29); });
    } else {
        BtlCtrl_LowerBlast(side, member, value);
    }
}


void BtlFacade_SetMaxPower(s32 side, s32 on) {
    BtlCtrl_SetMaxPower(side, on);
}


void BtlFacade_Transform(s32 side, s32 id) {
    if (BtlCtrl_Transform(side, id)) {
        BtlEvent_SetWaitOff(0);
    }
}


void BtlFacade_Fuse(s32 side, s32 id) {
    if (BtlCtrl_Fuse(side, id)) {
        BtlEvent_SetWaitOff(0);
    }
}


void BtlFacade_ChangeMember(s32 side, s32 member) {
    if (BtlCtrl_ChangeMember(side, member)) {
        BtlEvent_SetWaitOff(0);
    }
}


void BtlFacade_PulseCtrl10D(s32 side) {
    BtlFacade_ClearCtrl10D(side);
    BtlFacade_SetCtrl10D(side);
}


s32 BtlFacade_AreBothInterruptible(void) {
    if (BtlCtrl_IsInterruptible(0) && BtlCtrl_IsInterruptible(1)) {
        return 1;
    }
    return 0;
}


s32 BtlFacade_CanCharAct(s32 side) {
    return BtlCtrl_CanAct(side) != 0;
}


void BtlFacade_ForceAction01(s32 side, s32 arg) {
    BtlCtrl_ForceReaction(side == 0, 0);
    BtlCtrl_UseTechnique(side, arg != 0);
}


void BtlFacade_ForceAction23(s32 side, s32 arg) {
    BtlCtrl_ForceReaction(side == 0, 0);
    BtlCtrl_UseTechnique(side, arg == 0 ? 2 : 3);
}


void BtlFacade_ForceAction4(s32 side) {
    BtlCtrl_ForceReaction(side == 0, 0);
    BtlCtrl_UseTechnique(side, 4);
}


void BtlFacade_Nop(void) {
}


void BtlFacade_ForceBoth111(void) {
    s32 i;

    for (i = 0; i < 2; i++) {
        BtlCtrl_ForceFlag11x(i, 1);
    }
}


void BtlFacade_ForceBoth110(void) {
    s32 i;

    for (i = 0; i < 2; i++) {
        BtlCtrl_ForceFlag11x(i, 0);
    }
}


void BtlFacade_ForceActions(s32 arg0, s32 arg1) {
    s32 i;

    for (i = 0; i < 2; i++) {
        BtlCtrl_UseTechnique(i, i == 0 ? arg0 : arg1);
    }
}


s32 BtlFacade_CallSeqExtra(void) {
    BtlSeq_CallExtra();
    return 1;
}


s32 BtlFacade_CallSeqExtra2(void) {
    BtlSeq_CallExtra();
    return 1;
}


s32 BtlFacade_ResetSubClock(void) {
    BtlSeq_ResetSubClock();
    return 1;
}


void BtlFacade_SetEndCheckOff(s32 off) {
    BtlSeq_SetEndCheckOff(off);
}


s32 BtlFacade_GetEndCheckOff(void) {
    return BtlSeq_GetEndCheckOff();
}


void BtlFacade_RequestStageChange(void) {
    BtlStage_RequestChange();
}


void BtlFacade_SetFlag200(void) {
    Battle_GetWork()->flags |= 0x200;
}


void BtlFacade_ClearFlag200(void) {
    Battle_GetWork()->flags &= ~0x200;
}


void BtlFacade_SetResult(s32 kind) {
    switch (kind) {
    case 0:
        BattleResult_Set(2, 1);
        break;
    case 1:
        BattleResult_Set(1, 1);
        break;
    case 2:
        BattleResult_Set(2, 4);
        break;
    case 3:
        BattleResult_Set(1, 4);
        break;
    }
}


s32 BtlFacade_IsNotFinished(void) {
    return BtlSeq_IsFinish() == 0;
}


void BtlFacade_BeginInterrupt(void) {
    BtlEvent_BeginInterrupt();
}


void BtlFacade_EndInterrupt(void) {
    BtlEvent_EndInterrupt();
}


void BtlFacade_BeginWait(void) {
    BtlEvent_SetWaitOff(1);
}


s32 BtlFacade_IsWaitOff(void) {
    return BtlEvent_IsWaitOff();
}
