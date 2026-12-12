# 1 "/src/port/build/gen/src/src/battle/eft_z.c"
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
# 1 "/src/port/build/gen/src/src/battle/eft_z.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/port/build/gen/src/src/battle/eft_z.c" 2
# 1 "include/battle/eft_y.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/eft_y.h" 2
# 25 "include/battle/eft_y.h"
typedef union EftYVec {
    struct {
                  f32 x;
                  f32 y;
                  f32 z;
                  f32 w;
    };
    f32 v[4];
} __attribute__((aligned(16))) EftYVec;

typedef union EftYVec3 {
    struct {
        f32 x, y, z;
    };
    f32 v[3];
} EftYVec3;

typedef union EftYPair {
    struct {
        f32 a, b;
    };
    f32 v[2];
} EftYPair;


typedef struct EftYVecU {
    f32 x, y, z, w;
} EftYVecU;

typedef union EftYUv {
    struct {
        f32 u, v;
    };
    f32 c[2];
} EftYUv;


typedef struct EftYTex {
               u64 tex0;
               u64 unk8;
} EftYTex;


typedef struct EftYTex8 {
               EftYTex e[8];
               s32 unk80;
               u32 loaded;
} EftYTex8;


typedef struct EftYTex16 {
                EftYTex e[16];
                s32 unk100;
                u32 loaded;
} EftYTex16;


typedef struct EftYTask {
               u8 unk0[0x34];
               void * __ptr32 __uptr unk34;
               void * __ptr32 __uptr work;
} EftYTask;
# 100 "include/battle/eft_y.h"
typedef struct EftQuadDef {
                EftYVec3 a[3];
                EftYVec3 b[3];
                EftYVec3 c[3];
                EftYVec3 d[3];
                EftYVec3 e[3];
                EftYVec3 f[3];
                EftYVec3 g[3];
                EftYVec3 h[3];
                EftYVec3 i[3];
                EftYVec3 j[3];
                EftYPair k[3];
                f32 l[3];
                f32 m[3];
                f32 n[3];
                f32 o[3];
                f32 p[3];
                f32 q[3];
                f32 r[3];
                f32 s[3];
                f32 t[3];
                f32 u[3];
                f32 v[3];
                f32 w[3];
                f32 time;
                f32 split;
                f32 fadeInEnd;
                f32 fadeOutStart;
                f32 speedSplit;
                u8 unk224[0x10];
                s32 flags;
                u8 interval[3];
                u8 count[3];
                u8 layer;
                u8 cols;
                u8 rows;
                u8 frameStep;
} EftQuadDef;


typedef struct EftQuadDef2 {
                EftYVec v0[3];
                EftYVec v1[3];
                EftYVec v2[3];
                EftYVec v3[3];
                f32 c0[3];
                f32 c1[3];
                EftYPair p0[3];
                EftYPair p1[3];
                EftYPair p2[3];
                f32 e[3];
} EftQuadDef2;
# 167 "include/battle/eft_y.h"
typedef struct EftQuad {
                EftYVec pos;
                EftYVec origin;
                EftYVec vel;
                EftYVec accel;
                EftYVec color;
                EftYVec3 colorRamp;
                f32 unk5C;
                EftYVec3 colorBase;
                f32 alphaBase;
                EftYVec3 rot;
                f32 unk7C;
                EftYVec corner[4];
                EftYUv uv[4];
                EftYVec3 rotVel;
                f32 fadeIn;
                f32 fadeOut;
                f32 sizeOscAmp;
                EftYVec3 colorOscAmp;
                f32 speed;
                f32 speedMul;
                f32 speedStep[2];
                f32 sizeOscBase;
                f32 sizeOscTime;
                f32 sizeOscPeriod;
                EftYVec3 colorMul;
                f32 colorOscTime;
                f32 colorOscPeriod;
                f32 halfSize;
                f32 size;
                f32 sizeMul;
                f32 sizeStep[2];
                f32 rampLen;
                f32 rampTime;
                f32 life;
                f32 age;
                f32 frame;
                f32 rampStart;
                f32 rampEnd;
                s32 flags;
                u8 tex;
                u8 unk169[3];
                struct EftQuad * __ptr32 __uptr next;
                struct EftQuad * __ptr32 __uptr prev;
                u8 unk174[0xC];
} EftQuad;




typedef struct EftQuadPool {
                  EftQuad quad[200];
                  s32 next;
                  void * __ptr32 __uptr tasks;
} EftQuadPool;
# 237 "include/battle/eft_y.h"
typedef struct EftQuadDelta {
                EftYVec3 a;
                EftYVec3 b;
                EftYVec3 c;
                EftYVec3 d;
                f32 m;
                f32 n;
                f32 o;
                f32 p;
                f32 q;
                f32 r;
                f32 s;
                f32 t;
                f32 u;
                f32 v;
                f32 w;
                f32 interval;
                f32 count;
                EftYVec3 e;
                EftYVec3 f;
                EftYVec3 g;
                EftYVec3 i;
                EftYVec3 j;
                EftYPair k;
                f32 l;
                f32 unk224[3];
                EftYVecU v0;
                EftYVecU v1;
                EftYVecU v2;
                EftYVecU v3;
                f32 c0;
                f32 c1;
                f32 p0a;
                f32 p1a;
                f32 p2a;
                f32 p0b;
                f32 p1b;
                f32 p2b;
                f32 e2;
} EftQuadDelta;


typedef struct EftQuadCur {
                EftYVec3 a;
                EftYVec3 b;
                EftYVec3 c;
                EftYVec3 d;
                f32 m;
                f32 n;
                f32 o;
                f32 p;
                f32 q;
                f32 r;
                f32 s;
                f32 t;
                f32 u;
                f32 v;
                f32 w;
                EftYVec3 e;
                EftYVec3 f;
                EftYVec3 g;
                EftYVec3 h;
                EftYVec3 i;
                EftYVec3 j;
                EftYPair k;
                f32 l;
                f32 unk34C;
                EftYVecU v0;
                EftYVecU v1;
                EftYVecU v2;
                EftYVecU v3;
                f32 c0;
                f32 c1;
                f32 p0a;
                f32 p1a;
                f32 p2a;
                f32 p0b;
                f32 p1b;
                f32 p2b;
                f32 e2;
                f32 interval;
                f32 count;
} EftQuadCur;


typedef struct EftQuadWork {
                EftQuadDef * __ptr32 __uptr def;
                EftQuadDef2 * __ptr32 __uptr def2;
                EftYTex8 * __ptr32 __uptr tex;
                s32 unkC;
                EftYTex tex0;
                EftYTex tex1;
                EftYVec pos;
                EftYVec dir;
                EftYVec3 angle;
                f32 size;
                f32 life;
                f32 age;
                f32 delay;
                f32 stopDelay;
                f32 fade;
                f32 fadeLeft;
                f32 uv[16][4];
                EftQuadDelta delta;
                f32 animEnd;
                f32 animSplit;
                EftQuadCur cur;
                u8 frames;
                u8 objId;
                u8 texA;
                u8 texB;
                u8 cut;
                u8 unk3C1[3];
                s32 flags;
                EftQuad * __ptr32 __uptr head;
                EftQuad * __ptr32 __uptr tail;
} EftQuadWork;


typedef struct EftQuadArg {
               EftQuadDef * __ptr32 __uptr def;
               EftQuadDef2 * __ptr32 __uptr def2;
               EftYTex8 * __ptr32 __uptr tex;
               s32 padC;
               EftYVec pos;
               EftYVec dir;
               f32 size;
               f32 life;
               s32 objId;
               s32 pad3C;
} EftQuadArg;


typedef struct EftYClipVtx {
               u8 unk0[0x30];
} EftYClipVtx;


typedef struct EftYScr {
              s32 x;
              s32 y;
              s32 z;
              s32 w;
} EftYScr;


typedef struct EftYCol {
              s32 r;
              s32 g;
              s32 b;
              s32 a;
} EftYCol;

typedef struct EftYRgbaq {
              u8 r;
              u8 g;
              u8 b;
              u8 a;
              f32 q;
} EftYRgbaq;

typedef struct EftYSt {
              f32 s;
              f32 t;
} EftYSt;

typedef struct EftYXyzf {
    u64 x : 16;
    u64 y : 16;
    u64 z : 24;
    u64 f : 8;
} EftYXyzf;


typedef struct EftYStripPkt {
               u32 dmaTag;
               struct EftYStripPkt * __ptr32 __uptr next;
               u32 vif0;
               u32 vif1;
               u64 gifTag;
               u64 regs;
               u64 prim;
               u64 tex0;
    struct {
        EftYRgbaq rgbaq;
        EftYSt st;
        EftYXyzf xyz;
    } v[4];
} EftYStripPkt;




typedef struct EftLineDef {
               s32 flags;
               u8 layer;
               u8 unk5[7];
               f32 unkC;
               f32 unk10;
               f32 time;
               f32 split;
               f32 spin[3];
               f32 width[3];
               f32 length[3];
               f32 b0[3];
               f32 b1[3];
               f32 bTime[3];
               f32 c0[3];
               f32 c1[3];
               f32 cTime[3];
               f32 unk88;
               f32 unk8C;
} EftLineDef;


typedef struct EftLineDef2 {
               EftYVec color[3];
               f32 u[3][2];
               f32 v[3][2];
               f32 q[3][2];
               f32 scroll[3];
} EftLineDef2;


typedef struct EftLineCur {
               EftYVec color;
               f32 u0;
               f32 v0;
               f32 q0;
               f32 du;
               f32 dv;
               f32 dq;
               f32 scroll;
               f32 spin;
               f32 width;
               f32 length;
               f32 b0;
               f32 bRange;
               f32 bTime;
               f32 c0;
               f32 cRange;
               f32 cTime;
} EftLineCur;


typedef struct EftLineArg {
               EftYVec pos;
               EftYVec dir;
               s32 objId;
               s32 texIdx;
               f32 life;
               s32 unk2C;
               EftYTex16 * __ptr32 __uptr tex;
               EftLineDef * __ptr32 __uptr def;
               EftLineDef2 * __ptr32 __uptr def2;
               s32 unk3C;
} EftLineArg;


typedef struct EftLineWork {
                EftLineArg arg;
                EftLineCur cur;
                EftYVec color;
                f32 u0;
                f32 unkA4;
                f32 v0;
                f32 unkAC;
                s32 flags;
                u8 unkB4[8];
                f32 du;
                f32 dv;
                u8 unkC4[0x18];
                f32 time;
                f32 animEnd;
                f32 animSplit;
                f32 unkE8[2];
                f32 width;
                f32 length;
                u8 unkF8[0x20];
                EftYTex tex0;
                EftYTex tex1;
                u64 gsTex0;
} EftLineWork;

void EftQuad_StepAll(EftQuadWork *w);
void EftQuad_BuildCorners(EftQuad *q, EftQuadWork *w, EftYVec pos, f32 pitch, f32 yaw);
void EftQuad_DrawAllFacing(EftQuadWork *w, s32 layer);
void EftQuad_DrawAllSprite(EftQuadWork *w, s32 layer);
s32 EftQuad_Emit(EftQuadWork *w);
void EftQuad_ListAppend(EftQuad * __ptr32 __uptr *head, EftQuad * __ptr32 __uptr *tail, EftQuad *q);
void EftQuad_ListRemove(EftQuad * __ptr32 __uptr *head, EftQuad * __ptr32 __uptr *tail, EftQuad *q);
void EftQuad_CalcKeyDeltas(EftYTask *task);
void EftQuad_Animate(EftYTask *task);
void EftQuad_DrawSprite(EftYVec *corner, EftYVec uv0, EftYVec uv1, EftYVec color, s32 layer, s32 texIdx, s32 flip,
                        EftYTex8 *tex);
void EftQuad_DrawFacing(EftYVec *corner, EftYVec uv0, EftYVec uv1, EftYVec color, s32 layer, s32 texIdx, s32 arg6,
                        s32 flip, EftYTex8 *tex);
void EftQuad_SetSheet(EftQuadWork *w, u8 cols, u8 rows);
void EftQuad_SetTex(EftQuadWork *w, EftYTex8 *tex, s32 a, s32 b);
void EftQuad_LoadTex(EftQuadWork *w, EftYTex8 *tex);
void EftQuad_SetLastKey(EftQuadWork *w);
EftYTask *EftQuad_CreateEx(EftQuadDef *def, EftQuadDef2 *def2, EftYTex8 *tex, EftYVec pos, EftYVec dir, f32 size,
                           f32 life);
EftYTask *EftQuad_Create(EftQuadArg *arg);
void EftQuad_StopAlias(EftYTask *task);
void EftQuad_Stop(EftYTask *task);
void EftQuad_SetFade(EftYTask *task, s32 frames);
void EftQuad_SetPosDir(EftYTask *task, EftYVec pos, EftYVec dir);
void EftQuad_Kill(EftYTask *task);
void EftQuad_SetPos(EftYTask *task, EftYVec pos);
void EftQuad_Warp(EftYTask *task, EftYVec pos);
void EftQuad_SetDir(EftYTask *task, EftYVec dir);
void EftQuad_SetSize(EftYTask *task, f32 size);
void EftQuad_SetLife(EftYTask *task, f32 seconds);
void EftQuad_SetTexTable(EftYTask *task, EftYTex8 *tex);
void EftQuad_SetTexPair(EftYTask *task, EftYTex8 *tex, s32 a, s32 b);
void EftQuad_SetDelay(EftYTask *task, s32 frames);
void EftQuad_SetStopDelay(EftYTask *task, s32 frames);
s32 EftQuad_SetViewOnly(EftYTask *task);
s32 EftQuad_IsAlive(EftYTask *task);
void EftQuad_SetOwnOrigin(EftYTask *task, s32 on);
void EftQuad_SetCut(EftYTask *task, s32 cut);

void EftLine_SetTex(EftLineWork *w, EftYTex16 *tex, s32 a, s32 b);
void EftLine_LoadTex(EftLineWork *w, EftLineArg *arg);
void EftLine_SetKey(EftLineCur *out, EftLineArg *arg, s32 key);
void EftLine_Animate(EftLineWork *w);
void EftLine_DrawSprite(EftYTask *task);
void EftLine_DrawClipped(EftYTask *task);
# 3 "/src/port/build/gen/src/src/battle/eft_z.c" 2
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
# 4 "/src/port/build/gen/src/src/battle/eft_z.c" 2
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
# 5 "/src/port/build/gen/src/src/battle/eft_z.c" 2








extern EftQuadPool * __ptr32 __uptr gEftQuadMgr;
extern void * __ptr32 __uptr gEftQuadClass[6];

extern void *memset(void *dst, s32 c, u32 n);
extern f32 Port_atan2f(f32 y, f32 x);
extern f32 Mathf_Asin(f32 x);
extern f32 EftMath_WrapAngle(f32 angle);
extern void Vec4_Set(EftYVec *v, f32 x, f32 y, f32 z, f32 w);
extern void Vec4_Copy(EftYVec *dst, EftYVec *src);
extern void Vec4_Sub(EftYVec *dst, EftYVec *a, EftYVec *b);
extern void Vec4_Add(EftYVec *dst, EftYVec *a, EftYVec *b);
extern void Vec4_Scale(EftYVec *dst, EftYVec *src, f32 s);
extern void Vec3_Add(EftYVec *dst, EftYVec *a, EftYVec *b);
extern void Vec3_Sub(EftYVec *dst, EftYVec *a, EftYVec *b);
extern void Vec3_Scale(EftYVec *dst, EftYVec *src, f32 s);
extern void Vec3_Cross(EftYVec *dst, EftYVec *a, EftYVec *b);
extern void Vec3_Normalize(EftYVec *dst, EftYVec *src);
extern void Vu0Cur_LoadIdentity(void);
extern void Vu0Cur_Push(void);
extern void Vu0Cur_Pop(void);
extern void Vu0Cur_Translate(EftYVec *v);
extern void Vu0Cur_RotateZ(f32 angle);
extern void Vu0Cur_RotateX(f32 angle);
extern void Vu0Cur_RotateY(f32 angle);
extern void Vu0Cur_ScaleDiagUniform(f32 scale);
extern void Vu0Cur_MulVec4(EftYVec *dst, EftYVec *src);
extern s32 Vu0Cur_ProjectPoints(EftYScr *out, EftYVec *pos, s32 count);
extern s32 Vu0Cur_ProjectPointsStq(EftYScr *xyz, EftYVec *stq, EftYVec *pos, EftYVec *uv, s32 n);
extern void ClipVtx_Set(EftYClipVtx *out, EftYVec *pos, EftYVec *st, EftYVec *color);
extern void Vec3_Copy(EftYVec *dst, EftYVec *src);
extern void Vec4_ToInt(EftYCol *dst, EftYVec *src);
extern void Vec4_Clamp(EftYVec *dst, EftYVec *src, f32 lo, f32 hi);
extern void Vec3_ScaleAdd(EftYVec *dst, EftYVec *dir, EftYVec *base, f32 s);
extern void EftGfx_DrawPolyFixedZ(EftYClipVtx *verts, s32 layer, s32 arg2, s32 arg3, s32 front, s32 flip, u64 tex,
                                  s32 z);
extern void EftGfx_DrawPolyScaledZ(EftYClipVtx *verts, s32 layer, s32 arg2, s32 arg3, s32 front, s32 flip, u64 tex,
                                   f32 zScale);
extern u64 EftVram_AddImage(EftYTex *tex, s32 a, s32 b);
extern u64 EftVram_AddClut(EftYTex *tex);
extern EftYTask *BtlTaskList_AddTail(void *list, void *cls, void *arg);
extern s32 EftQuad_InitQuad(EftQuad *q, EftQuadWork *w);

typedef struct EftYCamView {
                u8 unk0[0x220];
                EftYVec pos;
} EftYCamView;
extern EftYCamView * __ptr32 __uptr gBtlCamView;





void EftLine_SetTex(EftLineWork *w, EftYTex16 *tex, s32 a, s32 b) {
    w->tex0 = *(a + tex->e);
    w->tex1 = *(b + tex->e);
    w->arg.texIdx = b;
}


void EftLine_LoadTex(EftLineWork *w, EftLineArg *arg) {
    if (!(arg->tex->loaded & (1 << arg->texIdx))) {
        w->gsTex0 = EftVram_AddImage(&w->tex0, 1, 0);
        w->gsTex0 |= (u64)EftVram_AddClut(&w->tex1) << 37;
        arg->tex->e[arg->texIdx].tex0 = w->gsTex0;
        arg->tex->loaded |= 1 << arg->texIdx;
    } else {
        w->gsTex0 = arg->tex->e[arg->texIdx].tex0;
    }
}


void EftLine_SetKey(EftLineCur *out, EftLineArg *arg, s32 key) {
    EftYVec a;
    EftYVec b;
    EftYVec c;
    EftLineDef * __ptr32 __uptr def = arg->def;
    EftLineDef2 * __ptr32 __uptr def2 = arg->def2;
    s32 i;

    Vec4_Copy(&out->color, &def2->color[key]);
    for (i = 0; i < 2; i++) {
        a.v[i] = def2->u[key][i];
        b.v[i] = def2->v[key][i];
        c.v[i] = def2->q[key][i];
    }
    out->u0 = a.v[0];
    out->du = a.v[1] - a.v[0];
    out->v0 = b.v[0];
    out->q0 = c.v[0];
    out->dv = b.v[1] - b.v[0];
    out->dq = c.v[1] - c.v[0];
    out->scroll = def2->scroll[key] * 0xf00000p-19f;
    out->spin = def->spin[key] * 0xc90fdap-22f;
    out->width = def->width[key];
    out->length = def->length[key];
    a.v[0] = def->b0[key];
    a.v[1] = def->b1[key];
    out->b0 = a.v[0];
    out->bRange = a.v[1] - a.v[0];
    out->bTime = def->bTime[key] * 0xf00000p-19f;
    a.v[0] = def->c0[key];
    a.v[1] = def->c1[key];
    out->c0 = a.v[0];
    out->cRange = a.v[1] - a.v[0];
    out->cTime = def->cTime[key] * 0xf00000p-19f;
}


void EftLine_Animate(EftLineWork *w) {
    EftYVec d;
    EftYVec a;
    EftYVec b;
    EftYVec c;
    EftLineCur * __ptr32 __uptr out = &w->cur;
    EftLineDef * __ptr32 __uptr def = w->arg.def;
    EftLineDef2 * __ptr32 __uptr def2 = w->arg.def2;
    f32 t;
    s32 k0;
    s32 k1;
    s32 i;

    if (w->time < w->animSplit) {
        t = w->time / w->animSplit;
        k0 = 0;
        k1 = 1;
    } else {
        t = w->time - w->animSplit;
        k0 = 1;
        k1 = 2;
        t /= w->animEnd - w->animSplit;
    }
    Vec4_Sub(&d, &def2->color[k1], &def2->color[k0]);
    out->color.v[0] = def2->color[k0].v[0] + d.v[0] * t;
    out->color.v[1] = def2->color[k0].v[1] + d.v[1] * t;
    out->color.v[2] = def2->color[k0].v[2] + d.v[2] * t;
    out->color.v[3] = def2->color[k0].v[3] + d.v[3] * t;
    for (i = 0; i < 2; i++) {
        d.x = def2->u[k1][i] - def2->u[k0][i];
        d.y = def2->v[k1][i] - def2->v[k0][i];
        d.z = def2->q[k1][i] - def2->q[k0][i];
        a.v[i] = def2->u[k0][i] + d.x * t;
        b.v[i] = def2->v[k0][i] + d.y * t;
        c.v[i] = def2->q[k0][i] + d.z * t;
    }
    out->u0 = a.v[0];
    out->du = a.v[1] - a.v[0];
    out->v0 = b.v[0];
    out->q0 = c.v[0];
    out->dv = b.v[1] - b.v[0];
    out->dq = c.v[1] - c.v[0];
    d.x = def2->scroll[k1] - def2->scroll[k0];
    out->scroll = (def2->scroll[k0] + d.x * t) * 0xf00000p-19f;
    d.x = def->spin[k1] - def->spin[k0];
    out->spin = (def->spin[k0] + d.x * t) * 0xc90fdap-22f;
    d.x = def->width[k1] - def->width[k0];
    d.y = def->length[k1] - def->length[k0];
    out->width = def->width[k0] + d.x * t;
    out->length = def->length[k0] + d.y * t;
    d.x = def->b0[k1] - def->b0[k0];
    d.y = def->b1[k1] - def->b1[k0];
    d.z = def->bTime[k1] - def->bTime[k0];
    a.v[0] = def->b0[k0] + d.x * t;
    a.v[1] = def->b1[k0] + d.y * t;
    out->b0 = a.v[0];
    out->bRange = a.v[1] - a.v[0];
    out->bTime = (def->bTime[k0] + d.z * t) * 0xf00000p-19f;
    d.x = def->c0[k1] - def->c0[k0];
    d.y = def->c1[k1] - def->c1[k0];
    d.z = def->cTime[k1] - def->cTime[k0];
    a.v[0] = def->c0[k0] + d.x * t;
    a.v[1] = def->c1[k0] + d.y * t;
    out->c0 = a.v[0];
    out->cRange = a.v[1] - a.v[0];
    out->cTime = (def->cTime[k0] + d.z * t) * 0xf00000p-19f;
}
# 200 "/src/port/build/gen/src/src/battle/eft_z.c"
void EftLine_DrawSprite(EftYTask *task) {
    EftYVec p[4];
    EftYVecU st[4];
    EftYVec stq[4];
    EftYVec cam;
    EftYVec side;
    EftYVec ofs;
    EftYVec len;
    EftYScr scr[4];
    EftYCol col;
    EftLineDef * __ptr32 __uptr def;
    EftLineWork * __ptr32 __uptr w = task->work;
    EftYStripPkt * __ptr32 __uptr pk;
    OtEntry * __ptr32 __uptr e;
    s32 i;
    s32 z;
    s32 layer;

    def = w->arg.def;
    Vec4_Copy(&cam, &gBtlCamView->pos);
    Vec3_Sub(&side, &w->arg.pos, &cam);
    Vec3_Cross(&side, &w->arg.dir, &side);
    Vec3_Normalize(&side, &side);
    Vec3_Scale(&ofs, &side, w->width);
    Vec3_Add(&p[0], &w->arg.pos, &ofs);
    Vec3_Sub(&p[1], &w->arg.pos, &ofs);
    Vec3_Scale(&len, &w->arg.dir, w->length);
    Vec3_Add(&p[2], &p[0], &len);
    Vec3_Add(&p[3], &p[1], &len);
    if (Vu0Cur_ProjectPoints(scr, p, 4)) {
        pk = (EftYStripPkt * __ptr32 __uptr )gOtCur;
        gOtCur = (u32 * __ptr32 __uptr )(pk + 1);
        if (pk != 0) {
            if (def->layer < 2) {
                pk->prim = 0x5C;
                pk->dmaTag = 0x20000008;
                pk->vif0 = 0x10000000;
                pk->vif1 = 0x50000008;
                pk->gifTag = 0xE400000000008001;
                pk->regs = 0x42142142142160;
                pk->next = 0;
            } else {
                pk->prim = 0x25C;
                pk->dmaTag = 0x20000008;
                pk->vif0 = 0x10000000;
                pk->vif1 = 0x50000008;
                pk->gifTag = 0xE400000000008001;
                pk->regs = 0x42142142142170;
                pk->next = 0;
            }
            for (i = 0; i < 4; i++) {
                f32 rhw = 0x800000p-23f / scr[i].w;

                st[i].x = (i % 2) * w->du + w->u0;
                st[i].y = (i / 2) * w->dv + w->v0;
                st[i].z = 0x800000p-23f;
                st[i].w = 0x0p0f;
                Vec3_Scale(&stq[i], (EftYVec * __ptr32 __uptr )&st[i], rhw);
            }
            if (w->flags & 0x20) {
                for (i = 3; i >= 0; i--) {
                    scr[i].z = 0xFFFFFF;
                }
            }
            z = (scr[0].z + scr[1].z + scr[2].z + scr[3].z) >> 10;
            Vec4_ToInt(&col, &w->color);
            pk->v[0].rgbaq.r = col.r;
            pk->v[0].rgbaq.g = col.g;
            pk->v[0].rgbaq.b = col.b;
            pk->v[0].rgbaq.a = col.a;
            pk->v[0].rgbaq.q = stq[0].z;
            pk->v[1].rgbaq.r = col.r;
            pk->v[1].rgbaq.g = col.g;
            pk->v[1].rgbaq.b = col.b;
            pk->v[1].rgbaq.a = col.a;
            pk->v[1].rgbaq.q = stq[1].z;
            pk->v[2].rgbaq.r = col.r;
            pk->v[2].rgbaq.g = col.g;
            pk->v[2].rgbaq.b = col.b;
            pk->v[2].rgbaq.a = col.a;
            pk->v[2].rgbaq.q = stq[2].z;
            pk->v[3].rgbaq.r = col.r;
            pk->v[3].rgbaq.g = col.g;
            pk->v[3].rgbaq.b = col.b;
            pk->v[3].rgbaq.a = col.a;
            pk->v[3].rgbaq.q = stq[3].z;
            pk->v[0].st.s = stq[0].x;
            pk->v[0].st.t = stq[0].y;
            pk->v[1].st.s = stq[1].x;
            pk->v[1].st.t = stq[1].y;
            pk->v[2].st.s = stq[2].x;
            pk->v[2].st.t = stq[2].y;
            pk->v[3].st.s = stq[3].x;
            pk->v[3].st.t = stq[3].y;
            pk->v[0].xyz.x = scr[0].x;
            pk->v[0].xyz.y = scr[0].y;
            pk->v[0].xyz.z = scr[0].z;
            pk->v[0].xyz.f = 0xFF;
            pk->v[1].xyz.x = scr[1].x;
            pk->v[1].xyz.y = scr[1].y;
            pk->v[1].xyz.z = scr[1].z;
            pk->v[1].xyz.f = 0xFF;
            pk->v[2].xyz.x = scr[2].x;
            pk->v[2].xyz.y = scr[2].y;
            pk->v[2].xyz.z = scr[2].z;
            pk->v[2].xyz.f = 0xFF;
            pk->v[3].xyz.x = scr[3].x;
            pk->v[3].xyz.y = scr[3].y;
            pk->v[3].xyz.z = scr[3].z;
            pk->v[3].xyz.f = 0xFF;
            pk->tex0 = w->gsTex0;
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
            e->tail->next = (OtPrim * __ptr32 __uptr )pk;
            e->tail = (OtPrim * __ptr32 __uptr )pk;
        }
    }
}






void EftLine_DrawClipped(EftYTask *task) {
    EftYVec p[4];
    EftYVecU st[4];
    EftYVec cam;
    EftYVec side;
    EftYVec ofs;
    EftYVec len;
    EftYScr scr[4];
    EftYClipVtx v[9];
    EftLineDef * __ptr32 __uptr def;
    EftLineWork * __ptr32 __uptr w;
    s32 i;
    s32 z;

    i = 0;
    w = task->work;
    def = w->arg.def;
    Vec4_Copy(&cam, &gBtlCamView->pos);
    Vec3_Sub(&side, &w->arg.pos, &cam);
    Vec3_Cross(&side, &w->arg.dir, &side);
    Vec3_Normalize(&side, &side);
    Vec3_Scale(&ofs, &side, w->width);
    Vec3_Add(&p[0], &w->arg.pos, &ofs);
    Vec3_Sub(&p[1], &w->arg.pos, &ofs);
    Vec3_Scale(&len, &w->arg.dir, w->length);
    Vec3_Add(&p[2], &p[0], &len);
    Vec3_Add(&p[3], &p[1], &len);
    for (; i < 4; i++) {
        st[i].x = (i % 2) * w->du + w->u0;
        st[i].y = (i / 2) * w->dv + w->v0;
        st[i].z = 0x800000p-23f;
        st[i].w = 0x0p0f;
    }
    Vu0Cur_ProjectPoints(scr, p, 4);
    z = (scr[0].z + scr[1].z + scr[2].z + scr[3].z) >> 10;
    for (i = 0; i < 2; i++) {
        ClipVtx_Set(&v[0], &p[i], (EftYVec * __ptr32 __uptr )&st[i], &w->color);
        ClipVtx_Set(&v[1], &p[i + 1], (EftYVec * __ptr32 __uptr )&st[i + 1], &w->color);
        ClipVtx_Set(&v[2], &p[i + 2], (EftYVec * __ptr32 __uptr )&st[i + 2], &w->color);
        EftGfx_DrawPolyFixedZ(v, def->layer, 0, 0, (w->flags >> 5) & 1, 0, w->gsTex0, z);
    }
}
# 398 "/src/port/build/gen/src/src/battle/eft_z.c"
# 1 "include/battle/eft_z.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/eft_z.h" 2

# 1 "include/sys/list.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/list.h" 2


typedef struct ListNode {
               struct ListNode * __ptr32 __uptr prev;
               struct ListNode * __ptr32 __uptr next;
} ListNode;





typedef struct List {
               ListNode * __ptr32 __uptr head;
               ListNode * __ptr32 __uptr tail;
               union { s32 count; ListNode * __ptr32 __uptr countAlias; };
} List;


typedef struct SListNode {
               struct SListNode * __ptr32 __uptr next;
} SListNode;


typedef struct SList {
               SListNode * __ptr32 __uptr head;
               SListNode * __ptr32 __uptr tail;
               union { s32 count; SListNode * __ptr32 __uptr countAlias; };
} SList;

void List_Copy(List *dst, List *src);
void SList_Copy(SList *dst, SList *src);

void List_Init(List *list);
ListNode *List_GetHead(List *list);
ListNode *List_GetTail(List *list);
s32 List_GetCount(List *list);
void List_PushFront(List *list, ListNode *node);
void List_PushBack(List *list, ListNode *node);
void List_PrependList(List *list, List *other);
void List_AppendList(List *list, List *other);
s32 List_InsertBefore(List *list, ListNode *pos, ListNode *node);
s32 List_InsertAfter(List *list, ListNode *pos, ListNode *node);
ListNode *List_Remove(List *list, ListNode *node);
ListNode *List_PopFront(List *list);
ListNode *List_PopBack(List *list);
ListNode *List_GetPrev(ListNode *node);
ListNode *List_GetNext(ListNode *node);
s32 List_Contains(List *list, ListNode *node);

void SList_Init(SList *list);
SListNode *SList_GetHead(SList *list);
SListNode *SList_GetTail(SList *list);
s32 SList_GetCount(SList *list);
void SList_PushFront(SList *list, SListNode *node);
void SList_PushBack(SList *list, SListNode *node);
void SList_PrependList(SList *list, SList *other);
void SList_AppendList(SList *list, SList *other);
SListNode *SList_PopFront(SList *list);
SListNode *SList_GetNext(SListNode *node);
s32 SList_Contains(SList *list, SListNode *node);
# 7 "include/battle/eft_z.h" 2
# 25 "include/battle/eft_z.h"
typedef union EftZVec {
    f32 v[4];
    struct {
                  f32 x;
                  f32 y;
                  f32 z;
                  f32 w;
    };
} __attribute__((aligned(16))) EftZVec;


typedef struct EftZTask {
               u8 unk0[0x28];
               void * __ptr32 __uptr * __ptr32 __uptr cls;
               u8 unk2C[0xC];
               void * __ptr32 __uptr work;
} EftZTask;




typedef struct EftBillDef {
               s32 flags;

               u8 blend;
               u8 shape;
               u8 cols;
               u8 rows;
               f32 frameTime;
               f32 fadeIn;
               f32 fadeOut;
               f32 keyTime;
               f32 unk18;
               u8 unk1C[0x6C];
               f32 spinRange;
               f32 angleRange;
} EftBillDef;


typedef struct EftBillArg {
               EftZVec pos;
               EftZVec dir;
               s32 chr;
               s32 unk24;
               f32 life;
               f32 size;
               void * __ptr32 __uptr res;
               EftBillDef * __ptr32 __uptr def;
               void * __ptr32 __uptr unk38;
} EftBillArg;


typedef struct EftBillKey {
               Vec4 color;
               f32 pulseCol[3];
               f32 pulseColAmp[3];
               f32 pulseColTime;
               f32 spin;
               f32 w;
               f32 h;
               f32 pulseW;
               f32 pulseWAmp;
               f32 pulseWTime;
               f32 pulseH;
               f32 pulseHAmp;
               f32 pulseHTime;
} EftBillKey;
# 106 "include/battle/eft_z.h"
typedef struct EftBill {
                EftBillArg arg;
                EftBillKey key;
                Vec4 color;
                f32 u0;
                f32 u1;
                f32 v0;
                f32 v1;
                s32 flags;
                u8 type;
                u8 unkB5[2];
                u8 frame;
                s32 frameCount;
                f32 du;
                f32 dv;
                f32 frameTimer;
                f32 frameTime;
                f32 life;
                f32 delay;
                f32 endDelay;
                f32 unkD8;
                f32 keyTimer;
                f32 keyTime;
                f32 unkE4;
                f32 angle;
                f32 spin;
                f32 w;
                f32 h;
                f32 pulseWTimer;
                f32 pulseHTimer;
                f32 pulseColTimer;
                f32 fadeIn;
                f32 fadeOut;
                f32 fadeInLen;
                f32 fadeOutLen;
                u8 unk114[0x24];
                u64 tex;
} EftBill;




typedef struct EftZCol {
    u8 c[4];
} EftZCol;


typedef struct EftGndDustArg {
               EftZVec pos;
               EftZVec dir;
               EftZVec accel;
               u8 colA[4];
               u8 colB[4];
               s8 chr;
               s8 pool;
               s8 blend;
               s8 tex;
               s16 size;
               s16 life;
               s16 fade;
               s16 spin;
               s16 rMin;
               s16 rMax;
               f32 grow;
               f32 bright;
               f32 speed;
               f32 unk54;
               f32 drag;
               f32 unk5C;
               f32 scale;
} EftGndDustArg;
# 185 "include/battle/eft_z.h"
typedef struct EftGndDustPart {
               ListNode link;
               u8 unk8[8];
               Vec4 pos;
               Vec4 base;
               Vec4 dir;
               Vec4 color;
               Vec4 vel;
               Vec4 size;
               Vec4 grow;
               Vec4 accel;
               u8 colA[4];
               u8 colB[4];
               s16 life;
               s16 lifeMax;
               s16 fadeLen;
               s16 fade;
               s16 scale;
               s16 unkA2;
               f32 angle;
               f32 spin;
               f32 speed;
               f32 drag;
               f32 alpha;
               f32 growDamp;
               s32 flags;
} EftGndDustPart;






typedef struct EftGndDustEmit {
               EftGndDustArg arg;
               s32 tick;
               u8 unk74[0xC];
               Vec4 move;
               Vec4 pos;
               Vec4 dir;
               s32 partFlags;
               s32 flags;
               u64 tex;
               u64 texFar;
               List * __ptr32 __uptr free;
               List parts;
               u8 unkD8[8];
} EftGndDustEmit;


typedef struct EftGndDustTex {
               u8 unk0[0x84];
               s32 unk84;
} EftGndDustTex;


typedef struct EftGndDustWork {
                 EftGndDustPart partsA[64];
                 EftGndDustPart partsB[64];
                 List free[2];
                 EftGndDustPart * __ptr32 __uptr pool[2];
                 u8 unk6020[0x208];
                 EftGndDustTex tex;
                 EftGndDustTex * __ptr32 __uptr texPtr;
                 s32 count;
                 u8 unk62B8[8];
                 EftGndDustArg tmpl;


                 EftZTask * __ptr32 __uptr slide[12];
                 EftZTask * __ptr32 __uptr dash[12];




} EftGndDustWork;


typedef struct EftGndDustStage {
               s32 enabled;
               u8 colA[4];
               u8 colB[4];
               f32 speed;
               f32 unk54;
               u16 size;
               u8 rMin;
               u8 rMax;
} EftGndDustStage;

extern s32 * __ptr32 __uptr gEftBillUnused;
extern void * __ptr32 __uptr gEftBillList;
extern void * __ptr32 __uptr gEftGndDustList;
extern EftGndDustWork * __ptr32 __uptr gEftGndDust;


void EftBill_Init(EftZTask *task, EftBillArg *arg);
void EftBill_Term(EftZTask *task);
void EftBill_Update(EftZTask *task);
void EftBill_PostUpdate(EftZTask *task);
void EftBill_Reset(EftZTask *task);
void EftBill_Draw(EftZTask *task);
void EftBillMgr_Init(EftZTask *task);
void EftBillMgr_Term(EftZTask *task);
void EftBillMgr_Update(EftZTask *task);
void EftBillMgr_Reset(EftZTask *task);
EftZTask *EftBill_Create(EftBillArg *arg);
s32 EftBill_Stop(EftZTask *task);
s32 EftBill_Kill(EftZTask *task);
s32 EftBill_IsAlive(EftZTask *task);
s32 EftBill_SetPos(EftZTask *task, Vec4 *pos);
s32 EftBill_SetDir(EftZTask *task, Vec4 *dir);
s32 EftBill_SetSize(EftZTask *task, f32 size);
s32 EftBill_SetDelay(EftZTask *task, f32 frames);
s32 EftBill_SetEndDelay(EftZTask *task, f32 frames);
s32 EftBill_SetUnkD8(EftZTask *task, f32 v);
s32 EftBill_SetTexture(EftZTask *task, s32 a1, s32 a2, s32 a3);
s32 EftBill_SetFront(EftZTask *task);
s32 EftBill_SetType(EftZTask *task, s32 type);


EftZTask *EftGndDust_Create(EftGndDustArg *arg, s32 kind);
void EftGndDust_SpawnDebris(Vec4 *pos, f32 scale, f32 unused, f32 bright);
void EftGndDust_SetSlide(s32 objId, s32 stop, f32 bright);
void EftGndDust_SetDash(s32 objId, s32 stop, f32 bright);
void EftGndDust_SpawnBurst(s32 objId, f32 scale, f32 bright);
void EftGndDust_SpawnLanding(s32 objId, Vec4 *pos, Vec4 *normal, f32 bright);
void EftGndDust_SpawnLandingScaled(s32 objId, Vec4 *pos, Vec4 *dir, f32 bright, f32 scale);
void EftGndDust_Stub(s32 objId, f32 scale);
void EftGndDust_SpawnImpact(s32 objId, Vec4 *pos, f32 bright);
EftGndDustArg *EftGndDust_GetTemplate(void);
void EftGndDust_InitTemplate(void);
void EftGndDust_UpdateParts(EftGndDustEmit *w);
void EftGndDust_LerpColor(Vec4 *out, u8 *a, u8 *b, f32 t);
List *EftGndDust_GetFreeList(s32 pool);
EftGndDustPart *EftGndDust_AllocPart(List *list, List *free);
# 330 "include/battle/eft_z.h"
typedef struct EftZView {
                u8 unk0[0x140];
                Mtx44 world2screen;
                u8 unk180[0xA0];
                Vec4 eye;
} EftZView;

extern EftZView * __ptr32 __uptr gBtlCamView__p2;

extern void * __ptr32 __uptr D_002C40F0[];
extern void * __ptr32 __uptr D_002C4120[];
extern void * __ptr32 __uptr D_002C4138[];
extern void * __ptr32 __uptr D_002C4150[];
extern void * __ptr32 __uptr D_002C4168[];
extern void * __ptr32 __uptr D_002C4180[];
extern void * __ptr32 __uptr D_002C4198[];

extern s32 Port_Rand(void);
extern void *memset(void *dst, s32 c, u32 n);
extern f32 Rand_Float01(void);
extern f32 Mathf_SinFast(f32 angle);
extern f32 Mathf_CosFast(f32 angle);
extern void Vec4_Set__p2(Vec4 *dst, f32 x, f32 y, f32 z, f32 w);
extern void Vec4_Copy__p2(Vec4 *dst, Vec4 *src);
extern void func_00121FB8__p2(Vec4 *dst, Vec4 *src);
extern void Vec4_Add__p2(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec3_Add__p2(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec3_Sub__p2(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec4_Scale__p2(Vec4 *dst, Vec4 *src, f32 s);
extern void Vec3_Scale__p2(Vec4 *dst, Vec4 *src, f32 s);
extern f32 Vec3_Dot(Vec4 *a, Vec4 *b);
extern void Vec3_Normalize__p2(Vec4 *dst, Vec4 *src);
extern void Vec3_Lerp(Vec4 *out, Vec4 *up, Vec4 *dir, f32 angle);
extern f32 Vec3_LengthSq(Vec4 *v);
extern void Vu0Cur_Push(void);
extern void Vu0Cur_LoadMtx(Mtx44 *m);
extern void Vu0Cur_Pop(void);
extern f32 EftMath_WrapAngle(f32 angle);


extern void EftGfx_DrawSprite(Vec4 *pos, Vec4 *color, f32 w, f32 h, f32 u0, f32 v0, f32 u1, f32 v1, f32 rot, s32 blend, s32 front, u64 tex0);

extern void EftPrim_DrawQuadDepth(Vec4 *pos, Vec4 *color, s32 blend, s32 front, u64 tex0, f32 w, f32 h, f32 u0, f32 v0, f32 u1, f32 v1, f32 rot);




extern s32 BtlPool_GetCurrent(void);
extern void *BtlPool_Alloc(s32 slot, s32 size);
extern void BtlPool_Free(s32 slot, void *ptr);
extern void *BtlTask_CreateChildList(EftZTask *task, s32 count, s32 workSize);
extern EftZTask *BtlTaskList_AddTail__p2(void *list, void *cls, void *arg);
extern void BtlTask_SetDead(EftZTask *task);
extern void EftTexSet_Load8(EftGndDustTex *tex, s32 *data);
extern s32 *BtlScene_GetCommonEntry(s32 idx);
extern s32 BtlScene_IsEffectStopped(s32 objId, s32 kind);
extern s32 BtlScene_IsEffectHidden(s32 objId, s32 kind);
extern s32 BtlScene_IsCharInView(s32 objId);
extern s32 BtlScene_IsTimeStopped(void);
extern f32 BtlScene_GetCharScale(s32 chr);
extern void BtlCharApi_GetPos(s32 objId, Vec4 *out);
extern void BtlCharApi_GetDir(s32 objId, Vec4 *out);
extern void BtlCharApi_GetFrameMove(s32 objId, Vec4 *out);
extern EftGndDustStage *BtlStage_GetList68(void);


extern void EftLine_SetTex__p2(EftBill *w, void *res, s32 a2, s32 a3);
extern void EftLine_LoadTex__p2(EftBill *w, EftBill *w2);
extern void EftLine_SetKey__p2(EftBillKey *key, EftBill *w, s32 mode);
extern void EftLine_Animate__p2(EftBill *w);
extern void EftLine_DrawSprite__p2(EftZTask *task);
extern void EftLine_DrawClipped__p2(EftZTask *task);


extern EftGndDustPart *EftGndDust_MoveNode(List *list, List *free, EftGndDustPart *part);
extern u64 EftGndDust_GetTex(EftGndDustTex *tex, s32 idx);
extern void EftGndDust_GetLightColors(u8 *colA, u8 *colB);
extern EftGndDustPart *EftGndDust_SpawnPiece(EftGndDustEmit *w, EftGndDustArg *arg, s32 flags, f32 a, f32 angle);

extern EftGndDustPart *EftGndDust_SpawnPieceEx(EftGndDustEmit *w, Vec4 *pos, Vec4 *dir, u8 *colA, u8 *colB, f32 f12, f32 f13, f32 f14,
                          f32 f15, f32 f16, f32 f17, f32 spin, f32 f19, s16 life, s16 fade, s32 size, f32 s0, f32 grow,
                          s32 flags);
extern void EftGndDust_SpawnBodyDust(EftGndDustEmit *w, EftGndDustArg *arg, f32 a, f32 b);
extern void EftGndDust_SpawnChip(EftGndDustEmit *w, EftGndDustArg *arg, Vec4 *dir, u8 *colA, u8 *colB, s32 a5, s32 a6);

extern void EftGndDust_DrawPiece(Vec4 *pos, Vec4 *color, Vec4 *dir, s32 blend, u64 tex0, s32 far, f32 w, f32 h, f32 rot);






static inline void EftGndDust_FreeParts(EftGndDustEmit *w) {
    EftGndDustPart * __ptr32 __uptr p = (EftGndDustPart * __ptr32 __uptr )List_GetHead(&w->parts);

    while (p != 0) {
        p->flags &= ~0x2;
        p = EftGndDust_MoveNode(&w->parts, w->free, p);
        gEftGndDust->count--;
    }
}
# 399 "/src/port/build/gen/src/src/battle/eft_z.c" 2
# 444 "/src/port/build/gen/src/src/battle/eft_z.c"
void EftBill_Init(EftZTask *task, EftBillArg *arg) {
    EftBill * __ptr32 __uptr w = task->work;
    EftBillDef * __ptr32 __uptr def = arg->def;
    EftBillKey * __ptr32 __uptr key = &w->key;
    f32 a;

    memset(w, 0, sizeof(EftBill));
    w->arg = *arg;
    w->flags |= 0x1;
    if (arg->life <= 0x0p0f) {
        w->flags |= 0x10;
    } else {
        w->life = arg->life * 0xf00000p-19f;
    }
    if (def->flags & 1) {
        w->keyTime = def->keyTime * 0xf00000p-19f;
        w->unkE4 = w->keyTime * def->unk18;
        ((__typeof__(*(((void (* __ptr32 __uptr )(EftBillKey *key, EftBill *w, s32 mode))EftLine_SetKey))) *)(((void (* __ptr32 __uptr )(EftBillKey *key, EftBill *w, s32 mode))EftLine_SetKey)))(key, w, 0);
    } else {
        ((__typeof__(*(((void (* __ptr32 __uptr )(EftBillKey *key, EftBill *w, s32 mode))EftLine_SetKey))) *)(((void (* __ptr32 __uptr )(EftBillKey *key, EftBill *w, s32 mode))EftLine_SetKey)))(key, w, 2);
    }
    w->angle = def->angleRange * ((f32)Port_Rand() / 0xffffffp7f) * 0xc90fdap-22f;
    w->spin = def->spinRange * ((f32)Port_Rand() / 0xffffffp7f) * 0xc90fdap-22f;
    w->w = key->w;
    w->h = key->h;
    ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec3_Copy))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec3_Copy)))(&w->color, &key->color);
    w->color.w = 0x0p0f;
    a = w->color.w;
    w->fadeInLen = def->fadeIn * 0xf00000p-19f;
    if (w->fadeInLen <= a) {
        w->flags |= 0x40;
    }
    w->fadeOutLen = def->fadeOut * 0xf00000p-19f;
    if (w->fadeOutLen <= a) {
        w->flags |= 0x80;
    } else {
        w->fadeOut = w->fadeOutLen;
    }
    if (def->flags & 8) {
        w->frameCount = def->cols * def->rows;
        w->frameTime = def->frameTime * 0xf00000p-19f;
        w->du = 0x800000p-23f / def->cols;
        w->dv = 0x800000p-23f / def->rows;
    } else {
        w->u0 = 0x0p0f;
        w->v1 = w->u1 = w->dv = w->du = 0x800000p-23f;
        w->v0 = 0x0p0f;
    }
    ((__typeof__(*(((void (* __ptr32 __uptr )(EftBill *w, void *res, s32 a2, s32 a3))EftLine_SetTex))) *)(((void (* __ptr32 __uptr )(EftBill *w, void *res, s32 a2, s32 a3))EftLine_SetTex)))(w, arg->res, arg->unk24, arg->unk24);
}


void EftBill_Term(EftZTask *task) {
    EftBill * __ptr32 __uptr w = task->work;

    w->flags = 0;
}



void EftBill_Update(EftZTask *task) {
    EftBill * __ptr32 __uptr w = task->work;
    EftBillDef * __ptr32 __uptr def = w->arg.def;
    EftBillKey * __ptr32 __uptr key;
    f32 r;
    f32 k;

    if (!BtlScene_IsEffectStopped(w->arg.chr, w->type)) {
        if (w->delay <= 0x0p0f) {
            key = &w->key;
            w->angle += key->spin + w->spin;
            w->angle = EftMath_WrapAngle(w->angle);
            w->w = key->w;
            w->h = key->h;
            if (def->flags & 4) {
                if (key->pulseWTime > 0x0p0f) {
                    r = w->pulseWTimer / key->pulseWTime;
                    k = key->pulseW + key->pulseWAmp * r;
                    w->w *= k;
                    if (!(w->flags & 0x100)) {
                        w->pulseWTimer += 0x800000p-23f;
                        if (key->pulseWTime <= w->pulseWTimer) {
                            w->pulseWTimer = key->pulseWTime;
                            w->flags |= 0x100;
                        }
                    } else {
                        w->pulseWTimer -= 0x800000p-23f;
                        if (w->pulseWTimer <= 0x0p0f) {
                            w->pulseWTimer = 0x0p0f;
                            w->flags &= ~0x100;
                        }
                    }
                }
                if (key->pulseHTime > 0x0p0f) {
                    r = w->pulseHTimer / key->pulseHTime;
                    k = key->pulseH + key->pulseHAmp * r;
                    w->h *= k;
                    if (!(w->flags & 0x200)) {
                        w->pulseHTimer += 0x800000p-23f;
                        if (key->pulseHTime <= w->pulseHTimer) {
                            w->pulseHTimer = key->pulseHTime;
                            w->flags |= 0x200;
                        }
                    } else {
                        w->pulseHTimer -= 0x800000p-23f;
                        if (w->pulseHTimer <= 0x0p0f) {
                            w->pulseHTimer = 0x0p0f;
                            w->flags &= ~0x200;
                        }
                    }
                }
            }
            w->w *= w->arg.size;
            w->h *= w->arg.size;
            if (def->flags & 8) {
                w->u0 = (f32)(w->frame % def->cols) * w->du;
                w->u1 = w->u0 + w->du;
                w->v0 = (f32)(w->frame / def->cols) * w->dv;
                w->v1 = w->v0 + w->dv;
                w->frameTimer += 0x800000p-23f;
                if (w->frameTime <= w->frameTimer) {
                    w->frameTimer -= w->frameTime;
                    w->frame++;
                    if (w->frame >= w->frameCount) {
                        w->frame = 0;
                    }
                }
            }
            ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec4_Copy))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec4_Copy)))(&w->color, &key->color);
            if (!(w->flags & 0x40)) {
                r = w->fadeIn / w->fadeInLen;
                w->fadeIn += 0x800000p-23f;
                w->color.w *= r;
                if (w->fadeInLen <= w->fadeIn) {
                    w->flags |= 0x40;
                    w->color.w = key->color.w;
                }
            }
            if ((w->flags & 0x2) && w->endDelay <= 0x0p0f) {
                if (!(w->flags & 0x80)) {
                    r = w->fadeOut / w->fadeOutLen;
                    w->fadeOut -= 0x800000p-23f;
                    w->color.w *= r;
                    if (w->fadeOut <= 0x0p0f) {
                        w->color.w = 0x0p0f;
                        w->flags |= 0x80;
                    }
                } else {
                    w->color.w = 0x0p0f;
                }
            }
            if ((def->flags & 0x10) && key->pulseColTime > 0x0p0f) {
                r = w->pulseColTimer / key->pulseColTime;
                k = key->pulseCol[0] + key->pulseColAmp[0] * r;
                w->color.x *= k;
                k = key->pulseCol[1] + key->pulseColAmp[1] * r;
                w->color.y *= k;
                k = key->pulseCol[2] + key->pulseColAmp[2] * r;
                w->color.z *= k;
                if (!(w->flags & 0x400)) {
                    w->pulseColTimer += 0x800000p-23f;
                    if (key->pulseColTime <= w->pulseColTimer) {
                        w->pulseColTimer = key->pulseColTime;
                        w->flags |= 0x400;
                    }
                } else {
                    w->pulseColTimer -= 0x800000p-23f;
                    if (w->pulseColTimer <= 0x0p0f) {
                        w->pulseColTimer = 0x0p0f;
                        w->flags &= ~0x400;
                    }
                }
            }
            if (w->color.w <= 0x0p0f || w->w <= 0x0p0f || w->h <= 0x0p0f) {
                w->flags &= ~0x8;
            } else {
                w->flags |= 0x8;
            }
            if ((def->flags & 1) && w->keyTimer <= w->keyTime) {
                ((__typeof__(*(((void (* __ptr32 __uptr )(EftBill *w))EftLine_Animate))) *)(((void (* __ptr32 __uptr )(EftBill *w))EftLine_Animate)))(w);
                w->keyTimer += 0x800000p-23f;
                if (w->keyTime <= w->keyTimer) {
                    ((__typeof__(*(((void (* __ptr32 __uptr )(EftBillKey *key, EftBill *w, s32 mode))EftLine_SetKey))) *)(((void (* __ptr32 __uptr )(EftBillKey *key, EftBill *w, s32 mode))EftLine_SetKey)))(key, w, 2);
                }
            }
            if (!(w->flags & 0x10)) {
                w->life -= 0x800000p-23f;
                if (w->life <= 0x0p0f) {
                    w->flags |= 0x2;
                    if (w->unkD8 > 0x0p0f) {
                        w->flags |= 0x800;
                    }
                }
            }
        } else {
            w->delay -= 0x800000p-23f;
        }
        if (w->flags & 0x2) {
            if (w->endDelay > 0x0p0f) {
                w->endDelay -= 0x800000p-23f;
            }
            if (w->endDelay <= 0x0p0f && w->color.w <= 0x0p0f) {
                w->flags |= 0x4;
            }
        }
    }
    if (w->flags & 0x4) {
        BtlTask_SetDead(task);
    } else {
        ((__typeof__(*(((void (* __ptr32 __uptr )(EftBill *w, EftBill *w2))EftLine_LoadTex))) *)(((void (* __ptr32 __uptr )(EftBill *w, EftBill *w2))EftLine_LoadTex)))(w, w);
    }
}


void EftBill_PostUpdate(EftZTask *task) {
}


void EftBill_Reset(EftZTask *task) {
    BtlTask_SetDead(task);
}


void EftBill_Draw(EftZTask *task) {
    EftBill * __ptr32 __uptr w = task->work;
    EftBillDef * __ptr32 __uptr def = w->arg.def;

    if (BtlScene_IsEffectHidden(w->arg.chr, w->type)) {
        return;
    }
    if ((w->flags & 0x20) && !BtlScene_IsCharInView(w->arg.chr)) {
        return;
    }
    if (!(w->flags & 0x8)) {
        return;
    }
    Vu0Cur_Push();
    Vu0Cur_LoadMtx(&((EftZView * __ptr32 __uptr )gBtlCamView)->world2screen);
    switch (def->shape) {
    case 0:
        if (def->flags & 2) {
            EftPrim_DrawQuadDepth(((Vec4 * __ptr32 __uptr )(&w->arg.pos)), &w->color, def->blend, w->flags & 0x20, w->tex, w->w * 0x800000p-27f, w->h * 0x800000p-27f, w->u0, w->v0, w->u1, w->v1, w->angle);
        } else {
            EftGfx_DrawSprite(((Vec4 * __ptr32 __uptr )(&w->arg.pos)), &w->color, w->w, w->h, w->u0, w->v0, w->u1, w->v1, w->angle, def->blend, w->flags & 0x20, w->tex);
        }
        break;
    case 1:
        if (def->flags & 2) {
            ((__typeof__(*(((void (* __ptr32 __uptr )(EftZTask *task))EftLine_DrawClipped))) *)(((void (* __ptr32 __uptr )(EftZTask *task))EftLine_DrawClipped)))(task);
        } else {
            ((__typeof__(*(((void (* __ptr32 __uptr )(EftZTask *task))EftLine_DrawSprite))) *)(((void (* __ptr32 __uptr )(EftZTask *task))EftLine_DrawSprite)))(task);
        }
        break;
    }
    Vu0Cur_Pop();
}


void EftBillMgr_Init(EftZTask *task) {
    gEftBillUnused = ({ __auto_type __r2l1 = (BtlPool_GetCurrent()); BtlPool_Alloc(__r2l1, 4); });
    *gEftBillUnused = 0;
    gEftBillList = BtlTask_CreateChildList(task, 40, sizeof(EftBill));
}


void EftBillMgr_Term(EftZTask *task) {
    ({ __auto_type __r2l2 = (gEftBillUnused); __auto_type __r2l3 = (BtlPool_GetCurrent()); BtlPool_Free(__r2l3, __r2l2); });
    gEftBillUnused = 0;
}


void EftBillMgr_Update(EftZTask *task) {
}


void EftBillMgr_Reset(EftZTask *task) {
}


EftZTask *EftBill_Create(EftBillArg *arg) {
    EftBillArg a = *arg;

    return ((__typeof__(*(((EftZTask * __ptr32 __uptr (* __ptr32 __uptr )(void *list, void *cls, void *arg))BtlTaskList_AddTail))) *)(((EftZTask * __ptr32 __uptr (* __ptr32 __uptr )(void *list, void *cls, void *arg))BtlTaskList_AddTail)))(gEftBillList, D_002C40F0, &a);
}


static inline EftBill *EftBill_GetWork(EftZTask *task) {
    if (task != 0 && *task->cls == (void * __ptr32 __uptr )EftBill_Update) {
        return task->work;
    }
    return 0;
}


s32 EftBill_Stop(EftZTask *task) {
    EftBill * __ptr32 __uptr w;

    if (task == 0) {
        return 0;
    }
    if (*task->cls != (void * __ptr32 __uptr )EftBill_Update) {
        return 0;
    }
    w = task->work;
    if (!(w->flags & 0x1)) {
        return 0;
    }
    w->flags |= 0x2;
    if (w->unkD8 > 0x0p0f) {
        w->flags |= 0x800;
    }
    return 1;
}


s32 EftBill_Kill(EftZTask *task) {
    EftBill * __ptr32 __uptr w;

    if (task == 0) {
        return 0;
    }
    if (*task->cls != (void * __ptr32 __uptr )EftBill_Update) {
        return 0;
    }
    w = task->work;
    if (!(w->flags & 0x1)) {
        return 0;
    }
    w->flags |= 0x4;
    return 1;
}


s32 EftBill_IsAlive(EftZTask *task) {
    EftBill * __ptr32 __uptr w;

    if (task == 0) {
        return 0;
    }
    if (*task->cls != (void * __ptr32 __uptr )EftBill_Update) {
        return 0;
    }
    w = task->work;
    return (w->flags & 0x1) ? w->flags != 0 : 0;
}


s32 EftBill_SetPos(EftZTask *task, Vec4 *pos) {
    EftBill * __ptr32 __uptr w;

    if (task == 0) {
        return 0;
    }
    if (*task->cls != (void * __ptr32 __uptr )EftBill_Update) {
        return 0;
    }
    w = task->work;
    if (!(w->flags & 0x1)) {
        return 0;
    }
    ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec3_Copy))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec3_Copy)))(((Vec4 * __ptr32 __uptr )(&w->arg.pos)), pos);
    return 1;
}


s32 EftBill_SetDir(EftZTask *task, Vec4 *dir) {
    EftBill * __ptr32 __uptr w;

    if (task == 0) {
        return 0;
    }
    if (*task->cls != (void * __ptr32 __uptr )EftBill_Update) {
        return 0;
    }
    w = task->work;
    if (!(w->flags & 0x1)) {
        return 0;
    }
    ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec3_Normalize))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec3_Normalize)))(((Vec4 * __ptr32 __uptr )(&w->arg.dir)), dir);
    w->arg.dir.w = 0x800000p-23f;
    return 1;
}


s32 EftBill_SetSize(EftZTask *task, f32 size) {
    EftBill * __ptr32 __uptr w;

    if (task == 0) {
        return 0;
    }
    if (*task->cls != (void * __ptr32 __uptr )EftBill_Update) {
        return 0;
    }
    w = task->work;
    if (!(w->flags & 0x1)) {
        return 0;
    }
    w->arg.size = size;
    return 1;
}


s32 EftBill_SetDelay(EftZTask *task, f32 frames) {
    EftBill * __ptr32 __uptr w;

    if (task == 0) {
        return 0;
    }
    if (*task->cls != (void * __ptr32 __uptr )EftBill_Update) {
        return 0;
    }
    w = task->work;
    if (!(w->flags & 0x1)) {
        return 0;
    }
    w->delay = frames;
    return 1;
}


s32 EftBill_SetEndDelay(EftZTask *task, f32 frames) {
    EftBill * __ptr32 __uptr w;

    if (task == 0) {
        return 0;
    }
    if (*task->cls != (void * __ptr32 __uptr )EftBill_Update) {
        return 0;
    }
    w = task->work;
    if (!(w->flags & 0x1)) {
        return 0;
    }
    w->endDelay = frames;
    return 1;
}


s32 EftBill_SetUnkD8(EftZTask *task, f32 v) {
    EftBill * __ptr32 __uptr w;

    if (task == 0) {
        return 0;
    }
    if (*task->cls != (void * __ptr32 __uptr )EftBill_Update) {
        return 0;
    }
    w = task->work;
    if (!(w->flags & 0x1)) {
        return 0;
    }
    w->unkD8 = v;
    return 1;
}






s32 EftBill_SetTexture(EftZTask *task, s32 a1, s32 a2, s32 a3) {
    EftBill * __ptr32 __uptr w;

    if (task == 0) {
        return 0;
    }
    if (*task->cls != (void * __ptr32 __uptr )EftBill_Update) {
        return 0;
    }
    w = task->work;
    if (!(w->flags & 0x1)) {
        return 0;
    }
    ((__typeof__(*(((void (* __ptr32 __uptr )(EftBill *w, void *res, s32 a2, s32 a3))EftLine_SetTex))) *)(((void (* __ptr32 __uptr )(EftBill *w, void *res, s32 a2, s32 a3))EftLine_SetTex)))(w, (void * __ptr32 __uptr )a1, a2, a3);
    return 1;
}


s32 EftBill_SetFront(EftZTask *task) {
    EftBill * __ptr32 __uptr w;

    if (task == 0) {
        return 0;
    }
    if (*task->cls != (void * __ptr32 __uptr )EftBill_Update) {
        return 0;
    }
    w = task->work;
    if (!(w->flags & 0x1)) {
        return 0;
    }
    w->flags |= 0x20;
    return 1;
}


s32 EftBill_SetType(EftZTask *task, s32 type) {
    EftBill * __ptr32 __uptr w;

    if (task == 0) {
        return 0;
    }
    if (*task->cls != (void * __ptr32 __uptr )EftBill_Update) {
        return 0;
    }
    w = task->work;
    if (!(w->flags & 0x1)) {
        return 0;
    }
    w->type = type;
    return 1;
}




EftZTask *EftGndDust_Create(EftGndDustArg *arg, s32 kind) {
    EftZTask * __ptr32 __uptr task = 0;

    if (gEftGndDust == 0) {
        return 0;
    }
    switch (kind) {
    case 0:
        task = ((__typeof__(*(((EftZTask * __ptr32 __uptr (* __ptr32 __uptr )(void *list, void *cls, void *arg))BtlTaskList_AddTail))) *)(((EftZTask * __ptr32 __uptr (* __ptr32 __uptr )(void *list, void *cls, void *arg))BtlTaskList_AddTail)))(gEftGndDustList, D_002C4120, arg);
        break;
    case 1:
        task = ((__typeof__(*(((EftZTask * __ptr32 __uptr (* __ptr32 __uptr )(void *list, void *cls, void *arg))BtlTaskList_AddTail))) *)(((EftZTask * __ptr32 __uptr (* __ptr32 __uptr )(void *list, void *cls, void *arg))BtlTaskList_AddTail)))(gEftGndDustList, D_002C4138, arg);
        break;
    case 2:
        task = ((__typeof__(*(((EftZTask * __ptr32 __uptr (* __ptr32 __uptr )(void *list, void *cls, void *arg))BtlTaskList_AddTail))) *)(((EftZTask * __ptr32 __uptr (* __ptr32 __uptr )(void *list, void *cls, void *arg))BtlTaskList_AddTail)))(gEftGndDustList, D_002C4150, arg);
        break;
    case 3:
        task = ((__typeof__(*(((EftZTask * __ptr32 __uptr (* __ptr32 __uptr )(void *list, void *cls, void *arg))BtlTaskList_AddTail))) *)(((EftZTask * __ptr32 __uptr (* __ptr32 __uptr )(void *list, void *cls, void *arg))BtlTaskList_AddTail)))(gEftGndDustList, D_002C4168, arg);
        break;
    case 4:
        task = ((__typeof__(*(((EftZTask * __ptr32 __uptr (* __ptr32 __uptr )(void *list, void *cls, void *arg))BtlTaskList_AddTail))) *)(((EftZTask * __ptr32 __uptr (* __ptr32 __uptr )(void *list, void *cls, void *arg))BtlTaskList_AddTail)))(gEftGndDustList, D_002C4180, arg);
        break;
    case 5:
        task = ((__typeof__(*(((EftZTask * __ptr32 __uptr (* __ptr32 __uptr )(void *list, void *cls, void *arg))BtlTaskList_AddTail))) *)(((EftZTask * __ptr32 __uptr (* __ptr32 __uptr )(void *list, void *cls, void *arg))BtlTaskList_AddTail)))(gEftGndDustList, D_002C4198, arg);
        break;
    }
    return task;
}


void EftGndDust_SpawnDebris(Vec4 *pos, f32 scale, f32 unused, f32 bright) {
    EftGndDustArg * __ptr32 __uptr arg;

    if (gEftGndDust != 0) {
        arg = EftGndDust_GetTemplate();
        *((Vec4 * __ptr32 __uptr )(&arg->pos)) = *pos;
        arg->scale = scale;
        arg->bright = bright;
        EftGndDust_Create(arg, 0);
    }
}



void EftGndDust_SetSlide(s32 objId, s32 stop, f32 bright) {
    EftGndDustArg arg;
    EftGndDustEmit * __ptr32 __uptr w;

    if (gEftGndDust == 0) {
        return;
    }
    if (gEftGndDust->slide[objId] == 0) {
        memset(&arg, 0, sizeof(arg));
        ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, f32 x, f32 y, f32 z, f32 w))Vec4_Set))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, f32 x, f32 y, f32 z, f32 w))Vec4_Set)))(((Vec4 * __ptr32 __uptr )(&arg.pos)), 0x0p0f, 0x0p0f, 0x0p0f, 0x800000p-23f);
        ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, f32 x, f32 y, f32 z, f32 w))Vec4_Set))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, f32 x, f32 y, f32 z, f32 w))Vec4_Set)))(((Vec4 * __ptr32 __uptr )(&arg.dir)), 0x0p0f, (-0x800000p-23f), 0x0p0f, 0x800000p-23f);
        ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, f32 x, f32 y, f32 z, f32 w))Vec4_Set))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, f32 x, f32 y, f32 z, f32 w))Vec4_Set)))(((Vec4 * __ptr32 __uptr )(&arg.accel)), 0x0p0f, 0x0p0f, 0x0p0f, 0x800000p-23f);
        EftGndDust_GetLightColors(arg.colA, arg.colB);
        arg.chr = objId;
        arg.pool = 1;
        arg.blend = 0;
        arg.tex = 0;
        arg.size = 50;
        arg.life = 15;
        arg.fade = 10;
        arg.spin = 0;
        arg.rMin = 0;
        arg.rMax = 0;
        arg.grow = 0xccccccp-27f;
        arg.bright = bright;
        arg.speed = 0x8cccccp-23f;
        arg.unk54 = 0x0p0f;
        arg.drag = 0x800000p-23f;
        arg.unk5C = 0x0p0f;
        arg.scale = BtlScene_GetCharScale(objId);
        gEftGndDust->slide[objId] = EftGndDust_Create(&arg, 1);
        if (gEftGndDust->slide[objId] == 0) {
            return;
        }
    }
    w = gEftGndDust->slide[objId]->work;
    switch (stop) {
    case 0:
        w->flags |= 0x2;
        w->flags &= ~0x4;
        break;
    case 1:
        w->flags &= ~0x2;
        w->flags |= 0x4;
        break;
    }
}


void EftGndDust_SetDash(s32 objId, s32 stop, f32 bright) {
    EftGndDustArg arg;
    EftGndDustEmit * __ptr32 __uptr w;

    if (gEftGndDust == 0) {
        return;
    }
    if (gEftGndDust->dash[objId] == 0) {
        memset(&arg, 0, sizeof(arg));
        ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, f32 x, f32 y, f32 z, f32 w))Vec4_Set))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, f32 x, f32 y, f32 z, f32 w))Vec4_Set)))(((Vec4 * __ptr32 __uptr )(&arg.pos)), 0x0p0f, 0x0p0f, 0x0p0f, 0x800000p-23f);
        ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, f32 x, f32 y, f32 z, f32 w))Vec4_Set))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, f32 x, f32 y, f32 z, f32 w))Vec4_Set)))(((Vec4 * __ptr32 __uptr )(&arg.dir)), 0x0p0f, (-0x800000p-23f), 0x0p0f, 0x800000p-23f);
        ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, f32 x, f32 y, f32 z, f32 w))Vec4_Set))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, f32 x, f32 y, f32 z, f32 w))Vec4_Set)))(((Vec4 * __ptr32 __uptr )(&arg.accel)), 0x0p0f, (-0x800000p-23f), 0x0p0f, 0x800000p-23f);
        EftGndDust_GetLightColors(arg.colA, arg.colB);
        arg.chr = objId;
        arg.pool = 1;
        arg.blend = 0;
        arg.tex = 0;
        arg.size = 100;
        arg.life = 25;
        arg.fade = 10;
        arg.spin = 2;
        arg.rMin = 0;
        arg.rMax = 0;
        arg.grow = 0xccccccp-28f;
        arg.bright = bright;
        arg.speed = 0x8cccccp-23f;
        arg.unk54 = 0xa3d70ap-30f;
        arg.drag = 0x800000p-23f;
        arg.unk5C = 0xa3d70ap-31f;
        arg.scale = BtlScene_GetCharScale(objId);
        gEftGndDust->dash[objId] = EftGndDust_Create(&arg, 2);
        if (gEftGndDust->dash[objId] == 0) {
            return;
        }
    }
    w = gEftGndDust->dash[objId]->work;
    switch (stop) {
    case 0:
        w->flags |= 0x2;
        break;
    case 1:
        w->flags &= ~0x2;
        break;
    }
}


void EftGndDust_SpawnBurst(s32 objId, f32 scale, f32 bright) {
    EftGndDustArg arg;

    if (gEftGndDust != 0) {
        memset(&arg, 0, sizeof(arg));
        ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, f32 x, f32 y, f32 z, f32 w))Vec4_Set))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, f32 x, f32 y, f32 z, f32 w))Vec4_Set)))(((Vec4 * __ptr32 __uptr )(&arg.pos)), 0x0p0f, 0x0p0f, 0x0p0f, 0x800000p-23f);
        ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, f32 x, f32 y, f32 z, f32 w))Vec4_Set))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, f32 x, f32 y, f32 z, f32 w))Vec4_Set)))(((Vec4 * __ptr32 __uptr )(&arg.dir)), 0x0p0f, (-0x800000p-23f), 0x0p0f, 0x800000p-23f);
        ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, f32 x, f32 y, f32 z, f32 w))Vec4_Set))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, f32 x, f32 y, f32 z, f32 w))Vec4_Set)))(((Vec4 * __ptr32 __uptr )(&arg.accel)), 0x0p0f, (-0x800000p-23f), 0x0p0f, 0x800000p-23f);
        EftGndDust_GetLightColors(arg.colA, arg.colB);
        arg.chr = objId;
        arg.pool = 1;
        arg.blend = 0;
        arg.tex = 0;
        arg.size = 20;
        arg.life = 15;
        arg.fade = 10;
        arg.spin = 2;
        arg.rMin = 0;
        arg.rMax = 0;
        arg.bright = bright;
        arg.scale = BtlScene_GetCharScale(objId);
        if (0x800000p-23f < arg.scale) {
            arg.scale = 0x800000p-23f;
        }
        arg.scale *= scale;
        EftGndDust_Create(&arg, 3);
    }
}


void EftGndDust_SpawnLanding(s32 objId, Vec4 *pos, Vec4 *normal, f32 bright) {
    EftGndDustArg arg;
    EftZVec up = { { 0x0p0f, (-0x800000p-23f), 0x0p0f, 0x800000p-23f } };

    if (gEftGndDust != 0) {
        memset(&arg, 0, sizeof(arg));
        ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec4_Copy))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec4_Copy)))(((Vec4 * __ptr32 __uptr )(&arg.pos)), pos);
        ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec4_Copy))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec4_Copy)))(((Vec4 * __ptr32 __uptr )(&arg.dir)), ((Vec4 * __ptr32 __uptr )(&up)));
        arg.bright = bright;
        arg.chr = objId;
        arg.scale = 0x800000p-23f;
        EftGndDust_Create(&arg, 4);
    }
}


void EftGndDust_SpawnLandingScaled(s32 objId, Vec4 *pos, Vec4 *dir, f32 bright, f32 scale) {
    EftGndDustArg arg;
    EftZVec up = { { 0x0p0f, (-0x800000p-23f), 0x0p0f, 0x800000p-23f } };

    if (gEftGndDust != 0) {
        memset(&arg, 0, sizeof(arg));
        ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec4_Copy))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec4_Copy)))(((Vec4 * __ptr32 __uptr )(&arg.pos)), pos);
        ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec4_Copy))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec4_Copy)))(((Vec4 * __ptr32 __uptr )(&arg.dir)), ((Vec4 * __ptr32 __uptr )(&up)));
        arg.bright = bright;
        arg.chr = objId;
        arg.scale = scale;
        EftGndDust_Create(&arg, 4);
    }
}


void EftGndDust_Stub(s32 objId, f32 scale) {
}



void EftGndDust_SpawnImpact(s32 objId, Vec4 *pos, f32 bright) {
    EftGndDustArg arg;
    EftZVec up = { { 0x0p0f, (-0x800000p-23f), 0x0p0f, 0x800000p-23f } };

    if (gEftGndDust != 0) {
        memset(&arg, 0, sizeof(arg));
        ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec4_Copy))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec4_Copy)))(((Vec4 * __ptr32 __uptr )(&arg.pos)), pos);
        ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec4_Copy))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec4_Copy)))(((Vec4 * __ptr32 __uptr )(&arg.dir)), ((Vec4 * __ptr32 __uptr )(&up)));
        arg.bright = bright;
        arg.chr = objId;
        EftGndDust_Create(&arg, 5);
    }
}


EftGndDustArg *EftGndDust_GetTemplate(void) {
    if (gEftGndDust != 0) {
        return &gEftGndDust->tmpl;
    }
    return 0;
}


void EftGndDust_InitTemplate(void) {
    EftGndDustArg * __ptr32 __uptr t = &gEftGndDust->tmpl;
    EftGndDustStage * __ptr32 __uptr stg;

    if (gEftGndDust != 0) {
        ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, f32 x, f32 y, f32 z, f32 w))Vec4_Set))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, f32 x, f32 y, f32 z, f32 w))Vec4_Set)))(((Vec4 * __ptr32 __uptr )(&t->pos)), 0x0p0f, (-0xc80000p-17f), 0x0p0f, 0x800000p-23f);
        ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, f32 x, f32 y, f32 z, f32 w))Vec4_Set))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, f32 x, f32 y, f32 z, f32 w))Vec4_Set)))(((Vec4 * __ptr32 __uptr )(&t->dir)), 0x0p0f, (-0x800000p-23f), 0x0p0f, 0x800000p-23f);
        ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, f32 x, f32 y, f32 z, f32 w))Vec4_Set))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, f32 x, f32 y, f32 z, f32 w))Vec4_Set)))(((Vec4 * __ptr32 __uptr )(&t->accel)), 0x0p0f, 0x800000p-23f, 0x0p0f, 0x800000p-23f);


        t->colA[0] = 80;
        t->colA[3] = 80;
        t->colA[2] = 35;
        t->pool = 0;
        t->unk54 = 0x0p0f;
        t->colB[0] = 80;
        t->colA[1] = 55;
        t->colB[1] = 65;
        t->colB[2] = 45;
        t->colB[3] = 30;
        t->blend = 0;
        t->tex = 0;
        t->chr = -1;
        t->speed = 0x800000p-24f;
        t->drag = 0xe66666p-24f;
        t->spin = 0;
        t->size = 500;
        t->grow = 0xa3d70ap-30f;
        t->life = 30;
        t->bright = 0x800000p-23f;
        t->fade = 30;
        t->unk5C = 0x0p0f;
        t->rMin = 17;
        t->rMax = 40;
        t->scale = 0x800000p-23f;
        stg = BtlStage_GetList68();
        if (stg->enabled != 0) {
            t->colA[0] = stg->colA[0];
            t->colA[1] = stg->colA[1];
            t->colA[2] = stg->colA[2];
            t->colA[3] = stg->colA[3];
            t->colB[0] = stg->colB[0];
            t->colB[1] = stg->colB[1];
            t->colB[2] = stg->colB[2];
            t->colB[3] = stg->colB[3];
            t->speed = stg->speed;
            t->unk54 = stg->unk54;
            t->size = stg->size;
            t->rMin = stg->rMin;
            t->rMax = stg->rMax;
        }
    }
}


void EftGndDustMgr_Init(EftZTask *task) {
    s32 i;

    gEftGndDust = ({ __auto_type __r2l4 = (sizeof(EftGndDustWork)); __auto_type __r2l5 = (BtlPool_GetCurrent()); BtlPool_Alloc(__r2l5, __r2l4); });
    memset(gEftGndDust, 0, sizeof(EftGndDustWork));
    gEftGndDust->pool[0] = gEftGndDust->partsA;
    List_Init(&gEftGndDust->free[0]);
    for (i = 0; i < 64; i++) {
        List_PushBack(&gEftGndDust->free[0], &gEftGndDust->pool[0][i].link);
    }
    gEftGndDust->pool[1] = gEftGndDust->partsB;
    List_Init(&gEftGndDust->free[1]);
    for (i = 0; i < 63; i++) {
        List_PushBack(&gEftGndDust->free[1], &gEftGndDust->pool[1][i].link);
    }
    ({ __auto_type __r2l6 = (BtlScene_GetCommonEntry(0xB)); __auto_type __r2l7 = (&gEftGndDust->tex); EftTexSet_Load8(__r2l7, __r2l6); });
    gEftGndDust->texPtr = &gEftGndDust->tex;
    gEftGndDustList = BtlTask_CreateChildList(task, 16, sizeof(EftGndDustEmit));
    EftGndDust_InitTemplate();
}


void EftGndDustMgr_Term(EftZTask *task) {
    ({ __auto_type __r2l8 = (gEftGndDust); __auto_type __r2l9 = (BtlPool_GetCurrent()); BtlPool_Free(__r2l9, __r2l8); });
    gEftGndDust = 0;
}


void EftGndDustMgr_Update(EftZTask *task) {
    if (gEftGndDust != 0) {
        gEftGndDust->texPtr->unk84 = 0;
    }
}


void EftGndDustPuff_Init(EftZTask *task, EftGndDustArg *arg) {
    EftGndDustEmit * __ptr32 __uptr w = task->work;
    EftGndDustPart * __ptr32 __uptr p;
    s32 i;
    f32 rMin;
    f32 rMax;
    f32 spin;

    memset(w, 0, sizeof(EftGndDustEmit));
    w->arg = *arg;
    List_Init(&w->parts);
    w->free = EftGndDust_GetFreeList(arg->pool);
    for (i = 0; i < 4; i++) {
        p = EftGndDust_AllocPart(&w->parts, w->free);
        if (p == 0) {
            return;
        }
        ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec4_Copy))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec4_Copy)))(&p->pos, ((Vec4 * __ptr32 __uptr )(&arg->pos)));
        ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec4_Copy))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec4_Copy)))(&p->dir, ((Vec4 * __ptr32 __uptr )(&arg->dir)));
        ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, f32 x, f32 y, f32 z, f32 w))Vec4_Set))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, f32 x, f32 y, f32 z, f32 w))Vec4_Set)))(&p->color, 0x800000p-16f, 0x800000p-16f, 0x800000p-16f, 0x800000p-16f);
        ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, f32 x, f32 y, f32 z, f32 w))Vec4_Set))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, f32 x, f32 y, f32 z, f32 w))Vec4_Set)))(&p->base, 0x0p0f, 0x0p0f, 0x0p0f, 0x800000p-23f);
        ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, f32 x, f32 y, f32 z, f32 w))Vec4_Set))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, f32 x, f32 y, f32 z, f32 w))Vec4_Set)))(&p->size, 0x800000p-23f, 0x800000p-23f, 0x800000p-23f, 0x800000p-23f);
        ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, f32 x, f32 y, f32 z, f32 w))Vec4_Set))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, f32 x, f32 y, f32 z, f32 w))Vec4_Set)))(&p->grow, arg->grow, arg->grow, 0x800000p-23f, 0x800000p-23f);
        ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src, f32 s))Vec3_Scale))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src, f32 s))Vec3_Scale)))(&p->accel, ((Vec4 * __ptr32 __uptr )(&arg->accel)), arg->unk5C * arg->scale + arg->unk54);
        *(EftZCol * __ptr32 __uptr )p->colA = *(EftZCol * __ptr32 __uptr )arg->colA;
        *(EftZCol * __ptr32 __uptr )p->colB = *(EftZCol * __ptr32 __uptr )arg->colB;
        p->dir.x = Rand_Float01() * 0x800000p-22f - 0x800000p-23f;
        p->dir.y = Rand_Float01() * 0x800000p-22f - 0x800000p-23f;
        p->dir.z = Rand_Float01() * 0x800000p-22f - 0x800000p-23f;
        p->dir.w = 0x800000p-23f;
        ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec3_Normalize))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec3_Normalize)))(&p->dir, &p->dir);
        rMin = arg->rMin * arg->scale;
        rMax = arg->rMax * arg->scale;
        p->pos.x = arg->pos.x + p->dir.x * (rMin + Rand_Float01() * (rMax - rMin));
        p->pos.y = arg->pos.y + p->dir.y * (rMin + Rand_Float01() * (rMax - rMin));
        p->pos.z = arg->pos.z + p->dir.z * (rMin + Rand_Float01() * (rMax - rMin));
        p->pos.w = 0x800000p-23f;
        p->speed = arg->speed + arg->unk54 * Rand_Float01();
        p->drag = arg->drag;
        p->lifeMax = p->life = (f32)arg->life;
        p->fadeLen = p->fade = (f32)arg->fade;
        p->alpha = 0x800000p-23f;
        p->growDamp = 0x800000p-23f;
        p->angle = 0x0p0f;
        p->scale = arg->size;
        spin = arg->spin * 0xccccccp-27f;
        p->spin = spin;
        p->spin = Rand_Float01() > 0x800000p-24f ? -spin : spin;
        ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src, f32 s))Vec3_Scale))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src, f32 s))Vec3_Scale)))(&p->vel, &p->dir, p->speed);
        p->flags = 0x2;
        gEftGndDust->count++;
    }
}


void EftGndDustPuff_Term(EftZTask *task) {
    EftGndDustEmit * __ptr32 __uptr w = task->work;

    EftGndDust_FreeParts(w);
}


void EftGndDustPuff_Reset(EftZTask *task) {
    BtlTask_SetDead(task);
}


void EftGndDustPuff_Update(EftZTask *task) {
    EftGndDustEmit * __ptr32 __uptr w = task->work;

    if (!BtlScene_IsTimeStopped()) {
        EftGndDust_UpdateParts(w);
    }
    if (List_GetHead(&w->parts) != 0) {
        w->tex = EftGndDust_GetTex(gEftGndDust->texPtr, w->arg.tex);
    } else {
        BtlTask_SetDead(task);
    }
}


void EftGndDustPuff_Draw(EftZTask *task) {
    EftGndDustEmit * __ptr32 __uptr w = task->work;
    EftGndDustPart * __ptr32 __uptr p = (EftGndDustPart * __ptr32 __uptr )List_GetHead(&w->parts);
    Vec4 color;
    Vec4 pos;

    Vu0Cur_Push();
    Vu0Cur_LoadMtx(&((EftZView * __ptr32 __uptr )gBtlCamView)->world2screen);
    while (p != 0) {
        ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, f32 x, f32 y, f32 z, f32 w))Vec4_Set))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, f32 x, f32 y, f32 z, f32 w))Vec4_Set)))(&color, p->color.x * w->arg.bright, p->color.y * w->arg.bright, p->color.z * w->arg.bright,
                 p->color.w * p->alpha);
        ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *a, Vec4 *b))Vec3_Add))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *a, Vec4 *b))Vec3_Add)))(&pos, &p->pos, &p->base);
        EftGfx_DrawSprite(&pos, &color, (f32)p->scale * w->arg.scale * p->size.x, (f32)p->scale * w->arg.scale * p->size.y, 0x0p0f, 0x0p0f, 0x800000p-23f, 0x800000p-23f, p->angle, w->arg.blend, 0, w->tex);
        p = (EftGndDustPart * __ptr32 __uptr )List_GetNext(&p->link);
    }
    Vu0Cur_Pop();
}


void EftGndDustSlide_Init(EftZTask *task, EftGndDustArg *arg) {
    EftGndDustEmit * __ptr32 __uptr w = task->work;

    memset(w, 0, sizeof(EftGndDustEmit));
    w->arg = *arg;
    List_Init(&w->parts);
    w->free = EftGndDust_GetFreeList(arg->pool);
    EftGndDust_SpawnPiece(w, arg, 0x30, 0x800000p-23f, 0x0p0f);
    BtlCharApi_GetPos(arg->chr, &w->pos);
    BtlCharApi_GetDir(arg->chr, &w->dir);
    ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src, f32 s))Vec3_Scale))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src, f32 s))Vec3_Scale)))(&w->dir, &w->dir, (-0x800000p-23f));
    ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec3_Normalize))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec3_Normalize)))(&w->dir, &w->dir);
}


void EftGndDustSlide_Term(EftZTask *task) {
    EftGndDustEmit * __ptr32 __uptr w = task->work;

    EftGndDust_FreeParts(w);
    gEftGndDust->slide[w->arg.chr] = 0;
}


void EftGndDustSlide_Reset(EftZTask *task) {
    BtlTask_SetDead(task);
}



void EftGndDustSlide_Update(EftZTask *task) {
    s32 period = 5;
    EftGndDustEmit * __ptr32 __uptr w = task->work;
    Vec4 move;

    if (!BtlScene_IsTimeStopped()) {
        BtlCharApi_GetPos(w->arg.chr, &w->pos);
        BtlCharApi_GetDir(w->arg.chr, &w->dir);
        ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src, f32 s))Vec3_Scale))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src, f32 s))Vec3_Scale)))(&w->dir, &w->dir, (-0x800000p-23f));
        ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec3_Normalize))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec3_Normalize)))(&w->dir, &w->dir);
        w->arg.scale = BtlScene_GetCharScale(w->arg.chr);
        if (0x933333p-22f < w->arg.scale) {
            w->arg.scale = 0x933333p-22f;
        }
        if (w->arg.scale < 0xccccccp-24f) {
            w->arg.scale = 0xccccccp-24f;
        }
        if (w->flags & 0x2) {
            w->tick++;
            if (w->tick % period == 0) {
                EftGndDust_SpawnPiece(w, &w->arg, 0x30, 0x800000p-23f, 0x0p0f);
                EftGndDust_SpawnChip(w, &w->arg, &w->dir, w->arg.colA, w->arg.colB, 5, 10);
            }
        }
        BtlCharApi_GetFrameMove(w->arg.chr, &move);
        ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec3_Normalize))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec3_Normalize)))(&move, &move);
        if (Vec3_Dot(&w->move, &move) < 0x0p0f || (w->flags & 0x4)) {
            w->flags |= 0x8;
            w->partFlags = 0x10;
        } else {
            w->flags &= ~0x8;
        }
        ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec4_Copy))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec4_Copy)))(&w->move, &move);
        EftGndDust_UpdateParts(w);
    }
    if (List_GetHead(&w->parts) != 0) {
        w->tex = EftGndDust_GetTex(gEftGndDust->texPtr, 0);
        w->texFar = EftGndDust_GetTex(gEftGndDust->texPtr, 2);
    }
}


void EftGndDustSlide_Draw(EftZTask *task) {
    EftGndDustEmit * __ptr32 __uptr w = task->work;
    EftGndDustPart * __ptr32 __uptr p = (EftGndDustPart * __ptr32 __uptr )List_GetHead(&w->parts);
    Vec4 color;
    Vec4 pos;
    s32 far;

    Vu0Cur_Push();
    Vu0Cur_LoadMtx(&((EftZView * __ptr32 __uptr )gBtlCamView)->world2screen);
    while (p != 0) {
        far = 0;
        if (p->flags & 0x40) {
            far = 1;
        }
        ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, f32 x, f32 y, f32 z, f32 w))Vec4_Set))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, f32 x, f32 y, f32 z, f32 w))Vec4_Set)))(&color, p->color.x * w->arg.bright, p->color.y * w->arg.bright, p->color.z * w->arg.bright,
                 p->color.w * p->alpha);
        ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *a, Vec4 *b))Vec3_Add))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *a, Vec4 *b))Vec3_Add)))(&pos, &p->pos, &p->base);
        EftGndDust_DrawPiece(&pos, &color, &p->dir, w->arg.blend, far ? w->texFar : w->tex, far, (f32)p->scale * w->arg.scale * p->size.x, (f32)p->scale * w->arg.scale * p->size.y, p->angle);
        p = (EftGndDustPart * __ptr32 __uptr )List_GetNext(&p->link);
    }
    Vu0Cur_Pop();
}


void EftGndDustDash_Init(EftZTask *task, EftGndDustArg *arg) {
    EftGndDustEmit * __ptr32 __uptr w = task->work;

    memset(w, 0, sizeof(EftGndDustEmit));
    w->arg = *arg;
    List_Init(&w->parts);
    w->free = EftGndDust_GetFreeList(arg->pool);
    BtlCharApi_GetPos(arg->chr, &w->pos);
    BtlCharApi_GetDir(arg->chr, &w->dir);
    ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src, f32 s))Vec3_Scale))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src, f32 s))Vec3_Scale)))(&w->dir, &w->dir, (-0x800000p-23f));
    ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec3_Normalize))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec3_Normalize)))(&w->dir, &w->dir);
    ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec4_Copy))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec4_Copy)))(((Vec4 * __ptr32 __uptr )(&arg->dir)), &w->dir);
    ({ __auto_type __r2l10 = (((f32)Port_Rand() / 0xffffffp7f) * 0xc90fdap-22f); __auto_type __r2l11 = (0x800000p-23f); __auto_type __r2l12 = (arg); __auto_type __r2l13 = (w); EftGndDust_SpawnPiece(__r2l13, __r2l12, 0x10, __r2l11, __r2l10); });
}


void EftGndDustDash_Term(EftZTask *task) {
    EftGndDustEmit * __ptr32 __uptr w = task->work;

    EftGndDust_FreeParts(w);
    gEftGndDust->dash[w->arg.chr] = 0;
}


void EftGndDustDash_Reset(EftZTask *task) {
    BtlTask_SetDead(task);
}


void EftGndDustDash_Update(EftZTask *task) {
    s32 period = 6;
    EftGndDustEmit * __ptr32 __uptr w = task->work;
    Vec4 move;

    if (!BtlScene_IsTimeStopped()) {
        BtlCharApi_GetPos(w->arg.chr, &w->pos);
        BtlCharApi_GetDir(w->arg.chr, &w->dir);
        ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src, f32 s))Vec3_Scale))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src, f32 s))Vec3_Scale)))(&w->dir, &w->dir, (-0x800000p-23f));
        ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec3_Normalize))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec3_Normalize)))(&w->dir, &w->dir);
        w->arg.scale = BtlScene_GetCharScale(w->arg.chr);
        if (0x933333p-22f < w->arg.scale) {
            w->arg.scale = 0x933333p-22f;
        }
        if (w->arg.scale < 0xccccccp-24f) {
            w->arg.scale = 0xccccccp-24f;
        }
        if (w->flags & 0x2) {
            w->tick++;
            if (w->tick % period == 0) {
                ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec4_Copy))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec4_Copy)))(((Vec4 * __ptr32 __uptr )(&w->arg.dir)), &w->dir);
                ({ __auto_type __r2l14 = (((f32)Port_Rand() / 0xffffffp7f) * 0xc90fdap-22f); __auto_type __r2l15 = (0x800000p-23f); __auto_type __r2l16 = (&w->arg); __auto_type __r2l17 = (w); EftGndDust_SpawnPiece(__r2l17, __r2l16, 0x10, __r2l15, __r2l14); });
            }
        }
        BtlCharApi_GetFrameMove(w->arg.chr, &move);
        ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec3_Normalize))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec3_Normalize)))(&move, &move);
        if (Vec3_Dot(&w->move, &move) < 0x0p0f) {
            w->partFlags = 0x10;
            w->flags |= 0x8;
        } else {
            w->flags &= ~0x8;
        }
        ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec4_Copy))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec4_Copy)))(&w->move, &move);
        EftGndDust_UpdateParts(w);
    }
    if (List_GetHead(&w->parts) != 0) {
        w->tex = EftGndDust_GetTex(gEftGndDust->texPtr, w->arg.tex);
    }
}


void EftGndDustDash_Draw(EftZTask *task) {
    EftGndDustEmit * __ptr32 __uptr w = task->work;
    EftGndDustPart * __ptr32 __uptr p = (EftGndDustPart * __ptr32 __uptr )List_GetHead(&w->parts);
    Vec4 color;
    Vec4 pos;

    Vu0Cur_Push();
    Vu0Cur_LoadMtx(&((EftZView * __ptr32 __uptr )gBtlCamView)->world2screen);
    while (p != 0) {
        ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, f32 x, f32 y, f32 z, f32 w))Vec4_Set))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, f32 x, f32 y, f32 z, f32 w))Vec4_Set)))(&color, p->color.x * w->arg.bright, p->color.y * w->arg.bright, p->color.z * w->arg.bright,
                 p->color.w * p->alpha);
        ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *a, Vec4 *b))Vec3_Add))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *a, Vec4 *b))Vec3_Add)))(&pos, &p->pos, &p->base);
        EftGfx_DrawSprite(&pos, &color, (f32)p->scale * w->arg.scale * p->size.x, (f32)p->scale * w->arg.scale * p->size.y, 0x0p0f, 0x0p0f, 0x800000p-23f, 0x800000p-23f, p->angle, w->arg.blend, 0, w->tex);
        p = (EftGndDustPart * __ptr32 __uptr )List_GetNext(&p->link);
    }
    Vu0Cur_Pop();
}


void EftGndDustBurst_Init(EftZTask *task, EftGndDustArg *arg) {
    EftGndDustEmit * __ptr32 __uptr w = task->work;

    memset(w, 0, sizeof(EftGndDustEmit));
    w->arg = *arg;
    List_Init(&w->parts);
    w->free = EftGndDust_GetFreeList(arg->pool);
    EftGndDust_SpawnBodyDust(w, &w->arg, 0x800000p-23f, 0x800000p-23f);
}


void EftGndDustBurst_Term(EftZTask *task) {
    EftGndDustEmit * __ptr32 __uptr w = task->work;

    EftGndDust_FreeParts(w);
}


void EftGndDustBurst_Reset(EftZTask *task) {
    BtlTask_SetDead(task);
}


void EftGndDustBurst_Update(EftZTask *task) {
    EftGndDustEmit * __ptr32 __uptr w = task->work;

    if (!BtlScene_IsTimeStopped()) {
        BtlCharApi_GetPos(w->arg.chr, &w->pos);
        BtlCharApi_GetDir(w->arg.chr, &w->dir);
        ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src, f32 s))Vec3_Scale))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src, f32 s))Vec3_Scale)))(&w->dir, &w->dir, (-0x800000p-23f));
        ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec3_Normalize))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec3_Normalize)))(&w->dir, &w->dir);
        EftGndDust_UpdateParts(w);
    }
    if (List_GetHead(&w->parts) != 0) {
        w->tex = EftGndDust_GetTex(gEftGndDust->texPtr, w->arg.tex);
    } else {
        BtlTask_SetDead(task);
    }
}


void EftGndDustBurst_Draw(EftZTask *task) {
    EftGndDustEmit * __ptr32 __uptr w = task->work;
    EftGndDustPart * __ptr32 __uptr p;
    Vec4 color;
    Vec4 pos;
    Vec4 dir;

    memset(&dir, 0, sizeof(dir));
    dir.w = 0x800000p-23f;
    p = (EftGndDustPart * __ptr32 __uptr )List_GetHead(&w->parts);
    Vu0Cur_Push();
    Vu0Cur_LoadMtx(&((EftZView * __ptr32 __uptr )gBtlCamView)->world2screen);
    while (p != 0) {
        ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, f32 x, f32 y, f32 z, f32 w))Vec4_Set))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, f32 x, f32 y, f32 z, f32 w))Vec4_Set)))(&color, p->color.x * w->arg.bright, p->color.y * w->arg.bright, p->color.z * w->arg.bright,
                 p->color.w * p->alpha);
        ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *a, Vec4 *b))Vec3_Add))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *a, Vec4 *b))Vec3_Add)))(&pos, &p->pos, &p->base);
        EftGndDust_DrawPiece(&pos, &color, &dir, w->arg.blend, w->tex, (p->flags >> 6) & 1, (f32)p->scale * w->arg.scale * p->size.x, (f32)p->scale * w->arg.scale * p->size.y, p->angle);
        p = (EftGndDustPart * __ptr32 __uptr )List_GetNext(&p->link);
    }
    Vu0Cur_Pop();
}
