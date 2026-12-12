# 1 "/src/src/battle/eft_v_b.c"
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
# 1 "/src/src/battle/eft_v_b.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/battle/eft_v_b.c" 2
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
# 12 "include/battle/eft_v_ext.h" 2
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
extern EftPtclMgr * __ptr32 __uptr gEftPtcl;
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
extern void Vec4_Set(EftVVec *dst, f32 x, f32 y, f32 z, f32 w);
extern void Vec4_Copy(EftVVec *dst, EftVVec *src);
extern void Vec4_Add(EftVVec *dst, EftVVec *a, EftVVec *b);
extern void Vec4_Sub(EftVVec *dst, EftVVec *a, EftVVec *b);
extern void Vec4_Scale(EftVVec *dst, EftVVec *src, f32 s);
extern void Vec3_Add(EftVVec *dst, EftVVec *a, EftVVec *b);
extern void Vec3_Sub(EftVVec *dst, EftVVec *a, EftVVec *b);
extern void Vec3_Scale(EftVVec *dst, EftVVec *src, f32 s);
extern void Vec3_Cross(EftVVec *dst, EftVVec *a, EftVVec *b);
extern void Vec3_Normalize(EftVVec *dst, EftVVec *src);
extern f32 Vec3_Length(EftVVec *v);
extern void Mtx_StoreIdentity(EftVMtx *m);
extern void Mtx_MulVec4(EftVVec *dst, EftVMtx *m, EftVVec *src);
extern void Mtx_Copy(EftVMtx *dst, EftVMtx *src);
extern void Mtx_RotateX(EftVMtx *dst, EftVMtx *src, f32 angle);
extern void Mtx_RotateY(EftVMtx *dst, EftVMtx *src, f32 angle);
extern void Vu0Cur_Push(void);
extern void Vu0Cur_Pop(void);
extern void Vu0Cur_LoadMtx(EftVMtx *m);
extern s32 Vu0Cur_ProjectPoints(EftVIVec *out, EftVVec *pos, s32 count);
extern void ClipVtx_Set(EftVVert *out, EftVVec *pos, EftVVec *uv, EftVVec *color);
extern void Vec3_Copy(EftVVec *dst, EftVVec *src);
extern void Vec4_ToInt(EftVIVec *dst, EftVVec *src);
extern void Vec3_Clamp(EftVVec *dst, EftVVec *src, f32 lo, f32 hi);
extern void Vec3_ScaleAdd(EftVVec *dst, EftVVec *dir, EftVVec *base, f32 s);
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


extern void EftPtcl_PickTexture(EftPtclWork *w, void *res, s32 a, s32 b);
extern void EftPtcl_UploadTexture(EftPtclWork *w, EftPtclWork *w2);
extern void EftPtcl_SetKey(EftPtclCur *cur, EftPtclWork *w, s32 key);
extern void EftPtcl_BlendKeys(EftPtclWork *w);
extern void EftPtcl_FreePtcls(EftPtclWork *w);
extern void EftPtcl_Spawn(EftPtclWork *w, EftPtclWork *w2, s32 count);
extern void EftPtcl_StepPtcls(EftPtclWork *w, EftPtclWork *w2);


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
# 3 "/src/src/battle/eft_v_b.c" 2
# 14 "/src/src/battle/eft_v_b.c"
void EftImpact_SpawnParts(s32 objId, EftVTask *task, EftVSet *set) {
    EftImpactWork * __ptr32 __uptr w = task->work;
    s32 type;
    s32 i;

    for (type = 0; type < 19; type++) {
        if (*set->mask & (1 << type)) {
            EftVGroupDef * __ptr32 __uptr g = set->grp[type].def;

            for (i = 0; i < g->count; i++) {
                s32 flags = EftEmit_GetFlagsFromMask(set, &w->state, objId, type, i, w->flags & 0x01,
                                                     w->flags & 0x04, w->mask);

                if (w->flags & 0x08) {
                    flags = 2;
                }
                if (flags) {
                    EftEmit_Spawn(set, &w->state, &w->nodes, &w->pos, &w->dir, objId, 0, 2, type, i, flags, w->scale);
                }
            }
        }
    }
}


EftVSet *EftImpact_GetSet(s32 group, u32 id) {
    if (group == 0) {
        switch (id) {
        case 4:
        case 5:
        case 6:
            return &gEftImpact->hit[1];
        case 7:
        case 8:
        case 9:
        case 10:
            return &gEftImpact->hit[2];
        case 11:
        case 12:
        case 13:
            return &gEftImpact->hit[3];
        case 14:
            return &gEftImpact->hit[4];
        case 15:
        case 16:
            return &gEftImpact->hit[5];
        case 0:
        case 1:
        case 2:
        case 3:
        default:
            return &gEftImpact->hit[0];
        }
    } else {
        switch (id) {
        case 0:
            return &gEftImpact->blast[0];
        case 1:
            return &gEftImpact->blast[1];
        case 2:
            return &gEftImpact->blast[2];
        case 3:
        case 4:
            return &gEftImpact->blast[3];
        case 5:
        case 6:
            return &gEftImpact->blast[4];
        case 7:
        case 8:
            return &gEftImpact->blast[5];
        case 9:
        case 10:
            return &gEftImpact->blast[6];
        case 11:
        case 12:
            return &gEftImpact->blast[7];
        default:
            return &gEftImpact->blast[0];
        }
    }
}


u8 EftImpact_GetNodeMask(s32 group, s32 id) {
    if (group == 0) {
        u8 hit[17] = { 1, 1, 8, 0x10, 1, 2, 8, 1, 2, 8, 0x10, 1, 2, 8, 1, 1, 2 };

        return hit[id];
    } else {
        u8 blast[13] = { 1, 1, 1, 1, 2, 1, 2, 1, 2, 1, 2, 1, 2 };

        return blast[id];
    }
}


void EftImpact_Init(EftVTask *task, EftImpactInit *init) {
    EftImpactWork * __ptr32 __uptr w = task->work;
    EftImpactArg * __ptr32 __uptr arg = &init->arg;
    EftVVec * __ptr32 __uptr pos = &w->pos;
    s32 i;

    memset(w, 0, sizeof(EftImpactWork));
    w->group = init->group;
    w->id = arg->id;
    w->objId = arg->objId;
    Vec4_Copy(pos, &arg->pos);
    Vec4_Copy(&w->dir, &init->arg.dir);
    w->dir.w = 0x800000p-23f;
    Vec3_Normalize(&w->dir, &w->dir);
    if (w->group == 0) {
        if (init->scale <= 0x0p0f) {
            u32 chr = w->objId;

            if (chr >= 2) {
                chr = 0;
            }
            w->scale = BtlScene_GetCharScale(chr);
            if (w->scale < 0xb33333p-24f) {
                w->scale = 0xb33333p-24f;
            }
            w->scale *= 0xc00000p-24f;
            if (w->id == 1) {
                w->scale *= 0x999999p-23f;
            }
        } else {
            w->scale = init->scale;
        }
    } else {
        w->scale = init->scale;
        w->rise = init->rise;
    }
    w->set = EftImpact_GetSet(init->group, w->id);
    EftEmit_InitState(w->set, &w->state);
    w->endFrames = EftEmit_GetEndFrames(w->set);
    w->mask = EftImpact_GetNodeMask(w->group, w->id);
    for (i = 0; i < 6; i++) {
        if ((w->mask >> i) & 1) {
            EftEmit_SetNode(&w->nodes, i, -1, pos);
        }
    }
    gEftImpact->count[w->group]++;
}


void EftImpact_Term(EftVTask *task) {
    EftImpactWork * __ptr32 __uptr w = task->work;

    EftEmit_TermState(w->set, &w->state);
    gEftImpact->count[w->group]--;
}


void EftImpact_Update(EftVTask *task) {
    EftImpactWork * __ptr32 __uptr w = task->work;
    s32 i;

    if (BtlScene_IsEffectStopped(w->objId, 2)) {
        return;
    }
    if (w->group != 0) {
        w->pos.y -= w->rise;
    }
    for (i = 0; i < 6; i++) {
        if ((w->mask >> i) & 1) {
            EftEmit_SetNodePos(&w->nodes, i, &w->pos);
        }
    }
    EftImpact_SpawnParts(w->objId, task, w->set);
    if (w->flags & 0x01) {
        w->time += 0x800000p-23f;
    }
    if (w->flags & 0x02) {
        BtlTask_SetDead(task);
    } else if (w->flags & 0x01) {
        if ((w->flags & 0x04) || w->time >= w->endFrames) {
            w->flags |= 0x02;
        }
    }
}


void EftImpact_PostUpdate(EftVTask *task) {
    EftImpactWork * __ptr32 __uptr w = task->work;

    if (BtlScene_IsTimeStopped()) {
        return;
    }
    if (w->flags & 0x10) {
        if (!EftEmit_UpdateAlive(w->set, &w->state)) {
            w->flags |= 0x01;
        }
        w->mask = 0;
    }
    w->flags |= 0x10;
}


void EftImpact_Reset(EftVTask *task) {
    EftImpactWork * __ptr32 __uptr w = task->work;

    if (!(w->flags & 0x08)) {
        w->flags |= 0x08;
        EftEmit_KillAll(w->set, &w->state);
    }
    BtlTask_SetDead(task);
}


void EftImpact_Draw(EftVTask *task) {
}


void EftImpactMgr_Init(EftVTask *task) {
    s32 i;

    gEftImpact = ({ __auto_type __r2l1 = (sizeof(EftImpactMgr)); __auto_type __r2l2 = (BtlPool_GetCurrent()); BtlPool_Alloc(__r2l2, __r2l1); });
    memset(gEftImpact, 0, sizeof(EftImpactMgr));
    gEftImpactList = BtlTask_CreateChildList(task, 30, sizeof(EftImpactWork));
    {
        s32 hit[6] = { 0xC, 0x20, 0x25, 0x4C, 0x66, 0x73 };

        for (i = 0; i < 6; i++) {
            EftEmit_LoadSet(0, &gEftImpact->hit[i], 0, 0, 1, hit[i]);
        }
    }
    {
        s32 blast[8] = { 0x88, 0x91, 0xA4, 0xB9, 0xF2, 0x11A, 0x137, 0x158 };

        for (i = 0; i < 8; i++) {
            EftEmit_LoadSet(0, &gEftImpact->blast[i], 0, 0, 1, blast[i]);
        }
    }
}


void EftImpactMgr_Term(EftVTask *task) {
    s32 i;

    for (i = 0; i < 6; i++) {
        EftEmit_FreeSet(&gEftImpact->hit[i]);
    }
    for (i = 0; i < 8; i++) {
        EftEmit_FreeSet(&gEftImpact->blast[i]);
    }
    ({ __auto_type __r2l3 = (gEftImpact); __auto_type __r2l4 = (BtlPool_GetCurrent()); BtlPool_Free(__r2l4, __r2l3); });
    gEftImpact = 0;
}


void EftImpactMgr_Update(EftVTask *task) {
    s32 i;

    for (i = 0; i < 6; i++) {
        EftEmit_BeginFrame(&gEftImpact->hit[i]);
    }
    for (i = 0; i < 8; i++) {
        EftEmit_BeginFrame(&gEftImpact->blast[i]);
    }
}


void EftImpactMgr_Reset(EftVTask *task) {
}


s32 EftImpact_SpawnHit(EftImpactArg *arg) {
    EftImpactInit init;

    init.arg = *arg;
    init.group = 0;
    init.scale = 0x0p0f;
    init.rise = 0x0p0f;
    return BtlTaskList_AddTail(gEftImpactList, gEftImpactClass, &init) != 0;
}


s32 EftImpact_SpawnHitScaled(EftImpactArg *arg, f32 scale) {
    EftImpactInit init;

    init.scale = scale;
    init.arg = *arg;
    init.group = 0;
    init.rise = 0x0p0f;
    return BtlTaskList_AddTail(gEftImpactList, gEftImpactClass, &init) != 0;
}


s32 EftImpact_SpawnBlast(EftImpactArg *arg, f32 scale, f32 rise) {
    EftImpactInit init;

    init.group = 1;
    init.scale = scale;
    init.rise = rise;
    init.arg = *arg;
    return BtlTaskList_AddTail(gEftImpactList, gEftImpactClass, &init) != 0;
}
