# 1 "/src/src/battle/view_b_c.c"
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
# 1 "/src/src/battle/view_b_c.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/battle/view_b_c.c" 2
# 1 "include/battle/view_b.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/view_b.h" 2
# 29 "include/battle/view_b.h"
typedef struct TextBoxDraw {
               s32 align;
               u16 * __ptr32 __uptr str;
               s32 x;
               s32 y;
               f32 scaleX;
               f32 scaleY;
               u8 color[4];
               u8 shadow[4];
               s32 clip[4];
               s32 noFlush;
               s32 spacingX;
               s32 spacingY;
} TextBoxDraw;

typedef struct TextBoxFull {
               s32 flags;
               void * __ptr32 __uptr text;
               s32 unk8;
               s32 x;
               s32 y;
               s32 lineY[5];
               s32 maxW;
               s32 maxH;
               u8 color[4];
               u8 shadow[4];
               s32 clip[4];
               s32 spacingX;
               s32 spacingY;
               TextBoxDraw draw;
} TextBoxFull;


typedef struct TextBoxClipProp {
               u8 unk0[0x38];
               f32 x;
               f32 unk3C[2];
               f32 y;
               f32 unk48[3];
               f32 mul[4];
               s16 add[4];
} TextBoxClipProp;

struct TextBox;
struct Flash;
struct FlashRef;

void TextBox_SetMaxWidth(struct TextBox *box, s32 w);
void TextBox_SetMaxHeight(struct TextBox *box, s32 h);
void TextBox_SetMaxSize(struct TextBox *box, s32 w, s32 h);
void TextBox_SetLineOffsets(struct TextBox *box, s32 y1, s32 y2, s32 y3, s32 y4, s32 y5);
void TextBox_SetSpacing(struct TextBox *box, s32 x, s32 y);
s32 TextBox_DrawClip(TextBoxDraw *draw, TextBoxClipProp *prop);
void TextBox_AttachLine(struct Flash *flash, struct FlashRef *ref, s32 x, s32 y, s32 line, struct TextBox *box);
void TextBox_AttachString(struct Flash *flash, struct FlashRef *ref, s32 x, s32 y, u16 *str, struct TextBox *box);
# 93 "include/battle/view_b.h"
typedef struct ChrTblEntry {
               s32 aiType;
               s32 unk4;
               u16 flags;
               u16 costumes;
               u16 cost;
               u16 baseLevel;
               s32 exp[7];
               u8 link[4];
               f32 targetY;
               f32 dist;
               u8 unk38[4];
} ChrTblEntry;
# 121 "include/battle/view_b.h"
typedef struct ItemTblEntry {
               u8 type;
               u8 unk1[2];
               u8 slots;
               u8 unk4[8];
               s16 stat[4];
               s32 flags;
               s32 ability[4];
} ItemTblEntry;


typedef struct ChrTblFile {
               u32 unk0;
               u32 charaOffset;
               u32 itemOffset;
} ChrTblFile;


typedef struct ItemSetStats {
               s32 stat[4];
               s32 aiType;
} ItemSetStats;

s32 ChrTbl_WrapCostume(s32 chara, s32 *costume);
s32 ChrTbl_GetCost(s32 chara);
s32 ChrTbl_GetLevel(s32 chara, s32 slot, s32 fromRec);
s32 ChrTbl_GetExp(s32 chara, s32 slot);
s32 ChrTbl_GetMaxExp(s32 chara);
s32 ItemSet_Fit(u16 *ids, ItemTblEntry *table, s32 capacity, s32 *used);
void ItemSet_GetBonus(u16 *ids, ItemTblEntry *table, s32 *out);
void ItemSet_GetStats(u16 *ids, s32 *stats, s32 *ability, s32 chara);
void ItemSet_GetStatsList(s32 *ids, s32 count, s32 *stats, s32 *ability);
s32 ItemTbl_CanEquip(s32 item, s32 chara, ItemTblEntry *table);
s32 ItemTbl_GetClass(s32 item, ItemTblEntry *table);






typedef struct LipSync {
               s32 active;
               u8 * __ptr32 __uptr keys;
               u16 index;
               u16 count;
               f32 time;
               f32 length;
} LipSync;




typedef struct LipPackEntry {
               u32 ofs[2];
} LipPackEntry;

typedef struct LipPack {
               u32 unk0;
               LipPackEntry line[1];
} LipPack;







typedef struct ProgressTeam {
               s32 unk0;
               s32 chara[2][5];
} ProgressTeam;


typedef struct MenuUtilProgress {
                u8 unk0[0x14];
                s32 flags;
                u8 unk18[0xC];
                s32 demoPick;
                u8 unk28[0x69C - 0x28];
                ProgressTeam team[7];
                u8 unk7D0[0x2C];
} MenuUtilProgress;
# 215 "include/battle/view_b.h"
void Voice_PlayWithSubtitle(LipPack *pack, s32 base, s32 line);
void Voice_StopWithLip(void);
void SndOpt_Apply(void);
void Progress_ClearTeams(void);
s32 ChrTbl_IsRelated(s32 a, s32 b);
s32 CpuLevel_FromSetting(u32 setting);
s32 CpuLevel_ToSetting(s32 level);
void Demo_SetupBattle(void);
s32 MenuUtil_ClassifyId(s32 id);
void Text_FindBullet(u8 *text, s32 line, u16 * __ptr32 __uptr *out);
void Text_PutNumber(u16 *dst, u32 value);
void LipSync_Start(u8 *data);
void LipSync_Update(void);
s32 LipSync_IsOpen(void);
void LipSync_Clear(void);
# 244 "include/battle/view_b.h"
struct ShenSeq;


typedef struct ShenSeq {
               s32 step;
               s32 seStep;
               void * __ptr32 __uptr cam;
               void * __ptr32 __uptr cams[2];
               s32 camIdx;
               s32 (* __ptr32 __uptr fn)(struct ShenSeq *seq);
               s32 state;
} ShenSeq;


typedef struct ShenActor {
               s32 unk0[2];
               s32 id;
               u8 * __ptr32 __uptr obj;
               s32 ramp[6];
} ShenActor;


typedef struct ShenJob {
               s32 unk0;
               s32 (* __ptr32 __uptr step)(struct ShenJob *job);
               s32 state;
} ShenJob;

typedef struct ShenScene {
               ShenJob job;
               ShenActor actor[2];
               ShenSeq seq;
               s32 dragon;
               f32 time;
               s32 frame;
} ShenScene;

s32 ShenScene_StepSeq(ShenSeq *seq);
s32 ShenScene_StepLoad(ShenJob *job);
void ShenScene_InitCams(ShenSeq *seq);
s32 ShenScene_NextCam(ShenSeq *seq);
s32 ShenScene_IsCamEnd(void);
s32 ShenScene_RunSeq(void);
void ShenScene_StartSeq(void);
void ShenScene_Nop(void);
s32 ShenScene_GetState(void);
void ShenScene_SetState(s32 state);
void ShenScene_Nop2(void);
s32 ShenScene_Update(void);
void ShenScene_Init(s32 dragon);
void ShenScene_Term(void);
# 3 "/src/src/battle/view_b_c.c" 2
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
# 4 "/src/src/battle/view_b_c.c" 2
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
# 5 "/src/src/battle/view_b_c.c" 2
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
# 6 "/src/src/battle/view_b_c.c" 2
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
# 7 "/src/src/battle/view_b_c.c" 2
# 1 "include/sys/mem_read.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/mem_read.h" 2



s32 Mem_LoadWord(const void *p);
f32 Mem_LoadFloat(const void *p);
u16 Mem_LoadHalf(const void *p);
s32 Mem_ReadS32(const void *p);
u32 Mem_ReadU32(const void *p);
f32 Mem_ReadF32(const void *p);
s32 Mem_ReadU16(const void *p);
s16 Mem_ReadS16(const void *p);
# 8 "/src/src/battle/view_b_c.c" 2
# 1 "include/sys/rand.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/rand.h" 2








void Rand_Seed(u32 seed);
void Rand_SeedByArray(u32 *key, s32 keyLen);
u32 Rand_Next(void);
void Rand_Init(void);
u32 Rand_Range(u32 n);
# 9 "/src/src/battle/view_b_c.c" 2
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
# 10 "/src/src/battle/view_b_c.c" 2
# 1 "include/sys/snd.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/snd.h" 2
# 26 "include/sys/snd.h"
enum {
    SND_RPC_INIT = 0x0,
    SND_RPC_TERM = 0x1,
    SND_RPC_RESET = 0x2,
    SND_RPC_SET_BANK = 0x3,
    SND_RPC_FREE_BANK = 0x4,
    SND_RPC_SET_MONO = 0x5,
    SND_RPC_SET_PAUSE = 0x6,
    SND_RPC_SET_VOLUME = 0x7,
    SND_RPC_CMD_8 = 0x8,
    SND_RPC_TICK = 0x9,
    SND_RPC_STOP_BANK = 0xA,
    SND_RPC_CMD_B = 0xB,
    SND_RPC_CMD_C = 0xC,
    SND_RPC_QUEUE = 0xD,
    SND_RPC_CMD_E = 0xE,
    SND_RPC_FIGHTERS = 0xF
};


enum {
    SND_CMD_PLAY = 0,
    SND_CMD_STOP_ID = 1,
    SND_CMD_STOP_HANDLE = 2
};


typedef struct SndCmd {
               u8 type;
               u8 loop;
               u16 handle;
               u8 bank;
               u8 id;
               u8 volume;
               u8 pan;
               s32 pitch;
} SndCmd;


typedef struct SndQueue {
                u32 count;
                SndCmd cmd[32];
} SndQueue;


typedef struct SndSifClient {
               void * __ptr32 __uptr pktAddr;
               u32 rpcId;
               s32 semaId;
               u32 mode;
               u32 command;
               void * __ptr32 __uptr buff;
               void * __ptr32 __uptr cbuff;
               void * __ptr32 __uptr endFunc;
               void * __ptr32 __uptr endParam;
               void * __ptr32 __uptr serve;
} SndSifClient;


typedef struct SndRpc {
               s32 reply[16];
               SndSifClient client;
               SndQueue queue;
} SndRpc;


typedef union SndRpcBuf {
    s32 w[0x62];
    s16 h[0xC4];
    SndQueue queue;
} SndRpcBuf;


typedef struct SndBankFile {
               u32 unk00;
               u32 bodyOfs;
               u32 hdOfs;
               u32 seqOfs;
               u32 endOfs;
} SndBankFile;


typedef struct SndBank {
               s32 spuAddr;
               void * __ptr32 __uptr seqIop;
               void * __ptr32 __uptr hdIop;
               void * __ptr32 __uptr body;
               void * __ptr32 __uptr hd;
               void * __ptr32 __uptr seq;
               s32 bodySize;
               s32 hdSize;
               s32 seqSize;
               s32 spuSize;
               s32 hdIopSize;
               s32 seqIopSize;
               s32 pending;
               s32 uploading;
               u8 vagMax;
               u8 loopBits[0x13];
} SndBank;


typedef struct SndMgr {
                SndBank bank[8];
                void * __ptr32 __uptr iopBuf;
                s32 spuMarkCount;
                s32 spuMark[16];
} SndMgr;


typedef struct SndVagParam {
               u32 vagOffset;
               u16 sampleRate;
               u8 loop;
               u8 pad;
} SndVagParam;

typedef struct SndVagInfoChunk {
               u32 creator;
               u32 type;
               u32 size;
               u32 maxNumber;
               u32 offset[1];
} SndVagInfoChunk;

extern SndRpc * __ptr32 __uptr gSndRpc;
extern SndMgr * __ptr32 __uptr gSndMgr;
extern SndRpcBuf gSndRpcBuf;
extern u16 gSndSerial;
extern s32 gSndBankVolume[8];

s32 Snd_RpcCall(s32 cmd, void *data, s32 size);
s32 Snd_RpcIsBusy(void);
void Snd_RpcInit(void);
void Snd_RpcTerm(void);
void Snd_RpcReset(void);
void Snd_RpcSetBank(s32 mask, s32 spuAddr, void *hdIop, void *seqIop);
void Snd_RpcFreeBank(s32 mask);
s32 Snd_QueuePlay(s32 mask, u32 id, u32 volume, u32 pan, s32 pitch, s32 loop);
void Snd_QueueStopId(s32 mask, u32 id);
void Snd_QueueStopHandle(s32 handle);
void Snd_RpcCmdB(s32 a, s32 b);
void Snd_RpcCmdC(s32 a);
void Snd_RpcFlush(void);
void Snd_RpcSetMono(s32 mono);
void Snd_RpcSetPause(s32 mask, s32 on);
void Snd_RpcStopBank(s32 mask);
void Snd_RpcSetVolume(s32 mask, s32 volume);
void Snd_RpcCmd8(s32 a);
void Snd_SpuTransfer(void *iopAddr, s32 spuAddr, s32 size);
s32 Snd_SpuTransferWait(void);
s32 Snd_SpuTransferCheck(void);
void Snd_RpcCmdE(void);
void Snd_RpcSetFighters(s32 count, s32 *ids);
s32 Snd_BankIndex(u32 mask);
s32 Snd_ScaleVolume(s32 bank, s32 volume);
s32 Snd_ScalePan(s32 pan);
s32 Snd_ScalePitch(s32 pitch);
void Snd_SetupBank(SndBank *bank, u32 mask, SndBankFile *file, s32 alloc);
void Snd_SendBank(SndBank *bank, s32 sync);
void Snd_Init(void);
void Snd_Term(void);
void Snd_Reset(void);
void Snd_Update(void);
void Snd_LoadBank(u32 mask, SndBankFile *file, s32 sync);
void Snd_ReloadBank(u32 mask, SndBankFile *file, s32 sync);
void Snd_LoadBankFile(u32 mask, s32 fileId);
void Snd_UnloadBank(u32 mask);
s32 Snd_IsUploadDone(void);
void Snd_PushSpuMark(void);
s32 Snd_PopSpuMark(void);
void Snd_SetStereo(s32 stereo);
void Snd_SetMasterVolume(s32 volume);
s32 Snd_PlaySe(u32 mask, s32 id);
s32 Snd_PlaySeEx(u32 mask, s32 id, s32 volume, s32 pan, s32 pitch);
void Snd_StopSe(u32 mask, s32 id);
void Snd_StopHandle(s32 handle);
void Snd_CmdB(s32 a, s32 b);
void Snd_CmdC(s32 a);
void Snd_SetPause(s32 mask, s32 on);
void Snd_StopBank(s32 mask);
void Snd_StopBankAndResume(s32 mask);
void Snd_Cmd8(s32 a);
s32 Snd_IsLoopSe(u32 mask, s32 id);
s32 Snd_GetVagMax(u32 mask);
s32 Snd_IsBankLoaded(u32 mask);
void Snd_CmdE(void);
void Snd_SendFighters(void);
SndVagInfoChunk *SndHd_GetVagInfo(u32 *head);
s32 SndHd_GetVagMax(SndBankFile *file);
void SndHd_GetLoopFlags(SndBankFile *file, u8 *flags);
void SndHd_GetLoopBits(SndBankFile *file, u8 *bits);
# 11 "/src/src/battle/view_b_c.c" 2
# 25 "/src/src/battle/view_b_c.c"
extern void *memset(void *dst, s32 c, u32 n);


s32 gLipSyncOpen = 0;
s32 gLipSyncWaiting = 0;

extern LipSync gLipSync;
extern MenuUtilProgress * __ptr32 __uptr gProgress;



void Voice_PlayWithSubtitle(LipPack *pack, s32 base, s32 line) {
    if (gSaveData->flags & 1) {
        Voice_Play(0, base + line + 0x55C, 0x80, 0);
        if (pack != 0) {
            LipSync_Start((u8 * __ptr32 __uptr )pack + ((((u32 * __ptr32 __uptr )pack)[line * 2 + 2] >> 2) << 2));
        }
    } else {
        Voice_Play(0, base + line, 0x80, 0);
        if (pack != 0) {
            LipSync_Start((u8 * __ptr32 __uptr )pack + ((((u32 * __ptr32 __uptr )pack)[line * 2 + 1] >> 2) << 2));
        }
    }
}


void Voice_StopWithLip(void) {
    Voice_Stop(0);
    LipSync_Clear();
}


void SndOpt_Apply(void) {
    Bgm_SetVolume(0x40);
    Snd_SetStereo(gSaveData->soundMode ^ 1);
}


void Progress_ClearTeams(void) {
    s32 i;
    s32 j;
    s32 k;

    memset(gProgress->team, 0, sizeof(gProgress->team));
    for (i = 0; i < 7; i++) {
        for (j = 0; j < 2; j++) {
            for (k = 0; k < 5; k++) {
                gProgress->team[i].chara[j][k] = 0xA4;
            }
        }
    }
}



s32 ChrTbl_IsRelated(s32 a, s32 b) {
    ChrTblFile * __ptr32 __uptr file;
    ChrTblEntry * __ptr32 __uptr table;
    s32 i;

    if (a == 0x4F || a == 0x6D || a == 0x80 || b == 0x4F || b == 0x6D ||
        b == 0x80) {
        return 0;
    }
    file = (ChrTblFile * __ptr32 __uptr )gCommonRes->data[2];
    table = (ChrTblEntry * __ptr32 __uptr )((u8 * __ptr32 __uptr )file + ((file->charaOffset >> 2) << 2));
    if (a == b) {
        return 1;
    }
    for (i = 0; i < 4; i++) {
        if (table[a].link[i] != 0xFF && table[a].link[i] == b) {
            return 1;
        }
        if (table[b].link[i] != 0xFF && table[b].link[i] == a) {
            return 1;
        }
    }
    return 0;
}


s32 CpuLevel_FromSetting(u32 setting) {
    s32 level = 0;

    switch (setting) {
    case 0:
        level = 0;
        break;
    case 1:
        level = 6;
        break;
    case 2:
        level = 13;
        break;
    case 3:
        level = 21;
        break;
    case 4:
        level = 29;
        break;
    }
    return level;
}


s32 CpuLevel_ToSetting(s32 level) {
    s32 setting = 0;

    switch (level) {
    case -1:
        setting = -1;
        break;
    case 0:
        setting = 0;
        break;
    case 6:
        setting = 1;
        break;
    case 13:
        setting = 2;
        break;
    case 21:
        setting = 3;
        break;
    case 29:
        setting = 4;
        break;
    }
    return setting;
}
# 166 "/src/src/battle/view_b_c.c"
void Demo_SetupBattle(void) {
    s32 chara[2];
    s32 costume[2];
    s32 bgm = 0;
    s32 stage = 0;
    s32 pick;
    s32 i;
    s32 size = sizeof(chara);

    memset(chara, 0, size);
    memset(costume, 0, size);
    do {
        pick = Rand_Range(9);
    } while (gProgress->demoPick == pick);
    gProgress->demoPick = pick;
    switch (pick) {
    case 0:
        chara[0] = 0xA; chara[1] = 0x93; stage = 0x1D; costume[0] = 0; costume[1] = 0; bgm = Rand_Range(9) + 8;
        break;
    case 1:
        chara[0] = 0x2A; chara[1] = 0x6C; stage = 6; costume[0] = 0; costume[1] = 0; bgm = Rand_Range(9) + 8;
        break;
    case 2:
        chara[0] = 0x19; chara[1] = 0x5C; stage = 2; costume[0] = 0; costume[1] = 0; bgm = Rand_Range(9) + 8;
        break;
    case 3:
        chara[0] = 0x27; chara[1] = 0x60; stage = 1; costume[0] = 0; costume[1] = 0; bgm = Rand_Range(9) + 8;
        break;
    case 4:
        chara[0] = 0x17; chara[1] = 0x6F; stage = 1; costume[0] = 0; costume[1] = 0; bgm = Rand_Range(9) + 8;
        break;
    case 5:
        chara[0] = 0x49; chara[1] = 0x5B; stage = 0x10; costume[0] = 0; costume[1] = 0; bgm = Rand_Range(9) + 8;
        break;
    case 6:
        chara[0] = 0; chara[1] = 0x1E; stage = 0x19; costume[0] = 0; costume[1] = 0; bgm = Rand_Range(9) + 8;
        break;
    case 7:
        chara[0] = 0x32; chara[1] = 0x72; stage = 5; costume[0] = 0; costume[1] = 0; bgm = Rand_Range(9) + 8;
        break;
    case 8:
        chara[0] = 5; chara[1] = 0x25; stage = 1; costume[0] = 0; costume[1] = 0; bgm = Rand_Range(9) + 8;
        break;
    }
    Battle_ClearWork();
    BattleSetup_SetRule(0, 7, bgm, 5, 4, stage, 0);
    BattleSetup_SetSide(0, 2, 0, 1, 1, 1, 0, 0);
    BattleSetup_SetSide(1, 2, 1, 1, 1, 1, 0, 0);
    for (i = 0; i < 2; i++) {
        ({ __auto_type __r2l1 = (0xc80000p-17f); __auto_type __r2l2 = (CpuLevel_FromSetting(2)); __auto_type __r2l3 = (costume[i]); __auto_type __r2l4 = (chara[i]); __auto_type __r2l5 = (i); BattleSetup_SetMember(__r2l5, 0, __r2l4, __r2l3, 0, __r2l2, __r2l1, 0); });
    }
    BattleSetup_Finish();
}


s32 MenuUtil_ClassifyId(s32 id) {
    if ((u32)(id - 20102) < 8 || (u32)(id - 20111) < 889) {
        return 0;
    }
    if (id == 20101 || (u32)(id - 23000) < 1000) {
        return 1;
    }
    if (id == 20110) {
        return 2;
    }
    if (id == 29000) {
        return 3;
    }
    if (id == 29001) {
        return 4;
    }
    if (id == 20100 || (u32)(id - 50000) < 10000) {
        return 5;
    }
    return id == 80430 ? 6 : 7;
}



void Text_FindBullet(u8 *text, s32 line, u16 * __ptr32 __uptr *out) {
    u16 * __ptr32 __uptr p;

    if (line < 0 || text == 0 || out == 0) {
        return;
    }
    p = (u16 * __ptr32 __uptr )(text + ((u32 * __ptr32 __uptr )text)[line + 1]);
    while (*p != 0) {
        if (*p == 0xCF25) {
            break;
        }
        p++;
    }
    if (*p == 0xCF25) {
        *out = p;
    }
}


void Text_PutNumber(u16 *dst, u32 value) {
    u16 digit[10] = {0x10FF, 0x11FF, 0x12FF, 0x13FF, 0x14FF, 0x15FF, 0x16FF, 0x17FF, 0x18FF, 0x19FF};
    s32 div[5] = {10000, 1000, 100, 10, 1};
    s32 i;
    u16 * __ptr32 __uptr p;

    if (dst != 0) {
        p = dst;
        if (value > 99999) {
            value = 99999;
        }
        for (i = 0; i < 5; i++) {
            *p = digit[(s32)(value / div[i]) % 10];
            value %= div[i];
            p++;
        }
    }
}


void LipSync_Start(u8 *data) {
    LipSync * __ptr32 __uptr lip = &gLipSync;
    s32 on = 1;

    memset(lip, 0, sizeof(LipSync));
    lip->index = 0;
    lip->active = on;
    lip->count = Mem_ReadS32(data + 8);
    data += 0x10;
    lip->keys = data;
    lip->time = 0x0p0f;
    data += lip->count * 4;
    lip->length = Mem_ReadU16(data - 4);
    gLipSyncOpen = 0;
    gLipSyncWaiting = on;
}



void LipSync_Update(void) {
    LipSync * __ptr32 __uptr lip;
    u16 i;
    s32 found;

    if (gProgress->flags & 0x100) {
        return;
    }
    gLipSyncOpen = 0;
    if (gLipSyncWaiting != 0) {
        if (Voice_GetStat(0) != 3) {
            return;
        }
        gLipSyncWaiting = 0;
    }
    if (gLipSync.active == 0) {
        return;
    }
    found = -1;
    for (i = gLipSync.index; i < gLipSync.count - 1; i++) {
        if ((f32)Mem_ReadU16(gLipSync.keys + i * 4) <= gLipSync.time) {
            if (gLipSync.time < (f32)Mem_ReadU16(gLipSync.keys + i * 4 + 4)) {
                found = i;
                gLipSync.index = found;
                break;
            }
        }
    }
    lip = &gLipSync;
    if (lip->time > lip->length || found == -1) {
        memset(lip, 0, sizeof(LipSync));
        return;
    }
    if (Mem_ReadU16(lip->keys + found * 4 + 2) != 0) {
        gLipSyncOpen = 1;
    }
    lip->time += 0x800000p-23f;
}


s32 LipSync_IsOpen(void) {
    return gLipSyncOpen;
}


void LipSync_Clear(void) {
    memset(&gLipSync, 0, sizeof(LipSync));
}
