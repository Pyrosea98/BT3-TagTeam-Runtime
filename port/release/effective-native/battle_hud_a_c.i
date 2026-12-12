# 1 "/src/src/battle/hud_a_c.c"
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
# 1 "/src/src/battle/hud_a_c.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/battle/hud_a_c.c" 2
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
# 3 "/src/src/battle/hud_a_c.c" 2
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
# 4 "/src/src/battle/hud_a_c.c" 2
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
# 5 "/src/src/battle/hud_a_c.c" 2
# 17 "/src/src/battle/hud_a_c.c"
extern void *memset(void *dst, s32 c, u32 n);
extern s32 BtlGame_IsReplay(void);


HudCaption * __ptr32 __uptr gHudCaption = 0;

extern void HudSprite_Show(HudSprite *spr, s32 show);
extern void HudSprite_SetColor(HudSprite *spr, s32 r, s32 g, s32 b, s32 a);
extern void HudSprite_Move(HudSprite *spr, s32 dx, s32 dy);
extern void HudSprite_InitTex(HudSprite *spr, HudRes *res, s32 tex, s32 sub);
extern void HudSprite_Draw(HudSprite *spr, HudRes *res, s32 additive);





void HudCaption_Draw(void) {
    if (!BtlGame_IsReplay()) {
        HudSprite_Draw(&gHudCaption->sprites[2], gHudCaption->res, 0);
    }
    HudSprite_Draw(&gHudCaption->sprites[1], gHudCaption->res, 0);
}



void HudCaption_Update(void) {
    HudSprite * __ptr32 __uptr spr = &gHudCaption->sprites[2];

    if (Ramp_Step(&gHudCaption->pulse)) {
        Ramp_Start(&gHudCaption->pulse, 0x800000p-23f, 0x0p0f, 0x800000p-23f);
    }
    ({ __auto_type __r2l1 = ((u8)((Mathf_Sin(gHudCaption->pulse.value * 0xc90fdap-22f * 0x800000p-22f) + 0x800000p-23f) * 0x800000p-24f * 0x800000p-17f + 0x800000p-17f)); __auto_type __r2l2 = (spr); HudSprite_SetColor(__r2l2, 0xFF, 0xFF, 0xFF, __r2l1); });
}


void HudCaption_Init(HudNode * __ptr32 __uptr *out, HudRes *res) {
    HudSprite * __ptr32 __uptr spr;
    HudNode * __ptr32 __uptr node;

    gHudCaption = Heap_Alloc(sizeof(HudCaption), 0x20, 0, 2);
    memset(gHudCaption, 0, sizeof(HudCaption));
    gHudCaption->sprites = Heap_Alloc(3 * sizeof(HudSprite), 0x20, 0, 2);
    memset(gHudCaption->sprites, 0, 3 * sizeof(HudSprite));
    gHudCaption->nodes = Heap_Alloc(2 * sizeof(HudNode), 0x20, 0, 2);
    memset(gHudCaption->nodes, 0, 2 * sizeof(HudNode));
    gHudCaption->res = res;

    spr = &gHudCaption->sprites[1];
    HudSprite_InitTex(spr, res, 0, 0);
    HudSprite_Move(spr, 240, 19);
    HudSprite_Show(spr, 1);

    spr = &gHudCaption->sprites[2];
    HudSprite_InitTex(spr, res, 1, 0);
    HudSprite_Move(spr, 0, 386);
    HudSprite_Show(spr, 1);

    node = &gHudCaption->nodes[1];
    node->spriteCount = 2;
    node->x = 0;
    node->y = 0;
    node->sprites = Heap_Alloc(2 * sizeof(HudSprite * __ptr32 __uptr ), 0x20, 0, 2);
    memset(node->sprites, 0, node->spriteCount * sizeof(HudSprite * __ptr32 __uptr ));
    node->sprites[0] = &gHudCaption->sprites[1];
    node->sprites[1] = &gHudCaption->sprites[2];
    node->update = HudCaption_Update;
    node->draw = (void (* __ptr32 __uptr )(HudNode *))HudCaption_Draw;

    node = &gHudCaption->nodes[0];
    node->childCount = 1;
    node->x = 0;
    node->y = 0;
    node->children = Heap_Alloc(1 * sizeof(HudNode * __ptr32 __uptr ), 0x20, 0, 2);
    memset(node->children, 0, node->childCount * sizeof(HudNode * __ptr32 __uptr ));
    node->children[0] = &gHudCaption->nodes[1];
    node->update = 0;
    node->draw = 0;

    *out = gHudCaption->nodes;
}


void HudCaption_Term(void) {
    s32 i;

    if (gHudCaption->sprites != 0) {
        Heap_Free(gHudCaption->sprites);
    }
    for (i = 0; i < 2; i++) {
        if (gHudCaption->nodes[i].sprites != 0) {
            Heap_Free(gHudCaption->nodes[i].sprites);
        }
        if (gHudCaption->nodes[i].children != 0) {
            Heap_Free(gHudCaption->nodes[i].children);
        }
    }
    if (gHudCaption->nodes != 0) {
        Heap_Free(gHudCaption->nodes);
    }
    if (gHudCaption != 0) {
        Heap_Free(gHudCaption);
    }
}


void HudCaption_Reset(void) {
    memset(&gHudCaption->pulse, 0, sizeof(Ramp));
}
