# 1 "/src/src/battle/hud_c_c.c"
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
# 1 "/src/src/battle/hud_c_c.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/battle/hud_c_c.c" 2
# 1 "include/battle/hud_c.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/hud_c.h" 2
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
# 6 "include/battle/hud_c.h" 2
# 16 "include/battle/hud_c.h"
typedef struct HudCSprite {
               union {
        u32 flags;
        struct {
            u32 hidden : 1;
            u32 mirror : 1;
        };
    };
               s16 tex;
               u16 texSub;
               s16 x0;
               s16 x1;
               s16 y0;
               s16 y1;
               s16 u0;
               s16 u1;
               s16 v0;
               s16 v1;
               u8 r;
               u8 g;
               u8 b;
               u8 a;
} HudCSprite;





typedef struct HudCTex {
               u8 unk0[8];
               s32 imageSize;
               s32 clutSize;
               u8 unk10[8];
               s32 imageWidth;
               s32 clutWidth;
               s32 imageBlock;
               s32 clutBlock;
               s32 mark;
               s32 unk2C;
               u64 tex0;
               void * __ptr32 __uptr image;
               void * __ptr32 __uptr clut;
} HudCTex;


typedef struct HudCRes {
               s32 texCount;
               s32 unk4[3];
               HudCTex * __ptr32 __uptr tex;
} HudCRes;


typedef struct HudCNode HudCNode;
struct HudCNode {
               u32 flags;
               f32 rot;
               s32 unk8[2];
               s32 x;
               s32 y;
               s32 ofsX;
               s32 ofsY;
               u32 spriteCount;
               HudCSprite * __ptr32 __uptr * __ptr32 __uptr sprites;
               u32 childCount;
               HudCNode * __ptr32 __uptr * __ptr32 __uptr children;
               void (* __ptr32 __uptr update)();
               void (* __ptr32 __uptr draw)();
};






void HudGauge_Term(void);
void HudGauge_Reset(void);


void HudCombo_SelectSide(s32 side);
void HudCombo_SetMessage(s32 side, s32 message);
void HudCombo_SetText(s32 side, s32 text);
void HudCombo_SetDamage(s32 side, s32 damage, s32 isNew);
void HudCombo_SetHits(s32 side, u32 hits);
void HudCombo_SlideOut(f32 seconds);
void HudCombo_SlideIn(f32 seconds);
void HudCombo_DrawText(void);
void HudCombo_Init(HudCNode * __ptr32 __uptr *out, HudCRes *res);
void HudCombo_Term(void);
void HudCombo_Reset(void);


void HudGfx_CallBegin(void (*fn)(s32));
void HudGfx_CallEnd(void (*fn)(s32));
void HudSprite_Show(HudCSprite *spr, s32 show);
void HudSprite_SetMirror(HudCSprite *spr, s32 mirror);
void HudSprite_SetRect(HudCSprite *spr, s32 x0, s32 x1, s32 y0, s32 y1);
void HudSprite_SetUv(HudCSprite *spr, s32 u0, s32 u1, s32 v0, s32 v1);
void HudSprite_SetTex(HudCSprite *spr, s32 tex, s32 sub);
void HudSprite_SetColor(HudCSprite *spr, s32 r, s32 g, s32 b, s32 a);
void HudSprite_InitPlain(HudCSprite *spr, u8 r, u8 g, u8 b, u8 a);
void HudSprite_Move(HudCSprite *spr, s32 dx, s32 dy);
void HudSprite_MoveUv(HudCSprite *spr, s32 du, s32 dv);
void HudSprite_FlipU(HudCSprite *spr);
void HudSprite_FlipV(HudCSprite *spr);
void HudSprite_Scale(HudCSprite *spr, f32 sx, f32 sy);
void HudSprite_Center(HudCSprite *spr);
void HudSprite_InitTex(HudCSprite *spr, HudCRes *res, s32 tex, s32 sub);
void HudRes_UploadTex(HudCRes *res, s32 tex, s32 sub, s32 tbp, s32 cbp);
void HudSprite_DrawAlphaClear(HudCSprite *spr);
void HudSprite_DrawAlphaSet(HudCSprite *spr);
void HudGfx_ClearAlpha(void);
void HudGfx_SetEnv(void);
void HudSprite_DrawAt(HudCSprite *spr, HudCRes *res, u8 ctx2, s32 tbp, s32 cbp);
void HudSprite_DrawGradient(HudCSprite *spr, HudCRes *res, u8 ctx2, s32 colorL, s32 colorR);
# 3 "/src/src/battle/hud_c_c.c" 2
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
# 4 "/src/src/battle/hud_c_c.c" 2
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
# 5 "/src/src/battle/hud_c_c.c" 2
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
# 6 "/src/src/battle/hud_c_c.c" 2
# 24 "/src/src/battle/hud_c_c.c"
extern void *memset(void *dst, s32 c, u32 n);
extern void Vu0Cur_MulVec4(f32 *out, f32 *v);





void HudGfx_CallBegin(void (*fn)(s32)) {
    ((__typeof__(*(fn)) *)(fn))(0);
}


void HudGfx_CallEnd(void (*fn)(s32)) {
    ((__typeof__(*(fn)) *)(fn))(0);
}


void HudSprite_Show(HudCSprite *spr, s32 show) {
    spr->hidden = show == 0;
}


void HudSprite_SetMirror(HudCSprite *spr, s32 mirror) {
    spr->mirror = mirror;
}


void HudSprite_SetRect(HudCSprite *spr, s32 x0, s32 x1, s32 y0, s32 y1) {
    spr->x0 = x0;
    spr->x1 = x1;
    spr->y0 = y0;
    spr->y1 = y1;
}


void HudSprite_SetUv(HudCSprite *spr, s32 u0, s32 u1, s32 v0, s32 v1) {
    spr->u0 = u0;
    spr->u1 = u1;
    spr->v0 = v0;
    spr->v1 = v1;
}


void HudSprite_SetTex(HudCSprite *spr, s32 tex, s32 sub) {
    spr->tex = tex;
    spr->texSub = sub;
}


void HudSprite_SetColor(HudCSprite *spr, s32 r, s32 g, s32 b, s32 a) {
    spr->r = r;
    spr->g = g;
    spr->b = b;
    spr->a = a;
}


void HudSprite_InitPlain(HudCSprite *spr, u8 r, u8 g, u8 b, u8 a) {
    spr->tex = -1;
    memset(&spr->u0, 0, 8);
    spr->r = r;
    spr->g = g;
    spr->b = b;
    spr->a = a;
}


void HudSprite_Move(HudCSprite *spr, s32 dx, s32 dy) {
    spr->x0 += dx;
    spr->x1 += dx;
    spr->y0 += dy;
    spr->y1 += dy;
}


void HudSprite_MoveUv(HudCSprite *spr, s32 du, s32 dv) {
    spr->u0 += du;
    spr->u1 += du;
    spr->v0 += dv;
    spr->v1 += dv;
}


void HudSprite_FlipU(HudCSprite *spr) {
    s16 t = spr->u0;

    spr->u0 = spr->u1;
    spr->u1 = t;
}


void HudSprite_FlipV(HudCSprite *spr) {
    s16 t = spr->v0;

    spr->v0 = spr->v1;
    spr->v1 = t;
}


void HudSprite_Scale(HudCSprite *spr, f32 sx, f32 sy) {
    spr->x0 = spr->x0 * sx;
    spr->x1 = spr->x1 * sx;
    spr->y0 = spr->y0 * sy;
    spr->y1 = spr->y1 * sy;
}


void HudSprite_Center(HudCSprite *spr) {
    s32 cx = (spr->x0 + spr->x1) / 2;
    s32 cy = (spr->y0 + spr->y1) / 2;

    spr->x0 -= cx;
    spr->x1 -= cx;
    spr->y0 -= cy;
    spr->y1 -= cy;
}



void HudSprite_InitTex(HudCSprite *spr, HudCRes *res, s32 tex, s32 sub) {
    HudCTex * __ptr32 __uptr t = &res->tex[tex];

    if (t != 0) {
        s32 w = 1 << (s32)((t->tex0 >> 26) & 0xF);
        s32 h = 1 << (s32)((t->tex0 >> 30) & 0xF);

        HudSprite_SetTex(spr, tex, sub);
        HudSprite_SetRect(spr, 0, w, 0, h);
        HudSprite_SetUv(spr, 0, w, 0, h);
        HudSprite_SetColor(spr, 0x80, 0x80, 0x80, 0x80);
    }
}




void HudRes_UploadTex(HudCRes *res, s32 tex, s32 sub, s32 tbp, s32 cbp) {
    u32 pkt[12] = {
        0x10000002, 0x00000000, 0x00000000, 0x50000002, 0x00008001, 0x10000000,
        0x0000000E, 0x00000000, 0x00000000, 0x00000000, 0x00000050, 0x00000000,
    };
    HudCTex * __ptr32 __uptr t = &res->tex[tex];
    s32 imageWidth = t->imageWidth;
    s32 clutWidth = t->clutWidth;

    if (!t->mark) {
        t->mark = 1;
        if (t->imageSize != 0) {
            s32 block = t->imageBlock + tbp;

            pkt[8] = (((s64)(block) << 32) | ((u64)(imageWidth) << 48));
            pkt[9] = (((s64)(block) << 32) | ((u64)(imageWidth) << 48)) >> 32;
            Dma_AddData(pkt, sizeof(pkt));
            Dma_AddRef(t->image, t->imageSize);
        }
        if (t->clutSize != 0) {
            s32 block = t->clutBlock + cbp;

            pkt[8] = (((s64)(block) << 32) | ((u64)(clutWidth) << 48));
            pkt[9] = (((s64)(block) << 32) | ((u64)(clutWidth) << 48)) >> 32;
            Dma_AddData(pkt, sizeof(pkt));
            Dma_AddRef(t->clut, t->clutSize);
        }
    }
    t = &res->tex[tex + sub];
    if (!t->mark) {
        t->mark = 1;
        if (t->clutSize != 0) {
            s32 block = t->clutBlock + cbp;

            pkt[8] = (((s64)(block) << 32) | ((u64)(clutWidth) << 48));
            pkt[9] = (((s64)(block) << 32) | ((u64)(clutWidth) << 48)) >> 32;
            Dma_AddData(pkt, sizeof(pkt));
            Dma_AddRef(t->clut, t->clutSize);
        }
    }
}
# 210 "/src/src/battle/hud_c_c.c"
void HudSprite_DrawAlphaClear(HudCSprite *spr) {
    f32 v[4][4];
    u64 * __ptr32 __uptr p;

    v[0][0] = spr->x0;
    v[0][1] = spr->y0;
    v[0][3] = 0x800000p-23f;
    v[1][0] = spr->x1;
    v[1][1] = spr->y0;
    v[1][3] = 0x800000p-23f;
    v[2][0] = spr->x0;
    v[2][1] = spr->y1;
    v[2][3] = 0x800000p-23f;
    v[3][0] = spr->x1;
    v[3][1] = spr->y1;
    v[3][3] = 0x800000p-23f;
    Vu0Cur_MulVec4(v[0], v[0]);
    Vu0Cur_MulVec4(v[1], v[1]);
    Vu0Cur_MulVec4(v[2], v[2]);
    Vu0Cur_MulVec4(v[3], v[3]);
    v[0][1] = Sprite_ConvY(v[0][1]);
    v[1][1] = Sprite_ConvY(v[1][1]);
    v[2][1] = Sprite_ConvY(v[2][1]);
    v[3][1] = Sprite_ConvY(v[3][1]);
    p = Dma_BeginDirect();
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
    p[0] = 0x3F80000000000000;
    p[1] = 0x01;
    p += 2;
    p[0] = 0x44;
    p[1] = 0x00;
    p += 2;
    p[0] = ((u64)(1) | ((u64)(1) << 15) | ((u64)(1) << 58) | ((u64)(4) << 60));
    p[1] = 0x5555;
    p += 2;
    p[0] = ((((s32)(v[0])[0] << 4) + 0x7000) | ((u64)((Sprite_ConvY((s32)(v[0])[1]) << 4) + 0x7200) << 16));
    p[1] = ((((s32)(v[1])[0] << 4) + 0x7000) | ((u64)((Sprite_ConvY((s32)(v[1])[1]) << 4) + 0x7200) << 16));
    p += 2;
    p[0] = ((((s32)(v[2])[0] << 4) + 0x7000) | ((u64)((Sprite_ConvY((s32)(v[2])[1]) << 4) + 0x7200) << 16));
    p[1] = ((((s32)(v[3])[0] << 4) + 0x7000) | ((u64)((Sprite_ConvY((s32)(v[3])[1]) << 4) + 0x7200) << 16));
    p += 2;
    Dma_EndDirect(p);
}


void HudSprite_DrawAlphaSet(HudCSprite *spr) {
    f32 v[4][4];
    u64 * __ptr32 __uptr p;

    v[0][0] = spr->x0;
    v[0][1] = spr->y0;
    v[0][3] = 0x800000p-23f;
    v[1][0] = spr->x1;
    v[1][1] = spr->y0;
    v[1][3] = 0x800000p-23f;
    v[2][0] = spr->x0;
    v[2][1] = spr->y1;
    v[2][3] = 0x800000p-23f;
    v[3][0] = spr->x1;
    v[3][1] = spr->y1;
    v[3][3] = 0x800000p-23f;
    Vu0Cur_MulVec4(v[0], v[0]);
    Vu0Cur_MulVec4(v[1], v[1]);
    Vu0Cur_MulVec4(v[2], v[2]);
    Vu0Cur_MulVec4(v[3], v[3]);
    v[0][1] = Sprite_ConvY(v[0][1]);
    v[1][1] = Sprite_ConvY(v[1][1]);
    v[2][1] = Sprite_ConvY(v[2][1]);
    v[3][1] = Sprite_ConvY(v[3][1]);
    p = Dma_BeginDirect();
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
    p[0] = 0x3F800000FF000000;
    p[1] = 0x01;
    p += 2;
    p[0] = 0x44;
    p[1] = 0x00;
    p += 2;
    p[0] = ((u64)(1) | ((u64)(1) << 15) | ((u64)(1) << 58) | ((u64)(4) << 60));
    p[1] = 0x5555;
    p += 2;
    p[0] = ((((s32)(v[0])[0] << 4) + 0x7000) | ((u64)((Sprite_ConvY((s32)(v[0])[1]) << 4) + 0x7200) << 16));
    p[1] = ((((s32)(v[1])[0] << 4) + 0x7000) | ((u64)((Sprite_ConvY((s32)(v[1])[1]) << 4) + 0x7200) << 16));
    p += 2;
    p[0] = ((((s32)(v[2])[0] << 4) + 0x7000) | ((u64)((Sprite_ConvY((s32)(v[2])[1]) << 4) + 0x7200) << 16));
    p[1] = ((((s32)(v[3])[0] << 4) + 0x7000) | ((u64)((Sprite_ConvY((s32)(v[3])[1]) << 4) + 0x7200) << 16));
    p += 2;
    Dma_EndDirect(p);
}



void HudGfx_ClearAlpha(void) {
    u64 * __ptr32 __uptr p = Dma_BeginDirect();
    s32 i;
    s32 n;
    u64 * __ptr32 __uptr tag;

    p[0] = ((u64)(3) | ((u64)(0) << 15) | ((u64)(0) << 58) | ((u64)(1) << 60));
    p[1] = 0xE;
    p += 2;
    p[0] = 0x3F80000000000000;
    p[1] = 0x01;
    p += 2;
    p[0] = ((u64)(0xE0) | ((u64)(0x31) << 24) | ((u64)(0) << 32));
    p[1] = 0x4E;
    p += 2;
    p[0] = 0x46;
    p[1] = 0x00;
    p += 2;
    tag = p;
    p += 2;
    i = 0;
    for (n = 0; n < 16; n++) {
        p[0] = ((i * 32 + 1792) << 4) | ((1824 << 4) << 16);
        p[1] = ((u64)((i * 32 + 1792 + 32) << 4) | ((u64)((1824 + 448) << 4) << 16) | ((u64)(0) << 32));
        p += 2;
        i++;
    }
    tag[0] = ((u64)(16) | ((u64)(1) << 15) | ((u64)(1) << 58) | ((u64)(2) << 60));
    tag[1] = 0x5 | (0x5 << 4);
    p[0] = ((u64)(2) | ((u64)(0) << 15) | ((u64)(0) << 58) | ((u64)(1) << 60));
    p[1] = 0xE;
    p += 2;
    p[0] = 0x3F80000080808080;
    p[1] = 0x01;
    p += 2;
    p[0] = ((u64)(0xE0) | ((u64)(0x31) << 24) | ((u64)(1) << 32));
    p[1] = 0x4E;
    p += 2;
    Dma_EndDirect(p);
}






void HudGfx_SetEnv(void) {
    u32 pkt[88] = {
        0x10000015, 0, 0x10000000, 0x50000015,
        0x00008014, 0x10000000, 0xE, 0,
        (!(gGfx.frame & 1) ? 0x80070 : 0x80000), 0, 0x4C, 0,
        (!(gGfx.frame & 1) ? 0x80070 : 0x80000), 0, 0x4D, 0,
        0x310000E0, 1, 0x4E, 0,
        0x310000E0, 1, 0x4F, 0,
        0x7000, 0x7200, 0x18, 0,
        0x7000, 0x7200, 0x19, 0,
        0x01FF0000, 0x01BF0000, 0x40, 0,
        0x01FF0000, 0x01BF0000, 0x41, 0,
        0x44, 0, 0x42, 0,
        0x44, 0, 0x43, 0,
        0x30000, 0, 0x47, 0,
        0x30000, 0, 0x48, 0,
        0x60, 0, 0x14, 0,
        0x60, 0, 0x15, 0,
        0, 0, 0x4A, 0,
        0, 0, 0x4B, 0,
        0, 0, 0x08, 0,
        0, 0, 0x09, 0,
        1, 0, 0x46, 0,
        1, 0, 0x1A, 0,
    };

    Dma_AddData(pkt, sizeof(pkt));
}



void HudSprite_DrawAt(HudCSprite *spr, HudCRes *res, u8 ctx2, s32 tbp, s32 cbp) {
    f32 v[4][4];
    s32 uv[4][2];
    HudCTex * __ptr32 __uptr t = 0;
    HudCTex * __ptr32 __uptr pal = 0;
    u64 * __ptr32 __uptr p;
    u64 * __ptr32 __uptr tag;
    s32 ctx = ctx2 != 0;

    if (spr->flags & 1) {
        return;
    }
    memset(v, 0, sizeof(v));
    if (spr->tex >= 0) {
        HudRes_UploadTex(res, spr->tex, spr->texSub, tbp, cbp);
        t = &res->tex[spr->tex];
        pal = &res->tex[spr->tex + spr->texSub];
    }
    p = Dma_BeginDirect();
    tag = p;
    p += 2;
    v[0][0] = spr->x0;
    v[0][1] = spr->y0;
    v[0][3] = 0x800000p-23f;
    v[1][0] = spr->x1;
    v[1][1] = spr->y0;
    v[1][3] = 0x800000p-23f;
    v[2][0] = spr->x0;
    v[2][1] = spr->y1;
    v[2][3] = 0x800000p-23f;
    v[3][0] = spr->x1;
    v[3][1] = spr->y1;
    v[3][3] = 0x800000p-23f;
    Vu0Cur_MulVec4(v[0], v[0]);
    Vu0Cur_MulVec4(v[1], v[1]);
    Vu0Cur_MulVec4(v[2], v[2]);
    Vu0Cur_MulVec4(v[3], v[3]);
    v[0][1] = Sprite_ConvY(v[0][1]);
    v[1][1] = Sprite_ConvY(v[1][1]);
    v[2][1] = Sprite_ConvY(v[2][1]);
    v[3][1] = Sprite_ConvY(v[3][1]);
    if (spr->flags & 2) {
        uv[0][0] = spr->u1;
        uv[2][0] = spr->u1;
        uv[1][0] = spr->u0;
        uv[3][0] = spr->u0;
        uv[0][1] = spr->v0;
        uv[1][1] = spr->v0;
        uv[2][1] = spr->v1;
        uv[3][1] = spr->v1;
    } else {
        uv[0][0] = spr->u0;
        uv[2][0] = spr->u0;
        uv[1][0] = spr->u1;
        uv[3][0] = spr->u1;
        uv[0][1] = spr->v0;
        uv[1][1] = spr->v0;
        uv[2][1] = spr->v1;
        uv[3][1] = spr->v1;
    }
    if (spr->tex >= 0) {
        s32 block = t->imageBlock + tbp;
        u64 clut = (u64)(pal->clutBlock + cbp) << 37;

        p[0] = (u64)spr->r | ((u64)spr->g << 8) | ((u64)spr->b << 16) | ((u64)spr->a << 24);
        p[1] = t->tex0 | clut | block | ((u64)0x8000 << 19);
        p += 2;
        p[0] = t->tex0 | clut | block | ((u64)0x8000 << 19);
        p[1] = ((u64)ctx << 9) | 0x154;
        p += 2;
    } else {
        p[0] = (u64)spr->r | ((u64)spr->g << 8) | ((u64)spr->b << 16) | ((u64)spr->a << 24);
        p[1] = ((u64)ctx << 9) | 0x44;
        p += 2;
    }
    p[0] = ((uv[0][0] << 4) + 8) | ((u64)((uv[0][1] << 4) + 8) << 16);
    p[1] = ((((s32)(v[0])[0] << 4) + 0x7000) | ((u64)(((s32)(v[0])[1] << 4) + 0x7200) << 16));
    p += 2;
    p[0] = ((uv[1][0] << 4) + 8) | ((u64)((uv[1][1] << 4) + 8) << 16);
    p[1] = ((((s32)(v[1])[0] << 4) + 0x7000) | ((u64)(((s32)(v[1])[1] << 4) + 0x7200) << 16));
    p += 2;
    p[0] = ((uv[2][0] << 4) + 8) | ((u64)((uv[2][1] << 4) + 8) << 16);
    p[1] = ((((s32)(v[2])[0] << 4) + 0x7000) | ((u64)(((s32)(v[2])[1] << 4) + 0x7200) << 16));
    p += 2;
    p[0] = ((uv[3][0] << 4) + 8) | ((u64)((uv[3][1] << 4) + 8) << 16);
    p[1] = ((((s32)(v[3])[0] << 4) + 0x7000) | ((u64)(((s32)(v[3])[1] << 4) + 0x7200) << 16));
    p += 2;
    if (spr->tex >= 0) {
        tag[0] = ((u64)(1) | ((u64)(1) << 15) | ((u64)(1) << 58) | ((u64)(12) << 60));
        tag[1] = 0x535353530671;
    } else {
        tag[0] = ((u64)(1) | ((u64)(1) << 15) | ((u64)(1) << 58) | ((u64)(10) << 60));
        tag[1] = 0x5353535301;
    }
    Dma_EndDirect(p);
}







void HudSprite_DrawGradient(HudCSprite *spr, HudCRes *res, u8 ctx2, s32 colorL, s32 colorR) {
    f32 v[4][4];
    s32 uv[4][2];
    HudCTex * __ptr32 __uptr t = 0;
    HudCTex * __ptr32 __uptr pal = 0;
    u64 * __ptr32 __uptr p;
    u64 * __ptr32 __uptr tag;
    s32 ctx = ctx2 != 0;

    if (spr->flags & 1) {
        return;
    }
    memset(v, 0, sizeof(v));
    if (spr->tex >= 0) {
        HudRes_UploadTex(res, spr->tex, spr->texSub, 0x2A00, 0x2C80);
        t = &res->tex[spr->tex];
        pal = &res->tex[spr->tex + spr->texSub];
    }
    p = Dma_BeginDirect();
    tag = p;
    p += 2;
    v[0][0] = spr->x0;
    v[0][1] = spr->y0;
    v[0][3] = 0x800000p-23f;
    v[1][0] = spr->x1;
    v[1][1] = spr->y0;
    v[1][3] = 0x800000p-23f;
    v[2][0] = spr->x0;
    v[2][1] = spr->y1;
    v[2][3] = 0x800000p-23f;
    v[3][0] = spr->x1;
    v[3][1] = spr->y1;
    v[3][3] = 0x800000p-23f;
    Vu0Cur_MulVec4(v[0], v[0]);
    Vu0Cur_MulVec4(v[1], v[1]);
    Vu0Cur_MulVec4(v[2], v[2]);
    Vu0Cur_MulVec4(v[3], v[3]);
    v[0][1] = Sprite_ConvY(v[0][1]);
    v[1][1] = Sprite_ConvY(v[1][1]);
    v[2][1] = Sprite_ConvY(v[2][1]);
    v[3][1] = Sprite_ConvY(v[3][1]);
    if (spr->flags & 2) {
        uv[0][0] = spr->u1;
        uv[2][0] = spr->u1;
        uv[1][0] = spr->u0;
        uv[3][0] = spr->u0;
        uv[0][1] = spr->v0;
        uv[1][1] = spr->v0;
        uv[2][1] = spr->v1;
        uv[3][1] = spr->v1;
    } else {
        uv[0][0] = spr->u0;
        uv[2][0] = spr->u0;
        uv[1][0] = spr->u1;
        uv[3][0] = spr->u1;
        uv[0][1] = spr->v0;
        uv[1][1] = spr->v0;
        uv[2][1] = spr->v1;
        uv[3][1] = spr->v1;
    }
    if (spr->tex >= 0) {
        s32 block = t->imageBlock + 0x2A00;
        u64 clut = (u64)(pal->clutBlock + 0x2C80) << 37;

        p[0] = t->tex0 | clut | block | ((u64)0x8000 << 19);
        p[1] = t->tex0 | clut | block | ((u64)0x8000 << 19);
        p += 2;
        p[0] = ((u64)ctx << 9) | 0x154;
        p[1] = ((u64)(((colorL) >> 24) & 0xFF) | ((u64)(((colorL) >> 16) & 0xFF) << 8) | ((u64)(((colorL) >> 8) & 0xFF) << 16) | ((u64)((colorL) & 0xFF) << 24));
        p += 2;
    } else {
        p[0] = ((u64)ctx << 9) | 0x44;
        p[1] = ((u64)(((colorL) >> 24) & 0xFF) | ((u64)(((colorL) >> 16) & 0xFF) << 8) | ((u64)(((colorL) >> 8) & 0xFF) << 16) | ((u64)((colorL) & 0xFF) << 24));
        p += 2;
    }
    p[0] = ((uv[0][0] << 4) + 8) | ((u64)((uv[0][1] << 4) + 8) << 16);
    p[1] = ((((s32)(v[0])[0] << 4) + 0x7000) | ((u64)(((s32)(v[0])[1] << 4) + 0x7200) << 16));
    p += 2;
    p[0] = ((u64)(((colorR) >> 24) & 0xFF) | ((u64)(((colorR) >> 16) & 0xFF) << 8) | ((u64)(((colorR) >> 8) & 0xFF) << 16) | ((u64)((colorR) & 0xFF) << 24));
    p[1] = ((uv[1][0] << 4) + 8) | ((u64)((uv[1][1] << 4) + 8) << 16);
    p += 2;
    p[0] = ((((s32)(v[1])[0] << 4) + 0x7000) | ((u64)(((s32)(v[1])[1] << 4) + 0x7200) << 16));
    p[1] = ((u64)(((colorL) >> 24) & 0xFF) | ((u64)(((colorL) >> 16) & 0xFF) << 8) | ((u64)(((colorL) >> 8) & 0xFF) << 16) | ((u64)((colorL) & 0xFF) << 24));
    p += 2;
    p[0] = ((uv[2][0] << 4) + 8) | ((u64)((uv[2][1] << 4) + 8) << 16);
    p[1] = ((((s32)(v[2])[0] << 4) + 0x7000) | ((u64)(((s32)(v[2])[1] << 4) + 0x7200) << 16));
    p += 2;
    p[0] = ((u64)(((colorR) >> 24) & 0xFF) | ((u64)(((colorR) >> 16) & 0xFF) << 8) | ((u64)(((colorR) >> 8) & 0xFF) << 16) | ((u64)((colorR) & 0xFF) << 24));
    p[1] = ((uv[3][0] << 4) + 8) | ((u64)((uv[3][1] << 4) + 8) << 16);
    p += 2;
    p[0] = ((((s32)(v[3])[0] << 4) + 0x7000) | ((u64)(((s32)(v[3])[1] << 4) + 0x7200) << 16));
    p[1] = 0;
    p += 2;
    if (spr->tex >= 0) {
        tag[0] = ((u64)(1) | ((u64)(1) << 15) | ((u64)(1) << 58) | ((u64)(15) << 60));
        tag[1] = 0x0531531531531067;
    } else {
        tag[0] = ((u64)(1) | ((u64)(1) << 15) | ((u64)(1) << 58) | ((u64)(13) << 60));
        tag[1] = 0x5315315315310;
    }
    Dma_EndDirect(p);
}
