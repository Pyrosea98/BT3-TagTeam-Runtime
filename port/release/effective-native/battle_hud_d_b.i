# 1 "/tmp/bt3/src/battle/hud_d_b.c"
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
# 1 "/tmp/bt3/src/battle/hud_d_b.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/tmp/bt3/src/battle/hud_d_b.c" 2
# 1 "include/battle/hud_d.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/hud_d.h" 2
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
# 6 "include/battle/hud_d.h" 2








typedef struct HudDSprite {
               u32 flags;
               s16 tex;
               s16 texSub;
               s16 pos[4];
               s16 uv[4];
               u8 r, g, b, a;
} HudDSprite;


typedef struct HudDNode {
               u32 flags;
               f32 rot;
               f32 unk8;
               f32 unkC;
               s32 x;
               s32 y;
               s32 ofsX;
               s32 ofsY;
               u32 sprCount;
               HudDSprite * __ptr32 __uptr * __ptr32 __uptr sprList;
               u32 childCount;
               struct HudDNode * __ptr32 __uptr * __ptr32 __uptr childList;
               void (* __ptr32 __uptr update)();
               void (* __ptr32 __uptr draw)();
} HudDNode;


typedef struct HudNotice {
               void * __ptr32 __uptr res;
               HudDSprite * __ptr32 __uptr spr;

               HudDNode * __ptr32 __uptr node;

               s32 state;
               s32 streak;
               Ramp rampA;
               Ramp rampB;
               f32 trail[12];
} HudNotice;






extern HudNotice * __ptr32 __uptr gHudNotice;


void HudSprite_Draw(HudDSprite *spr, void *res, s32 additive);
void HudNode_Show(HudDNode *node, s32 show);
void HudNode_SetPos(HudDNode *node, s32 x, s32 y);
void HudNode_SetOfs(HudDNode *node, s32 x, s32 y);
void HudNode_SetRot(HudDNode *node, f32 rot);
void HudNode_SetUnk8(HudDNode *node, f32 a, f32 b);
# 3 "/tmp/bt3/src/battle/hud_d_b.c" 2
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
# 4 "/tmp/bt3/src/battle/hud_d_b.c" 2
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
# 5 "/tmp/bt3/src/battle/hud_d_b.c" 2
# 1 "include/sys/mathf.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/mathf.h" 2







f32 Mathf_WrapAngle(f32 angle, f32 half);
f32 Mathf_Sin(f32 angle);
f32 Mathf_SinFast(f32 angle);
f32 Mathf_Cos(f32 angle);
f32 Mathf_CosFast(f32 angle);
f32 Mathf_Tan(f32 angle);
f32 Mathf_Sqrt(f32 x);
void Mathf_SinCos(f32 *out, f32 angle);
f32 Mathf_Asin(f32 x);
f32 Mathf_Acos(f32 x);
f32 Mathf_Atan(f32 x);
# 6 "/tmp/bt3/src/battle/hud_d_b.c" 2
# 1 "include/sys/randf.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/randf.h" 2



void Rand_SeedFloat(f32 seed);
f32 Rand_Float01(void);
f32 Rand_FloatRange(f32 a, f32 b);
s32 Rand_Libc(void);
s32 Rand_IntRange(s32 a, s32 b);
# 7 "/tmp/bt3/src/battle/hud_d_b.c" 2
# 20 "/tmp/bt3/src/battle/hud_d_b.c"
typedef f32 HudDMtx[4][4];


typedef union HudNoticeVec {
    f32 f[2];
    s32 i[2];
} HudNoticeVec;
# 35 "/tmp/bt3/src/battle/hud_d_b.c"
extern void HudGfx_CallBegin(void (*fn)(void));
extern void HudGfx_CallEnd(void (*fn)(void));
extern void HudSprite_Show(HudDSprite *spr, s32 show);
extern void HudSprite_SetRect(HudDSprite *spr, s32 x0, s32 x1, s32 y0, s32 y1);
extern void HudSprite_SetUv(HudDSprite *spr, s32 u0, s32 u1, s32 v0, s32 v1);
extern void HudSprite_SetColor(HudDSprite *spr, s32 r, s32 g, s32 b, s32 a);
extern void HudSprite_InitPlain(HudDSprite *spr, s32 r, s32 g, s32 b, s32 a);
extern void HudSprite_Move(HudDSprite *spr, s32 dx, s32 dy);
extern void HudSprite_Scale(HudDSprite *spr, f32 sx, f32 sy);
extern void HudSprite_Center(HudDSprite *spr);
extern void HudSprite_InitTex(HudDSprite *spr, void *res, s32 tex, s32 sub);
extern void HudGfx_ClearAlpha(void);
extern void *memset(void *dst, s32 c, s32 n);
extern f32 Port_powf(f32 x, f32 y);
extern void Mtx_StoreIdentity(HudDMtx m);
extern void Mtx_RotateZ(HudDMtx dst, HudDMtx src, f32 angle);
extern void Vu0Cur_Push(void);
extern void Vu0Cur_Pop(void);
extern void Vu0Cur_MulMtx(HudDMtx m);



void HudNotice_GsBeginAdd(void) {
    u32 pkt[20] = {
        0x10000000 | 4, 0, 0x10000000, 0x50000000 | 4,
        0x8000 | 3, 0x10000000, 0xE, 0,
        0x3301B, 0, 0x47, 0,
        (!(gGfx.frame & 1) ? ((u64)(0x70) | ((u64)(8) << 16) | ((u64)(0) << 24) | ((u64)(0) << 32)) : ((u64)(0x00) | ((u64)(8) << 16) | ((u64)(0) << 24) | ((u64)(0) << 32))), 0xFF000000, 0x4D, 0,
        0x58, 0, 0x43, 0,
    };

    Dma_AddData(pkt, sizeof(pkt));
}


void HudNotice_GsEndAdd(void) {
    u32 pkt[20] = {
        0x10000000 | 4, 0, 0x10000000, 0x50000000 | 4,
        0x8000 | 3, 0x10000000, 0xE, 0,
        0x30000, 0, 0x47, 0,
        (!(gGfx.frame & 1) ? ((u64)(0x70) | ((u64)(8) << 16) | ((u64)(0) << 24) | ((u64)(0) << 32)) : ((u64)(0x00) | ((u64)(8) << 16) | ((u64)(0) << 24) | ((u64)(0) << 32))), 0, 0x4D, 0,
        0x44, 0, 0x43, 0,
    };

    Dma_AddData(pkt, sizeof(pkt));
}


void HudNotice_GsBeginAddAlpha(void) {
    u32 pkt[24] = {
        0x10000000 | 5, 0, 0x10000000, 0x50000000 | 5,
        0x8000 | 4, 0x10000000, 0xE, 0,
        0x3301B, 0, 0x47, 0,
        (!(gGfx.frame & 1) ? ((u64)(0x70) | ((u64)(8) << 16) | ((u64)(0) << 24) | ((u64)(0) << 32)) : ((u64)(0x00) | ((u64)(8) << 16) | ((u64)(0) << 24) | ((u64)(0) << 32))), 0xFFFFFF, 0x4C, 0,
        (!(gGfx.frame & 1) ? ((u64)(0x70) | ((u64)(8) << 16) | ((u64)(0) << 24) | ((u64)(0) << 32)) : ((u64)(0x00) | ((u64)(8) << 16) | ((u64)(0) << 24) | ((u64)(0) << 32))), 0xFF000000, 0x4D, 0,
        0x58, 0, 0x43, 0,
    };

    Dma_AddData(pkt, sizeof(pkt));
}


void HudNotice_GsEndAddAlpha(void) {
    u32 pkt[24] = {
        0x10000000 | 5, 0, 0x10000000, 0x50000000 | 5,
        0x8000 | 4, 0x10000000, 0xE, 0,
        0x30000, 0, 0x47, 0,
        (!(gGfx.frame & 1) ? ((u64)(0x70) | ((u64)(8) << 16) | ((u64)(0) << 24) | ((u64)(0) << 32)) : ((u64)(0x00) | ((u64)(8) << 16) | ((u64)(0) << 24) | ((u64)(0) << 32))), 0, 0x4C, 0,
        (!(gGfx.frame & 1) ? ((u64)(0x70) | ((u64)(8) << 16) | ((u64)(0) << 24) | ((u64)(0) << 32)) : ((u64)(0x00) | ((u64)(8) << 16) | ((u64)(0) << 24) | ((u64)(0) << 32))), 0, 0x4D, 0,
        0x44, 0, 0x43, 0,
    };

    Dma_AddData(pkt, sizeof(pkt));
}



void HudNotice_GsBeginMask(void) {
    u32 pkt[24] = {
        0x10000000 | 5, 0, 0x10000000, 0x50000000 | 5,
        0x8000 | 4, 0x10000000, 0xE, 0,
        1, 0, 0x4A, 0,
        (!(gGfx.frame & 1) ? ((u64)(0x70) | ((u64)(8) << 16) | ((u64)(0) << 24) | ((u64)(0) << 32)) : ((u64)(0x00) | ((u64)(8) << 16) | ((u64)(0) << 24) | ((u64)(0) << 32))), 0xFFFFFF, 0x4C, 0,
        0x3C000, 0, 0x48, 0,
        (!(gGfx.frame & 1) ? ((u64)(0x70) | ((u64)(8) << 16) | ((u64)(0) << 24) | ((u64)(0) << 32)) : ((u64)(0x00) | ((u64)(8) << 16) | ((u64)(0) << 24) | ((u64)(0) << 32))), 0, 0x4D, 0,
    };

    Dma_AddData(pkt, sizeof(pkt));
}


void HudNotice_GsEndMask(void) {
    u32 pkt[24] = {
        0x10000000 | 5, 0, 0x10000000, 0x50000000 | 5,
        0x8000 | 4, 0x10000000, 0xE, 0,
        0, 0, 0x4A, 0,
        (!(gGfx.frame & 1) ? ((u64)(0x70) | ((u64)(8) << 16) | ((u64)(0) << 24) | ((u64)(0) << 32)) : ((u64)(0x00) | ((u64)(8) << 16) | ((u64)(0) << 24) | ((u64)(0) << 32))), 0, 0x4C, 0,
        0x30000, 0, 0x48, 0,
        (!(gGfx.frame & 1) ? ((u64)(0x70) | ((u64)(8) << 16) | ((u64)(0) << 24) | ((u64)(0) << 32)) : ((u64)(0x00) | ((u64)(8) << 16) | ((u64)(0) << 24) | ((u64)(0) << 32))), 0, 0x4D, 0,
    };

    Dma_AddData(pkt, sizeof(pkt));
}


void HudNotice_DrawNode(HudDNode *node) {
    u32 i;

    for (i = 0; i < node->sprCount; i++) {
        HudSprite_Draw(node->sprList[i], gHudNotice->res, 0);
    }
}



void HudNotice_DrawSpin(void) {
    s32 i;

    HudGfx_CallBegin(HudNotice_GsBeginAdd);
    for (i = 0; i < 14; i++) {
        HudDSprite * __ptr32 __uptr spr = &gHudNotice->spr[i];

        if (i == 13) {
            HudSprite_Draw(spr, gHudNotice->res, 1);
        } else {
            HudSprite_Draw(spr, gHudNotice->res, 0);
        }
    }
    HudGfx_CallEnd(HudNotice_GsEndAdd);
}




extern char *getenv(const char *name);
extern void Port_EsenciaRoundCue(s32 cue,s32 alpha);
extern int Port_EsenciaFinishCue(s32 cue,s32 alpha);

void HudNotice_DrawReady(void) {
    HudDMtx m;
    HudDNode * __ptr32 __uptr node;
    s32 i;


    if (getenv("BT3_ESENCIA_INTERFACE")) {
        const s32 state=gHudNotice->state;
        const f32 ramp=gHudNotice->rampA.value;
        const s32 alpha=state<2?(s32)(ramp*0xf00000p-17f):state==2?
                        120+(s32)(ramp*0x870000p-16f):state==3?255:state==4?
                        gHudNotice->spr[0].a*2:0;
        Port_EsenciaRoundCue(1,alpha);
        return;
    }

    HudGfx_ClearAlpha();
    HudGfx_CallBegin(HudNotice_GsBeginMask);
    Vu0Cur_Push();
    node = &gHudNotice->node[2];
    Mtx_StoreIdentity(m);
    Mtx_RotateZ(m, m, node->rot);
    Vu0Cur_MulMtx(m);
    HudSprite_Draw(&gHudNotice->spr[14], gHudNotice->res, 0);
    Vu0Cur_Pop();
    HudSprite_Draw(&gHudNotice->spr[0], gHudNotice->res, 1);
    HudGfx_CallEnd(HudNotice_GsEndMask);
    for (i = 0; i < 12; i++) {
        HudSprite_Draw(&gHudNotice->spr[1 + i], gHudNotice->res, 0);
    }
}




void HudNotice_UpdateReady(void) {
    HudDSprite * __ptr32 __uptr word = &gHudNotice->spr[0];
    HudDSprite * __ptr32 __uptr band = &gHudNotice->spr[14];
    HudDNode * __ptr32 __uptr node = &gHudNotice->node[2];
    HudDSprite * __ptr32 __uptr part = &gHudNotice->spr[1];
    s16 ofs[12][2] = {
        { 40, -70 }, { 190, -40 }, { 190, 40 }, { 90, 90 }, { -109, -61 }, { -160, -20 },
        { -210, 10 }, { -170, 60 }, { 30, -60 }, { 160, -30 }, { -150, 30 }, { -100, 60 },
    };
    s32 done;
    s32 i;
    f32 t;
    f32 v;

    switch (gHudNotice->state) {
    case 0:
        HudSprite_Show(word, 1);
        HudSprite_InitTex(word, gHudNotice->res, 0, 0);
        HudSprite_Center(word);
        HudSprite_Show(band, 1);
        HudSprite_SetRect(band, 0, 32, 0, 4);
        HudSprite_Center(band);
        HudNode_SetRot(node, 0x0p0f);
        Ramp_Start(&gHudNotice->rampA, 0xccccccp-26f, 0x0p0f, 0x800000p-23f);
        gHudNotice->state++;

    case 1:
        done = Ramp_Step(&gHudNotice->rampA);
        v = gHudNotice->rampA.value;
        v *= 0xf00000p-15f;
        v += 0x800000p-18f;
        HudSprite_Show(band, 1);
        HudSprite_SetRect(band, 0, (s32)v, 0, 4);
        HudSprite_Center(band);
        if (done) {
            Ramp_Start(&gHudNotice->rampA, 0xb851ebp-25f, 0x0p0f, 0x800000p-23f);
            gHudNotice->state++;
        }
        break;
    case 2:
        done = Ramp_Step(&gHudNotice->rampA);
        v = gHudNotice->rampA.value;
        v *= 0xf80000p-17f;
        v += 0x800000p-21f;
        HudSprite_Show(band, 1);
        HudSprite_SetRect(band, 0, 512, 0, (s32)v);
        HudSprite_Center(band);
        HudNode_SetRot(node, -gHudNotice->rampA.value * 0xc90fdap-22f);
        if (done) {
            Ramp_Start(&gHudNotice->rampB, 0x8cccccp-23f, 0x800000p-23f, 0x0p0f);
            gHudNotice->state++;
        }
        break;
    case 3:
        if (Ramp_Step(&gHudNotice->rampB)) {
            Ramp_Start(&gHudNotice->rampB, 0xdc28f5p-25f, 0x800000p-23f, 0x0p0f);
            gHudNotice->state++;
        }
        break;
    case 4:
        done = Ramp_Step(&gHudNotice->rampB);
        t = Port_powf(gHudNotice->rampB.value, 0xc00000p-22f);
        HudSprite_Show(word, 1);
        HudSprite_InitTex(word, gHudNotice->res, 0, 0);
        HudSprite_Center(word);
        HudSprite_Scale(word, (0x800000p-23f - t) * 0x800000p-24f + 0x800000p-23f, (0x800000p-23f - t) * 0x800000p-24f + 0x800000p-23f);
        HudSprite_SetColor(word, 0x80, 0x80, 0x80, (u8)(t * 0x800000p-16f));
        HudSprite_Show(band, 1);
        HudSprite_InitPlain(band, 0x80, 0x80, 0x80, 0x80);
        HudSprite_SetRect(band, 0, 512, 0, 128);
        HudSprite_Center(band);
        HudSprite_Scale(band, (0x800000p-23f - t) * 0x800000p-24f + 0x800000p-23f, (0x800000p-23f - t) * 0x800000p-24f + 0x800000p-23f);
        for (i = 0; i < 12; i++) {
            f32 a;


            HudSprite_Show(&part[i], 1);
            HudSprite_InitTex(&part[i], gHudNotice->res, 0, 0);
            HudSprite_Center(&part[i]);
            HudSprite_Move(&part[i], (s32)(ofs[i][0] * (0x800000p-23f - t)), (s32)(ofs[i][1] * (0x800000p-23f - t)));
            if (i < 6) {
                a = gHudNotice->rampB.value - i / 0xf00000p-19f;
            } else {
                a = gHudNotice->rampB.value - (11 - i) / 0xf00000p-19f;
            }
            a = Port_powf(((a) < 0x0p0f ? 0x0p0f : (0x800000p-23f < (a) ? 0x800000p-23f : (a))), 0xc00000p-22f);
            a *= 0x800000p-17f;
            HudSprite_SetColor(&part[i], 0x80, 0x80, 0x80, (u8)a);
        }
        if (done) {
            gHudNotice->state++;
        }
        break;
    case 5:
        HudSprite_Show(word, 0);
        HudSprite_Show(band, 0);
        for (i = 0; i < 12; i++) {
            HudSprite_Show(&part[i], 0);
        }
        break;
    }
}



void HudNotice_DrawFight(void) {
    s32 i;


    if (getenv("BT3_ESENCIA_INTERFACE")) {
        const s32 state=gHudNotice->state;
        const s32 alpha=state<2?gHudNotice->spr[0].a*2:
                        state<5?255:state==5?(s32)(gHudNotice->rampB.value*0xff0000p-16f):0;
        Port_EsenciaRoundCue(2,alpha);
        return;
    }

    HudGfx_ClearAlpha();
    HudGfx_CallBegin(HudNotice_GsBeginMask);
    HudSprite_Draw(&gHudNotice->spr[14], gHudNotice->res, 0);
    HudSprite_Draw(&gHudNotice->spr[0], gHudNotice->res, 1);
    HudGfx_CallEnd(HudNotice_GsEndMask);
    for (i = 0; i < 12; i++) {
        HudSprite_Draw(&gHudNotice->spr[1 + i], gHudNotice->res, 0);
    }
    HudGfx_CallBegin(HudNotice_GsBeginAddAlpha);
    HudSprite_Draw(&gHudNotice->spr[0], gHudNotice->res, 0);
    HudSprite_Draw(&gHudNotice->spr[13], gHudNotice->res, 1);
    HudGfx_CallEnd(HudNotice_GsEndAddAlpha);
}





void HudNotice_UpdateFight(void) {
    HudDSprite * __ptr32 __uptr word = &gHudNotice->spr[0];
    s16 ofs[12][2] = {
        { 40, -70 }, { 190, -40 }, { 190, 40 }, { 90, 90 }, { -109, -61 }, { -160, -20 },
        { -210, 10 }, { -170, 60 }, { 30, -60 }, { 160, -30 }, { -150, 30 }, { -100, 60 },
    };
    HudDSprite * __ptr32 __uptr part = &word[1];
    HudDSprite * __ptr32 __uptr streak = &word[13];
    HudDSprite * __ptr32 __uptr band = &word[14];
    HudNoticeVec d;
    s32 done;
    s32 i;
    f32 t;

    switch (gHudNotice->state) {
    case 0:
        HudSprite_Show(word, 1);
        HudSprite_InitTex(word, gHudNotice->res, 1, 0);
        HudSprite_Center(word);
        HudSprite_Show(band, 1);
        HudSprite_InitPlain(band, 0x80, 0x80, 0x80, 0x80);
        HudSprite_SetRect(band, 0, 512, 0, 448);
        HudSprite_Center(band);
        Ramp_Start(&gHudNotice->rampB, 0xdc28f5p-25f, 0x0p0f, 0x800000p-23f);
        gHudNotice->state++;

    case 1:
        done = Ramp_Step(&gHudNotice->rampB);
        t = Port_powf(gHudNotice->rampB.value, 0xc00000p-22f);
        HudSprite_Show(word, 1);
        HudSprite_InitTex(word, gHudNotice->res, 1, 0);
        HudSprite_Center(word);
        HudSprite_Scale(word, (0x800000p-23f - t) * 0x800000p-24f + 0x800000p-23f, (0x800000p-23f - t) * 0x800000p-24f + 0x800000p-23f);
        HudSprite_SetColor(word, 0x80, 0x80, 0x80, (u8)(t * 0x800000p-16f));
        for (i = 0; i < 12; i++) {
            f32 a;

            HudSprite_Show(&part[i], 1);
            HudSprite_InitTex(&part[i], gHudNotice->res, 1, 0);
            HudSprite_Center(&part[i]);
            HudSprite_Move(&part[i], (s32)(ofs[i][0] * (0x800000p-23f - t)), (s32)(ofs[i][1] * (0x800000p-23f - t)));
            if (i < 6) {
                a = gHudNotice->rampB.value - i / 0xf00000p-19f;
            } else {
                a = gHudNotice->rampB.value - (11 - i) / 0xf00000p-19f;
            }
            a = Port_powf(((a) < 0x0p0f ? 0x0p0f : (0x800000p-23f < (a) ? 0x800000p-23f : (a))), 0xc00000p-22f);
            a *= 0x800000p-17f;
            HudSprite_SetColor(&part[i], 0x80, 0x80, 0x80, (u8)a);
        }
        if (done) {
            for (i = 0; i < 12; i++) {
                HudSprite_Show(&part[i], 0);
            }
            HudSprite_SetColor(word, 0x80, 0x80, 0x80, 0x80);
            Ramp_Start(&gHudNotice->rampB, 0xccccccp-25f, 0x0p0f, 0x800000p-23f);
            gHudNotice->state++;
        }
        break;
    case 2:
        if (Ramp_Step(&gHudNotice->rampB)) {
            Ramp_Start(&gHudNotice->rampB, 0xe66666p-25f, 0x0p0f, 0x800000p-23f);
            gHudNotice->state++;
        }
        break;
    case 3:
        if (Ramp_Step(&gHudNotice->rampB)) {
            Ramp_Start(&gHudNotice->rampB, 0xccccccp-26f, 0x800000p-23f, 0x0p0f);
            gHudNotice->state++;
        }
        break;
    case 4:
        if (Ramp_Step(&gHudNotice->rampB)) {
            Ramp_Start(&gHudNotice->rampB, 0xccccccp-26f, 0x800000p-23f, 0x0p0f);
            gHudNotice->state++;
        }
        break;
    case 5:
        done = Ramp_Step(&gHudNotice->rampB);
        t = gHudNotice->rampB.value;
        HudSprite_SetRect(band, 0, 512, 0, (s32)(t * 0x800000p-17f));
        HudSprite_Center(band);
        if (done) {
            gHudNotice->state++;
        }
        break;
    case 6:
        HudSprite_Show(word, 0);
        HudSprite_Show(streak, 0);
        return;
    }

    if (gHudNotice->state == 2) {
        memset(&d, 0, sizeof(d));
        HudSprite_Show(streak, 1);
        HudSprite_InitTex(streak, gHudNotice->res, 7, 0);
        HudSprite_SetRect(streak, 0, 512, 0, 42);
        HudSprite_SetUv(streak, 0, 512, gHudNotice->streak * 42, gHudNotice->streak * 42 + 42);
        HudSprite_Center(streak);
        d.f[1] = 0x0p0f;
        d.f[0] = 0x800000p-23f - gHudNotice->rampB.value;
        d.f[0] = -(d.f[0] * (streak->uv[1] - streak->uv[0]));
        d.f[1] = d.f[1] * (streak->uv[3] - streak->uv[2]);
        HudSprite_Move(streak, (s32)d.f[0], (s32)d.f[1]);
        HudSprite_SetColor(streak, 0xC0, 0x70, 0x60, 0x80);
        gHudNotice->streak++;
        if (gHudNotice->streak >= 3) {
            gHudNotice->streak = 0;
        }
    } else if (gHudNotice->state == 3) {
        memset(&d, 0, sizeof(d));
        HudSprite_Show(streak, 1);
        HudSprite_InitTex(streak, gHudNotice->res, 7, 0);
        HudSprite_SetRect(streak, 0, 512, 0, 42);
        HudSprite_SetUv(streak, 0, 512, gHudNotice->streak * 42, gHudNotice->streak * 42 + 42);
        HudSprite_Center(streak);
        d.i[0] = Rand_IntRange(-16, 16);
        d.i[1] = 0;
        HudSprite_Move(streak, d.i[0], d.i[1]);
        HudSprite_SetColor(streak, 0xC0, 0x70, 0x60, 0x80);
        gHudNotice->streak++;
        if (gHudNotice->streak >= 3) {
            gHudNotice->streak = 0;
        }
    } else if (gHudNotice->state == 4) {
        memset(&d, 0, sizeof(d));
        HudSprite_Show(streak, 1);
        HudSprite_InitTex(streak, gHudNotice->res, 7, 0);
        HudSprite_SetRect(streak, 0, 512, 0, 42);
        HudSprite_SetUv(streak, 0, 512, gHudNotice->streak * 42, gHudNotice->streak * 42 + 42);
        HudSprite_Center(streak);
        d.f[1] = 0x0p0f;
        d.f[0] = 0x800000p-23f - gHudNotice->rampB.value;
        d.f[0] = d.f[0] * (streak->uv[1] - streak->uv[0]);
        d.f[1] = d.f[1] * (streak->uv[3] - streak->uv[2]);
        HudSprite_Move(streak, (s32)d.f[0], (s32)d.f[1]);
        {
            f32 v = gHudNotice->rampB.value;

            HudSprite_SetColor(streak, (u8)(v * 0xc00000p-16f), (u8)(v * 0xe00000p-17f), (u8)(v * 0xc00000p-17f), 0x80);
        }
        gHudNotice->streak++;
        if (gHudNotice->streak >= 3) {
            gHudNotice->streak = 0;
        }
    } else {
        HudSprite_Show(streak, 0);
    }
}


void HudNotice_DrawKo(void) {

    if (Port_EsenciaFinishCue(2,(gHudNotice->spr[0].flags&1) ? 0 : gHudNotice->spr[0].a*2)) return;

    s32 i;

    HudGfx_ClearAlpha();
    HudGfx_CallBegin(HudNotice_GsBeginMask);
    HudSprite_Draw(&gHudNotice->spr[14], gHudNotice->res, 0);
    HudSprite_Draw(&gHudNotice->spr[0], gHudNotice->res, 1);
    HudGfx_CallEnd(HudNotice_GsEndMask);
    for (i = 0; i < 4; i++) {
        HudSprite_Draw(&gHudNotice->spr[1 + i], gHudNotice->res, 0);
    }
    HudGfx_CallBegin(HudNotice_GsBeginAddAlpha);
    HudSprite_Draw(&gHudNotice->spr[0], gHudNotice->res, 0);
    HudSprite_Draw(&gHudNotice->spr[13], gHudNotice->res, 1);
    HudGfx_CallEnd(HudNotice_GsEndAddAlpha);
}





void HudNotice_UpdateKo(void) {
    HudDSprite * __ptr32 __uptr word = &gHudNotice->spr[0];
    HudDSprite * __ptr32 __uptr part = &word[1];
    HudDSprite * __ptr32 __uptr streak = &word[13];
    HudDSprite * __ptr32 __uptr band = &word[14];
    HudNoticeVec d;
    f32 * __ptr32 __uptr p;
    s32 i;
    f32 s;

    switch (gHudNotice->state) {
    case 0:
        HudSprite_Show(word, 1);
        HudSprite_InitTex(word, gHudNotice->res, 2, 0);
        HudSprite_Center(word);
        HudSprite_Show(band, 1);
        HudSprite_InitPlain(band, 0x80, 0x80, 0x80, 0x80);
        HudSprite_SetRect(band, 0, 512, 0, 448);
        HudSprite_Center(band);



        for (i = 3; i >= 0; i--) {
            f32 * __ptr32 __uptr base = (f32 * __ptr32 __uptr )&gHudNotice->spr;

            p = &base[16 + 3 - i];
            *p = 0x0p0f;
        }
        Ramp_Start(&gHudNotice->rampB, 0x999999p-26f, *p, 0x800000p-24f);
        gHudNotice->state++;

    case 1:
        s = Mathf_Sin(gHudNotice->rampB.value * 0xc90fdap-22f);
        for (i = 0; i < 3; i++) {
            gHudNotice->trail[3 - i] = gHudNotice->trail[2 - i];
        }
        gHudNotice->trail[0] = s;
        HudSprite_Show(word, 1);
        HudSprite_InitTex(word, gHudNotice->res, 2, 0);
        HudSprite_Center(word);
        HudSprite_Scale(word, s * 0xccccccp-25f + 0x800000p-23f, s * 0xccccccp-25f + 0x800000p-23f);
        s = ((gHudNotice->rampB.value * 0x800000p-15f) < 0x0p0f ? 0x0p0f : (0x800000p-16f < (gHudNotice->rampB.value * 0x800000p-15f) ? 0x800000p-16f : (gHudNotice->rampB.value * 0x800000p-15f)));
        HudSprite_SetColor(word, 0x80, 0x80, 0x80, (u8)s);
        for (i = 0; i < 3; i++) {
            s = gHudNotice->trail[i + 1];
            if (s == gHudNotice->trail[0]) {
                HudSprite_Show(&part[i + 1], 0);
            } else {
                HudSprite_Show(&part[i + 1], 1);
            }
            HudSprite_InitTex(&part[i + 1], gHudNotice->res, 2, 0);
            HudSprite_Center(&part[i + 1]);
            HudSprite_Scale(&part[i + 1], s * 0xccccccp-25f + 0x800000p-23f, s * 0xccccccp-25f + 0x800000p-23f);
            s = ((gHudNotice->rampB.value * 0x800000p-15f) < 0x0p0f ? 0x0p0f : (0xc00000p-18f < (gHudNotice->rampB.value * 0x800000p-15f) ? 0xc00000p-18f : (gHudNotice->rampB.value * 0x800000p-15f)));
            HudSprite_SetColor(&part[i + 1], 0x80, 0x80, 0x80, (u8)s);
        }
        if (Ramp_Step(&gHudNotice->rampB)) {
            Ramp_Start(&gHudNotice->rampB, 0xccccccp-25f, 0x800000p-24f, 0x800000p-23f);
            gHudNotice->state++;
        }
        break;
    case 2:
        s = Mathf_Sin(gHudNotice->rampB.value * 0xc90fdap-22f);
        for (i = 0; i < 3; i++) {
            gHudNotice->trail[3 - i] = gHudNotice->trail[2 - i];
        }
        gHudNotice->trail[0] = s;
        HudSprite_Show(word, 1);
        HudSprite_InitTex(word, gHudNotice->res, 2, 0);
        HudSprite_Center(word);
        HudSprite_Scale(word, s * 0xccccccp-25f + 0x800000p-23f, s * 0xccccccp-25f + 0x800000p-23f);
        s = ((gHudNotice->rampB.value * 0x800000p-15f) < 0x0p0f ? 0x0p0f : (0x800000p-16f < (gHudNotice->rampB.value * 0x800000p-15f) ? 0x800000p-16f : (gHudNotice->rampB.value * 0x800000p-15f)));
        HudSprite_SetColor(word, 0x80, 0x80, 0x80, (u8)s);
        for (i = 0; i < 3; i++) {
            s = gHudNotice->trail[i + 1];
            if (s == gHudNotice->trail[0]) {
                HudSprite_Show(&part[i + 1], 0);
            } else {
                HudSprite_Show(&part[i + 1], 1);
            }
            HudSprite_InitTex(&part[i + 1], gHudNotice->res, 2, 0);
            HudSprite_Center(&part[i + 1]);
            HudSprite_Scale(&part[i + 1], s * 0xccccccp-25f + 0x800000p-23f, s * 0xccccccp-25f + 0x800000p-23f);
            s = ((gHudNotice->rampB.value * 0x800000p-15f) < 0x0p0f ? 0x0p0f : (0xc00000p-18f < (gHudNotice->rampB.value * 0x800000p-15f) ? 0xc00000p-18f : (gHudNotice->rampB.value * 0x800000p-15f)));
            HudSprite_SetColor(&part[i + 1], 0x80, 0x80, 0x80, (u8)s);
        }
        if (Ramp_Step(&gHudNotice->rampB) && (part[i].flags & 1)) {
            Ramp_Start(&gHudNotice->rampB, 0xccccccp-26f, 0x0p0f, 0x800000p-23f);
            gHudNotice->state++;
        }
        break;
    case 3:
        if (Ramp_Step(&gHudNotice->rampB)) {
            Ramp_Start(&gHudNotice->rampB, 0x8cccccp-24f, 0x0p0f, 0x800000p-23f);
            gHudNotice->state++;
        }
        break;
    case 4:
        if (Ramp_Step(&gHudNotice->rampB)) {
            Ramp_Start(&gHudNotice->rampB, 0xccccccp-25f, 0x800000p-23f, 0x0p0f);
            gHudNotice->state++;
        }
        break;
    case 5:
        if (Ramp_Step(&gHudNotice->rampB)) {
            Ramp_Start(&gHudNotice->rampB, 0xccccccp-26f, 0x800000p-23f, 0x0p0f);
            gHudNotice->state++;
        }
        break;
    case 6:
        if (Ramp_Step(&gHudNotice->rampB)) {
            gHudNotice->state++;
        }
        HudSprite_SetRect(band, 0, 512, 0, (s32)(gHudNotice->rampB.value * 0x800000p-17f));
        HudSprite_Center(band);
        break;
    case 7:
        HudSprite_Show(word, 0);
        HudSprite_Show(part, 0);
        HudSprite_Show(streak, 0);
        return;
    }

    if (gHudNotice->state == 3) {
        memset(&d, 0, sizeof(d));
        HudSprite_Show(streak, 1);
        HudSprite_InitTex(streak, gHudNotice->res, 7, 0);
        HudSprite_SetRect(streak, 0, 512, 0, 42);
        HudSprite_SetUv(streak, 0, 512, gHudNotice->streak * 42, gHudNotice->streak * 42 + 42);
        HudSprite_Center(streak);
        d.f[1] = 0x0p0f;
        d.f[0] = 0x800000p-23f - gHudNotice->rampB.value;
        d.f[0] = -(d.f[0] * (streak->uv[1] - streak->uv[0]));
        d.f[1] = d.f[1] * (streak->uv[3] - streak->uv[2]);
        HudSprite_Move(streak, (s32)d.f[0], (s32)d.f[1]);
        HudSprite_SetColor(streak, 0xFF, 0x60, 0x60, 0x80);
        gHudNotice->streak++;
        if (gHudNotice->streak >= 3) {
            gHudNotice->streak = 0;
        }
    } else if (gHudNotice->state == 4) {
        memset(&d, 0, sizeof(d));
        HudSprite_Show(streak, 1);
        HudSprite_InitTex(streak, gHudNotice->res, 7, 0);
        HudSprite_SetRect(streak, 0, 512, 0, 42);
        HudSprite_SetUv(streak, 0, 512, gHudNotice->streak * 42, gHudNotice->streak * 42 + 42);
        HudSprite_Center(streak);
        d.i[0] = Rand_IntRange(-16, 16);
        d.i[1] = 0;
        HudSprite_Move(streak, d.i[0], d.i[1]);
        HudSprite_SetColor(streak, 0xFF, 0x60, 0x60, 0x80);
        gHudNotice->streak++;
        if (gHudNotice->streak >= 3) {
            gHudNotice->streak = 0;
        }
    } else if (gHudNotice->state == 5) {
        memset(&d, 0, sizeof(d));
        HudSprite_Show(streak, 1);
        HudSprite_InitTex(streak, gHudNotice->res, 7, 0);
        HudSprite_SetRect(streak, 0, 512, 0, 42);
        HudSprite_SetUv(streak, 0, 512, gHudNotice->streak * 42, gHudNotice->streak * 42 + 42);
        HudSprite_Center(streak);
        d.f[1] = 0x0p0f;
        d.f[0] = 0x800000p-23f - gHudNotice->rampB.value;
        d.f[0] = d.f[0] * (streak->uv[1] - streak->uv[0]);
        d.f[1] = d.f[1] * (streak->uv[3] - streak->uv[2]);
        HudSprite_Move(streak, (s32)d.f[0], (s32)d.f[1]);
        {
            f32 v = gHudNotice->rampB.value;

            HudSprite_SetColor(streak, (u8)(v * 0xff0000p-16f), (u8)(v * 0xc00000p-17f), (u8)(v * 0xc00000p-17f), 0x80);
        }
        gHudNotice->streak++;
        if (gHudNotice->streak >= 3) {
            gHudNotice->streak = 0;
        }
    } else {
        HudSprite_Show(streak, 0);
    }
}


void HudNotice_DrawBandA(void) {

    s32 state=gHudNotice->state;
    s32 alpha=state==2||state==6 ? (s32)(gHudNotice->rampA.value*0xff0000p-16f) :
        state>=3&&state<=5 ? 255 : 0;
    if (Port_EsenciaFinishCue(3,alpha)) return;

    HudGfx_ClearAlpha();
    HudGfx_CallBegin(HudNotice_GsBeginMask);
    HudSprite_Draw(&gHudNotice->spr[14], gHudNotice->res, 0);
    HudSprite_Draw(&gHudNotice->spr[0], gHudNotice->res, 1);
    HudGfx_CallEnd(HudNotice_GsEndMask);
    HudSprite_Draw(&gHudNotice->spr[1], gHudNotice->res, 0);
}





void HudNotice_UpdateBandA(void) {
    Ramp * __ptr32 __uptr ramp = &gHudNotice->rampA;
    HudDSprite * __ptr32 __uptr word = &gHudNotice->spr[0];
    HudDSprite * __ptr32 __uptr band = &word[14];
    HudDSprite * __ptr32 __uptr copy = &word[1];
    s32 done;
    f32 v;
    f32 one;

    switch (gHudNotice->state) {
    case 0:
        HudSprite_Show(word, 1);
        HudSprite_InitTex(word, gHudNotice->res, 3, 0);
        HudSprite_SetRect(word, -256, 256, -32, 32);
        HudSprite_SetUv(word, 0, 512, 64, 128);
        HudSprite_Show(copy, 0);
        HudSprite_InitTex(copy, gHudNotice->res, 3, 0);
        HudSprite_SetRect(copy, -256, 256, -32, 32);
        HudSprite_SetUv(copy, 0, 512, 64, 128);
        Ramp_Start(ramp, 0xf5c28fp-26f, 0x0p0f, 0x800000p-23f);
        gHudNotice->state++;

    case 1:
        one = 0x800000p-23f;
        done = Ramp_Step(ramp);
        v = one - ramp->value;
        HudSprite_Show(band, 1);
        HudSprite_InitPlain(band, 0x80, 0x80, 0x80, 0x80);
        HudSprite_SetRect(band, 0, 512, 0, 4);
        HudSprite_Center(band);
        HudSprite_Move(band, (s32)(v * (-0x800000p-14f)), 0);
        if (done) {
            Ramp_Start(ramp, 0xf5c28fp-26f, 0x0p0f, one);
            gHudNotice->state++;
        }
        break;
    case 2:
        done = Ramp_Step(ramp);
        v = ramp->value * 0xf00000p-18f + 0x800000p-21f;
        HudSprite_InitPlain(band, 0x80, 0x80, 0x80, 0x80);
        HudSprite_SetRect(band, 0, 512, 0, (s32)v);
        HudSprite_Center(band);
        if (done) {
            Ramp_Start(ramp, 0x800000p-25f, 0x0p0f, 0x800000p-23f);
            gHudNotice->state++;
        }
        break;
    case 3:
        if (Ramp_Step(ramp)) {
            Ramp_Start(ramp, 0xa3d70ap-24f, 0x800000p-23f, 0x0p0f);
            gHudNotice->state++;
        }
        break;
    case 4:
        done = Ramp_Step(ramp);
        HudSprite_Show(copy, 1);
        HudSprite_InitTex(copy, gHudNotice->res, 3, 0);
        HudSprite_SetRect(copy, -256, 256, -32, 32);
        HudSprite_SetUv(copy, 0, 512, 64, 128);
        ({ __auto_type __r2l1 = ((u8)(Port_powf(ramp->value, 0xc00000p-22f) * 0x800000p-16f)); __auto_type __r2l2 = (copy); HudSprite_SetColor(__r2l2, 0x80, 0x80, 0x80, __r2l1); });
        one = 0x800000p-23f;
        v = (one - Port_powf(ramp->value, 0xc00000p-22f)) + one;
        HudSprite_Scale(copy, v, v);
        if (done) {
            Ramp_Start(&gHudNotice->rampB, 0x999999p-24f, one, 0x0p0f);
            gHudNotice->state++;
        }
        break;
    case 5:
        if (Ramp_Step(ramp)) {
            Ramp_Start(ramp, 0xf5c28fp-26f, 0x800000p-23f, 0x0p0f);
            gHudNotice->state++;
        }
        break;
    case 6:
        done = Ramp_Step(ramp);
        v = ramp->value * 0xf00000p-18f + 0x800000p-21f;
        HudSprite_InitPlain(band, 0x80, 0x80, 0x80, 0x80);
        HudSprite_SetRect(band, 0, 512, 0, (s32)v);
        HudSprite_Center(band);
        if (done) {
            Ramp_Start(ramp, 0xf5c28fp-26f, 0x0p0f, 0x800000p-23f);
            gHudNotice->state++;
        }
        break;
    case 7:
        done = Ramp_Step(ramp);
        v = ramp->value;
        HudSprite_SetRect(band, 0, 512, 0, 4);
        HudSprite_Center(band);
        HudSprite_Move(band, (s32)(v * 0x800000p-14f), 0);
        if (done) {
            gHudNotice->state++;
        }
        break;
    case 8:
        HudSprite_Show(word, 0);
        HudSprite_Show(band, 0);
        HudSprite_Show(copy, 0);
        break;
    }
}


void HudNotice_DrawBandB(void) {
    HudGfx_ClearAlpha();
    HudGfx_CallBegin(HudNotice_GsBeginMask);
    HudSprite_Draw(&gHudNotice->spr[14], gHudNotice->res, 0);
    HudSprite_Draw(&gHudNotice->spr[0], gHudNotice->res, 1);
    HudGfx_CallEnd(HudNotice_GsEndMask);
    HudSprite_Draw(&gHudNotice->spr[1], gHudNotice->res, 0);
}





void HudNotice_UpdateBandB(void) {
    Ramp * __ptr32 __uptr ramp = &gHudNotice->rampA;
    HudDSprite * __ptr32 __uptr word = &gHudNotice->spr[0];
    HudDSprite * __ptr32 __uptr band = &word[14];
    HudDSprite * __ptr32 __uptr copy = &word[1];
    s32 done;
    f32 v;
    f32 one;

    switch (gHudNotice->state) {
    case 0:
        HudSprite_Show(word, 1);
        HudSprite_InitTex(word, gHudNotice->res, 3, 0);
        HudSprite_SetRect(word, -256, 256, -32, 32);
        HudSprite_SetUv(word, 0, 512, 0, 64);
        HudSprite_Show(copy, 0);
        HudSprite_InitTex(copy, gHudNotice->res, 3, 0);
        HudSprite_SetRect(copy, -256, 256, -32, 32);
        HudSprite_SetUv(copy, 0, 512, 0, 64);
        Ramp_Start(ramp, 0xf5c28fp-26f, 0x0p0f, 0x800000p-23f);
        gHudNotice->state++;

    case 1:
        one = 0x800000p-23f;
        done = Ramp_Step(ramp);
        v = one - ramp->value;
        HudSprite_Show(band, 1);
        HudSprite_InitPlain(band, 0x80, 0x80, 0x80, 0x80);
        HudSprite_SetRect(band, 0, 512, 0, 4);
        HudSprite_Center(band);
        HudSprite_Move(band, (s32)(v * (-0x800000p-14f)), 0);
        if (done) {
            Ramp_Start(ramp, 0xf5c28fp-26f, 0x0p0f, one);
            gHudNotice->state++;
        }
        break;
    case 2:
        done = Ramp_Step(ramp);
        v = ramp->value * 0xf00000p-18f + 0x800000p-21f;
        HudSprite_InitPlain(band, 0x80, 0x80, 0x80, 0x80);
        HudSprite_SetRect(band, 0, 512, 0, (s32)v);
        HudSprite_Center(band);
        if (done) {
            Ramp_Start(ramp, 0x800000p-25f, 0x0p0f, 0x800000p-23f);
            gHudNotice->state++;
        }
        break;
    case 3:
        if (Ramp_Step(ramp)) {
            Ramp_Start(ramp, 0xa3d70ap-24f, 0x800000p-23f, 0x0p0f);
            gHudNotice->state++;
        }
        break;
    case 4:
        done = Ramp_Step(ramp);
        HudSprite_Show(copy, 1);
        HudSprite_InitTex(copy, gHudNotice->res, 3, 0);
        HudSprite_SetRect(copy, -256, 256, -32, 32);
        HudSprite_SetUv(copy, 0, 512, 0, 64);
        ({ __auto_type __r2l3 = ((u8)(Port_powf(ramp->value, 0xc00000p-22f) * 0x800000p-16f)); __auto_type __r2l4 = (copy); HudSprite_SetColor(__r2l4, 0x80, 0x80, 0x80, __r2l3); });
        one = 0x800000p-23f;
        v = (one - Port_powf(ramp->value, 0xc00000p-22f)) + one;
        HudSprite_Scale(copy, v, v);
        if (done) {
            Ramp_Start(&gHudNotice->rampB, 0x999999p-24f, one, 0x0p0f);
            gHudNotice->state++;
        }
        break;
    case 5:
        if (Ramp_Step(ramp)) {
            Ramp_Start(ramp, 0xf5c28fp-26f, 0x800000p-23f, 0x0p0f);
            gHudNotice->state++;
        }
        break;
    case 6:
        done = Ramp_Step(ramp);
        v = ramp->value * 0xf00000p-18f + 0x800000p-21f;
        HudSprite_InitPlain(band, 0x80, 0x80, 0x80, 0x80);
        HudSprite_SetRect(band, 0, 512, 0, (s32)v);
        HudSprite_Center(band);
        if (done) {
            Ramp_Start(ramp, 0xf5c28fp-26f, 0x0p0f, 0x800000p-23f);
            gHudNotice->state++;
        }
        break;
    case 7:
        done = Ramp_Step(ramp);
        v = ramp->value;
        HudSprite_SetRect(band, 0, 512, 0, 4);
        HudSprite_Center(band);
        HudSprite_Move(band, (s32)(v * 0x800000p-14f), 0);
        if (done) {
            gHudNotice->state++;
        }
        break;
    case 8:
        HudSprite_Show(word, 0);
        HudSprite_Show(band, 0);
        HudSprite_Show(copy, 0);
        break;
    }
}





void HudNotice_UpdateSpinA(HudDNode *node) {
    Ramp * __ptr32 __uptr ramp = &gHudNotice->rampA;
    HudDSprite * __ptr32 __uptr word = &gHudNotice->spr[0];
    HudDSprite * __ptr32 __uptr streak = &word[13];
    f32 rot = 0x0p0f;
    s32 done;
    f32 v;
    f32 one;

    switch (gHudNotice->state) {
    case 0:
        HudSprite_Show(word, 1);
        HudSprite_InitTex(word, gHudNotice->res, 4, 0);
        HudSprite_SetRect(word, -256, 256, -32, 32);
        HudSprite_SetUv(word, 0, 512, 0, 64);
        Ramp_Start(ramp, 0xd47ae1p-24f, 0x800000p-23f, 0x0p0f);
        gHudNotice->state++;

    case 1:
        done = Ramp_Step(ramp);
        rot = Port_powf(ramp->value, 0xc00000p-22f) * 0xc00000p-23f * 0xc90fdap-21f;
        while (rot > 0xc90fdap-22f) {
            rot -= 0xc90fdap-21f;
        }
        HudSprite_InitTex(word, gHudNotice->res, 4, 0);
        HudSprite_SetRect(word, -256, 256, -32, 32);
        HudSprite_SetUv(word, 0, 512, 0, 64);
        v = 0x800000p-23f - Port_powf(ramp->value, 0xc00000p-22f);
        HudSprite_SetColor(word, 0x80, 0x80, 0x80, (u8)(v * 0x800000p-16f));
        one = 0x800000p-23f;
        v = Port_powf(ramp->value, 0xc00000p-22f) + one;
        HudSprite_Scale(word, v, v);
        if (done) {
            Ramp_Start(ramp, one, 0x0p0f, one);
            rot = 0x0p0f;
            gHudNotice->state++;
        }
        break;
    case 2:
        if (Ramp_Step(ramp)) {
            Ramp_Start(ramp, 0xeb851ep-26f, 0x800000p-23f, 0x0p0f);
            gHudNotice->state++;
        }
        break;
    case 3:
        done = Ramp_Step(ramp);
        HudSprite_InitTex(word, gHudNotice->res, 4, 0);
        HudSprite_SetRect(word, -256, 256, -32, 32);
        HudSprite_SetUv(word, 0, 512, 0, 64);
        ({ __auto_type __r2l5 = ((u8)(Port_powf(ramp->value, 0xc00000p-22f) * 0x800000p-16f)); __auto_type __r2l6 = (word); HudSprite_SetColor(__r2l6, 0x80, 0x80, 0x80, __r2l5); });
        v = 0x800000p-22f - Port_powf(ramp->value, 0xc00000p-22f);
        HudSprite_Scale(word, v, v);
        if (done) {
            word->a = 0;
            gHudNotice->state++;
        }
        break;
    case 4:
        HudSprite_Show(word, 0);
        HudSprite_Show(streak, 0);
        return;
    }
    HudNode_SetRot(node, rot);
}





void HudNotice_UpdateSpinB(HudDNode *node) {
    Ramp * __ptr32 __uptr ramp = &gHudNotice->rampA;
    HudDSprite * __ptr32 __uptr word = &gHudNotice->spr[0];
    HudDSprite * __ptr32 __uptr streak = &word[13];
    f32 rot = 0x0p0f;
    s32 done;
    f32 v;
    f32 one;

    switch (gHudNotice->state) {
    case 0:
        HudSprite_Show(word, 1);
        HudSprite_InitTex(word, gHudNotice->res, 4, 0);
        HudSprite_SetRect(word, -256, 256, -32, 32);
        HudSprite_SetUv(word, 0, 512, 64, 128);
        Ramp_Start(ramp, 0xd47ae1p-24f, 0x800000p-23f, 0x0p0f);
        gHudNotice->state++;

    case 1:
        done = Ramp_Step(ramp);
        rot = Port_powf(ramp->value, 0xc00000p-22f) * 0xc00000p-23f * 0xc90fdap-21f;
        while (rot > 0xc90fdap-22f) {
            rot -= 0xc90fdap-21f;
        }
        HudSprite_InitTex(word, gHudNotice->res, 4, 0);
        HudSprite_SetRect(word, -256, 256, -32, 32);
        HudSprite_SetUv(word, 0, 512, 64, 128);
        v = 0x800000p-23f - Port_powf(ramp->value, 0xc00000p-22f);
        HudSprite_SetColor(word, 0x80, 0x80, 0x80, (u8)(v * 0x800000p-16f));
        one = 0x800000p-23f;
        v = Port_powf(ramp->value, 0xc00000p-22f) + one;
        HudSprite_Scale(word, v, v);
        if (done) {
            Ramp_Start(ramp, one, 0x0p0f, one);
            rot = 0x0p0f;
            gHudNotice->state++;
        }
        break;
    case 2:
        if (Ramp_Step(ramp)) {
            Ramp_Start(ramp, 0xeb851ep-26f, 0x800000p-23f, 0x0p0f);
            gHudNotice->state++;
        }
        break;
    case 3:
        done = Ramp_Step(ramp);
        HudSprite_InitTex(word, gHudNotice->res, 4, 0);
        HudSprite_SetRect(word, -256, 256, -32, 32);
        HudSprite_SetUv(word, 0, 512, 64, 128);
        ({ __auto_type __r2l7 = ((u8)(Port_powf(ramp->value, 0xc00000p-22f) * 0x800000p-16f)); __auto_type __r2l8 = (word); HudSprite_SetColor(__r2l8, 0x80, 0x80, 0x80, __r2l7); });
        v = 0x800000p-22f - Port_powf(ramp->value, 0xc00000p-22f);
        HudSprite_Scale(word, v, v);
        if (done) {
            word->a = 0;
            gHudNotice->state++;
        }
        break;
    case 4:
        HudSprite_Show(word, 0);
        HudSprite_Show(streak, 0);
        return;
    }
    HudNode_SetRot(node, rot);
}


void HudNotice_DrawTrail(void) {

    s32 alpha=(gHudNotice->spr[0].flags&1) ? 0 : gHudNotice->spr[0].a*2;
    if (!alpha && gHudNotice->state==1 && !(gHudNotice->spr[1].flags&1)) alpha=gHudNotice->spr[1].a*2;
    if (Port_EsenciaFinishCue(6,alpha)) return;

    s32 i;

    HudGfx_ClearAlpha();
    HudSprite_Draw(&gHudNotice->spr[0], gHudNotice->res, 0);
    for (i = 0; i < 8; i++) {
        HudSprite_Draw(&gHudNotice->spr[1 + i], gHudNotice->res, 0);
    }
    HudGfx_CallBegin(HudNotice_GsBeginAddAlpha);
    HudSprite_Draw(&gHudNotice->spr[0], gHudNotice->res, 0);
    HudSprite_Draw(&gHudNotice->spr[13], gHudNotice->res, 1);
    HudGfx_CallEnd(HudNotice_GsEndAddAlpha);
}






void HudNotice_UpdateTrail(void) {
    Ramp * __ptr32 __uptr ramp = &gHudNotice->rampA;
    HudDSprite * __ptr32 __uptr word = &gHudNotice->spr[0];
    HudDSprite * __ptr32 __uptr part = &word[1];
    HudDSprite * __ptr32 __uptr streak = &word[13];
    HudNoticeVec d;
    HudDSprite * __ptr32 __uptr spr;
    s32 done;
    s32 i;

    switch (gHudNotice->state) {
    case 0:
        HudSprite_Show(word, 0);
        HudSprite_InitTex(word, gHudNotice->res, 5, 0);
        HudSprite_Center(word);
        HudSprite_Show(streak, 0);
        for (i = 0; i < 8; i++) {
            gHudNotice->trail[i] = 0x800000p-23f;
            HudSprite_Show(&part[i], 0);
            HudSprite_InitTex(&part[i], gHudNotice->res, 5, 0);
            HudSprite_Center(&part[i]);
        }
        Ramp_Start(ramp, 0xee147ap-24f, 0x800000p-23f, 0x0p0f);
        gHudNotice->state++;

    case 1:
        for (i = 6; i >= 0; i--) {
            gHudNotice->trail[i + 1] = gHudNotice->trail[i];
        }
        done = Ramp_Step(ramp);
        gHudNotice->trail[0] = ramp->value;
        for (i = 0; i < 8; i++) {
            f32 a;

            if (i > 0) {
                if (gHudNotice->trail[0] != gHudNotice->trail[i - 1]) {
                    HudSprite_Show(&part[i], 1);
                } else {
                    HudSprite_Show(&part[i], 0);
                }
            } else {
                HudSprite_Show(&part[i], 1);
            }
            HudSprite_InitTex(&part[i], gHudNotice->res, 5, 0);
            spr = &part[i];
            HudSprite_Center(&part[i]);
            a = 0x800000p-23f - Port_powf(0x800000p-23f - gHudNotice->trail[i], 0xc00000p-22f);
            a += 0x800000p-23f;
            HudSprite_Scale(&part[i], a, a);
            ({ __auto_type __r2l9 = ((u8)((0x800000p-23f - (0x800000p-23f - Port_powf(0x800000p-23f - gHudNotice->trail[i], 0xc00000p-22f))) * 0x800000p-16f)); __auto_type __r2l10 = (spr); HudSprite_SetColor(__r2l10, 0x80, 0x80, 0x80, __r2l9); });
        }
        if (done && gHudNotice->trail[0] == gHudNotice->trail[7]) {
            Ramp_Start(ramp, 0xb33333p-25f, 0x0p0f, 0x800000p-23f);
            for (i = 0; i < 8; i++) {
                HudSprite_Show(&part[i], 0);
            }
            HudSprite_Show(word, 1);
            gHudNotice->state++;
        }
        break;
    case 2:
        if (Ramp_Step(ramp)) {
            Ramp_Start(ramp, 0xccccccp-24f, 0x800000p-23f, 0x0p0f);
            gHudNotice->state++;
        }
        break;
    case 3:
        if (Ramp_Step(ramp)) {
            Ramp_Start(ramp, 0xb33333p-25f, 0x800000p-23f, 0x0p0f);
            gHudNotice->state++;
        }
        break;
    case 4:
        if (Ramp_Step(ramp)) {
            Ramp_Start(ramp, 0x999999p-25f, 0x800000p-23f, 0x0p0f);
            gHudNotice->state++;
        }
        break;
    case 5:
        if (Ramp_Step(ramp)) {
            Ramp_Start(ramp, 0x999999p-25f, 0x800000p-23f, 0x0p0f);
            gHudNotice->state++;
        }
        break;
    case 6:
        HudSprite_Show(word, 1);
        HudSprite_InitTex(word, gHudNotice->res, 5, 0);
        HudSprite_Center(word);
        if (Ramp_Step(ramp)) {
            word->a = 0;
            gHudNotice->state++;
        } else {
            f32 a;

            word->a = (u8)(Port_powf(ramp->value, 0xc00000p-22f) * 0x800000p-16f);
            a = (0x800000p-23f - Port_powf(ramp->value, 0xc00000p-22f)) * 0x999999p-25f + 0x800000p-23f;
            HudSprite_Scale(word, a, a);
        }
        break;
    case 7:
        HudSprite_Show(word, 0);
        HudSprite_Show(streak, 0);
        for (i = 0; i < 8; i++) {
            HudSprite_Show(&part[i], 0);
        }
        return;
    }

    if (gHudNotice->state == 2) {
        memset(&d, 0, sizeof(d));
        HudSprite_Show(streak, 1);
        HudSprite_InitTex(streak, gHudNotice->res, 7, 0);
        HudSprite_SetRect(streak, 0, 512, 0, 42);
        HudSprite_SetUv(streak, 0, 512, gHudNotice->streak * 42, gHudNotice->streak * 42 + 42);
        HudSprite_Center(streak);
        d.f[1] = 0x0p0f;
        d.f[0] = 0x800000p-23f - ramp->value;
        d.f[0] = -(d.f[0] * (streak->uv[1] - streak->uv[0]));
        d.f[1] = d.f[1] * (streak->uv[3] - streak->uv[2]);
        HudSprite_Move(streak, (s32)d.f[0], (s32)d.f[1]);
        HudSprite_SetColor(streak, 0xC0, 0x70, 0x60, 0x80);
        gHudNotice->streak++;
        if (gHudNotice->streak >= 3) {
            gHudNotice->streak = 0;
        }
    } else if (gHudNotice->state == 3) {
        memset(&d, 0, sizeof(d));
        HudSprite_Show(streak, 1);
        HudSprite_InitTex(streak, gHudNotice->res, 7, 0);
        HudSprite_SetRect(streak, 0, 512, 0, 42);
        HudSprite_SetUv(streak, 0, 512, gHudNotice->streak * 42, gHudNotice->streak * 42 + 42);
        HudSprite_Center(streak);
        d.i[0] = Rand_IntRange(-16, 16);
        d.i[1] = 0;
        HudSprite_Move(streak, d.i[0], d.i[1]);
        HudSprite_SetColor(streak, 0xC0, 0x70, 0x60, 0x80);
        gHudNotice->streak++;
        if (gHudNotice->streak >= 3) {
            gHudNotice->streak = 0;
        }
    } else if (gHudNotice->state == 4) {
        memset(&d, 0, sizeof(d));
        HudSprite_Show(streak, 1);
        HudSprite_InitTex(streak, gHudNotice->res, 7, 0);
        HudSprite_SetRect(streak, 0, 512, 0, 42);
        HudSprite_SetUv(streak, 0, 512, gHudNotice->streak * 42, gHudNotice->streak * 42 + 42);
        HudSprite_Center(streak);
        d.f[1] = 0x0p0f;
        d.f[0] = 0x800000p-23f - ramp->value;
        d.f[0] = d.f[0] * (streak->uv[1] - streak->uv[0]);
        d.f[1] = d.f[1] * (streak->uv[3] - streak->uv[2]);
        HudSprite_Move(streak, (s32)d.f[0], (s32)d.f[1]);
        {
            f32 v = ramp->value;

            HudSprite_SetColor(streak, (u8)(v * 0xc00000p-16f), (u8)(v * 0xe00000p-17f), (u8)(v * 0xc00000p-17f), 0x80);
        }
        gHudNotice->streak++;
        if (gHudNotice->streak >= 3) {
            gHudNotice->streak = 0;
        }
    } else {
        HudSprite_Show(streak, 0);
    }
}
