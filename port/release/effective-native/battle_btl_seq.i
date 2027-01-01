extern void BulmaTick(void),BulmaHide(void),BulmaEnd(void);extern int BulmaGuest(int),BulmaRotating(void);
extern int PortStages_GrandTournamentIsland(void);
extern int Grand_Count(void),Grand_CheckAlive(int);
# 1 "/src/src/battle/btl_seq.c"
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
# 1 "/src/src/battle/btl_seq.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/battle/btl_seq.c" 2
# 1 "include/battle/btl_seq.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/btl_seq.h" 2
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
# 6 "include/battle/btl_seq.h" 2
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
# 3 "/src/src/battle/btl_seq.c" 2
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
# 4 "/src/src/battle/btl_seq.c" 2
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
# 5 "/src/src/battle/btl_seq.c" 2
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
# 6 "/src/src/battle/btl_seq.c" 2
# 1 "include/sys/adx.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/adx.h" 2
# 1 "include/sys/file.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/file.h" 2
# 23 "include/sys/file.h"
typedef void * __ptr32 __uptr ADXF;
typedef void * __ptr32 __uptr ADXT_HN;


typedef struct AfsPartition {
               char * __ptr32 __uptr name;
               s32 infoSize;
               void * __ptr32 __uptr info;
} AfsPartition;


typedef struct AdxPlayer {
               char * __ptr32 __uptr label;
               s32 workSize;
               s32 reloadSct;
               void * __ptr32 __uptr work;
               ADXT_HN adxt;
} AdxPlayer;


typedef struct AdxDvdFsParam {
               char * __ptr32 __uptr rootDir;
               s32 unk4[4];
} AdxDvdFsParam;


typedef struct AdxFcacheParam {
               char * __ptr32 __uptr dirFile;
               s32 maxFiles;
               void * __ptr32 __uptr buf;
               s32 bufSize;
} AdxFcacheParam;





typedef struct FileReq {
               ListNode node;
               s32 flags;
               s32 id;
               s32 sectors;
               void * __ptr32 __uptr buf;
} FileReq;

enum {
    FILE_QUEUE_IDLE,
    FILE_QUEUE_OPEN,
    FILE_QUEUE_READ,
    FILE_QUEUE_WAIT,
    FILE_QUEUE_NEXT
};


typedef struct FileReqQueue {
               s32 state;
               ADXF adxf;
               List free;
               List pending;
               FileReq entries[32];
} FileReqQueue;

s32 Vsync_Handler(s32 cause);
void Vsync_InstallHandler(void);
void Vsync_Wait(u32 count);

void File_Init(void);
void File_InitAdx(void);
void File_LoadPartition1(void);
s32 File_LoadPartitionNw(s32 pt);
s32 File_IsPartitionLoaded(s32 pt);
s32 File_WaitPartition(s32 pt);
void File_WaitPartitionTimeout(s32 pt);

s32 Disc_Identify(void);
s32 Disc_GetDriveState(void);

void File_InitRequests(void);
s32 File_IsBusy(void);
s32 File_GetPendingCount(void);
void File_CancelRequests(void);

void Port_FileKeepRequestBuffer(void *buffer);

void *File_Request(s32 id, void *buf);
s32 File_UpdateRequests(void);
FileReqQueue *File_GetRequestQueue(void);

void *File_LoadSyncEx(s32 id, char *name, void *buf, s32 unused);
void *File_LoadSyncByName(char *name, void *buf, s32 unused);
void *File_LoadSync(s32 id, void *buf, s32 unused);
s32 File_GetSize(s32 id);
ADXF File_OpenById(s32 id);
void File_StartAdxById(ADXT_HN adxt, s32 id);
# 6 "include/sys/adx.h" 2


enum {
    ADX_CH_BGM,
    ADX_CH_MAP,
    ADX_CH_SE0,
    ADX_CH_SE1,
    ADX_CH_VOICE0,
    ADX_CH_VOICE1
};
# 39 "include/sys/adx.h"
typedef struct AdxSaveView {
                 u8 unk0[0x1608];
                 s32 flags;
                 u8 unk160C[0x16A4 - 0x160C];
                 s32 volume[3];
} AdxSaveView;

s32 Adx_CalcOutVol(s32 ch, s32 vol);
s32 Adx_ConvPan(s32 pan);
s32 Adx_CalcVolume(s32 ch, s32 vol);
s32 Adx_Stub265720(void);
void Adx_StopAll(void);
void Adx_PauseSeVoice(void);
void Adx_ResumeSeVoice(void);
void Adx_Play(s32 ch, s32 id, s32 vol, s32 pan);
void Adx_Stop(s32 ch);
void Adx_PlayPaused(s32 ch, s32 id, s32 vol, s32 pan);
void Adx_PlayFilePaused(s32 ch, char *fname, s32 vol, s32 pan);
void Adx_Resume(s32 ch);
void Adx_SetVolume(s32 ch, s32 vol);
s32 Adx_GetStat(s32 ch);
s32 Adx_IsStopped(s32 ch);
void Adx_SetPan(s32 ch, s32 pan0, s32 pan1);
void Adx_FadeOutStep(s32 ch);
void Adx_SetMono(s32 mono);

void Bgm_PlayEx(s32 id, s32 vol, s32 pan);
void Bgm_Play(s32 id);
void Bgm_Stop(void);
void Bgm_SetVolume(s32 vol);
s32 Bgm_GetStat(void);
s32 Bgm_IsStopped(void);
void Bgm_FadeOutStep(void);

void MapBgm_PlayEx(s32 id, s32 vol, s32 pan);
void MapBgm_Play(s32 id);
void MapBgm_Stop(void);
void MapBgm_SetVolume(s32 vol);
s32 MapBgm_GetStat(void);
s32 MapBgm_IsStopped(void);
void MapBgm_FadeOutStep(void);

void Voice_PlayCharaEx(s32 voice, s32 chara, s32 line, s32 vol, s32 pan);
void Voice_PlayChara(s32 voice, s32 chara, s32 line);
void Voice_Play(s32 voice, s32 id, s32 vol, s32 pan);
void Voice_PlayDefault(s32 voice, s32 id);
void Voice_PlayPaused(s32 voice, s32 id, s32 vol, s32 pan);
void Voice_PlayPausedDefault(s32 voice, s32 id);
void Voice_Resume(s32 voice);
void Voice_Stop(s32 voice);
s32 Voice_GetStat(s32 voice);
s32 Voice_IsStopped(s32 voice);
void Voice_FadeOutStep(s32 voice);

void StreamSe_Play(s32 se, s32 id, s32 vol, s32 pan);
void StreamSe_PlayDefault(s32 se, s32 id);
void StreamSe_PlayPaused(s32 se, s32 id, s32 vol, s32 pan);
void StreamSe_PlayPausedDefault(s32 se, s32 id);
void StreamSe_Resume(s32 se);
void StreamSe_Stop(s32 se);
s32 StreamSe_GetStat(s32 se);
s32 StreamSe_IsStopped(s32 se);
void StreamSe_FadeOutStep(s32 se);
# 7 "/src/src/battle/btl_seq.c" 2
# 1 "include/sys/pad.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/pad.h" 2
# 84 "include/sys/pad.h"
typedef struct Pad2SocketParam {
               u32 option;
               s32 port;
               s32 slot;
               s32 number;
               u8 name[16];
} Pad2SocketParam;


typedef struct Pad {
                u8 work[0x100];
                s32 socket;
                s32 state;
                s32 phase;
                u8 profile[4];
                s32 profileSize;
                u8 data[18];
                s32 dataSize;
                u16 vibData;
                u8 vibProfile[2];
                f32 left[2];
                f32 right[2];
                s32 unk140;
                s32 unk144;
                u32 held;
                u32 prev;
                u32 pressed;
                u32 repeat;
                s32 repeatTimer;
                u32 repeatLast;
                f32 vibPower;
                s32 vibSmall;
                u8 unk168[0x18];
                s32 status;
                s32 lastStatus;
                u32 gameHeld;
                u32 gamePressed;
                u32 gameRepeat;
                s32 gameRepeatTimer;
                u32 gameRepeatLast;
                s32 repeatDelay;
                s32 repeatInterval;
                f32 gameLeft[2];
                f32 gameRight[2];
                u8 unk1B4[0xC];
} __attribute__((aligned(16))) Pad;

extern Pad gPad[2];




extern Pad gPortPad[2];
Pad *Port_Pad(s32 pad);


void Pad_Init(void);
void Pad_Stub0(void);
void Pad_Stub1(void);
void Pad_Stub2(void);
void Pad_Stub3(void);
void Pad_Update(void);
s32 Pad_IsHeld(s32 pad, u32 mask);
s32 Pad_IsPressed(s32 pad, u32 mask);
s32 Pad_IsRepeat(s32 pad, u32 mask);
void Pad_GetSticks(s32 pad, f32 *left, f32 *right);
void Pad_AddVibration(s32 pad, s32 small, f32 power);
s32 Pad_GetVibProfile(s32 pad);
void Pad_SendActuator(s32 pad);
void Pad_Reset(s32 pad);
s32 Pad_IsDigitalOnly(s32 pad);
s32 Pad_TestMask(s32 pad, u32 bits, u32 mask);
f32 Pad_StickToFloat(u8 raw, s32 deadzone);
# 8 "/src/src/battle/btl_seq.c" 2

unsigned Port_StoryPresentationClock(void){extern unsigned long long SDL_GetTicks(void);return (unsigned)SDL_GetTicks();}
int Port_StoryPresentationInput(void){return gPad[0].gamePressed;}
# 27 "/src/src/battle/btl_seq.c"
extern f32 gBtlTextAlpha;
extern u64 * __ptr32 __uptr gSaveData;

extern BtlTextWork *BtlMenu_GetWork(void);
extern u16 *BtlMenu_GetScript(void);
extern u16 *BtlMenu_GetScript2(void);
extern u16 *BtlText_NextLine(u16 *line);
extern void BtlText_PutScissor(void *pkt, s32 x0, s32 y0, s32 x1, s32 y1);
extern void BtlText_PutSprite(void *pkt, s32 x0, s32 y0, s32 x1, s32 y1, s32 u, s32 v, s32 w, s32 h, u32 color, s32 part);
extern s32 BtlCtrl_TestMemberUnk70(s32 side);
extern s32 Font_GetCmdCount(void);
extern void Font_Flush(s32 font);
extern s32 Font_GetGlyphHeight(void);
extern f32 Font_FitScale(u16 *str, s32 width);
extern void Font_PrintAt(s32 x, s32 y, u16 *str);
extern void Font_PushStyle(void);
extern void Font_PopStyle(void);
extern void Font_SetScale(f32 a);
extern void Font_SetScaleXY(f32 sx, f32 sy);
extern void Font_GetScaleXY(f32 *sx, f32 *sy);
extern void Font_SetClip(s32 x0, s32 y0, s32 x1, s32 y1);
extern void Font_SetAlign(s32 align);
extern void Font_SetFlags(s32 a);
extern void Font_SetShadowMode(s32 a);
extern void Font_SetColorRGBA(s32 r, s32 g, s32 b, s32 a);
extern void Font_SetColor2RGBA(s32 r, s32 g, s32 b, s32 a);
extern void Font_SetShadowColorRGBA(s32 r, s32 g, s32 b, s32 a);
extern s32 FontIcon_GetPadTagSize(u16 *str);
extern s32 Battle_IsSplitScreen(void);



void BtlText_DrawPart(void *pkt, s32 x, s32 y, s32 w, s32 h, s32 part) {
    BtlText_PutSprite(pkt, x, y, x + w, y + h, 0, 0, w, h < 0 ? -h : h, 0x80808080, part);
}


void BtlText_DrawPageIcon(void *pkt, s32 x, s32 y, u16 digit) {
    s32 w = Font_GetGlyphHeight();
    s32 idx = digit - '0';
    s32 part = 0;

    w *= 20;
    switch (idx) {
    case 0:
        part = 0;
        break;
    case 1:
        part = 1;
        break;
    case 2:
        part = 2;
        break;
    case 3:
        part = 3;
        break;
    case 4:
        part = 4;
        break;
    case 5:
        part = 5;
        break;
    case 6:
        part = 6;
        break;
    case 7:
    case 8:
        part = 7;
        break;
    }
    BtlText_DrawPart(pkt, x, y, w, 0x20, part + 7);
}
static s32 BtlText_IsLineDimmed(s32 page, s32 entry, s32 side);


s32 BtlText_CheckLineMask(u16 * __ptr32 __uptr *cursor, s32 side) {
    BtlTextWork * __ptr32 __uptr work = BtlMenu_GetWork();
    u16 * __ptr32 __uptr p = *cursor;
    u32 mask = 0;
    s32 shift;

    switch (p[1]) {
    case 'F':
        mask = 0xF;
        break;
    case '1':
        mask = 1;
        break;
    case '2':
        mask = 2;
        break;
    case '4':
        mask = 4;
        break;
    case '8':
        mask = 8;
        break;
    case 'E':
        mask = 0xE;
        break;
    case 'D':
        mask = 0xD;
        break;
    case 'B':
        mask = 0xB;
        break;
    case '7':
        mask = 7;
        break;
    }
    p += 2;
    shift = work->unk10;
    *cursor = p;
    return (mask >> shift) & 1;
}


s32 BtlText_CheckUnlock(u16 * __ptr32 __uptr *cursor) {
    BtlTextWork * __ptr32 __uptr work = BtlMenu_GetWork();
    s32 ret = 1;
    u16 * __ptr32 __uptr p = *cursor;

    if (p[0] == '&') {
        s32 id = (p[1] - '0') * 100;

        id += (p[2] - '0') * 10;
        id += p[3] - '0';

        p += 4;
        if (id == 0x56) {
            if (BtlCtrl_TestMemberUnk70(work->side) != 0) {
                ret = 0;
            }
        } else {
            ret = (gSaveData[0xC10 / 8 + id / 64] >> (id % 64)) & 1;
        }
    }
    *cursor = p;
    return ret;
}



static s32 BtlText_IsLineDimmed(s32 page, s32 entry, s32 side) {
    return 0;
}
# 182 "/src/src/battle/btl_seq.c"
void BtlText_DrawList(void *pkt, s32 x0, s32 x1, s32 y0, s32 y1, s32 mode) {
    s32 icon[3];
    u16 * __ptr32 __uptr p;
    f32 sx;
    f32 sy;
    BtlTextWork * __ptr32 __uptr work;
    s32 side;
    s32 lineH;
    s32 go;
    s32 page;
    s32 entry;
    s32 y;
    BtlTextList * __ptr32 __uptr list;
    f32 fit;
    s32 tag;
    u16 * __ptr32 __uptr line;
    s32 h;

    work = BtlMenu_GetWork();
    go = 1;
    page = -1;
    side = work->side;
    y = y0;
    entry = 0;
    list = &work->list[side];
    p = BtlMenu_GetScript();
    lineH = Font_GetGlyphHeight() * 20;
    if (p == 0) {
        return;
    }
    if (mode == 0) {
        y -= list->scroll[list->page] * 28;
    }
    Font_PushStyle();
    Font_SetFlags(1);
    Font_SetScaleXY(0x800000p-23f, 0x800000p-23f);
    Battle_IsSplitScreen();
    Font_SetShadowMode(2);
    Font_SetColorRGBA(0xFF, 0xFF, 0xFF, 0x80);
    Font_SetShadowColorRGBA(0, 0x10, 0x10, 0x40);
    if (mode == 0) {
        Font_SetClip(x0, y0, x1, y1);
        BtlText_PutScissor(pkt, x0, y0, x1, y1);
    } else {
        Font_SetClip(x0, y0 - 7, x1, y1 + 7);
        BtlText_PutScissor(pkt, x0, y0 - 7, x1, y1 + 7);
    }
    p += 1;
    while (go && *p != 0) {
        if (BtlText_CheckLineMask(&p, side) == 0) {
            p = BtlText_NextLine(p);
            continue;
        }
        if (BtlText_CheckUnlock(&p) == 0) {
            gBtlTextAlpha = 0x800000p-24f;
        }
        line = p;
        tag = *line;
        switch (tag) {
        case '$':
            page = line[1] - '0';
            entry = -1;
            break;
        case '*':
            entry++;
            break;
        }
        if (tag != '@' && page != list->page) {
            p = BtlText_NextLine(line);
            continue;
        }
        if (tag != '$' && BtlText_IsLineDimmed(page, entry, side) != 0) {
            gBtlTextAlpha = 0x800000p-24f;
        }
        if (mode == 0) {
            switch (tag) {
            case '$':
                Font_PushStyle();
                BtlText_PutScissor(pkt, 0, 0, 0x1FF, 0x1BF);
                Font_SetClip(0, 0, 0x1FF, 0x1BF);
                Font_SetColorRGBA(0xFF, 0xFF, 0xFF, 0x80);
                Font_SetShadowColorRGBA(0x56, 0x3D, 0x39, 0x80);
                Font_PrintAt(x0 + 0x1E, y0 - 0x22, p + 2);
                BtlText_DrawPageIcon(pkt, x0, y0 - 0x28, p[1]);
                BtlText_PutScissor(pkt, x0, y0, x1, y1);
                Font_PopStyle();
                break;
            case '*':
                if (y0 < y + 0x20 && y < y1) {
                    icon[0] = p[1] - '0';
                    icon[1] = p[2] - '0';
                    icon[2] = p[3] - '0';
                    if (entry == list->cursor[list->page]) {
                        Font_SetColorRGBA(((u8)(u32)(gBtlTextAlpha * 0xff0000p-16f)), ((u8)(u32)(gBtlTextAlpha * 0xf70000p-16f)), ((u8)(u32)(gBtlTextAlpha * 0xf00000p-20f)), 0x80);
                        Font_SetShadowColorRGBA(((u8)(u32)(gBtlTextAlpha * 0xe00000p-19f)), ((u8)(u32)(gBtlTextAlpha * 0x800000p-18f)), ((u8)(u32)(gBtlTextAlpha * 0xa80000p-19f)), 0x40);
                    } else {
                        Font_SetColorRGBA(((u8)(u32)(gBtlTextAlpha * 0xff0000p-16f)), ((u8)(u32)(gBtlTextAlpha * 0xff0000p-16f)), ((u8)(u32)(gBtlTextAlpha * 0xff0000p-16f)), 0x80);
                        Font_SetShadowColorRGBA(((u8)(u32)(gBtlTextAlpha * 0x800000p-18f)), ((u8)(u32)(gBtlTextAlpha * 0xac0000p-18f)), ((u8)(u32)(gBtlTextAlpha * 0xbc0000p-17f)), 0x40);
                    }
                    fit = Font_FitScale(p + 2, (x1 - x0) - 0x44);
                    if (fit < 0x800000p-23f) {
                        Font_PushStyle();
                        Font_GetScaleXY(&sx, &sy);
                        Font_SetScaleXY(sx * fit, sy);
                        Font_PrintAt(x0 + 0xF, y + 3, p + 4);
                        Font_PopStyle();
                    } else {
                        Font_PrintAt(x0 + 0xF, y + 3, p + 4);
                    }
                    h = lineH - 2;
                    if (entry == list->cursor[list->page]) {
                        BtlText_DrawPart(pkt, x0 - 1, y, h, 0x1F, 0x11);
                    } else {
                        BtlText_DrawPart(pkt, x0 - 1, y, h, 0x1F, 0x10);
                    }
                    if (icon[0] > 0) {
                        BtlText_DrawPart(pkt, x1 - 0x35, y - 5, h, 0x1F, 0x13);
                    }
                    if (icon[1] > 0) {
                        BtlText_DrawPart(pkt, x1 - 0x20, y - 5, h, 0x1F, icon[1] + 0x1C);
                    }
                    if (icon[2] > 0) {
                        BtlText_DrawPart(pkt, x1 - 0x20, y - 5, h, 0x1F, icon[2] + 0x13);
                    }
                }
                y += 0x1C;
                break;
            case '@':
                go = 0;
                break;
            }
        } else {
            switch (tag) {
            case '%':
                switch (line[1]) {
                case '0':
                    if (entry != list->cursor[list->page]) {
                        break;
                    }
                    Font_SetColorRGBA(((u8)(u32)(gBtlTextAlpha * 0xaa0000p-16f)), ((u8)(u32)(gBtlTextAlpha * 0xd70000p-16f)), ((u8)(u32)(gBtlTextAlpha * 0xff0000p-16f)), 0x80);
                    Font_SetShadowColorRGBA(((u8)(u32)(gBtlTextAlpha * 0xac0000p-18f)), ((u8)(u32)(gBtlTextAlpha * 0xd80000p-18f)), ((u8)(u32)(gBtlTextAlpha * 0x800000p-17f)), 0x40);
                    fit = Font_FitScale(p + 2, (x1 - x0) - 0x1E);
                    if (fit < 0x800000p-23f) {
                        Font_PushStyle();
                        Font_GetScaleXY(&sx, &sy);
                        Font_SetScaleXY(sx * fit, sy);
                        Font_PrintAt(x0 + 0xF, y + 3, p + 2);
                        Font_PopStyle();
                    } else {
                        Font_PrintAt(x0 + 0xF, y + 3, p + 2);
                    }
                    y += 0x1C;
                    break;
                case '1':
                    if (entry != list->cursor[list->page]) {
                        break;
                    }
                    Font_SetColorRGBA(((u8)(u32)(gBtlTextAlpha * 0xef0000p-16f)), ((u8)(u32)(gBtlTextAlpha * 0xb20000p-17f)), ((u8)(u32)(gBtlTextAlpha * 0xb20000p-17f)), 0x80);
                    Font_SetShadowColorRGBA(((u8)(u32)(gBtlTextAlpha * 0x800000p-17f)), ((u8)(u32)(gBtlTextAlpha * 0x880000p-19f)), ((u8)(u32)(gBtlTextAlpha * 0x0p0f)), 0x40);
                    fit = Font_FitScale(p + 2, (x1 - x0) - 0x1E);
                    if (fit < 0x800000p-23f) {
                        Font_PushStyle();
                        Font_GetScaleXY(&sx, &sy);
                        Font_SetScaleXY(sx * fit, sy);
                        Font_PrintAt(x0 + 0xF, y + 3, p + 2);
                        Font_PopStyle();
                    } else {
                        Font_PrintAt(x0 + 0xF, y + 3, p + 2);
                    }
                    y += 0x1C;
                    break;
                }
                break;
            case '#':
                if (entry == list->cursor[list->page]) {
                    Font_SetColor2RGBA(((u8)(u32)(gBtlTextAlpha * 0x800000p-16f)), ((u8)(u32)(gBtlTextAlpha * 0x800000p-16f)), ((u8)(u32)(gBtlTextAlpha * 0x800000p-16f)), 0x80);
                    Font_PrintAt(x0 + 0xF, y, p + 1);
                    y += 0x1C;
                    Font_SetColor2RGBA(0x80, 0x80, 0x80, 0x80);
                    if (work->unk10 == 1) {
                        if (FontIcon_GetPadTagSize(p + 1) > 0x20) {
                            y += 0x14;
                        }
                    }
                }
                break;
            case '@':
                go = 0;
                break;
            }
        }
        gBtlTextAlpha = 0x800000p-23f;
        p = BtlText_NextLine(p);
    }
    Font_PopStyle();
    BtlText_PutScissor(pkt, 0, 0, 0x1FF, 0x1BF);
}
# 389 "/src/src/battle/btl_seq.c"
void BtlText_DrawScrollBar(void *pkt, s32 unused, s32 x, s32 y0, s32 y1) {
    s32 visible = 7;
    BtlTextWork * __ptr32 __uptr work = BtlMenu_GetWork();
    BtlTextList * __ptr32 __uptr list = &work->list[work->side];
    s32 h = y1 - y0;
    s32 half = h / 2;
    s32 count = list->count[list->page];
    s32 scroll = list->cursor[list->page];
    s32 over;
    s32 len;

    BtlText_DrawPart(pkt, x, y0, 9, h - half, 5);
    BtlText_DrawPart(pkt, x, y1, 9, -half, 5);
    y0 += 2;
    x += 2;
    y1 -= 2;
    over = visible < count;
    count--;
    if (count < 0) {
        count = 0;
    }
    len = y1 - y0;
    if (over) {
        f32 unit = (f32)len / (f32)(count + 7);

        y0 += (s32)((f32)scroll * unit);
        y1 = y0 + (s32)(unit * (f32)visible);
    }
    h = y0;
    h = y1 - h;
    half = h / 2;
    BtlText_DrawPart(pkt, x, y0 - 0x1B, 5, h - half + 0x1B, 6);
    BtlText_DrawPart(pkt, x, y1 + 0x1B, 5, -(half + 0x1B), 6);
}


void BtlText_CountEntries(void) {
    u16 * __ptr32 __uptr p;
    s32 go = 1;
    s32 page = -1;
    BtlTextWork * __ptr32 __uptr work = BtlMenu_GetWork();
    s32 side = work->side;
    BtlTextList * __ptr32 __uptr list = &work->list[side];
    s32 i;

    p = BtlMenu_GetScript();
    if (p == 0) {
        return;
    }
    list->pages = 0;
    for (i = 9; i >= 0; i--) {
        list->count[i] = 0;
    }
    p += 1;
    while (go && *p != 0) {
        s32 tag;

        if (BtlText_CheckLineMask(&p, side) == 0) {
            p = BtlText_NextLine(p);
            continue;
        }
        BtlText_CheckUnlock(&p);
        tag = *p;
        if (tag == '$') {
            page = p[1] - '0';
        }
        switch (tag) {
        case '$':
            list->pages++;
            break;
        case '*':
            list->count[page]++;
            break;
        case '@':
            go = 0;
            break;
        }
        p = BtlText_NextLine(p);
    }
}



u16 *BtlText_FindEntry(s32 n) {
    u16 * __ptr32 __uptr p;
    s32 go = 1;
    u16 * __ptr32 __uptr ret = 0;


    p = BtlMenu_GetScript2();
    if (p == 0) {
        return;
    }
    p += 1;
    while (go && *p != 0) {
        p += 2;
        BtlText_CheckUnlock(&p);
        switch (*p) {
        case '*':
            if (n <= 0) {
                ret = p + 4;
                go = 0;
            }
            n--;
            break;
        case '@':
            go = 0;
            break;
        }
        p = BtlText_NextLine(p);
    }
    return ret;
}


void BtlText_DrawEntryName(s32 x, s32 y, s32 n, s32 align, f32 alpha) {
    u16 * __ptr32 __uptr str = BtlText_FindEntry(n);

    if (str != 0) {
        s32 font = Font_GetCmdCount();

        Font_PushStyle();
        Font_SetFlags(1);
        Font_SetScale(0xe66666p-24f);
        Font_SetScaleXY(0xf33333p-24f, 0x800000p-23f);
        Font_SetColorRGBA(0xFF, 0xFF, 0xFF, (u8)(u32)(alpha * 0x800000p-16f));
        Font_SetShadowMode(2);
        Font_SetShadowColorRGBA(0x20, 0x20, 0xFF, (u8)(u32)(alpha * 0x800000p-17f));
        switch (align) {
        case 0:
            Font_SetAlign(0);
            break;
        case 1:
            Font_SetAlign(2);
            break;
        default:
            Font_SetAlign(1);
            break;
        }
        Font_PrintAt(x, y, str);
        Font_PopStyle();
        Font_Flush(font);
    }
}
# 551 "/src/src/battle/btl_seq.c"
extern void *memset(void *dst, s32 c, u32 n);
extern s32 Port_Rand(void);


typedef struct BtlSeqObj {
                u8 unk0[0xC];
                s32 chara;
                u8 unk10[0x93C - 0x10];
                u8 * __ptr32 __uptr talkTbl;
} BtlSeqObj;

extern void BtlFacade_SetCtrl10D(s32 side);
extern BtlSeqObj *BtlObj_Get(s32 idx);
extern void BtlObj_SetSubState(BtlSeqObj *obj, s32 a, s32 line);
extern void BtlCtrl_StartEntrance(s32 side);
extern void BtlCtrl_EndEntrance(s32 side);
extern void BtlCtrl_StartWinPose(s32 side);
extern void BtlCtrl_StartLosePose(s32 side);
extern s32 BtlCtrl_IsPoseReached(s32 side);
extern void DemoCam_PlayObjAnim(s32 side, s32 cut);
extern void DemoCam_SetScaleHeight(s32 a);
extern s32 DemoCam_PlayStageAnim(s32 cut);
extern s32 DemoCam_IsActive(void);
extern s32 DemoCam_IsInUse(void);
extern void DemoCam_Stop(void);
extern void ScrXfade_RequestCapture(void);
extern void ScrXfade_Start(s32 a, f32 seconds);
extern s32 BtlScript_IsEventRunning(void);
extern void BtlScript_AbortEvents(void);
extern u8 *BtlScript_GetCurrentEvent(void);
extern void HudNotice_Show(s32 id);
extern s32 BtlCharApi_AnyHasFlag128(void);
extern s32 BtlCharApi_HasMemberUnk70(s32 side);
extern s32 BtlCtrl_TestFlag7(s32 side);
extern s32 BtlCtrl_IsTeamDead(s32 side);
extern s32 BtlPause_GetPadCount(void);
extern void BtlPause_SetPad(s32 pad);
extern s32 BtlPause_GetMenuPad(void);
extern s32 BtlPause_GetPad(void);
extern s32 PauseMenu_Update(s32 a, s32 b);

extern int Port_NetActive(void);
extern int Port_NetMe(void);
extern s32 gPortSeSilent;
extern void PauseMenu_Reset(void);
# 1 "port/include/mod_story_scene.inc" 1
# 1 "port/include/mod_terrain_bridge.h" 1


# 1 "port/include/mod_terrain_dynamic.h" 1
# 17 "port/include/mod_terrain_dynamic.h"
# 1 "/usr/x86_64-w64-mingw32/include/math.h" 1 3
# 11 "/usr/x86_64-w64-mingw32/include/math.h" 3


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
# 14 "/usr/x86_64-w64-mingw32/include/math.h" 2 3

struct _exception;

#pragma pack(push,8)
# 119 "/usr/x86_64-w64-mingw32/include/math.h" 3
  typedef union __mingw_dbl_type_t {
    double x;
    unsigned long long val;
    __extension__ struct {
      unsigned int low, high;
    } lh;
  } __mingw_dbl_type_t;

  typedef union __mingw_flt_type_t {
    float x;
    unsigned int val;
  } __mingw_flt_type_t;

  typedef union __mingw_ldbl_type_t
  {
    long double x;
    __extension__ struct {
      unsigned int low, high;
      int sign_exponent : 16;
      int res1 : 16;
      int res0 : 32;
    } lh;
  } __mingw_ldbl_type_t;




  extern double * __imp__HUGE;
# 158 "/usr/x86_64-w64-mingw32/include/math.h" 3
  struct _exception {
    int type;
    const char *name;
    double arg1;
    double arg2;
    double retval;
  };

  void __mingw_raise_matherr (int typ, const char *name, double a1, double a2,
         double rslt);
  void __mingw_setusermatherr (int (__cdecl *)(struct _exception *));
  __attribute__ ((__dllimport__)) void __setusermatherr(int (__cdecl *)(struct _exception *));



  double __cdecl sin(double _X);
  double __cdecl cos(double _X);
  double __cdecl tan(double _X);
  double __cdecl sinh(double _X);
  double __cdecl cosh(double _X);
  double __cdecl tanh(double _X);
  double __cdecl asin(double _X);
  double __cdecl acos(double _X);
  double __cdecl atan(double _X);
  double __cdecl atan2(double _Y,double _X);
  double __cdecl exp(double _X);
  double __cdecl log(double _X);
  double __cdecl log10(double _X);
  double __cdecl Port_pow(double _X,double _Y);
  double __cdecl sqrt(double _X);
  double __cdecl ceil(double _X);
  double __cdecl floor(double _X);


  extern float __cdecl Port_fabsf (float x);
  extern long double __cdecl fabsl (long double);
  extern double __cdecl fabs (double _X);
# 233 "/usr/x86_64-w64-mingw32/include/math.h" 3
  double __cdecl ldexp(double _X,int _Y);
  double __cdecl frexp(double _X,int *_Y);
  double __cdecl modf(double _X,double *_Y);
  double __cdecl fmod(double _X,double _Y);

  void __cdecl sincos (double __x, double *p_sin, double *p_cos);
  void __cdecl sincosl (long double __x, long double *p_sin, long double *p_cos);
  void __cdecl sincosf (float __x, float *p_sin, float *p_cos);



  int __cdecl abs(int _X);
  long __cdecl labs(long _X);



  double __cdecl atof(const char *_String);
  double __cdecl _atof_l(const char *_String,_locale_t _Locale);
# 260 "/usr/x86_64-w64-mingw32/include/math.h" 3
  struct _complex {
    double x;
    double y;
  };


  double __cdecl _cabs(struct _complex _ComplexA);
  double __cdecl _hypot(double _X,double _Y);
  __attribute__ ((__dllimport__)) double __cdecl _j0(double _X);
  __attribute__ ((__dllimport__)) double __cdecl _j1(double _X);
  __attribute__ ((__dllimport__)) double __cdecl _jn(int _X,double _Y);
  __attribute__ ((__dllimport__)) double __cdecl _y0(double _X);
  __attribute__ ((__dllimport__)) double __cdecl _y1(double _X);
  __attribute__ ((__dllimport__)) double __cdecl _yn(int _X,double _Y);


  __attribute__ ((__dllimport__)) int __cdecl _matherr (struct _exception *);
# 287 "/usr/x86_64-w64-mingw32/include/math.h" 3
  __attribute__ ((__dllimport__)) double __cdecl _chgsign (double _X);
  __attribute__ ((__dllimport__)) double __cdecl _copysign (double _Number,double _Sign);
  __attribute__ ((__dllimport__)) double __cdecl _logb (double);
  __attribute__ ((__dllimport__)) double __cdecl _nextafter (double, double);
  __attribute__ ((__dllimport__)) double __cdecl _scalb (double, long);
  __attribute__ ((__dllimport__)) int __cdecl _finite (double);
  __attribute__ ((__dllimport__)) int __cdecl _fpclass (double);
  __attribute__ ((__dllimport__)) int __cdecl _isnan (double);






__attribute__ ((__dllimport__)) double __cdecl j0 (double) ;
__attribute__ ((__dllimport__)) double __cdecl j1 (double) ;
__attribute__ ((__dllimport__)) double __cdecl jn (int, double) ;
__attribute__ ((__dllimport__)) double __cdecl y0 (double) ;
__attribute__ ((__dllimport__)) double __cdecl y1 (double) ;
__attribute__ ((__dllimport__)) double __cdecl yn (int, double) ;

__attribute__ ((__dllimport__)) double __cdecl chgsign (double);
# 317 "/usr/x86_64-w64-mingw32/include/math.h" 3
  __attribute__ ((__dllimport__)) int __cdecl finite (double);
  __attribute__ ((__dllimport__)) int __cdecl fpclass (double);
# 362 "/usr/x86_64-w64-mingw32/include/math.h" 3
typedef float float_t;
typedef double double_t;
# 397 "/usr/x86_64-w64-mingw32/include/math.h" 3
  extern int __cdecl __fpclassifyl (long double);
  extern int __cdecl __fpclassifyf (float);
  extern int __cdecl __fpclassify (double);
# 510 "/usr/x86_64-w64-mingw32/include/math.h" 3
  extern int __cdecl __isnan (double);
  extern int __cdecl __isnanf (float);
  extern int __cdecl __isnanl (long double);
# 597 "/usr/x86_64-w64-mingw32/include/math.h" 3
  extern int __cdecl __signbit (double);
  extern int __cdecl __signbitf (float);
  extern int __cdecl __signbitl (long double);
# 654 "/usr/x86_64-w64-mingw32/include/math.h" 3
  extern float __cdecl Port_sinf(float _X);
  extern long double __cdecl sinl(long double);

  extern float __cdecl Port_cosf(float _X);
  extern long double __cdecl cosl(long double);

  extern float __cdecl Port_tanf(float _X);
  extern long double __cdecl tanl(long double);
  extern float __cdecl Port_asinf(float _X);
  extern long double __cdecl asinl(long double);

  extern float __cdecl Port_acosf (float);
  extern long double __cdecl acosl (long double);

  extern float __cdecl Port_atanf (float);
  extern long double __cdecl atanl (long double);

  extern float __cdecl Port_atan2f (float, float);
  extern long double __cdecl atan2l (long double, long double);


  extern float __cdecl sinhf(float _X);



  extern long double __cdecl sinhl(long double);

  extern float __cdecl coshf(float _X);



  extern long double __cdecl coshl(long double);

  extern float __cdecl tanhf(float _X);



  extern long double __cdecl tanhl(long double);



  extern double __cdecl acosh (double);
  extern float __cdecl acoshf (float);
  extern long double __cdecl acoshl (long double);


  extern double __cdecl asinh (double);
  extern float __cdecl asinhf (float);
  extern long double __cdecl asinhl (long double);


  extern double __cdecl atanh (double);
  extern float __cdecl atanhf (float);
  extern long double __cdecl atanhl (long double);



  extern float __cdecl Port_expf(float _X);



  extern long double __cdecl expl(long double);


  extern double __cdecl exp2(double);
  extern float __cdecl exp2f(float);
  extern long double __cdecl exp2l(long double);



  extern double __cdecl expm1(double);
  extern float __cdecl expm1f(float);
  extern long double __cdecl expm1l(long double);


  extern float frexpf(float _X,int *_Y);



  extern long double __cdecl frexpl(long double,int *);




  extern int __cdecl ilogb (double);
  extern int __cdecl ilogbf (float);
  extern int __cdecl ilogbl (long double);


  extern float __cdecl ldexpf(float _X,int _Y);



  extern long double __cdecl ldexpl (long double, int);


  extern float __cdecl Port_logf (float);
  extern long double __cdecl logl(long double);


  extern float __cdecl log10f (float);
  extern long double __cdecl log10l(long double);


  extern double __cdecl log1p(double);
  extern float __cdecl log1pf(float);
  extern long double __cdecl log1pl(long double);


  extern double __cdecl log2 (double);
  extern float __cdecl log2f (float);
  extern long double __cdecl log2l (long double);


  extern double __cdecl logb (double);
  extern float __cdecl logbf (float);
  extern long double __cdecl logbl (long double);
# 857 "/usr/x86_64-w64-mingw32/include/math.h" 3
  extern float __cdecl modff (float, float*);
  extern long double __cdecl modfl (long double, long double*);


  extern double __cdecl scalbn (double, int);
  extern float __cdecl scalbnf (float, int);
  extern long double __cdecl scalbnl (long double, int);

  extern double __cdecl scalbln (double, long);
  extern float __cdecl scalblnf (float, long);
  extern long double __cdecl scalblnl (long double, long);



  extern double __cdecl cbrt (double);
  extern float __cdecl cbrtf (float);
  extern long double __cdecl cbrtl (long double);


  extern double __cdecl hypot (double, double) ;
  extern float __cdecl hypotf (float x, float y);



  extern long double __cdecl hypotl (long double, long double);


  extern float __cdecl Port_powf(float _X,float _Y);



  extern long double __cdecl powl (long double, long double);


  extern float __cdecl Port_sqrtf (float);
  extern long double sqrtl(long double);


  extern double __cdecl erf (double);
  extern float __cdecl erff (float);
  extern long double __cdecl erfl (long double);


  extern double __cdecl erfc (double);
  extern float __cdecl erfcf (float);
  extern long double __cdecl erfcl (long double);


  extern double __cdecl lgamma (double);
  extern float __cdecl lgammaf (float);
  extern long double __cdecl lgammal (long double);

  extern int signgam;


  extern double __cdecl tgamma (double);
  extern float __cdecl tgammaf (float);
  extern long double __cdecl tgammal (long double);


  extern float __cdecl Port_ceilf (float);
  extern long double __cdecl ceill (long double);


  extern float __cdecl Port_floorf (float);
  extern long double __cdecl floorl (long double);


  extern double __cdecl nearbyint ( double);
  extern float __cdecl nearbyintf (float);
  extern long double __cdecl nearbyintl (long double);



extern double __cdecl rint (double);
extern float __cdecl rintf (float);
extern long double __cdecl rintl (long double);


extern long __cdecl lrint (double);
extern long __cdecl lrintf (float);
extern long __cdecl lrintl (long double);

__extension__ long long __cdecl llrint (double);
__extension__ long long __cdecl llrintf (float);
__extension__ long long __cdecl llrintl (long double);
# 1024 "/usr/x86_64-w64-mingw32/include/math.h" 3
  extern double __cdecl round (double);
  extern float __cdecl roundf (float);
  extern long double __cdecl roundl (long double);


  extern long __cdecl lround (double);
  extern long __cdecl lroundf (float);
  extern long __cdecl lroundl (long double);
  __extension__ long long __cdecl llround (double);
  __extension__ long long __cdecl llroundf (float);
  __extension__ long long __cdecl llroundl (long double);



  extern double __cdecl trunc (double);
  extern float __cdecl truncf (float);
  extern long double __cdecl truncl (long double);


  extern float __cdecl Port_fmodf (float, float);
  extern long double __cdecl fmodl (long double, long double);


  extern double __cdecl remainder (double, double);
  extern float __cdecl remainderf (float, float);
  extern long double __cdecl remainderl (long double, long double);


  extern double __cdecl remquo(double, double, int *);
  extern float __cdecl remquof(float, float, int *);
  extern long double __cdecl remquol(long double, long double, int *);


  extern double __cdecl copysign (double, double);
  extern float __cdecl copysignf (float, float);
  extern long double __cdecl copysignl (long double, long double);
# 1081 "/usr/x86_64-w64-mingw32/include/math.h" 3
  extern double __cdecl nan(const char *tagp);
  extern float __cdecl nanf(const char *tagp);
  extern long double __cdecl nanl(const char *tagp);
# 1092 "/usr/x86_64-w64-mingw32/include/math.h" 3
  extern double __cdecl nextafter (double, double);
  extern float __cdecl nextafterf (float, float);
  extern long double __cdecl nextafterl (long double, long double);


  extern double __cdecl nexttoward (double, long double);
  extern float __cdecl nexttowardf (float, long double);
  extern long double __cdecl nexttowardl (long double, long double);



  extern double __cdecl fdim (double x, double y);
  extern float __cdecl fdimf (float x, float y);
  extern long double __cdecl fdiml (long double x, long double y);







  extern double __cdecl fmax (double, double);
  extern float __cdecl fmaxf (float, float);
  extern long double __cdecl fmaxl (long double, long double);


  extern double __cdecl fmin (double, double);
  extern float __cdecl fminf (float, float);
  extern long double __cdecl fminl (long double, long double);



  extern double __cdecl fma (double, double, double);
  extern float __cdecl fmaf (float, float, float);
  extern long double __cdecl fmal (long double, long double, long double);
# 1175 "/usr/x86_64-w64-mingw32/include/math.h" 3
   __attribute__ ((__dllimport__)) float __cdecl _copysignf (float _Number,float _Sign);
   __attribute__ ((__dllimport__)) float __cdecl _chgsignf (float _X);
   __attribute__ ((__dllimport__)) float __cdecl _logbf(float _X);
   __attribute__ ((__dllimport__)) float __cdecl _nextafterf(float _X,float _Y);
   __attribute__ ((__dllimport__)) int __cdecl _finitef(float _X);
   __attribute__ ((__dllimport__)) int __cdecl _isnanf(float _X);
   __attribute__ ((__dllimport__)) int __cdecl _fpclassf(float _X);



   extern long double __cdecl _chgsignl (long double);
# 1575 "/usr/x86_64-w64-mingw32/include/math.h" 3
#pragma pack(pop)
# 18 "port/include/mod_terrain_dynamic.h" 2








typedef struct {float ax,ay,az,bx,bz,r,depth,sx,sz;int kind,level,fx;} TdScar;
typedef struct {int enabled,count,serial,stage;TdScar scars[64];} TdState;
typedef struct {int kind,owner,fx,pad;float ax,ay,az,bx,bz,r,depth,sx,sz;} TdEvent;
typedef void (*TdEmit)(const float*,void*);

typedef struct {TdEmit cb;void*user;float rgb[3];} TdSoil;

static void td_copy(void*d,const void*s,int n){unsigned char*a=d;const unsigned char*b=s;while(n-->0)*a++=*b++;}
static float td_min(float a,float b){return a<b?a:b;}
static float td_max(float a,float b){return a>b?a:b;}
static float td_clamp(float a,float l,float h){return a<l?l:a>h?h:a;}
static int td_finite(float v){return ((__builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (v), double), __fpclassify(v), __builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (v), float), __fpclassifyf(v), __builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (v), long double), __fpclassifyl(v), (__builtin_trap(),0)))) & 0x0100) == 0)&&Port_fabsf(v)<0xf42400p-4f;}

static float td_dist2(const TdScar*s,float x,float z){
 float dx=s->bx-s->ax,dz=s->bz-s->az,l=dx*dx+dz*dz,t=l>0x83126ep-33f?td_clamp(((x-s->ax)*dx+(z-s->az)*dz)/l,0,1):0;
 x-=s->ax+t*dx;z-=s->az+t*dz;return x*x+z*z;
}
static void td_bounds(const TdScar*s,float*b){
 b[0]=td_min(s->ax,s->bx)-s->r;b[1]=td_min(s->az,s->bz)-s->r;b[2]=td_max(s->ax,s->bx)+s->r;b[3]=td_max(s->az,s->bz)+s->r;
}

static float td_spine_dist(const TdScar*p,const TdScar*q){
 float d=td_dist2(p,q->ax,q->az),e;
 e=td_dist2(p,q->bx,q->bz);if(e<d)d=e;e=td_dist2(q,p->ax,p->az);if(e<d)d=e;e=td_dist2(q,p->bx,p->bz);if(e<d)d=e;
 {float rx=p->bx-p->ax,rz=p->bz-p->az,sx=q->bx-q->ax,sz=q->bz-q->az,den=rx*sz-rz*sx;
  if(Port_fabsf(den)>0xd1b717p-37f){float t=((q->ax-p->ax)*sz-(q->az-p->az)*sx)/den,u=((q->ax-p->ax)*rz-(q->az-p->az)*rx)/den;if(t>=0&&t<=1&&u>=0&&u<=1)d=0;}}
 return Port_sqrtf(d);
}


static int TD_Add(TdState*t,const TdEvent*e){
 TdScar s;int i,small=0,large=0;
 if(!t->enabled||!e||!td_finite(e->ax)||!td_finite(e->ay)||!td_finite(e->az)||!td_finite(e->bx)||!td_finite(e->bz)||!((__builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (e->r), double), __fpclassify(e->r), __builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (e->r), float), __fpclassifyf(e->r), __builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (e->r), long double), __fpclassifyl(e->r), (__builtin_trap(),0)))) & 0x0100) == 0)
    ||!((__builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (e->depth), double), __fpclassify(e->depth), __builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (e->depth), float), __fpclassifyf(e->depth), __builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (e->depth), long double), __fpclassifyl(e->depth), (__builtin_trap(),0)))) & 0x0100) == 0)||e->r<3||e->r>600||e->depth<=0||e->depth>240||!((__builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (e->sx), double), __fpclassify(e->sx), __builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (e->sx), float), __fpclassifyf(e->sx), __builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (e->sx), long double), __fpclassifyl(e->sx), (__builtin_trap(),0)))) & 0x0100) == 0)||!((__builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (e->sz), double), __fpclassify(e->sz), __builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (e->sz), float), __fpclassifyf(e->sz), __builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (e->sz), long double), __fpclassifyl(e->sz), (__builtin_trap(),0)))) & 0x0100) == 0)||Port_fabsf(e->sx)>0xb33333p-24f||Port_fabsf(e->sz)>0xb33333p-24f)return 0;
 s=(TdScar){e->ax,e->ay,e->az,e->bx,e->bz,e->r,e->depth,e->sx,e->sz,e->kind,1,e->fx};
 if(e->kind==0){s.bx=s.ax;s.bz=s.az;}
 for(i=0;i<t->count;i++){
  TdScar*p=&t->scars[i];
  if(p->kind||p->r>60)large++;else small++;
  if(td_spine_dist(p,&s)<p->r+s.r+2&&Port_fabsf(p->ay-s.ay)<140){
   if(!s.kind&&!p->kind&&td_dist2(p,s.ax,s.az)<p->r*p->r*0x999999p-26f&&s.r<=p->r*0x866666p-23f&&p->level<3){
    p->depth=td_min(240,p->depth+s.depth*0xb33333p-25f);p->level++;t->serial++;return 2;
   }
   return 0;
  }
 }
 if(t->count>=64||((s.kind||s.r>60)?large>=32:small>=48))return 0;

 if(s.r>250){int big=0;for(i=0;i<t->count;i++)if(t->scars[i].r>250)big++;if(big>=2)return 0;}
 t->scars[t->count++]=s;t->serial++;return 1;
}

static float td_profile(const TdScar*s,float x,float z,float*shade,float*cover){
 float q=Port_sqrtf(td_dist2(s,x,z))/s->r,k=0xa99999p-21f/s->r,ph=s->ax*0xbd70a3p-25f+s->az*0x9c28f5p-24f,n,f,lip,scorch=0,p;
 if(shade)*shade=1;
 if(cover)*cover=0;
 if(q>=1)return 0;
 n=0x800000p-24f*Port_sinf(x*k+ph)+0x800000p-24f*Port_sinf(z*k*0xa7ae14p-23f+0xd99999p-23f*ph);
 q*=0x8f5c28p-23f+0xccccccp-27f*n;
 if(q>=1)return 0;
 if(cover)*cover=td_clamp((1-q)/0xccccccp-27f,0,1);
 if(q>0x999999p-24f)scorch=0xccccccp-26f*Port_sinf(0xc90fdap-22f*(q-0x999999p-24f)/0xccccccp-25f);
 if(q>=0xccccccp-24f){
  lip=(s->fx==6||s->fx==12)?0xa3d70ap-27f:0x8f5c28p-26f;f=-lip*Port_sinf(0xc90fdap-22f*(q-0xccccccp-24f)/0xccccccp-26f);
  if(shade)*shade=1-scorch;
  return s->depth*f;
 }
 q/=0xccccccp-24f;
 if(s->kind){float u=td_clamp((q-0x999999p-25f)/0xb33333p-24f,0,1);p=1-u*u*(3-2*u);}
 else if(s->fx==6||s->fx==12)p=Port_powf(1-q*q,0x999999p-24f);
 else p=1-q*q;
 if(shade)*shade=1-scorch-0x8cccccp-24f*p;
 return s->depth*p;
}
static float TD_Depth(const TdScar*s,float x,float z){return td_profile(s,x,z,0,0);}


static float td_weight(const TdScar*s,float x,float y,float z){
 float dy=y-(s->ay+s->sx*(x-s->ax)+s->sz*(z-s->az)),up=0xb33333p-25f*s->r+3,down=0x999999p-24f*s->r+3;
 if(dy<-up)return td_clamp(1-(-dy-up)/up,0,1);
 if(dy>down)return td_clamp(1-(dy-down)/down,0,1);
 return 1;
}
static void td_lerp(float*d,const float*a,const float*b,float t){int i;for(i=0;i<12;i++)d[i]=a[i]+(b[i]-a[i])*t;}

static int td_clip(float out[20][12],float in[20][12],int n,float ux,float uz,float cut,int keep){
 int i,m=0;
 for(i=0;i<n;i++){
  float*a=in[i],*b=in[(i+1)%n],da=(a[0]*ux+a[2]*uz-cut)*keep,db=(b[0]*ux+b[2]*uz-cut)*keep;int ia=da>=(-0xa7c5acp-40f),ib=db>=(-0xa7c5acp-40f);
  if(ia&&m<20)td_copy(out[m++],a,12*4);
  if(ia!=ib&&m<20)td_lerp(out[m++],a,b,td_clamp(da/(da-db),0,1));
 }
 return m;
}
static int td_poly_in_box(float p[20][12],int n,const float*box){
 int i;float x0=p[0][0],x1=x0,z0=p[0][2],z1=z0;
 if(!box)return 1;
 for(i=1;i<n;i++){x0=td_min(x0,p[i][0]);x1=td_max(x1,p[i][0]);z0=td_min(z0,p[i][2]);z1=td_max(z1,p[i][2]);}
 return x0<=box[2]&&x1>=box[0]&&z0<=box[3]&&z1>=box[1];
}


static void td_soil_uv(const TdScar*s,float x,float z,float*u,float*v){


 (void)s;*u=x/0xa00000p-18f;*v=z/0xa00000p-18f;
}


static void td_fan(float p[20][12],int n,const TdScar*s,const float*h,const float*shade,const float*cover,const float*box,const TdSoil*soil,TdEmit cb,void*user){
 float tri[3*12];int i,j;
 if(n<3||!td_poly_in_box(p,n,box))return;
 if(s)for(i=0;i<n;i++){
  float w=td_weight(s,p[i][0],p[i][1],p[i][2]),k=1-(1-shade[i])*w;
  p[i][1]+=h[i]*w;
  if(soil){float l=0x9eb851p-24f+0xc28f5cp-25f*k;p[i][4]=soil->rgb[0]*l;p[i][5]=soil->rgb[1]*l;p[i][6]=soil->rgb[2]*l;p[i][7]=128*cover[i]*w;td_soil_uv(s,p[i][0],p[i][2],&p[i][8],&p[i][9]);}
  else{p[i][4]*=k;p[i][5]*=k;p[i][6]*=k;}
 }
 if(s&&soil){for(i=0;i<n;i++)if(p[i][7]>0x800000p-24f)break;if(i==n)return;}
 for(i=1;i+1<n;i++){
  int ids[3]={0,i,i+1};
  float cx=(p[i][1]-p[0][1])*(p[i+1][2]-p[0][2])-(p[i][2]-p[0][2])*(p[i+1][1]-p[0][1]),cy=(p[i][2]-p[0][2])*(p[i+1][0]-p[0][0])-(p[i][0]-p[0][0])*(p[i+1][2]-p[0][2]),
        cz=(p[i][0]-p[0][0])*(p[i+1][1]-p[0][1])-(p[i][1]-p[0][1])*(p[i+1][0]-p[0][0]);
  if(cx*cx+cy*cy+cz*cz<0x8cbcccp-63f)continue;
  for(j=0;j<3;j++)td_copy(tri+j*12,p[ids[j]],12*4);
  if(s&&soil)soil->cb(tri,soil->user);else cb(tri,user);
 }
}



static void td_half(float p[20][12],int n,const TdScar*s,const float*f,const float*c,const float*box,const TdSoil*soil,TdEmit cb,void*user){
 float h[20],sh[20],cv[20];int i;

 for(i=0;i<n;i++){
  float a=td_clamp((p[i][0]*f[0]+p[i][2]*f[1]-f[4])*f[6],0,1)-c[0],b=td_clamp((p[i][0]*f[2]+p[i][2]*f[3]-f[5])*f[7],0,1)-c[1];
  h[i]=c[2]+a*c[3]+b*c[4];sh[i]=c[5]+a*c[6]+b*c[7];cv[i]=c[8]+a*c[9]+b*c[10];
 }
 td_fan(p,n,s,h,sh,cv,box,soil,cb,user);
}

static int td_remesh_one(const TdScar*s,const float*tri,const float*box,const TdSoil*soil,TdEmit cb,void*user){
 float rem[20][12],p[20][12],q[20][12],bb[4],x0,x1,z0,z1,wsum=0;
 float ux=s->bx-s->ax,uz=s->bz-s->az,len=Port_sqrtf(ux*ux+uz*uz),vx,vz,a0,c0,cuts[4],step_s,step_t,smin,smax,tmin,tmax;
 int i,j,k,n=3,ns,nt,i0,i1,j0,j1;
 x0=td_min(tri[0],td_min(tri[12],tri[24]));x1=td_max(tri[0],td_max(tri[12],tri[24]));z0=td_min(tri[2],td_min(tri[14],tri[26]));z1=td_max(tri[2],td_max(tri[14],tri[26]));
 td_bounds(s,bb);if(x0>=bb[2]||x1<=bb[0]||z0>=bb[3]||z1<=bb[1])return 0;
 for(i=0;i<3;i++){const float*v=tri+i*12;if(!td_finite(v[0])||!td_finite(v[1])||!td_finite(v[2]))return 0;wsum+=td_weight(s,v[0],v[1],v[2]);}
 if(wsum<=0){
  float d0=tri[1]-(s->ay+s->sx*(tri[0]-s->ax)+s->sz*(tri[2]-s->az)),d1=tri[13]-(s->ay+s->sx*(tri[12]-s->ax)+s->sz*(tri[14]-s->az)),d2=tri[25]-(s->ay+s->sx*(tri[24]-s->ax)+s->sz*(tri[26]-s->az));
  if((d0<0&&d1<0&&d2<0)||(d0>0&&d1>0&&d2>0))return 0;
 }
 if(len>0xf5c28fp-29f){ux/=len;uz/=len;}else{ux=1;uz=0;len=0;}
 vx=-uz;vz=ux;a0=s->ax*ux+s->az*uz;c0=s->ax*vx+s->az*vz;
 cuts[0]=a0-s->r;cuts[1]=a0+len+s->r;cuts[2]=c0-s->r;cuts[3]=c0+s->r;
 td_copy(rem,tri,3*12*4);
 for(k=0;k<4&&n>=3;k++){
  float lx=k<2?ux:vx,lz=k<2?uz:vz;int keep=(k&1)?-1:1,m=td_clip(p,rem,n,lx,lz,cuts[k],-keep);
  if(m>=3)td_fan(p,m,0,0,0,0,box,soil,cb,user);
  m=td_clip(q,rem,n,lx,lz,cuts[k],keep);td_copy(rem,q,m*12*4);n=m;
 }
 if(n<3)return 1;
 nt=(int)Port_ceilf(s->r/0x900000p-21f);if(nt<8)nt=8;if(nt>16)nt=16;
 ns=(int)Port_ceilf((len+2*s->r)/(s->r*2/nt));if(ns<nt)ns=nt;if(ns>48)ns=48;
 step_s=(len+2*s->r)/ns;step_t=2*s->r/nt;
 smin=smax=rem[0][0]*ux+rem[0][2]*uz;tmin=tmax=rem[0][0]*vx+rem[0][2]*vz;
 for(i=1;i<n;i++){float a=rem[i][0]*ux+rem[i][2]*uz,c=rem[i][0]*vx+rem[i][2]*vz;smin=td_min(smin,a);smax=td_max(smax,a);tmin=td_min(tmin,c);tmax=td_max(tmax,c);}
 i0=(int)Port_floorf((smin-cuts[0])/step_s);i1=(int)Port_floorf((smax-cuts[0])/step_s);j0=(int)Port_floorf((tmin-cuts[2])/step_t);j1=(int)Port_floorf((tmax-cuts[2])/step_t);
 if(i0<0)i0=0;
 if(j0<0)j0=0;
 if(i1>ns-1)i1=ns-1;
 if(j1>nt-1)j1=nt-1;
 if(box){
  float bs0=0xc9f2c9p76f,bs1=(-0xc9f2c9p76f),bt0=0xc9f2c9p76f,bt1=(-0xc9f2c9p76f);int e;
  for(e=0;e<4;e++){float x=box[(e&1)?2:0],z=box[(e&2)?3:1],a=x*ux+z*uz,c=x*vx+z*vz;bs0=td_min(bs0,a);bs1=td_max(bs1,a);bt0=td_min(bt0,c);bt1=td_max(bt1,c);}
  if(bs1<cuts[0]-step_s||bs0>cuts[1]+step_s||bt1<cuts[2]-step_t||bt0>cuts[3]+step_t)return 1;
  e=(int)Port_floorf((bs0-cuts[0])/step_s)-1;if(e>i0)i0=e;e=(int)Port_floorf((bs1-cuts[0])/step_s)+1;if(e<i1)i1=e;
  e=(int)Port_floorf((bt0-cuts[2])/step_t)-1;if(e>j0)j0=e;e=(int)Port_floorf((bt1-cuts[2])/step_t)+1;if(e<j1)j1=e;
  if(i0>i1||j0>j1)return 1;
 }
 for(i=i0;i<=i1;i++){
  int mi;float row[20][12],g[2][3][16 +1];
  float s0=cuts[0]+step_s*i,s1=i==ns-1?cuts[1]:cuts[0]+step_s*(i+1);
  mi=td_clip(q,rem,n,ux,uz,s0,1);mi=td_clip(row,q,mi,ux,uz,s1,-1);
  if(mi<3)continue;
  for(j=j0;j<=j1+1;j++){
   float tt=j==nt?cuts[3]:cuts[2]+step_t*j;
   g[0][0][j]=td_profile(s,ux*s0+vx*tt,uz*s0+vz*tt,&g[0][1][j],&g[0][2][j]);g[1][0][j]=td_profile(s,ux*s1+vx*tt,uz*s1+vz*tt,&g[1][1][j],&g[1][2][j]);
  }
  for(j=j0;j<=j1;j++){
   float t0=cuts[2]+step_t*j,t1=j==nt-1?cuts[3]:cuts[2]+step_t*(j+1),f[8]={ux,uz,vx,vz,s0,t0,1/(s1-s0),1/(t1-t0)},c[11];
   int m=td_clip(q,row,mi,vx,vz,t0,1),k2,e;m=td_clip(p,q,m,vx,vz,t1,-1);
   if(m<3)continue;
   if(g[0][0][j]==0&&g[1][0][j]==0&&g[0][0][j+1]==0&&g[1][0][j+1]==0&&g[0][1][j]==1&&g[1][1][j]==1&&g[0][1][j+1]==1&&g[1][1][j+1]==1){td_fan(p,m,0,0,0,0,box,soil,cb,user);continue;}

   if(Port_fabsf(g[0][0][j]-g[1][0][j+1])<=Port_fabsf(g[1][0][j]-g[0][0][j+1])){
    float nx=ux*f[6]-vx*f[7],nz=uz*f[6]-vz*f[7],cut=s0*f[6]-t0*f[7];
    k2=td_clip(q,p,m,nx,nz,cut,1);
    c[0]=0;c[1]=0;for(e=0;e<3;e++){c[2+e*3]=g[0][e][j];c[3+e*3]=g[1][e][j]-g[0][e][j];c[4+e*3]=g[1][e][j+1]-g[1][e][j];}
    if(k2>=3)td_half(q,k2,s,f,c,box,soil,cb,user);
    k2=td_clip(q,p,m,nx,nz,cut,-1);
    for(e=0;e<3;e++){c[3+e*3]=g[1][e][j+1]-g[0][e][j+1];c[4+e*3]=g[0][e][j+1]-g[0][e][j];}
    if(k2>=3)td_half(q,k2,s,f,c,box,soil,cb,user);
   }else{
    float nx=ux*f[6]+vx*f[7],nz=uz*f[6]+vz*f[7],cut=s0*f[6]+t0*f[7]+1;
    k2=td_clip(q,p,m,nx,nz,cut,-1);
    c[0]=0;c[1]=0;for(e=0;e<3;e++){c[2+e*3]=g[0][e][j];c[3+e*3]=g[1][e][j]-g[0][e][j];c[4+e*3]=g[0][e][j+1]-g[0][e][j];}
    if(k2>=3)td_half(q,k2,s,f,c,box,soil,cb,user);
    k2=td_clip(q,p,m,nx,nz,cut,1);
    c[0]=1;c[1]=1;for(e=0;e<3;e++){c[2+e*3]=g[1][e][j+1];c[3+e*3]=g[1][e][j+1]-g[0][e][j+1];c[4+e*3]=g[1][e][j+1]-g[1][e][j];}
    if(k2>=3)td_half(q,k2,s,f,c,box,soil,cb,user);
   }
  }
 }
 return 1;
}


typedef struct {const TdState*t;TdEmit cb;void*user;const float*box;int start;const TdSoil*soil;} TdNext;
static void td_next_emit(const float*,void*);
static void td_remesh_from(const TdState*t,const float*v,int start,const float*box,const TdSoil*soil,TdEmit cb,void*user){
 int i;
 for(i=start;i<t->count;i++){TdNext next={t,cb,user,box,i+1,soil};if(td_remesh_one(&t->scars[i],v,box,soil,td_next_emit,&next))return;}
 if(!soil)cb(v,user);
}
static void td_next_emit(const float*v,void*u){TdNext*n=u;td_remesh_from(n->t,v,n->start,n->box,n->soil,n->cb,n->user);}
static int td_remesh_top(const TdState*t,const float*v,const float*box,const TdSoil*soil,TdEmit cb,void*user){
 int i;float b[4],x0,x1,z0,z1;
 if(!t||!t->enabled||!t->count)return 0;
 x0=td_min(v[0],td_min(v[12],v[24]));x1=td_max(v[0],td_max(v[12],v[24]));z0=td_min(v[2],td_min(v[14],v[26]));z1=td_max(v[2],td_max(v[14],v[26]));
 for(i=0;i<t->count;i++){
  const TdScar*s=&t->scars[i];td_bounds(s,b);
  if(x0<b[2]&&x1>b[0]&&z0<b[3]&&z1>b[1]){
   float lo=td_min(v[1],td_min(v[13],v[25])),hi=td_max(v[1],td_max(v[13],v[25])),slack=(Port_fabsf(s->sx)+Port_fabsf(s->sz))*(s->r+td_max(x1-x0,z1-z0))+0x999999p-23f*s->r+8;
   if(hi>=s->ay-slack&&lo<=s->ay+slack){

    int j;for(j=0;j<t->count;j++){TdNext next={t,cb,user,box,j+1,soil};if(td_remesh_one(&t->scars[j],v,box,soil,td_next_emit,&next))return 1;}
    return 0;
   }
  }
 }
 return 0;
}



static int TD_RemeshBox(const TdState*t,const float*v,const float*box,TdEmit cb,void*user){return td_remesh_top(t,v,box,0,cb,user);}
static int TD_Remesh(const TdState*t,const float*v,TdEmit cb,void*user){return td_remesh_top(t,v,0,0,cb,user);}




static int TD_Soil(const TdState*t,const float*v,const float*rgb,TdEmit cb,void*user){
 TdSoil soil={cb,user,{rgb[0],rgb[1],rgb[2]}};return td_remesh_top(t,v,0,&soil,0,0);
}
# 4 "port/include/mod_terrain_bridge.h" 2
void Port_TerrainReset(void);
void Port_TerrainConfigure(int,int);
int Port_TerrainSnapshot(void*);
int Port_TerrainActive(void);
int Port_TerrainEnabled(void);
void Port_TerrainSetMaterial(int,int);
int Port_TerrainGetMaterial(int);
int Port_TerrainAdd(void*);
int Port_TerrainImpact(void*);
int Port_TerrainCharge(void*,int);
int Port_TerrainHasScar(void*);
int Port_TerrainRemeshBox(void*,const void*,const void*,void (*)(const float*,void*),void*);
int Port_TerrainRemesh(void*,const void*,void (*)(const float*,void*),void*);
void Port_TerrainCollectTriangle(void*,void*,const void*);
int Port_TerrainWalls(void*,const void*,void (*)(const float*,void*),void*);
# 2 "port/include/mod_story_scene.inc" 2
# 12 "port/include/mod_story_scene.inc"
# 1 "port/include/mod_story.h" 1


# 1 "port/include/mod_select.h" 1
# 14 "port/include/mod_select.h"
typedef struct MsPick {int chara,costume,team,pad;int items[8];} MsPick;
int Port_RosterBrowse(int kind,MsPick *out,int count,int dp);
typedef struct MsView {
 int active,phase,mode,a,total,slot,cursor,costume,roster_count,stage,stage_count,error,pad,loading,form_cursor,form_count,preset;
 int disabled[302],formDisabled[7];
 int roster[302];
 int forms[7];
 MsPick pick[16];
 int human_team[4],result_team,player_count;
 int team_count;
} MsView;
typedef struct MsStageView {int active,music,cursor,count,bgmCursor,bgmCount,preview;int stages[192],songs[160];} MsStageView;
void Port_ModernStagePublish(const MsStageView *view);
int Port_ModernStageActive(void);
void Port_ModSelectPublish(const MsView *view);
int Port_ModSelectActive(void);
int Port_ModSelectRun(void);
int Port_ModSelectTournamentRun(MsPick *out,int count);
void Port_ModSelectClear(void);
void Port_ModSelectPlayers(int n);
int Port_ModSelectPlayerCount(void);
int Port_ModSelectCommit(const MsView *view);
int Port_ModSelectPlan(MsPick *out,int actor);
int Port_ModSelectPlanCount(void);
int Port_ModSelectMulti(void);
void Port_ModSelectResult(int team);
int Port_ModSelectWinnerPad(void);
int Port_ModSelectWinningTeam(void);
int Port_ModSelectPlayerWin(void);
int Port_ModSelectItems(int actor,unsigned short *out);
int Port_ModSelectEnabled(void);
int Port_ModSelectCostumeOk(int chara,int costume);




static int MS_Size(int size){return size<1?1:size>9?9:size;}

static int MS_Resize(MsView *v,int side,int delta){
 int a=v->a,b=v->total-v->a;
 if(side==0)a+=delta;else b+=delta;
 if(a<1||b<1||a+b>10)return 0;
 v->a=a;v->total=a+b;return 1;
}
static int MS_Teams(const MsView*v){return v->mode==4?1:v->mode==2?v->total:v->team_count>2?v->team_count:2;}
static int MS_Count(const MsView*v,int team){int i,n=0;for(i=0;i<v->total;i++)if((v->mode==2?i:v->team_count>2?v->pick[i].team:(i<v->a?0:1))==team)n++;return n;}

static int MS_Layout(MsView*v,const int*sizes,int count){int t,j,i=0,total=0;if(count<2||count>10)return 0;for(t=0;t<count;t++){if(sizes[t]<1)return 0;total+=sizes[t];}if(total>10)return 0;v->team_count=count;v->total=total;v->a=sizes[0];for(t=0;t<count;t++)for(j=0;j<sizes[t];j++)v->pick[i++].team=t;return 1;}
static int MS_Edit(MsView*v,int row,int delta){int sizes[10],n=MS_Teams(v),i,best=0,total=v->total;for(i=0;i<n;i++)sizes[i]=MS_Count(v,i);if(row==0){if(delta>0){if(n==10)return 0;if(total==10){for(i=1;i<n;i++)if(sizes[i]>sizes[best])best=i;if(sizes[best]<=1)return 0;sizes[best]--;}sizes[n++]=1;}else{if(n<=2)return 0;n--;for(i=0;i<4;i++)if(v->human_team[i]>=n)v->human_team[i]=n-1;}}else{if(row<1||row>n||sizes[row-1]+delta<1||total+delta>10)return 0;sizes[row-1]+=delta;}return MS_Layout(v,sizes,n);}
static int MS_Side(const MsView *s,int slot){return s->mode==4?0:s->mode==2?slot:s->team_count>2?s->pick[slot].team:(slot<s->a?0:1);}
static int MS_RootSlot(const MsView *s,int actor){
 if(actor<0||actor>=s->total)return -1;
 if(s->mode==2)return actor;
 if(actor==0)return 0;
 if(actor==1)return s->a;
 return actor-1<s->a?actor-1:actor;
}
static int MS_Valid(const MsView *s){
 int i,j;unsigned seen=0;if(!s||s->mode<1||s->mode>3||s->total<2||s->total>16||s->a<1||s->a>=s->total)return 0;
 if(s->team_count>16||s->team_count==1||s->team_count<0)return 0;
 if(s->team_count>2&&(s->pick[0].team!=0||s->pick[s->a].team!=1))return 0;
 for(i=0;i<s->total;i++){
  if(s->team_count>2&&((i<s->a?s->pick[i].team!=0:s->pick[i].team==0)||(i&&s->pick[i].team<s->pick[i-1].team)))return 0;
  if(s->pick[i].team<0||s->pick[i].team>=(s->team_count>2?s->team_count:s->mode==2?s->total:2))return 0;
  seen|=1u<<s->pick[i].team;
  if(s->pick[i].chara<0||s->pick[i].chara>=330||s->pick[i].costume<0||s->pick[i].costume>7||s->pick[i].team!=MS_Side(s,i)||s->pick[i].pad < -1||s->pick[i].pad>3)return 0;
  for(j=0;j<i;j++)if(s->pick[i].pad>=0&&s->pick[i].pad==s->pick[j].pad)return 0;
 }
 if(s->team_count>2&&seen!=((1u<<s->team_count)-1u))return 0;
 return 1;
}

static int MS_TournamentValid(const MsView *s){
 int i,j;if(!s||s->mode!=4||s->total<1||s->total>5||s->a!=s->total)return 0;
 for(i=0;i<s->total;i++){
  const MsPick*p=&s->pick[i];if(p->chara<0||p->chara>=330||p->costume<0||p->costume>7||p->team!=0||p->pad< -1||p->pad>3)return 0;
  for(j=0;j<i;j++)if(p->pad>=0&&s->pick[j].pad==p->pad)return 0;
 }return 1;
}
static int MS_Move(int cursor,int delta,int count){if(count<1)return 0;return (cursor+delta%count+count)%count;}
# 4 "port/include/mod_story.h" 2
# 21 "port/include/mod_story.h"
enum { ST_NONE, ST_CANON, ST_ALT, ST_FAIL };



typedef struct StLine {const char *speaker,*text[2];} StLine;
typedef struct StChapter {
 const char *id;int saga,sequence;
 const char *title[2],*recap[2],*objective[2];
 int player,playerCostume,rival,rivalCostume,stage;const char *music;
 int introCount,canonCount,altCount;
 StLine intro[8],canon[8],alt[8];
 int zeniCanonFirst,zeniCanonRepeat,zeniAltFirst,zeniAltRepeat;
} StChapter;

static const StChapter stChapters[22]={
 {"saiyan_01_raditz_wasteland",0,1,
  {"An unfamiliar presence","Una presencia desconocida"},
  {"An unfamiliar power has reached Earth. Piccolo confronts its source.","Una energ\303\255a desconocida acaba de llegar a la Tierra. Piccoro se interpone en su camino."},
  {"Test his strength.","Mide su fuerza."},
  22,1,77,0,0,"Saga de los Saiyajin",
  3,3,2,
  {{"Piccolo",{"I haven't seen you before. Explain what you're looking for.","No te he visto antes. Ser\303\241 mejor que expliques qu\303\251 buscas."}},
   {"Raditz",{"I'm looking for someone. You're barely worth stopping for.","Busco a alguien. T\303\272 apenas mereces que me detenga."}},
   {"Piccolo",{"Then you'll have to get past me.","Entonces tendr\303\241s que pasar por encima de m\303\255."}}},
  {{"Piccolo",{"I hit him clean... and he didn't even move!","\302\241Le di de lleno... y ni siquiera retrocedi\303\263!"}},
   {"Raditz",{"That power... At last, I found you, Kakarot.","Esa energ\303\255a... Por fin te encontr\303\251, Kakarotto."}},
   {"Piccolo",{"So he wasn't here for me. He's after Goku.","As\303\255 que no vino por m\303\255. Busca a Goku."}}},
  {{"Piccolo",{"Was that your idea of looking down on Earthlings? Judge your opponent better next time.","\302\277Eso era despreciar a los terr\303\255colas? La pr\303\263xima vez, mide mejor a tu rival."}},
   {"Raditz",{"This isn't over. I still have someone to find.","Esto no ha terminado. Todav\303\255a tengo a qui\303\251n buscar."}}},
  1000,200,3000,500},
 {"saiyan_02_kame_house",0,2,
  {"The visitor at Kame House","El visitante de Kame House"},

  {"A stranger lands at Kame House and calls Goku by another name.","Un desconocido llega a Kame House y llama a Goku por otro nombre."},
  {"Protect Gohan.","Protege a Gohan."},
  0,2,77,0,12,"Saga de los Saiyajin",
  8,4,2,
  {{"Goku",{"Say hello, Gohan. You don't have to hide behind me.","Gohan, saluda. No tienes que esconderte detr\303\241s de m\303\255."}},
   {"Gohan",{"Hello...","Hola..."}},
   {"Raditz",{"Kakarot. You've grown far too comfortable on this planet.","Kakarotto. Te has acostumbrado demasiado a este planeta."}},
   {"Goku",{"My name is Goku. Where did you hear that name?","Me llamo Goku. \302\277De d\303\263nde has sacado ese nombre?"}},
   {"Raditz",{"I'm Raditz, your brother. We're both Saiyans.","Soy Raditz, tu hermano. Los dos somos Saiyajin."}},
   {"Goku",{"My brother...? I don't know anything about that.","\302\277Mi hermano...? No s\303\251 nada de eso."}},
   {"Raditz",{"You were sent to conquer this world, not start a family.","Te enviaron a conquistar este mundo, no a formar una familia."}},
   {"Goku",{"Then they chose the wrong person. I'm not hurting anyone.","Pues se equivocaron conmigo. No voy a hacerle da\303\261o a nadie."}}},
  {{"Gohan",{"Dad!","\302\241Pap\303\241!"}},
   {"Raditz",{"Kill a hundred Earthlings and join us. Refuse, and you lose your son.","Mata a cien terr\303\255colas y \303\272nete a nosotros. Si te niegas, perder\303\241s a tu hijo."}},
   {"Goku",{"Gohan! Wait!","\302\241Gohan! \302\241Espera!"}},
   {"Krillin",{"You can't go after him alone.","No puedes ir detr\303\241s de \303\251l t\303\272 solo."}}},
  {{"Krillin",{"Goku, hold on! He can't keep fighting!","\302\241Goku, aguanta! \302\241Ya no puede seguir!"}},

   {"Raditz",{"This isn't over, Kakarot. I'll be back for you.","Esto no ha terminado, Kakarotto. Volver\303\251 por ti."}}},
  1000,200,3000,500},
 {"saiyan_03_unlikely_alliance",0,3,
  {"An unlikely alliance","Una alianza imposible"},
  {"Goku and Piccolo put their rivalry aside. Gohan is still a prisoner, and Raditz is waiting.","Goku y Piccoro dejan su rivalidad a un lado. Gohan sigue prisionero y Raditz los espera."},
  {"Rescue Gohan.","Rescata a Gohan."},
  0,3,77,0,0,"Saga de los Saiyajin",
  3,5,2,
  {{"Raditz",{"So you brought Piccolo. It won't save you.","As\303\255 que trajiste a Piccoro. No te servir\303\241."}},
   {"Goku",{"Let my son go. Then you can fight me.","Suelta a mi hijo. Despu\303\251s podr\303\241s pelear conmigo."}},
   {"Piccolo",{"He won't listen. Keep him busy.","No va a escuchar. Mantenlo ocupado."}}, },
  {{"Piccolo",{"Goku can come back. The Dragon Balls can bring him back.","Goku puede volver. Las Esferas del Drag\303\263n pueden revivirlo."}},
   {"Raditz",{"My scouter... they heard everything.","Mi rastreador... lo han o\303\255do todo."}},
   {"Piccolo",{"Who did?","\302\277Qui\303\251nes?"}},
   {"Raditz",{"Two Saiyans will arrive in a year. I'm nothing compared to them.","Dos Saiyajin llegar\303\241n dentro de un a\303\261o. Yo no soy nada a su lado."}},
   {"Goku",{"Krillin... look after Gohan until I return.","Krilin... cuida de Gohan hasta que vuelva."}}, },
  {{"Goku",{"Gohan's safe... and this time we're going home together.","Gohan est\303\241 a salvo... y esta vez volvemos juntos."}},
   {"Piccolo",{"Don't get used to everything going well. What he said about the other Saiyans worries me.","No te acostumbres a que todo salga bien. Lo que dijo de los otros Saiyajin me preocupa."}}, },
  1000,200,3000,500},
 {"saiyan_04_gohans_power",0,4,
  {"Gohan's hidden power","El poder de Gohan"},
  {"Goku is dead. Piccolo has seen Gohan's hidden power and decides to prepare him for what is coming.","Goku ha muerto. Piccoro ha visto el poder que esconde Gohan y decide prepararlo para lo que viene."},
  {"Stop his rampage.","Det\303\251n su furia."},
  22,1,13,0,24,"Saga de los Saiyajin",
  4,1,1,
  {{"Gohan",{"I want my mom. I don't know how to fight.","Quiero ir con mi mam\303\241. No s\303\251 pelear."}} ,
   {"Piccolo",{"That's why you're here. What's coming won't wait until you're ready.","Por eso est\303\241s aqu\303\255. Lo que viene no va a esperar a que est\303\251s preparado."}} ,
   {"Gohan",{"You're leaving me alone?","\302\277Me vas a dejar solo?"}} ,
   {"Piccolo",{"Learn to stand on your own. I'll be closer than you think.","Aprende a mantenerte en pie. Yo estar\303\251 m\303\241s cerca de lo que crees."}} },
  {{"Piccolo",{"Sleep, kid. We continue tomorrow.","Duerme, chico. Ma\303\261ana seguimos."}} },
  {{"Piccolo",{"It's over, Gohan. I won't let this happen to you again.","Ya est\303\241, Gohan. No voy a dejar que esto vuelva a pasarte."}} },
  1000,200,3000,500},
 {"saiyan_05_one_year",0,5,
  {"One year to prepare","Un a\303\261o para cambiarlo todo"},
  {"Piccolo trains Gohan in the wilderness while Goku races toward King Kai.","Piccoro entrena a Gohan en las tierras salvajes mientras Goku corre hacia Kaio-sama."},
  {"Keep training.","Sigue entrenando."},
  13,0,22,1,1,"Saga de los Saiyajin",
  2,2,0,
  {{"Piccolo",{"Eyes forward. Don't close them when I strike.","Mira al frente. No cierres los ojos cuando ataque."}} ,
   {"Gohan",{"I saw it that time... but I was still too slow.","Esta vez lo vi... pero todav\303\255a fui muy lento."}} },
  {{"Piccolo",{"You've stopped running away. Tomorrow, we push further.","Ya no huyes de cada golpe. Ma\303\261ana iremos m\303\241s lejos."}},
   {"Gohan",{"I'll get stronger. I want to protect everyone too.","Me har\303\251 m\303\241s fuerte. Yo tambi\303\251n quiero proteger a los dem\303\241s."}}},
  {{0,{0,0}}},
  1000,200,3000,500},
 {"saiyan_06_lookout",0,6,
  {"Kami's Lookout","El Templo de Kami"},
  {"Krillin, Yamcha, Tien, Chiaotzu and Yajirobe train with Mr. Popo. Gameplay adaptation: they face their own doubles.","Krilin, Yamcha, Tenshinhan, Chaozu y Yajirobe entrenan con Mr. Popo. Adaptaci\303\263n jugable: se enfrentan a sus dobles."},
  {"Face your doubts.","Enfrenta tus dudas."},
  25,0,25,0,5,"Saga de los Saiyajin",
  5,1,0,
  {{"Krillin",{"If we've all come this far, we'd better make it count.","Si todos hemos venido hasta aqu\303\255, ser\303\241 mejor que lo aprovechemos."}} ,
   {"Yamcha",{"For once, I don't mind ending the day completely exhausted.","Por una vez, no me importa terminar el d\303\255a hecho polvo."}} ,
   {"Tenshinhan",{"We're not training to win a tournament. This time, Earth is at stake.","No entrenamos para ganar un torneo. Esta vez nos jugamos la Tierra."}} ,
   {"Chaozu",{"Then we'll train together.","Entonces entrenaremos juntos."}} ,
   {"Mr. Popo",{"Strength is useless if fear makes your decisions.","La fuerza no sirve si el miedo decide por ustedes."}} },
  {{"Mr. Popo",{"That's it. Fight as a team.","Eso es. Peleen como un equipo."}} ,
   {"Roshi",{"Shenron, restore Goku to life. Earth needs him.","Shenlong, devuelve la vida a Goku. La Tierra lo necesita."}} ,
   {"King Kai",{"They've arrived sooner than expected. Hurry!","Han llegado antes de lo previsto. \302\241Apres\303\272rate!"}} ,
   {"Goku",{"Hold on a little longer! I'm coming!","\302\241Resistan un poco m\303\241s! \302\241Ya voy!"}} },
  {{0,{0,0}}},
  1000,200,3000,500},
 {"saiyan_07_saiyans_arrive",0,8,
  {"Earth's last defense","La \303\272ltima defensa de la Tierra"},
  {"The year of preparation is over. Two pods cross the sky, and Goku is still far away.","El a\303\261o de preparaci\303\263n ha terminado. Dos c\303\241psulas atraviesan el cielo y Goku a\303\272n est\303\241 lejos."},
  {"Hold the line until Goku arrives.","Resiste hasta que llegue Goku."},
  27,0,79,0,0,"Saga de los Saiyajin",
  8,4,1,
  {{"Nappa",{"So this is the planet Raditz died for.","As\303\255 que este es el planeta por el que muri\303\263 Raditz."}} ,
   {"Vegeta",{"Find the ones who beat him. The balls can wait.","Encuentra a los que lo vencieron. Las esferas vendr\303\241n despu\303\251s."}} ,
   {"Krillin",{"It's them. There's no mistaking that energy.","Son ellos. No hay forma de confundir esa energ\303\255a."}} ,
   {"Gohan",{"Mr. Piccolo...","Se\303\261or Piccoro..."}} ,
   {"Piccolo",{"Breathe. Remember what you learned.","Respira. Recuerda lo que aprendiste."}} ,
   {"Vegeta",{"A Namekian. That explains a few things.","Un namekiano. Eso explica algunas cosas."}} ,
   {"Piccolo",{"I'm here to stop you, not answer questions.","He venido a detenerte, no a responder preguntas."}} ,
   {"Nappa",{"First, let's see how long they last against something smaller.","Primero veremos cu\303\241nto duran con algo m\303\241s peque\303\261o."}} },
  {{"Nappa",{"Vegeta... help me.","Vegeta... ay\303\272dame."}} ,
   {"Vegeta",{"I have no use for someone who can no longer fight.","No necesito a alguien que ya no puede luchar."}} ,
   {"Goku",{"He was your partner.","Era tu compa\303\261ero."}} ,
   {"Vegeta",{"And now I'm your problem.","Y ahora tu problema soy yo."}} },
  {{"Narrator",{"Alternate victory. This outcome changes what happened in this encounter.","Victoria alternativa. Este desenlace cambia lo ocurrido en este encuentro."}} },
  1000,200,3000,500},
 {"saiyan_08_six_seeds",99,8,
  {"Six seeds","Seis semillas"},
  {"Tien has won the first round. Yamcha steps forward for the next Saibaman.","Tenshinhan gan\303\263 el primer combate. Yamcha da un paso al frente para el siguiente Saibaiman."},
  {"Defeat the Saibaman.","Derrota al Saibaiman."},
  26,0,79,0,0,"Saga de los Saiyajin",
  3,2,2,
  {{"Yamcha",{"Stay back, Krillin. I've got this one.","Krilin, qu\303\251date atr\303\241s. Yo me encargo."}} ,
   {"Krillin",{"Don't let your guard down!","\302\241No te conf\303\255es!"}} ,
   {"Yamcha",{"I can handle one Saibaiman.","Puedo con un Saibaiman."}} },
  {{"Gohan",{"I didn't see it coming...","No lo vi venir..."}} ,
   {"Piccolo",{"That's why you keep your eyes on it.","Por eso no debes apartar la mirada."}} },
  {{"Yamcha",{"I almost let my guard down. Thanks for the warning.","Casi me conf\303\255o. Gracias por avisarme."}} ,
   {"Krillin",{"Next time, we celebrate after it stops moving.","La pr\303\263xima vez, lo celebramos cuando deje de moverse."}} },
  1000,200,3000,500},
 {"saiyan_09_nappa",99,9,
  {"The wall called Nappa","El muro llamado Nappa"},
  {"The Saibamen are gone, but so is Yamcha. Nappa is done watching.","Los Saibaiman han ca\303\255do, pero Yamcha tambi\303\251n. Nappa ya no tiene intenci\303\263n de seguir mirando."},
  {"Hold the line.","Resiste."},
  27,0,80,0,0,"Saga de los Saiyajin",
  3,1,2,
  {{"Nappa",{"Is that all you can do?","\302\277Eso es todo lo que pueden hacer?"}} ,
   {"Tenshinhan",{"Stay together. Don't let him split us up.","Mant\303\251nganse juntos. No dejen que nos separe."}} ,
   {"Chaozu",{"Tenshinhan!","\302\241Tenshinhan!"}} },
  {{"Nappa",{"Even that couldn't bring me down.","Ni siquiera eso pudo derribarme."}} },
  {{"Tenshinhan",{"We did it! Chiaotzu, stay with me.","\302\241Lo conseguimos! Chaozu, qu\303\251date conmigo."}} ,
   {"Nappa",{"No... I couldn't have lost to them.","No... No puedo haber perdido contra ellos."}} },
  1000,200,3000,500},
 {"saiyan_10_three_hours",99,10,
  {"Three hours of hope","Tres horas de esperanza"},
  {"Vegeta gives Kakarot three hours. Piccolo, Krillin and Gohan face Nappa again.","Vegeta le da tres horas a Kakarotto. Piccoro, Krilin y Gohan vuelven a enfrentarse a Nappa."},
  {"Protect Gohan.","Protege a Gohan."},
  22,1,80,0,0,"Saga de los Saiyajin",
  5,2,2,
  {{"Krillin",{"Goku will come. We just have to hold on a little longer.","Goku vendr\303\241. Solo tenemos que resistir un poco m\303\241s."}} ,
   {"Vegeta",{"Kakarot... Very well. I'll give him three hours.","Kakarotto... Muy bien. Le dar\303\251 tres horas."}} ,
   {"Nappa",{"And if he doesn't come?","\302\277Y si no aparece?"}} ,
   {"Vegeta",{"Then finish them. I won't wait any longer.","Entonces acaba con ellos. No esperar\303\251 m\303\241s."}} ,
   {"Narrator",{"Three hours later...","Tres horas despu\303\251s..."}} },
  {{"Krillin",{"Without Piccolo, the Dragon Balls are gone too.","Sin Piccoro, las Esferas del Drag\303\263n tambi\303\251n desaparecen."}} ,
   {"Gohan",{"I'll never forgive you!","\302\241No te lo perdonar\303\251!"}} },
  {{"Gohan",{"Mr. Piccolo! We're still here!","\302\241Se\303\261or Piccoro! \302\241Seguimos aqu\303\255!"}} ,
   {"Piccolo",{"And we will be if we keep our guard up.","Y seguiremos si no bajamos la guardia."}} },
  1000,200,3000,500},
 {"saiyan_11_goku_returns",99,11,
  {"Goku returns","Goku regresa"},
  {"Goku arrives too late for several of his friends. Gohan and Krillin still need him.","Goku llega demasiado tarde para varios de sus amigos. Gohan y Krilin todav\303\255a lo necesitan."},
  {"Defeat Nappa.","Derrota a Nappa."},
  0,3,80,0,0,"Saga de los Saiyajin",
  4,4,0,
  {{"Goku",{"Gohan... Krillin... tell me who else fell.","Gohan... Krilin... d\303\255ganme qui\303\251nes m\303\241s cayeron."}} ,
   {"Krillin",{"Yamcha, Tien, Chiaotzu... Piccolo saved Gohan.","Yamcha, Tenshinhan, Chaozu... Piccoro salv\303\263 a Gohan."}} ,
   {"Goku",{"I'm sorry. I'm here now.","Perd\303\263nenme. Ya estoy aqu\303\255."}} ,
   {"Nappa",{"So you're Kakarot. Let's see what you can do.","As\303\255 que t\303\272 eres Kakarotto. Veamos qu\303\251 sabes hacer."}} },
  {{"Nappa",{"Vegeta... help me.","Vegeta... ay\303\272dame."}} ,
   {"Vegeta",{"I have no use for someone who can no longer fight.","No necesito a alguien que ya no puede luchar."}} ,
   {"Goku",{"He was your partner.","Era tu compa\303\261ero."}} ,
   {"Vegeta",{"And now I'm your problem.","Y ahora tu problema soy yo."}} },
  {{0,{0,0}}},
  1000,200,3000,500},
 {"saiyan_12_kaioken",0,9,
  {"The battle for Earth","La batalla por la Tierra"},
  {"With Nappa gone, Vegeta stops watching. Goku must push his new power beyond its limits.","Sin Nappa, Vegeta deja de observar. Goku tendr\303\241 que superar los l\303\255mites de su nuevo poder."},
  {"Stop Vegeta.","Det\303\251n a Vegeta."},
  0,3,29,0,1,"Saga de los Saiyajin",
  3,5,1,
  {{"Vegeta",{"A low-class warrior can't match a Saiyan prince.","Un guerrero de clase baja no puede igualar a un pr\303\255ncipe Saiyajin."}} ,
   {"Goku",{"I don't mind being born low-class. Earth taught me your birth doesn't decide how far you can go.","No me importa haber nacido de clase baja. En la Tierra aprend\303\255 que tu origen no decide hasta d\303\263nde puedes llegar."}} ,
   {"Goku",{"I can still surpass you!","\302\241Todav\303\255a puedo superarte!"}} },
  {{"Gohan",{"Mr. Piccolo came from another planet. Vegeta called him a Namekian.","El se\303\261or Piccoro era de otro planeta. Vegeta lo llam\303\263 namekiano."}} ,
   {"Krillin",{"If they have Dragon Balls there too... maybe we can bring everyone back.","Si all\303\255 tambi\303\251n hay Esferas del Drag\303\263n... quiz\303\241 podamos traerlos de vuelta."}} ,
   {"Bulma",{"First we'll find that planet. Then we'll work out how to get there.","Primero encontraremos ese planeta. Despu\303\251s veremos c\303\263mo llegar."}} ,
   {"Gohan",{"Then I'm coming with you. I'm not giving up now.","Entonces voy con ustedes. No pienso rendirme ahora."}} ,
   {"Narrator",{"Earth still stands. The hope of bringing their friends back now lies on Namek.","La Tierra sigue en pie. La esperanza de recuperar a sus amigos apunta ahora hacia Namek."}} },
  {{"Narrator",{"Alternate victory. This outcome changes what happened in this encounter.","Victoria alternativa. Este desenlace cambia lo ocurrido en este encuentro."}} },
  1000,200,3000,500},
 {"saiyan_13_artificial_moon",99,9,
  {"An artificial moon","Una luna artificial"},
  {"Vegeta has found another way to fight: the power of a Saiyan under the moon.","Vegeta ha encontrado otra forma de pelear: el poder de un Saiyajin bajo la luna."},
  {"Find an opening.","Busca una oportunidad."},
  0,3,30,0,26,"Saga de los Saiyajin",
  3,1,2,
  {{"Vegeta",{"The moon is gone. I'll make another.","La luna ya no est\303\241. Har\303\251 otra."}} ,
   {"Goku",{"What are you doing?","\302\277Qu\303\251 est\303\241s haciendo?"}} ,
   {"Vegeta",{"Now you'll see a Saiyan's true power.","Ahora conocer\303\241s el verdadero poder Saiyajin."}} },
  {{"Vegeta",{"I won't give you time!","\302\241No te dar\303\251 tiempo!"}} },
  {{"Goku",{"Enough, Vegeta. You can still leave.","Ya basta, Vegeta. Todav\303\255a puedes irte."}} ,
   {"Vegeta",{"Don't think I'll forget this humiliation.","No creas que voy a olvidar esta humillaci\303\263n."}} },
  1000,200,3000,500},
 {"saiyan_14_yajirobe",99,10,
  {"Yajirobe's courage","El valor de Yajirobe"},
  {"Goku can fight no longer. His friends return, though none can overpower the giant.","Goku ya no puede continuar. Sus amigos regresan, aunque ninguno puede vencer al gigante por la fuerza."},
  {"Distract Vegeta.","Distrae a Vegeta."},
  13,0,30,0,26,"Saga de los Saiyajin",
  3,1,1,
  {{"Gohan",{"Let go of my dad!","\302\241Suelta a mi pap\303\241!"}} ,
   {"Krillin",{"Gohan, stay clear of his tail!","Gohan, \302\241al\303\251jate de su cola!"}} ,
   {"Yajirobe",{"I came to watch... not fight a giant ape!","Yo ven\303\255a a mirar... \302\241no a pelear con un mono gigante!"}} },
  {{"Yajirobe",{"Don't shout! Now he's after me!","\302\241No grites! \302\241Ahora viene por m\303\255!"}} },
  {{"Krillin",{"Goku, hold on! He can't keep fighting!","\302\241Goku, aguanta! \302\241Ya no puede seguir!"}} },
  1000,200,3000,500},
 {"saiyan_15_last_energy",99,11,
  {"The last of our energy","La \303\272ltima energ\303\255a"},
  {"Vegeta has his tail no more, but he is still far stronger. Goku has one gift left to give.","Vegeta ya no tiene cola, pero sigue siendo mucho m\303\241s fuerte. A Goku le queda algo que entregar."},
  {"Buy time.","Gana tiempo."},
  13,0,29,0,26,"Saga de los Saiyajin",
  3,3,1,
  {{"Gohan",{"Get to Dad! I'll keep Vegeta busy.","\302\241Ve por pap\303\241! Yo distraer\303\251 a Vegeta."}} ,
   {"Krillin",{"Goku, save your strength. I'll take the Spirit Bomb.","Goku, guarda tus fuerzas. Yo me encargo de la Genkidama."}} ,
   {"Goku",{"There's still energy in it. Krillin, throw it when you see an opening!","A\303\272n queda energ\303\255a. Krilin, \302\241l\303\241nzala cuando veas una abertura!"}} },
  {{"Krillin",{"It hit him!","\302\241Le dio!"}} ,
   {"Gohan",{"Did we get him...?","\302\277Lo derrotamos...?"}} ,
   {"Vegeta",{"Not... yet.","Todav\303\255a... no."}} },
  {{"Gohan",{"This time, we made it in time.","Esta vez llegamos a tiempo."}} },
  1000,200,3000,500},
 {"saiyan_16_last_giant",99,12,
  {"The last giant","El \303\272ltimo gigante"},
  {"Vegeta survives the Spirit Bomb. But the artificial moon still shines, and Gohan's tail has grown back.","Vegeta sobrevive a la Genkidama. Pero la luna artificial a\303\272n brilla, y la cola de Gohan ha vuelto a crecer."},
  {"Survive both giants' fury.","Sobrevive."},
  25,0,29,0,26,"Saga de los Saiyajin",
  3,2,1,
  {{"Vegeta",{"His tail... Gohan, look out!","Su cola... \302\241Gohan, cuidado!"}} ,
   {"Goku",{"Gohan... look up.","Gohan... mira hacia arriba."}} ,
   {"Krillin",{"The artificial moon is still there!","\302\241La luna artificial sigue ah\303\255!"}} },
  {{"Krillin",{"Gohan... he's breathing. He's alive.","Gohan... respira. Sigue vivo."}} ,
   {"Vegeta",{"I... can't get up.","No... puedo levantarme."}} },
  {{"Gohan",{"This time, we made it in time.","Esta vez llegamos a tiempo."}} },
  1000,200,3000,500},
 {"saiyan_17_let_him_live",99,13,
  {"Let him live","Dejarlo vivir"},
  {"Vegeta can barely move. Krillin holds Yajirobe's sword.","Vegeta apenas puede moverse. Krilin sostiene la espada de Yajirobe."},
  {"Let him go.","D\303\251jalo ir."},
  25,0,29,0,26,"Saga de los Saiyajin",
  7,5,0,
  {{"Krillin",{"After everything he did... we should finish this!","Despu\303\251s de todo lo que hizo... \302\241debemos acabar con esto!"}} ,
   {"Goku",{"Krillin... wait. Let him go.","Krilin... espera. D\303\251jalo ir."}} ,
   {"Krillin",{"Goku, think of Yamcha. Think of the others.","Goku, piensa en Yamcha. Piensa en los dem\303\241s."}} ,
   {"Goku",{"I haven't forgotten them. I'll face Vegeta again when we're stronger.","No los he olvidado. Volver\303\251 a enfrentarme a Vegeta cuando seamos m\303\241s fuertes."}} ,
   {"Krillin",{"You're asking a lot of us.","Nos est\303\241s pidiendo mucho."}} ,
   {"Goku",{"I know. This time, I'm asking for myself.","Lo s\303\251. Esta vez te lo pido por m\303\255."}} ,
   {"Krillin",{"All right. But be ready when he comes back.","Est\303\241 bien. Pero prep\303\241rate cuando vuelva."}} },
  {{"Gohan",{"Mr. Piccolo came from another planet. Vegeta called him a Namekian.","El se\303\261or Piccoro era de otro planeta. Vegeta lo llam\303\263 namekiano."}} ,
   {"Krillin",{"If they have Dragon Balls there too... maybe we can bring everyone back.","Si all\303\255 tambi\303\251n hay Esferas del Drag\303\263n... quiz\303\241 podamos traerlos de vuelta."}} ,
   {"Bulma",{"First we'll find that planet. Then we'll work out how to get there.","Primero encontraremos ese planeta. Despu\303\251s veremos c\303\263mo llegar."}} ,
   {"Gohan",{"Then I'm coming with you. I'm not giving up now.","Entonces voy con ustedes. No pienso rendirme ahora."}} ,
   {"Narrator",{"Earth still stands. The hope of bringing their friends back now lies on Namek.","La Tierra sigue en pie. La esperanza de recuperar a sus amigos apunta ahora hacia Namek."}} },
  {{0,{0,0}}},
  1000,200,3000,500},
 {"saiyan_05b_lookout_training",98,5,
  {"Meanwhile, at Kami's Lookout","Mientras tanto, en el Templo de Kami"},
  {"Earth's warriors gather at Kami's Lookout to prepare for the Saiyans.","Los guerreros de la Tierra se re\303\272nen en el Templo de Kami para prepararse contra los Saiyajin."},
  {"",""},
  25,0,27,0,5,"Saga de los Saiyajin",
  4,0,0,
  {{"Narrator",{"One year. That is all the time Earth has left before the Saiyans arrive.","Un a\303\261o. Es todo el tiempo que le queda a la Tierra antes de que lleguen los Saiyajin."}} ,
   {"Narrator",{"High above the world, at Kami's Lookout, Earth's warriors have gathered to train.","En lo alto del mundo, en el Templo de Kami, los guerreros de la Tierra se han reunido para entrenar."}} ,
   {"Narrator",{"Krillin, Yamcha, Tien, Chiaotzu and Yajirobe push past their limits under Kami and Mr. Popo.","Krilin, Yamcha, Tenshinhan, Chaozu y Yajirobe superan sus l\303\255mites bajo la gu\303\255a de Kami y Mr. Popo."}} ,
   {"Narrator",{"Meanwhile, at the end of Snake Way, Goku's own training has only just begun...","Mientras tanto, al final del Camino de la Serpiente, el entrenamiento de Goku apenas ha comenzado..."}} },
  {{0,{0,0}}},
  {{0,{0,0}}},
  0,0,0,0},
 {"saiyan_05c_king_kai",98,5,
  {"King Kai's planet","El planeta de Kaio-sama"},
  {"Goku trains with King Kai at the end of Snake Way.","Goku entrena con Kaio-sama al final del Camino de la Serpiente."},
  {"",""},
  0,3,208,0,7,"Saga de los Saiyajin",
  6,0,0,
  {{"Narrator",{"On a tiny planet in the Other World, where gravity is ten times Earth's, Goku trains with King Kai.","En un peque\303\261o planeta del Otro Mundo, con diez veces la gravedad de la Tierra, Goku entrena con Kaio-sama."}} ,
   {"Goku",{"Every step feels so heavy... Good. I can get stronger here.","Cada paso pesa much\303\255simo... Perfecto. Aqu\303\255 puedo hacerme m\303\241s fuerte."}} ,
   {"King Kai",{"Kaioken demands more from your body than you think. Don't push it recklessly.","El Kaioken exige m\303\241s de tu cuerpo de lo que crees. No lo fuerces sin pensar."}} ,
   {"Goku",{"I'll use it when I need it. What about the other technique?","Lo usar\303\251 cuando haga falta. \302\277Y esa otra t\303\251cnica?"}} ,
   {"King Kai",{"The Spirit Bomb gathers energy from the life around you. You need time and calm.","La Genkidama re\303\272ne energ\303\255a de la vida que te rodea. Necesitas tiempo y calma."}} ,
   {"Goku",{"Then I'll learn to find both in the middle of a fight.","Entonces aprender\303\251 a conseguir ambas cosas en plena pelea."}} },
  {{0,{0,0}}},
  {{0,{0,0}}},
  0,0,0,0},
 {"saiyan_06b_wish",98,6,
  {"A wish for Earth","Un deseo por la Tierra"},{"",""},{"",""},66,0,0,0,12,"Saga de los Saiyajin",1,0,0,
  {{"Roshi",{"Shenron, restore Goku to life. Earth needs him.","Shenlong, devuelve la vida a Goku. La Tierra lo necesita."}}},{{0}},{{0}},0,0,0,0},
 {"saiyan_06c_hurry",98,6,
  {"Hurry, Goku!","\302\241Apres\303\272rate, Goku!"},{"",""},{"",""},0,0,208,0,7,"Saga de los Saiyajin",2,0,0,
  {{"King Kai",{"They've arrived sooner than expected. Hurry!","Han llegado antes de lo previsto. \302\241Apres\303\272rate!"}},
   {"Goku",{"Hold on a little longer! I'm coming!","\302\241Resistan un poco m\303\241s! \302\241Ya voy!"}}},{{0}},{{0}},0,0,0,0}

,
 {"saiyan_06d_pendulum_saiyans",0,7,
 {"Saiyans from the past","Los Saiyajin del pasado"},
 {"Kami's next trial takes the warriors to the ruins of a distant world. Two Saiyans are waiting, and this time teamwork is their only way home.","La siguiente prueba de Kami lleva a los guerreros a las ruinas de un mundo lejano. Dos Saiyajin los esperan; solo luchando juntos podr\303\241n regresar."},
 {"Defeat Shorty and Scarface. Protect your teammates.","Derrota a Shorty y Scarface. Protege a tus compa\303\261eros."},
 25,0,323,0,15,"Saga de los Saiyajin",5,3,0,
 {{"Krillin",{"Where did the Lookout go? Is this really another planet?","\302\277D\303\263nde est\303\241 el Templo? \302\277De verdad estamos en otro planeta?"}},
  {"Yamcha",{"Stay together. I don't like those two watching us.","Sigamos juntos. No me gusta c\303\263mo nos miran esos dos."}},
  {"Shorty",{"Look at this! Weaklings came all this way to die.","\302\241Mira esto! Unos debiluchos vinieron hasta aqu\303\255 para morir."}},
  {"Scarface",{"Don't finish them too quickly. Let them fight back.","No acabes con ellos tan deprisa. Deja que se defiendan."}},
  {"Tenshinhan",{"Cover each other. We didn't come here to run away!","Cubramos nuestras espaldas. \302\241No vinimos a huir!"}}},
 {{"Krillin",{"We did it... but I could barely keep up with them!","Lo logramos... \302\241pero apenas pod\303\255a seguirles el ritmo!"}},
  {"Tenshinhan",{"Remember that feeling. The Saiyans coming to Earth will be stronger.","Recuerden esta sensaci\303\263n. Los Saiyajin que vienen a la Tierra ser\303\241n m\303\241s fuertes."}},
  {"Yamcha",{"Then we keep training. Next time, none of us fights alone.","Entonces seguiremos entrenando. La pr\303\263xima vez, nadie luchar\303\241 solo."}}},
 {{0}},1500,300,3500,600}
};



static const unsigned char stSagaFinalized[8]={1,0,0,0,0,0,0,0};
static int ST_SagaFirst(int saga){int i;for(i=0;i<22;i++)if(stChapters[i].saga==saga)return i;return -1;}
static int ST_SagaChapterCount(int saga){int i,n=0;for(i=0;i<22;i++)if(stChapters[i].saga==saga)n++;return n;}
static int ST_SagaCanOpen(int saga,unsigned completed){unsigned need;if(saga<0||saga>=8)return 0;need=(1u<<saga)-1u;return (completed&need)==need;}
static int ST_SagaCleared(int saga,int finalized,const unsigned*progress){int i,n=0;if(!finalized||!progress)return 0;for(i=0;i<22;i++)if(stChapters[i].saga==saga){n++;if(!progress[i])return 0;}return n>0;}
static int ST_SagaNextChapter(int chapter,int delta){int i,best=-1,wrap=-1,seq;if(chapter<0||chapter>=22)return 0;seq=stChapters[chapter].sequence;for(i=0;i<22;i++)if(stChapters[i].saga==stChapters[chapter].saga){int n=stChapters[i].sequence;if(wrap<0||(delta>0?n<stChapters[wrap].sequence:n>stChapters[wrap].sequence))wrap=i;if((delta>0?n>seq:n<seq)&&(best<0||(delta>0?n<stChapters[best].sequence:n>stChapters[best].sequence)))best=i;}return best>=0?best:wrap>=0?wrap:chapter;}
# 372 "port/include/mod_story.h"
typedef struct StActor {const char *name;int chara,costume,team,flags;} StActor;
typedef struct StCast {
 int count;StActor actor[16];
 int carried,carrier;
 int bridgeCount;StLine bridge[2];
 int arriving;
 const char *leavesCanon[2];
 int noIntroCompanion;
 int noLeaves;
 int canonLeadDown;
 unsigned introShow,canonShow,altShow;
 unsigned showDown;
 unsigned endDown;
 int canonRivalUp;
 unsigned endHide;
 unsigned departMask;
} StCast;
static const StCast stCasts[22]={


 {2,{{"Piccolo",22,1,0,0},{"Raditz",77,0,1,0}},-1,-1,0,{{0,{0,0}}},-1,{"Raditz leaves.","Raditz se marcha."}},
 {5,{{"Goku",0,2,0,0},{"Krillin",25,1,0,0},{"Raditz",77,0,1,0},{"Gohan",13,3,1,1},{"Piccolo",22,1,1,1}},
  3,2,2,
  {{"Piccolo",{"For once, your problem is mine too. We'll need two against one.","Por una vez, tu problema tambi\303\251n es el m\303\255o. Vamos a necesitar dos contra uno."}},
   {"Goku",{"We get Gohan back first. Everything else can wait.","Recuperamos a Gohan primero. Lo dem\303\241s puede esperar."}}},
  4,

  {"Raditz takes Gohan away.","Raditz se lleva a Gohan."}},


 {5,{{"Goku",0,3,0,0},{"Piccolo",22,0,0,0},{"Raditz",77,0,1,0},{"Gohan",13,3,1,1},{"Krillin",25,1,0,1}},
  3,-1,0,{{0,{0,0}}},-1,{0,0},1,1,1,0,0x10u},


 {3,{{"Piccolo",22,1,0,0},{"Gohan",13,0,1,0},{"Sleeping Gohan",13,0,0,1}},
  -1,-1,0,{{0,{0,0}}},-1,{0,0},1,1,0,0x0u,0x4u,0x4u,0x0u,0x4u,0,0x2u} ,
 {2,{{"Gohan",13,0,0,0},{"Piccolo",22,1,1,0}},
  -1,-1,0,{{0,{0,0}}},-1,{0,0},1,1,0,0x0u,0x0u,0x0u,0x0u,0x0u,0,0x0u} ,

 {13,{{"Krillin",25,1,0,0},{"Yamcha",26,1,0,0},{"Tenshinhan",27,1,0,0},{"Chaozu",28,1,0,0},{"Yajirobe",301,0,0,0},{"Krillin's double",25,1,1,0},{"Yamcha's double",26,1,1,0},{"Tien's double",27,1,1,0},{"Chiaotzu's double",28,1,1,0},{"Yajirobe's double",301,0,1,0},{"Roshi",66,0,0,1},{"Kami",280,0,0,1},{"Mr. Popo",187,0,0,1}},
  -1,-1,0,{{0,{0,0}}},-1,{0,0},1,1,0,0x1800u,0x1800u,0x1800u,0x0u,0x0u,0,0x0u} ,



 {15,{{"Tenshinhan",27,1,0,0},{"Yamcha",26,1,0,1|2},{"Krillin",25,1,0,1|2},{"Piccolo",22,0,0,1|2},{"Gohan",13,0,0,1|2},{"Chaozu",28,1,0,1|2},{"Goku",0,0,0,1|2},{"Saibaman",79,0,1,0},{"Nappa",80,0,1,1|2},{"Vegeta",29,0,1,1},
  {"Saibaman 2",79,0,1,1|2},{"Saibaman 3",79,0,1,1|2},{"Saibaman 4",79,0,1,1|2},{"Yamcha Saibaman",79,0,1,1|2},{"Saibaman 5",79,0,1,1|2}},
  -1,-1,0,{{0,{0,0}}},-1,{"Goku and Vegeta leave for a place where no one else will get caught in their fight.","Goku y Vegeta se alejan hacia un lugar donde nadie m\303\241s quede atrapado en su pelea."},1,0,0,0x33eu,0x214u,0x0u,0x0u,0x0u,0,0x0u,0x240u} ,
 {7,{{"Yamcha",26,1,0,0},{"Krillin",25,1,0,1},{"Piccolo",22,1,0,1},{"Gohan",13,0,0,1},{"Saibaman",79,0,1,0},{"Vegeta",29,0,1,1},{"Nappa",80,0,1,1}},
  -1,-1,0,{{0,{0,0}}},-1,{0,0},1,1,0,0x6eu,0xeu,0x2u,0x0u,0x0u,0,0x0u} ,
 {7,{{"Tenshinhan",27,0,0,0},{"Chaozu",28,0,0,0},{"Krillin",25,1,0,0},{"Piccolo",22,1,0,0},{"Gohan",13,0,0,0},{"Nappa",80,0,1,0},{"Vegeta",29,0,1,1}},
  -1,-1,0,{{0,{0,0}}},-1,{0,0},1,1,0,0x40u,0x0u,0x0u,0x0u,0x0u,1,0x0u} ,
 {5,{{"Piccolo",22,1,0,0},{"Krillin",25,1,0,0},{"Gohan",13,0,0,0},{"Nappa",80,0,1,0},{"Vegeta",29,0,1,1}},
  -1,-1,0,{{0,{0,0}}},-1,{0,0},1,1,0,0x10u,0x0u,0x0u,0x0u,0x0u,1,0x0u} ,
 {5,{{"Goku",0,0,0,0},{"Gohan",13,0,0,1},{"Krillin",25,1,0,1},{"Nappa",80,0,1,0},{"Vegeta",29,0,1,1}},
  -1,-1,0,{{0,{0,0}}},-1,{0,0},1,1,0,0x16u,0x10u,0x0u,0x0u,0x0u,0,0x0u} ,



 {5,{{"Goku",0,0,0,0},{"Gohan",13,0,0,1|2},{"Krillin",25,1,0,1|2},{"Yajirobe",301,0,0,1},{"Vegeta",29,0,1,0}},
  -1,-1,0,{{0,{0,0}}},-1,{0,0},1,1,0,0x0u,0xeu,0x0u,0x0u,0x0u,0,0x0u} ,
 {2,{{"Goku",0,0,0,0},{"Vegeta",30,0,1,0}},
  -1,-1,0,{{0,{0,0}}},-1,{0,0},1,1,1,0x0u,0x0u,0x0u,0x0u,0x0u,1,0x0u} ,
 {5,{{"Gohan",13,0,0,0},{"Krillin",25,1,0,0},{"Goku",0,0,0,1},{"Yajirobe",301,0,0,1},{"Vegeta",30,0,1,0}},
  -1,-1,0,{{0,{0,0}}},-1,{0,0},1,1,0,0xcu,0xcu,0x4u,0x4u,0x0u,1,0x0u} ,
 {4,{{"Gohan",13,0,0,0},{"Krillin",25,1,0,1},{"Goku",0,0,0,1},{"Vegeta",29,0,1,0}},
  -1,-1,0,{{0,{0,0}}},-1,{0,0},1,1,0,0x6u,0x2u,0x2u,0x4u,0x0u,1,0x0u} ,
 {5,{{"Krillin",25,1,0,0},{"Vegeta",29,0,1,0},{"Great Ape Gohan",180,0,1,0},{"Goku",0,0,0,1},{"Gohan",13,0,0,1}},
  -1,-1,0,{{0,{0,0}}},-1,{0,0},1,1,0,0x8u,0x10u,0x10u,0x18u,0x0u,0,0x4u} ,
 {4,{{"Krillin",25,1,0,0},{"Vegeta",29,0,1,0},{"Goku",0,0,0,1},{"Gohan",13,0,0,1}},
  -1,-1,0,{{0,{0,0}}},-1,{0,0},1,1,0,0x4u,0xcu,0x0u,0x4u,0x0u,1,0x0u} ,
 {7,{{"Krillin",25,1,0,0},{"Yamcha",26,1,0,0},{"Tenshinhan",27,1,1,0},{"Chaozu",28,1,1,0},{"Yajirobe",301,0,1,0},{"Kami",280,0,0,1},{"Mr. Popo",187,0,0,1}},
  -1,-1,0,{{0,{0,0}}},-1,{0,0},1,1,0,0x60u,0x60u,0x60u,0x0u,0x0u,0,0x0u,0x0u} ,
 {2,{{"Goku",0,0,0,0},{"King Kai",208,0,1,0}},
  -1,-1,0,{{0,{0,0}}},-1,{0,0},1,1,0,0x0u,0x0u,0x0u,0x0u,0x0u,0,0x0u,0x0u} ,
 {2,{{"Roshi",66,0,0,0},{"Offscreen",0,0,1,1}},-1,-1,0,{{0}},-1,{0,0},1,1},
 {2,{{"Goku",0,0,0,0},{"King Kai",208,0,1,0}},-1,-1,0,{{0}},-1,{0,0},1,1}

,
 {7,{{"Krillin",25,1,0,0},{"Yamcha",26,1,0,0},{"Tenshinhan",27,1,0,0},{"Chaozu",28,1,0,0},{"Yajirobe",301,0,0,0},{"Shorty",323,0,1,0},{"Scarface",324,0,1,0}},
 -1,-1,0,{{0}},-1,{0,0},1,1}
};




static const int stChapterPower[22][16]={
 {322,1500,-1,-1,-1},
 {334,206,1500,-1,-1},
 {416,408,1500,-1,-1},




 {408,-1,-1,-1,-1,-1,-1,-1,-1,-1},
 {981,3500,-1,-1,-1,-1,-1,-1,-1,-1},
 {1770,1480,1830,610,970,1770,1480,1830,610,970},
 {1830,1480,1770,3500,981,610,8000,1200,4000,18000,1200,1200,1200,1200,1200},
 {-1,-1,-1,-1,-1,-1,-1,-1,-1,-1},
 {-1,-1,-1,-1,-1,-1,-1,-1,-1,-1},
 {-1,-1,-1,-1,-1,-1,-1,-1,-1,-1},
 {-1,-1,-1,-1,-1,-1,-1,-1,-1,-1},
 {8000,981,1770,970,18000,-1,-1,-1,-1,-1},
 {-1,-1,-1,-1,-1,-1,-1,-1,-1,-1},
 {-1,-1,-1,-1,-1,-1,-1,-1,-1,-1},
 {-1,-1,-1,-1,-1,-1,-1,-1,-1,-1},
 {-1,-1,-1,-1,-1,-1,-1,-1,-1,-1},
 {-1,-1,-1,-1,-1,-1,-1,-1,-1,-1},
 {1770,1480,1830,610,970,-1,-1,-1,-1,-1},
 {-1,-1,-1,-1,-1,-1,-1,-1,-1,-1}

,
{0},
{0},
 {1770,1480,1830,610,970,800,800}
};





typedef struct StPunchArmor {int chapter;unsigned attackers,rivals;} StPunchArmor;
static const StPunchArmor stPunchArmor[]={
 {0,0x1u,0x2u},
 {1,0x3u,0x4u},
 {2,0x3u,0x4u},
 {3,0x1u,0x2u},
 {4,0x1u,0x2u},
 {6,0x3fu,0x100u},
 {11,0xeu,0x10u}
};

static int ST_PunchArmorForm(int chapter,int byChara){return !(chapter==11&&byChara==180);}
static int ST_PunchArmor(int chapter,int byCast,int atCast){
 unsigned i;
 if(byCast<0||byCast>=16||atCast<0||atCast>=16)return 0;
 for(i=0;i<sizeof(stPunchArmor)/sizeof(stPunchArmor[0]);i++)
  if(stPunchArmor[i].chapter==chapter)return (stPunchArmor[i].attackers>>byCast&1u)&&(stPunchArmor[i].rivals>>atCast&1u);
 return 0;
}

static const char *const stFailText[2][2]={{"Earth still needs you. Try again.","La Tierra a\303\272n te necesita. Vuelve a intentarlo."},{"Retry chapter.","Reintentar el cap\303\255tulo."}};
static const char *const stLeaves[2]={"Raditz leaves.","Raditz se marcha."};




enum { ST_SET_INTRO, ST_SET_CANON, ST_SET_ALT, ST_SET_COMBAT, ST_SET_LEAVES, ST_SET_BRIDGE, ST_SET_LEAVES_ALT,
       ST_SET_EVENT0 };
# 528 "port/include/mod_story.h"
enum { ST_CUE_TIME, ST_CUE_RIVAL_HP, ST_CUE_PLAYER_HP };

typedef struct StCue {int kind,value;StLine line;} StCue;
typedef struct StScene {const char *rivalSpeaker;int canonFirst,cueCount;StCue cue[8];} StScene;
static const StScene stScenes[22]={
 {"Raditz",1,2,{

  {ST_CUE_TIME,6,{"Raditz",{"You're wasting my time. I'm looking for Kakarot.","No me hagas perder el tiempo. Estoy buscando a Kakarotto."}}},

  {ST_CUE_PLAYER_HP,50,{"Raditz",{"You can't stop me with attacks like that.","No vas a detenerme con ataques as\303\255."}}},
                                                                                 }},
 {"Raditz",0,4,{

  {ST_CUE_TIME,5,{"Raditz",{"You brought a friend, Kakarot? It won't help.","\302\277Trajiste a un amigo, Kakarotto? No les servir\303\241."}}},
  {ST_CUE_RIVAL_HP,60,{"Krillin",{"Goku, we need to catch his tail!","\302\241Goku, tenemos que agarrarle la cola!"}}},
  {ST_CUE_PLAYER_HP,50,{"Raditz",{"You would rather die than stand with your own people?","\302\277Prefieres morir antes que unirte a los tuyos?"}}},
  {ST_CUE_RIVAL_HP,30,{"Goku",{"Krillin, now! Don't let him get away!","\302\241Krilin, ahora! No dejes que escape!"}}}}},
 {"Raditz",0,3,{

  {ST_CUE_TIME,8,{"Piccolo",{"His armor is tough. Keep him busy while I line up the shot.","Su armadura es resistente. Distr\303\241elo mientras apunto."}}},
  {ST_CUE_TIME,16,{"Goku",{"I'll hold him still. Take your shot when you're ready.","Yo lo sujetar\303\251. Dispara cuando tengas una oportunidad."}}},
  {ST_CUE_RIVAL_HP,70,{"Raditz",{"You think I'll let you aim that attack at me?","\302\277Crees que voy a dejar que apuntes ese ataque contra m\303\255?"}}},}},
 {"Gohan",0,1,{
  {ST_CUE_TIME,12,{"Piccolo",{"Gohan, come back to your senses!","\302\241Gohan, vuelve en ti!"}} }}},
 {"Piccolo",0,2,{
  {ST_CUE_TIME,6,{"Piccolo",{"Good. Now dodge the next one.","Bien. Ahora esquiva el siguiente."}} },
  {ST_CUE_RIVAL_HP,60,{"Gohan",{"I did it!","\302\241Lo logr\303\251!"}} }}},
 {"Krillin's double",0,0,{{0}}},
 {"Nappa",0,4,{
  {ST_CUE_TIME,1,{"Tenshinhan",{"I'll take the first one!","\302\241Yo me encargo del primero!"}} },
  {ST_CUE_RIVAL_HP,90,{"Chaozu",{"Tien, I can't hold him much longer!","\302\241Tenshinhan, no podr\303\251 aguantarlo mucho m\303\241s!"}} },
  {ST_CUE_RIVAL_HP,85,{"Piccolo",{"Gohan, stay behind me!","\302\241Gohan, qu\303\251date detr\303\241s de m\303\255!"}} },
  {ST_CUE_RIVAL_HP,45,{"Gohan",{"Dad made it! He's here!","\302\241Pap\303\241 lleg\303\263! \302\241Est\303\241 aqu\303\255!"}} }}},
 {"Saibaman",0,0,{{0}}},
 {"Nappa",0,2,{
  {ST_CUE_RIVAL_HP,90,{"Chaozu",{"Tien, I can't hold him much longer!","\302\241Tenshinhan, no podr\303\251 aguantarlo mucho m\303\241s!"}} },
  {ST_CUE_RIVAL_HP,85,{"Piccolo",{"Gohan, stay behind me!","\302\241Gohan, qu\303\251date detr\303\241s de m\303\255!"}} }}},
 {"Nappa",0,2,{
  {ST_CUE_RIVAL_HP,55,{"Gohan",{"Dad made it! He's here!","\302\241Pap\303\241 lleg\303\263! \302\241Est\303\241 aqu\303\255!"}} },
  {ST_CUE_RIVAL_HP,50,{"Nappa",{"He won't make it in time.","No llegar\303\241 a tiempo."}} }}},
 {"Nappa",0,0,{{0}}},
 {"Vegeta",0,0,{{0}}},
 {"Vegeta",0,0,{{0}}},
 {"Vegeta",0,0,{{0}}},
 {"Vegeta",0,0,{{0}}},
 {"Vegeta",0,0,{{0}}},
 {"Vegeta",0,0,{{0}}},
 {"Tenshinhan",0,0,{{0}}},
 {"King Kai",0,0,{{0}}}

,
{0},
{0},
 {"Shorty",0,3,{
 {ST_CUE_TIME,8,{"Shorty",{"You call that a team? You're getting in each other's way!","\302\277Eso es un equipo? \302\241No hacen m\303\241s que estorbarse!"}}},
 {ST_CUE_RIVAL_HP,50,{"Tenshinhan",{"They can be hurt. Keep the pressure on together!","Podemos herirlos. \302\241Mantengamos la presi\303\263n entre todos!"}}},
 {ST_CUE_PLAYER_HP,40,{"Yamcha",{"Don't let them separate us! Cover Krillin!","\302\241No dejen que nos separen! \302\241Cubran a Krilin!"}}}}}
};






enum { ST_EVENT_GOHAN = 1, ST_EVENT_BEAM = 2, ST_EVENT_SCENE = 3, ST_EVENT_MOON = 4 };





enum { ST_TRIG_RIVAL_HP, ST_TRIG_RIVAL_PCT, ST_TRIG_TIME, ST_TRIG_AFTER };
# 607 "port/include/mod_story.h"
typedef struct StEvent {int threshold,kind,lineCount,switchCast;StLine line[6];
 int trigger,autoStart,damage;unsigned killMask,removeMask,showMask;int canon,switchToLead;
 int transformCast,transformTo;

 unsigned enterMask,exitMask;
 int handTo;
 int refill;
 int koAlt;


 int altCount;StLine alt[2];
 int attackCast,attackTech,attackTarget,counterCast,counterTech,chargeCast;

 int checkpoint;
 int choreo;
 int helperCast;
} StEvent;






typedef struct StEvents {int count;StEvent event[16];} StEvents;
static const StEvents stEvents[22]={


 {1,{{60,ST_EVENT_SCENE,2,-1,
   {{"Piccolo",{"I only need one opening. I'll find it.","Solo necesito una abertura. La encontrar\303\251."}},
   {"Piccolo",{"I hit him clean... and he barely moved.","\302\241Le di de lleno... y apenas retrocedi\303\263!"}}},
   ST_TRIG_RIVAL_PCT,0,0,0x0u,0x0u,0x0u,0,0,0,0,0x0u,0x0u,0,0,0,0,{{0,{0,0}}},1,2,2,0,0,1}}},
 {0},
 {3,{{20000,ST_EVENT_GOHAN,4,-1,
   {{"Gohan",{"Get away from my dad!","\302\241Al\303\251jate de mi pap\303\241!"}},
   {"Raditz",{"What...? That power came from the boy?","\302\277Qu\303\251...? \302\277Ese poder sali\303\263 del ni\303\261o?"}},
   {"Goku",{"Gohan, get back to safety!","\302\241Gohan, ponte a salvo!"}},
   {"Piccolo",{"He got him! Goku, don't let him recover.","\302\241Lo alcanz\303\263! Goku, no le des tiempo para recuperarse."}}, }},
     {10000,ST_EVENT_BEAM,4,0,
   {{"Goku",{"Piccolo, now!","\302\241Piccoro, ahora!"}},
   {"Piccolo",{"The shot will go through you too!","\302\241El ataque te atravesar\303\241 tambi\303\251n!"}},
   {"Goku",{"Do it! I'm not letting him go.","\302\241Hazlo! No voy a soltarlo."}},
   {"Raditz",{"Kakarot! You'll die with me!","\302\241Kakarotto! \302\241Vas a morir conmigo!"}}, },
   ST_TRIG_RIVAL_HP,0,0,0,0,0,1},
 {80,ST_EVENT_SCENE,6,-1,
  {{"Goku",{"I've got your tail! Piccolo, get ready!","Tengo tu cola. Piccoro, preparate."}},
   {"Raditz",{"Please, Kakarot! I'll leave this planet. I swear!","Por favor, Kakarotto. Dejare este planeta. Lo juro."}},
   {"Goku",{"You promise you won't hurt anyone else?","Prometes no hacerle dano a nadie mas?"}},
   {"Piccolo",{"Don't let go! He's lying to you!","No lo sueltes. Te esta mintiendo."}},
   {"Raditz",{"You fool! You should never have trusted me!","Necio. Nunca debiste confiar en mi."}},
   {"Goku",{"Gohan... stay back!","Gohan... alejate."}}},
  ST_TRIG_RIVAL_PCT}}}
,

 {2,{{1,ST_EVENT_SCENE,1,-1,
   {{"Piccolo",{"Gohan...? The moon is making him transform!","\302\277Gohan...? \302\241La luna lo est\303\241 transformando!"}} },
   ST_TRIG_TIME,1,0,0x0u,0x0u,0x0u,0,0,1,180},
  {45,ST_EVENT_MOON,2,-1,
   {{"Piccolo",{"I have to stop this before he hurts himself.","Tengo que detenerlo antes de que se haga da\303\261o."}} ,
   {"Piccolo",{"I won't let that tail put anyone in danger again.","No dejar\303\251 que esa cola vuelva a poner a nadie en peligro."}} },
   ST_TRIG_RIVAL_PCT,0,0,0x0u,0x0u,0x0u,1,0}}},
 {1,{{30,ST_EVENT_SCENE,2,-1,
   {{"Piccolo",{"Enough holding back. Show me what this year has made of you!","Basta de contenerte. \302\241Mu\303\251strame en qu\303\251 te ha convertido este a\303\261o!"}} ,
   {"Gohan",{"Here I come, Mr. Piccolo!","\302\241All\303\241 voy, se\303\261or Piccoro!"}} },
   ST_TRIG_RIVAL_PCT,1,0,0x0u,0x0u,0x0u,1,0,0,0,0x0u,0x0u,0,0,0,0,{{0,{0,0}}},1,-1,2,0,0,0,0,6,0}}},
 {1,{{10,ST_EVENT_SCENE,4,-1,
   {{"Mr. Popo",{"Don't chase your double. Cover the fighter beside you.","No persigan a su doble. Protejan a quien tienen al lado."}} ,
   {"Krillin",{"Mine already knows what I'm about to do!","\302\241El m\303\255o ya sabe lo que voy a hacer!"}} ,
   {"Yamcha",{"Then let's change the rhythm.","Entonces cambiemos el ritmo."}} ,
   {"Tenshinhan",{"Together, now!","\302\241Ahora, juntos!"}} },
   ST_TRIG_TIME,0,0,0x0u,0x0u,0x0u,0,0}}},


 {11,{{40,ST_EVENT_SCENE,5,-1,
   {{"Vegeta",{"Stay down.","No te levantes."}} ,
   {"Krillin",{"Vegeta just killed one of his own...","Vegeta acaba de matar a uno de los suyos..."}} ,
   {"Yamcha",{"Stay back, Krillin. I've got this one.","Krilin, qu\303\251date atr\303\241s. Yo me encargo."}} ,
   {"Krillin",{"Don't let your guard down!","\302\241No te conf\303\255es!"}} ,
   {"Yamcha",{"I can handle one Saibaiman.","Puedo con un Saibaiman."}} },
   ST_TRIG_RIVAL_PCT,0,0,0x0u,0x80u,0x206u,0,0,0,0,0x2002u,0x1u,2,0,0,0,{{0}},10,2,8,0,0,10,0,5},
  {25,ST_EVENT_SCENE,4,-1,
   {{"Yamcha",{"Was that all?","\302\277Eso era todo?"}} ,
   {"Krillin",{"Yamcha, let go! It's going to blow!","\302\241Yamcha, su\303\251ltalo! \302\241Va a explotar!"}} ,
   {"Krillin",{"Yamcha! Everyone, get back!","\302\241Yamcha! \302\241Al\303\251jense todos!"}} ,
   {"Piccolo",{"Gohan, behind me!","\302\241Gohan, detr\303\241s de m\303\255!"}} },
   ST_TRIG_RIVAL_PCT,0,0,0x2u,0x2000u,0x1cu,0,0,0,0,0x5c0cu,0x0u,3,0,1,2,{{"Yamcha",{"I almost let my guard down. Thanks for the warning.","Casi me conf\303\255o. Gracias por avisarme."}} ,{"Krillin",{"Next time, we celebrate after it stops moving.","La pr\303\263xima vez, lo celebramos cuando deje de moverse."}} },14,4,2,0,0,0,0,1},
  {30,ST_EVENT_SCENE,5,-1,
   {{"Gohan",{"I didn't see it coming...","No lo vi venir..."}} ,
   {"Piccolo",{"That's why you keep your eyes on it.","Por eso no debes apartar la mirada."}} ,
   {"Nappa",{"Is that all you can do?","\302\277Eso es todo lo que pueden hacer?"}} ,
   {"Tenshinhan",{"My arm...! Chiaotzu, stay back!","Mi brazo...! Chaozu, no te acerques!"}} ,
   {"Chaozu",{"Tenshinhan!","\302\241Tenshinhan!"}} },
   ST_TRIG_RIVAL_PCT,0,0,0x0u,0x7c80u,0x130u,0,0,0,0,0x131u,0x0u,1,0},
  {80,ST_EVENT_SCENE,4,-1,
   {{"Chaozu",{"I'm holding him, Tien. Do it now!","\302\241Lo tengo sujeto, Tenshinhan! \302\241Hazlo ahora!"}} ,
   {"Tenshinhan",{"Chiaotzu, no! Let him go!","\302\241Chaozu, no! \302\241Su\303\251ltalo!"}} ,
   {"Chaozu",{"Thank you for always standing by me.","Gracias por estar siempre a mi lado."}} ,
   {"Krillin",{"He's still standing...","Sigue en pie..."}} },
   ST_TRIG_RIVAL_PCT,0,3000,0x0u,0x20u,0x0u,0,0,0,0,0x0u,0x0u,0,0,2,2,{{"Tenshinhan",{"We did it! Chiaotzu, stay with me.","\302\241Lo conseguimos! Chaozu, qu\303\251date conmigo."}} ,{"Nappa",{"No... I couldn't have lost to them.","No... No puedo haber perdido contra ellos."}} },6,4,9,0,0,0,1,1},
  {60,ST_EVENT_SCENE,4,-1,
   {{"Tenshinhan",{"I won't let this end here!","\302\241No dejar\303\251 que esto termine aqu\303\255!"}} ,
   {"Piccolo",{"Tien, don't use all your strength!","\302\241Tenshinhan, no uses toda tu fuerza!"}} ,
   {"Tenshinhan",{"This is for Chiaotzu... and everyone still standing!","\302\241Esto es por Chaozu... y por todos los que siguen en pie!"}} ,
   {"Nappa",{"Even that couldn't bring me down.","Ni siquiera eso pudo derribarme."}} },
   ST_TRIG_RIVAL_PCT,0,6000,0x1u,0x0u,0x0u,0,0,0,0,0x0u,0x0u,4,0,2,2,{{"Nappa",{"No... I couldn't have lost to them.","No... No puedo haber perdido contra ellos."}} ,{"Narrator",{"Alternate victory. This outcome changes what happened in this encounter.","Victoria alternativa. Este desenlace cambia lo ocurrido en este encuentro."}} },1,4,9,0,0,0},
  {2,ST_EVENT_SCENE,5,-1,
   {{"Krillin",{"Goku will come. We just have to hold on a little longer.","Goku vendr\303\241. Solo tenemos que resistir un poco m\303\241s."}} ,
   {"Vegeta",{"Kakarot... Very well. I'll give him three hours.","Kakarotto... Muy bien. Le dar\303\251 tres horas."}} ,
   {"Nappa",{"And if he doesn't come?","\302\277Y si no aparece?"}} ,
   {"Vegeta",{"Then finish them. I won't wait any longer.","Entonces acaba con ellos. No esperar\303\251 m\303\241s."}} ,
   {"Narrator",{"Three hours later...","Tres horas despu\303\251s..."}} },
   ST_TRIG_AFTER,1,0,0x0u,0x0u,0x200u,0,0,0,0,0x0u,0x0u,0,0},
  {50,ST_EVENT_SCENE,4,-1,
   {{"Piccolo",{"Krillin, distract him. Gohan, wait for my signal.","Krilin, distr\303\241elo. Gohan, espera mi se\303\261al."}} ,
   {"Gohan",{"I...","Yo..."}} ,
   {"Nappa",{"You thought I'd leave my tail unguarded?","\302\277Cre\303\255an que dejar\303\255a mi cola desprotegida?"}} ,
   {"Piccolo",{"Fall back!","\302\241Retrocedan!"}} },
   ST_TRIG_RIVAL_PCT,0,0,0x0u,0x0u,0x0u,0,0,0,0,0x0u,0x0u,0,0,2,2,{{"Gohan",{"Mr. Piccolo! We're still here!","\302\241Se\303\261or Piccoro! \302\241Seguimos aqu\303\255!"}} ,{"Piccolo",{"And we will be if we keep our guard up.","Y seguiremos si no bajamos la guardia."}} }},
  {40,ST_EVENT_SCENE,5,-1,
   {{"Gohan",{"Mr. Piccolo! Why...?","\302\241Se\303\261or Piccoro! \302\277Por qu\303\251...?"}} ,
   {"Piccolo",{"Because I wasn't going to let it hit you.","Porque no iba a dejar que te alcanzara."}} ,
   {"Gohan",{"Don't go...","No se vaya..."}} ,
   {"Piccolo",{"Keep going, Gohan.","Sigue adelante, Gohan."}} ,
   {"Gohan",{"Mr. Piccolo!","\302\241Se\303\261or Piccoro!"}} },
   ST_TRIG_RIVAL_PCT,0,0,0x8u,0x0u,0x0u,0,0,0,0,0x0u,0x0u,5,0,2,2,{{"Gohan",{"Mr. Piccolo! We're still here!","\302\241Se\303\261or Piccoro! \302\241Seguimos aqu\303\255!"}} ,{"Piccolo",{"And we will be if we keep our guard up.","Y seguiremos si no bajamos la guardia."}} },9,2,5,0,0,0},
  {2,ST_EVENT_SCENE,6,-1,
   {{"Krillin",{"Without Piccolo, the Dragon Balls are gone too.","Sin Piccoro, las Esferas del Drag\303\263n tambi\303\251n desaparecen."}} ,
   {"Gohan",{"I'll never forgive you!","\302\241No te lo perdonar\303\251!"}} ,
   {"Goku",{"Gohan... Krillin... tell me who else fell.","Gohan... Krilin... d\303\255ganme qui\303\251nes m\303\241s cayeron."}} ,
   {"Krillin",{"Yamcha, Tien, Chiaotzu... Piccolo saved Gohan.","Yamcha, Tenshinhan, Chaozu... Piccoro salv\303\263 a Gohan."}} ,
   {"Goku",{"I'm sorry. I'm here now.","Perd\303\263nenme. Ya estoy aqu\303\255."}} ,
   {"Nappa",{"So you're Kakarot. Let's see what you can do.","As\303\255 que t\303\272 eres Kakarotto. Veamos qu\303\251 sabes hacer."}} },
   ST_TRIG_AFTER,1,0,0x0u,0x0u,0x0u,0,0,0,0,0x40u,0x14u,7,0,0,0,{{0,{0,0}}},5,4,9,0,0,5,1},
  {75,ST_EVENT_SCENE,1,-1,
   {{"Vegeta",{"Over eight thousand...!","\302\241M\303\241s de ocho mil...!"}}},
   ST_TRIG_RIVAL_PCT,0,0,0x0u,0x0u,0x214u,0,0,0,0,0x0u,0x0u,0,0},
  {10000,ST_EVENT_SCENE,3,-1,
   {{"Vegeta",{"Nappa, stop! You're no match for him!","\302\241Nappa, detente! \302\241No puedes con \303\251l!"}} ,
   {"Nappa",{"Then I'll finish those two first!","\302\241Entonces acabar\303\251 primero con esos dos!"}} ,
   {"Goku",{"You won't touch them! Kaioken!","\302\241No les pondr\303\241s una mano encima! \302\241Kaioken!"}} },
   ST_TRIG_RIVAL_HP,1,1000000,0x0u,0x0u,0x0u,1,0,0,0,0x0u,0x0u,0,0,0,0,{{0,{0,0}}},7,3,9,0,0,0}}},
 {1,{{25,ST_EVENT_SCENE,4,-1,
   {{"Yamcha",{"Was that all?","\302\277Eso era todo?"}} ,
   {"Krillin",{"Yamcha, let go! It's going to blow!","\302\241Yamcha, su\303\251ltalo! \302\241Va a explotar!"}} ,
   {"Krillin",{"Yamcha! Everyone, get back!","\302\241Yamcha! \302\241Al\303\251jense todos!"}} ,
   {"Piccolo",{"Gohan, behind me!","\302\241Gohan, detr\303\241s de m\303\255!"}} },
   ST_TRIG_RIVAL_PCT,0,0,0x1u,0x10u,0xeu,1,0}}},
 {2,{{75,ST_EVENT_SCENE,4,-1,
   {{"Chaozu",{"I'm holding him, Tien. Do it now!","\302\241Lo tengo sujeto, Tenshinhan! \302\241Hazlo ahora!"}} ,
   {"Tenshinhan",{"Chiaotzu, no! Let him go!","\302\241Chaozu, no! \302\241Su\303\251ltalo!"}} ,
   {"Chaozu",{"Thank you for always standing by me.","Gracias por estar siempre a mi lado."}} ,
   {"Krillin",{"He's still standing...","Sigue en pie..."}} },
   ST_TRIG_RIVAL_PCT,0,8000,0x0u,0x2u,0x0u,0,0},
  {50,ST_EVENT_SCENE,3,-1,
   {{"Tenshinhan",{"I won't let this end here!","\302\241No dejar\303\251 que esto termine aqu\303\255!"}} ,
   {"Piccolo",{"Tien, don't use all your strength!","\302\241Tenshinhan, no uses toda tu fuerza!"}} ,
   {"Tenshinhan",{"This is for Chiaotzu... and everyone still standing!","\302\241Esto es por Chaozu... y por todos los que siguen en pie!"}} },
   ST_TRIG_RIVAL_PCT,0,6000,0x1u,0x0u,0x0u,1,0}}},
 {2,{{80,ST_EVENT_SCENE,4,-1,
   {{"Piccolo",{"Krillin, distract him. Gohan, wait for my signal.","Krilin, distr\303\241elo. Gohan, espera mi se\303\261al."}} ,
   {"Gohan",{"I...","Yo..."}} ,
   {"Nappa",{"You thought I'd leave my tail unguarded?","\302\277Cre\303\255an que dejar\303\255a mi cola desprotegida?"}} ,
   {"Piccolo",{"Fall back!","\302\241Retrocedan!"}} },
   ST_TRIG_RIVAL_PCT,0,0,0x0u,0x0u,0x0u,0,0},
  {45,ST_EVENT_SCENE,5,-1,
   {{"Gohan",{"Mr. Piccolo! Why...?","\302\241Se\303\261or Piccoro! \302\277Por qu\303\251...?"}} ,
   {"Piccolo",{"Because I wasn't going to let it hit you.","Porque no iba a dejar que te alcanzara."}} ,
   {"Gohan",{"Don't go...","No se vaya..."}} ,
   {"Piccolo",{"Keep going, Gohan.","Sigue adelante, Gohan."}} ,
   {"Gohan",{"Mr. Piccolo!","\302\241Se\303\261or Piccoro!"}} },
   ST_TRIG_RIVAL_PCT,0,0,0x1u,0x0u,0x0u,1,0}}},
 {1,{{40,ST_EVENT_SCENE,3,-1,
   {{"Vegeta",{"Get up, Nappa.","Lev\303\241ntate, Nappa."}} ,
   {"Nappa",{"Vegeta... help me.","Vegeta... ay\303\272dame."}} ,
   {"Goku",{"He was your partner.","Era tu compa\303\261ero."}} },
   ST_TRIG_RIVAL_PCT,0,1000000,0x0u,0x0u,0x16u,1,0}}},


 {16,{{80,ST_EVENT_SCENE,3,-1,
   {{"Goku",{"Kaioken isn't enough. I have to push it further.","El Kaioken no basta. Tengo que llevarlo m\303\241s lejos."}} ,
   {"King Kai",{"Goku, your body can't take much more!","\302\241Goku, tu cuerpo no soportar\303\241 mucho m\303\241s!"}} ,
   {"Goku",{"I know. I have to finish this before I collapse.","Lo s\303\251. Tengo que terminar antes de caer."}} },
   ST_TRIG_RIVAL_PCT,0,0,0x0u,0x0u,0x0u,0,0,0,231,0x0u,0x0u,0,0,2,2,{{"Goku",{"Enough, Vegeta. You can still leave.","Ya basta, Vegeta. Todav\303\255a puedes irte."}} ,{"Vegeta",{"Don't think I'll forget this humiliation.","No creas que voy a olvidar esta humillaci\303\263n."}} }},
  {60,ST_EVENT_SCENE,3,-1,
   {{"Vegeta",{"You want to save this planet? Then stop my attack!","\302\277Quieres salvar este planeta? \302\241Entonces det\303\251n mi ataque!"}} ,
   {"Goku",{"I won't let you destroy Earth!","\302\241No dejar\303\251 que destruyas la Tierra!"}} ,
   {"Goku",{"Kaioken... times four!","\302\241Kaioken... por cuatro!"}} },
   ST_TRIG_RIVAL_PCT,0,8000,0x0u,0x0u,0x0u,0,0,0,0,0x0u,0x0u,0,0,2,2,{{"Goku",{"Enough, Vegeta. You can still leave.","Ya basta, Vegeta. Todav\303\255a puedes irte."}} ,{"Vegeta",{"Don't think I'll forget this humiliation.","No creas que voy a olvidar esta humillaci\303\263n."}} },1,4,5,5,4,0},
  {1,ST_EVENT_SCENE,5,-1,
   {{"Goku",{"My body can't take that power again.","Mi cuerpo no soportar\303\241 otra vez ese poder."}} ,
   {"Vegeta",{"That still won't be enough to defeat me, Kakarot.","Eso a\303\272n no bastar\303\241 para derrotarme, Kakarotto."}} ,
   {"Vegeta",{"The moon is gone. I'll make another.","La luna ya no est\303\241. Har\303\251 otra."}} ,
   {"Goku",{"What are you doing?","\302\277Qu\303\251 est\303\241s haciendo?"}} ,
   {"Vegeta",{"Now you'll see a Saiyan's true power.","Ahora conocer\303\241s el verdadero poder Saiyajin."}} },
   ST_TRIG_AFTER,1,0,0x0u,0x0u,0x0u,0,0,4,30,0x0u,0x0u,0,0,0,0,{{0,{0,0}}},0,0,0,0,0,0,1},
  {3,ST_EVENT_SCENE,2,-1,
   {{"Goku",{"So that's what my tail was for...","As\303\255 que para eso serv\303\255a mi cola..."}} ,
   {"Vegeta",{"Now you understand what it means to be a Saiyan.","Ahora entiendes lo que significa ser un Saiyajin."}} },
   ST_TRIG_AFTER,1,0,0x0u,0x0u,0x0u,0,0,0,0,0x0u,0x0u,0,0},
  {75,ST_EVENT_SCENE,3,-1,
   {{"Goku",{"I need a few seconds... don't let him get close!","Necesito unos segundos... \302\241no dejes que se acerque!"}} ,
   {"Goku",{"Earth... lend me your energy.","Tierra... pr\303\251stame tu energ\303\255a."}} ,
   {"Vegeta",{"I won't give you time!","\302\241No te dar\303\251 tiempo!"}} },
   ST_TRIG_RIVAL_PCT,0,0,0x1u,0x0u,0x0u,0,0,0,0,0x6u,0x0u,2,0,2,1,{{"Krillin",{"Goku, hold on! He can't keep fighting!","\302\241Goku, aguanta! \302\241Ya no puede seguir!"}} },0,0,0,0,0,1},
  {1,ST_EVENT_SCENE,3,-1,
   {{"Gohan",{"Let go of my dad!","\302\241Suelta a mi pap\303\241!"}} ,
   {"Krillin",{"Gohan, stay clear of his tail!","Gohan, \302\241al\303\251jate de su cola!"}} ,
   {"Yajirobe",{"I came to watch... not fight a giant ape!","Yo ven\303\255a a mirar... \302\241no a pelear con un mono gigante!"}} },
   ST_TRIG_AFTER,1,0,0x0u,0x0u,0x8u,0,0,0,0,0x0u,0x0u,0,0},
  {55,ST_EVENT_SCENE,3,-1,
   {{"Krillin",{"Yajirobe, get his tail! Now!","\302\241Yajirobe, ve por su cola! \302\241Ahora!"}} ,
   {"Krillin",{"Watch out! He's turning around!","\302\241Cuidado! \302\241Se est\303\241 dando la vuelta!"}} ,
   {"Yajirobe",{"When did I agree to this? Fine... I'm going!","\302\277Cu\303\241ndo acept\303\251 esto? Est\303\241 bien... \302\241Ya voy!"}} },
   ST_TRIG_RIVAL_PCT,0,0,0x0u,0x0u,0x8u,0,0,4,29,0x0u,0x0u,0,0,2,1,{{"Krillin",{"Goku, hold on! He can't keep fighting!","\302\241Goku, aguanta! \302\241Ya no puede seguir!"}} },4,-1,5,0,0,0,0,2},
  {1,ST_EVENT_SCENE,3,-1,
   {{"Vegeta",{"My tail!","\302\241Mi cola!"}} ,
   {"Krillin",{"Yajirobe, you cut his tail!","\302\241Yajirobe, le cortaste la cola!"}} ,
   {"Yajirobe",{"Don't shout! Now he's after me!","\302\241No grites! \302\241Ahora viene por m\303\255!"}} },
   ST_TRIG_AFTER,1,0,0x0u,0x0u,0x8u,0,0,0,0,0x0u,0x0u,0,0},
  {1,ST_EVENT_SCENE,3,-1,
   {{"Gohan",{"Get to Dad! I'll keep Vegeta busy.","\302\241Ve por pap\303\241! Yo distraer\303\251 a Vegeta."}} ,
   {"Krillin",{"Goku, save your strength. I'll take the Spirit Bomb.","Goku, guarda tus fuerzas. Yo me encargo de la Genkidama."}} ,
   {"Goku",{"There's still energy in it. Krillin, throw it when you see an opening!","A\303\272n queda energ\303\255a. Krilin, \302\241l\303\241nzala cuando veas una abertura!"}} },
   ST_TRIG_AFTER,1,0,0x0u,0x0u,0x0u,0,0,0,0,0x0u,0x0u,0,0,0,0,{{0,{0,0}}},3,-1,1,0,0,0,0,3},
  {30,ST_EVENT_SCENE,3,-1,
   {{"Krillin",{"You want me to throw it?","\302\277Quieres que la lance yo?"}} ,
   {"Goku",{"Yes. Wait for an opening. Gohan can't hold him much longer.","S\303\255. Espera una abertura. Gohan no podr\303\241 contenerlo mucho m\303\241s."}} ,
   {"Krillin",{"All right. I won't let you down.","De acuerdo. No voy a fallarles."}} },
   ST_TRIG_RIVAL_PCT,0,0,0x0u,0x0u,0x0u,0,0,0,0,0x0u,0x0u,0,0,2,1,{{"Gohan",{"This time, we made it in time.","Esta vez llegamos a tiempo."}} },0,0,0,0,0,0,1},
  {20,ST_EVENT_SCENE,4,-1,
   {{"Krillin",{"Now!","\302\241Ahora!"}} ,
   {"Vegeta",{"That attack won't reach me!","\302\241Ese ataque no me alcanzar\303\241!"}} ,
   {"Gohan",{"It's coming this way!","\302\241Viene hacia aqu\303\255!"}} ,
   {"Goku",{"Gohan, send it back!","\302\241Gohan, devu\303\251lvela!"}} },
   ST_TRIG_RIVAL_PCT,0,1000000,0x0u,0x0u,0x0u,0,0,0,0,0x0u,0x0u,0,0,2,1,{{"Gohan",{"This time, we made it in time.","Esta vez llegamos a tiempo."}} },3,4,5,0,0,3,0,4,0},
  {1,ST_EVENT_SCENE,6,1,
   {{"Krillin",{"It hit him!","\302\241Le dio!"}} ,
   {"Gohan",{"Did we get him...?","\302\277Lo derrotamos...?"}} ,
   {"Vegeta",{"Not... yet.","Todav\303\255a... no."}} ,
   {"Vegeta",{"His tail... Gohan, look out!","Su cola... \302\241Gohan, cuidado!"}} ,
   {"Goku",{"Gohan... look up.","Gohan... mira hacia arriba."}} ,
   {"Krillin",{"The artificial moon is still there!","\302\241La luna artificial sigue ah\303\255!"}} },
   ST_TRIG_AFTER,1,0,0x0u,0x0u,0x0u,0,0,1,180,0x0u,0x0u,3,0},
  {8,ST_EVENT_SCENE,3,1,
   {{"Krillin",{"Gohan, it's me! Can you hear me?","\302\241Gohan, soy yo! \302\277Puedes o\303\255rme?"}} ,
   {"Goku",{"Listen to me! Vegeta is right in front of you!","\302\241Esc\303\272chame! \302\241Vegeta est\303\241 justo delante de ti!"}} ,
   {"Vegeta",{"A child won't defeat me!","\302\241Un ni\303\261o no va a derrotarme!"}} },
   ST_TRIG_AFTER,1,0,0x0u,0x0u,0x0u,0,1,0,0,0x0u,0x0u,0,0},
  {10,ST_EVENT_SCENE,2,-1,
   {{"Krillin",{"Gohan... he's breathing. He's alive.","Gohan... respira. Sigue vivo."}} ,
   {"Vegeta",{"I... can't get up.","No... puedo levantarme."}} },
   ST_TRIG_AFTER,0,1000000,0x0u,0x0u,0x0u,0,0,1,13,0x0u,0x0u,0,0,0,0,{{0,{0,0}}},5,-1,2,0,0,0},
  {2,ST_EVENT_SCENE,6,-1,
   {{"Krillin",{"After everything he did... we should finish this!","Despu\303\251s de todo lo que hizo... \302\241debemos acabar con esto!"}} ,
   {"Goku",{"Krillin... wait. Let him go.","Krilin... espera. D\303\251jalo ir."}} ,
   {"Krillin",{"Goku, think of Yamcha. Think of the others.","Goku, piensa en Yamcha. Piensa en los dem\303\241s."}} ,
   {"Goku",{"I haven't forgotten them. I'll face Vegeta again when we're stronger.","No los he olvidado. Volver\303\251 a enfrentarme a Vegeta cuando seamos m\303\241s fuertes."}} ,
   {"Krillin",{"You're asking a lot of us.","Nos est\303\241s pidiendo mucho."}} ,
   {"Goku",{"I know. This time, I'm asking for myself.","Lo s\303\251. Esta vez te lo pido por m\303\255."}} },
   ST_TRIG_AFTER,1,0,0x0u,0x0u,0x0u,0,0,0,0,0x0u,0x0u,0,0},
  {1,ST_EVENT_SCENE,3,-1,
   {{"Krillin",{"All right. But be ready when he comes back.","Est\303\241 bien. Pero prep\303\241rate cuando vuelva."}} ,
   {"Vegeta",{"Don't expect gratitude. I'll remember this day.","No esperes que te lo agradezca. Recordar\303\251 este d\303\255a."}} ,
   {"Krillin",{"We will too.","Nosotros tambi\303\251n."}} },
   ST_TRIG_AFTER,1,0,0x0u,0x0u,0x0u,1,0,0,0,0x0u,0x0u,0,0}}},
 {2,{{3,ST_EVENT_SCENE,2,-1,
   {{"Goku",{"So that's what my tail was for...","As\303\255 que para eso serv\303\255a mi cola..."}} ,
   {"Vegeta",{"Now you understand what it means to be a Saiyan.","Ahora entiendes lo que significa ser un Saiyajin."}} },
   ST_TRIG_TIME,0,0,0x0u,0x0u,0x0u,0,0},
  {70,ST_EVENT_SCENE,2,-1,
   {{"Goku",{"I need a few seconds... don't let him get close!","Necesito unos segundos... \302\241no dejes que se acerque!"}} ,
   {"Goku",{"Earth... lend me your energy.","Tierra... pr\303\251stame tu energ\303\255a."}} },
   ST_TRIG_RIVAL_PCT,0,0,0x1u,0x0u,0x0u,1,0}}},
 {2,{{75,ST_EVENT_SCENE,3,-1,
   {{"Krillin",{"Yajirobe, get his tail! Now!","\302\241Yajirobe, ve por su cola! \302\241Ahora!"}} ,
   {"Krillin",{"Watch out! He's turning around!","\302\241Cuidado! \302\241Se est\303\241 dando la vuelta!"}} ,
   {"Yajirobe",{"When did I agree to this? Fine... I'm going!","\302\277Cu\303\241ndo acept\303\251 esto? Est\303\241 bien... \302\241Ya voy!"}} },
   ST_TRIG_RIVAL_PCT,0,0,0x0u,0x0u,0x8u,0,0},
  {50,ST_EVENT_SCENE,2,-1,
   {{"Vegeta",{"My tail!","\302\241Mi cola!"}} ,
   {"Krillin",{"Yajirobe, you cut his tail!","\302\241Yajirobe, le cortaste la cola!"}} },
   ST_TRIG_RIVAL_PCT,0,0,0x0u,0x0u,0xcu,1,0}}},
 {2,{{75,ST_EVENT_SCENE,3,-1,
   {{"Krillin",{"You want me to throw it?","\302\277Quieres que la lance yo?"}} ,
   {"Goku",{"Yes. Wait for an opening. Gohan can't hold him much longer.","S\303\255. Espera una abertura. Gohan no podr\303\241 contenerlo mucho m\303\241s."}} ,
   {"Krillin",{"All right. I won't let you down.","De acuerdo. No voy a fallarles."}} },
   ST_TRIG_RIVAL_PCT,0,0,0x0u,0x0u,0x6u,0,0},
  {50,ST_EVENT_SCENE,4,-1,
   {{"Krillin",{"Now!","\302\241Ahora!"}} ,
   {"Vegeta",{"That attack won't reach me!","\302\241Ese ataque no me alcanzar\303\241!"}} ,
   {"Gohan",{"It's coming this way!","\302\241Viene hacia aqu\303\255!"}} ,
   {"Goku",{"Gohan, send it back!","\302\241Gohan, devu\303\251lvela!"}} },
   ST_TRIG_RIVAL_PCT,0,1000000,0x0u,0x0u,0x6u,1,0}}},
 {2,{{12,ST_EVENT_SCENE,2,2,
   {{"Krillin",{"Gohan, it's me! Can you hear me?","\302\241Gohan, soy yo! \302\277Puedes o\303\255rme?"}} ,
   {"Goku",{"Listen to me! Vegeta is right in front of you!","\302\241Esc\303\272chame! \302\241Vegeta est\303\241 justo delante de ti!"}} },
   ST_TRIG_TIME,0,0,0x0u,0x0u,0x8u,0,1},
  {45,ST_EVENT_SCENE,1,-1,
   {{"Vegeta",{"A child won't defeat me!","\302\241Un ni\303\261o no va a derrotarme!"}} },
   ST_TRIG_RIVAL_PCT,0,1000000,0x0u,0x4u,0x0u,1,0}}},
 {1,{{0,ST_EVENT_SCENE,2,-1,
   {{"Vegeta",{"Don't expect gratitude. I'll remember this day.","No esperes que te lo agradezca. Recordar\303\251 este d\303\255a."}} ,
   {"Krillin",{"We will too.","Nosotros tambi\303\251n."}} },
   ST_TRIG_TIME,1,0,0x0u,0x0u,0x0u,1,0}}},
 {0},{0}

,
{0},
{0},
 {0}
};




enum { ST_POL_LEGACY, ST_POL_EVENT, ST_POL_WIN };


static int ST_Phased(int chapter);
static const unsigned char stPolicy[22]={ST_POL_LEGACY,ST_POL_LEGACY,ST_POL_EVENT,ST_POL_EVENT,ST_POL_WIN,ST_POL_WIN,ST_POL_EVENT,ST_POL_EVENT,ST_POL_EVENT,ST_POL_EVENT,ST_POL_WIN,ST_POL_EVENT,ST_POL_EVENT,ST_POL_EVENT,ST_POL_EVENT,ST_POL_EVENT,ST_POL_EVENT,ST_POL_WIN,ST_POL_WIN,ST_POL_WIN,ST_POL_WIN
,
 ST_POL_WIN
};


static const signed char stInterludeNext[22]={-1,-1,-1,-1,17,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,18,-1,20,-1
,
 19
};



static const char *const stAddedStage[22]={0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,"King Kai Planet",0,"King Kai Planet"
,
 0
};
static int ST_Interlude(int ch){return ch>=0&&ch<22&&stChapters[ch].saga==98;}

static int ST_StrEq(const char*a,const char*b){if(!a||!b)return 0;while(*a&&*a==*b){a++;b++;}return *a==*b;}
static int ST_StrLen(const char*s){int n=0;if(s)while(s[n])n++;return n;}

static int ST_LineCast(int chapter,const StLine*l){int i;if(chapter<0||chapter>=22||!l)return -1;for(i=0;i<stCasts[chapter].count;i++)if(ST_StrEq(l->speaker,stCasts[chapter].actor[i].name))return i;return -1;}

static const char*ST_LeavesText(int chapter,int set,int lang){if(chapter<0||chapter>=22||lang<0||lang>1)return 0;return set==ST_SET_LEAVES?stCasts[chapter].leavesCanon[lang]:stLeaves[lang];}

static int ST_LineSide(int chapter,const StLine*l){return chapter>=0&&chapter<22&&l&&ST_StrEq(l->speaker,stScenes[chapter].rivalSpeaker);}

static const StLine*ST_SceneLine(int chapter,int set,int line){
 static const StLine warning={"Vegeta",{"Nappa, dodge that disc!","\302\241Nappa, esquiva ese disco!"}};
 static const StLine power={"Vegeta",{"Over eight thousand...!","\302\241M\303\241s de ocho mil...!"}};
 if(chapter==6&&set==101)return line==0?&warning:0;
 if(chapter==6&&set==102)return line==0?&power:0;
 static const StLine survived={"Krillin",{"We held out until you got here. Nappa never let up.","Resistimos hasta que llegaste. Nappa no nos dio tregua."}};
 if(set==100)return line==0?&survived:0;

 const StChapter*c;if(chapter<0||chapter>=22||line<0)return 0;c=&stChapters[chapter];
 switch(set){case ST_SET_INTRO:return line<c->introCount?&c->intro[line]:0;case ST_SET_CANON:return line<c->canonCount?&c->canon[line]:0;
 case ST_SET_ALT:return line<c->altCount?&c->alt[line]:0;case ST_SET_COMBAT:return line<stScenes[chapter].cueCount?&stScenes[chapter].cue[line].line:0;
 case ST_SET_BRIDGE:return line<stCasts[chapter].bridgeCount?&stCasts[chapter].bridge[line]:0;
 default:if(set>=(ST_SET_EVENT0 + 16)&&set<(ST_SET_EVENT0 + 16)+16){int e=set-(ST_SET_EVENT0 + 16);return e<stEvents[chapter].count&&line<stEvents[chapter].event[e].altCount?&stEvents[chapter].event[e].alt[line]:0;}
  if(set>=ST_SET_EVENT0&&set<ST_SET_EVENT0+16){int e=set-ST_SET_EVENT0;return e<stEvents[chapter].count&&line<stEvents[chapter].event[e].lineCount?&stEvents[chapter].event[e].line[line]:0;}}return 0;
}

static float ST_LineSeconds(const char*text){float s=0xccccccp-23f+(float)ST_StrLen(text)*0xe147aep-28f;return s<0xa00000p-22f?0xa00000p-22f:s>0xe00000p-21f?0xe00000p-21f:s;}
static int ST_CueDue(const StCue*c,int seconds,int rivalPercent,int playerPercent){
 if(!c)return 0;switch(c->kind){case ST_CUE_TIME:return seconds>=c->value;case ST_CUE_RIVAL_HP:return rivalPercent<=c->value;case ST_CUE_PLAYER_HP:return playerPercent<=c->value;}return 0;
}
static void ST_Add(MsView*v,int id,int costume,int team){MsPick*p=&v->pick[v->total++];MsPick empty={0};*p=empty;p->chara=id;p->costume=costume;p->team=team;p->pad=-1;}


static int ST_BuildDraftEx(MsView*v,int chapter,int dense){
 const StCast*c;int team,i;if(!v||chapter<0||chapter>=22)return 0;c=&stCasts[chapter];
 v->team_count=2;v->mode=1;v->phase=1;v->total=0;v->slot=0;v->error=0;
 for(team=0;team<2;team++){if(team==1)v->a=v->total;for(i=0;i<c->count;i++)if(c->actor[i].team==team&&(!(c->actor[i].flags&4)||dense))ST_Add(v,c->actor[i].chara,c->actor[i].costume,team);}
 v->pick[0].pad=0;v->slot=-1;return 2;
}

static int ST_BuildDraft(MsView*v,int chapter){return ST_BuildDraftEx(v,chapter,0);}


static int ST_Outcome(int winner,int reason){
 if(reason&0x18000)return ST_NONE;
 if(!(reason&1))return ST_FAIL;
 if(winner==0)return ST_ALT;
 return winner==1?ST_CANON:ST_FAIL;
}

static int ST_Phased(int chapter){return chapter==6||chapter==11;}

static int ST_NextVisible(int chapter){int i,best=-1;if(chapter<0||chapter>=22)return -1;for(i=0;i<22;i++)if(stChapters[i].saga==stChapters[chapter].saga&&stChapters[i].sequence>stChapters[chapter].sequence&&(best<0||stChapters[i].sequence<stChapters[best].sequence))best=i;return best;}
static int ST_CanonIsWin(int chapter){return chapter>=0&&chapter<22&&stPolicy[chapter]!=ST_POL_LEGACY;}

static unsigned ST_CanonMask(int chapter){unsigned m=0;int k;if(chapter<0||chapter>=22)return 0;for(k=0;k<stEvents[chapter].count;k++)if(stEvents[chapter].event[k].canon)m|=1u<<k;return m;}



static int ST_OutcomeFor(int chapter,int winner,int reason,unsigned events){
 if(!ST_CanonIsWin(chapter))return ST_Outcome(winner,reason);
 if(reason&0x18000)return ST_NONE;
 if(!(reason&1)||winner!=0)return ST_FAIL;
 if(stPolicy[chapter]==ST_POL_WIN||stChapters[chapter].altCount<=0)return ST_CANON;
 return (events&ST_CanonMask(chapter))?ST_CANON:ST_ALT;
}


static unsigned ST_WinBits(int chapter){return ST_CanonIsWin(chapter)?(1u|2u):2u;}


static int ST_Reward(int chapter,int outcome,unsigned *progress){
 const StChapter*c;unsigned old;if(chapter<0||chapter>=22||!progress)return 0;c=&stChapters[chapter];old=*progress;
 if(outcome==ST_CANON){*progress|=1u;return old&1u?c->zeniCanonRepeat:c->zeniCanonFirst;}
 if(outcome==ST_ALT){*progress|=1u|2u;return old&2u?c->zeniAltRepeat:c->zeniAltFirst;}
 return 0;
}



typedef struct StDifficulty {int hpPercent[3],attack[3];} StDifficulty;
static const StDifficulty stDifficulty[22]={
 {{85,100,130},{-2,0,3}},
 {{85,100,130},{-2,0,3}},
 {{90,100,140},{-1,0,4}},
 {{90,100,140},{-1,0,4}},
 {{90,100,140},{-1,0,4}},
 {{90,100,140},{-1,0,4}},
 {{85,100,120},{-1,0,1}},
 {{90,100,140},{-1,0,4}},
 {{90,100,140},{-1,0,4}},
 {{90,100,140},{-1,0,4}},
 {{90,100,140},{-1,0,4}},
 {{85,100,120},{-1,0,1}},
 {{90,100,140},{-1,0,4}},
 {{90,100,140},{-1,0,4}},
 {{90,100,140},{-1,0,4}},
 {{90,100,140},{-1,0,4}},
 {{90,100,140},{-1,0,4}},
 {{100,100,100},{0,0,0}},
 {{100,100,100},{0,0,0}}

,
{0},
{0},
 {{85,100,120},{-1,0,1}}
};



typedef struct StTune {int hpPercent,attack,defence;} StTune;
static const StTune stTunes[22][16]={
 {{100,0,0},{150,8,6}},
 {{100,0,0},{25,-20,-20},{150,8,6},{100,0,0},{100,0,0}},
 {{100,0,0},{100,0,0},{150,8,6},{100,0,0}},
 {{100,0,0},{130,6,6},{100,0,0}} ,
 {{100,0,0},{100,0,0},{100,0,0}} ,
 {{100,0,0},{100,0,0},{100,0,0},{100,0,0},{100,0,0},{60,-2,0},{60,-2,0},{60,-2,0},{60,-2,0},{60,-2,0}} ,


 {{100,0,0},{100,0,0},{100,0,0},{100,0,0},{100,0,0},{100,0,0},{100,0,0},{60,0,0},{350,0,6},{100,0,0},{60,0,0},{60,0,0},{60,0,0}} ,
 {{100,0,0},{100,0,0},{100,0,0},{100,0,0},{70,2,0},{100,0,0},{100,0,0}} ,
 {{100,0,0},{100,0,0},{100,0,0},{100,0,0},{100,0,0},{170,10,8},{100,0,0}} ,
 {{100,0,0},{100,0,0},{100,0,0},{170,10,8},{100,0,0}} ,
 {{100,0,0},{100,0,0},{100,0,0},{150,6,6},{100,0,0}} ,

 {{100,0,0},{100,0,0},{100,0,0},{100,0,0},{160,6,4},{100,0,0}} ,
 {{100,0,0},{150,10,10}} ,
 {{100,0,0},{100,0,0},{100,0,0},{100,0,0},{130,8,8}} ,
 {{100,0,0},{100,0,0},{100,0,0},{120,8,6}} ,
 {{100,0,0},{110,6,4},{90,4,4},{100,0,0},{100,0,0}} ,
 {{100,0,0},{30,-10,-10},{100,0,0},{100,0,0}} ,
 {{100,0,0},{100,0,0},{100,0,0},{100,0,0},{100,0,0}} ,
 {{100,0,0},{100,0,0}}

,
{0},
{0},
 {{100,0,0},{100,0,0},{100,0,0},{100,0,0},{100,0,0},{140,0,2},{140,0,2}}
};

static int ST_ScaleHealth(int chapter,int difficulty,int base){
 long long v;if(chapter<0||chapter>=22||difficulty<0||difficulty>2||base<=0)return base;
 v=(long long)base*stDifficulty[chapter].hpPercent[difficulty]/100;v=(v+500)/1000*1000;if(v<10000)v=10000;if(v>2000000000)v=2000000000;return (int)v;
}

static int ST_ScaleAttack(int chapter,int difficulty,int level){
 int v;if(chapter<0||chapter>=22||difficulty<0||difficulty>2)return level;v=level+stDifficulty[chapter].attack[difficulty];return v<-20?-20:v>40?40:v;
}

static int ST_FormAllowed(int chapter,int chara,int target){(void)chapter;return target==chara;}


static int ST_StoryFormFor(int chapter,int source){int k,form[16],i;const StEvents*e;if(chapter<0||chapter>=22)return -1;e=&stEvents[chapter];
 for(i=0;i<stCasts[chapter].count&&i<16;i++)form[i]=stCasts[chapter].actor[i].chara;
 for(k=0;k<e->count;k++){int w=e->event[k].transformCast;if(e->event[k].transformTo<=0||w<0||w>=stCasts[chapter].count)continue;
  if(form[w]==source)return e->event[k].transformTo;form[w]=e->event[k].transformTo;}return -1;}




void Port_StoryChoose(int),Port_StoryClear(void),Port_StoryAcknowledge(void),Port_StoryFightStarted(void);
int Port_StoryActive(void),Port_StoryChapter(void),Port_StoryStage(void),Port_StoryBgm(void),Port_StoryDraft(MsView*);
int Port_StoryLastOutcome(int *chapter,int *zeni);
unsigned Port_StoryProgress(int chapter);
int Port_StoryClearRank(int chapter);
int Port_StorySagaState(int saga);


int Port_StoryGrantedBall(void),Port_StoryUnlockedChapter(void),Port_StoryUnlockedSaga(void);


static unsigned ST_CampaignTrophies(const int *ranks,int count,int finalized){
 int i,min=3;if(!finalized||!ranks||count<1||count>72)return 0;
 for(i=0;i<count;i++){if(ranks[i]<1||ranks[i]>3)return 0;if(ranks[i]<min)min=ranks[i];}
 return (1u<<20)|(min>=2?(1u<<21):0)|(min>=3?(1u<<22):0);
}

static unsigned ST_SaiyanTrophies(const int *ranks,int count){
 int i,min=3;if(!ranks||count<1||count>72)return 0;
 for(i=0;i<count;i++){if(ranks[i]<1||ranks[i]>3)return 0;if(ranks[i]<min)min=ranks[i];}
 return (1u<<23)|(min>=2?(1u<<24):0)|(min>=3?(1u<<25):0);
}
unsigned Port_StoryResult(int winner,int reason,int eligible);
int Port_StoryTakeReturn(void),Port_StoryCpuLevel(void),Port_StoryBalanceBefore(void),Port_StoryBalanceAfter(void);
void Port_StorySubtitle(int chapter,int set,int line);
int Port_StoryCastActor(int cast);
int Port_StorySceneActor(int actor);
void Port_StorySceneShow(int actor,int on);
int Port_StorySceneParked(int actor);
int Port_StoryDifficulty(void);
int Port_StoryLegacyClear(int chapter);
int Port_StoryHasCheckpoint(void);void Port_StoryRestartCheckpoint(void);void Port_StoryRequestCheckpoint(void);

int Port_StoryTune(int actor,int *hpPercent,int *attack,int *defence);
int Port_StorySubtitleView(int *chapter,int *set,int *line);
void Port_StoryPrompt(int visible);
int Port_StoryPromptView(void);
void Port_StoryPresentation(int chapter,int phase,int progress);
int Port_StoryPresentationView(int *chapter,int *phase,int *progress);




static const char*ST_SpeakerName(const char*name,int lang){return lang==1&&ST_StrEq(name,"Piccolo")?"Piccoro":name;}
# 13 "port/include/mod_story_scene.inc" 2
# 1 "port/include/mod_story_wardrobe.h" 1



static int ST_ScriptedWardrobe(int ch,int cast){
 if(ch>=0&&ch<=2)return cast>=0;
 if(ch==6)return cast==0||cast==6||cast==8;
 if(ch==11)return cast==0||cast==4;
 return 0;
}
static int ST_GohanTailAbsent(int ch){return ch==4||ch==5||ch==6||ch==18||ch==19||ch==20;}
# 14 "port/include/mod_story_scene.inc" 2
# 1 "port/include/mod_story_presentation.h" 1





typedef struct StPreludeText {const char *id,*body[2];} StPreludeText;
static const StPreludeText stPreludeTexts[]={
 {"saiyan_06d_pendulum_saiyans",{"Their battles against their doubles are over, but Kami has one more lesson for Earth's defenders. The Pendulum Room opens a path beyond the familiar skies of the Lookout.\n\nAmid the ruins of a distant world, two Saiyans are hunting for opponents. Krillin and his friends must face the terror of that power together... before Vegeta and Nappa reach Earth.","Los combates contra sus dobles han terminado, pero Kami reserva una lecci\303\263n m\303\241s para los defensores de la Tierra. La Sala del P\303\251ndulo abre un camino m\303\241s all\303\241 del cielo del Templo.\n\nEntre las ruinas de un mundo lejano, dos Saiyajin buscan con qui\303\251n luchar. Krilin y sus amigos tendr\303\241n que afrontar juntos ese poder... antes de que Vegeta y Nappa lleguen a la Tierra."}},
 {"saiyan_01_raditz_wasteland",{"Years of peace have passed since Goku's last great adventure. Far from the celebrations, Piccolo continues his training, determined to surpass his rival.\n\nBut an unfamiliar presence has just reached Earth. The stranger knows far more about this world than he should... and his power is unlike anything Piccolo has faced.","Han pasado a\303\261os de paz desde la \303\272ltima gran aventura de Goku. Lejos de las celebraciones, Piccoro contin\303\272a su entrenamiento, decidido a superar a su rival.\n\nPero una presencia desconocida acaba de llegar a la Tierra. El reci\303\251n llegado sabe demasiado sobre este mundo... y su poder no se parece a nada que Piccoro haya enfrentado."}},
 {"saiyan_02_kame_house",{"Goku visits his friends at Kame House, bringing his young son Gohan along. What should have been a happy reunion is interrupted by an unexpected visitor.\n\nCalling Goku by another name, the stranger reveals a connection to a forgotten past. Krillin steps forward, but the peaceful island is about to become the scene of a terrible confrontation.","Goku visita a sus amigos en Kame House y lleva consigo a su peque\303\261o hijo, Gohan. Lo que deb\303\255a ser un alegre reencuentro se interrumpe con la llegada de un visitante inesperado.\n\nEl desconocido llama a Goku por otro nombre y revela un v\303\255nculo con un pasado olvidado. Krilin intenta detenerlo, pero la tranquila isla est\303\241 a punto de convertirse en el escenario de un terrible enfrentamiento."}},
 {"saiyan_03_unlikely_alliance",{"Raditz has taken Gohan and delivered an impossible demand to Goku. Saving the boy will mean facing an enemy far stronger than either of Earth's greatest rivals.\n\nPiccolo offers an unexpected alliance. Setting their differences aside, Goku and Piccolo head toward Raditz, unaware that the battle may demand a sacrifice neither of them can escape.","Raditz se ha llevado a Gohan y le ha impuesto a Goku una exigencia imposible. Rescatar al ni\303\261o significa enfrentarse a un enemigo mucho m\303\241s poderoso que los dos grandes rivales de la Tierra.\n\nPiccoro propone una alianza inesperada. Dejando atr\303\241s sus diferencias, ambos parten hacia Raditz, sin imaginar el sacrificio que podr\303\255a exigirles esta batalla."}},
 {"saiyan_04_gohans_power",{"The victory over Raditz has cost Goku his life, and even stronger Saiyans are already on their way. Piccolo takes Gohan into the wilderness, hoping to awaken the power he witnessed during the battle.\n\nUnder the light of the full moon, the frightened child undergoes a terrifying change. Piccolo must stop the rampage before Gohan destroys everything around him.","La victoria sobre Raditz le ha costado la vida a Goku, y otros Saiyajin a\303\272n m\303\241s fuertes ya vienen en camino. Piccoro lleva a Gohan a un lugar apartado para despertar el poder que mostr\303\263 durante la batalla.\n\nBajo la luz de la luna llena, el ni\303\261o sufre una transformaci\303\263n aterradora. Piccoro tendr\303\241 que detenerlo antes de que su furia destruya todo a su alrededor."}},
 {"saiyan_05_one_year",{"One year is all Earth has left to prepare. While Goku follows a perilous road through the Other World, Gohan must learn to survive without his father's protection.\n\nPiccolo's training offers little comfort, but every hard lesson brings the boy closer to becoming a fighter. Far away, Goku searches for a master who can teach him to face the coming threat.","La Tierra solo tiene un a\303\261o para prepararse. Mientras Goku recorre un peligroso camino en el otro mundo, Gohan debe aprender a sobrevivir sin la protecci\303\263n de su padre.\n\nEl entrenamiento de Piccoro no da tregua, pero cada lecci\303\263n acerca al ni\303\261o a convertirse en un guerrero. Muy lejos de all\303\255, Goku busca a un maestro capaz de prepararlo para la amenaza que se aproxima."}},
 {"saiyan_06_lookout",{"Earth's defenders gather at Kami's Lookout. With Goku still far away, Krillin, Yamcha, Tien and Chiaotzu must push beyond their old limits.\n\nGuided by Mr. Popo, they face a trial that turns their own strength against them. The coming battle will leave no room for hesitation, and training alone may not be enough.","Los defensores de la Tierra se re\303\272nen en el palacio de Kami. Con Goku todav\303\255a lejos, Krilin, Yamcha, Ten Shin Han y Chaoz deben superar sus propios l\303\255mites.\n\nBajo la gu\303\255a de Mr. Popo, afrontan una prueba que vuelve su propia fuerza contra ellos. La batalla que se aproxima no dejar\303\241 lugar para las dudas... y quiz\303\241 ni siquiera todo este entrenamiento sea suficiente."}},
 {"saiyan_07_saiyans_arrive",{"The year of preparation is over. Two Saiyan space pods cross the sky, leaving destruction in their wake. Goku has not returned.\n\nThe defenders of Earth assemble to confront Vegeta and Nappa. Before the invaders reveal their own strength, a smaller enemy rises from the soil to test the warriors who stand in their way.","El a\303\261o de preparaci\303\263n ha terminado. Dos naves Saiyajin cruzan el cielo y dejan destrucci\303\263n a su paso. Goku a\303\272n no ha regresado.\n\nLos defensores de la Tierra se re\303\272nen para enfrentar a Vegeta y Nappa. Antes de mostrar su propia fuerza, los invasores hacen surgir de la tierra a un enemigo que pondr\303\241 a prueba a quienes se atreven a detenerlos."}},
 {"saiyan_08_six_seeds",{"The first exchange has shown that Earth's warriors are no longer the fighters they once were. Yamcha steps forward, confident that their training has prepared them for the Saibamen.\n\nBut these creatures know no fear and fight without mercy. A moment of confidence may carry a price far greater than anyone expects.","El primer enfrentamiento ha demostrado cu\303\241nto han crecido los guerreros de la Tierra. Yamcha se adelanta, convencido de que su entrenamiento lo ha preparado para enfrentar a los Saibaman.\n\nPero estas criaturas no conocen el miedo y combaten sin piedad. Un instante de confianza puede tener un precio mucho mayor de lo que todos imaginan."}},
 {"saiyan_09_nappa",{"The Saibamen have been defeated, but Yamcha will not stand beside his friends again. Now Nappa steps onto the battlefield.\n\nHis overwhelming strength threatens to break the defenders before Goku can arrive. Faced with an enemy beyond anything they imagined, Tien and Chiaotzu prepare to give everything they have.","Los Saibaman han sido derrotados, pero Yamcha ya no volver\303\241 a levantarse junto a sus amigos. Ahora Nappa entra en la batalla.\n\nSu fuerza amenaza con destruir a los defensores antes de que llegue Goku. Frente a un enemigo que supera todo lo que hab\303\255an imaginado, Ten Shin Han y Chaoz se preparan para darlo todo."}},
 {"saiyan_10_three_hours",{"Vegeta grants the exhausted defenders three hours to wait for Kakarot. The silence offers little hope, and each passing moment makes the losses harder to bear.\n\nWhen the waiting ends, Piccolo, Krillin and Gohan must face Nappa once more. Protecting the Earth now means protecting one another, no matter the cost.","Vegeta concede a los agotados defensores tres horas para esperar a Kakarot. El silencio apenas trae esperanza, y cada minuto hace m\303\241s dolorosas las p\303\251rdidas.\n\nCuando termina la espera, Piccoro, Krilin y Gohan deben enfrentar de nuevo a Nappa. Proteger la Tierra significa ahora protegerse entre ellos, cueste lo que cueste."}},
 {"saiyan_11_goku_returns",{"Goku finally returns, but several familiar voices have already fallen silent. Gohan and Krillin can barely hold on against Nappa.\n\nAfter his training with King Kai, Goku carries a new strength and new techniques. Before confronting Vegeta, he must reach his friends and stop the warrior who has devastated their ranks.","Goku por fin regresa, pero varias voces conocidas ya se han apagado. Gohan y Krilin apenas resisten frente a Nappa.\n\nTras su entrenamiento con Kaio, Goku vuelve con una nueva fuerza y nuevas t\303\251cnicas. Antes de enfrentar a Vegeta, tendr\303\241 que llegar hasta sus amigos y detener al guerrero que ha destrozado sus filas."}},
 {"saiyan_12_kaioken",{"Nappa is no longer the greatest danger on the battlefield. Vegeta now faces the low-class Saiyan whose strength has defied every expectation.\n\nGoku must push King Kai's teachings further than ever before. As the battle intensifies, protecting the Earth may demand more power than his own body can endure.","Nappa ya no es el mayor peligro del campo de batalla. Vegeta enfrenta ahora al Saiyajin de clase baja cuya fuerza ha superado todas sus expectativas.\n\nGoku tendr\303\241 que llevar las ense\303\261anzas de Kaio m\303\241s lejos que nunca. A medida que crece la intensidad del combate, proteger la Tierra podr\303\255a exigir m\303\241s poder del que su cuerpo es capaz de soportar."}},
 {"saiyan_13_artificial_moon",{"Goku has forced Vegeta to acknowledge his strength, but the Saiyan prince refuses to accept defeat. A strange sphere of light rises above the battlefield.\n\nWith the power of an artificial moon, Vegeta reveals the terrifying form hidden within his people. Exhausted and injured, Goku must find another way to stop a giant.","Goku ha obligado a Vegeta a reconocer su fuerza, pero el pr\303\255ncipe Saiyajin se niega a aceptar la derrota. Una extra\303\261a esfera de luz se eleva sobre el campo de batalla.\n\nGracias a una luna artificial, Vegeta revela la terrible forma que esconde su raza. Agotado y herido, Goku tendr\303\241 que encontrar otra manera de detener a un gigante."}},
 {"saiyan_14_yajirobe",{"The Great Ape's strength has left Goku helpless. Gohan and Krillin return to a battlefield where every direct attack seems hopeless.\n\nYet the giant has a weakness. Hidden nearby, an unlikely ally waits for a chance to act. A single opening may be all they need to turn the battle around.","La fuerza del Gran Mono ha dejado a Goku indefenso. Gohan y Krilin regresan a un campo de batalla donde cualquier ataque directo parece in\303\272til.\n\nSin embargo, el gigante tiene una debilidad. Oculto entre las rocas, un aliado inesperado espera su oportunidad. Quiz\303\241 baste una sola distracci\303\263n para cambiar el rumbo de la batalla."}},
 {"saiyan_15_last_energy",{"Vegeta has lost his giant form, but the battle is far from over. Goku can no longer fight, and his friends are running out of strength.\n\nOne last hope remains: the energy gathered for a technique that never reached its target. Trusting Krillin with that power, Goku places the future of the Earth in his friends' hands.","Vegeta ha perdido su forma de gigante, pero la batalla est\303\241 lejos de terminar. Goku ya no puede luchar y sus amigos se est\303\241n quedando sin fuerzas.\n\nA\303\272n queda una esperanza: la energ\303\255a reunida para una t\303\251cnica que nunca alcanz\303\263 su objetivo. Al confiarle ese poder a Krilin, Goku pone el futuro de la Tierra en manos de sus amigos."}},
 {"saiyan_16_last_giant",{"Even the last desperate attack has not ended Vegeta's resistance. Wounded warriors struggle to stand while the artificial moon still shines above them.\n\nGohan's hidden power is about to change the battle once again. This time, the defenders must survive a giant of their own... and guide his fury toward their enemy.","Ni siquiera el \303\272ltimo ataque desesperado ha acabado con la resistencia de Vegeta. Los guerreros heridos intentan mantenerse en pie mientras la luna artificial sigue brillando.\n\nEl poder oculto de Gohan est\303\241 a punto de cambiar la batalla una vez m\303\241s. Esta vez tendr\303\241n que sobrevivir a su propio gigante... y dirigir su furia hacia el enemigo."}},
 {"saiyan_17_let_him_live",{"The battle has finally reached its end. The Earth survives, but its defenders have paid a terrible price, and Vegeta is still within reach of a final blow.\n\nAs anger gives way to an unexpected plea for mercy, another hope begins to take shape. Beyond the ruined battlefield lies a distant world... and perhaps a way to bring their friends back.","La batalla por fin ha llegado a su fin. La Tierra sobrevive, pero sus defensores han pagado un precio terrible y Vegeta a\303\272n est\303\241 al alcance de un \303\272ltimo golpe.\n\nMientras la ira se enfrenta a una inesperada petici\303\263n de clemencia, empieza a surgir otra esperanza. M\303\241s all\303\241 del campo de batalla destruido existe un mundo lejano... y quiz\303\241 una forma de recuperar a sus amigos."}},
};
static const char*STP_Text(int chapter,int language){unsigned i;if(chapter<0||chapter>=22)return "";for(i=0;i<sizeof(stPreludeTexts)/sizeof(stPreludeTexts[0]);i++)if(!strcmp(stPreludeTexts[i].id,stChapters[chapter].id))return stPreludeTexts[i].body[language==1];return stChapters[chapter].recap[language==1];}

static int STP_Profile(int saga){return saga==0||saga==1?0:saga>=2&&saga<8?saga:0;}
static int STP_RecapMs(int chapter){int n=0;const char *text=STP_Text(chapter,0);while(text[n])n++;int ms=12000+n*35;return ms<22000?22000:ms>38000?38000:ms;}
static int STP_TitleMs(int saga){return saga==3?10300:saga==5?8750:saga==2?9490:8900;}
# 15 "port/include/mod_story_scene.inc" 2
# 1 "port/include/plat_songs.h" 1
# 22 "port/include/plat_songs.h"
void PortSongs_Init(void);
int PortSongs_StoryBattleBgm(const char *chapter);
int PortSongs_StoryDurationMs(const char *chapter,int saga,int title);
int PortSongs_StoryBgm(const char *chapter,int saga,int title);
void PortSongs_Refresh(void);
int PortSongs_Count(void);
int PortSongs_Offset(int index);


extern char gPortSongNames[256][64];
extern int gPortSongCount;
extern int gPortSongOffsets[256];


int PortSongs_Alias(const char *rel, char *out, unsigned n);
int PortSongs_IsFile(const char *path);
# 16 "port/include/mod_story_scene.inc" 2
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
# 17 "port/include/mod_story_scene.inc" 2
# 1 "include/battle/stg_a.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/stg_a.h" 2
# 22 "include/battle/stg_a.h"
typedef struct StgOfsTable {
               s32 unk0;
               s32 unk4;
               s32 count;
               s32 relocated;
               s32 entries[1];
} StgOfsTable;


typedef struct StgPath {
               s32 end;
               s32 points;
               s32 first;
               s32 unkC;
} StgPath;

typedef struct StgPathTable {
               s32 unk0;
               s32 unk4;
               s32 count;
               StgPath * __ptr32 __uptr paths;
               s32 relocated;
} StgPathTable;


typedef struct StgMefPoint {
               f32 x;
               f32 y;
               f32 z;
               u8 unkC[0x24];
} StgMefPoint;


typedef struct StgMef {
               u32 magic;
               s32 unk4;
               s32 count0;
               StgMefPoint * __ptr32 __uptr list0;
               s32 count1;
               StgMefPoint * __ptr32 __uptr list1;
               s32 count2;
               StgMefPoint * __ptr32 __uptr list2;
} StgMef;


typedef struct StgObjDef {
               s32 hp;
               s32 type;
               s32 unk8;
               s32 parent;
               u8 unk10[0x10];
               Vec4 pos;
               u8 unk30[0x10];
} StgObjDef;
# 89 "include/battle/stg_a.h"
typedef struct StgEnv {
               s32 id;
               s32 flags;
               f32 waterY;
               s32 changeKind;
} StgEnv;


typedef struct StgPlace {
               Vec4 pos;
               Vec4 target;
} StgPlace;


typedef struct StgLight {
               Vec4 dirA;
               Vec4 dir;
} StgLight;

typedef struct StgVec { f32 x, y, z, w; } StgVec;
typedef struct StgRec18 { f32 x, y, z; u8 unkC[0xC]; } StgRec18;


typedef struct StgDataA {
               s32 unk0;
               s32 unk4;
               s32 objCount; StgObjDef * __ptr32 __uptr objDefs;
               s32 envCount; StgEnv * __ptr32 __uptr env;
               s32 lightCount; StgLight * __ptr32 __uptr light;
               s32 pointCount; StgVec * __ptr32 __uptr points;
               s32 startCount; StgPlace * __ptr32 __uptr starts;
               s32 altCount; StgPlace * __ptr32 __uptr altStarts;
               s32 placeCount; StgPlace * __ptr32 __uptr places;
               s32 count40; StgVec * __ptr32 __uptr list40;
               s32 count48; void * __ptr32 __uptr list48;
               s32 count50; void * __ptr32 __uptr list50;
               s32 count58; StgPlace * __ptr32 __uptr list58;
               s32 count60; StgRec18 * __ptr32 __uptr list60;
               s32 count68; void * __ptr32 __uptr list68;
               s32 count70; void * __ptr32 __uptr list70;
               s32 count78; void * __ptr32 __uptr list78;
               s32 count80; void * __ptr32 __uptr list80;
               s32 count88; void * __ptr32 __uptr list88;
               s32 count90; void * __ptr32 __uptr list90;
               s32 count98; void * __ptr32 __uptr list98;
               s32 countA0; void * __ptr32 __uptr listA0;
} StgDataA;


typedef struct StgZone {
               s32 mark;
               s32 unk4;
               s32 nearCount;
               s32 * __ptr32 __uptr near;
               u8 unk10[0x10];
               Vec4 center;
               Vec4 half;
} StgZone;


typedef struct StgBounds {
               f32 radius;
               f32 top;
               f32 bottom;
} StgBounds;


typedef struct StgKey {
               f32 x, y, z;
               s32 frame;
               f32 rx, ry, rz;
               s32 unk1C;
} StgKey;


typedef struct StgNode {
               Mtx44 mtx;
               s32 keyCount;
               StgKey * __ptr32 __uptr keys;
               s32 endFrame;
               s32 body;
} StgNode;


typedef struct StgPart {
               u16 unk0;
               u16 flags;
               s32 unk4;
               StgNode * __ptr32 __uptr node;
               f32 radius;
               f32 x, y, z;
} StgPart;






typedef struct StgObj {
               s32 state;
               s32 unk4;
               s32 hp;
               StgPart * __ptr32 __uptr parts[6];

               u32 pieceCount;
               StgPart * __ptr32 __uptr * __ptr32 __uptr pieces;
               s32 animEnd;
               s32 frame;
               s32 type;
               s32 parent;
               s32 unk3C;
               Vec4 hitPos;
} StgObj;


typedef struct BtlStage {
               s32 unk0;
               StgDataA * __ptr32 __uptr data;
               s32 flags;
               s32 unkC;
               u32 timerCount;
               void * __ptr32 __uptr timers;
               u8 unk18[0x20];
               u32 zoneCount;
               StgZone * __ptr32 __uptr zones;
               StgBounds * __ptr32 __uptr bounds;
               u32 objCount;
               StgObj * __ptr32 __uptr objs;
} BtlStage;


typedef struct StgBreakInfo {
               Vec4 pos;
               f32 radius;
               s32 types;
               s32 count;
               s32 unk1C;
} StgBreakInfo;


typedef struct StgFrustum {
               Vec4 plane[5];
               Mtx44 view;
               Mtx44 proj;
} StgFrustum;


typedef struct StgVec16 {
    f32 x, y, z, w;
} __attribute__((aligned(16))) StgVec16;


typedef struct StgBox {
               f32 min[3];
               f32 max[3];
} StgBox;


typedef struct StgGroundHit {
               f32 x, y, z;
               u8 unkC[0x24];
} StgGroundHit;


typedef struct StgView {
                u8 unk0[0x40];
                Mtx44 mtx;
                u8 unk80[0x180];
                s32 x0;
                s32 unk204;
                s32 x1;
                s32 unk20C;
                u8 unk210[0x10];
                Vec4 pos;
                f32 unk230;
                f32 screenDist;
                u8 unk238[0x18];
                f32 nearZ;
                f32 farZ;
} StgView;

extern BtlStage * __ptr32 __uptr gBtlStage;


void StgOfsTable_Relocate(StgOfsTable *t);
s32 StgOfsTable_Get(StgOfsTable *t, s32 i);
s32 StgOfsTable_GetCount(StgOfsTable *t);
void StgPathTable_Relocate(StgPathTable *t);


s32 BtlStage_IsReady(void);
void BtlStage_Reset(void);
void BtlStage_Init(BtlStage *stage, void *arg);
void BtlStage_Term(void);
void BtlStage_BindFile(BtlStage *stage);
void BtlStage_BindData(BtlStage *stage, StgDataA *base);
void BtlStage_BindMef(void);
void BtlStage_BindPaths(void);
void BtlStage_RequestChange(void);


f32 BtlStage_GetRadius(void);
f32 BtlStage_GetInnerRadius(void);
f32 BtlStage_GetTop(void);
f32 BtlStage_GetBottom(void);
s32 BtlStage_FindZone(Vec4 *pos);
s32 BtlStage_FindZoneNear(s32 zone, Vec4 *pos);
StgZone *BtlStage_GetZone(s32 zone);
void BtlStage_ClearZoneMarks(void);
s32 BtlStage_GetWaterLevel(f32 *level);
s32 BtlStage_ProbeGround(s32 zone, Vec4 *pos, StgGroundHit *out);
s32 BtlStage_GetStartPlace(s32 side, Vec4 *pos, Vec4 *rot, s32 alt);
s32 BtlStage_GetPlace(Vec4 *pos, Vec4 *rot);
f32 Stg_CalcYaw(f32 x0, f32 z0, f32 x1, f32 z1);
void BtlStage_ClearPaths(void);
s32 BtlStage_GetPathCount(void);
StgPath *BtlStage_GetPath(s32 n);
StgPath *BtlStage_GetPath0(void);


s32 BtlStage_BreakObj(s32 idx, Vec4 *hitPos, StgBreakInfo *info);
void BtlStage_ResetObjs(s32 broken);
s32 BtlStage_DestroyObj(s32 objId, s32 idx, Vec4 *hitPos);
s32 BtlStage_IsObjBroken(s32 idx);
s32 BtlStage_DamageObj(s32 idx, s32 damage);
s32 BtlStage_GetObjType(s32 idx);
void BtlStage_UpdateObjs(void);
void StgObj_LoadDef(StgObj *obj, s32 idx);
s32 StgObj_GetDust(StgObj *obj, f32 *scale);
s32 StgObj_GetMaterial(StgObj *obj);
s32 StgObj_GetItemPos(Vec4 *out, StgObj *obj, s32 idx);
s32 StgNode_IsRigid(StgNode *node);
void StgPart_GetPos(StgPart *part, Vec4 *out);
void StgPart_Animate(StgPart *part, f32 frame, Vec4 *out);
f32 Stg_WrapRange(f32 lo, f32 hi, f32 v);


void StgFrustum_Build(StgView *view, StgFrustum *fr);
s32 StgFrustum_TestBox(StgFrustum *fr, f32 x, f32 y, f32 z, f32 r);
s32 StgFrustum_TestPart(StgPart *part, StgFrustum *fr);
f32 Stg_FadeRatio(f32 a, f32 b);
f32 Stg_FadeByCamDist(Vec4 *pos, f32 value);
void BtlStage_GetLightVecA(Vec4 *out);
void BtlStage_GetLightVecB(Vec4 *out);


StgObjDef *BtlStage_GetObjDef(s32 idx);
StgVec *BtlStage_GetList40(s32 idx);
void *BtlStage_GetList48(void);
void *BtlStage_GetList50(void);
void *BtlStage_GetList90(void);
void *BtlStage_GetListA0(void);
void *BtlStage_GetList98(void);
void *BtlStage_GetList60(void);
void *BtlStage_GetList68(void);
void *BtlStage_GetList58(void);
void *BtlStage_GetLightColors(void);
void *BtlStage_GetList80(void);
# 18 "port/include/mod_story_scene.inc" 2
extern void BtlCtrl_PlayMotion(s32 side,s32 motion,s32 loop,f32 blend);
extern void BtlCtrl_StopMotion(s32 side);
extern void BtlCtrl_SetPos(s32 side,Vec4 *pos);
extern void BtlCtrl_SetRot(s32 side,Vec4 *rot);
extern void BtlCharApi_GetPos(s32 obj,Vec4 *pos);
extern void BtlCharApi_GetRot(s32 obj,Vec4 *rot);
extern f32 BtlCharApi_GetHeight(s32 obj);
extern f32 BtlCharApi_GetGroundY(s32 obj);
extern s32 BtlStage_IsReady(void);
extern void BtlFacade_SetFixedCamera(Vec4 *pos,Vec4 *rot);
extern void BtlFacade_ClearFixedCamera(void);
extern s32 Port_FighterObjId(s32 i);
extern s32 Port_Team(s32 i);
extern void BtlObj_SetPartVisible(void *obj, u32 part, s32 on);
extern int Port_StoryActive(void), Port_StoryChapter(void);
extern void Port_StorySubtitle(int chapter, int set, int line);
extern void Port_StoryLogStats(int chapter, int side, int obj, int health, int healthMax);
extern void Port_StoryLogBallSearch(int chapter, int holders);
extern int Port_StoryCastActor(int cast), Port_StorySceneActor(int actor);
extern void Port_StorySceneShow(int actor, int on);
extern s32 BtlStage_CountItemHolders(void);
extern s32 BtlCharApi_GetHp(s32 objId);
extern s32 BtlCharApi_GetHpMax(s32 objId);
extern BattleResult *Battle_GetResult(void);
extern void Port_StoryEventDone(int event);
extern unsigned Port_StoryEvents(void);
# 57 "port/include/mod_story_scene.inc"
typedef struct StSceneRun {
    s32 chapter, set, index, count, actor, winner, leaves, frames, active, departing, finishing, bridge;
    s32 cast[16];
    u32 actors;
    s32 rival, carried, carrier, arriving;
    Vec4 departure,exitEye,exitRot,arrival;
    Vec4 endPos[16];
    f32 cameraFloor;
    s32 cameraActor;
    s32 elapsed,shot,shotActor,shotLine;
} StSceneRun;
static StSceneRun sStRun;





static int sStKameArrival,sStKameFrames;
static Vec4 sStKameLanding;



extern int Port_StoryClipReady(int actor,int anim);


static int sStHoldPair,sStHoldIntroFrames;
static int sStChaoPair,sStChaoBy=-1,sStChaoAt=-1,sStChaoPhase,sStChaoFrame,sStChaoLift;
static Vec4 sStChaoOrigin,sStChaoRot;
static void st_chao_pair_frame(void),st_chao_pair_sample(int);
static int st_ch8_clip(int,int,int,int);
static int sStElbowActive,sStElbowDone,sStElbowFrame,sStElbowGrip;
static int sStRescueActive,sStRescueDone,sStRescueFrame;
static void st_rescue_begin(void),st_rescue_pair(void),st_rescue_pose(int),st_rescue_camera(void);
static int st_rescue_tick(void),st_rescue_role(int);
static int sStKienActive,sStKienDone,sStKienFrame,sStShieldPostReady,sStShieldPostAge,sStShieldHitAge;
static int sStPowerActive,sStPowerDone,sStPowerFrame;
static void st_power_tick(void),st_shield_reaction(int),st_shield_observers(void);
static int st_shield_post_owned(int);
static void st_shield_post_pose(int),st_shield_post_camera(void);
static void st_kien_begin(void),st_kien_pose(int),st_kien_pair(void),st_kien_camera(void),st_kien_geometry(void);
static int st_kien_tick(void),st_kien_role(int);
static int sStAssaultActive,sStAssaultDone,sStAssaultFrame,sStAssaultShotFrame;
static void st_assault_begin(void),st_assault_pose(int),st_assault_pair(void),st_assault_camera(void),st_assault_shots(void),st_assault_handoff_camera(void);
static int st_assault_tick(void),st_assault_role(int),st_assault_charge_owns(int);
static Vec4 sStElbowGohanPos;static int sStElbowGohanReady,sStElbowCueFrame=-1,sStElbowBloodFrame=-1;
static Vec4 sStElbowPos[3],sStElbowRot[3],sStElbowFar;
static void st_ch8_elbow_begin(void),st_ch8_elbow_pose(int),st_ch8_elbow_pair(void),st_ch8_elbow_camera(void);
static int sStPlantActive,sStPlantFrame,sStPlantRestore,sStPlantRevealed;
static u32 sStPlantParked;static int sStPlantHp[16];static Vec4 sStPlantPos[7],sStPlantRot[7];
static void st_ch8_plant_begin(void),st_ch8_plant_pose(int),st_ch8_plant_camera(void),st_ch8_plant_end(void);
static u32 sStWardrobePending;static void st_wardrobe_queue(int);static int st_shield_spread(int);
static int sStArmBeat,sStArmBeatDone,sStArmFrame,sStArmCut,sStArmWait,sStArmBloodAge;static Vec4 sStArmBy,sStArmAt,sStArmRot;
extern void Port_StoryCommitSampledRoot(int);
static void st_ch8_arm_pose(int),st_ch8_arm_begin(void);static int st_ch8_arm_tick(void);
static int sStSv=-1,sStSvK,sStSvFrom,sStSvList[64],sStSvN;static Vec4 sStSvPos,sStSvRot;
static void st_ch8_fireworks_pose(int);
static Vec4 sStFireBy,sStFireAt,sStFireRot,sStFireGroup[6],sStFireGroupRot[6];static float sStFireGroupFloor[6];
static Vec4 sStMournEye,sStMournAt;static int sStMournLensReady;
static int st_yamcha_mourns(int);static void st_yamcha_mourning_pose(int);
static int sStCamDrift,sStDriftFrames;
enum { ST_ACT_NONE, ST_ACT_ATTITUDE, ST_ACT_NEUTRAL, ST_ACT_SURPRISED, ST_ACT_TIRED, ST_ACT_WIN, ST_ACT_GUARD, ST_ACT_HOLD };
typedef struct StAct {int chapter,set,index,who,act,who2,act2,shake10;} StAct;
static int sStActLead[2]={-1,-1},sStActLoop[2],sStActFrames[2];
extern s32 BtlCtrl_IsMotionPlaying(s32);
extern s32 BtlFacade_ShakeCamera(f32 time);
static int st_direction_on(void){static int off=-1;extern char*getenv(const char*);
 if(off<0)off=getenv("BT3_STORY_PLAIN_SCENES")!=0;return !off;}
static u32 sStCuesDone;
static s32 sStFightFrames, sStCueFrames;

static BtlSeqTalkCtx sStEventCtx;
static s32 sStEventOffer = -1, sStEventRun = -1, sStEventPressed, sStEventFrames, sStEventHit;
static u32 sStEventsDone;
static Vec4 sStGripWristOffset;static int sStGripWristReady;
static int sStBeamBlood;static int sStCh3Landed,sStCh3EndingReady;static Vec4 sStCh3EndingPos[3],sStCh3EndingRot[3];
static s32 sStBeamFrames, sStBeamHp, sStBeamLead, sStBeamRival, sStBeamPartner;
static Vec4 sStEventFrom, sStEventTo, sStBeamPos, sStBeamRot, sStBeamLeadPos, sStBeamLeadRot;
static int sStBeamMovie,sStBeamMovieFrames,sStPierceShot;
static s32 sStBeamLanded, sStSwitchActor = -1, sStSwitchTeam;

static int sStGohanFrames,sStGohanNative,sStGohanRecoil;
static Vec4 sStGohanRecoilFrom,sStGohanRecoilDelta;
static int sStRaditzArmorBroken;

static int sStTailActive,sStTailToGohan,sStTailPhase,sStTailFrame,sStTailIntro,sStTailG=-1,sStTailR=-1;
static Vec4 sStTailOrigin,sStTailBaseRot,sStTailPos[2],sStTailRot[2];
static void st_tail_sample(int actor);
static void st_tail_frame(void);
static unsigned sStPresentation[16];
static int sStAuraActive[16],sStBeamChargeActive[16];
static void st_presentation_queue(int actor,unsigned bits){if(actor>=0&&actor<16)sStPresentation[actor]|=bits;}
static s32 st_down(s32 actor);static s32 st_hp(s32 actor);
static s32 st_lead_now(s32 ch);


static u32 sStDownActors, sStGoneActors, sStEventShow;

static u32 sStStillPendingActors, sStStillActors;
static Vec4 sStStillPos[32],sStStillRot[32];

static int sStEarlyTakeoff;
static u32 sStDepartActors;
static Vec4 sStDepartFrom[16];

static s32 sStMoonTailAt;
static int sStMoonCameraValid;
static s32 sStMoonFrames, sStMoonShooter = -1, sStMoonTarget = -1, sStMoonHp;
static Vec4 sStMoonFallFloor,sStMoonFallRot;
static Vec4 sStMoonShotRoot,sStMoonShotRot,sStMoonApeRoot;static int sStMoonShotPlaced;
static Vec4 sStMoonRetreatFrom,sStMoonRetreatTo;static int sStMoonFallValid;
static int sStMoonRev,sStMoonRevAt;

static s32 sStLastEventEnd;


static s32 sStAltEnd = -1, sStEventAlt;


static s32 sStAtkFrames, sStAtkEvent = -1, sStAtkBy = -1, sStAtkBack = -1, sStAtkAt = -1, sStAtkHp;


static int sStAttackPlacement;
static void st_yamcha_crater(int actor);
static int sStYamchaWarning;static int sStYamchaCraterReady;static float sStYamchaFloor;static Vec4 sStYamchaCraterCenter;
static int sStYamchaCorpse,sStYamchaCaptured;static float sStYamchaBottom;static Vec4 sStYamchaAnchor,sStYamchaRot,sStYamchaMovieRoot,sStYamchaMovieRot;
int Port_StoryYamchaCorpseActive(void){return Port_StoryChapter()==6&&sStYamchaCorpse;}
int Port_StoryYamchaPosePending(void){return Port_StoryChapter()==6&&sStYamchaCaptured;}


static Vec4 sStAttackPos[2],sStAttackRot[2];
static Vec4 sStCh9ApeFloor,sStCh9ApeFacing;
static float sStCh9CrushDrop;
static Vec4 sStCh9CrawlFrom,sStCh9CrawlTo,sStCh9CrawlRoot,sStCh9CrawlRot;
static s32 sStAtkContact,sStAtkRetry,sStAtkRival,sStAtkLost,sStShieldWait;
static Vec4 sStShieldGohanAnchor,sStTransferAnchor;
static int sStEndingExecutionHit,sStEndingFall;
static void st_ch8_end_tick(void),st_ch8_end_pair(void),st_ch8_end_camera(void),st_ch8_end_reset(void);
static Vec4 sStEndingVegetaAnchor;
static Vec4 sStEndingDrawAnchor[2],sStEndingGokuAnchor;static int sStEndingAnchorReady,sStEndingGokuReady;
static Vec4 sStNappaIntroAnchor;static int sStNappaIntroAnchorReady;


static int sStCh7ReleaseFrames;
static unsigned sStPairChargeReady;


static s32 sStAtkFired,sStAtkFree;

static s32 sStX4Wait,sStX4Frames,sStX4Said;

static s32 sStSbLine,sStSbLineFrames;

static s32 sStSbSteered;

static Vec4 sStSbPrev;static f32 sStSbBest;

static u32 sStTailCut;



static s32 sStTiredActor=-1,sStTiredFrames;
static s32 sStEventPost,sStIntroFormFrames,sStIntroScared,sStIntroPound;
extern s32 Port_StoryUseTechnique(s32,s32);

static s32 sStInterludeEnded;

static s32 sStClashSeen;
extern s32 Port_StoryForceClash(s32 a, s32 b);


static s32 sStSbStage,sStSbThrower=-1,sStSbGohan=-1,sStSbDodge=-1,sStSbFlip,sStSbSeen,sStSbDodgeFrames,sStSbImpactFrames;
static Vec4 sStSbBall;
static Vec4 sStSbDodgePos;
extern int Port_ClashBusy(void);extern s32 gPortClash[];

static s32 st_attack_slot(s32 ch,s32 event){return ch==6&&event==7?4:stEvents[ch].event[event].attackTech;}
extern void Port_Dbg3(const char*,int,int,int,int);

void Port_StoryAttackContact(int by,int at,int kind){
 int ch=Port_StoryChapter();const StEvent*ev;
 if(ch==6&&sStRun.active&&sStRun.set==ST_SET_CANON&&sStRun.index==1&&by==Port_StoryCastActor(9)&&at==Port_StoryCastActor(8)&&kind==0x102){
  if(!sStEndingExecutionHit){sStEndingExecutionHit=1;{extern void Port_StoryHurtVoice(int);Port_StoryHurtVoice(at);}BtlFacade_ShakeCamera(0x999999p-24f);Port_Dbg3("story execution native contact",by,at,kind,sStRun.frames);}return;
 }
 if(ch<0||ch>=22||sStAtkFrames<1||sStAtkEvent<0)return;
 ev=&stEvents[ch].event[sStAtkEvent];
 if(ev->choreo==4&&sStSbStage!=3)return;
 {extern char*getenv(const char*);if(ch==6&&(sStAtkEvent==7||sStAtkEvent==8)&&getenv("BT3_STORY_WAVE_PROBE"))Port_Dbg3("story authored native contact",by,at,kind,sStAtkFrames);}
 if(by==sStAtkBy&&at==sStAtkAt&&kind==0x100+st_attack_slot(ch,sStAtkEvent)){


  if(!sStAtkContact&&ch==6&&sStAtkEvent==7){extern void Port_StoryHurtVoice(int);st_wardrobe_queue(at);sStShieldHitAge=1;Port_StoryHurtVoice(at);BtlFacade_ShakeCamera(0x800000p-24f);}




  if(ev->choreo==1)sStAtkFree=1;


  if(ev->choreo==5){sStAtkFree=1;BtlCtrl_PlayMotion(at,0xB3,0,0xccccccp-28f);}
  sStAtkContact=1;
 }
 if(by==sStAtkBack&&at==sStAtkBy&&kind==0x100+ev->counterTech)sStAtkLost=1;
}


int Port_StoryBeamChargeGate(int actor){
 unsigned pair;
 if(Port_StoryChapter()<0||sStAtkFrames<1||sStAtkBack<0||
    (actor!=sStAtkBy&&actor!=sStAtkBack))return 0;
 sStPairChargeReady|=1u<<actor;pair=(1u<<sStAtkBy)|(1u<<sStAtkBack);
 return (sStPairChargeReady&pair)==pair?2:1;
}

extern void Port_StoryCheckpoint(int event);
extern int Port_StoryResumeEvent(void);
extern void Port_Dbg3(const char*,s32,s32,s32,s32);
extern int Port_StoryResourceIO(int actor,int write,int*values),Port_StoryReserveHealth(int actor),Port_StoryFoundBallValue(void);
extern void Port_StoryFoundBall(int ball);
static s32 st_obj(s32),st_chapter(void),st_event_ready(s32);
int Port_StoryStillPoseActive(int actor){if(st_shield_post_owned(actor))return 0;return st_chapter()==6&&actor>=0&&actor<32&&(sStStillActors>>actor&1u);}
static void st_set_hp(s32,s32);
static void st_face(s32,s32);static void st_front_cam(int,float,float,float,float);static void st_moon_reveal(int);
extern s32 gPortTarget[];
extern void Port_StoryEnterActor(int),Port_StoryExitActor(int,int);
extern void BtlCtrl_ClearHidden(s32 player);
extern void BtlCtrl_SetHidden(s32 player);
typedef struct StActorSave {int valid,v[9],parked,reserve;Vec4 pos,rot;} StActorSave;
static struct {int chapter,event,difficulty,dense,ball,frames,last;unsigned events,cues,down,gone,stillPending,still;int switchActor,switchTeam;StActorSave actor[16];} sStCheckpoint={.chapter=-1};
static int sStRestoreFrames;
static int sStFormActor=-1,sStFormTarget,sStFormWait;
static void st_checkpoint_capture(int chapter,int event){
 int i,a;
 if(sStCheckpoint.chapter==chapter&&sStCheckpoint.event==event&&Port_StoryResumeEvent()==0&&sStCheckpoint.frames>0)return;
 sStCheckpoint.chapter=chapter;sStCheckpoint.event=event;sStCheckpoint.difficulty=Port_StoryDifficulty();sStCheckpoint.dense=Port_Setting("story_density_full",0);
 sStCheckpoint.ball=Port_StoryFoundBallValue();sStCheckpoint.frames=sStFightFrames;sStCheckpoint.last=sStLastEventEnd;
 sStCheckpoint.events=sStEventsDone;sStCheckpoint.cues=sStCuesDone;sStCheckpoint.down=sStDownActors;sStCheckpoint.gone=sStGoneActors;
 sStCheckpoint.stillPending=sStStillPendingActors;sStCheckpoint.still=sStStillActors;
 sStCheckpoint.switchActor=sStSwitchActor;sStCheckpoint.switchTeam=sStSwitchTeam;
 for(i=0;i<16;i++){StActorSave*v=&sStCheckpoint.actor[i];a=Port_StoryCastActor(i);v->valid=a>=0&&Port_StoryResourceIO(a,0,v->v);
 if(v->valid){v->parked=Port_StorySceneParked(a);v->reserve=Port_StoryReserveHealth(a);BtlCharApi_GetPos(st_obj(a),&v->pos);BtlCharApi_GetRot(st_obj(a),&v->rot);}}
 Port_StoryCheckpoint(event);
}
static int st_checkpoint_restore(void){
 int i,a,ready=1,ch=st_chapter(),v[9];
 if(!sStRestoreFrames)return 0;
 for(i=0;i<16;i++)if(sStCheckpoint.actor[i].valid){a=Port_StoryCastActor(i);if(a>=0&&Port_StoryResourceIO(a,0,v)&&v[0]!=sStCheckpoint.actor[i].v[0])ready=0;}
 if(!ready&&++sStRestoreFrames<150)return 1;
 if(!ready){sStRestoreFrames=0;Port_Dbg3("story checkpoint form restore failed",ch,0,0,0);BattleResult_Set(2,1);return 1;}
 for(i=0;i<16;i++){StActorSave*v=&sStCheckpoint.actor[i];a=Port_StoryCastActor(i);if(!v->valid||a<0)continue;
 if(v->parked)Port_StoryExitActor(a,v->reserve);else Port_StoryEnterActor(a);
 Port_StoryResourceIO(a,1,v->v);if(!v->parked){BtlCtrl_SetPos(a,&v->pos);BtlCtrl_SetRot(a,&v->rot);}}
 sStEventsDone=sStCheckpoint.events;sStCuesDone=sStCheckpoint.cues;sStDownActors=sStCheckpoint.down;sStGoneActors=sStCheckpoint.gone;
 sStStillPendingActors=sStCheckpoint.stillPending;sStStillActors=sStCheckpoint.still;
 {int y=Port_StoryCastActor(1);if(y<0||y>=32||!(sStDownActors>>y&1u))sStYamchaCorpse=sStYamchaCaptured=0;}
 sStFightFrames=sStCheckpoint.frames;sStLastEventEnd=sStCheckpoint.last;sStSwitchActor=sStCheckpoint.switchActor;sStSwitchTeam=sStCheckpoint.switchTeam;
 Port_StoryFoundBall(sStCheckpoint.ball);sStRestoreFrames=0;return 1;
}

static s32 st_rival_now(s32 chapter);
static void st_event_effects(s32 chapter, const StEvent *ev, s32 rival);
static int st_event_before(int,int);
extern void Port_StoryEnterActor(int actor), Port_StoryExitActor(int actor, int hp), Port_StoryHandControl(int to);
extern int Port_StorySceneParked(int actor), Port_StoryReviveActor(int actor, int hp);
extern s32 BtlCtrl_Transform(s32 player, s32 id);
extern void Port_StoryGrantForm(int actor, int target);
# 352 "port/include/mod_story_scene.inc"
extern void Port_StoryRemoveActor(int actor);
extern int Port_SequencePartner(int actor);



int Port_StoryHiddenAttackHelper(int actor){
 if(st_chapter()==6&&sStRun.active&&sStRun.set==ST_SET_EVENT0&&sStEventPost){int i;for(i=7;i<15;i++)if((i==7||i>=10)&&actor==Port_StoryCastActor(i))return 1; }
 return st_chapter()==6&&sStYamchaCraterReady&&(sStYamchaCorpse||(sStAtkFrames>0&&sStAtkEvent==1))&&actor==Port_StoryCastActor(13);
}
int Port_StoryTechniqueDonor(int actor){
 int ch=st_chapter();
 return ch==11&&sStAtkFrames>0&&sStAtkEvent>=0&&actor==sStSbThrower&&
  stEvents[ch].event[sStAtkEvent].choreo==4?sStSbThrower:-1;
}
int Port_StoryGenkiCast(int owner){
 return Port_StoryTechniqueDonor(owner)>=0&&sStSbStage==3?sStSbGohan:-1;
}
int Port_StoryGenkiCinematicHit(int by,int at,int slot){
 return slot==4&&Port_StoryGenkiCast(by)>=0&&at==sStAtkAt;
}
int Port_StoryMotionDonor(int actor){
 int donor=Port_StoryTechniqueDonor(actor);
 if(donor==actor)donor=-1;
 if(donor<0&&actor==sStAtkAt&&sStSbStage==3)donor=Port_StoryTechniqueDonor(sStSbThrower);
 if(donor==sStSbThrower)donor=-1;
 return donor;
}
int Port_StoryNativeImpactCamera(int obj){
 if(st_chapter()==2&&sStBeamFrames>0&&!sStBeamLanded&&sStBeamPartner>=0&&obj==st_obj(sStBeamPartner))return 1;
 return sStSbStage==3&&Port_StoryTechniqueDonor(sStSbThrower)>=0&&obj==st_obj(sStSbThrower);
}
int Port_StoryCameraActor(void){
 if(st_chapter()==2&&sStBeamFrames>0&&!sStBeamLanded)return sStBeamPartner;
 return sStSbStage==3&&Port_StoryTechniqueDonor(sStSbThrower)>=0?sStSbThrower:-1;
}
int Port_StoryAuthoredVictim(int by,int at,int slot){
 int ch=st_chapter();
 if(ch==2&&sStBeamFrames>0&&!sStBeamLanded&&by==sStBeamPartner&&at==sStBeamRival&&slot==4)return 1;
 return ch>=0&&sStAtkFrames>0&&(!sStAtkFree||(ch==11&&sStSbStage==3&&Port_StoryTechniqueDonor(by)>=0))&&sStAtkBack<0&&sStAtkEvent>=0&&
  by==sStAtkBy&&at==sStAtkAt&&slot==st_attack_slot(ch,sStAtkEvent);
}


void Port_StoryPairedRushStarted(int by,int at,int slot){
 if(st_chapter()==2&&sStBeamFrames>0&&by==sStBeamPartner&&at==sStBeamRival&&slot==4){sStBeamMovie=1;sStBeamMovieFrames=0;sStPierceShot=0;{extern void Port_StoryAcceptNativeVictim(int,int);Port_StoryAcceptNativeVictim(at,slot);}return;}
 if(Port_StoryAuthoredVictim(by,at,slot))sStAtkFree=1;
}
void Port_StoryYamchaFinalShot(int actor){
 if(Port_StoryChapter()==6&&sStAtkFrames>0&&sStAtkEvent==1&&actor==Port_StoryCastActor(1)&&!sStYamchaCraterReady){
  extern void *BtlChar_Get(s32);
  void*c=BtlChar_Get(actor),*o=(void*)BtlObj_Get(st_obj(actor));extern void BtlObjAnim_SamplePose(void*),BtlChar_PoseToObj(void*,int),BtlObjPose_CalcMatrices(void*);
  if(c&&o){BtlObjAnim_SamplePose(o);BtlChar_PoseToObj(c,0);BtlObjPose_CalcMatrices(o);}
  st_yamcha_crater(actor);
 }
}
void Port_StoryYamchaCinematicEnd(int actor){
 extern void Port_StoryCaptureCinematicPose(int,void*);
 if(Port_StoryChapter()!=6||sStAtkFrames<=0||sStAtkEvent!=1||actor!=Port_StoryCastActor(1))return;
 Port_StoryCaptureCinematicPose(actor,&sStYamchaBottom);
 BtlCharApi_GetPos(st_obj(actor),&sStYamchaMovieRoot);BtlCharApi_GetRot(st_obj(actor),&sStYamchaMovieRot);
 sStYamchaCaptured=1;
}
s32 Port_StorySceneActorShown(s32 actor) {
    int ch=st_chapter();
    if(ch<0||actor<0||actor>=32)return 0;
    if(sStRun.active&&(sStRun.actors>>actor&1u))return 1;
    if((sStDownActors>>actor&1u)&&!Port_StorySceneParked(actor))return 1;
    if(Port_StorySceneParked(actor)||(sStGoneActors>>actor&1u))return 0;
    if(sStMoonFrames>0&&(actor==sStMoonShooter||actor==sStMoonTarget||(sStMoonRev>=3&&actor==Port_StoryCastActor(2))))return 1;
    if(sStAtkFrames>0&&sStAtkEvent>=0){const StEvent*e=&stEvents[ch].event[sStAtkEvent];
      if(e->choreo==6)return actor==sStAtkBy||actor==sStAtkAt;
      if(e->choreo==1&&!sStAtkFired)return actor==sStAtkBy||actor==sStAtkAt;
      if(e->choreo==2||e->choreo==3)return actor==sStAtkBy||actor==sStAtkAt;
      return actor!=sStAtkBy&&actor!=sStAtkBack;
    }
    return 0;
}

static s32 st_obj(s32 actor) {
    s32 obj = Port_FighterObjId(actor);
    return obj >= 0 ? obj : BattleSide_GetObjId(actor == 1);
}

static f32 st_height(s32 actor) {
    f32 h = BtlCharApi_GetHeight(st_obj(actor));
    return h > 0xccccccp-27f && h <= 0x9c4000p-10f ? h : 0xa00000p-20f;
}


static void st_scene_take(s32 actor, s32 on) {
    void *o;
    if (actor < 0 || actor >= 32) {
        return;
    }
    if (on) {
        sStRun.actors |= 1u << actor;
    } else {
        sStRun.actors &= ~(1u << actor);
    }
    if (!Port_StorySceneActor(actor)) {
        return;
    }
    Port_StorySceneShow(actor, on);
    o = (void *)BtlObj_Get(st_obj(actor));
    if (o != 0) {
        BtlObj_SetPartVisible(o, 0, on);
    }
}

static Vec4 sStCh2ContactRoot,sStCh2BodyContact;static unsigned sStSurprisedActors;
static int sStCh2TimeQ8,sStCh2DrawQ8,sStCh2Spit;
extern int Port_StorySampleMotionQ8(int,int,int),Port_StoryMouthPose(int,Vec4*,Vec4*);
static float sStCh2VictimFloor;static int sStCh2Strike,sStCh2Contact,sStCh2CarryReady;static Vec4 sStCh2Root,sStCh2Rot,sStCh2VictimRoot,sStCh2VictimRot;
static void st_ch2_pair_frame(void);
extern int Port_StorySampleMotion(int,int,int);
extern void Port_StoryHitFx(int);
extern void Port_StoryBodyImpact(int),Port_StoryMouthBlood(int,int),Port_StoryImpactSound(int,int);
extern int Port_StoryLoopMotion(int,int,int);
extern void Port_StoryResetSceneOffset(int);
static void st_scene_ground_actor(s32 actor);
static void st_stage_actor(s32 a){
 Vec4 pos={0,0,0,1},rot={0,0,0,1};StgGroundHit hit;int zone;
 extern void *BtlChar_Get(s32);extern void BtlChar_Place(void*,Vec4*,Vec4*,s32);
 if(a<0||!BtlStage_IsReady())return;
 if((st_chapter()==6||st_chapter()==11)&&!Port_StorySceneParked(a)&&((sStDownActors>>a&1u)||st_hp(a)<=0)){st_scene_ground_actor(a);return;}
 zone=BtlStage_GetStartPlace(a,&pos,&rot,0);if(zone<0)return;
 hit.y=0xffc99ep104f;{Vec4 q=pos;q.y-=100;
 if(BtlStage_ProbeGround(zone,&q,&hit)>=0&&hit.y>(-0xee6b28p6f)&&hit.y<0xee6b28p6f)pos.y=hit.y;}
 if(BtlChar_Get(a))BtlChar_Place(BtlChar_Get(a),&pos,&rot,zone);
}


static void st_reset_attack_origin(int actor){
 extern void Port_StoryResetSceneOffset(int),Port_StoryCommitSampledRoot(int);
 if(actor<0)return;
 {extern char*getenv(const char*);if(getenv("BT3_STORY_PROBE")&&getenv("BT3_STORY_PLACEMENT_PROBE")){
  Vec4 p;BtlCharApi_GetPos(st_obj(actor),&p);p.x+=st_height(actor)*0xa00000p-17f;p.y-=st_height(actor)*0xa00000p-18f;
  BtlCtrl_SetPos(actor,&p);Port_StoryCommitSampledRoot(actor);
  Port_Dbg3("story placement probe incoming altitude",actor,(int)((BtlCharApi_GetGroundY(st_obj(actor))-p.y)*10),0,0);
 }}
 st_stage_actor(actor);Port_StoryResetSceneOffset(actor);Port_StoryCommitSampledRoot(actor);
 st_scene_ground_actor(actor);Port_StoryCommitSampledRoot(actor);
 {Vec4 p;BtlCharApi_GetPos(st_obj(actor),&p);Port_Dbg3("story attack origin grounded",actor,(int)((p.y-BtlCharApi_GetGroundY(st_obj(actor)))*10),(int)(p.x*10),(int)(p.z*10));}
}

static void st_rock_perch(s32 actor){
 Vec4 base={0,0,0,1},rot={0,0,0,1},best,probe;StgGroundHit hit;int zone,j;float h;
 extern void *BtlChar_Get(s32);extern void BtlChar_Place(void*,Vec4*,Vec4*,s32);
 if(actor<0||!BtlStage_IsReady())return;zone=BtlStage_GetStartPlace(actor,&base,&rot,0);if(zone<0)return;
 best=base;h=st_height(actor);
 for(j=0;j<12;j++){float a=j*0xc90fdap-21f/12;probe=base;probe.x+=Port_cosf(a)*h*4;probe.z+=Port_sinf(a)*h*4;probe.y-=h*30;hit.y=0xffc99ep104f;
  if(BtlStage_ProbeGround(-1,&probe,&hit)>=0&&hit.y<best.y&&hit.y>base.y-h*20){best=probe;best.y=hit.y;}}
 if(BtlChar_Get(actor))BtlChar_Place(BtlChar_Get(actor),&best,&rot,zone);
}

static void st_place_near(s32 actor, s32 anchor, f32 forward, f32 right, f32 up) {
    Vec4 at = {0, 0, 0, 1}, facing = {0, 0, 0, 1}, p;
    f32 h;
    if (actor < 0 || anchor < 0) {
        return;
    }
    h = st_height(anchor);
    BtlCharApi_GetPos(st_obj(anchor), &at);
    BtlCharApi_GetRot(st_obj(anchor), &facing);
    p = at;
    p.x += Port_sinf(facing.y) * forward * h + Port_cosf(facing.y) * right * h;
    p.z += Port_cosf(facing.y) * forward * h - Port_sinf(facing.y) * right * h;
    p.y -= up * h;
    BtlCtrl_SetPos(actor, &p);
    BtlCtrl_SetRot(actor, &facing);
}




extern void *BtlChar_Get(s32 i);
extern void BtlChar_Place(void*,Vec4*,Vec4*,s32);
extern void BtlChar_ClearFlag(void*,int);
static int st_finite_pos(const Vec4*p){return p->x>(-0xee6b28p6f)&&p->x<0xee6b28p6f&&p->y>(-0xee6b28p6f)&&p->y<0xee6b28p6f&&p->z>(-0xee6b28p6f)&&p->z<0xee6b28p6f;}
static void st_scene_dry_placement(void){
 Vec4 start[16],rot[16],at;int zone[16],actor[16],i,a,wet=0,offGround=0,safe=-1,hasWater;float water=0;
 const StCast*c=&stCasts[sStRun.chapter];
 if(!BtlStage_IsReady())return;
 hasWater=BtlStage_GetWaterLevel(&water)&&water>(-0xee6b28p6f)&&water<0xee6b28p6f;
 for(i=0;i<c->count;i++){
  a=sStRun.cast[i];actor[i]=a;
  if(a<0||(c->actor[i].flags&1)||Port_StorySceneParked(a))continue;
  BtlCharApi_GetPos(st_obj(a),&at);
  if(!st_finite_pos(&at)||(hasWater&&at.y>water))wet=1;
  if(st_down(a)&&st_finite_pos(&at)){
   float floor=BtlCharApi_GetGroundY(st_obj(a)),tolerance=st_height(a)*0xccccccp-26f;
   if(!(floor>(-0xee6b28p6f)&&floor<0xee6b28p6f)){
    StgGroundHit below;Vec4 probe=at;below.y=0xffc99ep104f;probe.y-=st_height(a)*4;
    if(BtlStage_ProbeGround(-1,&probe,&below)>=0&&below.y>(-0xee6b28p6f)&&below.y<0xee6b28p6f)floor=below.y;
   }
   if(tolerance<0x800000p-22f)tolerance=0x800000p-22f;
   if(floor>(-0xee6b28p6f)&&floor<0xee6b28p6f&&(floor-at.y>tolerance||at.y-floor>tolerance))offGround=1;
  }
 }
 if(!wet&&!offGround)return;
 for(i=0;i<c->count;i++){
  zone[i]=-1;if(actor[i]<0||(c->actor[i].flags&1)||Port_StorySceneParked(actor[i]))continue;
  start[i]=(Vec4){0,0,0,1};rot[i]=(Vec4){0,0,0,1};
  zone[i]=BtlStage_GetStartPlace(actor[i],&start[i],&rot[i],0);
  if(zone[i]>=0&&st_finite_pos(&start[i])&&(!hasWater||start[i].y<=water)&&safe<0)safe=i;
 }
 ScrXfade_RequestCapture();ScrXfade_Start(1,0xb33333p-25f);
 for(i=0;i<c->count;i++){
  void*chr;float h;StgGroundHit hit;Vec4 probe;
  a=actor[i];if(a<0||(c->actor[i].flags&1)||Port_StorySceneParked(a))continue;
  h=st_height(a);
  if(zone[i]<0||!st_finite_pos(&start[i])||(hasWater&&start[i].y>water)){
   if(safe>=0){

    start[i]=start[safe];rot[i]=rot[safe];
    start[i].x+=Port_cosf(rot[i].y)*(i+1)*h*0x800000p-22f;
    start[i].z-=Port_sinf(rot[i].y)*(i+1)*h*0x800000p-22f;
    probe=start[i];probe.y-=h*4;hit.y=0xffc99ep104f;
    zone[i]=BtlStage_ProbeGround(-1,&probe,&hit);
    if(zone[i]>=0&&hit.y>(-0xee6b28p6f)&&hit.y<0xee6b28p6f&&(!hasWater||hit.y<=water))start[i].y=hit.y;
    else if(hasWater)start[i].y=water-h*0x800000p-24f;
   }else{
    if(zone[i]<0||!st_finite_pos(&start[i]))BtlCharApi_GetPos(st_obj(a),&start[i]);
    if(!st_finite_pos(&start[i]))start[i]=(Vec4){0,0,0,1};
    if(hasWater)start[i].y=water-h*0x800000p-24f;
    else {float floor=BtlCharApi_GetGroundY(st_obj(a));if(floor>(-0xee6b28p6f)&&floor<0xee6b28p6f)start[i].y=floor;}
   }
  }
  if(offGround&&st_down(a)){

   probe=start[i];probe.y-=h*4;hit.y=0xffc99ep104f;
   {int groundZone=BtlStage_ProbeGround(-1,&probe,&hit);
    if(groundZone>=0&&hit.y>(-0xee6b28p6f)&&hit.y<0xee6b28p6f&&(!hasWater||hit.y<=water)){zone[i]=groundZone;start[i].y=hit.y;}}
  }
  if(!st_finite_pos(&rot[i]))rot[i]=(Vec4){0,0,0,1};
  chr=(void*)BtlChar_Get(a);if(!chr)continue;
  BtlChar_ClearFlag(chr,0xFC);BtlChar_ClearFlag(chr,0xFD);
  BtlChar_Place(chr,&start[i],&rot[i],zone[i]);
 }
 sStRun.cameraActor=-1;
}


static void st_pose(s32 actor);



static u32 st_scene_geometry_open(void){
 u32 held=0;
 if(st_chapter()==6&&sStRun.active&&(sStRun.set==ST_SET_CANON||sStRun.set==ST_SET_EVENT0+2)){held=Battle_GetWork()->flags&0x2000u;Battle_GetWork()->flags&=~held;}
 return held;
}
static void st_scene_geometry_close(u32 held){Battle_GetWork()->flags|=held;}
static void st_scene_ground_actor(s32 actor){
 Vec4 p,probe;StgGroundHit hit;float water,h;int zone;u32 held=st_scene_geometry_open();
 if(actor<0||!BtlStage_IsReady()){st_scene_geometry_close(held);return;}
 h=st_height(actor);BtlCharApi_GetPos(st_obj(actor),&p);
 if(!st_finite_pos(&p)){st_stage_actor(actor);BtlCharApi_GetPos(st_obj(actor),&p);}
 probe=p;probe.y-=h*0xc00000p-20f+0xc80000p-17f;hit.y=0xffc99ep104f;
 zone=BtlStage_ProbeGround(-1,&probe,&hit);
 if(zone>=0&&hit.y>(-0xee6b28p6f)&&hit.y<0xee6b28p6f)p.y=hit.y;
 if(BtlStage_GetWaterLevel(&water)&&water>(-0xee6b28p6f)&&water<0xee6b28p6f&&p.y>water){
  int i;Vec4 q,rot;int found=0;
  for(i=0;st_chapter()>=0&&i<stCasts[st_chapter()].count;i++){
   int other=Port_StoryCastActor(i);if(other<0||!(sStRun.actors>>other&1u))continue;
   if(BtlStage_GetStartPlace(other,&q,&rot,0)>=0&&st_finite_pos(&q)&&q.y<=water){p=q;found=1;break;}}
  if(!found)p.y=water-h*0x999999p-25f;
 }
 BtlCtrl_SetPos(actor,&p);
 st_scene_geometry_close(held);
}



static int st_scene_flat_pair_query(int a,int b,float gap){
 Vec4 center,pa,pb,probe;StgGroundHit hit;float h,t,ra;int ring,dir;
 if(st_chapter()!=6||a<0||b<0||!BtlStage_IsReady())return 0;
 BtlCharApi_GetPos(st_obj(a),&center);h=st_height(a);if(st_height(b)>h)h=st_height(b);
 for(ring=0;ring<4;ring++)for(dir=0;dir<16;dir++){
  t=dir*0xc90fdap-21f/16;ra=ring*h*0x800000p-22f;pa=center;
  pa.x+=Port_cosf(t+0xb33333p-24f)*ra;pa.z+=Port_sinf(t+0xb33333p-24f)*ra;probe=pa;probe.y-=st_height(a)*0xc00000p-20f+0xc80000p-17f;hit.y=0xffc99ep104f;
  if(BtlStage_ProbeGround(-1,&probe,&hit)<0||hit.y<=(-0xee6b28p6f)||hit.y>=0xee6b28p6f)continue;pa.y=hit.y;
  pb=pa;pb.x+=Port_sinf(t)*st_height(a)*gap;pb.z+=Port_cosf(t)*st_height(a)*gap;probe=pb;probe.y-=st_height(b)*0xc00000p-20f+0xc80000p-17f;hit.y=0xffc99ep104f;
  if(BtlStage_ProbeGround(-1,&probe,&hit)<0||hit.y<=(-0xee6b28p6f)||hit.y>=0xee6b28p6f)continue;pb.y=hit.y;
  if(Port_fabsf(pa.y-pb.y)>h*0x999999p-26f)continue;
  BtlCtrl_SetPos(a,&pa);BtlCtrl_SetPos(b,&pb);


  st_scene_ground_actor(a);st_scene_ground_actor(b);BtlCharApi_GetPos(st_obj(a),&pa);BtlCharApi_GetPos(st_obj(b),&pb);
  if(Port_fabsf(pa.y-pb.y)>h*0x999999p-26f)continue;
  st_face(a,b);st_face(b,a);return 1;
 }
 Port_Dbg3("story flat pair unavailable",a,b,0,0);return 0;
}
static int st_scene_flat_pair(int a,int b,float gap){
 u32 held=st_scene_geometry_open();int result=st_scene_flat_pair_query(a,b,gap);st_scene_geometry_close(held);return result;
}

static void st_scene_formation(void){
 int i,a,lead=-1,enemy=-1,rank[2]={0,0};float h;
 if(!BtlStage_IsReady())return;
 for(i=0;i<stCasts[sStRun.chapter].count;i++){
  a=sStRun.cast[i];if(a<0||!(sStRun.actors>>a&1u))continue;
  if(sStRun.chapter==6&&st_down(a)){st_scene_ground_actor(a);continue;}
  if(stCasts[sStRun.chapter].actor[i].team){if(enemy<0||st_down(enemy))enemy=a;}
  else if(lead<0||st_down(lead))lead=a;
 }
 if(lead<0)lead=enemy;if(lead<0)return;
 st_stage_actor(lead);st_scene_ground_actor(lead);
 h=st_height(lead);if(enemy>=0&&st_height(enemy)>h)h=st_height(enemy);
 if(enemy>=0&&enemy!=lead){
  st_place_near(enemy,lead,(sStRun.chapter==4?0xa66666p-23f:0xe00000p-21f)*h/st_height(lead),0,0);st_scene_ground_actor(enemy);
  st_face(lead,enemy);st_face(enemy,lead);
 }
 for(i=0;i<stCasts[sStRun.chapter].count;i++){
  int team,anchor,other,n;float right,back;
  a=sStRun.cast[i];if(a<0||a==lead||a==enemy||!(sStRun.actors>>a&1u))continue;
  if(sStRun.chapter==6&&st_down(a)){st_scene_ground_actor(a);continue;}
  team=stCasts[sStRun.chapter].actor[i].team?1:0;anchor=team?enemy:lead;
  other=team?lead:enemy;if(anchor<0)anchor=lead;
  n=rank[team]++;right=(n&1?(-0x800000p-23f):0x800000p-23f)*(0xacccccp-23f+0xa00000p-23f*(n/4));back=(-0xd99999p-24f)-0xa66666p-23f*((n/2)%2);
  st_place_near(a,anchor,back,right,0);st_scene_ground_actor(a);
  if(other>=0&&other!=a)st_face(a,other);
 }
}
static void st_ch3_ending_arrange(void){
 int oldChapter=sStRun.chapter,oldCast[16],i,a;unsigned oldActors=sStRun.actors;
 for(i=0;i<16;i++){oldCast[i]=sStRun.cast[i];sStRun.cast[i]=i<stCasts[2].count?Port_StoryCastActor(i):-1;}
 sStRun.chapter=2;sStRun.actors=0;
 for(i=0;i<3;i++){a=Port_StoryCastActor(i);if(a>=0)sStRun.actors|=1u<<a;}
 st_scene_formation();
 for(i=0;i<3;i++){a=Port_StoryCastActor(i);if(a>=0){BtlCharApi_GetPos(st_obj(a),&sStCh3EndingPos[i]);BtlCharApi_GetRot(st_obj(a),&sStCh3EndingRot[i]);}}
 sStCh3EndingReady=1;sStRun.chapter=oldChapter;sStRun.actors=oldActors;
 for(i=0;i<16;i++)sStRun.cast[i]=oldCast[i];
}
static void st_ch3_ending_restore(void){int i,a;for(i=0;i<3;i++){a=Port_StoryCastActor(i);if(a>=0){BtlCtrl_SetPos(a,&sStCh3EndingPos[i]);BtlCtrl_SetRot(a,&sStCh3EndingRot[i]);}}}


static int st_scene_observer_place(s32 actor,s32 anchor){
 int i,j,ch=sStRun.chapter,kind=-1;float h;
 if(ch==3&&sStMoonFallValid&&actor==Port_StoryCastActor(2)){BtlCtrl_SetPos(actor,&sStMoonFallFloor);BtlCtrl_SetRot(actor,&sStMoonFallRot);return 1;}
 if(ch!=5||actor<0||anchor<0)return 0;
 for(i=0;i<stCasts[ch].count;i++)if(sStRun.cast[i]==actor){kind=stCasts[ch].actor[i].chara;break;}
 if(kind!=187&&kind!=280)return 0;
 h=st_height(actor);if(st_height(anchor)>h)h=st_height(anchor);
 for(j=0;j<16;j++){
  Vec4 p,q;int clear=1;float back=(-0x800000p-21f)-0x800000p-22f*(j/2),right=(kind==187?(-0x800000p-23f):0x800000p-23f)*(0xc00000p-22f+0x800000p-22f*(j&1));
  st_place_near(actor,anchor,back*h/st_height(anchor),right*h/st_height(anchor),0);
  BtlCharApi_GetPos(st_obj(actor),&p);
  for(i=0;i<stCasts[ch].count;i++){
   int other=sStRun.cast[i];float dx,dz,gap;
   if(other<0||other==actor||!(sStRun.actors>>other&1u))continue;
   BtlCharApi_GetPos(st_obj(other),&q);dx=p.x-q.x;dz=p.z-q.z;gap=0xa66666p-24f*(h+st_height(other));
   if(dx*dx+dz*dz<gap*gap){clear=0;break;}
  }
  if(clear)return 1;
 }
 return 1;
}

static void st_scene_admit_speaker(s32 actor){
 int i,anchor=-1,other=-1,team=0;
 if(actor<0||actor>=16||((sStGoneActors>>actor&1u)&&!(sStDownActors>>actor&1u)))return;

 if(sStHoldPair&&(actor==sStBeamLead||actor==sStBeamRival))return;
 if(sStRun.chapter==6&&sStRun.set==ST_SET_EVENT0+2&&actor==Port_StoryCastActor(8)){


  Vec4 p,rot;int zone=BtlStage_GetStartPlace(1,&p,&rot,0);
  st_scene_take(actor,1);
  if(zone>=0)BtlCtrl_SetPos(actor,&p);
  st_scene_ground_actor(actor);other=st_lead_now(6);if(other>=0)st_face(actor,other);
  st_pose(actor);BtlCharApi_GetPos(st_obj(actor),&sStNappaIntroAnchor);sStNappaIntroAnchorReady=1;
  return;
 }
 if(sStRun.actors>>actor&1u){
  if(sStRun.chapter==6){
   st_scene_ground_actor(actor);
   other=actor==Port_StoryCastActor(8)||actor==Port_StoryCastActor(9)?st_lead_now(6):Port_StoryCastActor(8);
   if(other>=0&&other!=actor&&!Port_StorySceneParked(other))st_face(actor,other);
  }
  return;
 }
 for(i=0;i<stCasts[sStRun.chapter].count;i++)if(sStRun.cast[i]==actor){team=stCasts[sStRun.chapter].actor[i].team?1:0;break;}
 if(i==stCasts[sStRun.chapter].count)return;
 for(i=0;i<stCasts[sStRun.chapter].count;i++){
  int a=sStRun.cast[i],t=stCasts[sStRun.chapter].actor[i].team?1:0;
  if(a<0||a==actor||!(sStRun.actors>>a&1u))continue;
  if(t==team&&anchor<0)anchor=a;else if(t!=team&&other<0)other=a;
 }
 st_scene_take(actor,1);st_stage_actor(actor);
 if(anchor>=0&&!(sStRun.chapter==6&&st_down(actor))&&!st_scene_observer_place(actor,anchor))st_place_near(actor,anchor,(-0xa66666p-24f),0xb99999p-23f,0);
 st_scene_ground_actor(actor);if(other>=0)st_face(actor,other);st_pose(actor);
}


extern void BtlCharApi_GetNodePos(s32,s32,Vec4*);
static Vec4 st_scene_face(s32 actor){
 Vec4 root,head;float h=st_height(actor),x,y,z,d;
 BtlCharApi_GetPos(st_obj(actor),&root);head=root;
 BtlCharApi_GetNodePos(st_obj(actor),0x2E,&head);
 x=head.x-root.x;y=head.y-root.y;z=head.z-root.z;d=x*x+y*y+z*z;
 if(!st_finite_pos(&head)||d<h*h*0xa3d70ap-30f||d>h*h*4||
    (sStRun.chapter==6&&!st_down(actor)&&(y>-h*0x999999p-26f||y<-h*0xa66666p-23f||x*x+z*z>h*h*0xccccccp-25f))){head=root;head.y-=h*(sStRun.chapter==6?0xb33333p-24f:0xe66666p-25f);}
 head.w=1;return head;
}

static void st_camera_finish(Vec4 eye,Vec4 at,float h,int actor,int kind){
 Vec4 rot={0,0,0,1};float dx,dz;
 if(sStCamDrift){


  float t=sStDriftFrames/(kind==0?0xb40000p-16f:0x960000p-16f),k,len;
  sStCamDrift=0;if(t<0)t=0;if(t>1)t=1;k=(1-t)*(1-t);dx=eye.x-at.x;dz=eye.z-at.z;len=Port_sqrtf(dx*dx+dz*dz);
  if(k>0&&len>0x83126ep-33f&&st_direction_on()){
   float back=h*(kind==0?0xe66666p-25f:kind==5?0x999999p-25f:0xe147aep-26f)*k,side=kind==1?h*0xa3d70ap-27f*k*((sStRun.index&1)?(-0x800000p-23f):0x800000p-23f):0;
   eye.x+=dx/len*back+dz/len*side;eye.z+=dz/len*back-dx/len*side;
   if(kind==0)eye.y-=h*0xb33333p-25f*k;
  }
 }
 if(sStRun.cameraActor!=actor||sStRun.frames%6==0){
  float floor=BtlCharApi_GetGroundY(st_obj(actor));
  if(!(floor>(-0xee6b28p6f)&&floor<0xee6b28p6f))floor=at.y;
  if(BtlStage_IsReady()){
   StgGroundHit hit;Vec4 probe=eye;probe.y-=h*12+100;hit.y=0xffc99ep104f;
   if(BtlStage_ProbeGround(-1,&probe,&hit)>=0&&hit.y>(-0xee6b28p6f)&&hit.y<0xee6b28p6f)floor=hit.y;
  }
  sStRun.cameraFloor=floor;sStRun.cameraActor=actor;
 }
 {float clearance=h*(kind==9&&sStTailActive&&sStRun.chapter==2?0xccccccp-29f:0xccccccp-25f);
 if(eye.y>sStRun.cameraFloor-clearance)eye.y=sStRun.cameraFloor-clearance;
 {float water;if(BtlStage_IsReady()&&BtlStage_GetWaterLevel(&water)&&water>(-0xee6b28p6f)&&water<0xee6b28p6f&&eye.y>water-clearance)eye.y=water-clearance;}}



 if(sStRun.chapter==5||sStRun.chapter==21||sStRun.chapter==18||sStRun.chapter==20||(sStRun.chapter==6&&sStChaoPair)){
  static int ch=-1,set=-1,line=-1,who=-1,lens=-1;static Vec4 baseEye,baseAt;static float rx,rz;
  float sideways,rawSide,len;
  if(ch!=sStRun.chapter||set!=sStRun.set||line!=sStRun.index||who!=actor||lens!=kind||sStRun.frames==0){
   ch=sStRun.chapter;set=sStRun.set;line=sStRun.index;who=actor;lens=kind;baseEye=eye;baseAt=at;
   dx=at.x-eye.x;dz=at.z-eye.z;len=Port_sqrtf(dx*dx+dz*dz);rx=len>0x83126ep-33f?dz/len:1;rz=len>0x83126ep-33f?-dx/len:0;
  }
  rawSide=(eye.x-baseEye.x)*rx+(eye.z-baseEye.z)*rz;
  eye.x-=rawSide*0xd99999p-24f*rx;eye.z-=rawSide*0xd99999p-24f*rz;
  sideways=(at.x-baseAt.x)*rx+(at.z-baseAt.z)*rz;
  at.x-=sideways*0xd99999p-24f*rx;at.z-=sideways*0xd99999p-24f*rz;
  {extern char*getenv(const char*);if(getenv("BT3_STORY_CAMERA_TRACE")&&sStRun.frames%30==0)Port_Dbg3("story lateral camera before-after",sStRun.chapter,sStRun.index,(int)(rawSide*100),(int)(rawSide*15));}
 }
 dx=at.x-eye.x;dz=at.z-eye.z;
 rot.y=Port_atan2f(dx,dz);rot.x=Port_atan2f(eye.y-at.y,Port_sqrtf(dx*dx+dz*dz));
 {static int trace=-1;extern char*getenv(const char*);
  if(trace<0)trace=getenv("BT3_STORY_SCENE_LOG")!=0;
  if(trace&&(sStRun.shot!=kind||sStRun.shotActor!=actor||sStRun.shotLine!=sStRun.index))Port_Dbg3("story camera shot",sStRun.chapter,actor,kind,sStRun.index);}
 sStRun.shot=kind;sStRun.shotActor=actor;sStRun.shotLine=sStRun.index;
 BtlFacade_SetFixedCamera(&eye,&rot);sStRun.exitEye=eye;sStRun.exitRot=rot;
}
static int sStWishRevivePhase;
extern void Fade_Start(s32,s32,f32);



static void st_training_dialogue_lens(int first,int last,int focus,int group){
 Vec4 at={0,0,0,1},eye,front={0,0,-1,0},mouth,rot,p;float h=1,span=0,d,len;int i,n=0;
 for(i=first;i<last;i++){int a=sStRun.cast[i];if(a<0)continue;p=st_scene_face(a);at.x+=p.x;at.y+=p.y;at.z+=p.z;n++;if(st_height(a)>h)h=st_height(a);}
 if(!n)return;at.x/=n;at.y/=n;at.z/=n;
 for(i=first;i<last;i++){int a=sStRun.cast[i];if(a<0)continue;p=st_scene_face(a);d=Port_sqrtf((p.x-at.x)*(p.x-at.x)+(p.z-at.z)*(p.z-at.z));if(d>span)span=d;}
 BtlCharApi_GetRot(st_obj(focus),&rot);front.x=-Port_sinf(rot.y);front.z=-Port_cosf(rot.y);
 Port_StoryMouthPose(focus,&mouth,&front);len=Port_sqrtf(front.x*front.x+front.z*front.z);
 if(len>0xa3d70ap-30f){front.x/=len;front.z/=len;}else{front.x=-Port_sinf(rot.y);front.z=-Port_cosf(rot.y);}
 at.y+=h*(group?0x999999p-25f:0xf5c28fp-27f);d=h*(group?0xb33333p-22f:n==1?0xf33333p-24f:0xd33333p-23f)+span*(group?0xacccccp-23f:0xd33333p-23f);
 eye=at;eye.x+=front.x*d+front.z*h*0xb851ebp-26f;eye.z+=front.z*d-front.x*h*0xb851ebp-26f;eye.y-=h*(group?0xa66666p-24f:0xa3d70ap-27f);
 sStCamDrift=0;st_camera_finish(eye,at,h,focus,group?6:n>1?4:3);
}

static const Vec4 stCh9PodHatch={0xaba000p-12f,0xc00000p-21f,(-0xe12000p-13f),0x800000p-23f};
static const float stCh9PodScale=0xb851ebp-26f;
static Vec4 sStCh9PodBase;
enum {
    ST_CH9_CRAWL_FRAMES=72, ST_CH9_HATCH_START=106, ST_CH9_HATCH_CLOSED=126,
    ST_CH9_POD_LAUNCH=138, ST_CH9_POD_END=201
};

static int st_ch9_pod_scene(void){
    return sStRun.active&&sStRun.chapter==11&&sStRun.set==ST_SET_CANON&&sStRun.departing;
}

static int st_ch9_crawl_floor(Vec4 *p){
    Vec4 probe=*p;
    StgGroundHit hit;
    probe.y=(-0xaf0000p-14f);hit.y=0xffc99ep104f;
    if(BtlStage_ProbeGround(-1,&probe,&hit)<0||!(hit.y>(-0xee6b28p6f)&&hit.y<0xee6b28p6f))return 0;
    p->y=hit.y;
    return 1;
}

static Vec4 st_ch9_pod_hatch_now(void){
    Vec4 p=sStCh9PodBase;
    float age=(sStRun.frames-ST_CH9_POD_LAUNCH)/(float)(ST_CH9_POD_END-ST_CH9_POD_LAUNCH);
    if(age>0x0p0f){
        p.y-=age*(0x800000p-18f+0xaa0000p-15f*age);
        p.x+=age*age*0xa80000p-18f;p.z-=age*age*0xd80000p-19f;
    }
    return p;
}

int Port_StoryCh9PodMatrix(Mtx44 *out,Mtx44 *door){
    Vec4 p;
    const float hinge[3]={0xb2f199p-12f,(-0xf4ccccp-21f),(-0xe6cb33p-13f)};
    const float axis[3]={0xedca4bp-25f,(-0xedca4bp-26f),0xdac871p-24f};
    const float cross[3][3]={{0,axis[2],-axis[1]},{-axis[2],0,axis[0]},{axis[1],-axis[0],0}};
    float t,s,c;
    int i,j;
    if(!st_ch9_pod_scene())return 0;
    p=st_ch9_pod_hatch_now();
    *out=(Mtx44){{{stCh9PodScale,0,0,0},{0,stCh9PodScale,0,0},{0,0,stCh9PodScale,0},
        {p.x-stCh9PodHatch.x*stCh9PodScale,p.y-stCh9PodHatch.y*stCh9PodScale,
         p.z-stCh9PodHatch.z*stCh9PodScale,1}}};
    *door=*out;
    if(sStRun.frames<=ST_CH9_HATCH_START)return 1;
    t=(sStRun.frames-ST_CH9_HATCH_START)/(float)(ST_CH9_HATCH_CLOSED-ST_CH9_HATCH_START);
    if(t>0x800000p-23f)t=0x800000p-23f;
    t=0xb2b8c2p-24f*t*t*(0xc00000p-22f-0x800000p-22f*t);
    s=Port_sinf(t);c=Port_cosf(t);
    for(j=0;j<3;j++){
        door->m[3][j]+=stCh9PodScale*hinge[j];
        for(i=0;i<3;i++){
            door->m[i][j]=stCh9PodScale*((i==j?c:0x0p0f)+s*cross[i][j]+(0x800000p-23f-c)*axis[i]*axis[j]);
            door->m[3][j]-=door->m[i][j]*hinge[i];
        }
    }
    return 1;
}

static int st_ch9_pod_begin(void){
    int vegeta=sStRun.cast[4],stage=Battle_GetStage(),i;
    if(vegeta<0||!BtlStage_IsReady()||(stage!=1&&stage!=25&&stage!=26))return 0;
    sStCh9CrawlFrom=(Vec4){0xfcc000p-13f,0x0p0f,(-0xddc000p-14f),0x800000p-23f};
    sStCh9CrawlTo=(Vec4){0x808000p-12f,0x0p0f,(-0xe40000p-14f),0x800000p-23f};
    for(i=0;i<=4;i++){
        Vec4 p=sStCh9CrawlFrom;
        p.x+=(sStCh9CrawlTo.x-p.x)*i*0x800000p-25f;
        p.z+=(sStCh9CrawlTo.z-p.z)*i*0x800000p-25f;
        if(!st_ch9_crawl_floor(&p))return 0;
        if(i==0)sStCh9CrawlFrom.y=p.y;
        if(i==4)sStCh9CrawlTo.y=p.y;
    }
    sStCh9PodBase=sStCh9CrawlTo;sStCh9PodBase.x+=0xd00000p-20f;sStCh9PodBase.z-=0x800000p-20f;
    if(!st_ch9_crawl_floor(&sStCh9PodBase))return 0;
    sStCh9CrawlRoot=sStCh9CrawlFrom;
    sStCh9CrawlRot=(Vec4){0,Port_atan2f(sStCh9PodBase.x-sStCh9CrawlFrom.x,sStCh9PodBase.z-sStCh9CrawlFrom.z),0,1};
    sStRun.rival=vegeta;sStRun.departing=1;
    Port_StoryResetSceneOffset(vegeta);
    {extern void BtlCtrl_SetAuraOff(s32);extern s32 BtlCtrl_SetChargeFx(s32,s32);
     BtlCtrl_SetAuraOff(vegeta);BtlCtrl_SetChargeFx(vegeta,0);}
    Port_Dbg3("story CH9 pod crawl begins",vegeta,stage,(int)sStCh9CrawlFrom.y,(int)sStCh9CrawlTo.y);
    return 1;
}

static void st_ch9_crawl_pose(void){
    int age=sStRun.frames,phase;
    int vegeta=sStRun.rival;
    Vec4 p=sStCh9CrawlFrom;
    float t;
    extern void Port_StoryCrawlReach(int,int,float,float,float);
    if(age>=ST_CH9_CRAWL_FRAMES){
        int board=age-ST_CH9_CRAWL_FRAMES;
        Vec4 seat=st_ch9_pod_hatch_now();
        seat.x+=0x900000p-19f;seat.z-=0xc00000p-20f;seat.y-=0xb00000p-20f;
        t=board/0x8c0000p-18f;if(t>0x800000p-23f)t=0x800000p-23f;t=t*t*(0xc00000p-22f-0x800000p-22f*t);
        p=sStCh9CrawlTo;
        p.x+=(seat.x-p.x)*t;p.y+=(seat.y-p.y)*t;p.z+=(seat.z-p.z)*t;
        sStCh9CrawlRoot=p;
        BtlCtrl_SetPos(vegeta,&p);BtlCtrl_SetRot(vegeta,&sStCh9CrawlRot);
        Port_StorySampleMotion(vegeta,board<18?0xE2:388,board<18?board:56);
        Port_StoryCommitSampledRoot(vegeta);
        return;
    }
    phase=age%24;

    t=phase/0x880000p-19f;if(t>1)t=1;
    t=(age/24+t*t*(0xc00000p-22f-0x800000p-22f*t))/0xc00000p-22f;
    p.x+=(sStCh9CrawlTo.x-p.x)*t;p.z+=(sStCh9CrawlTo.z-p.z)*t;
    if(st_ch9_crawl_floor(&p))sStCh9CrawlRoot=p;
    BtlCtrl_SetPos(vegeta,&sStCh9CrawlRoot);BtlCtrl_SetRot(vegeta,&sStCh9CrawlRot);
    Port_StorySampleMotion(vegeta,186,10000);
    Port_StoryCommitSampledRoot(vegeta);
    t=Port_sinf(phase*0xc90fdap-22f/0xc00000p-19f);
    Port_StoryCrawlReach(st_obj(vegeta),age/24%2,sStCh9CrawlRot.y,sStCh9CrawlRoot.y,t);
}


static void st_scene_camera(void){
 if(st_ch9_pod_scene()){
  int vegeta=sStRun.rival;
  float h=st_height(vegeta),yaw=sStCh9CrawlRot.y;
  Vec4 at=st_ch9_pod_hatch_now(),eye;
  if(sStRun.frames<ST_CH9_POD_LAUNCH){
   at.x=(at.x+sStCh9CrawlRoot.x)*0x800000p-24f;at.z=(at.z+sStCh9CrawlRoot.z)*0x800000p-24f;
  }
  at.y-=h*0xbd70a3p-24f;
  eye=sStCh9PodBase;eye.x-=Port_sinf(yaw)*h*0x8cccccp-22f;eye.z-=Port_cosf(yaw)*h*0x8cccccp-22f;
  eye.x-=Port_cosf(yaw)*h*0x819999p-21f;eye.z+=Port_sinf(yaw)*h*0x819999p-21f;eye.y-=h*0xd33333p-23f;
  if(sStRun.frames>=ST_CH9_POD_LAUNCH)eye.y+=(at.y-eye.y)*0x800000p-24f;
  sStCamDrift=0;st_camera_finish(eye,at,h,vegeta,5);
  return;
 }
 if(sStRun.active&&sStRun.chapter==6&&sStRun.set==ST_SET_CANON&&sStRun.index==1){st_ch8_end_camera();return;}
 if(sStRun.departing&&sStRun.chapter==6&&sStRun.set==ST_SET_CANON){if(sStRun.frames<=1){int g=sStRun.cast[6],v=sStRun.cast[9];Vec4 a,b,eye;float h=st_height(g);a=sStDepartFrom[6];b=sStDepartFrom[9];a.x=(a.x+b.x)*0x800000p-24f;a.y=(a.y+b.y)*0x800000p-24f-h;a.z=(a.z+b.z)*0x800000p-24f;eye=a;eye.x+=h*0x800000p-21f;eye.z+=h*0xa00000p-21f;eye.y-=h*0x800000p-22f;sStCamDrift=0;st_camera_finish(eye,a,h,g,6);}else BtlFacade_SetFixedCamera(&sStRun.exitEye,&sStRun.exitRot);return;}
 if(sStPowerActive)return;
 if(sStRescueActive){st_rescue_camera();return;}
 if(sStRescueDone&&sStRun.active&&sStRun.chapter==6&&sStRun.set==ST_SET_EVENT0+8&&sStEventPost&&sStRun.actor>=0&&sStRun.actor!=sStRun.cast[4]){
  int a=sStRun.actor;Vec4 at,eye;float h=st_height(a),dx,dz,l;extern Vec4 rsCloud;BtlCharApi_GetNodePos(st_obj(a),46,&at);dx=at.x-rsCloud.x;dz=at.z-rsCloud.z;l=Port_sqrtf(dx*dx+dz*dz);if(l<0xa3d70ap-30f){dx=1;dz=0;l=1;}
  eye=at;eye.x+=dx/l*h*0xd99999p-23f-dz/l*h*0x800000p-24f;eye.z+=dz/l*h*0xd99999p-23f+dx/l*h*0x800000p-24f;eye.y-=h*0xccccccp-28f;at.y+=h*0x999999p-26f;sStCamDrift=0;st_camera_finish(eye,at,h,a,3);return;}
 if(st_shield_post_owned(-1)){st_shield_post_camera();return;}
 if(sStKienActive){st_kien_camera();return;}
 if(sStAssaultActive){st_assault_camera();return;}
 if(st_assault_charge_owns(sStRun.cast[0])){st_assault_handoff_camera();return;}
 if(sStSv>=0){Vec4 at=sStSvPos,eye;float h=st_height(sStSv),y=sStSvRot.y+0xa66666p-23f;BtlCharApi_GetNodePos(st_obj(sStSv),17,&at);eye=at;eye.x+=Port_sinf(y)*h*0xf33333p-23f;eye.z+=Port_cosf(y)*h*0xf33333p-23f;eye.y-=h*0xccccccp-27f;sStCamDrift=0;st_camera_finish(eye,at,h,sStSv,3);return;}
 if(sStElbowActive){st_ch8_elbow_camera();return;}
 if(sStElbowDone&&sStRun.chapter==6&&sStRun.set==ST_SET_EVENT0+6&&sStRun.index==3){int p=sStRun.cast[3],n=sStRun.cast[8];Vec4 a,b,eye,at;float hp=st_height(p),dx,dz,l,y;
  BtlCharApi_GetPos(st_obj(p),&a);BtlCharApi_GetPos(st_obj(n),&b);dx=a.x-b.x;dz=a.z-b.z;l=Port_sqrtf(dx*dx+dz*dz);if(l<0xa3d70ap-30f){dx=0;dz=1;l=1;}{Vec4 fr={0,0,0,1};BtlCharApi_GetRot(st_obj(p),&fr);y=fr.y+((dx*Port_cosf(fr.y)-dz*Port_sinf(fr.y))>0?(-0x8cccccp-24f):0x8cccccp-24f);}
  BtlCharApi_GetNodePos(st_obj(p),46,&at);at.y+=hp*0xf5c28fp-27f;
  eye=at;eye.x+=Port_sinf(y)*hp*0xc00000p-23f;eye.z+=Port_cosf(y)*hp*0xc00000p-23f;eye.y-=hp*0xa3d70ap-29f;sStCamDrift=0;st_camera_finish(eye,at,hp,p,3);return;}
 if(sStPlantActive){st_ch8_plant_camera();return;}


 Vec4 at={0,0,0,1},facing={0,0,0,1},eye,p;float h,distance;int i,n=0,other=-1,actor=sStRun.actor;


 if(sStRun.chapter==2&&sStRun.set==ST_SET_EVENT0&&sStEventHit&&actor==sStRun.cast[0]){
  Vec4 rot;h=st_height(actor);BtlCharApi_GetNodePos(st_obj(actor),3,&at);BtlCharApi_GetRot(st_obj(actor),&rot);
  eye=at;eye.y-=h*0xa66666p-23f;eye.x+=(Port_cosf(rot.y)*0x800000p-23f+Port_sinf(rot.y)*0xb33333p-25f)*h;eye.z+=(-Port_sinf(rot.y)*0x800000p-23f+Port_cosf(rot.y)*0xb33333p-25f)*h;
  sStCamDrift=0;st_camera_finish(eye,at,h,actor,3);return;
 }
 if(sStRun.chapter==2&&sStRun.set==ST_SET_CANON&&actor==sStRun.cast[0]){
  Vec4 rot;h=st_height(actor);BtlCharApi_GetNodePos(st_obj(actor),3,&at);BtlCharApi_GetRot(st_obj(actor),&rot);
  eye=at;eye.y-=h*0xe66666p-23f;eye.x+=(Port_sinf(rot.y)*0x800000p-25f+Port_cosf(rot.y)*0xccccccp-26f)*h;eye.z+=(Port_cosf(rot.y)*0x800000p-25f-Port_sinf(rot.y)*0xccccccp-26f)*h;
  sStCamDrift=0;st_camera_finish(eye,at,h,actor,3);return;
 }
 if(!sStRun.active||sStRun.chapter<0||sStRun.chapter>=22)return;

 if(sStRun.chapter==20&&sStRun.set==ST_SET_INTRO){
  int focus=sStRun.elapsed<96?sStRun.cast[0]:actor;
  int role=focus==sStRun.cast[0]?0:1;
  st_training_dialogue_lens(role,role+1,focus,0);return;
 }
 {extern char*getenv(const char*);if(sStRun.chapter==6&&sStRun.set==ST_SET_EVENT0&&getenv("BT3_STORY_CLIP_PROBE")){st_front_cam(sStRun.cast[9],0xc00000p-23f,0x800000p-25f,0xa66666p-24f,0x800000p-25f);return;}}
 if(sStRun.chapter==6&&sStRun.set==ST_SET_EVENT0+5&&sStRun.index<4){
  int who=sStRun.cast[sStRun.index==0?2:sStRun.index==2?8:9];
  st_front_cam(who,0xacccccp-23f,0xb851ebp-26f,0xae147ap-24f,0xf5c28fp-27f);return;
 }
 if(st_yamcha_mourns(sStRun.cast[2])){
  if(actor>=0&&actor==sStRun.cast[3]){
   Vec4 rot;h=st_height(actor);at=st_scene_face(actor);BtlCharApi_GetRot(st_obj(actor),&rot);
   eye=at;eye.x+=Port_sinf(rot.y+0xb33333p-25f)*h*0xb33333p-23f;eye.z+=Port_cosf(rot.y+0xb33333p-25f)*h*0xb33333p-23f;eye.y-=h*0xa3d70ap-27f;
   at.y+=h*0xf5c28fp-27f;sStCamDrift=0;st_camera_finish(eye,at,h,actor,3);return;
  }
  int k=sStRun.cast[2],y=sStRun.cast[1];Vec4 yp,front={0,0,1,0},mouth;float h=st_height(k);
  if(!sStMournLensReady){BtlCharApi_GetNodePos(st_obj(y),3,&yp);at=st_scene_face(k);Port_StoryMouthPose(k,&mouth,&front);{float len=Port_sqrtf(front.x*front.x+front.z*front.z);if(len>0xa3d70ap-30f){front.x/=len;front.z/=len;}}
   eye=at;eye.x+=(front.x*0xf33333p-24f+front.z*0xe66666p-25f)*h;eye.z+=(front.z*0xf33333p-24f-front.x*0xe66666p-25f)*h;eye.y+=h*0xccccccp-26f;
   at.x=at.x*0xd99999p-24f+yp.x*0x999999p-26f;at.z=at.z*0xd99999p-24f+yp.z*0x999999p-26f;at.y+=h*0xa3d70ap-28f;sStMournEye=eye;sStMournAt=at;sStMournLensReady=1;}
  sStCamDrift=0;st_camera_finish(sStMournEye,sStMournAt,h,k,3);return;
 }
 if(sStChaoPair&&sStRun.active&&sStRun.chapter==6&&!sStEventPost&&sStRun.set==ST_SET_EVENT0+3){
  int n=sStChaoAt,k=sStChaoBy;Vec4 head,front={0,0,1,0},mouth,other;float h=st_height(n),len;
  if(sStRun.index==1){st_training_dialogue_lens(0,1,sStRun.cast[0],0);return;}
  BtlCharApi_GetNodePos(st_obj(n),0x2E,&head);BtlCharApi_GetNodePos(st_obj(k),0x2E,&other);at=head;
  Port_StoryMouthPose(sStRun.index==2?k:n,&mouth,&front);len=Port_sqrtf(front.x*front.x+front.z*front.z);if(len>0xa3d70ap-30f){front.x/=len;front.z/=len;}
  if(sStRun.index==2){float yaw=sStChaoRot.y+0xf33333p-23f;at=other;eye=at;eye.x+=Port_sinf(yaw)*h*0x8cccccp-23f;eye.z+=Port_cosf(yaw)*h*0x8cccccp-23f;eye.y-=h*0xa3d70ap-27f;}
  else{float yaw=sStChaoRot.y;at.x=(head.x+other.x)*0x800000p-24f;at.y=(head.y+other.y)*0x800000p-24f;at.z=(head.z+other.z)*0x800000p-24f;eye=at;eye.x+=Port_sinf(yaw+0x999999p-22f)*h*0xa66666p-23f;eye.z+=Port_cosf(yaw+0x999999p-22f)*h*0xa66666p-23f;eye.y-=h*0xf5c28fp-27f;}
  sStCamDrift=0;st_camera_finish(eye,at,h,n,3);return;
 }

 if(sStRun.set==ST_SET_INTRO&&(sStRun.chapter==5||sStRun.chapter==21)){
  if(sStRun.index==0&&sStRun.frames<45){st_training_dialogue_lens(0,5,sStRun.cast[0],1);return;}
  if(sStRun.chapter==5&&sStRun.index==2){ }
  else{
   int role;for(role=0;role<stCasts[sStRun.chapter].count;role++)if(sStRun.cast[role]==actor)break;
   if(sStRun.chapter==21&&sStRun.index==2&&sStRun.frames<45){st_training_dialogue_lens(5,7,actor,0);return;}
   if(role<stCasts[sStRun.chapter].count){st_training_dialogue_lens(role,role+1,actor,0);return;}
  }
 }


 if(sStRun.chapter==17||sStRun.chapter==18){
  float mh=0x800000p-23f,radius=0;int first=0,last=stCasts[sStRun.chapter].count,count=0;Vec4 rot;
  if(sStRun.chapter==18&&sStRun.index>0&&actor>=0){Vec4 mouth,front;h=st_height(actor);at=st_scene_face(actor);BtlCharApi_GetRot(st_obj(actor),&facing);front.x=-Port_sinf(facing.y);front.y=0;front.z=-Port_cosf(facing.y);Port_StoryMouthPose(actor,&mouth,&front);eye=at;eye.x+=(front.x*0xa00000p-23f+front.z*0xe66666p-25f)*h;eye.z+=(front.z*0xa00000p-23f-front.x*0xe66666p-25f)*h;eye.y+=front.y*h*0xa00000p-23f-h*0xccccccp-28f;st_camera_finish(eye,at,h,actor,3);return;}
  if(sStRun.chapter==17&&sStRun.index==1){first=0;last=2;}else if(sStRun.chapter==17&&sStRun.index==2){first=2;last=4;if(sStRun.frames>85){first=4;last=5;}}else if(sStRun.chapter==17&&sStRun.index>=3){first=5;last=7;}
  at.x=at.y=at.z=0;for(i=first;i<last;i++){int a=sStRun.cast[i];if(a<0)continue;BtlCharApi_GetPos(st_obj(a),&p);at.x+=p.x;at.y+=p.y;at.z+=p.z;if(st_height(a)>mh)mh=st_height(a);count++;}
  if(count){at.x/=count;at.y/=count;at.z/=count;}for(i=first;i<last;i++){int a=sStRun.cast[i];float q;if(a<0)continue;BtlCharApi_GetPos(st_obj(a),&p);q=Port_sqrtf((p.x-at.x)*(p.x-at.x)+(p.z-at.z)*(p.z-at.z));if(q>radius)radius=q;}
  at.y-=mh*0x800000p-24f;BtlCharApi_GetRot(st_obj(sStRun.cast[first]),&facing);distance=mh*(last-first==2?0x900000p-22f:0xc00000p-22f)+radius*(last-first==2?0xccccccp-24f:0x999999p-23f);eye=at;eye.x+=Port_sinf(facing.y+(first==0&&last==2&&sStRun.chapter==17?0x933333p-23f:0xe66666p-24f))*distance;eye.z+=Port_cosf(facing.y+(first==0&&last==2&&sStRun.chapter==17?0x933333p-23f:0xe66666p-24f))*distance;eye.y-=mh*0x999999p-25f;st_camera_finish(eye,at,mh,sStRun.cast[first],6);return;
 }

 if(sStRun.chapter==2&&sStRun.set==ST_SET_EVENT0+1&&sStHoldPair&&!sStBeamMovie&&sStBeamRival>=0){
  Vec4 r;h=st_height(sStBeamRival);at=st_scene_face(sStBeamRival);at.y+=h*0xf5c28fp-27f;
  BtlCharApi_GetRot(st_obj(sStBeamRival),&r);eye=at;eye.x+=Port_sinf(r.y+0xf5c28fp-27f)*h*0xc00000p-23f;eye.z+=Port_cosf(r.y+0xf5c28fp-27f)*h*0xc00000p-23f;eye.y-=h*0xf5c28fp-28f;
  sStCamDrift=0;st_camera_finish(eye,at,h,sStBeamRival,3);return;
 }
 if(sStTailActive&&!sStTailToGohan&&sStRun.chapter==2){
  float yaw=sStTailBaseRot.y+(sStTailPhase==2?0xb33333p-25f:0x8cccccp-23f);h=st_height(sStTailR);
  if(sStTailPhase==1){


    at=st_scene_face(sStTailR);eye=at;
    {Vec4 forward;if(Port_StoryMouthPose(sStTailR,&at,&forward)){
      eye=at;eye.x+=forward.x*h*0xe66666p-25f;eye.y+=forward.y*h*0xe66666p-25f;eye.z+=forward.z*h*0xe66666p-25f;
      at.y-=h*0xf5c28fp-28f;
     }else{eye=at;eye.x+=Port_sinf(sStTailRot[1].y)*h*0xccccccp-25f;eye.z+=Port_cosf(sStTailRot[1].y)*h*0xccccccp-25f;eye.y=at.y+h*0xccccccp-27f;}}

  }else{
    at=sStTailOrigin;at.y-=h*(sStTailPhase==2?0xb33333p-25f:0xa66666p-24f);eye=at;
    eye.x+=Port_sinf(yaw)*h*(sStTailPhase==2?0xf33333p-23f:0xd33333p-23f);eye.z+=Port_cosf(yaw)*h*(sStTailPhase==2?0xf33333p-23f:0xd33333p-23f);
    eye.y=sStTailPhase==2?sStTailOrigin.y-h*0xf5c28fp-27f:eye.y-h*0xe66666p-25f;
  }
  sStCamDrift=0;st_camera_finish(eye,at,h,sStTailR,sStTailPhase==1?9:3);return;
 }

 if(sStRun.finishing||(sStRun.departing&&sStRun.frames>0)){BtlFacade_SetFixedCamera(&sStRun.exitEye,&sStRun.exitRot);return;}
 if(sStRun.chapter==1&&sStRun.bridge&&sStRun.index==0&&sStRun.arriving>=0){
  int a=sStRun.arriving;float t=(sStRun.frames-40)/0xf00000p-19f,yaw;Vec4 rot;
  if(t<0)t=0;if(t>1)t=1;t=t*t*(3-2*t);h=st_height(a);BtlCharApi_GetRot(st_obj(a),&rot);yaw=rot.y+0xd99999p-24f;
  at=sStRun.arrival;at.y-=h*(0x999999p-22f-0xccccccp-23f*t);eye=at;distance=h*(0xd99999p-21f-0xf33333p-22f*t);
  eye.x+=Port_sinf(yaw)*distance;eye.z+=Port_cosf(yaw)*distance;eye.y-=h*0xccccccp-26f;
  sStCamDrift=0;st_camera_finish(eye,at,h,a,7);return;
 }

 if(sStRun.chapter==1&&sStRun.set==ST_SET_INTRO&&sStRun.index<2){
  int g=sStRun.cast[0],k=sStRun.cast[1];Vec4 q;
  h=st_height(g);BtlCharApi_GetPos(st_obj(g),&at);BtlCharApi_GetPos(st_obj(k),&q);BtlCharApi_GetRot(st_obj(g),&facing);
  at.x=(at.x+q.x)*0x800000p-24f;at.z=(at.z+q.z)*0x800000p-24f;at.y-=h*0x999999p-24f;
  eye=at;eye.x+=(Port_sinf(facing.y)*0x800000p-22f+Port_cosf(facing.y)*0x999999p-23f)*h;
  eye.z+=(Port_cosf(facing.y)*0x800000p-22f-Port_sinf(facing.y)*0x999999p-23f)*h;eye.y-=h*0xccccccp-27f;
  st_camera_finish(eye,at,h,g,6);return;
 }
 if(sStRun.chapter==1&&sStRun.set==ST_SET_INTRO&&sStKameArrival==1){
  int a=sStRun.cast[2];h=st_height(a);BtlCharApi_GetRot(st_obj(a),&facing);
  at=sStKameLanding;at.y-=h*0xe66666p-23f;eye=at;
  eye.x+=(Port_sinf(facing.y)*0xccccccp-22f+Port_cosf(facing.y)*0xccccccp-24f)*h;
  eye.z+=(Port_cosf(facing.y)*0xccccccp-22f-Port_sinf(facing.y)*0xccccccp-24f)*h;eye.y-=h*0x800000p-24f;
  st_camera_finish(eye,at,h,a,7);return;
 }
 if(sStRun.chapter==6&&sStRun.set==ST_SET_EVENT0+2&&actor==Port_StoryCastActor(8)&&sStNappaIntroAnchorReady){
  h=st_height(actor);BtlCharApi_GetRot(st_obj(actor),&facing);
  at=sStNappaIntroAnchor;at.y-=h*0xb33333p-24f;eye=at;
  eye.x+=(Port_sinf(facing.y)*0xb33333p-23f+Port_cosf(facing.y)*0x999999p-25f)*h;
  eye.z+=(Port_cosf(facing.y)*0xb33333p-23f-Port_sinf(facing.y)*0x999999p-25f)*h;eye.y-=h*0x800000p-25f;
  st_camera_finish(eye,at,h,actor,1);return;
 }
 if(sStRun.chapter==3&&sStRun.set==ST_SET_INTRO&&!(sStEventsDone&1u)){
  int a=Port_StoryCastActor(1);if(a>=0){if(sStIntroScared>=22&&sStIntroScared<56)st_moon_reveal(a);else st_front_cam(a,0xa00000p-23f,0xa66666p-24f,0x8cccccp-24f,0xb33333p-25f);return;}
 }
 if(sStRun.chapter==6&&sStRun.set==ST_SET_CANON&&sStRun.index<=1){
  int v=sStRun.cast[9],n=sStRun.cast[8];Vec4 vp,np,vr;float h=st_height(v),span;
  if(st_height(n)>h)h=st_height(n);
  BtlCharApi_GetPos(st_obj(v),&vp);BtlCharApi_GetPos(st_obj(n),&np);BtlCharApi_GetRot(st_obj(v),&vr);
  if(sStRun.index==1&&sStRun.frames>40){


   float vh=st_height(v);at=np;at.y-=st_height(n)*0xe66666p-25f;
   eye=vp;eye.x+=(-Port_sinf(vr.y)*0xacccccp-23f+Port_cosf(vr.y)*0xccccccp-24f)*vh;
   eye.z+=(-Port_cosf(vr.y)*0xacccccp-23f-Port_sinf(vr.y)*0xccccccp-24f)*vh;eye.y-=vh*0xccccccp-24f;
   st_camera_finish(eye,at,vh,v,5);return;
  }
  at=vp;at.x=(vp.x+np.x)*0x800000p-24f;at.y=(vp.y+np.y)*0x800000p-24f-h*0x8cccccp-24f;at.z=(vp.z+np.z)*0x800000p-24f;
  span=h*0xc00000p-23f+Port_fabsf(vp.y-np.y)*0x999999p-25f;
  eye=at;eye.x+=Port_cosf(vr.y)*span;eye.z-=Port_sinf(vr.y)*span;eye.y-=h*0x800000p-25f;
  st_camera_finish(eye,at,h,v,5);return;
 }
 if(actor<0||actor>=16||!(sStRun.actors>>actor&1u)){
  for(i=0;i<stCasts[sStRun.chapter].count;i++){int a=sStRun.cast[i];if(a>=0&&(sStRun.actors>>a&1u)){actor=a;break;}}
 }
 if(actor<0||actor>=16||!(sStRun.actors>>actor&1u))return;
 h=st_height(actor);BtlCharApi_GetPos(st_obj(actor),&at);BtlCharApi_GetRot(st_obj(actor),&facing);
 for(i=0;i<stCasts[sStRun.chapter].count;i++){
  int a=sStRun.cast[i];if(a<0||!(sStRun.actors>>a&1u))continue;n++;
  if(a!=actor&&Port_Team(a)!=Port_Team(actor)&&!st_down(a)&&other<0)other=a;
 }
 if(sStEventRun>=0&&stEvents[sStRun.chapter].event[sStEventRun].kind==ST_EVENT_GOHAN&&actor==(int)sStEventTo.w&&sStGohanFrames>0&&sStGohanFrames<25 +24){
  float x=sStEventTo.x-sStEventFrom.x,z=sStEventTo.z-sStEventFrom.z,len=Port_sqrtf(x*x+z*z);
  if(len>0xa3d70ap-30f){x/=len;z/=len;}else{x=Port_sinf(facing.y);z=Port_cosf(facing.y);}
  at=st_scene_face(actor);eye=at;eye.x+=(-x*0xb33333p-22f+z*0x999999p-23f)*h;eye.z+=(-z*0xb33333p-22f-x*0x999999p-23f)*h;eye.y-=h*0xb33333p-25f;
  at.x+=x*h*0xb33333p-24f;at.z+=z*h*0xb33333p-24f;st_camera_finish(eye,at,h,actor,4);return;
 }
 if(ST_Interlude(sStRun.chapter)||(n>=4&&sStRun.index==0&&sStRun.set<ST_SET_EVENT0&&!((sStRun.chapter==1||sStRun.chapter==2)&&sStRun.set==ST_SET_CANON))){
  float radius=0,maxH=h;int count=0;at.x=at.y=at.z=0;
  for(i=0;i<stCasts[sStRun.chapter].count;i++){int a=sStRun.cast[i];float ah;if(a<0||!(sStRun.actors>>a&1u))continue;
   BtlCharApi_GetPos(st_obj(a),&p);at.x+=p.x;at.y+=p.y;at.z+=p.z;count++;ah=st_height(a);if(ah>maxH)maxH=ah;}
  if(count){at.x/=count;at.y/=count;at.z/=count;}
  for(i=0;i<stCasts[sStRun.chapter].count;i++){int a=sStRun.cast[i];float d;if(a<0||!(sStRun.actors>>a&1u))continue;
   BtlCharApi_GetPos(st_obj(a),&p);d=Port_sqrtf((p.x-at.x)*(p.x-at.x)+(p.z-at.z)*(p.z-at.z));if(d>radius)radius=d;}
  distance=maxH*0xc66666p-22f+radius*0xb99999p-23f;eye=at;
  eye.x+=Port_sinf(facing.y+0xe66666p-25f)*distance;eye.z+=Port_cosf(facing.y+0xe66666p-25f)*distance;eye.y-=maxH*0xf33333p-23f;
  at.y-=maxH*0x999999p-24f;sStCamDrift=1;st_camera_finish(eye,at,maxH,actor,0);return;
 }


 if(sStHoldPair&&sStRun.chapter==2&&sStEventRun>=0&&stEvents[2].event[sStEventRun].kind==ST_EVENT_BEAM&&(actor==sStBeamLead||actor==sStBeamRival)&&sStBeamRival>=0){
  float rh=st_height(sStBeamRival),yaw=sStBeamRot.y+0x8ef9dbp-23f;
  at=sStBeamPos;at.y-=rh*0x8cccccp-24f;at.w=1;eye=sStBeamPos;eye.w=1;
  eye.x+=Port_sinf(yaw)*rh*0x933333p-22f;eye.z+=Port_cosf(yaw)*rh*0x933333p-22f;eye.y-=rh*0xd99999p-23f;
  sStCamDrift=1;st_camera_finish(eye,at,rh,actor,3);return;
 }
 if(sStRun.chapter==1&&sStRun.set==ST_SET_CANON&&!sStCh2Strike&&
    (actor==sStRun.carrier||actor==sStRun.carried||sStRun.departing)){
  Vec4 rot;float h=st_height(sStRun.carrier),yaw;
  BtlCharApi_GetPos(st_obj(sStRun.carrier),&at);BtlCharApi_GetRot(st_obj(sStRun.carrier),&rot);yaw=rot.y+0x800000p-24f;
  at.y-=h*0x8cccccp-24f;eye=at;eye.x+=Port_sinf(yaw)*h*0xa00000p-22f;eye.z+=Port_cosf(yaw)*h*0xa00000p-22f;eye.y-=h*0x999999p-26f;
  sStCamDrift=0;st_camera_finish(eye,at,h,sStRun.carrier,3);return;
 }


 if(sStRun.chapter==0&&sStRun.set==ST_SET_EVENT0&&sStRun.index>=1&&sStRun.frames>60&&sStRun.cast[0]>=0)actor=sStRun.cast[0];
 else if(sStRun.chapter==0&&sStRun.set==ST_SET_EVENT0&&sStRun.index>=1&&sStRun.rival>=0&&sStRun.cast[0]>=0){Vec4 f=st_scene_face(sStRun.rival),q;float rh=st_height(sStRun.rival),dx,dz,len;BtlCharApi_GetPos(st_obj(sStRun.cast[0]),&q);dx=q.x-f.x;dz=q.z-f.z;len=Port_sqrtf(dx*dx+dz*dz);if(len<0xa3d70ap-30f){dx=0;dz=1;len=1;}dx/=len;dz/=len; eye=f;eye.x+=(dx*0x933333p-23f+dz*0xb33333p-25f)*rh;eye.z+=(dz*0x933333p-23f-dx*0xb33333p-25f)*rh;eye.y+=rh*0xccccccp-28f;at=f;sStCamDrift=1;st_camera_finish(eye,at,rh,sStRun.rival,1);return;}
 if(sStRun.chapter==2&&sStEventRun>=0&&stEvents[2].event[sStEventRun].kind==ST_EVENT_BEAM&&actor==sStBeamPartner){
  at=st_scene_face(actor);eye=at;eye.x+=(Port_sinf(facing.y)*0x933333p-23f+Port_cosf(facing.y)*0xe66666p-25f)*h;eye.z+=(Port_cosf(facing.y)*0x933333p-23f-Port_sinf(facing.y)*0xe66666p-25f)*h;
  eye.y-=h*0xa3d70ap-27f;at.y+=h*0xae147ap-26f;st_camera_finish(eye,at,h,actor,3);return;
 }
 if(sStRun.chapter!=6&&!sStRun.departing&&!st_down(actor)&&other>=0&&(sStRun.index&1)&&!(sStRun.chapter==0&&sStRun.set==ST_SET_EVENT0)&&!(sStRun.chapter==1&&sStRun.set==ST_SET_INTRO&&actor==sStRun.cast[0])&&
    (sStEventRun<0||stEvents[sStRun.chapter].event[sStEventRun].kind!=ST_EVENT_GOHAN)){
  Vec4 target;float x,z,len,side=(sStRun.index&2)?(-0x800000p-23f):0x800000p-23f;
  BtlCharApi_GetPos(st_obj(other),&target);x=target.x-at.x;z=target.z-at.z;len=Port_sqrtf(x*x+z*z);
  if(len>h*0x800000p-22f){x/=len;z/=len;eye=st_scene_face(actor);eye.x+=(-x*0xf33333p-24f+z*0xb33333p-24f*side)*h;eye.z+=(-z*0xf33333p-24f-x*0xb33333p-24f*side)*h;eye.y-=h*0xa3d70ap-27f;
   target=st_scene_face(other);sStCamDrift=1;st_camera_finish(eye,target,h,actor,2);return;}
 }


 {int kneel=st_down(actor)&&!sStRun.departing&&sStRun.chapter!=6&&sStRun.chapter!=11;
 distance=h*(sStRun.departing?0x999999p-21f:kneel?0xc00000p-23f:st_down(actor)?0xa66666p-22f:0xb851ebp-24f);
 if(!sStRun.departing&&!st_down(actor)){at=st_scene_face(actor);eye=at;eye.y-=h*0xa3d70ap-27f;
  eye.x+=Port_sinf(facing.y)*distance+Port_cosf(facing.y)*h*0x800000p-25f;eye.z+=Port_cosf(facing.y)*distance-Port_sinf(facing.y)*h*0x800000p-25f;
  sStCamDrift=1;st_camera_finish(eye,at,h,actor,1);return;}
 eye=at;eye.x+=Port_sinf(facing.y)*distance+Port_cosf(facing.y)*h*0xccccccp-25f;eye.z+=Port_cosf(facing.y)*distance-Port_sinf(facing.y)*h*0xccccccp-25f;
 eye.y-=h*(kneel?0x999999p-25f:0xe66666p-24f);at.y-=h*(kneel?0xc28f5cp-25f:st_down(actor)?0xa3d70ap-25f:0xc7ae14p-24f);sStCamDrift=!sStRun.departing;st_camera_finish(eye,at,h,actor,sStRun.departing?6:st_down(actor)?5:1);}
}


static s32 st_chapter(void) {
    return Battle_GetMode() != 1 && Port_StoryActive() ? Port_StoryChapter() : -1;
}

static s32 st_frames(const char *text) {
    {extern char*getenv(const char*);if(getenv("BT3_STORY_PROBE")&&getenv("BT3_STORY_INTRO_FAST_PROBE")&&sStRun.set==ST_SET_INTRO)return 15;}
    {static int probe=-1;extern char*getenv(const char*);if(probe<0)probe=getenv("BT3_STORY_FAST_PROBE")!=0;if(probe)return 15;}
    return (s32)(ST_LineSeconds(text) * 0xf00000p-19f);
}


static s32 st_line_actor(const StLine *line) {
    s32 cast = ST_LineCast(sStRun.chapter, line);
    s32 actor = cast >= 0 ? sStRun.cast[cast] : -1;
    if (actor >= 0) {
        return actor;
    }
    return ST_LineSide(sStRun.chapter, line) ? sStRun.rival : 0;
}



static s32 st_down(s32 actor) {
    const StCast *c;
    s32 i;
    if(actor>=0&&actor<32&&((sStDownActors>>actor&1u)||(!Port_StorySceneActor(actor)&&BtlCharApi_GetHp(st_obj(actor))<=0)))return 1;
    if(!sStRun.active||sStRun.chapter<0)return 0;
    c=&stCasts[sStRun.chapter];
    if(sStRun.departing&&(actor==sStRun.rival||(actor>=0&&actor<32&&(sStDepartActors>>actor&1u))))return 0;
    if (sStRun.set == ST_SET_INTRO || sStRun.set == ST_SET_BRIDGE ||
        (sStRun.set >= ST_SET_EVENT0 && sStRun.set < ST_SET_EVENT0 + 16)) {
        return 0;
    }
    if (sStRun.set == ST_SET_CANON && c->canonLeadDown && actor == sStRun.cast[0]) {
        return 1;
    }
    if (actor >= 0 && actor < 32 && (sStDownActors >> actor & 1u)) {
        return 1;
    }
    for (i = 0; i < c->count; i++) {
        if (sStRun.cast[i] == actor && (c->actor[i].flags & 1)) {
            return ((c->showDown >> i) & 1u) || ((sStRun.set == ST_SET_CANON || sStRun.set == ST_SET_ALT) && ((c->endDown >> i) & 1u));
        }
    }
    if (sStRun.set == ST_SET_CANON && c->canonRivalUp && actor == sStRun.rival) {
        return 0;
    }
    return Port_Team(actor) != sStRun.winner;
}


static void st_pose(s32 actor) {
    s32 standing;
    if (actor < 0) {
        return;
    }
    if(sStRun.chapter==2&&sStRun.set==ST_SET_CANON&&actor==sStRun.cast[0]&&st_down(actor)){
        Port_StorySampleMotion(actor,0xD5,10000);st_scene_ground_actor(actor);return;
    }
    if(Port_StoryYamchaCorpseActive()&&actor==Port_StoryCastActor(1))return;
    {extern int Port_StoryStillPoseActive(int);if(Port_StoryStillPoseActive(actor))return;}
    if((sStRun.chapter==6||sStRun.chapter==11)&&st_down(actor)){st_scene_ground_actor(actor);BtlCtrl_PlayMotion(actor,0xD5,1,0x999999p-26f);return;}
    if(sStRun.chapter==3&&(sStRun.set==ST_SET_CANON||sStRun.set==ST_SET_ALT)&&(actor==sStRun.cast[1]||actor==sStRun.cast[2])){
        Port_StorySampleMotion(actor,186,10000);st_scene_ground_actor(actor);return;
    }
    standing = sStRun.chapter==4&&sStRun.set==ST_SET_CANON ? 1 : !st_down(actor);
    BtlCtrl_PlayMotion(actor, standing ? (actor == sStRun.rival ? 0x181 : 0) : 0x184, standing, 0x999999p-26f);
}


static s32 st_lead_now(s32 ch){int i,a;
    if(!ST_Phased(ch))return Port_StoryCastActor(0);
    for(i=0;i<stCasts[ch].count;i++){if(stCasts[ch].actor[i].team)continue;a=Port_StoryCastActor(i);
        if(a>=0&&!Port_StorySceneParked(a)&&!(sStGoneActors>>a&1u)&&BtlCharApi_GetHp(st_obj(a))>0)return a;}
    return Port_StoryCastActor(0);
}


static const StAct stActs[]={

 {0,ST_SET_INTRO,1, -1,ST_ACT_ATTITUDE, -2,0, 0},
 {0,ST_SET_CANON,1, -1,ST_ACT_SURPRISED, -2,0, 5},
 {0,ST_SET_CANON,2, 1,ST_ACT_HOLD, -2,0, 0},
 {0,ST_SET_ALT,0, -1,ST_ACT_WIN, -2,0, 0},

 {1,ST_SET_INTRO,0, 0,ST_ACT_NEUTRAL, 1,ST_ACT_NEUTRAL, 0},
 {1,ST_SET_INTRO,2, -1,ST_ACT_NEUTRAL, -2,0, 0},
 {1,ST_SET_INTRO,4, 0,ST_ACT_SURPRISED, 1,ST_ACT_SURPRISED, 5},
 {1,ST_SET_INTRO,7, 0,ST_ACT_GUARD, 1,ST_ACT_GUARD, 0},
 {1,ST_SET_CANON,0, -2,0, -2,0, 5},
 {1,ST_SET_ALT,0, 0,ST_ACT_TIRED, -2,0, 0},

 {2,ST_SET_INTRO,0, -1,ST_ACT_ATTITUDE, -2,0, 0},
 {2,ST_SET_INTRO,1, -1,ST_ACT_ATTITUDE, -2,0, 0},
 {2,ST_SET_CANON,3, 1,ST_ACT_SURPRISED, -2,0, 5},
 {2,ST_SET_CANON,4, 1,ST_ACT_NEUTRAL, -2,0, 0},
 {2,ST_SET_ALT,0, 0,ST_ACT_TIRED, 1,ST_ACT_NEUTRAL, 0},

 {3,ST_SET_INTRO,0, 1,ST_ACT_NEUTRAL, 0,ST_ACT_NEUTRAL, 0},

 {4,ST_SET_INTRO,1, -1,ST_ACT_TIRED, -2,0, 0},
 {0,ST_SET_EVENT0,1, 1,ST_ACT_NEUTRAL, 0,ST_ACT_SURPRISED, 0},
};
static void st_act_clear(void){sStActLead[0]=sStActLead[1]=-1;sStSurprisedActors=0;}
static void st_act_play(int actor,int act){int slot;
 if(actor<0||actor>=16||!(sStRun.actors>>actor&1u)||st_down(actor)||actor==sStRun.carried||(sStRun.set==ST_SET_CANON&&actor==sStRun.carrier))return;
 for(slot=0;slot<2;slot++)if(sStActLead[slot]==actor)sStActLead[slot]=-1;
 sStSurprisedActors&=~(1u<<actor);
 switch(act){
 case ST_ACT_NEUTRAL:BtlCtrl_PlayMotion(actor,413,1,0xccccccp-26f);break;
 case ST_ACT_SURPRISED:sStSurprisedActors|=1u<<actor;BtlCtrl_PlayMotion(actor,406,1,0xf5c28fp-27f);break;
 case ST_ACT_TIRED:BtlCtrl_PlayMotion(actor,1,1,0xccccccp-26f);break;
 case ST_ACT_GUARD:BtlCtrl_PlayMotion(actor,0,1,0xccccccp-26f);break;
 case ST_ACT_HOLD:BtlCtrl_PlayMotion(actor,385,1,0xccccccp-26f);break;
 case ST_ACT_ATTITUDE:case ST_ACT_WIN:

  slot=sStActLead[0]<0?0:1;sStActLead[slot]=actor;sStActLoop[slot]=act==ST_ACT_WIN?387:385;sStActFrames[slot]=0;
  BtlCtrl_PlayMotion(actor,act==ST_ACT_WIN?386:384,0,0x999999p-26f);break;
 default:break;}
}
static void st_act_line(void){unsigned i;
 if(!st_direction_on()||sStRun.departing||sStRun.finishing||sStRun.chapter<0)return;
 for(i=0;i<sizeof(stActs)/sizeof(stActs[0]);i++){const StAct*a=&stActs[i];
  if(a->chapter!=sStRun.chapter||a->set!=sStRun.set||a->index!=sStRun.index)continue;
  if(a->who>-2&&a->act)st_act_play(a->who<0?sStRun.actor:sStRun.cast[a->who],a->act);
  if(a->who2>-2&&a->act2)st_act_play(a->who2<0?sStRun.actor:sStRun.cast[a->who2],a->act2);
  if(a->shake10>0)BtlFacade_ShakeCamera(a->shake10*0xccccccp-27f);
 }
}
static void st_act_frame(void){int slot;
 for(slot=0;slot<2;slot++){int a=sStActLead[slot];if(a<0)continue;
  if(!sStRun.active||!(sStRun.actors>>a&1u)||sStRun.departing){sStActLead[slot]=-1;continue;}

  if(++sStActFrames[slot]>=4&&(!BtlCtrl_IsMotionPlaying(a)||sStActFrames[slot]>=150)){
   BtlCtrl_PlayMotion(a,sStActLoop[slot],1,0xccccccp-27f);sStActLead[slot]=-1;}
 }
}
# 1364 "port/include/mod_story_scene.inc"
static void st_scene_begin(BtlSeqTalkCtx *ctx, s32 chapter, s32 set, s32 first, s32 count, s32 winner, s32 leaves) {
    const StCast *cast = &stCasts[chapter];
    s32 i;

    {extern void Port_StoryInterludeShow(int);if(ST_Interlude(chapter))Port_StoryInterludeShow(1);}
    if(set==ST_SET_CANON||set==ST_SET_ALT){extern void Port_StoryMusicStart(int);
     if(chapter==4)Port_StoryMusicStart(PortSongs_StoryBgm(stChapters[chapter].id,stChapters[chapter].saga,0));
     else if(chapter==5||chapter==21)Port_StoryMusicStart(-1);
    }
    if(chapter==20&&set==ST_SET_INTRO)sStWishRevivePhase=0;
    if(chapter!=6||set!=ST_SET_EVENT0+3||sStEventPost)sStChaoPair=0;
    if(chapter==6&&set==ST_SET_CANON)st_ch8_end_reset();
    sStRun.chapter = chapter;
    sStRun.set = set;
    sStRun.index = first;
    sStRun.count = first + count;
    sStRun.winner = winner;
    sStRun.leaves = leaves;
    sStRun.active=1;sStRun.departing=sStRun.finishing=sStRun.bridge=0;sStRun.frames=0;sStRun.elapsed=0;sStRun.cameraActor=-1;
    sStKameArrival=sStKameFrames=0;
    sStRun.actors=0;sStRun.rival=1;sStRun.shot=sStRun.shotActor=sStRun.shotLine=-1;sStEndingAnchorReady=sStEndingGokuReady=0;sStNappaIntroAnchorReady=0;st_act_clear();sStDriftFrames=0;
    if(chapter==11&&set==ST_SET_CANON){int j;for(j=0;j<2;j++){int a=Port_StoryCastActor(j?4:1);if(a>=0){sStDownActors|=1u<<a;st_set_hp(a,0);}}
      Port_Dbg3("story final knockout state",Port_StoryCastActor(1),st_hp(Port_StoryCastActor(1)),Port_StoryCastActor(4),st_hp(Port_StoryCastActor(4)));}
    for (i = 0; i < 16; i++) {
        sStRun.cast[i] = i < cast->count ? Port_StoryCastActor(i) : -1;
    }
    for (i = 0; i < cast->count; i++) {
        s32 j, lead = 1;
        for (j = 0; j < i; j++) lead &= cast->actor[j].team != cast->actor[i].team;
        if (sStRun.cast[i] < 0 && lead && !(cast->actor[i].flags & 1)) sStRun.cast[i] = cast->actor[i].team;
    }
    for (i = 0; i < cast->count; i++) {
        if (sStRun.cast[i] >= 0 && cast->actor[i].team == 1 && !(cast->actor[i].flags & 1)) {
            sStRun.rival = sStRun.cast[i];
            break;
        }
    }
    if(ST_Phased(chapter)){s32 r=st_rival_now(chapter);if(r>=0)sStRun.rival=r;}
    sStRun.carried = cast->carried >= 0 ? sStRun.cast[cast->carried] : -1;
    sStRun.carrier = cast->carrier >= 0 ? sStRun.cast[cast->carrier] : -1;
    sStRun.arriving = cast->arriving >= 0 ? sStRun.cast[cast->arriving] : -1;
    if(chapter==3&&set==ST_SET_INTRO){int a=Port_StoryCastActor(1);if(a>=0)sStSurprisedActors|=1u<<a;}
    ctx->side[0]=0;ctx->side[1]=1;
    st_scene_dry_placement();

    for (i = 0; i < cast->count; i++) {
        s32 a = sStRun.cast[i];
        if(a<0||a>=32||Port_StorySceneParked(a)||((sStGoneActors>>a&1u)&&!(sStDownActors>>a&1u))){
            continue;
        }
        sStRun.actors |= 1u << a;
        st_pose(a);
    }
    if(chapter==2&&set==ST_SET_CANON&&sStCh3EndingReady)st_ch3_ending_restore();else st_scene_formation();
    if(chapter==11&&set==ST_SET_INTRO){st_rock_perch(Port_StoryCastActor(0));st_rock_perch(Port_StoryCastActor(4));st_face(Port_StoryCastActor(0),Port_StoryCastActor(4));st_face(Port_StoryCastActor(4),Port_StoryCastActor(0));}
    if (sStRun.carried >= 0) {
        if ((set == ST_SET_INTRO && !cast->noIntroCompanion) || set == ST_SET_ALT) {
            st_scene_take(sStRun.carried, 1);
            st_place_near(sStRun.carried, sStRun.cast[0], set == ST_SET_INTRO ? (-0xd70a3dp-25f) : 0xccccccp-27f, set == ST_SET_INTRO ? (-0x8f5c28p-26f) : 0x999999p-24f, 0x0p0f);
            st_scene_ground_actor(sStRun.carried);
            BtlCtrl_PlayMotion(sStRun.carried, chapter==1&&set==ST_SET_INTRO?241:0, 1, 0x999999p-26f);
        } else if (set == ST_SET_CANON && sStRun.carrier >= 0) {
            st_scene_take(sStRun.carried, 1);
            BtlCtrl_PlayMotion(sStRun.carried, 0xC3, 0, 0x0p0f);
        }
    }
    {
        u32 show = set == ST_SET_INTRO ? cast->introShow : set == ST_SET_CANON ? cast->canonShow :
                   set == ST_SET_ALT ? cast->altShow : (set >= ST_SET_EVENT0 && set < ST_SET_EVENT0 + 16) ? sStEventShow : 0;
        s32 n[2] = {0, 0};
        for (i = 0; i < cast->count; i++) {
            s32 a = sStRun.cast[i], t = cast->actor[i].team ? 1 : 0, anchor = t ? sStRun.rival : st_lead_now(chapter);
            if (!(show >> i & 1u) || a < 0 || !(cast->actor[i].flags & 1) || a == sStRun.carried) {
                continue;
            }
            st_scene_take(a, 1);
            n[t]++;
            if(!st_scene_observer_place(a,anchor))st_place_near(a, anchor, (-0x8cccccp-24f) - 0x800000p-25f * (n[t] >> 1), (n[t] & 1 ? 0xc00000p-24f : (-0xc00000p-24f)) * (1 + (n[t] - 1) / 2), 0x0p0f);
            st_scene_ground_actor(a);if(anchor>=0&&anchor!=a)st_face(a,t?sStRun.cast[0]:sStRun.rival);
            st_pose(a);
        }
    }
    if (set == ST_SET_INTRO || set == ST_SET_CANON || set == ST_SET_ALT) {
        for (i = 0; i < cast->count; i++) {
            void *o;
            if (!(cast->endHide >> i & 1u) || sStRun.cast[i] < 0) continue;
            if(chapter==3&&set==ST_SET_INTRO){
                o=(void*)BtlObj_Get(st_obj(sStRun.cast[i]));if(o)BtlObj_SetPartVisible(o,0,1);
                continue;
            }
            o = (void *)BtlObj_Get(st_obj(sStRun.cast[i]));
            if (o != 0) BtlObj_SetPartVisible(o, 0, 0);
            sStRun.actors &= ~(1u << sStRun.cast[i]);
        }
    }
    if(chapter==6&&set==ST_SET_CANON){int g=Port_StoryCastActor(6),v[9];
      if(g>=0){st_scene_ground_actor(g);BtlCharApi_GetPos(st_obj(g),&sStEndingGokuAnchor);sStEndingGokuReady=1;}

      if(g>=0&&Port_StoryResourceIO(g,0,v)&&v[0]==231){
        BtlCtrl_StopMotion(g);sStRun.actors&=~(1u<<g);Port_StoryGrantForm(g,0);BtlCtrl_Transform(g,0);
        sStFormActor=g;sStFormTarget=0;sStFormWait=0;
      }
      {int n=Port_StoryCastActor(8),veg=Port_StoryCastActor(9);


       st_scene_take(n,1);st_scene_take(veg,1);
       st_stage_actor(veg);st_scene_ground_actor(veg);st_face(veg,g);
       st_place_near(n,veg,0xa66666p-23f,0,0);st_scene_ground_actor(n);
       st_scene_flat_pair(veg,n,0xa66666p-23f);
       BtlCtrl_PlayMotion(n,0xD5,1,0xccccccp-27f);
       BtlCharApi_GetPos(st_obj(veg),&sStEndingDrawAnchor[0]);BtlCharApi_GetPos(st_obj(n),&sStEndingDrawAnchor[1]);sStEndingAnchorReady=1;
       {extern char*getenv(const char*);if(getenv("BT3_STORY_SCENE_LOG"))Port_Dbg3("story ending staged pair",(int)(sStEndingDrawAnchor[0].y*100),(int)(sStEndingDrawAnchor[1].y*100),BtlStage_IsReady(),Battle_GetWork()->flags);}
      }}
    if(chapter==5&&(set==ST_SET_INTRO||set==ST_SET_CANON||set==ST_SET_ALT)){
      int lead=sStRun.cast[0],j;for(j=11;j<=12;j++){int who=sStRun.cast[j];if(who>=0){st_place_near(who,lead,(-0xc00000p-22f),0xc00000p-21f+(j-11)*0xd99999p-23f,0);st_scene_ground_actor(who);st_face(who,lead);}}
    }
    if(chapter==6&&sStEventPost&&set==ST_SET_EVENT0+8){int g=Port_StoryCastActor(6);
      sStRun.arriving=g;BtlCharApi_GetPos(st_obj(g),&sStRun.arrival);
      {Vec4 p=sStRun.arrival;p.y-=st_height(g)*6;BtlCtrl_SetPos(g,&p);}BtlCtrl_PlayMotion(g,0x2F,1,0xccccccp-27f);st_presentation_queue(g,1u);
    }
    if(chapter==1&&set==ST_SET_CANON){int r=sStRun.carrier,g=sStRun.cast[0];
      sStCh2Strike=1;sStCh2TimeQ8=sStCh2DrawQ8=256;sStCh2Spit=0;sStCh2Contact=sStCh2CarryReady=0;
      st_scene_ground_actor(r);BtlCharApi_GetPos(st_obj(r),&sStCh2Root);st_face(r,g);BtlCharApi_GetRot(st_obj(r),&sStCh2Rot);
      st_place_near(g,r,0xa66666p-24f,0,0);st_scene_ground_actor(g);BtlCharApi_GetPos(st_obj(g),&sStCh2VictimRoot);sStCh2VictimFloor=sStCh2VictimRoot.y;st_face(g,r);BtlCharApi_GetRot(st_obj(g),&sStCh2VictimRot);
      gPortTarget[r]=g;gPortTarget[g]=r;BtlCtrl_PlayMotion(r,0x47,0,0x0p0f);BtlCtrl_PlayMotion(g,0,0,0x0p0f);
    }else sStCh2Strike=sStCh2Contact=0;
    if(chapter==1&&set==ST_SET_INTRO){
      int a=sStRun.cast[2];Vec4 p;
      BtlCtrl_PlayMotion(sStRun.cast[0],413,1,0x999999p-26f);BtlCtrl_PlayMotion(sStRun.cast[1],413,1,0x999999p-26f);
      BtlCharApi_GetPos(st_obj(a),&sStKameLanding);
      p=sStKameLanding;p.y-=st_height(a)*0xc00000p-20f;BtlCtrl_SetPos(a,&p);
      BtlCtrl_PlayMotion(a,0x32,1,0xccccccp-27f);
    }



    ctx->step = 40;
}





static void st_ch5_ground_pose(int actor,float floor){


 static const int node[]={11,15,10,14,3,16,17,46};
 static const float pad[]={0xe147aep-28f,0xe147aep-28f,0xe147aep-28f,0xe147aep-28f,0xf5c28fp-27f,0xf5c28fp-27f,0xf5c28fp-27f,0xccccccp-27f};
 Vec4 q,p;float low=(-0xad78ebp43f),dy,h=st_height(actor);int j;extern void Port_StoryCommitSampledRoot(int);
 BtlCharApi_GetPos(st_obj(actor),&p);
 for(j=0;j<8;j++){float clearance=pad[j];


  if(sStRun.chapter==18&&actor==sStRun.cast[0]&&sStRun.elapsed<100&&j>=4){
   float rise=sStRun.elapsed<=60?0x0p0f:(sStRun.elapsed-60)/0xa00000p-18f;
   clearance=0xb851ebp-28f+(pad[j]-0xb851ebp-28f)*rise;
  }
  if(sStElbowActive&&actor==sStRun.cast[3]&&sStElbowFrame>=231&&j>=4){float rise=sStElbowFrame<265?0:(sStElbowFrame-265)/0xa00000p-19f;if(rise>1)rise=1;clearance=0xb851ebp-28f+(pad[j]-0xb851ebp-28f)*rise;}
  BtlCharApi_GetNodePos(st_obj(actor),node[j],&q);if(st_finite_pos(&q)&&q.y+clearance*h>low)low=q.y+clearance*h;
 }
 dy=floor-low;if(Port_fabsf(dy)>0x83126ep-33f&&Port_fabsf(dy)<h*0x800000p-22f){p.y+=dy;BtlCtrl_SetPos(actor,&p);Port_StoryCommitSampledRoot(actor);}
}


static const int stPlantCast[7]={8,7,10,11,12,13,14};
static void st_ch8_plant_begin(void){int i,n=Port_StoryCastActor(8),seed=Port_StoryCastActor(7);Vec4 anchor,rot;float h=st_height(seed);sStPlantActive=sStPlantRestore=1;sStPlantFrame=sStPlantRevealed=0;sStPlantParked=0;
 BtlCharApi_GetPos(st_obj(seed),&anchor);BtlCharApi_GetRot(st_obj(seed),&rot);
 if(Port_StorySceneActor(n)){sStPlantParked|=1u<<n;sStPlantHp[n]=Port_StoryReserveHealth(n);Port_StoryEnterActor(n);}st_scene_take(n,1);st_place_near(n,seed,(-0xd99999p-23f),0,0);Port_StoryCommitSampledRoot(n);st_scene_ground_actor(n);Port_StoryCommitSampledRoot(n);st_face(n,seed);BtlCharApi_GetPos(st_obj(n),&sStPlantPos[0]);BtlCharApi_GetRot(st_obj(n),&sStPlantRot[0]);
 for(i=1;i<7;i++){int a=Port_StoryCastActor(stPlantCast[i]);Vec4 q=anchor;float right=((i-1)%3-1)*h*0xa00000p-23f,forward=((i-1)/3)*h*0xccccccp-23f;if(a<0)continue;
  if(Port_StorySceneActor(a)){sStPlantParked|=1u<<a;sStPlantHp[a]=Port_StoryReserveHealth(a);}else sStPlantHp[a]=st_hp(a);
  q.x+=Port_cosf(rot.y)*right+Port_sinf(rot.y)*forward;q.z+=-Port_sinf(rot.y)*right+Port_cosf(rot.y)*forward;sStPlantPos[i]=q;sStPlantRot[i]=rot;

  Port_StoryExitActor(a,sStPlantHp[a]);st_scene_take(a,0);
 }
 Port_Dbg3("story Nappa planting begins",n,seed,6,0);
}
static void st_ch8_plant_reveal(void){int i;if(sStPlantRevealed)return;sStPlantRevealed=1;
 for(i=1;i<7;i++){int a=Port_StoryCastActor(stPlantCast[i]);if(a<0)continue;Port_StoryEnterActor(a);st_scene_take(a,1);BtlCtrl_ClearHidden(a);BtlCtrl_SetPos(a,&sStPlantPos[i]);BtlCtrl_SetRot(a,&sStPlantRot[i]);Port_StoryCommitSampledRoot(a);st_scene_ground_actor(a);Port_StoryCommitSampledRoot(a);BtlCharApi_GetPos(st_obj(a),&sStPlantPos[i]);}
 Port_Dbg3("story planted six reveal",sStPlantFrame,6,0,0);
}

static void st_ch8_plant_pose(int actor){int i;if(!sStPlantActive)return;for(i=0;i<7;i++)if(actor==Port_StoryCastActor(stPlantCast[i])){void*obj;if(i>0&&!sStPlantRevealed)return;BtlCtrl_SetPos(actor,&sStPlantPos[i]);BtlCtrl_SetRot(actor,&sStPlantRot[i]);
 if(i==0)st_ch8_clip(actor,3216,284,(sStPlantFrame<129?sStPlantFrame:128)*256);else Port_StorySampleMotion(actor,0,0);
 st_ch5_ground_pose(actor,sStPlantPos[i].y);obj=BtlObj_Get(st_obj(actor));if(obj)BtlObj_SetPartVisible(obj,0,i==0||sStPlantFrame>=180);return;}}
static void st_ch8_plant_camera(void){Vec4 at,eye;int n=Port_StoryCastActor(8),seed=Port_StoryCastActor(7),i;float h=st_height(n),yaw=sStPlantRot[0].y;
 if(sStPlantFrame>=180)st_ch8_plant_reveal();
 if(sStPlantFrame<180){BtlCharApi_GetNodePos(st_obj(n),17,&at);eye=at;eye.x+=Port_sinf(yaw+0x800000p-23f)*h*0x866666p-22f;eye.z+=Port_cosf(yaw+0x800000p-23f)*h*0x866666p-22f;eye.y-=h*0x999999p-26f;st_camera_finish(eye,at,h,n,3);}
 else{at=sStPlantPos[2];at.y-=st_height(seed)*0x800000p-24f;eye=at;eye.x+=Port_sinf(sStPlantRot[1].y)*h*0xa66666p-22f;eye.z+=Port_cosf(sStPlantRot[1].y)*h*0xa66666p-22f;eye.x+=Port_cosf(sStPlantRot[1].y)*h*0xb33333p-23f;eye.z-=Port_sinf(sStPlantRot[1].y)*h*0xb33333p-23f;eye.y-=h*0xb33333p-23f;st_camera_finish(eye,at,h,seed,6);}
 if(sStPlantFrame==180)Port_StorySubtitle(-1,0,0);for(i=0;i<7;i++)st_ch8_plant_pose(Port_StoryCastActor(stPlantCast[i]));
}
static void st_ch8_plant_end(void){int a,i,active=0;if(!sStPlantRestore)return;sStPlantActive=0;

 {int first=Port_StoryCastActor(7);if(first>=0&&!(sStPlantParked>>first&1u)){Port_StoryEnterActor(first);BtlCtrl_ClearHidden(first);if(!sStPlantRevealed){BtlCtrl_SetPos(first,&sStPlantPos[1]);BtlCtrl_SetRot(first,&sStPlantRot[1]);Port_StoryCommitSampledRoot(first);st_scene_ground_actor(first);Port_StoryCommitSampledRoot(first);}}}

 for(i=1;i<7;i++)BtlCtrl_ClearHidden(Port_StoryCastActor(stPlantCast[i]));
 for(a=0;a<16;a++)if(sStPlantParked>>a&1u){Port_StoryExitActor(a,sStPlantHp[a]);st_scene_take(a,0);}
 for(i=1;i<7;i++){a=Port_StoryCastActor(stPlantCast[i]);if(a>=0&&!Port_StorySceneParked(a))active++;}
 Port_Dbg3("story planted wave restored active",active,Port_StorySceneParked(Port_StoryCastActor(8)),0,0);sStPlantRestore=0;sStPlantParked=0;
}

static void st_scene_follow(void) {


    if(sStRun.active&&sStRun.set==ST_SET_INTRO&&sStRun.carried>=0&&sStRun.carried<32&&(sStRun.actors>>sStRun.carried&1u)&&!stCasts[sStRun.chapter].noIntroCompanion){
        st_place_near(sStRun.carried,sStRun.cast[0],(-0xc28f5cp-25f),0x0p0f,0x0p0f);st_scene_ground_actor(sStRun.carried);

        if(sStRun.chapter==1&&sStRun.index>=2&&sStRun.cast[2]>=0)st_face(sStRun.carried,sStRun.cast[2]);
    }
    if(sStRun.active&&sStRun.chapter==6&&!(sStRun.set==ST_SET_CANON&&sStRun.index==1)){
      int v=Port_StoryCastActor(9),lead=st_lead_now(6);
      if(v>=0&&lead>=0&&v!=lead&&(sStRun.actors>>v&1u))st_face(v,lead);
    }
    if(sStChaoPair&&sStRun.active&&sStRun.chapter==6&&!sStEventPost)st_chao_pair_frame();
    {extern char*getenv(const char*);if(sStRun.chapter==6&&sStRun.set==ST_SET_EVENT0&&getenv("BT3_STORY_CLIP_PROBE")){
      int a=sStRun.cast[9],f=sStRun.elapsed;st_ch8_clip(a,2824,f<159?352:353,(f<159?f:f-159)*256);if(f==420)Port_Dbg3("story clip probe complete",2824,353,0,0);
    }}
    if(st_yamcha_mourns(sStRun.cast[2]))st_yamcha_mourning_pose(sStRun.cast[2]);
    if(sStRun.active&&sStRun.chapter==20){
     int f=sStRun.elapsed,a=sStRun.cast[0];void*o=a>=0?BtlObj_Get(st_obj(a)):0;
     if(f>=60&&sStWishRevivePhase==0){Fade_Start(1,0,0x888888p-27f);sStWishRevivePhase=1;}
     if(f>=62&&sStWishRevivePhase==1)sStWishRevivePhase=2;
     if(f>=64&&sStWishRevivePhase==2){Fade_Start(1,1,0x888888p-25f);sStWishRevivePhase=3;}
     if(o)BtlObj_SetPartVisible(o,4,sStWishRevivePhase<2);
    }
    if(sStRun.chapter==17||sStRun.chapter==18){
     static Vec4 roots[16];int i,lead=sStRun.cast[0];extern int Port_StoryLoopMotion(int,int,int);
     if(sStRun.elapsed<=1){
      if(sStRun.chapter==17){st_place_near(sStRun.cast[1],lead,0x999999p-24f,0,0);st_place_near(sStRun.cast[2],lead,(-0xccccccp-25f),0xa66666p-22f,0);st_place_near(sStRun.cast[3],sStRun.cast[2],0xf5c28fp-25f,0,0);st_place_near(sStRun.cast[4],lead,(-0xa00000p-22f),(-0x800000p-21f),0);{StgObjDef*door=BtlStage_GetObjDef(1);if(door){Vec4 p=door->pos;p.y=0;p.z-=60;p.x-=12;BtlCtrl_SetPos(sStRun.cast[5],&p);p.x+=24;BtlCtrl_SetPos(sStRun.cast[6],&p);}}}
      else st_place_near(sStRun.cast[1],lead,0xacccccp-22f,0xccccccp-26f,0);
      for(i=0;i<stCasts[sStRun.chapter].count;i++){int a=sStRun.cast[i];if(a<0)continue;st_scene_ground_actor(a);BtlCharApi_GetPos(st_obj(a),roots+i);}
     }
     if(sStRun.elapsed>=0)for(i=0;i<stCasts[sStRun.chapter].count;i++){int a=sStRun.cast[i],n=(sStRun.elapsed+(i>=2?18:0))%72;if(a<0)continue;BtlCtrl_SetPos(a,roots+i);
      if(sStRun.chapter==18){
       if(i)Port_StoryLoopMotion(a,0x181,sStRun.elapsed);
       else{int f=sStRun.elapsed;st_face(a,sStRun.cast[1]);
        if(f<60)Port_StorySampleMotion(a,0xE2,0);
        else if(f<250)Port_StorySampleMotionQ8(a,0xE2,(f-60)*64);
        else {extern int Port_StorySampleOwnMotionQ8(int,int,int);extern void Port_StoryBlendSampledPose(void*,int,int);int q=(f-250)/4%40;void*o=BtlObj_Get(st_obj(a));
         if(f==250){Port_StorySampleMotionQ8(a,0xE2,190*64);Port_StoryBlendSampledPose(o,1,4096);}
         if(q>20)q=40-q;Port_StorySampleOwnMotionQ8(a,362,(10+q)*256);
         if(f<274)Port_StoryBlendSampledPose(o,0,(274-f)*4096/24);
        }
        {void*o=BtlObj_Get(st_obj(a));if(o)BtlObj_SetPartVisible(o,4,1);}
       }
      }
      else if(i>=4){if(i==4)Port_StorySampleMotion(a,0xE2,14);else{Port_StoryLoopMotion(a,i==5?0:0x181,sStRun.elapsed);st_face(a,lead);}}
      else{int opponent=sStRun.cast[i==0?1:i==1?0:i==2?3:2],t=(sStRun.elapsed+(i>=2?12:0))%144,turn=t/72,beat=(t%72)/24,q=t%24;
       int attack=(i==0||i==3)^turn;st_face(a,opponent);
       if(attack)Port_StorySampleMotion(a,55+beat,q);
       else Port_StorySampleMotion(a,0x193+beat,q);
      }
      st_ch5_ground_pose(a,roots[i].y);
     }
    }
    if (sStRun.set == ST_SET_CANON && sStRun.carried >= 0 && sStRun.carrier >= 0 && sStRun.carried < 32 &&
        (sStRun.actors >> sStRun.carried & 1u)) {
        if(sStRun.chapter==1)st_ch2_pair_frame();
        else st_place_near(sStRun.carried, sStRun.carrier, 0xf5c28fp-27f, 0xa3d70ap-25f, 0xe66666p-25f);
    }
}



static s32 st_bridge_begin(BtlSeqTalkCtx *ctx) {
    const StCast *cast = &stCasts[sStRun.chapter];
    if (sStRun.set != ST_SET_CANON || sStRun.bridge || cast->bridgeCount <= 0 || sStRun.arriving < 0) {
        return 0;
    }
    if (sStRun.carried >= 0) {
        st_scene_take(sStRun.carried, 0);
    }
    sStRun.bridge = 1;
    sStRun.departing = 0;
    sStRun.set = ST_SET_BRIDGE;
    sStRun.index = 0;
    sStRun.count = cast->bridgeCount;
    sStRun.leaves = 0;
    st_scene_take(sStRun.arriving, 1);
    st_place_near(sStRun.arriving, sStRun.cast[0], 0xccccccp-23f, (-0xb33333p-24f), 0x0p0f);
    if(sStRun.chapter==1)st_face(sStRun.arriving,sStRun.cast[0]);
    BtlCharApi_GetPos(st_obj(sStRun.cast[0]), &sStRun.arrival);
    {
        Vec4 facing = {0, 0, 0, 1};
        f32 h = st_height(sStRun.cast[0]);
        BtlCharApi_GetRot(st_obj(sStRun.cast[0]), &facing);
        sStRun.arrival.x += Port_sinf(facing.y) * 0xccccccp-23f * h - Port_cosf(facing.y) * 0xb33333p-24f * h;
        sStRun.arrival.z += Port_cosf(facing.y) * 0xccccccp-23f * h + Port_sinf(facing.y) * 0xb33333p-24f * h;
    }
    BtlCtrl_PlayMotion(sStRun.arriving, 0x19, 1, 0x999999p-26f);
    ScrXfade_RequestCapture();
    ScrXfade_Start(1, 0x800000p-23f);
    ctx->step = 40;
    return 1;
}


static void st_scene_beat(BtlSeqTalkCtx *ctx) {
    const StLine *line;

    if (ctx->step != 40) {
        return;
    }
    if(sStRun.chapter==1&&sStRun.set==ST_SET_CANON&&sStCh2Strike>0){ctx->step=41;sStRun.frames=0;return;}
    {extern char*getenv(const char*);extern int atoi(const char*);extern void Port_StoryCommitSampledRoot(int);const char*e=getenv("BT3_STORY_MOTION_SURVEY");if(e&&sStSv<0&&sStRun.chapter==6&&sStRun.set==ST_SET_EVENT0+6&&sStRun.index==2){
      int a=Port_StoryCastActor(atoi(e)),q;Vec4 pp,rr;const char*fr=getenv("BT3_STORY_SURVEY_FROM");sStSvFrom=fr?atoi(fr):40;{const char*l=getenv("BT3_STORY_SURVEY_LIST");sStSvN=0;while(l&&*l&&sStSvN<64){sStSvList[sStSvN++]=atoi(l);while(*l&&*l!=',')l++;if(*l)l++;}}{int tq=Port_StoryCastActor(0);Vec4 far;if(tq>=0&&tq!=a){BtlCharApi_GetPos(st_obj(tq),&far);far.x+=400;BtlCtrl_SetPos(tq,&far);}}
      for(q=0;q<16;q++){int o=Port_StoryCastActor(q);if(o>=0&&o!=a)BtlCtrl_SetHidden(o);}
      Port_StoryEnterActor(a);st_scene_take(a,1);if(BtlStage_GetStartPlace(0,&pp,&rr,0)>=0){BtlCtrl_SetPos(a,&pp);BtlCtrl_SetRot(a,&rr);}
      Port_StoryCommitSampledRoot(a);st_scene_ground_actor(a);Port_StoryCommitSampledRoot(a);BtlCharApi_GetPos(st_obj(a),&sStSvPos);BtlCharApi_GetRot(st_obj(a),&sStSvRot);
      sStSv=a;sStSvK=0;Port_StorySubtitle(-1,0,0);ctx->step=41;sStRun.frames=0;Port_Dbg3("story survey begin actor/from",a,sStSvFrom,0,0);return;}}
    if(sStRun.chapter==6&&sStRun.set==ST_SET_EVENT0+8&&sStEventPost&&sStRun.index==2&&!sStRescueDone){st_rescue_begin();Port_StorySubtitle(-1,0,0);ctx->step=41;sStRun.frames=0;return;}
    if(sStRun.chapter==6&&sStRun.set==ST_SET_EVENT0+9&&!sStEventPost&&sStRun.index==0&&!sStPowerDone){sStPowerActive=1;sStPowerFrame=0;Port_StorySubtitle(-1,0,0);ctx->step=41;return;}
    if(sStRun.chapter==6&&sStRun.set==ST_SET_EVENT0+7&&!sStEventPost&&sStRun.index==0&&!sStKienDone&&!sStEventAlt){st_kien_begin();Port_StorySubtitle(-1,0,0);ctx->step=41;sStRun.frames=0;return;}
    if(sStRun.chapter==6&&sStRun.set==ST_SET_EVENT0+4&&sStRun.index==0&&!sStAssaultDone&&!sStEventAlt){st_assault_begin();Port_StorySubtitle(-1,0,0);ctx->step=41;sStRun.frames=0;return;}
    if(sStRun.chapter==6&&sStRun.set==ST_SET_EVENT0+6&&sStRun.index==0&&!sStElbowGohanReady){int g=sStRun.cast[4],p=sStRun.cast[3];Port_StoryEnterActor(g);st_scene_take(g,1);{Vec4 sp,sr;if(BtlStage_GetStartPlace(0,&sp,&sr,0)>=0){BtlCtrl_SetPos(g,&sp);BtlCtrl_SetRot(g,&sr);Port_StoryCommitSampledRoot(g);}} {Vec4 sp,sr;if(BtlStage_GetStartPlace(0,&sp,&sr,0)>=0){sp.x+=0xf00000p-18f;sp.z+=0xa00000p-18f;BtlCtrl_SetPos(g,&sp);BtlCtrl_SetRot(g,&sr);}}Port_StorySampleMotion(g,0,0);Port_StoryCommitSampledRoot(g);{Vec4 q;BtlCharApi_GetPos(st_obj(g),&q);if(!(q.y>(-0x9c4000p-10f)&&q.y<0x9c4000p-10f)){Vec4 sp,sr;if(BtlStage_GetStartPlace(0,&sp,&sr,0)>=0){sp.x+=0xa00000p-18f;BtlCtrl_SetPos(g,&sp);Port_StoryCommitSampledRoot(g);}}}st_scene_ground_actor(g);Port_StoryCommitSampledRoot(g);BtlCharApi_GetPos(st_obj(g),&sStElbowGohanPos);sStElbowGohanReady=1;}
    if(sStRun.chapter==6&&sStRun.set==ST_SET_EVENT0+6&&sStRun.index==2&&!sStElbowDone){st_ch8_elbow_begin();Port_StorySubtitle(-1,0,0);ctx->step=41;sStRun.frames=0;return;}
    if(sStRun.chapter==6&&sStRun.set==ST_SET_EVENT0+2&&sStRun.index==3&&!sStArmBeatDone){st_ch8_arm_begin();Port_StorySubtitle(-1,0,0);ctx->step=41;sStRun.frames=0;return;}
    if (sStRun.index >= sStRun.count && ST_Interlude(sStRun.chapter)) {
        sStRun.frames = 0;
        ctx->step = 41;
        return;
    }
    if (sStRun.index >= sStRun.count && !sStRun.leaves) {ctx->step=41;sStRun.frames=0;Ramp_Start(&ctx->timer,0x888888p-28f,0,1);return;}
    if (sStRun.index >= sStRun.count) {
        sStRun.actor=sStRun.rival;sStRun.departing=1;sStEarlyTakeoff=0;
        BtlCharApi_GetPos(st_obj(sStRun.rival),&sStRun.departure);
        sStDepartActors=0;
        if(sStRun.chapter==6&&sStRun.set==ST_SET_CANON){


            int g=sStRun.cast[6],v=sStRun.cast[9];Vec4 p,r;float h=st_height(g);BtlCharApi_GetPos(st_obj(v),&p);BtlCharApi_GetRot(st_obj(v),&r);
            BtlCtrl_SetPos(v,&p);st_scene_ground_actor(v);Port_StoryCommitSampledRoot(v);
            p.x+=Port_cosf(r.y)*h*0xa00000p-22f;p.z-=Port_sinf(r.y)*h*0xa00000p-22f;
            BtlCtrl_SetPos(g,&p);st_scene_ground_actor(g);Port_StoryCommitSampledRoot(g);
        }
        if(sStRun.set==ST_SET_CANON&&stCasts[sStRun.chapter].departMask){
            s32 i,first=-1;
            for(i=0;i<stCasts[sStRun.chapter].count&&i<16;i++){s32 a=sStRun.cast[i];if(a<0||a>=32||!(stCasts[sStRun.chapter].departMask>>i&1u))continue;
                if(first<0)first=a;sStDepartActors|=1u<<a;BtlCharApi_GetPos(st_obj(a),&sStDepartFrom[i]);BtlCtrl_PlayMotion(a,0x2E,0,0xccccccp-27f);st_presentation_queue(a,1u);}
            if(first>=0)sStRun.actor=first;
        }else{

        if(!(sStRun.chapter==1&&sStRun.set==ST_SET_CANON)){BtlCtrl_PlayMotion(sStRun.rival,0x2E,0,0xccccccp-27f);st_presentation_queue(sStRun.rival,1u);}
        }
        Port_StorySubtitle(sStRun.chapter, sStRun.set == ST_SET_CANON ? ST_SET_LEAVES : ST_SET_LEAVES_ALT, 0);
        Ramp_Start(&ctx->timer, 0x800000p-22f, 0x0p0f, 0x800000p-23f);
        sStRun.frames = 0;
        st_scene_camera();
        ctx->step = 41;
        return;
    }


    if(sStRun.chapter==1&&sStRun.set==ST_SET_INTRO&&sStRun.index==2&&!sStKameArrival){
      int a=sStRun.cast[2];Vec4 p=sStKameLanding;
      sStKameArrival=1;sStKameFrames=0;sStRun.actor=a;
      p.y-=st_height(a)*0xe00000p-22f;BtlCtrl_SetPos(a,&p);BtlCtrl_PlayMotion(a,0x32,1,0xccccccp-27f);
      Port_StorySubtitle(-1,0,0);st_presentation_queue(a,1u);
      sStRun.frames=0;ctx->step=41;st_scene_camera();return;
    }

    if(sStRun.chapter==6&&sStRun.set==ST_SET_EVENT0+5&&sStRun.index==4){
      extern void Port_StoryNappaOutfit(int);Port_StoryNappaOutfit(Port_StoryCastActor(8));
    }
    line = ST_SceneLine(sStRun.chapter, sStRun.set, sStRun.index);
    sStRun.actor = st_line_actor(line);
    st_scene_admit_speaker(sStRun.actor);sStRun.cameraActor=-1;
    if(sStChaoPair&&sStRun.chapter==6&&!sStEventPost&&sStRun.index==1)BtlCtrl_PlayMotion(sStRun.actor,406,0,0xf5c28fp-27f);
    st_scene_follow();
    sStDriftFrames=0;st_scene_camera();
    st_act_line();
    {int set=sStRun.set,index=sStRun.index;
     if(sStRun.chapter==6&&line&&line->text[0]&&strstr(line->text[0],"Yamcha... Tien...")&&st_hp(Port_StoryCastActor(1))>0){set=100;index=0;}
     Port_StorySubtitle(sStRun.chapter,set,index);}
    if(sStRun.chapter==6&&sStRun.set==ST_SET_INTRO&&sStRun.index==7)st_ch8_plant_begin();
    Ramp_Start(&ctx->timer, (f32)st_frames(line->text[0]) / 0xf00000p-19f, 0x0p0f, 0x800000p-23f);
    sStRun.frames = 0;
    ctx->step = 41;
}


static s32 st_scene_hold(BtlSeqTalkCtx *ctx) {
    if(st_shield_post_owned(-1))sStShieldPostAge++;
    if(sStRescueActive){if(st_rescue_tick()){sStRun.arriving=-1;ctx->step=40;}sStRun.frames++;return 1;}

    s32 timeUp;

    if (ctx->step != 41) {
        return 1;
    }
    if(sStPowerActive){st_power_tick();if(!sStPowerActive)ctx->step=40;return 1;}
    if(sStKienActive){if(st_kien_tick()){sStRun.index=sStRun.count;ctx->step=40;}sStRun.frames++;return 1;}
    if(sStAssaultActive){if(st_assault_tick()){sStRun.index=1;ctx->step=40;}sStRun.frames++;return 1;}
    if(sStElbowActive){st_ch8_elbow_pair();st_ch8_elbow_camera();if(sStElbowFrame==120)Port_StorySubtitle(6,ST_SET_EVENT0+6,2);if(sStElbowFrame==170){Port_StoryBodyImpact(sStRun.cast[3]);Port_StoryImpactSound(sStRun.cast[8],0x45);BtlFacade_ShakeCamera(0xe66666p-24f);Port_Dbg3("story elbow impact",sStRun.cast[8],sStRun.cast[3],170,0);{Vec4 e,c;float x,y,z;BtlCharApi_GetNodePos(st_obj(sStRun.cast[8]),20,&e);BtlCharApi_GetNodePos(st_obj(sStRun.cast[3]),46,&c);x=e.x-c.x;y=e.y-c.y;z=e.z-c.z;Port_Dbg3("story elbow contact gap xyz",(int)(x*100),(int)(y*100),(int)(z*100),(int)(Port_sqrtf(x*x+y*y+z*z)*100));}}if(sStElbowFrame==180)BtlFacade_ShakeCamera(0);sStElbowFrame++;sStRun.frames++;if(sStElbowFrame>=322){sStElbowActive=0;sStElbowDone=1;sStRun.index=3;ctx->step=40;}return 1;}
    if(sStPlantActive&&sStRun.chapter==6){st_ch8_plant_camera();sStPlantFrame++;sStRun.frames++;if(sStPlantFrame>=270){sStPlantActive=0;sStRun.index++;ctx->step=40;}return 1;}
    if(sStArmBeat&&sStRun.chapter==6){if(st_ch8_arm_tick()){sStArmBeat=0;sStArmBeatDone=1;ctx->step=40;}return 1;}
    if(sStSv>=0&&sStRun.chapter==6){Vec4 at=sStSvPos,eye;float h=st_height(sStSv),y=sStSvRot.y+0xa66666p-23f;BtlCharApi_GetNodePos(st_obj(sStSv),17,&at);eye=at;eye.x+=Port_sinf(y)*h*0x999999p-22f;eye.z+=Port_cosf(y)*h*0x999999p-22f;eye.y-=h*0xccccccp-27f;sStCamDrift=0;st_camera_finish(eye,at,h,sStSv,3);
      if(sStSvK==0)Fade_Start(1,0,0xf5c28fp-29f);if(sStSvK==3)Fade_Start(1,1,0xf5c28fp-29f);
      if(sStSvK%12==0)Port_Dbg3("story survey motion/k/fight",sStSvFrom+sStSvK/12,sStSvK,sStFightFrames,0);sStSvK++;return 1;}
    if(sStRun.chapter==1&&sStRun.set==ST_SET_CANON&&sStCh2Strike>0){
      int r=sStRun.carrier,g=sStRun.cast[0],q=sStCh2TimeQ8,f=q/256;float phase=q/0x800000p-15f;Vec4 at,eye;
      sStCh2DrawQ8=q;sStCh2Strike=f+1;sStCh2TimeQ8+=(f>=26&&f<44)?64:256;
      BtlCtrl_SetPos(r,&sStCh2Root);BtlCtrl_SetRot(r,&sStCh2Rot);BtlCtrl_SetPos(g,&sStCh2VictimRoot);BtlCtrl_SetRot(g,&sStCh2VictimRot);
      if(sStCh2Contact&&f>34){float t=(phase-34)/0x900000p-18f,h=st_height(r);if(t>1)t=1;t=t*t*(3-2*t);


        sStCh2VictimRoot=sStCh2ContactRoot;
        sStCh2VictimRoot.x+=Port_sinf(sStCh2Rot.y)*h*0xd99999p-24f*t;
        sStCh2VictimRoot.z+=Port_cosf(sStCh2Rot.y)*h*0xd99999p-24f*t;
        sStCh2VictimRoot.y+=(sStCh2VictimFloor-sStCh2ContactRoot.y)*t;
        BtlCtrl_SetPos(g,&sStCh2VictimRoot);}
      Port_StorySampleMotionQ8(r,f<=14?0x47:0x49,f<=14?q:f<34&&f>=22?8*256:f<22?q-14*256:q-26*256);
      Port_StorySampleMotionQ8(g,f<22?0:0xAE,f<22?0:q-22*256);
      if(f==22){Vec4 hand,body;extern void Port_StoryBloodImpact(int,float);

        BtlCharApi_GetNodePos(st_obj(r),0xA,&hand);BtlCharApi_GetNodePos(st_obj(g),0x10,&body);
        sStCh2VictimRoot.x+=hand.x-body.x;sStCh2VictimRoot.y+=hand.y-body.y;sStCh2VictimRoot.z+=hand.z-body.z;BtlCtrl_SetPos(g,&sStCh2VictimRoot);Port_StorySampleMotion(g,0xAE,0);
        sStCh2BodyContact=hand;sStCh2ContactRoot=sStCh2VictimRoot;Port_StoryBodyImpact(g);st_presentation_queue(g,8u);sStCh2Contact=1;
      }
      if(f>=22&&sStCh2Contact){
        Vec4 body;float t=(phase-34)/0x900000p-18f,h=st_height(r);if(t<0)t=0;if(t>1)t=1;t=t*t*(3-2*t);
        BtlCharApi_GetNodePos(st_obj(g),0x10,&body);


        sStCh2VictimRoot.x+=sStCh2BodyContact.x+Port_sinf(sStCh2Rot.y)*h*0xd99999p-24f*t-body.x;
        sStCh2VictimRoot.z+=sStCh2BodyContact.z+Port_cosf(sStCh2Rot.y)*h*0xd99999p-24f*t-body.z;
        BtlCtrl_SetPos(g,&sStCh2VictimRoot);Port_StorySampleMotionQ8(g,0xAE,q-22*256);

        {Vec4 head,torso;float dx=Port_sinf(sStCh2Rot.y),dz=Port_cosf(sStCh2Rot.y),gap,minGap;
         BtlCharApi_GetNodePos(st_obj(g),0x2E,&head);BtlCharApi_GetNodePos(st_obj(r),0x10,&torso);
         gap=(head.x-torso.x)*dx+(head.z-torso.z)*dz;
         minGap=st_height(r)*0xe147aep-26f+st_height(g)*0xeb851ep-26f;
         if(gap<minGap){sStCh2VictimRoot.x+=dx*(minGap-gap);sStCh2VictimRoot.z+=dz*(minGap-gap);
          BtlCtrl_SetPos(g,&sStCh2VictimRoot);Port_StorySampleMotionQ8(g,0xAE,q-22*256);}
        }
        const int nodes[]={0xB,0xF,0x2E,0x10,0x21,0x13};Vec4 p;float bottom=(-0xad78ebp43f);int j;
        for(j=0;j<6;j++){BtlCharApi_GetNodePos(st_obj(g),nodes[j],&p);if(p.y>bottom)bottom=p.y;}
        if(bottom>sStCh2VictimFloor-st_height(g)*0xa3d70ap-29f){
          sStCh2VictimRoot.y-=bottom-sStCh2VictimFloor+st_height(g)*0xa3d70ap-29f;
          BtlCtrl_SetPos(g,&sStCh2VictimRoot);Port_StorySampleMotionQ8(g,0xAE,q-22*256);
        }
      }
      if(f>=28&&!sStCh2Spit&&sStCh2Contact){Port_StoryMouthBlood(g,256);sStCh2Spit=1;}
      at=sStCh2Root;at.x=(at.x+sStCh2VictimRoot.x)*0x800000p-24f;at.z=(at.z+sStCh2VictimRoot.z)*0x800000p-24f;at.y-=st_height(r)*0x999999p-24f;eye=at;
      eye.x+=(Port_cosf(sStCh2Rot.y)*0xf33333p-23f-Port_sinf(sStCh2Rot.y)*0x999999p-24f)*st_height(r);eye.z+=(-Port_sinf(sStCh2Rot.y)*0xf33333p-23f-Port_cosf(sStCh2Rot.y)*0x999999p-24f)*st_height(r);eye.y-=st_height(r)*0x8cccccp-24f;
      if(f>=26&&f<44){Vec4 forward;float h=st_height(g);if(Port_StoryMouthPose(g,&at,&forward)){
        at.y-=h*0xb851ebp-28f;eye=at;eye.x+=forward.x*h*0xb851ebp-26f+Port_cosf(sStCh2Rot.y)*h*0xa3d70ap-25f;
        eye.z+=forward.z*h*0xb851ebp-26f-Port_sinf(sStCh2Rot.y)*h*0xa3d70ap-25f;eye.y-=h*0xf5c28fp-28f;}}
      sStCamDrift=0;st_camera_finish(eye,at,st_height(r),r,8);
      if(f>=90){sStCh2Strike=0;BtlCtrl_PlayMotion(g,0xD5,1,0x0p0f);st_scene_ground_actor(g);ctx->step=40;}
      return 1;
    }



    if(sStRun.chapter==1&&sStRun.set==ST_SET_INTRO&&sStKameArrival==1){
      int a=sStRun.cast[2],f=++sStKameFrames;float t=f/0x900000p-18f;Vec4 p=sStKameLanding;
      if(t>1)t=1;p.y-=st_height(a)*0xe00000p-22f*(1-t)*(1-t);BtlCtrl_SetPos(a,&p);
      if(f==36){BtlCtrl_PlayMotion(a,0x33,0,0xa3d70ap-27f);st_presentation_queue(a,2u);}
      st_scene_camera();
      if(f>=48){BtlCtrl_SetPos(a,&sStKameLanding);BtlCtrl_PlayMotion(a,413,1,0x999999p-26f);
        sStKameArrival=2;ctx->step=40;}
      return 1;
    }
    if(sStRun.active&&sStRun.chapter==6&&sStRun.set==ST_SET_CANON&&sStFormActor==Port_StoryCastActor(6)&&sStFormTarget==0){
      int g=sStFormActor,v[9];
      if(Port_StoryResourceIO(g,0,v)&&v[0]==0&&BtlCtrl_IsInterruptible(g)){
        sStFormActor=-1;sStRun.actors|=1u<<g;st_scene_ground_actor(g);st_pose(g);
        BtlCharApi_GetPos(st_obj(g),&sStEndingGokuAnchor);sStEndingGokuReady=1;
      }else if(++sStFormWait<300){
        if(sStFormWait%15==0&&BtlCtrl_IsInterruptible(g))BtlCtrl_Transform(g,0);
        return 1;
      }else{sStFormActor=-1;sStRun.actors|=1u<<g;st_scene_ground_actor(g);st_pose(g);Port_Dbg3("story ending base-form timeout",6,g,0,0);}
    }

    if(sStRun.chapter==6&&sStRun.set==ST_SET_CANON&&sStRun.index<=1&&sStEndingAnchorReady){



      BtlCtrl_SetPos(Port_StoryCastActor(9),&sStEndingDrawAnchor[0]);
      BtlCtrl_SetPos(Port_StoryCastActor(8),&sStEndingDrawAnchor[1]);
    }
    sStRun.frames++;sStRun.elapsed++;sStDriftFrames++;st_act_frame();
    {extern char*getenv(const char*);if(sStRun.chapter==6&&sStRun.set==ST_SET_EVENT0&&getenv("BT3_STORY_CLIP_PROBE")){st_scene_follow();st_scene_camera();return 1;}}
    if(st_ch9_pod_scene()){
        st_ch9_crawl_pose();
        if(sStRun.frames==ST_CH9_CRAWL_FRAMES)Port_Dbg3("story CH9 pod boarding",11,sStRun.rival,sStRun.frames,0);
        if(sStRun.frames==ST_CH9_HATCH_CLOSED)Port_Dbg3("story CH9 pod hatch closed",11,sStRun.rival,sStRun.frames,0);
        if(sStRun.frames==ST_CH9_POD_LAUNCH)Port_Dbg3("story CH9 pod launch",11,sStRun.rival,sStRun.frames,0);
    }else if(sStRun.departing&&sStDepartActors){
        s32 i;f32 t=(sStRun.frames-8)/0xf00000p-19f;if(t<0)t=0;if(t>1)t=1;
        for(i=0;i<stCasts[sStRun.chapter].count&&i<16;i++){s32 a=sStRun.cast[i];Vec4 p;f32 h;if(a<0||a>=32||!(sStDepartActors>>a&1u))continue;
            p=sStDepartFrom[i];h=st_height(a);if(sStRun.frames==9)BtlCtrl_PlayMotion(a,0x2F,1,0xccccccp-27f);
            p.y-=h*(0x800000p-22f*t+0x900000p-19f*t*t);p.x+=h*0x800000p-21f*t*(i&1?0x800000p-23f:(-0x800000p-23f))*0x0p0f;BtlCtrl_SetPos(a,&p);}
    }else if(sStRun.departing){
        Vec4 p=sStRun.departure;f32 h=st_height(sStRun.rival);
        f32 t;
        if(sStRun.chapter<=1){extern s32 BtlCtrl_IsMotionPlaying(s32);
            if(!sStEarlyTakeoff&&sStRun.frames>=4&&(!BtlCtrl_IsMotionPlaying(sStRun.rival)||sStRun.frames>=45)){
                sStEarlyTakeoff=sStRun.frames;if(!(sStRun.chapter==1&&sStRun.set==ST_SET_CANON))BtlCtrl_PlayMotion(sStRun.rival,0x2F,1,0xccccccp-27f);st_presentation_queue(sStRun.rival,1u);
            }
            t=sStEarlyTakeoff?(sStRun.frames-sStEarlyTakeoff)/0xf00000p-19f:0x0p0f;
        }else{t=(sStRun.frames-8)/0xf00000p-19f;if(sStRun.frames==9)BtlCtrl_PlayMotion(sStRun.rival,0x2F,1,0xccccccp-27f);}
        if(t<0)t=0;if(t>1)t=1;
        p.y-=h*(0x800000p-22f*t+0x900000p-19f*t*t);BtlCtrl_SetPos(sStRun.rival,&p);
    }
    if(sStRun.chapter==6&&sStEventPost&&sStRun.set==ST_SET_EVENT0+8&&sStRun.arriving>=0&&sStRun.index==2){
      Vec4 p=sStRun.arrival;int f=sStRun.frames;float t=f/0xa00000p-18f;if(t>1)t=1;
      p.y-=st_height(sStRun.arriving)*6*(1-t)*(1-t);BtlCtrl_SetPos(sStRun.arriving,&p);
      if(f==40)BtlCtrl_PlayMotion(sStRun.arriving,0x181,1,0x999999p-26f);
    }
    if(sStRun.bridge && sStRun.arriving>=0){
        Vec4 p=sStRun.arrival;f32 h=st_height(sStRun.arriving);
        s32 f=sStRun.index==0?sStRun.frames:60;f32 t=f/0xa00000p-18f;if(t>1)t=1;
        p.y-=h*0xc00000p-21f*(sStRun.chapter==1?0x800000p-23f-t*t:(0x800000p-23f-t)*(0x800000p-23f-t));BtlCtrl_SetPos(sStRun.arriving,&p);
        if(sStRun.index==0&&f==40)BtlCtrl_PlayMotion(sStRun.arriving,sStRun.chapter==1?0x33:0x181,sStRun.chapter!=1,0xccccccp-28f);
        if(sStRun.chapter==1&&sStRun.index==0&&f==60)BtlCtrl_PlayMotion(sStRun.arriving,0x181,1,0x999999p-26f);
    }
    if(sStRun.chapter==6&&sStRun.set==ST_SET_CANON&&sStRun.index==1)st_ch8_end_tick();
    st_scene_follow();
    if(sStRun.chapter==6&&sStRun.set==ST_SET_CANON&&sStRun.index<=1){
      BtlCharApi_GetPos(st_obj(Port_StoryCastActor(9)),&sStEndingDrawAnchor[0]);
      BtlCharApi_GetPos(st_obj(Port_StoryCastActor(8)),&sStEndingDrawAnchor[1]);sStEndingAnchorReady=1;
    }
    if(sStRun.chapter==3&&sStRun.set==ST_SET_INTRO&&!sStIntroFormFrames&&!sStIntroPound&&!(sStEventsDone&1u)){
      int a=Port_StoryCastActor(1);if(a>=0){if(sStRun.frames<=1||!(sStSurprisedActors>>a&1u))BtlCtrl_PlayMotion(a,241,1,0xf5c28fp-27f);sStSurprisedActors|=1u<<a;}
    }
    st_scene_camera();

    if(sStRun.departing&&sStRun.chapter<=1&&(!sStEarlyTakeoff||sStRun.frames-sStEarlyTakeoff<30))return 1;
    timeUp = Ramp_Step(&ctx->timer);
    if(sStRun.chapter==6&&sStRun.set==ST_SET_CANON&&sStRun.index==1&&timeUp){int v=Port_StoryCastActor(9);

      if((sStRun.frames<100||!sStEndingExecutionHit||sStEndingFall<24||!BtlCtrl_IsInterruptible(v))&&sStRun.frames<360)return 1;
      if(!sStEndingExecutionHit)Port_Dbg3("story execution missed",6,v,Port_StoryCastActor(8),sStRun.frames);
      st_scene_ground_actor(Port_StoryCastActor(8));
      sStRun.actors|=1u<<v;BtlCtrl_StopMotion(v);st_scene_ground_actor(v);st_face(v,Port_StoryCastActor(6));st_pose(v);
    }
    if (!timeUp) {
        return 1;
    }
    if(sStRun.chapter==11&&sStRun.set==ST_SET_CANON&&!sStRun.departing&&
       sStRun.index+1==sStRun.count&&st_ch9_pod_begin()){
        sStRun.index=sStRun.count;sStRun.frames=0;
        Port_StorySubtitle(-1,0,0);
        Ramp_Start(&ctx->timer,ST_CH9_POD_END/0xf00000p-19f,0,1);
        st_ch9_crawl_pose();st_scene_camera();
        return 1;
    }
    if (sStRun.index >= sStRun.count) {
        if(sStRun.chapter==3&&sStRun.set==ST_SET_INTRO&&!(sStEventsDone&1u)){
          int a=Port_StoryCastActor(1),v[9];
          sStRun.actor=a;st_scene_camera();
          if(sStIntroScared>=22&&sStIntroScared<56)st_moon_reveal(a);else if(sStIntroScared<70)st_front_cam(a,0x8cccccp-23f,0x9eb851p-24f,0xb33333p-24f,0xb33333p-25f);else if(sStIntroPound)st_front_cam(a,0xacccccp-23f,0xb33333p-25f,0x9eb851p-24f,0x999999p-25f);
          if(sStIntroScared<70){if(!sStIntroScared++){int m=241; st_stage_actor(a);sStSurprisedActors|=1u<<a;BtlCtrl_PlayMotion(a,m,1,0xf5c28fp-27f);}return 1;}
                    if(sStIntroPound){if(++sStIntroPound>8&&(!BtlCtrl_IsMotionPlaying(a)||sStIntroPound>240)){if(sStIntroPound<1000){sStIntroPound=1000;BtlCtrl_PlayMotion(a,389,0,0xf5c28fp-27f);return 1;}sStIntroPound=0;sStEventsDone|=1u;Port_StoryEventDone(0);}else return 1;}
          else if(!sStIntroFormFrames){sStIntroFormFrames=1;st_stage_actor(a);BtlCtrl_StopMotion(a);sStSurprisedActors&=~(1u<<a);
            sStRun.actors&=~(1u<<a);Port_StoryGrantForm(a,180);BtlCtrl_Transform(a,180);
            Port_StorySubtitle(3,ST_SET_EVENT0,0);}
          if(!(sStEventsDone&1u)&&!sStIntroPound){
          if(Port_StoryResourceIO(a,0,v)&&v[0]==180&&BtlCtrl_IsInterruptible(a)){int clip=386;
            sStIntroFormFrames=0;sStIntroPound=1;sStRun.actors|=1u<<a;st_stage_actor(a);BtlCtrl_PlayMotion(a,clip,0,0xf5c28fp-27f);return 1;}
          else if(++sStIntroFormFrames<300){if(sStIntroFormFrames%15==0&&BtlCtrl_IsInterruptible(a))BtlCtrl_Transform(a,180);return 1;}
          else {Port_Dbg3("story intro form failed",3,a,180,0);BattleResult_Set(2,1);sStIntroFormFrames=0;}}
        }
        if (st_bridge_begin(ctx)) {
            return 1;
        }
        Port_StorySubtitle(-1, 0, 0);
        return 0;
    }
    sStRun.index++;
    if (sStRun.index >= sStRun.count && !sStRun.leaves) {
        if(sStRun.chapter==3&&sStRun.set==ST_SET_INTRO&&!(sStEventsDone&1u)){
          ctx->step=41;Ramp_Start(&ctx->timer,0x888888p-28f,0,1);return 1;
        }
        Port_StorySubtitle(-1, 0, 0);
        return 0;
    }
    if (sStRun.index < sStRun.count) {
        ScrXfade_RequestCapture();
        ScrXfade_Start(1, (sStRun.chapter==17||sStRun.chapter==18)?0xb851ebp-26f:0x800000p-23f);
    }
    ctx->step = 40;
    return 1;
}


extern unsigned Port_StoryPresentationClock(void);
extern int Port_StoryPresentationInput(void);
extern void Bgm_Play(int);
static int sStPreludePhase,sStPreludeChapter=-1,sStPreludeElapsed,sStPreludeJustFinished,sStPreludeDuration;
static unsigned sStPreludePrevious;


static int sStNarrationPlaying, sStNarrationPending, sStSpeechLead, sStSpeechMs;
static void st_narration_stop(void) {
    if (sStNarrationPlaying || sStNarrationPending) Voice_Stop(0);
    sStNarrationPlaying = sStNarrationPending = sStSpeechMs = 0;
}
static int st_narration_start(int chapter, int title, int fallbackMs) {
    static const struct {char id[80]; int recapMs, recapLead, titleMs, titleLead;} chapters[] = {
        {"saiyan_01_raditz_wasteland",31340,1310,1480,790},
        {"saiyan_02_kame_house",30400,1250,2280,810},
        {"saiyan_03_unlikely_alliance",34900,1350,1880,790},
        {"saiyan_04_gohans_power",34540,1280,1380,850},
        {"saiyan_05_one_year",32980,1330,2280,790},
        {"saiyan_06_lookout",37280,1030,1880,860},
        {"saiyan_06d_pendulum_saiyans",31580,1350,2180,770},
        {"saiyan_07_saiyans_arrive",31700,1310,2400,800},
        {"saiyan_12_kaioken",32060,1320,2320,790},
    };
    unsigned i;
    char file[128];
    st_narration_stop();
    for (i = 0; i < sizeof(chapters)/sizeof(chapters[0]); ++i) {
        int duration;
        if (strcmp(stChapters[chapter].id, chapters[i].id)) continue;
        sprintf(file,"NARRATOR/%s-%s-voice.adx",chapters[i].id,title ? "title" : "recap");
        Adx_PlayFilePaused(4,file,0x80,0);
        sStNarrationPending = 1;
        sStSpeechLead = title ? chapters[i].titleLead : chapters[i].recapLead;
        sStSpeechMs = title ? chapters[i].titleMs : chapters[i].recapMs;
        duration = sStSpeechLead + sStSpeechMs + (title ? 850 : 1150);
        return title && fallbackMs > duration ? fallbackMs : duration;
    }
    return fallbackMs;
}
static int st_narration_progress(int elapsed, int duration) {
    /* Bring the first line into the clipping rectangle, read, then let the last line clear. */
    if (sStPreludePhase == 1 && sStSpeechMs > 0) {
        int tail = elapsed - sStSpeechLead - sStSpeechMs;
        if (elapsed < sStSpeechLead) return (int)((long long)elapsed*8500/sStSpeechLead);
        if (tail < 0) return 8500+(int)((long long)(elapsed-sStSpeechLead)*47500/sStSpeechMs);
        return 56000+(int)((long long)tail*9535/(duration-sStSpeechLead-sStSpeechMs));
    }
    return (int)((long long)elapsed*65535/duration);
}

static void st_prefight_stop(int restore){
 st_narration_stop();
 if(sStPreludePhase&&restore)Bgm_Play(((Battle_GetBgm()) >= 0x1A && (Battle_GetBgm()) < 0x1A + 256 ? 0xD48 + 73000 + ((Battle_GetBgm()) - 0x1A) : 0x10B16 + (Battle_GetBgm())));
 sStPreludePhase=0;sStPreludeChapter=-1;sStPreludeElapsed=0;
 Port_StoryPresentation(-1,0,0);
}
static int st_prefight_begin(BtlSeqTalkCtx*ctx,int chapter){
 if(ST_Interlude(chapter)||!Port_Setting("story_presentation",1)||Port_NetActive()||BattleReplay_IsActive())return 0;
 sStPreludePhase=1;sStPreludeChapter=chapter;sStPreludeElapsed=0;sStPreludeJustFinished=0;sStPreludePrevious=Port_StoryPresentationClock();sStPreludeDuration=STP_RecapMs(chapter);
 Port_StorySubtitle(-1,0,0);Port_StoryPresentation(chapter,1,0);ctx->step=42;ctx->side[0]=0;ctx->side[1]=1;
 Bgm_Play(PortSongs_StoryBgm(stChapters[chapter].id,stChapters[chapter].saga,0));
 sStPreludeDuration=st_narration_start(chapter,0,sStPreludeDuration);return 1;
}
static void st_prefight_tick(BtlSeqTalkCtx*ctx){
 unsigned now=Port_StoryPresentationClock(),delta=now-sStPreludePrevious;int pressed=Port_StoryPresentationInput(),duration,ch=sStPreludeChapter;
 sStPreludePrevious=now;if(delta>200)delta=200;
 if(ch<0||ch>=22||!Port_StoryActive()){st_prefight_stop(0);return;}
 sStPreludeElapsed+=(int)delta;duration=sStPreludeDuration;
 if(sStPreludeElapsed>=duration||(sStPreludeElapsed>=350&&(pressed&0x1200))){
  if(sStPreludePhase==1&&!(pressed&0x1000)){
   sStPreludePhase=2;sStPreludeElapsed=0;sStPreludeDuration=PortSongs_StoryDurationMs(stChapters[ch].id,stChapters[ch].saga,1);if(sStPreludeDuration<=0||sStPreludeDuration>30000)sStPreludeDuration=STP_TitleMs(stChapters[ch].saga);
   Bgm_Play(PortSongs_StoryBgm(stChapters[ch].id,stChapters[ch].saga,1));
   sStPreludeDuration=st_narration_start(ch,1,sStPreludeDuration);
  }else{
   st_prefight_stop(1);st_scene_begin(ctx,ch,ST_SET_INTRO,0,stChapters[ch].introCount,-1,0);
   st_scene_beat(ctx);
   sStPreludeJustFinished=1;return;
  }
 }
 duration=sStPreludeDuration;
 Port_StoryPresentation(ch,sStPreludePhase,st_narration_progress(sStPreludeElapsed,duration));
 if(sStNarrationPending && sStPreludeElapsed>=sStSpeechLead){
    Voice_Resume(0);
    sStNarrationPending=0;
    sStNarrationPlaying=1;
 }
}


static s32 st_opening_ready(void){
 int ch=st_chapter(),a,v[9];if(ch!=3)return 1;a=Port_StoryCastActor(1);
 if(a<0)return 0;
 if(Port_StoryResourceIO(a,0,v)&&v[0]==180&&BtlCtrl_IsInterruptible(a)){
  sStEventsDone|=1u;Port_StoryEventDone(0);return 1;
 }
 Battle_GetWork()->flags|=0x200;
 if(BtlCtrl_IsInterruptible(a)){Port_StoryGrantForm(a,180);BtlCtrl_StopMotion(a);BtlCtrl_Transform(a,180);}
 return 0;
}



static s32 st_direct_ending(void){
 int ch=st_chapter();return ch==4||(ch==3&&sStMoonTarget>=0&&sStMoonTarget<32&&(sStDownActors>>sStMoonTarget&1u));
}


static s32 st_intro_enter(BtlSeqTalkCtx *ctx) {
    s32 chapter = st_chapter();

    if (chapter < 0 || stChapters[chapter].introCount <= 0) {
        return 0;
    }

    sStEventsDone=Port_StoryEvents();sStSurprisedActors=0;
    sStMoonTailAt=0;sStMoonShooter=sStMoonTarget=-1;sStMoonRev=sStMoonRevAt=0;sStMoonCameraValid=0;sStMoonShotPlaced=0;
    sStCh3Landed=sStCh3EndingReady=sStGripWristReady=0;
    sStTailActive=sStTailToGohan=sStTailIntro=0;sStRaditzArmorBroken=0;sStArmBeat=sStArmBeatDone=sStArmFrame=sStArmCut=sStArmWait=0;sStHoldPair=sStHoldIntroFrames=sStGohanNative=sStGohanRecoil=sStBeamMovie=sStBeamMovieFrames=0;
    sStPowerActive=sStPowerDone=sStPowerFrame=sStShieldHitAge=0;sStRescueActive=sStRescueDone=sStRescueFrame=0;sStShieldPostReady=sStShieldPostAge=0;sStKienActive=sStKienDone=sStKienFrame=0;sStAssaultActive=sStAssaultDone=0;sStElbowGohanReady=0;sStElbowActive=sStElbowDone=0;sStWardrobePending=0;sStRun.active=0;sStYamchaCorpse=sStYamchaCaptured=0;sStDownActors=sStGoneActors=sStEventShow=sStDepartActors=0;sStStillPendingActors=sStStillActors=0;{extern void Port_StoryClearStillBodyPoses(void);Port_StoryClearStillBodyPoses();}sStTailCut=0;sStMoonFallValid=0;sStTiredActor=-1;sStTiredFrames=0;
    sStAtkFrames=sStBeamFrames=sStMoonFrames=sStEventPost=sStIntroFormFrames=sStIntroScared=sStIntroPound=0;
    sStEventRun=sStEventOffer=sStAtkEvent=sStAtkBy=sStAtkAt=sStAtkBack=-1;
    sStSwitchActor=-1;sStFormActor=-1;sStSbStage=0;sStSbDodge=-1;
    memset(sStPresentation,0,sizeof(sStPresentation));memset(sStAuraActive,0,sizeof(sStAuraActive));memset(sStBeamChargeActive,0,sizeof(sStBeamChargeActive));
    Port_StoryPrompt(0);
    if(st_prefight_begin(ctx,chapter))return 1;
    st_scene_begin(ctx, chapter, ST_SET_INTRO, 0, stChapters[chapter].introCount, -1, 0);
    return 1;
}



static s32 st_ending_enter(BtlSeqTalkCtx *ctx) {
    BattleResult *res = Battle_GetResult();
    s32 chapter = st_chapter();
    s32 winner, outcome;
    const StScene *sc;

    sStSwitchActor = -1;
    sStBeamFrames = sStBeamLanded = sStBeamBlood = 0;
    if (chapter < 0) {
        return 0;
    }
    winner = res->winner == 1 ? 0 : res->winner == 2 ? 1 : -1;
    outcome = ST_OutcomeFor(chapter, winner, res->reason, Port_StoryEvents());
    sc = &stScenes[chapter];
    if (outcome == ST_CANON) {
        st_scene_begin(ctx, chapter, ST_SET_CANON, sc->canonFirst, stChapters[chapter].canonCount - sc->canonFirst,
                       winner, !stCasts[chapter].noLeaves);
    } else if (outcome == ST_ALT && sStAltEnd >= 0 && sStAltEnd < stEvents[chapter].count && stEvents[chapter].event[sStAltEnd].altCount > 0) {
        st_scene_begin(ctx, chapter, (ST_SET_EVENT0 + 16) + sStAltEnd, 0, stEvents[chapter].event[sStAltEnd].altCount, winner, 0);
    } else if (outcome == ST_ALT) {
        st_scene_begin(ctx, chapter, ST_SET_ALT, 0, stChapters[chapter].altCount, winner, !stCasts[chapter].noLeaves && !stCasts[chapter].departMask);
    } else {
        return 0;
    }
    ctx->side[0] = winner;
    return 1;
}


static void st_fight_enter(void) {
    s32 chapter = st_chapter();
    s32 i;

    sStRestoreFrames=0;if(Port_StoryResumeEvent()==0)sStCheckpoint.chapter=-1;
    sStInterludeEnded = 0;
    sStCuesDone = 0;
    sStFightFrames = sStCueFrames = 0;sStFormActor=-1;sStCh7ReleaseFrames=0;
    Port_StoryPrompt(0);
    sStEventOffer = sStEventRun = -1;
    sStEventPressed = sStBeamFrames = sStBeamLanded = sStBeamBlood = 0;sStCh3Landed=sStCh3EndingReady=sStGripWristReady=0;
    sStTailActive=sStTailToGohan=sStTailIntro=0;sStRaditzArmorBroken=0;sStArmBeat=sStArmBeatDone=sStArmFrame=sStArmCut=sStArmWait=0;sStHoldPair=sStHoldIntroFrames=sStGohanNative=sStGohanRecoil=sStBeamMovie=sStBeamMovieFrames=0;
    sStSwitchActor = -1;
    sStEventsDone = Port_StoryEvents();
    sStYamchaCorpse=sStYamchaCaptured=0;sStDownActors = sStGoneActors = sStEventShow = 0;sStStillPendingActors=sStStillActors=0;{extern void Port_StoryClearStillBodyPoses(void);Port_StoryClearStillBodyPoses();}sStTailCut = 0;sStMoonFallValid=0;sStTiredActor = -1;sStTiredFrames = 0;
    sStMoonFrames = sStMoonTailAt = 0;
    sStMoonShooter = sStMoonTarget = -1;
    sStLastEventEnd = 0;
    sStAltEnd = -1;
    sStEventAlt = 0;
    sStAtkFrames = 0;sStEventPost=sStIntroFormFrames=sStIntroScared=sStIntroPound=0;
    sStAtkEvent = sStAtkBy = sStAtkBack = sStAtkAt = -1;
    sStSbStage = 0; sStSbThrower = sStSbGohan = sStSbDodge = -1; sStSbFlip = sStSbSeen = 0;
    memset(sStPresentation,0,sizeof(sStPresentation));memset(sStAuraActive,0,sizeof(sStAuraActive));memset(sStBeamChargeActive,0,sizeof(sStBeamChargeActive));
    if (chapter < 0) {
        return;
    }
    for (i = 0; i < stCasts[chapter].count; i++) {
        s32 actor = Port_StoryCastActor(i), obj = actor >= 0 ? st_obj(actor) : -1;
        if (obj >= 0) {
            Port_StoryLogStats(chapter, actor, obj, (int)BtlCharApi_GetHp(obj), (int)BtlCharApi_GetHpMax(obj));
        }
    }
    Port_StoryLogBallSearch(chapter, (int)BtlStage_CountItemHolders());
    if (ST_Phased(chapter) && Port_StoryResumeEvent() > 0) {
        s32 k, n = Port_StoryResumeEvent(), rival;
        for (k = 0; k < n && k < stEvents[chapter].count; k++) {
            StEvent e = stEvents[chapter].event[k];
            e.damage = 0; e.canon = 0; e.refill = 0; e.attackCast = 0;
            sStEventsDone |= 1u << k;
            Port_StoryEventDone(k);
            if (sStCheckpoint.chapter!=chapter&&e.transformTo > 0 && e.transformCast >= 0 && e.transformCast < stCasts[chapter].count) {
                s32 who = Port_StoryCastActor(e.transformCast);
                if (who >= 0) { Port_StoryGrantForm(who, e.transformTo); BtlCtrl_Transform(who, e.transformTo); }
            }
            rival = st_rival_now(chapter);
            st_event_effects(chapter, &e, rival);
        }
        sStLastEventEnd = 0;
        if(sStCheckpoint.chapter==chapter&&sStCheckpoint.event==n){
         int v[9];for(k=0;k<16;k++){StActorSave*p=&sStCheckpoint.actor[k];int a=Port_StoryCastActor(k);if(p->valid&&a>=0&&Port_StoryResourceIO(a,0,v)&&v[0]!=p->v[0]){Port_StoryGrantForm(a,p->v[0]);BtlCtrl_Transform(a,p->v[0]);}}
         sStRestoreFrames=1;
        }
        Port_StorySubtitle(-1, 0, 0);
    }
}

static s32 st_percent(s32 side) {
    s32 obj = BattleSide_GetObjId(side);
    s32 max = BtlCharApi_GetHpMax(obj);

    return max > 0 ? (s32)((long long)BtlCharApi_GetHp(obj) * 100 / max) : 100;
}
# 2131 "port/include/mod_story_scene.inc"
extern s32 BtlCtrl_IsInterruptible(s32 player);
extern s32 Port_StoryUseTechnique(s32 player, s32 kind);
extern void BtlCtrl_SetAuraOn(s32 player);
extern void BtlCtrl_LowerHp(s32 player, s32 member, f32 percent);
extern s32 BtlCtrl_GetActiveMember(s32 player);
extern void Hud_SlideOut(f32 seconds);
extern void Hud_SlideIn(f32 seconds);
static void st_scene_end(void);
extern void BtlCharSnd_PlayCommon(void *chr, s32 id);
extern s32 gPortTarget[];






extern void Port_StoryBeamVictim(int who, int winner, int damage);
# 2159 "port/include/mod_story_scene.inc"
static s32 st_cast_find(s32 chapter, s32 team, s32 scene, s32 skip) {
    const StCast *c = &stCasts[chapter];
    s32 i;
    for (i = 0; i < c->count; i++) {
        if (c->actor[i].team != team || !(c->actor[i].flags & 1) != !scene) {
            continue;
        }
        if (skip-- == 0) {
            return Port_StoryCastActor(i);
        }
    }
    return -1;
}


int Port_StoryClothesProtected(int actor){int ch=st_chapter(),i;if(ch<0||actor<0)return 0;for(i=0;i<stCasts[ch].count;i++)if(Port_StoryCastActor(i)==actor)return ST_ScriptedWardrobe(ch,i);return 0;}
static void st_wardrobe_queue(int actor){if(actor>=0&&actor<16)sStWardrobePending|=1u<<actor;}
static void st_wardrobe_tick(void){int a;extern int Port_StoryScriptDamage(int);for(a=0;a<16;a++)if((sStWardrobePending>>a&1u)&&Port_StoryScriptDamage(a))sStWardrobePending&=~(1u<<a);}

static int st_wardrobe_ready(int actor){extern int Port_StoryWardrobeBusy(int);return !(sStWardrobePending>>actor&1u)&&!Port_StoryWardrobeBusy(actor);}
static void st_transform_ready(int actor,int target){if(st_wardrobe_ready(actor))BtlCtrl_Transform(actor,target);}
static void st_raditz_headbutt_outfit(int rival){
 extern void Port_StoryRaditzOutfit(int);
 if(st_chapter()!=2||sStRaditzArmorBroken)return;
 sStRaditzArmorBroken=1;Port_Dbg3("story Raditz armour after headbutt",2,rival,st_hp(rival),0);Port_StoryRaditzOutfit(rival);
}

static s32 st_hp(s32 actor) {
    return actor >= 0 ? (s32)BtlCharApi_GetHp(st_obj(actor)) : 0;
}


static void st_face(s32 actor, s32 target) {
    if(actor<0||actor>=16||target<0||target>=16)return;
    Vec4 a = {0, 0, 0, 1}, b = {0, 0, 0, 1}, rot = {0, 0, 0, 1};
    BtlCharApi_GetPos(st_obj(actor), &a);
    BtlCharApi_GetPos(st_obj(target), &b);
    BtlCharApi_GetRot(st_obj(actor), &rot);
    rot.y = Port_atan2f(b.x - a.x, b.z - a.z);
    BtlCtrl_SetRot(actor, &rot);
}


static void st_set_hp(s32 actor, s32 hp) {
    s32 max = actor >= 0 ? (s32)BtlCharApi_GetHpMax(st_obj(actor)) : 0;
    if (max <= 0) {
        return;
    }
    BtlCtrl_LowerHp(actor, BtlCtrl_GetActiveMember(actor), hp <= 0 ? 0x0p0f : ((f32)hp + 0x800000p-24f) * 0xc80000p-17f / (f32)max);
}





static void st_yamcha_crater(int actor){
 Vec4 root,probe;StgGroundHit hit;TdEvent scar;float h;u32 held;int zone;
 if(sStYamchaCraterReady||actor<0||st_chapter()!=6)return;
 h=st_height(actor);BtlCharApi_GetNodePos(st_obj(actor),3,&root);sStYamchaCraterCenter=root;probe=root;probe.y-=h*0xc00000p-20f+0xc80000p-17f;hit.y=0xffc99ep104f;
 held=st_scene_geometry_open();zone=BtlStage_ProbeGround(-1,&probe,&hit);st_scene_geometry_close(held);
 memset(&scar,0,sizeof(scar));scar.owner=actor;scar.fx=1;scar.ax=scar.bx=root.x;scar.az=scar.bz=root.z;
 scar.ay=zone>=0&&hit.y>(-0xee6b28p6f)&&hit.y<0xee6b28p6f?hit.y:root.y;scar.r=h*0xe66666p-23f;scar.depth=h*0x999999p-25f;
 Port_TerrainImpact(&scar);sStYamchaFloor=scar.ay+scar.depth;hit.y=0xffc99ep104f;if(BtlStage_ProbeGround(-1,&probe,&hit)>=0&&hit.y>(-0xee6b28p6f)&&hit.y<0xee6b28p6f)sStYamchaFloor=hit.y;sStMournLensReady=0;sStYamchaCraterReady=1;Port_Dbg3("story Yamcha crater at native final-shot entry",actor,sStAtkFrames,(int)root.x,(int)root.z);
}
static int st_yamcha_mourns(int actor){return st_chapter()==6&&sStRun.active&&sStRun.set==ST_SET_EVENT0+1&&sStEventPost&&sStYamchaCorpse&&actor==sStRun.cast[2];}
static void st_yamcha_mourning_pose(int actor){
 int y=sStRun.cast[1];Vec4 body,p,r;float h=st_height(actor);BtlCharApi_GetNodePos(st_obj(y),3,&body);BtlCharApi_GetRot(st_obj(y),&r);p=body;p.x+=Port_cosf(r.y)*h*0xc00000p-24f;p.z-=Port_sinf(r.y)*h*0xc00000p-24f;BtlCtrl_SetPos(actor,&p);st_scene_ground_actor(actor);r.x=r.z=0;r.y=Port_atan2f(body.x-p.x,body.z-p.z);BtlCtrl_SetRot(actor,&r);Port_StorySampleMotion(actor,388,32);st_ch5_ground_pose(actor,sStYamchaFloor);
}
static int st_ch8_clip(int actor,int bank,int motion,int frameQ8){
 extern int Port_StorySampleChapterClip(int,int,int,int);
 if(st_chapter()!=6||actor<0)return 0;
 Port_StorySampleMotion(actor,0,0);
 return Port_StorySampleChapterClip(st_obj(actor),bank,motion,frameQ8);
}
static void st_ch8_elbow_begin(void){int n=sStRun.cast[8],p=sStRun.cast[3],k=sStRun.cast[2],g=sStRun.cast[4],i,a;Vec4 at,r;float h=st_height(n);
 for(i=0;i<3;i++){a=i==0?n:i==1?p:k;Port_StoryEnterActor(a);st_scene_take(a,1);}if(BtlStage_GetStartPlace(1,&at,&r,0)<0){BtlCharApi_GetPos(st_obj(n),&at);BtlCharApi_GetRot(st_obj(n),&r);}BtlCtrl_SetPos(n,&at);BtlCtrl_SetRot(n,&r);Port_StoryCommitSampledRoot(n);st_scene_ground_actor(n);Port_StoryCommitSampledRoot(n);BtlCharApi_GetPos(st_obj(n),&sStElbowPos[0]);BtlCharApi_GetRot(st_obj(n),&sStElbowRot[0]);
 st_place_near(p,n,(-0xae147ap-24f),(-0x8f5c28p-25f),0);Port_StoryCommitSampledRoot(p);st_scene_ground_actor(p);Port_StoryCommitSampledRoot(p);st_face(p,n);Port_StoryCommitSampledRoot(p);BtlCharApi_GetPos(st_obj(p),&sStElbowPos[1]);BtlCharApi_GetRot(st_obj(p),&sStElbowRot[1]);
 st_place_near(k,n,0x999999p-22f,0xccccccp-26f,0);Port_StoryCommitSampledRoot(k);st_scene_ground_actor(k);Port_StoryCommitSampledRoot(k);st_face(k,n);Port_StoryCommitSampledRoot(k);BtlCharApi_GetPos(st_obj(k),&sStElbowPos[2]);BtlCharApi_GetRot(st_obj(k),&sStElbowRot[2]);
 if(g>=0){Vec4 cero={0,0,0,0};extern void Port_StoryOffsetVisual(int,const Vec4*);Port_StoryEnterActor(g);st_scene_take(g,1);


  st_place_near(g,k,(-0xa00000p-23f),0x8cccccp-23f,0);Port_StoryCommitSampledRoot(g);st_scene_ground_actor(g);Port_StoryCommitSampledRoot(g);
  Port_StoryOffsetVisual(st_obj(g),&cero);BtlCharApi_GetPos(st_obj(g),&sStElbowGohanPos);sStElbowGohanReady=1;}
 sStElbowFar=sStElbowPos[1];sStElbowFar.x-=Port_sinf(sStElbowRot[0].y)*h*2;sStElbowFar.z-=Port_cosf(sStElbowRot[0].y)*h*2;
 sStElbowActive=1;sStElbowFrame=sStElbowGrip=0;sStElbowCueFrame=sStElbowBloodFrame=-1;
 {extern void Port_StoryElbowPose(int,float,float,int),Port_StoryElbowTarget(const Vec4*),Port_StoryTailGrip(int,int,int);Vec4 head,e,hand,tail,best=sStElbowPos[1];float score=0xad78ebp43f;int u,v;

  sStElbowFrame=100;
  for(u=0;u<6;u++)for(v=0;v<6;v++){float loss=0,x,y,z;st_place_near(p,n,(-0xeb851ep-25f)-u*0xb851ebp-28f,(-0xa3d70ap-27f)-v*0xe147aep-28f,0);Port_StoryCommitSampledRoot(p);st_scene_ground_actor(p);Port_StoryCommitSampledRoot(p);BtlCharApi_GetPos(st_obj(p),&sStElbowPos[1]);st_ch8_elbow_pose(p);Port_StoryTailGrip(st_obj(p),st_obj(n),1);
   BtlCharApi_GetNodePos(st_obj(p),21,&hand);BtlCharApi_GetNodePos(st_obj(n),6,&tail);x=hand.x-tail.x;y=hand.y-tail.y;z=hand.z-tail.z;loss+=x*x+y*y+z*z;
   BtlCharApi_GetNodePos(st_obj(p),35,&hand);BtlCharApi_GetNodePos(st_obj(n),5,&tail);x=hand.x-tail.x;y=hand.y-tail.y;z=hand.z-tail.z;loss+=x*x+y*y+z*z;
   BtlCharApi_GetNodePos(st_obj(p),46,&head);Port_StoryElbowTarget(&head);Port_StorySampleMotion(n,0,0);Port_StoryElbowPose(st_obj(n),sStElbowRot[0].y,1,1);BtlCharApi_GetNodePos(st_obj(n),20,&e);x=e.x-head.x;y=e.y-head.y;z=e.z-head.z;loss+=2*(x*x+y*y+z*z);if(loss<score){score=loss;best=sStElbowPos[1];}Port_StorySampleMotion(n,0,0);
  }
  sStElbowPos[1]=best;st_ch8_elbow_pose(n);st_ch8_elbow_pose(p);
  BtlCharApi_GetNodePos(st_obj(p),46,&head);Port_StoryElbowTarget(&head);Port_StorySampleMotion(n,0,0);Port_StoryElbowPose(st_obj(n),sStElbowRot[0].y,0,1);sStElbowFrame=0;

  Port_Dbg3("story elbow pair solve",(int)(score*100),(int)(best.x*100),(int)(best.y*100),(int)(best.z*100));
 }

 Port_Dbg3("story paired elbow begins",n,p,k,0);
}
static void st_ch8_elbow_pose(int actor){int n=sStRun.cast[8],p=sStRun.cast[3],k=sStRun.cast[2],f=sStElbowFrame;float h=st_height(n),yaw=sStElbowRot[0].y,t;Vec4 q;extern int Port_StoryRetargetClip(int,int,int,int,int);extern void Port_StoryOffsetVisual(int,const Vec4*),Port_StoryElbowPose(int,float,float,int);
 if(actor==n){BtlCtrl_SetPos(n,&sStElbowPos[0]);BtlCtrl_SetRot(n,&sStElbowRot[0]);Port_StorySampleMotion(n,0,0);t=f<152?0:f<170?(f-152)/0x900000p-19f:f<178?1:f<202?1-(f-178)/0xc00000p-19f:0;Port_StoryElbowPose(st_obj(n),yaw,t,0);st_ch5_ground_pose(n,sStElbowPos[0].y);}
 if(actor==p){q=sStElbowPos[1];if(f<100){t=f<60?0:(f-60)/0xa00000p-18f;t=t*t*(3-2*t);q.x=sStElbowFar.x+(q.x-sStElbowFar.x)*t;q.z=sStElbowFar.z+(q.z-sStElbowFar.z)*t;}else if(f>=174){t=(f-174)/0x880000p-18f;if(t>1)t=1;q.x-=Port_sinf(yaw)*h*0xb33333p-24f*t;q.z-=Port_cosf(yaw)*h*0xb33333p-24f*t;}
 BtlCtrl_SetPos(p,&q);BtlCtrl_SetRot(p,&sStElbowRot[1]);if(f<100)Port_StorySampleMotion(p,0x19,0);else if(f<=170){extern void Port_StoryTailBasePose(int,int);Port_StorySampleMotion(p,0,0);Port_StoryTailBasePose(st_obj(p),st_obj(sStRun.cast[6]));{extern void Port_StoryLeanTo(int,int);Port_StoryLeanTo(st_obj(p),st_obj(n));}}else if(f<174)Port_StorySampleMotion(p,217,0);else if(f<231)Port_StorySampleMotion(p,217,f-174);else if(f<265)Port_StorySampleMotion(p,217,56);else Port_StorySampleMotion(p,227,f-265<30?f-265:29);
 if(f>170&&f<186){extern void Port_StoryElbowRecoilBlend(int,float,int);Port_StoryElbowRecoilBlend(st_obj(p),f<174?0:(f-174)/0xc00000p-20f,0);}
 {Vec4 pelvis,d;BtlCharApi_GetNodePos(st_obj(p),3,&pelvis);d=(Vec4){q.x-pelvis.x,0,q.z-pelvis.z,0};Port_StoryOffsetVisual(st_obj(p),&d);}st_ch5_ground_pose(p,q.y);}
 if(actor==k){q=sStElbowPos[2];if(f<28){t=f/0xe00000p-19f;q.x-=Port_sinf(yaw)*h*0xc00000p-23f*t;q.z-=Port_cosf(yaw)*h*0xc00000p-23f*t;q.y-=h*0x999999p-25f;}else if(f<100){t=(f-28)/0x8c0000p-18f;if(t>1)t=1;q.x-=Port_sinf(yaw)*h*0xc00000p-23f;q.z-=Port_cosf(yaw)*h*0xc00000p-23f;q.y-=h*(0x999999p-25f+0xe66666p-23f*t);}else if(f<130){t=(f-100)/0xf00000p-19f;q.y-=h*0x866666p-22f*(1-t);}
 BtlCtrl_SetPos(k,&q);BtlCtrl_SetRot(k,&sStElbowRot[2]);Port_StorySampleMotion(k,f<28?0x19:f<36?0x2E:f<63?0x2F:f<75?0x30:f<100?0x26:f<130?0x32:0,f<28?f:f<36?f-28:f<63?(f-36)%12:f<75?f-63:0);if(f>=130)st_ch5_ground_pose(k,q.y);}
}
static void st_ch8_elbow_pair(void){int n=sStRun.cast[8],p=sStRun.cast[3],g=sStRun.cast[4],k=sStRun.cast[2],f=sStElbowFrame;extern void Port_StoryTailGrip(int,int,int);st_ch8_elbow_pose(n);st_ch8_elbow_pose(p);st_ch8_elbow_pose(k);


 if(f>=100&&f<205){int pass,seg;float min=st_height(p)*0xb851ebp-26f;extern void Port_StoryOffsetVisual(int,const Vec4*);
  for(pass=0;pass<3;pass++)for(seg=19;seg<=20;seg++){Vec4 head,a,b,d;float vx,vy,vz,len,t,dx,dy,dz,xz,want;BtlCharApi_GetNodePos(st_obj(p),46,&head);BtlCharApi_GetNodePos(st_obj(n),seg,&a);BtlCharApi_GetNodePos(st_obj(n),seg+1,&b);vx=b.x-a.x;vy=b.y-a.y;vz=b.z-a.z;len=vx*vx+vy*vy+vz*vz;t=len>0x83126ep-33f?((head.x-a.x)*vx+(head.y-a.y)*vy+(head.z-a.z)*vz)/len:0;if(t<0)t=0;if(t>1)t=1;dx=head.x-a.x-vx*t;dy=head.y-a.y-vy*t;dz=head.z-a.z-vz*t;xz=Port_sqrtf(dx*dx+dz*dz);want=min*min-dy*dy;
   if(want>0){want=Port_sqrtf(want);if(xz<want){if(xz<0x83126ep-33f){dx=-Port_sinf(sStElbowRot[0].y);dz=-Port_cosf(sStElbowRot[0].y);xz=1;}d=(Vec4){dx/xz*(want-xz+0xa3d70ap-30f),0,dz/xz*(want-xz+0xa3d70ap-30f),0};Port_StoryOffsetVisual(st_obj(p),&d);}}
  }
 }


 if(g>=0&&sStElbowGohanReady&&(f%24)==0){st_ch5_ground_pose(g,sStElbowGohanPos.y);}


 if(f==0&&sStElbowCueFrame!=f){sStElbowCueFrame=f;extern void BtlCtrl_SetAuraOn(s32);BtlCtrl_SetAuraOn(p);Port_StoryImpactSound(p,0x1C);Port_StoryBodyImpact(p);BtlFacade_ShakeCamera(0x800000p-25f);Port_Dbg3("story elbow teleport",p,0,0,0);}

 if(f==100&&sStElbowCueFrame!=f){sStElbowCueFrame=f;extern void BtlCtrl_SetAuraOff(s32);BtlCtrl_SetAuraOff(p);}
 if(f>=100&&f<=170){Port_StoryTailGrip(st_obj(p),st_obj(n),(!sStElbowGrip||f>=152));sStElbowGrip=1;}
 if(f==170){extern void Port_StoryElbowRecoilBlend(int,float,int);Port_StoryElbowRecoilBlend(st_obj(p),0,1);}

}
static void st_ch8_elbow_camera(void){int n=sStRun.cast[8],p=sStRun.cast[3],k=sStRun.cast[2],f=sStElbowFrame,kind;float h=st_height(n),yaw=sStElbowRot[0].y;Vec4 at,eye,a,b;
 if(f<60){BtlCharApi_GetNodePos(st_obj(k),17,&at);BtlCharApi_GetNodePos(st_obj(n),46,&eye);eye.x+=Port_cosf(yaw)*h*0xccccccp-24f;eye.z-=Port_sinf(yaw)*h*0xccccccp-24f;eye.y-=h*0xccccccp-26f;kind=3;}
 else{BtlCharApi_GetNodePos(st_obj(n),f<152?6:20,&a);BtlCharApi_GetNodePos(st_obj(p),46,&b);at=b;if(f<178){at.x=(a.x+b.x)*0x800000p-24f;at.y=(a.y+b.y)*0x800000p-24f;at.z=(a.z+b.z)*0x800000p-24f;}eye=at;eye.x+=Port_cosf(yaw)*h*(f<178?0x933333p-23f:0xc00000p-23f)+Port_sinf(yaw)*h*0xe66666p-25f;eye.z-=Port_sinf(yaw)*h*(f<178?0x933333p-23f:0xc00000p-23f)-Port_cosf(yaw)*h*0xe66666p-25f;eye.y-=h*0xccccccp-27f;kind=f<152?8:f<178?5:3;}
 sStCamDrift=0;st_camera_finish(eye,at,h,p,kind);
}

# 1 "port/include/mod_story_ch8_assault.inc" 1

enum {AS_P,AS_K,AS_G,AS_T,AS_N,AS_COUNT};
static const int asCast[AS_COUNT]={3,2,4,0,8};
static Vec4 asRoot[AS_COUNT],asRot[AS_COUNT],asNHit,asKHit,asGoal,asFire,asFlee;
static float asYaw,asH;
static int st_assault_role(int actor){int i;for(i=0;i<AS_COUNT;i++)if(actor==sStRun.cast[asCast[i]])return i;return -1;}
static Vec4 as_offset(Vec4 p,float front,float side,float up){p.x+=(Port_sinf(asYaw)*front+Port_cosf(asYaw)*side)*asH;p.z+=(Port_cosf(asYaw)*front-Port_sinf(asYaw)*side)*asH;p.y-=up*asH;return p;}
static Vec4 as_lerp(Vec4 a,Vec4 b,float t){if(t<0)t=0;if(t>1)t=1;a.x+=(b.x-a.x)*t;a.y+=(b.y-a.y)*t;a.z+=(b.z-a.z)*t;return a;}
static float as_face(Vec4 a,Vec4 b){return Port_atan2f(b.x-a.x,b.z-a.z);}
static void as_ground(Vec4*p){StgGroundHit hit;Vec4 probe=*p;probe.y-=asH*4;hit.y=0xffc99ep104f;if(BtlStage_ProbeGround(-1,&probe,&hit)>=0&&hit.y>(-0xee6b28p6f)&&hit.y<0xee6b28p6f)p->y=hit.y;}
static int st_assault_charge_owns(int actor){return sStAssaultDone&&sStRun.active&&sStRun.chapter==6&&sStRun.set==ST_SET_EVENT0+4&&!sStEventPost&&sStAtkFrames<=0&&actor==sStRun.cast[0];}
static void st_assault_pose(int actor){int role=st_assault_role(actor),f=sStAssaultFrame,m=0,frame=0,air=0;Vec4 q,r;float t;if(role<0)return;q=asRoot[role];r=asRot[role];
 if(role==AS_P){if(f>=30&&f<=43){m=55;frame=f-30;}else if(f>=170&&f<258&&((f-170)%48)<12){m=113;frame=(f-170)%48;if(frame>9)frame=9;}if(f>=150)r.y=as_face(q,asFire);}
 if(role==AS_K){air=1;m=0x26;if(f>=81&&f<=90){m=55;frame=f-81;}else if(f>=194&&f<282&&((f-194)%48)<13){m=113;frame=(f-194)%48;}if(f>=150)r.y=as_face(q,asFire);}
 if(role==AS_G){if(f>=104&&f<134){m=241;frame=6;}else if(f>=134&&f<174){t=(f-134)/0xa00000p-18f;t=t*t*(3-2*t);q=as_lerp(q,asFlee,t);m=2;frame=(f-134)%13;r.y=as_face(asRoot[AS_G],asFlee);}else if(f>=174){q=asFlee;m=241;frame=6;r.y=as_face(q,asFire);}}
 if(role==AS_T&&f>=264){m=52;frame=f-264;if(frame>41)frame=41;}
 if(role==AS_N){if(f<38){q=asNHit;m=f<37?241:174;frame=f<37?6:0;}else if(f<=83){t=(f-38)/0xb40000p-18f;q=as_lerp(asNHit,asKHit,t);q.y-=asH*0x800000p-25f*Port_sinf(t*0xc90fdap-22f);m=195;frame=(f-38)%19;air=1;}else if(f<130){t=(f-84)/0xb80000p-18f;q=as_lerp(asKHit,asGoal,t);q.y-=asH*0x800000p-25f*Port_sinf(t*0xc90fdap-22f);m=f<118?195:0x26;frame=f<118?(f-84)%19:0;air=1;r.y=as_face(asKHit,asRoot[AS_G]);}else if(f<174){q=as_lerp(asGoal,asFire,(f-130)/0xb00000p-18f);r.y=as_face(q,asRoot[AS_G]);m=2;frame=(f-130)%13;}else{q=asFire;r.y=as_face(q,asRoot[AS_P]);if(f>=176&&f<272){int phase=(f-176)/24,df=(f-176)%24;float t=df<6?0:(df-6)/0x900000p-19f;float side=Port_sinf(t*0xc90fdap-22f)*0xccccccp-24f*(phase&1?-1:1);q=as_offset(q,0,side,0);m=phase&1?30:29;frame=df;if(frame>38)frame=38;}}}
 BtlCtrl_SetPos(actor,&q);BtlCtrl_SetRot(actor,&r);Port_StorySampleMotion(actor,m,frame);
 {extern void Port_StoryOffsetVisual(int,const Vec4*);Vec4 pelvis,d;BtlCharApi_GetNodePos(st_obj(actor),3,&pelvis);d=(Vec4){q.x-pelvis.x,0,q.z-pelvis.z,0};Port_StoryOffsetVisual(st_obj(actor),&d);}
 if(!air)st_ch5_ground_pose(actor,q.y);
}
static void st_assault_pair(void){int i;for(i=0;i<AS_COUNT;i++)st_assault_pose(sStRun.cast[asCast[i]]);}
static void st_assault_begin(void){int i,n=sStRun.cast[8],p=sStRun.cast[3],k=sStRun.cast[2],g=sStRun.cast[4];Vec4 q,r,hand,body;extern void Port_StoryTienArmOutfit(int);
 for(i=0;i<AS_COUNT;i++){int a=sStRun.cast[asCast[i]];Port_StoryEnterActor(a);st_scene_take(a,1);}
 if(BtlStage_GetStartPlace(1,&q,&r,0)<0){BtlCharApi_GetPos(st_obj(n),&q);BtlCharApi_GetRot(st_obj(n),&r);}BtlCtrl_SetPos(n,&q);BtlCtrl_SetRot(n,&r);Port_StoryCommitSampledRoot(n);st_scene_ground_actor(n);Port_StoryCommitSampledRoot(n);BtlCharApi_GetPos(st_obj(n),&q);asYaw=r.y;asH=st_height(n);
 asRoot[AS_N]=q;asRoot[AS_P]=as_offset(q,0xf33333p-24f,0xccccccp-26f,0);asRoot[AS_K]=as_offset(q,(-0xa66666p-22f),(-0xd99999p-23f),0);asRoot[AS_G]=as_offset(q,(-0xccccccp-25f),0xb33333p-22f,0);asRoot[AS_T]=as_offset(q,0xb33333p-23f,0x8cccccp-22f,0);
 for(i=0;i<AS_COUNT;i++){int a=sStRun.cast[asCast[i]];BtlCtrl_SetPos(a,&asRoot[i]);Port_StorySampleMotion(a,0,0);Port_StoryCommitSampledRoot(a);st_scene_ground_actor(a);Port_StoryCommitSampledRoot(a);BtlCharApi_GetPos(st_obj(a),&asRoot[i]);asRot[i]=(Vec4){0,as_face(asRoot[i],asRoot[AS_N]),0,1};}
 asRoot[AS_K].y-=asH*0xb33333p-24f;asRot[AS_K].y=as_face(asRoot[AS_K],asRoot[AS_G]);
 asNHit=asRoot[AS_N];asKHit=asRoot[AS_K];asGoal=asRoot[AS_G];{float dx=asRoot[AS_K].x-asGoal.x,dz=asRoot[AS_K].z-asGoal.z,len=Port_sqrtf(dx*dx+dz*dz);if(len>0x83126ep-33f){asGoal.x+=dx/len*asH*0x999999p-23f;asGoal.z+=dz/len*asH*0x999999p-23f;}}
 as_ground(&asGoal);asFire=as_lerp(asGoal,asRoot[AS_G],0x800000p-25f);as_ground(&asFire);asFlee=as_offset(asRoot[AS_G],(-0xd99999p-23f),0xd99999p-23f,0);as_ground(&asFlee);
 sStAssaultActive=1;sStAssaultFrame=37;sStAssaultShotFrame=-1;
 st_assault_pose(p);BtlCtrl_SetPos(n,&asNHit);Port_StoryCommitSampledRoot(n);Port_StorySampleMotion(n,241,6);BtlCharApi_GetNodePos(st_obj(p),21,&hand);BtlCharApi_GetNodePos(st_obj(n),17,&body);asNHit.x+=hand.x-body.x;asNHit.z+=hand.z-body.z;
 {float dx=asNHit.x-asRoot[AS_P].x,dz=asNHit.z-asRoot[AS_P].z,len=Port_sqrtf(dx*dx+dz*dz),gap=asH*0xb33333p-24f;if(len<gap){float yaw=asRot[AS_P].y;asNHit.x=asRoot[AS_P].x+Port_sinf(yaw)*gap;asNHit.z=asRoot[AS_P].z+Port_cosf(yaw)*gap;}}
 sStAssaultFrame=83;st_assault_pose(k);BtlCtrl_SetPos(n,&asKHit);BtlCtrl_SetRot(n,&asRot[AS_N]);Port_StoryCommitSampledRoot(n);Port_StorySampleMotion(n,195,7);BtlCharApi_GetNodePos(st_obj(k),21,&hand);BtlCharApi_GetNodePos(st_obj(n),17,&body);asKHit.x+=hand.x-body.x;asKHit.y+=hand.y-body.y;asKHit.z+=hand.z-body.z;
 sStAssaultFrame=0;Port_StoryTienArmOutfit(sStRun.cast[0]);Port_Dbg3("story assault begins",p,k,g,n);
}
static void st_assault_camera(void){int f=sStAssaultFrame,who=sStRun.cast[3],kind=3;Vec4 at,eye,a,b;float h=asH;
 if(f<38){BtlCharApi_GetNodePos(st_obj(sStRun.cast[3]),17,&a);BtlCharApi_GetNodePos(st_obj(sStRun.cast[8]),17,&b);at=as_lerp(a,b,0x800000p-24f);eye=as_offset(at,0x800000p-25f,(-0xf33333p-23f),0x999999p-25f);}
 else if(f<104){who=sStRun.cast[2];BtlCharApi_GetNodePos(st_obj(who),17,&a);BtlCharApi_GetNodePos(st_obj(sStRun.cast[8]),17,&b);at=as_lerp(a,b,0x800000p-24f);eye=as_offset(at,(-0x999999p-25f),(-0xf33333p-23f),0x999999p-25f);kind=5;}
 else if(f<134){Vec4 rot;who=sStRun.cast[4];BtlCharApi_GetNodePos(st_obj(who),46,&at);BtlCharApi_GetRot(st_obj(who),&rot);eye=at;h=st_height(who);eye.x+=(Port_sinf(rot.y)*0x8cccccp-23f+Port_cosf(rot.y)*0xccccccp-26f)*h;eye.z+=(Port_cosf(rot.y)*0x8cccccp-23f-Port_sinf(rot.y)*0xccccccp-26f)*h;kind=1;}
 else if(f<174){who=sStRun.cast[4];BtlCharApi_GetNodePos(st_obj(who),17,&a);BtlCharApi_GetNodePos(st_obj(sStRun.cast[8]),17,&b);at=as_lerp(a,b,0x800000p-24f);eye=as_offset(at,0x999999p-24f,0xe66666p-23f,0x999999p-23f);kind=8;}
 else if(f<264){who=sStRun.cast[8];BtlCharApi_GetNodePos(st_obj(who),17,&at);eye=as_offset(at,0xb33333p-24f,0xe66666p-23f,0x800000p-25f);kind=3;}
 else{Vec4 rot;who=sStRun.cast[0];BtlCharApi_GetNodePos(st_obj(who),46,&at);BtlCharApi_GetRot(st_obj(who),&rot);eye=at;h=st_height(who);eye.x+=(Port_sinf(rot.y)*0x8cccccp-23f+Port_cosf(rot.y)*0xccccccp-25f)*h;eye.z+=(Port_cosf(rot.y)*0x8cccccp-23f-Port_sinf(rot.y)*0xccccccp-25f)*h;kind=5;}
 sStCamDrift=0;st_camera_finish(eye,at,h,who,kind);
}
static int st_assault_tick(void){int f=sStAssaultFrame,n=sStRun.cast[8];if(!st_wardrobe_ready(sStRun.cast[0]))return 0;st_assault_pair();st_assault_camera();
 if(f==37||f==83){Port_StoryBodyImpact(n);Port_StoryImpactSound(sStRun.cast[f==37?3:2],0x45);BtlFacade_ShakeCamera(0xa66666p-24f);Port_Dbg3("story assault contact",f,n,f==37?7:2,0);}
 if(f==43||f==89)BtlFacade_ShakeCamera(0);
 if(f==106)Port_StorySubtitle(6,ST_SET_EVENT0+6,1);if(f==174)Port_StorySubtitle(-1,0,0);if(f==286)Port_StorySubtitle(6,ST_SET_EVENT0+4,0);
 sStAssaultFrame++;if(sStAssaultFrame>=350){sStAssaultActive=0;sStAssaultDone=1;BtlFacade_ShakeCamera(0);Port_Dbg3("story assault hands to Tien sacrifice",6,4,sStRun.cast[0],n);return 1;}return 0;
}
static void st_assault_shots(void){int f=sStAssaultFrame;if(f==sStAssaultShotFrame)return;if(f==176||f==200||f==224||f==248){int actor=sStRun.cast[(f==176||f==224)?3:2],ok;Vec4 target;extern int Port_StoryVisualKiBlast(int,const Vec4*,int);BtlCharApi_GetNodePos(st_obj(sStRun.cast[8]),17,&target);ok=Port_StoryVisualKiBlast(st_obj(actor),&target,(int)(asH*0xe147aep-26f*256));Port_StoryImpactSound(actor,0xF);Port_Dbg3("story assault visual shot",actor,f,ok,0);sStAssaultShotFrame=f;}}

static void st_assault_handoff_camera(void){int a=sStRun.index==1?sStRun.cast[3]:sStRun.cast[0];Vec4 at,eye,r;float h=st_height(a);BtlCharApi_GetNodePos(st_obj(a),46,&at);BtlCharApi_GetRot(st_obj(a),&r);eye=at;eye.x+=(Port_sinf(r.y)*0xe66666p-24f+Port_cosf(r.y)*0x999999p-25f)*h;eye.z+=(Port_cosf(r.y)*0xe66666p-24f-Port_sinf(r.y)*0x999999p-25f)*h;sStCamDrift=0;st_camera_finish(eye,at,h,a,1);}
# 2296 "port/include/mod_story_scene.inc" 2
# 1 "port/include/mod_story_ch8_shield.inc" 1
static void st_vnode(int,int,Vec4*);

static Vec4 ksPos[5],ksRot[5],ksDiscFrom,ksDiscTo;
static float ksH,ksYaw;
static Vec4 ksShieldTarget;
static Vec4 sKsDiscPos;static float sKsDiscRadius;static int sKsDiscVisible;
int Port_StoryDiscPlace(int obj,const Vec4*p,float scale){(void)obj;if(!p)return 0;extern int Port_StoryNativeDiscPlace(int,const Vec4*,float,int),Port_StoryDiscPalette(int);sKsDiscPos=*p;sKsDiscRadius=ksH*0xb33333p-24f*(scale/0x800000p-24f);sKsDiscVisible=1;return Port_StoryNativeDiscPlace(obj,p,scale,Port_StoryDiscPalette(sStRun.cast[2]));}
void Port_StoryDiscEnd(void){extern void Port_StoryNativeDiscEnd(void);Port_StoryNativeDiscEnd();sKsDiscVisible=0;}
int Port_StoryKienzanInfo(float*q){return 0; if(!sStKienActive||!sKsDiscVisible)return 0;q[0]=sKsDiscPos.x;q[1]=sKsDiscPos.y;q[2]=sKsDiscPos.z;q[3]=sKsDiscRadius;return 1;}

static const int ksCast[5]={2,8,9,3,4};
static Vec4 ks_offset(Vec4 p,float f,float side){p.x+=(Port_sinf(ksYaw)*f+Port_cosf(ksYaw)*side)*ksH;p.z+=(Port_cosf(ksYaw)*f-Port_sinf(ksYaw)*side)*ksH;return p;}
static int st_kien_role(int a){int i;for(i=0;i<5;i++)if(a==sStRun.cast[ksCast[i]])return i;return -1;}
static void st_kien_pose(int a){int i=st_kien_role(a),f=sStKienFrame;Vec4 p,rot;int m=0,fr=0;if(i<0)return;p=ksPos[i];rot=ksRot[i];
 if(i==0){BtlCtrl_SetPos(a,&p);BtlCtrl_SetRot(a,&rot);if(f<100)st_ch8_clip(a,1016,f<17?329:330,(f<17?f:6)*256);else st_ch8_clip(a,1016,331,(f-100<96?f-100:96)*256);}
 else {if(i==3&&f>=184){
  float t=(f-184)/0xe00000p-19f,u,b,yaw,dy;void*o=BtlObj_Get(st_obj(a));
  extern void Port_StoryBlendSampledPose(void*,int,int);
  if(t>1)t=1;u=t*t*t*(0xa00000p-20f+t*((-0xf00000p-20f)+0xc00000p-21f*t));
  p=as_lerp(ksPos[3],ksShieldTarget,u);p.y-=st_height(a)*0xf5c28fp-27f*Port_sinf(t*0xc90fdap-22f);
  yaw=Port_atan2f(ksShieldTarget.x-ksPos[3].x,ksShieldTarget.z-ksPos[3].z);
  b=(f-198)/0xe00000p-20f;if(b<0)b=0;if(b>1)b=1;b=b*b*(0xc00000p-22f-0x800000p-22f*b);
  dy=Port_atan2f(Port_sinf(ksRot[4].y-yaw),Port_cosf(ksRot[4].y-yaw));rot.y=yaw+dy*b;
  BtlCtrl_SetPos(a,&p);BtlCtrl_SetRot(a,&rot);
  if(f<212){
   Port_StoryLoopMotion(a,0x19,(f-184)*2);
   if(f>=198){Port_StoryBlendSampledPose(o,1,4096);st_ch8_clip(a,2752,285,28*256);Port_StoryBlendSampledPose(o,0,(212-f)*4096/14);}
  }else st_ch8_clip(a,2752,285,28*256);
  st_ch5_ground_pose(a,p.y);return;
 }if(i==1&&f>=117){float t=(f-117)/0xb00000p-20f;if(t>1)t=1;p=ks_offset(p,0,0xb99999p-23f*t*(2-t));m=30;fr=(f-117)*3;if(fr>38)fr=38;} if(i==2&&f>=112){Vec4 nb=ksPos[1];rot.y=Port_atan2f(nb.x-p.x,nb.z-p.z);} BtlCtrl_SetPos(a,&p);BtlCtrl_SetRot(a,&rot);Port_StorySampleMotion(a,m,fr);}
 st_ch5_ground_pose(a,p.y);
}
static void st_kien_pair(void){int i;for(i=0;i<5;i++)st_kien_pose(sStRun.cast[ksCast[i]]);}
static void st_kien_begin(void){int i,k=sStRun.cast[2],n=sStRun.cast[8];Vec4 p,rot;
 for(i=0;i<5;i++){int a=sStRun.cast[ksCast[i]];Port_StoryEnterActor(a);st_scene_take(a,1);}
 if(BtlStage_GetStartPlace(1,&p,&rot,0)<0){BtlCharApi_GetPos(st_obj(n),&p);BtlCharApi_GetRot(st_obj(n),&rot);}ksYaw=rot.y;ksH=st_height(n);
 ksPos[1]=p;ksPos[0]=ks_offset(p,5,0);ksPos[2]=ks_offset(p,-1,3);ksPos[3]=ks_offset(ksPos[0],(-0x8cccccp-22f),(-0xacccccp-22f));ksPos[4]=ks_offset(ksPos[0],(-0x999999p-22f),0xacccccp-22f);
 for(i=0;i<5;i++){int a=sStRun.cast[ksCast[i]];BtlCtrl_SetPos(a,&ksPos[i]);Port_StoryCommitSampledRoot(a);Port_StorySampleMotion(a,0,0);st_scene_ground_actor(a);Port_StoryCommitSampledRoot(a);BtlCharApi_GetPos(st_obj(a),&ksPos[i]);ksRot[i]=(Vec4){0,Port_atan2f(ksPos[i?0:1].x-ksPos[i].x,ksPos[i?0:1].z-ksPos[i].z),0,1};}
 ksRot[4].y=Port_atan2f(ksPos[1].x-ksPos[4].x,ksPos[1].z-ksPos[4].z);ksShieldTarget=ksPos[4];ksShieldTarget.x+=Port_sinf(ksRot[4].y)*st_height(sStRun.cast[4])*0xe66666p-23f;ksShieldTarget.z+=Port_cosf(ksRot[4].y)*st_height(sStRun.cast[4])*0xe66666p-23f;
 sStKienFrame=0;sStKienActive=1;Port_Dbg3("story Kienzan prefix begins",k,n,1016,331);
}
static void st_kien_camera(void){int f=sStKienFrame,a=sStRun.cast[f>=184?3:f>=65&&f<100?9:f<120?2:8];Vec4 at,eye,rot;float h=st_height(a);BtlCharApi_GetNodePos(st_obj(a),f<120?46:17,&at);BtlCharApi_GetRot(st_obj(a),&rot);if(f>=184)rot.y=ksRot[4].y; eye=at;eye.x+=(Port_sinf(rot.y)*0xd33333p-23f+Port_cosf(rot.y)*0x8cccccp-24f)*h;eye.z+=(Port_cosf(rot.y)*0xd33333p-23f-Port_sinf(rot.y)*0x8cccccp-24f)*h;eye.y-=h*0x999999p-26f;sStCamDrift=0;st_camera_finish(eye,at,h,a,3);}
static void st_kien_geometry(void){int f=sStKienFrame,k=sStRun.cast[2],n=sStRun.cast[8];Vec4 p;extern int Port_StoryDiscPlace(int,const Vec4*,float);extern void Port_StoryDiscEnd(void);st_kien_pair();
 if(f<112){BtlCharApi_GetNodePos(st_obj(k),21,&p);p.y-=ksH*0xccccccp-26f;ksDiscFrom=p;Port_StoryDiscPlace(st_obj(k),&p,(f<25?f/0xc80000p-19f:1)*0x800000p-24f);}
 else if(f<158){float t=(f-112)/0x8c0000p-18f;if(f==112){BtlCharApi_GetNodePos(st_obj(n),17,&ksDiscTo);ksDiscTo=ks_offset(ksDiscTo,-3,0);}p=as_lerp(ksDiscFrom,ksDiscTo,t);Port_StoryDiscPlace(st_obj(k),&p,0x800000p-24f);}else Port_StoryDiscEnd();
}
static int st_kien_tick(void){int f=sStKienFrame;st_kien_pair();st_kien_camera();if(f==0){extern int Port_StoryVoicePrepare(int);Port_StoryVoicePrepare(22);BtlCtrl_SetAuraOn(sStRun.cast[2]);}if(f==65)Port_StorySubtitle(6,101,0);if(f==133)Port_StorySubtitle(-1,0,0);if(f==112){BtlCtrl_SetAuraOff(sStRun.cast[2]);Port_StoryImpactSound(sStRun.cast[2],0xF);Port_Dbg3("story Kienzan released",f,sStRun.cast[2],sStRun.cast[8],0);}if(f==117)Port_StoryImpactSound(sStRun.cast[8],0x1C);if(f==184){BtlCtrl_SetAuraOn(sStRun.cast[3]);Port_StoryImpactSound(sStRun.cast[3],0x1C);Port_Dbg3("story shield arrival begins",6,7,sStRun.cast[3],0);}if(f==212)BtlCtrl_SetAuraOff(sStRun.cast[3]);sStKienFrame++;if(sStKienFrame>=230){extern void Port_StoryDiscEnd(void);Port_StoryDiscEnd();sStKienActive=0;sStKienDone=1;Port_Dbg3("story Kienzan hands to shield",6,7,0,0);return 1;}return 0;}


static Vec4 spRoot[2],spRot[2];
static int st_shield_post_owned(int actor){return sStRun.active&&sStRun.chapter==6&&sStEventPost&&sStRun.set==ST_SET_EVENT0+7&&(actor<0||actor==sStRun.cast[3]||actor==sStRun.cast[4]);}
static void st_shield_post_pose(int actor){int p=sStRun.cast[3],g=sStRun.cast[4],i=actor==g;Vec4 q;extern int Port_StoryScriptDamage(int);
 if(!sStShieldPostReady){int j;for(j=0;j<2;j++){int a=j?g:p;BtlCtrl_SetPos(a,&ksPos[j?4:3]);BtlCtrl_SetRot(a,&ksRot[j?4:3]);Port_StoryCommitSampledRoot(a);BtlCharApi_GetPos(st_obj(a),&spRoot[j]);BtlCharApi_GetRot(st_obj(a),&spRot[j]);Port_StoryCommitSampledRoot(a);st_scene_ground_actor(a);Port_StoryCommitSampledRoot(a);BtlCharApi_GetPos(st_obj(a),&spRoot[j]);}
  {float hp=st_height(p),dx,dz,len,sx,sz;Vec4 head,hip;

   Port_StorySampleMotion(p,213,20);st_ch5_ground_pose(p,spRoot[0].y);
   BtlCharApi_GetNodePos(st_obj(p),46,&head);BtlCharApi_GetNodePos(st_obj(p),3,&hip);
   dx=head.x-hip.x;dz=head.z-hip.z;len=Port_sqrtf(dx*dx+dz*dz);
   if(len>0xa3d70ap-30f){dx/=len;dz/=len;}else{dx=Port_sinf(spRot[0].y);dz=Port_cosf(spRot[0].y);}
   sx=dz;sz=-dx;if(sx*Port_cosf(spRot[0].y)-sz*Port_sinf(spRot[0].y)<0){sx=-sx;sz=-sz;}
   spRoot[1]=spRoot[0];spRoot[1].x=head.x+(sx*0xd70a3dp-25f+dx*0xccccccp-27f)*hp;spRoot[1].z=head.z+(sz*0xd70a3dp-25f+dz*0xccccccp-27f)*hp;
   spRot[1]=spRot[0];spRot[1].y=Port_atan2f(head.x-spRoot[1].x,head.z-spRoot[1].z);}
  st_wardrobe_queue(p);sStShieldPostReady=1;
  {int j;for(j=0;j<3;j++){int a=sStRun.cast[j==0?2:j==1?8:9];Vec4 q=j==0?spRoot[0]:ksPos[j==1?1:2];
   if(j==0){q.x+=Port_cosf(spRot[0].y)*st_height(p)*0xa66666p-22f;q.z-=Port_sinf(spRot[0].y)*st_height(p)*0xa66666p-22f;}
   Port_StoryEnterActor(a);st_scene_take(a,1);BtlCtrl_SetPos(a,&q);Port_StoryCommitSampledRoot(a);st_scene_ground_actor(a);Port_StoryCommitSampledRoot(a);BtlCharApi_GetPos(st_obj(a),&ksPos[j==0?0:j==1?1:2]);st_face(a,p);BtlCharApi_GetRot(st_obj(a),&ksRot[j==0?0:j==1?1:2]);}}
}
 q=spRoot[i];BtlCtrl_SetPos(actor,&q);BtlCtrl_SetRot(actor,&spRot[i]);if(i){extern int Port_StorySampleOwnMotionQ8(int,int,int);int fr=sStShieldPostAge<30?sStShieldPostAge*2:60;{extern void Port_StoryKneelUpper(void*,int);void*o=BtlObj_Get(st_obj(actor));Port_StorySampleOwnMotionQ8(actor,388,(fr<24?fr:24)*256);Port_StoryKneelUpper(o,1);Port_StorySampleOwnMotionQ8(actor,388,fr*256);Port_StoryKneelUpper(o,0);}}else Port_StorySampleMotion(actor,213,20);st_ch5_ground_pose(actor,q.y);
}
static void st_shield_post_camera(void){
 int a=sStRun.index==1||sStRun.index==3?sStRun.cast[3]:sStRun.cast[4];Vec4 at,eye,r;float h=st_height(a);
 BtlCharApi_GetNodePos(st_obj(a),46,&at);BtlCharApi_GetRot(st_obj(a),&r);eye=at;
 if(a==sStRun.cast[4]){
  eye.x+=(Port_sinf(r.y)*0xccccccp-24f+Port_cosf(r.y)*0x800000p-25f)*h;eye.z+=(Port_cosf(r.y)*0xccccccp-24f-Port_sinf(r.y)*0x800000p-25f)*h;eye.y-=h*0xf5c28fp-29f;
  if(eye.y>spRoot[1].y-h*0xccccccp-25f)eye.y=spRoot[1].y-h*0xccccccp-25f;
 }else{eye.x+=(Port_sinf(r.y)*0x8cccccp-23f+Port_cosf(r.y)*0x8cccccp-24f)*h;eye.z+=(Port_cosf(r.y)*0x8cccccp-23f-Port_sinf(r.y)*0x8cccccp-24f)*h;eye.y-=h*0xccccccp-26f;if(eye.y>spRoot[0].y-h*0xe66666p-25f)eye.y=spRoot[0].y-h*0xe66666p-25f;}
 sStCamDrift=0;st_camera_finish(eye,at,h,a,1);
}

static Vec4 rsRoot[3],rsRot[3];Vec4 rsCloud;
static float rsH;
static const int rsCast[3]={4,8,6};
static int st_rescue_role(int a){int i;for(i=0;i<3;i++)if(a==sStRun.cast[rsCast[i]])return i;return -1;}
int Port_StoryNimbusInfo(float*q){if(!((sStRescueActive&&sStRescueFrame>=30)||(sStRescueDone&&sStRun.active&&sStRun.chapter==6&&sStRun.set==ST_SET_EVENT0+8&&sStEventPost)))return 0; q[0]=rsCloud.x;q[1]=rsCloud.y;q[2]=rsCloud.z;q[3]=rsH*0xb33333p-24f;q[4]=rsRot[0].y+0xc90fdap-23f;return 1;}
static void st_rescue_pose(int a){int i=st_rescue_role(a),f=sStRescueFrame,m=0,fr=0;float t;Vec4 p,r;if(i<0)return;p=rsRoot[i];r=rsRot[i];
 if(sStRescueDone&&i==0){Vec4 pelvis,d;extern void Port_StoryOffsetVisual(int,const Vec4*);p=rsCloud;p.y-=rsH*0x999999p-26f;BtlCtrl_SetPos(a,&p);BtlCtrl_SetRot(a,&r);st_ch8_clip(a,536,227,10*256);
  BtlCharApi_GetNodePos(st_obj(a),3,&pelvis);d=(Vec4){p.x-pelvis.x,p.y-rsH*0xb33333p-25f-pelvis.y,p.z-pelvis.z,0};Port_StoryOffsetVisual(st_obj(a),&d);return;}
 if(sStRescueDone){if(i==1){p=as_lerp(rsRoot[1],rsRoot[0],0xd1eb85p-24f);r.y=Port_atan2f(rsCloud.x-p.x,rsCloud.z-p.z);}BtlCtrl_SetPos(a,&p);BtlCtrl_SetRot(a,&r);Port_StorySampleMotion(a,0,0);st_ch5_ground_pose(a,p.y);return;}
 if(i==1){t=f/0x8c0000p-17f;if(t>1)t=1;t=t*t;p=as_lerp(rsRoot[1],rsRoot[0],t*0xd1eb85p-24f);m=f<72?0x19:0;fr=f<72?f:0;if(f>=72){p=as_lerp(rsRoot[1],rsRoot[0],0xd1eb85p-24f);r.y=Port_atan2f(rsCloud.x-p.x,rsCloud.z-p.z);m=241;fr=6;}}
 if(i==0&&f<77){m=241;fr=6;}
 if(i==0&&f>=77){p=rsCloud;p.y-=rsH*0x999999p-26f;m=226;fr=40;}
 if(i==2){t=(f-90)/0xd00000p-18f;if(t<0)t=0;if(t>1)t=1;p.y-=rsH*5*(1-t)*(1-t);m=f<142?0x2F:0;}
 BtlCtrl_SetPos(a,&p);BtlCtrl_SetRot(a,&r);if(i==0&&f>=77)st_ch8_clip(a,536,227,10*256);else if(i==1){extern int Port_StorySampleOwnMotionQ8(int,int,int);extern void Port_StoryBlendSampledPose(void*,int,int);void*o=BtlObj_Get(st_obj(a));if(f<72)Port_StorySampleOwnMotionQ8(a,0x85,(f%30)*256);else{if(f<90){Port_StorySampleOwnMotionQ8(a,0x85,20*256);Port_StoryBlendSampledPose(o,1,4096);}Port_StorySampleOwnMotionQ8(a,0,0);if(f<90)Port_StoryBlendSampledPose(o,0,(90-f)*4096/18);}}else Port_StorySampleMotion(a,m,fr);if(i==0&&f>=77){Vec4 pelvis,d;extern void Port_StoryOffsetVisual(int,const Vec4*);BtlCharApi_GetNodePos(st_obj(a),3,&pelvis);d=(Vec4){p.x-pelvis.x,p.y-rsH*0xb33333p-25f-pelvis.y,p.z-pelvis.z,0};Port_StoryOffsetVisual(st_obj(a),&d);}if((i==0&&f<77)||(i==2&&f>=142))st_ch5_ground_pose(a,p.y);
}
static void st_rescue_pair(void){int i,f=sStRescueFrame;float t=(f-30)/0x8c0000p-17f;if(t<0)t=0;if(t>1)t=1;rsCloud=rsRoot[0];rsCloud.x+=Port_cosf(rsRot[0].y)*rsH*(-4+6*t);rsCloud.z-=Port_sinf(rsRot[0].y)*rsH*(-4+6*t);rsCloud.y-=rsH*(0xccccccp-27f+0xccccccp-24f*t);for(i=0;i<3;i++)st_rescue_pose(sStRun.cast[rsCast[i]]);}

static void st_rescue_begin(void){int i,g=sStRun.cast[4],n=sStRun.cast[8],hero=sStRun.cast[6];Vec4 p,r;rsH=st_height(g);Port_StoryEnterActor(hero);st_scene_take(hero,1);
 p=spRoot[1];r=spRot[0];BtlCtrl_SetPos(g,&p);BtlCtrl_SetRot(g,&r);Port_StoryCommitSampledRoot(g);Port_StorySampleMotion(g,0,0);st_scene_ground_actor(g);Port_StoryCommitSampledRoot(g);BtlCharApi_GetPos(st_obj(g),&p);rsRoot[0]=p;rsRot[0]=r;
 BtlCtrl_SetPos(n,&ksPos[1]);Port_StoryCommitSampledRoot(n);st_face(n,g);st_scene_ground_actor(n);Port_StoryCommitSampledRoot(n);BtlCharApi_GetPos(st_obj(n),&rsRoot[1]);BtlCharApi_GetRot(st_obj(n),&rsRot[1]);
 st_place_near(hero,g,(-0xa00000p-22f),(-0xc00000p-22f),0);Port_StoryCommitSampledRoot(hero);st_scene_ground_actor(hero);Port_StoryCommitSampledRoot(hero);st_face(hero,n);BtlCharApi_GetPos(st_obj(hero),&rsRoot[2]);BtlCharApi_GetRot(st_obj(hero),&rsRot[2]);
 for(i=0;i<3;i++)st_scene_take(sStRun.cast[rsCast[i]],1);sStRescueFrame=0;sStRescueActive=1;Port_Dbg3("story Nimbus rescue begins",g,n,hero,0);}
static void st_rescue_camera(void){int f=sStRescueFrame,a=sStRun.cast[f<90?4:6];Vec4 at,eye;float h=st_height(a);BtlCharApi_GetNodePos(st_obj(a),17,&at);eye=at;eye.x+=h*0x866666p-22f;eye.z+=h*0xb33333p-23f;eye.y-=h*0x999999p-25f;sStCamDrift=0;st_camera_finish(eye,at,h,a,5);}
static int st_rescue_tick(void){int f=sStRescueFrame;st_rescue_pair();st_rescue_camera();if(f==40)Port_StoryImpactSound(sStRun.cast[4],0x1C);if(f==142)Port_StoryBodyImpact(sStRun.cast[6]);sStRescueFrame++;if(sStRescueFrame>=160){int i;sStRescueActive=0;sStRescueDone=1;for(i=0;i<3;i++)BtlCtrl_StopMotion(sStRun.cast[rsCast[i]]);Port_Dbg3("story Nimbus rescue complete",6,8,sStRun.cast[6],0);return 1;}return 0;}


static void st_shield_observers(void){int j;if(!sStShieldPostReady)return;
 if(!(st_shield_post_owned(-1)||(sStRun.active&&sStRun.chapter==6&&sStEventPost&&sStRun.set==ST_SET_EVENT0+8)))return;
 for(j=0;j<3;j++){int idx=j==0?0:j==1?1:2,a=sStRun.cast[j==0?2:j==1?8:9];
  if(j==1&&sStRescueDone)continue;st_scene_take(a,1);BtlCtrl_SetPos(a,&ksPos[idx]);BtlCtrl_SetRot(a,&ksRot[idx]);Port_StorySampleMotion(a,0,0);st_ch5_ground_pose(a,ksPos[idx].y);}
}
static void st_shield_reaction(int actor){int age=sStShieldHitAge;Vec4 d;
 st_ch8_clip(actor,2752,285,(28+(age>0&&age<65?(age/4)%4:0))*256);
 if(age>0){extern void Port_StoryFaceFrame(int,int),Port_StoryShieldRecoil(void*,int);Port_StoryShieldRecoil(BtlObj_Get(st_obj(actor)),age);Port_StoryFaceFrame(actor,10);}
 if(age>0&&age<65){extern void Port_StoryOffsetVisual(int,const Vec4*);float h=st_height(actor);d=(Vec4){Port_sinf(age*0xd99999p-23f)*h*0x83126ep-30f,0,Port_cosf(age*0xa66666p-23f)*h*0x83126ep-30f,0};Port_StoryOffsetVisual(st_obj(actor),&d);}
}
int Port_StoryChargeDim(void){extern int Port_OndaDim(void);int dim=Port_OndaDim();if(dim)return dim;if(st_chapter()!=6)return 0;if(sStKienActive&&sStKienFrame<126){int f=sStKienFrame;return f<30?f:f<112?30:(126-f)*30/14;}if(sStPowerActive)return 25;return 0;}
int Port_StoryChargeHandActive(int obj){return st_chapter()==6&&sStKienActive&&sStKienFrame<112&&obj==st_obj(sStRun.cast[2]);}
int Port_StoryRescueAura(int obj){return st_chapter()==6&&sStRescueActive&&obj==st_obj(sStRun.cast[8]);}
static void st_power_tick(void){int g=sStRun.cast[6],v=sStRun.cast[9],f=sStPowerFrame++;Vec4 at,eye,rot;float h=st_height(g);
 Port_StorySampleMotion(g,52,f<40?f:40);Port_StoryCommitSampledRoot(g);st_scene_ground_actor(g);BtlCharApi_GetRot(st_obj(g),&rot);BtlCharApi_GetNodePos(st_obj(g),17,&at);eye=at;eye.x+=(Port_sinf(rot.y)*0x8cccccp-22f+Port_cosf(rot.y)*0xb33333p-24f)*h;eye.z+=(Port_cosf(rot.y)*0x8cccccp-22f-Port_sinf(rot.y)*0xb33333p-24f)*h;eye.y-=h*0xb33333p-24f;sStCamDrift=0;st_camera_finish(eye,at,h,g,5);
 if(f==0){BtlCtrl_SetAuraOn(g);Port_Dbg3("story CH8 over8000 begins",g,9,0,0);}
 if(f<2){int j,al[2]={sStRun.cast[2],sStRun.cast[4]};for(j=0;j<2;j++)if(al[j]>=0){st_place_near(al[j],g,(-0xccccccp-22f),j?0x999999p-22f:(-0x999999p-22f),0);Port_StoryCommitSampledRoot(al[j]);st_scene_ground_actor(al[j]);Port_StoryCommitSampledRoot(al[j]);st_face(al[j],g);}}
 if(f==55){TdEvent scar;Vec4 p;BtlCharApi_GetPos(st_obj(g),&p);memset(&scar,0,sizeof(scar));scar.owner=g;scar.fx=1;scar.ax=scar.bx=p.x;scar.az=scar.bz=p.z;scar.ay=BtlCharApi_GetGroundY(st_obj(g));scar.r=h*0xf33333p-24f;scar.depth=h*0x851eb8p-26f;Port_TerrainImpact(&scar);BtlFacade_ShakeCamera(0xb33333p-25f);}

 if(f==145){BtlCtrl_SetAuraOff(g);BtlFacade_ShakeCamera(0);sStPowerActive=0;sStPowerDone=1;Port_StorySubtitle(-1,0,0);Port_Dbg3("story CH8 over8000 complete",g,9,0,0);}
 (void)v;
}



int Port_StoryRescueFxAge(void){return sStRescueFrame;}
int Port_StoryHandKiInfo(float*q){
 int a;Vec4 hand,arm;float h,len,grow,fade;
 if(st_chapter()!=6||!sStRescueActive||sStRescueFrame>=90)return 0;
 a=sStRun.cast[8];h=st_height(a);st_vnode(a,21,&hand);st_vnode(a,20,&arm);
 len=Port_sqrtf((hand.x-arm.x)*(hand.x-arm.x)+(hand.y-arm.y)*(hand.y-arm.y)+(hand.z-arm.z)*(hand.z-arm.z));
 if(len>0x83126ep-33f){hand.x+=(hand.x-arm.x)*h*0xa3d70ap-26f/len;hand.y+=(hand.y-arm.y)*h*0xa3d70ap-26f/len;hand.z+=(hand.z-arm.z)*h*0xa3d70ap-26f/len;}
 grow=sStRescueFrame/0xc00000p-20f;if(grow>1)grow=1;fade=sStRescueFrame>72?(90-sStRescueFrame)/0x900000p-19f:1;
 {static int dbg;if(dbg++<3)Port_Dbg3("story hand ki draw",sStRescueFrame,(int)(hand.x*100),(int)(hand.y*100),(int)(hand.z*100));}
 q[0]=hand.x;q[1]=hand.y;q[2]=hand.z;q[3]=h*0xae147ap-26f*grow*(0xf5c28fp-24f+0xa3d70ap-28f*Port_sinf(sStRescueFrame*0xa66666p-24f));q[4]=fade;return grow>0;
}
# 2297 "port/include/mod_story_scene.inc" 2
# 1 "port/include/mod_story_ch8_end.inc" 1

static Vec4 ceV,ceN,ceVR,ceNR,ceRelease;static int ceReady,ceReleased;
static void st_ch8_end_reset(void){ceReady=ceReleased=0;}
static void st_ch8_end_pair(void){
 int v=sStRun.cast[9],n=sStRun.cast[8],f=sStRun.frames;Vec4 p,hand,foot,nrot;float h=st_height(v),t;
 extern int Port_StorySampleOwnMotionQ8(int,int,int);extern void Port_StoryCommitSampledRoot(int);
 if(!ceReady||sStRun.index!=1)return;
 BtlCtrl_SetPos(v,&ceV);BtlCtrl_SetRot(v,&ceVR);
 if(f<64){int frame=f<24?f*16/24:f<48?16+(f-24)*4/24:20; Port_StorySampleOwnMotionQ8(v,0x188,frame*256);st_ch5_ground_pose(v,ceV.y);}
 else if(f<100){Port_StorySampleOwnMotionQ8(v,0,0);st_ch5_ground_pose(v,ceV.y);}
 if(sStEndingFall>=24)return;
 p=ceN;
 if(f<64){
  BtlCtrl_SetPos(n,&p);BtlCtrl_SetRot(n,&ceNR);Port_StorySampleOwnMotionQ8(n,0xD6,20*256);Port_StoryCommitSampledRoot(n);
  if(f>=24){BtlCharApi_GetNodePos(st_obj(v),21,&hand);BtlCharApi_GetNodePos(st_obj(n),11,&foot);p.x+=hand.x-foot.x;p.y+=hand.y-foot.y;p.z+=hand.z-foot.z;}

 }else if(ceReleased){t=(f-64)/0x900000p-18f;if(t>1)t=1;p=ceRelease;p.x+=Port_sinf(ceVR.y)*h*0xccccccp-23f*t;p.z+=Port_cosf(ceVR.y)*h*0xccccccp-23f*t;p.y-=h*(0x800000p-21f*t-0x999999p-23f*t*t);}
 nrot=ceNR;if(f>=64){float turn=(f-64)/0x900000p-18f;if(turn>1)turn=1;turn=turn*turn*(3-2*turn);nrot.y+=0xc90fdap-22f*turn;}
 BtlCtrl_SetPos(n,&p);BtlCtrl_SetRot(n,&nrot);Port_StoryCommitSampledRoot(n);
 if(f>=64&&f<74){extern void Port_StoryBlendSampledPose(void*,int,int);void*o=BtlObj_Get(st_obj(n));Port_StorySampleOwnMotionQ8(n,0xD6,20*256);Port_StoryBlendSampledPose(o,1,4096);Port_StorySampleOwnMotionQ8(n,0xC7,((f-64)/2)*256);Port_StoryBlendSampledPose(o,0,(74-f)*4096/10);}
 else Port_StorySampleOwnMotionQ8(n,f<64?0xD6:0xC7,(f<64?20:f<100?(f-64)/2:18)*256);
 if(f<24){st_ch5_ground_pose(n,ceN.y);BtlCharApi_GetPos(st_obj(n),&p);}
 sStEndingDrawAnchor[0]=ceV;sStEndingDrawAnchor[1]=p;
}
static void st_ch8_end_tick(void){
 int n=sStRun.cast[8],v=sStRun.cast[9],f=sStRun.frames;
 if(f==1){extern int Port_StoryVoicePrepare(int);ceReady=1;ceReleased=0;sStEndingExecutionHit=sStEndingFall=0;if(st_hp(n)<=0)Port_StoryReviveActor(n,1);if(st_hp(v)<=0)Port_StoryReviveActor(v,1);Port_StoryVoicePrepare(80);
  ceV=sStEndingDrawAnchor[0];ceN=sStEndingDrawAnchor[1];BtlCtrl_SetPos(v,&ceV);BtlCtrl_SetPos(n,&ceN);st_face(v,n);BtlCharApi_GetRot(st_obj(v),&ceVR);ceNR=ceVR;st_ch8_end_pair();Port_Dbg3("story ending pickup begins",v,n,392,0);}
 if(f==64){ceRelease=sStEndingDrawAnchor[1];ceReleased=1;}
 st_ch8_end_pair();
 if(f==24){Port_StoryImpactSound(v,0x45);Port_Dbg3("story ending ankle grip",v,n,21,11);}
 if(f==64){Port_StoryImpactSound(v,0x1C);Port_Dbg3("story ending upward release",v,n,64,0);}
 if(f==100){sStRun.actors&=~(1u<<v);BtlCtrl_StopMotion(v);st_face(v,n);gPortTarget[v]=n;Port_StoryUseTechnique(v,2);Port_Dbg3("story ending native blast",v,n,2,0);}
 if(sStEndingExecutionHit&&sStEndingFall<24){sStEndingFall++;if(sStEndingFall==24){st_set_hp(n,0);sStGoneActors|=1u<<n;sStDownActors&=~(1u<<n);sStRun.actors&=~(1u<<n);Port_StoryRemoveActor(n);Port_Dbg3("story ending Nappa disappears",v,n,f,0);}}
}
static void st_ch8_end_camera(void){
 int v=sStRun.cast[9],n=sStRun.cast[8],f=sStRun.frames;Vec4 at,eye,a,b,r;float h=st_height(v);
 if(!ceReady)return;if(sStEndingFall>=24){BtlFacade_SetFixedCamera(&sStRun.exitEye,&sStRun.exitRot);return;}
 if(f<64){BtlCharApi_GetNodePos(st_obj(v),17,&a);BtlCharApi_GetNodePos(st_obj(n),3,&b);at=as_lerp(a,b,0x800000p-24f);eye=at;eye.x+=(Port_sinf(ceVR.y)*0xc00000p-23f+Port_cosf(ceVR.y)*0x866666p-22f)*h;eye.z+=(Port_cosf(ceVR.y)*0xc00000p-23f-Port_sinf(ceVR.y)*0x866666p-22f)*h;eye.y-=h*0x999999p-24f;}
 else{Vec4 forward;h=st_height(n);if(!Port_StoryMouthPose(n,&at,&forward)){BtlCharApi_GetNodePos(st_obj(n),46,&at);forward=(Vec4){Port_sinf(ceNR.y),0,Port_cosf(ceNR.y),0};}eye=at;eye.x+=forward.x*h*0x8cccccp-23f+Port_cosf(ceNR.y)*h*0x999999p-25f;eye.y+=forward.y*h*0x8cccccp-23f;eye.z+=forward.z*h*0x8cccccp-23f-Port_sinf(ceNR.y)*h*0x999999p-25f;}
 sStCamDrift=0;st_camera_finish(eye,at,h,f<64?v:n,f<64?4:1);
}
# 2298 "port/include/mod_story_scene.inc" 2

static void st_ch8_arm_begin(void){
 int n=sStRun.cast[8],t=sStRun.cast[0];extern void Port_StoryDetachedPrepare(void);
 Port_StoryEnterActor(n);Port_StoryEnterActor(t);st_scene_take(n,1);st_scene_take(t,1);{Vec4 p,r;if(BtlStage_GetStartPlace(0,&p,&r,0)>=0){BtlCtrl_SetPos(t,&p);BtlCtrl_SetRot(t,&r);Port_StoryCommitSampledRoot(t);}else st_stage_actor(t);}st_scene_ground_actor(t);Port_StoryCommitSampledRoot(t);st_place_near(n,t,0x933333p-23f,0,0);st_scene_ground_actor(n);st_scene_flat_pair(t,n,0x933333p-23f);st_face(n,t);st_face(t,n);Port_StoryCommitSampledRoot(t);Port_StoryCommitSampledRoot(n);
 BtlCharApi_GetPos(st_obj(n),&sStArmBy);BtlCharApi_GetPos(st_obj(t),&sStArmAt);BtlCharApi_GetRot(st_obj(n),&sStArmRot);
 sStArmBeat=1;sStArmFrame=sStArmWait=0;

 {Vec4 hand,arm;Port_StorySampleMotion(n,55,13);Port_StorySampleMotion(t,241,6);BtlCharApi_GetNodePos(st_obj(n),21,&hand);BtlCharApi_GetNodePos(st_obj(t),34,&arm);sStArmBy.x+=arm.x-hand.x;sStArmBy.z+=arm.z-hand.z;}
 Port_Dbg3("story arm anchors",(int)(sStArmBy.y*100),(int)(sStArmAt.y*100),(int)(st_height(t)*100),0);
}
static void st_ch8_arm_pose(int actor){
 int n=sStRun.cast[8],t=sStRun.cast[0],f=sStArmFrame;
 if(!sStArmBeat||st_chapter()!=6)return;

 if(actor==n){BtlCtrl_SetPos(n,&sStArmBy);BtlCtrl_SetRot(n,&sStArmRot);Port_StorySampleMotion(n,55,f<13?f:f<19?13:f<23?f-5:17);st_ch5_ground_pose(n,sStArmBy.y-st_height(t)*0xccccccp-25f);}
 else if(actor==t){BtlCtrl_SetPos(t,&sStArmAt);st_face(t,n);Port_StorySampleMotion(t,f<18?241:0xAE,f<18?6:f-18<20?f-18:19);st_ch5_ground_pose(t,sStArmAt.y);}
}
static int st_ch8_arm_tick(void){
 int n=sStRun.cast[8],t=sStRun.cast[0],f=sStArmFrame;Vec4 at,eye,hand,arm;float h=st_height(t),yaw=sStArmRot.y;
 extern int Port_StoryDetachedReady(void),Port_StoryDetachedSpawn(int,int,float);extern void Port_StoryTienArmOutfit(int),Port_Fx_WorldSpit(const Vec4*,const Vec4*,int);
 st_ch8_arm_pose(n);st_ch8_arm_pose(t);
 if(!Port_StoryDetachedReady()&&sStArmFrame==0){if(++sStArmWait<120)return 0;Port_Dbg3("story forearm resource unavailable",n,t,0,0);return 1;}
 if(f==18){Vec4 d;float len;BtlCharApi_GetNodePos(st_obj(n),21,&hand);BtlCharApi_GetNodePos(st_obj(t),34,&arm);
  d.x=arm.x-hand.x;d.y=(-0x999999p-25f);d.z=arm.z-hand.z;len=Port_sqrtf(d.x*d.x+d.y*d.y+d.z*d.z);if(len<0x83126ep-33f)len=1;d.x/=len;d.y/=len;d.z/=len;d.w=BtlCharApi_GetGroundY(st_obj(t));
  Port_StoryDetachedSpawn(st_obj(t),34,BtlCharApi_GetGroundY(st_obj(t)));Port_StoryBodyImpact(t);Port_StoryImpactSound(n,0x45);sStArmCut=1;sStArmBloodAge=0;Port_StoryTienArmOutfit(t);BtlFacade_ShakeCamera(0x8cccccp-24f);
  Port_Dbg3("story Tien arm contact",n,t,f,0);
 }
 BtlCharApi_GetNodePos(st_obj(t),34,&at);eye=at;eye.x+=Port_sinf(yaw+0x999999p-23f)*h*0xd99999p-23f;eye.z+=Port_cosf(yaw+0x999999p-23f)*h*0xd99999p-23f;eye.y-=h*0x999999p-26f;if(eye.y>sStArmAt.y-h*0x999999p-24f)eye.y=sStArmAt.y-h*0x999999p-24f;if(at.y>sStArmAt.y-h*0xccccccp-25f)at.y=sStArmAt.y-h*0xccccccp-25f;sStCamDrift=0;st_camera_finish(eye,at,h,t,3);
 if(f%12==0)Port_Dbg3("story arm camera Y",f,(int)(eye.y*100),(int)(at.y*100),(int)(sStRun.cameraFloor*100));
 sStArmFrame++;if(f>=84){BtlFacade_ShakeCamera(0);return 1;}return 0;
}
static void st_ch8_fireworks_pose(int actor){
 if(st_chapter()!=6||sStAtkFrames<=0||sStAtkEvent!=0)return;
 if(actor==sStAtkBy){extern void Port_StoryCapturePointArm(int),Port_StoryApplyPointArm(int,float),Port_StoryIdlePointBase(int);BtlCtrl_SetPos(actor,&sStFireBy);BtlCtrl_SetRot(actor,&sStFireRot);st_ch8_clip(actor,2824,353,120*256);Port_StoryCapturePointArm(st_obj(actor));BtlCtrl_SetPos(actor,&sStFireBy);Port_StoryIdlePointBase(st_obj(actor));st_ch5_ground_pose(actor,sStFireBy.y);Port_StoryApplyPointArm(st_obj(actor),sStFireRot.y);}
 else if(actor==sStAtkAt&&sStAtkFrames<62){BtlCtrl_SetPos(actor,&sStFireAt);Port_StorySampleMotion(actor,388,10000);}
}
static void st_chao_pair_sample(int a){
 int child=a==sStChaoBy,motion,tick;Vec4 p=sStChaoOrigin;
 extern int Port_StorySampleOwnMotionQ8(int,int,int);extern void Port_StoryAttachBack(int,int,float);
 if(!sStChaoPair||!sStRun.active||sStRun.chapter!=6||sStEventPost||(a!=sStChaoBy&&a!=sStChaoAt))return;
 motion=child?(sStChaoPhase?285:284):(sStChaoPhase?286:285);
 tick=sStChaoPhase?sStChaoFrame%136:sStChaoFrame<244?sStChaoFrame:243;
 if(child&&sStChaoPhase){float yaw=sStChaoRot.y+0xe2155bp-26f;p.x-=0xc00000p-22f*Port_sinf(yaw);p.z-=0xc00000p-22f*Port_cosf(yaw);}
 {float t=sStChaoLift/0xf00000p-18f;if(t>1)t=1;t=t*t*(3-2*t);p.y-=st_height(sStChaoAt)*0xc00000p-23f*t;}
 BtlCtrl_SetPos(a,&p);BtlCtrl_SetRot(a,&sStChaoRot);
 Port_StorySampleOwnMotionQ8(a,motion,tick*256);
 if(!child){float t=sStChaoLift/0xf00000p-18f;if(t>1)t=1;t=t*t*(3-2*t);st_ch5_ground_pose(a,sStChaoOrigin.y-st_height(a)*0xc00000p-23f*t);if(sStChaoLift<60&&sStChaoLift%15==0){Vec4 l,r;BtlCharApi_GetNodePos(st_obj(a),11,&l);BtlCharApi_GetNodePos(st_obj(a),15,&r);Port_Dbg3("story Nappa lift soles target",sStChaoLift,(int)(l.y*100),(int)(r.y*100),(int)((sStChaoOrigin.y-st_height(a)*0xc00000p-23f*t)*100));}}



 if(child)Port_StoryAttachBack(st_obj(a),st_obj(sStChaoAt),st_height(sStChaoAt)*0xc28f5cp-26f);
}
static void st_chao_pair_frame(void){
 int phase=sStRun.index>=2;if(phase!=sStChaoPhase){sStChaoPhase=phase;sStChaoFrame=0;}
 st_chao_pair_sample(sStChaoAt);st_chao_pair_sample(sStChaoBy);sStChaoFrame++;if(sStChaoLift<60)sStChaoLift++;
}
static Vec4 st_tail_reference(float x,float y,float z){
 float d=sStTailBaseRot.y-0x94763dp-22f;Vec4 p=sStTailOrigin;
 p.x+=x*Port_cosf(d)+z*Port_sinf(d);p.z+=-x*Port_sinf(d)+z*Port_cosf(d);p.y+=y;return p;
}
static void st_tail_sample(int actor){
 int n=actor==sStTailG?0:1,motion;
 if(!sStTailActive||st_chapter()!=2||(actor!=sStTailG&&actor!=sStTailR)||(sStTailToGohan&&sStEventHit&&actor==sStTailR))return;
 motion=n==0?(sStTailPhase==0?284:sStTailPhase==1?285:286):(sStTailPhase==0?285:sStTailPhase==1?286:287);
 BtlCtrl_SetPos(actor,&sStTailPos[n]);BtlCtrl_SetRot(actor,&sStTailRot[n]);
 Port_StorySampleMotion(actor,motion,sStTailFrame);
}
static void st_tail_frame(void){
 int phase=sStTailToGohan?2:sStRun.index>=4?2:sStRun.index>=1?1:0;
 if(phase!=sStTailPhase){sStTailPhase=phase;sStTailFrame=0;
  sStTailPos[0]=st_tail_reference(phase==2?0:(-0xc80000p-21f),(-0xccccccp-25f),phase==2?0:0xd5c28fp-21f);
  sStTailPos[1]=st_tail_reference(phase==1?(-0xcf5c28p-23f):0,0,phase==1?(-0x851eb8p-24f):0);
  sStTailRot[0]=sStTailRot[1]=sStTailBaseRot;
  sStTailRot[0].x=phase==2?0xc90fdap-22f:0;
  sStTailRot[0].y+=(phase==2?(-0xaf3d70p-16f):0xf26b85p-17f)*0x8efa35p-29f-0x94763dp-22f;
  if(phase==1){sStTailRot[1].x=0x9d5d4dp-23f;sStTailRot[1].y+=0x9dfd6cp-27f;}
 }
 st_tail_sample(sStTailG);st_tail_sample(sStTailR);


 if(sStTailPhase==1&&sStRun.index>=3){extern void Port_StoryStompOutfit(int);Port_StoryStompOutfit(sStTailG);Port_StoryStompOutfit(sStRun.cast[1]);}
 sStTailFrame++;
}



s32 Port_StoryEventCue(s32 pressed) {
    extern int Port_StoryPromptView(void);s32 was=Port_StoryPromptView(),ready;
    Port_StoryPrompt(0);
    if (sStEventOffer < 0 || sStEventRun >= 0 || sStBeamFrames > 0 || st_chapter() < 0) {
        return 0;
    }
    ready=st_event_ready(st_chapter());
    if(pressed&&(was||ready)&&!(st_chapter()==11&&sStEventOffer==10&&!ready))sStEventPressed=1;
    if(!ready)return 0;
    Port_StoryPrompt(1);
    return 1;
}

static s32 st_event_ready(s32 chapter) {
    const StCast *c = &stCasts[chapter];
    s32 i, a;


    if(chapter==11&&sStEventOffer==10){a=Port_StoryCastActor(2);
        if(a<0||a>=16||st_hp(a)<=0||Port_StorySceneParked(a)||(sStGoneActors>>a&1u))return 0;
    }
    for (i = 0; i < c->count; i++) {
        a = Port_StoryCastActor(i);
        if (a >= 0 && a < 32 && ((sStGoneActors >> a & 1u) || Port_StorySceneParked(a) || (ST_Phased(chapter) && st_hp(a) <= 0))) {
            continue;
        }
        if (a >= 0 && (st_hp(a) <= 0 || !BtlCtrl_IsInterruptible(a))) {
            return 0;
        }
    }
    return 1;
}


static int st_event_before(int ch,int k){
 const StEvent*e=&stEvents[ch].event[k];
 if(ch==0&&k==0)return 1;
 if(ch==6){switch(k){case 0:return 1;case 1:return 1;case 3:return 3;case 4:return 3;case 7:return 1;}}
 if(ch==6&&k==8)return 2;
 if(ch==11&&k==1)return 2;
 if(ch==11&&k==13)return 0;
 if(ch==11&&k==10)return 1;
 return e->lineCount;
}
static void st_event_start(s32 chapter, s32 k) {
    Port_StoryPrompt(0);
    const StEvent *ev = &stEvents[chapter].event[k];
    s32 lead, rival, kid, partner;
    Vec4 facing = {0, 0, 0, 1}, at = {0, 0, 0, 1};
    f32 h;

    sStEventOffer = -1;
    sStEventRun = k;
    if(chapter==11&&k==0){st_wardrobe_queue(Port_StoryCastActor(0));st_wardrobe_tick();}
    Port_Dbg3("story event starts",chapter,k,ev->transformTo,ev->attackCast);
    sStEventFrames = sStEventHit = sStGohanFrames = sStGohanNative = sStGohanRecoil = 0;sStEventPost=0;sStX4Wait=sStX4Frames=sStX4Said=0;sStSbLine=sStSbLineFrames=0;
    sStEventsDone |= 1u << k;
    Port_StoryEventDone(k);
    sStCueFrames = 0;
    Port_StorySubtitle(-1, 0, 0);
    Battle_GetWork()->flags |= 0x200;
    Hud_SlideOut(0x800000p-24f);
    sStEventShow = ev->showMask;if(chapter==6&&k==1)sStYamchaWarning=0;
    if (sStEventAlt) {
        st_scene_begin(&sStEventCtx, chapter, (ST_SET_EVENT0 + 16) + k, 0, ev->altCount, -1, 0);
    } else {
        st_scene_begin(&sStEventCtx, chapter, ST_SET_EVENT0 + k, 0, st_event_before(chapter,k), -1, 0);
    }
    lead = st_lead_now(chapter);
    rival = sStRun.rival;
    sStChaoPair=0;
    if(chapter==6&&k==2){extern void Port_StoryDetachedPrepare(void);sStArmBeat=sStArmBeatDone=sStArmFrame=sStArmWait=0;Port_StoryDetachedPrepare();}
    if(chapter==6&&k==3&&Port_StoryClipReady(Port_StoryCastActor(5),284)&&Port_StoryClipReady(Port_StoryCastActor(8),285)){
     sStChaoBy=Port_StoryCastActor(5);sStChaoAt=Port_StoryCastActor(8);
     Port_StoryEnterActor(sStChaoBy);Port_StoryEnterActor(sStChaoAt);st_scene_take(sStChaoBy,1);st_scene_take(sStChaoAt,1);
     st_place_near(sStChaoAt,Port_StoryCastActor(0),0x999999p-22f,0,0);st_stage_actor(sStChaoAt);st_scene_ground_actor(sStChaoAt);
     BtlCharApi_GetPos(st_obj(sStChaoAt),&sStChaoOrigin);BtlCharApi_GetRot(st_obj(sStChaoAt),&sStChaoRot);
     sStChaoLift=0;sStChaoPair=1;sStChaoPhase=-1;sStChaoFrame=0;st_chao_pair_frame();
    }
    if(chapter==2&&k==2&&st_direction_on()&&Port_StoryClipReady(lead,284)&&Port_StoryClipReady(rival,285)){
      sStTailG=lead;sStTailR=rival;st_scene_ground_actor(rival);st_face(rival,lead);
      BtlCharApi_GetPos(st_obj(rival),&sStTailOrigin);BtlCharApi_GetRot(st_obj(rival),&sStTailBaseRot);
      sStTailActive=1;sStTailPhase=-1;sStTailFrame=0;sStTailIntro=0;st_tail_frame();
    }
    if (ev->kind == ST_EVENT_GOHAN) {
        kid = st_cast_find(chapter, 1, 1, 0);
        if (kid < 0) {
            kid = st_cast_find(chapter, 0, 1, 0);
        }
        if (lead >= 0) {
            BtlCtrl_PlayMotion(lead, 1, 1, 0x999999p-26f);
        }
        if (kid >= 0 && rival >= 0 && lead >= 0) {
            st_scene_take(kid, 1);
            st_place_near(kid, lead, 0x999999p-25f, 0x999999p-24f, 0xccccccp-25f);
            h = st_height(lead);
            BtlCharApi_GetPos(st_obj(lead), &sStEventFrom);
            BtlCharApi_GetRot(st_obj(lead), &facing);
            sStEventFrom.x += Port_sinf(facing.y) * 0x999999p-25f * h + Port_cosf(facing.y) * 0x999999p-24f * h;
            sStEventFrom.z += Port_cosf(facing.y) * 0x999999p-25f * h - Port_sinf(facing.y) * 0x999999p-24f * h;
            sStEventFrom.y -= 0xccccccp-25f * h;
            h = st_height(rival);
            BtlCharApi_GetPos(st_obj(rival), &sStEventTo);
            BtlCharApi_GetRot(st_obj(rival), &facing);
            sStEventTo.x += Port_sinf(facing.y) * 0xe66666p-25f * h;
            sStEventTo.z += Port_cosf(facing.y) * 0xe66666p-25f * h;
            sStEventTo.y -= 0xb33333p-25f * h;
            sStGohanNative=st_direction_on()&&Port_StoryClipReady(kid,288)&&Port_StoryClipReady(rival,352)&&Port_StoryClipReady(rival,353);
            BtlCtrl_PlayMotion(kid,sStGohanNative?52:0x19,sStGohanNative?0:1,0xccccccp-27f);


        }
        if(chapter==2&&sStTailToGohan&&kid>=0){
          st_place_near(kid,rival,0xc00000p-21f,0xc00000p-23f,0);st_scene_ground_actor(kid);
          BtlCharApi_GetPos(st_obj(kid),&sStEventFrom);st_face(kid,rival);
        }
        sStEventTo.w = (f32)kid;
    } else if (ev->kind == ST_EVENT_BEAM) {
        partner = st_cast_find(chapter, 0, 0, 1);
        if (rival >= 0 && lead >= 0) {
            BtlCharApi_GetPos(st_obj(rival), &sStBeamPos);
            BtlCharApi_GetRot(st_obj(rival), &sStBeamRot);
            if (partner >= 0) {
                st_face(rival, partner);
                BtlCharApi_GetPos(st_obj(rival), &at);
                BtlCharApi_GetPos(st_obj(partner), &facing);
                sStBeamRot.y = Port_atan2f(facing.x - at.x, facing.z - at.z);
            }
            sStHoldPair=st_direction_on()&&Port_StoryClipReady(lead,287)&&Port_StoryClipReady(rival,288);
            sStHoldIntroFrames=sStHoldPair?1:0;
            if(sStHoldPair){
                st_scene_ground_actor(rival);BtlCharApi_GetPos(st_obj(rival),&sStBeamPos);


                {float delta=sStBeamRot.y-0x94763dp-22f;
                 sStBeamLeadPos=sStBeamPos;
                 sStBeamLeadPos.x+=-0xe8f5c2p-23f*Port_cosf(delta)+0xee147ap-23f*Port_sinf(delta);
                 sStBeamLeadPos.z+=0xe8f5c2p-23f*Port_sinf(delta)+0xee147ap-23f*Port_cosf(delta);
                 sStBeamLeadPos.y-=0xb33333p-23f;}
                BtlCtrl_SetPos(lead,&sStBeamLeadPos);BtlCtrl_SetRot(lead,&sStBeamRot);
                BtlCtrl_PlayMotion(lead, 287, 0, 0xccccccp-27f);
                BtlCtrl_PlayMotion(rival, 288, 0, 0xccccccp-27f);
                BtlFacade_ShakeCamera(0x800000p-23f);
            }else{
            st_place_near(lead, rival, (-0xa3d70ap-25f), 0x0p0f, 0x0p0f);
            BtlCtrl_PlayMotion(rival, 406, 1, 0x999999p-26f);
            BtlCtrl_PlayMotion(lead, 0x181, 1, 0x999999p-26f);
            }
        }
        if (partner >= 0 && rival >= 0) {
            st_face(partner, rival);
            BtlCtrl_PlayMotion(partner, 329, 0, 0x999999p-26f);

        }
        sStBeamLead = lead;
        sStBeamRival = rival;
        sStBeamPartner = partner;
    }
    if (ev->kind == ST_EVENT_MOON && lead >= 0 && rival >= 0) {
        st_face(lead, rival);
        BtlCtrl_PlayMotion(lead, 0x181, 1, 0x999999p-26f);
        BtlCtrl_PlayMotion(rival, 406, 1, 0x999999p-26f);
        sStMoonShooter = lead;
        sStMoonTarget = rival;
    }
    if(ev->counterCast>0&&ev->attackCast>0&&!sStEventAlt){
      int by=Port_StoryCastActor(ev->attackCast-1),back=Port_StoryCastActor(ev->counterCast-1);Vec4 p;
      st_stage_actor(by);st_stage_actor(back);st_face(by,back);st_place_near(by,back,0x900000p-20f,0,0);
      BtlCharApi_GetPos(st_obj(back),&p);p.y-=st_height(back)*5;BtlCtrl_SetPos(back,&p);st_face(by,back);st_face(back,by);
      BtlCtrl_PlayMotion(by,0x106+(ev->attackTech-2)*0x22,1,0xccccccp-27f);
      BtlCtrl_PlayMotion(back,0x106+(ev->counterTech-2)*0x22,1,0xccccccp-27f);
    }
    if(ev->choreo==5&&ev->attackCast>0&&ev->attackTarget>0){
      int by=Port_StoryCastActor(ev->attackCast-1),at=Port_StoryCastActor(ev->attackTarget-1),i;
      if(by>=0&&at>=0){st_scene_admit_speaker(by);st_scene_admit_speaker(at);
      st_place_near(by,at,0xe66666p-23f,0xa66666p-24f,0);st_scene_ground_actor(by);st_face(by,at);st_face(at,by);
      for(i=0;i<stCasts[chapter].count;i++){int a=sStRun.cast[i];if(a>=0&&a!=by&&a!=at&&(sStRun.actors>>a&1u))st_face(a,at);}}
    }

}

static int st_gohan_recoil_owned(int actor){
 return st_chapter()==2&&sStRun.active&&sStEventRun==0&&sStGohanNative&&sStEventHit&&sStGohanRecoil&&actor==sStRun.rival;
}
static void st_gohan_recoil_place(int actor){
 Vec4 p;float t=(sStGohanFrames-25)/0xc80000p-19f;if(!st_gohan_recoil_owned(actor))return;
 if(t<0)t=0;if(t>1)t=1;t=t*t*(0xc00000p-22f-0x800000p-22f*t);p=sStGohanRecoilFrom;
 p.x+=sStGohanRecoilDelta.x*t;p.z+=sStGohanRecoilDelta.z*t;BtlCtrl_SetPos(actor,&p);
}


static void st_event_frame(s32 chapter) {
    const StEvent *ev = &stEvents[chapter].event[sStEventRun];
    s32 kid = (s32)sStEventTo.w, rival = sStRun.rival;
    sStEventFrames++;
    if(sStTailActive&&chapter==2&&sStEventRun==2){st_tail_frame();st_scene_camera();return;}
    if (ev->kind == ST_EVENT_GOHAN && kid >= 0) {
        if(sStTailToGohan&&sStTailActive)st_tail_frame();
        if(sStRun.index<1){
            if(sStGohanNative&&!BtlCtrl_IsMotionPlaying(kid))BtlCtrl_PlayMotion(kid,53,1,0xa3d70ap-27f);
            return;
        }
        if(++sStGohanFrames==1){BtlCtrl_PlayMotion(kid,sStGohanNative?288:0x19,sStGohanNative?0:1,0xccccccp-27f);st_presentation_queue(kid,1u);}
        if (sStGohanFrames <= 25) {
            f32 t = (f32)sStGohanFrames / 25;
            Vec4 p = sStEventFrom;
            p.x += (sStEventTo.x - sStEventFrom.x) * t;
            p.y += (sStEventTo.y - sStEventFrom.y) * t;
            p.z += (sStEventTo.z - sStEventFrom.z) * t;


            {Vec4 root,head,chest;float rh=st_height(rival);
             st_face(kid,rival);BtlCharApi_GetPos(st_obj(kid),&root);
             head=st_scene_face(kid);chest=st_scene_face(rival);chest.y+=rh*0xe147aep-26f;
             sStEventTo.x=chest.x-(head.x-root.x);
             sStEventTo.y=chest.y-(head.y-root.y);
             sStEventTo.z=chest.z-(head.z-root.z);
             p.x=sStEventFrom.x+(sStEventTo.x-sStEventFrom.x)*t;
             p.y=sStEventFrom.y+(sStEventTo.y-sStEventFrom.y)*t;
             p.z=sStEventFrom.z+(sStEventTo.z-sStEventFrom.z)*t;
            }
            p.w = 1;
            BtlCtrl_SetPos(kid, &p);
            st_face(kid, rival);
            {int speaker=sStRun.actor;sStRun.actor=kid;st_scene_camera();sStRun.actor=speaker;}
        }


        if(sStGohanNative&&sStEventHit){int f=sStGohanFrames-25;st_gohan_recoil_place(rival);
          if(f>=0&&f<25)Port_StorySampleMotion(rival,352,f);
          else if(f<143)Port_StorySampleMotion(rival,353,f-25);
          if(f==3)Port_StoryMouthBlood(rival,256);
        }
        if(sStEventHit&&sStGohanFrames==25 +24){


          st_place_near(kid,rival,0xe66666p-23f,0xb33333p-23f,0);st_scene_ground_actor(kid);
          BtlCtrl_PlayMotion(kid,33,0,0xccccccp-27f);
        }
        if(sStEventHit&&sStGohanFrames==25 +44)BtlCtrl_PlayMotion(kid,1,1,0xf5c28fp-27f);
        if(sStEventHit&&sStGohanFrames<25 +24){
          int f=sStGohanFrames-25;Vec4 rot,p,root,head,chest;float h=st_height(rival),t=f/0xc00000p-19f;
          BtlCharApi_GetRot(st_obj(rival),&rot);


          BtlCharApi_GetPos(st_obj(kid),&root);head=st_scene_face(kid);chest=st_scene_face(rival);chest.y+=h*0xe147aep-26f;
          p.x=chest.x-(head.x-root.x);p.y=chest.y-(head.y-root.y);p.z=chest.z-(head.z-root.z);p.w=1;
          p.x+=(Port_sinf(rot.y)*0xa66666p-24f+Port_cosf(rot.y)*0xe66666p-25f)*h*t;
          p.z+=(Port_cosf(rot.y)*0xa66666p-24f-Port_sinf(rot.y)*0xe66666p-25f)*h*t;
          BtlCtrl_SetPos(kid,&p);Port_StorySampleMotion(kid,288,24);
          {int speaker=sStRun.actor;sStRun.actor=kid;st_scene_camera();sStRun.actor=speaker;}
        }
        if(sStEventHit&&sStGohanFrames>=25 +24&&sStGohanFrames<=25 +143){
            Vec4 at=st_scene_face(rival),eye=at,rot;float h=st_height(rival);
            BtlCharApi_GetRot(st_obj(rival),&rot);
            {Vec4 d;if(Port_StoryMouthPose(rival,&at,&d)){eye=at;eye.x+=d.x*h*0xccccccp-25f+Port_cosf(rot.y)*h*0xf5c28fp-27f;eye.y+=d.y*h*0xccccccp-25f;eye.z+=d.z*h*0xccccccp-25f-Port_sinf(rot.y)*h*0xf5c28fp-27f;at.y-=h*0xccccccp-28f;}
             else{eye.x+=Port_sinf(rot.y)*h*0xccccccp-25f;eye.z+=Port_cosf(rot.y)*h*0xccccccp-25f;}}

            st_camera_finish(eye,at,h,rival,3);
        }
        if (sStEventHit && sStGohanFrames == 25 + (sStGohanNative?25:16)) {
            BtlCtrl_PlayMotion(rival, sStGohanNative?353:0xAE, 0, 0xccccccp-27f);
        } else if (sStEventHit && sStGohanFrames == 25 + (sStGohanNative?25:16) + (sStGohanNative?118:46)) {
            BtlCtrl_PlayMotion(rival, 1, 1, 0xccccccp-26f);
        }
        if (sStGohanFrames == 25 && !sStEventHit) {
            sStEventHit = 1;
            if(chapter==2&&sStGohanNative){float dx=sStEventTo.x-sStEventFrom.x,dz=sStEventTo.z-sStEventFrom.z,len=Port_sqrtf(dx*dx+dz*dz),h=st_height(rival);Vec4 rot;
             BtlCharApi_GetPos(st_obj(rival),&sStGohanRecoilFrom);BtlCharApi_GetRot(st_obj(rival),&rot);
             if(len>0x83126ep-33f){dx/=len;dz/=len;}else{dx=-Port_sinf(rot.y);dz=-Port_cosf(rot.y);}
             sStGohanRecoilDelta.x=dx*h*0xc00000p-23f;sStGohanRecoilDelta.y=0;sStGohanRecoilDelta.z=dz*h*0xc00000p-23f;sStGohanRecoilDelta.w=0;sStGohanRecoil=1;
            }
            st_raditz_headbutt_outfit(rival);Port_StoryBodyImpact(rival);
            st_set_hp(rival, st_hp(rival) > 4000 ? st_hp(rival) - 4000 : 1);
            BtlCtrl_PlayMotion(rival, sStGohanNative?352:0xB3, 0, 0xccccccp-28f);

            if(st_direction_on())BtlFacade_ShakeCamera(0x800000p-24f);
            st_presentation_queue(rival,2u|4u);
        }
    } else if (ev->kind == ST_EVENT_BEAM) {
        if (sStBeamLead >= 0 && rival >= 0) {
            BtlCtrl_SetPos(rival, &sStBeamPos);
            BtlCtrl_SetRot(rival, &sStBeamRot);
            if(sStHoldPair){extern void Port_StoryHoldPose(int,int);BtlCtrl_SetPos(sStBeamLead,&sStBeamLeadPos);BtlCtrl_SetRot(sStBeamLead,&sStBeamRot);

                Port_StoryHoldPose(sStBeamLead,287);Port_StoryHoldPose(rival,288);}
            else st_place_near(sStBeamLead, rival, (-0xa3d70ap-25f), 0x0p0f, 0x0p0f);
        }
        (void)0;
    }
    if (ev->kind == ST_EVENT_MOON && sStMoonShooter >= 0) {
        if (sStEventFrames == 30 || (sStEventFrames > 30 && sStRun.actor == sStMoonShooter && sStRun.frames <= 1)) {
            BtlCtrl_PlayMotion(sStMoonShooter, 0x181, 1, 0x999999p-26f);
        }
    }
    if (ev->kind == ST_EVENT_BEAM) {
        if (sStBeamPartner >= 0 && (sStEventFrames == 30 || (sStEventFrames>30 && sStRun.actor==sStBeamPartner && sStRun.frames<=1))) {
            BtlCtrl_PlayMotion(sStBeamPartner, 330, 1, 0x999999p-26f);
            if(sStEventFrames==30&&st_direction_on())BtlFacade_ShakeCamera(0x800000p-23f);
        }
    }
}




static void st_event_effects(s32 chapter, const StEvent *ev, s32 rival) {
    const StCast *c = &stCasts[chapter];
    s32 i,a,formationLead=st_lead_now(chapter);


    int giantHandover=chapter==11&&ev==&stEvents[11].event[11];

    if(chapter==6&&ev==&stEvents[6].event[2]&&!sStArmCut){extern void Port_StoryTienArmOutfit(int);sStArmCut=1;Port_StoryTienArmOutfit(Port_StoryCastActor(0));}
    if(chapter==6&&ev==&stEvents[6].event[5]){extern void Port_StoryNappaOutfit(int);Port_StoryNappaOutfit(Port_StoryCastActor(8));}

    if(chapter==6&&ev==&stEvents[6].event[4])st_wardrobe_queue(Port_StoryCastActor(8));
    if(chapter==11&&ev==&stEvents[11].event[0])st_wardrobe_queue(Port_StoryCastActor(0));
    if(chapter==11&&ev==&stEvents[11].event[1])st_wardrobe_queue(Port_StoryCastActor(4));
    if(chapter==11&&ev==&stEvents[11].event[6]){int v=Port_StoryCastActor(4);if(v>=0)sStTailCut|=1u<<v;}
    if(chapter==11&&ev==&stEvents[11].event[13]){int g=Port_StoryCastActor(1);if(g>=0)sStTailCut|=1u<<g;}
    st_wardrobe_tick();
    if(giantHandover)Port_StoryHandControl(Port_StoryCastActor(2));
    if (!(chapter==11&&ev==&stEvents[11].event[12]) && ev->switchCast >= 0 && ev->switchCast < c->count && (a = Port_StoryCastActor(ev->switchCast)) >= 0) {
        s32 lead = formationLead;
        if (ev->switchToLead && (lead < 0 || lead == a)) {
            s32 j, h; lead = -1;
            for (j = 0; j < c->count && lead < 0; j++) if (!c->actor[j].team && (h = Port_StoryCastActor(j)) >= 0 && h != a) lead = h;
        }
        sStSwitchTeam = ev->switchToLead ? Port_Team(lead >= 0 ? lead : 0) : Port_Team(rival);

        if(chapter==11&&ev==&stEvents[11].event[11])sStSwitchTeam=2;
        sStSwitchActor = a;
    }
    if(chapter==11&&ev==&stEvents[11].event[13]){
      int g=Port_StoryCastActor(1),v=Port_StoryCastActor(4);sStSwitchActor=-1;
      if(g>=0)sStDownActors|=1u<<g;if(v>=0){sStDownActors|=1u<<v;BtlCtrl_PlayMotion(v,0xD5,1,0x0p0f);}
    }
    if (ev->damage > 0 && rival >= 0) {
        st_set_hp(rival, st_hp(rival) > ev->damage ? st_hp(rival) - ev->damage : 1);
        st_presentation_queue(rival, 2u | 4u);
    }
    for (i = 0; i < c->count; i++) {
        a = Port_StoryCastActor(i);
        if (a < 0 || a >= 32) continue;
        if (sStEventAlt) {
            if((ev->removeMask>>i&1u)&&c->actor[i].team==1&&st_hp(a)<=0&&Port_SequencePartner(a)<0){sStGoneActors|=1u<<a;Port_StoryRemoveActor(a);}continue;
        }
        if (ev->removeMask >> i & 1u) {
            sStGoneActors |= 1u << a;
            st_set_hp(a, 0);
            Port_StoryRemoveActor(a);
        } else if (ev->killMask >> i & 1u) {
            sStDownActors |= 1u << a;
            sStGoneActors |= 1u << a;
            if(chapter==6&&(i==0||i==3))sStStillPendingActors|=1u<<a;
            if(chapter==6&&ev==&stEvents[6].event[1]&&i==1&&sStAtkEvent==1&&sStAtkContact&&sStYamchaCaptured&&BtlCtrl_IsInterruptible(a)&&Port_SequencePartner(a)<0){
              float bottom=sStYamchaBottom;Vec4 root=sStYamchaMovieRoot,probe;StgGroundHit hit;TdEvent scar;float h=st_height(a);u32 held;int zone;
              sStYamchaCorpse=1;sStYamchaAnchor=root;sStYamchaRot=sStYamchaMovieRot;{Vec4 center;BtlCharApi_GetNodePos(st_obj(a),3,&center);if(sStYamchaCraterReady){sStYamchaAnchor.x+=sStYamchaCraterCenter.x-center.x;sStYamchaAnchor.z+=sStYamchaCraterCenter.z-center.z;}}
              memset(&scar,0,sizeof(scar));scar.owner=a;scar.fx=1;scar.ax=scar.bx=root.x;scar.az=scar.bz=root.z;
              held=st_scene_geometry_open();probe=sStYamchaCraterCenter;probe.y-=h*0xc00000p-20f+0xc80000p-17f;hit.y=0xffc99ep104f;zone=BtlStage_ProbeGround(-1,&probe,&hit);
              scar.ay=zone>=0&&hit.y>(-0xee6b28p6f)&&hit.y<0xee6b28p6f?hit.y:root.y;scar.r=h*0xe66666p-23f;scar.depth=h*0x999999p-25f;
              if(!sStYamchaCraterReady){Port_TerrainImpact(&scar);sStYamchaCraterReady=1;}


              hit.y=0xffc99ep104f;zone=BtlStage_ProbeGround(-1,&probe,&hit);st_scene_geometry_close(held);
              sStYamchaFloor=zone>=0&&hit.y>(-0xee6b28p6f)&&hit.y<0xee6b28p6f?hit.y:scar.ay;sStYamchaAnchor.y=sStYamchaFloor-(bottom-root.y);
              BtlCtrl_SetPos(a,&sStYamchaAnchor);
            }else Port_StoryBeamVictim(a, rival >= 0 && rival != a ? rival : Port_StoryCastActor(0), st_hp(a));
            if (st_hp(a) > 0) st_set_hp(a, 0);
        }
    }
    for (i = 0; i < c->count; i++) {
        a = Port_StoryCastActor(i);
        if (a < 0 || a >= 32) continue;
        if (ev->exitMask >> i & 1u) Port_StoryExitActor(a, st_hp(a));
    }
    {
        s32 n = 0, lead = formationLead;
        for (i = 0; i < c->count; i++) {
            a = Port_StoryCastActor(i);
            if (a < 0 || a >= 32 || !(ev->enterMask >> i & 1u)) continue;
            Port_StoryEnterActor(a);
            n++;
            if (c->actor[i].team == 1 && rival >= 0 && !(sStGoneActors>>rival&1u) && a != rival) st_place_near(a, rival, (-0xccccccp-24f), 0x999999p-23f * n, 0x0p0f);
            else if (lead >= 0 && a != lead) st_place_near(a, lead, (-0x800000p-23f), (n & 1 ? 0x999999p-23f : (-0x999999p-23f)) * ((n + 1) / 2), 0x0p0f);
        }
    }
    if (ev->refill && rival >= 0 && !(sStGoneActors >> rival & 1u)) {
        Port_StoryReviveActor(rival, (s32)BtlCharApi_GetHpMax(st_obj(rival)));
    }
    if (!giantHandover && ev->handTo > 0 && ev->handTo <= c->count && (a = Port_StoryCastActor(ev->handTo - 1)) >= 0) {
        Port_StoryHandControl(a);
    }
    if (ST_Phased(chapter) && !ev->canon && !ev->refill && rival >= 0 && !(sStGoneActors >> rival & 1u) && st_hp(rival) <= 0) {


        const StEvents *evs = &stEvents[chapter];
        s32 k = (s32)(ev - evs->event) + 1, pct = 25, mx = (s32)BtlCharApi_GetHpMax(st_obj(rival));
        if (k < evs->count && evs->event[k].trigger == ST_TRIG_RIVAL_PCT) pct = evs->event[k].threshold + 5;
        if (pct > 100) pct = 100;
        Port_StoryReviveActor(rival, (s32)((long long)mx * pct / 100));
    }
    if (ev->canon && st_event_before(chapter,(s32)(ev-stEvents[chapter].event))>=ev->lineCount) {
        BattleResult_Set(1, 1);
    }
}


static int sStAttackDown[16];
static void st_attack_admit_down(int actor){
 if(actor>=0&&actor<16&&!Port_StorySceneParked(actor)&&st_hp(actor)<=0){
  sStAttackDown[actor]=1;Port_StoryReviveActor(actor,1);
 }
}
static void st_attack_restore_down(void){int i;for(i=0;i<16;i++)if(sStAttackDown[i]){st_set_hp(i,0);sStAttackDown[i]=0;}}
static void st_attack_begin(s32 chapter, s32 k, s32 rival) {
    if(chapter==6&&k==1){sStYamchaCaptured=0;sStYamchaCraterReady=0;}
    const StEvent *ev = &stEvents[chapter].event[k];
    sStAttackPlacement=0;
    sStAtkEvent = k;
    sStAtkBy = Port_StoryCastActor(chapter==11&&k==4?4:ev->attackCast-1);
    sStAtkAt = chapter==11&&k==4?Port_StoryCastActor(0):ev->attackTarget > 0 ? Port_StoryCastActor(ev->attackTarget - 1) : rival;
    sStAtkBack = ev->counterCast > 0 ? Port_StoryCastActor(ev->counterCast - 1) : -1;
    sStAtkFrames = 1;sStAtkContact=sStAtkLost=0;sStAtkRetry=0;sStShieldWait=0;sStAtkRival=rival;sStPairChargeReady=0;
    memset(sStAttackDown,0,sizeof(sStAttackDown));
    st_attack_admit_down(sStAtkBy);
    sStAtkHp = st_hp(sStAtkAt);
    {int i,a;for(i=0;i<stCasts[chapter].count;i++){a=Port_StoryCastActor(i);
      if(a<0||Port_StorySceneParked(a)||(sStGoneActors>>a&1u))continue;
      st_stage_actor(a);if(a!=sStAtkBy&&a!=sStAtkAt&&a!=sStAtkBack)BtlCtrl_PlayMotion(a,0,1,0xccccccp-27f);}}
    BtlCtrl_StopMotion(sStAtkBy);BtlCtrl_StopMotion(sStAtkAt);


    if(chapter==0||(chapter==11&&(k==6||k==13))){
      st_reset_attack_origin(sStAtkAt);st_reset_attack_origin(sStAtkBy);
    }
    if(chapter==6){
      st_stage_actor(sStAtkAt);st_scene_ground_actor(sStAtkAt);
      if(k==8){
        st_stage_actor(sStAtkBy);st_scene_ground_actor(sStAtkBy);
        st_face(sStAtkBy,sStAtkAt);st_place_near(sStAtkAt,sStAtkBy,0xe00000p-21f,0x800000p-22f,0);st_scene_ground_actor(sStAtkAt);
      }
    }
    if(sStAtkBack>=0)BtlCtrl_StopMotion(sStAtkBack);
    if(sStAtkBy>=0&&sStAtkAt>=0){st_face(sStAtkBy,sStAtkAt);
      st_place_near(sStAtkBy,sStAtkAt,ev->counterCast>0?0x8c0000p-18f:0xc00000p-23f,0,ev->counterCast>0?0x0p0f:0);
      st_face(sStAtkBy,sStAtkAt);st_face(sStAtkAt,sStAtkBy);}
    if(chapter==0||chapter==6){st_scene_ground_actor(sStAtkBy);st_scene_ground_actor(sStAtkAt);if(chapter==0){Port_StoryCommitSampledRoot(sStAtkBy);Port_StoryCommitSampledRoot(sStAtkAt);}}
    if(sStAtkBack>=0){Vec4 q;BtlCharApi_GetPos(st_obj(sStAtkBack),&q);q.y-=st_height(sStAtkBack)*5;BtlCtrl_SetPos(sStAtkBack,&q);st_face(sStAtkBack,sStAtkBy);st_face(sStAtkBy,sStAtkBack);}
    if(sStAtkBy<0||sStAtkAt<0){sStAtkFrames=0;st_attack_restore_down();Port_Dbg3("story authored attack missing participant",chapter,k,0,0);BattleResult_Set(2,1);return;}

    if(chapter==6&&k==7){
      st_stage_actor(sStAtkAt);if(sStKienDone){BtlCtrl_SetPos(sStAtkAt,&ksPos[4]);BtlCtrl_SetRot(sStAtkAt,&ksRot[4]);Port_StoryCommitSampledRoot(sStAtkAt);}st_scene_ground_actor(sStAtkAt);Port_StoryCommitSampledRoot(sStAtkAt);BtlCharApi_GetPos(st_obj(sStAtkAt),&sStShieldGohanAnchor);
      st_place_near(sStAtkBy,sStAtkAt,0xa00000p-20f,0,0);st_scene_ground_actor(sStAtkBy);st_face(sStAtkAt,sStAtkBy);st_face(sStAtkBy,sStAtkAt);
    }
    {
        const StCast *c = &stCasts[chapter];
        s32 i, a;
        for (i = 0; i < c->count; i++) {
            a = Port_StoryCastActor(i);
            if (a < 0 || a == sStAtkBy || a == sStAtkAt || !(ev->killMask >> i & 1u) || ev->attackTech < 0) continue;
            st_face(sStAtkAt, sStAtkBy);
            st_place_near(a, sStAtkAt, chapter==6&&k==7?0xe66666p-23f:0xb33333p-24f, 0x0p0f, 0x0p0f);
            st_face(a, sStAtkBy);
            st_scene_ground_actor(a);st_attack_admit_down(a);BtlCtrl_PlayMotion(a,0x181,1,0xccccccp-27f);
            sStAtkAt=a;
            break;
        }
    }
    if(chapter==6&&k==7){Vec4 at,eye,go,by;int g=Port_StoryCastActor(4);float h=st_height(sStAtkAt),dx,dz,len;
      BtlCharApi_GetPos(st_obj(g),&go);BtlCharApi_GetPos(st_obj(sStAtkBy),&by);
      dx=by.x-go.x;dz=by.z-go.z;len=Port_sqrtf(dx*dx+dz*dz);if(len<0xa3d70ap-30f){dx=0;dz=1;len=1;}dx/=len;dz/=len;
      eye=go;eye.x+=(-dx*0xd99999p-23f+dz*0xb33333p-24f)*h;eye.z+=(-dz*0xd99999p-23f-dx*0xb33333p-24f)*h;eye.y-=h*0x999999p-23f;
      BtlCharApi_GetPos(st_obj(sStAtkAt),&at);at.y-=h*0x999999p-24f;
      st_camera_finish(eye,at,h,g,5);
    }
    if(chapter==6&&k==0){
      Port_StoryEnterActor(sStAtkBy);st_place_near(sStAtkBy,sStAtkAt,(-0xa00000p-22f),0x8cccccp-24f,0);st_scene_ground_actor(sStAtkBy);st_face(sStAtkBy,sStAtkAt);st_face(sStAtkAt,sStAtkBy);
      BtlCharApi_GetPos(st_obj(sStAtkBy),&sStFireBy);BtlCharApi_GetPos(st_obj(sStAtkAt),&sStFireAt);BtlCharApi_GetRot(st_obj(sStAtkBy),&sStFireRot);
      {int i;float h=st_height(sStAtkBy),dx=sStFireAt.x-sStFireBy.x,dz=sStFireAt.z-sStFireBy.z,len=Port_sqrtf(dx*dx+dz*dz);if(len>0xa3d70ap-30f){dx/=len;dz/=len;for(i=0;i<6;i++){int a=Port_StoryCastActor(i);Vec4 p=sStFireAt;st_scene_take(a,1);p.x+=(dx*0x999999p-22f+dz*(i*0xe66666p-24f+0xccccccp-25f))*h;p.z+=(dz*0x999999p-22f-dx*(i*0xe66666p-24f+0xccccccp-25f))*h;BtlCtrl_SetPos(a,&p);st_scene_ground_actor(a);BtlCharApi_GetPos(st_obj(a),&sStFireGroup[i]);sStFireGroupFloor[i]=sStFireGroup[i].y;st_face(a,sStAtkAt);BtlCharApi_GetRot(st_obj(a),&sStFireGroupRot[i]);sStEventShow|=1u<<i;}}}
      Battle_GetWork()->flags|=0x200;return;
    }
    if(ev->choreo==5){


      if(st_hp(sStAtkAt)<=0)Port_StoryReviveActor(sStAtkAt,1);
      Port_StoryEnterActor(sStAtkBy);st_place_near(sStAtkBy,sStAtkAt,(-0xc00000p-23f),0x800000p-24f,0);st_scene_ground_actor(sStAtkBy);st_scene_ground_actor(sStAtkAt);
      if(chapter==6)st_scene_flat_pair(sStAtkBy,sStAtkAt,0xa66666p-23f);
      {extern void Port_StoryHoldPose(int,int);Port_StoryHoldPose(sStAtkAt,chapter==6&&sStAtkAt==sStRun.cast[3]&&ev==&stEvents[6].event[7]?284:0x181);}
      {Vec4 by,at,eye,rot;float h=st_height(sStAtkBy);
       BtlCharApi_GetPos(st_obj(sStAtkBy),&by);BtlCharApi_GetPos(st_obj(sStAtkAt),&at);BtlCharApi_GetRot(st_obj(sStAtkBy),&rot);
       at.x=(at.x+by.x)*0x800000p-24f;at.z=(at.z+by.z)*0x800000p-24f;at.y-=h*0x999999p-24f;
       eye=by;eye.x+=Port_sinf(rot.y+0x933333p-23f)*h*0xe00000p-22f;eye.z+=Port_cosf(rot.y+0x933333p-23f)*h*0xe00000p-22f;eye.y-=h*0x999999p-23f;
       st_camera_finish(eye,at,h,sStAtkBy,5);}

    }
    st_face(sStAtkBy, sStAtkAt);
    gPortTarget[sStAtkBy] = sStAtkAt;
    sStAtkFired = sStAtkFree = 0;
    if(chapter==11&&k==4){
      st_stage_actor(sStAtkBy);st_scene_ground_actor(sStAtkBy);st_scene_ground_actor(sStAtkAt);
      BtlCtrl_StopMotion(sStAtkAt);Port_StoryGrantForm(sStAtkAt,0);BtlCtrl_Transform(sStAtkAt,0);
      sStFormActor=sStAtkAt;sStFormTarget=0;sStFormWait=0;
      BtlCtrl_PlayMotion(sStAtkBy,0x96,1,0xccccccp-27f);
      return;
    }
    if (ev->choreo == 4) {
        s32 helper = sStAtkBy, i;
        Vec4 a = {0, 0, 0, 1}, b = {0, 0, 0, 1}, g;
        f32 dx, dz, len, h = st_height(sStAtkAt);
        sStSbThrower = sStAtkBy;sStSbSteered = 0;sStSbLine = sStSbLineFrames = sStSbImpactFrames = 0;sStSbBest = 0xc9f2c9p76f;sStSbPrev.w = 0x0p0f;
        sStSbGohan = -1;
        for (i = 0; i < stCasts[chapter].count; i++)
            if (!strcmp(stCasts[chapter].actor[i].name, "Gohan")) sStSbGohan = Port_StoryCastActor(i);
        if (helper < 0 || sStSbGohan < 0) { sStAtkFrames = 0; Port_Dbg3("story spirit bomb missing helper", chapter, k, 0, 0); BattleResult_Set(2, 1); return; }
        st_face(sStSbThrower, sStAtkAt);
        st_face(helper, sStAtkAt);
        BtlCharApi_GetPos(st_obj(sStSbThrower), &a);
        BtlCharApi_GetPos(st_obj(sStAtkAt), &b);
        dx = b.x - a.x; dz = b.z - a.z; len = Port_sqrtf(dx * dx + dz * dz);
        if (len < 0xa3d70ap-30f) { dx = 0x0p0f; dz = 0x800000p-23f; len = 0x800000p-23f; }



        a=b;a.x-=dx/len*h*0xe00000p-21f;a.z-=dz/len*h*0xe00000p-21f;
        g=b;g.x+=dx/len*h*0xe00000p-21f;g.z+=dz/len*h*0xe00000p-21f;
        BtlCtrl_SetPos(sStSbThrower,&a);BtlCtrl_SetPos(sStSbGohan,&g);
        st_scene_ground_actor(sStSbThrower);st_scene_ground_actor(sStSbGohan);st_scene_ground_actor(sStAtkAt);
        BtlCharApi_GetPos(st_obj(sStSbThrower),&a);BtlCharApi_GetPos(st_obj(sStSbGohan),&g);BtlCharApi_GetPos(st_obj(sStAtkAt),&b);

        BtlCtrl_SetPos(sStSbThrower,&a);BtlCtrl_SetPos(sStAtkAt,&b);BtlCtrl_SetPos(sStSbGohan,&g);
        sStSbDodgePos=b;sStSbDodgePos.x+=dz/len*h*0xc00000p-22f;sStSbDodgePos.z-=dx/len*h*0xc00000p-22f;
        st_face(sStSbThrower,sStAtkAt);
        st_face(sStSbGohan, sStAtkAt);
        sStAtkBy = helper;
        gPortTarget[helper] = sStAtkAt;
        sStSbStage = 0; sStSbDodge = -1; sStSbFlip = sStSbSeen = 0;
        BtlCtrl_PlayMotion(sStSbThrower, 0x181, 1, 0x999999p-26f);
        return;
    }
    if (ev->choreo == 6) { Battle_GetWork()->flags|=0x200;
        st_face(sStAtkBy, sStAtkAt);
        st_place_near(sStAtkAt, sStAtkBy, 0x999999p-24f, 0x0p0f, 0x0p0f);
        st_face(sStAtkAt, sStAtkBy);
        st_face(sStAtkBy, sStAtkAt);
        sStClashSeen = 0;
        BtlCtrl_PlayMotion(sStAtkBy,0x19,1,0xccccccp-27f);
        BtlCtrl_PlayMotion(sStAtkAt,0x19,1,0xccccccp-27f);
        st_presentation_queue(sStAtkBy, 1u);
        return;
    }
    if(ev->choreo==3){
      st_scene_ground_actor(sStAtkAt);BtlCharApi_GetPos(st_obj(sStAtkAt),&sStTransferAnchor);
      BtlCtrl_PlayMotion(sStAtkAt,0xD5,1,0xccccccp-27f);
      st_scene_ground_actor(sStAtkBy);
    }
    if (ev->choreo == 1 || ev->choreo == 2 || ev->choreo == 3) {
        if (ev->choreo == 2) {
            st_scene_take(sStAtkBy, 1);
            st_place_near(sStAtkBy, sStAtkAt, (-0xe66666p-24f), 0x800000p-25f, 0x8f5c28p-25f);
            st_face(sStAtkBy, sStAtkAt);
        }
        if(chapter==6&&k==3&&sStChaoPair){
          sStChaoPair=0;sStAtkFired=1;BtlCtrl_StopMotion(sStAtkAt);
          {extern void Port_StoryReleaseActor(int);Port_StoryReleaseActor(sStAtkAt);}
          sStAtkContact=0;sStAtkFrames=1;
          if(!Port_StoryUseTechnique(sStAtkBy,ev->attackTech)){sStAtkFrames=0;Port_Dbg3("story technique admission failed",chapter,k,0,0);BattleResult_Set(2,1);}
          return;
        }
        BtlCtrl_PlayMotion(sStAtkBy, 0x19, 1, 0xccccccp-27f);
        st_presentation_queue(sStAtkBy, 1u);
        return;
    }

    if (ev->attackTech >= 0) {




        if(ev->counterCast<=0&&(ev->choreo==0||ev->choreo==5)){
          BtlCharApi_GetPos(st_obj(sStAtkAt),&sStAttackPos[0]);BtlCharApi_GetRot(st_obj(sStAtkAt),&sStAttackRot[0]);
          BtlCharApi_GetPos(st_obj(sStAtkBy),&sStAttackPos[1]);BtlCharApi_GetRot(st_obj(sStAtkBy),&sStAttackRot[1]);
          sStAttackPlacement=1|((chapter==0||ev->choreo==5)?2:0);
        }
        if(!Port_StoryUseTechnique(sStAtkBy,st_attack_slot(chapter,k))){sStAtkFrames=0;st_attack_restore_down();Port_Dbg3("story technique admission failed",chapter,k,0,0);BattleResult_Set(2,1);return;}
    } else {
        BtlCtrl_PlayMotion(sStAtkBy, 0x19, 1, 0xccccccp-27f);
        st_presentation_queue(sStAtkBy, 1u);
    }
    if (sStAtkBack >= 0) {
        st_face(sStAtkBack, sStAtkBy);
        gPortTarget[sStAtkBack] = sStAtkBy;
        Port_StoryUseTechnique(sStAtkBack, ev->counterTech);
    }
}


static void st_point_near(s32 anchor, f32 forward, f32 right, f32 up, Vec4 *p) {
    Vec4 facing = {0, 0, 0, 1};
    f32 h = st_height(anchor);
    BtlCharApi_GetPos(st_obj(anchor), p);
    BtlCharApi_GetRot(st_obj(anchor), &facing);
    p->x += Port_sinf(facing.y) * forward * h + Port_cosf(facing.y) * right * h;
    p->z += Port_cosf(facing.y) * forward * h - Port_sinf(facing.y) * right * h;
    p->y -= up * h;
}

static f32 st_dist(const Vec4 *a, const Vec4 *b) {
    f32 dx = a->x - b->x, dy = a->y - b->y, dz = a->z - b->z;
    return Port_sqrtf(dx * dx + dy * dy + dz * dz);
}


static void st_move_toward(s32 actor, const Vec4 *to, f32 share) {
    Vec4 a = {0, 0, 0, 1};
    BtlCharApi_GetPos(st_obj(actor), &a);
    a.x += (to->x - a.x) * share; a.y += (to->y - a.y) * share; a.z += (to->z - a.z) * share;
    BtlCtrl_SetPos(actor, &a);
}


static int st_sb_return_ready(void){
    int total=st_frames(stEvents[11].event[10].line[3].text[0])+8;
    return sStSbLine>3||(sStSbLine==3&&sStSbLineFrames<=total/2);
}



static void st_attack_done(s32,const StEvent*);
enum {
    ST_APE_FALL_FRAMES = 40, ST_CH9_KIENZAN_CUT = 38,
    ST_CH9_CRUSH_BRACE = 33, ST_CH9_CRUSH_SETTLE = 54, ST_CH9_APE_IMPACT_HOLD = 23
};
static void st_tail_base(int,Vec4*);
static void st_vnode(int,int,Vec4*);

static float st_ch9_tail_yaw(int ape,const Vec4 *tail){
    Vec4 hip,rot;
    st_vnode(ape,3,&hip);
    if(st_finite_pos(&hip)&&hypotf(tail->x-hip.x,tail->z-hip.z)>0xa3d70ap-30f)
        return Port_atan2f(tail->x-hip.x,tail->z-hip.z);
    BtlCharApi_GetRot(st_obj(ape),&rot);
    return rot.y+0xc90fdap-22f;
}

static void st_ch9_tail_blood(int ape){
    Vec4 stump,dir;
    float yaw,h=st_height(ape);
    extern void Port_Fx_SetTint(int,int,int);
    extern void Port_Fx_WorldWoundSpit(const Vec4*,const Vec4*,int);
    st_tail_base(ape,&stump);
    if(!st_finite_pos(&stump))return;
    yaw=st_ch9_tail_yaw(ape,&stump);
    dir=(Vec4){Port_sinf(yaw),(-0xccccccp-25f),Port_cosf(yaw),BtlCharApi_GetGroundY(st_obj(ape))};
    Port_Fx_SetTint(190,12,12);
    Port_Fx_WorldWoundSpit(&stump,&dir,(int)(h*0xaa0000p-16f));
    dir.x=Port_sinf(yaw+0xb33333p-24f);dir.z=Port_cosf(yaw+0xb33333p-24f);dir.y=(-0xb851ebp-24f);
    Port_Fx_WorldWoundSpit(&stump,&dir,(int)(h*0xe60000p-17f));
}

static void st_ch9_sword_cut(int f){
    Vec4 tail,p,rot={0,0,0,1},at,eye,hand;
    int by=sStAtkBy,ape=sStAtkAt;
    float h=st_height(by),yaw,t;
    st_tail_base(ape,&tail);
    yaw=st_ch9_tail_yaw(ape,&tail);
    p=tail;
    p.x+=(Port_cosf(yaw)*0xd99999p-24f+Port_sinf(yaw)*0x9eb851p-24f)*h;
    p.z+=(Port_cosf(yaw)*0x9eb851p-24f-Port_sinf(yaw)*0xd99999p-24f)*h;
    p.y+=h*0xa3d70ap-25f;
    rot.y=Port_atan2f(tail.x-p.x,tail.z-p.z);
    BtlCtrl_SetPos(by,&p);BtlCtrl_SetRot(by,&rot);Port_StoryCommitSampledRoot(by);
    if(f==2)BtlCtrl_PlayMotion(by,0x3B,0,0xccccccp-27f);
    if(f>=18 -6){
        BtlCharApi_GetNodePos(st_obj(by),0x23,&hand);
        t=(f-18 +6)/0xc00000p-21f;
        if(st_finite_pos(&hand)&&st_dist(&hand,&tail)<0x8cccccp-22f*h)
            st_move_toward(by,&(Vec4){p.x+(tail.x-hand.x)*t,p.y+(tail.y-hand.y)*t,p.z+(tail.z-hand.z)*t,1},0x800000p-23f);
    }
    at=tail;at.y+=h*0xccccccp-27f;
    eye=at;eye.x+=(Port_cosf(yaw)*0x999999p-23f+Port_sinf(yaw)*0xb99999p-22f)*h;
    eye.z+=(Port_cosf(yaw)*0xb99999p-22f-Port_sinf(yaw)*0x999999p-23f)*h;
    eye.y-=h*0xa66666p-24f;
    sStCamDrift=0;st_camera_finish(eye,at,h,by,3);
}

static void st_ch9_kienzan_cut(int f,int draw){
    int by=sStAtkBy,ape=sStAtkAt,krillin=Port_StoryCastActor(2);
    Vec4 tail,rot={0,0,0,1},hand,p,at,eye;
    float h=st_height(by),yaw,t;
    extern int Port_StoryKienzanArm(int,int,float),Port_StoryNativeDiscPlace(int,const Vec4*,float,int);
    extern int Port_StoryDiscPalette(int);
    st_tail_base(ape,&tail);
    if(!draw){
        yaw=st_ch9_tail_yaw(ape,&tail);
        p=tail;p.x+=(Port_cosf(yaw)*0xa00000p-23f+Port_sinf(yaw)*0xe66666p-23f)*h;
        p.z+=(Port_cosf(yaw)*0xe66666p-23f-Port_sinf(yaw)*0xa00000p-23f)*h;
        p.y+=h*0xc7ae14p-24f;
        rot.y=Port_atan2f(tail.x-p.x,tail.z-p.z);
        BtlCtrl_SetPos(by,&p);BtlCtrl_SetRot(by,&rot);Port_StoryCommitSampledRoot(by);
        sStAttackPlacement=2;
        sStAttackPos[1]=p;sStAttackRot[1]=rot;
        at=p;at.x+=(tail.x-at.x)*0xf5c28fp-26f;at.z+=(tail.z-at.z)*0xf5c28fp-26f;at.y-=h*0xc7ae14p-24f;
        eye=at;
        eye.x+=(Port_cosf(yaw)*0xa99999p-22f+Port_sinf(yaw)*0xd99999p-24f)*h;
        eye.z+=(Port_cosf(yaw)*0xd99999p-24f-Port_sinf(yaw)*0xa99999p-22f)*h;
        eye.y-=h*0x851eb8p-26f;sStCamDrift=0;st_camera_finish(eye,at,h,by,5);
        return;
    }
    if(krillin<0)return;
    t=f/0xa00000p-20f;if(t>0x800000p-23f)t=0x800000p-23f;
    if(!Port_StoryKienzanArm(st_obj(by),st_obj(krillin),t*t*(0xc00000p-22f-0x800000p-22f*t)))return;
    BtlCharApi_GetNodePos(st_obj(by),21,&hand);hand.y-=h*0xa3d70ap-26f;
    t=(f-(ST_CH9_KIENZAN_CUT-12))/0xc00000p-20f;if(t<0)t=0;if(t>1)t=1;
    p=as_lerp(hand,tail,t);
    Port_StoryNativeDiscPlace(st_obj(by),&p,0xb33333p-25f,Port_StoryDiscPalette(krillin));
}

int Port_StoryCh9QuietRevert(int obj){
    return st_chapter()==11&&sStAtkFrames>=ST_CH9_KIENZAN_CUT+ST_APE_FALL_FRAMES&&
        sStAtkEvent==13&&sStAtkAt>=0&&obj==st_obj(sStAtkAt);
}


static void st_sample_ape_fall(int actor,int age,const Vec4 *floor,const Vec4 *facing,Vec4 *pos,Vec4 *rot){
    float pitch=age/0xe00000p-19f,drop=age/(float)ST_APE_FALL_FRAMES;
    if(pitch>0x800000p-23f)pitch=0x800000p-23f;
    if(drop>0x800000p-23f)drop=0x800000p-23f;
    pitch=pitch*pitch*(0xc00000p-22f-0x800000p-22f*pitch);
    *pos=*floor;*rot=*facing;
    rot->x=-0x999999p-23f*(0x800000p-23f-pitch);
    pos->y-=st_height(actor)*0xccccccp-25f*(0x800000p-23f-drop*drop);
    Port_StorySampleMotionQ8(actor,199,(age>ST_APE_FALL_FRAMES?ST_APE_FALL_FRAMES:age)*128);
    BtlCtrl_SetPos(actor,pos);BtlCtrl_SetRot(actor,rot);
}

static void st_ch9_tail_fall(int age,int crush){
    int ape=sStAtkAt,cutter=sStAtkBy;
    float h=st_height(ape),yaw,dolly=0x0p0f,distance;
    Vec4 at,eye;
    if(age==0){
        sStCh9CrushDrop=0x0p0f;
        st_scene_ground_actor(ape);
        Port_StoryCommitSampledRoot(ape);
        BtlCharApi_GetPos(st_obj(ape),&sStCh9ApeFloor);
        BtlCharApi_GetRot(st_obj(ape),&sStCh9ApeFacing);
        sStCh9ApeFacing.x=sStCh9ApeFacing.z=0;
        sStAttackPlacement=1;
        if(crush){
            Vec4 head,mark;
            float facing=sStCh9ApeFacing.y,vh=st_height(cutter);


            st_sample_ape_fall(ape,ST_APE_FALL_FRAMES,&sStCh9ApeFloor,&sStCh9ApeFacing,
                &sStAttackPos[0],&sStAttackRot[0]);
            Port_StoryCommitSampledRoot(ape);
            head=sStCh9ApeFloor;st_vnode(ape,0x2E,&head);
            st_place_near(cutter,ape,0x8a3d70p-24f,0x8f5c28p-26f,0);
            Port_StoryCommitSampledRoot(cutter);
            if(st_finite_pos(&head)&&st_dist(&head,&sStCh9ApeFloor)<h*0x800000p-22f){
                mark=head;
                mark.x+=Port_cosf(facing)*vh*0x851eb8p-25f;
                mark.z-=Port_sinf(facing)*vh*0x851eb8p-25f;
                mark.y=sStCh9ApeFloor.y;
                BtlCtrl_SetPos(cutter,&mark);
                Port_StoryCommitSampledRoot(cutter);
            }
            st_scene_ground_actor(cutter);
            Port_StoryCommitSampledRoot(cutter);
            st_face(cutter,ape);
            Port_StoryCommitSampledRoot(cutter);
            BtlCharApi_GetPos(st_obj(cutter),&sStAttackPos[1]);
            BtlCharApi_GetRot(st_obj(cutter),&sStAttackRot[1]);
            if(st_finite_pos(&head)&&st_dist(&head,&sStCh9ApeFloor)<h*0x800000p-22f){
                float dy=sStAttackPos[1].y-vh*0x8cccccp-24f-(head.y+h*0xb851ebp-27f);

                if(dy>0)sStCh9CrushDrop=dy<h*0xb851ebp-28f?dy:h*0xb851ebp-28f;
            }
            sStAttackPlacement|=2;
        }
    }
    st_sample_ape_fall(ape,age,&sStCh9ApeFloor,&sStCh9ApeFacing,&sStAttackPos[0],&sStAttackRot[0]);
    if(crush&&age>26){
        float drop=(age-26)/(float)(ST_APE_FALL_FRAMES-26);
        if(drop>1)drop=1;
        sStAttackPos[0].y+=sStCh9CrushDrop*drop*drop*(0xc00000p-22f-0x800000p-22f*drop);
        BtlCtrl_SetPos(ape,&sStAttackPos[0]);
    }
    if(age<5){
        BtlFacade_SetFixedCamera(&sStRun.exitEye,&sStRun.exitRot);
        return;
    }
    at=sStCh9ApeFloor;
    yaw=sStCh9ApeFacing.y;
    if(crush){
        dolly=(age-23)/0xa00000p-19f;if(dolly<0)dolly=0;if(dolly>1)dolly=1;
        dolly=dolly*dolly*(0xc00000p-22f-0x800000p-22f*dolly);
        at=as_lerp(at,sStAttackPos[1],0x800000p-24f+0x800000p-24f*dolly);
    }
    at.y-=crush?h*0xa3d70ap-25f*(0x800000p-23f-dolly)+st_height(cutter)*0x800000p-24f*dolly:h*0xf0a3d7p-25f;
    eye=at;
    distance=h*(crush?0xbd70a3p-23f-0xfd70a3p-24f*dolly:0xf33333p-23f);
    yaw+=0xb0a3d7p-23f-0xfae147p-24f*dolly;
    eye.x+=Port_sinf(yaw)*distance;
    eye.z+=Port_cosf(yaw)*distance;
    eye.y-=h*(0xb851ebp-26f-0xb851ebp-28f*dolly);
    sStCamDrift=0;
    st_camera_finish(eye,at,crush?st_height(cutter):h,crush?cutter:ape,5);
}

static void st_ch9_crush_pose(int age){
    int actor=sStAtkBy;
    int recoil=age<ST_APE_FALL_FRAMES;
    int start=recoil?ST_CH9_CRUSH_BRACE:ST_APE_FALL_FRAMES;
    int end=recoil?ST_APE_FALL_FRAMES:ST_CH9_CRUSH_SETTLE;
    float t=(age-start)/(float)(end-start);
    Vec4 pos=sStAttackPos[1],rot=sStAttackRot[1];
    void *obj=BtlObj_Get(st_obj(actor));
    extern void Port_StoryBlendSampledPose(void*,int,int);
    if(age==start)Port_StoryBlendSampledPose(obj,1,4096);
    if(t>1)t=1;
    if(!recoil){
        float slide=st_height(actor)*0x8f5c28p-25f*t*(0x800000p-22f-t);
        pos.x-=Port_sinf(rot.y)*slide;
        pos.z-=Port_cosf(rot.y)*slide;
    }
    BtlCtrl_SetPos(actor,&pos);BtlCtrl_SetRot(actor,&rot);
    Port_StorySampleMotion(actor,recoil?0xB3:0xD5,recoil?(age-start)*2:0);
    Port_StoryBlendSampledPose(obj,0,(int)(4096*(0x800000p-23f-t)));
    Port_StoryCommitSampledRoot(actor);
    st_ch5_ground_pose(actor,pos.y);
    if(age==ST_APE_FALL_FRAMES){
        Vec4 head=sStAttackPos[0],torso=pos;
        float dx,dz,dy;
        st_vnode(sStAtkAt,0x2E,&head);
        BtlCharApi_GetNodePos(st_obj(actor),17,&torso);
        dx=head.x-torso.x;dz=head.z-torso.z;
        dy=head.y+st_height(sStAtkAt)*0xb851ebp-27f-torso.y;
        if(st_finite_pos(&head)&&st_finite_pos(&torso))
            Port_Dbg3("story CH9 head contact gap x10",(int)(Port_sqrtf(dx*dx+dz*dz)*0xa00000p-20f),
                (int)(dy*0xa00000p-20f),(int)(st_height(actor)*0xa00000p-20f),(int)(sStCh9CrushDrop*0xa00000p-20f));
    }
}

static s32 st_choreo_update(s32 chapter, const StEvent *ev, s32 f) {
    if(chapter==6&&sStAtkEvent==0){
      extern void Port_StoryExplosion(int,float);Vec4 at=sStFireAt,eye;float h=st_height(sStAtkAt),yaw=sStFireRot.y;
      st_ch8_fireworks_pose(sStAtkBy);if(f<58)st_ch8_fireworks_pose(sStAtkAt);
      if(f<35||f>=86){Vec4 head,hand,front={0,0,1,0},mouth;float vh=st_height(sStAtkBy);BtlCharApi_GetNodePos(st_obj(sStAtkBy),0x2E,&head);BtlCharApi_GetNodePos(st_obj(sStAtkBy),0x15,&hand);Port_StoryMouthPose(sStAtkBy,&mouth,&front);at=head;at.x=(head.x+hand.x)*0x800000p-24f;at.y=(head.y+hand.y)*0x800000p-24f;at.z=(head.z+hand.z)*0x800000p-24f;eye=at;eye.x+=Port_sinf(yaw+0x8cccccp-23f)*vh*0xc00000p-24f;eye.z+=Port_cosf(yaw+0x8cccccp-23f)*vh*0xc00000p-24f;eye.y-=vh*0xf5c28fp-28f;sStCamDrift=0;st_camera_finish(eye,at,vh,sStAtkBy,3);}
      else{float vh=st_height(sStAtkBy);at.x+=Port_cosf(yaw)*vh*0xd99999p-24f;at.z-=Port_sinf(yaw)*vh*0xd99999p-24f;at.y-=h*0x999999p-24f;eye=sStFireBy;eye.x-=Port_sinf(yaw)*vh*0xccccccp-23f;eye.z-=Port_cosf(yaw)*vh*0xccccccp-23f;eye.x+=Port_cosf(yaw)*vh*0xb33333p-23f;eye.z-=Port_sinf(yaw)*vh*0xb33333p-23f;eye.y-=vh*0xd99999p-24f;if(f>=58&&f<78){float q=(78-f)/0xa00000p-19f;eye.x+=Port_sinf(f*0xacccccp-22f)*vh*0xb851ebp-28f*q;eye.y+=Port_cosf(f*0xc66666p-22f)*vh*0x8f5c28p-28f*q;}sStCamDrift=0;st_camera_finish(eye,at,vh,sStAtkBy,3);}
      if(f==58){Port_StoryExplosion(st_obj(sStAtkAt),0xccccccp-24f);{extern void Port_Fx_WorldGreenBurst(const Vec4*,const Vec4*,int);Vec4 p=sStFireAt,d={0,(-0x800000p-24f),1,0};p.y-=h*0xccccccp-25f;d.w=sStFireAt.y;Port_Fx_WorldGreenBurst(&p,&d,(int)(h*512));}st_presentation_queue(sStAtkAt,2u);BtlFacade_ShakeCamera(0xccccccp-24f);Port_Dbg3("story Fireworks authored explosion",sStAtkBy,sStAtkAt,f,0);}
      if(f==60)Port_StoryExplosion(st_obj(sStAtkAt),0xe66666p-25f);
      if(f==62){st_set_hp(sStAtkAt,0);sStGoneActors|=1u<<sStAtkAt;Port_StoryRemoveActor(sStAtkAt);}
      if(f>=108){BtlFacade_ShakeCamera(0);st_attack_done(chapter,ev);}
      return 1;
    }

    Vec4 p = {0, 0, 0, 1};
    if(chapter==11&&sStAtkEvent==4){


      Vec4 hand,root;float h=st_height(sStAtkBy);
      BtlCharApi_GetPos(st_obj(sStAtkBy),&root);hand=root;
      BtlCharApi_GetNodePos(st_obj(sStAtkBy),0x23,&hand);
      if(!st_finite_pos(&hand)||st_dist(&hand,&root)>h*0x800000p-22f||st_dist(&hand,&root)<h*0xccccccp-27f)st_point_near(sStAtkBy,0xe66666p-25f,0x800000p-25f,0x8cccccp-24f,&hand);
      if(f<=54){extern void Port_StoryHoldPose(int,int);Vec4 ownRoot,ownGrip;
        Port_StoryHoldPose(sStAtkAt,0x97);BtlCharApi_GetNodePos(st_obj(sStAtkAt),0,&ownRoot);BtlCharApi_GetNodePos(st_obj(sStAtkAt),0x10,&ownGrip);

        if(st_finite_pos(&ownRoot)&&st_finite_pos(&ownGrip)&&st_dist(&ownRoot,&ownGrip)<st_height(sStAtkAt)*2){hand.x+=ownRoot.x-ownGrip.x;hand.y+=ownRoot.y-ownGrip.y;hand.z+=ownRoot.z-ownGrip.z;}
        BtlCtrl_SetPos(sStAtkAt,&hand);}
      if(f==55){BtlCtrl_PlayMotion(sStAtkBy,0x98,0,0xccccccp-27f);BtlCharApi_GetPos(st_obj(sStAtkAt),&sStTransferAnchor);st_scene_ground_actor(sStAtkAt);BtlCharApi_GetPos(st_obj(sStAtkAt),&sStRun.endPos[2]);}
      if(f>=55){float t=(f-55)/0xc00000p-19f;Vec4 q=sStTransferAnchor;if(t>1)t=1;q.y+=(sStRun.endPos[2].y-q.y)*t;BtlCtrl_SetPos(sStAtkAt,&q);}
      if(f>=80){BtlCtrl_PlayMotion(sStAtkAt,0xD5,1,0xccccccp-27f);st_attack_done(chapter,ev);}
      return 1;
    }
    if (ev->choreo == 1 && !sStAtkFired) {

        st_point_near(sStAtkAt, (-0xe147aep-26f), 0x0p0f, 0x999999p-25f, &p);
        if (f <= 4) {
            st_move_toward(sStAtkBy, &p, 0x800000p-25f);
            st_face(sStAtkBy, sStAtkAt);
        } else {
            st_place_near(sStAtkBy, sStAtkAt, (-0xe147aep-26f), 0x0p0f, 0x999999p-25f);
        }


        st_face(sStAtkBy, sStAtkAt);
        if (f == 4 + 1) {
            BtlCtrl_PlayMotion(sStAtkAt, 0xAE, 1, 0xccccccp-27f);
            st_presentation_queue(sStAtkAt, 2u);
        }
        if (f == (4 + 12) / 2) st_presentation_queue(sStAtkAt, 1u);
        if (f >= 12) {
            sStAtkFired = 1;


            BtlCtrl_StopMotion(sStAtkAt);
            if(chapter==6){extern void Port_StoryReleaseActor(int);Port_StoryReleaseActor(sStAtkAt);}
            sStAtkContact = 0;
            sStAtkFrames = 1;
            if (!Port_StoryUseTechnique(sStAtkBy, ev->attackTech)) {
                sStAtkFrames = 0;
                Port_Dbg3("story technique admission failed", chapter, sStAtkEvent, 0, 0);
                BattleResult_Set(2, 1);
            }
        }
        return 1;
    }
    if (ev->choreo == 2) {
        if(f<=18)st_ch9_sword_cut(f);
        if (f == 18) {
            st_ch9_tail_blood(sStAtkAt);
            st_presentation_queue(sStAtkBy,2u);
            st_presentation_queue(sStAtkAt,2u|4u);
            st_event_effects(chapter,ev,sStAtkRival);
            Port_Dbg3("story CH9 Yajirobe tail contact",sStAtkBy,sStAtkAt,f,0);
        }
        if(f>=18&&f<=18 +ST_APE_FALL_FRAMES)
            st_ch9_tail_fall(f-18,0);
        if (f == 18 +ST_APE_FALL_FRAMES+1) {
            s32 who = ev->transformCast >= 0 && ev->transformCast < stCasts[chapter].count ? Port_StoryCastActor(ev->transformCast) : -1;
            sStAttackPlacement=0;sStAtkFree=1;
            if (who >= 0 && ev->transformTo > 0) {
                BtlCtrl_StopMotion(who);
                Port_StoryGrantForm(who, ev->transformTo);
                sStFormActor=who;sStFormTarget=ev->transformTo;sStFormWait=0;st_transform_ready(who, ev->transformTo);
            }
        }
        if (f == 18 + 6) {
            BtlCtrl_PlayMotion(sStAtkBy, 0x19, 1, 0xccccccp-27f);
            st_presentation_queue(sStAtkBy, 1u);
        }
        if (f > 18 + 6) {
            Vec4 q = {0, 0, 0, 1};
            BtlCharApi_GetPos(st_obj(sStAtkBy), &q);
            st_point_near(sStAtkAt, (-0xb851eap-23f), 0x999999p-24f, 0x0p0f, &p);
            p.y = q.y;
            st_move_toward(sStAtkBy, &p, 0x999999p-26f);
        }
        if (f >= 18 +ST_APE_FALL_FRAMES+8) {
            st_scene_take(sStAtkBy, 0);
            sStAtkFrames = 0;
        }
        return 1;
    }
    if (ev->choreo == 4) {


        s32 helper = sStAtkBy;
        if (sStSbStage == 0 && f >= 6) {
            sStSbStage = 3;
            sStAtkContact = 0;
            sStAtkFree = 1;
            sStSbFlip = 0;
            BtlCtrl_StopMotion(sStAtkAt);
            BtlFacade_ClearFixedCamera();
            gPortTarget[helper] = sStAtkAt;
            if (!Port_StoryUseTechnique(helper, ev->attackTech)) {
                sStAtkFrames = 0;
                Port_Dbg3("story technique admission failed", chapter, sStAtkEvent, 0, 0);
                BattleResult_Set(2, 1);
                return 1;
            }
            if (!sStSbLine) { sStSbLine = 1; sStSbLineFrames = 0; }
        }
        if (sStSbStage == 3 && sStAtkContact) {
            sStSbStage=3;sStAtkFree=1;
            {extern int EftCam_IsActive(void);
             BtlFacade_ClearFixedCamera();
             if(++sStSbImpactFrames<45||((!BtlCtrl_IsInterruptible(sStSbThrower)||!BtlCtrl_IsInterruptible(sStAtkAt)||EftCam_IsActive())&&sStSbImpactFrames<600))return 1;}
            sStAtkFrames = 0;
            sStSbDodge = -1;
            st_presentation_queue(sStAtkAt, 2u | 4u);
            st_event_effects(chapter, ev, sStAtkRival);
            BtlCtrl_StopMotion(sStSbThrower);
            BtlFacade_ClearFixedCamera();
            return 1;
        }
        if (f > 1200) {
            Port_Dbg3("story spirit bomb failed no contact", chapter, sStAtkEvent, sStSbStage, 0);
            sStAtkFrames = 0;
            sStSbDodge = -1;
            BtlCtrl_StopMotion(sStSbThrower);
            BtlFacade_ClearFixedCamera();
            BattleResult_Set(2, 1);
        }
        return 1;
    }
    if (ev->choreo == 6) {


        st_face(sStAtkBy,sStAtkAt);st_face(sStAtkAt,sStAtkBy);
        {Vec4 left={0,0,0,1},right={0,0,0,1},eye={0,0,0,1},rot={0,0,0,1};float h=st_height(sStAtkBy),dx,dz;
         BtlCharApi_GetPos(st_obj(sStAtkBy),&left);BtlCharApi_GetPos(st_obj(sStAtkAt),&right);
         eye.x=(left.x+right.x)*0x800000p-24f+h*0x866666p-22f;eye.y=(left.y+right.y)*0x800000p-24f-h*0xccccccp-24f;eye.z=(left.z+right.z)*0x800000p-24f+h*0xd99999p-23f;
         dx=(left.x+right.x)*0x800000p-24f-eye.x;dz=(left.z+right.z)*0x800000p-24f-eye.z;rot.y=Port_atan2f(dx,dz);BtlFacade_SetFixedCamera(&eye,&rot);}
        if(f==2||f==26||f==50){BtlCtrl_PlayMotion(sStAtkBy,0x173,1,0xccccccp-27f);BtlCtrl_PlayMotion(sStAtkAt,0x174,1,0xccccccp-27f);}
        if(f==2||f==24||f==48){
            st_place_near(sStAtkBy,sStAtkAt,(-0xccccccp-24f),0,0);

            st_presentation_queue(sStAtkBy,1u|4u);st_presentation_queue(sStAtkAt,2u|4u);
        }
        if(f>=90) {
            BtlCtrl_StopMotion(sStAtkBy);BtlCtrl_StopMotion(sStAtkAt);BtlFacade_ClearFixedCamera();Battle_GetWork()->flags&=~0x200;
            sStAtkFrames = 0;
            st_event_effects(chapter, ev, sStAtkRival);
        }
        return 1;
    }
    if (ev->choreo == 3) {
        extern void Port_StoryHoldPose(int,int);
        BtlCtrl_SetPos(sStAtkAt,&sStTransferAnchor);Port_StoryHoldPose(sStAtkAt,0xD5);
        if (f <= 20) {
            st_point_near(sStAtkAt, 0x0p0f, 0xe66666p-25f, 0x0p0f, &p);
            st_move_toward(sStAtkBy, &p, 0xccccccp-26f);
            st_face(sStAtkBy, sStAtkAt);
        }
        if (f == 20) BtlCtrl_PlayMotion(sStAtkBy, 0x181, 1, 0x999999p-26f);
        if (f == 70) {
            st_presentation_queue(sStAtkBy, 2u | 4u);
            ScrXfade_RequestCapture();
            ScrXfade_Start(1, 0x999999p-24f);
        }
        if (f >= 84) {
            st_attack_done(chapter,ev);
        }
        return 1;
    }
    return 0;
}

static void st_attack_done(s32 chapter,const StEvent*ev){
 int k=(int)(ev-stEvents[chapter].event),i,a,before=st_event_before(chapter,k);
 if(chapter==6&&k==7){before=0;st_wardrobe_tick();if(!st_wardrobe_ready(Port_StoryCastActor(3))&&sStAtkFrames<600)return;}
 if(chapter==11&&k==1&&sStX4Said){before=ev->lineCount;sStX4Frames=0;Port_StorySubtitle(-1,0,0);}
 if(chapter==6&&k==7){int j;for(j=0;j<5;j++){int a=sStRun.cast[ksCast[j]];Port_StoryCommitSampledRoot(a);BtlCharApi_GetPos(st_obj(a),&ksPos[j]);BtlCharApi_GetRot(st_obj(a),&ksRot[j]);}}
 sStAtkFrames=0;st_attack_restore_down();
 for(i=0;i<stCasts[chapter].count;i++){a=Port_StoryCastActor(i);if(a>=0&&!Port_StorySceneParked(a))BtlCtrl_StopMotion(a);}
 if(ev->choreo==5&&!(chapter==6&&k==0))Port_StoryExitActor(sStAtkBy,st_hp(sStAtkBy));
 st_event_effects(chapter,ev,sStAtkRival);
 for(i=0;i<stCasts[chapter].count;i++){a=Port_StoryCastActor(i);if(a>=0&&!Port_StorySceneParked(a))st_stage_actor(a);}
 if(chapter==6&&k==1&&sStYamchaWarning)before=2;
 if(chapter==6&&k==0)sStEventShow=0x23fu;
 if(before<ev->lineCount){
   sStEventRun=k;sStEventPost=1;Battle_GetWork()->flags|=0x200;
   st_scene_begin(&sStEventCtx,chapter,ST_SET_EVENT0+k,before,ev->lineCount-before,-1,0);
 }else {
  for(i=0;i<stCasts[chapter].count;i++){a=Port_StoryCastActor(i);if(a>=0&&!Port_StorySceneParked(a)&&!(sStGoneActors>>a&1u)){extern void Port_StoryReleaseActor(int);Port_StoryReleaseActor(a);}}
  BtlFacade_ClearFixedCamera();
 }
}

static void st_sb_lines(s32 chapter){
 if(chapter!=11||sStSbLine<1||sStSbLine>3)return;

 if(sStSbLineFrames==0){const StEvent*e=&stEvents[11].event[10];Port_StorySubtitle(11,ST_SET_EVENT0+10,sStSbLine);sStSbLineFrames=st_frames(e->line[sStSbLine].text[0])+8;Port_Dbg3("story spirit bomb line",sStSbLine,sStSbStage,0,0);}
 else if(--sStSbLineFrames==0){if(++sStSbLine>3)Port_StorySubtitle(-1,0,0);}
}
static void st_attack_update(s32 chapter) {
    const StEvent *ev = &stEvents[chapter].event[sStAtkEvent];
    s32 f = ++sStAtkFrames, landed;
    {extern char*getenv(const char*);extern void Port_StoryBeamProbe(s32,s32,s32);static int bl=-1,n;if(bl<0)bl=getenv("BT3_STORY_BEAM_LOG")!=0;
     if(bl&&chapter==11&&sStAtkEvent==1&&sStAtkBy>=0&&sStAtkBack>=0&&n<900){n++;Port_StoryBeamProbe(sStAtkBy,sStAtkBack,n|Port_ClashBusy()<<12);}}

    if(chapter==6&&sStAtkEvent==3){
     int n=sStAtkAt,k=sStAtkBy;Vec4 nh,kh,at,eye;float h=st_height(n),yaw=sStChaoRot.y+0xf33333p-23f;
     BtlCharApi_GetNodePos(st_obj(n),0x2E,&nh);BtlCharApi_GetNodePos(st_obj(k),0x2E,&kh);
     at=sStAtkContact?nh:kh;eye=at;eye.x+=Port_sinf(yaw)*h*0x8cccccp-23f;eye.z+=Port_cosf(yaw)*h*0x8cccccp-23f;eye.y-=h*0xa3d70ap-27f;
     sStCamDrift=0;st_camera_finish(eye,at,h,n,3);
    }
    if(chapter==6&&sStAtkEvent==7){int g=Port_StoryCastActor(4);extern void Port_StoryHoldPose(int,int);
     BtlCtrl_SetPos(g,&sStShieldGohanAnchor);Port_StoryHoldPose(g,0x181);st_face(g,sStAtkBy);
     if(!sStAtkContact){st_place_near(sStAtkAt,g,0xe66666p-23f,0,0);st_scene_ground_actor(sStAtkAt);st_face(sStAtkAt,sStAtkBy);}
     if(sStShieldHitAge>0)sStShieldHitAge++;if(sStShieldHitAge==18)BtlFacade_ShakeCamera(0);if(sStAtkAt==Port_StoryCastActor(3)){st_shield_reaction(sStAtkAt);st_wardrobe_tick();}
    }
    {extern char*getenv(const char*);if(chapter==6&&sStAtkEvent==7&&f<=120&&f%30==0&&getenv("BT3_STORY_WAVE_PROBE")){Vec4 p;BtlCharApi_GetPos(st_obj(sStAtkBy),&p);Port_Dbg3("story shield shooter position",f,(int)p.x,(int)p.y,(int)p.z);BtlCharApi_GetPos(st_obj(sStAtkAt),&p);Port_Dbg3("story shield victim position",f,(int)p.x,(int)p.y,(int)p.z);}}
    if(sStAtkBy<0||sStAtkBy>=16||sStAtkAt<0||sStAtkAt>=16){sStAtkFrames=0;st_attack_restore_down();BattleResult_Set(2,1);return;}
    if(sStAtkLost){sStAtkFrames=0;st_attack_restore_down();BattleResult_Set(2,1);return;}
    if(sStAtkBack>=0&&Port_ClashBusy()&&((gPortClash[0]==sStAtkBy&&gPortClash[1]==sStAtkBack)||(gPortClash[1]==sStAtkBy&&gPortClash[0]==sStAtkBack))){
     sStAtkFrames=2;
     if(chapter==11&&sStAtkEvent==1){
      if(!sStX4Said&&++sStX4Wait>=45){sStX4Said=1;sStX4Frames=st_frames(ev->line[2].text[0])+30;Port_StorySubtitle(chapter,ST_SET_EVENT0+1,2);Port_Dbg3("story x4 line during struggle",chapter,sStAtkBy,sStAtkBack,sStX4Wait);}
      else if(sStX4Frames>0&&--sStX4Frames==0)Port_StorySubtitle(-1,0,0);
     }
     return;}
    if (st_choreo_update(chapter, ev, f)) return;
    if (chapter == 11 && sStAtkEvent == 13) {
        enum { cut=ST_CH9_KIENZAN_CUT, impact=cut+ST_APE_FALL_FRAMES, revert=impact+ST_CH9_APE_IMPACT_HOLD };
        if(f<cut)st_ch9_kienzan_cut(f,0);
        if (f == cut) {
            extern void Port_StoryNativeDiscEnd(void);
            Port_StoryNativeDiscEnd();
            st_ch9_tail_blood(sStAtkAt);
            Port_StoryImpactSound(sStAtkBy,0xF);
            sStTailCut|=1u<<sStAtkAt;
            st_presentation_queue(sStAtkAt,2u);
            Port_Dbg3("story ape tail cut", chapter, sStAtkBy, sStAtkAt, f);
        }
        if(f>=cut&&f<revert)st_ch9_tail_fall(f-cut,1);
        if (f == impact) {
            st_presentation_queue(sStAtkBy, 2u | 4u);
            Port_Dbg3("story ape falls on vegeta", chapter, sStAtkBy, sStAtkAt, f);
        }
        if(f==cut+ST_CH9_CRUSH_SETTLE){
            if(sStAtkBy>=0&&sStAtkBy<32)sStDownActors|=1u<<sStAtkBy;
            Port_Dbg3("story CH9 Vegeta crush settled",chapter,sStAtkBy,f,0);
        }
        if(f==revert-2)Fade_Start(1,0,0x888888p-27f);
        if (f == revert && ev->transformTo > 0 && ev->transformCast >= 0) {
            s32 who = Port_StoryCastActor(ev->transformCast);
            sStAttackPlacement=0;
            if (who >= 0) { BtlCtrl_StopMotion(who);Port_StoryGrantForm(who, ev->transformTo); sStFormActor = who; sStFormTarget = ev->transformTo; sStFormWait = 0; st_transform_ready(who, ev->transformTo); }
            else Fade_Start(1,1,0xaaaaaap-26f);
        }
        if (f >= revert+8) st_attack_done(chapter, ev);
        return;
    }
    if (ev->attackTech < 0) {
        if (f <= 12) {
            Vec4 a = {0, 0, 0, 1}, b = {0, 0, 0, 1};
            BtlCharApi_GetPos(st_obj(sStAtkBy), &a);
            BtlCharApi_GetPos(st_obj(sStAtkAt), &b);
            a.x += (b.x - a.x) * 0xccccccp-26f; a.y += (b.y - a.y) * 0xccccccp-26f; a.z += (b.z - a.z) * 0xccccccp-26f;
            BtlCtrl_SetPos(sStAtkBy, &a);
        }
        landed = f == 14;
        if (landed) {
            st_presentation_queue(sStAtkAt, 2u | 4u);
            BtlCtrl_PlayMotion(sStAtkAt, 0xB3, 0, 0xccccccp-28f);
        }
    } else {
        gPortTarget[sStAtkBy] = sStAtkAt;
        if (sStAtkBack >= 0) gPortTarget[sStAtkBack] = sStAtkBy;
        landed=sStAtkContact&&BtlCtrl_IsInterruptible(sStAtkBy)&&BtlCtrl_IsInterruptible(sStAtkAt);


        {static int contactAt;if(!sStAtkContact||f<=1)contactAt=0;else if(!contactAt){contactAt=f;Port_Dbg3("story attack contact",chapter,sStAtkEvent,sStAtkBy,sStAtkAt);}
         if(chapter==0&&sStAtkContact&&contactAt&&f-contactAt>75)landed=1;


         {static int beamOver;if(f<=1)beamOver=0;if(chapter==0){if(!beamOver&&f>30&&BtlCtrl_IsInterruptible(sStAtkBy))beamOver=f;
          if((beamOver&&f-beamOver>=25)||f>300)landed=1;}}}
        if(chapter==6&&sStAtkEvent==7&&!landed&&f>30&&BtlCtrl_IsInterruptible(sStAtkBy)){
         if(!sStShieldWait)BtlCtrl_PlayMotion(sStAtkBy,0x181,1,0xccccccp-27f);
         sStShieldWait++;
        }
        if(!sStAtkContact&&!landed&&(f>600||sStShieldWait>20)){
         if(!sStAtkRetry++){sStAtkFrames=1;sStShieldWait=0;Port_Dbg3("story attack retry no contact",chapter,sStAtkEvent,0,0);
          if(chapter==6&&sStAtkEvent==7){st_face(sStAtkAt,sStAtkBy);st_place_near(sStAtkBy,sStAtkAt,0xc66666p-21f,0,0);st_scene_ground_actor(sStAtkBy);st_face(sStAtkBy,sStAtkAt);}
          Port_StoryUseTechnique(sStAtkBy,st_attack_slot(chapter,sStAtkEvent));return;}
         Port_Dbg3("story attack failed no contact",chapter,sStAtkEvent,0,0);sStAtkFrames=0;st_attack_restore_down();BattleResult_Set(2,1);return;
        }
        if(landed)st_presentation_queue(sStAtkAt,chapter==6&&sStAtkEvent==7?2u:2u|4u);
    }
    if (landed) {
        st_attack_done(chapter,ev);
    }
}

static void st_event_finish(s32 chapter) {
    sStLastEventEnd = sStFightFrames;
    const StEvent *ev = &stEvents[chapter].event[sStEventRun];
    s32 rival = sStRun.rival;
    if(chapter==6&&sStEventPost&&sStEventRun==7&&!sStEventAlt){int p=Port_StoryCastActor(3);extern void Port_StoryCaptureStillBodyPose(void*,int);st_shield_post_pose(p);Port_StoryCaptureStillBodyPose(BtlObj_Get(st_obj(p)),p);BtlCharApi_GetPos(st_obj(p),&sStStillPos[p]);BtlCharApi_GetRot(st_obj(p),&sStStillRot[p]);sStStillActors|=1u<<p;sStEventRun=-1;sStEventPost=0;st_scene_end();st_event_start(6,8);st_event_finish(6);Port_StorySubtitle(6,ST_SET_EVENT0+8,1);Port_Dbg3("story shield joins immediate Masenko",6,7,8,0);return;}
    if(sStEventPost){
        const s32 observer = chapter==6&&sStEventRun==0 ? Port_StoryCastActor(9) : -1;


        if(observer>=0)Port_StoryExitActor(observer,st_hp(observer));
        sStEventRun=-1;sStEventPost=0;st_scene_end();
        if(observer>=0)Port_Dbg3("story Vegeta observer restored",observer,Port_StorySceneParked(observer),0,0);
        Battle_GetWork()->flags&=~0x200;Hud_SlideIn(0x800000p-24f);if(ev->canon)BattleResult_Set(1,1);return;
    }
    if(chapter==2&&sStEventRun==2&&sStTailActive){


      st_scene_end();sStTailActive=1;sStTailToGohan=1;sStTailIntro=0;
      st_event_start(chapter,0);st_tail_frame();return;
    }
    if(sStTailActive){int a;for(a=0;a<2;a++){Vec4 rot=sStTailBaseRot;int actor=a?sStTailR:sStTailG;rot.x=rot.z=0;BtlCtrl_SetRot(actor,&rot);st_scene_ground_actor(actor);}sStTailActive=sStTailToGohan=sStTailIntro=0;}
    sStEventRun = -1;
    if (ev->kind == ST_EVENT_GOHAN && !sStEventHit) {
        sStEventHit = 1;
        st_raditz_headbutt_outfit(rival);
        st_set_hp(rival, st_hp(rival) > 4000 ? st_hp(rival) - 4000 : 1);
    }


    if(ev->kind==ST_EVENT_BEAM&&sStHoldPair&&sStBeamLead>=0&&sStBeamRival>=0){sStBeamFrames=1;sStBeamLanded=sStBeamBlood=0;}
    st_scene_end();
    Battle_GetWork()->flags &= ~0x200;
    if(ev->kind!=ST_EVENT_MOON)Hud_SlideIn(0x800000p-24f);
    if (ev->transformTo > 0 && ev->transformCast >= 0 && ev->transformCast < stCasts[chapter].count &&
        !(ev->choreo == 2 && ev->attackCast > 0 && !sStEventAlt) &&
        !(chapter == 11 && ev == &stEvents[11].event[13] && !sStEventAlt)) {
        s32 who = Port_StoryCastActor(ev->transformCast);
        if (who >= 0) {
            Port_StoryGrantForm(who, ev->transformTo);
            sStFormActor=who;sStFormTarget=ev->transformTo;sStFormWait=0;st_transform_ready(who, ev->transformTo);
        }
    }
    if (ev->kind == ST_EVENT_SCENE && !sStEventAlt && (ev->attackCast > 0 || (chapter==11&&ev==&stEvents[11].event[4]))) {
        st_attack_begin(chapter, (s32)(ev - stEvents[chapter].event), rival);
    } else if (ev->kind == ST_EVENT_SCENE) {
        st_event_effects(chapter, ev, rival);
    }
    if (ev->kind == ST_EVENT_MOON && sStMoonShooter >= 0 && sStMoonTarget >= 0) {
        sStMoonFrames = 1;
    }
    sStEventAlt = 0;
    if (ev->kind == ST_EVENT_BEAM && sStBeamLead >= 0 && sStBeamRival >= 0) {
        sStBeamFrames = 1;
        BtlCharApi_GetPos(st_obj(sStBeamLead), &sStBeamLeadPos);
        BtlCharApi_GetRot(st_obj(sStBeamLead), &sStBeamLeadRot);
        sStBeamHp = st_hp(sStBeamRival);
        sStBeamLanded = sStBeamBlood = 0;
        if (ev->switchCast >= 0 && ev->switchCast < stCasts[chapter].count) {
            s32 who = Port_StoryCastActor(ev->switchCast);
            sStSwitchTeam = Port_Team(sStBeamRival);
            sStSwitchActor = who;
        }
        if (sStBeamPartner >= 0) {

            if(sStHoldPair){
                extern void Port_StoryHoldPose(int,int);
                Port_StoryHoldPose(sStBeamLead,287);
                Port_StoryHoldPose(sStBeamRival,288);
                {Vec4 l,r,c;float dx,dz,co=Port_cosf(sStBeamRot.y),si=Port_sinf(sStBeamRot.y);
                 BtlCharApi_GetNodePos(st_obj(sStBeamLead),0x15,&l);BtlCharApi_GetNodePos(st_obj(sStBeamLead),0x23,&r);BtlCharApi_GetNodePos(st_obj(sStBeamRival),17,&c);
                 dx=(l.x+r.x)*0x800000p-24f-c.x;dz=(l.z+r.z)*0x800000p-24f-c.z;
                 sStGripWristOffset.x=co*dx-si*dz;sStGripWristOffset.y=(l.y+r.y)*0x800000p-24f-c.y;sStGripWristOffset.z=si*dx+co*dz;sStGripWristOffset.w=0;sStGripWristReady=1;
                 Port_Dbg3("CH3 accepted grip wrist offset x/y/z Q1000",(int)(sStGripWristOffset.x*1000),(int)(sStGripWristOffset.y*1000),(int)(sStGripWristOffset.z*1000),0);}
            }else{
                BtlCtrl_PlayMotion(sStBeamLead,0x181,1,0x0p0f);
                BtlCtrl_PlayMotion(sStBeamRival,406,1,0x0p0f);
            }
            Port_StoryUseTechnique(sStBeamPartner, 4);
        }
    }
}


static void st_beam_update(void) {
    s32 hp = st_hp(sStBeamRival);
    sStBeamFrames++;
    {extern int Port_StoryNativeMovieActive(int);
     if(!sStBeamMovie&&!sStBeamLanded&&sStBeamPartner>=0&&Port_StoryNativeMovieActive(sStBeamPartner)){
       sStBeamMovie=1;sStBeamMovieFrames=0;sStPierceShot=0;
     }}
    if(sStBeamMovie){extern int Port_StorySbcContact(int,int);extern void Port_StoryBloodImpact(int,float),Port_StoryPiercingBlood(int,int);
      int beat=!(sStBeamBlood&1)?1:!(sStBeamBlood&2)?2:0;
      if(beat&&Port_StorySbcContact(sStBeamRival,beat==1?168:297)){
       sStBeamBlood|=beat;sStPierceShot=1;
       Port_StoryBloodImpact(sStBeamLead,0x933333p-23f);Port_StoryBloodImpact(sStBeamRival,0x933333p-23f);
       Port_StoryPiercingBlood(sStBeamLead,sStBeamPartner);Port_StoryPiercingBlood(sStBeamRival,sStBeamPartner);
       Port_Dbg3("story SBC mouth and wound contact",sStBeamLead,sStBeamRival,sStBeamMovieFrames,beat);
      }

    }
    if(sStPierceShot>0&&sStPierceShot<30){sStPierceShot++;if(sStPierceShot==8){extern void Port_StoryBloodImpact(int,float);Port_StoryBloodImpact(sStBeamLead,0xe66666p-24f);Port_StoryBloodImpact(sStBeamRival,0xe66666p-24f);}}
    if(sStBeamMovie){


        extern int Port_StoryNativeMovieActive(int);
        int paired=Port_StoryNativeMovieActive(sStBeamPartner)||Port_SequencePartner(sStBeamPartner)>=0||Port_SequencePartner(sStBeamRival)>=0;
        if(paired&&++sStBeamMovieFrames<900)return;
        sStBeamMovie=0;
        if(sStBeamBlood){int i;int actors[2];actors[0]=sStBeamLead;actors[1]=sStBeamRival;
          sStHoldPair=0;sStCh3Landed=1;sStBeamFrames=0;
          for(i=0;i<2;i++){int a=actors[i];st_set_hp(a,0);sStDownActors|=1u<<a;st_scene_ground_actor(a);Port_StorySampleMotion(a,i?186:0xD5,10000);}
          st_ch3_ending_arrange();
          BattleResult_Set(1,1);return;
        }
    }
    if (sStBeamLanded) {
        Vec4 a,b;
        BtlCharApi_GetPos(st_obj(sStBeamLead),&a);BtlCharApi_GetPos(st_obj(sStBeamRival),&b);
        if ((sStBeamFrames>=12 && a.y>=BtlCharApi_GetGroundY(st_obj(sStBeamLead))-0x800000p-23f && b.y>=BtlCharApi_GetGroundY(st_obj(sStBeamRival))-0x800000p-23f) || sStBeamFrames > 300) {
            sStBeamFrames = 0;
            st_set_hp(sStBeamLead, 0);
            st_set_hp(sStBeamRival, 0);
            BattleResult_Set(1, 1);
        }
        return;
    }
    if (hp > 0 && hp >= sStBeamHp && st_hp(sStBeamLead) > 0 && sStBeamFrames <= 150) {


        BtlCtrl_SetPos(sStBeamRival, &sStBeamPos);
        BtlCtrl_SetRot(sStBeamRival, &sStBeamRot);
        BtlCtrl_SetPos(sStBeamLead, &sStBeamLeadPos);
        BtlCtrl_SetRot(sStBeamLead, &sStBeamLeadRot);
        if (sStBeamPartner >= 0) {
            gPortTarget[sStBeamPartner] = sStBeamRival;
        }
        return;
    }





    if(!sStBeamBlood&&(hp<sStBeamHp||st_hp(sStBeamLead)<=0)){
        sStBeamBlood=1;
        extern void Port_StoryBloodImpact(int actor,float scale);
        Port_StoryBloodImpact(sStBeamLead,0x933333p-23f);
        Port_StoryBloodImpact(sStBeamRival,0x933333p-23f);
    }
    sStBeamLanded = 1;
    sStBeamFrames = 1;
    Port_StoryBeamVictim(sStBeamLead, sStBeamPartner >= 0 ? sStBeamPartner : sStBeamRival, st_hp(sStBeamLead));
    Port_StoryBeamVictim(sStBeamRival, sStBeamPartner >= 0 ? sStBeamPartner : sStBeamLead, st_hp(sStBeamRival));
    st_presentation_queue(sStBeamLead,2u|4u);st_presentation_queue(sStBeamRival,2u|4u);
    if (st_hp(sStBeamLead) > 0) st_set_hp(sStBeamLead, 0);
    if (st_hp(sStBeamRival) > 0) st_set_hp(sStBeamRival, 0);
}
# 3710 "port/include/mod_story_scene.inc"
static const float sStMoonDir[3]={(-0x9251c1p-26f),(-0xd4e6e2p-26f),0xf7b82cp-24f};

static void st_vnode(int a,int node,Vec4*out){extern int Port_StoryVisualObjectId(int,int);BtlCharApi_GetNodePos(Port_StoryVisualObjectId(a,st_obj(a)),node,out);}
static void st_tail_base(int actor,Vec4*out){
 extern int Port_StoryTailBase(int,int,Vec4*),Port_StoryVisualObjectId(int,int);
 if(!Port_StoryTailBase(Port_StoryVisualObjectId(actor,st_obj(actor)),4,out))st_vnode(actor,4,out);
}
static Vec4 sStMoonCameraEye,sStMoonCameraRot;
static void st_look(Vec4 eye,Vec4 at){Vec4 rot={0,0,0,1};float dx=at.x-eye.x,dz=at.z-eye.z;rot.y=Port_atan2f(dx,dz);rot.x=Port_atan2f(eye.y-at.y,Port_sqrtf(dx*dx+dz*dz));if(st_chapter()==3||(sStRun.active&&sStRun.chapter==3)){int a=sStMoonFrames>0?sStMoonShooter:Port_StoryCastActor(1);if(a>=0){sStCamDrift=0;st_camera_finish(eye,at,st_height(a),a,3);eye=sStRun.exitEye;rot=sStRun.exitRot;}if(sStMoonFrames>0||(sStRun.active&&sStRun.set==ST_SET_INTRO&&!(sStEventsDone&1u))){sStMoonCameraEye=eye;sStMoonCameraRot=rot;sStMoonCameraValid=1;}}BtlFacade_SetFixedCamera(&eye,&rot);}

static void st_front_cam(int a,float d,float eh,float ah,float side){Vec4 p,eye,at,fc={0,0,0,1};float h=st_height(a),y;
 BtlCharApi_GetPos(st_obj(a),&p);BtlCharApi_GetRot(st_obj(a),&fc);y=fc.y+side;eye=p;at=p;eye.x+=Port_sinf(y)*h*d;eye.z+=Port_cosf(y)*h*d;eye.y-=h*eh;at.y-=h*ah;st_look(eye,at);}
static void st_moon_reveal(int a){Vec4 eye,at;float h=st_height(a);BtlCharApi_GetPos(st_obj(a),&eye);eye.y-=h*0xe66666p-24f+0xc80000p-16f;at=eye;
 at.x+=sStMoonDir[0]*0x9c4000p-11f;at.y+=sStMoonDir[1]*0x9c4000p-11f;at.z+=sStMoonDir[2]*0x9c4000p-11f;st_look(eye,at);}
static Vec4 sStMoonHead;static int sStMoonHeadAt,sStMoonFlashAt,sStMoonChaseEnd;
extern void Fade_Start(s32 idx,s32 dir,f32 seconds);
void Port_StoryBeamHead(s32 obj,const float*p){if(st_chapter()==3&&sStMoonFrames>0&&!sStMoonFlashAt&&sStMoonShooter>=0&&obj==st_obj(sStMoonShooter)){sStMoonHead.x=p[0];sStMoonHead.y=p[1];sStMoonHead.z=p[2];sStMoonHead.w=1;sStMoonHeadAt=sStMoonFrames;}}

float Port_StoryAnimRate(int side){if(st_chapter()==3&&sStMoonFrames>0&&sStMoonTailAt&&sStMoonFrames<sStMoonTailAt+92&&(side==sStMoonShooter||side==sStMoonTarget))return 0xb33333p-25f;return 0;}
static void st_moon_update(void) {
    s32 f=++sStMoonFrames;
    if(f%30==0){extern int Port_StoryModelScale(int);Port_Dbg3("CH4 scale audit: phase/scaleQ10000/heightQ100/frame",sStMoonRev,Port_StoryModelScale(st_obj(sStMoonTarget)),(int)(st_height(sStMoonTarget)*100),f);}
    if(f<=2){sStMoonCameraValid=0;sStMoonShotPlaced=0;sStMoonFallValid=0;sStMoonRev=0;sStMoonHeadAt=sStMoonFlashAt=sStMoonChaseEnd=0;}
    if(f==2){
        Vec4 rot={0,0,0,1};
        st_reset_attack_origin(sStMoonTarget);st_reset_attack_origin(sStMoonShooter);
        BtlCharApi_GetPos(st_obj(sStMoonTarget),&sStMoonApeRoot);
        BtlCtrl_PlayMotion(sStMoonTarget,406,1,0x999999p-26f);
        st_stage_actor(sStMoonShooter);BtlCharApi_GetRot(st_obj(sStMoonShooter),&rot);rot.y=Port_atan2f(sStMoonDir[0],sStMoonDir[2]);BtlCtrl_SetRot(sStMoonShooter,&rot);
        {Vec4 up;BtlCharApi_GetPos(st_obj(sStMoonShooter),&up);up.y-=st_height(sStMoonShooter)*0xccccccp-23f;BtlCtrl_SetPos(sStMoonShooter,&up);}
        Port_StoryCommitSampledRoot(sStMoonShooter);BtlCharApi_GetPos(st_obj(sStMoonShooter),&sStMoonShotRoot);sStMoonShotRot=rot;sStMoonShotPlaced=1;
        BtlCtrl_StopMotion(sStMoonShooter);
        if(!Port_StoryUseTechnique(sStMoonShooter,2)){sStMoonFrames=0;sStMoonShotPlaced=0;Port_Dbg3("story moon dispatch failed",sStMoonShooter,2,0,0);BattleResult_Set(2,1);return;}
    }
    if(f>=2&&!sStMoonFlashAt&&!sStMoonChaseEnd){
        Vec4 o,eye,at;float h=st_height(sStMoonShooter),fx=sStMoonDir[0],fz=sStMoonDir[2],fl=Port_sqrtf(fx*fx+fz*fz),dist=0;
        BtlCharApi_GetPos(st_obj(sStMoonShooter),&o);fx/=fl;fz/=fl;
        if(sStMoonHeadAt&&f-sStMoonHeadAt<3){float dx=sStMoonHead.x-o.x,dy=sStMoonHead.y-o.y,dz=sStMoonHead.z-o.z;dist=Port_sqrtf(dx*dx+dy*dy+dz*dz);}
        if(dist>h*0x800000p-22f){float bk=h*(0xa00000p-21f+dist/h*0xf5c28fp-27f);eye=sStMoonHead;eye.x-=sStMoonDir[0]*bk;eye.z-=sStMoonDir[2]*bk;eye.y-=sStMoonDir[1]*bk+h*0xb33333p-24f;}
        else{eye=o;eye.x+=fz*h*0x999999p-22f-fx*h*0xccccccp-25f;eye.z+=-fx*h*0x999999p-22f-fz*h*0xccccccp-25f;eye.y-=h*0xb33333p-25f;}
        at=dist>h*0x800000p-22f?sStMoonHead:o;at.x+=sStMoonDir[0]*h*0xf00000p-18f;at.y+=sStMoonDir[1]*h*0xf00000p-18f;at.z+=sStMoonDir[2]*h*0xf00000p-18f;
        if(dist<h*0x800000p-20f){Vec4 head;st_vnode(sStMoonShooter,0x2E,&head);at=head;at.y+=h*0x851eb8p-26f;eye=at;
          eye.x+=(fx*0xa66666p-23f+fz*0x8cccccp-24f)*h;eye.z+=(fz*0xa66666p-23f-fx*0xa66666p-24f)*h;eye.x+=fz*h*0xccccccp-27f;eye.y-=h*0xa3d70ap-27f;}
        st_look(eye,at);
        if(f%10==0)Port_Dbg3("story moon beam head dist/h x10",(int)(dist/h*10),f,sStMoonHeadAt,(int)((sStMoonHead.y-o.y)/h*10));
        if(sStMoonHeadAt&&(dist>h*0x880000p-18f||f>=46 +40))sStMoonChaseEnd=f;
        if(!sStMoonHeadAt&&f>=46 +120){Port_Dbg3("story moon projectile missing",sStMoonShooter,f,0,0);sStMoonFrames=0;sStMoonShotPlaced=0;BattleResult_Set(2,1);return;}
    }
    if(sStMoonChaseEnd&&!sStMoonFlashAt&&f>=sStMoonChaseEnd+18){sStMoonFlashAt=f;Fade_Start(1,0,0xccccccp-27f);st_presentation_queue(sStMoonShooter,2u);
    }
    if(sStMoonFlashAt&&f==sStMoonFlashAt+8)Fade_Start(1,1,0xb33333p-24f);
    if(sStMoonFlashAt&&!sStMoonTailAt&&f>=sStMoonFlashAt+8&&BtlCtrl_IsInterruptible(sStMoonShooter)){
        sStMoonTailAt=f;
        BtlCtrl_StopMotion(sStMoonShooter);st_stage_actor(sStMoonTarget);
        BtlCtrl_PlayMotion(sStMoonShooter,0x3B,0,0xccccccp-27f);
        {Vec4 t,eye,rot={0,0,0,1},fc={0,0,0,1};float h=st_height(sStMoonTarget),bx,bz,dx,dz;
         BtlCharApi_GetPos(st_obj(sStMoonTarget),&t);BtlCharApi_GetRot(st_obj(sStMoonTarget),&fc);bx=-Port_sinf(fc.y);bz=-Port_cosf(fc.y);
         t.x+=bx*h*0x999999p-25f;t.z+=bz*h*0x999999p-25f;t.y-=h*0xc28f5cp-25f;eye=t;eye.x+=bx*h*0xc00000p-24f-bz*h*0x999999p-24f;eye.z+=bz*h*0xc00000p-24f+bx*h*0x999999p-24f;eye.y-=h*0xf5c28fp-27f;
         dx=t.x-eye.x;dz=t.z-eye.z;rot.y=Port_atan2f(dx,dz);rot.x=Port_atan2f(eye.y-t.y,Port_sqrtf(dx*dx+dz*dz));st_look(eye,t);}
    }



    if(sStMoonTailAt&&f<sStMoonTailAt+92&&!sStMoonRev){Vec4 t,P,eye,fc={0,0,0,1};float h=st_height(sStMoonTarget),hp=st_height(sStMoonShooter),dx,dz,d;
        BtlCharApi_GetPos(st_obj(sStMoonTarget),&t);BtlCharApi_GetRot(st_obj(sStMoonTarget),&fc);BtlCharApi_GetPos(st_obj(sStMoonShooter),&P);
        st_tail_base(sStMoonTarget,&t);dx=P.x-t.x;dz=P.z-t.z;d=Port_sqrtf(dx*dx+dz*dz);if(d<0xa3d70ap-30f)d=0xa3d70ap-30f;dx/=d;dz/=d;
        {Vec4 hip;st_vnode(sStMoonTarget,3,&hip);dx=t.x-hip.x;dz=t.z-hip.z;d=Port_sqrtf(dx*dx+dz*dz);if(d<0xa3d70ap-30f)d=1;dx/=d;dz/=d;eye=t;eye.x+=(dx*0xb33333p-22f+dz*0x999999p-23f)*hp;eye.z+=(dz*0xb33333p-22f-dx*0x999999p-23f)*hp;eye.y-=hp*0x866666p-22f;st_look(eye,t);}}
    if(sStMoonTailAt&&f==sStMoonTailAt+2){
        {Vec4 tn,pp,fc={0,0,0,1},rr={0,0,0,1};float hp=st_height(sStMoonShooter);
         st_tail_base(sStMoonTarget,&tn);BtlCharApi_GetRot(st_obj(sStMoonTarget),&fc);pp=tn;
         pp.x+=Port_cosf(fc.y)*hp*0xe66666p-24f;pp.z-=Port_sinf(fc.y)*hp*0xe66666p-24f;pp.y+=hp*0xb33333p-25f;BtlCtrl_SetPos(sStMoonShooter,&pp);
         rr.y=Port_atan2f(tn.x-pp.x,tn.z-pp.z);BtlCtrl_SetRot(sStMoonShooter,&rr);
         Port_Dbg3("story tail node / shooter x10",(int)(tn.x*10),(int)(tn.y*10),(int)(tn.z*10),(int)(hp*10));}
    }
    if(sStMoonTailAt&&(f==sStMoonTailAt+34||f==sStMoonTailAt+40||f==sStMoonTailAt+46)){
        extern void Port_Fx_WorldWoundSpit(const Vec4*,const Vec4*,int);extern float BtlCharApi_GetGroundY(s32);Vec4 t,d={0,(-0x800000p-24f),0,0},fc={0,0,0,1};float h=st_height(sStMoonTarget);
        st_tail_base(sStMoonTarget,&t);BtlCharApi_GetRot(st_obj(sStMoonTarget),&fc);d.x=-Port_sinf(fc.y+(f&1?0x999999p-24f:(-0x999999p-24f)));d.z=-Port_cosf(fc.y+(f&1?0x999999p-24f:(-0x999999p-24f)));d.w=BtlCharApi_GetGroundY(st_obj(sStMoonTarget));
        Port_Fx_WorldWoundSpit(&t,&d,(int)(h*0xf00000p-17f));}
    if(sStMoonTailAt&&f==sStMoonTailAt+20){
        Port_StoryImpactSound(sStMoonShooter,0x45);
        Port_Dbg3("story CH4 tail contact sound",sStMoonShooter,0x45,f,0);
        st_presentation_queue(sStMoonTarget,4u);sStTailCut|=1u<<sStMoonTarget;{int child=Port_StoryCastActor(2);if(child>=0)sStTailCut|=1u<<child;}
        {extern void Port_Fx_WorldWoundSpit(const Vec4*,const Vec4*,int);extern float BtlCharApi_GetGroundY(s32);Vec4 t,d={0,0,0,0},fc={0,0,0,1};float h=st_height(sStMoonTarget);
         BtlCharApi_GetPos(st_obj(sStMoonTarget),&t);BtlCharApi_GetRot(st_obj(sStMoonTarget),&fc);d.x=-Port_sinf(fc.y);d.z=-Port_cosf(fc.y);d.y=(-0xb33333p-25f);
         st_tail_base(sStMoonTarget,&t);d.w=BtlCharApi_GetGroundY(st_obj(sStMoonTarget));
         Port_Fx_WorldWoundSpit(&t,&d,(int)(h*0x960000p-16f));d.y=(-0xccccccp-24f);Port_Fx_WorldWoundSpit(&t,&d,(int)(h*0xdc0000p-17f));d.x=-d.x;d.z=-d.z;d.y=(-0xb33333p-25f);Port_Fx_WorldWoundSpit(&t,&d,(int)(h*0xb40000p-17f));}
        {Vec4 rot;float h=st_height(sStMoonTarget);BtlCharApi_GetPos(st_obj(sStMoonShooter),&sStMoonRetreatFrom);BtlCharApi_GetRot(st_obj(sStMoonTarget),&rot);sStMoonRetreatTo=sStMoonRetreatFrom;sStMoonRetreatTo.x-=Port_sinf(rot.y)*h*0xd99999p-24f;sStMoonRetreatTo.z-=Port_cosf(rot.y)*h*0xd99999p-24f;sStMoonRetreatTo.y=BtlCharApi_GetGroundY(st_obj(sStMoonShooter));}
        BtlCtrl_PlayMotion(sStMoonTarget,0xB3,0,0xccccccp-28f);sStMoonRev=1;sStMoonRevAt=f;
    }

    if(sStMoonRev==1){int child=Port_StoryCastActor(2);extern void Port_StoryCh4Outfit(int);extern int Port_StoryCh4OutfitReady(int);
      Port_StoryCh4Outfit(child);
      if(f>=sStMoonRevAt+18&&Port_StoryCh4OutfitReady(child)){
        BtlCtrl_StopMotion(sStMoonTarget);BtlCharApi_GetPos(st_obj(sStMoonTarget),&sStMoonFallFloor);
        BtlCharApi_GetRot(st_obj(sStMoonTarget),&sStMoonFallRot);sStMoonFallRot.x=sStMoonFallRot.z=0;
        sStMoonRev=2;sStMoonRevAt=f;
      }
    }
    if(sStMoonRev==2){int n=f-sStMoonRevAt;float h=st_height(sStMoonTarget);Vec4 at,eye,fc=sStMoonFallRot;

      {Vec4 p,r;st_sample_ape_fall(sStMoonTarget,n,&sStMoonFallFloor,&sStMoonFallRot,&p,&r);}
      st_vnode(sStMoonTarget,0x10,&at);eye=at;eye.x+=Port_cosf(fc.y)*h*0xf33333p-24f;eye.z-=Port_sinf(fc.y)*h*0xf33333p-24f;eye.y-=h*0xa66666p-24f;st_look(eye,at);
      if(n==37)Fade_Start(1,0,0x888888p-27f);
      if(n>=40){int child=Port_StoryCastActor(2);void*o=(void*)BtlObj_Get(st_obj(sStMoonTarget));
        Fade_Start(1,1,0xaaaaaap-26f);
        st_vnode(sStMoonTarget,0x10,&at);if(o)BtlObj_SetPartVisible(o,0,0);
        sStGoneActors|=1u<<sStMoonTarget;sStRun.actors&=~(1u<<sStMoonTarget);Port_StoryRemoveActor(sStMoonTarget);
        st_scene_take(child,1);st_stage_actor(child);sStDownActors|=1u<<child;
        sStMoonFallFloor.x=at.x;sStMoonFallFloor.z=at.z;sStMoonFallFloor.w=1;
        {Vec4 probe=at;StgGroundHit hit;int zone;probe.y-=h*0xc00000p-20f+0xc80000p-17f;hit.y=0xffc99ep104f;
         zone=BtlStage_ProbeGround(-1,&probe,&hit);if(zone>=0&&hit.y>(-0xee6b28p6f)&&hit.y<0xee6b28p6f)sStMoonFallFloor.y=hit.y;
         else sStMoonFallFloor.y=sStMoonApeRoot.y;}
        Port_Dbg3("story CH4 child landing floor",child,(int)(sStMoonFallFloor.x*10),(int)(sStMoonFallFloor.y*10),(int)(sStMoonFallFloor.z*10));
        sStMoonFallValid=1;BtlCtrl_SetRot(child,&sStMoonFallRot);
        sStMoonRev=3;sStMoonRevAt=f;
      }
    }
    if(sStMoonRev==3){int child=Port_StoryCastActor(2),n=f-sStMoonRevAt;float t=n/0xc00000p-18f,h=st_height(child);Vec4 p=sStMoonFallFloor,eye,at;
      if(t>1)t=1;p.y-=h*0xc00000p-23f*(1-t*t);BtlCtrl_SetPos(child,&p);BtlCtrl_SetRot(child,&sStMoonFallRot);
      Port_StorySampleMotionQ8(child,199,n*128);
      at=p;at.y-=h*0x800000p-25f;eye=at;eye.x+=Port_cosf(sStMoonFallRot.y)*h*0x8cccccp-22f;eye.z-=Port_sinf(sStMoonFallRot.y)*h*0x8cccccp-22f;eye.y-=h*0xb33333p-24f;st_look(eye,at);
      if(n>=48){BtlCtrl_SetPos(child,&sStMoonFallFloor);Port_StorySampleMotion(child,205,0);st_presentation_queue(child,2u|4u);sStMoonRev=4;sStMoonRevAt=f;}
    }
    if(sStMoonRev==4){int child=Port_StoryCastActor(2),n=f-sStMoonRevAt;Port_StorySampleMotionQ8(child,205,n*192);BtlCtrl_SetPos(child,&sStMoonFallFloor);if(n>=36){sStMoonRev=5;sStMoonRevAt=f;Port_StorySampleMotion(child,186,10000);}}
    if(sStMoonRev==5&&f>=sStMoonRevAt+30){sStMoonFrames=0;BattleResult_Set(1,1);return;}
}

s32 Port_StorySkyAim(s32 obj,float*out){
    if(st_chapter()==6&&sStRun.active&&sStRun.set==ST_SET_CANON&&sStRun.index==1&&obj==st_obj(Port_StoryCastActor(9))){
     Vec4 a,b;float d,x,y,z;int by=Port_StoryCastActor(9),at=Port_StoryCastActor(8);
     BtlCharApi_GetPos(st_obj(by),&a);BtlCharApi_GetPos(st_obj(at),&b);a.y-=st_height(by)*0x999999p-24f;b.y-=st_height(at)*0x999999p-24f;
     x=b.x-a.x;y=b.y-a.y;z=b.z-a.z;d=Port_sqrtf(x*x+y*y+z*z);if(d>0xa3d70ap-30f){out[0]=x/d;out[1]=y/d;out[2]=z/d;out[3]=0;return 1;}
    }

    if(sStMoonFrames>0&&!sStMoonTailAt&&sStMoonShooter>=0&&obj==st_obj(sStMoonShooter)&&st_chapter()==3){out[0]=sStMoonDir[0];out[1]=sStMoonDir[1];out[2]=sStMoonDir[2];out[3]=0;return 1;}
    if(st_chapter()>=0&&sStAtkFrames>0&&(sStAtkBack>=0||(st_chapter()==6&&sStAtkEvent==7))){int from=-1,to=-1;Vec4 a,b;float x,y,z,d;
      if(obj==st_obj(sStAtkBy)){from=sStAtkBy;to=sStAtkBack>=0?sStAtkBack:sStAtkAt;}else if(obj==st_obj(sStAtkBack)){from=sStAtkBack;to=sStAtkBy;}
      if(from>=0){BtlCharApi_GetPos(st_obj(from),&a);BtlCharApi_GetPos(st_obj(to),&b);if(st_chapter()==6&&sStAtkEvent==7){a.y-=st_height(from)*0x999999p-24f;b.y-=st_height(to)*0x999999p-24f;}x=b.x-a.x;y=b.y-a.y;z=b.z-a.z;d=Port_sqrtf(x*x+y*y+z*z);
        if(d>0xa3d70ap-30f){out[0]=x/d;out[1]=y/d;out[2]=z/d;out[3]=0;return 1;}}
    }return 0;
}






void Port_StoryShotReport(s32 owner, f32 x, f32 y, f32 z) {
    if (sStAtkFrames <= 0 || sStSbStage < 1 || sStAtkBy < 0 || owner != sStAtkBy || st_chapter() < 0) return;
    sStSbBall.x = x; sStSbBall.y = y; sStSbBall.z = z; sStSbBall.w = 0x800000p-23f;
    sStSbSeen = 1;
}
void Port_StoryShotSteer(int objId, float *pos, float *dir) {
    if(Port_StorySkyAim(objId,dir))return;
    if (sStAtkFrames <= 0 || sStSbStage < 1 || sStAtkBy < 0 || st_chapter() < 0 || objId != st_obj(sStAtkBy)) return;
    sStSbBall.x = pos[0]; sStSbBall.y = pos[1]; sStSbBall.z = pos[2]; sStSbBall.w = 0x800000p-23f;
    sStSbSeen = 1;sStSbSteered = 1;
    {static int n;Vec4 v;if(n<400&&sStAtkAt>=0){n++;BtlCharApi_GetPos(st_obj(sStAtkAt),&v);Port_Dbg3("story spirit bomb steer",sStSbStage,(int)(st_dist(&v,&sStSbBall)*0xa00000p-20f),(int)(st_height(sStAtkAt)*0xa00000p-20f),sStAtkFrames);}}
    if (sStSbFlip) { dir[0] = -dir[0]; dir[1] = -dir[1]; dir[2] = -dir[2]; sStSbFlip = 0; }
}


int Port_StorySpiritBallVelocity(int objId, float *pos, float *vel, float *dir) {
    (void)objId; (void)pos; (void)vel; (void)dir;
    return 0;
}

int Port_StorySpiritBallPass(int owner){
    return Port_StoryTechniqueDonor(owner)>=0&&sStSbStage>=1&&sStSbStage<3;
}
int Port_StorySpiritBallPending(int owner){
    return Port_StoryTechniqueDonor(owner)>=0&&sStSbStage>=1&&!sStAtkContact;
}

s32 Port_StoryTeam(s32 actor, s32 team) {

    if(sStRun.active&&sStRun.chapter==6&&sStRun.set==ST_SET_CANON&&sStRun.index==1&&actor==Port_StoryCastActor(9))return 0;

    if(sStAtkFrames>0 && actor==sStAtkBy && st_chapter()>=0 && sStAtkEvent>=0 && stEvents[st_chapter()].event[sStAtkEvent].choreo==5)return 0;
    if (sStSbDodge >= 0 && actor == sStSbDodge && st_chapter() >= 0) return 0;
    return sStSwitchActor >= 0 && actor == sStSwitchActor && st_chapter() >= 0 ? sStSwitchTeam : team;
}







int Port_StoryShieldBystander(int actor){
 return st_chapter()==6&&actor>=0&&actor<16&&
  ((sStAtkFrames>0&&sStAtkEvent==7)||sStEventRun==7)&&actor!=Port_StoryCastActor(3);
}
int Port_StoryProtectedDamage(int actor,int flags){


 if(flags!=0x42B&&sStAtkFrames>0&&Port_StoryGenkiCast(sStAtkBy)>=0&&
    (actor==sStAtkBy||actor==sStAtkAt||actor==sStSbGohan))return 1;

 {static int inv=-1;extern char*getenv(const char*);if(inv<0)inv=getenv("BT3_STORY_INVULN_PROBE")!=0;
  if(inv&&st_chapter()>=0&&actor>=0&&actor<16&&flags!=0x42B&&Port_Team(actor)==0&&!(sStAtkFrames>0&&actor==sStAtkAt))return 1;}

 if(st_chapter()==0&&sStAtkFrames>0&&actor==sStAtkAt&&flags!=0x42B)return 1;
 if(st_chapter()!=6||actor<0||actor>=16||flags==0x42B)return 0;
 if((sStAtkFrames>0&&sStAtkEvent==7)||sStEventRun==7){
  extern char*getenv(const char*);if(getenv("BT3_STORY_WAVE_PROBE"))Port_Dbg3("story shield damage admission",actor,flags,st_hp(actor),sStAtkFrames);
  return actor!=Port_StoryCastActor(3)||(sStAtkFrames>0&&!(flags&0x2000000));
 }
 return 0;
}



static int st_punch_armor(int by,int at){
 int ch=st_chapter(),i,bc=-1,ac=-1;
 if(ch<0||by<0||at<0||by>=16||at>=16||by==at)return 0;
 if(sStRun.active)return 0;
 if(sStAtkFrames>0&&(by==sStAtkBy||by==sStAtkBack))return 0;
 for(i=0;i<16;i++){int a=Port_StoryCastActor(i);if(a<0)continue;if(a==by&&bc<0)bc=i;if(a==at&&ac<0)ac=i;}
 return ST_PunchArmor(ch,bc,ac);
}
int Port_StoryPunchArmor(int by,int at,int kind,int react,int byChara){
 int armour=st_punch_armor(by,at)&&ST_PunchArmorForm(st_chapter(),byChara);
 {static int log=-1;extern char*getenv(const char*);if(log<0)log=getenv("BT3_STORY_PUNCH_LOG")!=0;
  if(log&&st_chapter()>=0)Port_Dbg3(armour?"story punch armor":"story punch native",by,at,kind,react);}
 return armour;
}





int Port_StoryNodeHidden(void*obj,int node){
 static int lo=-2,hi=-1,all=0;int a;
 if(lo==-2){extern char*getenv(const char*);const char*e=getenv("BT3_STORY_TAIL_NODES");
  lo=4;hi=7;all=getenv("BT3_STORY_TAIL_ALL")!=0;
  if(e){int v=0,which=0;lo=hi=0;for(;*e;e++){if(*e>='0'&&*e<='9')v=v*10+(*e-'0');else if(*e=='-'&&!which){lo=v;v=0;which=1;}}if(which)hi=v;else lo=hi=-1;}}
 if(node<lo||node>hi||st_chapter()<0||!obj)return 0;
 if(ST_GohanTailAbsent(st_chapter())){for(a=0;a<stCasts[st_chapter()].count;a++){int actor=Port_StoryCastActor(a);if(actor>=0&&BtlCharApi_GetChara(st_obj(actor))==13){extern int Port_StoryVisualObjectId(int,int);if((void*)BtlObj_Get(st_obj(actor))==obj||(void*)BtlObj_Get(Port_StoryVisualObjectId(actor,st_obj(actor)))==obj)return 1;}}}
 if(!sStTailCut&&!all)return 0;
 for(a=0;a<16;a++)if((all||(sStTailCut>>a&1u))&&Port_FighterObjId(a)>=0){extern int Port_StoryVisualObjectId(int,int);int id=Port_FighterObjId(a);if((void*)BtlObj_Get(id)==obj||(void*)BtlObj_Get(Port_StoryVisualObjectId(a,id))==obj)return 1;}
 return 0;
}

s32 Port_StoryRetired(s32 actor){return st_chapter()>=0&&actor>=0&&actor<32&&(sStGoneActors>>actor&1u);}

s32 Port_StoryHeld(s32 actor) {
 if(st_chapter()==2&&sStCh3Landed&&(actor==sStBeamLead||actor==sStBeamRival))return 1;
    if(st_chapter()==2&&sStBeamMovie&&actor==sStBeamRival)return 0;
    if(Port_StoryStillPoseActive(actor))return 1;
    if(st_chapter()==6&&sStRun.active&&sStRun.set==ST_SET_CANON&&sStRun.index==1&&actor==Port_StoryCastActor(9))return 1;
    if(actor==sStSbThrower&&Port_StorySpiritBallPending(actor))return 1;
    if(Port_StoryYamchaCorpseActive()&&actor==Port_StoryCastActor(1))return 1;
    if(st_chapter()==3&&actor>=0&&actor<32&&(sStDownActors>>actor&1u))return 1;
    if(st_chapter()==11&&actor>=0&&actor<32&&(sStDownActors>>actor&1u)&&actor==Port_StoryCastActor(4))return 1;
    if(sStRun.active&&actor>=0&&actor<32&&(sStRun.actors>>actor&1u))return 1;
    if(sStAtkFrames>0&&actor>=0&&actor!=sStAtkBy&&actor!=sStAtkAt&&actor!=sStAtkBack&&!(sStSbStage==3&&actor==sStSbGohan))return 1;
    if(sStAtkFrames>0&&sStAtkEvent>=0&&st_chapter()>=0&&stEvents[st_chapter()].event[sStAtkEvent].choreo==6&&(actor==sStAtkBy||actor==sStAtkAt))return 1;
    if (sStMoonFrames > 0 && actor >= 0 && actor == sStMoonTarget && st_chapter() >= 0) {
        return 1;
    }
    if (sStAtkFrames > 0 && sStSbStage >= 1 && sStSbStage < 3 && actor >= 0 && actor == sStSbGohan && st_chapter() >= 0) {
        return 1;
    }
    if (sStAtkFrames > 0 && !sStAtkFree && actor >= 0 && actor == sStAtkAt && st_chapter() >= 0 && sStAtkEvent >= 0 &&
        stEvents[st_chapter()].event[sStAtkEvent].choreo != 6) {
        return 1;
    }
    return sStBeamFrames > 0 && !sStBeamLanded && actor >= 0 && (actor == sStBeamLead || actor == sStBeamRival) && st_chapter() >= 0;
}
# 3989 "port/include/mod_story_scene.inc"
int Port_StorySceneOwns(int actor){return sStRun.active&&sStRun.chapter>=0&&actor>=0&&actor<32&&(sStRun.actors>>actor&1u);}
int Port_StoryGroundedBody(int actor){
 if(Port_StoryYamchaCorpseActive()&&actor==Port_StoryCastActor(1))return 1;
 if(Port_StoryStillPoseActive(actor))return 1;
 return st_chapter()>=0&&actor>=0&&actor<32&&st_down(actor);
}
static int st_static_attack_placement(int actor){
 if(st_chapter()<0||sStAtkFrames<=0||sStAtkContact||sStAtkFree||!sStAttackPlacement)return -1;
 if(actor==sStAtkAt&&(sStAttackPlacement&1))return 0;
 if(actor==sStAtkBy&&(sStAttackPlacement&2))return 1;
 return -1;
}


static int st_hold_pair_placement(int actor){
 if((sStBeamMovie&&actor==sStBeamRival)||!sStHoldPair||st_chapter()!=2||actor<0||(actor!=sStBeamLead&&actor!=sStBeamRival))return 0;

 if(sStBeamFrames>0&&!sStBeamLanded)return 1;
 return !sStEventPost&&sStRun.active&&sStRun.chapter==2&&sStEventRun>=0&&
  sStEventRun<stEvents[2].count&&stEvents[2].event[sStEventRun].kind==ST_EVENT_BEAM;
}
static int st_shield_spread(int actor){return st_chapter()==6&&actor==sStRun.cast[3]&&!sStShieldPostReady&&((sStAtkEvent==7&&sStAtkFrames>0)||(sStEventRun==7&&sStKienDone&&!sStEventPost));}
int Port_StoryScenePlacementOwned(int actor){
 if(st_ch9_pod_scene()&&actor==sStRun.rival)return 1;
 if(st_chapter()==3&&sStMoonFrames>0&&sStMoonShotPlaced&&
    ((actor==sStMoonShooter&&!sStMoonTailAt)||(actor==sStMoonTarget&&sStMoonRev<2)))return 1;
 if(sStSv>=0&&actor==sStSv)return 1;
 if(st_shield_spread(actor))return 1;
 if((sStRescueActive||(sStRescueDone&&sStRun.active&&sStRun.chapter==6&&sStRun.set==ST_SET_EVENT0+8&&sStEventPost))&&st_rescue_role(actor)>=0)return 1;
 if(st_shield_post_owned(actor))return 1;
 if(sStKienActive&&st_kien_role(actor)>=0)return 1;
 if(sStAssaultActive&&st_assault_role(actor)>=0)return 1;
 if(st_assault_charge_owns(actor))return 1;
 if(sStElbowGohanReady&&sStRun.active&&sStRun.chapter==6&&sStRun.set==ST_SET_EVENT0+6&&actor==sStRun.cast[4])return 1;
 if(sStElbowActive&&(actor==sStRun.cast[8]||actor==sStRun.cast[3]||actor==sStRun.cast[2]))return 1;
 if(sStPlantActive&&st_chapter()==6){int i;for(i=0;i<7;i++)if(actor==Port_StoryCastActor(stPlantCast[i]))return 1;}
 if(sStArmBeat&&st_chapter()==6&&(actor==sStRun.cast[0]||actor==sStRun.cast[8]))return 1;
 if(st_chapter()==6&&sStAtkFrames>0&&sStAtkEvent==0&&(actor==sStAtkBy||actor==sStAtkAt))return 1;
 if(st_yamcha_mourns(actor))return 1;
 if(st_gohan_recoil_owned(actor))return 1;
 if(sStChaoPair&&sStRun.active&&sStRun.chapter==6&&!sStEventPost&&(actor==sStChaoBy||actor==sStChaoAt))return 1;
 if(sStTailActive&&(!sStTailToGohan||!sStEventHit||actor==sStTailG)&&(actor==sStTailG||actor==sStTailR)&&st_chapter()==2)return 1;
 if(sStRun.active&&sStRun.chapter==1&&sStRun.set==ST_SET_CANON&&sStCh2Strike>0&&(actor==sStRun.carrier||actor==sStRun.cast[0]))return 1;
 if(st_hold_pair_placement(actor))return 1;
 if(Port_StoryYamchaCorpseActive()&&actor==Port_StoryCastActor(1))return 1;
 if(Port_StoryStillPoseActive(actor))return 1;
 if(st_static_attack_placement(actor)>=0)return 1;
 return st_chapter()==6&&sStRun.active&&actor>=0&&actor<32&&(sStRun.actors>>actor&1u);
}




static int st_down_floor_placement(int actor){
 static int chapter=-1,last[32],valid[32];static Vec4 anchor[32];Vec4 p;int ch=st_chapter(),i;
 extern int Port_StoryNativeMovieActive(int);

 if(sStRun.active&&sStRun.departing&&(actor==sStRun.rival||(actor>=0&&actor<32&&(sStDepartActors>>actor&1u))))return 0;
 if(ch==3&&sStMoonFrames>0&&((actor==sStMoonTarget&&sStMoonRev>=1)||
    (actor==Port_StoryCastActor(2)&&sStMoonFallValid&&(sStMoonRev==3||sStMoonRev==4))))return 0;
 if(ch<0||actor<0||actor>=32||!BtlStage_IsReady()||!st_down(actor)||Port_StorySceneParked(actor)||(Port_StoryRetired(actor)&&!(sStDownActors>>actor&1u)))return 0;
 if((sStRun.active&&sStRun.chapter==1&&sStRun.set==ST_SET_CANON&&sStCh2Strike>0&&(actor==sStRun.carrier||actor==sStRun.cast[0]))||Port_StoryNativeMovieActive(actor)||st_hold_pair_placement(actor)||
    (sStAtkFrames>0&&(actor==sStAtkBy||actor==sStAtkAt||actor==sStAtkBack))||
    (sStBeamFrames>0&&!sStBeamLanded&&(actor==sStBeamLead||actor==sStBeamRival)))return 0;
 if(chapter!=ch){chapter=ch;for(i=0;i<32;i++)valid[i]=0;}
 BtlCharApi_GetPos(st_obj(actor),&p);
 if(!valid[actor]||sStFightFrames<last[actor]||sStFightFrames-last[actor]>=15||
    p.x-anchor[actor].x>0x800000p-23f||anchor[actor].x-p.x>0x800000p-23f||p.z-anchor[actor].z>0x800000p-23f||anchor[actor].z-p.z>0x800000p-23f){
  st_scene_ground_actor(actor);BtlCharApi_GetPos(st_obj(actor),&anchor[actor]);p=anchor[actor];last[actor]=sStFightFrames;valid[actor]=1;
 }
 p.y=anchor[actor].y;BtlCtrl_SetPos(actor,&p);
 {extern void Port_StoryCommitGroundedBody(int);Port_StoryCommitGroundedBody(actor);}
 if(Port_StoryStillPoseActive(actor))sStStillPos[actor]=p;
 return 1;
}
void Port_StoryRestoreEndingPlacement(int actor){
 if(st_ch9_pod_scene()&&actor==sStRun.rival){st_ch9_crawl_pose();return;}
 if(st_chapter()==3&&sStMoonFrames>0&&sStMoonShotPlaced){
  if(actor==sStMoonShooter&&!sStMoonTailAt){Port_StoryResetSceneOffset(actor);BtlCtrl_SetPos(actor,&sStMoonShotRoot);BtlCtrl_SetRot(actor,&sStMoonShotRot);return;}
  if(actor==sStMoonTarget&&sStMoonRev<2){Port_StoryResetSceneOffset(actor);BtlCtrl_SetPos(actor,&sStMoonApeRoot);return;}
 }
 if(st_shield_spread(actor)){st_shield_reaction(actor);return;}
 if(sStSv>=0&&actor==sStSv){extern void Port_StoryCommitSampledRoot(int);BtlCtrl_SetPos(actor,&sStSvPos);BtlCtrl_SetRot(actor,&sStSvRot);{extern char*getenv(const char*);extern int atoi(const char*);const char*bank=getenv("BT3_STORY_SURVEY_BANK"),*spanEnv=getenv("BT3_STORY_SURVEY_SPAN");int span=spanEnv?atoi(spanEnv):12,motion,frame;if(span<12||span>600)span=12;motion=sStSvN?sStSvList[(sStSvK/span)%sStSvN]:sStSvFrom+sStSvK/span;frame=spanEnv?sStSvK%span:6+((sStSvK%12)/4)*8;if(bank)st_ch8_clip(actor,atoi(bank),motion,frame*256);else if(getenv("BT3_STORY_SURVEY_OWN")){extern int Port_StorySampleOwnMotionQ8(int,int,int);Port_StorySampleOwnMotionQ8(actor,motion,frame*256);}else Port_StorySampleMotion(actor,motion,frame);}Port_StoryCommitSampledRoot(actor);return;}
 if((sStRescueActive||(sStRescueDone&&sStRun.active&&sStRun.chapter==6&&sStRun.set==ST_SET_EVENT0+8&&sStEventPost))&&st_rescue_role(actor)>=0){st_rescue_pose(actor);return;}
 if(st_shield_post_owned(actor)){st_shield_post_pose(actor);return;}
 if(sStKienActive&&st_kien_role(actor)>=0){st_kien_pose(actor);return;}
 if(sStAssaultActive&&st_assault_role(actor)>=0){st_assault_pose(actor);return;}
 if(st_assault_charge_owns(actor)){BtlCtrl_SetPos(actor,&asRoot[AS_T]);BtlCtrl_SetRot(actor,&asRot[AS_T]);Port_StorySampleMotion(actor,52,41);st_ch5_ground_pose(actor,asRoot[AS_T].y);return;}
 if(sStElbowGohanReady&&sStRun.active&&sStRun.chapter==6&&sStRun.set==ST_SET_EVENT0+6&&actor==sStRun.cast[4]){BtlCtrl_SetPos(actor,&sStElbowGohanPos);Port_StorySampleMotion(actor,0,0);Port_StoryCommitSampledRoot(actor);st_ch5_ground_pose(actor,sStElbowGohanPos.y);return;}
 if(sStElbowActive&&(actor==sStRun.cast[8]||actor==sStRun.cast[3]||actor==sStRun.cast[2])){st_ch8_elbow_pose(actor);return;}
 if(sStPlantActive&&st_chapter()==6){int i;for(i=0;i<7;i++)if(actor==Port_StoryCastActor(stPlantCast[i])){st_ch8_plant_pose(actor);return;}}
 if(sStArmBeat&&st_chapter()==6&&(actor==sStRun.cast[0]||actor==sStRun.cast[8])){st_ch8_arm_pose(actor);return;}
 if(st_chapter()==6&&sStAtkFrames>0&&sStAtkEvent==0&&(actor==sStAtkBy||actor==sStAtkAt)){st_ch8_fireworks_pose(actor);return;}
 if(st_chapter()==2&&sStCh3Landed&&(actor==sStBeamLead||actor==sStBeamRival)){
  if(sStCh3EndingReady){int i=actor==sStBeamLead?0:2;BtlCtrl_SetPos(actor,&sStCh3EndingPos[i]);BtlCtrl_SetRot(actor,&sStCh3EndingRot[i]);}
  Port_StorySampleMotion(actor,actor==sStBeamLead?0xD5:186,10000);st_down_floor_placement(actor);return;
 }

 if(st_chapter()==3&&sStMoonFallValid&&actor==Port_StoryCastActor(2)){
   if(sStMoonFrames>0&&sStMoonRev==3){float t=(sStMoonFrames-sStMoonRevAt)/0xc00000p-18f;Vec4 p=sStMoonFallFloor;if(t>1)t=1;p.y-=st_height(actor)*0xc00000p-23f*(1-t*t);BtlCtrl_SetPos(actor,&p);return;}
   if(sStMoonFrames>0&&sStMoonRev==4){BtlCtrl_SetPos(actor,&sStMoonFallFloor);return;}
   Port_StorySampleMotion(actor,186,10000);BtlCtrl_SetPos(actor,&sStMoonFallFloor);st_down_floor_placement(actor);return;
 }

 if(st_chapter()==3&&sStMoonTailAt&&actor==sStMoonShooter){int f=sStMoonFrames-sStMoonTailAt;
  if(f>20&&sStMoonRev){float k=(f-20)/0x900000p-19f;Vec4 p;if(k>1)k=1;k=k*k*(3-2*k);p=sStMoonRetreatFrom;p.x+=(sStMoonRetreatTo.x-p.x)*k;p.y+=(sStMoonRetreatTo.y-p.y)*k;p.z+=(sStMoonRetreatTo.z-p.z)*k;BtlCtrl_SetPos(actor,&p);return;}

  if(f>=12&&f<=20){Vec4 p,hand,t;float h=st_height(actor),k=(f-12)/0x800000p-20f,dx,dy,dz,d;
   if(k>1)k=1;k=k*k*(3-2*k);st_tail_base(sStMoonTarget,&t);st_vnode(actor,0x23,&hand);BtlCharApi_GetPos(st_obj(actor),&p);
   dx=t.x-hand.x;dy=t.y-hand.y;dz=t.z-hand.z;d=Port_sqrtf(dx*dx+dy*dy+dz*dz);
   if(d>h*0x800000p-22f){float cap=h*0x800000p-22f/d;dx*=cap;dy*=cap;dz*=cap;}
   p.x+=dx*k;p.y+=dy*k;p.z+=dz*k;if(st_finite_pos(&p))BtlCtrl_SetPos(actor,&p);return;
  }
 }

 if(st_gohan_recoil_owned(actor)){st_gohan_recoil_place(actor);return;}
 if(st_chapter()==2&&sStRun.active&&sStRun.set==ST_SET_CANON&&actor==sStRun.cast[4]){
  int g=sStRun.cast[0];Vec4 chest,rot,p;float h=st_height(g);
  BtlCharApi_GetNodePos(st_obj(g),3,&chest);BtlCharApi_GetRot(st_obj(g),&rot);
  p=chest;p.x+=Port_cosf(rot.y)*h*0xa66666p-24f;p.z-=Port_sinf(rot.y)*h*0xa66666p-24f;p.y=BtlCharApi_GetGroundY(st_obj(g));p.w=1;
  BtlCtrl_SetPos(actor,&p);rot.x=rot.z=0;rot.y=Port_atan2f(chest.x-p.x,chest.z-p.z);BtlCtrl_SetRot(actor,&rot);
  Port_StorySampleMotion(actor,388,32);st_scene_ground_actor(actor);Port_StoryCommitSampledRoot(actor);st_ch5_ground_pose(actor,p.y);return;
 }

 if(st_chapter()==2&&sStRun.active&&sStRun.set==ST_SET_CANON&&actor==sStRun.cast[0]&&st_down(actor)){


  Port_StorySampleMotion(actor,0xD5,10000);st_down_floor_placement(actor);return;
 }

 if(st_yamcha_mourns(actor)){st_yamcha_mourning_pose(actor);return;}
 if(st_chapter()==6&&sStAtkFrames>0&&sStAtkEvent==3&&actor==sStAtkBy){extern void Port_StoryAttachBack(int,int,float);Port_StoryAttachBack(st_obj(actor),st_obj(sStAtkAt),st_height(sStAtkAt)*0xc28f5cp-26f);return;}
 if(sStChaoPair&&sStRun.active&&sStRun.chapter==6&&!sStEventPost&&(actor==sStChaoBy||actor==sStChaoAt)){st_chao_pair_sample(actor);return;}
 if(sStTailActive&&(!sStTailToGohan||!sStEventHit||actor==sStTailG)&&(actor==sStTailG||actor==sStTailR)&&st_chapter()==2){st_tail_sample(actor);return;}
 if(sStRun.active&&sStRun.chapter==1&&sStRun.set==ST_SET_CANON&&sStCh2Strike>0&&(actor==sStRun.carrier||actor==sStRun.cast[0])){
  int q=sStCh2DrawQ8,f=q/256,r=actor==sStRun.carrier;
  BtlCtrl_SetPos(actor,r?&sStCh2Root:&sStCh2VictimRoot);BtlCtrl_SetRot(actor,r?&sStCh2Rot:&sStCh2VictimRot);
  if(r)Port_StorySampleMotionQ8(actor,f<=14?0x47:0x49,f<=14?q:f<34&&f>=22?8*256:f<22?q-14*256:q-26*256);
  else Port_StorySampleMotionQ8(actor,f<22?0:0xAE,f<22?0:q-22*256);return;
 }
 if(sStRun.active&&sStRun.chapter==1&&sStRun.set==ST_SET_CANON&&sStCh2Strike==0&&(actor==sStRun.carrier||actor==sStRun.carried)){st_ch2_pair_frame();return;}
 if(st_hold_pair_placement(actor)){
  if(sStBeamMovie&&actor==sStBeamLead){extern int Port_StorySbcHelperVisible(void),Port_StorySbcHasContact(void);
   if(!Port_StorySbcHelperVisible()||!Port_StorySbcHasContact()){
    Vec4 own,left,right,chest,rot;
    BtlCharApi_GetPos(st_obj(actor),&own);BtlCharApi_GetNodePos(st_obj(actor),0x15,&left);BtlCharApi_GetNodePos(st_obj(actor),0x23,&right);
    BtlCharApi_GetNodePos(st_obj(sStBeamRival),17,&chest);BtlCharApi_GetRot(st_obj(sStBeamRival),&rot);
    if(sStGripWristReady){float co=Port_cosf(rot.y),si=Port_sinf(rot.y);chest.x+=co*sStGripWristOffset.x+si*sStGripWristOffset.z;chest.y+=sStGripWristOffset.y;chest.z+=-si*sStGripWristOffset.x+co*sStGripWristOffset.z;}
    own.x+=chest.x-(left.x+right.x)*0x800000p-24f;own.y+=chest.y-(left.y+right.y)*0x800000p-24f;own.z+=chest.z-(left.z+right.z)*0x800000p-24f;
    BtlCtrl_SetPos(actor,&own);BtlCtrl_SetRot(actor,&rot);return;
   }
  }
  BtlCtrl_SetPos(actor,actor==sStBeamLead?&sStBeamLeadPos:&sStBeamPos);BtlCtrl_SetRot(actor,&sStBeamRot);return;
 }
 if(Port_StoryYamchaCorpseActive()&&actor==Port_StoryCastActor(1)){BtlCtrl_SetPos(actor,&sStYamchaAnchor);BtlCtrl_SetRot(actor,&sStYamchaRot);return;}
 if(Port_StoryStillPoseActive(actor)){BtlCtrl_SetPos(actor,&sStStillPos[actor]);st_down_floor_placement(actor);BtlCtrl_SetRot(actor,&sStStillRot[actor]);return;}
 if(st_down_floor_placement(actor))return;
 int slot=st_static_attack_placement(actor);
 if(st_chapter()==6&&sStRun.active&&sStRun.set==ST_SET_CANON&&!sStRun.departing&&sStEndingGokuReady&&
    actor==Port_StoryCastActor(6)&&sStFormActor!=actor&&(sStRun.actors>>actor&1u)){
  BtlCtrl_SetPos(actor,&sStEndingGokuAnchor);return;
 }




 if(slot>=0){if(st_chapter()==0)Port_StoryResetSceneOffset(actor);BtlCtrl_SetPos(actor,&sStAttackPos[slot]);BtlCtrl_SetRot(actor,&sStAttackRot[slot]);return;}
 slot=-1;
 if(st_chapter()==6&&sStRun.active&&sStRun.set==ST_SET_EVENT0+2&&sStNappaIntroAnchorReady&&actor==Port_StoryCastActor(8)){
  BtlCtrl_SetPos(actor,&sStNappaIntroAnchor);return;
 }
 if(st_chapter()!=6||!sStRun.active||sStRun.set!=ST_SET_CANON||sStRun.index>1||!sStEndingAnchorReady)return;
 if(actor==Port_StoryCastActor(9))slot=0;else if(actor==Port_StoryCastActor(8))slot=1;
 if(slot>=0)BtlCtrl_SetPos(actor,&sStEndingDrawAnchor[slot]);
 {extern char*getenv(const char*);if(slot==1&&sStRun.frames%30==0&&getenv("BT3_STORY_SCENE_LOG")){
   Vec4 p,head;int v=Port_StoryCastActor(9);
   BtlCharApi_GetPos(st_obj(actor),&p);Port_Dbg3("story ending nappa root",sStRun.frames,(int)(p.x*100),(int)(p.y*100),(int)(p.z*100));
   BtlCharApi_GetNodePos(st_obj(actor),0x2E,&head);Port_Dbg3("story ending nappa head",(int)(st_height(actor)*100),(int)(head.x*100),(int)(head.y*100),(int)(head.z*100));
   BtlCharApi_GetPos(st_obj(v),&p);Port_Dbg3("story ending vegeta root",sStRun.index,(int)(p.x*100),(int)(p.y*100),(int)(p.z*100));
   Port_Dbg3("story ending camera eye",sStRun.index,(int)(sStRun.exitEye.x*100),(int)(sStRun.exitEye.y*100),(int)(sStRun.exitEye.z*100));
 }}
}



extern void BtlChar_SetFxBit(void*,int),BtlChar_ClearFlag(void*,int);
extern void BtlCharSnd_PlayCommonFar(void*,int);
extern int BtlParam_GetChargeLoopSound(void*);
extern void Port_StoryHitFx(int);
extern void Port_StoryChargeSpark(int,int);
extern void Port_StoryFaceFrame(int actor,int mode);


int Port_StoryJawQ12(int actor){
 if(sStRun.active&&actor>=0&&actor<16&&(sStSurprisedActors>>actor&1u)&&BtlCharApi_GetChara(st_obj(actor))==13){
  if(sStRun.chapter==3&&actor==sStRun.actor)return 0;
  return 2500;
 }

 if(st_chapter()!=2)return 0;
 if(sStBeamFrames>0&&(actor==sStBeamLead||actor==sStBeamRival))return 0;
 if(!sStRun.active)return 0;
 if(sStEventRun==0&&actor==sStRun.rival&&sStEventHit){int f=sStGohanFrames-25;
  if(f<0||f>143)return 0;
  if(f<4)return 600+f*600;
  if(f<25)return 2400;
  return 1600;
 }

 return 0;
}
void Port_StoryFxFrame(int actor){
 int charge=0,beamCharge=0,kid=-1;unsigned pending;void*c;
 if(actor<0||actor>=16)return;
 c=BtlChar_Get(actor);if(!c)return;
 {int mode=-1;
  if(sStRun.active&&st_chapter()>=0&&(sStRun.actors>>actor&1u)){
   mode=actor==sStRun.actor&&sStHoldIntroFrames==0?3:-1;
   if(sStEventRun>=0&&stEvents[sStRun.chapter].event[sStEventRun].kind==ST_EVENT_GOHAN&&
      actor==sStRun.rival&&sStEventHit&&sStGohanFrames<=25 +143)mode=22;
  }
  if(st_chapter()==2&&sStHoldPair&&!sStBeamBlood&&actor==sStBeamRival)mode=7;
  if(st_chapter()==2&&(sStBeamLanded||sStBeamBlood)&&sStBeamFrames>0&&(actor==sStBeamLead||actor==sStBeamRival))mode=25;
  if(sStRun.active&&(sStSurprisedActors>>actor&1u))mode=BtlCharApi_GetChara(st_obj(actor))==13?23:sStRun.chapter==0&&actor==sStRun.cast[0]?21:20;
  if(sStRun.active&&sStRun.chapter==1&&sStRun.set==ST_SET_CANON&&
     sStCh2Strike>=23&&actor==sStRun.cast[0])mode=(sStCh2Strike>=29&&sStCh2Strike<=37)?28:29;

  if(BtlCharApi_GetChara(st_obj(actor))==13&&actor==Port_StoryCastActor(1)){
   if(sStRun.active&&sStRun.chapter==3&&sStRun.set==ST_SET_INTRO&&sStIntroScared>=56&&!sStIntroPound)mode=26;
   if(sStRun.active&&sStRun.chapter==11&&sStEventRun>=0){const StEvent*e=&stEvents[11].event[sStEventRun];if(e->transformTo==180)mode=26;}
  }
  if(st_chapter()==11&&actor==Port_StoryCastActor(1)&&sStFormActor==actor&&sStFormTarget==180&&BtlCharApi_GetChara(st_obj(actor))==13)mode=26;
  if(sStRun.active&&sStRun.chapter==18&&actor==sStRun.cast[0])mode=sStRun.elapsed>=60&&sStRun.elapsed<180?10:9;


  if(sStRun.active&&sStRun.set==ST_SET_INTRO&&(sStRun.chapter==5||sStRun.chapter==21)){
   int role;for(role=0;role<stCasts[sStRun.chapter].count;role++)if(sStRun.cast[role]==actor)break;
   if(actor!=sStRun.actor){
    if(sStRun.chapter==21&&role<5)mode=7;
    else if(sStRun.chapter==5&&role<5)mode=5;
   }else if(sStRun.chapter==21&&sStRun.index==0&&sStRun.frames<32)mode=8;
  }
  if(sStChaoPair&&sStRun.active&&sStRun.chapter==6&&!sStEventPost){
   if(actor==sStChaoAt)mode=7;
   else if(sStRun.index==1&&actor==sStRun.cast[0]&&sStRun.frames<40)mode=8;
  }
  if(st_chapter()==6&&sStAtkFrames>0&&sStAtkEvent==0){if(actor==sStAtkBy)mode=5;else if(actor==sStAtkAt&&sStAtkFrames<62)mode=8;}
  if(sStElbowActive){if(actor==sStRun.cast[8])mode=7;else if(actor==sStRun.cast[3])mode=sStElbowFrame<170?7:sStElbowFrame<188?21:sStElbowFrame<260?10:9;}
  if((sStRescueActive||(sStRescueDone&&sStRun.active&&sStRun.chapter==6&&sStRun.set==ST_SET_EVENT0+8&&sStEventPost))&&st_rescue_role(actor)>=0)mode=actor==sStRun.cast[4]?23:7;
  if(sStRescueActive&&actor==sStRun.cast[8]&&sStRescueFrame>=72)mode=8;
  if(sStRescueDone&&sStRun.active&&sStEventPost&&sStRun.set==ST_SET_EVENT0+8&&actor==sStRun.cast[8])mode=8;
  if(st_shield_post_owned(actor))mode=actor==sStRun.cast[3]?9:23;
  if(st_shield_spread(actor)&&sStShieldHitAge>0)mode=10;
  if(sStKienActive)mode=7;
  if(sStAssaultActive){if(actor==sStRun.cast[4])mode=23;else if(actor==sStRun.cast[0])mode=sStAssaultFrame>=264?9:7;else mode=7;}
  if(st_assault_charge_owns(actor))mode=9;
  if(st_yamcha_mourns(actor))mode=7;
  if(sStArmBeat&&sStRun.chapter==6){if(actor==sStRun.cast[0])mode=sStArmFrame<18?7:10;else if(actor==sStRun.cast[8])mode=7;}
  if(sStRun.active&&sStRun.chapter==6&&sStRun.set==ST_SET_EVENT0+6&&actor==sStRun.cast[4])mode=8;
  if(sStRun.active&&sStRun.chapter==3&&actor==Port_StoryCastActor(1)&&actor==sStRun.actor&&BtlCharApi_GetChara(st_obj(actor))==13)mode=mode==26?30:27;
  if(sStRun.active&&sStRun.chapter==6&&actor==sStRun.actor&&(mode==8||mode==10||mode==20||(mode>=21&&mode<=24)))mode=27;
  if(sStRun.active&&sStRun.chapter==6&&sStRun.set==ST_SET_CANON&&sStRun.index==1&&actor==sStRun.cast[8]&&sStRun.frames>=64)mode=28;
  {extern int Port_FlightEyes(int);int e=Port_FlightEyes(actor);if(e>=0)mode=e;} Port_StoryFaceFrame(actor,mode);
 }
 if((sStRun.active&&sStRun.chapter==6&&sStRun.set==ST_SET_CANON&&sStRun.index==1&&actor==Port_StoryCastActor(8))||(sStAtkFrames>0&&!sStAtkFree&&actor==sStAtkAt)||((sStBeamFrames>0||(st_chapter()==2&&sStCh3Landed))&&(actor==sStBeamLead||actor==sStBeamRival))){int f;for(f=0x42;f<=0x46;f++)BtlChar_ClearFlag(c,f);BtlChar_ClearFlag(c,0x128);}
 if(st_chapter()>=0&&sStEventRun>=0){
  const StEvent*ev=&stEvents[st_chapter()].event[sStEventRun];
  if(ev->kind==ST_EVENT_GOHAN){kid=(int)sStEventTo.w;charge=actor==kid&&!sStEventHit&&(sStGohanFrames>0||sStGohanNative);}
  else if(ev->kind==ST_EVENT_BEAM)beamCharge=charge=actor==sStBeamPartner;
  else if(ev->kind==ST_EVENT_MOON)beamCharge=charge=actor==sStMoonShooter;
  else if(ev->kind==ST_EVENT_SCENE&&!sStEventAlt){int ch=st_chapter();int who=ev->chargeCast>0?Port_StoryCastActor(ev->chargeCast-1):
   ev->attackCast>0&&ev->attackTech>=0?Port_StoryCastActor(ev->attackCast-1):-1;(void)ch;beamCharge=charge=who>=0&&actor==who;
   if(ev->counterCast>0&&actor==Port_StoryCastActor(ev->counterCast-1)&&!sStEventPost)beamCharge=charge=1;
   if(ch==0){beamCharge=0;if(sStEventPost)charge=0;}}
 }
 if(sStAtkFrames>0&&!sStAtkFired&&sStAtkEvent>=0&&actor==sStAtkBy&&st_chapter()>=0&&
    stEvents[st_chapter()].event[sStAtkEvent].choreo==1)beamCharge=charge=1;
 if(sStAtkFrames>0&&sStSbStage==0&&actor==sStSbThrower&&sStAtkEvent>=0&&st_chapter()>=0&&
    stEvents[st_chapter()].event[sStAtkEvent].choreo==4)beamCharge=charge=1;
 if(sStAtkFrames>0&&sStAtkEvent>=0&&st_chapter()>=0&&stEvents[st_chapter()].event[sStAtkEvent].choreo==3){
  if(actor==sStAtkAt&&sStAtkFrames>20&&sStAtkFrames<=70)beamCharge=1;
  if(actor==sStAtkBy&&sStAtkFrames>=(20 +70)/2)beamCharge=charge=1;
 }


 if(sStChaoPair&&sStRun.active&&sStRun.chapter==6&&!sStEventPost)charge=beamCharge=0;
 {extern char*getenv(const char*);if(sStRun.active&&sStRun.chapter==6&&sStRun.set==ST_SET_EVENT0)charge=beamCharge=0;}
 if(st_chapter()==6&&sStAtkFrames>0&&sStAtkEvent==0&&actor==sStAtkBy){charge=1;beamCharge=0;}
 if(sStKienActive||(sStRun.active&&sStRun.chapter==6&&sStEventPost&&(sStRun.set==ST_SET_EVENT0+7||sStRun.set==ST_SET_EVENT0+8))){charge=beamCharge=0;}
 if(sStKienActive){charge=actor==sStRun.cast[2]&&sStKienFrame<112;beamCharge=0;}
 if(sStPowerActive){charge=actor==sStRun.cast[6];beamCharge=0;}
 if(sStAssaultActive){charge=actor==sStRun.cast[0]&&sStAssaultFrame>=264;beamCharge=0;}
 if(sStRun.active&&sStRun.chapter==6&&sStRun.set==ST_SET_EVENT0+4&&sStEventPost)charge=beamCharge=0;
 if((sStAssaultActive&&sStAssaultFrame>=264&&actor==sStRun.cast[0])||st_assault_charge_owns(actor)){charge=1;beamCharge=0;}


 if(sStRescueActive&&actor==sStRun.cast[8]&&sStRescueFrame<72)
    BtlCharSnd_PlayCommonFar(c,BtlParam_GetChargeLoopSound(c));
 if(beamCharge){BtlChar_SetFxBit(c,0x12);}
 if(beamCharge!=sStBeamChargeActive[actor]){Port_StoryChargeSpark(actor,beamCharge);sStBeamChargeActive[actor]=beamCharge;}
 if(sStRun.active&&sStRun.chapter==1&&sStRun.set==ST_SET_INTRO&&sStKameArrival==1&&sStKameFrames<36&&actor==sStRun.cast[2]){BtlChar_SetFxBit(c,4);BtlChar_SetFxBit(c,0x3A);}
 if(sStRun.active&&sStRun.arriving==actor&&sStRun.frames<=40&&(sStRun.bridge||(sStRun.chapter==6&&sStEventPost&&sStRun.set==ST_SET_EVENT0+8&&sStRun.index==2))){BtlChar_SetFxBit(c,4);BtlChar_SetFxBit(c,0x3A);charge=1;}
 if(sStRun.active&&sStRun.departing&&!st_ch9_pod_scene()&&actor==sStRun.rival&&
    (sStRun.chapter<=1?sStEarlyTakeoff>0:sStRun.frames>=9)){BtlChar_SetFxBit(c,4);BtlChar_SetFxBit(c,0x3A);}
 if(sStElbowActive&&actor==sStRun.cast[3]){if(sStElbowFrame<100){BtlChar_SetFxBit(c,4);BtlChar_SetFxBit(c,0x3A);BtlChar_SetFxBit(c,0x13);BtlChar_SetFxBit(c,7);}else if(sStElbowFrame==100)BtlChar_SetFxBit(c,0x14);}
 if(sStElbowActive&&actor==sStRun.cast[2]){if(sStElbowFrame<63){BtlChar_SetFxBit(c,4);BtlChar_SetFxBit(c,0x3A);BtlChar_SetFxBit(c,0x13);BtlChar_SetFxBit(c,7);}else if(sStElbowFrame==63)BtlChar_SetFxBit(c,0x14);}
 if(charge){BtlChar_SetFxBit(c,0x13);BtlChar_SetFxBit(c,7);BtlCharSnd_PlayCommonFar(c,BtlParam_GetChargeLoopSound(c));}
 else if(sStAuraActive[actor])BtlChar_SetFxBit(c,0x14);
 sStAuraActive[actor]=charge;
 pending=sStPresentation[actor];sStPresentation[actor]=0;
 if(pending&1u)BtlCharSnd_PlayCommonFar(c,0x1C);
 if(pending&2u)BtlCharSnd_PlayCommonFar(c,0x45);
 if(pending&8u){BtlCharSnd_PlayCommonFar(c,0x22);
  Port_Dbg3("story CH2 knee landed sound",actor,0x22,sStCh2DrawQ8,sStCh2Contact);}

 if(pending&4u)Port_StoryHitFx(actor);
}

int Port_StoryAssistBlocked(void){
 return st_chapter()>=0&&(sStRun.active||sStEventRun>=0||sStAtkFrames>0||
  sStBeamFrames>0||sStMoonFrames>0||sStIntroFormFrames>0);
}
int Port_StoryEndPending(void){
 s32 ch=st_chapter(),i,a,alive=0;
 if(Port_StoryActive()&&sStBeamFrames>0)return 1;
 if(Port_StoryActive()&&(sStAtkFrames>0||sStMoonFrames>0||sStIntroFormFrames>0||sStEventRun>=0))return 1;
 if(ch<0||!ST_Phased(ch)||sStAltEnd>=0||(sStEventsDone&ST_CanonMask(ch))==ST_CanonMask(ch))return 0;
 for(i=0;i<stCasts[ch].count;i++){a=Port_StoryCastActor(i);if(a>=0&&a<32&&stCasts[ch].actor[i].team==0&&!(sStGoneActors>>a&1u)&&!Port_StorySceneParked(a)&&st_hp(a)>0)alive=1;}
 return alive;
}

int Port_StoryNoRevive(int actor){extern int DFSceneOn(void);if(DFSceneOn())return 1;int ch=st_chapter(),k;if(ch<0||actor<0||actor>=32)return 0;
 if((sStDownActors|sStGoneActors)>>actor&1u)return 1;
 for(k=0;k<stCasts[ch].count;k++)if(Port_StoryCastActor(k)==actor&&stCasts[ch].actor[k].chara==79)return 1;
 return 0;}



static s32 st_rival_now(s32 chapter) {
    const StCast *c = &stCasts[chapter];
    s32 i, a;
    for (i = 0; i < c->count; i++) {
        if (c->actor[i].team != 1 || ((c->actor[i].flags & 1) && !(c->actor[i].flags & 2))) continue;
        a = Port_StoryCastActor(i);
        if (a < 0 || a >= 32 || (sStGoneActors >> a & 1u) || Port_StorySceneParked(a)) continue;
        return a;
    }
    if(chapter==6&&(sStEventsDone&7u)==3u)return Port_StoryCastActor(10);
    return -1;
}


static s32 st_event_due(const StEvent *ev, s32 rival, s32 hp) {
    s32 max;
    if(st_chapter()==11&&ev==&stEvents[11].event[12]){
        int ape=Port_StoryCastActor(1),mx=ape>=0?BtlCharApi_GetHpMax(st_obj(ape)):0;
        return mx>0&&st_hp(ape)*100LL<=mx*30LL&&sStFightFrames-sStLastEventEnd>=ev->threshold*30;
    }
    if(st_chapter()==6&&ev==&stEvents[6].event[9]&&sStFightFrames-sStLastEventEnd<10*30)return 0;
    if(st_chapter()==6&&ev==&stEvents[6].event[10]&&sStFightFrames-sStLastEventEnd<8*30)return 0;
    switch (ev->trigger) {
    case ST_TRIG_TIME:
        return sStFightFrames >= ev->threshold * 30;
    case ST_TRIG_AFTER:
        return sStFightFrames - sStLastEventEnd >= ev->threshold * 30;
    case ST_TRIG_RIVAL_PCT:
        max = rival >= 0 ? (s32)BtlCharApi_GetHpMax(st_obj(rival)) : 0;
        return hp > 0 && max > 0 && (long long)hp * 100 <= (long long)ev->threshold * max;
    default:
        return hp > 0 && hp <= ev->threshold;
    }
}


static s32 st_event_update(s32 chapter) {
    const StEvents *evs = &stEvents[chapter];
    s32 i, hp, rival;
    if(chapter==6&&sStStillPendingActors){int actor,tien=Port_StoryCastActor(0);extern int Port_StoryCaptureStillPose(int,int);
      for(actor=0;actor<32;actor++)if((sStStillPendingActors>>actor&1u)&&!(sStStillActors>>actor&1u) ){
        st_scene_ground_actor(actor);



        if(!Port_StoryCaptureStillPose(actor,actor==tien))continue;
        BtlCharApi_GetPos(st_obj(actor),&sStStillPos[actor]);BtlCharApi_GetRot(st_obj(actor),&sStStillRot[actor]);
        sStStillActors|=1u<<actor;Port_Dbg3("story corpse pose frozen",actor,actor==Port_StoryCastActor(0),actor==Port_StoryCastActor(3),chapter);
      }
    }
    if (sStEventRun >= 0) {


        if(chapter==2&&sStHoldPair&&sStHoldIntroFrames>0&&
           stEvents[chapter].event[sStEventRun].kind==ST_EVENT_BEAM){
            ++sStHoldIntroFrames;
            st_event_frame(chapter);
            sStRun.actor=sStBeamLead;st_scene_camera();Port_StorySubtitle(-1,0,0);
            if((sStHoldIntroFrames>2&&!BtlCtrl_IsMotionPlaying(sStBeamLead)&&!BtlCtrl_IsMotionPlaying(sStBeamRival))||sStHoldIntroFrames>240){
                sStHoldIntroFrames=0;sStEventCtx.step=40;
            }
            return 1;
        }
        if(chapter==2&&sStTailActive&&sStTailIntro){
          st_event_frame(chapter);Port_StorySubtitle(-1,0,0);
          if(++sStTailIntro>246){sStTailIntro=0;sStEventCtx.step=40;}
          return 1;
        }
        st_scene_beat(&sStEventCtx);
        if (!st_scene_hold(&sStEventCtx)) {
            st_event_finish(chapter);
        } else {
            st_event_frame(chapter);
        }
        return 1;
    }
    if (sStBeamFrames > 0) {
        st_beam_update();
        return 1;
    }
    if (sStMoonFrames > 0) {
        st_moon_update();
        return 1;
    }
    if (sStAtkFrames > 0) {
        st_attack_update(chapter);
        return 1;
    }
    if (chapter == 11 && sStSbLine >= 1 && sStSbLine <= 3) return 1;
    sStEventOffer = -1;
    rival = ST_Phased(chapter) ? st_rival_now(chapter) : st_cast_find(chapter, 1, 0, 0);
    if (evs->count <= 0 || rival < 0) {
        sStEventPressed = 0;
        return 0;
    }
    hp = st_hp(rival);
    if (ST_Phased(chapter) || chapter==3) {
        for (i = 0; i < evs->count && (sStEventsDone >> i & 1u); i++) {
        }
        if(i<evs->count&&evs->event[i].checkpoint){if(sStCheckpoint.chapter!=chapter||sStCheckpoint.event!=i)st_checkpoint_capture(chapter,i);}
        if (i >= evs->count) {
            sStEventPressed = 0;
            return 0;
        }

        {extern char*getenv(const char*);if(chapter==6&&i<2&&getenv("BT3_STORY_WAVE_PROBE")){
            int mx=BtlCharApi_GetHpMax(st_obj(rival)),at=mx*(evs->event[i].threshold-5)/100;
            if(hp>at){st_set_hp(rival,at);hp=st_hp(rival);}
            if(sStFightFrames%30==0)Port_Dbg3("story wave actual hp",i,st_lead_now(chapter),rival,hp);
        }}
        {extern char*getenv(const char*);if(chapter==6&&i==0&&getenv("BT3_STORY_WAVE_KO_PROBE")){st_set_hp(rival,0);hp=0;}}
        if(chapter==6&&i==2){int j;
          for(j=10;j<=14;j++){int foe=Port_StoryCastActor(j);if(j==13||foe<0)continue;
           if(!(sStGoneActors>>foe&1u)&&!Port_StorySceneParked(foe)&&st_hp(foe)>0){sStEventPressed=0;return 0;}}
        }
        if (!st_event_due(&evs->event[i], rival, hp) && !(hp <= 0 && evs->event[i].trigger != ST_TRIG_AFTER)) {
            sStEventPressed = 0;
            return 0;
        }
        if(chapter==11&&i==10){int thrower=Port_StoryCastActor(2);
            if(thrower<0||st_hp(thrower)<=0||Port_StorySceneParked(thrower)||(sStGoneActors>>thrower&1u)){
                sStEventOffer=i;sStEventPressed=0;return 0;
            }
        }
        if (hp <= 0 && evs->event[i].koAlt == 2) {
            sStAltEnd = i;
            sStEventPressed = 0;
            BattleResult_Set(1, 1);
            return 0;
        }
        if (hp <= 0 && st_event_ready(chapter)) {
            sStEventAlt = evs->event[i].koAlt == 1 && evs->event[i].altCount > 0;
            st_event_start(chapter, i);
            return 1;
        }
    } else if(chapter==2){

        i=!(sStEventsDone&4u)?2:!(sStEventsDone&1u)?0:1;
        if((sStEventsDone>>i&1u)||!st_event_due(&evs->event[i],rival,hp)){sStEventPressed=0;return 0;}
    } else {
        for (i = evs->count - 1; i >= 0; i--) {
            if (st_event_due(&evs->event[i], rival, hp)) {
                break;
            }
        }
    }
    if (i < 0 || (sStEventsDone >> i & 1u)) {
        sStEventPressed = 0;
        return 0;
    }
    if (evs->event[i].autoStart) {
        sStEventPressed = 0;
        if (st_event_ready(chapter)) {
            st_event_start(chapter, i);
            return 1;
        }
        return 0;
    }
    sStEventOffer = i;
    if (sStEventPressed) {
        if (st_event_ready(chapter)) {
            sStEventPressed = 0;
            st_event_start(chapter, i);
            return 1;
        }
    }
    return 0;
}




static int st_recoverable_combatant(int a){
 return a>=0&&a<16&&!Port_StorySceneActor(a)&&!Port_StorySceneParked(a)&&
  !((sStGoneActors|sStDownActors)>>a&1u)&&st_hp(a)>0&&a!=sStTiredActor&&!Port_StoryHeld(a);
}
static void st_resume_free_combat(int chapter){
 int k,j,a,n;extern void Port_StoryResumeCombatActor(int,int);
 if(chapter<0||sStRun.active||sStEventRun>=0||sStAtkFrames>0||sStBeamFrames>0||
    sStMoonFrames>0||sStIntroFormFrames>0||sStFormActor>=0||
    (Battle_GetWork()->flags&(0x100|0x200)))return;
 for(k=0;k<stCasts[chapter].count;k++){
  a=Port_StoryCastActor(k);if(!st_recoverable_combatant(a))continue;
  n=gPortTarget[a];
  if(!st_recoverable_combatant(n)||Port_Team(n)==Port_Team(a)){
   n=-1;
   for(j=0;j<stCasts[chapter].count;j++){
    int foe=Port_StoryCastActor(j);
    if(st_recoverable_combatant(foe)&&Port_Team(foe)!=Port_Team(a)){n=foe;break;}
   }
   if(n>=0)gPortTarget[a]=n;
  }
  Port_StoryResumeCombatActor(a,n);
 }
}



static void st_fight_update(void) {
    s32 chapter = st_chapter();
    const StScene *sc;
    s32 i;

    if (chapter < 0 || (Battle_GetWork()->flags & 0x100)) {
        return;
    }

    {int k,a;for(k=0;k<stCasts[chapter].count;k++){a=Port_StoryCastActor(k);if(a>=0&&a<16&&((sStDownActors>>a&1u)||(!Port_StorySceneActor(a)&&st_hp(a)<=0)))st_down_floor_placement(a);}}
    if(chapter==6){int k,a;for(k=10;k<=14;k++){if(k==13)continue;a=Port_StoryCastActor(k);
      {static int probe=-1;extern char*getenv(const char*);if(probe<0)probe=getenv("BT3_STORY_WAVE_PROBE")!=0;
       if(probe&&a>=0&&!Port_StorySceneParked(a)&&st_hp(a)>1000)st_set_hp(a,1000); }

      if(a>=0&&!Port_StorySceneParked(a)&&!(sStGoneActors>>a&1u)&&st_hp(a)<=0&&Port_SequencePartner(a)<0){sStGoneActors|=1u<<a;Port_StoryRemoveActor(a);}
    }}

    if(chapter==6&&!sStRun.active&&sStAtkFrames<=0){int v=Port_StoryCastActor(9),t=st_lead_now(chapter);if(v>=0&&t>=0&&v!=t)st_face(v,t);}
    if (sStEventRun < 0 && sStBeamFrames <= 0) {
        sStFightFrames++;
    }



    {static int sceneProbeDone;extern char*getenv(const char*);extern int atoi(const char*);
     char *event=getenv("BT3_STORY_SCENE_EVENT");
     if(!sceneProbeDone&&getenv("BT3_STORY_PROBE")&&event&&sStFightFrames>=120&&
        !sStRun.active&&sStEventRun<0&&sStBeamFrames<=0){
       int k=atoi(event);
       sceneProbeDone=1;

       if(k==-4&&(chapter==5||chapter==21)){int j;for(j=0;j<stCasts[chapter].count;j++)if(stCasts[chapter].actor[j].team==1){int a=Port_StoryCastActor(j);if(a>=0)st_set_hp(a,0);}}


       if(k==-5&&chapter==6){int j,n=Port_StoryCastActor(8);for(j=0;j<stEvents[6].count;j++){st_event_effects(6,&stEvents[6].event[j],n);sStEventsDone|=1u<<j;Port_StoryEventDone(j);}for(j=0;j<stCasts[6].count;j++)if(stCasts[6].actor[j].team==1)st_set_hp(Port_StoryCastActor(j),0);Port_Dbg3("story private ending state prepared",6,0,0,0);return;}
       if(chapter==6&&(k==-6||k==-7)){

         int prior,preceding=k==-6?3:1,target=Port_StoryCastActor(k==-6?8:13);
         for(prior=0;prior<preceding;prior++){
           st_event_effects(6,&stEvents[6].event[prior],Port_StoryCastActor(prior==0?7:prior==1?13:8));
           sStEventsDone|=1u<<prior;Port_StoryEventDone(prior);
         }
         if(target>=0)st_set_hp(target,0);
         return;
       }
       if(k==-3&&chapter==1){int j;for(j=0;j<stCasts[chapter].count;j++)if(stCasts[chapter].actor[j].team==0){int a=Port_StoryCastActor(j);if(a>=0)st_set_hp(a,0);}}
       if(k==-2&&chapter==6&&getenv("BT3_STORY_GROUND_PROBE")){
         int roles[2]={0,3},j,lead=Port_StoryCastActor(2);Vec4 at,eye;
         Port_StoryEnterActor(lead);Port_StoryReviveActor(lead,BtlCharApi_GetHpMax(st_obj(lead)));st_stage_actor(lead);Port_StoryHandControl(lead);
         for(j=0;j<2;j++){int a=Port_StoryCastActor(roles[j]);Vec4 p;
           Port_StoryEnterActor(a);
           st_place_near(a,lead,0x800000p-22f,j?0xc00000p-23f:(-0xc00000p-23f),0);st_scene_ground_actor(a);
           BtlCharApi_GetPos(st_obj(a),&p);p.y-=st_height(a)*0xa00000p-21f;
           st_set_hp(a,0);sStDownActors|=1u<<a;sStGoneActors|=1u<<a;sStStillPendingActors|=1u<<a;
           BtlCtrl_PlayMotion(a,j?0xD5:0xD6,0,0x0p0f);BtlCtrl_SetPos(a,&p);
         }
         BtlCharApi_GetPos(st_obj(lead),&at);at.y-=0xc00000p-22f;eye=at;eye.x+=0x8c0000p-17f;eye.y-=0x8c0000p-17f;eye.z+=0xc80000p-17f;
         sStCamDrift=0;st_camera_finish(eye,at,st_height(lead),lead,0);
         Port_Dbg3("story isolated airborne corpse probe",chapter,Port_StoryCastActor(0),Port_StoryCastActor(3),lead);
       }
       if(k>=0&&k<stEvents[chapter].count){
         Port_Dbg3("story isolated scene probe",chapter,k,0,0);
         if(chapter==11&&k==11&&getenv("BT3_STORY_MOON_FACE_PROBE")){int role,lead=Port_StoryCastActor(0);for(role=1;role<=3;role++){int a=Port_StoryCastActor(role);if(a<0)continue;Port_StoryEnterActor(a);st_set_hp(a,BtlCharApi_GetHpMax(st_obj(a)));st_stage_actor(a);st_place_near(a,lead,0x800000p-22f,(role-2)*0xc00000p-23f,0);}sStEventsDone=(1u<<11)-1;}
         if(chapter==6&&k==1){


          sStEventsDone|=1u;st_event_effects(chapter,&stEvents[6].event[0],Port_StoryCastActor(7));
         }
         if(chapter==6&&k==2){sStEventsDone|=3u;st_event_effects(chapter,&stEvents[6].event[0],Port_StoryCastActor(7));st_event_effects(chapter,&stEvents[6].event[1],Port_StoryCastActor(13));}
         if(chapter==6&&k==4){int prior;for(prior=0;prior<4;prior++){sStEventsDone|=1u<<prior;st_event_effects(chapter,&stEvents[6].event[prior],Port_StoryCastActor(prior==0?7:prior==1?13:8));}}
         if(chapter==6&&k==7){int prior;for(prior=0;prior<6;prior++){sStEventsDone|=1u<<prior;st_event_effects(chapter,&stEvents[6].event[prior],Port_StoryCastActor(prior==0?7:prior==1?13:8));}}
         if(chapter==6&&(k==6||k==9||k==10)){

          int prior;for(prior=0;prior<k;prior++){sStEventsDone|=1u<<prior;st_event_effects(chapter,&stEvents[6].event[prior],Port_StoryCastActor(prior==0?7:prior==1?13:8));}
         }
         st_event_start(chapter,k);return;
       }
     }
    }


    {extern char*getenv(const char*);static int wholeWait;
     if(chapter==2&&getenv("BT3_STORY_PROBE")&&getenv("BT3_STORY_CH3_WHOLE")&&
        !sStRun.active&&sStEventRun<0&&sStBeamFrames<=0&&sStEventHit&&sStRaditzArmorBroken&&
        !(sStEventsDone&(1u<<1))){if(++wholeWait==45){st_event_start(chapter,1);return;}}
    }
    if(st_checkpoint_restore())return;

    if(chapter==6&&(sStEventsDone&(1u<<4)))st_wardrobe_queue(Port_StoryCastActor(8));
    if(chapter==11){
        if(sStEventsDone&1u)st_wardrobe_queue(Port_StoryCastActor(0));
        if(sStEventsDone&2u)st_wardrobe_queue(Port_StoryCastActor(4));

        if((sStEventsDone&(1u<<6))&&sStEventRun!=6&&!(sStAtkFrames>0&&sStAtkEvent==6)){
            int v=Port_StoryCastActor(4);if(v>=0)sStTailCut|=1u<<v;
        }
        if((sStEventsDone&(1u<<13))&&sStEventRun!=13&&!(sStAtkFrames>0&&sStAtkEvent==13)){
            int g=Port_StoryCastActor(1);if(g>=0)sStTailCut|=1u<<g;
        }
    }
    st_wardrobe_tick();

    if(chapter==6&&(sStEventsDone&(1u<<5))){extern void Port_StoryNappaOutfit(int);Port_StoryNappaOutfit(Port_StoryCastActor(8));}
    st_resume_free_combat(chapter);
    if(chapter==6&&sStCh7ReleaseFrames>0&&!sStRun.active&&sStEventRun<0&&sStAtkFrames<=0){
      int k,a,n=st_rival_now(chapter);extern void Port_StoryReleaseActor(int);
      for(k=0;k<stCasts[chapter].count;k++){a=Port_StoryCastActor(k);
        if(a<0||Port_StorySceneParked(a)||(sStGoneActors>>a&1u)||st_hp(a)<=0)continue;
        if(n>=0&&n!=a&&Port_Team(n)!=Port_Team(a))gPortTarget[a]=n;
        Port_StoryReleaseActor(a);
      }
      --sStCh7ReleaseFrames;
    }



    {static int seeded,waveWait;extern char*getenv(const char*);
     if(chapter==6&&getenv("BT3_STORY_CH7_EXECUTION_PROBE")){
      if(!seeded&&sStFightFrames==1){int a=Port_StoryCastActor(7);Vec4 p;seeded=1;
       BtlCharApi_GetPos(st_obj(a),&p);p.y-=2000;BtlCtrl_SetPos(a,&p);st_set_hp(a,1);
      }
      if(!sStRun.active&&sStEventRun<0&&sStAtkFrames<=0){
       if((sStEventsDone&1u)&&!(sStEventsDone&2u))st_set_hp(Port_StoryCastActor(13),1);
       if((sStEventsDone&2u)&&!(sStEventsDone&4u)&&++waveWait>180){int k;for(k=10;k<=14;k++)if(k!=13)st_set_hp(Port_StoryCastActor(k),0);}
      }
     }}


    {static int finalApplied;extern char*getenv(const char*);
     if(!finalApplied&&chapter==11&&getenv("BT3_STORY_FINAL_KO_PROBE")){
      int k,v=Port_StoryCastActor(4);finalApplied=1;
      for(k=0;k<=14;k++){st_event_effects(chapter,&stEvents[chapter].event[k],v);sStEventsDone|=1u<<k;Port_StoryEventDone(k);}
      st_set_hp(Port_StoryCastActor(0),0);sStLastEventEnd=sStFightFrames;
     }}
    {static int applied;extern char*getenv(const char*);
     if(!applied&&chapter==11&&sStFightFrames==1&&getenv("BT3_STORY_GENKIDAMA_PROBE")){
      int k,v=Port_StoryCastActor(4);applied=1;
      for(k=0;k<10;k++){st_event_effects(chapter,&stEvents[chapter].event[k],v);sStEventsDone|=1u<<k;Port_StoryEventDone(k);}
      st_set_hp(Port_StoryCastActor(0),0);st_set_hp(v,BtlCharApi_GetHpMax(st_obj(v))/5);
      sStLastEventEnd=sStFightFrames;
     }}
    {static int applied;extern char*getenv(const char*);
     if(!applied&&chapter==11&&getenv("BT3_STORY_APE_PHASE_PROBE")){
      const char *mode=getenv("BT3_STORY_APE_PHASE_PROBE");
      int k,v=Port_StoryCastActor(4),sword=!strcmp(mode,"sword");applied=1;
      for(k=0;k<=(sword?5:10);k++){st_event_effects(chapter,&stEvents[chapter].event[k],v);sStEventsDone|=1u<<k;Port_StoryEventDone(k);}
      Port_StoryHandControl(Port_StoryCastActor(1));st_set_hp(Port_StoryCastActor(0),0);
      if(sword&&v>=0){
       Port_StoryGrantForm(v,30);sStFormActor=v;sStFormTarget=30;sStFormWait=0;st_transform_ready(v,30);
       st_set_hp(v,BtlCharApi_GetHpMax(st_obj(v))*2/5);
      }
      sStLastEventEnd=sStFightFrames;
     }
     if(chapter==11&&applied&&(sStEventsDone&(1u<<11))&&!(sStEventsDone&(1u<<12))&&
        sStFormActor<0&&sStFightFrames-sStLastEventEnd>=8*30){
      const char *mode=getenv("BT3_STORY_APE_PHASE_PROBE");
      int ape=Port_StoryCastActor(1);
      if(mode&&!strcmp(mode,"finish")&&ape>=0){
        int low=BtlCharApi_GetHpMax(st_obj(ape))/4;
        if(st_hp(ape)>low)st_set_hp(ape,low);
      }
     }
     if(chapter==11&&(sStEventsDone&(1u<<11))&&!(sStEventsDone&(1u<<12))&&sStFightFrames%15==0&&getenv("BT3_STORY_SCENE_LOG")){
      int g=Port_StoryCastActor(1),k=Port_StoryCastActor(2),v=Port_StoryCastActor(4);extern void Port_StoryControlProbe(int);
      Port_Dbg3("story three-way phase",k,Port_Team(k),Port_Team(g),Port_Team(v));Port_StoryControlProbe(k);Port_StoryControlProbe(g);Port_StoryControlProbe(v);
     }}
    {static int probe=-1,applied,lowered;extern char*getenv(const char*);
     if(probe<0)probe=getenv("BT3_STORY_NAPPA_CHAIN_PROBE")!=0;
     if(probe&&chapter==6){int n=Port_StoryCastActor(8),k;
      if(!applied){applied=1;for(k=0;k<3;k++){int rival=st_rival_now(chapter);sStEventAlt=0;st_event_effects(chapter,&stEvents[chapter].event[k],rival);sStEventsDone|=1u<<k;Port_StoryEventDone(k);}st_set_hp(n,BtlCharApi_GetHpMax(st_obj(n))*89/100);}
      if(sStEventRun<0&&sStAtkFrames<=0){
       if((sStEventsDone&(1u<<3))&&!(lowered&1)&&sStFightFrames-sStLastEventEnd>300){st_set_hp(n,BtlCharApi_GetHpMax(st_obj(n))*60/100);lowered|=1;}
       if((sStEventsDone&(1u<<5))&&!(lowered&2)&&sStFightFrames-sStLastEventEnd>240){st_set_hp(n,BtlCharApi_GetHpMax(st_obj(n))*49/100);lowered|=2;}
       if((sStEventsDone&(1u<<6))&&!(lowered&4)){st_set_hp(n,BtlCharApi_GetHpMax(st_obj(n))*39/100);lowered|=4;}
      }
     }
    }



    {static int probe=-2,applied;extern char*getenv(const char*);
     if(probe==-2)probe=getenv("BT3_STORY_SHIELD_PROBE")!=0;
     if(probe&&chapter==6&&!applied){int k,n=Port_StoryCastActor(8);applied=1;
      for(k=0;k<7;k++){int r=st_rival_now(chapter);sStEventAlt=0;st_event_effects(chapter,&stEvents[chapter].event[k],r);sStEventsDone|=1u<<k;Port_StoryEventDone(k);}
      if(!getenv("BT3_STORY_SHIELD_ALIVE_PROBE")){st_set_hp(Port_StoryCastActor(2),0);st_set_hp(Port_StoryCastActor(3),0);}
      st_set_hp(n,BtlCharApi_GetHpMax(st_obj(n))*39/100);sStLastEventEnd=sStFightFrames;
      Port_Dbg3("story shield probe staged",chapter,Port_StoryCastActor(2),Port_StoryCastActor(3),n);
     }
    }
    {extern char*getenv(const char*);if(chapter==6&&sStFightFrames%15==0&&getenv("BT3_STORY_WAVE_PROBE")){int k;extern void Port_StoryControlProbe(int);for(k=2;k<=6;k++)Port_StoryControlProbe(Port_StoryCastActor(k));}}
    {extern char*getenv(const char*);if(chapter==6&&sStFightFrames%15==0&&getenv("BT3_STORY_WAVE_PROBE")&&!sStRun.active&&sStEventRun<0&&sStAtkFrames<=0){
      Port_Dbg3("story ch7 free boundary",sStEventsDone,st_lead_now(6),st_rival_now(6),sStCh7ReleaseFrames);
    }}
    if (ST_Interlude(chapter)) {
        if (!sStInterludeEnded) { sStInterludeEnded = 1; BattleResult_Set(1, 1); }
        return;
    }
    if(sStFormActor>=0){int v[9];
      if(Port_StoryResourceIO(sStFormActor,0,v)&&v[0]==sStFormTarget){Port_Dbg3("story form confirmed",chapter,sStFormActor,sStFormTarget,0);
       if(chapter==11&&sStAtkFrames>0&&sStAtkEvent==13&&sStFormTarget==13){
         st_scene_ground_actor(sStFormActor);
         Port_StorySampleMotion(sStFormActor,186,10000);
         Fade_Start(1,1,0xaaaaaap-26f);
       }
       if(chapter==11&&sStFormActor==Port_StoryCastActor(4)&&sStFormTarget==29&&(sStEventsDone&(1u<<6))){extern void Port_StoryTailOutfit(int);Port_StoryTailOutfit(sStFormActor);if(sStFormActor>=0&&sStFormActor<32)sStTailCut|=1u<<sStFormActor;}
       if(chapter==11&&sStFormTarget==29&&st_hp(sStFormActor)>0){sStTiredActor=sStFormActor;sStTiredFrames=75;Port_Dbg3("story tired after reversion",chapter,sStFormActor,sStFormTarget,0);}
       sStFormActor=-1;}
      else if(++sStFormWait>300){
       if(chapter==11&&sStAtkFrames>0&&sStAtkEvent==13)Fade_Start(1,1,0xaaaaaap-26f);
       Port_Dbg3("story form failed",chapter,sStFormActor,sStFormTarget,0);sStFormActor=-1;BattleResult_Set(2,1);return;
      }
      else {if(sStFormWait%15==0&&BtlCtrl_IsInterruptible(sStFormActor))st_transform_ready(sStFormActor,sStFormTarget);return;}
    }
    {extern char*getenv(const char*);extern void Port_StoryActorProbe(s32,s32);static int al=-1;if(al<0)al=getenv("BT3_STORY_ACTOR_LOG")!=0;
     if(al&&sStFightFrames%30==0){int i,a;for(i=0;i<stCasts[chapter].count;i++){a=Port_StoryCastActor(i);if(a>=0)Port_StoryActorProbe(a,(sStFightFrames/30)&0xFFFF);}}}
    {extern char*getenv(const char*);if(chapter==6&&getenv("BT3_STORY_NAPPA_END_PROBE")&&(sStEventsDone&(1u<<8))&&!(sStEventsDone&(1u<<9))&&sStEventRun<0&&sStAtkFrames<=0){int n=Port_StoryCastActor(8);st_set_hp(n,BtlCharApi_GetHpMax(st_obj(n))*20/100);}}
    if(chapter==6&&sStFightFrames%30==0&&sStEventRun<0&&sStAtkFrames<=0){int n=Port_StoryCastActor(8),v[9];
      if(n>=0&&!Port_StorySceneParked(n)&&st_hp(n)>0&&Port_StoryResourceIO(n,0,v)){v[4]+=4000;if(v[4]>v[5])v[4]=v[5];Port_StoryResourceIO(n,1,v);}}
    st_sb_lines(chapter);
    if(chapter==11&&sStEventRun<0&&!sStRun.active&&sStAtkFrames<=0){int veg=Port_StoryCastActor(4);extern void Port_StoryHoldPose(int,int);
     if(veg>=0&&veg<32&&(sStDownActors>>veg&1u)&&st_hp(veg)>0)Port_StoryHoldPose(veg,0xD5);
     {int g=Port_StoryCastActor(1);if(g>=0&&g<32&&(sStDownActors>>g&1u)&&sStFormActor!=g)Port_StoryHoldPose(g,0xD5);}}
    if(sStTiredActor>=0&&sStTiredFrames>0){extern void Port_StoryHoldPose(int,int);extern void Port_StoryReleaseActor(int);
     if(st_hp(sStTiredActor)<=0){sStTiredActor=-1;sStTiredFrames=0;}
     else if(sStEventRun>=0||sStRun.active||sStAtkFrames>0){}
     else if(sStDownActors>>sStTiredActor&1u){sStTiredActor=-1;sStTiredFrames=0;}
     else{Port_StoryHoldPose(sStTiredActor,1);
      if(--sStTiredFrames<=0){BtlCtrl_StopMotion(sStTiredActor);Port_StoryReleaseActor(sStTiredActor);sStTiredActor=-1;}}}
    if (st_event_update(chapter)) {
        return;
    }
    if (sStCueFrames > 0) {
        if (--sStCueFrames == 0) {
            Port_StorySubtitle(-1, 0, 0);
        }
        return;
    }
    sc = &stScenes[chapter];
    for (i = 0; i < sc->cueCount; i++) {
        s32 rp = st_percent(1);
        if (ST_Phased(chapter)) {
            s32 r = st_rival_now(chapter), mx = r >= 0 ? (s32)BtlCharApi_GetHpMax(st_obj(r)) : 0;
            rp = mx > 0 ? (s32)((long long)st_hp(r) * 100 / mx) : 100;
        }
        if(chapter==6&&i>0){int r=st_rival_now(chapter),role;for(role=0;role<stCasts[chapter].count;role++)if(Port_StoryCastActor(role)==r)break;if(r<0||role>=stCasts[chapter].count||stCasts[chapter].actor[role].chara!=80)continue;if(i==3&&!(sStEventsDone&(1u<<8)))continue; }
        if (!(sStCuesDone & (1u << i)) && ST_CueDue(&sc->cue[i], sStFightFrames / 30, rp, st_percent(0))) {
            sStCuesDone |= 1u << i;
            sStCueFrames = st_frames(sc->cue[i].line.text[0]);
            Port_StorySubtitle(chapter, ST_SET_COMBAT, i);
            return;
        }
    }
}




static void st_ending_finish(void) {
    s32 i;
    for(i=0;i<16;i++)if(sStRun.cast[i]>=0)BtlCharApi_GetPos(st_obj(sStRun.cast[i]),&sStRun.endPos[i]);
    sStRun.finishing=1;
    Port_StorySubtitle(-1,0,0);
}

static void st_ending_fade_hold(void) {
    s32 i;
    if(!sStRun.active||!sStRun.finishing||st_chapter()<0)return;
    for(i=0;i<16;i++)if(sStRun.cast[i]>=0&&sStRun.cast[i]<32&&(sStRun.actors>>sStRun.cast[i]&1u))BtlCtrl_SetPos(sStRun.cast[i],&sStRun.endPos[i]);
    st_scene_camera();
}


static void st_scene_end(void) {
 {extern void Port_StoryDiscEnd(void);Port_StoryDiscEnd();}sStRescueActive=0;sStKienActive=0;
 sStAssaultActive=0;sStElbowActive=0;BtlFacade_ShakeCamera(0);{extern void Port_StoryNimbusSmoke(const Vec4*,float,int);Port_StoryNimbusSmoke(0,0,0);}BtlCtrl_SetAuraOff(sStRun.cast[2]);
 sStArmBeat=0;
 sStTailActive=sStTailToGohan=sStTailIntro=0;
    if(sStRun.active&&sStRun.chapter==1&&sStRun.set==ST_SET_INTRO){
      int a=sStRun.cast[2];if(a>=0){BtlCtrl_SetPos(a,&sStKameLanding);BtlCtrl_StopMotion(a);}
    }
    sStKameArrival=sStKameFrames=0;
    s32 i;
    st_attack_restore_down();
    st_prefight_stop(st_chapter()>=0);sStPreludeJustFinished=0;
    if(sStRun.active){
        for(i=0;i<32;i++)if(sStRun.actors>>i&1u){
            if(st_chapter()==2&&sStHoldPair&&sStBeamFrames>0&&!sStBeamLanded&&
               (i==sStBeamLead||i==sStBeamRival))continue;


            if(st_chapter()==11&&i==Port_StoryCastActor(4)&&(sStDownActors>>i&1u)){
                BtlCtrl_PlayMotion(i,0xD5,1,0x0p0f);continue;
            }
            BtlCtrl_StopMotion(i);{extern void Port_StoryReleaseActor(int);Port_StoryReleaseActor(i);}if(Port_StorySceneActor(i))st_scene_take(i,0);}
    }
    if(st_chapter()>=0||sStRun.chapter>=0)BtlFacade_ClearFixedCamera();
    if (st_chapter() >= 0 || sStRun.chapter >= 0) {
        Port_StorySubtitle(-1, 0, 0);
    }


    if(sStRun.active&&sStRun.chapter>=0&&sStRun.set>=ST_SET_EVENT0&&sStRun.set<ST_SET_EVENT0+stEvents[sStRun.chapter].count){
      int ch=sStRun.chapter,e=sStRun.set-ST_SET_EVENT0;const StEvent*ev=&stEvents[ch].event[e];
      if(ev->killMask||ev->removeMask){int k;extern void Port_StoryAiAudit(int,int,int);
       for(k=0;k<stCasts[ch].count;k++){int a=Port_StoryCastActor(k);
        if(a>=0&&!Port_StorySceneActor(a)&&!Port_StorySceneParked(a)&&!((sStDownActors|sStGoneActors)>>a&1u)&&st_hp(a)>0)
         Port_StoryAiAudit(a,ch,e);
       }
      }
    }
    if (sStEventRun >= 0) {
        sStEventRun = -1;
        Battle_GetWork()->flags &= ~0x200;
    }
    st_ch8_plant_end();
    sStRun.chapter = -1;
    sStRun.active=sStRun.departing=sStRun.finishing=sStRun.bridge=0;
    sStRun.actors=0;st_act_clear();sStCamDrift=0;
    if(st_chapter()==6)sStCh7ReleaseFrames=3;
    sStCueFrames = 0;
}



s32 Port_StorySkyShot(s32 obj){return st_chapter()==3&&sStMoonFrames>0&&sStMoonShooter>=0&&obj==st_obj(sStMoonShooter);}

s32 Port_StoryOwnAttackCamera(s32 obj){
 if(st_chapter()==6&&sStRun.active&&sStRun.set==ST_SET_CANON&&sStRun.index==1&&obj==st_obj(sStRun.cast[9]))return 1;
 if(Port_StorySkyShot(obj))return 1;
 if(Port_StoryTechniqueDonor(sStSbThrower)>=0&&obj==st_obj(sStSbThrower))return 0;
 return st_chapter()==6&&sStAtkFrames>0&&sStAtkEvent>=0&&sStAtkBy>=0&&obj==st_obj(sStAtkBy)&&(sStAtkEvent==3||sStAtkEvent==7||(sStAtkEvent==1&&sStYamchaCraterReady)||stEvents[6].event[sStAtkEvent].choreo==5);
}

int Port_StoryFixedCameraOwned(void){int ch=st_chapter();if((ch==3||(sStRun.active&&sStRun.chapter==3))&&sStMoonCameraValid&&(sStMoonFrames>0||(sStRun.active&&sStRun.set==ST_SET_INTRO&&!(sStEventsDone&1u))))return 1;if(ch==11&&Port_StoryTechniqueDonor(sStSbThrower)>=0)return 0;if(ch==1&&sStRun.active&&sStRun.set==ST_SET_CANON)return 1;if(ch!=6)return 0;
 return sStRun.active||(sStAtkFrames>0&&sStAtkEvent>=0&&(sStAtkEvent==3||sStAtkEvent==7||(sStAtkEvent==1&&sStYamchaCraterReady)||stEvents[ch].event[sStAtkEvent].choreo==5));
}

int Port_StoryApplyFixedCamera(void){
 if((st_chapter()==3||(sStRun.active&&sStRun.chapter==3))&&sStMoonCameraValid&&(sStMoonFrames>0||(sStRun.active&&sStRun.set==ST_SET_INTRO&&!(sStEventsDone&1u)))){BtlFacade_SetFixedCamera(&sStMoonCameraEye,&sStMoonCameraRot);return 1;}
 if(!Port_StoryFixedCameraOwned()||sStRun.shot<0||!st_finite_pos(&sStRun.exitEye)||!st_finite_pos(&sStRun.exitRot))return 0;
 BtlFacade_SetFixedCamera(&sStRun.exitEye,&sStRun.exitRot);return 1;
}



int Port_StoryUltimatePrelude(int who){
 if(st_chapter()==2&&sStBeamFrames>0&&!sStBeamLanded&&who==sStBeamPartner)return 1;
 return sStAtkFrames>0&&((st_chapter()==6&&(sStAtkEvent==7||sStAtkEvent==8)&&who==sStAtkBy)||(st_chapter()==11&&sStAtkBack>=0&&(who==sStAtkBy||who==sStAtkBack)));
}

int Port_StoryBeamPairActor(int actor){return st_chapter()>=0&&sStAtkFrames>0&&sStAtkBack>=0&&(actor==sStAtkBy||actor==sStAtkBack);}

int Port_StorySbcMovieOwner(void){return st_chapter()==2&&sStBeamMovie&&sStBeamFrames>0?sStBeamPartner:-1;}

int Port_StorySbcObject(int actor,int id){return st_chapter()==2&&sStBeamFrames>0&&!sStBeamLanded&&actor==sStBeamPartner&&id==279;}

static void st_ch2_pair_frame(void){
 int r=sStRun.carrier,k=sStRun.carried;Vec4 hand,neck,p,rot;
 if(!sStRun.active||sStRun.chapter!=1||sStRun.set!=ST_SET_CANON||sStCh2Strike||r<0||k<0)return;
 {extern void Port_StoryCarryArm(int,int);
  if(!sStCh2CarryReady){if(!Port_StorySampleMotion(r,0x95,10))return;Port_StoryCarryArm(r,1);sStCh2CarryReady=1;}
  if(sStRun.departing){
   if(sStEarlyTakeoff>0){if(!Port_StoryLoopMotion(r,0x2F,sStRun.frames-sStEarlyTakeoff))return;}
   else if(!Port_StorySampleMotion(r,0x2E,sStRun.frames))return;
  }else if(!Port_StorySampleMotion(r,0,0))return;
  Port_StoryCarryArm(r,0);
 }
 BtlCharApi_GetRot(st_obj(r),&rot);BtlCtrl_SetRot(k,&rot);gPortTarget[k]=r;
 if(!Port_StorySampleMotion(k,0xC3,9))return;
 BtlCharApi_GetNodePos(st_obj(r),0x23,&hand);BtlCharApi_GetNodePos(st_obj(k),0x2E,&neck);BtlCharApi_GetPos(st_obj(k),&p);
 p.x+=hand.x-neck.x;p.y+=hand.y-neck.y+st_height(k)*0xf5c28fp-27f;p.z+=hand.z-neck.z;
 BtlCtrl_SetPos(k,&p);Port_StorySampleMotion(k,0xC3,9);
 {static int tick;if(++tick%120==0){Port_Dbg3("story CH2 grip hand",r,(int)(hand.x*100),(int)(hand.y*100),(int)(hand.z*100));Port_Dbg3("story CH2 child root",k,(int)(p.x*100),(int)(p.y*100),(int)(p.z*100));}}
}

int Port_StoryFxRateQ8(void){return sStRun.active&&sStRun.chapter==1&&sStRun.set==ST_SET_CANON&&sStCh2Strike>0&&sStCh2DrawQ8>=26*256&&sStCh2DrawQ8<44*256?64:256;}

int Port_StorySbcHasContact(void){return st_chapter()==2&&sStBeamBlood!=0;}

int Port_StoryFocusBlur(void){return st_chapter()==3&&sStRun.active&&sStRun.set==ST_SET_INTRO&&sStIntroFormFrames>0&&!sStIntroPound&&!(sStEventsDone&1u);}

static int st_ape_tail_cap_actor(void){
 {extern char*getenv(const char*);if(getenv("BT3_STORY_NO_TAIL_CAP"))return -1;}
 if(st_chapter()==11){
    int a=Port_StoryCastActor(1);
    return a>=0&&(sStTailCut>>a&1u)&&BtlCharApi_GetChara(st_obj(a))==180?a:-1;
 }
 if(st_chapter()!=3||sStMoonFrames<=0||sStMoonTarget<0||!(sStTailCut>>sStMoonTarget&1u))return -1;


 if(sStMoonRev>=3&&(sStMoonRev!=3||sStMoonFrames-sStMoonRevAt>8))return -1;
 return sStMoonTarget;
}

int Port_StoryTailCap(float*out){Vec4 c,hip;float x,y,z,d;
 int a=st_ape_tail_cap_actor();
 if(a<0)return 0;
 {extern int Port_StoryTailCapVertex(int,int,Vec4*);if(!Port_StoryTailCapVertex(st_obj(a),12,&c))return 0;}st_vnode(a,3,&hip);x=c.x-hip.x;y=c.y-hip.y;z=c.z-hip.z;d=Port_sqrtf(x*x+y*y+z*z);if(d<0xa3d70ap-30f)return 0;
 out[0]=c.x+x/d*0xccccccp-26f;out[1]=c.y+y/d*0xccccccp-26f;out[2]=c.z+z/d*0xccccccp-26f;out[3]=st_height(a)*0x8f5c28p-28f;out[4]=x/d;out[5]=y/d;out[6]=z/d;return 1;
}

int Port_StoryCh4RevertedObject(void*obj){int a;if(st_chapter()!=3||!sStMoonFallValid)return 0;a=Port_StoryCastActor(1);return a>=0&&(sStGoneActors>>a&1u)&&obj==(void*)BtlObj_Get(st_obj(a));}

void*Port_StoryStumpTexture(int which){extern void*Port_StoryCapTexture(int);int a=which==0?(st_chapter()==3?sStMoonTarget:st_ape_tail_cap_actor()):Port_StoryCastActor(1);if(which==1&&st_chapter()!=2)return 0;return a>=0?Port_StoryCapTexture(st_obj(a)):0;}
int Port_StoryStumpInfo(int which,float*out){Vec4 c,p;int a;float x,y,z,d;
 if(which==0)return Port_StoryTailCap(out);if(st_chapter()!=2||!Port_StoryStumpTexture(1))return 0;a=Port_StoryCastActor(1);
 st_vnode(a,34,&c);st_vnode(a,33,&p);x=c.x-p.x;y=c.y-p.y;z=c.z-p.z;c.x=p.x+x*0xf0a3d7p-25f;c.y=p.y+y*0xf0a3d7p-25f;c.z=p.z+z*0xf0a3d7p-25f; d=Port_sqrtf(x*x+y*y+z*z);if(d<0x83126ep-33f)return 0;
 {extern int Port_StoryArmCapVertex(int,int,Vec4*);Port_StoryArmCapVertex(st_obj(a),10,&c);}
 out[0]=c.x;out[1]=c.y;out[2]=c.z;out[3]=st_height(a)*0xb851ebp-28f;out[4]=x/d;out[5]=y/d;out[6]=z/d;return 1;
}

int Port_StoryPiercingCamera(void*eyeOut,void*rotOut){Vec4 g,r,eye,at,rot={0,0,0,1},face;float h,dx,dz;extern int Port_StoryVisualObjectId(int,int);
 if(st_chapter()!=2||!sStBeamMovie||sStPierceShot<=0||sStPierceShot>=30)return 0;
 BtlCharApi_GetNodePos(Port_StoryVisualObjectId(sStBeamLead,st_obj(sStBeamLead)),3,&g);BtlCharApi_GetNodePos(st_obj(sStBeamRival),3,&r);BtlCharApi_GetRot(st_obj(sStBeamRival),&face);h=st_height(sStBeamRival);
 at=g;at.x=(g.x+r.x)*0x800000p-24f;at.y=(g.y+r.y)*0x800000p-24f;at.z=(g.z+r.z)*0x800000p-24f;eye=at;eye.x+=Port_sinf(face.y+0xb33333p-24f)*h*0xe66666p-23f;eye.z+=Port_cosf(face.y+0xb33333p-24f)*h*0xe66666p-23f;eye.y-=h*0x999999p-25f;
 dx=at.x-eye.x;dz=at.z-eye.z;rot.y=Port_atan2f(dx,dz);rot.x=Port_atan2f(eye.y-at.y,Port_sqrtf(dx*dx+dz*dz));rot.z=(-0xf5c28fp-27f);*(Vec4*)eyeOut=eye;*(Vec4*)rotOut=rot;return 1;
}

int Port_StoryArmCapPoint(int index,float*out){extern int Port_StoryArmCapVertex(int,int,Vec4*);int a=Port_StoryCastActor(1);Vec4 p;if(st_chapter()!=2||a<0||!Port_StoryStumpTexture(1)||!Port_StoryArmCapVertex(st_obj(a),index,&p))return 0;out[0]=p.x;out[1]=p.y;out[2]=p.z;return 1;}

int Port_StoryTailCapPoint(int index,float*out){extern int Port_StoryTailCapVertex(int,int,Vec4*);Vec4 p;int a=st_ape_tail_cap_actor();if(a<0||!Port_StoryTailCapVertex(st_obj(a),index,&p))return 0;out[0]=p.x;out[1]=p.y;out[2]=p.z;return 1;}


int Port_StoryNativeHalo(void*o){return sStRun.active&&(sStRun.chapter==18||(sStRun.chapter==20&&sStWishRevivePhase<2))&&sStRun.cast[0]>=0&&BtlObj_Get(st_obj(sStRun.cast[0]))==o;}



void Port_StoryFinalizePairs(void){
 if(st_chapter()!=6)return;
 if(sStRun.active&&sStRun.chapter==6&&sStRun.set==ST_SET_EVENT0&&sStEventPost){int i,v=Port_StoryCastActor(9);extern void Port_StoryIdlePointBase(int);st_scene_take(v,1);BtlCtrl_SetPos(v,&sStFireBy);BtlCtrl_SetRot(v,&sStFireRot);Port_StoryIdlePointBase(st_obj(v));st_ch5_ground_pose(v,sStFireBy.y);for(i=0;i<6;i++){int a=Port_StoryCastActor(i);st_scene_take(a,1);BtlCtrl_SetPos(a,&sStFireGroup[i]);BtlCtrl_SetRot(a,&sStFireGroupRot[i]);Port_StorySampleMotion(a,0,0);st_ch5_ground_pose(a,sStFireGroupFloor[i]);}st_scene_take(Port_StoryCastActor(6),0);}
 if(sStYamchaCraterReady&&!sStYamchaCorpse&&sStAtkFrames>0&&sStAtkEvent==1){int y=Port_StoryCastActor(1);Vec4 at=sStYamchaCraterCenter,eye,r;float h=st_height(y);BtlCharApi_GetRot(st_obj(y),&r);at.y=sStYamchaFloor-h*0xf5c28fp-27f;eye=at;eye.x+=Port_sinf(r.y+0xe66666p-24f)*h*0xf33333p-23f;eye.z+=Port_cosf(r.y+0xe66666p-24f)*h*0xf33333p-23f;eye.y-=h*0x800000p-23f;sStCamDrift=0;st_camera_finish(eye,at,h,y,5);}
 if(sStAtkFrames>0&&sStAtkEvent==3&&sStAtkBy>=0&&sStAtkAt>=0){extern void Port_StoryAttachBack(int,int,float);Port_StoryAttachBack(st_obj(sStAtkBy),st_obj(sStAtkAt),st_height(sStAtkAt)*0xc28f5cp-26f);{Vec4 at,eye;float h=st_height(sStAtkAt),dx,dz,len;Vec4 back,torso;BtlCharApi_GetNodePos(st_obj(sStAtkBy),17,&back);BtlCharApi_GetNodePos(st_obj(sStAtkAt),17,&torso);dx=back.x-torso.x;dz=back.z-torso.z;len=Port_sqrtf(dx*dx+dz*dz);if(len<0x83126ep-33f){dx=Port_sinf(sStChaoRot.y);dz=Port_cosf(sStChaoRot.y);len=1;}dx/=len;dz/=len;BtlCharApi_GetNodePos(st_obj(sStAtkBy),0x2E,&at);eye=at;eye.x+=(dx*0x8cccccp-24f+dz*0x866666p-23f)*h;eye.z+=(dz*0x8cccccp-24f-dx*0x866666p-23f)*h;eye.y-=h*0xf5c28fp-27f;sStCamDrift=0;st_camera_finish(eye,at,h,sStAtkAt,3);}}
 if(sStYamchaCorpse){extern void Port_StoryMoveCapturedBody(int,const Vec4*);int y=Port_StoryCastActor(1);Vec4 p,d;BtlCharApi_GetNodePos(st_obj(y),3,&p);d=sStYamchaCraterCenter;d.x-=p.x;d.z-=p.z;d.y=sStYamchaFloor-st_height(y)*0xf5c28fp-27f-p.y;if(d.y>-200&&d.y<200)Port_StoryMoveCapturedBody(st_obj(y),&d);}
 if(st_yamcha_mourns(Port_StoryCastActor(2))){st_scene_camera();}
 if(sStAtkFrames>0&&sStAtkEvent==0)st_ch8_fireworks_pose(sStAtkBy);
}


int Port_StoryTienArmSceneActive(void){return sStRun.active&&sStRun.chapter==6&&sStRun.set==ST_SET_EVENT0+2&&sStArmCut;}
void Port_StoryFinalizeGeometry(void){
 if(st_chapter()==11&&sStAtkFrames>0&&sStAtkEvent==13){
  int age=sStAtkFrames-ST_CH9_KIENZAN_CUT;
  if(age<0)st_ch9_kienzan_cut(sStAtkFrames,1);
  if(age>=ST_CH9_CRUSH_BRACE&&age<ST_APE_FALL_FRAMES+ST_CH9_APE_IMPACT_HOLD)st_ch9_crush_pose(age);
  return;
 }
 if(st_chapter()!=6)return;
 if(sStSv>=0){int j;Port_StoryRestoreEndingPlacement(sStSv);st_scene_camera();for(j=0;j<stCasts[6].count;j++){int a=sStRun.cast[j];void*o=a>=0?BtlObj_Get(st_obj(a)):0;if(a>=0&&a!=sStSv&&o)BtlObj_SetPartVisible(o,0,0);}return;}
 if(sStRun.active&&sStRun.set==ST_SET_CANON&&sStRun.index==1){st_ch8_end_pair();st_ch8_end_camera();}
 if(st_shield_spread(sStRun.cast[3])){st_shield_reaction(sStRun.cast[3]);}
 st_shield_observers();
 if(st_shield_post_owned(-1)){st_shield_post_pose(sStRun.cast[3]);st_shield_post_pose(sStRun.cast[4]);}
 if(sStRescueActive||(sStRescueDone&&sStRun.active&&sStRun.chapter==6&&sStEventPost&&sStRun.set==ST_SET_EVENT0+8))st_rescue_pair();
 if(sStKienActive)st_kien_geometry();
 if(sStAssaultActive){st_assault_pair();st_assault_shots();}
 if(sStElbowActive){st_ch8_elbow_pair();if((sStElbowFrame==171||sStElbowFrame==179)&&sStElbowBloodFrame!=sStElbowFrame){sStElbowBloodFrame=sStElbowFrame;Port_StoryMouthBlood(sStRun.cast[3],sStElbowFrame==171?384:192);Port_StoryFaceFrame(sStRun.cast[3],21);}}



 if(Port_StoryTienArmSceneActive()){
  int age=sStArmBloodAge++,t=sStRun.cast[0];
  if(age==0||age%9==0){
   extern int Port_StoryVisualObjectId(int,int);extern void Port_Fx_WorldSpit(const Vec4*,const Vec4*,int),Port_Fx_WorldMouthSpit(const Vec4*,const Vec4*,int);
   int obj=Port_StoryVisualObjectId(t,st_obj(t));Vec4 p,upper,d;float h=st_height(t),len;
   BtlCharApi_GetNodePos(obj,34,&p);BtlCharApi_GetNodePos(obj,33,&upper);
   d.x=p.x-upper.x;d.y=h*0xb33333p-25f;d.z=p.z-upper.z;len=Port_sqrtf(d.x*d.x+d.y*d.y+d.z*d.z);if(len<0x83126ep-33f)len=1;d.x/=len;d.y/=len;d.z/=len;d.w=BtlCharApi_GetGroundY(st_obj(t));
   if(age==0){Port_Fx_WorldSpit(&p,&d,(int)(h*320));Port_Fx_WorldMouthSpit(&p,&d,(int)(h*256));}
   else Port_Fx_WorldSpit(&p,&d,(int)(h*(age<84?192:128)));
   if(age==0)Port_Dbg3("story Tien wound bleeding",t,obj,(int)(p.y*100),0);
  }
 }
 if(sStAtkFrames>0&&sStAtkEvent==0){int i;for(i=0;i<6;i++){int a=Port_StoryCastActor(i);BtlCtrl_SetPos(a,&sStFireGroup[i]);BtlCtrl_SetRot(a,&sStFireGroupRot[i]);Port_StorySampleMotion(a,0,0);st_ch5_ground_pose(a,sStFireGroupFloor[i]);}}
 if(sStChaoPair||(sStAtkFrames>0&&sStAtkEvent==3)){extern void Port_StoryAttachBack(int,int,float);int by=sStChaoPair?sStChaoBy:sStAtkBy,at=sStChaoPair?sStChaoAt:sStAtkAt;if(by>=0&&at>=0)Port_StoryAttachBack(st_obj(by),st_obj(at),st_height(at)*0xc28f5cp-26f);}
 if(sStYamchaCraterReady&&!sStYamchaCorpse&&sStAtkFrames>0&&sStAtkEvent==1){extern void Port_StoryOffsetVisual(int,const Vec4*);int y=Port_StoryCastActor(1);Vec4 p,d;BtlCharApi_GetNodePos(st_obj(y),3,&p);d=sStYamchaCraterCenter;d.x-=p.x;d.z-=p.z;d.y=sStYamchaFloor-st_height(y)*0xf5c28fp-27f-p.y;if(d.y>-200&&d.y<200)Port_StoryOffsetVisual(st_obj(y),&d);}
}

int Port_StoryExecutionAura(int obj){return st_chapter()==6&&sStAtkFrames>0&&sStAtkEvent==0&&obj==st_obj(sStAtkBy);}

void Port_StoryYamchaWarning(int actor){if(st_chapter()!=6||sStAtkFrames<=0||sStAtkEvent!=1||actor!=Port_StoryCastActor(1)||sStYamchaWarning)return;sStYamchaWarning=1;Port_StorySubtitle(6,ST_SET_EVENT0+1,1);Port_Dbg3("story Yamcha warning during native ultimate",actor,sStAtkFrames,0,0);}


int Port_StoryTechniqueActor(void){if(st_chapter()!=6)return -1;if(sStAtkFrames>0&&sStAtkBy>=0)return sStAtkBy;if(sStRun.active&&sStRun.set==ST_SET_CANON&&sStRun.index==1)return Port_StoryCastActor(9);return -1;}

int Port_StorySbcProfileActor(int actor){return st_chapter()==2&&sStBeamFrames>0&&actor==sStBeamPartner;}
int Port_StoryGameplayBankForObject(void*obj,int motion){int a,ch=st_chapter();
 if(!obj||sStRun.active||sStEventRun>=0||sStAtkFrames>0||sStBeamFrames>0)return 0;
 if(ch==2&&motion>=261&&motion<363){a=Port_StoryCastActor(1);if(a>=0&&obj==BtlObj_Get(st_obj(a)))return 897;}
 if(ch==1&&motion>=329&&motion<363){a=Port_StoryCastActor(1);if(a>=0&&obj==BtlObj_Get(st_obj(a)))return 1016;}
 return 0;
}
# 597 "/src/src/battle/btl_seq.c" 2

extern void PauseMenu_Draw(void);
extern void Snd_SetPause(s32 a, s32 b);
extern void Hud_ShowAll(s32 on);
extern void Hud_ShowGauges(s32 on);
extern void Hud_ShowTimer(s32 on);
extern void Hud_ShowNotice(s32 on);
extern void Hud_ShowCombo(s32 on);
extern void Hud_ShowPrompt(s32 on);
extern void Fade_Start(s32 idx, s32 dir, f32 seconds);


s32 BtlSeqIntroTalk_Setup(BtlSeqTalkCtx *ctx);
s32 BtlSeqWinTalk_Setup(BtlSeqTalkCtx *ctx);
s32 BtlSeq_CanDraw(void);
void BtlSeq_JudgeByHealth(BattleResult *result);
void BtlSeq_SetResultPad(void);
s32 BtlSeq_IsModeZero(void);

static s32 sPortTeamShotCount;
static void Port_TeamShotEnd(void);



s32 BtlSeq_FirstState(BtlSeqState *table) {
    s32 i;

    for (i = 0; i < BTL_SEQ_STATE_COUNT; i++) {
        if (table[i].enter != 0) {
            return i;
        }
    }
    return 0;
}


s32 BtlSeq_Call(BtlSeqFunc func, s32 state) {
    if (func == 0) {
        return -1;
    }
    gBtlSeq->ctx.poll = gBtlSeq->table[state].poll;
    return ((__typeof__(*(func)) *)(func))(&gBtlSeq->ctx);
}


s32 BtlSeq_Reset(void) {

    Port_TeamShotEnd();

    memset(gBtlSeq, 0, sizeof(BtlSeq));
    BtlSeq_ResetClocks();
    switch (Battle_GetMode()) {
    case 1:
        gBtlSeq->table = gBtlSeqTblMode1;
        break;
    case 5:
    case 6:
    case 7:
        gBtlSeq->table = gBtlSeqTblMode5to7;
        break;
    default:
        gBtlSeq->table = gBtlSeqTblDefault;
        break;
    }
    gBtlSeq->state = BtlSeq_FirstState(gBtlSeq->table);
    Voice_Stop(0);
    Voice_Stop(1);
    return BtlSeq_Call(gBtlSeq->table[gBtlSeq->state].enter, gBtlSeq->state);
}


s32 BtlSeq_Init(void) {
    gBtlSeq = Heap_Alloc(sizeof(BtlSeq), 0x20, 0, 2);
    memset(gBtlSeq, 0, sizeof(BtlSeq));
    return BtlSeq_Reset();
}


void BtlSeq_Term(void) { BulmaEnd();


    sPortTeamShotCount = 0;

    Heap_Free(gBtlSeq);
    gBtlSeq = 0;
}


s32 BtlSeq_PreUpdate(void) {
    return BtlSeq_Call(gBtlSeq->table[gBtlSeq->state].preUpdate, gBtlSeq->state);
}


s32 BtlSeq_Update(void) {
    s32 next = BtlSeq_Call(gBtlSeq->table[gBtlSeq->state].update, gBtlSeq->state);

    if (next != gBtlSeq->state) {
        BtlSeq_Call(gBtlSeq->table[gBtlSeq->state].exit, gBtlSeq->state);
        gBtlSeq->state = next;
        if (gBtlSeq->state == BTL_SEQ_EXIT) {
            if (Battle_IsRematchRequested() || (Battle_GetMode() == 6 && BattleResult_IsReasonBit2())) {
                Battle_GetWork()->flags |= 0x8000;
                return 0;
            }
            return 1;
        }
        if (gBtlSeq->table[gBtlSeq->state].enter == 0) {
            gBtlSeq->state = BTL_SEQ_END;
        }
        BtlSeq_Call(gBtlSeq->table[gBtlSeq->state].enter, gBtlSeq->state);
    }
    return 0;
}


BtlClock *BtlSeq_GetClock(void) {
    return &gBtlSeq->clock;
}


BtlClock *BtlSeq_GetSubClock(void) {
    return &gBtlSeq->subClock;
}


int ShotPhase(void){return gBtlSeq?gBtlSeq->state:-1;}
s32 BtlSeq_GetState(void) {
    return gBtlSeq->state;
}


s32 BtlSeq_IsFighting(void) {
    return BtlSeq_GetState() == BTL_SEQ_FIGHT;
}


s32 BtlSeq_IsFinish(void) {
    return BtlSeq_GetState() == BTL_SEQ_FINISH;
}


s32 BtlSeq_CallExtra(void) {
    return BtlSeq_Call(gBtlSeq->table[gBtlSeq->state].extra, gBtlSeq->state);
}


void BtlSeq_SetEndCheckOff(s32 off) {
    gBtlSeq->endCheckOff = off;
}


s32 BtlSeq_GetEndCheckOff(void) {

    {
        extern s32 Port_DefusePreviewHolding(void);
        if (Port_DefusePreviewHolding()) {
            return 1;
        }
    }

    return gBtlSeq->endCheckOff;
}


void BtlClock_Clear(BtlClock *clock) {
    memset(clock, 0, sizeof(BtlClock));
}


s32 BtlClock_Tick(BtlClock *clock) {
    s32 tickMs[3] = { 34, 32, 34 };

    s32 add = tickMs[clock->ticks++ % 3];

    clock->ms += add;
    if (clock->hours >= 9 && clock->minutes >= 59 && clock->seconds >= 59 && clock->ms >= 999) {
        clock->hours = 9;
        clock->minutes = 59;
        clock->seconds = 59;
        clock->ms = 999;
    } else {
        if (clock->ms >= 1000) {
            clock->ms -= 1000;
            clock->seconds++;
        }
        if (clock->seconds >= 60) {
            clock->seconds -= 60;
            clock->minutes++;
        }
        if (clock->minutes >= 60) {
            clock->minutes -= 60;
            clock->hours++;
        }
    }
    return 1;
}


void BtlSeq_ResetClocks(void) {
    BtlClock * __ptr32 __uptr clock = BtlSeq_GetClock();

    BtlClock_Clear(clock);
    clock->timeLeft = Battle_GetTimeLimit();
    BtlClock_Clear(BtlSeq_GetSubClock());
}


s32 BtlSeq_TickClocks(void) {extern int TimeWorld(void);if(TimeWorld())return 0;extern int DFSceneOn(void);if(DFSceneOn())return 0;
    BtlClock * __ptr32 __uptr clock;

    BtlSeq_GetClock();
    BtlClock_Tick(BtlSeq_GetSubClock());
    clock = BtlSeq_GetClock();
    BtlClock_Tick(clock);
    if (Battle_IsTimeLimitOff()) {
        return 0;
    }
    if (clock->minutes * 60 + clock->seconds >= Battle_GetTimeLimit()) {
        clock->timeLeft = 0;
        return 1;
    }
    clock->timeLeft = Battle_GetTimeLimit() - (clock->minutes * 60 + clock->seconds);
    return 0;
}


void BtlSeq_ResetSubClock(void) {
    BtlClock_Clear(BtlSeq_GetSubClock());
}


s32 BtlSeq_GetTimeLeft(void) {
    if (Battle_IsTimeLimitOff()) {
        return -1;
    }
    return BtlSeq_GetClock()->timeLeft;
}


void BtlSeq_StopTalk(void) {
    ({ __auto_type __r2l1 = (BtlObj_Get(BattleSide_GetObjId(0))); BtlObj_SetSubState(__r2l1, 0, -1); });
    ({ __auto_type __r2l2 = (BtlObj_Get(BattleSide_GetObjId(1))); BtlObj_SetSubState(__r2l2, 0, -1); });
    Voice_Stop(0);
    Voice_Stop(1);
}


s32 BtlSeqIntroTalk_Setup(BtlSeqTalkCtx *ctx) {
    BtlSeqObj * __ptr32 __uptr obj0 = BtlObj_Get(BattleSide_GetObjId(0));
    u8 * __ptr32 __uptr tbl0 = obj0->talkTbl;
    BtlSeqObj * __ptr32 __uptr obj1 = BtlObj_Get(BattleSide_GetObjId(1));
    u8 * __ptr32 __uptr tbl1 = obj1->talkTbl;

    if (tbl0 != 0 && tbl1 != 0 && (unsigned)obj0->chara < 161 && (unsigned)obj1->chara < 161) {
        if (tbl0[obj1->chara * 4] != 0xFF) {
            if (tbl0[obj1->chara * 4 + 1] == 0) {
                ctx->side[0] = 0;
                ctx->side[1] = 1;
                ctx->chara[0] = obj0->chara;
                ctx->chara[1] = obj1->chara;
                ctx->line[0] = tbl0[obj1->chara * 4] + 6;
                ctx->line[1] = tbl1[obj0->chara * 4] + 6;
            } else {
                ctx->side[1] = 0;
                ctx->side[0] = 1;
                ctx->chara[0] = obj1->chara;
                ctx->chara[1] = obj0->chara;
                ctx->line[0] = tbl1[obj0->chara * 4] + 6;
                ctx->line[1] = tbl0[obj1->chara * 4] + 6;
            }
        } else {
            ctx->side[0] = 0;
            ctx->side[1] = 1;
            ctx->chara[0] = obj0->chara;
            ctx->chara[1] = obj1->chara;
            ctx->line[0] = Port_Rand() % 2;
            ctx->line[1] = Port_Rand() % 2;
        }
    } else {
        ctx->side[0] = 0;
        ctx->side[1] = 1;
        ctx->chara[0] = obj0->chara;
        ctx->chara[1] = obj1->chara;
        ctx->line[0] = Port_Rand() % 2;
        ctx->line[1] = Port_Rand() % 2;
    }
    ctx->step = 0;
    Ramp_Start(&ctx->timer, 0xa00000p-20f, 0x0p0f, 0x800000p-23f);
    return 1;
}


s32 BtlSeqIntroTalk_Enter(BtlSeqTalkCtx *ctx) {
    if (Battle_GetMode() == 1) {
        BtlFacade_SetCtrl10D(0);
        BtlFacade_SetCtrl10D(1);
        ctx->skip = 0;
        ctx->step = 99;
    } else {

        if(!st_intro_enter(ctx))

        BtlSeqIntroTalk_Setup(ctx);
    }
    Battle_GetWork()->flags |= 0x200;
    return 1;
}




extern s32 BtlChar_GetCount(void), Port_FusionConsumedActor(s32 actor);
extern void Port_TeamShotPlace(int actor, Vec4 *pos, Vec4 *rot);

static struct {
    s32 actor;
    Vec4 pos, rot;
} sPortTeamShot[16];



s32 Port_TeamShotVisibility(s32 actor) {extern int visible704(int);int visibility=visible704(actor);if(visibility>=0)return visibility;extern int DFSolo(int),DFDeparted(int);if(DFDeparted(actor))return 0;extern int DFHiddenScene(int);if(DFHiddenScene(actor))return 0;extern int DFSceneOn(void);if(DFSceneOn())return 1;int show=DFSolo(actor);if(show>=0)return show;
    s32 i;
    if (!sPortTeamShotCount) return -1;
    for (i = 0; i < sPortTeamShotCount; i++) {
        if (sPortTeamShot[i].actor == actor) return 1;
    }
    return 0;
}

static int Port_TeamShotEnabled(void) {
    extern int Port_NetActive(void), BattleReplay_IsActive(void);
    extern int Port_TagTourActive(void),BtlSeq_GetState(void);
    return (Battle_GetMode() == 0 || (Port_TagTourActive() && BtlSeq_GetState()==1)) && !Port_StoryActive() &&
           !Port_NetActive() && !BattleReplay_IsActive();
}

static void Port_TeamShotEnd(void) {
    s32 i;
    if (!sPortTeamShotCount) return;
    for (i = 0; i < sPortTeamShotCount; i++) {
        s32 actor = sPortTeamShot[i].actor;
        Port_TeamShotPlace(actor, &sPortTeamShot[i].pos, &sPortTeamShot[i].rot);
        Port_StoryCommitSampledRoot(actor);
    }
    sPortTeamShotCount = 0;
    BtlFacade_ClearFixedCamera();
}

static int dfTeamT,dfGone;extern int DFHasWin(int);
static Vec4 dfRow[16],dfFacing,dfBase[16],dfCamera;
extern int DFFace(int,Vec4*);
static float DFDelta(float x){return Port_atan2f(Port_sinf(x),Port_cosf(x));}
static void DFTeamUpdate(void){
 if(!sPortTeamShotCount||!Port_TeamShotEnabled()||BtlSeq_GetState()!=5)return;
 dfTeamT++;
 for(int n=0;n<sPortTeamShotCount;n++){
 int a=sPortTeamShot[n].actor;extern void DFStand(int);extern int DFAnim(int);
 extern void BtlCharApi_GetNodePos(int,int,Vec4*);
 extern int BtlCharApi_GetChara(int);
 int oid=Port_FighterObjId(a),kind=BtlCharApi_GetChara(oid);
 if(dfTeamT==1||dfTeamT==45||dfTeamT==75)Port_Dbg3("DF roster tick actor char anim",dfTeamT,a,kind,DFAnim(a));
 extern int DFTpHidden(int),DFModelHidden(int);
 if(!(dfGone&(1u<<n))&&(kind==3?DFTpHidden(a):DFModelHidden(a))){
  dfGone|=1u<<n;extern void DFHideExited(int);DFHideExited(oid);
  Port_Dbg3("DF native TP tick actor char anim",dfTeamT,a,kind,DFAnim(a));
 }
 if(dfGone&(1u<<n))continue;
 if(kind==3){
  if(dfTeamT==1){Vec4 r=dfFacing;r.y+=2.47f;Port_TeamShotPlace(a,&dfRow[n],&r);Port_StoryCommitSampledRoot(a);}
  continue;
 }
 if(dfTeamT==1)BtlCharApi_GetNodePos(oid,16,&dfBase[n]);
 if(dfTeamT>=2){
   Vec4 torso,at=dfRow[n];
   Port_TeamShotPlace(a,&at,&dfFacing);Port_StoryCommitSampledRoot(a);
   BtlCharApi_GetNodePos(Port_FighterObjId(a),16,&torso);
   float dx=torso.x-dfBase[n].x,dy=torso.y-dfBase[n].y,dz=torso.z-dfBase[n].z;
   if(dx*dx+dy*dy+dz*dz>16.f){
     at.x-=dx;at.y-=dy;at.z-=dz;Port_TeamShotPlace(a,&at,&dfFacing);Port_StoryCommitSampledRoot(a);
   }
 }
 if(dfTeamT>=2){
   Vec4 front,turn=dfFacing,base=dfRow[n],left,right,point;
   int id=Port_FighterObjId(a);
   if(DFFace(id,&front)){
    float yaw=Port_atan2f(front.x,front.z);
    float toward=Port_atan2f(dfCamera.x-base.x,dfCamera.z-base.z);
    turn.y+=DFDelta(toward-yaw);float edge=DFDelta(toward-dfFacing.y);if(edge>.40f)edge=.40f;if(edge<-.40f)edge=-.40f;turn.y+=edge*.86f;extern int BtlCharApi_GetChara(int);if(BtlCharApi_GetChara(id)==3)turn.y-=.08f;
    Port_TeamShotPlace(a,&base,&turn);Port_StoryCommitSampledRoot(a);
    BtlCharApi_GetNodePos(id,11,&left);BtlCharApi_GetNodePos(id,15,&right);
    float bottom=left.y>right.y?left.y:right.y;
    float h=BtlCharApi_GetHeight(id);if(h>38.f)h=38.f;float lift=base.y-bottom-.035f*h;extern int BtlCharApi_GetChara(int);if(BtlCharApi_GetChara(id)==3)lift=0.f;
    if(lift>-h&&lift<h){
     base.y+=lift;Port_TeamShotPlace(a,&base,&turn);Port_StoryCommitSampledRoot(a);
    }
    if(dfTeamT==42){DFFace(id,&front);Port_Dbg3("DF facing actor yaw goal result",a,(int)(yaw*100),(int)(toward*100),(int)(Port_atan2f(front.x,front.z)*100));Port_Dbg3("DF height adjustment",a,(int)(bottom*100),(int)(base.y*100),(int)(lift*100));}
   }
 }
 if(dfTeamT==1||dfTeamT==46||dfTeamT==70){extern void BtlCharApi_GetNodePos(int,int,Vec4*);Vec4 v;BtlCharApi_GetNodePos(Port_FighterObjId(a),16,&v);Port_Dbg3("DF lineup time actor anim count",dfTeamT,a,DFAnim(a),sPortTeamShotCount);Port_Dbg3("DF lineup pos",a,(int)v.x,(int)v.y,(int)v.z);}
 }
}
static int Port_TeamShotStart(s32 team, s32 lead, int victory) {
    s32 actors[16], n = 0, i;
    f32 height = 0x800000p-23f, width = 0x0p0f, offset, baseY, distance;
    Vec4 center, facing, eye, rot = {0, 0, 0, 1};
    Port_TeamShotEnd();
    if (!Port_TeamShotEnabled()) return 0;
    for (i = 0; i < BtlChar_GetCount() && n < 16; i++) {
        s32 obj = Port_FighterObjId(i);
        if (obj >= 0 && Port_Team(i) == team && !Port_FusionConsumedActor(i)) {
            f32 h = BtlCharApi_GetHeight(obj);if(victory&&h>38.f)h=38.f;
            actors[n++] = i;
            width += h;
            if (h > height) height = h;
        }
    }
    if (n < 2) return 0;

    if (({ __auto_type __r2l3 = (&facing); __auto_type __r2l4 = (&center); __auto_type __r2l5 = (Port_Team(lead) == 0 ? 0 : 1); BtlStage_GetStartPlace(__r2l5, __r2l4, __r2l3, 0); }) < 0) {
        ({ __auto_type __r2l6 = (&center); __auto_type __r2l7 = (Port_FighterObjId(lead)); BtlCharApi_GetPos(__r2l7, __r2l6); });
        ({ __auto_type __r2l8 = (&facing); __auto_type __r2l9 = (Port_FighterObjId(lead)); BtlCharApi_GetRot(__r2l9, __r2l8); });
    }
    baseY = center.y;
    offset = -width * 0x800000p-24f;
    for (i = 0; i < n; i++) {
        s32 actor = actors[i], obj = Port_FighterObjId(actor);
        f32 h = BtlCharApi_GetHeight(obj);if(victory&&h>38.f)h=38.f;
        Vec4 pos = center;
        sPortTeamShot[i].actor = actor;
        BtlCharApi_GetPos(obj, &sPortTeamShot[i].pos);
        BtlCharApi_GetRot(obj, &sPortTeamShot[i].rot);
        offset += h * 0x800000p-24f;
        pos.x += Port_cosf(facing.y) * offset;
        pos.z -= Port_sinf(facing.y) * offset;
        offset += h * 0x800000p-24f;
        if (BtlStage_IsReady()) {
            StgGroundHit hit;
            Vec4 probe = pos;
            probe.y -= height * 0xc00000p-20f + 0xc80000p-17f;
            if (BtlStage_ProbeGround(-1, &probe, &hit) >= 0 &&
                hit.y > probe.y + 0x800000p-23f && Port_fabsf(hit.y - baseY) < height * 0xc00000p-23f)
                pos.y = hit.y;
        }
        if(victory){dfTeamT=dfGone=0;dfRow[i]=pos;dfFacing=facing;}Port_TeamShotPlace(actor, &pos, &facing);
        Port_StoryCommitSampledRoot(actor);
        if (victory){if(DFHasWin(obj))BtlCtrl_StartWinPose(actor);else {extern void DFNeutral(int);DFNeutral(actor);}}
        else BtlCtrl_StartEntrance(actor);
    }
    sPortTeamShotCount = n;
    eye = center;
    distance = width * 0xa66666p-24f + height * 0xccccccp-24f;
    if(victory&&n<=4)distance*=.85f;
    eye.x += Port_sinf(facing.y) * distance;
    eye.z += Port_cosf(facing.y) * distance;
    eye.y = baseY - height * 0xae147ap-24f;
    rot.y = Port_atan2f(center.x - eye.x, center.z - eye.z);
    rot.x = Port_atan2f(eye.y - (baseY - height * (victory?.24f:0xf5c28fp-25f)), distance);
    if(victory)dfCamera=eye;BtlFacade_SetFixedCamera(&eye, &rot);
    return 1;
}



static s32 sPortIntroQ[16], sPortIntroN, sPortIntroSplit, sPortIntroAt, sPortIntroCur, sPortIntroBack, sPortIntroLine,
    sPortIntroVoice;

static s32 Port_IntroOn(void) {
    extern s32 BtlChar_GetCount(void);
    return BtlChar_GetCount() > 2 && Battle_GetMode() != 1;
}


static void Port_IntroQueue(BtlSeqTalkCtx *ctx) {
    extern s32 BtlChar_GetCount(void);
    extern s32 Port_Team(s32 i);
    s32 k, pass;
    unsigned seen = 0;

    sPortIntroN = sPortIntroAt = 0;
    if (Port_TeamShotEnabled()) {
        seen = (1u << Port_Team(ctx->side[0])) | (1u << Port_Team(ctx->side[1]));
        sPortIntroSplit = 0;
        for (k = 2; k < BtlChar_GetCount() && sPortIntroN < 16; k++) { if(BulmaGuest(k))continue;
            s32 team = Port_Team(k);
            if ((u32)team < 16 && !(seen & (1u << team))) {
                seen |= 1u << team;
                sPortIntroQ[sPortIntroN++] = k;
            }
        }
        return;
    }
    for (pass = 0; pass < 2; pass++) {
        for (k = 2; k < BtlChar_GetCount() && sPortIntroN < 16; k++) { if(BulmaGuest(k))continue;
            if ((Port_Team(k) == Port_Team(ctx->side[0])) == (pass == 0)) {
                sPortIntroQ[sPortIntroN++] = k;
            }
        }
        if (pass == 0) {
            sPortIntroSplit = sPortIntroN;
        }
    }
}


static void Port_IntroDivert(BtlSeqTalkCtx *ctx) {
    if (!Port_IntroOn() || (ctx->step != 2 && ctx->step != 4)) {
        return;
    }
    if (sPortIntroAt < (ctx->step == 2 ? sPortIntroSplit : sPortIntroN)) {
        sPortIntroBack = ctx->step;
        sPortIntroCur = sPortIntroQ[sPortIntroAt++];
        sPortIntroVoice = ctx->step == 2 ? ctx->side[0] : ctx->side[1];
        ctx->step = 20;
    }
}


static void Port_IntroEnd(void) {
    extern s32 BtlChar_GetCount(void);
    s32 k;

    for (k = 2; k < BtlChar_GetCount(); k++) {
        BtlCtrl_EndEntrance(k);
        ({ __auto_type __r2l10 = (BtlObj_Get(Port_FighterObjId(k))); BtlObj_SetSubState(__r2l10, 0, -1); });
    }
}



s32 BtlSeqIntroTalk_PreUpdate(BtlSeqTalkCtx *ctx) {

    if(ctx->step==42){st_prefight_tick(ctx);return 1;}


    if (ctx->step >= 40 && ctx->step <= 41) {
        st_scene_beat(ctx);
        return 1;
    }
    if (ctx->step == 0 && Port_IntroOn()) {
        Port_IntroQueue(ctx);
    }
    Port_IntroDivert(ctx);
    if (ctx->step == 20) {
        BtlSeqObj * __ptr32 __uptr obj = BtlObj_Get(Port_FighterObjId(sPortIntroCur));

        sPortIntroLine = Port_Rand() % 2;
        BtlCtrl_StartEntrance(sPortIntroCur);
        Ramp_Start(&ctx->timer, 0xa00000p-20f, 0x0p0f, 0x800000p-23f);
        if (!({ __auto_type __r2l11 = (sPortIntroCur); __auto_type __r2l12 = (Port_Team(sPortIntroCur)); Port_TeamShotStart(__r2l12, __r2l11, 0); }))
            ({ __auto_type __r2l13 = (Port_FighterObjId(sPortIntroCur)); DemoCam_PlayObjAnim(__r2l13, 0); });
        Voice_PlayChara(sPortIntroVoice, obj->chara, sPortIntroLine);
        BtlObj_SetSubState(obj, 2, sPortIntroLine);
        ctx->step = 20 + 1;
        return 1;
    }

    switch (ctx->step) {
    case 0:
        BtlCtrl_StartEntrance(ctx->side[0]);
        Ramp_Start(&ctx->timer, 0xa00000p-20f, 0x0p0f, 0x800000p-23f);

        if (!({ __auto_type __r2l14 = (ctx->side[0]); __auto_type __r2l15 = (Port_Team(ctx->side[0])); Port_TeamShotStart(__r2l15, __r2l14, 0); }))

        DemoCam_PlayObjAnim(ctx->side[0], 0);
        Voice_PlayChara(ctx->side[0], ctx->chara[0], ctx->line[0]);
        ({ __auto_type __r2l16 = (ctx->line[0]); __auto_type __r2l17 = (BtlObj_Get(BattleSide_GetObjId(ctx->side[0]))); BtlObj_SetSubState(__r2l17, 2, __r2l16); });
        ctx->step++;
        break;
    case 2:
        BtlCtrl_StartEntrance(ctx->side[1]);
        Ramp_Start(&ctx->timer, 0xa00000p-20f, 0x0p0f, 0x800000p-23f);

        if (!({ __auto_type __r2l18 = (ctx->side[1]); __auto_type __r2l19 = (Port_Team(ctx->side[1])); Port_TeamShotStart(__r2l19, __r2l18, 0); }))

        DemoCam_PlayObjAnim(ctx->side[1], 0);
        Voice_PlayChara(ctx->side[1], ctx->chara[1], ctx->line[1]);
        ({ __auto_type __r2l20 = (ctx->line[1]); __auto_type __r2l21 = (BtlObj_Get(BattleSide_GetObjId(ctx->side[1]))); BtlObj_SetSubState(__r2l21, 2, __r2l20); });
        ctx->step++;
        break;
    case 3:
        break;
    }
    return 1;
}


s32 BtlSeqIntroTalk_Update(BtlSeqTalkCtx *ctx) {

    if(ctx->step==42)return 1;
    if(sStPreludeJustFinished){sStPreludeJustFinished=0;return 1;}


    if (ctx->step >= 40 && ctx->step <= 41) {
        if (!st_scene_hold(ctx)) {
            if(ST_Interlude(st_chapter())){BattleResult_Set(1,1);st_ending_finish();return 6;}
            st_scene_end();
            BtlSeq_StopTalk();
            return 2;
        }
        if (ctx->poll != 0 && ((__typeof__(*(ctx->poll)) *)(ctx->poll))()) {
            if(st_chapter()==3&&!(sStEventsDone&1u)){
                sStRun.index=sStRun.count;ctx->step=41;Ramp_Start(&ctx->timer,0x888888p-28f,0,1);return 1;
            }
            ScrXfade_RequestCapture();
            ScrXfade_Start(1, 0x800000p-23f);
            if(ST_Interlude(st_chapter())){BattleResult_Set(1,1);st_ending_finish();return 6;}
            st_scene_end();
            BtlSeq_StopTalk();
            return 2;
        }
        return 1;
    }
    Port_IntroDivert(ctx);
    if (ctx->step == 20 + 1 && BtlCtrl_IsPoseReached(sPortIntroCur)) {
        if (Voice_IsStopped(sPortIntroVoice) || Ramp_Step(&ctx->timer)) {
            ScrXfade_RequestCapture();
            ScrXfade_Start(1, 0x800000p-23f);
            ({ __auto_type __r2l22 = (BtlObj_Get(Port_FighterObjId(sPortIntroCur))); BtlObj_SetSubState(__r2l22, 0, -1); });
            ctx->step = sPortIntroBack;
            Port_IntroDivert(ctx);
        }
    }

    switch (ctx->step) {
    case 0:
    case 1:
        if (BtlCtrl_IsPoseReached(ctx->side[0])) {
            if (Voice_IsStopped(ctx->side[0])) {
                ScrXfade_RequestCapture();
                ScrXfade_Start(1, 0x800000p-23f);
                ctx->step++;
            } else if (Ramp_Step(&ctx->timer)) {
                ScrXfade_RequestCapture();
                ScrXfade_Start(1, 0x800000p-23f);
                ctx->step++;
            }
        }
        break;
    case 2:
    case 3:
        if (BtlCtrl_IsPoseReached(ctx->side[1])) {
            if (Voice_IsStopped(ctx->side[1]) || Ramp_Step(&ctx->timer)) {
                ScrXfade_RequestCapture();
                ScrXfade_Start(1, 0x800000p-23f);
                ctx->step++;
            }
        }
        break;
    case 4:
        return 2;
    case 99:
        if (ctx->skip) {
            ScrXfade_RequestCapture();
            ScrXfade_Start(1, 0x800000p-23f);
            goto done;
        }
        break;
    }
    if (ctx->poll != 0) {
        if (((__typeof__(*(ctx->poll)) *)(ctx->poll))()) {
            if (ctx->step != 4) {
                ScrXfade_RequestCapture();
                ScrXfade_Start(1, 0x800000p-23f);
                if (BtlScript_IsEventRunning()) {
                    BtlScript_AbortEvents();
                }
            }
done:
            BtlSeq_StopTalk();
            return 2;
        }
    }
    return 1;
}


s32 BtlSeqIntroTalk_Exit(BtlSeqTalkCtx *ctx) {

    if(ST_Interlude(st_chapter()))return 1;

    if (Battle_GetMode() != 1) {

        st_scene_end();
        Port_TeamShotEnd();

        DemoCam_Stop();
        BtlCtrl_EndEntrance(ctx->side[0]);
        BtlCtrl_EndEntrance(ctx->side[1]);

        if (Port_IntroOn()) {
            Port_IntroEnd();
        }

    }
    return 1;
}


s32 BtlSeqIntroTalk_Skip(BtlSeqTalkCtx *ctx) {
    s32 mode = Battle_GetMode();

    if (mode == 1) {
        ctx->skip = mode;
    }
    return 1;
}




static int Port_EndingIsVictory(void) {
    extern int Port_ModSelectMulti(void), Port_ModSelectWinningTeam(void);
    if (Port_ModSelectMulti() && Port_ModSelectWinningTeam() >= 0)
        return 1;
    if (Port_TeamShotEnabled() && BtlChar_GetCount() > 2)
        return 1;
    return BattleResult_IsPlayerWin();
}
static Vec4 dfEye,dfRot,dfTarget;static int dfClock,dfPair,dfEarly;extern int DFPair(void);extern int DFTech(int);extern int DFCurrent(int);static int sPortEndingVoice,dfLead=-1; extern int DFEnd(void);
static int Port_EndingActor(int side,int winner){
 extern int BtlChar_GetCount(void),Port_Team(int),Port_FusionConsumedActor(int),BtlCharApi_GetHp(int),Port_ModSelectMulti(void),Port_ModSelectWinningTeam(void),Port_NetActive(void),BattleReplay_IsActive(void),Port_FighterObjId(int);
 int i,team,n=BtlChar_GetCount();
 if(n<=2||Battle_GetMode()==1||Port_StoryActive()||Port_NetActive()||BattleReplay_IsActive())return side;
 team=BulmaRotating()?side:Port_Team(side);
 if(side==winner&&Port_ModSelectMulti()&&Port_ModSelectWinningTeam()>=0)team=Port_ModSelectWinningTeam();
 if(Port_Team(side)==team&&!Port_FusionConsumedActor(side)&&BtlCharApi_GetHp(Port_FighterObjId(side))>0)return side;
 for(i=0;i<n;i++)if(Port_Team(i)==team&&!Port_FusionConsumedActor(i)&&BtlCharApi_GetHp(Port_FighterObjId(i))>0)return i;
 for(i=0;i<n;i++)if(Port_Team(i)==team&&!Port_FusionConsumedActor(i))return i;
 return side;
}
static int Port_EndingObject(int actor){extern int Port_FighterObjId(int);return actor>=2?Port_FighterObjId(actor):BattleSide_GetObjId(actor);}



s32 BtlSeqWinTalk_Setup(BtlSeqTalkCtx *ctx) {
    s32 winner = BattleResult_GetWinnerSide();
    s32 loser = winner == 0;

    {extern int Port_StoryHumanActor(void);if(Port_StoryActive()&&!BattleResult_IsPlayerWin()){int human=Port_StoryHumanActor();if(human>=0)loser=human;}}


    sPortEndingVoice=Port_EndingIsVictory()?winner:loser;
    {int original=winner;winner=Port_EndingActor(winner,original);loser=Port_EndingActor(loser,original);}

    BtlSeqObj * __ptr32 __uptr winObj = BtlObj_Get(

 Port_EndingObject(winner)



);
    u8 * __ptr32 __uptr winTbl = winObj->talkTbl;
    BtlSeqObj * __ptr32 __uptr loseObj = BtlObj_Get(

 Port_EndingObject(loser)



);
    u8 * __ptr32 __uptr loseTbl = loseObj->talkTbl;

    if (Port_EndingIsVictory()) {
        if ((unsigned)loseObj->chara >= 161 || winTbl == 0 || loseTbl == 0 || BtlCharApi_HasMemberUnk70(

 Port_EndingObject(winner)



) || BtlCharApi_HasMemberUnk70(

 Port_EndingObject(loser)



)) {
            ctx->side[0] = winner;
            if (BtlCharApi_HasMemberUnk70(

 Port_EndingObject(winner)



)) {
                ctx->chara[0] = 0x56;
            } else {
                ctx->chara[0] = winObj->chara;
            }
            ctx->line[0] = Port_Rand() % 2 + 3;
            ctx->step = 0;
        } else {
            if (winTbl[loseObj->chara * 4 + 2] != 0xFF) {
                ctx->side[0] = winner;
                ctx->chara[0] = winObj->chara;
                ctx->line[0] = winTbl[loseObj->chara * 4 + 2] + 0x1E;
                ctx->step = 0;
            } else {
                ctx->side[0] = winner;
                ctx->chara[0] = winObj->chara;
                ctx->line[0] = Port_Rand() % 2 + 3;
                ctx->step = 0;
            }
        }
        HudNotice_Show(6);
    } else {
        ctx->side[0] = loser;
        if (BtlCharApi_HasMemberUnk70(

 Port_EndingObject(loser)



)) {
            ctx->chara[0] = 0x56;
        } else {
            ctx->chara[0] = loseObj->chara;
        }
        ctx->step = 0;
        ctx->line[0] = 0x2A;
        HudNotice_Show(7);
    }
    Ramp_Start(&ctx->timer, 0xa00000p-20f, 0x0p0f, 0x800000p-23f);
    return 1;
}


s32 BtlSeqWinTalk_Enter(BtlSeqTalkCtx *ctx) {
    Battle_GetWork()->flags |= 0x200;
    ScrXfade_RequestCapture();
    ScrXfade_Start(1, 0x800000p-23f);
    if (Battle_GetMode() == 1) {
        if (*BtlScript_GetCurrentEvent() & 0x10) {
            ctx->skip = 0;
            ctx->step = 99;
        } else {
            BtlSeqWinTalk_Setup(ctx);
        }
        Hud_ShowGauges(0);
        Hud_ShowTimer(0);
        Hud_ShowCombo(0);
        Hud_ShowPrompt(0);
        Hud_ShowNotice(0);
    } else {

        if(!st_ending_enter(ctx))

        BtlSeqWinTalk_Setup(ctx);
        Hud_ShowGauges(0);
        Hud_ShowTimer(0);
        Hud_ShowCombo(0);
        Hud_ShowPrompt(0);
    }
    return 1;
}


s32 BtlSeqWinTalk_PreUpdate(BtlSeqTalkCtx *ctx) {DFTeamUpdate();

    if (ctx->step >= 40 && ctx->step <= 41) {
        st_scene_beat(ctx);
        return 5;
    }

    switch (ctx->step) {
    case 0:
        if (Port_EndingIsVictory()) {
            if(DFHasWin(Port_FighterObjId(ctx->side[0])))BtlCtrl_StartWinPose(ctx->side[0]);

            {
                extern int Port_ModSelectMulti(void), Port_ModSelectWinningTeam(void);
                s32 team = Port_ModSelectMulti() ? Port_ModSelectWinningTeam() : -1;
                if (team < 0) team = Port_Team(ctx->side[0]);
                if (!Port_TeamShotStart(team, ctx->side[0], 1))
                    ({ __auto_type __r2l23 = (Port_EndingObject(ctx->side[0])); DemoCam_PlayObjAnim(__r2l23, 1); });
            }



            DemoCam_SetScaleHeight(1);
        } else {
            BtlCtrl_StartLosePose(ctx->side[0]);
            ({ __auto_type __r2l24 = (Port_EndingObject(ctx->side[0])); DemoCam_PlayObjAnim(__r2l24, 2); });
        }
        Ramp_Start(&ctx->timer, 0xa00000p-20f, 0x0p0f, 0x800000p-23f);
        Voice_PlayChara(

 sPortEndingVoice,



 ctx->chara[0], ctx->line[0]);
        ({ __auto_type __r2l25 = (ctx->line[0]); __auto_type __r2l26 = (BtlObj_Get(

 Port_EndingObject(ctx->side[0])



)); BtlObj_SetSubState(__r2l26, 2, __r2l25); });
        ctx->step++;
        break;
    case 2:
        Ramp_Start(&ctx->timer, 0xc00000p-23f, 0x0p0f, 0x800000p-23f);
        ctx->step++;
        break;
    case 3:
        break;
    }
    return 5;
}


s32 BtlSeqWinTalk_Update(BtlSeqTalkCtx *ctx) {

    if (ctx->step >= 40 && ctx->step <= 41) {
        if (!st_scene_hold(ctx)) {
            st_ending_finish();
            BtlSeq_StopTalk();
            return 6;
        }
        if (ctx->poll != 0 && ((__typeof__(*(ctx->poll)) *)(ctx->poll))()) {
            st_ending_finish();
            BtlSeq_StopTalk();
            return 6;
        }
        return 5;
    }

    switch (ctx->step) {
    case 0:
    case 1:
        if (BtlCtrl_IsPoseReached(ctx->side[0])||(!DFHasWin(Port_FighterObjId(ctx->side[0]))&&dfTeamT>=45)) {
            if (Voice_IsStopped(

 sPortEndingVoice



) || Ramp_Step(&ctx->timer)) {
                ctx->step = 2;
            }
        }
        break;
    case 2:
    case 3:
        if (Ramp_Step(&ctx->timer)) {
            ctx->step = 4;
        }
        break;
    case 4:
        return 6;
    case 99:
        if (ctx->skip) {
            goto done;
        }
        break;
    }
    if (ctx->poll != 0) {
        if (((__typeof__(*(ctx->poll)) *)(ctx->poll))()) {
done:
            BtlSeq_StopTalk();
            return 6;
        }
    }
    return 5;
}


s32 BtlSeqWinTalk_Exit(BtlSeqTalkCtx *ctx) {
    if (Battle_GetMode() != 1) {

        if(!sStRun.finishing)st_scene_end();

        BtlSeq_StopTalk();
    }
    return 1;
}


s32 BtlSeqWinTalk_Skip(BtlSeqTalkCtx *ctx) {
    s32 mode = Battle_GetMode();

    if (mode == 1) {
        ctx->skip = mode;
    }
    return 1;
}


s32 BtlSeqStageIntro_Enter(BtlSeqWaitCtx *ctx) {
    ctx->step = 0;

    if(st_chapter()>=0)ctx->step=6;

    Battle_GetWork()->flags |= 0x200;
    return 1;
}


s32 BtlSeqStageIntro_PreUpdate(BtlSeqWaitCtx *ctx) {
    switch (ctx->step) {
    case 0:
        DemoCam_PlayStageAnim(0);
        ctx->step++;
        break;
    case 2:
        DemoCam_PlayStageAnim(1);
        ctx->step++;
        break;
    case 4:
        DemoCam_PlayStageAnim(2);
        ctx->step++;
        break;
    case 1:
    case 3:
    case 5:
    case 6:
        break;
    }
    return 0;
}


s32 BtlSeqStageIntro_Update(BtlSeqWaitCtx *ctx) {
    switch (ctx->step) {
    case 0:
    case 1:
    case 2:
    case 3:
        if (!DemoCam_IsActive()) {
            ScrXfade_RequestCapture();
            ScrXfade_Start(1, 0x800000p-23f);
            ctx->step++;
        }
        break;
    case 4:
    case 5:
        if (!DemoCam_IsActive()) {
            ctx->step++;
            return 1;
        }
        break;
    case 6:
        return 1;
    }
    if (ctx->poll != 0) {
        if (((__typeof__(*(ctx->poll)) *)(ctx->poll))()) {
            return 1;
        }
    }
    return 0;
}


s32 BtlSeqStageIntro_Exit(BtlSeqWaitCtx *ctx) {
    if (DemoCam_IsActive()) {
        DemoCam_Stop();
    }
    ScrXfade_RequestCapture();
    ScrXfade_Start(1, 0x800000p-23f);
    return 1;
}


s32 BtlSeq_CanDraw(void) {
    if (BattleResult_IsTimeUp() && Battle_GetMode() == 0) {
        return 1;
    }
    return 0;
}


void BtlSeq_JudgeByHealth(BattleResult *result) {
    if (result->health[0] == result->health[1]) {
        if (BattleResult_IsEvent3CSet(0)) {
            result->winner = 0x01;
        } else if (BattleResult_IsEvent3CSet(1)) {
            result->winner = 0x02;
        } else if (BtlSeq_CanDraw()) {
            result->winner = 0x04;
        } else if (Battle_GetMode() == 8) {
            result->winner = 0x02;
        } else if (Port_Rand() & 1) {
            result->winner = 0x01;
        } else {
            result->winner = 0x02;
        }
    } else if (result->health[1] < result->health[0]) {
        result->winner = 0x01;
    } else {
        result->winner = 0x02;
    }
}
# 1514 "/src/src/battle/btl_seq.c"
extern s32 BtlSeq_TickClocksExt(void) __asm__("BtlSeq_TickClocks");


extern void Port_Dbg2(const char *what, int a, int b);
extern s32 BtlChar_GetCount(void);
extern s32 Port_Team(s32 i);
extern int Port_TagTourActive(void);



extern s32 BtlCharApi_GetHp(s32 objId);



static s32 Port_JudgeTeams(BattleResult *result) {
    long long hp[16];s32 i, best = 0, level = 0;

    if (BtlChar_GetCount() <= 2) {
        return 0;
    }
    memset(hp, 0, sizeof(hp));
    for (i = 0; i < BtlChar_GetCount(); i++) {
        extern s32 Port_FusionConsumedActor(s32);
        if (!BulmaGuest(i) && (u32)Port_Team(i) < 16 && BtlCharApi_GetHp(i) > 0 && !Port_FusionConsumedActor(i)) {
            hp[Port_Team(i)] += BtlCharApi_GetHp(i);
        }
    }
    for (i = 1; i < 16; i++) {
        if (hp[i] > hp[best]) {
            best = i;
            level = 0;
        } else if (hp[i] == hp[best]) {
            level = 1;
        }
    }
    if (level) {
        if(Port_ModSelectMulti()){result->winner=0x04;Port_ModSelectResult(-1);return 1;}
        return 0;
    }
    if(Port_ModSelectMulti())Port_ModSelectResult(best);
    result->winner = best == 0 ? 0x01 : 0x02;
    return 1;
}



s32 BtlSeq_CheckBattleEnd(void) {
    BattleResult * __ptr32 __uptr result = Battle_GetResult();
    s32 timeUp;

    if (result->winner & 0x1F) {
        { (Port_Dbg2("the fight ends by rule", 1, (int)result->reason), ({ __auto_type __r2l27 = (BtlChar_GetCount()); __auto_type __r2l28 = ((int)result->winner); __auto_type __r2l29 = ("the fight ends: winner (1 player 1, 2 player 2) / fighters"); Port_Dbg2(__r2l29, __r2l28, __r2l27); })); return 1; }
    }



    if (BtlSeq_GetEndCheckOff()) {
        return 0;
    }
    if (Battle_GetWork()->flags & 0x100) {
        return 0;
    }
    if (Battle_GetWork()->flags & 0x2000) {
        return 0;
    }
    if (BtlCharApi_AnyHasFlag128()) {
        return 0;
    }

    {extern void Port_ScenarioDaimaoTick(int,int);extern int Port_ScenarioDaimaoPending(void),BtlCharApi_GetHpMax(int);
     if(Port_ScenarioDaimaoPending()&&BtlCharApi_GetHp(0)>0)Port_ScenarioDaimaoTick(BtlCharApi_GetHp(1),BtlCharApi_GetHpMax(1));}
    {extern int Port_ScenarioIndependentTeams(void),Port_ScenarioObjectiveEnd(const int*,int);
     if(Port_ScenarioIndependentTeams()){int hp[16],i,n=BtlChar_GetCount(),verdict;if(n>0&&n<=16){for(i=0;i<n;i++)hp[i]=BtlCharApi_GetHp(i);verdict=Port_ScenarioObjectiveEnd(hp,n);if(verdict){result->winner=verdict;result->reason=0x00001;return 1;}}}}

    timeUp = BtlSeq_TickClocksExt(); BulmaTick(); if(Grand_Count())timeUp=0;

    {extern int Port_ScenarioDaimaoPending(void);if(!timeUp&&Port_ScenarioDaimaoPending()&&BtlCharApi_GetHp(0)>0&&BtlCharApi_GetHp(1)<=0)return 0;}
    if(Port_StoryEndPending()&&!timeUp)return 0;

    if (Battle_GetMode() == 1) {
        return 0;
    }
    if (timeUp) {
        result->reason = 0x00002;

        if (!Port_JudgeTeams(result))

        BtlSeq_JudgeByHealth(result);
        { (Port_Dbg2("the fight ends by rule", 2, (int)result->reason), ({ __auto_type __r2l30 = (BtlChar_GetCount()); __auto_type __r2l31 = ((int)result->winner); __auto_type __r2l32 = ("the fight ends: winner (1 player 1, 2 player 2) / fighters"); Port_Dbg2(__r2l32, __r2l31, __r2l30); })); return 1; }
    }

    if(Port_TagTourActive()) {
        s32 i;
        extern void BtlCtrl_LowerHp(s32,s32,f32);
        extern s32 BtlCtrl_GetActiveMember(s32);
        for(i=0;i<BtlChar_GetCount();i++)if(BtlCtrl_TestFlag7(i)&&BtlCharApi_GetHp(i)>0){
            ({ __auto_type __r2l33 = (0x0p0f); __auto_type __r2l34 = (BtlCtrl_GetActiveMember(i)); __auto_type __r2l35 = (i); BtlCtrl_LowerHp(__r2l35, __r2l34, __r2l33); });
            ({ __auto_type __r2l36 = (Port_Team(i)); __auto_type __r2l37 = (i); __auto_type __r2l38 = ("tag tournament: ring-out fighter / team"); Port_Dbg2(__r2l38, __r2l37, __r2l36); });
        }
        if(Grand_Count()){
            int alive=0,count=BtlChar_GetCount();
            if(count!=Grand_Count())return 0;
            for(i=0;i<count;i++)if(!BtlCtrl_TestFlag7(i) && BtlCharApi_GetHp(i)>0)alive|=1<<i;
            int verdict=Grand_CheckAlive(alive);
            if(!verdict)return 0;
            result->winner=verdict;
            result->reason=1;
            return 1;
        }
     } else {

    if (BtlCtrl_TestFlag7(0) && BtlCtrl_TestFlag7(1)) {
        result->reason = 0x00004;
        BtlSeq_JudgeByHealth(result);
        { (Port_Dbg2("the fight ends by rule", 3, (int)result->reason), ({ __auto_type __r2l39 = (BtlChar_GetCount()); __auto_type __r2l40 = ((int)result->winner); __auto_type __r2l41 = ("the fight ends: winner (1 player 1, 2 player 2) / fighters"); Port_Dbg2(__r2l41, __r2l40, __r2l39); })); return 1; }
    }
    if (BtlCtrl_TestFlag7(1)) {
        result->winner = 0x01;
        result->reason = 0x00004;
        { (Port_Dbg2("the fight ends by rule", 4, (int)result->reason), ({ __auto_type __r2l42 = (BtlChar_GetCount()); __auto_type __r2l43 = ((int)result->winner); __auto_type __r2l44 = ("the fight ends: winner (1 player 1, 2 player 2) / fighters"); Port_Dbg2(__r2l44, __r2l43, __r2l42); })); return 1; }
    }
    if (BtlCtrl_TestFlag7(0)) {
        result->winner = 0x02;
        result->reason = 0x00004;
        { (Port_Dbg2("the fight ends by rule", 5, (int)result->reason), ({ __auto_type __r2l45 = (BtlChar_GetCount()); __auto_type __r2l46 = ((int)result->winner); __auto_type __r2l47 = ("the fight ends: winner (1 player 1, 2 player 2) / fighters"); Port_Dbg2(__r2l47, __r2l46, __r2l45); })); return 1; }
    }

    }



    if (BtlChar_GetCount() > 2 || Port_TagTourActive()) {
        s32 alive[16], i, teams = 0;

        memset(alive, 0, sizeof(alive));
        for (i = 0; i < BtlChar_GetCount(); i++) {



            extern s32 Port_FusionConsumedActor(s32);
            if (!BulmaGuest(i) && BtlCharApi_GetHp(i)>0 && !Port_FusionConsumedActor(i) && (u32)Port_Team(i) < 16) {
                alive[Port_Team(i)] = 1;
            }
        }
        for (i = 0; i < 16; i++) {
            teams += alive[i];
        }
        if (teams == 0) {
            result->reason = 0x00001;
            BtlSeq_JudgeByHealth(result);
            { (Port_Dbg2("the fight ends by rule", 10, (int)result->reason), ({ __auto_type __r2l48 = (BtlChar_GetCount()); __auto_type __r2l49 = ((int)result->winner); __auto_type __r2l50 = ("the fight ends: winner (1 player 1, 2 player 2) / fighters"); Port_Dbg2(__r2l50, __r2l49, __r2l48); })); return 1; }
        }
        if (teams == 1) {
            if(Port_ModSelectMulti()){for(i=0;i<16;i++)if(alive[i]){Port_ModSelectResult(i);break;}}
            result->winner = alive[0] ? 0x01 : 0x02;
            result->reason = 0x00001;
            { (Port_Dbg2("the fight ends by rule", 11, (int)result->reason), ({ __auto_type __r2l51 = (BtlChar_GetCount()); __auto_type __r2l52 = ((int)result->winner); __auto_type __r2l53 = ("the fight ends: winner (1 player 1, 2 player 2) / fighters"); Port_Dbg2(__r2l53, __r2l52, __r2l51); })); return 1; }
        }
    } else {

    if (BtlCtrl_IsTeamDead(0) && BtlCtrl_IsTeamDead(1)) {
        result->reason = 0x00001;
        BtlSeq_JudgeByHealth(result);
        { (Port_Dbg2("the fight ends by rule", 6, (int)result->reason), ({ __auto_type __r2l54 = (BtlChar_GetCount()); __auto_type __r2l55 = ((int)result->winner); __auto_type __r2l56 = ("the fight ends: winner (1 player 1, 2 player 2) / fighters"); Port_Dbg2(__r2l56, __r2l55, __r2l54); })); return 1; }
    }
    if (BtlCtrl_IsTeamDead(1)) {
        result->winner = 0x01;
        result->reason = 0x00001;
        { (Port_Dbg2("the fight ends by rule", 7, (int)result->reason), ({ __auto_type __r2l57 = (BtlChar_GetCount()); __auto_type __r2l58 = ((int)result->winner); __auto_type __r2l59 = ("the fight ends: winner (1 player 1, 2 player 2) / fighters"); Port_Dbg2(__r2l59, __r2l58, __r2l57); })); return 1; }
    }
    if (BtlCtrl_IsTeamDead(0)) {
        result->winner = 0x02;
        result->reason = 0x00001;
        { (Port_Dbg2("the fight ends by rule", 8, (int)result->reason), ({ __auto_type __r2l60 = (BtlChar_GetCount()); __auto_type __r2l61 = ((int)result->winner); __auto_type __r2l62 = ("the fight ends: winner (1 player 1, 2 player 2) / fighters"); Port_Dbg2(__r2l62, __r2l61, __r2l60); })); return 1; }
    }

    }

    if (!BattleReplay_IsActive()) {
        return 0;
    }
    if (!BattleReplay_TestDataFlag()) {
        return 0;
    }
    result->winner = 0x10;
    result->reason = 0x40000;
    { (Port_Dbg2("the fight ends by rule", 9, (int)result->reason), ({ __auto_type __r2l63 = (BtlChar_GetCount()); __auto_type __r2l64 = ((int)result->winner); __auto_type __r2l65 = ("the fight ends: winner (1 player 1, 2 player 2) / fighters"); Port_Dbg2(__r2l65, __r2l64, __r2l63); })); return 1; }
}


s32 BtlSeqFight_Enter(BtlSeqWaitCtx *ctx) {
    Battle_GetWork()->flags &= ~0x200;
    Battle_GetWork()->flags &= ~0x400;

    {
        extern void Port_TestHealth(void);
        Port_TestHealth();
    }
    st_fight_enter();

    if (Battle_GetMode() == 8) {
        Hud_ShowAll(1);
    }
    return 1;
}


s32 BtlSeqFight_PreUpdate(BtlSeqWaitCtx *ctx) {
    return 3;
}


s32 BtlSeqFight_Update(BtlSeqWaitCtx *ctx) {

    st_fight_update();

    if (Battle_GetMode() != 8) {
        if (ctx->poll != 0 && !(Battle_GetWork()->flags & 0x4000) && ((__typeof__(*(ctx->poll)) *)(ctx->poll))()) {
            if (Battle_GetMode() == 7) {


                extern s32 Port_DefusePreviewHolding(void);
                if (!Port_DefusePreviewHolding())

                BattleResult_Set(0x08, 0);
            } else if (BattleReplay_IsActive() && BattleReplay_IsLoaded() && BtlPause_GetPad() == 1) {
            } else if (Battle_GetMode() == 1 && BtlScript_IsEventRunning()) {
                BtlScript_AbortEvents();
            } else {





                if (Port_NetActive()) {
                    Battle_GetWork()->flags |= 0x4000;
                } else

                {
                    Battle_GetWork()->flags |= 0x4000 | 0x100;
                    Adx_PauseSeVoice();
                    Snd_SetPause(4, 1);
                }
            }
        }
        if (Battle_GetWork()->flags & 0x4000) {

            if (Port_NetActive()) {
                gPortSeSilent = BtlPause_GetMenuPad() != Port_NetMe();
                if (({ __auto_type __r2l66 = (BtlPause_GetMenuPad()); PauseMenu_Update(__r2l66, 0); }) == 0) {
                    Battle_GetWork()->flags &= ~0x4000;
                }
                gPortSeSilent = 0;
            } else

            if (({ __auto_type __r2l67 = (BtlPause_GetMenuPad()); PauseMenu_Update(__r2l67, 0); }) == 0) {
                Battle_GetWork()->flags &= ~(0x4000 | 0x100);
                Snd_SetPause(4, 0);
            }
        }
    }
    if (BtlSeq_CheckBattleEnd()) {



        if (Port_NetActive() && (Battle_GetWork()->flags & 0x4000) && !BattleResult_IsAborted()) {
            PauseMenu_Reset();
            Battle_GetWork()->flags &= ~0x4000;
        }

        if (Battle_GetMode() == 7) {
            return 6;
        }

        if(Port_StoryActive()&&ST_Interlude(st_chapter())&&!BattleResult_IsAborted())return 6;
        if(Port_StoryActive()&&st_direct_ending()&&!BattleResult_IsAborted())return 5;

        return BattleResult_IsAborted() ? 6 : 4;
    }
    return 3;
}


s32 BtlSeqFight_Exit(BtlSeqWaitCtx *ctx) {

    st_scene_end();

    return 1;
}


s32 BtlSeqReady_Enter(BtlSeqWaitCtx *ctx) {
    Battle_GetWork()->flags |= 0x200;
    ctx->step = 0;
    Ramp_Start(&ctx->timer, 0xccccccp-24f, 0x0p0f, 0x800000p-23f);
    Hud_ShowAll(1);
    return 1;
}


s32 BtlSeqReady_PreUpdate(BtlSeqWaitCtx *ctx) {
    return 2;
}


s32 BtlSeqReady_Update(BtlSeqWaitCtx *ctx) {

    if(!st_opening_ready())return 2;

    switch (ctx->step) {
    case 0:
        if (Ramp_Step(&ctx->timer)) {
            HudNotice_Show(0);
            Battle_GetWork()->flags &= ~0x200;
            Battle_GetWork()->flags |= 0x400;
            Ramp_Start(&ctx->timer, 0x800000p-22f, 0x0p0f, 0x800000p-23f);
            ctx->step++;
        }
        break;
    case 1:
        if (Ramp_Step(&ctx->timer)) {
            return 3;
        }
        break;
    }
    return 2;
}


s32 BtlSeqReady_Exit(BtlSeqWaitCtx *ctx) {
    HudNotice_Show(1);
    return 1;
}


void BtlSeq_SetResultPad(void) {

    if(Port_ModSelectMulti()){BtlPause_SetPad(Port_ModSelectWinnerPad());return;}

    if (BtlPause_GetPadCount() == 1) {
        BtlPause_SetPad(0);
    } else {
        BtlPause_SetPad(BattleResult_GetWinnerSide());
    }
}


s32 BtlSeq_IsModeZero(void) {
    return Battle_GetMode() == 0;
}


s32 BtlSeqEnd_Enter(BtlSeqWaitCtx *ctx) {extern void DFResultReset(int);DFResultReset(0);if(dfLead>=0)Port_Dbg3("DF menu hold actor clock angle pair",dfLead,dfClock,(int)(dfRot.y*100),dfPair);

    extern int Port_StoryActive(void);

    Battle_GetWork()->flags |= 0x200;
    if (BattleResult_IsAborted()) {
        Fade_Start(0, 0, 0x800000p-23f);
        Ramp_Start(&ctx->timer, 0x999999p-23f, 0x0p0f, 0x800000p-23f);
        ctx->step = 1;
    } else if (BtlSeq_IsModeZero()

               && !Port_StoryActive()

    ) {
        ctx->step = 0;
        BtlSeq_SetResultPad();
    } else {
        Fade_Start(0, 0, 0x800000p-23f);
        Ramp_Start(&ctx->timer, 0x999999p-23f, 0x0p0f, 0x800000p-23f);
        ctx->step = 1;
    }
    return 1;
}


s32 BtlSeqEnd_PreUpdate(BtlSeqWaitCtx *ctx) {

    st_ending_fade_hold();

    return 6;
}


s32 BtlSeqEnd_Update(BtlSeqWaitCtx *ctx) {
    switch (ctx->step) {
    case 0:
        ({ __auto_type __r2l68 = (BtlPause_GetMenuPad()); PauseMenu_Update(__r2l68, 1); });
        if(!BattleResult_IsAborted())PauseMenu_Draw();
        if (BattleResult_IsAborted()) {extern void DFResultReset(int);DFResultReset(1);
            Fade_Start(0, 0, 0x800000p-23f);
            Ramp_Start(&ctx->timer, 0x999999p-23f, 0x0p0f, 0x800000p-23f);
            ctx->step = 1;
        }
        break;
    case 1:
        if (Ramp_Step(&ctx->timer)) {
            return BTL_SEQ_EXIT;
        }
        break;
    }
    return 6;
}


s32 BtlSeqEnd_Exit(BtlSeqWaitCtx *ctx) {if(dfLead>=0)Port_Dbg3("DF menu exit actor clock angle pair",dfLead,dfClock,(int)(dfRot.y*100),dfPair);dfLead=-1;dfEarly=0;dfGone=0;

    st_scene_end();

    Port_TeamShotEnd();

    if (DemoCam_IsInUse()) {
        DemoCam_Stop();
    }
    DemoCam_SetScaleHeight(0);
    return 1;
}


s32 BtlSeqFinish_Enter(BtlSeqWaitCtx *ctx) { BulmaHide();
    BtlSeqTimer * __ptr32 __uptr timer;

    { extern void Port_AchievementBattleResult(void);Port_AchievementBattleResult(); }


    Battle_GetWork()->flags |= 0x200;
    timer = &ctx->timer;
    dfLead=(Battle_GetMode()==0 && BattleResult_IsKo() && BattleResult_HasWinner() && !Port_StoryActive())?DFEnd():-1;
    dfClock=0;dfEarly=0;
    if(dfLead>=0&&!DFTech(dfLead))dfLead=-1;dfPair=dfLead>=0?DFPair():0;if(dfPair==704)dfClock=52;if(dfLead>=0){BtlSeqFinish_PreUpdate(ctx);}
    Ramp_Start(timer, dfLead>=0?4.45f:0xe00000p-22f, 0x0p0f, 0x800000p-23f);
    if (BattleResult_IsKo()) {
        if(dfLead>=0){}else if (BattleResult_IsWinnerEvent59Clear()) {
            HudNotice_Show(3);
        } else {
            HudNotice_Show(2);
        }
    } else if (BattleResult_IsTimeUp()) {
        HudNotice_Show(5);
    } else if (BattleResult_IsReasonBit2()) {
        HudNotice_Show(4);
    } else if (BattleResult_IsReasonBit18()) {
        Ramp_Start(timer, 0x8cccccp-23f, 0x0p0f, 0x800000p-23f);
    }
    return 1;
}



s32 BtlSeqFinish_PreUpdate(BtlSeqWaitCtx *ctx) {
 if(dfLead>=0){
 int o=Port_FighterObjId(dfLead);extern int DFAnim(int);if(dfClock==25)Port_Dbg3("DF held actor anim tech time",dfLead,DFAnim(dfLead),DFTech(dfLead),dfClock);Vec4 eye,rot={0,0,0,1},face;
 float h=BtlCharApi_GetHeight(o),t=(dfClock-45)/60.f;if(t<0)t=0;if(t>1)t=1;
 float d=h*(1.5f-.68f*t),theta;
 if(dfPair==702){extern void Anchor705(int,int);Anchor705(dfLead,dfClock);}
 BtlCharApi_GetPos(o,&eye);BtlCharApi_GetRot(o,&face);
 if(dfPair==703&&!dfEarly){
  extern int DFGroupView(Vec4*,Vec4*);DFGroupView(&eye,&rot);
 }else{
 if(DFTech(dfLead)==2){
 extern void BtlCharApi_GetNodePos(int,int,Vec4*);
 Vec4 root,head;BtlCharApi_GetNodePos(o,0,&root);BtlCharApi_GetNodePos(o,16,&head);
 if(dfClock==25){Port_Dbg3("DF anchor base",(int)eye.x,(int)eye.y,(int)eye.z,o);Port_Dbg3("DF anchor root",(int)root.x,(int)root.y,(int)root.z,o);Port_Dbg3("DF anchor head",(int)head.x,(int)head.y,(int)head.z,o);}
 if(dfClock==25){for(int node=0;node<=20;node++){Vec4 part;BtlCharApi_GetNodePos(o,node,&part);Port_Dbg3("DF joint node x y z",node,(int)part.x,(int)part.y,(int)part.z);}}
 BtlCharApi_GetNodePos(o,DFAnim(dfLead)==0x161?16:17,&eye);eye.y+=h*.51f;d=h*(DFAnim(dfLead)==0x141?1.95f-1.12f*t:1.65f-.65f*t);
 }
 theta=face.y+.96f-.59f*t;if(DFAnim(dfLead)==0x141)theta+=3.14159265f;
 if(dfPair){
 float u=dfClock/75.f;if(u>1)u=1;u=u*u*(3-2*u);
 if(dfPair==0x12e)theta-=1.45f-.13f*u;
 else if(dfPair==602)theta+=.50f-1.55f*u;
 else theta-=.75f*(1-u);
 d=h*(1.55f-.86f*u);rot.z=(1-u)*(dfPair==602?-.13f:.08f);
 }
 eye.x+=Port_sinf(theta)*d;eye.z+=Port_cosf(theta)*d;eye.y-=h*(.51f+.13f*t);
 rot.y=theta+3.14159265f;rot.x=Port_atan2f(h*-.06f,d);
 if(dfPair==0x12e){eye.y-=h*.55f;rot.x=Port_atan2f(-.62f*h,d);}
 if(dfPair==602){d+=h*.18f;eye.x+=Port_sinf(theta)*h*.18f;eye.z+=Port_cosf(theta)*h*.18f;eye.y+=h*.20f;rot.x=Port_atan2f(.24f*h,d);}
 if(dfPair==603){eye.y+=.23f*h;rot.x+=.22f;}
 if(dfPair==608){eye.y-=h*.24f;rot.x-=.31f;rot.z=.085f*(1-t);} if(dfPair==607){eye.y-=h*.39f;rot.x-=.42f;} if(dfPair==605){eye.y+=h*.14f;rot.x+=.13f;rot.z=.065f*(1-t);} if(dfPair==606){eye.y-=h*.27f;rot.x-=.25f;} if(dfPair==604){eye.y-=.14f*h;rot.x-=.15f;}
 Vec4 dir,focus;
 if(DFFace(o,&dir)&&dfClock<=52){
   extern void BtlCharApi_GetNodePos(int,int,Vec4*);
   BtlCharApi_GetNodePos(o,46,&focus);
   float az=Port_atan2f(dir.x,dir.z);
   float side=DFDelta(theta-az);if(side>.42f)side=.42f;if(side<-.42f)side=-.42f;
   float rise=.08f;
   if(dfPair==706){float v=dfClock/52.f;side=.35f-.30f*v;rise=.09f;d=h*(1.65f-.56f*v);rot.z=0;}
   if(dfPair>=701&&dfPair<=703){
    float v=dfClock/52.f;if(v<0)v=0;if(v>1)v=1;v=v*v*(3-2*v);
    if(dfPair==701){side=-.55f+.43f*v;rise=-.65f+.68f*v;d=h*(2.2f-1.23f*v);}
    if(dfPair==702){side=.52f-.49f*v;rise=.12f-.14f*v;d=h*(1.26f-.54f*v);}
    if(dfPair==703){side=-.36f+.58f*v;rise=.28f-.24f*v;d=h*(1.85f-1.04f*v);}
    rot.z=0;
   }
   az+=side;
   eye.x=focus.x+Port_sinf(az)*d;eye.z=focus.z+Port_cosf(az)*d;
   eye.y=focus.y+h*rise;
   rot.y=az+3.14159265f;rot.x=Port_atan2f(dfPair>=701?rise*h:-.075f*h,d);
 }
 static float dfRange;static Vec4 dfFrom,dfFromRot;
 if(dfPair==704&&BtlSeq_GetState()==4){extern void lock704(int,int);lock704(dfLead,dfClock);}
 if(dfClock==52){extern void BtlCharApi_GetNodePos(int,int,Vec4*);BtlCharApi_GetNodePos(o,46,&dfTarget);dfRange=d;dfFrom=eye;dfFromRot=rot;}
 if(dfPair!=706&&dfClock==52&&BtlSeq_GetState()==4&&DFHasWin(o)){extern void DFWin(int);extern int Freezer702(void);extern void DFStand(int);if(dfPair==702&&!Freezer702()){extern void DFNeutral(int);DFNeutral(dfLead);}else DFWin(dfLead);
 if(dfPair==704){
  extern void start704(void*);
  start704(BtlObj_Get(o));
 }
 Port_Dbg3("DF victory start",dfLead,dfClock,DFAnim(dfLead),dfPair);}
 if(dfClock>52&&!DFHasWin(o)){eye=dfFrom;rot=dfFromRot;}else if(dfClock>52){extern void DFNext(int,int);DFNext(dfLead,dfClock);
 extern int Freezer702(void);if(dfPair==702&&Freezer702()){
   extern void DFActScene(int,int);
   extern void WinSample705(void*,int);
   DFActScene(dfLead,0x183);
   WinSample705(BtlObj_Get(o),(dfClock-52)%76);
  }
 int anim=DFAnim(dfLead);
 if(dfClock%10==0)Port_Dbg3("DF victory anim",dfLead,dfClock,anim,DFCurrent(dfLead));
 if(anim==0x182||anim==0x183){
 float w=(dfClock-52)/26.f;if(w>1)w=1;w=w*w*(3-2*w);
 extern void BtlCharApi_GetNodePos(int,int,Vec4*);Vec4 b;BtlCharApi_GetNodePos(o,16,&b);if(dfClock%10==0)Port_Dbg3("DF torso",dfClock,(int)b.x,(int)b.y,(int)b.z);float a=face.y;
 if(DFFace(o,&dir)){
  a=Port_atan2f(dir.x,dir.z);
  BtlCharApi_GetNodePos(o,46,&b);
  if(dfClock==125)Port_Dbg3("DF victory facing",dfLead,(int)(a*100),(int)(dir.y*100),(int)(face.y*100));
 }
 float push=(dfClock-82)/48.f;if(push<0)push=0;if(push>1)push=1;push=push*push*(3-2*push);
 extern int BtlCharApi_GetChara(int);int goku=BtlCharApi_GetChara(o)==3;float distance=h*(.96f-.19f*push);if(goku){float u=(dfClock-65)/58.f;if(u<0)u=0;if(u>1)u=1;u=u*u*(3-2*u);a+=DFDelta(face.y-2.44f-a)*u;distance+=.17f*h*push;}
 float offset=h*.31f*push;
 a+=Port_atan2f(offset,distance);
 float az0=dfFromRot.y-3.14159265f;
 static float lastAz;
 if(dfClock==53)lastAz=az0;
 float da=DFDelta(a-lastAz);
 float maxTurn=goku?.068f:.055f;if(da>maxTurn)da=maxTurn;if(da< -maxTurn)da=-maxTurn;
 lastAz+=da*w;float az=lastAz;
 distance=dfRange+(distance-dfRange)*w;
 dfTarget=b;eye=b;eye.x+=Port_sinf(az)*distance-Port_cosf(az)*offset;
 eye.z+=Port_cosf(az)*distance+Port_sinf(az)*offset;
 eye.y+=h*(.08f+w*(.13f-.09f*push));
 rot=dfFromRot;rot.y=az+3.14159265f;rot.x*=1-w;rot.z*=1-w;if(goku){eye.y+=h*.32f*push;rot.x+=.37f*push;}
 }}
 }
 if(dfClock%10==0){extern int BtlCharApi_GetChara(int);Port_Dbg3("DF37 form actor id clock pair",dfLead,BtlCharApi_GetChara(o),dfClock,dfPair);}if(dfClock%10==0)Port_Dbg3("DF shot actor clock action height",dfLead,dfClock,DFCurrent(dfLead),(int)h);
 if(dfPair==701){
 extern void BtlCharApi_GetNodePos(int,int,Vec4*);
 Vec4 head,dir;BtlCharApi_GetNodePos(o,46,&head);
 float a=face.y;if(DFFace(o,&dir))a=Port_atan2f(dir.x,dir.z);
 extern void EftAura_Command(int,int);EftAura_Command(o,1);
 int close=dfClock>=72;
 float f=close?(dfClock-72)/64.f:dfClock/72.f;if(f>1)f=1;if(close)f=.16f+.79f*f*(2-f);
 if(!close)a=-.95f+.10f*f;else a+=-.78f+.05f*f;
 float distance=h*(close?.46f-.08f*f:3.38f-2.13f*f);
 float dy=h*(close?.015f:.72f-.08f*f);
 float off=h*(close?-.028f:.04f);
 eye.x=head.x+Port_sinf(a)*distance-Port_cosf(a)*off;
 eye.z=head.z+Port_cosf(a)*distance+Port_sinf(a)*off;
 eye.y=head.y+dy;eye.w=1;
 rot.y=a+3.14159265f;rot.x=Port_atan2f(dy-(close?-.048f*h:.21f*h),distance);rot.z=0;rot.w=1;
 }
 if(BtlSeq_GetState()==4&&dfLead>=0&&dfLead<2){
   extern int Battle_GetStage(void),Freezer702(void),localWin6127(void);
   extern int MapBgm_IsStopped(void);extern void MapBgm_PlayEx(int,int,int);
   int map=Battle_GetStage();
   int id=BtlObj_Get(o)->chara;
   int local=localWin6127();
   if((map==2||map==3||map==8||map==16)&&dfPair==702&&dfClock<=36){
    extern void MapBgm_SetVolume(int);
    static int wind;
    if(!dfClock){
     wind=MapBgm_IsStopped();
     if(wind)MapBgm_PlayEx(0x10ba4+(map==16?8:map),1,0);
     Port_Dbg3("6127 Namek ambient",map,wind,dfClock,dfPair);
    }
    if(wind){float u=dfClock/36.f;MapBgm_SetVolume(1+(map==16?5:17)*u*u*(3-2*u));}
   }
   int line=-1;
   if(dfPair==706&&local&&id==29&&dfClock==26)line=4;
   if(dfPair==704&&id==108&&dfClock==79)line=4;
   if(dfPair==702&&Freezer702()&&id==95&&dfClock==83)line=3;
   if(line>=0){
    int ready=Voice_IsStopped(dfLead);
    if(ready)Voice_PlayCharaEx(dfLead,id,line,97,0);
    Port_Dbg3("6127 win line",id,line,ready,dfClock);
   }
  }
  if(dfPair==701&&dfClock<=38){
     Vec4 neck,hip;extern void BtlCharApi_GetNodePos(int,int,Vec4*);
     BtlCharApi_GetNodePos(o,46,&neck);BtlCharApi_GetNodePos(o,3,&hip);
     Port_Dbg3("6127 701 anchor",dfClock,(int)neck.y,(int)hip.y,(int)eye.y);
     Port_Dbg3("6127 701 axis",(int)eye.x,(int)eye.z,(int)(rot.x*100),(int)(rot.y*100));
    }
    dfEye=eye;dfRot=rot;dfClock++;
 }

    return 4;
}


s32 BtlSeqFinish_Update(BtlSeqWaitCtx *ctx) {
 extern int Freezer702(void);
 if(dfLead>=0&&dfPair==702&&dfClock>=1&&dfClock<(Freezer702()?105:182))return 4;
    if (Ramp_Step(&ctx->timer)) {
        if (Battle_GetMode() != 8 && BattleResult_HasWinner()) {

            if(dfLead>=0||(Port_ModSelectMulti()&&!Port_TeamShotEnabled()))return 6;

            return 5;
        }
        return 6;
    }
    return 4;
}


s32 BtlSeqFinish_Exit(BtlSeqWaitCtx *ctx) {
    return 1;
}

int DFTeamFloor(void *obj,float *y){
 if(!sPortTeamShotCount||!dfTeamT||!Port_TeamShotEnabled()||(BtlSeq_GetState()!=5&&BtlSeq_GetState()!=6))return 0;
 for(int n=0;n<sPortTeamShotCount;n++){
  int id=Port_FighterObjId(sPortTeamShot[n].actor);
  extern int BtlCharApi_GetChara(int);
  if(BtlObj_Get(id)==obj&&BtlCharApi_GetChara(id)==3){*y=dfRow[n].y-.55f;return 1;}
 }
 return 0;
}
int DFDeparted(int actor){
 if(!dfGone||!sPortTeamShotCount||(BtlSeq_GetState()!=5&&BtlSeq_GetState()!=6))return 0;
 for(int n=0;n<sPortTeamShotCount;n++)if(sPortTeamShot[n].actor==actor)return (dfGone>>n)&1;
 return 0;
}
float DFScale(void *obj){
 if(!sPortTeamShotCount||!dfTeamT||(BtlSeq_GetState()!=5&&BtlSeq_GetState()!=6))return 1.f;
 for(int n=0;n<sPortTeamShotCount;n++){
 int id=Port_FighterObjId(sPortTeamShot[n].actor);
 if(BtlObj_Get(id)==obj){float h=BtlCharApi_GetHeight(id);return h>38.f?38.f/h:1.f;}
 }
 return 1.f;
}
int DFBodyGroup(void *obj){if(!sPortTeamShotCount)return 0;
 int state=BtlSeq_GetState();
 if(state==5||state==6){
  for(int n=0;n<sPortTeamShotCount;n++)if(BtlObj_Get(Port_FighterObjId(sPortTeamShot[n].actor))==obj)return 1;
 }
 return 0;
}

int DFSolo(int a){return dfLead>=0&&(BtlSeq_GetState()==4||BtlSeq_GetState()==6||(dfEarly&&BtlSeq_GetState()==3))&&dfClock>=0&&DFTech(dfLead)?(a==dfLead):-1;}

void DFBridge(int actor){dfEarly=0;dfLead=-1;if(actor<0||Battle_GetMode()!=0||Port_StoryActive())return;dfLead=actor;dfPair=DFPair();dfClock=0;dfEarly=1;Port_Dbg3("DF bridge actor state pair clock",actor,BtlSeq_GetState(),dfPair,dfClock);BtlSeqFinish_PreUpdate(0);}

float DFBlend(void){float u=(dfClock-52)/26.f;if(u<=0)return 0;if(u>=1)return 1;return u*u*(3-2*u);} int DFVictory(void){if(dfPair==703)return 0;extern int DFAnim(int);if(dfLead<0||dfClock<=52)return 0;int a=DFAnim(dfLead);return a==0x182||a==0x183;} int DFHold(int actor){if(dfPair==703&&dfLead==actor&&dfLead>=0&&!dfEarly&&(BtlSeq_GetState()==4||BtlSeq_GetState()==6))return 1;if(dfPair==702&&dfLead>=0&&actor==dfLead){
   extern int Freezer702(void),Battle_GetStage(void);
   if(Freezer702()&&Battle_GetStage()==3&&(BtlSeq_GetState()==4||BtlSeq_GetState()==6))return 1;
  }
  if(DFVictory()&&BtlSeq_GetState()==4)return 0;return dfLead>=0&&actor==dfLead&&dfClock>=(DFTech(actor)==2?0:7)&&(BtlSeq_GetState()==4||BtlSeq_GetState()==6);}
 
float DFWave(void *obj){
 float floor;extern int BtlCharApi_GetChara(int);
 if(DFTeamFloor(obj,&floor))return 1.f;
 if(dfLead<0||dfClock<75||(BtlSeq_GetState()!=4&&BtlSeq_GetState()!=6)||BtlObj_Get(Port_FighterObjId(dfLead))!=obj||BtlCharApi_GetChara(Port_FighterObjId(dfLead))!=3)return 0;
 float t=(dfClock-75)/40.f;if(t>1)t=1;return t*t*(3-2*t);
}
float DFGaze(void *obj){
 extern int BtlCharApi_GetChara(int);float ground;
 if(DFTeamFloor(obj,&ground)||(dfLead>=0&&BtlObj_Get(Port_FighterObjId(dfLead))==obj&&BtlCharApi_GetChara(Port_FighterObjId(dfLead))==3))return -2.f;
 if(DFBodyGroup(obj))return .13f;
 extern int Freezer702(void);if(dfLead>=0&&dfPair==702&&!Freezer702()&&(BtlSeq_GetState()==4||BtlSeq_GetState()==6)&&BtlObj_Get(Port_FighterObjId(dfLead))==obj)return dfClock<164?.34f:dfClock>=210?.61f:.34f+.005869565f*(dfClock-164); if(dfLead>=0&&dfPair==701&&(BtlSeq_GetState()==4||BtlSeq_GetState()==6)&&BtlObj_Get(Port_FighterObjId(dfLead))==obj)return .66f;
 if(dfLead>=0&&dfClock>52&&(BtlSeq_GetState()==4||BtlSeq_GetState()==6)&&BtlObj_Get(Port_FighterObjId(dfLead))==obj)return -.06f;
 return -2.f;
}

int DFActive(void){return dfLead>=0&&dfClock>=0&&(BtlSeq_GetState()==4||BtlSeq_GetState()==6||(dfEarly&&BtlSeq_GetState()==3));} int DFView(Vec4 *p,Vec4 *r){extern int DFGroupView(Vec4*,Vec4*);if(DFActive()&&(dfPair==702||dfPair==704)&&(BtlSeq_GetState()==4||BtlSeq_GetState()==6)){
 extern void BtlCharApi_GetNodePos(int,int,Vec4*);Vec4 v,dir;int o=Port_FighterObjId(dfLead);
 BtlCharApi_GetNodePos(o,46,&v);
 float u=(dfClock-46)/77.f;if(u<0)u=0;if(u>1)u=1;u=u*(2-u);
 float a=3.14159265f;if(DFFace(o,&dir))a=Port_atan2f(dir.x,dir.z);
 if(dfPair==704){a=0;}if(0){
  float w=(dfClock-59)/18.f;if(w<0)w=0;
  a*=w*w*(3-2*w);
 }
 extern int Freezer702(void);int alt=dfPair==704||Freezer702();
 if(dfPair==702&&alt){
   float t=(dfClock-32)/152.f;if(t<0)t=0;if(t>1)t=1;t=t*t*(3-2*t);
   float yaw=3.14159265f-.52f+.32f*t;
   float d=28-18*t;
    extern int Battle_GetStage(void),localNamek6127(void);
    if(localNamek6127()){
     float n=dfClock/38.f;if(n>1)n=1;
     yaw+=(Battle_GetStage()==16?.36f:0.f)-.11f*(1-n);
     d+=2*(1-n);
    }
   p->x=v.x+Port_sinf(yaw)*d;p->z=v.z+Port_cosf(yaw)*d;p->y=v.y+2.f-.8f*t;p->w=1;
   r->y=yaw+3.14159265f;r->x=Port_atan2f(-3.f+3.6f*t,d);r->z=0;r->w=1;return 1;
 }
 if(!alt){
 float age=dfClock;
 float k=age>=96?1:age<=71?0:(age-71)/25.f;float oldK=(age-100)/53.f;if(k<0)k=0;if(k>1)k=1;k=k*k*(3-2*k);
 float pull=age>=205?1:0;float oldPull=(age-180)/56.f;if(pull<0)pull=0;if(pull>1)pull=1;pull=pull*pull*(3-2*pull);
 float yaw=3.14159265f+1.59f-2.19f*k+.21f*pull;
 float d=20+6*k-21.8f*pull,dy=-10+19*k-9.15f*pull;
 float offset=.1f-.06f*pull;
 p->x=v.x+Port_sinf(yaw)*d-Port_cosf(yaw)*offset;p->z=v.z+Port_cosf(yaw)*d+Port_sinf(yaw)*offset;p->y=v.y+dy;p->w=1;
 r->y=yaw+3.14159265f;r->x=Port_atan2f(dy-(5.4f+3.1f*k-8.89f*pull),d);r->z=-.055f*pull;r->w=1;return 1;}
 a+=alt?-.43f+.31f*u:.06f+.13f*u;float d=dfPair==704?43-26*u:alt?19-13*u:38-32.6f*u;
 p->x=v.x+Port_sinf(a)*d-Port_cosf(a)*(1.26f+.9f*(1-u));p->z=v.z+Port_cosf(a)*d+Port_sinf(a)*(1.26f+.9f*(1-u));p->y=v.y+(dfPair==704?6.f-6.8f*u:6.f-4.f*u);p->w=1;
 r->y=a+3.14159265f;r->x=Port_atan2f(dfPair==704?-3.f+2.55f*u:1.f+.50f*u,d);
    if(dfPair==704&&dfClock<56)Port_Dbg3("6127 victory eye",dfClock,(int)((p->x-v.x)*100),(int)((p->y-v.y)*100),(int)((p->z-v.z)*100));r->z=0;r->w=1;return 1;}
 extern int horizon706(void);
  if(dfPair==706&&BtlSeq_GetState()==6&&horizon706()){
   p->x=0;p->y=-9000;p->z=0;p->w=1;r->x=1.545f;r->y=0;r->z=0;r->w=1;return 1;
  }
  if(DFActive()&&dfPair==706){
    extern void BtlCharApi_GetNodePos(int,int,Vec4*);
    Vec4 head;int oid=Port_FighterObjId(dfLead);
    BtlCharApi_GetNodePos(oid,46,&head);
    float u=dfClock/135.f;if(u>1)u=1;if(u<0)u=0;u=u*u*(3-2*u);
    extern int localWin6127(void);
    float a=(localWin6127()?0.f:3.14159265f)+.37f-.45f*u;
    float dist=40-26*u;
    p->x=head.x+Port_sinf(a)*dist;p->z=head.z+Port_cosf(a)*dist;p->y=head.y+6-5*u;p->w=1;
    r->x=Port_atan2f(-1+u,dist);r->y=a+3.14159265f;r->z=0;r->w=1;return 1;
  }
  if(DFActive()&&dfPair==703&&DFGroupView(p,r)){
    float t=dfClock/135.f;if(t>1)t=1;if(t<0)t=0;
    p->x+=Port_sinf(r->y)*6*t;p->z+=Port_cosf(r->y)*6*t;
    return 1;}if(DFActive()){if(dfClock<5){dfClock--;BtlSeqFinish_PreUpdate(0);}*p=dfEye;*r=dfRot;if(dfPair!=701&&dfClock>=53&&DFVictory()){extern void BtlCharApi_GetNodePos(int,int,Vec4*);Vec4 v;BtlCharApi_GetNodePos(Port_FighterObjId(dfLead),46,&v);p->x+=v.x-dfTarget.x;p->y+=v.y-dfTarget.y;p->z+=v.z-dfTarget.z;if(dfClock<85)Port_Dbg3("DF sample shift",dfClock,(int)((v.x-dfTarget.x)*10),(int)((v.y-dfTarget.y)*10),(int)((v.z-dfTarget.z)*10));}return 1;}return DFGroupView(p,r);}

int DFResultFrame(void){return dfLead>=0&&!dfEarly?dfClock:-1;}

int SunTime(void){return dfPair==701&&dfLead>=0&&(BtlSeq_GetState()==4||BtlSeq_GetState()==6)?dfClock+1:0;}
int SunActor(void *obj){return SunTime()&&BtlObj_Get(Port_FighterObjId(dfLead))==obj;}

float Ground701(void){return BtlCharApi_GetGroundY(Port_FighterObjId(dfLead));}

int Gaze702(void* obj){extern int Freezer702(void);return dfPair==702&&!Freezer702()&&dfLead>=0&&(BtlSeq_GetState()==4||BtlSeq_GetState()==6)&&BtlObj_Get(Port_FighterObjId(dfLead))==obj?dfClock+1:0;}

int DFNoRival706(void *obj){
 if((dfPair!=706&&dfPair!=701&&dfPair!=704)||dfLead<0||(BtlSeq_GetState()!=4&&BtlSeq_GetState()!=6))return 0;
 int n=BtlChar_GetCount();
 if(n<2||n>16||obj==BtlObj_Get(Port_FighterObjId(dfLead)))return 0;
 for(int i=0;i<n;i++){
  int id=Port_FighterObjId(i);
  if(i!=dfLead&&id>=0&&BtlObj_Get(id)==obj)return 1;
 }
 return 0;
}

int crown705(void*obj){
 extern int Freezer702(void);
 if(dfLead<0||dfPair!=702||!Freezer702()||dfClock<53||(BtlSeq_GetState()!=4&&BtlSeq_GetState()!=6))return -1;
 return BtlObj_Get(Port_FighterObjId(dfLead))==obj?dfClock-53:-1;
}

int Results6127(void){return dfPair==702&&dfLead>=0&&(BtlSeq_GetState()==4||BtlSeq_GetState()==6);}

int rear701(int id,Vec4 *eye){
    if(dfLead<0||dfPair!=701||BtlSeq_GetState()!=6||Port_FighterObjId(dfLead)!=id)return 0;
    *eye=dfEye;return 1;
  }

int finalMouth6127(void*obj,int *tick){
 if(dfLead<0||BtlSeq_GetState()!=4||obj!=BtlObj_Get(Port_FighterObjId(dfLead)))return 0;
 extern int Freezer702(void),localWin6127(void),Voice_IsStopped(int);
 if(Voice_IsStopped(dfLead))return ((dfPair==702&&Freezer702()&&dfClock>=85)||(dfPair==704&&dfClock>=81)||(dfPair==706&&localWin6127()&&dfClock>=28))?-1:0;
 if(dfPair==704){*tick=dfClock-81;return 43578;}
 if(dfPair==702&&Freezer702()){*tick=dfClock-85;return 42277;}
 if(dfPair==706&&localWin6127()){*tick=dfClock-28;return 35678;}
 return 0;
}

int result6127(void*obj,int *branch){
 if(dfLead<0||!DFActive()||obj!=BtlObj_Get(Port_FighterObjId(dfLead)))return -1;
 *branch=dfPair;
 return dfClock;
}

int bed6127(int v){
   extern int Battle_GetStage(void);
   extern int wind3_6127(void);
   if(Battle_GetStage()==3&&wind3_6127())return 3;
   if(dfPair!=702||dfLead<0||BtlSeq_GetState()!=4||(Battle_GetStage()!=2&&Battle_GetStage()!=3))return v;
   if(Battle_GetStage()==3)return dfClock<9?1:dfClock<19?2:3;
   float u=dfClock/36.f;if(u>1)u=1;
   return 1+(int)(17*u*u*(3-2*u));
  }
