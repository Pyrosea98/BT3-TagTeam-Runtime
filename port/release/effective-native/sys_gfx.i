# 1 "/src/src/sys/gfx.c"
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
# 1 "/src/src/sys/gfx.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/sys/gfx.c" 2
# 1 "include/sys/gfx.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/gfx.h" 2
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
# 6 "include/sys/gfx.h" 2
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
# 3 "/src/src/sys/gfx.c" 2
# 1 "include/sys/debug.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/debug.h" 2


void Dbg_Init(void);
void Dbg_EndFrame(void);
void Dbg_Stub2630A8(void);
void Dbg_BeginFrame(void);
void Dbg_Stub2630B8(void);
void Dbg_Stub2630C0(void);
s32 Dbg_Stub2630C8(void);
s32 Dbg_Stub2630D0(void);
void Dbg_AfterStoreImage(void);
void Dbg_Stub2630E0(void);
# 4 "/src/src/sys/gfx.c" 2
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
# 5 "/src/src/sys/gfx.c" 2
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
# 6 "/src/src/sys/gfx.c" 2
# 69 "/src/src/sys/gfx.c"
extern void *memset(void *dst, s32 c, u32 size);
extern void FlushCache(s32 mode);


extern void Dbg_ProfColor(void *prof, u32 rgba);
extern u8 gBattleProf[];
extern void BtlObj_RebuildTable(void);
extern void Fade_UpdateAll(void);
extern void Fade_DrawScreen(void);
extern void FontIcon_Tick(s32 vsyncs);
extern void PadWatch_Update(void);
extern void PadWatch_Draw(void);
extern void Vu0_CheckState(void);
# 92 "/src/src/sys/gfx.c"
void Gfx_InitDrawEnv(void) {
    sceGsResetGraph(0, 1, 2, 0);
    sceGsSetDefDBuff(&gGfx.db, 0, 512, 448, 3, 0x31, 1);
    gGfx.db.clear0.xyz2a = ((u64)(0x7000) | ((u64)(0x7200) << 16) | ((u64)(0) << 32));
    gGfx.db.clear0.xyz2b = ((u64)(0x7000 + (512 << 4)) | ((u64)(0x7200 + (448 << 4)) << 16) | ((u64)(0) << 32));
    gGfx.db.clear0.rgbaq = 0x3F80000000000000;
    gGfx.db.draw0.xyoffset1 = ((u64)(0x7000) | ((u64)(0x7200) << 32));
    gGfx.db.draw0.scissor1 = ((u64)(0) | ((u64)(512 - 1) << 16) | ((u64)(0) << 32) | ((u64)(448 - 1) << 48));
    gGfx.db.draw0.zbuf1 = ((u64)(0xE0) | ((u64)(0x31) << 24) | ((u64)(0) << 32));
    gGfx.db.clear1.xyz2a = ((u64)(0x7000) | ((u64)(0x7200) << 16) | ((u64)(0) << 32));
    gGfx.db.clear1.xyz2b = ((u64)(0x7000 + (512 << 4)) | ((u64)(0x7200 + (448 << 4)) << 16) | ((u64)(0) << 32));
    gGfx.db.clear1.rgbaq = 0x3F80000000000000;
    gGfx.db.disp[0].dispfb = (0x00 | (8 << 9));
    gGfx.db.draw0.frame1 = ((u64)(0x00) | ((u64)(8) << 16) | ((u64)(0) << 24) | ((u64)(0) << 32));
    gGfx.db.disp[1].dispfb = (0x70 | (8 << 9));
    gGfx.db.draw1.frame1 = ((u64)(0x70) | ((u64)(8) << 16) | ((u64)(0) << 24) | ((u64)(0) << 32));
    gGfx.db.draw1.xyoffset1 = ((u64)(0x7000) | ((u64)(0x7200) << 32));
    gGfx.db.draw1.scissor1 = ((u64)(0) | ((u64)(512 - 1) << 16) | ((u64)(0) << 32) | ((u64)(448 - 1) << 48));
    gGfx.db.draw1.zbuf1 = ((u64)(0xE0) | ((u64)(0x31) << 24) | ((u64)(0) << 32));
    FlushCache(0);
}


void Gfx_SyncField(void) {
    gGfx.field = sceGsSyncV(0) == 0;
}






void Gfx_SetDisplayRegs(s32 field, s32 blend) {
    SaveData * __ptr32 __uptr save = gSaveData;
    s32 odd = gGfx.frame & 1;
    s32 dy = save->screenY * 2;
    s32 dx = save->screenX * 4 + 0x27C;
    u64 size = 0x1BF9FF02000000;
    u64 display2 = dx | ((u64)(dy + 0x32) << 12) | size;
    u64 display1 = dx | ((u64)(dy + 0x33) << 12) | size;

    *((volatile u64 * __ptr32 __uptr )0x12000000) = (blend & 1) ? 0x7F23 : 0xFF23;
    *((volatile u64 * __ptr32 __uptr )0x12000090) = !odd ? (0x70 | (8 << 9)) : (0x00 | (8 << 9));
    *((volatile u64 * __ptr32 __uptr )0x120000A0) = display2;
    *((volatile u64 * __ptr32 __uptr )0x12000070) = !odd ? (0x70 | (8 << 9)) : (0x00 | (8 << 9));
    *((volatile u64 * __ptr32 __uptr )0x12000080) = display1;
    *((volatile u64 * __ptr32 __uptr )0x120000D0) = 0;
}


void Gfx_Init(void) {
    sceGsDBuff db;
    u64 pkt[12] = {
        ((u64)(5) | ((u64)(1) << 15) | ((u64)(0) << 58) | ((u64)(1) << 60)), 0xE,
        0, 0x49,
        0, 0x22,
        0, 0x45,
        0, 0x08,
        0, 0x09,
    };

    memset(&gGfx, 0, sizeof(gGfx));
    sceGsResetPath();
    sceGsResetGraph(0, 1, 2, 1);
    Dma_SendGif((u32)pkt, 6);
    sceGsResetGraph(0, 1, 2, 1);
    sceGsSetDefDBuff(&db, 0, 640, 448, 2, 0x31, 1);
    FlushCache(0);
    sceGsSyncV(0);
    sceGsPutDrawEnv(db.giftag0);
    sceGsSyncPath(0, 0);
    sceGsPutDrawEnv(db.giftag1);
    sceGsSyncPath(0, 0);
    Gfx_SyncField();
    Gfx_InitDrawEnv();
}


void Gfx_BeginFrame(void) {
    Dbg_BeginFrame();
    BtlObj_RebuildTable();
    Fade_UpdateAll();
}





void Gfx_EndFrame(s32 vsyncs) {
    Fade_DrawScreen();


    extern void PortQuit_Draw(int vsyncs);
    PortQuit_Draw(vsyncs);

    FontIcon_Tick(vsyncs);
    PadWatch_Update();
    PadWatch_Draw();
    Dbg_ProfColor(gBattleProf, 0x80404040);
    Dbg_EndFrame();
    Vu0_CheckState();
    sceGsSyncPath(0, 0);
    Vsync_Wait(vsyncs);
    gGfx.frame++;
    gGfx.field = gGfx.field == 0;
    sceGsSwapDBuff(&gGfx.db, gGfx.frame);
    Gfx_SetDisplayRegs(gGfx.field, 1);
    sceGsSyncPath(0, 0);
}


s32 Gfx_Stub102118(void) {
    return 1;
}


void Gfx_ClearScreen(s32 fbmsk, u32 rgba) {
    Dma_AddFrame(((gGfx.frame & 1) ? 0x00 : 0x70), 8, fbmsk);
    Dma_AddScissor(0, 512 - 1, 0, 448 - 1);
    Dma_AddZbuf(0xE0, 1);
    Dma_AddFillRect(0x7000 >> 4, 0x7200 >> 4, 512, 448, rgba);
    Dma_AddZbuf(0xE0, 0);
    Dma_AddFrame(((gGfx.frame & 1) ? 0x00 : 0x70), 8, 0);
}


void Gfx_AddDefaultEnv(void) {
    GsQword * __ptr32 __uptr p = (GsQword * __ptr32 __uptr )Dma_BeginDirect();

    Gfx_PutDefaultEnv(&p);
    Dma_EndDirect((u64 * __ptr32 __uptr )p);
}


void Gfx_PutDefaultEnv(GsQword * __ptr32 __uptr *pp) {
    (*pp)->d[0] = ((u64)(12) | ((u64)(1) << 15) | ((u64)(0) << 58) | ((u64)(1) << 60));
    (*pp)->d[1] = 0xE;
    (*pp)++;
    (*pp)->d[0] = 0x8000000000;
    (*pp)->d[1] = 0x3B;
    (*pp)++;
    (*pp)->d[0] = ((u64)(0x7000) | ((u64)(0x7200) << 32));
    (*pp)->d[1] = 0x18;
    (*pp)++;
    (*pp)->d[0] = ((u64)(0) | ((u64)(512 - 1) << 16) | ((u64)(0) << 32) | ((u64)(448 - 1) << 48));
    (*pp)->d[1] = 0x40;
    (*pp)++;
    (*pp)->d[0] = (!(gGfx.frame & 1) ? ((u64)(0x70) | ((u64)(8) << 16) | ((u64)(0) << 24) | ((u64)(0) << 32)) : ((u64)(0x00) | ((u64)(8) << 16) | ((u64)(0) << 24) | ((u64)(0) << 32)));
    (*pp)->d[1] = 0x4C;
    (*pp)++;
    (*pp)->d[0] = 0x50000;
    (*pp)->d[1] = 0x47;
    (*pp)++;
    (*pp)->d[0] = 0;
    (*pp)->d[1] = 0x4A;
    (*pp)++;
    (*pp)->d[0] = ((u64)(0xE0) | ((u64)(0x31) << 24) | ((u64)(0) << 32));
    (*pp)->d[1] = 0x4E;
    (*pp)++;
    (*pp)->d[0] = 0x44;
    (*pp)->d[1] = 0x42;
    (*pp)++;
    (*pp)->d[0] = ((u64)(1) | ((u64)(1) << 2) | ((u64)(0) << 4) | ((u64)(0) << 14) | ((u64)(0) << 24) | ((u64)(0) << 34));
    (*pp)->d[1] = 0x08;
    (*pp)++;
    (*pp)->d[0] = 1;
    (*pp)->d[1] = 0x1A;
    (*pp)++;
    (*pp)->d[0] = 1;
    (*pp)->d[1] = 0x46;
    (*pp)++;
    (*pp)->d[0] = 0x60;
    (*pp)->d[1] = 0x14;
    (*pp)++;
}


void Gfx_Stub102438(void) {
}


void Gfx_Stub102440(void) {
}


void Gfx_MarkPass(s32 pass) {
}


void Gfx_Stub102450(void) {
}
