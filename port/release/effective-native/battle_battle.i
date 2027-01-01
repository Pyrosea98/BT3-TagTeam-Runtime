# 1 "/src/src/battle/battle.c"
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
# 1 "/src/src/battle/battle.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/battle/battle.c" 2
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
# 3 "/src/src/battle/battle.c" 2
# 1 "include/sys/adx.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/adx.h" 2
# 1 "include/sys/file.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/file.h" 2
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
# 6 "include/sys/file.h" 2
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
# 4 "/src/src/battle/battle.c" 2
# 1 "include/sys/dma.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/dma.h" 2



typedef struct { u64 lo, hi; } __attribute__((aligned(16))) s128;
typedef struct { u64 lo, hi; } __attribute__((aligned(16))) u128;
# 74 "include/sys/dma.h"
extern volatile u32 *Port_DmaChcr(s32 channel);
# 105 "include/sys/dma.h"
typedef union GsQword {
    u128 q;
    u64 d[2];
    u32 w[4];
} GsQword;


typedef struct SifDmaData {
               void * __ptr32 __uptr data;
               void * __ptr32 __uptr addr;
               s32 size;
               s32 mode;
} SifDmaData;

void Dma_InitBuffers(void);
void Dma_AddData(void *src, s32 size);
void Dma_AddRef(void *addr, s32 size);
void Dma_AddNext(void *addr, u32 *retTag);
void Dma_Flush(void);
void *Dma_Alloc(s32 size);
u64 *Dma_BeginDirect(void);
void Dma_EndDirect(u64 *end);
void Dma_ResetBuffers(void);
s32 Dma_GetBufSize(void);
s32 Dma_GetUsedSize(void);
s32 Dma_GetFreeSize(void);
void Dma_LendBufferTails(u32 *tail0, u32 *tail1, s32 *size);
void Dma_ReclaimBufferTails(void);
void Dma_InitController(void);
void Dma_WaitCond(void);
void Dma_WaitVu1(void);
void Dma_SendVif1(u32 chain);
void Dma_SendVif1Sync(u32 chain);
void Dma_SendVif1Spr(u32 chain);
void Dma_SendVif1SprSync(u32 chain);
void Dma_SendGifChain(u32 chain);
void Dma_SendGifChainSync(u32 chain);
void Dma_SendGifNoWait(u32 addr, u32 qwc);
void Dma_SendGif(u32 addr, u32 qwc);
void Dma_WaitGif(void);
void Dma_SendToIop(void *iopAddr, void *data, s32 size);
void Dma_AddTexFlush(void);
void Dma_AddFrame(s32 fbp, s32 fbw, s32 fbmsk);
void Dma_AddClamp(s32 wms, s32 wmt, s32 minu, s32 maxu, s32 minv, s32 maxv);
void Dma_AddScissor(s32 x0, s32 x1, s32 y0, s32 y1);
void Dma_AddTex0(u64 tex0);
void Dma_AddTex1(u64 tex1);
void Dma_AddColClamp(u64 clamp);
void Dma_AddAlpha(u64 alpha);
void Dma_AddXyOffset(s32 x, s32 y);
void Dma_AddZbuf(s32 zbp, s32 zmsk);
void Dma_AddFba(s32 fba);
s32 Dma_Stub101870(void);
void Dma_AddFillRect(s32 x, s32 y, s32 w, s32 h, u32 rgba);
void Dma_PutTexStrips(GsQword * __ptr32 __uptr *pp, s32 x0, s32 y0, s32 x1, s32 y1, s32 xFrac, s32 yFrac, s32 u0, s32 v0, s32 u1, s32 v1,
                      s32 uFrac, s32 vFrac, u32 rgba, s32 blend);
# 5 "/src/src/battle/battle.c" 2
# 1 "include/sys/job.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/job.h" 2
# 1 "include/sys/queue.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/queue.h" 2


typedef struct QueueNode {
               struct QueueNode * __ptr32 __uptr next;
               void * __ptr32 __uptr value;
} QueueNode;


typedef struct Queue {
               s32 capacity;
               QueueNode * __ptr32 __uptr nodes;
               QueueNode * __ptr32 __uptr freeList;
               QueueNode * __ptr32 __uptr head;
               s32 used;
} Queue;

QueueNode *Queue_AllocNode(Queue *queue);
QueueNode *Queue_GetTail(Queue *queue);
void Queue_Init(Queue *queue, s32 capacity);
void Queue_Destroy(Queue *queue);
void Queue_Clear(Queue *queue);
void *Queue_Push(Queue *queue, void *value);
void *Queue_Peek(Queue *queue);
void *Queue_Pop(Queue *queue);
s32 Queue_Count(Queue *queue);
# 6 "include/sys/job.h" 2




typedef struct Job {
               s32 unk0;
               s32 (* __ptr32 __uptr step)(struct Job *job);
} Job;

extern Queue * __ptr32 __uptr gJobQueue;

void Job_Clear(void);
void Job_Init(void);
void Job_Destroy(void);
s32 Job_Run(void);
s32 Job_Push(Job *job);
s32 Job_GetCount(void);
# 6 "/src/src/battle/battle.c" 2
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
# 7 "/src/src/battle/battle.c" 2


extern int Port_FightVsyncs(void);
# 54 "/src/src/battle/battle.c"
extern s32 gBtlCamView;
extern s32 gBattleProf[];

extern void Gfx_BeginFrame(void);
extern void Gfx_EndFrame(s32 vsyncs);
extern void Snd_Update(void);
extern void Fade_Start(s32 idx, s32 dir, f32 seconds);
extern void Fade_ResetAll(void);
extern void Dbg_ProfMark(s32 *prof);
extern void Dbg_ProfColor(s32 *prof, u32 rgba);

extern void Battle_ResetWork(void);
extern void Battle_Load(void);
extern void Battle_Unload(void);
extern void Battle_UpdateWork(void);

extern void BtlChar_AllocAll(s32 sides);
extern void BtlChar_FreeAll(void);
extern void BtlChar_ResetAll(void);

extern void BtlCam_Init(void);
extern void BtlCam_Term(void);
extern void BtlCam_SelectView(s32 view);
extern void BtlCam_ApplyView(s32 setScissor);
extern void BtlCam_UpdateView(s32 view);
extern s32 BtlCam_UpdateOverride(void);

extern void BtlGame_Reset(void);
extern void BtlGame_Init(void);
extern void BtlGame_Term(void);
extern void BtlGame_PreUpdate(void);
extern s32 BtlGame_Update(void);
extern void BtlGame_Draw(void);

extern void Gfx_AddDefaultEnv(void);
extern void Gfx_MarkPass(s32 pass);
extern void Ot_Init(void);
extern void Ot_Term(void);
extern void Ot_Draw(void);
extern void BtlObjDraw_Draw(void);
extern void StgModel_InitStage(void);
extern void StgModel_Cull(s32 view);
extern void StgModel_Draw(s32 view);
extern void Snd_StopBankAndResume(s32 arg);
extern void Snd_SendFighters(void);
extern void BtlLoad_PollObjectRequest(void);
extern void BtlLoad_PollCharaRequest(void);
extern void BattleResult_Finish(void);
extern void BtlScene_Init(s32 arg);
extern void BtlScene_Term(void);
extern void BtlScene_Update(void);
extern void BtlScene_PostUpdate(void);
extern void BtlScene_Reset(s32 arg);
extern void BtlScene_Draw(s32 first);
extern void BtlScene_SetSingleView(s32 singleView);
extern void BtlScene_CheckStageChange(void);
extern void EftDet_Update(void);
extern void StgNav_Term(void);
extern void StgNav_Init(void);
extern void BtlAiMgr_Init(void);
extern void BtlAiMgr_Term(void);
extern void BtlAiMgr_Update(void);
extern void BtlChars_SampleInput(void);
extern void BtlChars_CheckStart(void);
extern void BtlChars_UpdateInput(void);
extern void BtlChars_UpdateMain(void);
extern void BtlChars_PostScene(void);
extern void BtlChars_EndFrame(void);
extern void Font_FlushAll(void);
extern void FontIcon_Stub23D1E0(void);
extern void BtlStage_Reset(void);
extern void BtlStage_Term(void);
extern void BtlStage_Update(void);
extern void StgFx_Reset(void);
extern void StgFx_Init(void);
extern void StgFx_Term(void);
extern void StgFx_DrawPre(void);
extern void StgFx_DrawNop(void);
extern void StgFx_DrawPost(void);
extern void StgFx_DrawOverlay(void);
extern void BtlObj_UpdateAll(void);
extern void BtlObj_UpdateVisibility(s32 view);
extern void BtlObj_FinishVisibility(s32 split);
extern void Gsc_Update(void);
extern void BtlScript_Update(void);


extern int Port_HeapCheck(const char *where);




s32 Battle_Restart(void) {

    extern void PortPanels_SetSceneVisible(int);
    PortPanels_SetSceneVisible(0);

    {extern void Port_Fx_Clear(void);Port_Fx_Clear();}

    Snd_StopBankAndResume(0x3C);
    Port_HeapCheck("after Snd_StopBankAndResume");
    Battle_ResetWork();
    Port_HeapCheck("after Battle_ResetWork");
    BtlScene_Reset(0);
    Port_HeapCheck("after BtlScene_Reset");
    StgFx_Reset();
    Port_HeapCheck("after StgFx_Reset");
    BtlGame_Reset();
    Port_HeapCheck("after BtlGame_Reset");
    BtlStage_Reset();
    Port_HeapCheck("after BtlStage_Reset");
    BtlChar_ResetAll();
    Port_HeapCheck("after BtlChar_ResetAll");
    Fade_ResetAll();
    Port_HeapCheck("after Fade_ResetAll");
    Fade_Start(0, 1, 0x800000p-23f);
    Port_HeapCheck("after Fade_Start");

    PortPanels_SetSceneVisible(1);

    return 0;
}


s32 Battle_Init(void) {
    Battle_Load();
    Port_HeapCheck("after Battle_Load");
    StgFx_Init();
    Port_HeapCheck("after StgFx_Init");
    StgModel_InitStage();
    Port_HeapCheck("after StgModel_InitStage");

    Port_HeapCheck("before BtlChar_AllocAll");
    {
        extern int gPortExtraObjs;
        BtlChar_AllocAll(2 + gPortExtraObjs);
    }




    BtlAiMgr_Init();
    Port_HeapCheck("after BtlAiMgr_Init");
    BtlCam_Init();
    Port_HeapCheck("after BtlCam_Init");
    StgNav_Init();
    Port_HeapCheck("after StgNav_Init");
    BtlGame_Init();
    Port_HeapCheck("after BtlGame_Init");
    Ot_Init();
    Port_HeapCheck("after Ot_Init");
    BtlScene_Init(0);
    Port_HeapCheck("after BtlScene_Init");
    Battle_Restart();
    Port_HeapCheck("after Battle_Restart");
    return 0;
}


s32 Battle_Term(void) {
    BattleResult_Finish();

    {extern void Port_Fx_Clear(void);Port_Fx_Clear();}

    Adx_StopAll();
    BtlChar_FreeAll();
    BtlCam_Term();
    BtlScene_Term();
    Ot_Term();
    StgFx_Term();
    BtlStage_Term();
    BtlAiMgr_Term();
    StgNav_Term();
    BtlGame_Term();
    Battle_Unload();
    Fade_ResetAll();
    Dma_ResetBuffers();
    Job_Clear();
    return 0;
}


s32 Battle_Update(void) {
    s32 i;
    s32 singleView;

    BtlChars_UpdateInput();

    Port_HeapCheck("update: after BtlChars_UpdateInput");
    BtlChars_UpdateMain();
    Port_HeapCheck("update: after BtlChars_UpdateMain");
    {extern int TimeWorld(void);extern void EftHit_BeginFrame(void),EftCam_Update(void);
    extern int TimeCastOwner(void);extern void TimeFxDrawStep(void),TimeCastTest(int);if(TimeWorld()&&TimeCastOwner()<0){EftHit_BeginFrame();EftCam_Update();TimeFxDrawStep();}
    else {
    BtlScene_Update();
    Port_HeapCheck("update: after BtlScene_Update");
    TimeCastTest(1);    EftDet_Update();TimeCastTest(0);
    Port_HeapCheck("update: after EftDet_Update");
    BtlScene_PostUpdate();
    Port_HeapCheck("update: after BtlScene_PostUpdate");
    }}
    BtlChars_PostScene();
    Port_HeapCheck("update: after BtlChars_PostScene");
    BtlScene_CheckStageChange();
    Port_HeapCheck("update: after BtlScene_CheckStageChange");
    BtlLoad_PollCharaRequest();
    Port_HeapCheck("update: after BtlLoad_PollCharaRequest");
    BtlLoad_PollObjectRequest();
    Port_HeapCheck("update: after BtlLoad_PollObjectRequest");
    BtlStage_Update();
    Port_HeapCheck("update: after BtlStage_Update");
    BtlCam_SelectView(0);
    Port_HeapCheck("update: after BtlCam_SelectView");
    BtlCam_UpdateView(0);
    Port_HeapCheck("update: after BtlCam_UpdateView");
    BtlCam_SelectView(1);
    Port_HeapCheck("update: after BtlCam_SelectView");
    BtlCam_UpdateView(1);
    Port_HeapCheck("update: after BtlCam_UpdateView");
    singleView = BtlCam_UpdateOverride();
    BtlChars_EndFrame();
    Port_HeapCheck("update: after BtlChars_EndFrame");
    BtlObj_UpdateAll();

    {extern void Port_StoryFinalizeGeometry(void);Port_StoryFinalizeGeometry();}


    {extern void Port_ExtraConsumedUpdate(void);Port_ExtraConsumedUpdate();}

    Port_HeapCheck("update: after BtlObj_UpdateAll");
    if (Battle_IsSplitScreen() && !singleView) {
        for (i = 0; i < 2; i++) {
            BtlCam_SelectView(i);
            Port_HeapCheck("update: after BtlCam_SelectView");
            BtlCam_ApplyView(0);
            Port_HeapCheck("update: after BtlCam_ApplyView");
            BtlObj_UpdateVisibility(i);
            Port_HeapCheck("update: after BtlObj_UpdateVisibility");
        }
        BtlObj_FinishVisibility(1);
        Port_HeapCheck("update: after BtlObj_FinishVisibility");
    } else {
        BtlObj_UpdateVisibility(0);
        Port_HeapCheck("update: after BtlObj_UpdateVisibility");
        BtlObj_FinishVisibility(0);
        Port_HeapCheck("update: after BtlObj_FinishVisibility");
    }
    BtlScene_SetSingleView(singleView);
    Port_HeapCheck("update: after BtlScene_SetSingleView");



    {
        extern void Port_Fx_Tick(void);
        extern void Port_BloodProgressTick(void);
        if (!(Battle_GetWork()->flags & 0x100)) {
            Port_Fx_Tick();
            Port_BloodProgressTick();
        }
    }

    return singleView == 0;
}


s32 Battle_Draw(void) {
    s32 * __ptr32 __uptr prof = gBattleProf;
    s32 view = gBtlCamView;

    Dbg_ProfMark(prof);
    Gfx_MarkPass(1);

    {extern void Port_ModHudCaptureView(s32,s32);Port_ModHudCaptureView(0,1);}

    StgModel_Cull(view);
    StgModel_Draw(view);
    Dbg_ProfColor(prof, 0x80FF4040);
    Dbg_ProfMark(prof);
    Gfx_MarkPass(3);
    StgFx_DrawPre();
    Dbg_ProfColor(prof, 0x80FFFFFF);
    Dbg_ProfMark(prof);
    Gfx_MarkPass(2);
    BtlObjDraw_Draw();
    Dbg_ProfColor(prof, 0x8040FF40);
    Dbg_ProfMark(prof);
    Gfx_MarkPass(3);
    StgFx_DrawNop();
    Dbg_ProfColor(prof, 0x80FFFFFF);
    Dbg_ProfMark(prof);
    Gfx_MarkPass(4);
    Gfx_AddDefaultEnv();
    BtlScene_Draw(1);
    Ot_Draw();
    Dbg_ProfColor(prof, 0x804040FF);
    Dbg_ProfMark(prof);
    Gfx_MarkPass(3);
    StgFx_DrawPost();
    Dbg_ProfColor(prof, 0x80FFFFFF);
    Dbg_ProfMark(prof);
    Gfx_MarkPass(0);
    BtlGame_Draw();
    Dbg_ProfColor(prof, 0x80FF40FF);
    Dbg_ProfMark(prof);
    Gfx_MarkPass(0);
    Font_FlushAll();
    FontIcon_Stub23D1E0();
    Dbg_ProfColor(prof, 0x80FF40FF);
    Dbg_ProfMark(prof);
    Gfx_MarkPass(3);
    StgFx_DrawOverlay();
    Dbg_ProfColor(prof, 0x80FFFFFF);
    Gfx_MarkPass(0);
    return 0;
}







static void Port_DrawQuad(void) {
    extern void Port_QuadViews(s32 pass);
    extern void Port_QuadCams(s32 pass);
    extern s32 Port_QuadPassViews(s32 pass);
    s32 pass, i;

    Dbg_ProfMark(gBattleProf);
    Gfx_MarkPass(1);
    for (pass = 0; pass < 2; pass++) {
        Port_QuadCams(pass);
        for (i = 0; i < Port_QuadPassViews(pass); i++) {
            BtlCam_SelectView(i);
            BtlCam_ApplyView(1);
            {extern void Port_ModHudCaptureView(s32,s32);extern s32 Port_HudPartCount(void);({ __auto_type __r2l1 = (Port_HudPartCount()); __auto_type __r2l2 = (pass*2+i); Port_ModHudCaptureView(__r2l2, __r2l1); });}
            StgModel_Cull(gBtlCamView);
            StgModel_Draw(gBtlCamView);
        }
    }
    Port_QuadCams(0);
    Dbg_ProfColor(gBattleProf, 0x80FF4040);
    Dbg_ProfMark(gBattleProf);
    Gfx_MarkPass(3);
    StgFx_DrawPre();
    Dbg_ProfColor(gBattleProf, 0x80FFFFFF);
    Dbg_ProfMark(gBattleProf);
    Gfx_MarkPass(2);
    BtlObjDraw_Draw();
    Port_QuadViews(1);
    BtlObjDraw_Draw();
    Dbg_ProfColor(gBattleProf, 0x8040FF40);
    Dbg_ProfMark(gBattleProf);
    Gfx_MarkPass(3);
    StgFx_DrawNop();
    Dbg_ProfColor(gBattleProf, 0x80FFFFFF);
    Dbg_ProfMark(gBattleProf);
    Gfx_MarkPass(4);
    Gfx_AddDefaultEnv();
    for (pass = 0; pass < 2; pass++) {
        Port_QuadCams(pass);
        for (i = 0; i < Port_QuadPassViews(pass); i++) {
            BtlCam_SelectView(i);
            BtlCam_ApplyView(1);
            BtlScene_Draw(i == 0 && pass == 0);
            Ot_Draw();
        }
    }
    Port_QuadViews(0);
    Dbg_ProfColor(gBattleProf, 0x804040FF);
    Dbg_ProfMark(gBattleProf);
    Gfx_MarkPass(3);
    StgFx_DrawPost();
    Dbg_ProfColor(gBattleProf, 0x80FFFFFF);
    Dbg_ProfMark(gBattleProf);
    Gfx_MarkPass(0);
    BtlGame_Draw();
    Dbg_ProfColor(gBattleProf, 0x80FF40FF);
    Dbg_ProfMark(gBattleProf);
    Gfx_MarkPass(0);
    Font_FlushAll();
    FontIcon_Stub23D1E0();
    Dbg_ProfColor(gBattleProf, 0x80FF40FF);
    Dbg_ProfMark(gBattleProf);
    Gfx_MarkPass(3);
    StgFx_DrawOverlay();
    Dbg_ProfColor(gBattleProf, 0x80FFFFFF);
    Gfx_MarkPass(0);
}



s32 Battle_DrawSplit(void) {
    s32 i;


    {
        extern s32 Port_QuadMode(void);
        if (Port_QuadMode()) {
            Port_DrawQuad();
            return 0;
        }
    }


    Dbg_ProfMark(gBattleProf);
    Gfx_MarkPass(1);
    for (i = 0; i < 2; i++) {
        BtlCam_SelectView(i);
        BtlCam_ApplyView(1);

        {extern void Port_ModHudCaptureView(s32,s32);Port_ModHudCaptureView(i,2);}

        StgModel_Cull(gBtlCamView);
        StgModel_Draw(gBtlCamView);
    }
    Dbg_ProfColor(gBattleProf, 0x80FF4040);
    Dbg_ProfMark(gBattleProf);
    Gfx_MarkPass(3);
    StgFx_DrawPre();
    Dbg_ProfColor(gBattleProf, 0x80FFFFFF);
    Dbg_ProfMark(gBattleProf);
    Gfx_MarkPass(2);
    BtlObjDraw_Draw();
    Dbg_ProfColor(gBattleProf, 0x8040FF40);
    Dbg_ProfMark(gBattleProf);
    Gfx_MarkPass(3);
    StgFx_DrawNop();
    Dbg_ProfColor(gBattleProf, 0x80FFFFFF);
    Dbg_ProfMark(gBattleProf);
    Gfx_MarkPass(4);
    Gfx_AddDefaultEnv();
    for (i = 0; i < 2; i++) {
        BtlCam_SelectView(i);
        BtlCam_ApplyView(1);
        BtlScene_Draw(i == 0);
        Ot_Draw();
    }
    Dbg_ProfColor(gBattleProf, 0x804040FF);
    Dbg_ProfMark(gBattleProf);
    Gfx_MarkPass(3);
    StgFx_DrawPost();
    Dbg_ProfColor(gBattleProf, 0x80FFFFFF);
    Dbg_ProfMark(gBattleProf);
    Gfx_MarkPass(0);
    BtlGame_Draw();
    Dbg_ProfColor(gBattleProf, 0x80FF40FF);
    Dbg_ProfMark(gBattleProf);
    Gfx_MarkPass(0);
    Font_FlushAll();
    FontIcon_Stub23D1E0();
    Dbg_ProfColor(gBattleProf, 0x80FF40FF);
    Dbg_ProfMark(gBattleProf);
    Gfx_MarkPass(3);
    StgFx_DrawOverlay();
    Dbg_ProfColor(gBattleProf, 0x80FFFFFF);
    Gfx_MarkPass(0);
    return 0;
}


void Battle_Loop(void) {
    s32 draw;
    s32 done;

    do {
        if (Battle_GetWork()->flags & 0x8000) {
            Battle_Restart();
            Battle_GetWork()->flags &= ~0x8000;
        }
        Job_Run();
        Gfx_BeginFrame();
        if (!(Battle_GetWork()->flags & 0x100)) {
            Gsc_Update();
            BtlScript_Update();
        }
        BtlChars_CheckStart();
        Pad_Update();
        Snd_Update();
        Snd_SendFighters();
        BtlGame_PreUpdate();
        Battle_UpdateWork();
        BtlAiMgr_Update();
        BtlChars_SampleInput();
        draw = Battle_Update();
        done = BtlGame_Update();
        if (Battle_IsSplitScreen() && draw) {
            Battle_DrawSplit();
        } else {
            Battle_Draw();
        }

        {extern void TimePaint(void);TimePaint();}
        Gfx_EndFrame(Port_FightVsyncs());



        Dma_Flush();
    } while (!done);
}


s32 Battle_Main(void) {

    extern void PortPanels_SetSceneVisible(int);
    PortPanels_SetSceneVisible(0);

    Battle_GetWork()->running = 1;

    {extern void Port_ModHudResetViews(void),Port_Beta8ChargeReset(void);Port_ModHudResetViews();Port_Beta8ChargeReset();}

    extern void Port_TourBattleInput(int);
    Port_TourBattleInput(1);
    extern void Port_LowUsage(int);
    Port_LowUsage(0);
    Battle_Init();

    {extern void PortInput_KeyboardContext(u32);extern int Port_LocalPlayers(void);
     s32 n=Battle_IsSplitScreen()?Port_LocalPlayers():1;if(n<1)n=1;if(n>4)n=4;
     PortInput_KeyboardContext((1u<<n)-1);}

    Battle_Loop();
    Port_TourBattleInput(0);

    {extern void PortInput_KeyboardContext(u32);PortInput_KeyboardContext(0);}


    PortPanels_SetSceneVisible(0);

    Battle_Term();
    extern void Port_BattleTextRelease(void);
    Port_BattleTextRelease();
    extern void Port_FileCacheBattleEnd(void);
    Port_FileCacheBattleEnd();
    Port_LowUsage(1);
    Battle_GetWork()->running = 0;
    return 1;
}
