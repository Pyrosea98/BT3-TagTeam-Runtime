# 1 "/src/src/sys/sprite.c"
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
# 1 "/src/src/sys/sprite.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/sys/sprite.c" 2
# 1 "include/sys/bpe.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/bpe.h" 2


typedef struct BpeHeader {
               s32 rawSize;
               s32 packSize;
} BpeHeader;

void *Bpe_Decode(void *src, void *dst, s32 *rawSize);
# 3 "/src/src/sys/sprite.c" 2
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
# 4 "/src/src/sys/sprite.c" 2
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
# 5 "/src/src/sys/sprite.c" 2
# 1 "include/sys/sprite.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/sprite.h" 2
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
# 6 "include/sys/sprite.h" 2
# 27 "include/sys/sprite.h"
typedef struct SpriteTex {
               u8 unk0[0x10];
               s32 cbpOfs;
               u8 unk14[0x1C];
               u64 tex0;
               u8 unk38[8];
} SpriteTex;


typedef struct SpriteRes {
               u8 unk0[0x10];
               SpriteTex * __ptr32 __uptr tex;
} SpriteRes;

void *Sprite_Unpack(void *src, void *dst, s32 *rawSize);
s32 Sprite_ConvY(s32 y);
void Sprite_DrawPicture(SpriteRes *res, s32 x, s32 y, s32 alpha);
void Sprite_DrawList(SpriteRes *res, s32 x, s32 y, LoadSprite *list);
s32 Sprite_Stub126B08(void);
void Sprite_SetScissor(s32 x0, s32 x1, s32 y0, s32 y1);
# 6 "/src/src/sys/sprite.c" 2

extern void TexFile_UploadOne(SpriteRes *res, s32 index, s32 tbp, s32 cbp);


void *Sprite_Unpack(void *src, void *dst, s32 *rawSize) {
    return Bpe_Decode(src, dst, rawSize);
}


s32 Sprite_ConvY(s32 y) {
    return y;
}
# 27 "/src/src/sys/sprite.c"
void Sprite_DrawPicture(SpriteRes *res, s32 x, s32 y, s32 alpha) {
    u64 * __ptr32 __uptr p;
    s32 row;
    s32 col;
    s32 idx;
    s32 yy;
    s32 y0;
    s32 y1;

    if (alpha == 0) {
        return;
    }
    Gfx_AddDefaultEnv();
    yy = y;
    p = Dma_BeginDirect();
    p[0] = ((u64)(5) | ((u64)(1) << 15) | ((u64)(0) << 58) | ((u64)(1) << 60));
    p[1] = 0xE;
    p += 2;
    p[0] = 0x44;
    p[1] = 0x42;
    p += 2;
    p[0] = 0;
    p[1] = 0x4A;
    p += 2;
    p[0] = 0x30000;
    p[1] = 0x47;
    p += 2;
    p[0] = ((u64)alpha << 24) | 0x808080;
    p[1] = 0x01;
    p += 2;
    p[0] = 5;
    p[1] = 0x08;
    p += 2;
    Dma_EndDirect(p);
    for (row = 0; row < 2; row++) {
        for (col = 0; col < 4; col++) {
            idx = col + row * 4;
            TexFile_UploadOne(res, idx, 0x3000, res->tex[idx].cbpOfs + 0x3000);
            Dma_AddTexFlush();
            p = Dma_BeginDirect();
            y1 = row ? yy + 0xC0 : yy + 0xE0;
            y0 = row ? yy - 0x20 : yy;
            y0 = (y0 << 4) + 0x7200;
            p[0] = ((u64)(1) | ((u64)(1) << 15) | ((u64)(0) << 58) | ((u64)(6) << 60));
            p[0] |= (u64)1 << 58;
            p[1] = 0x535306;
            p += 2;
            p[0] = res->tex[idx].tex0 | ((u64)(res->tex[idx].cbpOfs + 0x3000) << 37) |
                   (((u64)4 << 32) | 0x3000);
            p[1] = 0x156;
            p += 2;
            p[0] = 0;
            p[1] = ((x + col * 0x80 + 0x700) << 4) | ((u64)y0 << 16);
            p += 2;
            p[0] = ((u64)(0x80 << 4) | ((u64)(0x100 << 4) << 16));
            p[1] = ((x + col * 0x80 + 0x780) << 4) | ((u64)((y1 + 0x720) << 4) << 16);
            p += 2;
            Dma_EndDirect(p);
        }
        yy += 0x100;
    }
}


void Sprite_DrawList(SpriteRes *res, s32 x, s32 y, LoadSprite *list) {
    u64 * __ptr32 __uptr p;
    s32 i;

    if (list->a == 0) {
        return;
    }
    Gfx_AddDefaultEnv();
    p = Dma_BeginDirect();
    p[0] = ((u64)(3) | ((u64)(1) << 15) | ((u64)(0) << 58) | ((u64)(1) << 60));
    p[1] = 0xE;
    p += 2;
    p[0] = 0x44;
    p[1] = 0x42;
    p += 2;
    p[0] = 0x60;
    p[1] = 0x14;
    p += 2;
    p[0] = 0x30000;
    p[1] = 0x47;
    p += 2;
    Dma_EndDirect(p);
    for (i = 0; !(list[i].flags & 2); i++) {
        LoadSprite * __ptr32 __uptr spr = &list[i];

        if (spr->flags & 1) {
            if (res != 0) {
                TexFile_UploadOne(res, spr->tex, 0x3000, res->tex[spr->tex].cbpOfs + 0x3040);
                Dma_AddTexFlush();
            }
            p = Dma_BeginDirect();
            p[0] = ((u64)(1) | ((u64)(1) << 15) | ((u64)(1) << 58) | ((u64)(8) << 60));
            p[1] = 0x535306E1;
            p += 2;
            p[0] = (u64)spr->r | ((u64)spr->g << 8) | ((u64)spr->b << 16) | ((u64)spr->a << 24);
            p[1] = 0;
            p += 2;
            if ((spr->flags & 4) || res == 0) {
                p[0] = 0;
                p[1] = 0x46;
            } else {
                p[0] = res->tex[spr->tex].tex0 | ((u64)(res->tex[spr->tex].cbpOfs + 0x3040) << 37) |
                       (((u64)4 << 32) | 0x3000);
                p[1] = 0x156;
            }
            p += 2;
            p[0] = (spr->u0 << 4) | ((u64)(spr->v0 << 4) << 16);
            p[1] = (((spr->x0 + x) << 4) + 0x7000) | ((u64)((Sprite_ConvY(spr->y0 + y) << 4) + 0x7200) << 16);
            p += 2;
            p[0] = (spr->u1 << 4) | ((u64)(spr->v1 << 4) << 16);
            p[1] = (((spr->x1 + x) << 4) + 0x7000) | ((u64)((Sprite_ConvY(spr->y1 + y) << 4) + 0x7200) << 16);
            p += 2;
            Dma_EndDirect(p);
        }
    }
}


s32 Sprite_Stub126B08(void) {
    return 0;
}


void Sprite_SetScissor(s32 x0, s32 x1, s32 y0, s32 y1) {
    s32 bottom = (y1 == 0x1C0) ? 0x1BF : y1;
    s32 right = (x1 == 0x200) ? 0x1FF : x1;

    ({ __auto_type __r2l1 = (Sprite_ConvY(bottom)); __auto_type __r2l2 = (Sprite_ConvY(y0)); __auto_type __r2l3 = (right); __auto_type __r2l4 = (x0); Dma_AddScissor(__r2l4, __r2l3, __r2l2, __r2l1); });
}
