# 1 "/src/src/battle/stg_a_b.c"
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
# 1 "/src/src/battle/stg_a_b.c" 2





# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 7 "/src/src/battle/stg_a_b.c" 2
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
# 8 "/src/src/battle/stg_a_b.c" 2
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
# 9 "/src/src/battle/stg_a_b.c" 2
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
# 10 "/src/src/battle/stg_a_b.c" 2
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
# 11 "/src/src/battle/stg_a_b.c" 2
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
# 12 "/src/src/battle/stg_a_b.c" 2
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
# 13 "/src/src/battle/stg_a_b.c" 2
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
# 14 "/src/src/battle/stg_a_b.c" 2

extern void *memset(void *dst, s32 c, u32 n);
extern s32 Port_Rand(void);
extern f32 Port_sqrtf(f32 x);
extern f32 Port_atan2f(f32 y, f32 x);

extern void Vec4_Set(Vec4 *dst, f32 x, f32 y, f32 z, f32 w);
extern void Vec4_Copy(Vec4 *dst, Vec4 *src);
extern void Vec4_Add(Vec4 *out, Vec4 *a, Vec4 *b);
extern void Vec4_Scale(Vec4 *out, Vec4 *v, f32 s);
extern void Vec3_Scale(Vec4 *out, Vec4 *v, f32 s);
extern void Vec3_Normalize(Vec4 *out, Vec4 *v);
extern f32 Vec3_Length(Vec4 *v);
extern f32 Vec3_Dot(Vec4 *a, Vec4 *b);
extern void Mtx_MulVec4(Vec4 *out, Mtx44 *m, Vec4 *v);
extern void Vec4_Div(Vec4 *out, Vec4 *v, f32 d);
extern void Mtx_Copy(Mtx44 *dst, Mtx44 *src);
extern void Vu0Cur_LoadIdentity(void);
extern void Vu0Cur_Translate(Vec4 *pos);
extern void Vu0Cur_StoreMtx(void *m);

extern void *File_Request(s32 id, void *buf, s32 arg);
extern void StreamSe_PlayDefault(s32 se, s32 id);
extern void BtlCharApi_PlaySoundAt(Vec4 *pos, s32 kind, s32 id, f32 near, f32 far);
extern void BtlCharApi_RumbleNear(Vec4 *pos, f32 near, f32 far, f32 power, f32 time);
extern void BtlCharApi_ShakeCamsNear(Vec4 *pos, f32 near, f32 far, f32 power, f32 time);
extern s32 BtlCharApi_IsInputInjected(s32 objId);


extern void BtlStage_Relocate(void *arg);
extern void StgModel_InitStage(void);
extern void StgModel_ResetAnims(void);
extern void StgModel_BindAnims(void);
extern void StgModel_ClearAnims(void);
extern void ColMesh_SetBase(void *arg);
extern void StgRigid_Reset(void);
extern void StgRigid_Init(void);
extern void StgRigid_Term(void);
extern s32 StgRigid_Create(Vec4 *pos, f32 radius, s32 arg);
extern void StgRigid_Launch(s32 body, Vec4 *hitPos, s32 material);
extern void StgRigid_Release(s32 body);
extern void StgRigid_GetMatrix(StgNode *node, s32 body);
extern void ColBox_SetCenterHalf(StgBox *out, Vec4 *center, StgVec16 *extent);
extern void StgAmb_Start(void);
extern void StgAmb_Stop(void);
extern s32 BtlStage_GetChangeTarget(void);
extern void StgFx_Reset(void);
extern void StgGround_Probe(s32 zone, StgBox *probe, StgGroundHit *out, f32 y);
extern void StgNav_UnblockObj(s32 idx);
extern void HudTimer_ShowMark(void);
extern void EftGndDust_SpawnDebris(Vec4 *pos, f32 a, f32 b, f32 scale);

extern void EftWater_AddSplashAt(Vec4 pos, f32 size);





extern s32 gStgDbgState;
extern s32 gStgDbgUnk;
extern s32 gStgDbgExternFile;
extern StgPathTable * __ptr32 __uptr gStgPaths;
extern StgMef * __ptr32 __uptr gBtlStageFxRes;
extern s32 gStgHasWater;
extern f32 gStgWaterY;
extern f32 gStgLastRadius;
extern f32 gStgLastTop;
extern f32 gStgLastBottom;
extern StgPlace gStgDbgPlaces[6];
extern Vec4 gStgLastLightVecA;
extern Vec4 gStgLastLightVecB;
extern Vec4 D_002EC2C0;
extern StgView * __ptr32 __uptr gBtlCamView;



void StgDbg_ClearState(void);
void StgDbg_BindFile(void);
void StgVu_RotateZ(f32 angle);
void StgVu_RotateX(f32 angle);
void StgVu_RotateY(f32 angle);





extern f32 Stg_WrapRange(f32 lo, f32 hi, f32 v) __attribute__((const));
extern s32 StgNode_IsRigid(StgNode *node) __attribute__((pure));
# 119 "/src/src/battle/stg_a_b.c"
void StgPart_Animate(StgPart *part, f32 frame, Vec4 *out) {
    Vec4 pos;
    Vec4 rot;
    StgNode * __ptr32 __uptr node = part->node;
    StgKey * __ptr32 __uptr keys = node->keys;
    s32 i;
    f32 t;

    rot.w = 0x800000p-23f;
    pos.w = 0x800000p-23f;
    if ((f32)node->endFrame <= frame) {
        pos.x = keys[node->keyCount - 1].x;
        pos.y = keys[node->keyCount - 1].y;
        pos.z = keys[node->keyCount - 1].z;
        pos.w = 0x800000p-23f;
        rot.x = Stg_WrapRange((-0xc90fdap-22f), 0xc90fdap-22f, (keys[node->keyCount - 1].rx) * 0xc90fdap-22f / 0xb40000p-16f);
        rot.y = Stg_WrapRange((-0xc90fdap-22f), 0xc90fdap-22f, (keys[node->keyCount - 1].ry) * 0xc90fdap-22f / 0xb40000p-16f);
        rot.z = Stg_WrapRange((-0xc90fdap-22f), 0xc90fdap-22f, (keys[node->keyCount - 1].rz) * 0xc90fdap-22f / 0xb40000p-16f);
        rot.w = 0x800000p-23f;
        Vu0Cur_LoadIdentity(); StgVu_RotateX(rot.x); StgVu_RotateY(rot.y); StgVu_RotateZ(rot.z); Vu0Cur_Translate(&pos); Vu0Cur_StoreMtx(node); Vec4_Copy(out, (Vec4 * __ptr32 __uptr )node->mtx.m[3]);
        return;
    }
    for (i = 1; i < node->keyCount; i++) {
        if ((f32)keys[i - 1].frame == frame) {
            pos.x = keys[i - 1].x;
            pos.y = keys[i - 1].y;
            pos.z = keys[i - 1].z;
            pos.w = 0x800000p-23f;
            rot.x = Stg_WrapRange((-0xc90fdap-22f), 0xc90fdap-22f, (keys[i - 1].rx) * 0xc90fdap-22f / 0xb40000p-16f);
            rot.y = Stg_WrapRange((-0xc90fdap-22f), 0xc90fdap-22f, (keys[i - 1].ry) * 0xc90fdap-22f / 0xb40000p-16f);
            rot.z = Stg_WrapRange((-0xc90fdap-22f), 0xc90fdap-22f, (keys[i - 1].rz) * 0xc90fdap-22f / 0xb40000p-16f);
            rot.w = 0x800000p-23f;
            Vu0Cur_LoadIdentity(); StgVu_RotateX(rot.x); StgVu_RotateY(rot.y); StgVu_RotateZ(rot.z); Vu0Cur_Translate(&pos); Vu0Cur_StoreMtx(node); Vec4_Copy(out, (Vec4 * __ptr32 __uptr )node->mtx.m[3]);
            return;
        }
        if ((f32)keys[i - 1].frame < frame && frame < (f32)keys[i].frame) {
            t = (frame - (f32)keys[i - 1].frame) / ((f32)keys[i].frame - (f32)keys[i - 1].frame);
            rot.x = Stg_WrapRange((-0xc90fdap-22f), 0xc90fdap-22f, (((keys[i].rx + 0xe10000p-12f) - (keys[i - 1].rx + 0xe10000p-12f)) * t + keys[i - 1].rx) * 0xc90fdap-22f / 0xb40000p-16f);
            rot.y = Stg_WrapRange((-0xc90fdap-22f), 0xc90fdap-22f, (((keys[i].ry + 0xe10000p-12f) - (keys[i - 1].ry + 0xe10000p-12f)) * t + keys[i - 1].ry) * 0xc90fdap-22f / 0xb40000p-16f);
            rot.z = Stg_WrapRange((-0xc90fdap-22f), 0xc90fdap-22f, (((keys[i].rz + 0xe10000p-12f) - (keys[i - 1].rz + 0xe10000p-12f)) * t + keys[i - 1].rz) * 0xc90fdap-22f / 0xb40000p-16f);
            rot.w = 0x800000p-23f;
            pos.x = (keys[i].x - keys[i - 1].x) * t + keys[i - 1].x;
            pos.y = (keys[i].y - keys[i - 1].y) * t + keys[i - 1].y;
            pos.z = (keys[i].z - keys[i - 1].z) * t + keys[i - 1].z;
            pos.w = 0x800000p-23f;
            Vu0Cur_LoadIdentity(); StgVu_RotateX(rot.x); StgVu_RotateY(rot.y); StgVu_RotateZ(rot.z); Vu0Cur_Translate(&pos); Vu0Cur_StoreMtx(node); Vec4_Copy(out, (Vec4 * __ptr32 __uptr )node->mtx.m[3]);
            return;
        }
        if (frame == (f32)keys[i].frame) {
            pos.x = keys[i].x;
            pos.y = keys[i].y;
            pos.z = keys[i].z;
            pos.w = 0x800000p-23f;
            rot.x = Stg_WrapRange((-0xc90fdap-22f), 0xc90fdap-22f, (keys[i].rx) * 0xc90fdap-22f / 0xb40000p-16f);
            rot.y = Stg_WrapRange((-0xc90fdap-22f), 0xc90fdap-22f, (keys[i].ry) * 0xc90fdap-22f / 0xb40000p-16f);
            rot.z = Stg_WrapRange((-0xc90fdap-22f), 0xc90fdap-22f, (keys[i].rz) * 0xc90fdap-22f / 0xb40000p-16f);
            rot.w = 0x800000p-23f;
            Vu0Cur_LoadIdentity(); StgVu_RotateX(rot.x); StgVu_RotateY(rot.y); StgVu_RotateZ(rot.z); Vu0Cur_Translate(&pos); Vu0Cur_StoreMtx(node); Vec4_Copy(out, (Vec4 * __ptr32 __uptr )node->mtx.m[3]);
            return;
        }
    }
}
# 196 "/src/src/battle/stg_a_b.c"
s32 StgObj_GetDust(StgObj *obj, f32 *scale) {
    s32 type = obj->type;
    s32 small = type & 0x200;

    type &= 0x1 | 0x2 | 0x4;
    if (type == 0) {
        return -1;
    }
    if (small) {
        *scale = 0xb33333p-24f;
    } else {
        *scale = 0x800000p-23f;
    }
    if ((obj)->type & 0x1) { return 0; } if ((obj)->type & 0x2) { return 1; } if ((obj)->type & 0x4) { return 2; } return 0;
}


s32 StgObj_GetMaterial(StgObj *obj) {
    if ((obj)->type & 0x1) { return 0; } if ((obj)->type & 0x2) { return 1; } if ((obj)->type & 0x4) { return 2; } return 0;
}




s32 BtlStage_CountItemHolders(void) {
    s32 i, n = 0;

    if (gBtlStage == 0 || gBtlStage->objs == 0) {
        return -1;
    }
    for (i = 0; i < gBtlStage->objCount; i++) {
        if (gBtlStage->objs[i].type & 0x20000000) {
            n++;
        }
    }
    return n;
}


s32 StgObj_GetItemPos(Vec4 *out, StgObj *obj, s32 idx) {
    if (!(obj->type & 0x20000000)) {
        return 0;
    }
    Vec4_Copy(out, &gBtlStage->data->objDefs->pos);
    return 1;
}
# 260 "/src/src/battle/stg_a_b.c"
s32 BtlStage_BreakObj(s32 idx, Vec4 *hitPos, StgBreakInfo *info) {
    Vec4 pos;
    StgObj * __ptr32 __uptr objs = gBtlStage->objs;
    StgObj * __ptr32 __uptr obj = (StgObj * __ptr32 __uptr )(idx * (s32)sizeof(StgObj) + (s32)objs);
    StgPart * __ptr32 __uptr part = 0;
    StgPart * __ptr32 __uptr p;
    StgPart * __ptr32 __uptr q;
    u32 i;

    if (obj->state & 1) {
        return 0;
    }
    p = obj->parts[0];
    if (p != 0) {
        q = p;
        q->flags &= ~1;
        part = q;
    }
    p = (obj->parts[2]); if (p != 0) { q = p; q->flags &= ~1; };
    p = (obj->parts[4]); if (p != 0) { q = p; q->flags &= ~1; };
    p = (obj->parts[1]); if (p != 0) { q = p; q->flags |= 1; };
    p = (obj->parts[3]); if (p != 0) { q = p; q->flags |= 1; };
    p = (obj->parts[5]); if (p != 0) { q = p; q->flags |= 1; };
    obj->hp = 0;
    obj->state = 1 | 2;
    obj->frame = 0;
    Vec4_Copy(&obj->hitPos, hitPos);
    if (part != 0) {



        s32 shake = 0;
        f32 time = 0x0p0f;
        f32 power = 0x0p0f;
        f32 rumbleTime = 0x0p0f;
        f32 rumblePower = 0x0p0f;
        f32 near = 0xc80000p-17f;
        f32 far = 0xbb8000p-13f;
        f32 rumbleFar = 0xfa0000p-14f;
        f32 r;

        info->types |= obj->type;
        info->radius = part->radius;
        Vec4_Set(&info->pos, part->x, part->y, part->z, 0x800000p-23f);
        info->count++;
        if (obj->type & (0x10 | 0x20 | 0x40)) {
            Vec4_Set(&pos, part->x, part->y, part->z, 0x800000p-23f);
            r = part->radius;
            if (obj->type & 0x40) {
                power = 0xc00000p-22f;
                rumblePower = 0x800000p-23f;
                time = 0xb33333p-24f;
                shake = 1;
                rumbleTime = 0x999999p-25f;
                near = 0x960000p-15f;
                far = 0xbb8000p-13f;
                rumbleFar = 0xfa0000p-14f;
            }
            if (obj->type & 0x20) {
                power = 0x800000p-22f;
                shake = 1;
                time = 0x800000p-24f;
                rumblePower = 0xccccccp-24f;
                rumbleTime = 0xccccccp-26f;
                near = 0xc80000p-17f;
                far = 0xbb8000p-13f;
                rumbleFar = 0xfa0000p-14f;
            }
            if (obj->type & 0x10) {
                time = 0x999999p-25f;
                power = 0x800000p-23f;
                rumblePower = 0x800000p-24f;
                shake = 1;
                rumbleTime = 0xccccccp-27f;
                near = 0xc80000p-17f;
                far = 0xbb8000p-13f;
                rumbleFar = 0xfa0000p-14f;
            }
            if (shake) {
                near += r;
                far += r;
                rumbleFar += r;
                BtlCharApi_ShakeCamsNear(&pos, near, far, power, time);
                BtlCharApi_RumbleNear(&pos, near, rumbleFar, rumblePower, rumbleTime);
            }
        }
    }
    for (i = 0; i < gBtlStage->objCount; i++) {
        if (objs[i].parent == idx) {
            BtlStage_BreakObj(i, hitPos, info);
        }
    }
    return 1;
}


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
# 357 "/src/src/battle/stg_a_b.c" 2
# 1 "include/battle/eft_det_b.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/eft_det_b.h" 2
# 32 "include/battle/eft_det_b.h"
typedef struct StgColVec {
              f32 x;
              f32 y;
              f32 z;
              f32 w;
} __attribute__((aligned(16))) StgColVec;


typedef struct StgColBox {
               f32 min[3];
               f32 max[3];
} StgColBox;


typedef struct StgColSphere {
               StgColVec pos;
               f32 radius;
               f32 radiusSq;
               f32 unk18[2];
} StgColSphere;


typedef struct StgColSeg {
               StgColVec a;
               StgColVec b;
} StgColSeg;


typedef struct StgColRay {
               StgColVec origin;
               StgColVec dir;
} StgColRay;


typedef struct StgColSweep {
               StgColVec a;
               StgColVec b;
               f32 radius;
               f32 unk24[3];
} StgColSweep;


typedef struct StgColPoly {
               s32 flags;
               s32 unk4;
               s32 unk8[2];
               StgColVec nrm;
} StgColPoly;
# 92 "include/battle/eft_det_b.h"
typedef struct StgColTri {
               StgColVec v[3];
               StgColVec nrm;
} StgColTri;


typedef struct StgColNode {
               u8 unk0[0x18];
               s32 poly;
} StgColNode;


typedef struct StgColRec {
              s32 broken;
              s32 obj;
              void * __ptr32 __uptr mesh;
              s32 unkC;
} StgColRec;


typedef struct StgColZone {
               s32 mark;
               void * __ptr32 __uptr mesh;
               s32 nearCount;
               s32 * __ptr32 __uptr near;
               s32 unk10;
               s32 recCount;
               StgColRec * __ptr32 __uptr recs;
               s32 unk1C;
               StgColVec center;
               StgColVec half;
} StgColZone;


typedef struct StgColObj {
               s32 state;
               u8 unk4[0x4C];
} StgColObj;


typedef struct StgColStage {
               u8 unk0[0x3C];
               StgColZone * __ptr32 __uptr zones;
               void * __ptr32 __uptr bounds;
               u32 objCount;
               StgColObj * __ptr32 __uptr objs;
} StgColStage;


typedef struct StgColResult {
               s32 hit;
               s32 ground;
               s32 rec;
               s32 obj;
               u64 recMask;
               u64 objMask;
} StgColResult;

typedef s32 (* __ptr32 __uptr StgColCb)(StgColNode *node, void *ctx);


typedef struct StgColSweepCtx {
               StgColSweep seg;
               StgColSphere sphere;
               StgColVec delta;
               StgColVec dir;
               f32 length;
               f32 unk74[3];
               f32 dist;
               f32 unk84[3];
               StgColVec pos;
               StgColTri tri;
               s32 hit;
} StgColSweepCtx;


typedef struct StgColPushCtx {
               s32 hit;
               StgColSphere sphere;
               StgColBox box;
               StgColPoly poly;
} StgColPushCtx;


typedef struct StgColTriList {
               u32 count;
               StgColTri tris[0x40];
} StgColTriList;


typedef struct StgColCtx {
               StgColSphere sphere;
               StgColSeg seg;
               StgColBox box;
               StgColRay ray;
               f32 dist;
               f32 unk84[3];
               StgColVec pos;
               StgColPoly poly;
               StgColTriList * __ptr32 __uptr list;
               s32 obj;
               s32 hit;
} StgColCtx;


typedef struct StgColHit {
               s32 hit;
               StgColVec pos;
               StgColPoly poly;
               s32 obj;
} StgColHit;


typedef struct StgShadowCtx {
               s32 max;
               s32 count;
               StgColTri * __ptr32 __uptr buf;
               StgColVec pt;
               f32 groundY;
               f32 bottomY;
               StgColBox probe;
               StgColBox box;
} StgShadowCtx;


typedef struct StgShadowOut {
              f32 alpha;
              s32 count;
} StgShadowOut;


typedef struct StgColBody {
               u8 unk0[0x50];
               StgColSphere * __ptr32 __uptr cur;
               StgColSphere * __ptr32 __uptr prev;
               u8 unk58[8];
               StgColVec push;
               u8 unk70[0x44];
               f32 radius;
               f32 curRadius;
               s32 teleported;
} StgColBody;


typedef struct StgColPose {
               StgColVec pos;
               u8 unk10[0xC4];
               s32 zone;
} StgColPose;


typedef struct StgColObjWork {
                  u8 unk0[0x18020];
                  s32 flags;
                  u8 unk18024[0x3C];
                  StgColPoly contact;
} StgColObjWork;
# 259 "include/battle/eft_det_b.h"
typedef struct StgColFighter {
                 u8 unk0[0x10];
                 s32 objId;
                 u8 unk14[0x950 - 0x14];
                 StgColPose pose;
                 u8 unkA30[0xF50 - 0xA30];
                 StgColBody body;
                 u8 unk1010[0x1660 - 0x1010];
                 StgColObjWork * __ptr32 __uptr work;
} StgColFighter;




typedef struct StgNavNode {
               struct StgNavPoint { f32 v[4]; } pos;
               s32 flags;
               s32 obj;
               s32 unk18[2];
               s16 link[8];
} StgNavNode;






typedef struct StgNavData {
               s32 version;
               s32 count;
               s32 unk8;
               StgNavNode * __ptr32 __uptr nodes;
} StgNavData;


typedef struct StgNavEntry {
              s32 node;
              struct StgNavEntry * __ptr32 __uptr from;
              s32 steps;
} StgNavEntry;


typedef struct StgNav {
               StgNavData * __ptr32 __uptr data;
               s32 ready;
               s32 stage;
               StgNavEntry * __ptr32 __uptr open;
               StgNavEntry * __ptr32 __uptr closed;
} StgNav;


typedef struct StgNavPoint StgNavPoint;

typedef struct StgNavPath {
                StgNavPoint pts[16];
                s32 count;
} StgNavPath;



typedef struct DetAiSeqEntry {
              u32 id;
              s8 arg;
} DetAiSeqEntry;


typedef struct DetAiSeq {
               s32 flags;
               s32 depth;
               s32 phase;
               s32 stepCount;
               s32 step;
               DetAiSeqEntry stack[8];
               u8 unk54[0x1C];
               s32 skip;
               u8 unk74[0x24];
} DetAiSeq;


typedef struct DetAiPlan {
               u8 unk0[0xA4];
               s32 timerA4;
} DetAiPlan;


typedef struct DetAiWork {
                s32 objId;
                s32 type;
                s32 level;
                u8 unkC[0x1C];
                DetAiSeq seq;
                u8 unkC0[0x120];
                s32 pathCount;
                u8 unk1E4[0x104];
                u8 plan[0xA4];
                s32 planTimerA4;
} DetAiWork;


typedef struct DetAiRule {
               u8 unk0[4];
               u8 unk4[4];
               u8 unk8[4];
               u8 unkC[8];
               u8 act[4];
               u8 arg[4];
} DetAiRule;

void BtlAiSeq_Reset(DetAiSeq *seq);
void BtlAiSeq_PushRule(DetAiWork *ai, DetAiRule *rule);

extern StgColHit gStgColHit;
extern StgColCtx gStgColCtx;
extern StgShadowOut gStgShadow;
extern StgNav * __ptr32 __uptr gStgNav;


void StgCol_SetModeAll(void);
void StgCol_SetModeObjects(void);
s32 StgCol_QueryZone(StgColResult *res, StgColZone *zone, StgColBox *box, void *ctx, StgColCb cb);
s32 StgCol_FirstBit(u64 mask);
s32 StgCol_SweepCb(StgColNode *node, StgColSweepCtx *ctx);
s32 StgCol_TraceSphere(s32 zoneIdx, StgColSweep *seg, StgColVec *hitPos, f32 *frac, StgColTri *tri);
s32 StgCol_SplitStep(StgColVec *out, StgColVec *delta, f32 radius, f32 dist);
void StgCol_StepSphere(StgColSphere *sphere, StgColBox *box, StgColVec *step);
void StgCol_PushSphere(StgColSphere *sphere, StgColBox *box, StgColVec *point);
s32 StgCol_PushCb(StgColNode *node, StgColPushCtx *ctx);
s32 StgCol_MoveFighter(StgColFighter *obj, StgColPushCtx *ctx, s32 zoneIdx, s32 steps, StgColVec *step,
                       StgColVec *delta, s32 crossZones, s32 keepSphere);
void StgCol_UpdateFighter(StgColFighter *obj, s32 keepSphere, s32 grow);
void StgCol_FighterBreakObj(StgColFighter *obj, s32 idx, StgColVec *hitPos);
s32 StgCol_SegCb(StgColNode *node, StgColCtx *ctx);
s32 StgCol_CollectCb(StgColNode *node, StgColCtx *ctx);
void StgCol_InitSegCtx(StgColCtx *ctx, StgColSeg *seg);
void StgCol_InitSphereCtx(StgColCtx *ctx, StgColSphere *sphere, StgColTriList *list);
void StgCol_GetZoneBox(StgColBox *box, s32 zoneIdx);
void StgCol_ClipSegToZone(StgColBox *out, s32 cur, s32 from, s32 to, StgColCtx *ctx, StgColBox *zoneBox,
                          StgColVec *entry);
void StgCol_TraceZone(s32 cur, s32 from, s32 to, StgColCtx *ctx);
void StgCol_CollectZone(s32 zoneIdx, StgColCtx *ctx);
s32 StgCol_TraceSegment(StgColSeg *seg);
s32 StgCol_GetHitPos(StgColVec *out);
StgColHit *StgCol_GetHit(void);
s32 StgCol_CollectSphere(StgColSphere *sphere, StgColTriList *list);
void StgShadow_InitCtx(StgShadowCtx *ctx, StgColBox *box, s32 max, StgColTri *buf);
s32 StgShadow_ProbeTri(StgColVec *pt, StgColTri *tri, f32 *y);
s32 StgShadow_AddTri(StgShadowCtx *ctx, StgColTri *tri, s32 flags);
s32 StgShadow_Cb(StgColNode *node, StgShadowCtx *ctx);
f32 StgShadow_CalcAlpha(f32 height);
void StgShadow_Finish(StgShadowCtx *ctx);
s32 StgShadow_Collect(s32 zoneIdx, StgColBox *box, s32 max, StgColTri *buf);
StgShadowOut *StgShadow_GetOut(void);


s32 StgNav_IsReady(void);
s32 StgNav_Bind(void);
void StgNav_Term(void);
void StgNav_Rebind(void);
s32 StgNav_Init(void);
s32 StgNav_FindNearest(StgColVec *pos);
void StgNavNode_Clear(StgNavNode *node);
void StgNav_SwapEntries(StgNavEntry *a, StgNavEntry *b);
void StgNav_SortEntries(s32 lo, s32 hi, StgNavEntry *list);
void StgNav_FindPath(StgColVec *from, StgNavPoint *to, StgNavPath *path);
void StgNav_UnblockObj(s32 idx);
void StgNav_BlockObj(s32 idx);
# 358 "/src/src/battle/stg_a_b.c" 2
# 1 "port/include/mod_terrain_structure.h" 1





static float ts_plane(const TdScar*s,const float*v){return v[1]-s->ay-s->sx*(v[0]-s->ax)-s->sz*(v[2]-s->az);}
static int ts_clip(float out[8][3],float in[8][3],int n,const TdScar*s,int lower){int i,k,m=0;for(i=0;i<n;i++){float*a=in[i],*b=in[(i+1)%n],da=lower?s->depth-ts_plane(s,a):ts_plane(s,a)+0x8f5c28p-26f*s->depth,db=lower?s->depth-ts_plane(s,b):ts_plane(s,b)+0x8f5c28p-26f*s->depth;int ia=da>=(-0xd1b717p-37f),ib=db>=(-0xd1b717p-37f);if(ia)td_copy(out[m++],a,12);if(ia!=ib){float t=td_clamp(da/(da-db),0,1);for(k=0;k<3;k++)out[m][k]=a[k]+t*(b[k]-a[k]);m++;}}return m;}
static int ts_inside(float p[8][3],int n,float x,float z){int i,pos=0,neg=0;float area=0;for(i=0;i<n;i++){float*a=p[i],*b=p[(i+1)%n],q=(b[0]-a[0])*(z-a[2])-(b[2]-a[2])*(x-a[0]);if(q>0xd1b717p-37f)pos=1;if(q<(-0xd1b717p-37f))neg=1;area+=a[0]*b[2]-b[0]*a[2];}return Port_fabsf(area)>0xd1b717p-37f&&!(pos&&neg);}
static int TS_Triangle(const TdState*t,const float*v){int i,j;if(!t||!t->enabled)return 0;for(i=0;i<t->count;i++){const TdScar*s=t->scars+i;float p[8][3],q[8][3],bounds[4];int n;td_bounds(s,bounds);if(td_min(v[0],td_min(v[3],v[6]))>bounds[2]||td_max(v[0],td_max(v[3],v[6]))<bounds[0]||td_min(v[2],td_min(v[5],v[8]))>bounds[3]||td_max(v[2],td_max(v[5],v[8]))<bounds[1])continue;td_copy(p,v,36);n=ts_clip(q,p,3,s,0);if(n<1)continue;n=ts_clip(p,q,n,s,1);if(n<1)continue;
 for(j=0;j<n;j++){TdScar edge={0};float*a=p[j],*b=p[(j+1)%n];if(td_dist2(s,a[0],a[2])<=s->r*s->r+0xd1b717p-37f)return 1;edge.ax=a[0];edge.az=a[2];edge.bx=b[0];edge.bz=b[2];if(td_spine_dist(s,&edge)<=s->r+0xd1b717p-37f)return 1;}
 if(ts_inside(p,n,s->ax,s->az)||ts_inside(p,n,s->bx,s->bz))return 1;
 }return 0;}


static int TS_Bounds(const TdState*t,float x,float y,float z,float radius){int i;if(!t||!t->enabled||!((__builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (radius), double), __fpclassify(radius), __builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (radius), float), __fpclassifyf(radius), __builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (radius), long double), __fpclassifyl(radius), (__builtin_trap(),0)))) & 0x0100) == 0)||radius<0||radius>100000)return 0;for(i=0;i<t->count;i++){const TdScar*s=t->scars+i;float point[3]={x,y,z},dy=ts_plane(s,point),slack=radius*(1+Port_fabsf(s->sx)+Port_fabsf(s->sz));if(dy+slack<-0x8f5c28p-26f*s->depth||dy-slack>s->depth)continue;if(td_dist2(s,x,z)<=(s->r+radius)*(s->r+radius))return 1;}return 0;}
# 359 "/src/src/battle/stg_a_b.c" 2



void Port_TerrainApplyStructures(void*state){
 TdState* __ptr32 __uptr t=state;StgColZone* __ptr32 __uptr zones;u32 zi;u8 hasRecord[256];extern int Port_TerrainMeshIntersects(void*,void*);
 if(!gBtlStage||!t->enabled||gBtlStage->flags&1)return;
 zones=(StgColZone* __ptr32 __uptr )gBtlStage->zones;
 memset(hasRecord,0,sizeof(hasRecord));
 for(zi=0;zi<gBtlStage->zoneCount;zi++){StgColZone* __ptr32 __uptr z=zones+zi;int k;for(k=0;k<z->recCount;k++)if((u32)z->recs[k].obj<256)hasRecord[z->recs[k].obj]=1;}
 for(zi=0;zi<gBtlStage->zoneCount;zi++){StgColZone* __ptr32 __uptr z=zones+zi;int k,near=0;
 for(k=0;k<t->count;k++){float b[4];td_bounds(t->scars+k,b);if(z->center.x+z->half.x+80>=b[0]&&z->center.x-z->half.x-80<=b[2]&&z->center.z+z->half.z+80>=b[1]&&z->center.z-z->half.z-80<=b[3]){near=1;break;}}
 if(!near)continue;
 for(k=0;k<z->recCount;k++){StgColRec* __ptr32 __uptr rec=z->recs+k;Vec4 hit;int sc;
 if(rec->broken||(u32)rec->obj>=gBtlStage->objCount||gBtlStage->objs[rec->obj].state&1)continue;
 if(!Port_TerrainMeshIntersects(t,rec->mesh))continue;
 sc=t->count-1;Vec4_Set(&hit,t->scars[sc].ax,t->scars[sc].ay,t->scars[sc].az,1);
 BtlStage_DestroyObj(-1,rec->obj,&hit);
 }}

 for(zi=0;zi<gBtlStage->objCount&&zi<256;zi++){StgObj* __ptr32 __uptr o=gBtlStage->objs+zi;StgPart* __ptr32 __uptr p=o->parts[0];Vec4 hit;int sc;
 if(hasRecord[zi]||o->state&1||!p||!TS_Bounds(t,p->x,p->y,p->z,p->radius))continue;
 sc=t->count-1;Vec4_Set(&hit,t->scars[sc].ax,t->scars[sc].ay,t->scars[sc].az,1);BtlStage_DestroyObj(-1,zi,&hit);
 }
}




void BtlStage_ResetObjs(s32 broken) {
    StgObj * __ptr32 __uptr objs = gBtlStage->objs;
    StgObj * __ptr32 __uptr obj;
    StgPart * __ptr32 __uptr p;
    StgPart * __ptr32 __uptr q;
    u32 i;

    if (broken == 1) {
        obj = objs;
        for (i = 0; i < gBtlStage->objCount; i++, obj++) {
            p = (obj->parts[0]); if (p != 0) { q = p; q->flags &= ~1; };
            p = (obj->parts[2]); if (p != 0) { q = p; q->flags &= ~1; };
            p = (obj->parts[4]); if (p != 0) { q = p; q->flags &= ~1; };
            p = (obj->parts[1]); if (p != 0) { q = p; q->flags |= 1; };
            p = (obj->parts[3]); if (p != 0) { q = p; q->flags |= 1; };
            p = (obj->parts[5]); if (p != 0) { q = p; q->flags |= 1; };
            obj->state = broken;
            obj->frame = 0;
            obj->hp = 0;
        }
    } else {
        for (i = 0; i < gBtlStage->objCount; i++) {
            obj = &objs[i];
            p = (obj->parts[0]); if (p != 0) { q = p; q->flags |= 1; };
            p = (obj->parts[2]); if (p != 0) { q = p; q->flags |= 1; };
            p = (obj->parts[4]); if (p != 0) { q = p; q->flags |= 1; };
            p = (obj->parts[1]); if (p != 0) { q = p; q->flags &= ~1; };
            p = (obj->parts[3]); if (p != 0) { q = p; q->flags &= ~1; };
            p = (obj->parts[5]); if (p != 0) { q = p; q->flags &= ~1; };
            obj->state = broken;
            obj->frame = 0;
            StgObj_LoadDef(obj, i);
        }
    }
}



s32 BtlStage_DestroyObj(s32 objId, s32 idx, Vec4 *hitPos) {
    StgBreakInfo info;
    Vec4 itemPos;
    s32 broke;
    StgObj * __ptr32 __uptr objs;
    BattleRule * __ptr32 __uptr rule;
    BattleResult * __ptr32 __uptr result;

    memset(&info, 0, sizeof(info));
    StgNav_UnblockObj(idx);
    broke = BtlStage_BreakObj(idx, hitPos, &info);
    if (info.count != 0) {
        BtlCharApi_PlaySoundAt(&info.pos, 1, 8, info.radius + 0xc80000p-16f, info.radius + 0xbb8000p-13f);
    }
    if (broke != 0) {
        if (objId >= 0) {
            objs = gBtlStage->objs;
            rule = &Battle_GetSetup()->rule;
            result = BattleResult_GetPtr();
            if (!BtlCharApi_IsInputInjected(objId)) {
                if (rule->unk18 != 0) {
                    if (StgObj_GetItemPos(&itemPos, &objs[idx], idx)) {



                        extern int Port_StoryDragonBallAlways(void);
                        if (((Port_Rand() >> 8) & 7) == 0 || Port_StoryDragonBallAlways()) {



                            result->unk44 = rule->unk18;
                            rule->unk18 = 0;
                            StreamSe_PlayDefault(0, 0x8D3A);
                            HudTimer_ShowMark();
                        }
                    }
                }
            }
        }
    }
    return 1;
}


s32 BtlStage_IsObjBroken(s32 idx) {
    if (gBtlStage->objs[idx].state & 1) {
        return 1;
    }
    return 0;
}


s32 BtlStage_DamageObj(s32 idx, s32 damage) {
    StgObj * __ptr32 __uptr obj = (StgObj * __ptr32 __uptr )(idx * (s32)sizeof(StgObj) + (s32)gBtlStage->objs);

    if (obj->state & 1) {
        return 0;
    }
    obj->hp -= damage;
    return obj->hp <= 0;
}


s32 BtlStage_GetObjType(s32 idx) {
    StgObj * __ptr32 __uptr obj = (StgObj * __ptr32 __uptr )(idx * (s32)sizeof(StgObj) + (s32)gBtlStage->objs);

    if (obj->state & 1) {
        return 0;
    }
    return obj->type;
}






void BtlStage_UpdateObjs(void) {
    Vec4 pos;
    Vec4 prev;
    Vec4 center;
    f32 scale;
    StgObj * __ptr32 __uptr objs = gBtlStage->objs;
    StgPart * __ptr32 __uptr part;
    StgNode * __ptr32 __uptr node;
    u32 i;
    u32 j;
    s32 first;

    if (Battle_GetWork()->flags & 0x100) {
        return;
    }
    for (i = 0; i < gBtlStage->objCount; i++) {
        if (!(objs[i].state & 2)) {
            continue;
        }
        if ((f32)objs[i].frame == 0x0p0f) {
            first = 1;
        } else {
            first = 0;
        }
        objs[i].frame = (f32)objs[i].frame + 0x800000p-22f;
        if (objs[i].animEnd == 0) {
            objs[i].animEnd = 0x94;
        }
        if ((f32)objs[i].animEnd <= (f32)objs[i].frame) {
            objs[i].frame = 0;
            objs[i].state ^= 2;
            for (j = 0; j < objs[i].pieceCount; j++) {
                part = objs[i].pieces[j];
                node = part->node;
                if (StgNode_IsRigid(node)) {
                    if (node->body >= 0) {
                        StgRigid_Release(node->body);
                    }
                }
            }
            continue;
        }
        if (first) {
            Vec4_Copy(&center, &D_002EC2C0);
            for (j = 0; j < objs[i].pieceCount; j++) {
                part = objs[i].pieces[j];
                if (part->node != 0) {
                    StgPart_Animate(part, 0x0p0f, &pos);
                    Vec4_Add(&center, &center, &pos);
                }
            }
            Vec3_Scale(&center, &center, 0x800000p-23f / (f32)objs[i].pieceCount);
        }
        for (j = 0; j < objs[i].pieceCount; j++) {
            part = objs[i].pieces[j];
            node = part->node;
            if (node == 0) {
                continue;
            }
            if (!first) {
                StgPart_GetPos(part, &prev);
            }
            if (StgNode_IsRigid(node)) {
                if (first) {
                    StgPart_Animate(part, 0x0p0f, &pos);
                    node->body = StgRigid_Create(&pos, part->radius, 0);
                    if (node->body >= 0) {
                        ({ __auto_type __r2l1 = (StgObj_GetMaterial(&objs[i])); __auto_type __r2l2 = (&objs[i].hitPos); __auto_type __r2l3 = (node->body); StgRigid_Launch(__r2l3, __r2l2, __r2l1); });
                    }
                }
                StgRigid_GetMatrix(node, node->body);
            } else {
                node->body = 0;
                StgPart_Animate(part, (f32)objs[i].frame, &pos);
            }
            if (first) {
                switch (StgObj_GetDust(&objs[i], &scale)) {
                case 0:
                    if ((j & 3) == 0) {
                        EftGndDust_SpawnDebris(&pos, 0x800000p-23f, 0x800000p-23f, scale);
                    }
                    break;
                case 1:
                    if ((j & 3) == 0) {
                        EftGndDust_SpawnDebris(&pos, 0x800000p-23f, 0x800000p-23f, scale);
                    }
                    break;
                case 2:
                    if ((j & 3) == 0) {
                        EftGndDust_SpawnDebris(&pos, 0x800000p-23f, 0x800000p-23f, scale);
                    }
                    break;
                }
                if (first) {
                    continue;
                }
            }
            StgPart_GetPos(part, &pos);
            if (objs[i].type & 0x80) {
                if (prev.y < 0x0p0f && 0x0p0f < pos.y) {
                    EftWater_AddSplashAt(*(Vec4 * __ptr32 __uptr )(&prev), 0xc00000p-22f);
                }
            }
        }
    }
}


void BtlStage_RequestChange(void) {
    BtlLoad_RequestStageChange(BtlStage_GetChangeTarget());
}


void BtlStage_BindPaths(void) {
    u8 * __ptr32 __uptr file = ((BattleRes * __ptr32 __uptr )gCommonRes->unk20)->stage;

    gStgPaths = (StgPathTable * __ptr32 __uptr )(file + ((u32 * __ptr32 __uptr )file)[0x18] / 4 * 4);
    StgPathTable_Relocate(gStgPaths);
}


void BtlStage_PathStub(void) {
}


void BtlStage_ClearPaths(void) {
    gStgPaths = 0;
}


s32 BtlStage_GetPathCount(void) {
    if (gStgPaths != 0 && gStgPaths->relocated != 0) {
        return gStgPaths->count;
    }
    return 0;
}


StgPath *BtlStage_GetPath(s32 n) {
    if (gStgPaths != 0) {
        s32 count = gStgPaths->count;
        StgPath * __ptr32 __uptr paths = gStgPaths->paths;

        if (n < count) {
            return &paths[n];
        }
    }
    return 0;
}


StgPath *BtlStage_GetPath0(void) {
    return BtlStage_GetPath(0);
}

static inline void Stg_Normalize(Vec4 *v) {
    f32 len = Port_sqrtf(v->x * v->x + v->y * v->y + v->z * v->z);

    if (len > 0x0p0f) {
        v->x /= len;
        v->y /= len;
        v->z /= len;
    } else {
        v->z = 0x0p0f;
        v->x = 0x0p0f;
        v->y = 0x0p0f;
    }
}


f32 Stg_CalcYaw(f32 x0, f32 z0, f32 x1, f32 z1) {
    Vec4 d;
    f32 a;

    memset(&d, 0, sizeof(d));
    d.x = x0 - x1;
    d.y = 0x800000p-23f;
    d.w = 0x800000p-23f;
    d.z = z0 - z1;
    Stg_Normalize(&d);
    a = Port_atan2f(d.x, d.z) - 0xc90fdap-22f;
    if (a > 0xc90fdap-22f) {
        a -= 0xc90fdap-21f;
    }
    if (a < (-0xc90fdap-22f)) {
        a += 0xc90fdap-21f;
    }
    return a;
}


void BtlStage_BindMef(void) {
    StgMef * __ptr32 __uptr m = gBtlStageFxRes;
    StgMefPoint * __ptr32 __uptr p;
    s32 i;

    if (m != 0 && m->magic == 0x3046454D) {
        m->list0 = (StgMefPoint * __ptr32 __uptr )((u8 * __ptr32 __uptr )m + (s32)m->list0);
        gBtlStageFxRes->list1 = (StgMefPoint * __ptr32 __uptr )((u8 * __ptr32 __uptr )m + (s32)gBtlStageFxRes->list1);
        gBtlStageFxRes->list2 = (StgMefPoint * __ptr32 __uptr )((u8 * __ptr32 __uptr )m + (s32)gBtlStageFxRes->list2);
        for (i = 0, p = gBtlStageFxRes->list0; i < gBtlStageFxRes->count0; i++, p++) {
            p->y = -p->y;
            p->z = -p->z;
        }
        for (i = 0, p = gBtlStageFxRes->list1; i < gBtlStageFxRes->count1; i++, p++) {
            p->y = -p->y;
            p->z = -p->z;
        }
        p = gBtlStageFxRes->list2;
        for (i = 0; i < gBtlStageFxRes->count2; i++) {
            p[i].y = -p[i].y;
            p[i].z = -p[i].z;
        }
    }
}




void BtlStage_BindData(BtlStage *stage, StgDataA *base) {
    StgDataA * __ptr32 __uptr d;
    s32 i;

    if (base != 0) {
        stage->data = base;
        d = gBtlStage->data;
        d->objDefs = (void * __ptr32 __uptr )((u8 * __ptr32 __uptr )base + (s32)d->objDefs);
        d->env = (void * __ptr32 __uptr )((u8 * __ptr32 __uptr )base + (s32)d->env);
        d->list88 = (void * __ptr32 __uptr )((u8 * __ptr32 __uptr )base + (s32)d->list88);
        d->light = (void * __ptr32 __uptr )((u8 * __ptr32 __uptr )base + (s32)d->light);
        d->points = (void * __ptr32 __uptr )((u8 * __ptr32 __uptr )base + (s32)d->points);
        d->starts = (void * __ptr32 __uptr )((u8 * __ptr32 __uptr )base + (s32)d->starts);
        d->altStarts = (void * __ptr32 __uptr )((u8 * __ptr32 __uptr )base + (s32)d->altStarts);
        d->places = (void * __ptr32 __uptr )((u8 * __ptr32 __uptr )base + (s32)d->places);
        d->list40 = (void * __ptr32 __uptr )((u8 * __ptr32 __uptr )base + (s32)d->list40);
        d->list48 = (void * __ptr32 __uptr )((u8 * __ptr32 __uptr )base + (s32)d->list48);
        d->list50 = (void * __ptr32 __uptr )((u8 * __ptr32 __uptr )base + (s32)d->list50);
        d->list90 = (void * __ptr32 __uptr )((u8 * __ptr32 __uptr )base + (s32)d->list90);
        d->listA0 = (void * __ptr32 __uptr )((u8 * __ptr32 __uptr )base + (s32)d->listA0);
        d->list98 = (void * __ptr32 __uptr )((u8 * __ptr32 __uptr )base + (s32)d->list98);
        d->list60 = (void * __ptr32 __uptr )((u8 * __ptr32 __uptr )base + (s32)d->list60);
        d->list68 = (void * __ptr32 __uptr )((u8 * __ptr32 __uptr )base + (s32)d->list68);
        d->list70 = (void * __ptr32 __uptr )((u8 * __ptr32 __uptr )base + (s32)d->list70);
        d->list58 = (void * __ptr32 __uptr )((u8 * __ptr32 __uptr )base + (s32)d->list58);
        d->list78 = (void * __ptr32 __uptr )((u8 * __ptr32 __uptr )base + (s32)d->list78);
        d->list80 = (void * __ptr32 __uptr )((u8 * __ptr32 __uptr )base + (s32)d->list80);
        for (i = 0; i < d->objCount; i++) {
            d->objDefs[i].pos.y = -d->objDefs[i].pos.y;
            d->objDefs[i].pos.z = -d->objDefs[i].pos.z;
        }
        for (i = 0; i < d->envCount; i++) {
            d->env[i].waterY = -d->env[i].waterY;
        }
        for (i = 0; i < d->lightCount; i++) {
            d->light[i].dirA.y = -d->light[i].dirA.y;
            d->light[i].dirA.z = -d->light[i].dirA.z;
            d->light[i].dir.y = -d->light[i].dir.y;
            d->light[i].dir.z = -d->light[i].dir.z;
        }
        for (i = 0; i < d->pointCount; i++) {
            d->points[i].y = -d->points[i].y;
            d->points[i].z = -d->points[i].z;
        }
        for (i = 0; i < d->startCount; i++) {
            d->starts[i].pos.y = -d->starts[i].pos.y;
            d->starts[i].pos.z = -d->starts[i].pos.z;
            d->starts[i].target.y = -d->starts[i].target.y;
            d->starts[i].target.z = -d->starts[i].target.z;
        }
        for (i = 0; i < d->altCount; i++) {
            d->altStarts[i].pos.y = -d->altStarts[i].pos.y;
            d->altStarts[i].pos.z = -d->altStarts[i].pos.z;
            d->altStarts[i].target.y = -d->altStarts[i].target.y;
            d->altStarts[i].target.z = -d->altStarts[i].target.z;
        }
        for (i = 0; i < d->placeCount; i++) {
            d->places[i].pos.y = -d->places[i].pos.y;
            d->places[i].pos.z = -d->places[i].pos.z;
            d->places[i].target.y = -d->places[i].target.y;
            d->places[i].target.z = -d->places[i].target.z;
        }
        for (i = 0; i < d->count60; i++) {
            d->list60[i].y = -d->list60[i].y;
            d->list60[i].z = -d->list60[i].z;
        }
        for (i = 0; i < d->count58; i++) {
            d->list58[i].pos.y = -d->list58[i].pos.y;
            d->list58[i].pos.z = -d->list58[i].pos.z;
        }
    }
}


void BtlStage_BindFile(BtlStage *stage) {
    BattleRes * __ptr32 __uptr res = ((BattleRes * __ptr32 __uptr )gCommonRes->unk20);
    u32 * __ptr32 __uptr file;
    u8 * __ptr32 __uptr data;
    u32 ofs;

    if (stage->data == 0) {
        file = res->stage;
        gBtlStageFxRes = 0;
        if (file == 0) {
            return;
        }
        data = (u8 * __ptr32 __uptr )file + file[2] / 4 * 4;
        ofs = file[0x13] / 4 * 4;
        if (file[0x14] != file[0x13]) {
            gBtlStageFxRes = (StgMef * __ptr32 __uptr )((u8 * __ptr32 __uptr )file + ofs);
        }
        BtlStage_BindData(stage, (StgDataA * __ptr32 __uptr )data);
        BtlStage_BindMef();
        BtlStage_BindPaths();
    }
}



s32 BtlStage_GetWaterLevel(f32 *level) {
    if (BtlStage_IsReady()) {
        StgDataA * __ptr32 __uptr d = gBtlStage->data;
        StgEnv * __ptr32 __uptr env;

        if (d == 0) {
            *level = gStgWaterY;
            return gStgHasWater;
        }
        env = d->env;
        if (env->flags & 2) {
            gStgHasWater = 1;
            gStgWaterY = env->waterY;
        } else {
            gStgHasWater = 0;
            gStgWaterY = 0x0p0f;
        }
    }
    *level = gStgWaterY;
    return gStgHasWater;
}



s32 BtlStage_ProbeGround(s32 zone, Vec4 *pos, StgGroundHit *out) {
    StgBox box;
    StgVec16 ext = { 0x800000p-23f, 0x800000p-23f, 0x800000p-23f, 0x800000p-23f };
    StgVec16 * __ptr32 __uptr e = &ext;
    s32 r;

    if (!BtlStage_IsReady()) {
        return zone;
    }
    memset(out, 0, sizeof(StgGroundHit));
    r = BtlStage_FindZoneNear(zone, pos);
    out->x = pos->x;
    out->y = pos->y;
    out->z = pos->z;
    ColBox_SetCenterHalf(&box, pos, e);
    StgGround_Probe(r, &box, out, box.min[1]);
    return r;
}
# 877 "/src/src/battle/stg_a_b.c"
extern s32 Port_Team(s32 i);
extern s32 BtlChar_GetCount(void);
extern void Port_Dbg3(const char *what, int a, int b, int c, int d);
extern f32 Mathf_Sin(f32 angle);
extern f32 Mathf_Cos(f32 angle);




static f32 sPortStart[16][2];

/* The island's authored upper deck is above the stock start ray at 4x. */
static f32 IslandStartRayY(void) {
    extern int Battle_GetStage(void), PortStages_GrandTournamentIsland(void);
    int island = PortStages_GrandTournamentIsland();
    if (island >= 0 && Battle_GetStage() == island) {
        f32 y = gBtlStage->data->starts[0].pos.y - 60.0f;
        if (y < -700.0f) return y;
    }
    return -700.0f;
}
static s32 Port_StartGround(Vec4 *pos, f32 leaderY, StgGroundHit *hit) {
    s32 zone;

    pos->y = IslandStartRayY();
    pos->w = 0x800000p-23f;
    zone = BtlStage_ProbeGround(-1, pos, hit);


    if (hit->y <= IslandStartRayY() + 1.0f || hit->y - leaderY > 0xf00000p-18f || leaderY - hit->y > 0xf00000p-18f) {
        return -2;
    }
    return zone;
}

static s32 Port_StartPlace(s32 side, Vec4 *pos, Vec4 *rot) {
    StgPlace * __ptr32 __uptr starts = gBtlStage->data->starts;
    StgGroundHit hit;
    Vec4 lead;
    s32 team = Port_Team(side), same = 0, i, zone = -2, tries;
    f32 dx = starts[1].pos.x - starts[0].pos.x, dz = starts[1].pos.z - starts[0].pos.z;
    f32 dist = Port_sqrtf(dx * dx + dz * dz), ux, uz, cx, cz, leaderY, tx, tz;

    s32 others = 0;

    for (i = 2; i < side; i++) {
        same += (team < 2) ? Port_Team(i) == team : Port_Team(i) >= 2;
    }
    for (i = 2; i < BtlChar_GetCount(); i++) {
        others += Port_Team(i) >= 2;
    }
    if (dist < 0x800000p-23f) {
        dist = 0x800000p-23f;
    }
    ux = dx / dist;
    uz = dz / dist;
    cx = (starts[0].pos.x + starts[1].pos.x) * 0x800000p-24f;
    cz = (starts[0].pos.z + starts[1].pos.z) * 0x800000p-24f;
    lead.x = starts[team < 2 ? team : 0].pos.x;
    lead.z = starts[team < 2 ? team : 0].pos.z;
    lead.y = IslandStartRayY();
    lead.w = 0x800000p-23f;
    BtlStage_ProbeGround(-1, &lead, &hit);
    leaderY = hit.y;
    tx = cx;
    tz = cz;




    for (tries = 0; tries < 40 && zone == -2; tries++) {
        static const f32 kShrink[5] = { 0x800000p-23f, 0xccccccp-24f, 0x999999p-24f, 0xe66666p-25f, 0x999999p-25f };
        s32 slot = same + tries % 8;
        f32 shrink = kShrink[tries / 8];

        if (team < 2) {
            s32 row = slot / 2 + 1;
            f32 stepSide = 0xe147aep-26f * dist, stepBack = 0xccccccp-27f * dist;
            f32 out, back;

            if (stepSide < 0xe00000p-19f) {
                stepBack = stepBack * 0xe00000p-19f / stepSide;
                stepSide = 0xe00000p-19f;
            }
            out = (slot % 2 == 0 ? 0x800000p-23f : (-0x800000p-23f)) * (f32)row * stepSide * shrink;
            back = (team == 0 ? (-0x800000p-23f) : 0x800000p-23f) * (f32)row * stepBack * shrink;
            pos->x = lead.x - uz * out + ux * back;
            pos->z = lead.z + ux * out + uz * back;
            tx = starts[team].target.x;
            tz = starts[team].target.z;
        } else {



            s32 half = same % 2, inHalf = (others + 1 - half) / 2;
            f32 turn = (half ? (-0x800000p-23f) : 0x800000p-23f) * ((f32)(same / 2 + 1) / (f32)(inHalf + 1) + (f32)(slot - same) / 0xc00000p-21f) * 0xc90fdap-22f;
            f32 c = Mathf_Cos(turn), sn = Mathf_Sin(turn);
            f32 vx = (starts[0].pos.x - cx) * shrink, vz = (starts[0].pos.z - cz) * shrink;

            pos->x = cx + vx * c - vz * sn;
            pos->z = cz + vx * sn + vz * c;
        }
        zone = Port_StartGround(pos, leaderY, &hit);
        for (i = 0; i < side && zone != -2; i++) {
            f32 ox = (i < 2 ? starts[i].pos.x : sPortStart[i][0]) - pos->x;
            f32 oz = (i < 2 ? starts[i].pos.z : sPortStart[i][1]) - pos->z;

            if (ox * ox + oz * oz < 0xf20000p-15f) {
                zone = -2;
            }
        }
    }
    if (zone == -2) {
        pos->x = lead.x;
        pos->z = lead.z;
        pos->y = IslandStartRayY();
        zone = BtlStage_ProbeGround(-1, pos, &hit);
    }
    pos->y = hit.y;
    pos->w = 0x800000p-23f;
    rot->y = Stg_CalcYaw(pos->x, pos->z, tx, tz);
    rot->w = 0x800000p-23f;
    rot->z = 0x0p0f;
    rot->x = 0x0p0f;
    if ((u32)side < 16) {
        sPortStart[side][0] = pos->x;
        sPortStart[side][1] = pos->z;
    }
    Port_Dbg3("start place: fighter / team / x / z", side, team, (int)pos->x, (int)pos->z);
    Port_Dbg3("start place: tries / distance of the two points / y / zone", tries, (int)dist, (int)pos->y, zone);
    return zone;
}





s32 BtlStage_GetStartPlace(s32 side, Vec4 *pos, Vec4 *rot, s32 alt) {
    StgGroundHit hit;
    s32 zone;
    StgDataA * __ptr32 __uptr d;
    StgPlace * __ptr32 __uptr starts;
    StgPlace * __ptr32 __uptr p;
    f32 yaw;

    BtlStage_IsReady();

    if (side >= 2 && alt != 1) {
        return Port_StartPlace(side, pos, rot);
    }

    d = gBtlStage->data;
    p = d->altStarts;
    starts = d->starts;
    if (alt == 1) {
        yaw = Stg_CalcYaw(p->pos.x, p->pos.z, p->target.x, p->target.z);
        pos->x = p->pos.x;
        pos->y = IslandStartRayY();
        pos->z = p->pos.z;
        pos->w = 0x800000p-23f;
    } else {
        p = (StgPlace * __ptr32 __uptr )(side * (s32)sizeof(StgPlace) + (s32)starts);
        yaw = Stg_CalcYaw(p->pos.x, p->pos.z, p->target.x, p->target.z);
        pos->x = p->pos.x;
        pos->y = IslandStartRayY();
        pos->z = p->pos.z;
        pos->w = 0x800000p-23f;
    }
    rot->y = yaw;
    rot->w = 0x800000p-23f;
    rot->z = 0x0p0f;
    rot->x = 0x0p0f;
    zone = BtlStage_ProbeGround(-1, pos, &hit);
    pos->y = hit.y;
    return zone;
}



s32 BtlStage_GetPlace(Vec4 *pos, Vec4 *rot) {
    StgGroundHit hit;
    s32 zone;
    StgPlace * __ptr32 __uptr p;
    f32 yaw;

    BtlStage_IsReady();
    p = gBtlStage->data->places;
    yaw = Stg_CalcYaw(p->pos.x, p->pos.z, p->target.x, p->target.z);
    pos->x = p->pos.x;
    pos->y = IslandStartRayY();
    pos->z = p->pos.z;
    pos->w = 0x800000p-23f;
    rot->w = 0x800000p-23f;
    rot->y = yaw;
    rot->z = 0x0p0f;
    rot->x = 0x0p0f;
    zone = BtlStage_ProbeGround(-1, pos, &hit);
    pos->y = hit.y;
    return zone;
}


void BtlStage_GetLightVecA(Vec4 *out) {
    StgLight * __ptr32 __uptr l;

    if (!BtlStage_IsReady()) {
        Vec4_Copy(out, &gStgLastLightVecA);
        return;
    }
    l = gBtlStage->data->light;
    out->x = l->dirA.x;
    out->y = l->dirA.y;
    out->z = l->dirA.z;
    out->w = 0x800000p-23f;
    Vec4_Copy(&gStgLastLightVecA, out);
}


void BtlStage_GetLightVecB(Vec4 *out) {
    StgLight * __ptr32 __uptr l;

    if (!BtlStage_IsReady()) {
        Vec4_Copy(out, &gStgLastLightVecB);
        return;
    }
    l = gBtlStage->data->light;
    out->x = l->dir.x;
    out->y = l->dir.y;
    out->z = l->dir.z;
    out->w = 0x800000p-23f;
    Vec4_Copy(&gStgLastLightVecB, out);
}


void StgObj_LoadDef(StgObj *obj, s32 idx) {
    StgObjDef * __ptr32 __uptr def;

    BtlStage * __ptr32 __uptr stg = gBtlStage;

    if (stg == 0 || stg->data != 0) {
        def = (StgObjDef * __ptr32 __uptr )(idx * (s32)sizeof(StgObjDef) + (s32)stg->data->objDefs);
        obj->hp = def->hp;
        obj->type = def->type;
        obj->parent = def->parent;
    }
}


StgObjDef *BtlStage_GetObjDef(s32 idx) {
    StgDataA * __ptr32 __uptr d;

    if (gBtlStage == 0) {
        return 0;
    }
    d = gBtlStage->data;
    if (d == 0) {
        return 0;
    }
    if (!(idx < d->objCount)) {
        return 0;
    }
    return &d->objDefs[idx];
}


StgVec *BtlStage_GetList40(s32 idx) {
    StgDataA * __ptr32 __uptr d;

    if (gBtlStage == 0) {
        return 0;
    }
    d = gBtlStage->data;
    if (d == 0) {
        return 0;
    }
    if (!(idx < d->count40)) {
        return 0;
    }
    return &d->list40[idx];
}
# 1166 "/src/src/battle/stg_a_b.c"
void *BtlStage_GetList48(void) { StgDataA * __ptr32 __uptr d; if (gBtlStage == 0) { return 0; } d = gBtlStage->data; if (d == 0) { return 0; } if (d->count48 > 0) { return d->list48; } return 0; }
void *BtlStage_GetList50(void) { StgDataA * __ptr32 __uptr d; if (gBtlStage == 0) { return 0; } d = gBtlStage->data; if (d == 0) { return 0; } if (d->count50 > 0) { return d->list50; } return 0; }
void *BtlStage_GetList90(void) { StgDataA * __ptr32 __uptr d; if (gBtlStage == 0) { return 0; } d = gBtlStage->data; if (d == 0) { return 0; } if (d->count90 > 0) { return d->list90; } return 0; }
void *BtlStage_GetListA0(void) { StgDataA * __ptr32 __uptr d; if (gBtlStage == 0) { return 0; } d = gBtlStage->data; if (d == 0) { return 0; } if (d->countA0 > 0) { return d->listA0; } return 0; }
void *BtlStage_GetList98(void) { StgDataA * __ptr32 __uptr d; if (gBtlStage == 0) { return 0; } d = gBtlStage->data; if (d == 0) { return 0; } if (d->count98 > 0) { return d->list98; } return 0; }
void *BtlStage_GetList60(void) { StgDataA * __ptr32 __uptr d; if (gBtlStage == 0) { return 0; } d = gBtlStage->data; if (d == 0) { return 0; } if (d->count60 > 0) { return d->list60; } return 0; }
void *BtlStage_GetList68(void) { StgDataA * __ptr32 __uptr d; if (gBtlStage == 0) { return 0; } d = gBtlStage->data; if (d == 0) { return 0; } if (d->count68 > 0) { return d->list68; } return 0; }
void *BtlStage_GetList58(void) { StgDataA * __ptr32 __uptr d; if (gBtlStage == 0) { return 0; } d = gBtlStage->data; if (d == 0) { return 0; } if (d->count58 > 0) { return d->list58; } return 0; }
void *BtlStage_GetLightColors(void) { StgDataA * __ptr32 __uptr d; if (gBtlStage == 0) { return 0; } d = gBtlStage->data; if (d == 0) { return 0; } if (d->count78 > 0) { return d->list78; } return 0; }
void *BtlStage_GetList80(void) { StgDataA * __ptr32 __uptr d; if (gBtlStage == 0) { return 0; } d = gBtlStage->data; if (d == 0) { return 0; } if (d->count80 > 0) { return d->list80; } return 0; }



s32 Port_AssistSafePoint(s32 who,f32*point){
 Vec4 probe;StgGroundHit hit;s32 zone,j,hasFloor;f32 radius,body,top,bottom,len;
 extern s32 Port_FighterObjId(s32);extern f32 BtlCharApi_GetRadius(s32);
 if(!BtlStage_IsReady())return 0;
 for(j=0;j<3;j++)if(!(point[j]>=-1000000&&point[j]<=1000000))return 0;
 body=BtlCharApi_GetRadius(Port_FighterObjId(who));radius=BtlStage_GetInnerRadius()-body-10;top=BtlStage_GetTop();bottom=BtlStage_GetBottom();
 if(!(body>0&&body<1000&&radius>1&&radius<1000000&&top<bottom))return 0;
 len=Port_sqrtf(point[0]*point[0]+point[2]*point[2]);if(len>radius){point[0]*=radius/len;point[2]*=radius/len;}
 probe.x=point[0];probe.y=point[1]-body;probe.z=point[2];probe.w=1;memset(&hit,0,sizeof(hit));
 zone=BtlStage_ProbeGround(-1,&probe,&hit);
 if(zone<-1)return 0;

 hasFloor=hit.y>=probe.y&&hit.y<=bottom+1;
 if(!hasFloor&&!(hit.y>0xc9f2c9p76f))return 0;
 if(hasFloor&&point[1]>hit.y-1)point[1]=hit.y-1;
 if(point[1]<top+body)point[1]=top+body;
 if(point[1]>bottom-body)point[1]=bottom-body;
 if(hasFloor&&point[1]>hit.y-1)return 0;point[3]=1;return 1;
}
s32 Port_AssistPathBlocked(const float*from,const float*to){

 Vec4 a={from[0],from[1]-0x866666p-22f,from[2],1},b={to[0],to[1]-0x866666p-22f,to[2],1},hit;f32 fraction;s32 object;
 extern s32 BtlCam_TraceStage(Vec4*,Vec4*,Vec4*,f32*,s32*);
 return BtlCam_TraceStage(&hit,&a,&b,&fraction,&object)!=0;
}
