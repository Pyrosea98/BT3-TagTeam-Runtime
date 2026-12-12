# 1 "/src/src/battle/eft_v_c.c"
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
# 1 "/src/src/battle/eft_v_c.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/battle/eft_v_c.c" 2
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
# 3 "/src/src/battle/eft_v_c.c" 2
# 13 "/src/src/battle/eft_v_c.c"
void EftLinkMgr_Init(EftVTask *task) {
    gEftLink = ({ __auto_type __r2l1 = (sizeof(EftLinkMgr)); __auto_type __r2l2 = (BtlPool_GetCurrent()); BtlPool_Alloc(__r2l2, __r2l1); });
    memset(gEftLink, 0, sizeof(EftLinkMgr));
    gEftLink->list = BtlTask_CreateChildList(task, 6, sizeof(EftLinkWork));
    Mtx_StoreIdentity(&gEftLink->identity);
}


void EftLinkMgr_Update(EftVTask *task) {
}


void EftLinkMgr_Reset(EftVTask *task) {
}


void EftLinkMgr_Term(EftVTask *task) {
    ({ __auto_type __r2l3 = (gEftLink); __auto_type __r2l4 = (BtlPool_GetCurrent()); BtlPool_Free(__r2l4, __r2l3); });
    gEftLink = 0;
}


void EftLink_Init(EftVTask *task, EftLinkArg *arg) {
    EftLinkWork * __ptr32 __uptr w = task->work;
    EftLinkDef * __ptr32 __uptr def = arg->def;
    s32 i;
    s32 j;
    s32 n;

    memset(w, 0, sizeof(EftLinkWork));
    w->arg = *arg;
    w->arg.tex = arg->tex;
    w->arg.def = arg->def;
    w->arg.def2 = arg->def2;
    EftLink_SelectTex(w, arg->tex, arg->frame, arg->unk3C);
    if (def->flags & 0x200) {
        EftLink_InitGrow(w);
        w->flags |= 0x2000;
    } else {
        w->spacing = def->spacing[0];
        w->scale = 0x800000p-23f;
    }
    if (def->flags & 0x400) {
        EftLink_InitKeys(w);
        w->flags |= 0x4000;
    } else {
        EftLink_SetKey(w, 2);
    }
    {
        f32 d[2] = { 0x0p0f, 0x0p0f };

        if (def->cols >= 2 || def->rows >= 2) {
            w->frames = def->cols * def->rows;
            d[0] = 0x800000p-23f / def->cols;
            d[1] = 0x800000p-23f / def->rows;
            n = 0;
            for (j = 0; j < def->rows; j++) {
                for (i = 0; i < def->cols; i++) {
                    w->uv[n][0] = d[0] * i;
                    w->uv[n][1] = d[1] * j;
                    w->uv[n][2] = d[0] * i + d[0];
                    w->uv[n][3] = d[1] * j + d[1];
                    n++;
                }
            }
            w->flags |= 0x0100;
        }
    }
    if (def->flags & 2) {
        w->flags |= 0x0200;
    }
    w->flags |= 0x0001;
}


void EftLink_Update(EftVTask *task) {
    EftLinkWork * __ptr32 __uptr w = task->work;
    EftLinkArg * __ptr32 __uptr arg = &w->arg;
    f32 fade = 0x800000p-23f;

    if (!BtlScene_IsEffectStopped(arg->objId, w->type)) {
        if (w->delay > 0x0p0f) {
            w->delay -= 0x800000p-23f;
        } else {
            if ((w->flags & 0x0020) && !(w->flags & 0x0008)) {
                f32 r = w->fade / w->fadeMax;

                if (r < 0x0p0f) {
                    fade = 0x0p0f;
                } else if (!(r > 0x800000p-23f)) {
                    fade = r;
                }
                w->fade -= 0x800000p-23f;
                if (w->fade < 0x0p0f) {
                    w->flags &= ~0x0001;
                    w->flags |= 0x0010;
                }
            }
            if (w->flags & 0x2000) {
                EftLink_UpdateGrow(w);
            }
            if (w->flags & 0x4000) {
                EftLink_UpdateKeys(w);
            }
            if (!(w->flags & 0x0004)) {
                EftLink_Place(w);
            }
            EftLink_StepNodes(w, fade);
            w->time += 0x800000p-23f;
            if (w->flags & 0x4000) {
                EftLink_InitKeys(w);
                if (w->time >= w->keyDur) {
                    EftLink_SetKey(w, 2);
                    w->flags &= ~0x4000;
                }
            }
            if (arg->life * 0xf00000p-19f <= w->time && arg->life > 0x0p0f) {
                if (w->fadeMax > 0x0p0f) {
                    w->flags |= 0x1000 | 0x0020;
                } else {
                    w->flags |= 0x0004;
                }
            }
            if (w->flags & 0x0008) {
                w->stopDelay -= 0x800000p-23f;
                if (w->stopDelay <= 0x0p0f) {
                    w->flags &= ~0x0008;
                    if (!(w->flags & 0x0020)) {
                        w->flags |= 0x0004;
                    }
                }
            }
            if ((w->flags & 0x0004) && w->head == 0) {
                w->flags &= ~0x0001;
                w->flags |= 0x0002;
            }
            if ((w->flags & 0x0010) || (w->flags & 0x0002)) {
                BtlTask_SetDead(task);
            }
        }
    }
    if (!(w->flags & 0x0010)) {
        if (!(w->flags & 0x0002)) {
            EftLink_BuildTex(w);
        }
    }
}


void EftLink_PostUpdate(EftVTask *task) {
}





void EftLink_Draw(EftVTask *task) {
    EftLinkWork * __ptr32 __uptr w = task->work;
    EftLinkDef * __ptr32 __uptr def = w->arg.def;
    Mtx44 m = { 0 };
    Vec4 pos = { 0x0p0f, 0x0p0f, 0x0p0f, 0x800000p-23f };
    Vec4 out = { 0x0p0f, 0x0p0f, 0x0p0f, 0x800000p-23f };
    EftLinkNode * __ptr32 __uptr n;
    f32 size;
    f32 rot;

    Mtx_Copy(((EftVMtx * __ptr32 __uptr )(&m)), &gEftLink->identity);
    Mtx_RotateX(((EftVMtx * __ptr32 __uptr )(&m)), ((EftVMtx * __ptr32 __uptr )(&m)), w->pitch);
    Mtx_RotateY(((EftVMtx * __ptr32 __uptr )(&m)), ((EftVMtx * __ptr32 __uptr )(&m)), w->yaw);
    Vu0Cur_Push();
    Vu0Cur_LoadMtx(&gBtlCamView->world2screen);
    for (n = w->head; n != 0; n = n->next) {
        if (n->flags & 0x40) {
            if (def->flags & 0x10) {
                Vec4_Copy(((EftVVec * __ptr32 __uptr )(&pos)), &n->offset);
                if (!(def->flags & 0x2000)) {
                    Vec3_Scale(((EftVVec * __ptr32 __uptr )(&pos)), ((EftVVec * __ptr32 __uptr )(&pos)), w->arg.size * w->scale);
                }
                Mtx_MulVec4(((EftVVec * __ptr32 __uptr )(&pos)), ((EftVMtx * __ptr32 __uptr )(&m)), ((EftVVec * __ptr32 __uptr )(&pos)));
                Vec3_Add(((EftVVec * __ptr32 __uptr )(&out)), ((EftVVec * __ptr32 __uptr )(&pos)), &n->pos);
                size = n->size * w->arg.size * w->scale * n->unkFC * 0x800000p-24f;
                rot = EftMath_WrapAngle(n->rot + n->twist);
                if (def->flags & 4) {
                    EftLink_DrawBillboardClipped(((EftVVec * __ptr32 __uptr )(&out)), size, size, &n->color, &n->unk40, n->uv0.x, n->uv0.y, n->uv1.z, n->uv1.w, rot, def->layer, (w->flags >> 9) & 1, (*(u64 * __ptr32 __uptr )((u32)(w)->arg.tex + ((w)->arg.frame << 4))), 0x800000p-22f);

                } else {
                    EftLink_DrawBillboard(((EftVVec * __ptr32 __uptr )(&out)), size * 0x800000p-19f, size * 0x800000p-19f, &n->color, (s32)n->unk40.x << 4, (s32)n->unk40.y << 4, n->uv0.x, n->uv0.y, n->uv1.z, n->uv1.w, rot, def->layer, (w->flags >> 9) & 1, (*(u64 * __ptr32 __uptr )((u32)(w)->arg.tex + ((w)->arg.frame << 4))));


                }
            } else if (def->flags & 4) {
                EftLink_DrawQuadClipped(n, *(EftVVec * __ptr32 __uptr )(&n->uv0), *(EftVVec * __ptr32 __uptr )(&n->uv1), *(EftVVec * __ptr32 __uptr )(&n->color), def->layer, w->arg.frame, (w->flags >> 9) & 1, w->arg.tex);

            } else {
                EftLink_DrawQuad(n, *(EftVVec * __ptr32 __uptr )(&n->uv0), *(EftVVec * __ptr32 __uptr )(&n->uv1), *(EftVVec * __ptr32 __uptr )(&n->color), def->layer, w->arg.frame, (w->flags >> 9) & 1, w->arg.tex);

            }
        }
    }
    Vu0Cur_Pop();
}


void EftLink_Reset(EftVTask *task) {
    BtlTask_SetDead(task);
}


void EftLink_Term(EftVTask *task) {
    EftLinkWork * __ptr32 __uptr w = task->work;
    EftLinkNode * __ptr32 __uptr n;

    for (n = w->head; n != 0; n = n->next) {
        n->flags = 0;
        EftLink_UnlinkNode(&w->head, &w->tail, n);
    }
    w->flags = 0;
}



void EftLink_Place(EftLinkWork *w) {
    EftVVec * __ptr32 __uptr dir = &w->dir;
    EftLinkArg * __ptr32 __uptr arg = &w->arg;
    EftVVecU p = { { 0x0p0f, 0x0p0f, 0x0p0f, 0x800000p-23f } };
    EftVVecU off = { { 0x0p0f, 0x0p0f, 0x0p0f, 0x800000p-23f } };
    EftLinkNode * __ptr32 __uptr n;
    f32 len;
    f32 count = 0x0p0f;
    f32 a;
    f32 fi;
    s32 i;

    Vec3_Sub(dir, &w->arg.pos2, &w->arg.pos);
    len = Vec3_Length(dir);
    if (len > count) {
        count = len / w->spacing;
        Vec3_Normalize(dir, dir);
        a = (w->dir.y > 0x800000p-23f) ? (-0x800000p-23f) : (w->dir.y < (-0x800000p-23f)) ? 0x800000p-23f : -w->dir.y;
        w->pitch = EftMath_WrapAngle(Port_asinf(a));
        w->yaw = EftMath_WrapAngle(Port_atan2f(w->dir.x, w->dir.z));
        n = w->head;
        for (i = 0; i < (s32)count; i++) {
            fi = i;
            Vec3_ScaleAdd(((EftVVec * __ptr32 __uptr )(&p)), &w->dir, &arg->pos, len * (fi / count));
            ({ __auto_type __r2l5 = (Rand_FloatRange(w->val[11].cur, w->val[12].cur)); __auto_type __r2l6 = (&w->dir); __auto_type __r2l7 = (((EftVVec * __ptr32 __uptr )(&off))); Vec3_Scale(__r2l7, __r2l6, __r2l5); });
            Vec3_Add(((EftVVec * __ptr32 __uptr )(&p)), ((EftVVec * __ptr32 __uptr )(&p)), ((EftVVec * __ptr32 __uptr )(&off)));
            if (n == 0) {
                n = EftLink_NewNode(w, *(EftVVec * __ptr32 __uptr )(((EftVVec * __ptr32 __uptr )(&p))), fi);
                if (n == 0) {
                    continue;
                }
            }
            if (!(n->flags & 1)) {
                EftLink_InitNode(n, w);
                Vec4_Copy(&n->pos, ((EftVVec * __ptr32 __uptr )(&p)));
                n->twist = EftMath_WrapAngle(w->val[8].cur * 0xc90fdap-21f * fi);
                n->flags |= 1;
            }
            n->flags |= 0x400;
            n = n->next;
        }
    }
}


void EftLink_InitGrow(EftLinkWork *w) {
    EftLinkDef * __ptr32 __uptr def = w->arg.def;
    f32 s[3];
    f32 dur;

    dur = def->growTime;
    w->growTime = 0x0p0f;
    w->growDur = dur * 0xf00000p-19f;
    s[0] = Rand_FloatRange(def->scale[0], def->scale[0] + def->scaleRange[0]);
    s[1] = Rand_FloatRange(def->scale[1], def->scale[1] + def->scaleRange[1]);
    s[2] = Rand_FloatRange(def->scale[2], def->scale[2] + def->scaleRange[2]);
    w->scaleStep[0] = (s[1] - s[0]) / (w->growDur * def->growSplit);
    w->scaleStep[1] = (s[2] - s[1]) / (w->growDur * (0x800000p-23f - def->growSplit));
    w->scale = s[0];
    w->spacingStep[0] = (def->spacing[1] - def->spacing[0]) / (w->growDur * def->growSplit);
    w->spacingStep[1] = (def->spacing[2] - def->spacing[1]) / (w->growDur * (0x800000p-23f - def->growSplit));
    w->spacing = def->spacing[0];
}


void EftLink_UpdateGrow(EftLinkWork *w) {
    EftLinkDef * __ptr32 __uptr def = w->arg.def;

    if (w->growTime / w->growDur < def->growSplit) {
        w->scale += w->scaleStep[0];
        w->spacing += w->spacingStep[0];
    } else {
        w->scale += w->scaleStep[1];
        w->spacing += w->spacingStep[1];
    }
    w->growTime += 0x800000p-23f;
    if (w->growDur <= w->growTime) {
        w->flags &= ~0x2000;
    }
}






void EftLink_InitKeys(EftLinkWork *w) {
    EftLinkDef * __ptr32 __uptr def = w->arg.def;
    EftLinkDef2 * __ptr32 __uptr def2 = w->arg.def2;
    s32 k = 0;

    if (w->time <= 0x0p0f) {
        k = 1;
        w->keyDur = def->keyTime * 0xf00000p-19f;
        w->keySplit = w->keyDur * def->keySplit;
    }
    if (w->keySplit <= w->time && !(w->flags & 0x8000)) {
        k = 2;
        w->flags |= 0x8000;
    }
    if (k != 0) {
        w->val[0].delta = def->rotX[k] - def->rotX[k - 1];
        w->val[1].delta = def->rotXRange[k] - def->rotXRange[k - 1];
        w->val[2].delta = def->rotZ[k] - def->rotZ[k - 1];
        w->val[3].delta = def->rotZRange[k] - def->rotZRange[k - 1];
        w->val[4].delta = def->dirAng[k] - def->dirAng[k - 1];
        w->val[5].delta = def->dirAngRange[k] - def->dirAngRange[k - 1];
        w->val[6].delta = def->spin[k] - def->spin[k - 1];
        w->val[7].delta = def->spinRange[k] - def->spinRange[k - 1];
        w->val[8].delta = def->twist[k] - def->twist[k - 1];
        w->val[9].delta = def->ofsX[k] - def->ofsX[k - 1];
        w->val[10].delta = def->ofsY[k] - def->ofsY[k - 1];
        w->val[11].delta = def->unk84[k] - def->unk84[k - 1];
        w->val[12].delta = def->unk90[k] - def->unk90[k - 1];
        w->val[13].delta = def->dist[k] - def->dist[k - 1];
        w->val[14].delta = def->distRange[k] - def->distRange[k - 1];
        w->val[15].delta = def->distBase[k] - def->distBase[k - 1];
        w->vecA[1][0] = def->size[k][0] - def->size[k - 1][0];
        w->vecA[1][1] = def->size[k][1] - def->size[k - 1][1];
        w->vecA[1][2] = def->size[k][2] - def->size[k - 1][2];
        w->vecB[1][0] = def->sizeRange[k][0] - def->sizeRange[k - 1][0];
        w->vecB[1][1] = def->sizeRange[k][1] - def->sizeRange[k - 1][1];
        w->vecB[1][2] = def->sizeRange[k][2] - def->sizeRange[k - 1][2];
        w->val2[0].delta = def->life[k] - def->life[k - 1];
        w->val2[1].delta = def->lifeRange[k] - def->lifeRange[k - 1];
        w->val2[2].delta = def->wait[k] - def->wait[k - 1];
        w->val2[3].delta = def->waitRange[k] - def->waitRange[k - 1];
        w->pair2[1].a = def->pulse[k][0] - def->pulse[k - 1][0];
        w->pair2[1].b = def->pulse[k][1] - def->pulse[k - 1][1];
        w->val3.delta = def->pulseTime[k] - def->pulseTime[k - 1];
        w->pair[0][1].a = def2->mulR[k][0] - def2->mulR[k - 1][0];
        w->pair[0][1].b = def2->mulR[k][1] - def2->mulR[k - 1][1];
        w->pair[1][1].a = def2->mulG[k][0] - def2->mulG[k - 1][0];
        w->pair[1][1].b = def2->mulG[k][1] - def2->mulG[k - 1][1];
        w->pair[2][1].a = def2->mulB[k][0] - def2->mulB[k - 1][0];
        w->pair[2][1].b = def2->mulB[k][1] - def2->mulB[k - 1][1];
        w->val4[0].delta = def2->mulTime[k] - def2->mulTime[k - 1];
        w->val4[1].delta = def2->fade0[k] - def2->fade0[k - 1];
        w->val4[2].delta = def2->fade1[k] - def2->fade1[k - 1];
        Vec4_Sub(&w->vec[0][1], &def2->col0[k], &def2->col0[k - 1]);
        Vec4_Sub(&w->vec[2][1], &def2->col1[k], &def2->col1[k - 1]);
        Vec4_Sub(&w->vec[1][1], &def2->col0Range[k], &def2->col0Range[k - 1]);
        Vec4_Sub(&w->vec[3][1], &def2->col1Range[k], &def2->col1Range[k - 1]);
    }
}



void EftLink_UpdateKeys(EftLinkWork *w) {
    EftVVec tmp;
    s32 k;
    EftLinkDef * __ptr32 __uptr def = w->arg.def;
    EftLinkDef2 * __ptr32 __uptr def2 = w->arg.def2;
    f32 t;
    EftVVec * __ptr32 __uptr p = &tmp;

    memset(p, 0, sizeof(tmp));
    k = 0;
    if (!(w->flags & 0x8000)) {
        t = w->time / w->keySplit;
    } else {
        k = 1;
        t = (w->time - w->keySplit) / (w->keyDur - w->keySplit);
    }
    w->val[0].cur = def->rotX[k] + w->val[0].delta * t;
    w->val[1].cur = def->rotXRange[k] + w->val[1].delta * t;
    w->val[2].cur = def->rotZ[k] + w->val[2].delta * t;
    w->val[3].cur = def->rotZRange[k] + w->val[3].delta * t;
    w->val[4].cur = def->dirAng[k] + w->val[4].delta * t;
    w->val[5].cur = def->dirAngRange[k] + w->val[5].delta * t;
    w->val[6].cur = def->spin[k] + w->val[6].delta * t;
    w->val[7].cur = def->spinRange[k] + w->val[7].delta * t;
    w->val[8].cur = def->twist[k] + w->val[8].delta * t;
    w->val[9].cur = def->ofsX[k] + w->val[9].delta * t;
    w->val[10].cur = def->ofsY[k] + w->val[10].delta * t;
    w->val[11].cur = def->unk84[k] + w->val[11].delta * t;
    w->val[12].cur = def->unk90[k] + w->val[12].delta * t;
    w->val[13].cur = def->dist[k] + w->val[13].delta * t;
    w->val[14].cur = def->distRange[k] + w->val[14].delta * t;
    w->val[15].cur = def->distBase[k] + w->val[15].delta * t;
    w->vecA[0][0] = def->size[k][0] + w->vecA[1][0] * t;
    w->vecA[0][1] = def->size[k][1] + w->vecA[1][1] * t;
    w->vecA[0][2] = def->size[k][2] + w->vecA[1][2] * t;
    w->vecB[0][0] = def->sizeRange[k][0] + w->vecB[1][0] * t;
    w->vecB[0][1] = def->sizeRange[k][1] + w->vecB[1][1] * t;
    w->vecB[0][2] = def->sizeRange[k][2] + w->vecB[1][2] * t;
    w->val2[0].cur = def->life[k] + w->val2[0].delta * t;
    w->val2[1].cur = def->lifeRange[k] + w->val2[1].delta * t;
    w->val2[2].cur = def->wait[k] + w->val2[2].delta * t;
    w->val2[3].cur = def->waitRange[k] + w->val2[3].delta * t;
    w->pair2[0].a = def->pulse[k][0] + w->pair2[1].a * t;
    w->pair2[0].b = def->pulse[k][1] + w->pair2[1].b * t;
    w->val3.cur = def->pulseTime[k] + w->val3.delta * t;
    w->pair[0][0].a = def2->mulR[k][0] + w->pair[0][1].a * t;
    w->pair[0][0].b = def2->mulR[k][1] + w->pair[0][1].b * t;
    w->pair[1][0].a = def2->mulG[k][0] + w->pair[1][1].a * t;
    w->pair[1][0].b = def2->mulG[k][1] + w->pair[1][1].b * t;
    w->pair[2][0].a = def2->mulB[k][0] + w->pair[2][1].a * t;
    w->pair[2][0].b = def2->mulB[k][1] + w->pair[2][1].b * t;
    w->val4[0].cur = def2->mulTime[k] + w->val4[0].delta * t;
    w->val4[1].cur = def2->fade0[k] + w->val4[1].delta * t;
    w->val4[2].cur = def2->fade1[k] + w->val4[2].delta * t;
    Vec4_Scale(p, &w->vec[0][1], t);
    Vec4_Add(&w->vec[0][0], &def2->col0[k], p);
    Vec4_Scale(p, &w->vec[2][1], t);
    Vec4_Add(&w->vec[2][0], &def2->col1[k], p);
    Vec4_Scale(p, &w->vec[1][1], t);
    Vec4_Add(&w->vec[1][0], &def2->col0Range[k], p);
    Vec4_Scale(p, &w->vec[3][1], t);
    Vec4_Add(&w->vec[3][0], &def2->col1Range[k], p);
}
