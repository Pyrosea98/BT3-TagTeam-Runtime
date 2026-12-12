# 1 "/src/port/build/gen/src/src/sys/gfx_ot.c"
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
# 1 "/src/port/build/gen/src/src/sys/gfx_ot.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/port/build/gen/src/src/sys/gfx_ot.c" 2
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
# 3 "/src/port/build/gen/src/src/sys/gfx_ot.c" 2
# 1 "include/sys/gfx_ot.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/gfx_ot.h" 2
# 19 "include/sys/gfx_ot.h"
typedef struct OtPrim {
               u16 qwc;
               u16 tagId;
               struct OtPrim * __ptr32 __uptr next;
               u32 vif[2];
} OtPrim;


typedef struct OtEntry {
               OtPrim * __ptr32 __uptr head;
               OtPrim * __ptr32 __uptr tail;
} OtEntry;


typedef struct OtSlot {
               OtEntry layer[2];
} OtSlot;


typedef struct Ot {
               OtSlot * __ptr32 __uptr slots[3];
               s32 unkC;
               u64 alpha1[2];
               u64 alpha2[2];
               void * __ptr32 __uptr headBuf[2];
               void * __ptr32 __uptr buf;
               s32 cur;
               s32 bufSize;
               s32 unk44;
} Ot;

extern Ot * __ptr32 __uptr gOt;
extern OtPrim * __ptr32 __uptr gOtHead;
extern OtPrim * __ptr32 __uptr gOtTail;
extern u32 * __ptr32 __uptr gOtCur;
extern OtSlot * __ptr32 __uptr gOtFirst;
extern OtSlot * __ptr32 __uptr gOtZ;
extern OtSlot * __ptr32 __uptr gOtLast;

void Ot_Init(void);
void Ot_Term(void);
void Ot_SetDefaultAlpha(void);
void Ot_ResetCursor(void);
s32 Ot_Reset(void);
s32 Ot_ResetEntries(OtEntry *entry, s32 count);
void Ot_SetLayerAlpha(s32 layer, u64 *alpha);
void Ot_Add(OtPrim *prim, OtEntry *entry);
void Ot_AddChain(OtPrim *first, OtPrim *last, OtEntry *entry);
void Ot_Link(OtEntry *entry, s32 count);
s32 Ot_Draw(void);
s32 Ot_Send(void);
void Ot_AddEnv(s32 test);
void Ot_AddRestoreEnv(void);
s32 Ot_Stub102C60(void);
s32 Ot_Stub102C68(void);
s32 Ot_GetCapacity(void);
void Ot_SetBuffer(void *buf, s32 size);
void Ot_InitLayers(void);
void Ot_FreeLayers(void);
OtPrim *Ot_NewHead(s32 layer);
void Ot_BuildHeads(s32 layer);
s32 Ot_Align64(s32 size);
# 4 "/src/port/build/gen/src/src/sys/gfx_ot.c" 2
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
# 5 "/src/port/build/gen/src/src/sys/gfx_ot.c" 2
# 38 "/src/port/build/gen/src/src/sys/gfx_ot.c"
extern void *memset(void *dst, s32 c, u32 size);
extern void *memcpy(void *dst, const void *src, u32 size);


extern s32 BtlStage_IsReady(void);


typedef struct OtView {
                u8 unk0[0x200];
                s32 scissorX0;
                s32 scissorX1;
                s32 scissorY0;
                s32 scissorY1;
} OtView;
extern OtView * __ptr32 __uptr gBtlCamView;


void Ot_Init(void) {
    void * __ptr32 __uptr buf;

    gOt = Heap_Alloc(sizeof(Ot), 0x20, 0, 2);
    memset(gOt, 0, sizeof(Ot));
    gOt->bufSize = Ot_Align64(0x68FFF);
    gOt->bufSize += 0xA000;
    buf = ({ __auto_type __r2l1 = (Ot_Align64(gOt->bufSize + ((0x1000 + 2) * 2) * sizeof(OtEntry))); Heap_Alloc(__r2l1, 0x20, 0, 2); });
    memset(buf, 0, 4);
    Ot_SetBuffer(buf, gOt->bufSize);
    Ot_ResetCursor();
    Ot_InitLayers();
    Ot_ResetEntries(gOtFirst->layer, ((0x1000 + 2) * 2));
}


void Ot_Term(void) {
    Ot_FreeLayers();
    Heap_Free(gOt->buf);
    Heap_Free(gOt);
    gOt = 0;
}


void Ot_SetDefaultAlpha(void) {
    gOt->alpha1[0] = 0x44;
    gOt->alpha1[1] = 0x48;
    gOt->alpha2[0] = 0x42;
    gOt->alpha2[1] = 0x49;
}


void Ot_ResetCursor(void) {
    gOtCur = gOt->buf;
}
# 102 "/src/port/build/gen/src/src/sys/gfx_ot.c"
s32 Ot_Reset(void) {
    OtSlot * __ptr32 __uptr * __ptr32 __uptr slots;

    gOt->cur = 0;
    slots = &gOt->slots[gOt->cur];
    gOtFirst = slots[0];
    gOtZ = slots[1];
    gOtLast = slots[2];
    Ot_ResetEntries(gOtFirst->layer, ((0x1000 + 2) * 2));
    Ot_ResetCursor();
    return 1;
}

                                                    ;


s32 Ot_ResetEntries(OtEntry *entry, s32 count) {
    OtPrim * __ptr32 __uptr * __ptr32 __uptr tail = &entry->tail;
    s32 i;

    for (i = 0; i < count; i++, tail += 2) {
        *tail = entry->head;
        entry++;
    }
    return 1;
}


void Ot_SetLayerAlpha(s32 layer, u64 *alpha) {
    gOt->alpha1[layer] = *alpha;
    Ot_BuildHeads(layer);
}


void Ot_Add(OtPrim *prim, OtEntry *entry) {
    entry->tail->next = prim;
    entry->tail = prim;
}


void Ot_AddChain(OtPrim *first, OtPrim *last, OtEntry *entry) {
    entry->tail->next = first;
    entry->tail = last;
}


void Ot_Link(OtEntry *entry, s32 count) {
    s32 i;

    gOtHead = 0;
    gOtTail = 0;
    for (i = 0; i < count && gOtHead == 0; i++, entry++) {
        if (entry->tail != entry->head) {
            gOtTail = entry->tail;
            gOtHead = entry->head;
        }
    }
    for (; i < count; i++, entry++) {
        if (entry->tail != entry->head) {
            gOtTail->next = entry->head;
            gOtTail = entry->tail;
        }
    }
}


s32 Ot_Draw(void) {
    Ot_Link(gOtFirst->layer, ((0x1000 + 2) * 2));
    if (BtlStage_IsReady()) {
        Ot_Send();
    }
    return Ot_Reset();
}


s32 Ot_Send(void) {
    OtPrim * __ptr32 __uptr prim;
    u8 * __ptr32 __uptr dst;

    if (gOtTail == 0) {
        return 0;
    }
    Ot_AddEnv(0);
    dst = (u8 * __ptr32 __uptr )Dma_BeginDirect();
    for (prim = gOtHead; prim != 0; prim = prim->next) {
        memcpy(dst, prim + 1, prim->qwc << 4);
        dst += prim->qwc << 4;
    }
    Dma_EndDirect((u64 * __ptr32 __uptr )dst);
    Ot_AddRestoreEnv();
    return 1;
}


void Ot_AddEnv(s32 test) {
    s32 tst = test | 0x5000C;
    u32 pkt[92] = {
        0x10000000 | 22, 0, 0x10000000, 0x50000000 | 22,
        0x8000 | 21, 0x10000000, 0xE, 0,
        (!(gGfx.frame & 1) ? ((u64)(0x70) | ((u64)(8) << 16) | ((u64)(0) << 24) | ((u64)(0) << 32)) : ((u64)(0x00) | ((u64)(8) << 16) | ((u64)(0) << 24) | ((u64)(0) << 32))), 0, 0x4C, 0,
        (!(gGfx.frame & 1) ? ((u64)(0x70) | ((u64)(8) << 16) | ((u64)(0) << 24) | ((u64)(0) << 32)) : ((u64)(0x00) | ((u64)(8) << 16) | ((u64)(0) << 24) | ((u64)(0) << 32))), 0, 0x4D, 0,
        ((u64)(0xE0) | ((u64)(0x31) << 24) | ((u64)(0) << 32)), 0, 0x4E, 0,
        ((u64)(0xE0) | ((u64)(0x31) << 24) | ((u64)(0) << 32)), 0, 0x4F, 0,
        0x7000, 0x7200, 0x18, 0,
        0x7000, 0x7200, 0x19, 0,
        ((u64)(gBtlCamView->scissorX0) | ((u64)(gBtlCamView->scissorX1) << 16) | ((u64)(gBtlCamView->scissorY0) << 32) | ((u64)(gBtlCamView->scissorY1) << 48)),
        ((u64)(gBtlCamView->scissorX0) | ((u64)(gBtlCamView->scissorX1) << 16) | ((u64)(gBtlCamView->scissorY0) << 32) | ((u64)(gBtlCamView->scissorY1) << 48)) >> 32, 0x40, 0,
        ((u64)(gBtlCamView->scissorX0) | ((u64)(gBtlCamView->scissorX1) << 16) | ((u64)(gBtlCamView->scissorY0) << 32) | ((u64)(gBtlCamView->scissorY1) << 48)),
        ((u64)(gBtlCamView->scissorX0) | ((u64)(gBtlCamView->scissorX1) << 16) | ((u64)(gBtlCamView->scissorY0) << 32) | ((u64)(gBtlCamView->scissorY1) << 48)) >> 32, 0x41, 0,
        0x44, 0, 0x42, 0,
        0x44, 0, 0x43, 0,
        ((u64)(0xE0) | ((u64)(0x31) << 24) | ((u64)(0) << 32)), 1, 0x4E, 0,
        ((u64)(0xE0) | ((u64)(0x31) << 24) | ((u64)(0) << 32)), 1, 0x4F, 0,
        tst, (u64)tst >> 32, 0x47, 0,
        tst, (u64)tst >> 32, 0x48, 0,
        0x60, 0, 0x14, 0,
        0x60, 0, 0x14 + 1, 0,
        0, 0, 0x08, 0,
        0, 0, 0x09, 0,
        0, 0, 0x4A, 0,
        0, 0, 0x4B, 0,
        1, 0, 0x46, 0,
    };

    Dma_AddData(pkt, sizeof(pkt));
}


void Ot_AddRestoreEnv(void) {
    u32 pkt[36] = {
        0x10000000 | 8, 0, 0x10000000, 0x50000000 | 8,
        0x8000 | 7, 0x10000000, 0xE, 0,
        0x44, 0, 0x42, 0,
        0x44, 0, 0x43, 0,
        ((u64)(0xE0) | ((u64)(0x31) << 24) | ((u64)(0) << 32)), 1, 0x4E, 0,
        0x70000, 0, 0x47, 0,
        0, 0, 0x14, 0,
        1, 0, 0x46, 0,
        5, 0, 0x08, 0,
    };

    Dma_AddData(pkt, sizeof(pkt));
}


s32 Ot_Stub102C60(void) {
    return 0;
}


s32 Ot_Stub102C68(void) {
    return 0;
}


s32 Ot_GetCapacity(void) {
    if (gOtCur == 0) {
        return 0;
    }
    if (gOt == 0) {
        return 0;
    }
    if (gOt->buf == 0) {
        return 0;
    }
    return gOt->bufSize - 0x10;
}


void Ot_SetBuffer(void *buf, s32 size) {
    gOt->buf = buf;
    gOt->slots[0] = (OtSlot * __ptr32 __uptr )((u8 * __ptr32 __uptr )buf + size);
    gOt->slots[1] = gOt->slots[0] + 1;
    gOt->slots[2] = gOt->slots[1] + 0x1000;
    gOtFirst = gOt->slots[0];
    gOtZ = gOt->slots[1];
    gOtLast = gOt->slots[2];
}


void Ot_InitLayers(void) {
    s32 i;

    Ot_SetDefaultAlpha();
    for (i = 0; i < 2; i++) {
        gOt->headBuf[i] = Heap_Alloc((0x1000 + 2) * 0x40, 0x20, 0, 2);
        memset(gOt->headBuf[i], 0, (0x1000 + 2) * 0x40);
        Ot_BuildHeads(i);
    }
}


void Ot_FreeLayers(void) {
    s32 i;

    for (i = 0; i < 2; i++) {
        if (gOt->headBuf[i] != 0) {
            Heap_Free(gOt->headBuf[i]);
            gOt->headBuf[i] = 0;
        }
    }
}


OtPrim *Ot_NewHead(s32 layer) {
    u32 * __ptr32 __uptr p = gOtCur;

    gOtCur = p + 0x40 / 4;
    p[0] = 0x20000000 | 3;
    p[2] = 0x10000000;
    p[3] = 0x50000000 | 3;
    ((u64 * __ptr32 __uptr )p)[2] = ((u64)(2) | ((u64)(1) << 15) | ((u64)(0) << 58) | ((u64)(1) << 60));
    ((u64 * __ptr32 __uptr )p)[3] = 0xE;
    ((u64 * __ptr32 __uptr )p)[5] = 0x42;
    ((u64 * __ptr32 __uptr )p)[7] = 0x43;
    p[1] = 0;
    ((u64 * __ptr32 __uptr )p)[4] = gOt->alpha1[layer];
    ((u64 * __ptr32 __uptr )p)[6] = gOt->alpha2[layer];
    return (OtPrim * __ptr32 __uptr )p;
}


void Ot_BuildHeads(s32 layer) {
    u32 * __ptr32 __uptr saved = gOtCur;
    OtSlot * __ptr32 __uptr slot;
    s32 i;

    gOtCur = gOt->headBuf[layer];
    slot = gOt->slots[0];
    for (i = 0; i < (0x1000 + 2); i++) {
        slot->layer[layer].head = Ot_NewHead(layer);
        slot++;
    }
    gOtCur = saved;
}


s32 Ot_Align64(s32 size) {
    if (size & 0x3F) {
        size = size / 64 * 64 + 64;
    }
    return size;
}
