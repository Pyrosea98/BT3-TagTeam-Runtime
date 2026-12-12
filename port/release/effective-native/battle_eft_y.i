# 1 "/src/src/battle/eft_y.c"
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
# 1 "/src/src/battle/eft_y.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/battle/eft_y.c" 2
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
# 3 "/src/src/battle/eft_y.c" 2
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
# 4 "/src/src/battle/eft_y.c" 2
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
# 5 "/src/src/battle/eft_y.c" 2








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






void EftQuad_StepAll(EftQuadWork *w) {
    EftYVec step;
    EftQuadDef * __ptr32 __uptr def = w->def;
    f32 pitch;
    f32 yaw;
    EftQuad * __ptr32 __uptr q;
    f32 fade = 0x0p0f;
    f32 alpha = 0x800000p-23f;

    memset(&step, 0, sizeof(EftYVec));
    if (w->dir.y < (-0x800000p-23f)) {
        w->dir.y = (-0x800000p-23f);
    }
    if (0x800000p-23f < w->dir.y) {
        w->dir.y = 0x800000p-23f;
    }
    pitch = EftMath_WrapAngle(Mathf_Asin(-w->dir.y));
    yaw = EftMath_WrapAngle(Port_atan2f(w->dir.x, w->dir.z));
    for (q = w->head; q != 0; q = q->next) {
        f32 t = (q->age >= q->life) ? 0x800000p-23f : q->age / q->life;

        if (!(q->flags & 0x00010)) {
            f32 s = 0x0p0f;
            f32 osc = 0x800000p-23f;
            f32 speed;

            if (q->flags & 0x00800) {
                s = (((q->sizeOscTime / q->sizeOscPeriod) < 0x0p0f) ? 0x0p0f : ((0x800000p-23f < (q->sizeOscTime / q->sizeOscPeriod)) ? 0x800000p-23f : (q->sizeOscTime / q->sizeOscPeriod)));
                osc = q->sizeOscBase + q->sizeOscAmp * s;
                if (!(q->flags & 0x01000)) {
                    q->sizeOscTime = q->sizeOscTime + 0x800000p-23f;
                } else {
                    q->sizeOscTime = q->sizeOscTime - 0x800000p-23f;
                }
                if (q->sizeOscTime < 0x0p0f || q->sizeOscPeriod <= q->sizeOscTime) {
                    q->sizeOscTime = (((q->sizeOscTime) < 0x0p0f) ? 0x0p0f : (((q->sizeOscPeriod) < (q->sizeOscTime)) ? (q->sizeOscPeriod) : (q->sizeOscTime)));
                    q->flags ^= 0x01000;
                }
            }
            if (t < def->speedSplit) {
                q->speedMul += q->speedStep[0];
                q->sizeMul += q->sizeStep[0];
            } else {
                q->speedMul += q->speedStep[1];
                q->sizeMul += q->sizeStep[1];
            }
            if (q->speedMul < 0x0p0f) {
                q->speedMul = 0x0p0f;
            }
            if (q->sizeMul < 0x0p0f) {
                q->sizeMul = 0x0p0f;
            }
            q->halfSize = q->size * q->sizeMul * osc;
            speed = q->speed * q->speedMul;
            q->rot.v[0] += q->rotVel.v[0];
            q->rot.v[1] += q->rotVel.v[1];
            q->rot.v[2] += q->rotVel.v[2];
            q->rot.v[0] = EftMath_WrapAngle(q->rot.v[0]);
            q->rot.v[1] = EftMath_WrapAngle(q->rot.v[1]);
            q->rot.v[2] = EftMath_WrapAngle(q->rot.v[2]);
            Vec3_Add(&q->vel, &q->vel, &q->accel);
            Vec3_Scale(&step, &q->vel, speed);
            Vec3_Add(&q->pos, &q->pos, &step);
            {
                f32 mul[3] = { 0x800000p-23f, 0x800000p-23f, 0x800000p-23f };
                f32 u = 0x0p0f;
                f32 r;

                if (def->flags & 0x80) {
                    if (0x0p0f < q->colorOscPeriod) {
                        u = (((q->colorOscTime / q->colorOscPeriod) < 0x0p0f) ? 0x0p0f : ((0x800000p-23f < (q->colorOscTime / q->colorOscPeriod)) ? 0x800000p-23f : (q->colorOscTime / q->colorOscPeriod)));
                    } else {
                        u = 0x800000p-23f;
                    }
                    if (q->flags & 0x10000) {
                        mul[0] = q->colorMul.v[0] + q->colorOscAmp.v[0] * u;
                    } else {
                        mul[0] = q->colorMul.v[0];
                    }
                    if (q->flags & 0x20000) {
                        mul[1] = q->colorMul.v[1] + q->colorOscAmp.v[1] * u;
                    } else {
                        mul[1] = q->colorMul.v[1];
                    }
                    if (q->flags & 0x40000) {
                        mul[2] = q->colorMul.v[2] + q->colorOscAmp.v[2] * u;
                    } else {
                        mul[2] = q->colorMul.v[2];
                    }
                    mul[0] = (((mul[0]) < 0x0p0f) ? 0x0p0f : ((0x800000p-23f < (mul[0])) ? 0x800000p-23f : (mul[0])));
                    mul[1] = (((mul[1]) < 0x0p0f) ? 0x0p0f : ((0x800000p-23f < (mul[1])) ? 0x800000p-23f : (mul[1])));
                    mul[2] = (((mul[2]) < 0x0p0f) ? 0x0p0f : ((0x800000p-23f < (mul[2])) ? 0x800000p-23f : (mul[2])));
                    if (!(q->flags & 0x80000)) {
                        q->colorOscTime = q->colorOscTime + 0x800000p-23f;
                        if (q->colorOscPeriod <= q->colorOscTime) {
                            q->colorOscTime = q->colorOscPeriod;
                            q->flags |= 0x80000;
                        }
                    } else {
                        q->colorOscTime = q->colorOscTime - 0x800000p-23f;
                        if (q->colorOscTime <= 0x0p0f) {
                            q->colorOscTime = 0x0p0f;
                            q->flags &= ~0x80000;
                        }
                    }
                }
                r = 0x0p0f;
                if (!(q->flags & 0x00040)) {
                    if (q->flags & 0x08000) {
                        if (q->rampStart <= t && t < q->rampEnd) {
                            r = q->rampTime / q->rampLen;
                            q->rampTime += 0x800000p-23f;
                        } else if (q->rampEnd <= t) {
                            r = 0x800000p-23f;
                        }
                    } else {
                        r = t;
                    }
                    q->color.v[0] = (q->colorBase.v[0] + q->colorRamp.v[0] * r) * mul[0];
                    q->color.v[1] = (q->colorBase.v[1] + q->colorRamp.v[1] * r) * mul[1];
                    q->color.v[2] = (q->colorBase.v[2] + q->colorRamp.v[2] * r) * mul[2];
                } else if (def->flags & 0x80) {
                    q->color.v[0] = q->colorBase.v[0] * mul[0];
                    q->color.v[1] = q->colorBase.v[1] * mul[1];
                    q->color.v[2] = q->colorBase.v[2] * mul[2];
                }
            }
            if (t < def->fadeInEnd && 0x0p0f < q->fadeIn) {
                fade = q->age / q->fadeIn;
                if (0x800000p-23f < fade) {
                    fade = 0x800000p-23f;
                }
            } else {
                fade = 0x800000p-23f;
            }
            if (def->fadeOutStart <= t && 0x0p0f < q->fadeOut) {
                fade = 0x800000p-23f - (q->age - (q->life - q->fadeOut)) / q->fadeOut;
                if (fade < 0x0p0f) {
                    fade = 0x0p0f;
                }
            }
            q->color.w = q->alphaBase * fade * alpha;
            Vec4_Clamp(&q->color, &q->color, 0x0p0f, 0xff0000p-16f);
            if (w->flags & 0x0400) {
                u8 frame = (u32)q->frame;

                if (frame >= w->frames) {
                    frame = 0;
                }
                if ((def->flags & 0x04) && q->rotVel.v[2] < 0x0p0f) {
                    q->uv[0].u = w->uv[frame][2];
                    q->uv[0].v = w->uv[frame][1];
                    q->uv[1].u = w->uv[frame][0];
                    q->uv[1].v = w->uv[frame][1];
                    q->uv[2].u = w->uv[frame][2];
                    q->uv[2].v = w->uv[frame][3];
                    q->uv[3].u = w->uv[frame][0];
                    q->uv[3].v = w->uv[frame][3];
                } else {
                    q->uv[0].u = w->uv[frame][0];
                    q->uv[0].v = w->uv[frame][1];
                    q->uv[1].u = w->uv[frame][2];
                    q->uv[1].v = w->uv[frame][1];
                    q->uv[2].u = w->uv[frame][0];
                    q->uv[2].v = w->uv[frame][3];
                    q->uv[3].u = w->uv[frame][2];
                    q->uv[3].v = w->uv[frame][3];
                }
                if ((s32)q->age % def->frameStep == 0) {
                    q->frame += 0x800000p-23f;
                    if ((u8)(u32)q->frame >= w->frames) {
                        q->frame = 0x0p0f;
                    }
                }
            }
            q->age += 0x800000p-23f;
            if (q->life <= q->age) {
                q->flags |= 0x00010;
            }
        }
        if (q->color.w <= 0x0p0f || q->halfSize <= 0x0p0f) {
            q->flags &= ~0x00200;
        } else {
            Vu0Cur_Push();
            Vu0Cur_LoadIdentity();
            Vu0Cur_ScaleDiagUniform(w->size);
            if (w->flags & 0x0100) {
                EftQuad_BuildCorners(q, w, q->origin, pitch, yaw);
            } else {
                EftQuad_BuildCorners(q, w, w->pos, pitch, yaw);
            }
            Vu0Cur_Pop();
            q->flags |= 0x00200;
        }
        if ((q->flags & 0x00010) || (w->flags & 0x0020)) {
            q->flags = 0;
            EftQuad_ListRemove(&w->head, &w->tail, q);
        }
    }
}




void EftQuad_BuildCorners(EftQuad *q, EftQuadWork *w, EftYVec pos, f32 pitch, f32 yaw) {
    EftYVec p;
    EftQuadDef * __ptr32 __uptr def = w->def;
    f32 h;
    s32 i;

    memset(&p, 0, sizeof(EftYVec));
    Vu0Cur_RotateZ(q->rot.z);
    Vu0Cur_RotateX(q->rot.x);
    Vu0Cur_RotateY(q->rot.y);
    Vec3_Scale(&p, &q->pos, w->size);
    Vu0Cur_Translate(&p);
    Vu0Cur_RotateX(pitch);
    Vu0Cur_RotateY(yaw);
    Vu0Cur_Translate(&pos);
    if (!(def->flags & 0x40)) {
        h = q->halfSize;
    } else {
        h = q->halfSize * 0x800000p-24f;
    }
    Vec4_Set(&q->corner[0], -h, -h, 0x0p0f, 0x800000p-23f);
    Vec4_Set(&q->corner[1], h, -h, 0x0p0f, 0x800000p-23f);
    Vec4_Set(&q->corner[2], -h, h, 0x0p0f, 0x800000p-23f);
    Vec4_Set(&q->corner[3], h, h, 0x0p0f, 0x800000p-23f);
    for (i = 0; i < 4; i++) {
        Vu0Cur_MulVec4(&q->corner[i], &q->corner[i]);
    }
}



void EftQuad_DrawAllFacing(EftQuadWork *w, s32 layer) {
    EftYVec c[4];
    EftYVec d;
    EftYVec uv0;
    EftYVec uv1;
    u8 tbl[4][4] = { { 0, 1, 2, 3 }, { 1, 0, 3, 2 }, { 2, 3, 0, 1 }, { 3, 2, 1, 0 } };
    EftQuad * __ptr32 __uptr q;
    s32 i;
    s32 j;

    if (!(w->def->flags & 0x40)) {
        for (q = w->head; q != 0; q = q->next) {
            if (q->flags & 0x00200) {
                Vec4_Set(&uv0, q->uv[0].u, q->uv[0].v, q->uv[1].u, q->uv[1].v);
                Vec4_Set(&uv1, q->uv[2].u, q->uv[2].v, q->uv[3].u, q->uv[3].v);
                EftQuad_DrawFacing(q->corner, uv0, uv1, q->color, layer, q->tex, 0, (w->flags & 0x0080) != 0, w->tex);
            }
        }
    } else {
        for (q = w->head; q != 0; q = q->next) {
            if (q->flags & 0x00200) {
                for (i = 0; i < 4; i++) {
                    Vec3_Sub(&d, &q->corner[i], &q->corner[3 - i]);
                    for (j = 0; j < 4; j++) {
                        Vec3_ScaleAdd(&c[j], &d, &q->corner[j], 0x800000p-24f);
                    }
                    Vec4_Set(&uv0, q->uv[tbl[i][0]].c[0], q->uv[tbl[i][0]].c[1], q->uv[tbl[i][1]].c[0], q->uv[tbl[i][1]].c[1]);
                    Vec4_Set(&uv1, q->uv[tbl[i][2]].c[0], q->uv[tbl[i][2]].c[1], q->uv[tbl[i][3]].c[0], q->uv[tbl[i][3]].c[1]);
                    EftQuad_DrawFacing(c, uv0, uv1, q->color, layer, q->tex, 0, (w->flags & 0x0080) != 0, w->tex);
                }
            }
        }
    }
}


void EftQuad_DrawAllSprite(EftQuadWork *w, s32 layer) {
    EftYVec c[4];
    EftYVec d;
    EftYVec uv0;
    EftYVec uv1;
    u8 tbl[4][4] = { { 0, 1, 2, 3 }, { 1, 0, 3, 2 }, { 2, 3, 0, 1 }, { 3, 2, 1, 0 } };
    EftQuad * __ptr32 __uptr q;
    s32 i;
    s32 j;

    if (!(w->def->flags & 0x40)) {
        for (q = w->head; q != 0; q = q->next) {
            if (q->flags & 0x00200) {
                Vec4_Set(&uv0, q->uv[0].u, q->uv[0].v, q->uv[1].u, q->uv[1].v);
                Vec4_Set(&uv1, q->uv[2].u, q->uv[2].v, q->uv[3].u, q->uv[3].v);
                EftQuad_DrawSprite(q->corner, uv0, uv1, q->color, layer, q->tex, (w->flags & 0x0080) != 0, w->tex);
            }
        }
    } else {
        for (q = w->head; q != 0; q = q->next) {
            if (q->flags & 0x00200) {
                for (i = 0; i < 4; i++) {
                    Vec3_Sub(&d, &q->corner[i], &q->corner[3 - i]);
                    for (j = 0; j < 4; j++) {
                        Vec3_ScaleAdd(&c[j], &d, &q->corner[j], 0x800000p-24f);
                    }
                    Vec4_Set(&uv0, q->uv[tbl[i][0]].c[0], q->uv[tbl[i][0]].c[1], q->uv[tbl[i][1]].c[0], q->uv[tbl[i][1]].c[1]);
                    Vec4_Set(&uv1, q->uv[tbl[i][2]].c[0], q->uv[tbl[i][2]].c[1], q->uv[tbl[i][3]].c[0], q->uv[tbl[i][3]].c[1]);
                    EftQuad_DrawSprite(c, uv0, uv1, q->color, layer, q->tex, (w->flags & 0x0080) != 0, w->tex);
                }
            }
        }
    }
}



s32 EftQuad_Emit(EftQuadWork *w) {
    u8 i;
    EftQuad * __ptr32 __uptr q;

    if (gEftQuadMgr->next >= 200) {
        gEftQuadMgr->next = 0;
    }
    i = gEftQuadMgr->next;
    do {
        q = &gEftQuadMgr->quad[i];
        i++;
        if (i >= 200) {
            i = 0;
        }
        if (q->flags == 0 && EftQuad_InitQuad(q, w)) {
            q->flags |= 0x00001;
            EftQuad_ListAppend(&w->head, &w->tail, q);
            gEftQuadMgr->next = i;
            return 1;
        }
    } while (i != gEftQuadMgr->next);
    return 0;
}


void EftQuad_ListAppend(EftQuad * __ptr32 __uptr *head, EftQuad * __ptr32 __uptr *tail, EftQuad *q) {
    if (*head == 0) {
        *head = q;
        *tail = q;
    } else {
        q->prev = *tail;
        (*tail)->next = q;
        *tail = q;
    }
}


void EftQuad_ListRemove(EftQuad * __ptr32 __uptr *head, EftQuad * __ptr32 __uptr *tail, EftQuad *p) {
    EftQuad * __ptr32 __uptr prev;
    EftQuad * __ptr32 __uptr a;
    EftQuad * __ptr32 __uptr b;

    a = *head;
    if (a == 0) {
        return;
    }
    prev = p->prev;
    if (prev == 0) {
        p = p->next;
        if (p == 0) {
            *head = 0;
            *tail = 0;
        } else {
            *head = p;
            p->prev = 0;
        }
    } else {
        a = p->next;
        if (a == 0) {
            *tail = prev;
            prev->next = 0;
        } else {
            b = a;
            a = prev;
            b->prev = a;
            a->next = b;
        }
    }
}




void EftQuad_CalcKeyDeltas(EftYTask *task) {
    EftQuadWork * __ptr32 __uptr w = task->work;
    EftQuadDef * __ptr32 __uptr def = w->def;
    EftQuadDef2 * __ptr32 __uptr def2 = w->def2;
    u8 k = 0;

    if (w->age <= 0x0p0f) {
        k = 1;
        w->animEnd = def->time * 0xf00000p-19f;
        w->animSplit = w->animEnd * def->split;
    }
    if (w->animSplit <= w->age && !(w->flags & 0x4000)) {
        w->flags |= 0x4000;
        k = 2;
    }
    if ((u8)(k - 1) < 0x7F) {
        w->delta.a.v[0] = def->a[k].v[0] - def->a[k - 1].v[0];
        w->delta.a.v[1] = def->a[k].v[1] - def->a[k - 1].v[1];
        w->delta.a.v[2] = def->a[k].v[2] - def->a[k - 1].v[2];
        w->delta.b.v[0] = def->b[k].v[0] - def->b[k - 1].v[0];
        w->delta.b.v[1] = def->b[k].v[1] - def->b[k - 1].v[1];
        w->delta.b.v[2] = def->b[k].v[2] - def->b[k - 1].v[2];
        w->delta.c.v[0] = def->c[k].v[0] - def->c[k - 1].v[0];
        w->delta.c.v[1] = def->c[k].v[1] - def->c[k - 1].v[1];
        w->delta.c.v[2] = def->c[k].v[2] - def->c[k - 1].v[2];
        w->delta.d.v[0] = def->d[k].v[0] - def->d[k - 1].v[0];
        w->delta.d.v[1] = def->d[k].v[1] - def->d[k - 1].v[1];
        w->delta.d.v[2] = def->d[k].v[2] - def->d[k - 1].v[2];
        w->delta.m = def->m[k] - def->m[k - 1];
        w->delta.n = def->n[k] - def->n[k - 1];
        w->delta.o = def->o[k] - def->o[k - 1];
        w->delta.q = def->q[k] - def->q[k - 1];
        w->delta.s = def->s[k] - def->s[k - 1];
        w->delta.p = def->p[k] - def->p[k - 1];
        w->delta.r = def->r[k] - def->r[k - 1];
        w->delta.t = def->t[k] - def->t[k - 1];
        w->delta.u = def->u[k] - def->u[k - 1];
        w->delta.v = def->v[k] - def->v[k - 1];
        w->delta.w = def->w[k] - def->w[k - 1];
        w->delta.interval = def->interval[k] - def->interval[k - 1];
        w->delta.count = def->count[k] - def->count[k - 1];
        w->delta.e.v[0] = def->e[k].v[0] - def->e[k - 1].v[0];
        w->delta.e.v[1] = def->e[k].v[1] - def->e[k - 1].v[1];
        w->delta.e.v[2] = def->e[k].v[2] - def->e[k - 1].v[2];
        w->delta.f.v[0] = def->f[k].v[0] - def->f[k - 1].v[0];
        w->delta.f.v[1] = def->f[k].v[1] - def->f[k - 1].v[1];
        w->delta.f.v[2] = def->f[k].v[2] - def->f[k - 1].v[2];
        w->delta.g.v[0] = def->g[k].v[0] - def->g[k - 1].v[0];
        w->delta.g.v[1] = def->g[k].v[1] - def->g[k - 1].v[1];
        w->delta.g.v[2] = def->g[k].v[2] - def->g[k - 1].v[2];
        w->delta.i.v[0] = def->i[k].v[0] - def->i[k - 1].v[0];
        w->delta.i.v[1] = def->i[k].v[1] - def->i[k - 1].v[1];
        w->delta.i.v[2] = def->i[k].v[2] - def->i[k - 1].v[2];
        w->delta.j.v[0] = def->j[k].v[0] - def->j[k - 1].v[0];
        w->delta.j.v[1] = def->j[k].v[1] - def->j[k - 1].v[1];
        w->delta.j.v[2] = def->j[k].v[2] - def->j[k - 1].v[2];
        w->delta.k.v[0] = def->k[k].v[0] - def->k[k - 1].v[0];
        w->delta.k.v[1] = def->k[k].v[1] - def->k[k - 1].v[1];
        w->delta.l = def->l[k] - def->l[k - 1];
        Vec4_Sub((EftYVec * __ptr32 __uptr )&w->delta.v0, &def2->v0[k], &def2->v0[k - 1]);
        Vec4_Sub((EftYVec * __ptr32 __uptr )&w->delta.v1, &def2->v1[k], &def2->v1[k - 1]);
        Vec4_Sub((EftYVec * __ptr32 __uptr )&w->delta.v2, &def2->v2[k], &def2->v2[k - 1]);
        Vec4_Sub((EftYVec * __ptr32 __uptr )&w->delta.v3, &def2->v3[k], &def2->v3[k - 1]);
        w->delta.c0 = def2->c0[k] - def2->c0[k - 1];
        w->delta.c1 = def2->c1[k] - def2->c1[k - 1];
        w->delta.p0a = def2->p0[k].v[0] - def2->p0[k - 1].v[0];
        w->delta.p1a = def2->p1[k].v[0] - def2->p1[k - 1].v[0];
        w->delta.p2a = def2->p2[k].v[0] - def2->p2[k - 1].v[0];
        w->delta.p0b = def2->p0[k].v[1] - def2->p0[k - 1].v[1];
        w->delta.p1b = def2->p1[k].v[1] - def2->p1[k - 1].v[1];
        w->delta.p2b = def2->p2[k].v[1] - def2->p2[k - 1].v[1];
        w->delta.e2 = def2->e[k] - def2->e[k - 1];
    }
}



void EftQuad_Animate(EftYTask *task) {
    EftYVec tmp;
    s32 k;
    EftQuadWork * __ptr32 __uptr w = task->work;
    EftQuadDef * __ptr32 __uptr def = w->def;
    EftQuadDef2 * __ptr32 __uptr def2;
    f32 t;

    k = 0;
    def2 = w->def2;
    memset(&tmp, 0, sizeof(EftYVec));
    if (!(w->flags & 0x4000)) {
        t = w->age / w->animSplit;
    } else {
        k = 1;
        t = (w->age - w->animSplit) / (w->animEnd - w->animSplit);
    }
    w->cur.a.v[0] = def->a[k].v[0] + w->delta.a.v[0] * t;
    w->cur.a.v[1] = def->a[k].v[1] + w->delta.a.v[1] * t;
    w->cur.a.v[2] = def->a[k].v[2] + w->delta.a.v[2] * t;
    w->cur.b.v[0] = def->b[k].v[0] + w->delta.b.v[0] * t;
    w->cur.b.v[1] = def->b[k].v[1] + w->delta.b.v[1] * t;
    w->cur.b.v[2] = def->b[k].v[2] + w->delta.b.v[2] * t;
    w->cur.c.v[0] = def->c[k].v[0] + w->delta.c.v[0] * t;
    w->cur.c.v[1] = def->c[k].v[1] + w->delta.c.v[1] * t;
    w->cur.c.v[2] = def->c[k].v[2] + w->delta.c.v[2] * t;
    w->cur.d.v[0] = def->d[k].v[0] + w->delta.d.v[0] * t;
    w->cur.d.v[1] = def->d[k].v[1] + w->delta.d.v[0] * t;
    w->cur.d.v[2] = def->d[k].v[2] + w->delta.d.v[0] * t;
    w->cur.o = def->o[k] + w->delta.o * t;
    w->cur.q = def->q[k] + w->delta.q * t;
    w->cur.s = def->s[k] + w->delta.s * t;
    w->cur.p = def->p[k] + w->delta.p * t;
    w->cur.r = def->r[k] + w->delta.r * t;
    w->cur.t = def->t[k] + w->delta.t * t;
    w->cur.e.v[0] = def->e[k].v[0] + w->delta.e.v[0] * t;
    w->cur.e.v[1] = def->e[k].v[1] + w->delta.e.v[1] * t;
    w->cur.e.v[2] = def->e[k].v[2] + w->delta.e.v[2] * t;
    w->cur.f.v[0] = def->f[k].v[0] + w->delta.f.v[0] * t;
    w->cur.f.v[1] = def->f[k].v[1] + w->delta.f.v[1] * t;
    w->cur.f.v[2] = def->f[k].v[2] + w->delta.f.v[2] * t;
    w->cur.g.v[0] = def->g[k].v[0] + w->delta.g.v[0] * t;
    w->cur.g.v[1] = def->g[k].v[1] + w->delta.g.v[1] * t;
    w->cur.g.v[2] = def->g[k].v[2] + w->delta.g.v[2] * t;
    w->cur.i.v[0] = def->i[k].v[0] + w->delta.i.v[0] * t;
    w->cur.i.v[1] = def->i[k].v[1] + w->delta.i.v[1] * t;
    w->cur.i.v[2] = def->i[k].v[2] + w->delta.i.v[2] * t;
    w->cur.j.v[0] = def->j[k].v[0] + w->delta.j.v[0] * t;
    w->cur.j.v[1] = def->j[k].v[1] + w->delta.j.v[1] * t;
    w->cur.j.v[2] = def->j[k].v[2] + w->delta.j.v[2] * t;
    w->cur.k.v[0] = def->k[k].v[0] + w->delta.k.v[0] * t;
    w->cur.k.v[1] = def->k[k].v[1] + w->delta.k.v[1] * t;
    w->cur.l = def->l[k] + w->delta.l * t;
    w->cur.m = def->m[k] + w->delta.m * t;
    w->cur.n = def->n[k] + w->delta.n * t;
    w->cur.u = def->u[k] + w->delta.u * t;
    w->cur.v = def->v[k] + w->delta.v * t;
    w->cur.count = def->count[k] + w->delta.count * t;
    w->cur.interval = def->interval[k] + w->delta.interval * t;
    w->cur.w = def->w[k] + w->delta.w * t;
    w->cur.c0 = def2->c0[k] + w->delta.c0 * t;
    w->cur.c1 = def2->c1[k] + w->delta.c1 * t;
    w->cur.p0a = def2->p0[k].v[0] + w->delta.p0a * t;
    w->cur.p1a = def2->p1[k].v[0] + w->delta.p1a * t;
    w->cur.p2a = def2->p2[k].v[0] + w->delta.p2a * t;
    w->cur.p0b = def2->p0[k].v[1] + w->delta.p0b * t;
    w->cur.p1b = def2->p1[k].v[1] + w->delta.p1b * t;
    w->cur.p2b = def2->p2[k].v[1] + w->delta.p2b * t;
    w->cur.e2 = def2->e[k] + w->delta.e2 * t;
    Vec4_Scale(&tmp, (EftYVec * __ptr32 __uptr )&w->delta.v0, t);
    Vec4_Add((EftYVec * __ptr32 __uptr )&w->cur.v0, &def2->v0[k], &tmp);
    Vec4_Scale(&tmp, (EftYVec * __ptr32 __uptr )&w->delta.v1, t);
    Vec4_Add((EftYVec * __ptr32 __uptr )&w->cur.v1, &def2->v1[k], &tmp);
    Vec4_Scale(&tmp, (EftYVec * __ptr32 __uptr )&w->delta.v2, t);
    Vec4_Add((EftYVec * __ptr32 __uptr )&w->cur.v2, &def2->v2[k], &tmp);
    Vec4_Scale(&tmp, (EftYVec * __ptr32 __uptr )&w->delta.v3, t);
    Vec4_Add((EftYVec * __ptr32 __uptr )&w->cur.v3, &def2->v3[k], &tmp);
}




void EftQuad_DrawSprite(EftYVec *corner, EftYVec uv0, EftYVec uv1, EftYVec color, s32 layer, s32 texIdx, s32 flip,
                        EftYTex8 *tex) {
    EftYVec st[4];
    EftYVec stq[4];
    EftYScr scr[4];
    EftYCol col;
    EftYStripPkt * __ptr32 __uptr p;
    OtEntry * __ptr32 __uptr e;
    s32 z;
    s32 ctx;
    s32 abe = 1;
    s32 l;

    Vec4_Set(&st[0], uv0.x, uv0.y, 0x800000p-23f, 0x800000p-23f);
    Vec4_Set(&st[1], uv0.z, uv0.w, 0x800000p-23f, 0x800000p-23f);
    Vec4_Set(&st[2], uv1.x, uv1.y, 0x800000p-23f, 0x800000p-23f);
    Vec4_Set(&st[3], uv1.z, uv1.w, 0x800000p-23f, 0x800000p-23f);
    if (Vu0Cur_ProjectPointsStq(scr, stq, corner, st, 4)) {
        p = (EftYStripPkt * __ptr32 __uptr )gOtCur;
        gOtCur = (u32 * __ptr32 __uptr )(p + 1);
        if (p != 0) {
            ctx = layer >= 2;
            p->prim = ((u64)abe << 6) | ((u64)ctx << 9) | 0x1C;
            p->dmaTag = 0x20000008;
            p->vif0 = 0x10000000;
            p->vif1 = 0x50000008;
            p->gifTag = 0xE400000000008001;
            p->regs = 0x42142142142160 + (ctx << 4);
            p->next = 0;
            z = (scr[0].z + scr[1].z + scr[2].z + scr[3].z) >> 10;
            if (flip) {
                scr[3].z = scr[2].z = scr[1].z = scr[0].z = 0xFFFFFF;
            }
            Vec4_ToInt(&col, &color);
            p->v[0].rgbaq.r = col.r;
            p->v[0].rgbaq.g = col.g;
            p->v[0].rgbaq.b = col.b;
            p->v[0].rgbaq.a = col.a;
            p->v[0].rgbaq.q = stq[0].z;
            p->v[1].rgbaq.r = col.r;
            p->v[1].rgbaq.g = col.g;
            p->v[1].rgbaq.b = col.b;
            p->v[1].rgbaq.a = col.a;
            p->v[1].rgbaq.q = stq[1].z;
            p->v[2].rgbaq.r = col.r;
            p->v[2].rgbaq.g = col.g;
            p->v[2].rgbaq.b = col.b;
            p->v[2].rgbaq.a = col.a;
            p->v[2].rgbaq.q = stq[2].z;
            p->v[3].rgbaq.r = col.r;
            p->v[3].rgbaq.g = col.g;
            p->v[3].rgbaq.b = col.b;
            p->v[3].rgbaq.a = col.a;
            p->v[3].rgbaq.q = stq[3].z;
            p->v[0].st.s = stq[0].x;
            p->v[0].st.t = stq[0].y;
            p->v[1].st.s = stq[1].x;
            p->v[1].st.t = stq[1].y;
            p->v[2].st.s = stq[2].x;
            p->v[2].st.t = stq[2].y;
            p->v[3].st.s = stq[3].x;
            p->v[3].st.t = stq[3].y;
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
            p->tex0 = tex->e[texIdx].tex0;
            l = layer;
            if (l >= 2) {
                l -= 2;
            }
            if (z < 0) {
                e = &gOtZ[0].layer[l];
            } else if (z >= 0x1000) {
                e = &gOtZ[0xFFF].layer[l];
            } else {
                e = &gOtZ[z].layer[l];
            }
            e->tail->next = (OtPrim * __ptr32 __uptr )p;
            e->tail = (OtPrim * __ptr32 __uptr )p;
        }
    }
}



void EftQuad_DrawFacing(EftYVec *corner, EftYVec uv0, EftYVec uv1, EftYVec color, s32 layer, s32 texIdx, s32 arg6,
                        s32 flip, EftYTex8 *tex) {
    EftYVec c[4];
    EftYVec st[4];
    EftYClipVtx v[9];

    Vec4_Set(&st[0], uv0.x, uv0.y, 0x800000p-23f, 0x800000p-23f);
    Vec4_Set(&st[1], uv0.z, uv0.w, 0x800000p-23f, 0x800000p-23f);
    Vec4_Set(&st[2], uv1.x, uv1.y, 0x800000p-23f, 0x800000p-23f);
    Vec4_Set(&st[3], uv1.z, uv1.w, 0x800000p-23f, 0x800000p-23f);
    Vec4_Copy(&c[0], &corner[0]);
    Vec4_Copy(&c[1], &corner[1]);
    Vec4_Copy(&c[2], &corner[2]);
    Vec4_Copy(&c[3], &corner[3]);
    ClipVtx_Set(&v[0], &c[0], &st[0], &color);
    ClipVtx_Set(&v[1], &c[1], &st[1], &color);
    ClipVtx_Set(&v[2], &c[2], &st[2], &color);
    EftGfx_DrawPolyScaledZ(v, layer, 1, 0, flip, 0, tex->e[texIdx].tex0, 0x800000p-22f);
    ClipVtx_Set(&v[0], &c[1], &st[1], &color);
    ClipVtx_Set(&v[1], &c[2], &st[2], &color);
    ClipVtx_Set(&v[2], &c[3], &st[3], &color);
    EftGfx_DrawPolyScaledZ(v, layer, 1, 0, flip, 0, tex->e[texIdx].tex0, 0x800000p-22f);
}


void EftQuad_SetSheet(EftQuadWork *w, u8 cols, u8 rows) {
    f32 d[2];
    s32 i;
    s32 j;
    s32 n;

    if (cols == 0) {
        cols = 1;
    } else if (cols > 4) {
        cols = 4;
    }
    if (rows == 0) {
        rows = 1;
    } else if (rows > 4) {
        rows = 4;
    }
    d[0] = 0x800000p-23f / cols;
    d[1] = 0x800000p-23f / rows;
    w->frames = cols * rows;
    n = 0;
    for (j = 0; j < rows; j++) {
        for (i = 0; i < cols; i++) {
            w->uv[n][0] = d[0] * i;
            w->uv[n][1] = d[1] * j;
            w->uv[n][2] = d[0] * i + d[0];
            w->uv[n][3] = d[1] * j + d[1];
            n++;
        }
    }
}


void EftQuad_SetTex(EftQuadWork *w, EftYTex8 *tex, s32 a, s32 b) {
    w->texB = b;
    w->tex = tex;
    w->texA = a;
    w->tex0 = *(a + tex->e);
    w->tex1 = *(b + tex->e);
}


void EftQuad_LoadTex(EftQuadWork *w, EftYTex8 *tex) {
    if (tex != 0 && !(tex->loaded & (1 << w->texA))) {
        u64 t = EftVram_AddImage(&w->tex0, 1, 0);

        t |= (u64)EftVram_AddClut(&w->tex1) << 37;
        tex->e[w->texA].tex0 = t;
        tex->loaded |= 1 << w->texA;
    }
}


void EftQuad_SetLastKey(EftQuadWork *w) {
    EftQuadDef * __ptr32 __uptr def = w->def;
    EftQuadDef2 * __ptr32 __uptr def2 = w->def2;

    w->cur.a.x = def->a[2].x;
    w->cur.a.y = def->a[2].y;
    w->cur.a.z = def->a[2].z;
    w->cur.b.x = def->b[2].x;
    w->cur.b.y = def->b[2].y;
    w->cur.b.z = def->b[2].z;
    w->cur.c.x = def->c[2].x;
    w->cur.c.y = def->c[2].y;
    w->cur.c.z = def->c[2].z;
    w->cur.d.x = def->d[2].x;
    w->cur.d.y = def->d[2].y;
    w->cur.d.z = def->d[2].z;
    w->cur.o = def->o[2];
    w->cur.q = def->q[2];
    w->cur.s = def->s[2];
    w->cur.p = def->p[2];
    w->cur.r = def->r[2];
    w->cur.t = def->t[2];
    w->cur.e.x = def->e[2].x;
    w->cur.e.y = def->e[2].y;
    w->cur.e.z = def->e[2].z;
    w->cur.f.x = def->f[2].x;
    w->cur.f.y = def->f[2].y;
    w->cur.f.z = def->f[2].z;
    w->cur.g.x = def->g[2].x;
    w->cur.g.y = def->g[2].y;
    w->cur.g.z = def->g[2].z;
    w->cur.i.x = def->i[2].x;
    w->cur.i.y = def->i[2].y;
    w->cur.i.z = def->i[2].z;
    w->cur.j.x = def->j[2].x;
    w->cur.j.y = def->j[2].y;
    w->cur.j.z = def->j[2].z;
    w->cur.k.a = def->k[2].a;
    w->cur.k.b = def->k[2].b;
    w->cur.l = def->l[2];
    w->cur.m = def->m[2];
    w->cur.n = def->n[2];
    w->cur.u = def->u[2];
    w->cur.v = def->v[2];
    w->cur.w = def->w[2];
    Vec4_Copy((EftYVec * __ptr32 __uptr )&w->cur.v0, &def2->v0[2]);
    Vec4_Copy((EftYVec * __ptr32 __uptr )&w->cur.v1, &def2->v1[2]);
    Vec4_Copy((EftYVec * __ptr32 __uptr )&w->cur.v2, &def2->v2[2]);
    Vec4_Copy((EftYVec * __ptr32 __uptr )&w->cur.v3, &def2->v3[2]);
    w->cur.c0 = def2->c0[2];
    w->cur.c1 = def2->c1[2];
    w->cur.p0a = def2->p0[2].a;
    w->cur.p1a = def2->p1[2].a;
    w->cur.p2a = def2->p2[2].a;
    w->cur.p0b = def2->p0[2].b;
    w->cur.p1b = def2->p1[2].b;
    w->cur.p2b = def2->p2[2].b;
    w->cur.e2 = def2->e[2];
}


EftYTask *EftQuad_CreateEx(EftQuadDef *def, EftQuadDef2 *def2, EftYTex8 *tex, EftYVec pos, EftYVec dir, f32 size,
                           f32 life) {
    EftQuadArg arg;

    memset(&arg, 0, sizeof(EftQuadArg));
    if (gEftQuadMgr == 0) {
        return 0;
    }
    if (def == 0) {
        return 0;
    }
    if (def2 == 0) {
        return 0;
    }
    arg.tex = tex;
    arg.def = def;
    arg.def2 = def2;
    arg.pos = pos;
    arg.dir = dir;
    arg.size = size;
    arg.life = life;
    return BtlTaskList_AddTail(gEftQuadMgr->tasks, gEftQuadClass, &arg);
}


EftYTask *EftQuad_Create(EftQuadArg *arg) {
    if (gEftQuadMgr == 0) {
        return 0;
    }
    if (arg == 0) {
        return 0;
    }
    return BtlTaskList_AddTail(gEftQuadMgr->tasks, gEftQuadClass, arg);
}


void EftQuad_StopAlias(EftYTask *task) {
    EftQuad_Stop(task);
}


void EftQuad_Stop(EftYTask *task) {
    EftQuadWork * __ptr32 __uptr w;
    s32 now = 1;

    if (gEftQuadMgr == 0) {
        return;
    }
    if (task == 0) {
        return;
    }
    w = task->work;
    if (w == 0) {
        return;
    }
    if (!(w->flags & 0x0001)) {
        return;
    }
    if (w->stopDelay > 0x0p0f) {
        w->flags |= 0x0004;
        now = 0;
    }
    if (w->fade > 0x0p0f) {
        w->flags |= 0x0008;
        now = 0;
    }
    if (now) {
        w->flags |= 0x0002;
    }
}


void EftQuad_SetFade(EftYTask *task, s32 frames) {
    EftQuadWork * __ptr32 __uptr w;

    if (gEftQuadMgr == 0) {
        return;
    }
    if (task == 0) {
        return;
    }
    w = task->work;
    if (w == 0) {
        return;
    }
    if (w->flags & 0x0001) {
        f32 f = frames;

        w->fade = f;
        w->fadeLeft = f;
    }
}


void EftQuad_SetPosDir(EftYTask *task, EftYVec pos, EftYVec dir) {
    EftQuadWork * __ptr32 __uptr w;

    if (gEftQuadMgr == 0) {
        return;
    }
    if (task == 0) {
        return;
    }
    w = task->work;
    if (w == 0) {
        return;
    }
    if (w->flags & 0x0001) {
        Vec3_Copy(&w->pos, &pos);
        Vec3_Copy(&w->dir, &dir);
        Vec3_Normalize(&w->dir, &w->dir);
    }
}


void EftQuad_Kill(EftYTask *task) {
    EftQuadWork * __ptr32 __uptr w;

    if (gEftQuadMgr == 0) {
        return;
    }
    if (task == 0) {
        return;
    }
    w = task->work;
    if (w == 0) {
        return;
    }
    if (w->flags & 0x0001) {
        w->flags |= 0x0020 | 0x0002;
    }
}


void EftQuad_SetPos(EftYTask *task, EftYVec pos) {
    EftQuadWork * __ptr32 __uptr w;

    if (gEftQuadMgr == 0) {
        return;
    }
    if (task == 0) {
        return;
    }
    w = task->work;
    if (w == 0) {
        return;
    }
    if (w->flags & 0x0001) {
        Vec3_Copy(&w->pos, &pos);
    }
}


void EftQuad_Warp(EftYTask *task, EftYVec pos) {
    EftQuadWork * __ptr32 __uptr w;
    EftQuad * __ptr32 __uptr q;
    f32 pitch;
    f32 yaw;

    if (gEftQuadMgr == 0) {
        return;
    }
    if (task == 0) {
        return;
    }
    w = task->work;
    if (w == 0) {
        return;
    }
    if (w->flags & 0x0001) {
        pitch = EftMath_WrapAngle(Mathf_Asin(-w->dir.y));
        yaw = EftMath_WrapAngle(Port_atan2f(w->dir.x, w->dir.z));
        Vec3_Copy(&w->pos, &pos);
        Vu0Cur_Push();
        for (q = w->head; q != 0; q = q->next) {
            Vu0Cur_LoadIdentity();
            Vu0Cur_ScaleDiagUniform(w->size);
            if (w->flags & 0x0100) {
                EftQuad_BuildCorners(q, w, q->origin, pitch, yaw);
            } else {
                EftQuad_BuildCorners(q, w, w->pos, pitch, yaw);
            }
        }
        Vu0Cur_Pop();
    }
}


void EftQuad_SetDir(EftYTask *task, EftYVec dir) {
    EftQuadWork * __ptr32 __uptr w;

    if (gEftQuadMgr == 0) {
        return;
    }
    if (task == 0) {
        return;
    }
    w = task->work;
    if (w == 0) {
        return;
    }
    if (w->flags & 0x0001) {
        Vec3_Copy(&w->dir, &dir);
        Vec3_Normalize(&w->dir, &w->dir);
    }
}


void EftQuad_SetSize(EftYTask *task, f32 size) {
    EftQuadWork * __ptr32 __uptr w;

    if (gEftQuadMgr == 0) {
        return;
    }
    if (task == 0) {
        return;
    }
    w = task->work;
    if (w == 0) {
        return;
    }
    if (w->flags & 0x0001) {
        w->size = size;
    }
}


void EftQuad_SetLife(EftYTask *task, f32 seconds) {
    EftQuadWork * __ptr32 __uptr w;

    if (gEftQuadMgr == 0) {
        return;
    }
    if (task == 0) {
        return;
    }
    w = task->work;
    if (w == 0) {
        return;
    }
    if (w->flags & 0x0001) {
        w->life = seconds * 0xf00000p-19f;
    }
}


void EftQuad_SetTexTable(EftYTask *task, EftYTex8 *tex) {
    EftQuadWork * __ptr32 __uptr w;

    if (gEftQuadMgr == 0) {
        return;
    }
    if (task == 0) {
        return;
    }
    if (tex == 0) {
        return;
    }
    w = task->work;
    if (w == 0) {
        return;
    }
    if (w->flags & 0x0001) {
        w->tex = tex;
    }
}


void EftQuad_SetTexPair(EftYTask *task, EftYTex8 *tex, s32 a, s32 b) {
    EftQuadWork * __ptr32 __uptr w;

    if (gEftQuadMgr == 0) {
        return;
    }
    if (task == 0) {
        return;
    }
    if (tex == 0) {
        return;
    }
    w = task->work;
    if (w == 0) {
        return;
    }
    if (!(w->flags & 0x0001)) {
        return;
    }
    EftQuad_SetTex(w, tex, a, b);
}


void EftQuad_SetDelay(EftYTask *task, s32 frames) {
    EftQuadWork * __ptr32 __uptr w;

    if (gEftQuadMgr == 0) {
        return;
    }
    if (task == 0) {
        return;
    }
    w = task->work;
    if (w == 0) {
        return;
    }
    if (w->flags & 0x0001) {
        w->delay = frames;
    }
}


void EftQuad_SetStopDelay(EftYTask *task, s32 frames) {
    EftQuadWork * __ptr32 __uptr w;

    if (gEftQuadMgr == 0) {
        return;
    }
    if (task == 0) {
        return;
    }
    w = task->work;
    if (w == 0) {
        return;
    }
    if (w->flags & 0x0001) {
        w->stopDelay = frames;
    }
}


s32 EftQuad_SetViewOnly(EftYTask *task) {
    EftQuadWork * __ptr32 __uptr w;

    if (gEftQuadMgr == 0) {
        return 0;
    }
    if (task == 0) {
        return 0;
    }
    w = task->work;
    if (w == 0) {
        return 0;
    }
    if (!(w->flags & 0x0001)) {
        return 0;
    }
    w->flags |= 0x0080;
    return 1;
}


s32 EftQuad_IsAlive(EftYTask *task) {
    EftQuadWork * __ptr32 __uptr w;

    if (gEftQuadMgr == 0) {
        return 0;
    }
    if (task == 0) {
        return 0;
    }
    w = task->work;
    if (w == 0) {
        return 0;
    }
    if (w->flags & 0x0001) {
        return 1;
    }
    return 0;
}


void EftQuad_SetOwnOrigin(EftYTask *task, s32 on) {
    EftQuadWork * __ptr32 __uptr w;

    if (gEftQuadMgr == 0) {
        return;
    }
    if (task == 0) {
        return;
    }
    w = task->work;
    if (w == 0) {
        return;
    }
    if (w->flags & 0x0001) {
        if (on) {
            w->flags |= 0x0100;
        } else {
            w->flags &= ~0x0100;
        }
    }
}


void EftQuad_SetCut(EftYTask *task, s32 cut) {
    EftQuadWork * __ptr32 __uptr w;

    if (gEftQuadMgr == 0) {
        return;
    }
    if (task == 0) {
        return;
    }
    w = task->work;
    if (w == 0) {
        return;
    }
    if (w->flags & 0x0001) {
        w->cut = cut;
    }
}
