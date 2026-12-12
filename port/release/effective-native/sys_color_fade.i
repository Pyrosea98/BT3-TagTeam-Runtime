# 1 "/src/src/sys/color_fade.c"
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
# 1 "/src/src/sys/color_fade.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/sys/color_fade.c" 2
# 1 "include/sys/color_fade.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/color_fade.h" 2
# 21 "include/sys/color_fade.h"
typedef struct ColorFade {
               s32 flags;
               u8 r;
               u8 g;
               u8 b;
               u8 a;
               s32 alpha;
               s32 step;
} ColorFade;

extern ColorFade gColorFade;

void ColorFade_Draw(void);
void ColorFade_Update(void);
void ColorFade_StartIn(s32 r, s32 g, s32 b, s32 frames);
void ColorFade_StartOut(s32 r, s32 g, s32 b, s32 frames);
s32 ColorFade_IsInDone(void);
s32 ColorFade_IsOutDone(void);
s32 ColorFade_IsFadingIn(void);
s32 ColorFade_IsFadingOut(void);
# 3 "/src/src/sys/color_fade.c" 2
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
# 4 "/src/src/sys/color_fade.c" 2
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
# 5 "/src/src/sys/color_fade.c" 2

extern void *memset(void *dst, s32 c, u32 n);
extern void LipSync_Clear(void);


void ColorFade_Draw(void) {
    ColorFade * __ptr32 __uptr fade = &gColorFade;
    u64 * __ptr32 __uptr p;

    fade->a = fade->alpha > 0x80 ? 0x80 : (fade->alpha < 0 ? 0 : fade->alpha);
    if (gColorFade.a != 0) {
        Gfx_AddDefaultEnv();
        p = Dma_BeginDirect();
        p[0] = ((u64)(2) | ((u64)(1) << 15) | ((u64)(0) << 58) | ((u64)(1) << 60));
        p[1] = 0xE;
        p += 2;
        p[0] = 0x44;
        p[1] = 0x42;
        p += 2;
        p[0] = 0x30000;
        p[1] = 0x47;
        p += 2;
        p[0] = ((u64)(1) | ((u64)(1) << 15) | ((u64)(1) << 58) | ((u64)(4) << 60));
        p[1] = 0x5510;
        p += 2;
        p[0] = 0x46;
        p[1] = (u64)gColorFade.r | ((u64)gColorFade.g << 8) | ((u64)gColorFade.b << 16) | ((u64)gColorFade.a << 24);
        p += 2;
        p[0] = 0x72007000;
        p[1] = 0x8E009000;
        p += 2;
        Dma_EndDirect(p);
    }
}


void ColorFade_Update(void) {
    ColorFade * __ptr32 __uptr fade = &gColorFade;

    if (fade->flags & 1) {
        if (fade->alpha > 0) {
            fade->alpha -= fade->step;
        } else {
            fade->flags = 4;
        }
    }
    if (gColorFade.flags & 2) {
        if (gColorFade.alpha < gColorFade.step + 0x80) {
            gColorFade.alpha += gColorFade.step;
        } else {
            gColorFade.flags = 8;
        }
    }
}


void ColorFade_StartIn(s32 r, s32 g, s32 b, s32 frames) {
    memset(&gColorFade, 0, sizeof(ColorFade));
    gColorFade.flags = 1;
    gColorFade.r = r;
    gColorFade.g = g;
    gColorFade.b = b;
    gColorFade.alpha = 0x80;
    gColorFade.step = 0x80 / frames;
    LipSync_Clear();
}


void ColorFade_StartOut(s32 r, s32 g, s32 b, s32 frames) {
    memset(&gColorFade, 0, sizeof(ColorFade));
    gColorFade.flags = 2;
    gColorFade.r = r;
    gColorFade.g = g;
    gColorFade.b = b;
    gColorFade.alpha = 0;
    gColorFade.step = 0x80 / frames;
}


s32 ColorFade_IsInDone(void) {
    return (gColorFade.flags >> 2) & 1;
}


s32 ColorFade_IsOutDone(void) {
    return (gColorFade.flags >> 3) & 1;
}


s32 ColorFade_IsFadingIn(void) {
    return gColorFade.flags & 1;
}


s32 ColorFade_IsFadingOut(void) {
    return (gColorFade.flags >> 1) & 1;
}
