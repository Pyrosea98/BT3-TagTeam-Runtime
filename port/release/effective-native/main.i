# 1 "/src/src/main.c"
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
# 1 "/src/src/main.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/main.c" 2
# 1 "include/main.h" 1



# 1 "include/types.h" 1
# 5 "include/main.h" 2


typedef struct OverlayEntry {
               char * __ptr32 __uptr label;
               char * __ptr32 __uptr path;
} OverlayEntry;


typedef struct ViewScissor {
                u8 unk0[0x200];
                s32 scissorX0;
                s32 scissorX1;
                s32 scissorY0;
                s32 scissorY1;
} ViewScissor;

s32 main(void);
s32 Overlay_Load(s32 idx);
void Sys_RebootIop(void);
void Sys_LoadIopModules(void);
void Game_Main(void);
void View_ApplyScissor(ViewScissor *view);
# 3 "/src/src/main.c" 2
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
# 4 "/src/src/main.c" 2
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
# 5 "/src/src/main.c" 2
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
# 6 "/src/src/main.c" 2


extern s32 GetThreadId(void);
extern s32 ChangeThreadPriority(s32 tid, s32 prio);
extern void FlushCache(s32 mode);


extern void sceSifInitRpc(u32 mode);
extern s32 sceSifRebootIop(char *img);
extern s32 sceSifSyncIop(void);
extern s32 sceSifLoadModule(char *name, s32 argLen, char *args);
extern s32 sceFsReset(void);
extern s32 sceOpen(char *name, s32 flags);
extern s32 sceClose(s32 fd);
extern s32 sceLseek(s32 fd, s32 offset, s32 whence);
extern s32 sceRead(s32 fd, void *buf, s32 size);


extern s32 sceCdInit(s32 mode);
extern s32 sceCdMmode(s32 media);
# 34 "/src/src/main.c"
extern void Gfx_Init(void);
extern void Snd_Init(void);
extern void Movie_Init(void);
extern void Common_Init(void);
extern void Common_LoadBoot(void);
extern void Common_Reload(void);
extern void Progress_Init(void);
extern void Save_Init(void);
extern void Job_Init(void);
extern void Vu0_Init(void);
extern void Dbg_Init(void);
extern void Pad_Init(void);
extern void McCard_Init(void);
extern void Font_Init(s32);
extern void FontIcon_Init(void);
extern void Fade_Init(void);
extern void PadWatch_Init(void);
extern void Sys_InitIopHeap(void);

extern void Progress_Main(s32);
extern void Battle_Main(s32);

extern OverlayEntry gOverlayTbl[];
extern u8 MainMenu_StartBallLoops[];



s32 main(void) {
    Game_Main();
    return 0;
}


s32 Overlay_Load(s32 idx) {
    s32 fd;
    s32 size;

    do {
        fd = sceOpen(gOverlayTbl[idx].path, 1);
    } while (fd < 0);
    size = sceLseek(fd, 0, 2);
    sceLseek(fd, 0, 0);
    FlushCache(0);
    while (sceRead(fd, MainMenu_StartBallLoops, size) != size) {
    }
    FlushCache(2);
    sceClose(fd);
    return 0;
}


void Sys_RebootIop(void) {
    sceSifInitRpc(0);
    sceCdInit(0);
    sceCdMmode(2);
    while (!sceSifRebootIop("cdrom0:\\IRX\\IOPRP300.IMG;1")) {
    }
    while (!sceSifSyncIop()) {
    }
    sceSifInitRpc(0);
    sceCdInit(0);
    sceCdMmode(2);
    sceFsReset();
}


void Sys_LoadIopModules(void) {
    while (sceSifLoadModule("cdrom0:\\IRX\\SIO2MAN.IRX;1", 0, 0) < 0) {
    }
    while (sceSifLoadModule("cdrom0:\\IRX\\MCMAN.IRX;1", 0, 0) < 0) {
    }
    while (sceSifLoadModule("cdrom0:\\IRX\\MCSERV.IRX;1", 0, 0) < 0) {
    }
    while (sceSifLoadModule("cdrom0:\\IRX\\DBCMAN.IRX;1", 0, 0) < 0) {
    }
    while (sceSifLoadModule("cdrom0:\\IRX\\SIO2D.IRX;1", 0, 0) < 0) {
    }
    while (sceSifLoadModule("cdrom0:\\IRX\\DS2U_D.IRX;1", 0, 0) < 0) {
    }
    while (sceSifLoadModule("cdrom0:\\IRX\\LIBSD.IRX;1", 0, 0) < 0) {
    }
    while (sceSifLoadModule("cdrom0:\\IRX\\SDRDRV.IRX;1", 0, 0) < 0) {
    }
    while (sceSifLoadModule("cdrom0:\\IRX\\MODHSYN.IRX;1", 0, 0) < 0) {
    }
    while (sceSifLoadModule("cdrom0:\\IRX\\MODSESQ2.IRX;1", 0, 0) < 0) {
    }
    while (sceSifLoadModule("cdrom0:\\IRX\\CDVDSTM.IRX;1", 0, 0) < 0) {
    }
    while (sceSifLoadModule("cdrom0:\\IRX\\SOUNDS.IRX;1", 0, 0) < 0) {
    }
    while (sceSifLoadModule("cdrom0:\\IRX\\CRI_ADXI.IRX;1", 0, 0) < 0) {
    }
    Sys_InitIopHeap();
}


void Game_Main(void) {
    Sys_RebootIop();
    Sys_LoadIopModules();
    ({ __auto_type __r2l1 = (GetThreadId()); ChangeThreadPriority(__r2l1, 2); });
    Heap_Init();
    Gfx_Init();
    Snd_Init();
    File_Init();
    Movie_Init();
    Common_Init();
    Common_LoadBoot();
    Common_Reload();
    Progress_Init();
    Save_Init();
    Job_Init();
    Vu0_Init();
    Dma_InitBuffers();
    Dbg_Init();
    Pad_Init();
    McCard_Init();
    Font_Init(1);
    FontIcon_Init();
    Fade_Init();
    PadWatch_Init();
    for (;;) {
        Overlay_Load(0);
        Progress_Main(0);
        Battle_Main(0);
    }
}


void View_ApplyScissor(ViewScissor *view) {
    Dma_AddScissor(view->scissorX0, view->scissorX1, view->scissorY0, view->scissorY1);
}
