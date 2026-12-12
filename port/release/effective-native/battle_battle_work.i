# 1 "/tmp/bt3/src/battle/battle_work.c"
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
# 1 "/tmp/bt3/src/battle/battle_work.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/tmp/bt3/src/battle/battle_work.c" 2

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
# 4 "/tmp/bt3/src/battle/battle_work.c" 2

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
# 7 "include/battle/battle_work.h" 2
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
# 6 "/tmp/bt3/src/battle/battle_work.c" 2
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
# 7 "/tmp/bt3/src/battle/battle_work.c" 2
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
# 8 "/tmp/bt3/src/battle/battle_work.c" 2
# 1 "include/sys/loading.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/loading.h" 2
# 32 "include/sys/loading.h"
typedef struct LoadSprite {
               s32 flags;
               s32 x0;
               s32 y0;
               s32 x1;
               s32 y1;
               s32 u0;
               s32 v0;
               s32 u1;
               s32 v1;
               s32 tex;
               s32 r;
               s32 g;
               s32 b;
               s32 a;
} LoadSprite;
# 56 "include/sys/loading.h"
typedef struct LoadRect {
               s32 x0;
               s32 y0;
               s32 x1;
               s32 y1;
} LoadRect;


typedef struct LoadPulse {
               s32 rect[4];
               f32 size;
               f32 angle;
               f32 amp;
               f32 speed;
} LoadPulse;






typedef union LoadScreen {
    struct {
                    s32 frames;
                    u32 timer;
                    u16 period;
                    u16 count;
                    s16 presses;
                    u16 frame;
                    u16 cycles;
                    u16 type;
                    s32 target;
                    void * __ptr32 __uptr res;
                    LoadSprite * __ptr32 __uptr sprites;
                    s32 items[30 * 3];
                    s32 flags;
                    LoadPulse pulse;
    };
    s32 words[0x1AC / 4];
} LoadScreen;


typedef struct Progress {
               s32 unk0[2];
               void * __ptr32 __uptr loadPack;
               void * __ptr32 __uptr loadRes;
               LoadSprite * __ptr32 __uptr loadSprites;
               s32 flags;
               s32 mode;
               s32 unk1C;
               s32 lastLoadType;
} Progress;

extern LoadScreen gLoadScreen;
extern Progress * __ptr32 __uptr gProgress;

void Load_RunBlocking(void);
void Load_BuildSprites(void);
void Load_InitScreen(void);
void Load_UpdateScreen(void);
void Load_ReadInput(void);
void Load_DrawScreen(void);
void Load_RunFileQueue(void);
# 9 "/tmp/bt3/src/battle/battle_work.c" 2
# 20 "/tmp/bt3/src/battle/battle_work.c"
extern void *memset(void *dst, s32 c, u32 n);

extern BattleWork gBattleWork;
extern s32 gBtlScriptCommands[];

extern s32 BtlObj_CreateChara(s32 id);
extern void BtlObj_Init(s32 arg);
extern void BtlObj_Term(void);
extern void Gsc_InitDefault(s32 *tbl);
extern void Gsc_Exit(void);
extern s32 Gsc_StartMain(s32 script);
extern void BtlScript_Init(void);
extern void BtlScript_Restart(void);
extern void BtlScript_Free(void);


BattleWork *Battle_GetWork(void) {
    return &gBattleWork;
}


void Battle_ClearWork(void) {
    ({ __auto_type __r2l1 = (sizeof(BattleWork)); __auto_type __r2l2 = (Battle_GetWork()); memset(__r2l2, 0, __r2l1); });
    BattleSetup_Clear();
    BattleResult_Clear();
    BtlEvent_ClearAll();
}


void Battle_ResetWork(void) {
    BattleEvents * __ptr32 __uptr ev;

    Adx_StopAll();
    Battle_GetWork()->flags = 0;
    BtlLoad_Reload();
    BattleReplay_ClearDataFlag();
    BattleResult_Clear();
    BtlEvent_Reset();

    Bgm_Play(((Battle_GetBgm()) >= 0x1A && (Battle_GetBgm()) < 0x1A + 256 ? 0xD48 + 73000 + ((Battle_GetBgm()) - 0x1A) : 0x10B16 + (Battle_GetBgm())));



    if (Battle_GetMode() == 1) {
        ev = Battle_GetEventWork();
        BtlScript_Restart();
        ev->unk4 = Gsc_StartMain(ev->script);
    }
}


void Battle_UpdateWork(void) {
    if (Battle_GetWork()->flags & 0x100) {
        return;
    }
    BattleResult_CountFrame();
    BtlEvent_Update();
}


BattleSetup *Battle_GetSetup(void) {
    return &Battle_GetWork()->setup;
}


BattleResult *Battle_GetResult(void) {
    return &Battle_GetWork()->result;
}


BattleEvents *Battle_GetEventWork(void) {
    return &Battle_GetWork()->events;
}


BattleMemberPool *Battle_GetWork5A8(void) {
    return &Battle_GetWork()->pool;
}


s32 Battle_Load(void) {

    extern unsigned Port_StoryPresentationClock(void);
    extern char *getenv(const char *);
    extern int printf(const char *,...);
    unsigned loadStart=Port_StoryPresentationClock();

    BtlObj_Init(1);
    Gsc_InitDefault(gBtlScriptCommands);
    BtlScript_Init();
    BtlLoad_PushInitialJob();

    extern void Load_RunBattleBlocking(void);
    Load_RunBattleBlocking();




    if(getenv("BT3_STORY_LOAD_TRACE"))({ __auto_type __r2l3 = (Port_StoryPresentationClock()-loadStart); __auto_type __r2l4 = ("story load resources complete %u ms\n"); printf(__r2l4, __r2l3); });

    ({ __auto_type __r2l5 = (BtlObj_CreateChara(BattleSide_GetModelSlot(0))); BattleSide_SetObjId(0, __r2l5); });
    ({ __auto_type __r2l6 = (BtlObj_CreateChara(BattleSide_GetModelSlot(1))); BattleSide_SetObjId(1, __r2l6); });

    {




        extern int gPortExtraSlot[], gPortExtraObj[], gPortExtraObjs;
        extern int Port_FightExtras(void);
        s32 k;

        for (k = 0; k < Port_FightExtras() && gPortExtraSlot[k] >= 0; k++) {
            gPortExtraObj[k] = BtlObj_CreateChara(gPortExtraSlot[k]);
            if (gPortExtraObj[k] != 2 + k) {
                break;
            }
            gPortExtraObjs = k + 1;
        }
    }

    return 1;
}


s32 Battle_Unload(void) {
    BtlObj_Term();
    BtlLoad_FreeAll();
    BtlScript_Free();
    Gsc_Exit();
    return 1;
}


# 1 "port/include/ultimate_deck.h" 1



enum UltimateDeckScreen {
    ULTIMATE_DECK_NONE,
    ULTIMATE_MISSION,
    ULTIMATE_SURVIVAL,
    ULTIMATE_SIM,
    ULTIMATE_DISC_RANK_RESULT,
    ULTIMATE_DISC_COURSE_RESULT,
    ULTIMATE_DISC_RANK,
    ULTIMATE_DISC_COURSES
};



typedef struct UltimateDeckList {
    int active;
    int selection;
    int item[5];
    int detail[5];
    int playerPlace;
    int phase, speech, rivalPlace, won, time[3], bestRank, foeCount, foes[8], foeCostumes[8];
} UltimateDeckList;

enum UltimateResultPhase {
    ULTIMATE_INTRO, ULTIMATE_COUNT, ULTIMATE_PAGES, ULTIMATE_PAY, ULTIMATE_REWARD,
    ULTIMATE_COMPLETE, ULTIMATE_CONTINUE, ULTIMATE_GAME_OVER, ULTIMATE_TRAIN,
    ULTIMATE_CLEAR, ULTIMATE_LEAVE
};

typedef struct UltimateResultView {
    int phase, outcome, speech, page, pages, count, rank, rankVisible, record;
    int total, convert, money, choice, place, time[3], foeCount, foes[8], costumes[8];
    int value[4], points[4];
    char title[96], reward[112], bonus[3][96];
} UltimateResultView;

typedef struct UltimateMatchRoster {
    int count, ids[8], costumes[8];
} UltimateMatchRoster;




int Port_UltimatePoolRoster(int *ids, int *costumes, int foughtOnly);
void Port_UltimateMatch(int mode, const UltimateMatchRoster *teams);
void Port_UltimateResult(const UltimateResultView *result);
void Port_UltimateDeckList(const UltimateDeckList *list);
void Port_UltimateDeckPublish(enum UltimateDeckScreen screen, int fade);
void Ui_UltimateDeckPresent(int sw, int sh, float aspect, int *x, int *y, int *w, int *h);
# 155 "/tmp/bt3/src/battle/battle_work.c" 2


int Port_UltimatePoolRoster(int *ids, int *costumes, int foughtOnly) {
    const BattleMemberPool * __ptr32 __uptr pool = Battle_GetWork5A8();
    int count = pool->count;
    int i;
    if (foughtOnly && pool->cur < count - 1)
        count = pool->cur + 1;
    if (count > 8)
        count = 8;
    for (i = 0; i < count; ++i) {
        ids[i] = pool->members[i].chara;
        costumes[i] = pool->members[i].costume;
    }
    return i;
}
