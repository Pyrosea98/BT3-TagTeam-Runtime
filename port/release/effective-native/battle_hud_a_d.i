# 1 "/src/src/battle/hud_a_d.c"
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
# 1 "/src/src/battle/hud_a_d.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/battle/hud_a_d.c" 2
# 1 "include/battle/hud_a.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/hud_a.h" 2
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
# 6 "include/battle/hud_a.h" 2
# 21 "include/battle/hud_a.h"
typedef struct HudRect {
               s16 x0;
               s16 x1;
               s16 y0;
               s16 y1;
} HudRect;


typedef struct HudSprite {
               u32 flags;
               s16 tex;
               s16 texSub;
               HudRect pos;

               HudRect uv;
               u8 r, g, b, a;
} HudSprite;


typedef struct HudTex {
               u8 unk0[0x28];
               s32 mark;
               u8 unk2C[0x14];
} HudTex;


typedef struct HudRes {
               s32 texCount;
               s32 unk4[3];
               HudTex * __ptr32 __uptr tex;
} HudRes;

typedef struct HudNode HudNode;
struct HudNode {
               u32 flags;
               f32 rot;
               s32 unk8[2];
               s32 x;
               s32 y;
               s32 ofsX;
               s32 ofsY;
               u32 spriteCount;
               HudSprite * __ptr32 __uptr * __ptr32 __uptr sprites;
               u32 childCount;
               HudNode * __ptr32 __uptr * __ptr32 __uptr children;
               void (* __ptr32 __uptr update)();

               void (* __ptr32 __uptr draw)(HudNode *node);
};
# 83 "include/battle/hud_a.h"
typedef struct Hud {
               HudNode * __ptr32 __uptr gauge;
               HudNode * __ptr32 __uptr timer;
               HudNode * __ptr32 __uptr team;
               HudNode * __ptr32 __uptr notice;
               HudNode * __ptr32 __uptr combo;
               HudNode * __ptr32 __uptr prompt;
               HudNode * __ptr32 __uptr caption;
               HudRes * __ptr32 __uptr res[5];
               union {
        u32 flags;
        struct {
            u32 showGauges : 1;
            u32 showTimer : 1;
            u32 showNotice : 1;
            u32 showCombo : 1;
            u32 showPrompt : 1;
        };
    };
               s32 replayMode;
} Hud;


typedef struct HudTeamHp {
               s32 cur[2];
               s32 max[2];
} HudTeamHp;




typedef struct HudTeam {
                HudRes * __ptr32 __uptr res;
                HudSprite * __ptr32 __uptr sprites;
                HudNode * __ptr32 __uptr nodes;
                s32 side;
                HudTeamHp hp;
                struct {
        s32 gauge[2];
        s32 reserve[2];
    } sw;
                HudRes * __ptr32 __uptr faceRes[2];
                Ramp flash[2];
                s32 shown[2];
                Ramp slide[2];
                s32 switching[2];
                Ramp flipA[2];
                Ramp flipB[2];
                s32 flipDone[2];
                struct {
        s32 cur[2];
        s32 prev[2];
    } target;
                HudTeamHp prevHp;
                Ramp hide;
} HudTeam;






typedef struct HudCaption {
               HudRes * __ptr32 __uptr res;
               HudSprite * __ptr32 __uptr sprites;
               HudNode * __ptr32 __uptr nodes;
               Ramp pulse;
} HudCaption;



typedef struct HudGauge {
               HudRes * __ptr32 __uptr res;
               HudSprite * __ptr32 __uptr sprites;
               u8 unk8[0x1C];
               s32 side;
               s32 hpShown[2];
               struct {
        s32 hp[2];
    } cur;
} HudGauge;



extern Hud * __ptr32 __uptr gHud;
extern HudTeam * __ptr32 __uptr gHudTeam;
extern HudCaption * __ptr32 __uptr gHudCaption;
extern HudGauge * __ptr32 __uptr gHudGauge;


void Hud_ClearTexMarks(void);
void HudNode_Update(HudNode *node);
void HudNode_Draw(HudNode *node, s32 mirror);
void Hud_SetReplayMode(s32 mode);
void Hud_ShowAll(s32 on);
void Hud_ShowGauges(s32 on);
void Hud_ShowTimer(s32 on);
void Hud_ShowNotice(s32 on);
void Hud_ShowCombo(s32 on);
void Hud_ShowPrompt(s32 on);
void Hud_Init(void);
void Hud_Term(void);
void Hud_PreUpdate(void);
void Hud_Reset(void);
void Hud_SlideOut(f32 seconds);
void Hud_SlideIn(f32 seconds);
void Hud_Draw(void);


void HudTeam_SelectSide(s32 side);
void HudTeam_SetTargetHp(s32 side, s32 hp);
void HudTeam_SetTargetHpMax(s32 side, s32 hpMax);
void HudTeam_SetSwitchGauge(s32 side, s32 gauge);
void HudTeam_SetTarget(s32 side, s32 member);
void HudTeam_SetReserveCount(s32 side, s32 count);
void HudTeam_SlideOut(f32 seconds);
void HudTeam_SlideIn(f32 seconds);
void HudTeam_SetSwitching(s32 side, s32 on);
void HudTeam_StartFlipNext(s32 side);
void HudTeam_StartFlipPrev(s32 side);
void HudTeam_Init(HudNode * __ptr32 __uptr *out, HudRes *res);
void HudTeam_Term(void);
void HudTeam_Reset(void);


void HudCaption_Init(HudNode * __ptr32 __uptr *out, HudRes *res);
void HudCaption_Term(void);
void HudCaption_Reset(void);
# 3 "/src/src/battle/hud_a_d.c" 2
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
# 4 "/src/src/battle/hud_a_d.c" 2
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
# 5 "/src/src/battle/hud_a_d.c" 2






extern void HudSprite_Show(HudSprite *spr, s32 show);
extern void HudSprite_SetTex(HudSprite *spr, s32 tex, s32 sub);
extern void HudSprite_Move(HudSprite *spr, s32 dx, s32 dy);


HudGauge * __ptr32 __uptr gHudGauge = 0;


void HudGauge_GsBeginMask(void) {
    u32 pkt[24] = {
        0x10000000 | 5, 0, 0x10000000, 0x50000000 | 5,
        0x8000 | 4, 0x10000000, 0xE, 0,
        0x34000, 0, 0x47, 0,
        (!(gGfx.frame & 1) ? ((u64)(0x70) | ((u64)(8) << 16) | ((u64)(0) << 24) | ((u64)(0) << 32)) : ((u64)(0x00) | ((u64)(8) << 16) | ((u64)(0) << 24) | ((u64)(0) << 32))), 0xFFFFFF, 0x4D, 0,
        1, 0, 0x4B, 0,
        0x3000F, 0, 0x48, 0,
    };

    Dma_AddData(pkt, sizeof(pkt));
}


void HudGauge_GsEndMask(void) {
    u32 pkt[24] = {
        0x10000000 | 5, 0, 0x10000000, 0x50000000 | 5,
        0x8000 | 4, 0x10000000, 0xE, 0,
        0x30000, 0, 0x47, 0,
        (!(gGfx.frame & 1) ? ((u64)(0x70) | ((u64)(8) << 16) | ((u64)(0) << 24) | ((u64)(0) << 32)) : ((u64)(0x00) | ((u64)(8) << 16) | ((u64)(0) << 24) | ((u64)(0) << 32))), 0, 0x4D, 0,
        0, 0, 0x4B, 0,
        0x30000, 0, 0x48, 0,
    };

    Dma_AddData(pkt, sizeof(pkt));
}



void HudGauge_GsBeginMask2(void) {
    u32 pkt[32] = {
        0x10000000 | 7, 0, 0x10000000, 0x50000000 | 7,
        0x8000 | 6, 0x10000000, 0xE, 0,
        0x48, 0, 0x43, 0,
        0x3C000, 0, 0x48, 0,
        0x307FB, 0, 0x47, 0,
        (!(gGfx.frame & 1) ? ((u64)(0x70) | ((u64)(8) << 16) | ((u64)(0) << 24) | ((u64)(0) << 32)) : ((u64)(0x00) | ((u64)(8) << 16) | ((u64)(0) << 24) | ((u64)(0) << 32))), 0xFFFFFF, 0x4C, 0,
        1, 0, 0x4A, 0,
        1, 0, 0x4B, 0,
    };

    Dma_AddData(pkt, sizeof(pkt));
}


void HudGauge_GsEndMask2(void) {
    u32 pkt[32] = {
        0x10000000 | 7, 0, 0x10000000, 0x50000000 | 7,
        0x8000 | 6, 0x10000000, 0xE, 0,
        (!(gGfx.frame & 1) ? ((u64)(0x70) | ((u64)(8) << 16) | ((u64)(0) << 24) | ((u64)(0) << 32)) : ((u64)(0x00) | ((u64)(8) << 16) | ((u64)(0) << 24) | ((u64)(0) << 32))), 0, 0x4D, 0,
        0x44, 0, 0x43, 0,
        (!(gGfx.frame & 1) ? ((u64)(0x70) | ((u64)(8) << 16) | ((u64)(0) << 24) | ((u64)(0) << 32)) : ((u64)(0x00) | ((u64)(8) << 16) | ((u64)(0) << 24) | ((u64)(0) << 32))), 0, 0x4C, 0,
        0, 0, 0x4A, 0,
        0, 0, 0x4B, 0,
        0x30000, 0, 0x48, 0,
    };

    Dma_AddData(pkt, sizeof(pkt));
}



void HudGauge_UpdateHp(void) {
    HudSprite * __ptr32 __uptr bar;
    HudSprite * __ptr32 __uptr tip;
    s32 side = gHudGauge->side;
    s32 rem;
    s32 bars;
    s32 rem2;
    s32 bars2;
    s32 w;

    rem = gHudGauge->hpShown[side] % 10000;
    bars = gHudGauge->hpShown[side] / 10000;
    if (rem == 0 && bars != 0) {
        rem = 10000;
        bars--;
    }
    if (gHudGauge->hpShown[side] != gHudGauge->cur.hp[side]) {
        tip = &gHudGauge->sprites[6];
        bar = &gHudGauge->sprites[5];
        bar->pos = tip->pos;
        w = rem * 160 / 10000;
        if (w < 3 && rem != 0 && gHudGauge->cur.hp[side] != 0 && bars == 0) {
            HudSprite_Move(bar, 3, 0);
        } else {
            HudSprite_Move(bar, w, 0);
        }
        HudSprite_Show(tip, 1);
        HudSprite_Show(bar, 1);
    } else {
        tip = &gHudGauge->sprites[5];
        bar = &gHudGauge->sprites[6];
        HudSprite_Show(tip, 0);
        HudSprite_Show(bar, 0);
    }

    rem2 = gHudGauge->cur.hp[side] % 10000;
    bars2 = gHudGauge->cur.hp[side] / 10000;
    if (rem2 == 0 && bars2 != 0) {
        rem2 = 10000;
        bars2--;
    }
    tip = &gHudGauge->sprites[8];
    bar = &gHudGauge->sprites[7];
    bar->pos = tip->pos;
    w = rem2 * 160 / 10000;
    if (bars2 < bars) {
        w = 0;
    }
    if (w < 3 && rem2 != 0 && bars == 0) {
        HudSprite_Move(bar, 3, 0);
    } else {
        HudSprite_Move(bar, w, 0);
    }
    HudSprite_Show(tip, 1);
    HudSprite_Show(bar, 1);
    if (bars >= 7) {
        HudSprite_SetTex(tip, 8, 5);
    } else if (bars >= 2) {
        HudSprite_SetTex(tip, 8, 1);
    } else if (bars > 0) {
        HudSprite_SetTex(tip, 8, 4);
    } else {
        HudSprite_SetTex(tip, 8, 3);
    }
    HudSprite_Show(&gHudGauge->sprites[4], 1);
    if (bars == bars2) {
        HudSprite_Show(&gHudGauge->sprites[1], 0);
        HudSprite_Show(&gHudGauge->sprites[2], 0);
        HudSprite_Show(&gHudGauge->sprites[3], 1);
    } else {
        HudSprite_Show(&gHudGauge->sprites[1], 1);
        HudSprite_Show(&gHudGauge->sprites[2], 1);
        HudSprite_Show(&gHudGauge->sprites[3], 1);
        bar = &gHudGauge->sprites[2];
        bar->pos = gHudGauge->sprites[3].pos;
        if (bars == bars2 + 1) {
            HudSprite_Move(bar, rem2 * 160 / 10000, 0);
        }
    }
    bar = &gHudGauge->sprites[3];
    if (bars - 1 >= 7) {
        HudSprite_SetTex(bar, 8, 5);
    } else if (bars - 1 >= 2) {
        HudSprite_SetTex(bar, 8, 1);
    } else if (bars - 1 > 0) {
        HudSprite_SetTex(bar, 8, 4);
    } else if (bars - 1 >= 0) {
        HudSprite_SetTex(bar, 8, 3);
    } else {
        HudSprite_Show(bar, 0);
        HudSprite_Show(&gHudGauge->sprites[4], 0);
    }
}
