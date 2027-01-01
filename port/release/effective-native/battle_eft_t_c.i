# 1 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/eft_t_c.c"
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
# 1 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/eft_t_c.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/eft_t_c.c" 2
# 1 "include/battle/eft_t.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/eft_t.h" 2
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
# 6 "include/battle/eft_t.h" 2
# 25 "include/battle/eft_t.h"
typedef struct EftTVec {
              f32 x;
              f32 y;
              f32 z;
              f32 w;
} __attribute__((aligned(16))) EftTVec;

struct EftTTaskList;


typedef struct EftTTask {
               u8 flags;
               u8 unk1[7];
               u8 unk8[0x10];
               u8 unk18[0xC];
               struct EftTTaskList * __ptr32 __uptr children;
               void * __ptr32 __uptr * __ptr32 __uptr cls;
               u8 unk2C[0xC];
               void * __ptr32 __uptr work;
               s32 unk3C;
} EftTTask;


typedef struct EftTTaskList {
               s32 unk0;
               s32 count;
} EftTTaskList;


typedef struct EftTIVec {
              s32 x;
              s32 y;
              s32 z;
              s32 w;
} EftTIVec;


typedef struct EftTCamView {
                u8 unk0[0x40];
                Mtx44 view;
                u8 unk80[0xC0];
                Mtx44 screen;
                u8 unk180[0xA0];
                Vec4 pos;
} EftTCamView;


typedef struct EftTTex {
              u64 tex0;
              u64 unk8;
} EftTTex;




typedef struct EftChainArg {
               EftTVec pos;
               EftTVec dir;
               s32 objId;
               s32 unk24;
               f32 rate;
               f32 size;
               u8 * __ptr32 __uptr res;
               s32 * __ptr32 __uptr texA;
               s32 * __ptr32 __uptr texB;
} EftChainArg;


typedef struct EftChainLink {
               Vec4 unk0;
               Vec4 unk10;
               Vec4 pos;
               u8 unk30[0x24];
               struct EftChainLink * __ptr32 __uptr next;
} EftChainLink;


typedef struct EftChainStrand {
               Mtx44 mtx;
               u8 unk40[0x20];
               EftChainLink * __ptr32 __uptr head;
               s32 unk64;
               s32 flags;
               u8 unk6C[0x64];
} EftChainStrand;
# 118 "include/battle/eft_t.h"
typedef struct EftChainWork {
                EftChainArg arg;
                u8 unk40[0x100];
                EftChainStrand strand[16];
                Mtx44 rot;
                s32 flags;
                u8 type;
                u8 unkE85[0xB];
                s32 unkE90;
                u8 unkE94[0xC];
                f32 unkEA0;
                f32 unkEA4;
                u8 unkEA8[0xC];
                f32 pitch;
                f32 yaw;
                u8 unkEBC[0x54];
} EftChainWork;


typedef struct EftChainMgr {
              u8 * __ptr32 __uptr buf;
              s32 unk4;
} EftChainMgr;




typedef struct EftRayArg {
               EftTVec pos;
               s32 color[4];
               f32 life;
               f32 length;
               f32 width;
               f32 inner;
               f32 jitter;
               s32 mode;
               u32 count;
               s32 objId;
               s32 blend;
               s32 space;
               s32 delay;
               s32 fadeFrames;
               s32 autoKill;
               s32 unk54[3];
} EftRayArg;

typedef struct EftRay {
               u8 r, g, b, a;
               f32 angle;
               f32 length;
               f32 unkC;
               f32 width;
               f32 offset;
} EftRay;
# 188 "include/battle/eft_t.h"
typedef struct EftRayWork {
                EftRay ray[48];
                EftTVec pos;
                EftTVec scale;
                Mtx44 mtx;
                f32 shrink;
                f32 life;
                f32 alpha;
                f32 alphaStep;
                f32 inner;
                f32 jitter;
                s32 alphaRange;
                s32 count;
                s32 blend;
                s32 space;
                u32 mode;
                s32 objId;
                s32 delay;
                s32 flags;
                u8 type;
                u8 unk519[7];
} EftRayWork;


typedef struct EftRayMgr {
                EftTTex tex[32];
                s32 texCount;
                s32 unk204;
                EftTTaskList * __ptr32 __uptr list;
                s32 unk20C;
} EftRayMgr;


typedef struct EftTClipVtx {
               EftTVec pos;
               EftTVec st;
               EftTVec col;
} EftTClipVtx;


typedef struct EftTXyzf {
    u64 x : 16;
    u64 y : 16;
    u64 z : 24;
    u64 f : 8;
} EftTXyzf;

typedef struct EftTGsVtx {
               u8 rgba[4];
               f32 q;
               f32 s;
               f32 t;
               EftTXyzf xyz;
} EftTGsVtx;


typedef struct EftTQuadPkt {
               u32 tag;
               u32 next;
               u32 vif0;
               u32 vif1;
               u64 gif0;
               u64 gif1;
               u64 prim;
               u64 tex0;
               EftTGsVtx v[4];
} EftTQuadPkt;




typedef struct EftStreakDef {
               f32 widthMin;
               f32 widthRange;
               f32 lengthMin;
               f32 lengthRange;
               f32 lifeMin;
               f32 lifeRange;
               f32 delayMax;
               u8 unk1C[4];
               f32 startDelay;
               f32 fadeFrames;
               f32 posMin;
               f32 posRange;
               f32 speedMin;
               f32 speedRange;
               f32 spread;
               f32 hole;
               s32 endMode;
               s32 space;

               u8 blend;
               u8 count;
} EftStreakDef;

typedef struct EftStreak {
               EftTVec color;
               f32 width;
               f32 length;
               f32 pos;
               f32 speed;
               f32 offset;
               f32 time;
               f32 life;
               f32 delay;
               s32 flags;
               struct EftStreak * __ptr32 __uptr next;
               s32 unk38[2];
} EftStreak;
# 315 "include/battle/eft_t.h"
typedef struct EftStreakArg {
               EftStreakDef * __ptr32 __uptr def;
               EftTVec * __ptr32 __uptr colors;
               f32 angle;
               s32 kind;
               s32 color;
               s32 objId;
               f32 seconds;
} EftStreakArg;


typedef struct EftStreakWork {
               EftStreakDef * __ptr32 __uptr def;
               EftTVec * __ptr32 __uptr colors;
               EftTTex tex;
               EftTTex tex2;
               u8 unk28[8];
               EftTVec pos;
               EftTVec axis;
               f32 angle;
               f32 cover;
               f32 timer;
               f32 startDelay;
               f32 fade;
               f32 alpha;
               u8 spawned;
               u8 type;
               u8 color;
               u8 objId;
               s32 flags;
               EftStreak * __ptr32 __uptr head;
               EftStreak * __ptr32 __uptr tail;
               s32 unk78[2];
} EftStreakWork;


typedef struct EftStreakMgr {
                 EftTTex tex[8];

                 s32 texCount;
                 s32 flags;
                 void * __ptr32 __uptr list;
                 EftStreakDef * __ptr32 __uptr def[10];
                 EftTVec * __ptr32 __uptr colors;
                 s32 unkB8[2];
                 EftStreak pool[360];
                 u32 next;
                 s32 unk5AC4[3];
} EftStreakMgr;


typedef struct EftStreakRoot {
              EftStreakMgr * __ptr32 __uptr mgr;
} EftStreakRoot;



typedef struct EftTShotFxReq {
              s32 objId;
              s32 frameA;
              s32 frameB;
              s32 flags;
} EftTShotFxReq;


typedef struct EftTShotFxMgr {
               EftTShotFxReq * __ptr32 __uptr req;
               u8 * __ptr32 __uptr lines;
               u8 unk8[0x48];
               EftTTex * __ptr32 __uptr tex;
               u8 unk54[0xC];
} EftTShotFxMgr;
# 3 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/eft_t_c.c" 2
# 15 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/eft_t_c.c"
extern void *memset(void *dst, s32 c, u32 n);

extern s32 BtlPool_GetCurrent(void);
extern void *BtlPool_Alloc(s32 slot, s32 size);
extern s32 *BtlScene_GetCommonEntry(s32 idx);
extern void EftTexSet_Load4(EftTTex *tex, s32 *entry);

extern EftTShotFxMgr * __ptr32 __uptr gEftShotFx;





                                                                 ;
                                                                 ;


EftTShotFxReq *EftShotFx_FindFree(void) {
    EftTShotFxReq * __ptr32 __uptr req = gEftShotFx->req;
    s32 i;

    for (i = 0; i < 2; i++, req++) {
        if (req->flags == 0) {
            return req;
        }
    }
    return 0;
}
# 51 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/eft_t_c.c"
static s32 eft_shot_fx_start(s32 objId, u8 kind, s32 extraFlags) {
    EftTShotFxReq * __ptr32 __uptr req;

    if (gEftShotFx == 0) {
        return 0;
    }
    req = EftShotFx_FindFree();
    if (req == 0) {
        return 0;
    }
    switch (kind) {
        case 0:
            req->objId = objId;
            req->frameA = 0;
            req->flags |= 0x21;
            break;
        case 2:
            req->objId = objId;
            req->frameA = 0;
            req->flags |= 0xA1;
            break;
        case 1:
            req->objId = objId;
            req->frameB = 0;
            req->flags |= 0x12;
            break;
        case 3:
            req->objId = objId;
            req->frameB = 0;
            req->flags |= 0x92;
            break;
        case 4:
            req->objId = objId;
            req->flags = 0;
            break;
    }
    req->flags |= extraFlags;
    return 1;
}

s32 EftShotFx_Start(s32 objId, u8 kind) {
    return eft_shot_fx_start(objId, kind, 0);
}


s32 Port_EftShotFx_StartCinematic(s32 objId, u8 kind) {
    return eft_shot_fx_start(objId, kind, 0x200);
}




void EftShotFxMgr_Init(EftTTask *task) {
    EftTTex * __ptr32 __uptr tex;

    if (gEftShotFx == 0) {
        EftTShotFxMgr * __ptr32 __uptr w = ({ __auto_type __r2l1 = (sizeof(EftTShotFxMgr)); __auto_type __r2l2 = (BtlPool_GetCurrent()); BtlPool_Alloc(__r2l2, __r2l1); });

        gEftShotFx = w;
        memset(w, 0, sizeof(EftTShotFxMgr));
    }
    if (gEftShotFx->req == 0) {
        gEftShotFx->req = ({ __auto_type __r2l3 = (2 * sizeof(EftTShotFxReq)); __auto_type __r2l4 = (BtlPool_GetCurrent()); BtlPool_Alloc(__r2l4, __r2l3); });
        memset(gEftShotFx->req, 0, 2 * sizeof(EftTShotFxReq));
    }
    if (gEftShotFx->lines == 0) {
        gEftShotFx->lines = ({ __auto_type __r2l5 = (BtlPool_GetCurrent()); BtlPool_Alloc(__r2l5, 0x4B00); });
        memset(gEftShotFx->lines, 0, 0x4B00);
    }
    if (gEftShotFx->tex == 0) {
        gEftShotFx->tex = ({ __auto_type __r2l6 = (BtlPool_GetCurrent()); BtlPool_Alloc(__r2l6, 0x48); });
        memset(gEftShotFx->tex, 0, 0x48);
    }
    tex = gEftShotFx->tex;
    ({ __auto_type __r2l7 = (BtlScene_GetCommonEntry(0x237)); __auto_type __r2l8 = (tex); EftTexSet_Load4(__r2l8, __r2l7); });
}





# 1 "include/battle/eft_u.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/eft_u.h" 2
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
# 133 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/eft_t_c.c" 2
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
# 134 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/eft_t_c.c" 2
# 145 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/eft_t_c.c"
typedef struct EftUBattleWork {
                 u8 unk0[0x19F0];
                 u64 flags;
} EftUBattleWork;


typedef struct EftUView {
                Mtx44 world2view;
                Mtx44 world2view2;
                u8 unk80[0xC0];
                Mtx44 world2screen;
} EftUView;


typedef struct EftUXyzf {
    u64 x : 16;
    u64 y : 16;
    u64 z : 24;
    u64 f : 8;
} EftUXyzf;

typedef struct EftUGsVtx {
               u8 rgba[4];
               f32 q;
               f32 s;
               f32 t;
               EftUXyzf xyz;
} EftUGsVtx;


typedef struct EftUQuadPkt {
               u32 tag;
               u32 next;
               u32 vif0;
               u32 vif1;
               u64 gif0;
               u64 gif1;
               u64 prim;
               u64 tex0;
               EftUGsVtx v[4];
} EftUQuadPkt;






typedef struct EftUUpA {
    f32 x, y, z, w;
} __attribute__((aligned(16))) EftUUpA;
typedef struct EftUUpB {
    f32 x, y, z, w;
} __attribute__((aligned(16))) EftUUpB;
typedef struct EftUUpC {
    f32 x, y, z, w;
} __attribute__((aligned(16))) EftUUpC;

extern EftUView * __ptr32 __uptr gBtlCamView;





extern EftShotFxSeg gEftShotFxSegs[23];
extern EftShotFxRow gEftShotFxRows[6];

extern s32 Port_Rand(void);
extern void *memset(void *dst, s32 c, u32 n);
extern f32 Mathf_SinFast(f32 angle);
extern f32 Mathf_CosFast(f32 angle);
extern f32 EftMath_WrapAngle(f32 angle);
extern void Vec4_Set(Vec4 *dst, f32 x, f32 y, f32 z, f32 w);
extern void Vec4_Copy(Vec4 *dst, Vec4 *src);
extern void Vec4_Add(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec4_Sub(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec4_Scale(Vec4 *dst, Vec4 *src, f32 s);
extern void Vec3_Scale(Vec4 *dst, Vec4 *src, f32 s);
extern f32 Vec3_Length(Vec4 *v);
extern void Vec3_Cross(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec3_Normalize(Vec4 *dst, Vec4 *src);
extern void Mtx_MulVec4(Vec4 *dst, Mtx44 *m, Vec4 *src);
extern void Mtx_Copy(Mtx44 *dst, Mtx44 *src);
extern void Mtx_InverseRT(Mtx44 *dst, Mtx44 *src);
extern void Vu0Cur_Push(void);
extern void Vu0Cur_LoadMtx(Mtx44 *m);
extern void Vu0Cur_Pop(void);
extern void Vu0Cur_ProjectPointsStq(EftUIVec *xyz, Vec4 *stq, Vec4 *pos, Vec4 *uv, s32 n);
extern void EftTexSet_Keep4(EftShotFxTex *tex, s32 a, s32 b);
extern EftUBattleWork *Battle_GetWork(void);
extern s32 BtlPool_GetCurrent(void);
extern void BtlPool_Free(s32 slot, void *ptr);
extern f32 BtlCharApi_GetHeight(s32 objId);
extern void BtlCharApi_GetNodePos(s32 objId, s32 node, Vec4 *out);


void EftShotFx_Term(void) {
    if ((*(EftShotFxWork * __ptr32 __uptr * __ptr32 __uptr )&gEftShotFx)->tex != 0) {
        ({ __auto_type __r2l9 = ((*(EftShotFxWork * __ptr32 __uptr * __ptr32 __uptr )&gEftShotFx)->tex); __auto_type __r2l10 = (BtlPool_GetCurrent()); BtlPool_Free(__r2l10, __r2l9); });
        (*(EftShotFxWork * __ptr32 __uptr * __ptr32 __uptr )&gEftShotFx)->tex = 0;
    }
    if ((*(EftShotFxWork * __ptr32 __uptr * __ptr32 __uptr )&gEftShotFx)->req != 0) {
        ({ __auto_type __r2l11 = ((*(EftShotFxWork * __ptr32 __uptr * __ptr32 __uptr )&gEftShotFx)->req); __auto_type __r2l12 = (BtlPool_GetCurrent()); BtlPool_Free(__r2l12, __r2l11); });
        (*(EftShotFxWork * __ptr32 __uptr * __ptr32 __uptr )&gEftShotFx)->req = 0;
    }
    if ((*(EftShotFxWork * __ptr32 __uptr * __ptr32 __uptr )&gEftShotFx)->lines != 0) {
        ({ __auto_type __r2l13 = ((*(EftShotFxWork * __ptr32 __uptr * __ptr32 __uptr )&gEftShotFx)->lines); __auto_type __r2l14 = (BtlPool_GetCurrent()); BtlPool_Free(__r2l14, __r2l13); });
        (*(EftShotFxWork * __ptr32 __uptr * __ptr32 __uptr )&gEftShotFx)->lines = 0;
    }
    if ((*(EftShotFxWork * __ptr32 __uptr * __ptr32 __uptr )&gEftShotFx) != 0) {
        ({ __auto_type __r2l15 = ((*(EftShotFxWork * __ptr32 __uptr * __ptr32 __uptr )&gEftShotFx)); __auto_type __r2l16 = (BtlPool_GetCurrent()); BtlPool_Free(__r2l16, __r2l15); });
        (*(EftShotFxWork * __ptr32 __uptr * __ptr32 __uptr )&gEftShotFx) = 0;
    }
}


void EftShotFx_Update(void) {
    EftShotFx_UpdateReqs();
    EftShotFx_UpdateLines();
}


void EftShotFx_PostUpdate(void) {
    EftShotFx_UpdateTexture(1, 0);
}


void EftShotFx_Draw(void) {
    Mtx_InverseRT(&(*(EftShotFxWork * __ptr32 __uptr * __ptr32 __uptr )&gEftShotFx)->camRot, &gBtlCamView->world2view2);
    (*(EftShotFxWork * __ptr32 __uptr * __ptr32 __uptr )&gEftShotFx)->camRot.m[3][0] = (*(EftShotFxWork * __ptr32 __uptr * __ptr32 __uptr )&gEftShotFx)->camRot.m[3][1] = (*(EftShotFxWork * __ptr32 __uptr * __ptr32 __uptr )&gEftShotFx)->camRot.m[3][2] = 0x0p0f;
    Vu0Cur_Push();
    Vu0Cur_LoadMtx(&gBtlCamView->world2screen);
    EftShotFx_DrawLines();
    Vu0Cur_Pop();
}


EftShotFxLine *EftShotFx_Alloc(void) {
    EftShotFxLine * __ptr32 __uptr p = (*(EftShotFxWork * __ptr32 __uptr * __ptr32 __uptr )&gEftShotFx)->lines;
    s32 i;

    for (i = 0; i < 200; i++, p++) {
        if (p->flags == 0) {
            memset(p, 0, sizeof(EftShotFxLine));
            return p;
        }
    }
    return 0;
}


void EftShotFx_Add(EftUVec pos, EftUVec off, f32 toward, f32 len, f32 growth, f32 accelDiv, f32 width, f32 alpha,
                     f32 life, u8 tex, u8 blend, s32 flags, s32 delay) {
    EftShotFxLine * __ptr32 __uptr p = EftShotFx_Alloc();

    if (p != 0) {
        if ((*(EftShotFxWork * __ptr32 __uptr * __ptr32 __uptr )&gEftShotFx)->head == 0) {
            (*(EftShotFxWork * __ptr32 __uptr * __ptr32 __uptr )&gEftShotFx)->head = p;
            p->prev = 0;
            p->next = 0;
        } else {
            EftShotFxLine * __ptr32 __uptr last = (*(EftShotFxWork * __ptr32 __uptr * __ptr32 __uptr )&gEftShotFx)->tail;

            p->next = 0;
            p->prev = last;
        }
        if ((*(EftShotFxWork * __ptr32 __uptr * __ptr32 __uptr )&gEftShotFx)->tail != 0) {
            (*(EftShotFxWork * __ptr32 __uptr * __ptr32 __uptr )&gEftShotFx)->tail->next = p;
        }
        (*(EftShotFxWork * __ptr32 __uptr * __ptr32 __uptr )&gEftShotFx)->tail = p;
        Vec4_Copy(&p->pos, ((Vec4 * __ptr32 __uptr )(&pos)));
        Vec4_Copy(&p->off, ((Vec4 * __ptr32 __uptr )(&off)));
        p->toward = toward;
        p->len = len;
        p->growth = growth;
        p->accel = (accelDiv != 0x0p0f) ? 0x800000p-23f / accelDiv : 0x0p0f;
        p->width = width;
        p->tex = tex;
        p->blend = blend;
        p->delay = delay;
        p->flags = flags;
        p->life = life * 0xf00000p-19f;
        if (flags & 0x10) {
            p->alphaEnd = alpha;
            p->alpha = 0x0p0f;
            p->alphaStep = alpha / p->life;
        } else if (flags & 0x20) {
            p->alphaEnd = 0x0p0f;
            p->alpha = alpha;
            p->alphaStep = alpha / p->life;
        }
        (*(EftShotFxWork * __ptr32 __uptr * __ptr32 __uptr )&gEftShotFx)->count++;
    }
}


void EftShotFx_UpdateLines(void) {
    EftShotFxLine * __ptr32 __uptr p;
    EftShotFxLine * __ptr32 __uptr cur;
    s32 done;

    if (!(Battle_GetWork()->flags & 0x100)) {
        p = (*(EftShotFxWork * __ptr32 __uptr * __ptr32 __uptr )&gEftShotFx)->head;
        while (p != 0) {
            cur = p;
            done = EftShotFx_Step(p);
            p = p->next;
            if (done) {
                cur->flags = 0;
                if (cur->prev == 0) {
                    (*(EftShotFxWork * __ptr32 __uptr * __ptr32 __uptr )&gEftShotFx)->head = cur->next;
                } else {
                    cur->prev->next = cur->next;
                }
                if (cur->next == 0) {
                    (*(EftShotFxWork * __ptr32 __uptr * __ptr32 __uptr )&gEftShotFx)->tail = cur->prev;
                } else {
                    cur->next->prev = cur->prev;
                }
                cur->prev = 0;
                cur->next = 0;
                (*(EftShotFxWork * __ptr32 __uptr * __ptr32 __uptr )&gEftShotFx)->count--;
            }
        }
    }
}


s32 EftShotFx_Step(EftShotFxLine *p) {
    if (p->flags & 0x04) {
        if (--p->delay <= 0) {
            p->flags &= ~0x04;
            p->flags |= 0x02;
        }
    }
    if (p->flags & 0x02) {
        p->life -= 0x800000p-23f;
        if (p->life <= 0x0p0f) {
            p->flags |= 0x08;
        }
        if (p->flags & 0x40) {
            p->len += p->growth;
            p->growth += p->growth * p->accel;
        } else if (p->flags & 0x80) {
            p->len -= p->growth;
            p->growth += p->growth * p->accel;
        }
        if (p->flags & 0x10) {
            p->alpha += p->alphaStep;
            if (p->alpha >= p->alphaEnd) {
                p->alpha = p->alphaEnd;
                p->flags &= ~0x10;
            }
        } else if (p->flags & 0x20) {
            p->alpha -= p->alphaStep;
            if (p->alpha <= p->alphaEnd) {
                p->alpha = p->alphaEnd;
                p->flags &= ~0x20;
            }
        }
    }
    if (p->flags & 0x08) {
        return 1;
    }
    return 0;
}


void EftShotFx_DrawLines(void) {
    EftUMtx mtx;
    Vec4 quad[4];
    EftShotFxLine * __ptr32 __uptr p;

    Mtx_Copy((Mtx44 * __ptr32 __uptr )&mtx, &gBtlCamView->world2screen);
        {int i;
     for(i=0;i<16;i++){
      extern int Port_FlightStep(int);extern void EftBlind_DrawOverlay(int,int,float);
      int beat=Port_FlightStep(i);
      if(beat>51)EftBlind_DrawOverlay(0,2,beat>=58?128:(beat-51)*18);
     }
    }
for (p = (*(EftShotFxWork * __ptr32 __uptr * __ptr32 __uptr )&gEftShotFx)->head; p != 0; p = p->next) {
        if (p->flags & 0x02) {
            EftShotFx_BuildQuad(quad, p);
            EftShotFx_DrawQuad(quad, mtx, 0, 0, 0, (u32)p->alpha, &(*(EftShotFxWork * __ptr32 __uptr * __ptr32 __uptr )&gEftShotFx)->tex[p->tex].tex0, p->blend);
        }
    }
}





void EftShotFx_UpdateReqs(void) {
    EftShotFxReq * __ptr32 __uptr r;
    s32 i;
    s32 j;

    if (!(Battle_GetWork()->flags & 0x100)) {
        for (i = 0; i < 2; i++) {
            r = &(*(EftShotFxWork * __ptr32 __uptr * __ptr32 __uptr )&gEftShotFx)->req[i];
            if (r->flags == 0) {
                continue;
            }
            if (r->flags & 0x004) {
                continue;
            }

            extern unsigned long long gPortRandNext;
            extern unsigned int gGsFrame;
            const int visual = (r->flags & 0x200) != 0;
            const unsigned long long simulationRand = gPortRandNext;
            if (visual)
                gPortRandNext = ((unsigned long long)gGsFrame << 32) ^ (unsigned int)r->objId ^ 0x5b31u;

            if (r->flags & (0x020 | 0x040)) {
                if (r->flags & 0x080) {
                    if (!(r->flags & 0x100)) {
                        for (j = 0; j < 4; j++) {
                            EftShotFx_SpawnBodyLines(r->objId, 0xccccccp-27f, j);
                        }
                        r->flags |= 0x100;
                    }
                } else {
                    EftShotFx_SpawnBodyLines(r->objId, 0xccccccp-27f, 0);
                }
            }
            if (r->flags & 0x001) {
                if (r->frameA == 1) {
                    r->flags |= 0x008;
                }
                if (r->frameA == 4) {
                    r->flags &= ~0x001;
                    if (!(r->flags & 0x002)) {
                        r->flags = 0;
                    }
                }
                if (r->flags & 0x008) {
                    if (!(r->flags & 0x080)) {
                        EftShotFx_SpawnVanishColumn(r->objId, 0xf5c28fp-27f);
                    }
                    r->flags &= ~0x008;
                    r->flags &= ~0x020;
                }
                r->frameA++;
            }
            if (r->flags & 0x002) {
                if (r->frameB == 1) {
                    r->flags |= 0x040;
                }
                if (r->frameB == 4) {
                    r->flags &= ~0x002;
                    r->flags &= ~0x040;
                    if (!(r->flags & 0x001)) {
                        r->flags = 0;
                    }
                }
                if (r->flags & 0x010) {
                    if (!(r->flags & 0x080)) {
                        EftShotFx_SpawnAppearColumn(r->objId, 0xccccccp-27f);
                    }
                    r->flags &= ~0x010;
                    r->flags &= ~0x040;
                }
                r->frameB++;
            }

            if (visual)
                gPortRandNext = simulationRand;

        }
    }
}


void EftShotFx_UpdateTexture(s32 a, s32 b) {
    if ((*(EftShotFxWork * __ptr32 __uptr * __ptr32 __uptr )&gEftShotFx)->count != 0) {
        EftTexSet_Keep4((*(EftShotFxWork * __ptr32 __uptr * __ptr32 __uptr )&gEftShotFx)->tex, a, b);
    }
}



void EftShotFx_BuildQuad(Vec4 *out, EftShotFxLine *p) {
    Vec4 eye;
    Vec4 mid;
    Vec4 off;
    Vec4 toEye;
    Vec4 side;
    Vec4 top;
    Vec4 bottom;
    EftUUpA up = { 0x0p0f, (-0x800000p-23f), 0x0p0f, 0x800000p-23f };
    Mtx44 inv;
    Vec4 * __ptr32 __uptr out3 = &out[3];
    Vec4 * __ptr32 __uptr out1 = &out[1];

    Mtx_InverseRT(&inv, &gBtlCamView->world2view2);
    Vec4_Sub(&mid, (Vec4 * __ptr32 __uptr )inv.m[3], &p->pos);
    Vec3_Normalize(&mid, &mid);
    Vec4_Scale(&mid, &mid, p->toward);
    Vec4_Add(&mid, &mid, &p->pos);
    Mtx_MulVec4(&off, &(*(EftShotFxWork * __ptr32 __uptr * __ptr32 __uptr )&gEftShotFx)->camRot, &p->off);
    Vec4_Add(&mid, &mid, &off);
    Vec3_Scale(&side, ((Vec4 * __ptr32 __uptr )(&up)), p->len * 0x800000p-24f);
    Vec4_Add(&top, &mid, &side);
    Vec4_Sub(&bottom, &mid, &side);
    Vec4_Copy(&eye, (Vec4 * __ptr32 __uptr )inv.m[3]);
    Vec4_Sub(&toEye, &eye, &top);
    Vec3_Normalize(&toEye, &toEye);
    Vec3_Cross(&side, ((Vec4 * __ptr32 __uptr )(&up)), &toEye);
    Vec3_Normalize(&side, &side);
    Vec4_Scale(&side, &side, p->width * 0x800000p-24f);
    Vec4_Add(out, &top, &side);
    Vec4_Sub(out1, &top, &side);
    out1->w = 0x800000p-23f;
    out->w = 0x800000p-23f;
    Vec4_Sub(&toEye, &eye, &bottom);
    Vec3_Normalize(&toEye, &toEye);
    Vec3_Cross(&side, ((Vec4 * __ptr32 __uptr )(&up)), &toEye);
    Vec3_Normalize(&side, &side);
    Vec4_Scale(&side, &side, p->width * 0x800000p-24f);
    Vec4_Add(&out[2], &bottom, &side);
    Vec4_Sub(out3, &bottom, &side);
    out3->w = 0x800000p-23f;
    out[2].w = 0x800000p-23f;
}



void EftShotFx_DrawQuad(Vec4 *quad, EftUMtx mtx, u8 r, u8 g, u8 b, u8 a, u64 *tex, u8 blend) {
    Vec4 stq[4];
    Vec4 uv[4];
    EftUIVec scr[4];
    EftUQuadPkt * __ptr32 __uptr p;
    OtEntry * __ptr32 __uptr e;
    s32 layer;
    s32 z;
    s32 i;

    Vec4_Set(&uv[0], 0x0p0f, 0x0p0f, 0x800000p-23f, 0x0p0f);
    Vec4_Set(&uv[1], 0x800000p-23f, 0x0p0f, 0x800000p-23f, 0x0p0f);
    Vec4_Set(&uv[2], 0x0p0f, 0x800000p-23f, 0x800000p-23f, 0x0p0f);
    Vec4_Set(&uv[3], 0x800000p-23f, 0x800000p-23f, 0x800000p-23f, 0x0p0f);
    Vu0Cur_ProjectPointsStq(scr, stq, quad, uv, 4);
    for (i = 0; i < 4; i++) {
        if (!EftShotFx_IsOnScreen(&scr[i], 4)) {
            return;
        }
    }
    p = (EftUQuadPkt * __ptr32 __uptr )gOtCur;
    gOtCur = (u32 * __ptr32 __uptr )(p + 1);
    if (p == 0) {
        return;
    }
    p->prim = 0x5C;
    p->tag = 0x20000008;
    p->vif0 = 0x10000000;
    p->vif1 = 0x50000008;
    p->gif0 = 0xE400000000008001;
    p->gif1 = 0x42142142142160;
    p->next = 0;
    p->v[0].rgba[0] = r;
    p->v[0].rgba[1] = g;
    p->v[0].rgba[2] = b;
    p->v[0].rgba[3] = a;
    p->v[0].q = stq[0].z;
    p->v[1].rgba[0] = r;
    p->v[1].rgba[1] = g;
    p->v[1].rgba[2] = b;
    p->v[1].rgba[3] = a;
    p->v[1].q = stq[1].z;
    p->v[2].rgba[0] = r;
    p->v[2].rgba[1] = g;
    p->v[2].rgba[2] = b;
    p->v[2].rgba[3] = a;
    p->v[2].q = stq[2].z;
    p->v[3].rgba[0] = r;
    p->v[3].rgba[1] = g;
    p->v[3].rgba[2] = b;
    p->v[3].rgba[3] = a;
    p->v[3].q = stq[3].z;
    p->v[0].s = stq[0].x;
    p->v[0].t = stq[0].y;
    p->v[1].s = stq[1].x;
    p->v[1].t = stq[1].y;
    p->v[2].s = stq[2].x;
    p->v[2].t = stq[2].y;
    p->v[3].s = stq[3].x;
    p->v[3].t = stq[3].y;
    p->v[0].xyz.x = scr[0].x;
    p->v[0].xyz.y = scr[0].y;
    p->v[0].xyz.z = scr[0].z;
    p->v[0].xyz.f = 0xFF;
    p->v[1].xyz.x = scr[1].x;
    p->v[1].xyz.y = scr[1].y;
    p->v[1].xyz.z = scr[1].z;
    p->v[1].xyz.f = 0xFF;
    p->v[2].xyz.x = scr[2].x;
    p->v[2].xyz.y = scr[2].y;
    p->v[2].xyz.z = scr[2].z;
    p->v[2].xyz.f = 0xFF;
    p->v[3].xyz.x = scr[3].x;
    p->v[3].xyz.y = scr[3].y;
    p->v[3].xyz.z = scr[3].z;
    p->v[3].xyz.f = 0xFF;
    z = (scr[0].z + scr[1].z + scr[2].z + scr[3].z) >> 10;
    p->tex0 = *tex;
    layer = blend;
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
    e->tail->next = (OtPrim * __ptr32 __uptr )p;
    e->tail = (OtPrim * __ptr32 __uptr )p;
}




void EftShotFx_SpawnBodyLines(s32 objId, f32 life, s32 delay) {
    EftUVec pos;
    EftUVec start;
    EftUVec step;
    EftUVec end;
    EftUVec off;
    f32 toward;
    f32 angStep;
    f32 angBase;
    f32 len;
    f32 dist;
    f32 radius;
    f32 ang;
    u32 i;
    s32 steps;
    s32 j;
    s32 k;

    toward = BtlCharApi_GetHeight(objId) * 0xccccccp-28f * 0xa00000p-21f;
    for (i = 0; i < 23 && gEftShotFxSegs[i].node != 4; i++) {
        BtlCharApi_GetNodePos(objId, gEftShotFxSegs[i].node, ((Vec4 * __ptr32 __uptr )(&pos)));
        Vec4_Copy(((Vec4 * __ptr32 __uptr )(&start)), ((Vec4 * __ptr32 __uptr )(&pos)));
        if (gEftShotFxSegs[i].nodeEnd >= 0) {
            BtlCharApi_GetNodePos(objId, gEftShotFxSegs[i].nodeEnd, ((Vec4 * __ptr32 __uptr )(&end)));
            Vec4_Sub(((Vec4 * __ptr32 __uptr )(&end)), ((Vec4 * __ptr32 __uptr )(&end)), ((Vec4 * __ptr32 __uptr )(&pos)));
            dist = Vec3_Length(((Vec4 * __ptr32 __uptr )(&end)));
            if (dist > gEftShotFxSegs[i].spacing) {
                steps = dist / gEftShotFxSegs[i].spacing + 0x800000p-23f;
                Vec3_Scale(((Vec4 * __ptr32 __uptr )(&step)), ((Vec4 * __ptr32 __uptr )(&end)), 0x800000p-23f / steps);
            } else {
                steps = 1;
                Vec4_Set(((Vec4 * __ptr32 __uptr )(&step)), 0x0p0f, 0x0p0f, 0x0p0f, 0x800000p-23f);
            }
        } else {
            steps = 1;
            Vec4_Set(((Vec4 * __ptr32 __uptr )(&step)), 0x0p0f, 0x0p0f, 0x0p0f, 0x800000p-23f);
        }
        for (j = 0; j < steps; j++) {
            angStep = 0xc90fdap-21f / gEftShotFxSegs[i].count;
            angBase = (f32)Port_Rand() / 0xffffffp7f * 0xc90fdap-21f;
            pos.x = start.x + j * step.x;
            pos.y = start.y + j * step.y;
            pos.z = start.z + j * step.z;
            for (k = 0; k < gEftShotFxSegs[i].count; k++) {
                len = ((f32)Port_Rand() / 0xffffffp7f + gEftShotFxSegs[i].lenBase) * (BtlCharApi_GetHeight(objId) * 0xccccccp-28f);
                radius = ((f32)Port_Rand() / 0xffffffp7f * 0x800000p-24f + gEftShotFxSegs[i].radiusBase) *
                         (BtlCharApi_GetHeight(objId) * 0xccccccp-28f);
                ang = EftMath_WrapAngle(angBase + angStep * k);
                off.x = Mathf_SinFast(ang);
                off.y = Mathf_CosFast(ang);
                off.z = 0x0p0f;
                off.w = 0x800000p-23f;
                Vec4_Scale(((Vec4 * __ptr32 __uptr )(&off)), ((Vec4 * __ptr32 __uptr )(&off)), radius * 0xc00000p-23f);
                ({ __auto_type __r2l17 = (delay); __auto_type __r2l18 = (0x04 | 0x20); __auto_type __r2l19 = (life); __auto_type __r2l20 = (0x60 - Port_Rand() % 16); __auto_type __r2l21 = (0x999999p-25f); __auto_type __r2l22 = (0x0p0f); __auto_type __r2l23 = (0x0p0f); __auto_type __r2l24 = (len * 0x800000p-22f); __auto_type __r2l25 = (toward); __auto_type __r2l26 = (off); __auto_type __r2l27 = (pos); EftShotFx_Add(__r2l27, __r2l26, __r2l25, __r2l24, __r2l23, __r2l22, __r2l21, __r2l20, __r2l19, 0, 0, __r2l18, __r2l17); });
            }
        }
    }
}



void EftShotFx_SpawnVanishColumn(s32 objId, f32 life) {
    EftUUpB up = { 0x0p0f, (-0x800000p-23f), 0x0p0f, 0x800000p-23f };
    EftUVec top;
    EftUVec bottom;
    EftUVec base;
    EftUVec axis;
    EftUVec pos;
    EftUVec start;
    EftUVec step;
    EftUVec end;
    EftUVec off;
    f32 height;
    f32 toward;
    f32 growth;
    f32 angStep;
    f32 angBase;
    f32 len;
    f32 dist;
    f32 radius;
    f32 ang;
    u32 i;
    s32 steps;
    s32 j;
    s32 k;

    height = BtlCharApi_GetHeight(objId) * 0x800000p-24f;
    BtlCharApi_GetNodePos(objId, 3, ((Vec4 * __ptr32 __uptr )(&base)));
    Vec4_Scale(((Vec4 * __ptr32 __uptr )(&top)), ((Vec4 * __ptr32 __uptr )(&up)), height * 0x800000p-24f);
    Vec4_Add(((Vec4 * __ptr32 __uptr )(&top)), ((Vec4 * __ptr32 __uptr )(&top)), ((Vec4 * __ptr32 __uptr )(&base)));
    Vec4_Scale(((Vec4 * __ptr32 __uptr )(&bottom)), ((Vec4 * __ptr32 __uptr )(&up)), -height * 0x800000p-24f);
    Vec4_Add(((Vec4 * __ptr32 __uptr )(&bottom)), ((Vec4 * __ptr32 __uptr )(&bottom)), ((Vec4 * __ptr32 __uptr )(&base)));
    Vec4_Sub(((Vec4 * __ptr32 __uptr )(&axis)), ((Vec4 * __ptr32 __uptr )(&bottom)), ((Vec4 * __ptr32 __uptr )(&top)));
    Vec3_Normalize(((Vec4 * __ptr32 __uptr )(&axis)), ((Vec4 * __ptr32 __uptr )(&axis)));
    toward = BtlCharApi_GetHeight(objId) * 0xccccccp-28f * 0xa00000p-21f;
    growth = BtlCharApi_GetHeight(objId) * 0xccccccp-28f * 0xe00000p-21f;
    for (i = 0; i < 6; i++) {
        Vec4_Scale(((Vec4 * __ptr32 __uptr )(&pos)), ((Vec4 * __ptr32 __uptr )(&axis)), height * gEftShotFxRows[i].from);
        Vec4_Add(((Vec4 * __ptr32 __uptr )(&pos)), ((Vec4 * __ptr32 __uptr )(&top)), ((Vec4 * __ptr32 __uptr )(&pos)));
        Vec4_Copy(((Vec4 * __ptr32 __uptr )(&start)), ((Vec4 * __ptr32 __uptr )(&pos)));
        if (gEftShotFxRows[i].to >= 0x0p0f) {
            Vec4_Scale(((Vec4 * __ptr32 __uptr )(&end)), ((Vec4 * __ptr32 __uptr )(&axis)), height * gEftShotFxRows[i].to);
            Vec4_Add(((Vec4 * __ptr32 __uptr )(&end)), ((Vec4 * __ptr32 __uptr )(&top)), ((Vec4 * __ptr32 __uptr )(&end)));
            Vec4_Sub(((Vec4 * __ptr32 __uptr )(&end)), ((Vec4 * __ptr32 __uptr )(&end)), ((Vec4 * __ptr32 __uptr )(&pos)));
            dist = Vec3_Length(((Vec4 * __ptr32 __uptr )(&end)));
            if (dist > gEftShotFxRows[i].spacing) {
                steps = dist / gEftShotFxRows[i].spacing + 0x800000p-23f;
                Vec3_Scale(((Vec4 * __ptr32 __uptr )(&step)), ((Vec4 * __ptr32 __uptr )(&end)), 0x800000p-23f / steps);
            } else {
                steps = 1;
                Vec4_Set(((Vec4 * __ptr32 __uptr )(&step)), 0x0p0f, 0x0p0f, 0x0p0f, 0x800000p-23f);
            }
        } else {
            steps = 1;
            Vec4_Set(((Vec4 * __ptr32 __uptr )(&step)), 0x0p0f, 0x0p0f, 0x0p0f, 0x800000p-23f);
        }
        for (j = 0; j < steps; j++) {
            angStep = 0xc90fdap-21f / gEftShotFxRows[i].count;
            angBase = (f32)Port_Rand() / 0xffffffp7f * 0xc90fdap-21f;
            pos.x = start.x + j * step.x;
            pos.y = start.y + j * step.y;
            pos.z = start.z + j * step.z;
            for (k = 0; k < gEftShotFxRows[i].count; k++) {
                len = ((f32)Port_Rand() / 0xffffffp7f + gEftShotFxRows[i].lenBase) * (BtlCharApi_GetHeight(objId) * 0xccccccp-28f);
                radius = ((f32)Port_Rand() / 0xffffffp7f * 0x800000p-24f + gEftShotFxRows[i].radiusBase) *
                         (BtlCharApi_GetHeight(objId) * 0xccccccp-28f);
                ang = EftMath_WrapAngle(angBase + angStep * k);
                off.x = Mathf_SinFast(ang);
                off.y = Mathf_CosFast(ang);
                off.z = 0x0p0f;
                off.w = 0x800000p-23f;
                Vec4_Scale(((Vec4 * __ptr32 __uptr )(&off)), ((Vec4 * __ptr32 __uptr )(&off)), radius * 0x999999p-23f);
                ({ __auto_type __r2l28 = (0x02 | 0x20 | 0x40); __auto_type __r2l29 = (life); __auto_type __r2l30 = (0x60 - Port_Rand() % 16); __auto_type __r2l31 = (0x999999p-25f); __auto_type __r2l32 = ((-0xa00000p-20f)); __auto_type __r2l33 = (growth); __auto_type __r2l34 = (len * 0x800000p-22f); __auto_type __r2l35 = (toward); __auto_type __r2l36 = (off); __auto_type __r2l37 = (pos); EftShotFx_Add(__r2l37, __r2l36, __r2l35, __r2l34, __r2l33, __r2l32, __r2l31, __r2l30, __r2l29, 0, 0, __r2l28, 0); });
            }
        }
    }
}


void EftShotFx_SpawnAppearColumn(s32 objId, f32 life) {
    EftUUpC up = { 0x0p0f, (-0x800000p-23f), 0x0p0f, 0x800000p-23f };
    EftUVec top;
    EftUVec bottom;
    EftUVec base;
    EftUVec axis;
    EftUVec pos;
    EftUVec start;
    EftUVec step;
    EftUVec end;
    EftUVec off;
    f32 height;
    f32 toward;
    f32 growth;
    f32 angStep;
    f32 angBase;
    f32 len;
    f32 dist;
    f32 radius;
    f32 ang;
    u32 i;
    s32 steps;
    s32 j;
    s32 k;

    height = BtlCharApi_GetHeight(objId) * 0x800000p-24f;
    BtlCharApi_GetNodePos(objId, 3, ((Vec4 * __ptr32 __uptr )(&base)));
    Vec4_Scale(((Vec4 * __ptr32 __uptr )(&top)), ((Vec4 * __ptr32 __uptr )(&up)), height * 0x800000p-24f);
    Vec4_Add(((Vec4 * __ptr32 __uptr )(&top)), ((Vec4 * __ptr32 __uptr )(&top)), ((Vec4 * __ptr32 __uptr )(&base)));
    Vec4_Scale(((Vec4 * __ptr32 __uptr )(&bottom)), ((Vec4 * __ptr32 __uptr )(&up)), -height * 0x800000p-24f);
    Vec4_Add(((Vec4 * __ptr32 __uptr )(&bottom)), ((Vec4 * __ptr32 __uptr )(&bottom)), ((Vec4 * __ptr32 __uptr )(&base)));
    Vec4_Sub(((Vec4 * __ptr32 __uptr )(&axis)), ((Vec4 * __ptr32 __uptr )(&bottom)), ((Vec4 * __ptr32 __uptr )(&top)));
    Vec3_Normalize(((Vec4 * __ptr32 __uptr )(&axis)), ((Vec4 * __ptr32 __uptr )(&axis)));
    toward = BtlCharApi_GetHeight(objId) * 0xccccccp-28f * 0xa00000p-21f;
    growth = BtlCharApi_GetHeight(objId) * 0xccccccp-28f * 0xe00000p-21f;
    for (i = 0; i < 6; i++) {
        Vec4_Scale(((Vec4 * __ptr32 __uptr )(&pos)), ((Vec4 * __ptr32 __uptr )(&axis)), height * gEftShotFxRows[i].from);
        Vec4_Add(((Vec4 * __ptr32 __uptr )(&pos)), ((Vec4 * __ptr32 __uptr )(&top)), ((Vec4 * __ptr32 __uptr )(&pos)));
        Vec4_Copy(((Vec4 * __ptr32 __uptr )(&start)), ((Vec4 * __ptr32 __uptr )(&pos)));
        if (gEftShotFxRows[i].to >= 0x0p0f) {
            Vec4_Scale(((Vec4 * __ptr32 __uptr )(&end)), ((Vec4 * __ptr32 __uptr )(&axis)), height * gEftShotFxRows[i].to);
            Vec4_Add(((Vec4 * __ptr32 __uptr )(&end)), ((Vec4 * __ptr32 __uptr )(&top)), ((Vec4 * __ptr32 __uptr )(&end)));
            Vec4_Sub(((Vec4 * __ptr32 __uptr )(&end)), ((Vec4 * __ptr32 __uptr )(&end)), ((Vec4 * __ptr32 __uptr )(&pos)));
            dist = Vec3_Length(((Vec4 * __ptr32 __uptr )(&end)));
            if (dist > gEftShotFxRows[i].spacing) {
                steps = dist / gEftShotFxRows[i].spacing + 0x800000p-23f;
                Vec3_Scale(((Vec4 * __ptr32 __uptr )(&step)), ((Vec4 * __ptr32 __uptr )(&end)), 0x800000p-23f / steps);
            } else {
                steps = 1;
                Vec4_Set(((Vec4 * __ptr32 __uptr )(&step)), 0x0p0f, 0x0p0f, 0x0p0f, 0x800000p-23f);
            }
        } else {
            steps = 1;
            Vec4_Set(((Vec4 * __ptr32 __uptr )(&step)), 0x0p0f, 0x0p0f, 0x0p0f, 0x800000p-23f);
        }
        for (j = 0; j < steps; j++) {
            angStep = 0xc90fdap-21f / gEftShotFxRows[i].count;
            angBase = (f32)Port_Rand() / 0xffffffp7f * 0xc90fdap-21f;
            pos.x = start.x + j * step.x;
            pos.y = start.y + j * step.y;
            pos.z = start.z + j * step.z;
            for (k = 0; k < gEftShotFxRows[i].count; k++) {
                len = ((f32)Port_Rand() / 0xffffffp7f + gEftShotFxRows[i].lenBase) * (BtlCharApi_GetHeight(objId) * 0xccccccp-28f);
                radius = ((f32)Port_Rand() / 0xffffffp7f * 0x800000p-24f + gEftShotFxRows[i].radiusBase) *
                         (BtlCharApi_GetHeight(objId) * 0xccccccp-28f);
                ang = EftMath_WrapAngle(angBase + angStep * k);
                off.x = Mathf_SinFast(ang);
                off.y = Mathf_CosFast(ang);
                off.z = 0x0p0f;
                off.w = 0x800000p-23f;
                Vec4_Scale(((Vec4 * __ptr32 __uptr )(&off)), ((Vec4 * __ptr32 __uptr )(&off)), radius * 0x999999p-23f);
                ({ __auto_type __r2l38 = (0x02 | 0x10 | 0x80); __auto_type __r2l39 = (life); __auto_type __r2l40 = (0x60 - Port_Rand() % 16); __auto_type __r2l41 = (0x999999p-25f); __auto_type __r2l42 = ((-0x800000p-20f)); __auto_type __r2l43 = (growth); __auto_type __r2l44 = (len * 0xa00000p-20f); __auto_type __r2l45 = (toward); __auto_type __r2l46 = (off); __auto_type __r2l47 = (pos); EftShotFx_Add(__r2l47, __r2l46, __r2l45, __r2l44, __r2l43, __r2l42, __r2l41, __r2l40, __r2l39, 0, 0, __r2l38, 0); });
            }
        }
    }
}



s32 EftShotFx_IsOnScreen(EftUIVec *v, s32 margin) {
    switch (margin) {
    case 0:
        if (v->z <= 0) {
            return 0;
        }
        if (v->x > 0x8FFF) {
            return 0;
        }
        if (v->x <= 0x7000) {
            return 0;
        }
        if (v->y > 0x8DFF) {
            return 0;
        }
        if (v->y <= 0x7200) {
            return 0;
        }
        break;
    case 1:
        if (v->z <= 0) {
            return 0;
        }
        if (v->x > 0x93FF) {
            return 0;
        }
        if (v->x <= 0x6C00) {
            return 0;
        }
        if (v->y > 0x917F) {
            return 0;
        }
        if (v->y <= 0x6E80) {
            return 0;
        }
        break;
    case 2:
        if (v->z <= 0) {
            return 0;
        }
        if (v->x > 0x97FF) {
            return 0;
        }
        if (v->x <= 0x6800) {
            return 0;
        }
        if (v->y > 0x94FF) {
            return 0;
        }
        if (v->y <= 0x6B00) {
            return 0;
        }
        break;
    case 3:
        if (v->z <= 0) {
            return 0;
        }
        if (v->x > 0x9FFF) {
            return 0;
        }
        if (v->x <= 0x6000) {
            return 0;
        }
        if (v->y > 0x9BFF) {
            return 0;
        }
        if (v->y <= 0x6400) {
            return 0;
        }
        break;
    default:
        if (v->z <= 0) {
            return 0;
        }
        if (v->x > 0xFFEF) {
            return 0;
        }
        if (v->x <= 0) {
            return 0;
        }
        if (v->y > 0xFFEF) {
            return 0;
        }
        if (v->y <= 0) {
            return 0;
        }
        break;
    }
    return 1;
}
