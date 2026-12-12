# 1 "/src/src/battle/eft_m.c"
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
# 1 "/src/src/battle/eft_m.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/battle/eft_m.c" 2
# 1 "include/battle/eft_m.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/eft_m.h" 2
# 1 "include/sys/math3d.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/math3d.h" 2



typedef struct Vec4 {
               float x;
               float y;
               float z;
               float w;
} Vec4;


typedef struct Quat {
               float x;
               float y;
               float z;
               float w;
} Quat;



typedef struct Mtx44 {
               float m[4][4];
} Mtx44;

void Vec3_Hermite(Vec4 *out, Vec4 *p0, Vec4 *p1, Vec4 *t0, Vec4 *t1, float t);
void Quat_SetIdentity(Quat *q);
void Quat_FromAxisAngle(Quat *out, float x, float y, float z, float angle);
void Quat_FromVectors(Quat *out, Vec4 *from, Vec4 *to, float t);
float Quat_LengthSq(Quat *q);
float Quat_Length(Quat *q);
void Quat_SlerpIdentity(Quat *out, Quat *q, float t);
float Quat_GetAngle(Quat *q);
void Quat_Conjugate(Quat *out, Quat *q);
void Quat_Inverse(Quat *out, Quat *q);
void Quat_Mul(Quat *out, Quat *a, Quat *b);
void Quat_Slerp(Quat *out, Quat *a, Quat *b, float t);
void Quat_ConjugateBy(Quat *out, Quat *q, Quat *r);
void Quat_LimitAngle(Quat *out, Quat *q, float maxAngle);
void Quat_Normalize(Quat *out, Quat *q);
u64 Quat_Pack(Quat *q);
void Quat_Unpack(Quat *out, u64 packed);
void Quat_ToMtx(Mtx44 *out, Quat *q);
void Quat_FromEuler(Quat *out, Vec4 *angles);
void Mtx_ToEuler(Vec4 *out, Mtx44 *m);
void Quat_ToEuler(Vec4 *out, Quat *q);
void Quat_FromMtx(Quat *out, Mtx44 *m);
# 6 "include/battle/eft_m.h" 2
# 17 "include/battle/eft_m.h"
typedef struct EftVec {
              f32 x;
              f32 y;
              f32 z;
              f32 w;
} __attribute__((aligned(16))) EftVec;




typedef struct EftSpdTrail {
               Vec4 pos;
               Vec4 tail;
               Vec4 dir;
               s32 objId;
               f32 width;
               f32 alpha;
               f32 life;
               s32 flags;
               u8 tex;
               u8 blend;
               u8 unk46[2];
               struct EftSpdTrail * __ptr32 __uptr prev;
               struct EftSpdTrail * __ptr32 __uptr next;
} EftSpdTrail;


typedef struct EftSpdStreak {
               Vec4 pos;
               Vec4 tail;
               Vec4 dir;
               s32 objId;
               f32 speed;
               f32 width;
               f32 alpha;
               f32 fade;
               s32 flags;
               u8 tex;
               u8 blend;
               u8 unk4A[2];
               struct EftSpdStreak * __ptr32 __uptr prev;
               struct EftSpdStreak * __ptr32 __uptr next;
               u8 unk54[0xC];
} EftSpdStreak;

typedef struct EftSpdTex {
              u64 tex;
              u64 unk8;
} EftSpdTex;


typedef struct EftSpdLineWork {
                 EftSpdTrail trails[30];
                 EftSpdStreak streaks[40];
                 s32 trailCount;
                 s32 streakCount;
                 EftSpdTex tex[4];
                 u8 unk18A8[8];
                 s32 texReady;
                 EftSpdTrail * __ptr32 __uptr trailHead;
                 EftSpdTrail * __ptr32 __uptr trailTail;
                 EftSpdStreak * __ptr32 __uptr streakHead;
                 EftSpdStreak * __ptr32 __uptr streakTail;
                 u8 unk18C4[0xC];
} EftSpdLineWork;

extern EftSpdLineWork * __ptr32 __uptr gEftSpdLine;

s32 EftSpdLine_SpawnStreakRing(s32 objId, Vec4 *dir, s32 node, s32 count, f32 unused, f32 lifeMin, f32 lifeRange);
void EftSpdLine_Init(void);
void EftSpdLine_Term(void);
void EftSpdLine_Update(void);
void EftSpdLine_Stub(void);
void EftSpdLine_Draw(void);
EftSpdTrail *EftSpdLine_AllocTrail(void);
void EftSpdLine_AddTrail(s32 objId, EftVec pos, EftVec dir);
void EftSpdLine_UpdateTrails(void);
s32 EftSpdLine_StepTrail(EftSpdTrail *p);
void EftSpdLine_DrawTrails(void);
EftSpdStreak *EftSpdLine_AllocStreak(void);
void EftSpdLine_AddStreak(s32 objId, EftVec pos, EftVec tail, EftVec dir, f32 speed, f32 life, f32 width);
void EftSpdLine_UpdateStreaks(void);
s32 EftSpdLine_StepStreak(EftSpdStreak *p);
void EftSpdLine_DrawStreaks(void);
void EftSpdLine_BuildTrailQuad(Vec4 *out, EftSpdTrail *p);
void EftSpdLine_BuildStreakQuad(Vec4 *out, EftSpdStreak *p);
void EftSpdLine_DrawQuad(Vec4 *quad, Mtx44 *mtx, EftSpdTex *tex, f32 r, f32 g, f32 b, f32 a, u8 blend, s32 inView);
void EftSpdLine_UpdateTexture(s32 a, s32 b);







typedef struct EftAura {
                s32 flags;
                u32 altMask;
                s32 fadeA;
                s32 fadeB;
                s32 type;
                s32 unk14;
                s32 colorCount;
                s32 unk1C;
                s32 texCount;
                s32 partsStarted;
                s32 fade;
                s32 burst;
                s32 unk30;
                s32 flameCount;
                f32 alpha;
                f32 burstSpeed;
                f32 burstTime;
                f32 lifeScale;
                f32 level;
                f32 burstLevel;
                f32 unk50;
                f32 unk54;
                f32 unk58;
                f32 unk5C;
                f32 scale;
                u8 unk64[0xC];
                Vec4 pos;
                Vec4 prevPos;
                Vec4 part[10];
                Vec4 partPrev[10];
                Vec4 partEnd[10];
                u8 unk270[0xA0];
                Vec4 unk310;
                Vec4 axis;
                Vec4 sparkPos[12];
                Vec4 colorStart;
                Vec4 colorEnd;
                Vec4 colorAlt[4];
                Vec4 sparkColor[4];
                Vec4 sparkColorAlt[4];
} EftAura;


typedef struct EftAuraFlame {
               s32 flags;


               u8 unk4;
               u8 kind;
               u8 tex;
               u8 objId;
               u8 unk8;
               u8 part;
               u8 flip;
               u8 alt;
               f32 endTime;
               f32 time;
               f32 life;
               f32 scale;
               f32 size;
               f32 stretch;
               f32 sizeRate;
               f32 stretchRate;
               f32 end;
               f32 speed;
               f32 follow;
               f32 power;
               f32 unk3C;
               Vec4 offset;
               Vec4 pos;
               Vec4 color;
               Vec4 colorRate;
               Vec4 dir;
               Vec4 dirStart;
               Vec4 dirTurn;
               Vec4 move;
               struct EftAuraFlame * __ptr32 __uptr next;
               u8 unkC4[0xC];
} EftAuraFlame;


typedef struct EftAuraSpark {
               s32 flags;
               u8 objId;
               u8 emitter;
               u8 kind;
               u8 unk7;
               f32 age;
               f32 life;
               f32 rot;
               f32 rotSpeed;
               f32 size;
               f32 speed;
               f32 follow;
               u8 unk24[0xC];
               Vec4 pos;
               Vec4 offset;
               Vec4 move;
               Vec4 dir;
               Vec4 color;
               Vec4 colorRate;
               Vec4 uv;
               struct EftAuraSpark * __ptr32 __uptr next;
               u8 unkA4[0xC];
} EftAuraSpark;


typedef struct EftAuraPool {
                s32 unk0;
                s32 flameMax;
                s32 sparkMax;
                EftAuraFlame * __ptr32 __uptr flames;
                EftAuraFlame * __ptr32 __uptr flameFree;
                EftAuraFlame * __ptr32 __uptr flameUsed;
                EftAuraSpark * __ptr32 __uptr sparks;
                EftAuraSpark * __ptr32 __uptr sparkFree;
                EftAuraSpark * __ptr32 __uptr sparkUsed;
                s32 flameNext;
                s32 sparkNext;
                u8 unk2C[0x25C];
                s32 sparkTex;
} EftAuraPool;

typedef struct EftAuraCfgFlame {
              u8 unk0;
              s32 node;
              s32 unk8;
} EftAuraCfgFlame;

typedef struct EftAuraCfgSpark {
              s32 kind;
              s32 node;
} EftAuraCfgSpark;


typedef struct EftAuraCfg {
                u8 unk0[0x194];
                f32 fadeInTime;
                f32 fadeOutTime;
                f32 burstHold;
                f32 unk1A0;
                f32 burstSpeed;
                f32 unk1A8;
                f32 unk1AC;
                f32 unk1B0;
                f32 unk1B4;
                f32 sparkFadeIn;
                f32 sparkFadeOut;
                f32 sparkLife;
                f32 sparkLifeRange;
                f32 sparkLifeLong;
                f32 sparkLifeLongRange;
                f32 sparkStep;
                f32 sparkRotSpeed;
                f32 sparkAccel;
                f32 sparkDamp;
                f32 sparkSize[4][2];
                f32 sparkMul[2][2];
                u8 unk210[0x200];
                EftAuraCfgFlame flame[12];
                s32 unk4A0;
                EftAuraCfgSpark spark[12];
} EftAuraCfg;

typedef struct EftAuraPrmKind {
               f32 side[2];
               f32 away[2];
               f32 out[2];
               f32 turn;
               f32 accel;
} EftAuraPrmKind;


typedef struct EftAuraPrm {
                f32 endRatio;
                f32 growRatio;
                f32 startDist;
                f32 sparkRise;
                f32 flameStep;
                f32 lean;
                f32 unk18;
                f32 life[3];
                f32 unk28;
                f32 fadeIn;
                f32 fadeOut;
                f32 speed[6];
                f32 speedRand[3][2];
                f32 stretch[4];
                f32 size[4];
                f32 stretchMul[3];
                f32 sizeMul[3];
                f32 stretchKind[4];
                f32 sizeKind[3];
                f32 unkB8;
                f32 stretchRand[3][3];
                f32 end[3][3];
                EftAuraPrmKind kind[3];
                f32 alpha[2];
                f32 alphaMul[4];
                f32 sparkVel;
                f32 sparkVelAlt;
                f32 sideScale;
                f32 drag;
                f32 speedRef;
                f32 outRise;
} EftAuraPrm;

extern EftAuraPool * __ptr32 __uptr gEftAuraPool;
extern EftAuraCfg * __ptr32 __uptr gEftAuraCfg;
extern EftAuraPrm * __ptr32 __uptr gEftAuraPrm;

void EftAura_GetSparkDir(Vec4 *out, s32 objId);
void EftAura_GetSparkDirAlt(Vec4 *out, s32 objId);
void EftAura_GetFlameSideDir(EftAura *aura, Vec4 *out, s32 objId, f32 power, f32 away, f32 side);
void EftAura_GetFlameDragDir(EftAura *aura, Vec4 *pos, Vec4 *out, s32 objId, s32 part);
void EftAura_GetFlameOutDir(EftAura *aura, Vec4 *out, s32 objId, s32 part, f32 power, f32 amount);
void EftAura_TurnFlame(EftAuraFlame *f, Vec4 *pos, f32 t);
void EftAura_AccelFlame(EftAuraFlame *f, f32 t);
void EftAura_GetPartOffset(EftAura *aura, Vec4 *out, s32 objId, s32 part, f32 radial, f32 vertical);
EftAuraSpark *EftAura_AllocSpark(void);
void EftAura_FreeSparks(s32 objId);
s32 EftAura_SpawnSpark(EftAura *aura, s32 objId, s32 emitter, s32 kind, Vec4 *offset, f32 follow);
void EftAura_SpawnSparks(EftAura *aura, s32 objId, s32 emitter, s32 once);
void EftAura_StepSparks(EftAura *aura, s32 objId);
void EftAura_UpdateSparks(EftAura *aura, s32 objId, s32 *state);
void EftAura_DrawSparks(EftAura *aura, s32 objId, f32 alpha);
EftAuraFlame *EftAura_AllocFlame(void);
s32 EftAura_GetFlameFlags(EftAura *aura, s32 objId, s32 second, s32 alt);
f32 EftAura_GetFlameLife(s32 flags, f32 burst);
f32 EftAura_GetFlameSpeed(s32 flags, s32 objId, f32 level, f32 burst);
f32 EftAura_GetFlameAlpha(EftAura *aura, s32 flags, f32 alpha);
f32 EftAura_GetFlameStretch(EftAuraFlame *f, s32 objId, s32 phase);
f32 EftAura_GetFlameSize(EftAuraFlame *f, s32 objId, s32 phase);
f32 EftAura_GetFlameEnd(EftAuraFlame *f, s32 objId);
s32 EftAura_SpawnFlame(EftAura *aura, s32 objId, s32 part, Vec4 *pos, Vec4 *offset, f32 follow, s32 alt, s32 second);
s32 EftAura_SpawnFlames(EftAura *aura, s32 objId, s32 part, s32 once);
void EftAura_Start(EftAura *aura, s32 *arg, s32 reset);
void EftAura_FreeFlames(s32 objId);
void EftAura_StepFlames(EftAura *aura, s32 objId);
void EftAura_UpdateState(EftAura *aura, s32 objId);
void EftAura_BuildFlameMtx(Mtx44 *out, Vec4 *dir, Vec4 *pos);
# 3 "/src/src/battle/eft_m.c" 2








typedef struct EftMBattleWork {
                 u8 unk0[0x19F0];
                 u64 flags;
} EftMBattleWork;


typedef struct EftMView {
                Mtx44 world2view;
                Mtx44 world2view2;
                u8 unk80[0xC0];
                Mtx44 world2screen;
} EftMView;

extern EftMView * __ptr32 __uptr gBtlCamView;



extern s32 Port_Rand(void);
extern void *memset(void *dst, s32 c, u32 n);
extern f32 Port_sqrtf(f32 x);
extern f32 Mathf_Sin(f32 angle);
extern f32 Mathf_Cos(f32 angle);
extern void Vec4_Set(Vec4 *dst, f32 x, f32 y, f32 z, f32 w);
extern void Vec3_Set(Vec4 *dst, f32 x, f32 y, f32 z);
extern void Vec4_Copy(Vec4 *dst, Vec4 *src);
extern void Vec3_Copy(Vec4 *dst, Vec4 *src);
extern void Vec4_Add(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec3_Add(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec4_Sub(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec3_Sub(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec4_Scale(Vec4 *dst, Vec4 *src, f32 s);
extern void Vec3_Scale(Vec4 *dst, Vec4 *src, f32 s);
extern f32 Vec3_Dot(Vec4 *a, Vec4 *b);
extern void Vec3_Cross(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec3_Normalize(Vec4 *dst, Vec4 *src);
extern void Vec4_Clamp(Vec4 *dst, Vec4 *src, f32 lo, f32 hi);
extern void Mtx_StoreIdentity(Mtx44 *m);
extern void Mtx_Copy(Mtx44 *dst, Mtx44 *src);
extern void Mtx_InverseRT(Mtx44 *dst, Mtx44 *src);
extern void Vu0Cur_Push(void);
extern void Vu0Cur_LoadMtx(Mtx44 *m);
extern void Vu0Cur_Pop(void);
extern void ClipVtx_Set(void *vtx, Vec4 *pos, Vec4 *uv, Vec4 *col);
extern void EftGfx_DrawPolyAvgZFront(void *prim, s32 blend, s32 a2, s32 a3, s32 inView, s32 t1, u64 tex, s32 t3);
extern void EftTexSet_Load4(EftSpdTex *tex, s32 *entry);
extern void EftTexSet_Keep4(EftSpdTex *tex, s32 a, s32 b);
extern EftMBattleWork *Battle_GetWork(void);
extern s32 BtlPool_GetCurrent(void);
extern void *BtlPool_Alloc(s32 slot, s32 size);
extern void BtlPool_Free(s32 slot, void *ptr);
extern s32 *BtlScene_GetCommonEntry(s32 idx);
extern s32 BtlScene_IsCharInView(s32 objId);
extern f32 BtlCharApi_GetHeight(s32 objId);
extern f32 BtlCharApi_GetPartUnk5C(s32 objId, s32 node);
extern void BtlCharApi_GetNodePos(s32 objId, s32 node, Vec4 *out);
extern void BtlCharApi_GetFrameMove(s32 objId, Vec4 *out);
extern void BtlCharApi_GetVelocity(s32 objId, Vec4 *out);
extern void BtlCharApi_GetDir(s32 objId, Vec4 *out);
extern f32 BtlCharApi_GetSpeed(s32 objId);
extern f32 BtlCharApi_GetFallSpeed(s32 objId);
extern s32 BtlCharApi_GetActionFxKind(s32 objId);


s32 EftSpdLine_SpawnStreakRing(s32 objId, Vec4 *dir, s32 node, s32 count, f32 unused, f32 lifeMin, f32 lifeRange) {
    EftVec pos;
    EftVec tail;
    EftVec back;
    EftVec tmp;
    EftVec up = { 0x0p0f, (-0x800000p-23f), 0x0p0f, 0x800000p-23f };
    EftVec side2;
    EftVec side;
    f32 size;
    f32 minSize;
    f32 ang;
    f32 radius;
    f32 dist;
    f32 speed;
    s32 i;

    if (gEftSpdLine == 0) {
        return 0;
    }
    minSize = 0xccccccp-24f;
    size = BtlCharApi_GetPartUnk5C(objId, node) * 0xccccccp-25f;
    if (size < minSize) {
        size = BtlCharApi_GetHeight(objId) * 0xccccccp-28f * minSize;
    }
    Vec4_Scale(((Vec4 * __ptr32 __uptr )(&back)), dir, (-0x800000p-23f));
    Vec3_Normalize(((Vec4 * __ptr32 __uptr )(&back)), ((Vec4 * __ptr32 __uptr )(&back)));
    Vec3_Cross(((Vec4 * __ptr32 __uptr )(&side)), ((Vec4 * __ptr32 __uptr )(&back)), ((Vec4 * __ptr32 __uptr )(&up)));
    Vec3_Normalize(((Vec4 * __ptr32 __uptr )(&side)), ((Vec4 * __ptr32 __uptr )(&side)));
    Vec3_Cross(((Vec4 * __ptr32 __uptr )(&side2)), ((Vec4 * __ptr32 __uptr )(&back)), ((Vec4 * __ptr32 __uptr )(&side)));
    Vec3_Normalize(((Vec4 * __ptr32 __uptr )(&side2)), ((Vec4 * __ptr32 __uptr )(&side2)));
    for (i = 0; i < count; i++) {
        BtlCharApi_GetNodePos(objId, node, ((Vec4 * __ptr32 __uptr )(&pos)));
        ang = ((f32)Port_Rand() / 0xffffffp7f) * 0xc90fdap-21f;
        radius = (((f32)Port_Rand() / 0xffffffp7f) * 0xe66666p-23f + 0xccccccp-27f) * size;
        dist = (((f32)Port_Rand() / 0xffffffp7f) * 0x800000p-22f + 0xc00000p-23f) * size;
        ({ __auto_type __r2l1 = (Mathf_Cos(ang) * radius); __auto_type __r2l2 = (((Vec4 * __ptr32 __uptr )(&side))); __auto_type __r2l3 = (((Vec4 * __ptr32 __uptr )(&tmp))); Vec4_Scale(__r2l3, __r2l2, __r2l1); });
        Vec4_Add(((Vec4 * __ptr32 __uptr )(&pos)), ((Vec4 * __ptr32 __uptr )(&pos)), ((Vec4 * __ptr32 __uptr )(&tmp)));
        ({ __auto_type __r2l4 = (Mathf_Sin(ang) * radius); __auto_type __r2l5 = (((Vec4 * __ptr32 __uptr )(&side2))); __auto_type __r2l6 = (((Vec4 * __ptr32 __uptr )(&tmp))); Vec4_Scale(__r2l6, __r2l5, __r2l4); });
        Vec4_Add(((Vec4 * __ptr32 __uptr )(&pos)), ((Vec4 * __ptr32 __uptr )(&pos)), ((Vec4 * __ptr32 __uptr )(&tmp)));
        Vec4_Scale(((Vec4 * __ptr32 __uptr )(&tmp)), ((Vec4 * __ptr32 __uptr )(&back)), dist);
        Vec4_Sub(((Vec4 * __ptr32 __uptr )(&pos)), ((Vec4 * __ptr32 __uptr )(&pos)), ((Vec4 * __ptr32 __uptr )(&tmp)));
        ({ __auto_type __r2l7 = ((((f32)Port_Rand() / 0xffffffp7f) * 0xc00000p-22f + 0x800000p-22f) * size); __auto_type __r2l8 = (((Vec4 * __ptr32 __uptr )(&back))); __auto_type __r2l9 = (((Vec4 * __ptr32 __uptr )(&tmp))); Vec4_Scale(__r2l9, __r2l8, __r2l7); });
        Vec4_Add(((Vec4 * __ptr32 __uptr )(&tail)), ((Vec4 * __ptr32 __uptr )(&pos)), ((Vec4 * __ptr32 __uptr )(&tmp)));
        speed = (((f32)Port_Rand() / 0xffffffp7f) * 0x800000p-22f + 0x800000p-24f) * (BtlCharApi_GetHeight(objId) * 0xccccccp-28f);
        ({ __auto_type __r2l10 = (0x999999p-27f); __auto_type __r2l11 = (((f32)Port_Rand() / 0xffffffp7f) * lifeRange + lifeMin); __auto_type __r2l12 = (speed); __auto_type __r2l13 = (back); __auto_type __r2l14 = (tail); __auto_type __r2l15 = (pos); __auto_type __r2l16 = (objId); EftSpdLine_AddStreak(__r2l16, __r2l15, __r2l14, __r2l13, __r2l12, __r2l11, __r2l10); });
    }
    return 1;
}


void EftSpdLine_Init(void) {
    if (gEftSpdLine == 0) {
        gEftSpdLine = ({ __auto_type __r2l17 = (sizeof(EftSpdLineWork)); __auto_type __r2l18 = (BtlPool_GetCurrent()); BtlPool_Alloc(__r2l18, __r2l17); });
        memset(gEftSpdLine, 0, sizeof(EftSpdLineWork));
    }
    ({ __auto_type __r2l19 = (BtlScene_GetCommonEntry(0x237)); __auto_type __r2l20 = (gEftSpdLine->tex); EftTexSet_Load4(__r2l20, __r2l19); });
}


void EftSpdLine_Term(void) {
    if (gEftSpdLine != 0) {
        ({ __auto_type __r2l21 = (gEftSpdLine); __auto_type __r2l22 = (BtlPool_GetCurrent()); BtlPool_Free(__r2l22, __r2l21); });
        gEftSpdLine = 0;
    }
}


void EftSpdLine_Update(void) {
    EftSpdLine_UpdateTrails();
    EftSpdLine_UpdateStreaks();
    EftSpdLine_UpdateTexture(1, 0);
}


void EftSpdLine_Stub(void) {
}


void EftSpdLine_Draw(void) {
    Vu0Cur_Push();
    Vu0Cur_LoadMtx(&gBtlCamView->world2screen);
    EftSpdLine_DrawTrails();
    EftSpdLine_DrawStreaks();
    Vu0Cur_Pop();
}


EftSpdTrail *EftSpdLine_AllocTrail(void) {
    EftSpdTrail * __ptr32 __uptr p = gEftSpdLine->trails;
    s32 i;

    for (i = 0; i < 30; i++, p++) {
        if (p->flags == 0) {
            memset(p, 0, sizeof(EftSpdTrail));
            return p;
        }
    }
    return 0;
}


void EftSpdLine_AddTrail(s32 objId, EftVec pos, EftVec dir) {
    EftSpdTrail * __ptr32 __uptr p = EftSpdLine_AllocTrail();
    s32 r;

    if (p != 0) {
        if (gEftSpdLine->trailHead == 0) {
            gEftSpdLine->trailHead = p;
            p->prev = 0;
            p->next = 0;
        } else {
            EftSpdTrail * __ptr32 __uptr last = gEftSpdLine->trailTail;

            p->next = 0;
            p->prev = last;
        }
        if (gEftSpdLine->trailTail != 0) {
            gEftSpdLine->trailTail->next = p;
        }
        gEftSpdLine->trailTail = p;
        p->objId = objId;
        Vec4_Copy(&p->pos, ((Vec4 * __ptr32 __uptr )(&pos)));
        Vec4_Copy(&p->tail, ((Vec4 * __ptr32 __uptr )(&pos)));
        Vec4_Copy(&p->dir, ((Vec4 * __ptr32 __uptr )(&dir)));
        r = Port_Rand();
        p->width = ((f32)r / 0xffffffp7f * 0xccccccp-27f + 0xccccccp-28f) * (BtlCharApi_GetHeight(objId) * 0xccccccp-28f);
        p->alpha = 0x800000p-17f;
        p->life = 0x800000p-22f;
        p->flags = 1;
        p->tex = 0;
        p->blend = 0;
        gEftSpdLine->trailCount++;
    }
}


void EftSpdLine_UpdateTrails(void) {
    EftSpdTrail * __ptr32 __uptr p;
    EftSpdTrail * __ptr32 __uptr cur;
    s32 done;

    if (!(Battle_GetWork()->flags & 0x100)) {
        p = gEftSpdLine->trailHead;
        while (p != 0) {
            cur = p;
            done = EftSpdLine_StepTrail(p);
            p = p->next;
            if (done) {
                cur->flags = 0;
                if (cur->prev == 0) {
                    gEftSpdLine->trailHead = cur->next;
                } else {
                    cur->prev->next = cur->next;
                }
                if (cur->next == 0) {
                    gEftSpdLine->trailTail = cur->prev;
                } else {
                    cur->next->prev = cur->prev;
                }
                cur->prev = 0;
                cur->next = 0;
                gEftSpdLine->trailCount--;
            }
        }
    }
}


s32 EftSpdLine_StepTrail(EftSpdTrail *p) {
    Vec4 tmp;
    Vec4 move;
    f32 unit;
    s32 r;

    if (p->flags & 1) {
        unit = 0xccccccp-28f;
        BtlCharApi_GetFrameMove(p->objId, &move);
        ({ __auto_type __r2l23 = (BtlCharApi_GetHeight(p->objId) * unit * 0xccccccp-26f); __auto_type __r2l24 = (&move); __auto_type __r2l25 = (&tmp); Vec4_Scale(__r2l25, __r2l24, __r2l23); });
        Vec4_Add(&p->pos, &p->pos, &tmp);
        r = Port_Rand();
        ({ __auto_type __r2l26 = (-(((f32)r / 0xffffffp7f * 0xccccccp-24f + 0xccccccp-24f) * (BtlCharApi_GetHeight(p->objId) * unit))); __auto_type __r2l27 = (&move); __auto_type __r2l28 = (&tmp); Vec4_Scale(__r2l28, __r2l27, __r2l26); });
        Vec4_Add(&p->tail, &p->pos, &tmp);
        p->life -= 0x800000p-23f;
    }
    if (p->life <= 0x0p0f) {
        p->life = 0x0p0f;
        return 1;
    }
    return 0;
}


void EftSpdLine_DrawTrails(void) {
    Mtx44 mtx;
    Vec4 quad[4];
    EftSpdTrail * __ptr32 __uptr p;
    s32 inView;

    Mtx_Copy(&mtx, &gBtlCamView->world2screen);
    for (p = gEftSpdLine->trailHead; p != 0; p = p->next) {
        if (p->flags & 1) {
            inView = BtlScene_IsCharInView(p->objId);
            EftSpdLine_BuildTrailQuad(quad, p);
            EftSpdLine_DrawQuad(quad, &mtx, &gEftSpdLine->tex[p->tex], 0xff0000p-16f, 0xff0000p-16f, 0xff0000p-16f, p->alpha, p->blend,
                                inView);
        }
    }
}


EftSpdStreak *EftSpdLine_AllocStreak(void) {
    EftSpdStreak * __ptr32 __uptr p = gEftSpdLine->streaks;
    s32 i;

    for (i = 0; i < 40; i++, p++) {
        if (p->flags == 0) {
            memset(p, 0, sizeof(EftSpdStreak));
            return p;
        }
    }
    return 0;
}


void EftSpdLine_AddStreak(s32 objId, EftVec pos, EftVec tail, EftVec dir, f32 speed, f32 life, f32 width) {
    EftSpdStreak * __ptr32 __uptr p = EftSpdLine_AllocStreak();

    if (p != 0) {
        if (gEftSpdLine->streakHead == 0) {
            gEftSpdLine->streakHead = p;
            p->prev = 0;
            p->next = 0;
        } else {
            EftSpdStreak * __ptr32 __uptr last = gEftSpdLine->streakTail;

            p->next = 0;
            p->prev = last;
        }
        if (gEftSpdLine->streakTail != 0) {
            gEftSpdLine->streakTail->next = p;
        }
        gEftSpdLine->streakTail = p;
        p->objId = objId;
        Vec4_Copy(&p->pos, ((Vec4 * __ptr32 __uptr )(&pos)));
        Vec4_Copy(&p->tail, ((Vec4 * __ptr32 __uptr )(&tail)));
        Vec4_Copy(&p->dir, ((Vec4 * __ptr32 __uptr )(&dir)));
        p->speed = speed;
        p->width = width;
        p->alpha = 0xa00000p-16f;
        p->flags = 1;
        p->tex = 0;
        p->fade = 0xa00000p-16f / (life * 0xf00000p-19f);
        p->blend = 0;
        gEftSpdLine->streakCount++;
    }
}


void EftSpdLine_UpdateStreaks(void) {
    EftSpdStreak * __ptr32 __uptr p;
    EftSpdStreak * __ptr32 __uptr cur;
    s32 done;

    if (!(Battle_GetWork()->flags & 0x100)) {
        p = gEftSpdLine->streakHead;
        while (p != 0) {
            cur = p;
            done = EftSpdLine_StepStreak(p);
            p = p->next;
            if (done) {
                cur->flags = 0;
                if (cur->prev == 0) {
                    gEftSpdLine->streakHead = cur->next;
                } else {
                    cur->prev->next = cur->next;
                }
                if (cur->next == 0) {
                    gEftSpdLine->streakTail = cur->prev;
                } else {
                    cur->next->prev = cur->prev;
                }
                cur->prev = 0;
                cur->next = 0;
                gEftSpdLine->streakCount--;
            }
        }
    }
}


s32 EftSpdLine_StepStreak(EftSpdStreak *p) {
    Vec4 move;

    if (p->flags & 1) {
        Vec4_Scale(&move, &p->dir, p->speed);
        Vec4_Add(&p->pos, &p->pos, &move);
        Vec4_Add(&p->tail, &p->tail, &move);
        p->alpha -= p->fade;
    }
    if (p->alpha <= 0x0p0f) {
        p->alpha = 0x0p0f;
        return 1;
    }
    return 0;
}


void EftSpdLine_DrawStreaks(void) {
    Mtx44 mtx;
    Vec4 quad[4];
    EftSpdStreak * __ptr32 __uptr p;
    s32 inView;

    if (gEftSpdLine->texReady == 0) {
        return;
    }
    Mtx_Copy(&mtx, &gBtlCamView->world2screen);
    for (p = gEftSpdLine->streakHead; p != 0; p = p->next) {
        if (p->flags & 1) {
            inView = BtlScene_IsCharInView(p->objId);
            EftSpdLine_BuildStreakQuad(quad, p);
            EftSpdLine_DrawQuad(quad, &mtx, &gEftSpdLine->tex[p->tex], 0x0p0f, 0x0p0f, 0x0p0f, p->alpha, p->blend, inView);
        }
    }
}


void EftSpdLine_BuildTrailQuad(Vec4 *out, EftSpdTrail *p) {
    Vec4 eye;
    Vec4 toEye;
    Vec4 side;
    Mtx44 inv;
    Vec4 * __ptr32 __uptr first = &p->tail;
    Vec4 * __ptr32 __uptr out1 = &out[1];
    Vec4 * __ptr32 __uptr dir = &p->dir;
    Vec4 * __ptr32 __uptr out3 = &out[3];

    Mtx_InverseRT(&inv, &gBtlCamView->world2view2);
    Vec4_Copy(&eye, (Vec4 * __ptr32 __uptr )inv.m[3]);
    Vec4_Sub(&toEye, &eye, first);
    Vec3_Normalize(&toEye, &toEye);
    Vec3_Cross(&side, dir, &toEye);
    Vec3_Normalize(&side, &side);
    Vec4_Scale(&side, &side, p->width);
    Vec4_Add(out, first, &side);
    Vec4_Sub(out1, first, &side);
    out1->w = 0x800000p-23f;
    out->w = 0x800000p-23f;
    Vec4_Sub(&toEye, &eye, &p->pos);
    Vec3_Normalize(&toEye, &toEye);
    Vec3_Cross(&side, dir, &toEye);
    Vec3_Normalize(&side, &side);
    Vec4_Scale(&side, &side, p->width);
    Vec4_Add(&out[2], &p->pos, &side);
    Vec4_Sub(out3, &p->pos, &side);
    out3->w = 0x800000p-23f;
    out[2].w = 0x800000p-23f;
}


void EftSpdLine_BuildStreakQuad(Vec4 *out, EftSpdStreak *p) {
    Vec4 eye;
    Vec4 toEye;
    Vec4 side;
    Mtx44 inv;
    Vec4 * __ptr32 __uptr second = &p->tail;
    Vec4 * __ptr32 __uptr out1 = &out[1];
    Vec4 * __ptr32 __uptr out3 = &out[3];
    Vec4 * __ptr32 __uptr dir = &p->dir;

    Mtx_InverseRT(&inv, &gBtlCamView->world2view2);
    Vec4_Copy(&eye, (Vec4 * __ptr32 __uptr )inv.m[3]);
    Vec4_Sub(&toEye, &eye, &p->pos);
    Vec3_Normalize(&toEye, &toEye);
    Vec3_Cross(&side, dir, &toEye);
    Vec3_Normalize(&side, &side);
    Vec4_Scale(&side, &side, p->width * 0x800000p-24f);
    Vec4_Add(out, &p->pos, &side);
    Vec4_Sub(out1, &p->pos, &side);
    out1->w = 0x800000p-23f;
    out->w = 0x800000p-23f;
    Vec4_Sub(&toEye, &eye, second);
    Vec3_Normalize(&toEye, &toEye);
    Vec3_Cross(&side, dir, &toEye);
    Vec3_Normalize(&side, &side);
    Vec4_Scale(&side, &side, p->width * 0x800000p-24f);
    Vec4_Add(&out[2], second, &side);
    Vec4_Sub(out3, second, &side);
    out3->w = 0x800000p-23f;
    out[2].w = 0x800000p-23f;
}


void EftSpdLine_DrawQuad(Vec4 *quad, Mtx44 *mtx, EftSpdTex *tex, f32 r, f32 g, f32 b, f32 a, u8 blend, s32 inView) {
    u8 prim[9][0x30];
    Vec4 pos[4];
    Vec4 uv[4];
    Vec4 col[4];
    s32 i;

    Vec4_Copy(&pos[0], &quad[0]);
    Vec4_Copy(&pos[1], &quad[1]);
    Vec4_Copy(&pos[2], &quad[2]);
    Vec4_Copy(&pos[3], &quad[3]);
    Vec4_Set(&uv[0], 0x0p0f, 0x0p0f, 0x800000p-23f, 0x0p0f);
    Vec4_Set(&uv[1], 0x800000p-23f, 0x0p0f, 0x800000p-23f, 0x0p0f);
    Vec4_Set(&uv[2], 0x0p0f, 0x800000p-23f, 0x800000p-23f, 0x0p0f);
    Vec4_Set(&uv[3], 0x800000p-23f, 0x800000p-23f, 0x800000p-23f, 0x0p0f);
    Vec4_Set(&col[0], r, g, b, a);
    Vec4_Set(&col[1], r, g, b, a);
    Vec4_Set(&col[2], r, g, b, a);
    Vec4_Set(&col[3], r, g, b, a);
    memset(prim, 0, sizeof(prim));
    for (i = 0; i < 2; i++) {
        ClipVtx_Set(prim[0], &pos[i], &uv[i], &col[i]);
        ClipVtx_Set(prim[1], &pos[i + 1], &uv[i + 1], &col[i + 1]);
        ClipVtx_Set(prim[2], &pos[i + 2], &uv[i + 2], &col[i + 2]);
        EftGfx_DrawPolyAvgZFront(prim, blend, 0, 0, inView, 0, tex->tex, 0);
    }
}


void EftSpdLine_UpdateTexture(s32 a, s32 b) {
    if (gEftSpdLine->trailCount + gEftSpdLine->streakCount != 0) {
        EftTexSet_Keep4(gEftSpdLine->tex, a, b);
        gEftSpdLine->texReady = 1;
    } else {
        gEftSpdLine->texReady = 0;
    }
}



extern void EftSpr_DrawRot(u8 r, u8 g, u8 b, u8 a, f32 x, f32 y, f32 z, f32 u0, f32 v0, f32 u1, f32 v1, f32 rot,
                          s32 t0, s32 t1, s32 w, s32 h, s32 s0, u32 size, s32 s2, s32 s3, void *tex);


void EftAura_GetSparkDir(Vec4 *out, s32 objId) {
    Vec4 vel;

    BtlCharApi_GetVelocity(objId, &vel);
    Vec4_Scale(&vel, &vel, gEftAuraPrm->sparkVel);
    ({ __auto_type __r2l29 = (0x800000p-23f); __auto_type __r2l30 = (-vel.z); __auto_type __r2l31 = (gEftAuraPrm->sparkRise * ((f32)Port_Rand() / 0xffffffp7f)); __auto_type __r2l32 = (-vel.x); __auto_type __r2l33 = (out); Vec4_Set(__r2l33, __r2l32, __r2l31, __r2l30, __r2l29); });
    Vec3_Normalize(out, out);
}


void EftAura_GetSparkDirAlt(Vec4 *out, s32 objId) {
    Vec4 vel;
    s32 kind;

    BtlCharApi_GetVelocity(objId, &vel);
    Vec4_Scale(&vel, &vel, gEftAuraPrm->sparkVelAlt);
    kind = BtlCharApi_GetActionFxKind(objId);
    if (kind == 3) {
        ({ __auto_type __r2l34 = (0x0p0f); __auto_type __r2l35 = (0x800000p-23f - BtlCharApi_GetFallSpeed(objId)); __auto_type __r2l36 = (0x0p0f); __auto_type __r2l37 = (out); Vec3_Set(__r2l37, __r2l36, __r2l35, __r2l34); });
    } else if (kind == 4) {
        ({ __auto_type __r2l38 = (0x0p0f); __auto_type __r2l39 = ((-0x800000p-23f) - BtlCharApi_GetFallSpeed(objId)); __auto_type __r2l40 = (0x0p0f); __auto_type __r2l41 = (out); Vec3_Set(__r2l41, __r2l40, __r2l39, __r2l38); });
    } else {
        ({ __auto_type __r2l42 = (-vel.z); __auto_type __r2l43 = (gEftAuraPrm->sparkRise * ((f32)Port_Rand() / 0xffffffp7f)); __auto_type __r2l44 = (-vel.x); __auto_type __r2l45 = (out); Vec3_Set(__r2l45, __r2l44, __r2l43, __r2l42); });
    }
    out->w = 0x800000p-23f;
    Vec3_Normalize(out, out);
}


void EftAura_GetFlameSideDir(EftAura *aura, Vec4 *out, s32 objId, f32 power, f32 away, f32 side) {
    Vec4 dir;
    Vec4 centre;
    f32 one = 0x800000p-23f;

    side += gEftAuraCfg->unk1A0 * power * gEftAuraPrm->sideScale;
    BtlCharApi_GetDir(objId, &dir);
    dir.y = 0x0p0f;
    dir.w = one;
    Vec3_Normalize(&dir, &dir);
    if (Port_Rand() & 1) {
        side = -side;
    }
    Vec4_Scale(&dir, &dir, side);
    Vec4_Set(&centre, aura->unk310.x, 0x0p0f, aura->unk310.z, one);
    Vec3_Sub(out, &centre, &aura->pos);
    out->w = one;
    Vec3_Normalize(out, out);
    Vec3_Scale(out, out, away);
    out->x += dir.x;
    out->z += dir.z;
}


void EftAura_GetFlameDragDir(EftAura *aura, Vec4 *pos, Vec4 *out, s32 objId, s32 part) {
    Vec4 d;
    Vec4 now;
    Vec4 before;
    f32 one;

    Vec3_Sub(&now, pos, &aura->pos);
    Vec3_Sub(&before, &aura->partPrev[part], &aura->prevPos);
    Vec3_Sub(&d, &now, &before);
    one = 0x800000p-23f;
    d.w = one;
    Vec3_Normalize(&d, &d);
    ({ __auto_type __r2l46 = (Port_sqrtf(Vec3_Dot(&d, &d)) * gEftAuraPrm->drag); __auto_type __r2l47 = (&d); __auto_type __r2l48 = (&d); Vec4_Scale(__r2l48, __r2l47, __r2l46); });
    Vec3_Scale(out, &d, (-0x800000p-23f));
    out->w = one;
}


void EftAura_GetFlameOutDir(EftAura *aura, Vec4 *out, s32 objId, s32 part, f32 power, f32 amount) {
    Vec4 from;
    Vec4 span;
    Vec4 d;
    f32 one;
    f32 ratio;
    f32 t;

    ratio = BtlCharApi_GetSpeed(objId) * gEftAuraPrm->speedRef;
    one = 0x800000p-23f;
    t = ((f32)Port_Rand() / 0xffffffp7f);
    amount += gEftAuraCfg->unk1A0 * power;
    if (one < ratio) {
        ratio = one;
    }
    amount *= one - ratio;
    span.x = aura->pos.x - aura->axis.x;
    span.z = aura->pos.z - aura->axis.z;
    from.w = 0x0p0f;
    from.y = aura->pos.y;
    from.x = aura->axis.x + span.x * t;
    from.z = aura->axis.z + span.z * t;
    Vec3_Copy(&d, &aura->part[part]);
    d.w = 0x0p0f;
    Vec4_Sub(&d, &d, &from);
    Vec3_Normalize(&d, &d);
    Vec4_Set(out, d.x * amount, d.y * amount * gEftAuraPrm->outRise, d.z * amount, one);
}


void EftAura_TurnFlame(EftAuraFlame *f, Vec4 *pos, f32 t) {
    Vec4 d;
    Vec4 tmp;
    f32 t3 = t * t * t;
    f32 one = 0x800000p-23f;
    Vec4 * __ptr32 __uptr dir = &f->dir;
    f32 turn = gEftAuraPrm->kind[f->kind].turn;

    Vec3_Scale(&tmp, &f->dirStart, (one - t3) * 0xccccccp-27f * turn);
    Vec3_Add(dir, dir, &tmp);
    Vec3_Scale(&tmp, &f->dirTurn, (one - t) * 0xa3d70ap-27f * turn);
    Vec3_Add(dir, dir, &tmp);
    Vec3_Sub(&d, pos, &f->pos);
    d.w = one;
    Vec3_Normalize(&d, &d);
    Vec3_Scale(&tmp, &d, t3 * 0x999999p-26f * turn);
    Vec3_Add(dir, dir, &tmp);
    f->dir.w = one;
    Vec3_Normalize(dir, dir);
}


void EftAura_AccelFlame(EftAuraFlame *f, f32 t) {
    f->speed = (f->speed + gEftAuraPrm->speed[1] * (0x800000p-23f - t) * gEftAuraPrm->kind[f->kind].accel) * (t * 0xccccccp-26f + 0xccccccp-24f);
}


void EftAura_GetPartOffset(EftAura *aura, Vec4 *out, s32 objId, s32 part, f32 radial, f32 vertical) {
    Vec4 from;
    Vec4 d;

    from.x = aura->axis.x;
    from.y = aura->pos.y;
    from.z = aura->axis.z;
    from.w = 0x0p0f;
    Vec3_Copy(&d, &aura->part[part]);
    Vec3_Sub(&d, &d, &from);
    d.w = 0x800000p-23f;
    Vec3_Normalize(&d, &d);
    out->w = 0x0p0f;
    out->x = d.x * radial;
    out->y = d.y * vertical;
    out->z = d.z * radial;
}


EftAuraSpark *EftAura_AllocSpark(void) {
    EftAuraSpark * __ptr32 __uptr p;

    if (gEftAuraPool->sparkFree != 0) {
        p = gEftAuraPool->sparkFree;
        gEftAuraPool->sparkFree = p->next;
    } else if (gEftAuraPool->sparkNext <= gEftAuraPool->sparkMax - 1) {
        p = &gEftAuraPool->sparks[gEftAuraPool->sparkNext++];
    } else {
        return 0;
    }
    p->next = gEftAuraPool->sparkUsed;
    gEftAuraPool->sparkUsed = p;
    p->flags = 0;
    return p;
}


void EftAura_FreeSparks(s32 objId) {
    EftAuraSpark * __ptr32 __uptr * __ptr32 __uptr link = &gEftAuraPool->sparkUsed;
    EftAuraSpark * __ptr32 __uptr p;

    while (*link != 0) {
        p = *link;
        if (p->objId != objId) {
            link = &p->next;
        } else {
            *link = p->next;
            p->next = gEftAuraPool->sparkFree;
            gEftAuraPool->sparkFree = p;
        }
    }
}


s32 EftAura_SpawnSpark(EftAura *aura, s32 objId, s32 emitter, s32 kind, Vec4 *offset, f32 follow) {
    Vec4 dir;
    EftAuraSpark * __ptr32 __uptr s = EftAura_AllocSpark();
    s32 color = Port_Rand() % aura->colorCount;
    f32 alpha;

    if (s == 0) {
        return 0;
    }
    s->objId = objId;
    s->flags = 0;
    if (aura->flags & 0x80) {
        s->flags = 8;
    }
    if ((u32)(aura->type - 9) < 2) {
        s->flags |= 0x10;
    }
    if (aura->burst == 1) {
        s->flags |= 2;
    }
    s->emitter = emitter;
    s->kind = kind;
    s->age = 0x0p0f;
    if (s->flags & 0x10) {
        s->life = gEftAuraCfg->sparkLifeLong + gEftAuraCfg->sparkLifeLongRange * ((f32)Port_Rand() / 0xffffffp7f);
    } else {
        s->life = gEftAuraCfg->sparkLife + gEftAuraCfg->sparkLifeRange * ((f32)Port_Rand() / 0xffffffp7f);
    }
    s->follow = follow;
    Vec4_Copy(&s->offset, offset);
    Vec4_Set(&s->move, 0x0p0f, 0x0p0f, 0x0p0f, 0x0p0f);
    s->unk7 = 1;
    if (!(aura->flags & 0x20)) {
        Vec3_Copy(&s->color, &aura->sparkColor[color]);
        s->color.w = 0x0p0f;
        alpha = aura->sparkColor[color].w * aura->level;
        EftAura_GetSparkDir(&dir, objId);
        if (s->flags & 8) {
            s->size = gEftAuraCfg->sparkSize[1][0];
            s->speed = gEftAuraCfg->sparkSize[1][1];
        } else {
            s->size = gEftAuraCfg->sparkSize[0][0];
            s->speed = gEftAuraCfg->sparkSize[0][1];
        }
    } else {
        Vec3_Copy(&s->color, &aura->sparkColorAlt[color]);
        s->color.w = 0x0p0f;
        alpha = aura->sparkColorAlt[color].w;
        EftAura_GetSparkDirAlt(&dir, objId);
        if (s->flags & 8) {
            s->size = gEftAuraCfg->sparkSize[3][0];
            s->speed = gEftAuraCfg->sparkSize[3][1];
        } else {
            s->size = gEftAuraCfg->sparkSize[2][0];
            s->speed = gEftAuraCfg->sparkSize[2][1];
        }
    }
    Vec4_Copy(&s->dir, &dir);
    s->dir.w = 0x800000p-23f;
    Vec3_Set(&s->colorRate, 0x0p0f, 0x0p0f, 0x0p0f);
    s->colorRate.w = alpha / gEftAuraCfg->sparkFadeIn;
    Vec4_Set(&s->uv, 0x0p0f, 0x0p0f, 0x800000p-23f, 0x800000p-23f);
    s->rot = 0x0p0f;
    s->rotSpeed = gEftAuraCfg->sparkRotSpeed * 0xc90fdap-22f;
    if (Port_Rand() & 1) {
        s->rotSpeed = -s->rotSpeed;
    }
    if (s->flags & 4) {
        s->rotSpeed *= gEftAuraCfg->sparkMul[0][0];
        s->speed *= gEftAuraCfg->sparkMul[0][1];
    } else if (s->flags & 2) {
        s->rotSpeed *= gEftAuraCfg->sparkMul[1][0];
        s->speed *= gEftAuraCfg->sparkMul[1][1];
    }
    return 1;
}


void EftAura_SpawnSparks(EftAura *aura, s32 objId, s32 emitter, s32 once) {
    Vec4 pos;
    Vec4 nodePos;
    Vec4 delta;
    Vec4 d;
    Vec4 offset;
    s32 count = 1;
    f32 step;
    f32 len;
    s32 node;
    s32 kind;
    s32 i;

    step = gEftAuraCfg->sparkStep * aura->scale;
    Vec4_Set(&offset, 0x0p0f, 0x0p0f, 0x0p0f, 0x800000p-23f);
    kind = gEftAuraCfg->spark[emitter].kind;
    node = gEftAuraCfg->spark[emitter].node;
    Vec4_Copy(&pos, &aura->sparkPos[emitter]);
    Vec4_Set(&delta, 0x0p0f, 0x0p0f, 0x0p0f, 0x800000p-23f);
    if (node >= 0) {
        BtlCharApi_GetNodePos(objId, node, &nodePos);
        Vec4_Sub(&d, &nodePos, &pos);
        len = Port_sqrtf(Vec3_Dot(&d, &d));
        Vec4_Copy(&delta, &d);
        if (step < len) {
            count = len / step + 0x800000p-23f;
        }
    }
    for (i = 0; i < count; i++) {
        ({ __auto_type __r2l49 = (((f32)Port_Rand() / 0xffffffp7f)); __auto_type __r2l50 = (&offset); __auto_type __r2l51 = (kind); __auto_type __r2l52 = (emitter); __auto_type __r2l53 = (objId); __auto_type __r2l54 = (aura); EftAura_SpawnSpark(__r2l54, __r2l53, __r2l52, __r2l51, __r2l50, __r2l49); });
        if (once) {
            break;
        }
    }
}


void EftAura_StepSparks(EftAura *aura, s32 objId) {
    Vec4 tmp;
    Vec4 nodePos;
    Vec4 move;
    EftAuraSpark * __ptr32 __uptr * __ptr32 __uptr link;
    EftAuraSpark * __ptr32 __uptr s;
    Vec4 * __ptr32 __uptr pos;
    Vec4 * __ptr32 __uptr drift;
    f32 one = 0x800000p-23f;
    f32 t;
    f32 fadeOut;
    s32 node;

    Vec4_Set(&tmp, 0x0p0f, 0x0p0f, 0x0p0f, one);
    link = &gEftAuraPool->sparkUsed;
    while (*link != 0) {
        s = *link;
        if (s->objId == objId) {
        if (!(s->age < s->life)) {
            EftAura_SpawnSparks(aura, s->objId, s->emitter, 1);
            *link = s->next;
            s->next = gEftAuraPool->sparkFree;
            gEftAuraPool->sparkFree = s;
        } else {
            pos = &s->pos;
            Vec4_Copy(pos, &aura->sparkPos[s->emitter]);
            node = gEftAuraCfg->spark[s->emitter].node;
            if (node >= 0) {
                BtlCharApi_GetNodePos(s->objId, node, &nodePos);
                Vec4_Sub(&tmp, &nodePos, pos);
                Vec3_Scale(&move, &tmp, s->follow);
                Vec4_Add(pos, pos, &move);
            }
            s->pos.w = one;
            Vec3_Scale(&move, &s->dir, s->speed);
            drift = &s->move;
            Vec4_Add(drift, drift, &move);
            t = s->age / s->life;
            s->speed += gEftAuraCfg->sparkAccel * t;
            s->speed *= gEftAuraCfg->sparkDamp * t;
            Vec4_Add(pos, pos, drift);
            s->pos.w = one;
            s->rot += s->rotSpeed;
            if (s->rot >= 0xc90fdap-22f) {
                s->rot -= 0xc90fdap-21f;
            } else if (s->rot <= (-0xc90fdap-22f)) {
                s->rot += 0xc90fdap-21f;
            }
            fadeOut = gEftAuraCfg->sparkFadeOut;
            if (s->life - s->age <= fadeOut) {
                if (!(s->flags & 1)) {
                    s->flags |= 1;
                    s->colorRate.w = -s->color.w / fadeOut;
                }
            } else if (gEftAuraCfg->sparkFadeIn < s->age) {
                s->colorRate.w = 0x0p0f;
            }
            s->color.w += s->colorRate.w;
            if (s->color.w < 0x0p0f) {
                s->color.w = 0x0p0f;
            }
            s->age += one;
            link = &s->next;
        }
        } else {
            link = &s->next;
        }
    }
}


void EftAura_UpdateSparks(EftAura *aura, s32 objId, s32 *state) {
    s32 i;

    if (!(*state & 1)) {
        for (i = 0; i < 12; i++) {
            EftAura_SpawnSparks(aura, objId, i, 0);
        }
        *state |= 1;
    }
    EftAura_StepSparks(aura, objId);
}


void EftAura_DrawSparks(EftAura *aura, s32 objId, f32 alpha) {
    EftAuraSpark * __ptr32 __uptr * __ptr32 __uptr link = &gEftAuraPool->sparkUsed;
    s32 * __ptr32 __uptr tex = &gEftAuraPool->sparkTex;
    EftAuraSpark * __ptr32 __uptr s;
    f32 a;

    if (aura->flags & 0x20) {
        a = alpha;
    } else {
        a = aura->alpha * aura->unk50 * alpha;
    }
    while (*link != 0) {
        s = *link;
        if (s->objId == objId) {
            EftSpr_DrawRot((u32)(s->color.x * 0xff0000p-16f), (u32)(s->color.y * 0xff0000p-16f), (u32)(s->color.z * 0xff0000p-16f),
                          (u32)(s->color.w * 0xff0000p-16f * a), s->pos.x, s->pos.y, s->pos.z, s->uv.x, s->uv.y, s->uv.z,
                          s->uv.w, s->rot, 0, 0, 0x40, 0x40, 0, (u32)(s->size * 0x800000p-11f), 0, s->unk7, tex);
        }
        link = &s->next;
    }
}


EftAuraFlame *EftAura_AllocFlame(void) {
    EftAuraFlame * __ptr32 __uptr p;

    if (gEftAuraPool->flameFree != 0) {
        p = gEftAuraPool->flameFree;
        gEftAuraPool->flameFree = p->next;
    } else if (gEftAuraPool->flameNext <= gEftAuraPool->flameMax - 1) {
        p = &gEftAuraPool->flames[gEftAuraPool->flameNext++];
    } else {
        return 0;
    }
    p->next = gEftAuraPool->flameUsed;
    gEftAuraPool->flameUsed = p;
    p->flags = 0;
    return p;
}


s32 EftAura_GetFlameFlags(EftAura *aura, s32 objId, s32 second, s32 alt) {
    s32 flags = 0x800;

    if (second == 0) {
        if (alt == 0) {
            flags = 0;
        } else {
            flags = 0x400;
        }
    }
    if (aura->flags & 0x80) {
        flags |= 0x100;
    }
    if ((u32)(aura->type - 9) < 2) {
        flags |= 0x200;
    }
    if (aura->burst == 1) {
        flags |= 0x20;
    } else if (aura->burst == 2) {
        flags |= 0x40;
    }
    if (aura->flags & 0x20) {
        flags |= 0x1000;
    }
    return flags;
}


f32 EftAura_GetFlameLife(s32 flags, f32 burst) {
    f32 * __ptr32 __uptr p = gEftAuraPrm->life;
    f32 life;

    if (flags & 0x200) {
        life = p[2] + p[2] * ((f32)Port_Rand() / 0xffffffp7f);
    } else {
        life = p[0] + p[1] * ((f32)Port_Rand() / 0xffffffp7f);
    }
    if (flags & 0x20) {
        life *= 0x800000p-23f - burst * 0x999999p-26f;
    } else if (flags & 0x80) {
        life *= 0xd99999p-24f;
    }
    return life;
}


f32 EftAura_GetFlameSpeed(s32 flags, s32 objId, f32 level, f32 burst) {
    f32 * __ptr32 __uptr p = gEftAuraPrm->speed;
    f32 speed;

    speed = (BtlCharApi_GetSpeed(objId) * p[2] + p[0]) * level;
    if (flags & 0x100) {
        if (flags & 0x800) {
            speed += p[3];
        }
    }
    if (flags & 0x80) {
        speed += p[4];
    } else if (flags & 0x20) {
        speed += p[5] * burst;
    }
    if (!(flags & 0x800)) {
        if (flags & 0x400) {
            p = gEftAuraPrm->speedRand[1];
        } else {
            p = gEftAuraPrm->speedRand[0];
        }
    } else {
        p = gEftAuraPrm->speedRand[2];
    }
    return speed * (p[0] + p[1] * ((f32)Port_Rand() / 0xffffffp7f));
}


f32 EftAura_GetFlameAlpha(EftAura *aura, s32 flags, f32 alpha) {
    f32 * __ptr32 __uptr base = gEftAuraPrm->alpha;
    f32 * __ptr32 __uptr mul = gEftAuraPrm->alphaMul;

    if (!(flags & 0x800)) {
        alpha *= base[0];
    } else {
        alpha *= base[1];
    }
    if (flags & 0x80) {
        alpha *= mul[2];
    } else if (flags & 0x20) {
        alpha *= mul[3];
    } else if (!(flags & 0x800)) {
        alpha *= mul[0];
    } else {
        alpha *= mul[1];
    }
    return alpha;
}


f32 EftAura_GetFlameStretch(EftAuraFlame *f, s32 objId, s32 phase) {
    f32 * __ptr32 __uptr mul = gEftAuraPrm->stretchMul;
    f32 * __ptr32 __uptr kind = gEftAuraPrm->stretchKind;
    f32 * __ptr32 __uptr rnd = gEftAuraPrm->stretchRand[f->kind];
    f32 * __ptr32 __uptr st = &gEftAuraPrm->stretch[phase];
    f32 v = *st;
    f32 k;

    if (f->flags & 0x1000) {
        return 0x0p0f;
    }
    if (f->flags & 0x100) {
        if (!(f->flags & 0x800)) {
            v *= kind[2];
        } else {
            v *= kind[3];
        }
    } else if (!(f->flags & 0x800)) {
        v *= kind[0];
    } else {
        v *= kind[1];
    }
    if (f->flags & 0x80) {
        v *= mul[0];
    } else if (f->flags & 0x20) {
        v *= mul[1];
    } else if (f->flags & 0x40) {
        v *= mul[2];
    }
    k = rnd[0] + rnd[1] * ((f32)Port_Rand() / 0xffffffp7f);
    k += BtlCharApi_GetSpeed(objId) * rnd[2];
    if (0x800000p-23f < k) {
        k = 0x800000p-23f;
    }
    return v * k;
}


f32 EftAura_GetFlameSize(EftAuraFlame *f, s32 objId, s32 phase) {
    f32 v = gEftAuraPrm->size[phase];

    if (f->flags & 0x1000) {
        return 0x0p0f;
    }
    if (f->flags & 0x100) {
        if (!(f->flags & 0x800)) {
            v *= gEftAuraPrm->sizeKind[2];
        } else {
            v *= gEftAuraPrm->sizeKind[2];
        }
    } else {
        v *= gEftAuraPrm->sizeKind[0];
    }
    if (f->flags & 0x80) {
        v *= gEftAuraPrm->sizeMul[0];
    } else if (f->flags & 0x20) {
        v *= gEftAuraPrm->sizeMul[1];
    } else if (f->flags & 0x40) {
        v *= gEftAuraPrm->sizeMul[2];
    }
    return v;
}


f32 EftAura_GetFlameEnd(EftAuraFlame *f, s32 objId) {
    f32 * __ptr32 __uptr p = gEftAuraPrm->end[f->kind];
    f32 v;

    v = p[0] + p[1] * ((f32)Port_Rand() / 0xffffffp7f);
    v -= BtlCharApi_GetSpeed(objId) * p[2];
    if (!(f->flags & 0x800)) {
        if (v < 0xa66666p-24f) {
            v = 0xa66666p-24f;
        }
    } else {
        if (v < 0xe66666p-24f) {
            v = 0xe66666p-24f;
        }
    }
    return v;
}


s32 EftAura_SpawnFlame(EftAura *aura, s32 objId, s32 part, Vec4 *pos, Vec4 *offset, f32 follow, s32 alt, s32 second) {
    Vec4 dir;
    Vec4 side;
    Vec4 drag;
    Vec4 out;
    Vec4 d;
    EftAuraFlame * __ptr32 __uptr f = EftAura_AllocFlame();
    s32 color = Port_Rand() % aura->colorCount;
    f32 lifeScale;
    f32 level;
    f32 burst;
    f32 grow;
    f32 r1;
    f32 r2;
    f32 r3;
    EftAuraPrmKind * __ptr32 __uptr kind;

    Vec4_Set(&side, 0x0p0f, 0x0p0f, 0x0p0f, 0x800000p-23f);
    Vec4_Set(&drag, 0x0p0f, 0x0p0f, 0x0p0f, 0x800000p-23f);
    Vec4_Set(&out, 0x0p0f, 0x0p0f, 0x0p0f, 0x800000p-23f);
    if (f == 0) {
        return 0;
    }
    lifeScale = aura->lifeScale;
    level = aura->level;
    burst = aura->burstLevel;
    f->objId = objId;
    f->part = part;
    f->unk8 = gEftAuraCfg->flame[part].unk0;
    f->flags = EftAura_GetFlameFlags(aura, objId, second, alt);
    if (second == 0) {
        f->unk4 = 0;
        if (f->flags & 0x400) {
            f->kind = 1;
        } else {
            f->kind = 0;
        }
    } else {
        f->unk4 = 1;
        f->kind = 2;
    }
    f->life = f->time = EftAura_GetFlameLife(f->flags, burst);
    Vec4_Copy(&f->offset, offset);
    f->follow = follow;
    f->speed = EftAura_GetFlameSpeed(f->flags, objId, level, burst);
    f->power = lifeScale * burst;
    f->scale = aura->scale * level;
    f->size = EftAura_GetFlameSize(f, objId, 0);
    f->stretch = EftAura_GetFlameStretch(f, objId, 0);
    grow = f->life * gEftAuraPrm->growRatio;
    f->sizeRate = (EftAura_GetFlameSize(f, objId, 1) - f->size) / grow;
    f->stretchRate = (EftAura_GetFlameStretch(f, objId, 1) - f->stretch) / grow;
    f->end = EftAura_GetFlameEnd(f, objId);
    EftAura_GetSparkDir(&dir, objId);
    EftAura_GetFlameDragDir(aura, pos, &drag, objId, part);
    if (f->flags & 0x100) {
        f->tex = Port_Rand() % aura->texCount;
    }
    if (!(f->flags & 0x800)) {
        f->alt = 0;
        ({ __auto_type __r2l55 = (((f32)Port_Rand() / 0xffffffp7f) * 0xccccccp-26f + 0x800000p-23f); __auto_type __r2l56 = (&aura->colorStart); __auto_type __r2l57 = (&f->color); Vec3_Scale(__r2l57, __r2l56, __r2l55); });
        f->color.w = 0x0p0f;
        Vec4_Sub(&d, &aura->colorEnd, &f->color);
        Vec3_Scale(&f->colorRate, &d, 0x800000p-23f / f->life);
        f->colorRate.w = EftAura_GetFlameAlpha(aura, f->flags, aura->colorStart.w) * level / gEftAuraPrm->fadeIn;
    } else {
        f->alt = 1;
        Vec3_Scale(&f->color, &aura->colorAlt[color], 0x800000p-23f);
        f->color.w = 0x0p0f;
        Vec4_Sub(&d, &aura->colorAlt[color], &f->color);
        Vec3_Scale(&f->colorRate, &d, 0x800000p-23f / f->life);
        f->colorRate.w = EftAura_GetFlameAlpha(aura, f->flags, aura->colorAlt[color].w) * level / gEftAuraPrm->fadeIn;
    }
    kind = &gEftAuraPrm->kind[f->kind];
    r1 = kind->side[0] + kind->side[1] * ((f32)Port_Rand() / 0xffffffp7f);
    r2 = kind->away[0] + kind->away[1] * ((f32)Port_Rand() / 0xffffffp7f);
    r3 = kind->out[0] + kind->out[1] * ((f32)Port_Rand() / 0xffffffp7f);
    EftAura_GetFlameSideDir(aura, &side, objId, f->power, r1, r2);
    EftAura_GetFlameOutDir(aura, &out, objId, f->part, f->power, r3);
    Vec4_Add(&f->dirTurn, &dir, &drag);
    Vec3_Normalize(&f->dirTurn, &f->dirTurn);
    Vec4_Add(&dir, &dir, &side);
    Vec4_Add(&dir, &dir, &drag);
    Vec3_Normalize(&dir, &dir);
    Vec4_Add(&f->dir, &out, &dir);
    Vec3_Normalize(&f->dir, &f->dir);
    Vec4_Copy(&f->dirStart, &f->dir);
    Vec4_Sub(&f->dirTurn, &f->dir, &f->dirTurn);
    Vec3_Normalize(&f->dirTurn, &f->dirTurn);
    Vec3_Scale(&f->move, &f->dir, gEftAuraPrm->startDist);
    Vec4_Add(&f->pos, pos, offset);
    Vec4_Add(&f->pos, &f->pos, &f->move);
    f->pos.w = 0x800000p-23f;
    f->endTime = f->life * gEftAuraPrm->endRatio;
    f->flip = Port_Rand() % 2;
    return 1;
}



s32 EftAura_SpawnFlames(EftAura *aura, s32 objId, s32 part, s32 once) {
    Vec4 pos;
    Vec4 nodePos;
    Vec4 delta;
    Vec4 d;
    Vec4 offset;
    Vec4 along;
    Vec4 radial;
    s32 ret = 0;
    s32 count = 1;
    f32 one = 0x800000p-23f;
    f32 scale = aura->scale;
    f32 step = gEftAuraPrm->flameStep * scale;
    f32 len;
    f32 t;
    f32 r1;
    s32 node;
    s32 alt;
    s32 i;

    Vec4_Copy(&pos, &aura->part[part]);
    Vec4_Set(&delta, 0x0p0f, 0x0p0f, 0x0p0f, one);
    node = gEftAuraCfg->flame[part].node;
    if (node >= 0) {
        BtlCharApi_GetNodePos(objId, node, &nodePos);
        Vec4_Sub(&d, &nodePos, &pos);
        len = Port_sqrtf(Vec3_Dot(&d, &d));
        Vec4_Copy(&delta, &d);
        if (step < len) {
            count = len / step + one;
        }
    }
    for (i = 0; i < count; i++) {
        if (part < 2) {
            t = ((f32)Port_Rand() / 0xffffffp7f) * 0xccccccp-25f + 0x999999p-25f;
        } else {
            t = ((f32)Port_Rand() / 0xffffffp7f);
        }
        Vec3_Scale(&along, &delta, t);
        r1 = ((f32)Port_Rand() / 0xffffffp7f) * 0xccccccp-28f + 0x999999p-25f;
        ({ __auto_type __r2l58 = (((f32)Port_Rand() / 0xffffffp7f) * 0xccccccp-28f + 0x999999p-25f); __auto_type __r2l59 = (r1); __auto_type __r2l60 = (part); __auto_type __r2l61 = (objId); __auto_type __r2l62 = (&radial); __auto_type __r2l63 = (aura); EftAura_GetPartOffset(__r2l63, __r2l62, __r2l61, __r2l60, __r2l59, __r2l58); });
        Vec4_Scale(&radial, &radial, scale);
        Vec3_Copy(&offset, &radial);
        if (aura->altMask & (1U << part)) {
            aura->altMask &= ~(1U << part);
            alt = 1;
        } else {
            aura->altMask |= 1U << part;
            alt = 0;
        }
        if ((u32)(aura->burst - 1) < 2) {
            if (part < 6) {
                alt = 0;
            } else {
                alt = 1;
            }
        }
        ret = EftAura_SpawnFlame(aura, objId, part, &pos, &offset, t, alt, 0);
        if (ret != 0) {
            aura->flameCount++;
            if (aura->flameCount < 45) {
                if (part < 2 || !(Port_Rand() & 1)) {
                    if (EftAura_SpawnFlame(aura, objId, part, &pos, &offset, t, 0, 1)) {
                        aura->flameCount++;
                    }
                }
            }
        }
        if (once) {
            break;
        }
    }
    return ret;
}


void EftAura_Start(EftAura *aura, s32 *arg, s32 reset) {
    aura->flags |= 1;
    if (arg[1] != 0) {
        aura->flags |= 0x20;
    } else {
        aura->flags |= 0x10;
    }
    if (reset) {
        aura->unk5C = 0x0p0f;
        aura->burst = 0;
        aura->burstLevel = 0x0p0f;
        aura->fadeA = 0;
        aura->unk54 = 0x0p0f;
        aura->fadeB = 0;
        aura->lifeScale = 0x800000p-23f;
        aura->unk50 = 0x800000p-23f;
        aura->unk58 = 0x800000p-23f;
        aura->fade = 1;
    }
}


void EftAura_FreeFlames(s32 objId) {
    EftAuraFlame * __ptr32 __uptr * __ptr32 __uptr link = &gEftAuraPool->flameUsed;
    EftAuraFlame * __ptr32 __uptr p;

    while (*link != 0) {
        p = *link;
        if (p->objId != objId) {
            link = &p->next;
        } else {
            *link = p->next;
            p->next = gEftAuraPool->flameFree;
            gEftAuraPool->flameFree = p;
        }
    }
}



void EftAura_StepFlames(EftAura *aura, s32 objId) {
    Vec4 pos;
    Vec4 base;
    Vec4 end;
    Vec4 d;
    Vec4 tmp;
    EftAuraFlame * __ptr32 __uptr * __ptr32 __uptr link;
    EftAuraFlame * __ptr32 __uptr f;
    Vec4 * __ptr32 __uptr move;
    Vec4 * __ptr32 __uptr color;
    f32 t;

    link = &gEftAuraPool->flameUsed;
    while (*link != 0) {
        f = *link;
        if (f->objId == objId) {
            if (0x0p0f < f->time) {
                Vec4_Copy(&base, &aura->part[f->part]);
                Vec4_Copy(&pos, &base);
                if (gEftAuraCfg->flame[f->part].node >= 0) {
                    Vec4_Copy(&end, &aura->partEnd[f->part]);
                    Vec4_Sub(&d, &end, &base);
                    Vec3_Scale(&tmp, &d, f->follow);
                    Vec4_Add(&pos, &pos, &tmp);
                }
                Vec4_Add(&pos, &pos, &f->offset);
                t = f->time / f->life;
                EftAura_TurnFlame(f, &pos, t);
                EftAura_AccelFlame(f, t);
                Vec3_Scale(&tmp, &f->dir, f->speed + aura->burstSpeed);
                move = &f->move;
                Vec3_Add(move, move, &tmp);
                Vec4_Add(&f->pos, &pos, move);
                f->pos.w = 0x800000p-23f;
                f->size += f->sizeRate;
                f->stretch += f->stretchRate;
                if (f->size < 0x0p0f) {
                    f->size = 0x0p0f;
                }
                if (f->stretch < 0x0p0f) {
                    f->stretch = 0x0p0f;
                }
                if (!(f->flags & 8)) {
                    if (gEftAuraPrm->growRatio < 0x800000p-23f - f->time / f->life) {
                        f->sizeRate = (EftAura_GetFlameSize(f, f->objId, 2) - f->size) / f->time;
                        f->stretchRate = (EftAura_GetFlameStretch(f, f->objId, 2) - f->stretch) / f->time;
                        f->flags |= 8;
                    }
                }
                if (!(f->flags & 1)) {
                    if (gEftAuraPrm->fadeIn <= f->life - f->time) {
                        f->colorRate.w = 0x0p0f;
                        f->flags |= 1;
                    }
                }
                if (!(f->flags & 2)) {
                    if (f->time <= gEftAuraPrm->fadeOut) {
                        f->colorRate.w = -((f->color.w - aura->colorEnd.w) * (0x800000p-23f / (f->time + 0x800000p-23f)));
                        f->flags |= 2;
                    }
                }
                color = &f->color;
                Vec4_Add(color, color, &f->colorRate);
                Vec4_Clamp(color, color, 0x0p0f, 0x800000p-23f);
                f->time -= 0x800000p-23f;
                if (f->time <= f->endTime) {
                    if (!(f->flags & 0x10)) {
                        f->sizeRate = (EftAura_GetFlameSize(f, f->objId, 3) - f->size) / f->time;
                        f->stretchRate = (EftAura_GetFlameStretch(f, f->objId, 3) - f->stretch) / f->time;
                        f->flags |= 0x10;
                    }
                    if (!(f->flags & 4)) {
                        if (f->flags & 0x800) {
                            f->flags |= 4;
                        } else if (EftAura_SpawnFlames(aura, f->objId, f->part, 1)) {
                            f->flags |= 4;
                        }
                    }
                }
                link = &f->next;
            } else if (!(f->flags & 4)) {
                if (EftAura_SpawnFlames(aura, f->objId, f->part, 1)) {
                    f->flags |= 4;
                }
            } else {
                *link = f->next;
                f->next = gEftAuraPool->flameFree;
                gEftAuraPool->flameFree = f;
                aura->flameCount--;
            }
        } else {
            link = &f->next;
        }
    }
}


void EftAura_UpdateState(EftAura *aura, s32 objId) {
    while (aura->partsStarted < 10) {
        EftAura_SpawnFlames(aura, objId, aura->partsStarted, 0);
        aura->partsStarted++;
    }
    if (aura->burst != 0) {
        if (aura->burst == 1) {
            aura->burstLevel += 0x999999p-26f;
            aura->lifeScale = 0x999999p-23f;
            if (0x800000p-23f <= aura->burstLevel) {
                aura->burstLevel = 0x800000p-23f;
            }
        } else if (aura->burst == 2) {
            aura->burstLevel = 0x800000p-23f;
            aura->burstTime += 0x800000p-23f;
            if (gEftAuraCfg->burstHold <= aura->burstTime) {
                aura->burst = 3;
                aura->burstTime = 0x0p0f;
                aura->fadeA = 1;
                aura->fadeB = 1;
            }
        } else {
            aura->burstLevel -= 0xccccccp-27f;
            if (aura->burstLevel <= 0x0p0f) {
                aura->burstLevel = 0x0p0f;
                aura->lifeScale -= 0xccccccp-26f;
                if (aura->lifeScale <= 0x800000p-23f) {
                    aura->lifeScale = 0x800000p-23f;
                }
            }
            if (aura->lifeScale <= 0x800000p-23f && aura->burstLevel <= 0x0p0f) {
                aura->burst = 0;
            }
        }
    }
    aura->burstSpeed = gEftAuraCfg->burstSpeed * aura->burstLevel;
    if (aura->fadeA == 1) {
        if (0x0p0f < aura->unk50) {
            aura->unk50 -= 0x800000p-23f / gEftAuraCfg->unk1B4;
            if (aura->unk50 <= 0x0p0f) {
                aura->unk50 = 0x0p0f;
                aura->unk54 = 0x0p0f;
                aura->fadeA = 0;
            }
        }
    } else if (aura->unk50 < 0x800000p-23f) {
        aura->unk54 += 0x800000p-23f / gEftAuraCfg->unk1B0;
        aura->unk50 += aura->unk54;
        if (0x800000p-23f <= aura->unk50) {
            aura->unk50 = 0x800000p-23f;
            aura->unk54 = 0x0p0f;
        }
    }
    if (aura->fadeB == 1) {
        if (0x0p0f < aura->unk58) {
            aura->unk58 -= 0x800000p-23f / gEftAuraCfg->unk1AC;
            if (aura->unk58 <= 0x0p0f) {
                aura->unk58 = 0x0p0f;
                aura->unk5C = 0x0p0f;
                aura->fadeB = 0;
            }
        }
    } else if (aura->unk58 < 0x800000p-23f) {
        aura->unk5C += 0x800000p-23f / gEftAuraCfg->unk1A8;
        aura->unk58 += aura->unk5C;
        if (0x800000p-23f <= aura->unk58) {
            aura->unk58 = 0x800000p-23f;
            aura->unk5C = 0x0p0f;
        }
    }
    if (aura->fade != 0) {
        f32 step;

        if (aura->fade == 1) {
            step = 0x800000p-23f / gEftAuraCfg->fadeInTime;
            aura->alpha += step;
            if (0x800000p-23f <= aura->alpha) {
                aura->alpha = 0x800000p-23f;
                aura->fade = 0;
            }
        } else {
            step = 0x800000p-23f / gEftAuraCfg->fadeOutTime;
            aura->alpha -= step;
            if (aura->alpha <= 0x0p0f) {
                if (aura->fade == 3) {
                    aura->flags |= 2;
                }
                aura->alpha = 0x0p0f;
                aura->fade = 0;
            }
        }
    }
    EftAura_StepFlames(aura, objId);
}


void EftAura_BuildFlameMtx(Mtx44 *out, Vec4 *dir, Vec4 *pos) {
    Vec4 v;
    Vec4 x;
    Vec4 y;
    Vec4 z;
    Vec4 view;
    f32 one = 0x800000p-23f;
    f32 zero = 0x0p0f;
    f32 d;
    f32 lean;

    view.x = gBtlCamView->world2view2.m[0][2];
    view.y = gBtlCamView->world2view2.m[1][2];
    view.z = gBtlCamView->world2view2.m[2][2];
    view.w = one;
    d = Vec3_Dot(&view, dir);
    if (d < zero) {
        lean = -d * gEftAuraPrm->lean;
        Vec3_Scale(&v, &view, (-0x800000p-23f));
        v.w = one;
    } else {
        lean = d * gEftAuraPrm->lean;
        Vec3_Copy(&v, &view);
        v.w = one;
    }
    Vec4_Sub(&v, dir, &v);
    Vec3_Normalize(&v, &v);
    Vec3_Scale(&v, &v, lean);
    z.x = dir->x + v.x;
    z.y = dir->y + v.y;
    z.z = dir->z + v.z;
    z.w = 0x800000p-23f;
    Vec3_Normalize(&z, &z);
    Vec3_Cross(&x, &view, &z);
    Vec3_Normalize(&x, &x);
    Vec3_Cross(&y, &x, &z);
    Vec3_Normalize(&y, &y);
    Mtx_StoreIdentity(out);
    out->m[0][0] = x.x;
    out->m[1][0] = y.x;
    out->m[2][0] = z.x;
    out->m[0][1] = x.y;
    out->m[1][1] = y.y;
    out->m[2][1] = z.y;
    out->m[0][2] = x.z;
    out->m[1][2] = y.z;
    out->m[2][2] = z.z;
    out->m[3][0] = pos->x;
    out->m[3][1] = pos->y;
    out->m[3][2] = pos->z;
}
