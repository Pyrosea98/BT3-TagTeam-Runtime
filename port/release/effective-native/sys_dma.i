# 1 "/src/src/sys/dma.c"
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
# 1 "/src/src/sys/dma.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/sys/dma.c" 2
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
# 3 "/src/src/sys/dma.c" 2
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
# 4 "/src/src/sys/dma.c" 2


extern void *memcpy(void *dst, const void *src, u32 size);


extern void FlushCache(s32 mode);
extern u32 sceSifSetDma(SifDmaData *data, s32 count);
extern s32 sceSifDmaStat(u32 id);

extern u32 gDmaBuf[2];
extern u32 gDmaBufEnd[2];
extern s32 gDmaBufSize;
extern s32 gDmaBufIdx;
extern u32 * __ptr32 __uptr gDmaCur;
extern s32 gDmaVif1Started;







static s32 sPortDmaSize = 0x100000;





void Dma_InitBuffers(void) {

    extern unsigned Port_GameBigAlloc(int size);
    gDmaBuf[0] = Port_GameBigAlloc(0x400000);
    gDmaBuf[1] = gDmaBuf[0] != 0 ? Port_GameBigAlloc(0x400000) : 0;
    if (gDmaBuf[0] != 0 && gDmaBuf[1] != 0) {
        sPortDmaSize = 0x400000;
    } else {
        gDmaBuf[0] = (u32)Heap_Alloc(sPortDmaSize, 0x20, 0, 2);
        gDmaBuf[1] = (u32)Heap_Alloc(sPortDmaSize, 0x20, 0, 2);
    }




    gDmaBufEnd[0] = gDmaBuf[0] + sPortDmaSize;
    gDmaBufEnd[1] = gDmaBuf[1] + sPortDmaSize;
    gDmaBufSize = sPortDmaSize;
    gDmaCur = (u32 * __ptr32 __uptr )gDmaBuf[0];
    gDmaBufIdx = 0;
}


void Dma_AddData(void *src, s32 size) {
    memcpy(gDmaCur, src, size);
    gDmaCur = (u32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )gDmaCur + size / 16 * 16);
}


void Dma_AddRef(void *addr, s32 size) {
    u32 * __ptr32 __uptr tag = gDmaCur;

    tag[0] = 0x30000000 + size / 16;
    tag[1] = (u32)addr;
    tag[2] = 0;
    tag[3] = 0;
    tag += 4;
    gDmaCur = tag;
}


void Dma_AddNext(void *addr, u32 *retTag) {
    u32 * __ptr32 __uptr tag = gDmaCur;

    tag[0] = 0x20000000;
    tag[1] = (u32)addr;
    tag[2] = 0;
    tag[3] = 0;
    tag += 4;
    retTag[1] = (u32)tag;
    gDmaCur = tag;
}


void Dma_Flush(void) {
    u32 * __ptr32 __uptr p = gDmaCur;

    p[0] = 0x10000000 | 2;
    p[1] = 0;
    p[2] = 0x10000000;
    p[3] = 0x50000000 | 2;
    p += 4;
    ((u64 * __ptr32 __uptr )p)[0] = ((u64)(1) | ((u64)(1) << 15) | ((u64)(0) << 58) | ((u64)(1) << 60));
    ((u64 * __ptr32 __uptr )p)[1] = 0xE;
    p += 4;
    ((u64 * __ptr32 __uptr )p)[0] = 0;
    ((u64 * __ptr32 __uptr )p)[1] = 0x61;
    p += 4;
    p[0] = 0x70000000;
    p[1] = 0;
    p[2] = 0;
    p[3] = 0;

    {

        extern void Port_DmaOverflow(long used, long size);
        if ((u32)(p + 4) > gDmaBufEnd[gDmaBufIdx]) {
            Port_DmaOverflow((long)((u8 * __ptr32 __uptr )(p + 4) - (u8 * __ptr32 __uptr )gDmaBuf[gDmaBufIdx]), gDmaBufEnd[gDmaBufIdx] - gDmaBuf[gDmaBufIdx]);
        }
    }

    Dma_SendVif1(gDmaBuf[gDmaBufIdx]);
    gDmaBufIdx ^= 1;
    gDmaCur = (u32 * __ptr32 __uptr )gDmaBuf[gDmaBufIdx];
}


void *Dma_Alloc(s32 size) {
    u32 * __ptr32 __uptr p = gDmaCur;

    gDmaCur = (u32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )gDmaCur + size / 16 * 16);
    return p;
}


u64 *Dma_BeginDirect(void) {
    u128 * __ptr32 __uptr tag = (u128 * __ptr32 __uptr )gDmaCur;


    tag->lo = 0;
    tag->hi = 0;



    return (u64 * __ptr32 __uptr )(tag + 1);
}


void Dma_EndDirect(u64 *end) {
    u32 * __ptr32 __uptr tag = gDmaCur;
    s32 qwc;

    if ((u32 * __ptr32 __uptr )end != tag + 4) {
        qwc = (((u8 * __ptr32 __uptr )end - (u8 * __ptr32 __uptr )tag) >> 4) - 1;
        tag[0] = 0x10000000 | qwc;
        tag[1] = 0;
        tag[2] = 0x10000000;
        tag[3] = 0x50000000 | qwc;
        FlushCache(0);
        gDmaCur = (u32 * __ptr32 __uptr )end;
    }
}


void Dma_ResetBuffers(void) {
    ((u32 * __ptr32 __uptr )gDmaBuf[0])[0] = 0x70000000;
    ((u32 * __ptr32 __uptr )gDmaBuf[0])[1] = 0;
    ((u32 * __ptr32 __uptr )gDmaBuf[0])[2] = 0;
    ((u32 * __ptr32 __uptr )gDmaBuf[0])[3] = 0;
    ((u32 * __ptr32 __uptr )gDmaBuf[1])[0] = 0x70000000;
    ((u32 * __ptr32 __uptr )gDmaBuf[1])[1] = 0;
    ((u32 * __ptr32 __uptr )gDmaBuf[1])[2] = 0;
    ((u32 * __ptr32 __uptr )gDmaBuf[1])[3] = 0;
    gDmaCur = (u32 * __ptr32 __uptr )gDmaBuf[gDmaBufIdx];
}


s32 Dma_GetBufSize(void) {
    return gDmaBufSize;
}


s32 Dma_GetUsedSize(void) {
    return (u32)gDmaCur - gDmaBuf[gDmaBufIdx];
}


s32 Dma_GetFreeSize(void) {
    return Dma_GetBufSize() - Dma_GetUsedSize();
}


void Dma_LendBufferTails(u32 *tail0, u32 *tail1, s32 *size) {
    gDmaBufSize = 0x51000;
    gDmaBufEnd[0] = gDmaBuf[0] + 0x51000;
    gDmaBufEnd[1] = gDmaBuf[1] + 0x51000;
    *tail0 = gDmaBufEnd[0];
    *tail1 = gDmaBufEnd[1];

    *size = 0x100000 - 0x51000;



}


void Dma_ReclaimBufferTails(void) {
    gDmaBufSize = sPortDmaSize;
    gDmaBufEnd[0] = gDmaBuf[0] + sPortDmaSize;
    gDmaBufEnd[1] = gDmaBuf[1] + sPortDmaSize;
}


void Dma_InitController(void) {
    *((volatile u32 * __ptr32 __uptr )0x1000E000) = 1;
    *((volatile u32 * __ptr32 __uptr )0x1000E020) = 0x83FF0002;
    *((volatile u32 * __ptr32 __uptr )0x1000E010) = 0;
}


void Dma_WaitCond(void) {
# 222 "/src/src/sys/dma.c"
}


void Dma_WaitVu1(void) {
# 235 "/src/src/sys/dma.c"
}


void Dma_SendVif1(u32 chain) {
    if (gDmaVif1Started) {
        Dma_WaitCond();
        gDmaVif1Started = 1;
    }
    while (*((volatile u32 * __ptr32 __uptr )0x10003C00) & 0x1F000003) {
    }
    Dma_WaitVu1();
    while (*((volatile u32 * __ptr32 __uptr )0x10003020) & 0xC00) {
    }
    *((volatile u32 * __ptr32 __uptr )0x10009020) = 0;
    *((volatile u32 * __ptr32 __uptr )0x10009030) = (chain);
    *((volatile u32 * __ptr32 __uptr )0x1000E010) = 2;
    FlushCache(0);
    *Port_DmaChcr(1) = 0x145;
}


void Dma_SendVif1Sync(u32 chain) {
    Dma_WaitCond();
    while (*((volatile u32 * __ptr32 __uptr )0x10003C00) & 0x1F000003) {
    }
    Dma_WaitVu1();
    while (*((volatile u32 * __ptr32 __uptr )0x10003020) & 0xC00) {
    }
    *((volatile u32 * __ptr32 __uptr )0x10009020) = 0;
    *((volatile u32 * __ptr32 __uptr )0x10009030) = (chain);
    *((volatile u32 * __ptr32 __uptr )0x1000E010) = 2;
    FlushCache(0);
    *Port_DmaChcr(1) = 0x145;
    Dma_WaitCond();
    while (*((volatile u32 * __ptr32 __uptr )0x10003C00) & 0x1F000003) {
    }
    Dma_WaitVu1();
    while (*((volatile u32 * __ptr32 __uptr )0x10003020) & 0xC00) {
    }
}


void Dma_SendVif1Spr(u32 chain) {
    Dma_WaitCond();
    while (*((volatile u32 * __ptr32 __uptr )0x10003C00) & 0x1F000003) {
    }
    Dma_WaitVu1();
    while (*((volatile u32 * __ptr32 __uptr )0x10003020) & 0xC00) {
    }
    *((volatile u32 * __ptr32 __uptr )0x10009020) = 0;
    *((volatile u32 * __ptr32 __uptr )0x10009030) = chain | 0x80000000;
    *((volatile u32 * __ptr32 __uptr )0x1000E010) = 2;
    FlushCache(0);
    *Port_DmaChcr(1) = 0x145;
}


void Dma_SendVif1SprSync(u32 chain) {
    Dma_WaitCond();
    while (*((volatile u32 * __ptr32 __uptr )0x10003C00) & 0x1F000003) {
    }
    Dma_WaitVu1();
    while (*((volatile u32 * __ptr32 __uptr )0x10003020) & 0xC00) {
    }
    *((volatile u32 * __ptr32 __uptr )0x10009020) = 0;
    *((volatile u32 * __ptr32 __uptr )0x10009030) = chain | 0x80000000;
    *((volatile u32 * __ptr32 __uptr )0x1000E010) = 2;
    FlushCache(0);
    *Port_DmaChcr(1) = 0x145;
    Dma_WaitCond();
    while (*((volatile u32 * __ptr32 __uptr )0x10003C00) & 0x1F000003) {
    }
    Dma_WaitVu1();
    while (*((volatile u32 * __ptr32 __uptr )0x10003020) & 0xC00) {
    }
}


void Dma_SendGifChain(u32 chain) {
    do {
        while (*Port_DmaChcr(2) & 0x100) {
        }
    } while (*((volatile u32 * __ptr32 __uptr )0x10003020) & 0xC00);
    *((volatile u32 * __ptr32 __uptr )0x1000A020) = 0;
    *((volatile u32 * __ptr32 __uptr )0x1000A030) = (chain);
    *((volatile u32 * __ptr32 __uptr )0x1000E010) = 4;
    FlushCache(0);
    *Port_DmaChcr(2) = 0x145;
}


void Dma_SendGifChainSync(u32 chain) {
    do {
        while (*Port_DmaChcr(2) & 0x100) {
        }
    } while (*((volatile u32 * __ptr32 __uptr )0x10003020) & 0xC00);
    *((volatile u32 * __ptr32 __uptr )0x1000A020) = 0;
    *((volatile u32 * __ptr32 __uptr )0x1000A030) = (chain);
    *((volatile u32 * __ptr32 __uptr )0x1000E010) = 4;
    FlushCache(0);
    *Port_DmaChcr(2) = 0x145;
    do {
        while (*Port_DmaChcr(2) & 0x100) {
        }
    } while (*((volatile u32 * __ptr32 __uptr )0x10003020) & 0xC00);
}


void Dma_SendGifNoWait(u32 addr, u32 qwc) {
    do {
        while (*Port_DmaChcr(2) & 0x100) {
        }
    } while (*((volatile u32 * __ptr32 __uptr )0x10003020) & 0xC00);
    *((volatile u32 * __ptr32 __uptr )0x1000A020) = qwc;
    *((volatile u32 * __ptr32 __uptr )0x1000A010) = (addr);
    FlushCache(0);
    *Port_DmaChcr(2) = 0x101;
}


void Dma_SendGif(u32 addr, u32 qwc) {
    do {
        while (*Port_DmaChcr(2) & 0x100) {
        }
    } while (*((volatile u32 * __ptr32 __uptr )0x10003020) & 0xC00);
    *((volatile u32 * __ptr32 __uptr )0x1000A020) = qwc;
    *((volatile u32 * __ptr32 __uptr )0x1000A010) = (addr);
    FlushCache(0);
    *Port_DmaChcr(2) = 0x101;
    do {
        while (*Port_DmaChcr(2) & 0x100) {
        }
    } while (*((volatile u32 * __ptr32 __uptr )0x10003020) & 0xC00);
}


void Dma_WaitGif(void) {
    do {
        while (*Port_DmaChcr(2) & 0x100) {
        }
    } while (*((volatile u32 * __ptr32 __uptr )0x10003020) & 0xC00);
}


void Dma_SendToIop(void *iopAddr, void *data, s32 size) {
    SifDmaData dma;
    u32 id;

    dma.addr = iopAddr;
    dma.data = data;
    dma.size = size;
    dma.mode = 0;
    FlushCache(0);
    id = sceSifSetDma(&dma, 1);
    while (sceSifDmaStat(id) >= 0) {
    }
}


void Dma_AddTexFlush(void) {
    u32 pkt[12] = {
        0x10000000 | 2, 0, 0x10000000, 0x50000000 | 2,
        0x8000 | 1, 0x10000000, 0xE, 0,
        0, 0, 0x3F, 0,
    };

    Dma_AddData(pkt, sizeof(pkt));
}


void Dma_AddFrame(s32 fbp, s32 fbw, s32 fbmsk) {
    u64 frame = ((u64)(fbp) | ((u64)(fbw) << 16) | ((u64)(0) << 24) | ((u64)(fbmsk) << 32));
    u32 pkt[16] = {
        0x10000000 | 3, 0, 0x10000000, 0x50000000 | 3,
        0x8000 | 2, 0x10000000, 0xE, 0,
        frame, frame >> 32, 0x4C, 0,
        frame, frame >> 32, 0x4D, 0,
    };

    Dma_AddData(pkt, sizeof(pkt));
}


void Dma_AddClamp(s32 wms, s32 wmt, s32 minu, s32 maxu, s32 minv, s32 maxv) {
    u64 clamp = ((u64)(wms) | ((u64)(wmt) << 2) | ((u64)(minu) << 4) | ((u64)(maxu) << 14) | ((u64)(minv) << 24) | ((u64)(maxv) << 34));
    u32 pkt[16] = {
        0x10000000 | 3, 0, 0x10000000, 0x50000000 | 3,
        0x8000 | 2, 0x10000000, 0xE, 0,
        clamp, clamp >> 32, 0x08, 0,
        clamp, clamp >> 32, 0x09, 0,
    };

    Dma_AddData(pkt, sizeof(pkt));
}


void Dma_AddScissor(s32 x0, s32 x1, s32 y0, s32 y1) {
    u64 scissor = ((u64)(x0) | ((u64)(x1) << 16) | ((u64)(y0) << 32) | ((u64)(y1) << 48));
    u32 pkt[16] = {
        0x10000000 | 3, 0, 0x10000000, 0x50000000 | 3,
        0x8000 | 2, 0x10000000, 0xE, 0,
        scissor, scissor >> 32, 0x40, 0,
        scissor, scissor >> 32, 0x41, 0,
    };

    Dma_AddData(pkt, sizeof(pkt));
}


void Dma_AddXyOffset(s32 x, s32 y) {
    u32 pkt[16] = {
        0x10000000 | 3, 0, 0x10000000, 0x50000000 | 3,
        0x8000 | 2, 0x10000000, 0xE, 0,
        ((u64)(x << 4) | ((u64)(y << 4) << 32)), ((u64)(x << 4) | ((u64)(y << 4) << 32)) >> 32, 0x18, 0,
        ((u64)(x << 4) | ((u64)(y << 4) << 32)), ((u64)(x << 4) | ((u64)(y << 4) << 32)) >> 32, 0x19, 0,
    };

    Dma_AddData(pkt, sizeof(pkt));
}


void Dma_AddZbuf(s32 zbp, s32 zmsk) {
    u32 pkt[12] = {
        0x10000000 | 2, 0, 0x10000000, 0x50000000 | 2,
        0x8000 | 1, 0x10000000, 0xE, 0,
        ((u64)(zbp) | ((u64)(0x31) << 24) | ((u64)(zmsk) << 32)), ((u64)(zbp) | ((u64)(0x31) << 24) | ((u64)(zmsk) << 32)) >> 32, 0x4E, 0,
    };

    Dma_AddData(pkt, sizeof(pkt));
}


void Dma_AddTex0(u64 tex0) {
    u32 pkt[12] = {
        0x10000000 | 2, 0, 0x10000000, 0x50000000 | 2,
        0x8000 | 1, 0x10000000, 0xE, 0,
        tex0, tex0 >> 32, 0x06, 0,
    };

    Dma_AddData(pkt, sizeof(pkt));
}


void Dma_AddTex1(u64 tex1) {
    u32 pkt[12] = {
        0x10000000 | 2, 0, 0x10000000, 0x50000000 | 2,
        0x8000 | 1, 0x10000000, 0xE, 0,
        tex1, tex1 >> 32, 0x14, 0,
    };

    Dma_AddData(pkt, sizeof(pkt));
}


void Dma_AddFba(s32 fba) {
    u32 pkt[12] = {
        0x10000000 | 2, 0, 0x10000000, 0x50000000 | 2,
        0x8000 | 1, 0x10000000, 0xE, 0,
        (u64)fba, (u64)fba >> 32, 0x4A, 0,
    };

    Dma_AddData(pkt, sizeof(pkt));
}


void Dma_AddColClamp(u64 clamp) {
    u32 pkt[12] = {
        0x10000000 | 2, 0, 0x10000000, 0x50000000 | 2,
        0x8000 | 1, 0x10000000, 0xE, 0,
        clamp, clamp >> 32, 0x46, 0,
    };

    Dma_AddData(pkt, sizeof(pkt));
}


void Dma_AddAlpha(u64 alpha) {
    u32 pkt[12] = {
        0x10000000 | 2, 0, 0, 0x50000000 | 2,
        0x8000 | 1, 0x10000000, 0xE, 0,
        0, 0, 0x42, 0,
    };

    pkt[8] = alpha;
    pkt[9] = alpha >> 32;
    Dma_AddData(pkt, sizeof(pkt));
}


s32 Dma_Stub101870(void) {
    return 0;
}


void Dma_AddFillRect(s32 x, s32 y, s32 w, s32 h, u32 rgba) {
    s32 n = w / 32;
    u64 * __ptr32 __uptr p = Dma_BeginDirect();
    u64 * __ptr32 __uptr tag;
    s32 i;

    p[0] = ((u64)(5) | ((u64)(0) << 15) | ((u64)(0) << 58) | ((u64)(1) << 60));
    p[1] = 0xE;
    p += 2;
    p[0] = 0x44;
    p[1] = 0x42;
    p += 2;
    p[0] = 0x30000;
    p[1] = 0x47;
    p += 2;
    p[0] = 0;
    p[1] = 0x4A;
    p += 2;
    p[0] = 0x46;
    p[1] = 0x00;
    p += 2;
    p[0] = (u64)rgba | (0x3F800000ULL << 32);
    p[1] = 0x01;
    p += 2;
    tag = p;
    p += 2;
    for (i = 0; i < n; i++) {
        p[0] = ((u64)((x << 4) + (i * 32 << 4)) | ((u64)(y << 4) << 16) | ((u64)(0) << 32));
        p[1] = ((u64)((x << 4) + ((i * 32 + 32) << 4)) | ((u64)((y + h) << 4) << 16) | ((u64)(0) << 32));
        p += 2;
    }
    tag[0] = ((u64)(n) | ((u64)(1) << 15) | ((u64)(1) << 58) | ((u64)(2) << 60));
    tag[1] = 0x5 | (0x5 << 4);
    Dma_EndDirect(p);
}



void Dma_PutTexStrips(GsQword * __ptr32 __uptr *pp, s32 x0, s32 y0, s32 x1, s32 y1, s32 xFrac, s32 yFrac, s32 u0, s32 v0, s32 u1, s32 v1,
                      s32 uFrac, s32 vFrac, u32 rgba, s32 blend) {
    s32 step = 32;
    s32 n = (u1 - u0) / step;
    s32 w = x1 - x0;
    s32 i;

    (*pp)->d[0] = ((u64)(2) | ((u64)(0) << 15) | ((u64)(0) << 58) | ((u64)(1) << 60));
    (*pp)->d[1] = 0xE;
    (*pp)++;
    (*pp)->d[0] = blend ? 0x156 : 0x116;
    (*pp)->d[1] = 0x00;
    (*pp)++;
    (*pp)->d[0] = (u64)rgba | (0x3F800000ULL << 32);
    (*pp)->d[1] = 0x01;
    (*pp)++;
    (*pp)->d[0] = ((u64)(n) | ((u64)(1) << 15) | ((u64)(1) << 58) | ((u64)(4) << 60));
    (*pp)->d[1] = 0x5353;
    (*pp)++;
    if (w % n == 0) {
        s32 dx = w / n;

        for (i = 0; i < n; i++) {
            (*pp)->d[0] = ((u64)(((u0 + i * step) << 4) + uFrac) | ((u64)((v0 << 4) + vFrac) << 16));
            (*pp)->d[1] = ((u64)(((x0 + i * dx) << 4) + xFrac + 0x7000) | ((u64)(((y0 + 0x720) << 4) + yFrac) << 16) | ((u64)(0) << 32));
            (*pp)++;
            (*pp)->d[0] = ((u64)(((u0 + (i + 1) * step) << 4) + uFrac) | ((u64)((v1 << 4) + vFrac) << 16));
            (*pp)->d[1] = ((u64)(((x0 + (i + 1) * dx) << 4) + xFrac + 0x7000) | ((u64)(((y1 + 0x720) << 4) + yFrac) << 16) | ((u64)(0) << 32));
            (*pp)++;
        }
    } else {
        f32 dx = (f32)(w << 4) / (f32)n;

        for (i = 0; i < n; i++) {
            (*pp)->d[0] = ((u64)(((u0 + i * step) << 4) + uFrac) | ((u64)((v0 << 4) + vFrac) << 16));
            (*pp)->d[1] = ((u64)(x0 + (xFrac + (s32)(dx * (f32)i)) + 0x7000) | ((u64)(((y0 + 0x720) << 4) + yFrac) << 16) | ((u64)(0) << 32));
            (*pp)++;
            (*pp)->d[0] = ((u64)(((u0 + (i + 1) * step) << 4) + uFrac) | ((u64)((v1 << 4) + vFrac) << 16));
            (*pp)->d[1] = ((u64)(x0 + (xFrac + (s32)(dx * (f32)(i + 1))) + 0x7000) | ((u64)(((y1 + 0x720) << 4) + yFrac) << 16) | ((u64)(0) << 32));
            (*pp)++;
        }
    }
}
