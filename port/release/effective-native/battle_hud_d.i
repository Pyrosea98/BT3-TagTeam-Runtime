# 1 "/src/src/battle/hud_d.c"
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
# 1 "/src/src/battle/hud_d.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/battle/hud_d.c" 2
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
# 3 "/src/src/battle/hud_d.c" 2






extern void HudSprite_DrawAt(HudDSprite *spr, void *res, u8 additive, s32 a, s32 b);



void HudSprite_Draw(HudDSprite *spr, void *res, s32 additive) {
    HudSprite_DrawAt(spr, res, additive, 0x2A00, 0x2C80);
}


void HudNode_Show(HudDNode *node, s32 show) {
    node->flags = (node->flags & ~1) | (show == 0);
}


void HudNode_SetPos(HudDNode *node, s32 x, s32 y) {
    node->x = x;
    node->y = y;
}


void HudNode_SetOfs(HudDNode *node, s32 x, s32 y) {
    node->ofsX = x;
    node->ofsY = y;
}


void HudNode_SetRot(HudDNode *node, f32 rot) {
    node->rot = rot;
}


void HudNode_SetUnk8(HudDNode *node, f32 a, f32 b) {
    node->unk8 = a;
    node->unkC = b;
}
