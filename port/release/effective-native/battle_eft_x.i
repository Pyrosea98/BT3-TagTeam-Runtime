# 1 "/src/src/battle/eft_x.c"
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
# 1 "/src/src/battle/eft_x.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/battle/eft_x.c" 2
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
# 3 "/src/src/battle/eft_x.c" 2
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
# 4 "/src/src/battle/eft_x.c" 2


extern f32 Port_WideFactor(void);
# 26 "/src/src/battle/eft_x.c"
typedef struct EftXView {
                Mtx44 world2view;
                Mtx44 world2view2;
                u8 unk80[0xC0];
                Mtx44 world2screen;
                u8 unk180[0xB4];
                f32 screenDist;
} EftXView;


typedef struct EftXVert {
               Vec4 pos;
               Vec4 uv;
               Vec4 color;
} EftXVert;


typedef struct EftXXyzf {
    u64 x : 16;
    u64 y : 16;
    u64 z : 24;
    u64 f : 8;
} EftXXyzf;

typedef struct EftXRgbaq {
    u8 r, g, b, a;
    f32 q;
} EftXRgbaq;

typedef struct EftXSt {
    f32 s, t;
} EftXSt;


typedef struct EftXStripPkt {
               u32 dmaTag;
               struct EftXStripPkt * __ptr32 __uptr next;
               u32 vif0;
               u32 vif1;
               u64 gifTag;
               u64 regs;
               u64 prim;
               u64 tex0;
    struct {
                   EftXRgbaq rgbaq;
                   EftXSt st;
                   EftXXyzf xyz;
    } v[4];
} EftXStripPkt;


typedef struct EftXQuadPkt {
               u32 dmaTag;
               struct EftXQuadPkt * __ptr32 __uptr next;
               u32 vif0;
               u32 vif1;
               u64 gifTag;
               u64 regs;
               u64 prim;
               u64 tex0;
               EftXRgbaq rgbaq;
               EftXSt st0;
               EftXXyzf xyz0;
               EftXSt st1;
               EftXXyzf xyz1;
               EftXSt st2;
               EftXXyzf xyz2;
               EftXSt st3;
               EftXXyzf xyz3;
               u64 nop;
} EftXQuadPkt;






extern EftPart10Mgr * __ptr32 __uptr gEftPart10Mgr;
extern EftXView * __ptr32 __uptr gBtlCamView;
extern void * __ptr32 __uptr gEftPart10Class[6];

extern s32 Port_Rand(void);
extern void *memset(void *dst, s32 c, u32 n);
extern f32 Port_sinf(f32 x);
extern f32 Port_cosf(f32 x);
extern f32 Port_atan2f(f32 y, f32 x);
extern f32 Mathf_Asin(f32 x);
extern f32 Rand_FloatRange(f32 a, f32 b);
extern s32 Rand_IntRange(s32 a, s32 b);
extern void Vec4_Set(Vec4 *dst, f32 x, f32 y, f32 z, f32 w);
extern void Vec4_Copy(Vec4 *dst, Vec4 *src);
extern void Vec4_Add(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec3_Add(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec4_Sub(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec3_Sub(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec3_Scale(Vec4 *dst, Vec4 *src, f32 s);
extern void Vec3_Normalize(Vec4 *dst, Vec4 *src);
extern void Mtx_MulVec4(Vec4 *dst, Mtx44 *m, Vec4 *v);
extern void Vec4_Clamp(Vec4 *dst, Vec4 *src, f32 lo, f32 hi);
extern void Vec4_Mul(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec4_ToInt(EftXIVec *dst, Vec4 *src);
extern void Mtx_Translate(Mtx44 *dst, Mtx44 *src, Vec4 *v);
extern void Mtx_Mul(Mtx44 *dst, Mtx44 *a, Mtx44 *b);
extern void Mtx_InverseRT(Mtx44 *dst, Mtx44 *src);
extern void Mtx_RotateZ(Mtx44 *dst, Mtx44 *src, f32 angle);
extern void Vu0Cur_LoadIdentity(void);
extern void Vu0Cur_Push(void);
extern void Vu0Cur_Pop(void);
extern void Vu0Cur_Translate(Vec4 *v);
extern void Vu0Cur_RotateZ(f32 angle);
extern void Vu0Cur_RotateX(f32 angle);
extern void Vu0Cur_RotateY(f32 angle);
extern void Vu0Cur_ScaleDiagUniform(f32 scale);
extern void Vu0Cur_MulVec4(Vec4 *dst, Vec4 *src);
extern s32 Vu0Cur_ProjectPoint(EftXIVec *out, Vec4 *pos);
extern s32 Vu0Cur_ProjectPointsStq(EftXIVec *xyz, Vec4 *stq, Vec4 *pos, Vec4 *uv, s32 n);
extern void ClipVtx_Set(EftXVert *out, Vec4 *pos, Vec4 *uv, Vec4 *color);
extern f32 EftMath_WrapAngle(f32 angle);
extern void EftGfx_DrawPolyFixedZ(EftXVert *verts, s32 arg1, s32 arg2, s32 arg3, s32 front, s32 flip, u64 tex, s32 z);
extern void EftGfx_DrawPolyScaledZ(EftXVert *verts, s32 arg1, s32 arg2, s32 arg3, s32 front, s32 flip, u64 tex,
                                   f32 zScale);
extern u64 EftVram_AddImage(EftXTexEntry *tex, s32 a, s32 b);
extern u64 EftVram_AddClut(EftXTexEntry *tex);
extern EftXTask *BtlTaskList_AddTail(void *list, void *cls, void *arg);
extern void EftPart10_Update(EftXTask *task);

s32 EftPart10_InitPtcl(EftPart10Ptcl *p, EftPart10 *em);
void EftPart10_LinkPtcl(EftPart10Ptcl * __ptr32 __uptr *head, EftPart10Ptcl * __ptr32 __uptr *tail, EftPart10Ptcl *p);
void EftPart10_SelectTex(EftPart10 *em, EftXTexEntry *tbl, s32 a, s32 b);
s32 EftPart10_IsCornerOffScreen(s32 x, s32 y, s32 z);


void EftPart10_LinkGroup(EftPart10Group * __ptr32 __uptr *head, EftPart10Group * __ptr32 __uptr *tail, EftPart10Group *g) {
    if (*head == 0) {
        *head = g;
        *tail = g;
    } else {
        g->prev = *tail;
        (*tail)->next = g;
        *tail = g;
    }
}


void EftPart10_UnlinkGroup(EftPart10Group * __ptr32 __uptr *head, EftPart10Group * __ptr32 __uptr *tail, EftPart10Group *p) {
    EftPart10Group * __ptr32 __uptr prev;
    EftPart10Group * __ptr32 __uptr a;
    EftPart10Group * __ptr32 __uptr b;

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




void EftPart10_Emit(EftPart10 *em, EftPart10Group *g, f32 yaw, f32 pitch) {
    EftPart10Ptcl * __ptr32 __uptr p;
    u8 i;

    if (gEftPart10Mgr->ptclNext >= 150) {
        gEftPart10Mgr->ptclNext = 0;
    }
    i = gEftPart10Mgr->ptclNext;
    do {
        p = &gEftPart10Mgr->ptcl[i];
        i++;
        if (i >= 150) {
            i = 0;
        }
        if (p->flags == 0 && EftPart10_InitPtcl(p, em)) {
            f32 c = Port_cosf(yaw);

            p->dir.x = Port_sinf(pitch) * c;
            p->dir.y = Port_cosf(pitch) * c;
            p->dir.z = Port_sinf(yaw);
            p->dir.w = 0x800000p-23f;
            Vec4_Copy(&p->pos, &p->dir);
            p->flags |= 0x0001;
            EftPart10_LinkPtcl(&g->head, &g->tail, p);
            gEftPart10Mgr->ptclNext = i;
            return;
        }
    } while (i != gEftPart10Mgr->ptclNext);
}



s32 EftPart10_InitPtcl(EftPart10Ptcl *p, EftPart10 *em) {
    EftPart10Def * __ptr32 __uptr def = em->def;
    Vec4 size;
    Vec4 end;
    f32 life;
    f32 t;

    Vec4_Set(&p->pos, 0x0p0f, 0x0p0f, 0x0p0f, 0x800000p-23f);
    Vec4_Set(&p->scale, em->scaleX.v, em->scaleY.v, 0x0p0f, 0x800000p-23f);
    p->speed = em->speedBase.v + Rand_FloatRange(em->speed.v, em->speed.v + em->speedRange.v);
    p->unkC4 = Rand_FloatRange(em->unk128.v, em->unk128.v + em->unk130.v);
    p->unkC4 *= em->size;
    life = Rand_FloatRange(em->life.v, em->life.v + em->lifeRange.v) * 0xf00000p-19f;
    p->age = 0x0p0f;
    p->life = life;
    if (life <= 0x0p0f) {
        return 0;
    }
    t = Rand_FloatRange(em->unk158.v, em->unk158.v + em->unk160.v) * 0xf00000p-19f;
    p->flags = 0;
    p->next = 0;
    p->prev = 0;
    p->unkC8 = 0x0p0f;
    p->unkCC = 0x0p0f;
    p->unk134 = t;
    p->angle = (Rand_FloatRange(em->angle.v, em->angle.v + em->angleRange.v) + em->unk290) * 0xc90fdap-21f;
    p->unkD4 = Rand_FloatRange(em->unkC0.v, em->unkC0.v + em->unkC8.v) * 0xc90fdap-22f;
    p->unkD8 = Rand_FloatRange(em->unkD0.v, em->unkD0.v + em->unkD8.v) * 0xc90fdap-22f;
    p->spin = Rand_FloatRange(em->spin.v, em->spin.v + em->spinRange.v) * 0xc90fdap-22f;
    if (def->flags & 4) {
        if (!(Port_Rand() & 1)) {
            p->spin = -p->spin;
        }
    }
    if ((def->flags & 2) && p->spin < 0x0p0f) {
        Vec4_Set(&p->uv0, 0xfc0000p-24f, 0x800000p-29f, 0x800000p-29f, 0x800000p-29f);
        Vec4_Set(&p->uv1, 0xfc0000p-24f, 0xfc0000p-24f, 0x800000p-29f, 0xfc0000p-24f);
        p->flags |= 0x0200;
    } else {
        Vec4_Set(&p->uv0, 0x800000p-29f, 0x800000p-29f, 0x800000p-29f, 0xfc0000p-24f);
        Vec4_Set(&p->uv1, 0xfc0000p-24f, 0x800000p-29f, 0xfc0000p-24f, 0xfc0000p-24f);
    }
    if (def->flags & 0x10) {
        p->texFrame = Rand_IntRange(0, em->texFrames - 0x800000p-23f);
    } else {
        p->texFrame = 0x0p0f;
    }
    size.x = Rand_FloatRange(em->kSize[0], em->kSize[0] + em->kSizeRange[0]);
    size.y = Rand_FloatRange(em->kSize[1], em->kSize[1] + em->kSizeRange[1]);
    size.z = Rand_FloatRange(em->kSize[2], em->kSize[2] + em->kSizeRange[2]);
    p->sizeStep0 = (size.y - size.x) / (p->life * def->sizeMid);
    p->sizeStep1 = (size.z - size.y) / (p->life * (0x800000p-23f - def->sizeMid));
    p->size = size.x;
    if (def->flags & 0x80) {
        p->unk100 = em->unk178.v * 0xf00000p-19f;
        p->unkFC = 0x0p0f;
        p->unk12C = em->unk168.b - em->unk168.a;
        p->unkF8 = em->unk168.a;
        p->unkF4 = em->unk168.a;
    } else {
        p->unkF4 = 0x800000p-23f;
    }
    if (def->unk20D == 2) {
        if (!(Port_Rand() & 1)) {
            p->flags |= 0x0080;
        }
    } else if (def->unk20D != 1) {
        p->flags |= 0x0080;
    }
    p->unk128 = p->life * (em->unk250.v - em->unk248.v);
    p->unk124 = 0x0p0f;
    if (p->unk128 <= p->unk124) {
        p->unk128 = p->life;
    }
    p->color0.x = Rand_FloatRange(em->color.x, em->color.x + em->colorRange.x);
    p->color0.y = Rand_FloatRange(em->color.y, em->color.y + em->colorRange.y);
    p->color0.z = Rand_FloatRange(em->color.z, em->color.z + em->colorRange.z);
    p->color0.w = Rand_FloatRange(em->color.w, em->color.w + em->colorRange.w);
    end.x = Rand_FloatRange(em->endColor.x, em->endColor.x + em->endColorRange.x);
    end.y = Rand_FloatRange(em->endColor.y, em->endColor.y + em->endColorRange.y);
    end.z = Rand_FloatRange(em->endColor.z, em->endColor.z + em->endColorRange.z);
    end.w = 0x0p0f;
    Vec4_Clamp(&p->color0, &p->color0, 0x0p0f, 0xff0000p-16f);
    Vec4_Clamp(&end, &end, 0x0p0f, 0xff0000p-16f);
    Vec4_Copy(&p->color, &p->color0);
    p->color.w = 0x0p0f;
    Vec3_Sub(&p->colorStep, &end, &p->color);
    p->unkEC = p->life * def->unk1E8;
    p->unkF0 = p->life * (0x800000p-23f - def->unk1EC);
    if (def->flags & 0x100) {
        p->stretchTime = em->stretchTime.v * 0xf00000p-19f;
        p->stretchAge = 0x0p0f;
        p->stretchStep[0] = em->stretchX.b - em->stretchX.a;
        p->stretchStep[1] = em->stretchY.b - em->stretchY.a;
        p->stretchStep[2] = em->stretchZ.b - em->stretchZ.a;
        p->stretch[0] = em->stretchX.a;
        p->stretch[1] = em->stretchY.a;
        p->stretch[2] = em->stretchZ.a;
        if (p->stretchStep[0] != 0x0p0f) {
            p->flags |= 0x2000;
        }
        if (p->stretchStep[1] != 0x0p0f) {
            p->flags |= 0x4000;
        }
        if (p->stretchStep[2] != 0x0p0f) {
            p->flags |= 0x8000;
        }
    }
    return 1;
}



void EftPart10_BuildCorners(EftPart10Ptcl *p, EftPart10 *em) {
    Vec4 dir;
    f32 pitch;
    f32 yaw;

    Vec4_Set(&p->corner[0], p->size * (-0x800000p-24f), p->size * (-0x800000p-24f), 0x0p0f, 0x800000p-23f);
    Vec4_Set(&p->corner[1], p->size * (-0x800000p-24f), p->size * 0x800000p-24f, 0x0p0f, 0x800000p-23f);
    Vec4_Set(&p->corner[2], p->size * 0x800000p-24f, p->size * (-0x800000p-24f), 0x0p0f, 0x800000p-23f);
    Vec4_Set(&p->corner[3], p->size * 0x800000p-24f, p->size * 0x800000p-24f, 0x0p0f, 0x800000p-23f);
    Vu0Cur_ScaleDiagUniform(em->size * em->scale * p->unkF4);
    Vu0Cur_Translate(&p->scale);
    Vu0Cur_RotateZ(p->angle);
    Vec3_Normalize(&dir, &p->pos);
    pitch = EftMath_WrapAngle(Mathf_Asin(-dir.y));
    yaw = EftMath_WrapAngle(Port_atan2f(dir.x, dir.z));
    Vu0Cur_RotateX(pitch);
    Vu0Cur_RotateY(yaw);
    Vu0Cur_Translate(&p->pos);
    Vu0Cur_Translate(&em->pos);
    Vu0Cur_MulVec4(&p->corner[0], &p->corner[0]);
    Vu0Cur_MulVec4(&p->corner[1], &p->corner[1]);
    Vu0Cur_MulVec4(&p->corner[2], &p->corner[2]);
    Vu0Cur_MulVec4(&p->corner[3], &p->corner[3]);
}


void EftPart10_LinkPtcl(EftPart10Ptcl * __ptr32 __uptr *head, EftPart10Ptcl * __ptr32 __uptr *tail, EftPart10Ptcl *p) {
    if (*head == 0) {
        *head = p;
        *tail = p;
    } else {
        p->prev = *tail;
        (*tail)->next = p;
        *tail = p;
    }
}


void EftPart10_UnlinkPtcl(EftPart10Ptcl * __ptr32 __uptr *head, EftPart10Ptcl * __ptr32 __uptr *tail, EftPart10Ptcl *p) {
    EftPart10Ptcl * __ptr32 __uptr prev;
    EftPart10Ptcl * __ptr32 __uptr a;
    EftPart10Ptcl * __ptr32 __uptr b;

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




void EftPart10_DrawQuad(Vec4 *corner, EftXVec uv0, EftXVec uv1, EftXVec color, s32 layer, s32 texIdx, s32 noDepth,
                        EftXTexEntry *tex) {
    Vec4 uv[4];
    Vec4 stq[4];
    EftXIVec scr[4];
    EftXIVec col;
    EftXStripPkt * __ptr32 __uptr p;
    OtEntry * __ptr32 __uptr e;
    s32 abe = 1;
    s32 ctx;
    s32 z;
    s32 l;

    Vec4_Set(&uv[0], uv0.x, uv0.y, 0x800000p-23f, 0x800000p-23f);
    Vec4_Set(&uv[1], uv0.z, uv0.w, 0x800000p-23f, 0x800000p-23f);
    Vec4_Set(&uv[2], uv1.x, uv1.y, 0x800000p-23f, 0x800000p-23f);
    Vec4_Set(&uv[3], uv1.z, uv1.w, 0x800000p-23f, 0x800000p-23f);
    if (!Vu0Cur_ProjectPointsStq(scr, stq, corner, uv, 4)) {
        return;
    }
    p = (EftXStripPkt * __ptr32 __uptr )gOtCur;
    gOtCur = (u32 * __ptr32 __uptr )(p + 1);
    if (p == 0) {
        return;
    }
    ctx = layer >= 2;
    p->prim = ((u64)abe << 6) | ((u64)ctx << 9) | 0x1C;
    p->dmaTag = 0x20000008;
    p->vif0 = 0x10000000;
    p->vif1 = 0x50000008;
    p->gifTag = 0xE400000000008001;
    p->regs = 0x42142142142160 + (ctx << 4);
    p->next = 0;
    z = (scr[0].z + scr[1].z + scr[2].z + scr[3].z) >> 10;
    if (noDepth) {
        scr[0].z = 0xFFFFFF;
        scr[1].z = 0xFFFFFF;
        scr[2].z = 0xFFFFFF;
        scr[3].z = 0xFFFFFF;
    }
    Vec4_ToInt(&col, ((Vec4 * __ptr32 __uptr )(&color)));
    p->v[0].rgbaq.r = col.x;
    p->v[0].rgbaq.g = col.y;
    p->v[0].rgbaq.b = col.z;
    p->v[0].rgbaq.a = col.w;
    p->v[0].rgbaq.q = stq[0].z;
    p->v[1].rgbaq.r = col.x;
    p->v[1].rgbaq.g = col.y;
    p->v[1].rgbaq.b = col.z;
    p->v[1].rgbaq.a = col.w;
    p->v[1].rgbaq.q = stq[1].z;
    p->v[2].rgbaq.r = col.x;
    p->v[2].rgbaq.g = col.y;
    p->v[2].rgbaq.b = col.z;
    p->v[2].rgbaq.a = col.w;
    p->v[2].rgbaq.q = stq[2].z;
    p->v[3].rgbaq.r = col.x;
    p->v[3].rgbaq.g = col.y;
    p->v[3].rgbaq.b = col.z;
    p->v[3].rgbaq.a = col.w;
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
    p->tex0 = (*(u64 * __ptr32 __uptr )((u32)(tex) + ((texIdx) << 4)));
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


void EftPart10_DrawQuadClipped(Vec4 *corner, EftXVec uv0, EftXVec uv1, EftXVec color, s32 layer, s32 texIdx,
                               s32 noDepth, EftXTexEntry *tex) {
    Vec4 c[4];
    Vec4 uv[4];
    EftXVert v[9];

    Vec4_Set(&uv[0], uv0.x, uv0.y, 0x800000p-23f, 0x800000p-23f);
    Vec4_Set(&uv[1], uv0.z, uv0.w, 0x800000p-23f, 0x800000p-23f);
    Vec4_Set(&uv[2], uv1.x, uv1.y, 0x800000p-23f, 0x800000p-23f);
    Vec4_Set(&uv[3], uv1.z, uv1.w, 0x800000p-23f, 0x800000p-23f);
    Vec4_Copy(&c[0], &corner[0]);
    Vec4_Copy(&c[1], &corner[1]);
    Vec4_Copy(&c[2], &corner[2]);
    Vec4_Copy(&c[3], &corner[3]);
    ClipVtx_Set(&v[0], &c[0], &uv[0], ((Vec4 * __ptr32 __uptr )(&color)));
    ClipVtx_Set(&v[1], &c[1], &uv[1], ((Vec4 * __ptr32 __uptr )(&color)));
    ClipVtx_Set(&v[2], &c[2], &uv[2], ((Vec4 * __ptr32 __uptr )(&color)));
    EftGfx_DrawPolyScaledZ(v, layer, 1, 0, noDepth, 0, (*(u64 * __ptr32 __uptr )((u32)(tex) + ((texIdx) << 4))), 0x800000p-22f);
    ClipVtx_Set(&v[0], &c[1], &uv[1], ((Vec4 * __ptr32 __uptr )(&color)));
    ClipVtx_Set(&v[1], &c[2], &uv[2], ((Vec4 * __ptr32 __uptr )(&color)));
    ClipVtx_Set(&v[2], &c[3], &uv[3], ((Vec4 * __ptr32 __uptr )(&color)));
    EftGfx_DrawPolyScaledZ(v, layer, 1, 0, noDepth, 0, (*(u64 * __ptr32 __uptr )((u32)(tex) + ((texIdx) << 4))), 0x800000p-22f);
}




void EftPart10_DrawBillboardClipped(Vec4 *pos, f32 w, f32 h, Vec4 *color, Vec4 *scale, f32 u0, f32 v0, f32 u1,
                                    f32 v1, f32 rot, s32 layer, s32 noDepth, u64 tex0, f32 zScale) {
    EftXVert v[9];
    Mtx44 m;
    Mtx44 inv;
    Vec4 c[4];
    Vec4 uv[4];
    EftXIVec scr;
    s32 i;
    s32 z;

    Vec4_Set(&c[0], -w, -h, 0x0p0f, 0x800000p-23f);
    Vec4_Set(&c[1], w, -h, 0x0p0f, 0x800000p-23f);
    Vec4_Set(&c[2], -w, h, 0x0p0f, 0x800000p-23f);
    Vec4_Set(&c[3], w, h, 0x0p0f, 0x800000p-23f);
    Mtx_Translate(&m, &gEftPart10Mgr->ident, scale);
    Mtx_RotateZ(&m, &m, rot);
    Mtx_InverseRT(&inv, &gBtlCamView->world2view2);
    inv.m[3][0] = 0x0p0f;
    inv.m[3][1] = 0x0p0f;
    inv.m[3][2] = 0x0p0f;
    Mtx_Mul(&m, &inv, &m);
    for (i = 0; i < 4; i++) {
        Mtx_MulVec4(&c[i], &m, &c[i]);
        Vec3_Add(&c[i], &c[i], pos);
        c[i].w = 0x800000p-23f;
    }
    Vu0Cur_ProjectPoint(&scr, pos);
    z = scr.z >> 8;
    if (scr.z >= 0) {
        Vec4_Set(&uv[0], u0, v0, 0x800000p-23f, 0x0p0f);
        Vec4_Set(&uv[1], u1, v0, 0x800000p-23f, 0x0p0f);
        Vec4_Set(&uv[2], u0, v1, 0x800000p-23f, 0x0p0f);
        Vec4_Set(&uv[3], u1, v1, 0x800000p-23f, 0x0p0f);
        for (i = 0; i < 2; i++) {
            ClipVtx_Set(&v[0], &c[i], &uv[i], color);
            ClipVtx_Set(&v[1], &c[i + 1], &uv[i + 1], color);
            ClipVtx_Set(&v[2], &c[i + 2], &uv[i + 2], color);
            EftGfx_DrawPolyFixedZ(v, layer, 0, 0, noDepth, 0, tex0, z * zScale);
        }
    }
}






void EftPart10_DrawBillboard(Vec4 *pos, Vec4 *color, f32 w, s32 offX, s32 offY, f32 h, f32 u0, f32 v0, s32 layer,
                             f32 u1, f32 v1, s32 noDepth, u64 tex0, f32 rot) {
    Mtx44 m;
    Vec4 aspect;
    Vec4 a;
    Vec4 b;
    Vec4 c;
    Vec4 d;
    EftXIVec scr;
    EftXIVec ia;
    EftXIVec ib;
    EftXIVec ic;
    EftXIVec id;
    f32 scale = gBtlCamView->screenDist;
    s32 sw;
    s32 sh;
    s32 k;
    s32 oy;
    s32 z;
    s32 zz;
    s32 x0, y0, x1, y1, x2, y2, x3, y3;
    s32 abe = 1;
    s32 ctx;
    s32 l;
    u32 alpha;
    EftXQuadPkt * __ptr32 __uptr p;
    OtEntry * __ptr32 __uptr e;


    ({ __auto_type __r2l1 = (0x800000p-23f); __auto_type __r2l2 = (0x800000p-23f); __auto_type __r2l3 = (0x955555p-23f * Port_WideFactor()); __auto_type __r2l4 = (0x800000p-23f); __auto_type __r2l5 = (&aspect); Vec4_Set(__r2l5, __r2l4, __r2l3, __r2l2, __r2l1); });



    sw = w;
    pos->w = 0x800000p-23f;
    Vu0Cur_ProjectPoint(&scr, pos);
    scale *= 0x800000p-11f;
    z = scr.z >> 8;
    sh = h;
    scale /= scr.w;
    k = scale;
    sw = (sw * k) >> 12;
    sh = (sh * k) >> 12;
    if (offX >= 0) {
        offX = (offX * k) >> 12;
    } else {
        offX = -((-offX * k) >> 12);
    }
    if (offY >= 0) {
        oy = (offY * k) >> 12;
    } else {
        oy = -((-offY * k) >> 12);
    }
    if (sw < 2) {
        return;
    }
    if (sh < 2) {
        return;
    }
    Vec4_Set(&a, offX - sw, oy - sh, 0x0p0f, 0x800000p-23f);
    Vec4_Set(&b, offX - sw, sh + oy, 0x0p0f, 0x800000p-23f);
    Vec4_Set(&c, sw + offX, oy - sh, 0x0p0f, 0x800000p-23f);
    Vec4_Set(&d, sw + offX, sh + oy, 0x0p0f, 0x800000p-23f);
    Mtx_RotateZ(&m, &gEftPart10Mgr->ident, rot);
    Mtx_MulVec4(&a, &m, &a);
    Mtx_MulVec4(&b, &m, &b);
    Mtx_MulVec4(&c, &m, &c);
    Mtx_MulVec4(&d, &m, &d);
    Vec4_Mul(&a, &a, &aspect);
    Vec4_Mul(&b, &b, &aspect);
    Vec4_Mul(&c, &c, &aspect);
    Vec4_Mul(&d, &d, &aspect);
    Vec4_ToInt(&ia, &a);
    Vec4_ToInt(&ib, &b);
    Vec4_ToInt(&ic, &c);
    Vec4_ToInt(&id, &d);
    if (EftPart10_IsCornerOffScreen(scr.x + ia.x, scr.y + ia.y, scr.z)) {
        return;
    }
    if (EftPart10_IsCornerOffScreen(scr.x + ib.x, scr.y + ib.y, scr.z)) {
        return;
    }
    if (EftPart10_IsCornerOffScreen(scr.x + ic.x, scr.y + ic.y, scr.z)) {
        return;
    }
    if (EftPart10_IsCornerOffScreen(scr.x + id.x, scr.y + id.y, scr.z)) {
        return;
    }
    if (noDepth) {
        scr.z = 0xFFFFFF;
    }
    zz = (scr.z >> 8) << 8;
    x0 = scr.x + ia.x;
    y0 = scr.y + ia.y;
    x1 = scr.x + ib.x;
    y1 = scr.y + ib.y;
    x2 = scr.x + ic.x;
    y2 = scr.y + ic.y;
    x3 = scr.x + id.x;
    y3 = scr.y + id.y;
    p = (EftXQuadPkt * __ptr32 __uptr )gOtCur;
    gOtCur = (u32 * __ptr32 __uptr )(p + 1);
    if (p == 0) {
        return;
    }
    ctx = layer >= 2;
    p->prim = ((u64)abe << 6) | ((u64)ctx << 9) | 0x14;
    p->dmaTag = 0x20000007;
    p->vif0 = 0x10000000;
    p->vif1 = 0x50000007;
    p->gifTag = 0xC400000000008001;
    p->regs = 0xF42424242160 + (ctx << 4);
    p->next = 0;
    p->rgbaq.r = color->x;
    p->rgbaq.g = color->y;
    p->rgbaq.b = color->z;
    alpha = color->w;
    p->xyz0.x = x0;
    p->xyz0.y = y0;
    l = layer;
    p->xyz1.x = x1;
    p->xyz1.y = y1;
    p->xyz2.x = x2;
    p->xyz2.y = y2;
    p->xyz3.x = x3;
    p->xyz3.y = y3;
    p->xyz0.z = zz;
    p->xyz1.z = zz;
    p->xyz2.z = zz;
    p->xyz3.z = zz;
    if (l >= 2) {
        l -= 2;
    }
    p->rgbaq.a = alpha;
    p->rgbaq.q = 0x800000p-23f;
    p->st0.s = u0;
    p->st0.t = v0;
    p->st1.s = u0;
    p->st1.t = v1;
    p->st2.s = u1;
    p->st2.t = v0;
    p->st3.s = u1;
    p->st3.t = v1;
    p->xyz0.f = 0xFF;
    p->xyz1.f = 0xFF;
    p->xyz2.f = 0xFF;
    p->xyz3.f = 0xFF;
    p->tex0 = tex0;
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



void EftPart10_InitSpin(EftPart10 *em) {
    EftPart10Def * __ptr32 __uptr def = em->def;
    f32 k[3];

    if (def->flags & 0x20) {
        em->spinA = Rand_FloatRange(def->spinA[0], def->spinA[0] + def->spinARange[0]) * 0xc90fdap-21f;
        em->spinB = Rand_FloatRange(def->spinB[0], def->spinB[0] + def->spinBRange[0]) * 0xc90fdap-21f;
        em->scale = Rand_FloatRange(def->scale[0], def->scale[0] + def->scaleRange[0]);
        em->count = def->count[0];
        return;
    }
    em->spinTime = def->spinTime * 0xf00000p-19f;
    em->spinMid = em->spinTime * def->spinMid;
    k[0] = Rand_FloatRange(def->spinA[0], def->spinA[0] + def->spinARange[0]) * 0xc90fdap-21f;
    k[1] = Rand_FloatRange(def->spinA[1], def->spinA[1] + def->spinARange[1]) * 0xc90fdap-21f;
    k[2] = Rand_FloatRange(def->spinA[2], def->spinA[2] + def->spinARange[2]) * 0xc90fdap-21f;
    em->dSpinA[0] = (k[1] - k[0]) / em->spinMid;
    em->spinA = k[0];
    em->dSpinA[1] = (k[2] - k[1]) / (em->spinTime - em->spinMid);
    k[0] = Rand_FloatRange(def->spinB[0], def->spinB[0] + def->spinBRange[0]) * 0xc90fdap-21f;
    k[1] = Rand_FloatRange(def->spinB[1], def->spinB[1] + def->spinBRange[1]) * 0xc90fdap-21f;
    k[2] = Rand_FloatRange(def->spinB[2], def->spinB[2] + def->spinBRange[2]) * 0xc90fdap-21f;
    em->dSpinB[0] = (k[1] - k[0]) / em->spinMid;
    em->spinB = k[0];
    em->dSpinB[1] = (k[2] - k[1]) / (em->spinTime - em->spinMid);
    k[0] = Rand_FloatRange(def->scale[0], def->scale[0] + def->scaleRange[0]);
    k[1] = Rand_FloatRange(def->scale[1], def->scale[1] + def->scaleRange[1]);
    k[2] = Rand_FloatRange(def->scale[2], def->scale[2] + def->scaleRange[2]);
    em->dScale[0] = (k[1] - k[0]) / em->spinMid;
    em->scale = k[0];
    em->dScale[1] = (k[2] - k[1]) / (em->spinTime - em->spinMid);
    em->dCount[0] = (def->count[1] - def->count[0]) / em->spinMid;
    em->dCount[1] = (def->count[2] - def->count[1]) / (em->spinTime - em->spinMid);
    em->count = def->count[0];
}


void EftPart10_UpdateSpin(EftPart10 *em) {
    if (!(em->def->flags & 0x20)) {
        if (em->age < em->spinMid) {
            em->spinA += em->dSpinA[0];
            em->spinB += em->dSpinB[0];
            em->scale += em->dScale[0];
            em->count += em->dCount[0];
        } else if (em->age < em->spinTime) {
            em->spinA += em->dSpinA[1];
            em->spinB += em->dSpinB[1];
            em->scale += em->dScale[1];
            em->count += em->dCount[1];
        }
    }
    em->rotA += em->spinA;
    em->rotB += em->spinB;
    em->rotA = EftMath_WrapAngle(em->rotA);
    em->rotB = EftMath_WrapAngle(em->rotB);
}



void EftPart10_StartKeys(EftPart10 *em) {
    s32 seg = 0;
    EftPart10Def * __ptr32 __uptr def = em->def;
    EftPart10Def2 * __ptr32 __uptr def2 = em->def2;

    if (em->age <= 0x0p0f) {
        seg = 1;
        em->keyTime = def->keyTime * 0xf00000p-19f;
        em->keyMid = em->keyTime * def->keyMid;
    }
    if (em->keyMid <= em->age && !(em->flags & 0x20000)) {
        seg = 2;
        em->flags |= 0x20000;
    }
    if (seg > 0) {
        em->dSize[0] = def->size[seg][0] - def->size[seg - 1][0];
        em->dSize[1] = def->size[seg][1] - def->size[seg - 1][1];
        em->dSize[2] = def->size[seg][2] - def->size[seg - 1][2];
        em->dSizeRange[0] = def->sizeRange[seg][0] - def->sizeRange[seg - 1][0];
        em->dSizeRange[1] = def->sizeRange[seg][1] - def->sizeRange[seg - 1][1];
        em->dSizeRange[2] = def->sizeRange[seg][2] - def->sizeRange[seg - 1][2];
        em->angle.d = def->angle[seg] - def->angle[seg - 1];
        em->angleRange.d = def->angleRange[seg] - def->angleRange[seg - 1];
        em->unkC0.d = def->unkC0[seg] - def->unkC0[seg - 1];
        em->unkD0.d = def->unkD0[seg] - def->unkD0[seg - 1];
        em->spin.d = def->spin[seg] - def->spin[seg - 1];
        em->unkC8.d = def->unkC8[seg] - def->unkC8[seg - 1];
        em->unkD8.d = def->unkD8[seg] - def->unkD8[seg - 1];
        em->spinRange.d = def->spinRange[seg] - def->spinRange[seg - 1];
        em->unkF0.d = def->unkF0[seg] - def->unkF0[seg - 1];
        em->unkF8.d = def->unkF8[seg] - def->unkF8[seg - 1];
        em->unk100.d = def->unk100[seg] - def->unk100[seg - 1];
        em->unk108.d = def->unk108[seg] - def->unk108[seg - 1];
        em->speed.d = def->speed[seg] - def->speed[seg - 1];
        em->speedRange.d = def->speedRange[seg] - def->speedRange[seg - 1];
        em->speedBase.d = def->speedBase[seg] - def->speedBase[seg - 1];
        em->unk128.d = def->unk128[seg] - def->unk128[seg - 1];
        em->unk130.d = def->unk130[seg] - def->unk130[seg - 1];
        em->scaleX.d = def->scaleX[seg] - def->scaleX[seg - 1];
        em->scaleY.d = def->scaleY[seg] - def->scaleY[seg - 1];
        em->life.d = def->life[seg] - def->life[seg - 1];
        em->lifeRange.d = def->lifeRange[seg] - def->lifeRange[seg - 1];
        em->unk158.d = def->unk158[seg] - def->unk158[seg - 1];
        em->unk160.d = def->unk160[seg] - def->unk160[seg - 1];
        em->dUnk168.a = def->unk168[seg][0] - def->unk168[seg - 1][0];
        em->dUnk168.b = def->unk168[seg][1] - def->unk168[seg - 1][1];
        em->unk178.d = def->unk178[seg] - def->unk178[seg - 1];
        em->dStretchX.a = def2->stretchX[seg][0] - def2->stretchX[seg - 1][0];
        em->dStretchX.b = def2->stretchX[seg][1] - def2->stretchX[seg - 1][1];
        em->dStretchY.a = def2->stretchY[seg][0] - def2->stretchY[seg - 1][0];
        em->dStretchY.b = def2->stretchY[seg][1] - def2->stretchY[seg - 1][1];
        em->dStretchZ.a = def2->stretchZ[seg][0] - def2->stretchZ[seg - 1][0];
        em->dStretchZ.b = def2->stretchZ[seg][1] - def2->stretchZ[seg - 1][1];
        em->stretchTime.d = def2->stretchTime[seg] - def2->stretchTime[seg - 1];
        em->unk248.d = def2->unk248[seg] - def2->unk248[seg - 1];
        em->unk250.d = def2->unk250[seg] - def2->unk250[seg - 1];
        Vec4_Sub(&em->dColor, &def2->color[seg], &def2->color[seg - 1]);
        Vec4_Sub(&em->dEndColor, &def2->endColor[seg], &def2->endColor[seg - 1]);
        Vec4_Sub(&em->dColorRange, &def2->colorRange[seg], &def2->colorRange[seg - 1]);
        Vec4_Sub(&em->dEndColorRange, &def2->endColorRange[seg], &def2->endColorRange[seg - 1]);
    }
}





void EftPart10_UpdateKeys(EftPart10 *em) {
    Vec4 tmp;
    s32 seg;
    EftPart10Def * __ptr32 __uptr def = em->def;
    EftPart10Def2 * __ptr32 __uptr def2 = em->def2;
    f32 t;
    Vec4 * __ptr32 __uptr p = &tmp;

    memset(p, 0, sizeof(tmp));
    seg = 0;
    if (!(em->flags & 0x20000)) {
        t = em->age / em->keyMid;
    } else {
        seg = 1;
        t = (em->age - em->keyMid) / (em->keyTime - em->keyMid);
    }
    t = (t < 0x0p0f) ? 0x0p0f : (0x800000p-23f < t) ? 0x800000p-23f : t;
    em->kSize[0] = def->size[seg][0] + em->dSize[0] * t;
    em->kSize[1] = def->size[seg][1] + em->dSize[1] * t;
    em->kSize[2] = def->size[seg][2] + em->dSize[2] * t;
    em->kSizeRange[0] = def->sizeRange[seg][0] + em->dSizeRange[0] * t;
    em->kSizeRange[1] = def->sizeRange[seg][1] + em->dSizeRange[1] * t;
    em->kSizeRange[2] = def->sizeRange[seg][2] + em->dSizeRange[2] * t;
    em->angle.v = def->angle[seg] + em->angle.d * t;
    em->angleRange.v = def->angleRange[seg] + em->angleRange.d * t;
    em->unkC0.v = def->unkC0[seg] + em->unkC0.d * t;
    em->unkD0.v = def->unkD0[seg] + em->unkD0.d * t;
    em->spin.v = def->spin[seg] + em->spin.d * t;
    em->unkC8.v = def->unkC8[seg] + em->unkC8.d * t;
    em->unkD8.v = def->unkD8[seg] + em->unkD8.d * t;
    em->spinRange.v = def->spinRange[seg] + em->spinRange.d * t;
    em->unkF0.v = def->unkF0[seg] + em->unkF0.d * t;
    em->unk100.v = def->unk100[seg] + em->unk100.d * t;
    em->unkF8.v = def->unkF8[seg] + em->unkF8.d * t;
    em->unk108.v = def->unk108[seg] + em->unk108.d * t;
    em->speed.v = def->speed[seg] + em->speed.d * t;
    em->speedRange.v = def->speedRange[seg] + em->speedRange.d * t;
    em->speedBase.v = def->speedBase[seg] + em->speedBase.d * t;
    em->unk128.v = def->unk128[seg] + em->unk128.d * t;
    em->unk130.v = def->unk130[seg] + em->unk130.d * t;
    em->scaleX.v = def->scaleX[seg] + em->scaleX.d * t;
    em->scaleY.v = def->scaleY[seg] + em->scaleY.d * t;
    em->life.v = def->life[seg] + em->life.d * t;
    em->lifeRange.v = def->lifeRange[seg] + em->lifeRange.d * t;
    em->unk158.v = def->unk158[seg] + em->unk158.d * t;
    em->unk160.v = def->unk160[seg] + em->unk160.d * t;
    em->unk168.a = def->unk168[seg][0] + em->dUnk168.a * t;
    em->unk168.b = def->unk168[seg][1] + em->dUnk168.b * t;
    em->unk178.v = def->unk178[seg] + em->unk178.d * t;
    em->stretchX.a = def2->stretchX[seg][0] + em->dStretchX.a * t;
    em->stretchX.b = def2->stretchX[seg][1] + em->dStretchX.b * t;
    em->stretchY.a = def2->stretchY[seg][0] + em->dStretchY.a * t;
    em->stretchY.b = def2->stretchY[seg][1] + em->dStretchY.b * t;
    em->stretchZ.a = def2->stretchZ[seg][0] + em->dStretchZ.a * t;
    em->stretchZ.b = def2->stretchZ[seg][1] + em->dStretchZ.b * t;
    em->stretchTime.v = def2->stretchTime[seg] + em->stretchTime.d * t;
    em->unk248.v = def2->unk248[seg] + em->unk248.d * t;
    em->unk250.v = def2->unk250[seg] + em->unk250.d * t;
    Vec3_Scale(p, &em->dColor, t);
    Vec4_Add(&em->color, &def2->color[seg], p);
    Vec3_Scale(p, &em->dEndColor, t);
    Vec4_Add(&em->endColor, &def2->endColor[seg], p);
    Vec3_Scale(p, &em->dColorRange, t);
    Vec4_Add(&em->colorRange, &def2->colorRange[seg], p);
    Vec3_Scale(p, &em->dEndColorRange, t);
    Vec4_Add(&em->endColorRange, &def2->endColorRange[seg], p);
}


void EftPart10_SetKey(EftPart10 *em, s32 idx) {
    EftPart10Def * __ptr32 __uptr def = em->def;
    EftPart10Def2 * __ptr32 __uptr def2;

    em->kSize[0] = def->size[idx][0];
    em->kSize[1] = def->size[idx][1];
    em->kSize[2] = def->size[idx][2];
    em->kSizeRange[0] = def->sizeRange[idx][0];
    em->kSizeRange[1] = def->sizeRange[idx][1];
    em->kSizeRange[2] = def->sizeRange[idx][2];
    def2 = em->def2;
    em->angle.v = def->angle[idx];
    em->angleRange.v = def->angleRange[idx];
    em->unkC0.v = def->unkC0[idx];
    em->unkC8.v = def->unkC8[idx];
    em->unkD0.v = def->unkD0[idx];
    em->unkD8.v = def->unkD8[idx];
    em->spin.v = def->spin[idx];
    em->spinRange.v = def->spinRange[idx];
    em->unkF0.v = def->unkF0[idx];
    em->unkF8.v = def->unkF8[idx];
    em->unk100.v = def->unk100[idx];
    em->unk108.v = def->unk108[idx];
    em->speed.v = def->speed[idx];
    em->speedRange.v = def->speedRange[idx];
    em->speedBase.v = def->speedBase[idx];
    em->unk128.v = def->unk128[idx];
    em->unk130.v = def->unk130[idx];
    em->scaleX.v = def->scaleX[idx];
    em->scaleY.v = def->scaleY[idx];
    em->life.v = def->life[idx];
    em->lifeRange.v = def->lifeRange[idx];
    em->unk158.v = def->unk158[idx];
    em->unk160.v = def->unk160[idx];
    em->unk168.a = def->unk168[idx][0];
    em->unk168.b = def->unk168[idx][1];
    em->unk178.v = def->unk178[idx];
    em->stretchX.a = def2->stretchX[idx][0];
    em->stretchX.b = def2->stretchX[idx][1];
    em->stretchY.a = def2->stretchY[idx][0];
    em->stretchY.b = def2->stretchY[idx][1];
    em->stretchZ.a = def2->stretchZ[idx][0];
    em->stretchZ.b = def2->stretchZ[idx][1];
    em->stretchTime.v = def2->stretchTime[idx];
    em->unk248.v = def2->unk248[idx];
    em->unk250.v = def2->unk250[idx];
    Vec4_Copy(&em->color, &def2->color[idx]);
    Vec4_Copy(&em->endColor, &def2->endColor[idx]);
    Vec4_Copy(&em->colorRange, &def2->colorRange[idx]);
    Vec4_Copy(&em->endColorRange, &def2->endColorRange[idx]);
}


void EftPart10_SelectTex(EftPart10 *em, EftXTexEntry *tbl, s32 a, s32 b) {
    if (a == b) {
        em->texSlot = b;
    } else {
        em->texSlot = a + b;
    }
    em->texA = tbl[a];
    em->texB = tbl[b];
}


void EftPart10_BuildTex(EftPart10 *em, EftXTexSet *tex) {
    if (tex != 0) {
        if (!(tex->ready & (1 << em->texSlot))) {
            u64 t = EftVram_AddImage(&em->texA, 1, 0);

            t |= (u64)EftVram_AddClut(&em->texB) << 37;
            tex->entry[em->texSlot].tex0 = t;
            tex->ready |= 1 << em->texSlot;
        }
    }
}


EftXTask *EftPart10_Create(EftPart10Arg *arg) {
    if (gEftPart10Mgr == 0) {
        return 0;
    }
    if (arg == 0) {
        return 0;
    }
    return BtlTaskList_AddTail(gEftPart10Mgr->list, gEftPart10Class, arg);
}



void EftPart10_Stop(EftXTask *task) {
    EftPart10 * __ptr32 __uptr em;
    s32 now;

    now = 1;
    if (gEftPart10Mgr == 0) {
        return;
    }
    if (task == 0) {
        return;
    }
    if (task->cls[0] != EftPart10_Update) {
        return;
    }
    em = task->work;
    if (em == 0) {
        return;
    }
    if (em->flags & 0x80000) {
        return;
    }
    if (!(em->flags & 0x00001)) {
        return;
    }
    if (0x0p0f < em->hold) {
        em->flags |= 0x00008;
        now = 0;
    }
    if (0x0p0f < em->fadeTime) {
        em->flags |= 0x00010;
        now = 0;
    }
    if (now) {
        em->flags |= 0x00004;
    }
    em->flags |= 0x80000;
}


void EftPart10_SetFade(EftXTask *task, s32 frames) {
    EftPart10 * __ptr32 __uptr em;

    if (gEftPart10Mgr == 0) {
        return;
    }
    if (task == 0) {
        return;
    }
    if (task->cls[0] != EftPart10_Update) {
        return;
    }
    em = task->work;
    if (em == 0) {
        return;
    }
    if (em->flags & 0x80000) {
        return;
    }
    if (em->flags & 0x00001) {
        em->fadeTime = frames;
        em->fade = frames;
    }
}


void EftPart10_Kill(EftXTask *task) {
    EftPart10 * __ptr32 __uptr em;

    if (gEftPart10Mgr == 0) {
        return;
    }
    if (task == 0) {
        return;
    }
    if (task->cls[0] != EftPart10_Update) {
        return;
    }
    em = task->work;
    if (em == 0) {
        return;
    }
    if (em->flags & 0x00001) {
        em->flags |= 0x00020;
    }
}


void EftPart10_SetPos(EftXTask *task, EftXVec pos) {
    EftPart10 * __ptr32 __uptr em;

    if (gEftPart10Mgr == 0) {
        return;
    }
    if (task == 0) {
        return;
    }
    if (task->cls[0] != EftPart10_Update) {
        return;
    }
    em = task->work;
    if (em == 0) {
        return;
    }
    if (em->flags & 0x00001) {
        Vec4_Copy(&em->pos, ((Vec4 * __ptr32 __uptr )(&pos)));
    }
}


void EftPart10_Warp(EftXTask *task, EftXVec pos) {
    EftPart10 * __ptr32 __uptr em;
    EftPart10Group * __ptr32 __uptr g;
    EftPart10Ptcl * __ptr32 __uptr p;

    if (gEftPart10Mgr == 0) {
        return;
    }
    if (task == 0) {
        return;
    }
    if (task->cls[0] != EftPart10_Update) {
        return;
    }
    em = task->work;
    if (em == 0) {
        return;
    }
    if (!(em->flags & 0x00001)) {
        return;
    }
    Vu0Cur_Push();
    Vec4_Copy(&em->pos, ((Vec4 * __ptr32 __uptr )(&pos)));
    for (g = em->groupHead; g != 0; g = g->next) {
        for (p = g->head; p != 0; p = p->next) {
            Vu0Cur_LoadIdentity();
            Vu0Cur_Translate(((Vec4 * __ptr32 __uptr )(&pos)));
            Vu0Cur_MulVec4(&p->corner[0], &p->corner[0]);
            Vu0Cur_MulVec4(&p->corner[1], &p->corner[1]);
            Vu0Cur_MulVec4(&p->corner[2], &p->corner[2]);
            Vu0Cur_MulVec4(&p->corner[3], &p->corner[3]);
        }
    }
    Vu0Cur_Pop();
}


void EftPart10_SetDir(EftXTask *task, EftXVec dir) {
    EftPart10 * __ptr32 __uptr em;

    if (gEftPart10Mgr == 0) {
        return;
    }
    if (task == 0) {
        return;
    }
    if (task->cls[0] != EftPart10_Update) {
        return;
    }
    em = task->work;
    if (em == 0) {
        return;
    }
    if (em->flags & 0x00001) {
        Vec4_Copy(&em->dir, ((Vec4 * __ptr32 __uptr )(&dir)));
    }
}


void EftPart10_SetSize(EftXTask *task, f32 size) {
    EftPart10 * __ptr32 __uptr em;

    if (gEftPart10Mgr == 0) {
        return;
    }
    if (task == 0) {
        return;
    }
    if (task->cls[0] != EftPart10_Update) {
        return;
    }
    em = task->work;
    if (em == 0) {
        return;
    }
    if (em->flags & 0x00001) {
        em->size = size;
    }
}


void EftPart10_SetRate(EftXTask *task, f32 rate) {
    EftPart10 * __ptr32 __uptr em;

    if (gEftPart10Mgr == 0) {
        return;
    }
    if (task == 0) {
        return;
    }
    if (task->cls[0] != EftPart10_Update) {
        return;
    }
    em = task->work;
    if (em == 0) {
        return;
    }
    if (em->flags & 0x00001) {
        em->rate = rate;
    }
}


void EftPart10_SetTex(EftXTask *task, EftXTexSet *tex, s32 a, s32 b) {
    EftPart10 * __ptr32 __uptr em;

    if (gEftPart10Mgr == 0) {
        return;
    }
    if (task == 0) {
        return;
    }
    if (task->cls[0] != EftPart10_Update) {
        return;
    }
    em = task->work;
    if (em == 0) {
        return;
    }
    if (em->flags & 0x00001) {
        em->tex = tex;
        em->texIdxA = a;
        em->texIdxB = b;
        EftPart10_SelectTex(em, (EftXTexEntry * __ptr32 __uptr )tex, a, b);
    }
}


void EftPart10_SetDelay(EftXTask *task, s32 frames) {
    EftPart10 * __ptr32 __uptr em;

    if (gEftPart10Mgr == 0) {
        return;
    }
    if (task == 0) {
        return;
    }
    if (task->cls[0] != EftPart10_Update) {
        return;
    }
    em = task->work;
    if (em == 0) {
        return;
    }
    if (em->flags & 0x00001) {
        em->delay = frames;
    }
}


void EftPart10_SetHold(EftXTask *task, s32 frames) {
    EftPart10 * __ptr32 __uptr em;

    if (gEftPart10Mgr == 0) {
        return;
    }
    if (task == 0) {
        return;
    }
    if (task->cls[0] != EftPart10_Update) {
        return;
    }
    em = task->work;
    if (em == 0) {
        return;
    }
    if (em->flags & 0x00001) {
        em->hold = frames;
    }
}


s32 EftPart10_SetNoDepth(EftXTask *task) {
    EftPart10 * __ptr32 __uptr em;

    if (gEftPart10Mgr == 0) {
        return 0;
    }
    if (task == 0) {
        return 0;
    }
    if (task->cls[0] != EftPart10_Update) {
        return 0;
    }
    em = task->work;
    if (em == 0) {
        return 0;
    }
    if (em->flags & 0x00001) {
        em->flags |= 0x00400;
    }
    return 1;
}


s32 EftPart10_SetKind(EftXTask *task, s32 kind) {
    EftPart10 * __ptr32 __uptr em;

    if (gEftPart10Mgr == 0) {
        return 0;
    }
    if (task == 0) {
        return 0;
    }
    if (task->cls[0] != EftPart10_Update) {
        return 0;
    }
    em = task->work;
    if (em == 0) {
        return 0;
    }
    if (em->flags & 0x00001) {
        em->kind = kind;
    }
    return 1;
}


s32 EftPart10_IsAlive(EftXTask *task) {
    EftPart10 * __ptr32 __uptr em;

    if (gEftPart10Mgr == 0) {
        return 0;
    }
    if (task == 0) {
        return 0;
    }
    if (task->cls[0] != EftPart10_Update) {
        return 0;
    }
    em = task->work;
    if (em == 0) {
        return 0;
    }
    if (em->flags & 0x00001) {
        return 1;
    }
    return 0;
}


s32 EftPart10_IsCornerOffScreen(s32 x, s32 y, s32 z) {
    if (z <= 0) {
        return 1;
    }
    if (x > 0xFFEF) {
        return 1;
    }
    if (x <= 0) {
        return 1;
    }
    if (y > 0xFFEF) {
        return 1;
    }
    if (y <= 0) {
        return 1;
    }
    return 0;
}
