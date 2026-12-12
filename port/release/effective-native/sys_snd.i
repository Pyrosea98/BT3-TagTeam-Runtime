# 1 "/tmp/bt3/src/sys/snd.c"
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
# 1 "/tmp/bt3/src/sys/snd.c" 2
# 68 "/tmp/bt3/src/sys/snd.c"
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 69 "/tmp/bt3/src/sys/snd.c" 2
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
# 70 "/tmp/bt3/src/sys/snd.c" 2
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
# 71 "/tmp/bt3/src/sys/snd.c" 2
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
# 72 "/tmp/bt3/src/sys/snd.c" 2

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
# 74 "/tmp/bt3/src/sys/snd.c" 2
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
# 75 "/tmp/bt3/src/sys/snd.c" 2

extern void *memset(void *dst, s32 value, u32 size);
extern void FlushCache(s32 mode);
extern void sceSifInitRpc(s32 mode);
extern s32 sceSifBindRpc(SndSifClient *client, s32 id, s32 mode);
extern s32 sceSifCallRpc(SndSifClient *client, s32 fno, s32 mode, void *send, s32 sendSize, void *recv, s32 recvSize,
                         void *endFunc, void *endParam);
extern s32 func_002B4AF0(SndSifClient *client);
extern s32 sceSdRemoteInit(void);
extern s32 func_00296B48(s32 priority);
extern s32 func_002967C0(s32 block, s32 cmd, ...);

extern void *IopHeap_Alloc(s32 size);
extern void IopHeap_Free(void *addr);
extern void SpuHeap_Init(void);
extern s32 SpuHeap_Alloc(s32 size);
extern void SpuHeap_Free(s32 addr);
extern s32 SpuHeap_GetFreeSize(void);

extern s32 BtlScript_IsSlotBusy(s32 side, s32 idx);
extern s32 BtlCharApi_GetSoundCount(s32 side);
extern void BtlCharApi_GetSound(s32 side, s32 idx, s32 *id, s32 *a3, s32 *a4);


s32 Snd_RpcCall(s32 cmd, void *data, s32 size) {
    FlushCache(0);
    sceSifCallRpc(&gSndRpc->client, cmd, 0, data, size, gSndRpc, 0x40, 0, 0);
    return gSndRpc->reply[0];
}


s32 Snd_RpcIsBusy(void) {
    return func_002B4AF0(&gSndRpc->client);
}


void Snd_RpcInit(void) {
    s32 i;

    gSndRpc = Heap_Alloc(sizeof(SndRpc), 0x20, 0, 2);
    memset(gSndRpc, 0, sizeof(SndRpc));
    sceSifInitRpc(0);
    while (1) {
        sceSifBindRpc(&gSndRpc->client, 0x2000004, 0);
        if (gSndRpc->client.serve != 0) {
            break;
        }
        i = 10000;
        while (i--) {
        }
    }
    Snd_RpcCall(SND_RPC_INIT, &gSndRpcBuf, 4);
}


void Snd_RpcTerm(void) {
    Snd_RpcCall(SND_RPC_TERM, &gSndRpcBuf, 4);
}


void Snd_RpcReset(void) {
    memset(&gSndRpc->queue, 0, sizeof(SndQueue));
    Snd_RpcCall(SND_RPC_RESET, &gSndRpcBuf, 4);
}


void Snd_RpcSetBank(s32 mask, s32 spuAddr, void *hdIop, void *seqIop) {
    gSndRpcBuf.w[0] = mask;
    gSndRpcBuf.w[1] = spuAddr;
    gSndRpcBuf.w[2] = (s32)hdIop;
    gSndRpcBuf.w[3] = (s32)seqIop;
    Snd_RpcCall(SND_RPC_SET_BANK, &gSndRpcBuf, 0x10);
}


void Snd_RpcFreeBank(s32 mask) {
    gSndRpcBuf.w[0] = mask;
    Snd_RpcCall(SND_RPC_FREE_BANK, &gSndRpcBuf, 4);
}


s32 Snd_QueuePlay(s32 mask, u32 id, u32 volume, u32 pan, s32 pitch, s32 loop) {
    SndCmd * __ptr32 __uptr cmd;

    if (gSndRpc->queue.count >= 32) {
        return -1;
    }
    if (id >= 0x100) {
        return -1;
    }
    if (volume >= 0x80) {
        return -1;
    }
    if (pan >= 0x80) {
        return -1;
    }
    if (pitch < -1200 || pitch > 1200) {
        return -1;
    }
    cmd = &gSndRpc->queue.cmd[gSndRpc->queue.count];
    cmd->loop = loop;
    cmd->bank = mask;
    cmd->id = id;
    cmd->volume = volume;
    cmd->pan = pan;
    cmd->pitch = pitch;
    cmd->type = SND_CMD_PLAY;
    cmd->handle = gSndSerial;
    gSndRpc->queue.count++;
    gSndSerial++;
    return cmd->handle;
}


void Snd_QueueStopId(s32 mask, u32 id) {
    SndCmd * __ptr32 __uptr cmd;

    if (gSndRpc->queue.count < 32) {
        if (id < 0x100) {
            cmd = &gSndRpc->queue.cmd[gSndRpc->queue.count];
            cmd->type = SND_CMD_STOP_ID;
            cmd->bank = mask;
            cmd->id = id;
            gSndRpc->queue.count++;
        }
    }
}


void Snd_QueueStopHandle(s32 handle) {
    SndCmd * __ptr32 __uptr cmd;

    if (gSndRpc->queue.count < 32) {
        if (handle >= 0) {
            cmd = &gSndRpc->queue.cmd[gSndRpc->queue.count];
            cmd->type = SND_CMD_STOP_HANDLE;
            cmd->handle = handle;
            gSndRpc->queue.count++;
        }
    }
}


void Snd_RpcCmdB(s32 a, s32 b) {
    gSndRpcBuf.w[0] = a;
    gSndRpcBuf.w[1] = b;
    Snd_RpcCall(SND_RPC_CMD_B, &gSndRpcBuf, 8);
}


void Snd_RpcCmdC(s32 a) {
    gSndRpcBuf.w[0] = a;
    Snd_RpcCall(SND_RPC_CMD_C, &gSndRpcBuf, 4);
}


void Snd_RpcFlush(void) {
    Snd_RpcCall(SND_RPC_TICK, &gSndRpcBuf, 4);
    if (gSndRpc->queue.count != 0) {
        FlushCache(0);
        gSndRpcBuf.queue = gSndRpc->queue;
        Snd_RpcCall(SND_RPC_QUEUE, &gSndRpcBuf, sizeof(SndQueue));
    }
    memset(&gSndRpc->queue, 0, sizeof(SndQueue));
}


void Snd_RpcSetMono(s32 mono) {
    gSndRpcBuf.w[0] = mono;
    Snd_RpcCall(SND_RPC_SET_MONO, &gSndRpcBuf, 4);
}


void Snd_RpcSetPause(s32 mask, s32 on) {
    gSndRpcBuf.w[0] = mask;
    gSndRpcBuf.w[1] = on;
    Snd_RpcCall(SND_RPC_SET_PAUSE, &gSndRpcBuf, 8);
}


void Snd_RpcStopBank(s32 mask) {
    gSndRpcBuf.w[0] = mask;
    Snd_RpcCall(SND_RPC_STOP_BANK, &gSndRpcBuf, 4);
}


void Snd_RpcSetVolume(s32 mask, s32 volume) {
    gSndRpcBuf.w[0] = mask;
    gSndRpcBuf.w[1] = volume;
    Snd_RpcCall(SND_RPC_SET_VOLUME, &gSndRpcBuf, 8);
}


void Snd_RpcCmd8(s32 a) {
    gSndRpcBuf.w[0] = a;
    Snd_RpcCall(SND_RPC_CMD_8, &gSndRpcBuf, 4);
}


void Snd_SpuTransfer(void *iopAddr, s32 spuAddr, s32 size) {
    func_002967C0(1, 0x80D0, 1, 0, ((void * __ptr64)(iopAddr)), spuAddr, size);
}


s32 Snd_SpuTransferWait(void) {
    return func_002967C0(1, 0x80F0, 1, 1);
}


s32 Snd_SpuTransferCheck(void) {
    return func_002967C0(1, 0x80F0, 1, 0);
}


void Snd_RpcCmdE(void) {
    Snd_RpcCall(SND_RPC_CMD_E, &gSndRpcBuf, 4);
}


void Snd_RpcSetFighters(s32 count, s32 *ids) {
    s32 i;

    gSndRpcBuf.h[0] = count;
    for (i = 0; i < count; i++) {
        gSndRpcBuf.h[i + 1] = ids[i];
    }
    Snd_RpcCall(SND_RPC_FIGHTERS, &gSndRpcBuf, 0x18);
}


s32 Snd_BankIndex(u32 mask) {
    s32 idx = 0;
    s32 i;

    for (i = 0; i < 8; i++) {
        if (mask & (1 << i)) {
            idx = i;
            break;
        }
    }
    return idx;
}


s32 Snd_ScaleVolume(s32 bank, s32 volume) {
    volume *= gSndBankVolume[bank];
    volume *= gSaveData->seVolume;
    volume /= 0x480;
    if (volume > 0x7F) {
        volume = 0x7F;
    }
    if (volume < 0) {
        volume = 0;
    }
    return volume;
}


s32 Snd_ScalePan(s32 pan) {
    s32 v = pan + 0x40;

    if (v > 0x7F) {
        v = 0x7F;
    }
    if (v < 0) {
        v = 0;
    }
    return v;
}


s32 Snd_ScalePitch(s32 pitch) {
    s32 v = (f32)pitch * 0x960000p-19f;

    if (v > 1200) {
        v = 1200;
    }
    if (v < -1200) {
        v = -1200;
    }
    return v;
}


void Snd_SetupBank(SndBank *bank, u32 mask, SndBankFile *file, s32 alloc) {
    s32 size;

    bank->bodySize = file->hdOfs - file->bodyOfs;
    bank->body = (u32 * __ptr32 __uptr )file + file->bodyOfs / 4;
    bank->hdSize = file->seqOfs - file->hdOfs;
    bank->hd = (u32 * __ptr32 __uptr )file + file->hdOfs / 4;
    bank->seqSize = file->endOfs - file->seqOfs;
    bank->seq = (u32 * __ptr32 __uptr )file + file->seqOfs / 4;
    if (alloc) {
        size = file->hdOfs - file->bodyOfs;
        switch (mask) {
            case 0x10:
            case 0x20:
                size = 0x8F000;
                break;
            case 8:
                size = 0x13800;
                break;
        }
        bank->spuSize = size;
        bank->spuAddr = SpuHeap_Alloc(size);

        size = file->seqOfs - file->hdOfs;
        switch (mask) {
            case 0x10:
            case 0x20:
                size = 0x1000;
                break;
            case 8:
                size = 0x800;
                break;
        }
        bank->hdIopSize = size;
        bank->hdIop = IopHeap_Alloc(size);

        size = file->endOfs - file->seqOfs;
        switch (mask) {
            case 0x10:
            case 0x20:
                size = 0x800;
                break;
            case 8:
                size = 0x800;
                break;
        }
        bank->seqIopSize = size;
        bank->seqIop = IopHeap_Alloc(size);
    }
    bank->vagMax = SndHd_GetVagMax(file);
    SndHd_GetLoopBits(file, bank->loopBits);
}


void Snd_SendBank(SndBank *bank, s32 sync) {
    Dma_SendToIop(bank->hdIop, bank->hd, bank->hdSize);
    Dma_SendToIop(bank->seqIop, bank->seq, bank->seqSize);
    if (sync) {



        Snd_SpuTransfer(bank->body, bank->spuAddr, bank->bodySize);




        Snd_SpuTransferWait();
    } else {
        bank->uploading = 0;
        bank->pending = 1;
    }
}


void Snd_Init(void) {
    gSndMgr = Heap_Alloc(sizeof(SndMgr), 0x20, 0, 2);
    memset(gSndMgr, 0, sizeof(SndMgr));
    gSndMgr->iopBuf = IopHeap_Alloc(0xA4800);
    SpuHeap_Init();
    sceSdRemoteInit();
    func_00296B48(5);
    Snd_RpcInit();
    Snd_SetMasterVolume(0x7F);
}


void Snd_Term(void) {
    SndBank * __ptr32 __uptr bank;
    s32 i;

    Snd_RpcTerm();
    for (i = 0, bank = gSndMgr->bank; i < 8; i++, bank++) {
        if (bank->spuAddr == 0) {
            Snd_UnloadBank(1 << i);
        }
    }
    IopHeap_Free(gSndMgr->iopBuf);
    gSndMgr->iopBuf = 0;
    Heap_Free(gSndMgr);
    gSndMgr = 0;
}


void Snd_Reset(void) {
    SndBank * __ptr32 __uptr bank;
    s32 i;

    Snd_RpcReset();
    Snd_SpuTransferWait();
    for (i = 0, bank = gSndMgr->bank; i < 8; i++, bank++) {
        bank->pending = 0;
        bank->uploading = 0;
    }
}


void Snd_Update(void) {
    SndBank * __ptr32 __uptr bank;
    s32 busy = 0;
    s32 i;

    Snd_RpcFlush();
    for (i = 0, bank = gSndMgr->bank; i < 8; i++, bank++) {
        if (bank->uploading) {
            if (Snd_SpuTransferCheck() == 1) {
                bank->pending = 0;
                bank->uploading = 0;
            } else {
                busy = 1;
            }
            break;
        }
    }
    if (!busy) {
        for (i = 0, bank = gSndMgr->bank; i < 8; i++, bank++) {
            if (bank->pending) {
                void * __ptr32 __uptr buf;

                bank->uploading = 1;
                buf = gSndMgr->iopBuf;
                Dma_SendToIop(buf, bank->body, bank->bodySize);
                Snd_SpuTransfer(buf, bank->spuAddr, bank->bodySize);
                break;
            }
        }
    }
}


void Snd_LoadBank(u32 mask, SndBankFile *file, s32 sync) {
    s32 idx = Snd_BankIndex(mask);
    SndBank * __ptr32 __uptr bank;

    if (!Snd_IsBankLoaded(mask)) {
        bank = &gSndMgr->bank[idx];
        if (bank->pending) {
            if (bank->uploading) {
                Snd_SpuTransferWait();
            }
            bank->pending = 0;
            bank->uploading = 0;
        }
        Snd_SetupBank(bank, mask, file, 1);
        Snd_SendBank(bank, sync);
        Snd_RpcSetBank(mask, bank->spuAddr, bank->hdIop, bank->seqIop);
    }
}


void Snd_ReloadBank(u32 mask, SndBankFile *file, s32 sync) {
    s32 fixed;
    s32 idx;
    SndBank * __ptr32 __uptr bank;

    switch (mask) {
        case 8:
        case 0x10:
        case 0x20:
            fixed = 1;
            break;
        default:
            fixed = 0;
            break;
    }
    idx = Snd_BankIndex(mask);
    if (fixed && Snd_IsBankLoaded(mask)) {
        bank = &gSndMgr->bank[idx];
        if (bank->pending) {
            if (bank->uploading) {
                Snd_SpuTransferWait();
            }
            bank->pending = 0;
            bank->uploading = 0;
        }
        Snd_StopBank(mask);
        Snd_SetupBank(bank, mask, file, 0);
        Snd_SendBank(bank, sync);
        Snd_RpcSetBank(mask, bank->spuAddr, bank->hdIop, bank->seqIop);
    }
}


void Snd_LoadBankFile(u32 mask, s32 fileId) {
    void * __ptr32 __uptr data = File_LoadSync(fileId, 0, 0);

    Snd_LoadBank(mask, data, 1);
    Heap_Free(data);
}


void Snd_UnloadBank(u32 mask) {
    s32 idx = Snd_BankIndex(mask);
    SndBank * __ptr32 __uptr bank;

    if (Snd_IsBankLoaded(mask)) {
        bank = &gSndMgr->bank[idx];
        SpuHeap_Free(bank->spuAddr);
        bank->spuAddr = 0;
        IopHeap_Free(bank->hdIop);
        bank->hdIop = 0;
        IopHeap_Free(bank->seqIop);
        bank->seqIop = 0;
        Snd_RpcFreeBank(mask);
    }
}


s32 Snd_IsUploadDone(void) {
    SndBank * __ptr32 __uptr bank = gSndMgr->bank;
    s32 done = 1;
    s32 i;

    for (i = 0; i < 8; i++, bank++) {
        if (bank->pending == 0) {
            continue;
        }
        done = 0;
        break;
    }
    return done;
}


void Snd_PushSpuMark(void) {
    gSndMgr->spuMark[gSndMgr->spuMarkCount] = SpuHeap_GetFreeSize();
    gSndMgr->spuMarkCount++;
}


s32 Snd_PopSpuMark(void) {
    gSndMgr->spuMarkCount--;
    return SpuHeap_GetFreeSize();
}


void Snd_SetStereo(s32 stereo) {
    if (stereo) {
        Snd_RpcSetMono(0);
        Adx_SetMono(0);
    } else {
        Snd_RpcSetMono(1);
        Adx_SetMono(1);
    }
}


void Snd_SetMasterVolume(s32 volume) {
    Snd_RpcSetVolume(0xFF, volume);
}





s32 gPortSeSilent;


s32 Snd_PlaySe(u32 mask, s32 id) {
    return Snd_PlaySeEx(mask, id, 0x40, 0, 0);
}



s32 Snd_PlaySeEx(u32 mask, s32 id, s32 volume, s32 pan, s32 pitch) {
    s32 idx = Snd_BankIndex(mask);
    s32 side;

    if (!Snd_IsBankLoaded(mask)) {
        return -1;
    }
    if (gSndMgr->bank[idx].pending) {
        return -1;
    }

    if (mask != 0x10) {
        side = 1;
        if (mask != 0x20) {
            goto play;
        }
    } else {
        side = 0;
    }
    if (BtlScript_IsSlotBusy(side, 0)) {
        return -1;
    }
play:
    volume = Snd_ScaleVolume(idx, volume);
    pan = Snd_ScalePan(pan);
    pitch = Snd_ScalePitch(pitch);

    if (gPortSeSilent) {
        volume = 0;
    }

    return ({ __auto_type __r2l1 = (Snd_IsLoopSe(mask, id)); __auto_type __r2l2 = (pitch); __auto_type __r2l3 = (pan); __auto_type __r2l4 = (volume); __auto_type __r2l5 = (id); __auto_type __r2l6 = (mask); Snd_QueuePlay(__r2l6, __r2l5, __r2l4, __r2l3, __r2l2, __r2l1); });
}


void Snd_StopSe(u32 mask, s32 id) {
    if (Snd_IsBankLoaded(mask)) {
        Snd_QueueStopId(mask, id);
    }
}


void Snd_StopHandle(s32 handle) {
    Snd_QueueStopHandle(handle);
}


void Snd_CmdB(s32 a, s32 b) {
    Snd_RpcCmdB(a, b);
}


void Snd_CmdC(s32 a) {
    Snd_RpcCmdC(a);
}


void Snd_SetPause(s32 mask, s32 on) {
    Snd_RpcSetPause(mask, on);
}


void Snd_StopBank(s32 mask) {
    Snd_RpcStopBank(mask);
}


void Snd_StopBankAndResume(s32 mask) {
    Snd_StopBank(mask);
    Snd_SetPause(mask, 0);
}


void Snd_Cmd8(s32 a) {
    Snd_RpcCmd8(a);
}


s32 Snd_IsLoopSe(u32 mask, s32 id) {
    s32 idx = Snd_BankIndex(mask);
    SndBank * __ptr32 __uptr bank;

    if (Snd_IsBankLoaded(mask)) {
        bank = &gSndMgr->bank[idx];
        return (bank->loopBits[id / 8] >> (id % 8)) & 1;
    }

}


s32 Snd_GetVagMax(u32 mask) {
    s32 idx = Snd_BankIndex(mask);
    SndBank * __ptr32 __uptr bank;

    if (Snd_IsBankLoaded(mask)) {
        bank = &gSndMgr->bank[idx];
        return bank->vagMax;
    }

}


s32 Snd_IsBankLoaded(u32 mask) {
    return gSndMgr->bank[Snd_BankIndex(mask)].spuAddr != 0;
}


void Snd_CmdE(void) {
    Snd_RpcCmdE();
}


void Snd_SendFighters(void) {
    s32 ids[12];
    s32 count = 0;
    s32 i;

    for (i = 0; i < BtlCharApi_GetSoundCount(0); i++) {
        BtlCharApi_GetSound(0, i, &ids[count], 0, 0);
        count++;
    }
    for (i = 0; i < BtlCharApi_GetSoundCount(1); i++) {
        BtlCharApi_GetSound(1, i, &ids[count], 0, 0);
        count++;
    }
    Snd_RpcSetFighters(count, ids);
}


SndVagInfoChunk *SndHd_GetVagInfo(u32 *head) {
    return (SndVagInfoChunk * __ptr32 __uptr )(head + head[0xC] / 4);
}


s32 SndHd_GetVagMax(SndBankFile *file) {
    return SndHd_GetVagInfo((u32 * __ptr32 __uptr )file + file->hdOfs / 4)->maxNumber;
}


void SndHd_GetLoopFlags(SndBankFile *file, u8 *flags) {
    SndVagInfoChunk * __ptr32 __uptr chunk = SndHd_GetVagInfo((u32 * __ptr32 __uptr )file + file->hdOfs / 4);
    SndVagParam * __ptr32 __uptr param = (SndVagParam * __ptr32 __uptr )&chunk->offset[chunk->maxNumber + 1];
    u32 i;

    for (i = 0; i <= chunk->maxNumber; i++) {
        if (param->loop) {
            *flags = 1;
        } else {
            *flags = 0;
        }
        param++;
        flags++;
    }
}


void SndHd_GetLoopBits(SndBankFile *file, u8 *bits) {
    u8 flags[0x80];
    s32 count = SndHd_GetVagMax(file);
    s32 i;

    SndHd_GetLoopFlags(file, flags);
    for (i = 0; i < count; i++) {
        if (flags[i]) {
            bits[i / 8] |= 1 << (i % 8);
        }
    }
}
