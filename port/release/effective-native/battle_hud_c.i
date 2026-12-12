# 1 "/src/src/battle/hud_c.c"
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
# 1 "/src/src/battle/hud_c.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/battle/hud_c.c" 2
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
# 3 "/src/src/battle/hud_c.c" 2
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
# 4 "/src/src/battle/hud_c.c" 2







extern void *memset(void *dst, s32 c, u32 n);




typedef struct HudCShake {
               u16 count;
               u16 amp;
} HudCShake;


typedef struct HudCGauge {
                void * __ptr32 __uptr res;
                HudCSprite * __ptr32 __uptr sprites;
                HudCNode * __ptr32 __uptr nodes;
                HudCShake shake[2][3];
                s32 side;
                s32 hpShown[2];
                s32 hp[2];
                s32 auraAlpha[2];
                Ramp lowHpPulse[2];
                s32 blast[2];
                s32 ki[2];
                s32 kiShown[2];
                Ramp kiBarFlash[2];
                Ramp kiFullPulse[2];
                s32 maxPower[2];
                Ramp blastFlash[2];
                u32 statMask[2];
                u32 statPos[2];
                s32 kiReserve[2];
                u32 statPrev[2];
                s32 statTo[2][4];
                s32 statFrom[2][4];
                Ramp statRamp[2];
                s32 statState[2];
                Ramp hpBarFade[2];
                void * __ptr32 __uptr faceRes[2];
                void * __ptr32 __uptr obj[2];
                s32 switching[2];
                Ramp slide[2];
                Ramp slideAll;
                s32 hpDrain[2];
                s32 kiDrain[2];
                Ramp kiReservePulse[2];
} HudCGauge;

extern HudCGauge * __ptr32 __uptr gHudGauge;


void HudGauge_Term(void) {
    s32 i;

    if (gHudGauge->sprites != 0) {
        Heap_Free(gHudGauge->sprites);
    }
    for (i = 0; i < 12; i++) {
        if (gHudGauge->nodes[i].sprites != 0) {
            Heap_Free(gHudGauge->nodes[i].sprites);
        }
        if (gHudGauge->nodes[i].children != 0) {
            Heap_Free(gHudGauge->nodes[i].children);
        }
    }
    if (gHudGauge->nodes != 0) {
        Heap_Free(gHudGauge->nodes);
    }
    if (gHudGauge != 0) {
        Heap_Free(gHudGauge);
    }
}



void HudGauge_Reset(void) {
    s32 i;
    s32 j;

    for (i = 0; i < 2; i++) {
        gHudGauge->hpShown[i] = 0;
        gHudGauge->hp[i] = 0;
        gHudGauge->auraAlpha[i] = 0;
        gHudGauge->blast[i] = 0;
        gHudGauge->ki[i] = 0;
        gHudGauge->kiShown[i] = 0;
        gHudGauge->maxPower[i] = 0;
        gHudGauge->statMask[i] = 0;
        gHudGauge->statPrev[i] = 0;
        gHudGauge->statState[i] = -1;
        memset(gHudGauge->statTo[i], 0, sizeof(gHudGauge->statTo[i]));
        memset(gHudGauge->statFrom[i], 0, sizeof(gHudGauge->statFrom[i]));
        memset(&gHudGauge->statRamp[i], 0, sizeof(Ramp));
        gHudGauge->kiReserve[i] = 0;
        memset(&gHudGauge->kiBarFlash[i], 0, sizeof(Ramp));
        memset(&gHudGauge->kiFullPulse[i], 0, sizeof(Ramp));
        memset(&gHudGauge->blastFlash[i], 0, sizeof(Ramp));
        memset(&gHudGauge->lowHpPulse[i], 0, sizeof(Ramp));
        memset(&gHudGauge->slide[i], 0, sizeof(Ramp));
        memset(&gHudGauge->hpBarFade[i], 0, sizeof(Ramp));
        gHudGauge->faceRes[i] = 0;
        gHudGauge->obj[i] = 0;
        gHudGauge->switching[i] = 0;
        memset(&gHudGauge->slide[i], 0, sizeof(Ramp));
        for (j = 0; j < 3; j++) {
            memset(&gHudGauge->shake[i][j], 0, sizeof(HudCShake));
        }
    }
    memset(&gHudGauge->slideAll, 0, sizeof(Ramp));
}
