# 1 "/src/src/battle/stg_a.c"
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
# 1 "/src/src/battle/stg_a.c" 2
# 26 "/src/src/battle/stg_a.c"
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 27 "/src/src/battle/stg_a.c" 2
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
# 28 "/src/src/battle/stg_a.c" 2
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
# 29 "/src/src/battle/stg_a.c" 2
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
# 30 "/src/src/battle/stg_a.c" 2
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
# 31 "/src/src/battle/stg_a.c" 2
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
# 32 "/src/src/battle/stg_a.c" 2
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
# 33 "/src/src/battle/stg_a.c" 2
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
# 34 "/src/src/battle/stg_a.c" 2


extern f32 Port_WideFactor(void);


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


void StgOfsTable_Relocate(StgOfsTable *t) {
    s32 i;

    if (t->relocated == 0) {
        for (i = 0; i < t->count; i++) {
            t->entries[i] += (s32)t;
        }
        t->relocated = 1;
    }
}


s32 StgOfsTable_Get(StgOfsTable *t, s32 i) {
    if (i < t->count) {
        return t->entries[i];
    }
    return 0;
}


s32 StgOfsTable_GetCount(StgOfsTable *t) {
    return t->count;
}


void StgPathTable_Relocate(StgPathTable *t) {
    s32 i;
    StgPath * __ptr32 __uptr p;

    if (t->relocated == 0) {
        t->paths = (StgPath * __ptr32 __uptr )((s32)t->paths + (s32)t);
        p = t->paths;
        for (i = 0; i < t->count; i++, p++) {
            p->points += (s32)t;
        }
        t->relocated = 1;
    }
}


s32 BtlStage_IsReady(void) {
    if (gBtlStage == 0) {
        return 0;
    }
    if (Battle_GetWork()->flags & 0x2000) {
        return 0;
    }
    if (gBtlStage->flags & 1) {
        return 0;
    }
    return 1;
}


void BtlStage_Reset(void) {

    {extern void Port_TerrainReset(void);Port_TerrainReset();}

    gBtlStage->flags = 0;
    BtlStage_BindFile(gBtlStage);
    BtlStage_ResetObjs(0);
    StgModel_ResetAnims();
    StgRigid_Reset();
    StgAmb_Start();
}


void BtlStage_Init(BtlStage *stage, void *arg) {
    gBtlStage = stage;
    BtlStage_Relocate(arg);
    ColMesh_SetBase(arg);
    gBtlStage->flags = 0;
    BtlStage_BindFile(gBtlStage);
    StgModel_BindAnims();
    StgRigid_Init();
    BtlStage_Reset();
}


void BtlStage_Term(void) {

    {extern void Port_TerrainReset(void);Port_TerrainReset();}

    StgRigid_Term();
    gBtlStage = 0;
    StgAmb_Stop();
    StgModel_ClearAnims();
}


void StgDbg_SetState(s32 state) {
    gStgDbgState = state;
}


void StgDbg_Bind(void) {
    StgDbg_BindFile();
    StgFx_Reset();
}


void StgDbg_PickRandomPlace(Vec4 *pos, Vec4 *target) {
    s32 n = Port_Rand() % 6;

    Vec4_Copy(pos, &gStgDbgPlaces[n].pos);
    Vec4_Copy(target, &gStgDbgPlaces[n].target);
}


s32 StgDbg_GetState(void) {
    return gStgDbgState;
}


void StgDbg_ClearState(void) {
    gStgDbgState = 0;
}
# 248 "/src/src/battle/stg_a.c"
s32 BtlStage_FindZone(Vec4 *pos) {
    Vec4 min;
    Vec4 max;
    u32 i;
    StgZone * __ptr32 __uptr zones = gBtlStage->zones;

    for (i = 0; i < gBtlStage->zoneCount; i++) {
        if (!(min.x = (zones[i]).center.x - (zones[i]).half.x, min.z = (zones[i]).center.z - (zones[i]).half.z, max.x = (zones[i]).center.x + (zones[i]).half.x, max.z = (zones[i]).center.z + (zones[i]).half.z, max.x < (pos)->x || max.z < (pos)->z || (pos)->x < min.x || (pos)->z < min.z)) {
            return i;
        }
    }
    return -1;
}


f32 BtlStage_GetRadius(void) {
    StgBounds * __ptr32 __uptr b;

    if (!BtlStage_IsReady()) {
        return gStgLastRadius;
    }
    b = gBtlStage->bounds;
    gStgLastRadius = b->radius;
    return b->radius;
}


f32 BtlStage_GetInnerRadius(void) {
    StgBounds * __ptr32 __uptr b;

    if (!BtlStage_IsReady()) {
        return gStgLastRadius;
    }
    b = gBtlStage->bounds;
    gStgLastRadius = b->radius;
    return b->radius - 0xc80000p-17f;
}


f32 BtlStage_GetTop(void) {
    StgBounds * __ptr32 __uptr b;

    if (!BtlStage_IsReady()) {
        return gStgLastTop;
    }
    b = gBtlStage->bounds;
    gStgLastTop = b->top;
    return b->top;
}


f32 BtlStage_GetBottom(void) {
    StgBounds * __ptr32 __uptr b;

    if (!BtlStage_IsReady()) {
        return gStgLastBottom;
    }
    b = gBtlStage->bounds;
    gStgLastBottom = b->bottom;
    return b->bottom;
}


s32 BtlStage_FindZoneNear(s32 zone, Vec4 *pos) {
    Vec4 min;
    Vec4 max;
    StgZone * __ptr32 __uptr zones = gBtlStage->zones;
    s32 * __ptr32 __uptr near;
    s32 i;
    s32 r;

    if ((u32)zone < gBtlStage->zoneCount && zone >= 0) {
        if (!(min.x = (zones[zone]).center.x - (zones[zone]).half.x, min.z = (zones[zone]).center.z - (zones[zone]).half.z, max.x = (zones[zone]).center.x + (zones[zone]).half.x, max.z = (zones[zone]).center.z + (zones[zone]).half.z, max.x < (pos)->x || max.z < (pos)->z || (pos)->x < min.x || (pos)->z < min.z)) {
            return zone;
        }
        near = zones[zone].near;
        for (i = 0; i < zones[zone].nearCount; i++) {
            if (!(min.x = (zones[near[i]]).center.x - (zones[near[i]]).half.x, min.z = (zones[near[i]]).center.z - (zones[near[i]]).half.z, max.x = (zones[near[i]]).center.x + (zones[near[i]]).half.x, max.z = (zones[near[i]]).center.z + (zones[near[i]]).half.z, max.x < (pos)->x || max.z < (pos)->z || (pos)->x < min.x || (pos)->z < min.z)) {
                return near[i];
            }
        }
    }
    r = BtlStage_FindZone(pos);
    if (r == -1) {
        r = 0;
    }
    return r;
}


StgZone *BtlStage_GetZone(s32 zone) {
    return &gBtlStage->zones[zone];
}


void BtlStage_ClearZoneMarks(void) {
    u32 i;
    StgZone * __ptr32 __uptr zones = gBtlStage->zones;
    StgZone * __ptr32 __uptr z;

    for (i = 0; i < gBtlStage->zoneCount; i++) {
        z = &zones[i];
        z->mark = 0;
    }
}
# 380 "/src/src/battle/stg_a.c"
void StgFrustum_Build(StgView *view, StgFrustum *fr) {
    f32 k;
    f32 left, right, top, bottom;
    s32 i;

    memset(fr, 0, sizeof(StgFrustum));
    if ((f32)(view->x1 - view->x0) > 0x800000p-15f) {
        fr->plane[0].x = 0xd88000p-15f; fr->plane[0].y = 0x0p0f; fr->plane[0].z = 0x955555p-16f; fr->plane[0].w = 0x800000p-23f; fr->plane[1].x = (-0xd88000p-15f); fr->plane[1].y = 0x0p0f; fr->plane[1].z = 0x955555p-16f; fr->plane[1].w = 0x800000p-23f; fr->plane[2].x = 0x0p0f; fr->plane[2].y = 0xd88000p-15f; fr->plane[2].z = 0xe00000p-16f; fr->plane[2].w = 0x800000p-23f; fr->plane[3].x = 0x0p0f; fr->plane[3].y = (-0xd88000p-15f); fr->plane[3].z = 0xe00000p-16f; fr->plane[3].w = 0x800000p-23f; fr->plane[4].x = 0x0p0f; fr->plane[4].y = 0x0p0f; fr->plane[4].z = 0x800000p-23f; fr->plane[4].w = 0x800000p-23f;
    } else {
        fr->plane[0].x = 0xd88000p-15f; fr->plane[0].y = 0x0p0f; fr->plane[0].z = 0x955555p-15f; fr->plane[0].w = 0x800000p-23f; fr->plane[1].x = (-0xd88000p-15f); fr->plane[1].y = 0x0p0f; fr->plane[1].z = 0x955555p-15f; fr->plane[1].w = 0x800000p-23f; fr->plane[2].x = 0x0p0f; fr->plane[2].y = 0xd88000p-15f; fr->plane[2].z = 0xe00000p-16f; fr->plane[2].w = 0x800000p-23f; fr->plane[3].x = 0x0p0f; fr->plane[3].y = (-0xd88000p-15f); fr->plane[3].z = 0xe00000p-16f; fr->plane[3].w = 0x800000p-23f; fr->plane[4].x = 0x0p0f; fr->plane[4].y = 0x0p0f; fr->plane[4].z = 0x800000p-23f; fr->plane[4].w = 0x800000p-23f;
    }

    fr->plane[0].z *= Port_WideFactor();
    fr->plane[1].z *= Port_WideFactor();
    {





        extern s32 Port_QuadMode(void);
        if (Port_QuadMode()) {
            fr->plane[0].z *= 0xc00000p-22f;
            fr->plane[1].z *= 0xc00000p-22f;
            fr->plane[2].z *= 0x800000p-22f;
            fr->plane[3].z *= 0x800000p-22f;
        }
    }

    for (i = 0; i < 4; i++) {
        Vec3_Normalize(&fr->plane[i], &fr->plane[i]);
    }
    k = view->nearZ / view->screenDist;
    top = -k * (-0xe00000p-16f);
    bottom = -k * 0xe00000p-16f;
    if ((f32)(view->x1 - view->x0) > 0x800000p-15f) {
        right = k * 0x800000p-15f * 0x800000p-24f * 0x955555p-23f;
        left = k * (-0x955555p-16f);
    } else {
        right = k * 0x800000p-15f * 0x955555p-23f;
        left = k * (-0x955555p-15f);
    }

    right *= Port_WideFactor();
    left *= Port_WideFactor();
    {
        extern s32 Port_QuadMode(void);
        if (Port_QuadMode()) {
            right *= 0xc00000p-22f;
            left *= 0xc00000p-22f;
            top *= 0x800000p-22f;
            bottom *= 0x800000p-22f;
        }
    }

    k = 0x800000p-23f / (right - left);
    fr->proj.m[0][0] = (view->nearZ + view->nearZ) * k;
    fr->proj.m[1][0] = 0x0p0f;
    fr->proj.m[2][0] = (right + left) * k;
    fr->proj.m[3][0] = 0x0p0f;
    k = 0x800000p-23f / (top - bottom);
    fr->proj.m[0][1] = 0x0p0f;
    fr->proj.m[1][1] = (view->nearZ + view->nearZ) * k;
    fr->proj.m[2][1] = (top + bottom) * k;
    fr->proj.m[3][1] = 0x0p0f;
    fr->proj.m[0][2] = 0x0p0f;
    fr->proj.m[1][2] = 0x0p0f;
    k = 0x800000p-23f / (view->farZ - view->nearZ);
    fr->proj.m[2][2] = -view->nearZ * k;
    fr->proj.m[3][2] = -(view->farZ * view->nearZ) * k;
    fr->proj.m[0][3] = 0x0p0f;
    fr->proj.m[1][3] = 0x0p0f;
    fr->proj.m[2][3] = (-0x800000p-23f);
    fr->proj.m[3][3] = 0x0p0f;
    Mtx_Copy(&fr->view, &view->mtx);
}


s32 StgFrustum_TestBox(StgFrustum *fr, f32 x, f32 y, f32 z, f32 r) {
    Vec4 v;
    Vec4 p;
    s32 i, j, k;
    u64 any = 0;
    u64 all = -1;
    u64 code;
    u64 bit;

    for (i = 0; i < 2; i++) {
        for (j = 0; j < 2; j++) {
            for (k = 0; k < 2; k++) {
                code = 0;
                if (i == 0) {
                    p.x = x - r;
                } else {
                    p.x = x + r;
                }
                if (j == 0) {
                    p.y = y - r;
                } else {
                    p.y = y + r;
                }
                if (k == 0) {
                    p.z = z - r;
                } else {
                    p.z = z + r;
                }
                p.w = 0x800000p-23f;
                Mtx_MulVec4(&v, &fr->view, &p);
                p.w = 0x800000p-23f;
                Mtx_MulVec4(&p, &fr->proj, &v);
                Vec4_Div(&p, &p, p.w);
                if (p.x < (-0x800000p-23f)) {
                    code = 1;
                }
                bit = 2;
                if (p.x > 0x800000p-23f) {
                    code |= bit;
                }
                bit = 4;
                if (p.y < (-0x800000p-23f)) {
                    code |= bit;
                }
                bit = 8;
                if (p.y > 0x800000p-23f) {
                    code |= bit;
                }
                bit = 0x10;
                if (p.z < 0x0p0f) {
                    code |= bit;
                }
                bit = 0x20;
                if (p.z > 0x800000p-23f) {
                    code |= bit;
                }
                all &= code;
                any |= code;
            }
        }
    }
    if (any == 0) {
        return 0;
    }
    return all != 0 ? 2 : 1;
}
# 539 "/src/src/battle/stg_a.c"
s32 StgFrustum_TestPart(StgPart *part, StgFrustum *fr) {
    Vec4 v;
    Vec4 c;
    Vec4 t;
    Vec4 p;
    Vec4 * __ptr32 __uptr pl;
    StgNode * __ptr32 __uptr node;
    f32 dot;
    s32 in = 1;
    s32 cross = 0;

    c.x = part->x;
    c.y = part->y;
    c.z = part->z;
    c.w = 0x800000p-23f;
    node = part->node;
    if (node != 0) {
        s32 count = node->keyCount;
        StgKey * __ptr32 __uptr key = node->keys;

        if (count != 0) {
            c.x += key->x;
            c.y += key->y;
            c.z += key->z;
        }
    }
    Mtx_MulVec4(&v, &fr->view, &c);
    pl = &fr->plane[4];
    v.w = 0x800000p-23f;
    Vec4_Scale(&t, pl, part->radius);
    Vec4_Add(&t, &v, &t);
    if (Vec3_Dot(&t, pl) < 0x0p0f) {
        in = 0;
    } else {
        Mtx_MulVec4(&p, &fr->proj, &v);
        Vec4_Div(&p, &p, p.w);
        if ((-0x800000p-23f) <= p.x && p.x <= 0x800000p-23f && (-0x800000p-23f) <= p.y && p.y <= 0x800000p-23f) {
            goto end;
        }
        if ((-0x800000p-23f) <= p.x && p.x <= 0x800000p-23f) {
            if (p.y < (-0x800000p-23f)) {
                pl = (&fr->plane[3]); Vec4_Scale(&t, pl, part->radius); Vec4_Add(&t, &v, &t); dot = Vec3_Dot(&t, pl);
                if (dot < 0x0p0f) { in = 0; } else { cross = 1; };
            } else if (p.y > 0x800000p-23f) {
                pl = (&fr->plane[2]); Vec4_Scale(&t, pl, part->radius); Vec4_Add(&t, &v, &t); dot = Vec3_Dot(&t, pl);
                if (dot < 0x0p0f) { in = 0; } else { cross = 1; };
            }
        } else {
            if (p.x < (-0x800000p-23f)) {
                pl = (&fr->plane[1]); Vec4_Scale(&t, pl, part->radius); Vec4_Add(&t, &v, &t); dot = Vec3_Dot(&t, pl);
                if (dot < 0x0p0f) { in = 0; } else { cross = 1; };
            } else if (p.x > 0x800000p-23f) {
                Vec4_Scale(&t, &fr->plane[0], part->radius);
                Vec4_Add(&t, &v, &t);
                dot = Vec3_Dot(&t, &fr->plane[0]);
                if (dot < 0x0p0f) { in = 0; } else { cross = 1; };
            }
            if (cross == 1) {
                if (p.y < (-0x800000p-23f)) {
                    pl = (&fr->plane[3]); Vec4_Scale(&t, pl, part->radius); Vec4_Add(&t, &v, &t); dot = Vec3_Dot(&t, pl);
                    if (dot < 0x0p0f) {
                        in = 0;
                    }
                } else if (p.y > 0x800000p-23f) {
                    pl = (&fr->plane[2]); Vec4_Scale(&t, pl, part->radius); Vec4_Add(&t, &v, &t); dot = Vec3_Dot(&t, pl);
                    if (dot < 0x0p0f) {
                        in = 0;
                    }
                }
            }
        }
    }
end:
    return in ? cross : 2;
}


void StgDbg_FreeFile(void) {
    BattleRes * __ptr32 __uptr res;

    if (gStgDbgExternFile != 1) {
        res = ((BattleRes * __ptr32 __uptr )gCommonRes->unk20);
        if (res->stage != 0) {
            BtlStage_Term();
            Heap_Free(res->stage);
            res->stage = 0;
        }
    }
}

static inline void StgDbg_ResetOnce(void) {
    gStgDbgUnk = 0;
    StgDbg_ClearState();
}


void StgDbg_Reset(void) {
    StgDbg_ResetOnce();
    StgDbg_ResetOnce();
}


void StgDbg_Unload(void) {
    BattleRes * __ptr32 __uptr res = ((BattleRes * __ptr32 __uptr )gCommonRes->unk20);

    BtlStage_Term();
    if (gStgDbgExternFile == 1) {
        res->stage = 0;
        return;
    }
    if (res->stage != 0) {
        Heap_Free(res->stage);
        res->stage = 0;
    }
    StgDbg_ClearState();
    BtlStage_Term();
    StgDbg_ClearState();
}


s32 StgDbg_RequestFile(s32 arg, s32 id) {
    BattleRes * __ptr32 __uptr res = ((BattleRes * __ptr32 __uptr )gCommonRes->unk20);

    if (res->stage != 0) {
        Heap_Free(res->stage);
        res->stage = 0;
    }
    res->stage = File_Request(id, 0, arg != 0);
    gStgDbgExternFile = 0;
    return 1;
}


void StgDbg_BindFile(void) {
    StgModel_InitStage();
}


s32 StgNode_IsRigid(StgNode *node) {
    return node->keyCount == 1;
}


f32 Stg_FadeRatio(f32 a, f32 b) {
    f32 d = b - a;

    if (d < 0xf00000p-19f) {
        return d / 0xf00000p-19f;
    }
    return 0x800000p-23f;
}



f32 Stg_FadeByCamDist(Vec4 *pos, f32 value) {
    Vec4 d;
    StgView * __ptr32 __uptr view = gBtlCamView;
    f32 dist;
    f32 r;

    d.x = view->pos.x - pos->x;
    d.y = view->pos.y - pos->y;
    d.z = view->pos.z - pos->z;
    d.w = 0x800000p-23f;
    dist = Vec3_Length(&d) - view->nearZ;
    r = value;
    if (dist <= 0x0p0f) {
        return 0x0p0f;
    }
    if (dist > 0xc80000p-17f) {
        return r;
    }
    if (dist > 0x960000p-17f) {


        r = 0x0p0f;
        r = (dist - 0x960000p-17f) / 0xc80000p-19f * value;
    } else {
        r = 0x0p0f;
    }
    return r;
}


void StgPart_GetPos(StgPart *part, Vec4 *out) {
    Vec4_Copy(out, (Vec4 * __ptr32 __uptr )part->node->mtx.m[3]);
}


f32 Stg_WrapRange(f32 lo, f32 hi, f32 v) {
    if (v < lo) {
        while (lo > v) {
            v += hi - lo;
        }
    } else {
        while (hi < v) {
            v -= hi - lo;
        }
    }
    return v;
}
