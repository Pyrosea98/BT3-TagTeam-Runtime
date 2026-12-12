# 1 "/src/src/sys/movie.c"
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
# 1 "/src/src/sys/movie.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/sys/movie.c" 2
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
# 3 "/src/src/sys/movie.c" 2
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
# 4 "/src/src/sys/movie.c" 2
# 1 "include/sys/fade.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/fade.h" 2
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
# 6 "include/sys/fade.h" 2
# 47 "include/sys/fade.h"
typedef Ramp FadeRamp;


typedef struct Fade {
               f32 color[4];
               f32 from[4];
               f32 to[4];
               f32 delta[4];
               FadeRamp ramp;
               s32 flags;
               s32 unk5C;
} Fade;


typedef struct FadeColors {
               f32 clear[4];
               f32 opaque[4];
} FadeColors;

extern Fade gFade[3];
extern FadeColors gFadeColors[3];

void Fade_DrawRect(Fade *fade);
void FadeSlot_Reset(Fade *fade);
void FadeSlot_SetPause(Fade *fade, s32 pause);
void FadeSlot_CalcColor(Fade *fade);
s32 FadeSlot_IsPaused(Fade *fade);
s32 FadeSlot_IsActive(Fade *fade);
s32 FadeSlot_IsDone(Fade *fade);
void FadeSlot_Update(Fade *fade);
void FadeSlot_Draw(Fade *fade);
void Fade_Init(void);
void Fade_Term(void);
void Fade_ResetAll(void);
void Fade_Reset(s32 idx);
void Fade_PauseAll(s32 pause);
void Fade_Pause(s32 idx, s32 pause);
s32 Fade_IsPaused(s32 idx);
s32 Fade_IsActive(s32 idx);
s32 Fade_IsDone(s32 idx);
void Fade_Start(s32 idx, s32 dir, f32 seconds);
void Fade_UpdateAll(void);
void Fade_DrawScreen(void);
void Fade_DrawSlot2(void);
# 5 "/src/src/sys/movie.c" 2

# 1 "include/sys/gfx.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/gfx.h" 2
# 33 "include/sys/gfx.h"
typedef struct sceGsDispEnv {
               u64 pmode;
               u64 smode2;
               u64 dispfb;
               u64 display;
               u64 bgcolor;
} sceGsDispEnv;

typedef struct sceGsDrawEnv1 {
               u64 frame1;
               u64 frame1addr;
               u64 zbuf1;
               u64 zbuf1addr;
               u64 xyoffset1;
               u64 xyoffset1addr;
               u64 scissor1;
               u64 scissor1addr;
               u64 prmodecont;
               u64 prmodecontaddr;
               u64 colclamp;
               u64 colclampaddr;
               u64 dthe;
               u64 dtheaddr;
               u64 test1;
               u64 test1addr;
} sceGsDrawEnv1;


typedef struct sceGsClear {
               u64 testa;
               u64 testaaddr;
               u64 prim;
               u64 primaddr;
               u64 rgbaq;
               u64 rgbaqaddr;
               u64 xyz2a;
               u64 xyz2aaddr;
               u64 xyz2b;
               u64 xyz2baddr;
               u64 testb;
               u64 testbaddr;
} sceGsClear;


typedef struct sceGsDBuff {
                sceGsDispEnv disp[2];
                u64 giftag0[2];
                sceGsDrawEnv1 draw0;
                sceGsClear clear0;
                u64 giftag1[2];
                sceGsDrawEnv1 draw1;
                sceGsClear clear1;
} sceGsDBuff;


typedef struct Gfx {
                sceGsDBuff db;
                s32 field;

                s32 frame;
                u8 unk238[0x18];
} Gfx;

extern Gfx gGfx;
# 105 "include/sys/gfx.h"
void sceGsResetGraph(s16 mode, s16 inter, s16 omode, s16 ffmode);
void sceGsResetPath(void);
s32 sceGsSetDefDBuff(sceGsDBuff *db, s16 psm, s16 w, s16 h, s16 ztest, s16 zpsm, s16 clear);
void sceGsSwapDBuff(sceGsDBuff *db, s32 id);
s32 sceGsSyncV(s32 mode);
s32 sceGsSyncPath(s32 mode, u16 timeout);
s32 sceGsPutDrawEnv(u64 *giftag);

void Gfx_InitDrawEnv(void);
void Gfx_SyncField(void);
void Gfx_SetDisplayRegs(s32 field, s32 blend);
void Gfx_Init(void);
void Gfx_BeginFrame(void);
void Gfx_EndFrame(s32 vsyncs);
s32 Gfx_Stub102118(void);
void Gfx_ClearScreen(s32 fbmsk, u32 rgba);
void Gfx_AddDefaultEnv(void);
void Gfx_PutDefaultEnv(GsQword * __ptr32 __uptr *pp);
void Gfx_Stub102438(void);
void Gfx_Stub102440(void);
void Gfx_MarkPass(s32 pass);
void Gfx_Stub102450(void);
# 7 "/src/src/sys/movie.c" 2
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
# 8 "/src/src/sys/movie.c" 2
# 1 "include/sys/movie.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/movie.h" 2
# 56 "include/sys/movie.h"
typedef struct sceMpeg {
               s32 width;
               s32 height;
               s32 frameCount;
               s64 pts;
               s64 dts;
               u64 flags;
               s64 pts2nd;
               s64 dts2nd;
               u64 flags2nd;
               void * __ptr32 __uptr sys;
} sceMpeg;


typedef struct sceMpegCbDataStr {
               s32 type;
               u8 * __ptr32 __uptr header;
               u8 * __ptr32 __uptr data;
               u32 len;
               s64 pts;
               s64 dts;
} sceMpegCbDataStr;

typedef s32 (* __ptr32 __uptr sceMpegCallback)(sceMpeg *mp, void *cbData, void *anyData);
# 89 "include/sys/movie.h"
typedef struct MovieBuf {
               u8 * __ptr32 __uptr data;
               s32 used;
               s32 startSct;
               s32 sectors;
               s32 bytes;
               s32 pos;
               s32 seq;
} MovieBuf;


typedef struct Movie {
               ADXF adxf;
               ADXT_HN adxt;
               s32 audioOn;
               s32 unkC;
               sceMpeg mpeg;
               MovieBuf buf[4];
               s32 unkC8;
               s32 seq;
               u8 * __ptr32 __uptr rgb;
               s32 rgbSize;
               u32 * __ptr32 __uptr tags[2];
               s32 tagSize;
               u8 * __ptr32 __uptr work;
               s32 workSize;
               u8 * __ptr32 __uptr es;
               s32 esSize;
               s32 unkF4;
} Movie;

extern Movie * __ptr32 __uptr gMovie;

void MovieTag_BuildImage(u32 *tags, u8 *image, s32 x, s32 y, s32 w, s32 h);
void MovieTag_BuildFill(u32 *tags, u8 *image, s32 x, s32 y, s32 w, s32 h);
void MovieTag_BuildBlocks(u32 *tags, u8 *image, s32 step, s32 x, s32 y, s32 w, s32 h);
void MovieTag_SetDmaTag(u64 *p, s32 spr, s32 addr, s32 irq, s32 id, s32 pce, s32 qwc);
void MovieTag_SetGifTag(u32 *p, u64 regs, s32 nreg, s32 flg, s32 prim, s32 pre, s32 eop, s32 nloop);
void MovieTag_SetReg(u32 *p, s32 reg, u64 value);
void MovieTag_SetBitBltBuf(u32 *p, s32 dbp, s32 dbw, s32 dpsm);
void MovieTag_SetTrxPos(u32 *p, s32 dir, s32 x, s32 y);
void MovieTag_SetTrxReg(u32 *p, s32 w, s32 h);
void MovieTag_SetTrxDir(u32 *p, s32 dir);
void MovieTag_Send(u32 *tags);
void Movie_Init(void);
void Movie_Term(void);
void Movie_Open(char *pss, char *adx);
void Movie_Close(void);
void Movie_PlayOpening(void);
void Movie_PlayEnding(void);
void Movie_Run(void);
s32 Movie_CbVideoData(sceMpeg *mp, sceMpegCbDataStr *str, void *data);
s32 Movie_CbNoData(sceMpeg *mp, void *cbData, void *data);
s32 Movie_CbBackground(sceMpeg *mp, void *cbData, void *data);
s32 Movie_CbError(sceMpeg *mp, void *cbData, void *data);
MovieBuf *Movie_FindBuf(s32 full);
s32 Movie_ReadBuf(MovieBuf *buf, char *tag);
void Movie_WaitRead(s32 sector);
s32 Movie_ReadAhead(char *tag);
s32 Movie_FillBufs(void);
s32 Movie_Demux(void);
# 9 "/src/src/sys/movie.c" 2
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
# 10 "/src/src/sys/movie.c" 2

extern void *memset(void *dst, s32 c, u32 n);
extern void *memcpy(void *dst, const void *src, u32 n);


extern s32 sceMpegInit(void);
extern s32 sceMpegCreate(sceMpeg *mp, u8 *work, s32 size);
extern s32 sceMpegDelete(sceMpeg *mp);
extern s32 sceMpegGetPicture(sceMpeg *mp, u8 *rgb, s32 mbCount);
extern s32 sceMpegReset(sceMpeg *mp);
extern s32 sceMpegIsEnd(sceMpeg *mp);
extern void *sceMpegAddCallback(sceMpeg *mp, s32 type, sceMpegCallback cb, void *data);
extern void *sceMpegAddStrCallback(sceMpeg *mp, s32 strType, s32 ch, sceMpegCallback cb, void *data);
extern s32 sceMpegDemuxPss(sceMpeg *mp, u8 *data, s32 len);


extern ADXF ADXF_Open(char *fname, void *atr);
extern void ADXF_Close(ADXF adxf);
extern s32 ADXF_ReadNw(ADXF adxf, s32 nsct, void *buf);
extern s32 ADXF_GetStat(ADXF adxf);
extern s32 ADXF_Tell(ADXF adxf);
extern s32 ADXT_GetStat(ADXT_HN adxt);
extern void ADXT_Pause(ADXT_HN adxt, s32 sw);
extern s32 func_00277A70(ADXT_HN adxt);
extern void ADXM_ExecMain(void);


extern void Timer_Init(s32 ch);
extern void Timer_Start(s32 ch);
extern void Timer_Reset(s32 ch);
extern f32 Timer_GetFrames(s32 ch);

extern void Pad_Update(void);

extern AdxPlayer gAdxPlayerTbl[6];
extern s32 gMovieRunCount;
extern u8 * __ptr32 __uptr gMovieEsBuf;
extern s32 gMovieEsSize;
extern u8 * __ptr32 __uptr gMovieEsWrite;
extern u8 * __ptr32 __uptr gMovieEsDmaStart;
extern u8 * __ptr32 __uptr gMovieEsDmaEnd;


extern char gMovieTagIdle[];
extern char gMovieTagNoData[];
extern char gMovieTagFull[];


extern volatile u32 *Port_DmaChcr(s32 channel);
# 73 "/src/src/sys/movie.c"
void MovieTag_BuildImage(u32 *tags, u8 *image, s32 x, s32 y, s32 w, s32 h) {
    MovieTag_BuildBlocks(tags, image, 0x400, x, y, w, h);
}


void MovieTag_BuildFill(u32 *tags, u8 *image, s32 x, s32 y, s32 w, s32 h) {
    MovieTag_BuildBlocks(tags, image, 0, x, y, w, h);
}


void MovieTag_BuildBlocks(u32 *tags, u8 *image, s32 step, s32 x, s32 y, s32 w, s32 h) {
    GsQword * __ptr32 __uptr p = ((void * __ptr32 __uptr )(tags));
    s32 cols = w >> 4;
    s32 rows = h >> 4;
    s32 i;
    s32 j;
    s32 eop;

    MovieTag_SetDmaTag(&p->d[0], 0, 0, 0, 1, 0, 3);
    p++;
    MovieTag_SetGifTag(p->w, 0xE, 1, 0, 0, 0, 0, 2);
    p++;
    MovieTag_SetBitBltBuf(p->w, 0, 8, 0);
    p++;
    MovieTag_SetTrxReg(p->w, 16, 16);
    p++;
    for (i = 0; i < cols; i++) {
        for (j = 0; j < rows; j++) {
            eop = (j == rows - 1) && (i == cols - 1);
            MovieTag_SetDmaTag(&p->d[0], 0, 0, 0, 1, 0, 4);
            p++;
            MovieTag_SetGifTag(p->w, 0xE, 1, 0, 0, 0, 0, 2);
            p++;
            MovieTag_SetTrxPos(p->w, 0, x + i * 16, y + j * 16);
            p++;
            MovieTag_SetTrxDir(p->w, 0);
            p++;
            MovieTag_SetGifTag(p->w, 0, 0, 2, 0, 0, eop, 0x40);
            p++;

            MovieTag_SetDmaTag(&p->d[0], 0, (u32)image, 0, 3, 0, 0x40);



            p++;
            image += step;
        }
    }
    MovieTag_SetDmaTag(&p->d[0], 0, 0, 0, 7, 0, 0);
    p++;
}


void MovieTag_SetDmaTag(u64 *p, s32 spr, s32 addr, s32 irq, s32 id, s32 pce, s32 qwc) {
    *p = ((u64)spr << 63) | ((u64)(addr & ~0xF) << 32) | ((u64)(u32)irq << 31) | ((u64)(u32)id << 28) |
         ((u64)(u32)pce << 26) | (u64)(u32)qwc;
}


void MovieTag_SetGifTag(u32 *p, u64 regs, s32 nreg, s32 flg, s32 prim, s32 pre, s32 eop, s32 nloop) {
    p[0] = (eop << 15) | nloop;
    p[1] = (pre << 14) | (prim << 15) | (flg << 26) | (nreg << 28);
    p[2] = regs & 0xFFFFFFFF;
    p[3] = regs >> 32;
}


void MovieTag_SetReg(u32 *p, s32 reg, u64 value) {
    p[2] = reg;
    p[1] = value >> 32;
    p[0] = value & 0xFFFFFFFF;
    p[3] = 0;
}


void MovieTag_SetBitBltBuf(u32 *p, s32 dbp, s32 dbw, s32 dpsm) {
    MovieTag_SetReg(p, 0x50, ((u64)dpsm << 56) | ((u64)dbw << 48) | ((u64)dbp << 32));
}


void MovieTag_SetTrxPos(u32 *p, s32 dir, s32 x, s32 y) {
    MovieTag_SetReg(p, 0x51, ((u64)dir << 59) | ((u64)y << 48) | ((u64)x << 32));
}


void MovieTag_SetTrxReg(u32 *p, s32 w, s32 h) {
    MovieTag_SetReg(p, 0x52, ((u64)h << 32) | (u64)(u32)w);
}


void MovieTag_SetTrxDir(u32 *p, s32 dir) {
    MovieTag_SetReg(p, 0x53, (u64)(u32)dir);
}


void MovieTag_Send(u32 *tags) {

    *((volatile u32 * __ptr32 __uptr )0x1000A030) = (u32)tags;



    *((volatile u32 * __ptr32 __uptr )0x1000A020) = 0;
    *Port_DmaChcr(2) = 0x105;
}


void Movie_Init(void) {
    sceMpegInit();
}


void Movie_Term(void) {
    Movie_Close();
}


void Movie_Open(char *pss, char *adx) {
    ADXF adxf;
    Movie * __ptr32 __uptr m;
    MovieBuf * __ptr32 __uptr buf;
    s32 i;

    do {
        adxf = ADXF_Open(pss, 0);
    } while (adxf == 0);
    Adx_PlayFilePaused(ADX_CH_BGM, adx, 0x40, 0);
    gMovie = Heap_Alloc(sizeof(Movie), 0x20, 0, 2);
    memset(gMovie, 0, sizeof(Movie));
    m = gMovie;
    m->adxf = adxf;
    m->adxt = gAdxPlayerTbl[ADX_CH_BGM].adxt;
    m->rgbSize = (0x200 * 0x1C0 * 4);
    m->tagSize = 0x15100;
    m->workSize = 0xFE800;
    m->esSize = 0x30000;
    m->rgb = Heap_Alloc((0x200 * 0x1C0 * 4), 0x40, 0, 2);
    m->tags[0] = Heap_Alloc(m->tagSize, 0x40, 0, 2);
    m->tags[1] = Heap_Alloc(m->tagSize, 0x40, 0, 2);
    m->work = Heap_Alloc(m->workSize, 0x40, 0, 2);
    m->es = Heap_Alloc(m->esSize, 0x40, 0, 2);
    for (i = 0, buf = m->buf; i < 4; i++, buf++) {
        buf->data = Heap_Alloc((0x100 << 11), 0x40, 0, 2);
    }
    sceMpegCreate(&m->mpeg, m->work, m->workSize);
    sceMpegAddStrCallback(&m->mpeg, 0, 0, (sceMpegCallback)Movie_CbVideoData, 0);
    sceMpegAddCallback(&m->mpeg, 1, Movie_CbNoData, 0);
    sceMpegAddCallback(&m->mpeg, 4, Movie_CbBackground, 0);
    sceMpegAddCallback(&m->mpeg, 0, Movie_CbError, 0);
    MovieTag_BuildImage(m->tags[0], m->rgb, 0, 0, 0x200, 0x1C0);
    MovieTag_BuildImage(m->tags[1], m->rgb, 0, 0x1C0, 0x200, 0x1C0);
}


void Movie_Close(void) {
    Movie * __ptr32 __uptr m = gMovie;
    MovieBuf * __ptr32 __uptr buf;
    s32 i;

    if (m != 0) {
        Adx_Stop(ADX_CH_BGM);
        sceMpegReset(&m->mpeg);
        sceMpegDelete(&m->mpeg);
        ADXF_Close(m->adxf);
        Heap_Free(m->rgb);
        Heap_Free(m->tags[0]);
        Heap_Free(m->tags[1]);
        Heap_Free(m->work);
        Heap_Free(m->es);
        for (i = 0, buf = m->buf; i < 4; i++, buf++) {
            Heap_Free(buf->data);
        }
        Heap_Free(m);
        gMovie = 0;
    }
}


void Movie_PlayOpening(void) {
    Movie_Open("zs3usop.pss", "zs3usop.adx");
    Movie_Run();
    Movie_Close();
}


void Movie_PlayEnding(void) {
    Movie_Open("zs3used.pss", "zs3used.adx");
    Movie_Run();
    Movie_Close();
}


void Movie_Run(void) {
    Movie * __ptr32 __uptr m;
    sceMpeg * __ptr32 __uptr mp;
    s32 wait = 0;
    s32 skip = 0;

    gMovieRunCount++;
    m = gMovie;
    mp = &m->mpeg;
    gMovieEsBuf = m->es;
    gMovieEsSize = m->esSize;
    gMovieEsWrite = gMovieEsBuf + 0x10;
    gMovieEsDmaEnd = gMovieEsWrite;
    gMovieEsDmaStart = gMovieEsBuf;
    Timer_Init(0);
    Movie_FillBufs();
    Movie_Demux();
    Movie_FillBufs();
    sceGsSyncV(0);
    Timer_Start(0);
    m->audioOn = 1;
    Adx_Resume(ADX_CH_BGM);
    while (!sceMpegIsEnd(mp)) {
        Timer_Reset(0);
        Gfx_BeginFrame();
        Pad_Update();
        if (skip) {
            if (Fade_IsDone(0)) {
                if (wait >= 3) {
                    break;
                }
                wait++;
            }
        } else if (gPad[0].gamePressed & 0x1000) {
            Fade_Start(0, 0, 0x800000p-24f);
            skip = 1;
        }
        sceMpegGetPicture(mp, m->rgb, ((0x200 / 16) * (0x1C0 / 16)));
        sceGsSyncPath(0, 0);
        MovieTag_Send(gGfx.field ? m->tags[0] : m->tags[1]);
        sceGsSyncPath(0, 0);
        Dma_Flush();
        do {
            if (!(Timer_GetFrames(0) < 0xe66666p-23f)) {
                break;
            }
            if (ADXF_GetStat(m->adxf) != 2 && func_00277A70(m->adxt) == 0) {
                Movie_ReadAhead(gMovieTagIdle);
            }
        } while (Movie_FindBuf(0) != 0);
        Gfx_EndFrame(2);
    }
    Adx_Stop(ADX_CH_BGM);
    Fade_Start(0, 0, 0x0p0f);
    Gfx_BeginFrame();
    Dma_Flush();
    Gfx_EndFrame(1);
    Gfx_BeginFrame();
    Dma_Flush();
    Gfx_EndFrame(1);
    Fade_Reset(0);
}


s32 Movie_CbVideoData(sceMpeg *mp, sceMpegCbDataStr *str, void *data) {
    s32 space;
    s32 over;
    u32 len;

    space = gMovieEsDmaStart - gMovieEsWrite;
    if (space < 0) {
        space += gMovieEsSize;
    }
    len = str->len;
    if (space == 0 && gMovieEsDmaStart == gMovieEsDmaEnd) {
        space = gMovieEsSize;
    }
    if ((u32)space < len) {
        return 0;
    }
    over = (gMovieEsWrite - gMovieEsBuf) + len - gMovieEsSize;
    if (over > 0) {
        memcpy(((void * __ptr32 __uptr )(gMovieEsWrite)), str->data, len - over);
        memcpy(((void * __ptr32 __uptr )(gMovieEsBuf)), str->data + (str->len - over), over);
        gMovieEsWrite = gMovieEsBuf + over;
    } else {
        memcpy(((void * __ptr32 __uptr )(gMovieEsWrite)), str->data, len);
        gMovieEsWrite = gMovieEsWrite + str->len;
    }
    return 1;
}


s32 Movie_CbNoData(sceMpeg *mp, void *cbData, void *data) {
    s32 avail;
    s32 size;
    u8 * __ptr32 __uptr start;
    u8 * __ptr32 __uptr end;
    u8 * __ptr32 __uptr limit;

    gMovieEsDmaStart = gMovieEsDmaEnd;
    avail = gMovieEsWrite - gMovieEsDmaEnd;
    if (avail < 0) {
        avail += gMovieEsSize;
    }
    while (avail < 0x1000) {
        if (Movie_FindBuf(1) == 0) {
            Movie_ReadAhead(gMovieTagNoData);
        }
        if (Movie_Demux() == 0) {
            avail += 0xF;
            break;
        }
        avail = gMovieEsWrite - gMovieEsDmaEnd;
        if (avail < 0) {
            avail += gMovieEsSize;
        }
    }
    size = avail & ~0xF;
    if (size > 0x1000) {
        size = 0x1000;
    }
    start = gMovieEsDmaStart;
    end = start + size;
    limit = gMovieEsBuf + gMovieEsSize;
    if (limit < end) {
        size = limit - start;
        end = start + size;
    }
    *((volatile u32 * __ptr32 __uptr )0x1000B420) = size / 16;
    *((volatile u32 * __ptr32 __uptr )0x1000B410) = (u32)start;
    *Port_DmaChcr(4) = 0x101;
    gMovieEsDmaEnd = end;
    if (!(gMovieEsDmaEnd < limit)) {
        gMovieEsDmaEnd -= gMovieEsSize;
    }
    return 1;
}


s32 Movie_CbBackground(sceMpeg *mp, void *cbData, void *data) {
    Movie * __ptr32 __uptr m = gMovie;

    Movie_Demux();
    if (ADXF_GetStat(m->adxf) != 2 && func_00277A70(m->adxt) == 0) {
        Movie_ReadAhead("background");
    }
    return 1;
}


s32 Movie_CbError(sceMpeg *mp, void *cbData, void *data) {
    return 1;
}


MovieBuf *Movie_FindBuf(s32 full) {
    Movie * __ptr32 __uptr m = gMovie;
    MovieBuf * __ptr32 __uptr best = 0;
    MovieBuf * __ptr32 __uptr buf = m->buf;
    s32 i;
    s32 end;

    if (full) {
        for (i = 0; i < 4; i++, buf++) {
            if (buf->used) {
                if (best == 0 || buf->seq < best->seq) {
                    best = buf;
                }
            }
        }
        if (best != 0) {
            end = best->startSct + best->sectors;
            if (ADXF_Tell(m->adxf) < end) {
                Movie_WaitRead(end);
            }
        }
    } else {
        for (i = 0; i < 4; i++, buf++) {
            if (!buf->used) {
                best = buf;
                break;
            }
        }
    }
    return best;
}





s32 Movie_ReadBuf(MovieBuf *buf, char *tag) {
    Movie * __ptr32 __uptr m = gMovie;
    s32 pos;
    s32 n;

    if (buf == 0) {
        return 0;
    }
    Movie_WaitRead(-1);
    pos = ADXF_Tell(m->adxf);
    n = ADXF_ReadNw(m->adxf, 0x100, buf->data);
    if (n == 0) {
        return n;
    }
    ADXM_ExecMain();
    do {
        buf->used = 1;
        buf->startSct = pos;
        buf->pos = 0;
        buf->sectors = n;
        buf->bytes = n << 11;
        buf->seq = m->seq;
    } while (0);
    m->seq++;
    return n << 11;
}


void Movie_WaitRead(s32 sector) {
    Movie * __ptr32 __uptr m = gMovie;

    do {
        if (m->audioOn) {
            switch (ADXT_GetStat(m->adxt)) {
            case 3:
            case 4:
                if (Timer_GetFrames(0) > 0x800000p-21f) {
                    ADXT_Pause(m->adxt, 1);
                }
                break;
            }
        }
    } while (sector < 0 ? ADXF_GetStat(m->adxf) == 2 : ADXF_Tell(m->adxf) < sector);
    if (m->audioOn) {
        ADXT_Pause(m->adxt, 0);
    }
}


s32 Movie_ReadAhead(char *tag) {
    MovieBuf * __ptr32 __uptr buf = Movie_FindBuf(0);
    s32 ret = 0;

    if (buf != 0) {
        ret = Movie_ReadBuf(buf, tag);
    }
    return ret;
}


s32 Movie_FillBufs(void) {
    s32 total = 0;
    MovieBuf * __ptr32 __uptr buf;

    while ((buf = Movie_FindBuf(0)) != 0) {
        total += Movie_ReadBuf(buf, gMovieTagFull);
    }
    return total;
}


s32 Movie_Demux(void) {
    MovieBuf * __ptr32 __uptr buf;
    s32 len;
    s32 n;
    s32 total;
    sceMpeg * __ptr32 __uptr mp;

    mp = &gMovie->mpeg;
    total = 0;
    do {
        buf = Movie_FindBuf(1);
        if (buf == 0) {
            break;
        }
        len = buf->bytes - buf->pos;
        n = sceMpegDemuxPss(mp, buf->data + buf->pos, len);
        total += n;
        if (n >= len) {
            buf->used = 0;
            continue;
        }
        buf->pos += n;
        break;
    } while (1);
    return total;
}
