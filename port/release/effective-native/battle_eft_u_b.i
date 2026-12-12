# 1 "/src/src/battle/eft_u_b.c"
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
# 1 "/src/src/battle/eft_u_b.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/battle/eft_u_b.c" 2
# 1 "include/battle/eft_u.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/eft_u.h" 2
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
# 6 "include/battle/eft_u.h" 2
# 24 "include/battle/eft_u.h"
typedef union EftUVec {
    struct {
                  f32 x;
                  f32 y;
                  f32 z;
                  f32 w;
    };
    f32 v[4];
} __attribute__((aligned(16))) EftUVec;

typedef struct EftUMtx {
    f32 m[4][4];
} __attribute__((aligned(16))) EftUMtx;


typedef struct EftUIVec {
              s32 x;
              s32 y;
              s32 z;
              s32 w;
} EftUIVec;




typedef struct EftShotFxLine {
               Vec4 pos;
               Vec4 off;
               f32 toward;
               f32 len;
               f32 growth;
               f32 accel;
               f32 width;
               f32 alpha;
               f32 alphaStep;
               f32 alphaEnd;
               f32 life;
               u8 tex;
               u8 blend;
               u8 unk46[2];
               s32 flags;
               s32 delay;
               struct EftShotFxLine * __ptr32 __uptr prev;
               struct EftShotFxLine * __ptr32 __uptr next;
               u8 unk58[8];
} EftShotFxLine;
# 82 "include/battle/eft_u.h"
typedef struct EftShotFxReq {
              s32 objId;
              s32 frameA;
              s32 frameB;
              s32 flags;
} EftShotFxReq;
# 99 "include/battle/eft_u.h"
typedef struct EftShotFxTex {
              u64 tex0;
              u64 unk8;
} EftShotFxTex;


typedef struct EftShotFxWork {
               EftShotFxReq * __ptr32 __uptr req;
               EftShotFxLine * __ptr32 __uptr lines;
               s32 count;
               s32 unkC;
               Mtx44 camRot;
               EftShotFxTex * __ptr32 __uptr tex;
               EftShotFxLine * __ptr32 __uptr head;
               EftShotFxLine * __ptr32 __uptr tail;
               s32 unk5C;
} EftShotFxWork;



typedef struct EftShotFxSeg {
               s32 node;
               s32 nodeEnd;
               f32 spacing;
               f32 lenBase;
               f32 radiusBase;
               s32 count;
} EftShotFxSeg;


typedef struct EftShotFxRow {
               f32 from;
               f32 to;
               f32 spacing;
               f32 lenBase;
               f32 radiusBase;
               s32 count;
} EftShotFxRow;

void EftShotFx_Term(void);
void EftShotFx_Update(void);
void EftShotFx_PostUpdate(void);
void EftShotFx_Draw(void);
EftShotFxLine *EftShotFx_Alloc(void);
void EftShotFx_Add(EftUVec pos, EftUVec off, f32 toward, f32 len, f32 growth, f32 accelDiv, f32 width, f32 alpha,
                     f32 life, u8 tex, u8 blend, s32 flags, s32 delay);
void EftShotFx_UpdateLines(void);
s32 EftShotFx_Step(EftShotFxLine *p);
void EftShotFx_DrawLines(void);
void EftShotFx_UpdateReqs(void);
void EftShotFx_UpdateTexture(s32 a, s32 b);
void EftShotFx_BuildQuad(Vec4 *out, EftShotFxLine *p);
void EftShotFx_DrawQuad(Vec4 *quad, EftUMtx mtx, u8 r, u8 g, u8 b, u8 a, u64 *tex, u8 blend);
void EftShotFx_SpawnBodyLines(s32 objId, f32 life, s32 delay);
void EftShotFx_SpawnVanishColumn(s32 objId, f32 life);
void EftShotFx_SpawnAppearColumn(s32 objId, f32 life);
s32 EftShotFx_IsOnScreen(EftUIVec *v, s32 margin);




typedef struct EftUPtclDef2 {
               Vec4 color[3];
               Vec4 colorRange[3];
               Vec4 colorEnd[3];
               Vec4 colorEndRange[3];
               f32 pulseR[3][2];
               f32 pulseG[3][2];
               f32 pulseB[3][2];
                f32 pulseTime[3];
} EftUPtclDef2;


typedef struct EftUPtclDef {
                s32 flags;

                u8 reverse;
                u8 shape;
                u8 flip;
                u8 centred;
                u8 originKind;
                u8 accelKind;
                u8 layer;
                u8 unkB[3];
                u8 cols;
                u8 rows;
                f32 animTime;
                f32 keyTime;
                f32 keySplit;
                s16 count[3];
                s16 countRange[3];
                f32 interval[3];
                f32 life[3];
                f32 lifeRange[3];
                f32 split[3];
                f32 speed[3][3];
                f32 speedRange[3][3];
                f32 width[3][3];
                f32 widthRange[3][3];
                f32 height[3][3];
                f32 heightRange[3][3];
                f32 widthPulseLo[3];
                f32 widthPulseHi[3];
                f32 widthPulseTime[3];
                f32 heightPulseLo[3];
                f32 heightPulseHi[3];
                f32 heightPulseTime[3];
                f32 drift[3];
                f32 gravity[3];
                f32 radius[3];
                f32 radiusRange[3];
                f32 ring[3];
                f32 ringRange[3];
                f32 along[3];
                f32 coneA[3];
                f32 coneB[3];
                f32 roll[3];
                f32 rollRange[3];
                f32 startDist[3];
                f32 startDistRange[3];
                f32 flatten[3];
                f32 fadeIn[3];
                f32 fadeOut[3];
                f32 rot[3];
                f32 rotRange[3];
                f32 spin[3];
                f32 spinRange[3];
                f32 spin2[3];
                f32 spin2Range[3];
                f32 unk280[12];
} EftUPtclDef;


typedef struct EftUPtclTex {
              u64 tex0;
              u64 unk8;
} EftUPtclTex;

typedef struct EftUPtclRes {
                EftUPtclTex tex[16];
                s32 unk100;
                u32 uploaded;
} EftUPtclRes;


typedef struct EftUPtclArg {
               EftUVec pos;
               EftUVec dir;
               s32 objId;
               s32 texIdx;
               f32 life;
               f32 size;
               EftUPtclRes * __ptr32 __uptr res;
               EftUPtclDef * __ptr32 __uptr def;
               EftUPtclDef2 * __ptr32 __uptr def2;
               s32 pad3C;
} EftUPtclArg;


typedef struct EftUPtclCur {
                EftUVec color;
                EftUVec colorRange;
                EftUVec colorEnd;
                EftUVec colorEndRange;
                f32 pulseLo[3];
                f32 pulseRange[3];
                f32 pulseTime;
                f32 count;
                f32 countRange;
                f32 interval;
                f32 life;
                f32 lifeRange;
                f32 split;
                f32 speed[3];
                f32 speedRange[3];
                f32 width[3];
                f32 widthRange[3];
                f32 height[3];
                f32 heightRange[3];
                f32 widthPulseLo;
                f32 widthPulseRange;
                f32 widthPulseTime;
                f32 heightPulseLo;
                f32 heightPulseRange;
                f32 heightPulseTime;
                f32 drift;
                f32 gravity;
                f32 radius;
                f32 radiusRange;
                f32 ring;
                f32 ringRange;
                f32 along;
                f32 coneA;
                f32 coneB;
                f32 roll;
                f32 rollRange;
                f32 startDist;
                f32 startDistRange;
                f32 flatten;
                f32 fadeIn;
                f32 fadeOut;
                f32 rot;
                f32 rotRange;
                f32 spin;
                f32 spinRange;
                f32 spin2;
                f32 spin2Range;
                f32 pad12C;
} EftUPtclCur;


typedef struct EftUPtcl {
                EftUVec travel;
                EftUVec origin;
                EftUVec rel;
                EftUVec pos;
                EftUVec axis;
                EftUVec accel;
                f32 u0;
                f32 u1;
                f32 v0;
                f32 v1;
                EftUVec color;
                EftUVec colorStart;
                EftUVec colorDelta;
                s32 flags;
                f32 animT;
                f32 age;
                f32 life;
                f32 split;
                f32 fadeOutAt;
                f32 fadeInT;
                f32 fadeOutT;
                f32 fadeIn;
                f32 fadeOut;
                f32 speed;
                f32 speedKey[3];
                f32 width;
                f32 widthKey[3];
                f32 height;
                f32 heightKey[3];
                f32 rot;
                f32 spin;
                f32 widthPulseT;
                f32 widthPulseRange;
                f32 widthPulseTime;
                f32 heightPulseT;
                f32 heightPulseRange;
                f32 heightPulseTime;
                f32 colorPulseT;
                struct EftUPtcl * __ptr32 __uptr next;
                struct EftUPtcl * __ptr32 __uptr prev;
                s32 unk124[3];
} EftUPtcl;
# 366 "include/battle/eft_u.h"
typedef struct EftUPtclWork {
                EftUPtclArg arg;
                EftUPtclCur cur;
                EftUMtx mtx;
                EftUVec ang;
                EftUVec spin;
                EftUPtcl * __ptr32 __uptr head;
                EftUPtcl * __ptr32 __uptr tail;
                s32 flags;
                s16 count;
                u8 type;
                u8 unk1DF;
                s32 frames;
                f32 du;
                f32 dv;
                f32 unk1EC;
                f32 animFrames;
                f32 life;
                f32 emitTimer;
                f32 startDelay;
                f32 stopDelay;
                f32 linger;
                f32 lingerInit;
                f32 keyTime;
                f32 keyDur;
                f32 keySplit;
                f32 unk218;
                f32 pitch;
                f32 yaw;
                f32 roll;
                EftUPtclTex texA;
                EftUPtclTex texB;
                u64 tex0;
} EftUPtclWork;


typedef struct EftUPtclMgr {
               EftUMtx identity;
               EftUPtcl * __ptr32 __uptr pool;
               s32 next;
               s32 used;
               s32 unk4C;
} EftUPtclMgr;

void EftPtcl_PickTexture(EftUPtclWork *w, EftUPtclTex *tex, s32 a, s32 b);
void EftPtcl_UploadTexture(EftUPtclWork *w, EftUPtclWork *w2);
void EftPtcl_SetKey(EftUPtclCur *cur, EftUPtclWork *w, s32 key);
void EftPtcl_BlendKeys(EftUPtclWork *w);
EftUPtcl *EftPtcl_AllocPtcl(EftUPtclWork *w);
void EftPtcl_UnlinkPtcl(EftUPtclWork *w, EftUPtcl *p);
void EftPtcl_FreePtcls(EftUPtclWork *w);
s32 EftPtcl_Spawn(EftUPtclWork *w, EftUPtclWork *w2, s32 count);
void EftPtcl_StepPtcls(EftUPtclWork *w, EftUPtclWork *w2);
# 3 "/src/src/battle/eft_u_b.c" 2
# 17 "/src/src/battle/eft_u_b.c"
extern EftUPtclMgr * __ptr32 __uptr gEftPtcl;

extern s32 Port_Rand(void);
extern void *memset(void *dst, s32 c, u32 n);
extern f32 EftMath_WrapAngle(f32 angle);
extern void Vec4_Set(Vec4 *dst, f32 x, f32 y, f32 z, f32 w);
extern void Vec4_Copy(Vec4 *dst, Vec4 *src);
extern void Vec4_Add(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec3_Add(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec4_Sub(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec3_Sub(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec4_Scale(Vec4 *dst, Vec4 *src, f32 s);
extern void Vec3_Scale(Vec4 *dst, Vec4 *src, f32 s);
extern void Vec3_Normalize(Vec4 *dst, Vec4 *src);
extern void Mtx_MulVec4(Vec4 *dst, Mtx44 *m, Vec4 *src);
extern void Vec4_Clamp(Vec4 *dst, Vec4 *src, f32 lo, f32 hi);
extern void Vec3_ScaleAdd(Vec4 *dst, Vec4 *dir, Vec4 *base, f32 s);
extern void Mtx_RotateZ(Mtx44 *dst, Mtx44 *src, f32 angle);
extern void Mtx_RotateX(Mtx44 *dst, Mtx44 *src, f32 angle);
extern void Mtx_RotateY(Mtx44 *dst, Mtx44 *src, f32 angle);
extern u64 EftVram_AddImage(EftUPtclTex *tex, s32 a, s32 b);
extern u64 EftVram_AddClut(EftUPtclTex *tex);


void EftPtcl_PickTexture(EftUPtclWork *w, EftUPtclTex *tex, s32 a, s32 b) {
    w->texA = tex[a];
    w->texB = tex[b];
    w->arg.texIdx = b;
}



void EftPtcl_UploadTexture(EftUPtclWork *w, EftUPtclWork *w2) {
    if (!(w2->arg.res->uploaded & (1U << w2->arg.texIdx))) {
        w->tex0 = EftVram_AddImage(&w->texA, 1, 0);
        w->tex0 |= (u64)EftVram_AddClut(&w->texB) << 37;
        w2->arg.res->tex[w2->arg.texIdx].tex0 = w->tex0;
        w2->arg.res->uploaded |= 1U << w2->arg.texIdx;
    } else {
        w->tex0 = w2->arg.res->tex[w2->arg.texIdx].tex0;
    }
}



void EftPtcl_SetKey(EftUPtclCur *cur, EftUPtclWork *w, s32 key) {
    EftUVec a;
    EftUVec b;
    EftUVec c;
    EftUPtclDef2 * __ptr32 __uptr def2 = w->arg.def2;
    EftUPtclDef * __ptr32 __uptr def = w->arg.def;
    s32 i;

    Vec4_Copy(((Vec4 * __ptr32 __uptr )(&cur->color)), ((Vec4 * __ptr32 __uptr )(&def2->color[key])));
    Vec4_Copy(((Vec4 * __ptr32 __uptr )(&cur->colorRange)), ((Vec4 * __ptr32 __uptr )(&def2->colorRange[key])));
    Vec4_Copy(((Vec4 * __ptr32 __uptr )(&cur->colorEnd)), ((Vec4 * __ptr32 __uptr )(&def2->colorEnd[key])));
    Vec4_Copy(((Vec4 * __ptr32 __uptr )(&cur->colorEndRange)), ((Vec4 * __ptr32 __uptr )(&def2->colorEndRange[key])));
    for (i = 0; i < 2; i++) {
        a.v[i] = def2->pulseR[key][i];
        b.v[i] = def2->pulseG[key][i];
        c.v[i] = def2->pulseB[key][i];
    }
    cur->pulseLo[0] = a.v[0];
    cur->pulseLo[1] = b.v[0];
    cur->pulseLo[2] = c.v[0];
    cur->pulseRange[0] = a.v[1] - a.v[0];
    cur->pulseRange[1] = b.v[1] - b.v[0];
    cur->pulseRange[2] = c.v[1] - c.v[0];
    cur->pulseTime = def2->pulseTime[key] * 0xf00000p-19f;
    cur->count = def->count[key];
    cur->countRange = def->countRange[key];
    cur->interval = def->interval[key] * 0xf00000p-19f;
    cur->life = def->life[key] * 0xf00000p-19f;
    cur->lifeRange = def->lifeRange[key] * 0xf00000p-19f;
    cur->split = def->split[key];
    for (i = 0; i < 3; i++) {
        cur->speed[i] = def->speed[key][i];
        cur->speedRange[i] = def->speedRange[key][i];
        cur->width[i] = def->width[key][i];
        cur->widthRange[i] = def->widthRange[key][i];
        cur->height[i] = def->height[key][i];
        cur->heightRange[i] = def->heightRange[key][i];
    }
    a.v[0] = def->widthPulseLo[key];
    a.v[1] = def->widthPulseHi[key];
    cur->widthPulseLo = a.v[0];
    cur->widthPulseRange = a.v[1] - a.v[0];
    cur->widthPulseTime = def->widthPulseTime[key] * 0xf00000p-19f;
    a.v[0] = def->heightPulseLo[key];
    a.v[1] = def->heightPulseHi[key];
    cur->heightPulseLo = a.v[0];
    cur->heightPulseRange = a.v[1] - a.v[0];
    cur->heightPulseTime = def->heightPulseTime[key] * 0xf00000p-19f;
    cur->fadeIn = def->fadeIn[key] * 0xf00000p-19f;
    cur->fadeOut = def->fadeOut[key] * 0xf00000p-19f;
    cur->drift = def->drift[key];
    cur->gravity = def->gravity[key];
    cur->radius = def->radius[key];
    cur->radiusRange = def->radiusRange[key];
    cur->ring = def->ring[key];
    cur->ringRange = def->ringRange[key];
    cur->along = def->along[key];
    cur->coneA = def->coneA[key] * 0xc90fdap-22f;
    cur->coneB = def->coneB[key] * 0xc90fdap-22f;
    cur->roll = def->roll[key] * 0xc90fdap-22f;
    cur->rollRange = def->rollRange[key] * 0xc90fdap-22f;
    cur->startDist = def->startDist[key];
    cur->startDistRange = def->startDistRange[key];
    cur->flatten = def->flatten[key];
    cur->rot = def->rot[key] * 0xc90fdap-22f;
    cur->rotRange = def->rotRange[key] * 0xc90fdap-22f;
    cur->spin = def->spin[key] * 0xc90fdap-22f;
    cur->spinRange = def->spinRange[key] * 0xc90fdap-22f;
    cur->spin2 = def->spin2[key] * 0xc90fdap-22f;
    cur->spin2Range = def->spin2Range[key] * 0xc90fdap-22f;
}



void EftPtcl_BlendKeys(EftUPtclWork *w) {
    EftUVec d;
    EftUVec a;
    EftUVec b;
    EftUVec c;
    s32 k0;
    s32 k1;
    EftUPtclCur * __ptr32 __uptr cur = &w->cur;
    EftUPtclDef * __ptr32 __uptr def = w->arg.def;
    EftUPtclDef2 * __ptr32 __uptr def2 = w->arg.def2;
    f32 t;
    s32 i;

    if (w->keyTime < w->keySplit) {
        t = w->keyTime / w->keySplit;
        k0 = 0;
        k1 = 1;
    } else {
        t = w->keyTime - w->keySplit;
        t /= w->keyDur - w->keySplit;
        k0 = 1;
        k1 = 2;
    }
    Vec4_Sub(((Vec4 * __ptr32 __uptr )(&d)), ((Vec4 * __ptr32 __uptr )(&def2->color[k1])), ((Vec4 * __ptr32 __uptr )(&def2->color[k0])));
    Vec4_Scale(((Vec4 * __ptr32 __uptr )(&d)), ((Vec4 * __ptr32 __uptr )(&d)), t);
    Vec4_Add(((Vec4 * __ptr32 __uptr )(&cur->color)), ((Vec4 * __ptr32 __uptr )(&def2->color[k0])), ((Vec4 * __ptr32 __uptr )(&d)));
    Vec4_Sub(((Vec4 * __ptr32 __uptr )(&d)), ((Vec4 * __ptr32 __uptr )(&def2->colorRange[k1])), ((Vec4 * __ptr32 __uptr )(&def2->colorRange[k0])));
    Vec4_Scale(((Vec4 * __ptr32 __uptr )(&d)), ((Vec4 * __ptr32 __uptr )(&d)), t);
    Vec4_Add(((Vec4 * __ptr32 __uptr )(&cur->colorRange)), ((Vec4 * __ptr32 __uptr )(&def2->colorRange[k0])), ((Vec4 * __ptr32 __uptr )(&d)));
    Vec4_Sub(((Vec4 * __ptr32 __uptr )(&d)), ((Vec4 * __ptr32 __uptr )(&def2->colorEnd[k1])), ((Vec4 * __ptr32 __uptr )(&def2->colorEnd[k0])));
    Vec4_Scale(((Vec4 * __ptr32 __uptr )(&d)), ((Vec4 * __ptr32 __uptr )(&d)), t);
    Vec4_Add(((Vec4 * __ptr32 __uptr )(&cur->colorEnd)), ((Vec4 * __ptr32 __uptr )(&def2->colorEnd[k0])), ((Vec4 * __ptr32 __uptr )(&d)));
    Vec4_Sub(((Vec4 * __ptr32 __uptr )(&d)), ((Vec4 * __ptr32 __uptr )(&def2->colorEndRange[k1])), ((Vec4 * __ptr32 __uptr )(&def2->colorEndRange[k0])));
    Vec4_Scale(((Vec4 * __ptr32 __uptr )(&d)), ((Vec4 * __ptr32 __uptr )(&d)), t);
    Vec4_Add(((Vec4 * __ptr32 __uptr )(&cur->colorEndRange)), ((Vec4 * __ptr32 __uptr )(&def2->colorEndRange[k0])), ((Vec4 * __ptr32 __uptr )(&d)));
    for (i = 0; i < 2; i++) {
        d.v[0] = def2->pulseR[k1][i] - def2->pulseR[k0][i];
        d.v[1] = def2->pulseG[k1][i] - def2->pulseG[k0][i];
        d.v[2] = def2->pulseB[k1][i] - def2->pulseB[k0][i];
        a.v[i] = def2->pulseR[k0][i] + d.v[0] * t;
        b.v[i] = def2->pulseG[k0][i] + d.v[1] * t;
        c.v[i] = def2->pulseB[k0][i] + d.v[2] * t;
    }
    cur->pulseLo[0] = a.v[0];
    cur->pulseLo[1] = b.v[0];
    cur->pulseLo[2] = c.v[0];
    cur->pulseRange[0] = a.v[1] - a.v[0];
    cur->pulseRange[1] = b.v[1] - b.v[0];
    cur->pulseRange[2] = c.v[1] - c.v[0];
    d.v[0] = def2->pulseTime[k1] - def2->pulseTime[k0];
    cur->pulseTime = (def2->pulseTime[k0] + d.v[0] * t) * 0xf00000p-19f;
    d.v[0] = def->count[k1] - def->count[k0];
    d.v[1] = def->countRange[k1] - def->countRange[k0];
    cur->count = def->count[k0] + d.v[0] * t;
    cur->countRange = def->countRange[k0] + d.v[1] * t;
    d.v[0] = def->interval[k1] - def->interval[k0];
    cur->interval = (def->interval[k0] + d.v[0] * t) * 0xf00000p-19f;
    d.v[0] = def->life[k1] - def->life[k0];
    d.v[1] = def->lifeRange[k1] - def->lifeRange[k0];
    d.v[2] = def->split[k1] - def->split[k0];
    cur->life = (def->life[k0] + d.v[0] * t) * 0xf00000p-19f;
    cur->lifeRange = (def->lifeRange[k0] + d.v[1] * t) * 0xf00000p-19f;
    cur->split = def->split[k0] + d.v[2] * t;
    for (i = 0; i < 3; i++) {
        d.v[0] = def->speed[k1][i] - def->speed[k0][i];
        d.v[1] = def->speedRange[k1][i] - def->speedRange[k0][i];
        cur->speed[i] = def->speed[k0][i] + d.v[0] * t;
        cur->speedRange[i] = def->speedRange[k0][i] + d.v[1] * t;
        d.v[0] = def->width[k1][i] - def->width[k0][i];
        d.v[1] = def->widthRange[k1][i] - def->widthRange[k0][i];
        cur->width[i] = def->width[k0][i] + d.v[0] * t;
        cur->widthRange[i] = def->widthRange[k0][i] + d.v[1] * t;
        d.v[0] = def->height[k1][i] - def->height[k0][i];
        d.v[1] = def->heightRange[k1][i] - def->heightRange[k0][i];
        cur->height[i] = def->height[k0][i] + d.v[0] * t;
        cur->heightRange[i] = def->heightRange[k0][i] + d.v[1] * t;
    }
    d.v[0] = def->widthPulseLo[k1] - def->widthPulseLo[k0];
    d.v[1] = def->widthPulseHi[k1] - def->widthPulseHi[k0];
    d.v[2] = def->widthPulseTime[k1] - def->widthPulseTime[k0];
    a.v[0] = def->widthPulseLo[k0] + d.v[0] * t;
    a.v[1] = def->widthPulseHi[k0] + d.v[1] * t;
    cur->widthPulseLo = a.v[0];
    cur->widthPulseRange = a.v[1] - a.v[0];
    cur->widthPulseTime = (def->widthPulseTime[k0] + d.v[2] * t) * 0xf00000p-19f;
    d.v[0] = def->heightPulseLo[k1] - def->heightPulseLo[k0];
    d.v[1] = def->heightPulseHi[k1] - def->heightPulseHi[k0];
    d.v[2] = def->heightPulseTime[k1] - def->heightPulseTime[k0];
    a.v[0] = def->heightPulseLo[k0] + d.v[0] * t;
    a.v[1] = def->heightPulseHi[k0] + d.v[1] * t;
    cur->heightPulseLo = a.v[0];
    cur->heightPulseRange = a.v[1] - a.v[0];
    cur->heightPulseTime = (def->heightPulseTime[k0] + d.v[2] * t) * 0xf00000p-19f;
    d.v[0] = def->fadeIn[k1] - def->fadeIn[k0];
    d.v[1] = def->fadeOut[k1] - def->fadeOut[k0];
    cur->fadeIn = (def->fadeIn[k0] + d.v[0] * t) * 0xf00000p-19f;
    cur->fadeOut = (def->fadeOut[k0] + d.v[1] * t) * 0xf00000p-19f;
    d.v[0] = def->drift[k1] - def->drift[k0];
    d.v[1] = def->gravity[k1] - def->gravity[k0];
    cur->drift = def->drift[k0] + d.v[0] * t;
    cur->gravity = def->gravity[k0] + d.v[1] * t;
    d.v[0] = def->radius[k1] - def->radius[k0];
    d.v[1] = def->radiusRange[k1] - def->radiusRange[k0];
    cur->radius = def->radius[k0] + d.v[0] * t;
    cur->radiusRange = def->radiusRange[k0] + d.v[1] * t;
    d.v[0] = def->ring[k1] - def->ring[k0];
    d.v[1] = def->ringRange[k1] - def->ringRange[k0];
    cur->ring = def->ring[k0] + d.v[0] * t;
    cur->ringRange = def->ringRange[k0] + d.v[1] * t;
    d.v[0] = def->along[k1] - def->along[k0];
    cur->along = def->along[k0] + d.v[0] * t;
    d.v[0] = def->coneA[k1] - def->coneA[k0];
    d.v[1] = def->coneB[k1] - def->coneB[k0];
    cur->coneA = (def->coneA[k0] + d.v[0] * t) * 0xc90fdap-22f;
    cur->coneB = (def->coneB[k0] + d.v[1] * t) * 0xc90fdap-22f;
    d.v[0] = def->roll[k1] - def->roll[k0];
    d.v[1] = def->rollRange[k1] - def->rollRange[k0];
    cur->roll = (def->roll[k0] + d.v[0] * t) * 0xc90fdap-22f;
    cur->rollRange = (def->rollRange[k0] + d.v[1] * t) * 0xc90fdap-22f;
    d.v[0] = def->startDist[k1] - def->startDist[k0];
    d.v[1] = def->startDistRange[k1] - def->startDistRange[k0];
    cur->startDist = def->startDist[k0] + d.v[0] * t;
    cur->startDistRange = def->startDistRange[k0] + d.v[1] * t;
    d.v[0] = def->flatten[k1] - def->flatten[k0];
    cur->flatten = def->flatten[k0] + d.v[0] * t;
    d.v[0] = def->rot[k1] - def->rot[k0];
    d.v[1] = def->rotRange[k1] - def->rotRange[k0];
    cur->rot = (def->rot[k0] + d.v[0] * t) * 0xc90fdap-22f;
    cur->rotRange = (def->rotRange[k0] + d.v[1] * t) * 0xc90fdap-22f;
    d.v[0] = def->spin[k1] - def->spin[k0];
    d.v[1] = def->spinRange[k1] - def->spinRange[k0];
    cur->spin = (def->spin[k0] + d.v[0] * t) * 0xc90fdap-22f;
    cur->spinRange = (def->spinRange[k0] + d.v[1] * t) * 0xc90fdap-22f;
    d.v[0] = def->spin2[k1] - def->spin2[k0];
    d.v[1] = def->spin2Range[k1] - def->spin2Range[k0];
    cur->spin2 = (def->spin2[k0] + d.v[0] * t) * 0xc90fdap-22f;
    cur->spin2Range = (def->spin2Range[k0] + d.v[1] * t) * 0xc90fdap-22f;
}



EftUPtcl *EftPtcl_AllocPtcl(EftUPtclWork *w) {
    EftUPtcl * __ptr32 __uptr p = 0;
    s32 i;
    s32 n;

    i = gEftPtcl->next;
    for (n = 0; n < 500; n++) {
        if (gEftPtcl->pool[i].flags == 0) {
            p = &gEftPtcl->pool[i];
            memset(p, 0, sizeof(EftUPtcl));
            gEftPtcl->next = i + 1;
            if (gEftPtcl->next >= 500) {
                gEftPtcl->next = 0;
            }
            gEftPtcl->used++;
            break;
        }
        i++;
        if (i >= 500) {
            i = 0;
        }
    }
    if (p != 0) {
        if (w->head == 0) {
            w->head = p;
        }
        if (w->tail == 0) {
            w->tail = p;
        } else {
            p->prev = w->tail;
            w->tail->next = p;
            w->tail = p;
        }
    }
    return p;
}


void EftPtcl_UnlinkPtcl(EftUPtclWork *w, EftUPtcl *p) {
    if (p->prev != 0) {
        p->prev->next = p->next;
    } else {
        w->head = p->next;
    }
    if (p->next != 0) {
        p->next->prev = p->prev;
    } else {
        w->tail = p->prev;
    }
    gEftPtcl->used--;
}


void EftPtcl_FreePtcls(EftUPtclWork *w) {
    EftUPtcl * __ptr32 __uptr p;
    EftUPtcl * __ptr32 __uptr next;

    p = w->head;
    if (p != 0) {
        do {
            p->flags = 0;
            gEftPtcl->used--;
            next = p->next;
            p = next;
        } while (next != 0);
    }
    w->head = 0;
    w->tail = 0;
}




s32 EftPtcl_Spawn(EftUPtclWork *w, EftUPtclWork *w2, s32 count) {
    EftUMtx m;
    EftUVec tmp;
    EftUVec step;
    EftUPtclCur * __ptr32 __uptr cur = &w->cur;
    EftUPtclDef * __ptr32 __uptr def = w2->arg.def;
    s32 n = count;
    EftUPtcl * __ptr32 __uptr p;
    f32 a;
    f32 t;
    f32 d;
    f32 spd;
    f32 k;
    f32 from;
    f32 to;
    f32 life;
    s32 i;

    while (n > 0) {
        p = EftPtcl_AllocPtcl(w);
        if (p == 0) {
            return 0;
        }
        p->flags |= 0x001;
        life = cur->life + cur->lifeRange * ((f32)Port_Rand() / 0xffffffp7f);
        p->age = 0x0p0f;
        p->life = life;
        p->split = p->life * cur->split;
        p->fadeOutAt = p->life - cur->fadeOut;
        if (p->fadeOutAt < p->age) {
            p->fadeOutAt = p->age;
        }
        if (def->flags & 0x40) {
            if (!(Port_Rand() & 1)) {
                p->flags |= 0x080;
            }
        }
        p->rot = cur->rot + cur->rotRange * ((f32)Port_Rand() / 0xffffffp7f);
        p->rot = EftMath_WrapAngle(p->rot);
        p->spin = cur->spin + cur->spinRange * ((f32)Port_Rand() / 0xffffffp7f);
        p->spin = EftMath_WrapAngle(p->spin);
        if (p->flags & 0x080) {
            p->spin = -p->spin;
        }
        if (def->flags & 8) {
            p->widthPulseT = 0x0p0f;
            p->widthPulseTime = cur->widthPulseTime;
            p->widthPulseRange = cur->widthPulseRange;
            if (def->flags & 0x10) {
                p->widthPulseT = cur->widthPulseTime * ((f32)Port_Rand() / 0xffffffp7f);
            }
            p->heightPulseT = 0x0p0f;
            p->heightPulseTime = cur->heightPulseTime;
            p->heightPulseRange = cur->heightPulseRange;
            if (def->flags & 0x10) {
                p->heightPulseT = cur->heightPulseTime * ((f32)Port_Rand() / 0xffffffp7f);
            }
        }
        for (i = 0; i < 3; i++) {
            p->speedKey[i] = cur->speed[i] + cur->speedRange[i] * ((f32)Port_Rand() / 0xffffffp7f);
            p->widthKey[i] = cur->width[i] + cur->widthRange[i] * ((f32)Port_Rand() / 0xffffffp7f);
            p->heightKey[i] = cur->height[i] + cur->heightRange[i] * ((f32)Port_Rand() / 0xffffffp7f);
        }
        p->speed = p->speedKey[0];
        p->width = p->widthKey[0];
        p->height = p->heightKey[0];
        if (def->flags & 0x100) {
            Vec4_Set(((Vec4 * __ptr32 __uptr )(&p->axis)), 0x0p0f, cur->gravity, 0x0p0f, 0x800000p-23f);
            Vec3_Normalize(((Vec4 * __ptr32 __uptr )(&p->axis)), ((Vec4 * __ptr32 __uptr )(&p->axis)));
        } else {
            a = (cur->coneA - cur->coneB) * ((f32)Port_Rand() / 0xffffffp7f);
            a = EftMath_WrapAngle(a + cur->coneB);
            Vec4_Set(((Vec4 * __ptr32 __uptr )(&p->axis)), 0x0p0f, 0x0p0f, 0x800000p-23f, 0x800000p-23f);
            Mtx_RotateX(((Mtx44 * __ptr32 __uptr )(&m)), ((Mtx44 * __ptr32 __uptr )(&gEftPtcl->identity)), a);
            Mtx_RotateZ(((Mtx44 * __ptr32 __uptr )(&m)), ((Mtx44 * __ptr32 __uptr )(&m)), w->roll);
            Mtx_MulVec4(((Vec4 * __ptr32 __uptr )(&p->axis)), ((Mtx44 * __ptr32 __uptr )(&m)), ((Vec4 * __ptr32 __uptr )(&p->axis)));
            p->axis.x *= cur->flatten + 0x800000p-23f;
            Vec3_Normalize(((Vec4 * __ptr32 __uptr )(&p->axis)), ((Vec4 * __ptr32 __uptr )(&p->axis)));
            Mtx_MulVec4(((Vec4 * __ptr32 __uptr )(&p->axis)), ((Mtx44 * __ptr32 __uptr )(&w->mtx)), ((Vec4 * __ptr32 __uptr )(&p->axis)));
        }
        a = cur->startDist + cur->startDistRange * ((f32)Port_Rand() / 0xffffffp7f);
        Vec3_Scale(((Vec4 * __ptr32 __uptr )(&p->travel)), ((Vec4 * __ptr32 __uptr )(&p->axis)), a * w2->arg.size);
        p->travel.w = 0x800000p-23f;
        Vec4_Set(((Vec4 * __ptr32 __uptr )(&p->origin)), 0x0p0f, 0x0p0f, 0x0p0f, 0x800000p-23f);
        a = (cur->radius + cur->radiusRange * ((f32)Port_Rand() / 0xffffffp7f)) * ((f32)Port_Rand() / 0xffffffp7f);
        a += cur->ring + cur->ringRange * ((f32)Port_Rand() / 0xffffffp7f);
        a *= w2->arg.size;
        switch (def->originKind) {
        case 0:
            Vec4_Set(((Vec4 * __ptr32 __uptr )(&p->origin)), 0x0p0f, 0x0p0f, a, 0x800000p-23f);
            Mtx_RotateX(((Mtx44 * __ptr32 __uptr )(&m)), ((Mtx44 * __ptr32 __uptr )(&gEftPtcl->identity)), w->ang.x);
            Mtx_RotateY(((Mtx44 * __ptr32 __uptr )(&m)), ((Mtx44 * __ptr32 __uptr )(&m)), w->ang.y);
            Mtx_MulVec4(((Vec4 * __ptr32 __uptr )(&p->origin)), ((Mtx44 * __ptr32 __uptr )(&m)), ((Vec4 * __ptr32 __uptr )(&p->origin)));
            break;
        case 1:
            Vec4_Set(((Vec4 * __ptr32 __uptr )(&p->origin)), 0x0p0f, 0x0p0f, a, 0x800000p-23f);
            Mtx_RotateY(((Mtx44 * __ptr32 __uptr )(&m)), ((Mtx44 * __ptr32 __uptr )(&gEftPtcl->identity)), w->ang.y);
            Mtx_MulVec4(((Vec4 * __ptr32 __uptr )(&p->origin)), ((Mtx44 * __ptr32 __uptr )(&m)), ((Vec4 * __ptr32 __uptr )(&p->origin)));
            break;
        case 2:
            Vec4_Set(((Vec4 * __ptr32 __uptr )(&p->origin)), 0x0p0f, a, 0x0p0f, 0x800000p-23f);
            Mtx_RotateY(((Mtx44 * __ptr32 __uptr )(&m)), ((Mtx44 * __ptr32 __uptr )(&gEftPtcl->identity)), w->ang.y);
            Mtx_RotateZ(((Mtx44 * __ptr32 __uptr )(&m)), ((Mtx44 * __ptr32 __uptr )(&m)), w->ang.z);
            Mtx_MulVec4(((Vec4 * __ptr32 __uptr )(&p->origin)), ((Mtx44 * __ptr32 __uptr )(&m)), ((Vec4 * __ptr32 __uptr )(&p->origin)));
            Mtx_MulVec4(((Vec4 * __ptr32 __uptr )(&p->origin)), ((Mtx44 * __ptr32 __uptr )(&w->mtx)), ((Vec4 * __ptr32 __uptr )(&p->origin)));
            ({ __auto_type __r2l1 = (cur->along * ((f32)Port_Rand() / 0xffffffp7f)); __auto_type __r2l2 = (((Vec4 * __ptr32 __uptr )(&p->origin))); __auto_type __r2l3 = (((Vec4 * __ptr32 __uptr )(&w2->arg.dir))); __auto_type __r2l4 = (((Vec4 * __ptr32 __uptr )(&p->origin))); Vec3_ScaleAdd(__r2l4, __r2l3, __r2l2, __r2l1); });
            break;
        }
        switch (def->accelKind) {
        case 0:
            Vec3_Sub(((Vec4 * __ptr32 __uptr )(&p->accel)), ((Vec4 * __ptr32 __uptr )(&w2->arg.dir)), ((Vec4 * __ptr32 __uptr )(&p->axis)));
            p->accel.w = 0x800000p-23f;
            Vec3_Normalize(((Vec4 * __ptr32 __uptr )(&p->accel)), ((Vec4 * __ptr32 __uptr )(&p->accel)));
            Vec3_Scale(((Vec4 * __ptr32 __uptr )(&p->accel)), ((Vec4 * __ptr32 __uptr )(&p->accel)), cur->drift);
            break;
        case 1:
            Vec3_Normalize(((Vec4 * __ptr32 __uptr )(&tmp)), ((Vec4 * __ptr32 __uptr )(&p->origin)));
            Vec3_Sub(((Vec4 * __ptr32 __uptr )(&p->accel)), ((Vec4 * __ptr32 __uptr )(&w2->arg.dir)), ((Vec4 * __ptr32 __uptr )(&tmp)));
            p->accel.w = 0x800000p-23f;
            Vec3_Normalize(((Vec4 * __ptr32 __uptr )(&p->accel)), ((Vec4 * __ptr32 __uptr )(&p->accel)));
            Vec3_Scale(((Vec4 * __ptr32 __uptr )(&p->accel)), ((Vec4 * __ptr32 __uptr )(&p->accel)), cur->drift);
            break;
        case 2:
            Vec3_Normalize(((Vec4 * __ptr32 __uptr )(&tmp)), ((Vec4 * __ptr32 __uptr )(&p->origin)));
            Vec3_Add(((Vec4 * __ptr32 __uptr )(&tmp)), ((Vec4 * __ptr32 __uptr )(&tmp)), ((Vec4 * __ptr32 __uptr )(&p->axis)));
            Vec3_Normalize(((Vec4 * __ptr32 __uptr )(&tmp)), ((Vec4 * __ptr32 __uptr )(&tmp)));
            Vec3_Sub(((Vec4 * __ptr32 __uptr )(&p->accel)), ((Vec4 * __ptr32 __uptr )(&w2->arg.dir)), ((Vec4 * __ptr32 __uptr )(&tmp)));
            p->accel.w = 0x800000p-23f;
            Vec3_Normalize(((Vec4 * __ptr32 __uptr )(&p->accel)), ((Vec4 * __ptr32 __uptr )(&p->accel)));
            Vec3_Scale(((Vec4 * __ptr32 __uptr )(&p->accel)), ((Vec4 * __ptr32 __uptr )(&p->accel)), cur->drift);
            break;
        }
        p->accel.y += cur->gravity;
        Vec4_Set((Vec4 * __ptr32 __uptr )&p->u0, 0x0p0f, 0x800000p-23f, 0x0p0f, 0x800000p-23f);
        p->colorStart.x = cur->color.x + cur->colorRange.x * ((f32)Port_Rand() / 0xffffffp7f);
        p->colorStart.y = cur->color.y + cur->colorRange.y * ((f32)Port_Rand() / 0xffffffp7f);
        p->colorStart.z = cur->color.z + cur->colorRange.z * ((f32)Port_Rand() / 0xffffffp7f);
        p->colorStart.w = cur->color.w + cur->colorRange.w * ((f32)Port_Rand() / 0xffffffp7f);
        p->colorDelta.x = cur->colorEnd.x + cur->colorEndRange.x * ((f32)Port_Rand() / 0xffffffp7f);
        p->colorDelta.y = cur->colorEnd.y + cur->colorEndRange.y * ((f32)Port_Rand() / 0xffffffp7f);
        p->colorDelta.z = cur->colorEnd.z + cur->colorEndRange.z * ((f32)Port_Rand() / 0xffffffp7f);
        p->colorDelta.w = cur->colorEnd.w + cur->colorEndRange.w * ((f32)Port_Rand() / 0xffffffp7f);
        Vec4_Sub(((Vec4 * __ptr32 __uptr )(&p->colorDelta)), ((Vec4 * __ptr32 __uptr )(&p->colorDelta)), ((Vec4 * __ptr32 __uptr )(&p->colorStart)));
        Vec4_Copy(((Vec4 * __ptr32 __uptr )(&p->color)), ((Vec4 * __ptr32 __uptr )(&p->colorStart)));
        p->colorPulseT = 0x0p0f;
        p->fadeIn = cur->fadeIn;
        if (p->fadeIn <= 0x0p0f) {
            p->flags |= 0x002;
        }
        p->fadeOut = cur->fadeOut;
        if (p->life < p->fadeOut) {
            p->fadeOut = cur->fadeOut;
        }
        if (p->fadeOut <= 0x0p0f) {
            p->flags |= 0x004;
        } else {
            p->fadeOutT = p->fadeOut;
        }
        if (def->reverse == 1) {
            spd = 0x0p0f;
            d = p->life - p->split;
            for (t = 0x0p0f; t < p->life; t += 0x800000p-23f) {
                Vec3_Scale(((Vec4 * __ptr32 __uptr )(&step)), ((Vec4 * __ptr32 __uptr )(&p->axis)), spd);
                Vec3_Add(((Vec4 * __ptr32 __uptr )(&p->travel)), ((Vec4 * __ptr32 __uptr )(&p->travel)), ((Vec4 * __ptr32 __uptr )(&step)));
                if (t >= p->split) {
                    k = (t - p->split) / d;
                    spd = p->speedKey[1] + (p->speedKey[2] - p->speedKey[1]) * k;
                } else {
                    k = t / p->split;
                    spd = p->speedKey[0] + (p->speedKey[1] - p->speedKey[0]) * k;
                }
                spd *= w2->arg.size;
            }
            Vec3_Scale(((Vec4 * __ptr32 __uptr )(&p->axis)), ((Vec4 * __ptr32 __uptr )(&p->axis)), (-0x800000p-23f));
        }
        w->roll += cur->roll + cur->rollRange * ((f32)Port_Rand() / 0xffffffp7f);
        n--;
        w->roll = EftMath_WrapAngle(w->roll);
        Vec3_Add(((Vec4 * __ptr32 __uptr )(&w->ang)), ((Vec4 * __ptr32 __uptr )(&w->ang)), ((Vec4 * __ptr32 __uptr )(&w->spin)));
        w->ang.x = EftMath_WrapAngle(w->ang.x);
        w->ang.y = EftMath_WrapAngle(w->ang.y);
        w->ang.z = EftMath_WrapAngle(w->ang.z);
        w->count++;
    }
    return 1;
}




void EftPtcl_StepPtcls(EftUPtclWork *w, EftUPtclWork *w2) {
    EftUPtclCur * __ptr32 __uptr cur = &w->cur;
    EftUPtclDef * __ptr32 __uptr def = w2->arg.def;
    EftUPtcl * __ptr32 __uptr p;
    EftUPtcl * __ptr32 __uptr * __ptr32 __uptr link;
    EftUPtcl * __ptr32 __uptr next;
    f32 t;
    f32 k;
    f32 s;
    s32 frame;

    p = w->head;
    if (p == 0) {
        return;
    }
    do {
        if (p->age < p->life) {
            t = p->age / p->life;
            if (t > 0x800000p-23f) {
                t = 0x800000p-23f;
            }
            if (!(p->flags & 0x008) && p->age >= p->split) {
                p->flags |= 0x008;
                p->spin = cur->spin2 + cur->spin2Range * ((f32)Port_Rand() / 0xffffffp7f);
                p->spin = EftMath_WrapAngle(p->spin);
                if (p->flags & 0x080) {
                    p->spin = -p->spin;
                }
            }
            p->rot += p->spin;
            p->rot = EftMath_WrapAngle(p->rot);
            if (!(p->flags & 0x008)) {
                k = p->age / p->split;
                p->speed = p->speedKey[0] + (p->speedKey[1] - p->speedKey[0]) * k;
                p->width = p->widthKey[0] + (p->widthKey[1] - p->widthKey[0]) * k;
                p->height = p->heightKey[0] + (p->heightKey[1] - p->heightKey[0]) * k;
            } else {
                k = (p->age - p->split) / (p->life - p->split);
                p->speed = p->speedKey[1] + (p->speedKey[2] - p->speedKey[1]) * k;
                p->width = p->widthKey[1] + (p->widthKey[2] - p->widthKey[1]) * k;
                p->height = p->heightKey[1] + (p->heightKey[2] - p->heightKey[1]) * k;
            }
            p->speed *= w2->arg.size;
            p->width *= w2->arg.size;
            p->height *= w2->arg.size;
            if (def->flags & 8) {
                if (cur->widthPulseTime > 0x0p0f) {
                    k = p->widthPulseT / cur->widthPulseTime;
                    s = cur->widthPulseLo + cur->widthPulseRange * k;
                    p->width *= s;
                    if (!(p->flags & 0x010)) {
                        p->widthPulseT += 0x800000p-23f;
                        if (p->widthPulseT >= cur->widthPulseTime) {
                            p->widthPulseT = cur->widthPulseTime;
                            p->flags |= 0x010;
                        }
                    } else {
                        p->widthPulseT -= 0x800000p-23f;
                        if (p->widthPulseT <= 0x0p0f) {
                            p->widthPulseT = 0x0p0f;
                            p->flags &= ~0x010;
                        }
                    }
                }
                if (cur->heightPulseTime > 0x0p0f) {
                    k = p->heightPulseT / cur->heightPulseTime;
                    s = cur->heightPulseLo + cur->heightPulseRange * k;
                    p->height *= s;
                    if (!(p->flags & 0x020)) {
                        p->heightPulseT += 0x800000p-23f;
                        if (p->heightPulseT >= cur->heightPulseTime) {
                            p->heightPulseT = cur->heightPulseTime;
                            p->flags |= 0x020;
                        }
                    } else {
                        p->heightPulseT -= 0x800000p-23f;
                        if (p->heightPulseT <= 0x0p0f) {
                            p->heightPulseT = 0x0p0f;
                            p->flags &= ~0x020;
                        }
                    }
                }
            }
            Vec3_ScaleAdd(((Vec4 * __ptr32 __uptr )(&p->travel)), ((Vec4 * __ptr32 __uptr )(&p->axis)), ((Vec4 * __ptr32 __uptr )(&p->travel)), p->speed);
            if (!(p->flags & 0x100)) {
                Vec3_Add(((Vec4 * __ptr32 __uptr )(&p->rel)), ((Vec4 * __ptr32 __uptr )(&p->travel)), ((Vec4 * __ptr32 __uptr )(&p->origin)));
                Vec3_Add(((Vec4 * __ptr32 __uptr )(&p->pos)), ((Vec4 * __ptr32 __uptr )(&p->rel)), ((Vec4 * __ptr32 __uptr )(&w2->arg.pos)));
            } else {
                Vec3_Add(((Vec4 * __ptr32 __uptr )(&p->pos)), ((Vec4 * __ptr32 __uptr )(&p->travel)), ((Vec4 * __ptr32 __uptr )(&p->origin)));
                Vec3_Add(((Vec4 * __ptr32 __uptr )(&p->pos)), ((Vec4 * __ptr32 __uptr )(&p->pos)), ((Vec4 * __ptr32 __uptr )(&p->rel)));
            }
            Vec3_Add(((Vec4 * __ptr32 __uptr )(&p->axis)), ((Vec4 * __ptr32 __uptr )(&p->axis)), ((Vec4 * __ptr32 __uptr )(&p->accel)));
            Vec3_Normalize(((Vec4 * __ptr32 __uptr )(&p->axis)), ((Vec4 * __ptr32 __uptr )(&p->axis)));
            if ((w->flags & 0x40) && !(p->flags & 0x100)) {
                Vec4_Copy(((Vec4 * __ptr32 __uptr )(&p->rel)), ((Vec4 * __ptr32 __uptr )(&w2->arg.pos)));
                p->flags |= 0x100;
            }
            if (w->flags & 0x20) {
                k = p->animT / w->animFrames;
                s = p->animT + 0x800000p-23f;
                frame = w->frames * k;
                p->u0 = (frame % def->cols) * w->du;
                p->u1 = p->u0 + w->du;
                p->v0 = (frame / def->cols) * w->dv;
                p->v1 = p->v0 + w->dv;
                p->animT = s;
                if (s >= w->animFrames) {
                    p->animT = s - w->animFrames;
                }
            }
            if (w->flags & 0x200) {
                Vec4_Scale(((Vec4 * __ptr32 __uptr )(&p->color)), ((Vec4 * __ptr32 __uptr )(&p->colorDelta)), t);
                Vec4_Add(((Vec4 * __ptr32 __uptr )(&p->color)), ((Vec4 * __ptr32 __uptr )(&p->color)), ((Vec4 * __ptr32 __uptr )(&p->colorStart)));
            } else {
                Vec4_Copy(((Vec4 * __ptr32 __uptr )(&p->color)), ((Vec4 * __ptr32 __uptr )(&p->colorStart)));
            }
            Vec4_Clamp(((Vec4 * __ptr32 __uptr )(&p->color)), ((Vec4 * __ptr32 __uptr )(&p->color)), 0x0p0f, 0xff0000p-16f);
            if (!(p->flags & 0x002)) {
                k = p->fadeInT / p->fadeIn;
                p->fadeInT += 0x800000p-23f;
                if (p->fadeInT >= p->fadeIn) {
                    p->flags |= 0x002;
                } else {
                    p->color.w *= k;
                }
            }
            if (p->age >= p->fadeOutAt) {
                if (!(p->flags & 0x004)) {
                    k = p->fadeOutT / p->fadeOut;
                    p->fadeOutT -= 0x800000p-23f;
                    if (p->fadeOutT <= 0x0p0f) {
                        p->color.w = 0x0p0f;
                        p->flags |= 0x004;
                    } else {
                        p->color.w *= k;
                    }
                } else {
                    p->color.w = 0x0p0f;
                }
            }
            if (def->flags & 0x20) {
                if (cur->pulseTime > 0x0p0f) {
                    k = p->colorPulseT / cur->pulseTime;
                    s = cur->pulseLo[0] + cur->pulseRange[0] * k;
                    p->color.x *= s;
                    s = cur->pulseLo[1] + cur->pulseRange[1] * k;
                    p->color.y *= s;
                    s = cur->pulseLo[2] + cur->pulseRange[2] * k;
                    p->color.z *= s;
                    if (!(p->flags & 0x040)) {
                        p->colorPulseT += 0x800000p-23f;
                        if (p->colorPulseT >= cur->pulseTime) {
                            p->colorPulseT = cur->pulseTime;
                            p->flags |= 0x040;
                        }
                    } else {
                        p->colorPulseT -= 0x800000p-23f;
                        if (p->colorPulseT <= 0x0p0f) {
                            p->colorPulseT = 0x0p0f;
                            p->flags &= ~0x040;
                        }
                    }
                }
            }
            if (p->color.w <= 0x0p0f || p->width <= 0x0p0f || p->height <= 0x0p0f) {
                p->flags &= ~0x400;
            } else {
                p->flags |= 0x400;
                switch (def->shape) {
                case 0:
                    p->width *= 0x800000p-24f;
                    if (def->centred == 1) {
                        p->height *= 0x800000p-24f;
                    }
                    break;
                case 1:
                case 2:
                    p->width *= 0x800000p-24f;
                    p->height *= 0x800000p-24f;
                    if (!(def->flags & 2)) {
                        p->width *= 0x800000p-19f;
                        p->height *= 0x800000p-19f;
                    }
                    break;
                }
            }
            p->age += 0x800000p-23f;
            link = &p->next;
        } else {
            EftPtcl_UnlinkPtcl(w, p);
            p->flags = 0;
            link = &p->next;
            w->count -= 1;
        }
        next = *link;
        p = next;
    } while (next != 0);
}
# 764 "/src/src/battle/eft_u_b.c"
# 1 "include/battle/eft_v_ext.h" 1
# 10 "include/battle/eft_v_ext.h"
# 1 "include/battle/eft_v.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/eft_v.h" 2
# 27 "include/battle/eft_v.h"
typedef union EftVVec {
    struct {
                  f32 x;
                  f32 y;
                  f32 z;
                  f32 w;
    };
    f32 v[4];
} __attribute__((aligned(16))) EftVVec;



typedef union EftVVecU {
    struct {
        f32 x;
        f32 y;
        f32 z;
        f32 w;
    };
    f32 v[4];
} EftVVecU;

typedef struct EftVMtx {
    EftVVec row[4];
} EftVMtx;


typedef struct EftVIVec {
               s32 x;
               s32 y;
               s32 z;
               s32 w;
} __attribute__((aligned(16))) EftVIVec;


typedef struct EftVTask {
               u8 unk0[0x28];
               void * __ptr32 __uptr * __ptr32 __uptr cls;
               u8 unk2C[0xC];
               void * __ptr32 __uptr work;
} EftVTask;


typedef struct EftVView {
                u8 unk0[0x140];
                EftVMtx world2screen;
                u8 unk180[0xA0];
                EftVVec pos;
} EftVView;


typedef struct EftVTex {
               u64 tex0;
               u64 unk8;
} EftVTex;



typedef struct EftVXyzf {
    u64 x : 16;
    u64 y : 16;
    u64 z : 24;
    u64 f : 8;
} EftVXyzf;

typedef struct EftVRgbaq {
    u8 r, g, b, a;
    f32 q;
} EftVRgbaq;

typedef struct EftVSt {
    f32 s, t;
} EftVSt;



typedef struct EftVStripPkt {
               u32 dmaTag;
               struct EftVStripPkt * __ptr32 __uptr next;
               u32 vif0;
               u32 vif1;
               u64 gifTag;
               u64 regs;
               u64 prim;
               u64 tex0;
               EftVRgbaq rgbaq0;
               EftVSt st0;
               EftVXyzf xyz0;
               EftVRgbaq rgbaq1;
               EftVSt st1;
               EftVXyzf xyz1;
               EftVRgbaq rgbaq2;
               EftVSt st2;
               EftVXyzf xyz2;
               EftVRgbaq rgbaq3;
               EftVSt st3;
               EftVXyzf xyz3;
} EftVStripPkt;


typedef struct EftVVert {
               EftVVec pos;
               EftVVec uv;
               EftVVec color;
} EftVVert;





typedef struct EftPtclDef {
                s32 flags;

                u8 unk4;
                u8 shape;
                u8 flip;
                u8 centred;
                u8 unk8[2];
                u8 layer;
                u8 unkB[3];
                u8 cols;
                u8 rows;
                f32 animTime;
                f32 keyTime;
                f32 keySplit;
                u8 unk1C[0x264];
                f32 angX, angXRange;
                f32 spinX, spinXRange;
                f32 angY, angYRange;
                f32 spinY, spinYRange;
                f32 angZ, angZRange;
                f32 spinZ, spinZRange;
} EftPtclDef;


typedef struct EftPtclArg {
               EftVVec pos;
               EftVVec dir;
               s32 objId;
               s32 unk24;
               f32 life;
               f32 size;
               void * __ptr32 __uptr res;
               EftPtclDef * __ptr32 __uptr def;
               void * __ptr32 __uptr unk38;
               s32 pad3C;
} EftPtclArg;


typedef struct EftPtclCur {
               u8 unk0[0x5C];
               f32 count;
               f32 countRange;
               f32 interval;
               u8 unk68[0x90];
               f32 roll;
               f32 rollRange;
                u8 unk100[0x30];
} EftPtclCur;


typedef struct EftPtcl {
                EftVVec unk0;
                EftVVec unk10;
                EftVVec unk20;
                EftVVec pos;
                EftVVec axis;
                u8 unk50[0x10];
                f32 u0;
                f32 u1;
                f32 v0;
                f32 v1;
                EftVVec color;
                u8 unk80[0x20];
                s32 flags;
                u8 unkA4[0x34];
                f32 width;
                u8 unkDC[0xC];
                f32 height;
                u8 unkEC[0xC];
                f32 rot;
                u8 unkFC[0x20];
                struct EftPtcl * __ptr32 __uptr next;
                u8 unk120[0x10];
} EftPtcl;
# 228 "include/battle/eft_v.h"
typedef struct EftPtclWork {
                EftPtclArg arg;
                EftPtclCur cur;
                EftVMtx mtx;
                EftVVec ang;
                EftVVec spin;
                EftPtcl * __ptr32 __uptr head;
                EftPtcl * __ptr32 __uptr tail;
                s32 flags;
                s16 count;
                u8 type;
                u8 unk1DF;
                s32 frames;
                f32 du;
                f32 dv;
                f32 unk1EC;
                f32 animFrames;
                f32 life;
                f32 emitTimer;
                f32 startDelay;
                f32 stopDelay;
                f32 linger;
                f32 lingerInit;
                f32 keyTime;
                f32 keyDur;
                f32 keySplit;
                f32 unk218;
                f32 pitch;
                f32 yaw;
                f32 roll;
                u8 unk228[0x20];
                u64 tex0;
} EftPtclWork;


typedef struct EftPtclMgr {
               EftVMtx identity;
               EftPtcl * __ptr32 __uptr pool;
               s32 unk44;
               s32 used;
               s32 unk4C;
} EftPtclMgr;




typedef struct EftVGroupDef {
               u8 unk0;
               u8 count;
} EftVGroupDef;

typedef struct EftVGroup {
               EftVGroupDef * __ptr32 __uptr def;
               u8 unk4[0xC];
} EftVGroup;

typedef struct EftVSet {
                u32 * __ptr32 __uptr mask;
                s32 unk4[2];
                EftVGroup grp[19];
                u8 unk13C[0x1E4];
} EftVSet;

typedef struct EftVState {
    u8 unk0[0x2CC];
} EftVState;

typedef struct EftVNodes {
    u8 unk0[0x250];
} EftVNodes;


typedef struct EftImpactArg {
               EftVVec pos;
               EftVVec dir;
               s32 id;
               s32 objId;
               s32 unk28;
               s32 unk2C;
} EftImpactArg;


typedef struct EftImpactInit {
               s32 group;
               f32 scale;
               f32 rise;
               s32 padC;
               EftImpactArg arg;
} EftImpactInit;
# 326 "include/battle/eft_v.h"
typedef struct EftImpactWork {
                EftVVec dir;
                EftVVec pos;
                EftVSet * __ptr32 __uptr set;
                EftVState state;
                EftVNodes nodes;
                s32 flags;
                u8 mask;
                u8 group;
                u8 id;
                u8 objId;
                f32 scale;
                f32 rise;
                f32 time;
                f32 endFrames;
                u8 unk558[8];
} EftImpactWork;





typedef struct EftImpactMgr {
                 s32 count[2];
                 EftVSet hit[6];
                 EftVSet blast[8];
} EftImpactMgr;



typedef struct EftLinkPair {
    f32 a, b;
} EftLinkPair;


typedef struct EftLinkDef {
                f32 rotX[3];
                f32 rotXRange[3];
                f32 rotZ[3];
                f32 rotZRange[3];
                f32 dirAng[3];
                f32 dirAngRange[3];
                f32 spin[3];
                f32 spinRange[3];
                f32 twist[3];
                f32 ofsX[3];
                f32 ofsY[3];
                f32 unk84[3];
                f32 unk90[3];
                f32 dist[3];
                f32 distRange[3];
                f32 distBase[3];
                f32 size[3][3];
                f32 sizeRange[3][3];
                f32 life[3];
                f32 lifeRange[3];
                f32 wait[3];
                f32 waitRange[3];
                f32 pulse[3][2];
                f32 pulseTime[3];
                f32 keyTime;
                f32 keySplit;
                u8 unk164[0xC];
                f32 growSplit;
                f32 growTime;
                f32 spacing[3];
                f32 scale[3];
                f32 scaleRange[3];
                u8 cols;
                u8 rows;
                u8 unk19E;
                u8 layer;
                s32 flags;
} EftLinkDef;


typedef struct EftLinkDef2 {
                EftVVec col0[3];
                EftVVec col0Range[3];
                EftVVec col1[3];
                EftVVec col1Range[3];
                f32 mulR[3][2];
                f32 mulG[3][2];
                f32 mulB[3][2];
                f32 mulTime[3];
                f32 fade0[3];
                f32 fade1[3];
} EftLinkDef2;


typedef struct EftLinkArg {
               EftLinkDef * __ptr32 __uptr def;
               EftLinkDef2 * __ptr32 __uptr def2;
               EftVTex * __ptr32 __uptr tex;
               s32 padC;
               EftVVec pos;
               EftVVec pos2;
               f32 size;
               f32 life;
               s32 frame;
               s32 unk3C;
               s32 objId;
               s32 pad44[3];
} EftLinkArg;


typedef struct EftLinkNode {
                u8 unk0[0x40];
                EftVVec unk40;
                EftVVec offset;
                EftVVec pos;
                u8 unk70[0x10];
                EftVVec color;
                u8 unk90[0x20];
                EftVVec uv0;
                EftVVec uv1;
                f32 unkD0;
                f32 rot;
                f32 twist;
                f32 unkDC;
                f32 size;
                u8 unkE4[0x18];
                f32 unkFC;
                u8 unk100[0x40];
                s32 flags;
                struct EftLinkNode * __ptr32 __uptr next;
                u8 unk148[8];
} EftLinkNode;


typedef struct EftLinkAnim {
    f32 cur, delta;
} EftLinkAnim;
# 474 "include/battle/eft_v.h"
typedef struct EftLinkWork {
                u8 unk0[0x30];
                EftLinkArg arg;
                EftVVec vec[4][2];
                EftLinkPair pair[3][2];
                EftLinkAnim val4[3];
                EftLinkAnim val[16];
                f32 vecA[2][3];
                f32 vecB[2][3];
                EftLinkAnim val2[4];
                EftLinkPair pair2[2];
                EftLinkAnim val3;
                f32 keyDur;
                f32 keySplit;
                u8 unk238[8];
                EftVVec dir;
                f32 time;
                f32 frames;
                f32 delay;
                f32 stopDelay;
                f32 fade;
                f32 fadeMax;
                f32 uv[16][4];
                f32 growTime;
                f32 growDur;
                f32 scale;
                f32 scaleStep[2];
                f32 spacing;
                f32 spacingStep[2];
                f32 pitch;
                f32 yaw;
                s32 type;
                s32 unk394;
                s32 flags;
                EftLinkNode * __ptr32 __uptr head;
                EftLinkNode * __ptr32 __uptr tail;
                u8 unk3A4[0xC];
} EftLinkWork;




typedef struct EftLinkMgr {
                  void * __ptr32 __uptr list;
                  u8 unk4[0x1C];
                  EftLinkNode node[200];
                  EftVMtx identity;
} EftLinkMgr;

void EftPtcl_Emit(EftPtclWork *w, EftPtclWork *w2);
void EftPtcl_DrawSquares(EftPtclWork *w, EftPtclWork *w2);
void EftPtcl_DrawSprites(EftPtclWork *w, EftPtclWork *w2);
void EftPtcl_DrawAxisQuads(EftPtclWork *w, EftPtclWork *w2);
void EftPtcl_DrawAxisPolys(EftPtclWork *w, EftPtclWork *w2);
void EftPtcl_Init(EftVTask *task, EftPtclArg *arg);
void EftPtcl_Term(EftVTask *task);
void EftPtcl_Update(EftVTask *task);
void EftPtcl_PostUpdate(EftVTask *task);
void EftPtcl_Reset(EftVTask *task);
void EftPtcl_Draw(EftVTask *task);
void EftPtclMgr_Init(EftVTask *task);
void EftPtclMgr_Term(EftVTask *task);
void EftPtclMgr_Update(EftVTask *task);
void EftPtclMgr_Reset(EftVTask *task);
EftVTask *EftPtcl_Create(EftPtclArg *arg);
s32 EftPtcl_Stop(EftVTask *task);
s32 EftPtcl_Kill(EftVTask *task);
s32 EftPtcl_IsAlive(EftVTask *task);
s32 EftPtcl_SetPos(EftVTask *task, EftVVec *pos);
s32 EftPtcl_Warp(EftVTask *task, EftVVec *pos);
s32 EftPtcl_SetDir(EftVTask *task, EftVVec *dir);
s32 EftPtcl_SetSize(EftVTask *task, f32 size);
s32 EftPtcl_SetStartDelay(EftVTask *task, f32 frames);
s32 EftPtcl_SetStopDelay(EftVTask *task, f32 frames);
s32 EftPtcl_SetLinger(EftVTask *task, f32 frames);
s32 EftPtcl_SetTexture(EftVTask *task, void *res, s32 a, s32 b);
s32 EftPtcl_SetFront(EftVTask *task);
s32 EftPtcl_SetFlag40(EftVTask *task, s32 on);
s32 EftPtcl_SetFlag80(EftVTask *task, s32 on);
s32 EftPtcl_SetType(EftVTask *task, s32 type);

void EftImpact_SpawnParts(s32 objId, EftVTask *task, EftVSet *set);
EftVSet *EftImpact_GetSet(s32 group, u32 id);
u8 EftImpact_GetNodeMask(s32 group, s32 id);
void EftImpact_Init(EftVTask *task, EftImpactInit *init);
void EftImpact_Term(EftVTask *task);
void EftImpact_Update(EftVTask *task);
void EftImpact_PostUpdate(EftVTask *task);
void EftImpact_Reset(EftVTask *task);
void EftImpact_Draw(EftVTask *task);
void EftImpactMgr_Init(EftVTask *task);
void EftImpactMgr_Term(EftVTask *task);
void EftImpactMgr_Update(EftVTask *task);
void EftImpactMgr_Reset(EftVTask *task);
s32 EftImpact_SpawnHit(EftImpactArg *arg);
s32 EftImpact_SpawnHitScaled(EftImpactArg *arg, f32 scale);
s32 EftImpact_SpawnBlast(EftImpactArg *arg, f32 scale, f32 rise);

void EftLinkMgr_Init(EftVTask *task);
void EftLinkMgr_Update(EftVTask *task);
void EftLinkMgr_Reset(EftVTask *task);
void EftLinkMgr_Term(EftVTask *task);
void EftLink_Init(EftVTask *task, EftLinkArg *arg);
void EftLink_Update(EftVTask *task);
void EftLink_PostUpdate(EftVTask *task);
void EftLink_Draw(EftVTask *task);
void EftLink_Reset(EftVTask *task);
void EftLink_Term(EftVTask *task);
void EftLink_Place(EftLinkWork *w);
void EftLink_InitGrow(EftLinkWork *w);
void EftLink_UpdateGrow(EftLinkWork *w);
void EftLink_InitKeys(EftLinkWork *w);
void EftLink_UpdateKeys(EftLinkWork *w);
# 11 "include/battle/eft_v_ext.h" 2

# 1 "include/sys/gfx_ot.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/gfx_ot.h" 2
# 19 "include/sys/gfx_ot.h"
typedef struct OtPrim {
               u16 qwc;
               u16 tagId;
               struct OtPrim * __ptr32 __uptr next;
               u32 vif[2];
} OtPrim;


typedef struct OtEntry {
               OtPrim * __ptr32 __uptr head;
               OtPrim * __ptr32 __uptr tail;
} OtEntry;


typedef struct OtSlot {
               OtEntry layer[2];
} OtSlot;


typedef struct Ot {
               OtSlot * __ptr32 __uptr slots[3];
               s32 unkC;
               u64 alpha1[2];
               u64 alpha2[2];
               void * __ptr32 __uptr headBuf[2];
               void * __ptr32 __uptr buf;
               s32 cur;
               s32 bufSize;
               s32 unk44;
} Ot;

extern Ot * __ptr32 __uptr gOt;
extern OtPrim * __ptr32 __uptr gOtHead;
extern OtPrim * __ptr32 __uptr gOtTail;
extern u32 * __ptr32 __uptr gOtCur;
extern OtSlot * __ptr32 __uptr gOtFirst;
extern OtSlot * __ptr32 __uptr gOtZ;
extern OtSlot * __ptr32 __uptr gOtLast;

void Ot_Init(void);
void Ot_Term(void);
void Ot_SetDefaultAlpha(void);
void Ot_ResetCursor(void);
s32 Ot_Reset(void);
s32 Ot_ResetEntries(OtEntry *entry, s32 count);
void Ot_SetLayerAlpha(s32 layer, u64 *alpha);
void Ot_Add(OtPrim *prim, OtEntry *entry);
void Ot_AddChain(OtPrim *first, OtPrim *last, OtEntry *entry);
void Ot_Link(OtEntry *entry, s32 count);
s32 Ot_Draw(void);
s32 Ot_Send(void);
void Ot_AddEnv(s32 test);
void Ot_AddRestoreEnv(void);
s32 Ot_Stub102C60(void);
s32 Ot_Stub102C68(void);
s32 Ot_GetCapacity(void);
void Ot_SetBuffer(void *buf, s32 size);
void Ot_InitLayers(void);
void Ot_FreeLayers(void);
OtPrim *Ot_NewHead(s32 layer);
void Ot_BuildHeads(s32 layer);
s32 Ot_Align64(s32 size);
# 13 "include/battle/eft_v_ext.h" 2

extern EftVView * __ptr32 __uptr gBtlCamView;
extern EftPtclMgr * __ptr32 __uptr gEftPtcl__p2;
extern void * __ptr32 __uptr gEftPtclList;
extern void * __ptr32 __uptr gEftPtclClass[6];
extern EftImpactMgr * __ptr32 __uptr gEftImpact;
extern void * __ptr32 __uptr gEftImpactList;
extern void * __ptr32 __uptr gEftImpactClass[6];
extern EftLinkMgr * __ptr32 __uptr gEftLink;

extern void *memset(void *dst, s32 c, u32 n);
extern s32 Port_Rand(void);
extern f32 Port_atan2f(f32 y, f32 x);
extern f32 Port_asinf(f32 x);
extern f32 Mathf_Asin(f32 x);
extern f32 Rand_FloatRange(f32 a, f32 b);
extern void Vec4_Set__p2(EftVVec *dst, f32 x, f32 y, f32 z, f32 w);
extern void Vec4_Copy__p2(EftVVec *dst, EftVVec *src);
extern void Vec4_Add__p2(EftVVec *dst, EftVVec *a, EftVVec *b);
extern void Vec4_Sub__p2(EftVVec *dst, EftVVec *a, EftVVec *b);
extern void Vec4_Scale__p2(EftVVec *dst, EftVVec *src, f32 s);
extern void Vec3_Add__p2(EftVVec *dst, EftVVec *a, EftVVec *b);
extern void Vec3_Sub__p2(EftVVec *dst, EftVVec *a, EftVVec *b);
extern void Vec3_Scale__p2(EftVVec *dst, EftVVec *src, f32 s);
extern void Vec3_Cross(EftVVec *dst, EftVVec *a, EftVVec *b);
extern void Vec3_Normalize__p2(EftVVec *dst, EftVVec *src);
extern f32 Vec3_Length(EftVVec *v);
extern void Mtx_StoreIdentity(EftVMtx *m);
extern void Mtx_MulVec4__p2(EftVVec *dst, EftVMtx *m, EftVVec *src);
extern void Mtx_Copy(EftVMtx *dst, EftVMtx *src);
extern void func_00120398__p2(EftVMtx *dst, EftVMtx *src, f32 angle);
extern void func_00120428__p2(EftVMtx *dst, EftVMtx *src, f32 angle);
extern void Vu0Cur_Push(void);
extern void Vu0Cur_Pop(void);
extern void Vu0Cur_LoadMtx(EftVMtx *m);
extern s32 Vu0Cur_ProjectPoints(EftVIVec *out, EftVVec *pos, s32 count);
extern void ClipVtx_Set(EftVVert *out, EftVVec *pos, EftVVec *uv, EftVVec *color);
extern void Vec3_Copy(EftVVec *dst, EftVVec *src);
extern void Vec4_ToInt(EftVIVec *dst, EftVVec *src);
extern void Vec3_Clamp(EftVVec *dst, EftVVec *src, f32 lo, f32 hi);
extern void func_001225D0__p2(EftVVec *dst, EftVVec *dir, EftVVec *base, f32 s);
extern f32 EftMath_WrapAngle(f32 angle);
extern void EftPrim_DrawQuadDepth(EftVVec *pos, EftVVec *color, s32 layer, s32 front, u64 tex0, f32 w, f32 h, f32 u0,
                                  f32 v0, f32 u1, f32 v1, f32 rot);
extern void EftGfx_DrawSprite(EftVVec *pos, EftVVec *color, f32 w, f32 h, f32 u0, f32 v0, f32 u1, f32 v1,
                              f32 rot, s32 layer, s32 front, u64 tex0);
extern void EftGfx_DrawPolyScaledZ(EftVVert *verts, s32 layer, s32 arg2, s32 arg3, s32 front, s32 flip, u64 tex0,
                                   f32 zScale);
extern s32 BtlPool_GetCurrent(void);
extern void *BtlPool_Alloc(s32 slot, s32 size);
extern void BtlPool_Free(s32 slot, void *p);
extern void *BtlTask_CreateChildList(EftVTask *task, s32 count, s32 workSize);
extern EftVTask *BtlTaskList_AddTail(void *list, void *cls, void *arg);
extern void BtlTask_SetDead(EftVTask *task);
extern s32 BtlScene_IsEffectStopped(s32 objId, s32 kind);
extern s32 BtlScene_IsEffectHidden(s32 objId, s32 kind);
extern s32 BtlScene_IsCharInView(s32 objId);
extern s32 BtlScene_IsTimeStopped(void);
extern f32 BtlScene_GetCharScale(s32 objId);


extern void EftPtcl_PickTexture__p2(EftPtclWork *w, void *res, s32 a, s32 b);
extern void EftPtcl_UploadTexture__p2(EftPtclWork *w, EftPtclWork *w2);
extern void EftPtcl_SetKey__p2(EftPtclCur *cur, EftPtclWork *w, s32 key);
extern void EftPtcl_BlendKeys__p2(EftPtclWork *w);
extern void EftPtcl_FreePtcls__p2(EftPtclWork *w);
extern void EftPtcl_Spawn__p2(EftPtclWork *w, EftPtclWork *w2, s32 count);
extern void EftPtcl_StepPtcls__p2(EftPtclWork *w, EftPtclWork *w2);


extern void EftEmit_LoadSet(void *owner, EftVSet *set, void *head, s32 *base, s32 common, s32 idx);
extern void EftEmit_FreeSet(EftVSet *set);
extern void EftEmit_BeginFrame(EftVSet *set);
extern s32 EftEmit_GetEndFrames(EftVSet *set);
extern void EftEmit_InitState(EftVSet *set, EftVState *st);
extern void EftEmit_TermState(EftVSet *set, EftVState *st);
extern s32 EftEmit_GetFlagsFromMask(EftVSet *set, EftVState *st, s32 objId, s32 type, s32 idx, s32 ending, s32 kill,
                                    s32 mask);
extern void EftEmit_Spawn(EftVSet *set, EftVState *state, EftVNodes *nodes, EftVVec *pos, EftVVec *dir, s32 objId,
                          s32 node, s32 arg7, s32 type, s32 idx, s32 flags, f32 scale);
extern void EftEmit_KillAll(EftVSet *set, EftVState *state);
extern s32 EftEmit_UpdateAlive(EftVSet *set, EftVState *state);
extern void EftEmit_SetNode(EftVNodes *nodes, s32 slot, s32 node, EftVVec *pos);
extern void EftEmit_SetNodePos(EftVNodes *nodes, s32 slot, EftVVec *pos);



extern void EftLink_DrawQuad(EftLinkNode *n, EftVVec uv0, EftVVec uv1, EftVVec color, s32 layer, s32 frame, s32 front, EftVTex *tex);






extern void EftLink_DrawQuadClipped(EftLinkNode *n, EftVVec uv0, EftVVec uv1, EftVVec color, s32 layer, s32 frame, s32 front, EftVTex *tex);





extern void EftLink_SetKey(EftLinkWork *w, s32 key);
extern void EftLink_SelectTex(EftLinkWork *w, EftVTex *tex, s32 frame, s32 arg3);
extern void EftLink_BuildTex(EftLinkWork *w);

extern EftLinkNode *EftLink_NewNode(EftLinkWork *w, EftVVec pos, f32 index);




extern void EftLink_InitNode(EftLinkNode *n, EftLinkWork *w);
extern void EftLink_StepNodes(EftLinkWork *w, f32 fade);
extern void EftLink_UnlinkNode(EftLinkNode * __ptr32 __uptr *head, EftLinkNode * __ptr32 __uptr *tail, EftLinkNode *n);

extern void EftLink_DrawBillboardClipped(EftVVec *pos, f32 w, f32 h, EftVVec *color, EftVVec *unk, f32 u0, f32 v0, f32 u1, f32 v1, f32 rot, s32 layer, s32 front, u64 tex0, f32 zScale);






extern void EftLink_DrawBillboard(EftVVec *pos, f32 sx, f32 sy, EftVVec *color, s32 w, s32 h, f32 u0, f32 v0, f32 u1, f32 v1, f32 rot, s32 layer, s32 front, u64 tex0);
# 765 "/src/src/battle/eft_u_b.c" 2
# 823 "/src/src/battle/eft_u_b.c"
void EftPtcl_Emit(EftPtclWork *w, EftPtclWork *w2) {
    EftPtclCur * __ptr32 __uptr cur = &w->cur;
    s32 n = 0;

    while (w->emitTimer <= 0x0p0f) {
        s32 free = 500 - (*(EftPtclMgr * __ptr32 __uptr * __ptr32 __uptr )&gEftPtcl)->used;
        s32 any = 0;

        if (free > 0) {
            n = cur->count;
            if (cur->countRange > 0x0p0f) {
                n = n + cur->countRange * ((f32)Port_Rand() / 0xffffffp7f);
            }
            any = 1;
            if (free < n) {
                n = free;
            }
        }
        if (any) {
            ((__typeof__(*(((void (* __ptr32 __uptr )(EftPtclWork *w, EftPtclWork *w2, s32 count))EftPtcl_Spawn))) *)(((void (* __ptr32 __uptr )(EftPtclWork *w, EftPtclWork *w2, s32 count))EftPtcl_Spawn)))(w, w2, n);
        }
        w->emitTimer += cur->interval;
        if (!any) {
            break;
        }
    }
}


void EftPtcl_DrawSquares(EftPtclWork *w, EftPtclWork *w2) {
    EftPtclDef * __ptr32 __uptr def = w2->arg.def;
    EftPtcl * __ptr32 __uptr * __ptr32 __uptr list = &w->head;
    EftPtcl * __ptr32 __uptr p;

    if (def->flags & 2) {
        for (p = *list; p != 0; p = p->next) {
            if (p->flags & 0x400) {
                EftPrim_DrawQuadDepth(&p->pos, &p->color, def->layer, (w->flags >> 4) & 1, w->tex0, p->height,
                                      p->height, p->u0, p->v0, p->u1, p->v1, p->rot);
            }
        }
    } else {
        while (*list != 0) {
            p = *list;
            if (p->flags & 0x400) {
                EftGfx_DrawSprite(&p->pos, &p->color, p->height, p->height, p->u0, p->v0, p->u1,
                                  p->v1, p->rot, def->layer, (w->flags >> 4) & 1, w->tex0);
            }
            list = &p->next;
        }
    }
}


void EftPtcl_DrawSprites(EftPtclWork *w, EftPtclWork *w2) {
    EftPtclDef * __ptr32 __uptr def = w2->arg.def;
    EftPtcl * __ptr32 __uptr * __ptr32 __uptr list = &w->head;
    EftPtcl * __ptr32 __uptr p;

    if (def->flags & 2) {
        for (p = *list; p != 0; p = p->next) {
            if (p->flags & 0x400) {
                EftPrim_DrawQuadDepth(&p->pos, &p->color, def->layer, (w->flags >> 4) & 1, w->tex0, p->width,
                                      p->height, p->u0, p->v0, p->u1, p->v1, p->rot);
            }
        }
    } else {
        while (*list != 0) {
            p = *list;
            if (p->flags & 0x400) {
                EftGfx_DrawSprite(&p->pos, &p->color, p->width, p->height, p->u0, p->v0, p->u1,
                                  p->v1, p->rot, def->layer, (w->flags >> 4) & 1, w->tex0);
            }
            list = &p->next;
        }
    }
}
# 915 "/src/src/battle/eft_u_b.c"
extern u32 * __ptr32 __uptr volatile gOtCurRead __asm__("gOtCur");
void EftPtcl_DrawAxisQuads(EftPtclWork *w, EftPtclWork *w2) {
    EftVVec quad[4];
    EftVVec cam;
    EftVVec side;
    EftVVec uv[4];
    EftVVec st[4];
    EftVVec half;
    EftVVec len;
    EftVIVec scr[4];
    EftVIVec col;
    EftPtclDef * __ptr32 __uptr def = w2->arg.def;
    EftPtcl * __ptr32 __uptr * __ptr32 __uptr link;
    EftPtcl * __ptr32 __uptr p;
    EftVStripPkt * __ptr32 __uptr pkt;
    OtEntry * __ptr32 __uptr e;
    s32 i;
    s32 z;
    s32 layer;

    ((__typeof__(*(((void (* __ptr32 __uptr )(EftVVec *dst, EftVVec *src))Vec4_Copy))) *)(((void (* __ptr32 __uptr )(EftVVec *dst, EftVVec *src))Vec4_Copy)))(&cam, &gBtlCamView->pos);
    for (i = 0; i < 4; i++) {
        s32 o = i * sizeof(EftVVec);

        (*(f32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )(&uv[0].z) + (o))) = 0x800000p-23f;
        (*(f32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )(&uv[0].w) + (o))) = 0x0p0f;
        ((__typeof__(*(((void (* __ptr32 __uptr )(EftVVec *dst, f32 x, f32 y, f32 z, f32 w))Vec4_Set))) *)(((void (* __ptr32 __uptr )(EftVVec *dst, f32 x, f32 y, f32 z, f32 w))Vec4_Set)))(&quad[i], 0x0p0f, 0x0p0f, 0x0p0f, 0x800000p-23f);
    }
    link = &w->head;
    while (*link != 0) {
        p = *link;
        if (p->flags & 0x400) {
            ((__typeof__(*(((void (* __ptr32 __uptr )(EftVVec *dst, EftVVec *a, EftVVec *b))Vec3_Sub))) *)(((void (* __ptr32 __uptr )(EftVVec *dst, EftVVec *a, EftVVec *b))Vec3_Sub)))(&side, &p->pos, &cam);
            Vec3_Cross(&side, &p->axis, &side);
            ((__typeof__(*(((void (* __ptr32 __uptr )(EftVVec *dst, EftVVec *src))Vec3_Normalize))) *)(((void (* __ptr32 __uptr )(EftVVec *dst, EftVVec *src))Vec3_Normalize)))(&side, &side);
            ((__typeof__(*(((void (* __ptr32 __uptr )(EftVVec *dst, EftVVec *src, f32 s))Vec3_Scale))) *)(((void (* __ptr32 __uptr )(EftVVec *dst, EftVVec *src, f32 s))Vec3_Scale)))(&half, &side, p->width);
            if (def->flags & 0x80) {
                ((__typeof__(*(((void (* __ptr32 __uptr )(EftVVec *dst, EftVVec *a, EftVVec *b))Vec3_Add))) *)(((void (* __ptr32 __uptr )(EftVVec *dst, EftVVec *a, EftVVec *b))Vec3_Add)))(&quad[0], &p->pos, &half);
                ((__typeof__(*(((void (* __ptr32 __uptr )(EftVVec *dst, EftVVec *a, EftVVec *b))Vec3_Sub))) *)(((void (* __ptr32 __uptr )(EftVVec *dst, EftVVec *a, EftVVec *b))Vec3_Sub)))(&quad[1], &p->pos, &half);
                ((__typeof__(*(((void (* __ptr32 __uptr )(EftVVec *dst, EftVVec *src, f32 s))Vec3_Scale))) *)(((void (* __ptr32 __uptr )(EftVVec *dst, EftVVec *src, f32 s))Vec3_Scale)))(&len, &p->axis, p->height);
                if (def->centred == 0) {
                    ((__typeof__(*(((void (* __ptr32 __uptr )(EftVVec *dst, EftVVec *a, EftVVec *b))Vec3_Add))) *)(((void (* __ptr32 __uptr )(EftVVec *dst, EftVVec *a, EftVVec *b))Vec3_Add)))(&quad[2], &quad[0], &len);
                    ((__typeof__(*(((void (* __ptr32 __uptr )(EftVVec *dst, EftVVec *a, EftVVec *b))Vec3_Add))) *)(((void (* __ptr32 __uptr )(EftVVec *dst, EftVVec *a, EftVVec *b))Vec3_Add)))(&quad[3], &quad[1], &len);
                } else {
                    ((__typeof__(*(((void (* __ptr32 __uptr )(EftVVec *dst, EftVVec *a, EftVVec *b))Vec3_Add))) *)(((void (* __ptr32 __uptr )(EftVVec *dst, EftVVec *a, EftVVec *b))Vec3_Add)))(&quad[2], &quad[0], &len);
                    ((__typeof__(*(((void (* __ptr32 __uptr )(EftVVec *dst, EftVVec *a, EftVVec *b))Vec3_Add))) *)(((void (* __ptr32 __uptr )(EftVVec *dst, EftVVec *a, EftVVec *b))Vec3_Add)))(&quad[3], &quad[1], &len);
                    ((__typeof__(*(((void (* __ptr32 __uptr )(EftVVec *dst, EftVVec *a, EftVVec *b))Vec3_Sub))) *)(((void (* __ptr32 __uptr )(EftVVec *dst, EftVVec *a, EftVVec *b))Vec3_Sub)))(&quad[0], &quad[0], &len);
                    ((__typeof__(*(((void (* __ptr32 __uptr )(EftVVec *dst, EftVVec *a, EftVVec *b))Vec3_Sub))) *)(((void (* __ptr32 __uptr )(EftVVec *dst, EftVVec *a, EftVVec *b))Vec3_Sub)))(&quad[1], &quad[1], &len);
                }
            } else {
                ((__typeof__(*(((void (* __ptr32 __uptr )(EftVVec *dst, EftVVec *a, EftVVec *b))Vec3_Add))) *)(((void (* __ptr32 __uptr )(EftVVec *dst, EftVVec *a, EftVVec *b))Vec3_Add)))(&quad[2], &p->pos, &half);
                ((__typeof__(*(((void (* __ptr32 __uptr )(EftVVec *dst, EftVVec *a, EftVVec *b))Vec3_Sub))) *)(((void (* __ptr32 __uptr )(EftVVec *dst, EftVVec *a, EftVVec *b))Vec3_Sub)))(&quad[3], &p->pos, &half);
                ((__typeof__(*(((void (* __ptr32 __uptr )(EftVVec *dst, EftVVec *src, f32 s))Vec3_Scale))) *)(((void (* __ptr32 __uptr )(EftVVec *dst, EftVVec *src, f32 s))Vec3_Scale)))(&len, &p->axis, p->height);
                if (def->centred == 0) {
                    ((__typeof__(*(((void (* __ptr32 __uptr )(EftVVec *dst, EftVVec *a, EftVVec *b))Vec3_Add))) *)(((void (* __ptr32 __uptr )(EftVVec *dst, EftVVec *a, EftVVec *b))Vec3_Add)))(&quad[0], &quad[2], &len);
                    ((__typeof__(*(((void (* __ptr32 __uptr )(EftVVec *dst, EftVVec *a, EftVVec *b))Vec3_Add))) *)(((void (* __ptr32 __uptr )(EftVVec *dst, EftVVec *a, EftVVec *b))Vec3_Add)))(&quad[1], &quad[3], &len);
                } else {
                    ((__typeof__(*(((void (* __ptr32 __uptr )(EftVVec *dst, EftVVec *a, EftVVec *b))Vec3_Add))) *)(((void (* __ptr32 __uptr )(EftVVec *dst, EftVVec *a, EftVVec *b))Vec3_Add)))(&quad[0], &quad[2], &len);
                    ((__typeof__(*(((void (* __ptr32 __uptr )(EftVVec *dst, EftVVec *a, EftVVec *b))Vec3_Add))) *)(((void (* __ptr32 __uptr )(EftVVec *dst, EftVVec *a, EftVVec *b))Vec3_Add)))(&quad[1], &quad[3], &len);
                    ((__typeof__(*(((void (* __ptr32 __uptr )(EftVVec *dst, EftVVec *a, EftVVec *b))Vec3_Sub))) *)(((void (* __ptr32 __uptr )(EftVVec *dst, EftVVec *a, EftVVec *b))Vec3_Sub)))(&quad[2], &quad[2], &len);
                    ((__typeof__(*(((void (* __ptr32 __uptr )(EftVVec *dst, EftVVec *a, EftVVec *b))Vec3_Sub))) *)(((void (* __ptr32 __uptr )(EftVVec *dst, EftVVec *a, EftVVec *b))Vec3_Sub)))(&quad[3], &quad[3], &len);
                }
            }
            if (Vu0Cur_ProjectPoints(scr, quad, 4)) {
                pkt = (EftVStripPkt * __ptr32 __uptr )gOtCurRead;
                gOtCur = (u32 * __ptr32 __uptr )(pkt + 1);
                if (pkt == 0) {
                    return;
                }
                if (def->layer < 2) {
                    pkt->prim = 0x5C;
                    pkt->dmaTag = 0x20000008;
                    pkt->vif0 = 0x10000000;
                    pkt->vif1 = 0x50000008;
                    pkt->gifTag = 0xE400000000008001;
                    pkt->regs = 0x42142142142160;
                    pkt->next = 0;
                } else {
                    pkt->prim = 0x25C;
                    pkt->dmaTag = 0x20000008;
                    pkt->vif0 = 0x10000000;
                    pkt->vif1 = 0x50000008;
                    pkt->gifTag = 0xE400000000008001;
                    pkt->regs = 0x42142142142170;
                    pkt->next = 0;
                }
                for (i = 0; i < 4; i++) {
                    s32 o = i * sizeof(EftVVec);
                    f32 q = 0x800000p-23f / *(s32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )&scr[0].w + o);

                    (*(f32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )(&uv[0].x) + (o))) = (i % 2) * w->du + p->u0;
                    (*(f32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )(&uv[0].y) + (o))) = (i / 2) * w->dv + p->v0;
                    ((__typeof__(*(((void (* __ptr32 __uptr )(EftVVec *dst, EftVVec *src, f32 s))Vec3_Scale))) *)(((void (* __ptr32 __uptr )(EftVVec *dst, EftVVec *src, f32 s))Vec3_Scale)))((EftVVec * __ptr32 __uptr )((u8 * __ptr32 __uptr )st + o), (EftVVec * __ptr32 __uptr )((u8 * __ptr32 __uptr )&uv[0].x + o), q);
                }
                Vec4_ToInt(&col, &p->color);
                z = (scr[0].z + scr[1].z + scr[2].z + scr[3].z) >> 10;
                if (w->flags & 0x010) {
                    for (i = 0; i < 4; i++) {
                        s32 o = i * sizeof(EftVIVec);

                        *(s32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )&scr[0].z + o) = 0xFFFFFF;
                    }
                }
                pkt->rgbaq0.r = col.x;
                pkt->rgbaq0.g = col.y;
                pkt->rgbaq0.b = col.z;
                pkt->rgbaq0.a = col.w;
                pkt->rgbaq0.q = st[0].z;
                pkt->rgbaq1.r = col.x;
                pkt->rgbaq1.g = col.y;
                pkt->rgbaq1.b = col.z;
                pkt->rgbaq1.a = col.w;
                pkt->rgbaq1.q = st[1].z;
                pkt->rgbaq2.r = col.x;
                pkt->rgbaq2.g = col.y;
                pkt->rgbaq2.b = col.z;
                pkt->rgbaq2.a = col.w;
                pkt->rgbaq2.q = st[2].z;
                pkt->rgbaq3.r = col.x;
                pkt->rgbaq3.g = col.y;
                pkt->rgbaq3.b = col.z;
                pkt->rgbaq3.a = col.w;
                pkt->rgbaq3.q = st[3].z;
                pkt->st0.s = st[0].x;
                pkt->st0.t = st[0].y;
                pkt->st1.s = st[1].x;
                pkt->st1.t = st[1].y;
                pkt->st2.s = st[2].x;
                pkt->st2.t = st[2].y;
                pkt->st3.s = st[3].x;
                pkt->st3.t = st[3].y;
                pkt->xyz0.x = scr[0].x;
                pkt->xyz0.y = scr[0].y;
                pkt->xyz0.z = scr[0].z;
                pkt->xyz0.f = 0xFF;
                pkt->xyz1.x = scr[1].x;
                pkt->xyz1.y = scr[1].y;
                pkt->xyz1.z = scr[1].z;
                pkt->xyz1.f = 0xFF;
                pkt->xyz2.x = scr[2].x;
                pkt->xyz2.y = scr[2].y;
                pkt->xyz2.z = scr[2].z;
                pkt->xyz2.f = 0xFF;
                pkt->xyz3.x = scr[3].x;
                pkt->xyz3.y = scr[3].y;
                pkt->xyz3.z = scr[3].z;
                pkt->xyz3.f = 0xFF;
                pkt->tex0 = w->tex0;
                layer = def->layer;
                if (layer >= 2) {
                    layer -= 2;
                }
                if (z < 0) {
                    e = &gOtZ[0].layer[layer];
                } else if (z >= 0x1000) {
                    e = &gOtZ[0xFFF].layer[layer];
                } else {
                    e = &gOtZ[z].layer[layer];
                }
                e->tail->next = (OtPrim * __ptr32 __uptr )pkt;
                e->tail = (OtPrim * __ptr32 __uptr )pkt;
            }
        }
        link = &p->next;
    }
}


void EftPtcl_DrawAxisPolys(EftPtclWork *w, EftPtclWork *w2) {
    EftVVec quad[4];
    EftVVec cam;
    EftVVec side;
    EftVVec uv[4];
    EftVVec half;
    EftVVec len;
    EftVIVec scr[4];
    EftVVert vert[9];
    EftPtclDef * __ptr32 __uptr def = w2->arg.def;
    EftPtcl * __ptr32 __uptr * __ptr32 __uptr link;
    EftPtcl * __ptr32 __uptr p;
    s32 i;

    ((__typeof__(*(((void (* __ptr32 __uptr )(EftVVec *dst, EftVVec *src))Vec4_Copy))) *)(((void (* __ptr32 __uptr )(EftVVec *dst, EftVVec *src))Vec4_Copy)))(&cam, &gBtlCamView->pos);
    for (i = 0; i < 4; i++) {
        s32 o = i * sizeof(EftVVec);

        (*(f32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )(&uv[0].z) + (o))) = 0x800000p-23f;
        (*(f32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )(&uv[0].w) + (o))) = 0x800000p-23f;
        ((__typeof__(*(((void (* __ptr32 __uptr )(EftVVec *dst, f32 x, f32 y, f32 z, f32 w))Vec4_Set))) *)(((void (* __ptr32 __uptr )(EftVVec *dst, f32 x, f32 y, f32 z, f32 w))Vec4_Set)))(&quad[i], 0x0p0f, 0x0p0f, 0x0p0f, 0x800000p-23f);
    }
    link = &w->head;
    while (*link != 0) {
        p = *link;
        if (p->flags & 0x400) {
            ((__typeof__(*(((void (* __ptr32 __uptr )(EftVVec *dst, EftVVec *a, EftVVec *b))Vec3_Sub))) *)(((void (* __ptr32 __uptr )(EftVVec *dst, EftVVec *a, EftVVec *b))Vec3_Sub)))(&side, &p->pos, &cam);
            Vec3_Cross(&side, &p->axis, &side);
            ((__typeof__(*(((void (* __ptr32 __uptr )(EftVVec *dst, EftVVec *src))Vec3_Normalize))) *)(((void (* __ptr32 __uptr )(EftVVec *dst, EftVVec *src))Vec3_Normalize)))(&side, &side);
            ((__typeof__(*(((void (* __ptr32 __uptr )(EftVVec *dst, EftVVec *src, f32 s))Vec3_Scale))) *)(((void (* __ptr32 __uptr )(EftVVec *dst, EftVVec *src, f32 s))Vec3_Scale)))(&half, &side, p->width);
            if (def->flags & 0x80) {
                ((__typeof__(*(((void (* __ptr32 __uptr )(EftVVec *dst, EftVVec *a, EftVVec *b))Vec3_Add))) *)(((void (* __ptr32 __uptr )(EftVVec *dst, EftVVec *a, EftVVec *b))Vec3_Add)))(&quad[0], &p->pos, &half);
                ((__typeof__(*(((void (* __ptr32 __uptr )(EftVVec *dst, EftVVec *a, EftVVec *b))Vec3_Sub))) *)(((void (* __ptr32 __uptr )(EftVVec *dst, EftVVec *a, EftVVec *b))Vec3_Sub)))(&quad[1], &p->pos, &half);
                ((__typeof__(*(((void (* __ptr32 __uptr )(EftVVec *dst, EftVVec *src, f32 s))Vec3_Scale))) *)(((void (* __ptr32 __uptr )(EftVVec *dst, EftVVec *src, f32 s))Vec3_Scale)))(&len, &p->axis, p->height);
                if (def->centred == 0) {
                    ((__typeof__(*(((void (* __ptr32 __uptr )(EftVVec *dst, EftVVec *a, EftVVec *b))Vec3_Add))) *)(((void (* __ptr32 __uptr )(EftVVec *dst, EftVVec *a, EftVVec *b))Vec3_Add)))(&quad[2], &quad[0], &len);
                    ((__typeof__(*(((void (* __ptr32 __uptr )(EftVVec *dst, EftVVec *a, EftVVec *b))Vec3_Add))) *)(((void (* __ptr32 __uptr )(EftVVec *dst, EftVVec *a, EftVVec *b))Vec3_Add)))(&quad[3], &quad[1], &len);
                } else {
                    ((__typeof__(*(((void (* __ptr32 __uptr )(EftVVec *dst, EftVVec *a, EftVVec *b))Vec3_Add))) *)(((void (* __ptr32 __uptr )(EftVVec *dst, EftVVec *a, EftVVec *b))Vec3_Add)))(&quad[2], &quad[0], &len);
                    ((__typeof__(*(((void (* __ptr32 __uptr )(EftVVec *dst, EftVVec *a, EftVVec *b))Vec3_Add))) *)(((void (* __ptr32 __uptr )(EftVVec *dst, EftVVec *a, EftVVec *b))Vec3_Add)))(&quad[3], &quad[1], &len);
                    ((__typeof__(*(((void (* __ptr32 __uptr )(EftVVec *dst, EftVVec *a, EftVVec *b))Vec3_Sub))) *)(((void (* __ptr32 __uptr )(EftVVec *dst, EftVVec *a, EftVVec *b))Vec3_Sub)))(&quad[0], &quad[0], &len);
                    ((__typeof__(*(((void (* __ptr32 __uptr )(EftVVec *dst, EftVVec *a, EftVVec *b))Vec3_Sub))) *)(((void (* __ptr32 __uptr )(EftVVec *dst, EftVVec *a, EftVVec *b))Vec3_Sub)))(&quad[1], &quad[1], &len);
                }
            } else {
                ((__typeof__(*(((void (* __ptr32 __uptr )(EftVVec *dst, EftVVec *a, EftVVec *b))Vec3_Add))) *)(((void (* __ptr32 __uptr )(EftVVec *dst, EftVVec *a, EftVVec *b))Vec3_Add)))(&quad[2], &p->pos, &half);
                ((__typeof__(*(((void (* __ptr32 __uptr )(EftVVec *dst, EftVVec *a, EftVVec *b))Vec3_Sub))) *)(((void (* __ptr32 __uptr )(EftVVec *dst, EftVVec *a, EftVVec *b))Vec3_Sub)))(&quad[3], &p->pos, &half);
                ((__typeof__(*(((void (* __ptr32 __uptr )(EftVVec *dst, EftVVec *src, f32 s))Vec3_Scale))) *)(((void (* __ptr32 __uptr )(EftVVec *dst, EftVVec *src, f32 s))Vec3_Scale)))(&len, &p->axis, p->height);
                if (def->centred == 0) {
                    ((__typeof__(*(((void (* __ptr32 __uptr )(EftVVec *dst, EftVVec *a, EftVVec *b))Vec3_Add))) *)(((void (* __ptr32 __uptr )(EftVVec *dst, EftVVec *a, EftVVec *b))Vec3_Add)))(&quad[0], &quad[2], &len);
                    ((__typeof__(*(((void (* __ptr32 __uptr )(EftVVec *dst, EftVVec *a, EftVVec *b))Vec3_Add))) *)(((void (* __ptr32 __uptr )(EftVVec *dst, EftVVec *a, EftVVec *b))Vec3_Add)))(&quad[1], &quad[3], &len);
                } else {
                    ((__typeof__(*(((void (* __ptr32 __uptr )(EftVVec *dst, EftVVec *a, EftVVec *b))Vec3_Add))) *)(((void (* __ptr32 __uptr )(EftVVec *dst, EftVVec *a, EftVVec *b))Vec3_Add)))(&quad[0], &quad[2], &len);
                    ((__typeof__(*(((void (* __ptr32 __uptr )(EftVVec *dst, EftVVec *a, EftVVec *b))Vec3_Add))) *)(((void (* __ptr32 __uptr )(EftVVec *dst, EftVVec *a, EftVVec *b))Vec3_Add)))(&quad[1], &quad[3], &len);
                    ((__typeof__(*(((void (* __ptr32 __uptr )(EftVVec *dst, EftVVec *a, EftVVec *b))Vec3_Sub))) *)(((void (* __ptr32 __uptr )(EftVVec *dst, EftVVec *a, EftVVec *b))Vec3_Sub)))(&quad[2], &quad[2], &len);
                    ((__typeof__(*(((void (* __ptr32 __uptr )(EftVVec *dst, EftVVec *a, EftVVec *b))Vec3_Sub))) *)(((void (* __ptr32 __uptr )(EftVVec *dst, EftVVec *a, EftVVec *b))Vec3_Sub)))(&quad[3], &quad[3], &len);
                }
            }
            for (i = 0; i < 4; i++) {
                s32 o = i * sizeof(EftVVec);

                (*(f32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )(&uv[0].x) + (o))) = (i % 2) * w->du + p->u0;
                (*(f32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )(&uv[0].y) + (o))) = (i / 2) * w->dv + p->v0;
            }
            Vu0Cur_ProjectPoints(scr, quad, 4);
            for (i = 0; i < 2; i++) {
                ClipVtx_Set(&vert[0], &quad[i], &uv[i], &p->color);
                ClipVtx_Set(&vert[1], &quad[i + 1], &uv[i + 1], &p->color);
                ClipVtx_Set(&vert[2], &quad[i + 2], &uv[i + 2], &p->color);
                EftGfx_DrawPolyScaledZ(vert, def->layer, 0, 0, (w->flags >> 4) & 1, 0, w->tex0, 0x800000p-22f);
            }
        }
        link = &p->next;
    }
}


void EftPtcl_Init(EftVTask *task, EftPtclArg *arg) {
    EftPtclWork * __ptr32 __uptr w = task->work;
    EftPtclDef * __ptr32 __uptr def = arg->def;
    EftPtclCur * __ptr32 __uptr cur;

    memset(w, 0, sizeof(EftPtclWork));
    cur = &w->cur;
    w->arg = *arg;
    w->flags |= 0x001;
    switch (def->flip) {
    case 0:
        w->flags |= 0x200;
        break;
    case 1:
        if (!(Port_Rand() & 1)) {
            w->flags |= 0x200;
        }
        break;
    case 2:
        break;
    }
    if (arg->life <= 0x0p0f) {
        w->flags |= 0x008;
    } else {
        w->life = arg->life * 0xf00000p-19f;
    }
    if (def->flags & 1) {
        w->keyDur = def->keyTime * 0xf00000p-19f;
        w->keySplit = w->keyDur * def->keySplit;
        ((__typeof__(*(((void (* __ptr32 __uptr )(EftPtclCur *cur, EftPtclWork *w, s32 key))EftPtcl_SetKey))) *)(((void (* __ptr32 __uptr )(EftPtclCur *cur, EftPtclWork *w, s32 key))EftPtcl_SetKey)))(cur, w, 0);
    } else {
        ((__typeof__(*(((void (* __ptr32 __uptr )(EftPtclCur *cur, EftPtclWork *w, s32 key))EftPtcl_SetKey))) *)(((void (* __ptr32 __uptr )(EftPtclCur *cur, EftPtclWork *w, s32 key))EftPtcl_SetKey)))(cur, w, 2);
    }
    Vec3_Clamp(&arg->dir, &arg->dir, (-0x800000p-23f), 0x800000p-23f);
    w->pitch = Mathf_Asin(-arg->dir.y);
    w->yaw = Port_atan2f(arg->dir.x, arg->dir.z);
    ((__typeof__(*(((void (* __ptr32 __uptr )(EftVMtx *dst, EftVMtx *src, f32 angle))Mtx_RotateX))) *)(((void (* __ptr32 __uptr )(EftVMtx *dst, EftVMtx *src, f32 angle))Mtx_RotateX)))(&w->mtx, &(*(EftPtclMgr * __ptr32 __uptr * __ptr32 __uptr )&gEftPtcl)->identity, w->pitch);
    ((__typeof__(*(((void (* __ptr32 __uptr )(EftVMtx *dst, EftVMtx *src, f32 angle))Mtx_RotateY))) *)(((void (* __ptr32 __uptr )(EftVMtx *dst, EftVMtx *src, f32 angle))Mtx_RotateY)))(&w->mtx, &w->mtx, w->yaw);
    w->roll = cur->roll + cur->rollRange * ((f32)Port_Rand() / 0xffffffp7f);
    w->roll = EftMath_WrapAngle(w->roll);
    w->ang.x = (def->angX + def->angXRange * ((f32)Port_Rand() / 0xffffffp7f)) * 0xc90fdap-22f;
    w->ang.x = EftMath_WrapAngle(w->ang.x);
    w->spin.x = (def->spinX + def->spinXRange * ((f32)Port_Rand() / 0xffffffp7f)) * 0xc90fdap-22f;
    w->spin.x = EftMath_WrapAngle(w->spin.x);
    w->ang.y = (def->angY + def->angYRange * ((f32)Port_Rand() / 0xffffffp7f)) * 0xc90fdap-22f;
    w->ang.y = EftMath_WrapAngle(w->ang.y);
    w->spin.y = (def->spinY + def->spinYRange * ((f32)Port_Rand() / 0xffffffp7f)) * 0xc90fdap-22f;
    w->spin.y = EftMath_WrapAngle(w->spin.y);
    w->ang.z = (def->angZ + def->angZRange * ((f32)Port_Rand() / 0xffffffp7f)) * 0xc90fdap-22f;
    w->ang.z = EftMath_WrapAngle(w->ang.z);
    w->spin.z = (def->spinZ + def->spinZRange * ((f32)Port_Rand() / 0xffffffp7f)) * 0xc90fdap-22f;
    w->spin.z = EftMath_WrapAngle(w->spin.z);
    if (def->flags & 4) {
        w->frames = def->cols * def->rows;
    }
    if (w->frames >= 2) {
        w->flags |= 0x020;
        w->du = 0x800000p-23f / def->cols;
        w->dv = 0x800000p-23f / def->rows;
        w->animFrames = def->animTime * w->frames * 0xf00000p-19f;
        if (w->animFrames < w->frames) {
            w->animFrames = w->frames;
        }
    } else {
        w->du = 0x800000p-23f;
        w->dv = 0x800000p-23f;
    }
    ((__typeof__(*(((void (* __ptr32 __uptr )(EftPtclWork *w, void *res, s32 a, s32 b))EftPtcl_PickTexture))) *)(((void (* __ptr32 __uptr )(EftPtclWork *w, void *res, s32 a, s32 b))EftPtcl_PickTexture)))(w, arg->res, arg->unk24, arg->unk24);
}


void EftPtcl_Term(EftVTask *task) {
    EftPtclWork * __ptr32 __uptr w = task->work;

    w->flags = 0;
    ((__typeof__(*(((void (* __ptr32 __uptr )(EftPtclWork *w))EftPtcl_FreePtcls))) *)(((void (* __ptr32 __uptr )(EftPtclWork *w))EftPtcl_FreePtcls)))(w);
}


void EftPtcl_Update(EftVTask *task) {
    EftPtclWork * __ptr32 __uptr w = task->work;
    EftPtclCur * __ptr32 __uptr cur = &w->cur;
    EftPtclDef * __ptr32 __uptr def = w->arg.def;

    if (!BtlScene_IsEffectStopped(w->arg.objId, w->type)) {
        if (w->flags & 0x002) {
            if (w->stopDelay <= 0x0p0f) {
                if (w->flags & 0x100) {
                    w->linger -= 0x800000p-23f;
                    if (w->linger <= 0x0p0f) {
                        w->linger = 0x0p0f;
                        w->flags |= 0x004;
                    }
                } else if (w->count <= 0) {
                    w->flags |= 0x004;
                }
            }
        }
        if (w->startDelay <= 0x0p0f) {
            if (w->emitTimer <= 0x0p0f) {
                if (!(w->flags & 0x002) || w->stopDelay > 0x0p0f || w->linger > 0x0p0f) {
                    EftPtcl_Emit(w, w);
                }
            } else {
                w->emitTimer -= 0x800000p-23f;
            }
            ((__typeof__(*(((void (* __ptr32 __uptr )(EftPtclWork *w, EftPtclWork *w2))EftPtcl_StepPtcls))) *)(((void (* __ptr32 __uptr )(EftPtclWork *w, EftPtclWork *w2))EftPtcl_StepPtcls)))(w, w);
            if ((def->flags & 1) && w->keyTime <= w->keyDur) {
                ((__typeof__(*(((void (* __ptr32 __uptr )(EftPtclWork *w))EftPtcl_BlendKeys))) *)(((void (* __ptr32 __uptr )(EftPtclWork *w))EftPtcl_BlendKeys)))(w);
                w->keyTime += 0x800000p-23f;
                if (w->keyDur <= w->keyTime) {
                    ((__typeof__(*(((void (* __ptr32 __uptr )(EftPtclCur *cur, EftPtclWork *w, s32 key))EftPtcl_SetKey))) *)(((void (* __ptr32 __uptr )(EftPtclCur *cur, EftPtclWork *w, s32 key))EftPtcl_SetKey)))(cur, w, 2);
                }
            }
            if (!(w->flags & 0x008)) {
                w->life -= 0x800000p-23f;
                if (w->life <= 0x0p0f) {
                    w->flags |= 0x002;
                    if (w->lingerInit > 0x0p0f) {
                        w->flags |= 0x100;
                    }
                }
            }
        } else {
            w->startDelay -= 0x800000p-23f;
        }
        if ((w->flags & 0x002) && w->stopDelay > 0x0p0f) {
            w->stopDelay -= 0x800000p-23f;
        }
    }
    if (w->flags & 0x004) {
        BtlTask_SetDead(task);
    } else {
        ((__typeof__(*(((void (* __ptr32 __uptr )(EftPtclWork *w, EftPtclWork *w2))EftPtcl_UploadTexture))) *)(((void (* __ptr32 __uptr )(EftPtclWork *w, EftPtclWork *w2))EftPtcl_UploadTexture)))(w, w);
    }
}


void EftPtcl_PostUpdate(EftVTask *task) {
}


void EftPtcl_Reset(EftVTask *task) {
    BtlTask_SetDead(task);
}


void EftPtcl_Draw(EftVTask *task) {
    EftPtclWork * __ptr32 __uptr w = task->work;
    EftPtclDef * __ptr32 __uptr def = w->arg.def;

    if (BtlScene_IsEffectHidden(w->arg.objId, w->type)) {
        return;
    }
    if ((w->flags & 0x010) && !BtlScene_IsCharInView(w->arg.objId)) {
        return;
    }
    Vu0Cur_Push();
    Vu0Cur_LoadMtx(&gBtlCamView->world2screen);
    switch (def->shape) {
    case 0:
        if (def->flags & 2) {
            EftPtcl_DrawAxisPolys(w, w);
        } else {
            EftPtcl_DrawAxisQuads(w, w);
        }
        break;
    case 1:
        EftPtcl_DrawSquares(w, w);
        break;
    case 2:
        EftPtcl_DrawSprites(w, w);
        break;
    }
    Vu0Cur_Pop();
}


void EftPtclMgr_Init(EftVTask *task) {
    (*(EftPtclMgr * __ptr32 __uptr * __ptr32 __uptr )&gEftPtcl) = ({ __auto_type __r2l5 = (sizeof(EftPtclMgr)); __auto_type __r2l6 = (BtlPool_GetCurrent()); BtlPool_Alloc(__r2l6, __r2l5); });
    memset((*(EftPtclMgr * __ptr32 __uptr * __ptr32 __uptr )&gEftPtcl), 0, sizeof(EftPtclMgr));
    (*(EftPtclMgr * __ptr32 __uptr * __ptr32 __uptr )&gEftPtcl)->pool = ({ __auto_type __r2l7 = (500 * sizeof(EftPtcl)); __auto_type __r2l8 = (BtlPool_GetCurrent()); BtlPool_Alloc(__r2l8, __r2l7); });
    memset((*(EftPtclMgr * __ptr32 __uptr * __ptr32 __uptr )&gEftPtcl)->pool, 0, 500 * sizeof(EftPtcl));
    Mtx_StoreIdentity(&(*(EftPtclMgr * __ptr32 __uptr * __ptr32 __uptr )&gEftPtcl)->identity);
    gEftPtclList = BtlTask_CreateChildList(task, 60, sizeof(EftPtclWork));
}


void EftPtclMgr_Term(EftVTask *task) {
    ({ __auto_type __r2l9 = ((*(EftPtclMgr * __ptr32 __uptr * __ptr32 __uptr )&gEftPtcl)->pool); __auto_type __r2l10 = (BtlPool_GetCurrent()); BtlPool_Free(__r2l10, __r2l9); });
    ({ __auto_type __r2l11 = ((*(EftPtclMgr * __ptr32 __uptr * __ptr32 __uptr )&gEftPtcl)); __auto_type __r2l12 = (BtlPool_GetCurrent()); BtlPool_Free(__r2l12, __r2l11); });
    (*(EftPtclMgr * __ptr32 __uptr * __ptr32 __uptr )&gEftPtcl) = 0;
}


void EftPtclMgr_Update(EftVTask *task) {
}


void EftPtclMgr_Reset(EftVTask *task) {
}


EftVTask *EftPtcl_Create(EftPtclArg *arg) {
    EftPtclArg a = *arg;

    return BtlTaskList_AddTail(gEftPtclList, gEftPtclClass, &a);
}


s32 EftPtcl_Stop(EftVTask *task) {
    EftPtclWork * __ptr32 __uptr w;

    if (task == 0) {
        return 0;
    }
    if (task->cls[0] != (void * __ptr32 __uptr )EftPtcl_Update) {
        return 0;
    }
    w = task->work;
    if (!(w->flags & 0x001)) {
        return 0;
    }
    w->flags |= 0x002;
    if (w->lingerInit > 0x0p0f) {
        w->flags |= 0x100;
    }
    return 1;
}


s32 EftPtcl_Kill(EftVTask *task) {
    EftPtclWork * __ptr32 __uptr w;

    if (task == 0) {
        return 0;
    }
    if (task->cls[0] != (void * __ptr32 __uptr )EftPtcl_Update) {
        return 0;
    }
    w = task->work;
    if (!(w->flags & 0x001)) {
        return 0;
    }
    w->flags |= 0x004;
    return 1;
}


s32 EftPtcl_IsAlive(EftVTask *task) {
    EftPtclWork * __ptr32 __uptr w;

    if (task == 0) {
        return 0;
    }
    if (task->cls[0] != (void * __ptr32 __uptr )EftPtcl_Update) {
        return 0;
    }
    w = task->work;
    if (!(w->flags & 0x001)) {
        return 0;
    }
    return 1;
}


s32 EftPtcl_SetPos(EftVTask *task, EftVVec *pos) {
    EftPtclWork * __ptr32 __uptr w;

    if (task == 0) {
        return 0;
    }
    if (task->cls[0] != (void * __ptr32 __uptr )EftPtcl_Update) {
        return 0;
    }
    w = task->work;
    if (!(w->flags & 0x001)) {
        return 0;
    }
    Vec3_Copy(&w->arg.pos, pos);
    return 1;
}


s32 EftPtcl_Warp(EftVTask *task, EftVVec *pos) {
    EftPtclWork * __ptr32 __uptr w;
    EftPtcl * __ptr32 __uptr * __ptr32 __uptr link;
    EftPtcl * __ptr32 __uptr p;

    if (task == 0) {
        return 0;
    }
    if (task->cls[0] != (void * __ptr32 __uptr )EftPtcl_Update) {
        return 0;
    }
    w = task->work;
    if (!(w->flags & 0x001)) {
        return 0;
    }
    Vec3_Copy(&w->arg.pos, pos);
    link = &w->head;
    while (*link != 0) {
        p = *link;
        if (!(p->flags & 0x100)) {
            ((__typeof__(*(((void (* __ptr32 __uptr )(EftVVec *dst, EftVVec *a, EftVVec *b))Vec3_Add))) *)(((void (* __ptr32 __uptr )(EftVVec *dst, EftVVec *a, EftVVec *b))Vec3_Add)))(&p->unk20, &p->unk0, &p->unk10);
            ((__typeof__(*(((void (* __ptr32 __uptr )(EftVVec *dst, EftVVec *a, EftVVec *b))Vec3_Add))) *)(((void (* __ptr32 __uptr )(EftVVec *dst, EftVVec *a, EftVVec *b))Vec3_Add)))(&p->pos, &p->unk20, &w->arg.pos);
        } else {
            ((__typeof__(*(((void (* __ptr32 __uptr )(EftVVec *dst, EftVVec *a, EftVVec *b))Vec3_Add))) *)(((void (* __ptr32 __uptr )(EftVVec *dst, EftVVec *a, EftVVec *b))Vec3_Add)))(&p->pos, &p->unk0, &p->unk10);
            ((__typeof__(*(((void (* __ptr32 __uptr )(EftVVec *dst, EftVVec *a, EftVVec *b))Vec3_Add))) *)(((void (* __ptr32 __uptr )(EftVVec *dst, EftVVec *a, EftVVec *b))Vec3_Add)))(&p->pos, &p->pos, &p->unk20);
        }
        link = &p->next;
    }
    return 1;
}


s32 EftPtcl_SetDir(EftVTask *task, EftVVec *dir) {
    EftPtclWork * __ptr32 __uptr w;
    EftVVec * __ptr32 __uptr d;
    EftVMtx * __ptr32 __uptr m;

    if (task == 0) {
        return 0;
    }
    if (task->cls[0] != (void * __ptr32 __uptr )EftPtcl_Update) {
        return 0;
    }
    w = task->work;
    d = &w->arg.dir;
    m = &w->mtx;
    if (!(w->flags & 0x001)) {
        return 0;
    }
    ((__typeof__(*(((void (* __ptr32 __uptr )(EftVVec *dst, EftVVec *src))Vec3_Normalize))) *)(((void (* __ptr32 __uptr )(EftVVec *dst, EftVVec *src))Vec3_Normalize)))(d, dir);
    w->arg.dir.w = 0x800000p-23f;
    w->pitch = Mathf_Asin(-w->arg.dir.y);
    w->yaw = Port_atan2f(d->x, w->arg.dir.z);
    ((__typeof__(*(((void (* __ptr32 __uptr )(EftVMtx *dst, EftVMtx *src, f32 angle))Mtx_RotateX))) *)(((void (* __ptr32 __uptr )(EftVMtx *dst, EftVMtx *src, f32 angle))Mtx_RotateX)))(m, &(*(EftPtclMgr * __ptr32 __uptr * __ptr32 __uptr )&gEftPtcl)->identity, w->pitch);
    ((__typeof__(*(((void (* __ptr32 __uptr )(EftVMtx *dst, EftVMtx *src, f32 angle))Mtx_RotateY))) *)(((void (* __ptr32 __uptr )(EftVMtx *dst, EftVMtx *src, f32 angle))Mtx_RotateY)))(m, m, w->yaw);
    return 1;
}


s32 EftPtcl_SetSize(EftVTask *task, f32 size) {
    EftPtclWork * __ptr32 __uptr w;

    if (task == 0) {
        return 0;
    }
    if (task->cls[0] != (void * __ptr32 __uptr )EftPtcl_Update) {
        return 0;
    }
    w = task->work;
    if (!(w->flags & 0x001)) {
        return 0;
    }
    w->arg.size = size;
    return 1;
}


s32 EftPtcl_SetStartDelay(EftVTask *task, f32 frames) {
    EftPtclWork * __ptr32 __uptr w;

    if (task == 0) {
        return 0;
    }
    if (task->cls[0] != (void * __ptr32 __uptr )EftPtcl_Update) {
        return 0;
    }
    w = task->work;
    if (!(w->flags & 0x001)) {
        return 0;
    }
    w->startDelay = frames;
    return 1;
}


s32 EftPtcl_SetStopDelay(EftVTask *task, f32 frames) {
    EftPtclWork * __ptr32 __uptr w;

    if (task == 0) {
        return 0;
    }
    if (task->cls[0] != (void * __ptr32 __uptr )EftPtcl_Update) {
        return 0;
    }
    w = task->work;
    if (!(w->flags & 0x001)) {
        return 0;
    }
    w->stopDelay = frames;
    return 1;
}


s32 EftPtcl_SetLinger(EftVTask *task, f32 frames) {
    EftPtclWork * __ptr32 __uptr w;

    if (task == 0) {
        return 0;
    }
    if (task->cls[0] != (void * __ptr32 __uptr )EftPtcl_Update) {
        return 0;
    }
    w = task->work;
    if (!(w->flags & 0x001)) {
        return 0;
    }
    w->linger = frames;
    w->lingerInit = frames;
    return 1;
}





s32 EftPtcl_SetTexture(EftVTask *task, void *res, s32 a, s32 b) {
    EftPtclWork * __ptr32 __uptr w;

    if (task == 0) {
        return 0;
    }
    if (task->cls[0] != (void * __ptr32 __uptr )EftPtcl_Update) {
        return 0;
    }
    w = task->work;
    if (!(w->flags & 0x001)) {
        return 0;
    }
    ((__typeof__(*(((void (* __ptr32 __uptr )(EftPtclWork *w, void *res, s32 a, s32 b))EftPtcl_PickTexture))) *)(((void (* __ptr32 __uptr )(EftPtclWork *w, void *res, s32 a, s32 b))EftPtcl_PickTexture)))(w, res, a, b);
    return 1;
}


s32 EftPtcl_SetFront(EftVTask *task) {
    EftPtclWork * __ptr32 __uptr w;

    if (task == 0) {
        return 0;
    }
    if (task->cls[0] != (void * __ptr32 __uptr )EftPtcl_Update) {
        return 0;
    }
    w = task->work;
    if (!(w->flags & 0x001)) {
        return 0;
    }
    w->flags |= 0x010;
    return 1;
}


s32 EftPtcl_SetFlag40(EftVTask *task, s32 on) {
    EftPtclWork * __ptr32 __uptr w;

    if (task == 0) {
        return 0;
    }
    if (task->cls[0] != (void * __ptr32 __uptr )EftPtcl_Update) {
        return 0;
    }
    w = task->work;
    if (!(w->flags & 0x001)) {
        return 0;
    }
    if (on) {
        w->flags |= 0x040;
    } else {
        w->flags &= ~0x040;
    }
    return 1;
}


s32 EftPtcl_SetFlag80(EftVTask *task, s32 on) {
    EftPtclWork * __ptr32 __uptr w;

    if (task == 0) {
        return 0;
    }
    if (task->cls[0] != (void * __ptr32 __uptr )EftPtcl_Update) {
        return 0;
    }
    w = task->work;
    if (!(w->flags & 0x001)) {
        return 0;
    }
    if (on) {
        w->flags |= 0x080;
    } else {
        w->flags &= ~0x080;
    }
    return 1;
}


s32 EftPtcl_SetType(EftVTask *task, s32 type) {
    EftPtclWork * __ptr32 __uptr w;

    if (task == 0) {
        return 0;
    }
    if (task->cls[0] != (void * __ptr32 __uptr )EftPtcl_Update) {
        return 0;
    }
    w = task->work;
    if (!(w->flags & 0x001)) {
        return 0;
    }
    w->type = type;
    return 1;
}
