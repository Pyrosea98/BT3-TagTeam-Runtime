# 1 "/src/src/battle/eft_x_c.c"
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
# 1 "/src/src/battle/eft_x_c.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/battle/eft_x_c.c" 2
# 1 "include/battle/eft_x.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/eft_x.h" 2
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
# 6 "include/battle/eft_x.h" 2
# 28 "include/battle/eft_x.h"
typedef struct EftXVec {
              f32 x;
              f32 y;
              f32 z;
              f32 w;
} __attribute__((aligned(16))) EftXVec;


typedef struct EftXTask {
               u8 flags;
               u8 unk1[0x27];
               void * __ptr32 __uptr * __ptr32 __uptr cls;
               u8 unk2C[0xC];
               void * __ptr32 __uptr work;
} EftXTask;


typedef struct EftXTexEntry {
               u64 tex0;
               u64 unk8;
} EftXTexEntry;


typedef struct EftXTexSet {
                EftXTexEntry entry[16];
                s32 unk100;
                u32 ready;
} EftXTexSet;


typedef struct EftXIVec {
              s32 x;
              s32 y;
              s32 z;
              s32 w;
} EftXIVec;
# 93 "include/battle/eft_x.h"
typedef struct EftPart10Key {
              f32 v;
              f32 d;
} EftPart10Key;

typedef struct EftPart10Key2 {
              f32 a;
              f32 b;
} EftPart10Key2;


typedef struct EftPart10Def {
                f32 size[3][3];
                f32 sizeRange[3][3];
                f32 angle[3];
                f32 angleRange[3];
                f32 unkC0[3];
                f32 unkC8[3];
                f32 unkD0[3];
                f32 unkD8[3];
                f32 spin[3];
                f32 spinRange[3];
                f32 unkF0[3];
                f32 unkF8[3];
                f32 unk100[3];
                f32 unk108[3];
                f32 speed[3];
                f32 speedRange[3];
                f32 speedBase[3];
                f32 unk128[3];
                f32 unk130[3];
                f32 scaleX[3];
                f32 scaleY[3];
                f32 life[3];
                f32 lifeRange[3];
                f32 unk158[3];
                f32 unk160[3];
                f32 unk168[3][2];
                f32 unk178[3];
                f32 unk180;
                f32 spinA[3];
                f32 spinARange[3];
                f32 spinB[3];
                f32 spinBRange[3];
                f32 scale[3];
                f32 scaleRange[3];
                f32 count[3];
                f32 spinTime;
                f32 spinMid;
                f32 keyTime;
                f32 keyMid;
                f32 unk1E8;
                f32 unk1EC;
                f32 sizeMid;
                s32 flags;
                u8 texCols;
                u8 texRows;
                u8 unk1FA;
                u8 layer;
                f32 unk1FC;
                f32 unk200;
                f32 unk204;
                f32 unk208;
                u8 drawMode;
                u8 unk20D;
} EftPart10Def;


typedef struct EftPart10Def2 {
                Vec4 color[3];
                Vec4 colorRange[3];
                Vec4 endColor[3];
                Vec4 endColorRange[3];
                f32 stretchX[3][2];
                f32 stretchY[3][2];
                f32 stretchZ[3][2];
                f32 stretchTime[3];
                f32 unk248[3];
                f32 unk250[3];
} EftPart10Def2;

struct EftPart10Ptcl;


typedef struct EftPart10Group {
               s32 flags;
               struct EftPart10Ptcl * __ptr32 __uptr head;
               struct EftPart10Ptcl * __ptr32 __uptr tail;
               struct EftPart10Group * __ptr32 __uptr next;
               struct EftPart10Group * __ptr32 __uptr prev;
} EftPart10Group;

typedef struct EftPart10Ptcl {
                Vec4 pos;
                Vec4 dir;
                Vec4 scale;
                Vec4 color0;
                Vec4 colorStep;
                Vec4 color;
                Vec4 corner[4];
                Vec4 uv0;
                Vec4 uv1;
                f32 speed;
                f32 unkC4;
                f32 unkC8;
                f32 unkCC;
                f32 angle;
                f32 unkD4;
                f32 unkD8;
                f32 spin;
                f32 size;
                f32 sizeStep0;
                f32 sizeStep1;
                f32 unkEC;
                f32 unkF0;
                f32 unkF4;
                f32 unkF8;
                f32 unkFC;
                f32 unk100;
                f32 stretchStep[3];
                f32 stretch[3];
                f32 stretchAge;
                f32 stretchTime;
                f32 unk124;
                f32 unk128;
                f32 unk12C;
                f32 texFrame;
                f32 unk134;
                f32 life;
                f32 age;
                s32 flags;
                struct EftPart10Ptcl * __ptr32 __uptr next;
                struct EftPart10Ptcl * __ptr32 __uptr prev;
                s32 pad14C;
} EftPart10Ptcl;


typedef struct EftPart10 {
                u8 unk0[8];
                EftXTexEntry texA;
                EftXTexEntry texB;
                u8 unk28[8];
                EftPart10Def * __ptr32 __uptr def;
                EftPart10Def2 * __ptr32 __uptr def2;
                EftXTexSet * __ptr32 __uptr tex;
                s32 pad3C;
                Vec4 pos;
                Vec4 dir;
                f32 size;
                f32 rate;
                s32 texIdxA;
                s32 texIdxB;
                s32 objId;
                s32 pad74[3];
                f32 kSize[3];
                f32 dSize[3];
                f32 kSizeRange[3];
                f32 dSizeRange[3];
                EftPart10Key angle;
                EftPart10Key angleRange;
                EftPart10Key unkC0;
                EftPart10Key unkC8;
                EftPart10Key unkD0;
                EftPart10Key unkD8;
                EftPart10Key spin;
                EftPart10Key spinRange;
                EftPart10Key unkF0;
                EftPart10Key unkF8;
                EftPart10Key unk100;
                EftPart10Key unk108;
                EftPart10Key speed;
                EftPart10Key speedRange;
                EftPart10Key speedBase;
                EftPart10Key unk128;
                EftPart10Key unk130;
                EftPart10Key scaleX;
                EftPart10Key scaleY;
                EftPart10Key life;
                EftPart10Key lifeRange;
                EftPart10Key unk158;
                EftPart10Key unk160;
                EftPart10Key2 unk168;
                EftPart10Key2 dUnk168;
                EftPart10Key unk178;
                f32 keyTime;
                f32 keyMid;
                u8 unk188[8];
                Vec4 color;
                Vec4 dColor;
                Vec4 colorRange;
                Vec4 dColorRange;
                Vec4 endColor;
                Vec4 dEndColor;
                Vec4 endColorRange;
                Vec4 dEndColorRange;
                EftPart10Key2 stretchX;
                EftPart10Key2 dStretchX;
                EftPart10Key2 stretchY;
                EftPart10Key2 dStretchY;
                EftPart10Key2 stretchZ;
                EftPart10Key2 dStretchZ;
                EftPart10Key stretchTime;
                EftPart10Key unk248;
                EftPart10Key unk250;
                f32 spinA;
                f32 spinB;
                f32 rotA;
                f32 rotB;
                f32 scale;
                f32 count;
                f32 dSpinA[2];
                f32 dSpinB[2];
                f32 dScale[2];
                f32 dCount[2];
                f32 unk290;
                f32 unk294;
                f32 unk298;
                u8 unk29C[0x100];
                f32 texFrames;
                f32 age;
                f32 delay;
                f32 hold;
                f32 fade;
                f32 fadeTime;
                f32 spinTime;
                f32 spinMid;
                u8 texSlot;
                u8 kind;
                u8 unk3BE[2];
                s32 flags;
                EftPart10Group * __ptr32 __uptr groupHead;
                EftPart10Group * __ptr32 __uptr groupTail;
                s32 pad3CC;
} EftPart10;


typedef struct EftPart10Mgr {
                 void * __ptr32 __uptr list;
                 EftPart10Group group[150];
                 s32 padBBC;
                 EftPart10Ptcl ptcl[150];
                 s32 groupNext;
                 s32 ptclNext;
                 s32 padD0A8[2];
                 Mtx44 ident;
} EftPart10Mgr;


typedef struct EftPart10Arg {
               EftPart10Def * __ptr32 __uptr def;
               EftPart10Def2 * __ptr32 __uptr def2;
               EftXTexSet * __ptr32 __uptr tex;
               s32 padC;
               Vec4 pos;
               Vec4 dir;
               f32 size;
               f32 rate;
               s32 texIdxA;
               s32 texIdxB;
               s32 objId;
               s32 pad44[3];
} EftPart10Arg;
# 371 "include/battle/eft_x.h"
struct EftPart9Ptcl;


typedef struct EftPart9Def {
                u8 unk0[0x218];
                f32 unk218;
                f32 unk21C;
                f32 sizeMid;
                f32 unk224;
                f32 unk228;
                f32 unk22C;
                f32 unk230;
                s32 flags;
                u8 unk238[2];
                u8 interval;
                u8 unk23B[2];
                u8 count;
                u8 layer;
                u8 texCols;
                u8 texRows;
                u8 unk241;
                u8 unk242;
} EftPart9Def;

typedef struct EftPart9Ptcl {
                Vec4 pos;
                Vec4 origin;
                Vec4 dir;
                Vec4 vel;
                Vec4 color0;
                Vec4 colorStep;
                Vec4 color;
                Vec4 rot;
                u8 unk80[0x40];
                f32 uv[8];
                f32 rotVel[3];
                f32 unkEC;
                f32 unkF0;
                f32 unkF4;
                f32 stretchStep[3];
                f32 unk104;
                f32 unk108;
                f32 unk10C;
                f32 unk110;
                f32 unk114;
                f32 unk118;
                f32 unk11C;
                f32 stretch[3];
                f32 stretchAge;
                f32 stretchTime;
                f32 unk134;
                f32 unk138;
                f32 size;
                f32 sizeStep0;
                f32 sizeStep1;
                f32 unk148;
                f32 unk14C;
                f32 life;
                f32 age;
                f32 texFrame;
                f32 unk15C;
                f32 unk160;
                s32 flags;
                u8 texSlot;
                u8 unk169[3];
                struct EftPart9Ptcl * __ptr32 __uptr next;
                struct EftPart9Ptcl * __ptr32 __uptr prev;
                u8 unk174[0xC];
} EftPart9Ptcl;


typedef struct EftPart9 {
                EftPart9Def * __ptr32 __uptr def;
                void * __ptr32 __uptr def2;
                EftXTexSet * __ptr32 __uptr tex;
                u8 unkC[0x24];
                EftXVec pos;
                EftXVec dir;
                f32 rot[3];
                f32 size;
                f32 life;
                f32 age;
                f32 delay;
                f32 hold;
                f32 fadeTime;
                f32 fade;
                u8 unk78[0x21C];
                f32 keyTime;
                u8 unk298[4];
                f32 size0[3];
                f32 size0Range[3];
                f32 size1[3];
                f32 size1Range[3];
                f32 arc;
                f32 arcRange;
                f32 offset[3][2];
                f32 lifeMin;
                f32 lifeRange;
                f32 speed;
                f32 rotMin[3];
                f32 rotRange[3];
                f32 spin[3];
                u8 unk31C[0xC];
                f32 rotVelMin[3];
                f32 rotVelRange[3];
                f32 unk340;
                f32 unk344;
                f32 unk348;
                u8 unk34C[4];
                f32 colorMin[4];
                f32 colorRange[4];
                f32 endColorMin[4];
                f32 endColorRange[4];
                f32 unk390;
                f32 unk394;
                f32 stretch0[3];
                f32 stretch1[3];
                f32 stretchTime;
                f32 interval;
                f32 count;
                u8 texFrames;
                u8 objId;
                u8 texIdxA;
                u8 texIdxB;
                u8 kind;
                u8 unk3C1[3];
                s32 flags;
                EftPart9Ptcl * __ptr32 __uptr head;
                EftPart9Ptcl * __ptr32 __uptr tail;
} EftPart9;


typedef struct EftPart9Mgr {
                  EftPart9Ptcl ptcl[200];
                  s32 next;
                  void * __ptr32 __uptr list;
                  s32 pad[2];
} EftPart9Mgr;


typedef struct EftPart9Arg {
               EftPart9Def * __ptr32 __uptr def;
               void * __ptr32 __uptr def2;
               EftXTexSet * __ptr32 __uptr tex;
               s32 padC;
               EftXVec pos;
               EftXVec dir;
               f32 size;
               f32 life;
               u8 objId;
} EftPart9Arg;


void EftPart10_LinkGroup(EftPart10Group * __ptr32 __uptr *head, EftPart10Group * __ptr32 __uptr *tail, EftPart10Group *g);
void EftPart10_UnlinkGroup(EftPart10Group * __ptr32 __uptr *head, EftPart10Group * __ptr32 __uptr *tail, EftPart10Group *p);
void EftPart10_Emit(EftPart10 *em, EftPart10Group *g, f32 yaw, f32 pitch);
s32 EftPart10_InitPtcl(EftPart10Ptcl *p, EftPart10 *em);
void EftPart10_BuildCorners(EftPart10Ptcl *p, EftPart10 *em);
void EftPart10_LinkPtcl(EftPart10Ptcl * __ptr32 __uptr *head, EftPart10Ptcl * __ptr32 __uptr *tail, EftPart10Ptcl *p);
void EftPart10_UnlinkPtcl(EftPart10Ptcl * __ptr32 __uptr *head, EftPart10Ptcl * __ptr32 __uptr *tail, EftPart10Ptcl *p);
void EftPart10_DrawQuad(Vec4 *corner, EftXVec uv0, EftXVec uv1, EftXVec color, s32 layer, s32 texIdx, s32 noDepth,
                        EftXTexEntry *tex);
void EftPart10_DrawQuadClipped(Vec4 *corner, EftXVec uv0, EftXVec uv1, EftXVec color, s32 layer, s32 texIdx,
                               s32 noDepth, EftXTexEntry *tex);
void EftPart10_DrawBillboardClipped(Vec4 *pos, f32 w, f32 h, Vec4 *color, Vec4 *scale, f32 u0, f32 v0, f32 u1,
                                    f32 v1, f32 rot, s32 layer, s32 noDepth, u64 tex0, f32 zScale);
void EftPart10_DrawBillboard(Vec4 *pos, Vec4 *color, f32 w, s32 offX, s32 offY, f32 h, f32 u0, f32 v0, s32 layer,
                             f32 u1, f32 v1, s32 noDepth, u64 tex0, f32 rot);
void EftPart10_InitSpin(EftPart10 *em);
void EftPart10_UpdateSpin(EftPart10 *em);
void EftPart10_StartKeys(EftPart10 *em);
void EftPart10_UpdateKeys(EftPart10 *em);
void EftPart10_SetKey(EftPart10 *em, s32 idx);
void EftPart10_SelectTex(EftPart10 *em, EftXTexEntry *tbl, s32 a, s32 b);
void EftPart10_BuildTex(EftPart10 *em, EftXTexSet *tex);
EftXTask *EftPart10_Create(EftPart10Arg *arg);
void EftPart10_Stop(EftXTask *task);
void EftPart10_SetFade(EftXTask *task, s32 frames);
void EftPart10_Kill(EftXTask *task);
void EftPart10_SetPos(EftXTask *task, EftXVec pos);
void EftPart10_Warp(EftXTask *task, EftXVec pos);
void EftPart10_SetDir(EftXTask *task, EftXVec dir);
void EftPart10_SetSize(EftXTask *task, f32 size);
void EftPart10_SetRate(EftXTask *task, f32 rate);
void EftPart10_SetTex(EftXTask *task, EftXTexSet *tex, s32 a, s32 b);
void EftPart10_SetDelay(EftXTask *task, s32 frames);
void EftPart10_SetHold(EftXTask *task, s32 frames);
s32 EftPart10_SetNoDepth(EftXTask *task);
s32 EftPart10_SetKind(EftXTask *task, s32 kind);
s32 EftPart10_IsAlive(EftXTask *task);
s32 EftPart10_IsCornerOffScreen(s32 x, s32 y, s32 z);


void EftLayer3_Init(EftXTask *task);
void EftLayer3_Term(EftXTask *task);
void EftLayer3_Update(EftXTask *task);
void EftLayer3_Reset(EftXTask *task);


void EftQuadMgr_Init(EftXTask *task);
void EftQuadMgr_Update(EftXTask *task);
void EftQuadMgr_Reset(EftXTask *task);
void EftQuadMgr_Term(EftXTask *task);
void EftQuad_Init(EftXTask *task, EftPart9Arg *arg);
void EftQuad_Update(EftXTask *task);
void EftQuad_PostUpdate(EftXTask *task);
void EftQuad_Draw(EftXTask *task);
void EftQuad_Reset(EftXTask *task);
void EftQuad_Term(EftXTask *task);
s32 EftQuad_InitQuad(EftPart9Ptcl *p, EftPart9 *em);
# 3 "/src/src/battle/eft_x_c.c" 2
# 16 "/src/src/battle/eft_x_c.c"
typedef struct EftXcView {
                u8 unk0[0x140];
                Mtx44 world2screen;
} EftXcView;



extern EftPart9Mgr * __ptr32 __uptr gEftQuadMgr;
extern EftXcView * __ptr32 __uptr gBtlCamView;

extern s32 Port_Rand(void);
extern void *memset(void *dst, s32 c, u32 n);
extern f32 Port_sinf(f32 x);
extern f32 Port_cosf(f32 x);
extern f32 Rand_FloatRange(f32 a, f32 b);
extern void Vec4_Set(Vec4 *dst, f32 x, f32 y, f32 z, f32 w);
extern void Vec4_Copy(Vec4 *dst, Vec4 *src);
extern void Vec3_Sub(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec3_Scale(Vec4 *dst, Vec4 *src, f32 s);
extern void Vec3_Normalize(Vec4 *dst, Vec4 *src);
extern void Mtx_StoreIdentity(Mtx44 *m);
extern void Mtx_MulVec4(Vec4 *dst, Mtx44 *m, Vec4 *v);
extern void Mtx_RotateZ(Mtx44 *dst, Mtx44 *src, f32 angle);
extern void Vu0Cur_Push(void);
extern void Vu0Cur_LoadMtx(Mtx44 *m);
extern void Vu0Cur_Pop(void);
extern void Vec4_Clamp(Vec4 *dst, Vec4 *src, f32 lo, f32 hi);
extern f32 EftMath_WrapAngle(f32 angle);
extern s32 BtlPool_GetCurrent(void);
extern void *BtlPool_Alloc(s32 slot, s32 size);
extern void BtlPool_Free(s32 slot, void *ptr);
extern void *BtlTask_CreateChildList(void *task, s32 count, s32 workSize);
extern void BtlTask_SetDead(EftXTask *task);
extern s32 BtlScene_IsEffectStopped(s32 objId, s32 kind);
extern s32 BtlScene_IsEffectHidden(s32 objId, s32 kind);
extern s32 BtlScene_IsCharInView(s32 objId);


extern void EftQuad_StepAll(EftPart9 *em);
extern void EftQuad_DrawAllFacing(EftPart9 *em, s32 layer);
extern void EftQuad_DrawAllSprite(EftPart9 *em, s32 layer);
extern void EftQuad_Emit(EftPart9 *em);
extern void EftQuad_ListRemove(EftPart9Ptcl * __ptr32 __uptr *head, EftPart9Ptcl * __ptr32 __uptr *tail, EftPart9Ptcl *p);
extern void EftQuad_CalcKeyDeltas(EftXTask *task);
extern void EftQuad_Animate(EftXTask *task);
extern void EftQuad_SetSheet(EftPart9 *em, s32 cols, s32 rows);
extern void EftQuad_SetTex(EftPart9 *em, EftXTexSet *tex, s32 a, s32 b);
extern void EftQuad_LoadTex(EftPart9 *em, EftXTexSet *tex);
extern void EftQuad_SetLastKey(EftPart9 *em);

static inline f32 EftQuad_Clamp(f32 x, f32 lo, f32 hi) {
    if (x < lo) {
        return lo;
    }
    if (hi < x) {
        return hi;
    }
    return x;
}


void EftQuadMgr_Init(EftXTask *task) {
    gEftQuadMgr = ({ __auto_type __r2l1 = (sizeof(EftPart9Mgr)); __auto_type __r2l2 = (BtlPool_GetCurrent()); BtlPool_Alloc(__r2l2, __r2l1); });
    memset(gEftQuadMgr, 0, sizeof(EftPart9Mgr));
    gEftQuadMgr->list = BtlTask_CreateChildList(task, 30, sizeof(EftPart9));
}


void EftQuadMgr_Update(EftXTask *task) {
}


void EftQuadMgr_Reset(EftXTask *task) {
    memset(gEftQuadMgr, 0, sizeof(gEftQuadMgr->ptcl));
}


void EftQuadMgr_Term(EftXTask *task) {
    ({ __auto_type __r2l3 = (gEftQuadMgr); __auto_type __r2l4 = (BtlPool_GetCurrent()); BtlPool_Free(__r2l4, __r2l3); });
    gEftQuadMgr = 0;
}


void EftQuad_Init(EftXTask *task, EftPart9Arg *arg) {
    EftPart9 * __ptr32 __uptr em = task->work;
    EftPart9Def * __ptr32 __uptr def = arg->def;

    memset(em, 0, sizeof(EftPart9));
    em->def = arg->def;
    em->def2 = arg->def2;
    em->objId = arg->objId;
    em->pos = arg->pos;
    em->dir = arg->dir;
    Vec3_Normalize(((Vec4 * __ptr32 __uptr )(&em->dir)), ((Vec4 * __ptr32 __uptr )(&em->dir)));
    em->size = arg->size;
    em->interval = def->interval;
    em->count = def->count;
    em->life = arg->life * 0xf00000p-19f;
    if (def->texCols >= 2 || def->texRows >= 2) {
        EftQuad_SetSheet(em, def->texCols, def->texRows);
        em->flags |= 0x0400;
    }
    EftQuad_SetTex(em, arg->tex, 0, 0);
    em->head = 0;
    em->tail = 0;
    em->flags |= 0x0001;
    if (def->flags & 0x10) {
        EftQuad_CalcKeyDeltas(task);
        em->flags |= 0x2000;
    } else {
        EftQuad_SetLastKey(em);
        em->rot[0] = 0x0p0f;
        em->rot[1] = 0x0p0f;
        em->rot[2] = 0x0p0f;
    }
}


void EftQuad_Update(EftXTask *task) {
    EftPart9 * __ptr32 __uptr em = task->work;
    EftPart9Def * __ptr32 __uptr def = em->def;
    f32 t = 0x800000p-23f;
    s32 i;

    if (!BtlScene_IsEffectStopped(em->objId, em->kind)) {
        if (0x0p0f < em->delay) {
            em->delay -= t;
            return;
        }
        if ((em->flags & 0x0008) && !(em->flags & 0x0004)) {
            f32 r = em->fade / em->fadeTime;

            r = EftQuad_Clamp(r, 0x0p0f, 0x800000p-23f);
            em->fade -= 0x800000p-23f;
            if (em->fade < 0x0p0f) {
                em->flags |= 0x0010;
            }
        }
        if (em->flags & 0x2000) {
            EftQuad_Animate(task);
        }
        if (!(em->flags & 0x0002)) {
            if ((s32)em->age % (s32)em->interval == 0) {
                for (i = 0; i < (s32)em->count; i++) {
                    em->rot[0] += em->spin[0] * 0xc90fdap-22f;
                    em->rot[1] += em->spin[1] * 0xc90fdap-22f;
                    em->rot[2] += em->spin[2] * 0xc90fdap-22f;
                    em->rot[0] = EftMath_WrapAngle(em->rot[0]);
                    em->rot[1] = EftMath_WrapAngle(em->rot[1]);
                    em->rot[2] = EftMath_WrapAngle(em->rot[2]);
                    EftQuad_Emit(em);
                }
            }
        }
        EftQuad_StepAll(em);
        if (0x0p0f < em->life) {
            em->life -= 0x800000p-23f;
            if (em->life <= 0x0p0f) {
                em->life = 0x0p0f;
                if (0x0p0f < em->fadeTime) {
                    em->flags |= 0x0008;
                } else {
                    em->flags |= 0x0002;
                }
            }
        }
        if (em->flags & 0x0004) {
            em->hold -= 0x800000p-23f;
            if (em->hold < 0x0p0f) {
                em->flags &= ~0x0004;
                if (!(em->flags & 0x0008)) {
                    em->flags |= 0x0002;
                }
            }
        }
        em->age += 0x800000p-23f;
        if (em->head == 0 && (em->flags & 0x0002)) {
            em->flags |= 0x0010;
        }
        if (em->flags & 0x0010) {
            BtlTask_SetDead(task);
        }
        if (em->flags & 0x2000) {
            EftQuad_CalcKeyDeltas(task);
            if (em->age >= em->keyTime) {
                EftQuad_SetLastKey(em);
                em->count = def->count;
                em->interval = def->interval;
                em->flags &= ~0x2000;
            }
        }
    }
    if (!(em->flags & 0x0020)) {
        if (!(em->flags & 0x0010)) {
            EftQuad_LoadTex(em, em->tex);
        }
    }
}


void EftQuad_PostUpdate(EftXTask *task) {
}


void EftQuad_Draw(EftXTask *task) {
    EftPart9 * __ptr32 __uptr em = task->work;
    EftPart9Def * __ptr32 __uptr def = em->def;

    if (em->tex == 0) {
        return;
    }
    if (BtlScene_IsEffectHidden(em->objId, em->kind)) {
        return;
    }
    if ((em->flags & 0x0080) && !BtlScene_IsCharInView(em->objId)) {
        return;
    }
    Vu0Cur_Push();
    Vu0Cur_LoadMtx(&gBtlCamView->world2screen);
    if (em->def->flags & 0x20) {
        EftQuad_DrawAllFacing(em, def->layer);
    } else {
        EftQuad_DrawAllSprite(em, def->layer);
    }
    Vu0Cur_Pop();
}


void EftQuad_Reset(EftXTask *task) {
    BtlTask_SetDead(task);
}


void EftQuad_Term(EftXTask *task) {
    EftPart9 * __ptr32 __uptr em = task->work;
    EftPart9Ptcl * __ptr32 __uptr p;

    for (p = em->head; p != 0; p = p->next) {
        p->flags = 0;
        EftQuad_ListRemove(&em->head, &em->tail, p);
    }
    em->flags = 0;
}



s32 EftQuad_InitQuad(EftPart9Ptcl *p, EftPart9 *em) {
    Mtx44 m;
    Vec4 up;
    f32 sz[4];
    Vec4 end;
    EftPart9Def * __ptr32 __uptr def = em->def;
    f32 x;
    f32 y;
    f32 a;

    x = Rand_FloatRange(em->offset[0][0], em->offset[0][0] + em->offset[0][1]);
    y = Rand_FloatRange(em->offset[1][0], em->offset[1][0] + em->offset[1][1]);
    ({ __auto_type __r2l5 = (0x800000p-23f); __auto_type __r2l6 = (Rand_FloatRange(em->offset[2][0], em->offset[2][0] + em->offset[2][1])); __auto_type __r2l7 = (y); __auto_type __r2l8 = (x); __auto_type __r2l9 = (&p->pos); Vec4_Set(__r2l9, __r2l8, __r2l7, __r2l6, __r2l5); });
    Vec4_Copy(&p->origin, ((Vec4 * __ptr32 __uptr )(&em->pos)));
    Mtx_StoreIdentity(&m);
    Vec4_Set(&up, 0x0p0f, 0x0p0f, 0x800000p-23f, 0x800000p-23f);
    a = Rand_FloatRange(em->arc, em->arc + em->arcRange) * 0xc90fdap-22f;
    p->dir.x = Port_sinf(a);
    p->dir.y = 0x0p0f;
    p->dir.z = Port_cosf(a);
    p->dir.w = 0x800000p-23f;
    ({ __auto_type __r2l10 = (EftMath_WrapAngle(Rand_FloatRange(0x0p0f, 0x800000p-23f) * 0xc90fdap-21f)); __auto_type __r2l11 = (&m); __auto_type __r2l12 = (&m); Mtx_RotateZ(__r2l12, __r2l11, __r2l10); });
    Mtx_MulVec4(&p->dir, &m, &p->dir);
    Vec3_Sub(&p->vel, &up, &p->dir);
    Vec3_Normalize(&p->vel, &p->vel);
    Vec3_Scale(&p->vel, &p->vel, em->speed);
    p->rotVel[0] = Rand_FloatRange(em->rotVelMin[0], em->rotVelMin[0] + em->rotVelRange[0]) * 0xc90fdap-22f;
    p->rotVel[1] = Rand_FloatRange(em->rotVelMin[1], em->rotVelMin[1] + em->rotVelRange[1]) * 0xc90fdap-22f;
    p->rotVel[2] = Rand_FloatRange(em->rotVelMin[2], em->rotVelMin[2] + em->rotVelRange[2]) * 0xc90fdap-22f;
    p->rot.x = Rand_FloatRange(em->rotMin[0], em->rotMin[0] + em->rotRange[0]) * 0xc90fdap-21f;
    p->rot.y = Rand_FloatRange(em->rotMin[1], em->rotMin[1] + em->rotRange[1]) * 0xc90fdap-21f;
    p->rot.z = Rand_FloatRange(em->rotMin[2], em->rotMin[2] + em->rotRange[2]) * 0xc90fdap-21f;
    p->rot.w = 0x800000p-23f;
    p->rot.x += em->rot[0];
    p->rot.y += em->rot[1];
    p->rot.z += em->rot[2];
    if (def->flags & 0x100) {
        if (!(Port_Rand() & 1)) {
            p->rot.x = -p->rot.x;
        }
    }
    if (def->flags & 0x200) {
        if (!(Port_Rand() & 1)) {
            p->rot.y = -p->rot.y;
        }
    }
    if (def->flags & 0x400) {
        if (!(Port_Rand() & 1)) {
            p->rot.z = -p->rot.z;
        }
    }
    if (def->flags & 2) {
        if (!(Port_Rand() & 1)) {
            p->rotVel[2] = -p->rotVel[2];
        }
    }
    if (def->flags & 1) {
        p->rotVel[2] = -p->rotVel[2];
    }
    p->life = Rand_FloatRange(em->lifeMin, em->lifeMin + em->lifeRange) * 0xf00000p-19f;
    p->age = 0x0p0f;
    if (p->life <= p->age) {
        return 0;
    }
    p->next = 0;
    p->prev = 0;
    if (em->texIdxA == em->texIdxB) {
        p->texSlot = em->texIdxA;
    } else {
        p->texSlot = em->texIdxA + em->texIdxB;
    }
    if ((def->flags & 4) && p->rotVel[2] < 0x0p0f) {
        p->uv[0] = 0xfc0000p-24f;
        p->uv[1] = 0x800000p-29f;
        p->uv[2] = 0x800000p-29f;
        p->uv[3] = 0x800000p-29f;
        p->uv[4] = 0xfc0000p-24f;
        p->uv[5] = 0xfc0000p-24f;
        p->uv[6] = 0x800000p-29f;
        p->uv[7] = 0xfc0000p-24f;
    } else {
        p->uv[0] = 0x800000p-29f;
        p->uv[1] = 0x800000p-29f;
        p->uv[2] = 0x800000p-29f;
        p->uv[3] = 0xfc0000p-24f;
        p->uv[4] = 0xfc0000p-24f;
        p->uv[5] = 0x800000p-29f;
        p->uv[6] = 0xfc0000p-24f;
        p->uv[7] = 0xfc0000p-24f;
    }
    p->texFrame = Rand_FloatRange(0x0p0f, em->texFrames - 1);
    if (def->flags & 8) {
        p->unk11C = em->unk348 * 0xf00000p-19f;
        p->unk118 = 0x0p0f;
        if (0x0p0f < em->unk348) {
            p->unkF4 = em->unk344 - em->unk340;
            p->unk114 = em->unk340;
            p->flags |= 0x800;
        }
    }
    if (def->flags & 0x80) {
        p->stretchTime = em->stretchTime * 0xf00000p-19f;
        p->stretchAge = 0x0p0f;
        if (p->stretchAge < p->stretchTime) {
            p->stretchStep[0] = em->stretch1[0] - em->stretch0[0];
            p->stretchStep[1] = em->stretch1[1] - em->stretch0[1];
            p->stretchStep[2] = em->stretch1[2] - em->stretch0[2];
            p->stretch[0] = em->stretch0[0];
            p->stretch[1] = em->stretch0[1];
            p->stretch[2] = em->stretch0[2];
            if (p->stretchStep[0] != 0x0p0f) {
                p->flags |= 0x10000;
            }
            if (p->stretchStep[1] != 0x0p0f) {
                p->flags |= 0x20000;
            }
            if (p->stretchStep[2] != 0x0p0f) {
                p->flags |= 0x40000;
            }
        }
    } else {
        p->stretch[0] = 0x800000p-23f;
        p->stretch[1] = 0x800000p-23f;
        p->stretch[2] = 0x800000p-23f;
    }
    sz[0] = Rand_FloatRange(em->size0[0], em->size0[0] + em->size0Range[0]);
    sz[1] = Rand_FloatRange(em->size0[1], em->size0[1] + em->size0Range[1]);
    sz[2] = Rand_FloatRange(em->size0[2], em->size0[2] + em->size0Range[2]);
    p->size = sz[0];
    p->sizeStep0 = (sz[1] - sz[0]) / (p->life * def->sizeMid);
    p->sizeStep1 = (sz[2] - sz[1]) / (p->life * (0x800000p-23f - def->sizeMid));
    p->unk138 = p->unk134 = Rand_FloatRange(def->unk224, def->unk224 + def->unk228);
    sz[0] = Rand_FloatRange(em->size1[0], em->size1[0] + em->size1Range[0]);
    sz[1] = Rand_FloatRange(em->size1[1], em->size1[1] + em->size1Range[1]);
    sz[2] = Rand_FloatRange(em->size1[2], em->size1[2] + em->size1Range[2]);
    p->unk108 = sz[0];
    p->unk10C = (sz[1] - sz[0]) / (p->life * def->sizeMid);
    p->unk110 = (sz[2] - sz[1]) / (p->life * (0x800000p-23f - def->sizeMid));
    p->unk104 = Rand_FloatRange(def->unk22C, def->unk22C + def->unk230);
    memset(&end, 0, sizeof(end));
    switch (def->unk242) {
    case 2:
        if (Port_Rand() & 1) {
            break;
        }
    case 1:
        p->flags |= 0x40;
        break;
    }
    p->unk15C = em->unk390;
    p->unk160 = em->unk394;
    p->unk14C = 0x0p0f;
    p->unk148 = p->life * (p->unk160 - p->unk15C);
    if (p->unk148 != p->life && p->unk14C < p->unk148) {
        p->flags |= 0x8000;
    }
    p->color0.x = Rand_FloatRange(em->colorMin[0], em->colorMin[0] + em->colorRange[0]);
    p->color0.y = Rand_FloatRange(em->colorMin[1], em->colorMin[1] + em->colorRange[1]);
    p->color0.z = Rand_FloatRange(em->colorMin[2], em->colorMin[2] + em->colorRange[2]);
    p->color0.w = 0x0p0f;
    end.x = Rand_FloatRange(em->endColorMin[0], em->endColorMin[0] + em->endColorRange[0]);
    end.y = Rand_FloatRange(em->endColorMin[1], em->endColorMin[1] + em->endColorRange[1]);
    end.z = Rand_FloatRange(em->endColorMin[2], em->endColorMin[2] + em->endColorRange[2]);
    end.w = 0x0p0f;
    Vec4_Clamp(&p->color0, &p->color0, end.w, 0xff0000p-16f);
    Vec4_Clamp(&end, &end, 0x0p0f, 0xff0000p-16f);
    Vec4_Copy(&p->color, &p->color0);
    Vec3_Sub(&p->colorStep, &end, &p->color0);
    p->color.w = Rand_FloatRange(em->colorMin[3], em->colorMin[3] + em->colorRange[3]);
    p->color.w = EftQuad_Clamp(p->color.w, 0x0p0f, 0xff0000p-16f);
    p->unkEC = p->life * def->unk218;
    p->unkF0 = p->life * (0x800000p-23f - def->unk21C);
    return 1;
}
