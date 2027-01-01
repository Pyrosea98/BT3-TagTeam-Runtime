# 1 "/src/src/battle/eft_p_b.c"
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
# 1 "/src/src/battle/eft_p_b.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/battle/eft_p_b.c" 2
# 1 "include/battle/eft_p.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/eft_p.h" 2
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
# 6 "include/battle/eft_p.h" 2








typedef union EftPVec {
    struct {
                  f32 x;
                  f32 y;
                  f32 z;
                  f32 w;
    };
    f32 v[4];
} __attribute__((aligned(16))) EftPVec;


typedef struct EftPTask {
               u8 unk0[4];
               s32 result;
               u16 hit;
               u8 unkA[0x1E];
               void * __ptr32 __uptr * __ptr32 __uptr cls;
               u8 unk2C[0xC];
               void * __ptr32 __uptr work;
               s32 unk3C;
} EftPTask;




typedef struct EftPDef {
               s16 id;
               u8 unk2[0x3A];
               s32 flags;
} EftPDef;

typedef struct EftPSrc {
               s32 objId;
               u8 unk4[0x20];
               EftPDef * __ptr32 __uptr def;
} EftPSrc;


typedef struct EftPPart {
               u8 unk0[8];
               u8 type;
               u8 unk9;
               u8 kind;
               u8 unkB[0x35];
} EftPPart;

typedef struct EftPGroup {
               u8 * __ptr32 __uptr info;
               s32 unk4;
               u8 base;
               u8 unk9[7];
} EftPGroup;

typedef struct EftPSet {
               u32 * __ptr32 __uptr mask;
               s32 unk4;
               EftPPart * __ptr32 __uptr parts;
               EftPGroup grp[19];
} EftPSet;


typedef struct EftPTexEntry {
               u64 tex0;
               u64 unk8;
} EftPTexEntry;

typedef struct EftPTexSet {
                EftPTexEntry entry[32];
                s32 count;
                s32 stepped;
} EftPTexSet;


typedef struct EftDiscArg {
               EftPSrc * __ptr32 __uptr src;
               EftPSet * __ptr32 __uptr set;
               EftPVec dir;
               EftPVec pos;
               f32 scale;
               f32 speed;
               f32 life;
               f32 grow;
               f32 fade;
               f32 turn;
               f32 bank;
               f32 roll;
               f32 rollTime;
               u8 texA;
               u8 texB;
               u8 objId;
               u8 kind;

               s32 lastHit;
               s32 hand;
} EftDiscArg;



typedef struct EftDiscAtk {
               EftPVec pos;
               u8 unk10[2];
               s16 objId;
               s16 node;
               s16 unk16;
               s16 unk18;
               u8 unk1A;
               u8 level;
               s16 life;
               s16 unk1E;
               f32 speed;
               f32 turn;
               f32 scale;
               u8 unk2C[0x24];
} EftDiscAtk;


typedef struct EftDiscHeldArg {
               EftPVec pos;
               s32 objId;
               s32 node;
               s32 level;
               f32 scale;
} EftDiscHeldArg;


typedef struct EftDisc {
                EftPTexSet * __ptr32 __uptr tex;
                EftPTexEntry texA;
                EftPTexEntry texB;
                EftDiscArg arg;
                EftDiscAtk atk;
                u8 emit[0x2D0];
                u8 model[0x90];
                EftPVec color;
                EftPVec dir;
                EftPVec prev;
                EftPVec prev2;
                f32 spin;
                f32 rotX;
                f32 rotY;
                f32 bankAngle;
                f32 rollAngle;
                f32 rollLeft;
                f32 rollTime;
                f32 grown;
                f32 growTime;
                f32 fadeTime;
                f32 fadeLeft;
                f32 life;
                f32 age;
                f32 size;
                f32 timer;
                s32 flags;
} EftDisc;
# 183 "include/battle/eft_p.h"
typedef struct EftDiscNode {
              EftPTask * __ptr32 __uptr task;
              s32 flags;
              struct EftDiscNode * __ptr32 __uptr next;
} EftDiscNode;


typedef struct EftDiscMgr {
                u8 unk0[0x420];
                u8 modelA[0x90];
                u8 modelB[0xA0];
                void * __ptr32 __uptr list;

                EftDiscNode * __ptr32 __uptr head[12];
                EftDiscNode * __ptr32 __uptr tail[12];




                EftDiscNode node[20];
                u8 cursor;
} EftDiscMgr;

typedef struct EftDiscRoot {
              EftDiscMgr * __ptr32 __uptr mgr;
} EftDiscRoot;

extern EftDiscRoot * __ptr32 __uptr gEftDisc;

void EftDisc_PostUpdate(EftPTask *task);
void EftDisc_Draw(EftPTask *task);
void EftDisc_Reset(EftPTask *task);
void EftDisc_Term(EftPTask *task);
void EftDisc_SpawnParts(EftPTask *task, s32 mode);
void EftDisc_AddHit(EftPTask *task);
void EftDisc_SetHeldAtk(EftPTask *task, EftDiscAtk *atk);
void EftDisc_SetTex(EftDisc *w, EftPTexSet *tex, s32 a, s32 b);
void EftDisc_Home(EftPVec *out, EftPVec *pos, EftPVec *dir, s32 objId, f32 speed, f32 maxTurn, f32 bank);
void EftDisc_RotateAboutAxis(EftPVec *out, EftPVec *v, EftPVec *axis, f32 angle);
void EftDisc_StepTex(EftDisc *w);
s32 EftDiscMgr_PushHeld(EftPTask *task, s32 objId, u8 kind);
s32 EftDiscMgr_PopHeld(s32 objId);
EftDiscNode *EftDiscMgr_AllocNode(void);
s32 EftDisc_SpawnHeld(EftDiscHeldArg *a, s32 hand);
s32 EftDisc_Throw(EftDiscAtk *a);
s32 EftDisc_SpawnThrown(EftDiscAtk *a);
s32 EftDisc_DropHeld(s32 objId);
s32 EftDisc_SpawnFromNode(EftDiscAtk *a);
EftPTask *EftDisc_Create(EftDiscArg *arg);
void EftDisc_Release(EftPTask *task, EftPVec dir);
void EftDisc_RequestEnd(EftPTask *task);
void EftDisc_Kill(EftPTask *task);
void EftDisc_SetSpin(EftPTask *task, f32 spin);
void EftDisc_SetScale(EftPTask *task, f32 scale);
s32 EftDisc_SetModelTex(EftPTask *task, void *tex, s32 a, s32 b);
void EftDisc_SetLastHit(EftPTask *task, s32 on);
void EftDisc_SetFlag200(EftPTask *task);
s32 EftDisc_IsAlive(EftPTask *task);




typedef struct EftPMtx {
               EftPVec row[4];
} EftPMtx;


typedef struct EftPScr {
              s32 x;
              s32 y;
              s32 z;
              s32 w;
} EftPScr;


typedef struct EftPGlow {
                s32 flags;

                s32 nodeMask;
                s32 unk8;
                s32 kind;
                s32 step;
                s32 node;
                s32 count;
                s32 unk1C[2];
                s32 layers;
                s32 unk28;
                s32 texCount;
                s32 live;
                s32 fade;
                f32 fadeTime;
                f32 alpha;
                f32 alphaA;
                f32 alphaB;
                f32 scale;
                s32 objId;
                Mtx44 frame[5];
                EftPVec colorA;
                EftPVec colorB;
                EftPVec nodePos[10];
                EftPVec offset;
                EftPVec color[4];
                u64 tex[8];
} EftPGlow;


typedef struct EftPGlowPart {
               s32 flags;


               u8 pair;
               u8 kind;
               u8 tex;
               u8 objId;
               u8 frame;
               u8 flipA;
               u8 flipB;
               u8 animTimer;
               u8 layer;
               u8 node;
               u8 shape;
               u8 unkF;
               f32 life;
               f32 lifeMax;
               f32 size;
               f32 width;
               f32 length;
               f32 widthScale;
               f32 taper;
               f32 dWidth;
               f32 dLength;
               f32 dist;
               f32 angle;
               f32 dirY;
               EftPVec pos;
               EftPVec color;
               EftPVec dColor;
               EftPVec offset;

               EftPVec point;
               EftPVec dir;
               EftPVec worldDir;
               struct EftPGlowPart * __ptr32 __uptr next;
               u8 unkB4[0xC];
} EftPGlowPart;


typedef struct EftPGlowMgr {
                s32 charCount;
                s32 partMax;
                EftPGlowPart * __ptr32 __uptr parts;
                EftPGlowPart * __ptr32 __uptr free;
                EftPGlowPart * __ptr32 __uptr active;
                s32 used;
                s32 unk18[2];
                EftPVec point[20];
                EftPVec dir[20];
                u8 unk2A0[0x248];
                u64 pairTex;
} EftPGlowMgr;

typedef struct EftPGlowNode {
               s32 node;
               s32 shape;
               f32 length;
               f32 width;
               f32 pairLength;
               f32 pairWidth;
} EftPGlowNode;

typedef struct EftPGlowNodeB {
              f32 length;
              f32 width;
              f32 pairLength;
              f32 pairWidth;
} EftPGlowNodeB;


typedef struct EftPGlowCfg {
                u8 unk0[0x1A4];
                f32 shapeScale;
                f32 fadeIn;
                f32 fadeOut;
                f32 offX;
                f32 offY;
                f32 offZ;
                f32 unk1BC;
                EftPVec pts[13];
                EftPVec vtx[2][4];
                EftPVec uvA0[4];
                EftPVec uvA2[4];
                EftPVec uvA1[4];
                EftPVec uvA3[4];
                EftPVec uvB[2][4];
                EftPGlowNode node[10];
                EftPGlowNodeB nodeB[10];
} EftPGlowCfg;

typedef struct EftPGlowKind {
               f32 dirY[2];
               f32 dist[2];
               f32 size[2];
               f32 widthScale[2];
               f32 taper[2];
               f32 unk28[2];
               f32 offset[3];
} EftPGlowKind;


typedef struct EftPGlowCfg2 {
               f32 stage;
               f32 animFrames;
               f32 pointY;
               f32 driftBase;
               f32 driftRand;
               f32 moveScale;
               f32 trailPush;
               f32 lifeBase;
               f32 lifeRand;
               f32 unk24[2];
               f32 width[3];
               f32 trailWidth;
               f32 length[3];
               f32 trailLength;
               f32 widthMul[2];
               f32 lengthMul[2];
               f32 widthSide[3];
               f32 lengthSide[3];
               f32 trailWidthBy[2][4];
               f32 trailLengthBy[2][4];
               EftPGlowKind kind[4];
} EftPGlowCfg2;

extern EftPGlowMgr * __ptr32 __uptr gEftGlow;
extern EftPGlowCfg * __ptr32 __uptr gEftGlowCfg;
extern EftPGlowCfg2 * __ptr32 __uptr gEftGlowCfg2;

void EftGlow_Spline3(EftPVec *out, EftPVec *p, f32 t);
void EftGlow_BuildTables(void);
void EftGlow_GetShapePoint(EftPVec *out, s32 objId, s32 idx, f32 scale);
void EftGlow_GetShapeDir(EftPVec *out, s32 objId, s32 idx, f32 y);
void EftGlow_CalcFrame(Mtx44 *m, s32 objId, s32 kind);
void EftGlow_CalcDrift(EftPVec *out, s32 objId);
s32 EftGlow_CalcPartFlags(EftPGlow *e, s32 pair, s32 odd);
f32 EftGlow_GetAlpha(EftPGlow *e, s32 flags, s32 idx);
f32 EftGlow_CalcLength(EftPGlowPart *p, s32 stage);
f32 EftGlow_CalcWidth(EftPGlowPart *p, s32 stage);
EftPGlowPart *EftGlow_AllocPart(void);
EftPGlowPart *EftGlow_SpawnPart(EftPGlow *e, s32 objId, f32 angle, EftPVec *scale, s32 odd, s32 pair);
void EftGlow_PairPart(EftPGlow *e, EftPGlowPart *p, EftPGlowPart *src);
void EftGlow_SpawnNext(EftPGlow *e, s32 objId);
void EftGlow_Begin(EftPGlow *e, s32 *arg);
void EftGlow_UpdateFrames(EftPGlow *e, s32 objId);
void EftGlow_Emit(EftPGlow *e, s32 objId);
void EftGlow_Step(EftPGlow *e, s32 objId);
void EftGlow_FreeParts(s32 objId);
void EftGlow_StepParts(EftPGlow *e, s32 objId);
void EftGlow_MakeFacingMtx(Mtx44 *m, EftPVec *dir, EftPVec *pos);
void EftGlow_DrawParts(EftPGlow *e, s32 objId, f32 alpha);
# 3 "/src/src/battle/eft_p_b.c" 2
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
# 4 "/src/src/battle/eft_p_b.c" 2
# 32 "/src/src/battle/eft_p_b.c"
extern s32 Port_Rand(void);
extern f32 Port_sinf(f32 x);
extern f32 Port_cosf(f32 x);
extern f32 Port_asinf(f32 x);
extern f32 Port_atan2f(f32 y, f32 x);

extern void Vec4_Copy(void *dst, void *src);
extern void Vec4_Set(EftPVec *dst, f32 x, f32 y, f32 z, f32 w);
extern void Vec4_Add(EftPVec *dst, EftPVec *a, EftPVec *b);
extern void Vec4_Sub(EftPVec *dst, EftPVec *a, EftPVec *b);
extern void Vec4_Scale(EftPVec *dst, EftPVec *src, f32 scale);
extern void Vec3_Sub(EftPVec *dst, EftPVec *a, EftPVec *b);
extern void Vec3_Scale(EftPVec *dst, EftPVec *src, f32 scale);
extern void Vec3_Normalize(EftPVec *dst, EftPVec *src);
extern void Vec3_Cross(EftPVec *dst, EftPVec *a, EftPVec *b);
extern f32 Vec3_Dot(EftPVec *a, EftPVec *b);
extern void Mtx_StoreIdentity(Mtx44 *m);
extern void Mtx_MulVec4(EftPVec *dst, void *m, EftPVec *src);
extern void Mtx_Copy(Mtx44 *dst, Mtx44 *src);
extern void Mtx_RotateZ(Mtx44 *dst, Mtx44 *src, f32 angle);
extern void Mtx_RotateX(Mtx44 *dst, Mtx44 *src, f32 angle);
extern void Mtx_RotateY(Mtx44 *dst, Mtx44 *src, f32 angle);
extern void Vec3_Set(EftPVec *dst, f32 x, f32 y, f32 z);
extern void Vec4_Div(EftPVec *dst, EftPVec *src, f32 div);
extern void Vec4_Clamp(EftPVec *dst, EftPVec *src, f32 lo, f32 hi);
extern s32 Vu0Cur_ProjectPoint(EftPScr *out, EftPVec *pos);

extern void BtlCharApi_GetNodePos(s32 objId, s32 node, EftPVec *out);
extern void BtlCharApi_GetDir(s32 objId, EftPVec *out);
extern void BtlCharApi_GetRot(s32 objId, EftPVec *out);
extern void BtlCharApi_GetFrameMove(s32 objId, EftPVec *out);
extern f32 BtlCharApi_GetFallSpeed(s32 objId);
extern f32 BtlCharApi_GetHeight(s32 objId);
extern s32 BtlCharApi_GetActionFxKind(s32 objId);
extern s32 BtlCharApi_IsCircleDash(s32 objId);
extern s32 BtlScene_GetStageFlag(void);
extern s32 EftAura_IsVisible(s32 objId);


typedef struct EftPView {
               u8 unk0[0x40];
               Mtx44 view;
} EftPView;

extern EftPView * __ptr32 __uptr gBtlCamView;


typedef struct EftPXyzf {
    u64 x : 16;
    u64 y : 16;
    u64 z : 24;
    u64 f : 8;
} EftPXyzf;

typedef struct EftPGsVtx {
               u8 rgba[4];
               f32 q;
               f32 s;
               f32 t;
               EftPXyzf xyz;
} EftPGsVtx;


typedef struct EftPQuadPkt {
               u32 tag;
               u32 next;
               u32 vif0;
               u32 vif1;
               u64 gif0;
               u64 gif1;
               u64 prim;
               u64 tex0;
               EftPGsVtx v[4];
} EftPQuadPkt;


static inline void EftPOt_Add(OtPrim *p, s32 z, s32 layer) {
    OtEntry * __ptr32 __uptr e;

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
    e->tail->next = p;
    e->tail = p;
}


void EftGlow_Spline3(EftPVec *out, EftPVec *p, f32 t) {
    EftPMtx basis;
    EftPMtx pts;
    EftPVec tv;

    Vec4_Set(&basis.row[0], 0x0p0f, 0x0p0f, 0x0p0f, 0x0p0f);
    Vec4_Set(&basis.row[1], 0x0p0f, 0x800000p-23f, (-0x800000p-22f), 0x800000p-23f);
    Vec4_Set(&basis.row[2], 0x0p0f, (-0xc00000p-22f), 0x800000p-21f, (-0x800000p-23f));
    Vec4_Set(&basis.row[3], 0x0p0f, 0x800000p-22f, 0x0p0f, 0x0p0f);
    Vec4_Set(&pts.row[0], 0x0p0f, 0x0p0f, 0x0p0f, 0x0p0f);
    Vec4_Set(&pts.row[1], p[0].x, p[0].y, p[0].z, p[0].w);
    Vec4_Set(&pts.row[2], p[1].x, p[1].y, p[1].z, p[1].w);
    Vec4_Set(&pts.row[3], p[2].x, p[2].y, p[2].z, p[2].w);
    Vec4_Set(&tv, t * t * t, t * t, t, 0x800000p-23f);
    Mtx_MulVec4(&tv, &basis, &tv);
    Mtx_MulVec4(&tv, &pts, &tv);
    Vec4_Div(out, &tv, 0x800000p-22f);
    out->w = 0x800000p-23f;
}






typedef struct EftPVecU {
              f32 x;
              f32 y;
              f32 z;
              f32 w;
} EftPVecU;
typedef struct EftPGlowDirView {
                u8 pad[0x160];
                EftPVecU dir[20];
} EftPGlowDirView;



void EftGlow_BuildTables(void) {
    EftPVec pts[13];
    EftPVec win[4];
    EftPVec v;
    f32 tbl[20];
    f32 yMin = 0xa00000p-19f;
    f32 yRange = 0xbe0000p-17f;
    f32 zMin = yMin;
    f32 zRange = yRange;
    s32 i;
    s32 j;

    for (i = 0; i < 13; i++) {
        Vec3_Scale(&pts[i], &gEftGlowCfg->pts[i], gEftGlowCfg->shapeScale);
    }
    Vec4_Copy(&win[0], &pts[0]);
    Vec4_Copy(&win[1], &pts[1]);
    Vec4_Copy(&win[2], &pts[2]);
    Vec4_Copy(&win[3], &pts[3]);
    for (i = 0; i < 10; i++) {
        for (j = 0; j < 2; j++) {
            EftGlow_Spline3(&v, win, (f32)j * 0x800000p-24f);
            Vec4_Copy(&gEftGlow->point[i * 2 + j], &v);
        }
        Vec4_Copy(&win[0], &win[1]);
        Vec4_Copy(&win[1], &win[2]);
        Vec4_Copy(&win[2], &win[3]);
        Vec4_Copy(&win[3], &pts[4 + i]);
    }
    for (i = 0; i < 6; i++) {
        tbl[i] = (f32)i * 0x800000p-24f / 0xc00000p-21f;
    }
    for (i = 6; i < 20; i++) {
        tbl[i] = (f32)(i - 6) * 0x800000p-24f / 0xe00000p-20f + 0x800000p-24f;
    }
    for (i = 0; i < 20; i++) {
        (((EftPGlowDirView * __ptr32 __uptr )gEftGlow)->dir)[i].x = 0x0p0f;
        (((EftPGlowDirView * __ptr32 __uptr )gEftGlow)->dir)[i].y = -Port_cosf((yMin + tbl[i] * yRange) * 0xc90fdap-22f / 0xb40000p-16f);
        (((EftPGlowDirView * __ptr32 __uptr )gEftGlow)->dir)[i].z = Port_sinf((zMin + tbl[i] * zRange) * 0xc90fdap-22f / 0xb40000p-16f);
        (((EftPGlowDirView * __ptr32 __uptr )gEftGlow)->dir)[i].w = 0x800000p-23f;
        Vec3_Normalize(&gEftGlow->dir[i], &gEftGlow->dir[i]);
    }
}


void EftGlow_GetShapePoint(EftPVec *out, s32 objId, s32 idx, f32 scale) {
    Vec3_Scale(out, &gEftGlow->point[idx], scale);
    out->y *= gEftGlowCfg2->pointY;
    out->w = 0x800000p-23f;
}


void EftGlow_GetShapeDir(EftPVec *out, s32 objId, s32 idx, f32 y) {
    Vec4_Copy(out, &gEftGlow->dir[idx]);
    out->y *= y;
}





void EftGlow_CalcFrame(Mtx44 *m, s32 objId, s32 kind) {
    EftPVec dir;
    EftPVec a;
    EftPVec rot;

    Mtx_StoreIdentity(m);
    if (kind != 5) {
        BtlCharApi_GetDir(objId, &dir);
        if (kind == 3) {
            dir.y += BtlCharApi_GetFallSpeed(objId) + (-0x800000p-23f);
        } else if (kind == 4) {
            dir.y += BtlCharApi_GetFallSpeed(objId) + 0x800000p-23f;
        }
        Vec3_Normalize(&dir, &dir);
        rot.x = Port_asinf(dir.y);
        Mtx_RotateX(m, m, rot.x);
        BtlCharApi_GetRot(objId, &rot);
        rot.y += 0xc90fdap-22f;
        if (rot.y > 0xc90fdap-22f) {
            rot.y -= 0xc90fdap-21f;
        }
        Mtx_RotateY(m, m, rot.y);
    } else {
        BtlCharApi_GetNodePos(objId, 0x2E, &a);
        BtlCharApi_GetNodePos(objId, 3, &dir);
        Vec3_Sub(&dir, &dir, &a);
        Vec3_Normalize(&dir, &dir);
        rot.x = Port_asinf(-dir.y);
        rot.y = Port_atan2f(dir.x, dir.z);
        Mtx_RotateX(m, m, rot.x);
        Mtx_RotateY(m, m, rot.y);
    }
}



void EftGlow_CalcDrift(EftPVec *out, s32 objId) {
    EftPVec a;
    EftPVec b;
    EftPVec d;
    f32 s = gEftGlowCfg2->driftBase + gEftGlowCfg2->driftRand * ((f32)Port_Rand() / 0xffffffp7f);

    BtlCharApi_GetNodePos(objId, 0x30, &a);
    a.w = 0x0p0f;
    BtlCharApi_GetNodePos(objId, 3, &b);
    b.w = 0x0p0f;
    Vec4_Sub(&d, &b, &a);
    Vec3_Normalize(&d, &d);
    Vec4_Scale(&d, &d, s);
    BtlCharApi_GetFrameMove(objId, out);
    Vec3_Scale(out, out, gEftGlowCfg2->moveScale);
    Vec4_Clamp(out, out, (-0x800000p-24f), 0x800000p-24f);
    Vec4_Add(out, out, &d);
    out->w = 0x0p0f;
}


s32 EftGlow_CalcPartFlags(EftPGlow *e, s32 pair, s32 odd) {
    s32 f = e->flags & 2;
    s32 tex = e->flags & 0x20;

    if (pair) {
        f |= 0x20;
    } else if (odd) {
        f |= 0x40;
    }
    if (e->kind == 3) {
        f |= 0x80;
    } else if (e->kind == 4) {
        f |= 0x100;
    }
    if (tex) {
        f |= 0x10;
    }
    return f;
}


f32 EftGlow_GetAlpha(EftPGlow *e, s32 flags, s32 idx) {
    f32 a;

    if (flags & 2) {
        if (flags & 0x20) {
            a = e->alphaB;
        } else {
            a = e->alphaA;
        }
    } else if (flags & 0x20) {
        a = e->color[idx].w;
    } else {
        a = e->colorA.w;
    }
    if (flags & 8) {
        a *= 0x8cccccp-23f;
    }
    return a;
}


f32 EftGlow_CalcLength(EftPGlowPart *p, s32 stage) {
    EftPGlowCfg2 * __ptr32 __uptr cfg = gEftGlowCfg2;
    f32 r = cfg->length[stage];
    f32 * __ptr32 __uptr mul = cfg->lengthMul;
    f32 * __ptr32 __uptr side = cfg->lengthSide;

    if (p->flags & 2) {
        r = cfg->trailLength;
        r *= cfg->trailLengthBy[p->pair][stage];
    } else if (p->flags & 0x20) {
        r *= side[2];
        if ((p->flags & 0x80) || (p->flags & 0x100)) {
            r *= gEftGlowCfg->nodeB[p->node].pairLength;
        } else {
            r *= gEftGlowCfg->node[p->node].pairLength;
        }
    } else {
        if (!(p->flags & 0x40)) {
            r *= side[0];
        }
        if ((p->flags & 0x80) || (p->flags & 0x100)) {
            r *= gEftGlowCfg->nodeB[p->node].length;
        } else {
            r *= gEftGlowCfg->node[p->node].length;
        }
    }
    if (p->flags & 0x10) {
        r *= mul[0];
    }
    if (p->flags & 8) {
        r *= mul[1];
    }
    return r;
}


f32 EftGlow_CalcWidth(EftPGlowPart *p, s32 stage) {
    EftPGlowCfg2 * __ptr32 __uptr cfg = gEftGlowCfg2;
    f32 r = cfg->width[stage];
    f32 * __ptr32 __uptr mul = cfg->widthMul;
    f32 * __ptr32 __uptr side = cfg->widthSide;

    if (p->flags & 2) {
        r = cfg->trailWidth;
        r *= cfg->trailWidthBy[p->pair][stage];
    } else if (p->flags & 0x20) {
        r *= side[2];
        if ((p->flags & 0x80) || (p->flags & 0x100)) {
            r *= gEftGlowCfg->nodeB[p->node].pairWidth;
        } else {
            r *= gEftGlowCfg->node[p->node].pairWidth;
        }
    } else {
        if (p->flags & 0x40) {
            r *= side[0];
        } else {
            r *= side[1];
        }
        if ((p->flags & 0x80) || (p->flags & 0x100)) {
            r *= gEftGlowCfg->nodeB[p->node].width;
        } else {
            r *= gEftGlowCfg->node[p->node].width;
        }
    }
    if (p->flags & 0x10) {
        r *= mul[0];
    }
    if (p->flags & 8) {
        r *= mul[1];
    }
    return r;
}


EftPGlowPart *EftGlow_AllocPart(void) {
    EftPGlowPart * __ptr32 __uptr p;

    if (gEftGlow->free != 0) {
        p = gEftGlow->free;
        gEftGlow->free = p->next;
    } else if (gEftGlow->used < 70) {
        p = &gEftGlow->parts[gEftGlow->used++];
    } else {
        return 0;
    }
    p->next = gEftGlow->active;
    gEftGlow->active = p;
    p->flags = 0;
    return p;
}






EftPGlowPart *EftGlow_SpawnPart(EftPGlow *e, s32 objId, f32 angle, EftPVec *scale, s32 odd, s32 pair) {
    EftPVec d;
    EftPGlowPart * __ptr32 __uptr p = EftGlow_AllocPart();
    s32 shape = gEftGlowCfg->node[e->node].shape;
    s32 idx = Port_Rand() % e->layers;
    EftPGlowKind * __ptr32 __uptr k;
    f32 alpha;
    f32 inv;

    if (p == 0) {
        return 0;
    }
    p->flags = EftGlow_CalcPartFlags(e, pair, odd);
    if (pair != 0) {
        p->pair = 1;
    } else {
        p->pair = 0;
    }
    if (p->flags & 2) {
        p->kind = 3;
    } else if (p->flags & 0x20) {
        p->kind = 2;
    } else if (p->flags & 0x40) {
        p->kind = 0;
    } else {
        p->kind = 1;
    }
    p->life = gEftGlowCfg2->lifeBase + gEftGlowCfg2->lifeRand * ((f32)Port_Rand() / 0xffffffp7f);
    if (p->flags & 8) {
        p->life = p->life * 0xe66666p-24f;
    }
    p->lifeMax = p->life;
    p->objId = objId;
    p->node = e->node;
    p->angle = angle;
    inv = 0x0p0f;
    Vec4_Set(&p->point, inv, inv, inv, inv);
    p->width = EftGlow_CalcWidth(p, 0);
    p->length = EftGlow_CalcLength(p, 0);
    p->dWidth = EftGlow_CalcWidth(p, 1) - p->width;
    p->dWidth = p->dWidth / (p->life * gEftGlowCfg2->stage);
    p->dLength = EftGlow_CalcLength(p, 1) - p->length;
    p->dLength = p->dLength / (p->life * gEftGlowCfg2->stage);
    if (p->flags & 0x10) {
        p->tex = Port_Rand() % e->texCount;
    }
    alpha = EftGlow_GetAlpha(e, p->flags, idx);
    k = &gEftGlowCfg2->kind[p->kind];
    p->dirY = k->dirY[0] + k->dirY[1] * ((f32)Port_Rand() / 0xffffffp7f);
    p->dist = k->dist[0] + k->dist[1] * ((f32)Port_Rand() / 0xffffffp7f);
    p->size = (k->size[0] + k->size[1] * ((f32)Port_Rand() / 0xffffffp7f)) * e->scale;
    p->widthScale = k->widthScale[0] + k->widthScale[1] * ((f32)Port_Rand() / 0xffffffp7f);
    p->taper = k->taper[0] + k->taper[1] * ((f32)Port_Rand() / 0xffffffp7f);
    p->offset.w = k->unk28[0] + k->unk28[1] * ((f32)Port_Rand() / 0xffffffp7f);
    p->offset.x = scale->x * k->offset[0];
    p->offset.y = scale->y * k->offset[1];
    p->offset.z = scale->z * k->offset[2];
    if (p->flags & 2) {
        if (p->flags & 0x20) {
            angle = 0x800000p-23f;
            p->layer = 1;
            Vec3_Scale(&p->color, &e->color[idx], angle);
            p->color.w = inv;
            Vec4_Sub(&d, &e->color[idx], &p->color);
            Vec3_Scale(&p->dColor, &d, angle / p->lifeMax);
            inv = angle / gEftGlowCfg->fadeIn;
            p->dColor.w = alpha * inv;
        } else {
            p->layer = 0;
            Vec4_Copy(&p->color, &e->colorA);
            p->color.w = inv;
            angle = 0x800000p-23f;
            Vec4_Sub(&d, &e->colorB, &p->color);
            Vec3_Scale(&p->dColor, &d, angle / p->lifeMax);
            inv = angle / gEftGlowCfg->fadeIn;
            p->dColor.w = alpha * inv;
        }
        p->offset.z = p->offset.z * ((f32)Port_Rand() / 0xffffffp7f * 0xc00000p-23f + 0x800000p-23f);
        p->shape = shape / 2 + Port_Rand() % 2;
    } else if (p->flags & 0x20) {
        p->layer = 1;
        Vec4_Copy(&p->color, &e->color[idx]);
        p->color.w = inv;
        {
            f32 z = inv;

            inv = 0x800000p-23f / gEftGlowCfg->fadeIn;
            Vec4_Set(&p->dColor, z, z, z, alpha * inv);
        }
        if ((u32)(e->kind - 3) < 2) {
            p->dist *= 0x999999p-25f;
            if (p->node == 0) {
                p->dist = p->dist * 0x800000p-24f;
            } else if (p->node == 1) {
                p->dist = p->dist * 0xa66666p-24f;
            } else if ((u8)(p->node - 3) < 2) {
                p->offset.z *= 0xa66666p-24f;
                p->dist *= 0x800000p-24f;
            }
        }
        p->dist += 0xccccccp-27f;
        p->size *= 0xa66666p-23f;
        p->shape = shape + Port_Rand() % 3;
    } else {
        p->layer = 0;
        angle = 0x800000p-23f;
        ({ __auto_type __r2l1 = ((f32)Port_Rand() / 0xffffffp7f * 0xccccccp-26f + angle); __auto_type __r2l2 = (&e->colorA); __auto_type __r2l3 = (&p->color); Vec3_Scale(__r2l3, __r2l2, __r2l1); });
        p->color.w = inv;
        inv = angle / p->lifeMax;
        Vec3_Sub(&p->dColor, &e->colorB, &p->color);
        Vec3_Scale(&p->dColor, &p->dColor, inv);
        inv = angle / gEftGlowCfg->fadeIn;
        p->dColor.w = alpha * inv;
        if ((u32)(e->kind - 3) < 2) {
            p->dirY *= 0xd99999p-23f;
            p->dist *= 0xe66666p-24f;
            if (p->node == 0) {
                p->dist = p->dist * 0x800000p-24f;
            } else if (p->node == 1) {
                p->dist = p->dist * 0xa66666p-24f;
            } else if ((u8)(p->node - 3) < 2) {
                p->offset.z *= 0xa66666p-24f;
                p->dist *= 0x800000p-24f;
            }
        } else if ((u8)(p->node - 3) < 2) {
            p->dist *= 0xb33333p-24f;
        }
        p->dist *= 0xd99999p-24f;
        p->size *= 0xccccccp-23f;
        p->shape = shape + Port_Rand() % 4;
    }
    if (p->shape >= 20) {
        p->shape = 19;
    }
    EftGlow_GetShapeDir(&p->dir, objId, p->shape, p->dirY);
    p->frame = 0;
    p->flipA = Port_Rand() % 2;
    p->flipB = Port_Rand() % 2;
    p->animTimer = Port_Rand() % (s32)gEftGlowCfg2->animFrames;
    return p;
}




typedef struct EftPGlowColorView {
                u8 pad[0x260];
                EftPVecU color[4];
} EftPGlowColorView;




void EftGlow_PairPart(EftPGlow *e, EftPGlowPart *p, EftPGlowPart *src) {
    s32 idx = Port_Rand() % e->layers;
    f32 s;

    p->flipA = src->flipA;
    p->shape = src->shape;
    p->life = src->life * 0xc00000p-23f;
    p->lifeMax = src->lifeMax * 0xc00000p-23f;
    p->dWidth = (EftGlow_CalcWidth(p, 1) - p->width) / (p->life * gEftGlowCfg2->stage);
    p->dLength = (EftGlow_CalcLength(p, 1) - p->length) / (p->life * gEftGlowCfg2->stage);
    p->dist = src->dist;
    p->dirY = src->dirY;
    Vec4_Copy(&p->dir, &src->dir);
    Vec4_Copy(&p->offset, &src->offset);
    s = e->scale * 0x800000p-21f;
    p->offset.x -= p->dir.x * s;
    p->offset.y -= p->dir.y * s;
    p->offset.z -= p->dir.z * s;
    p->dColor.x = ((((EftPGlowColorView * __ptr32 __uptr )(e))->color)[idx].x - p->color.x) / p->lifeMax;
    p->dColor.y = ((((EftPGlowColorView * __ptr32 __uptr )(e))->color)[idx].y - p->color.y) / p->lifeMax;
    p->dColor.z = ((((EftPGlowColorView * __ptr32 __uptr )(e))->color)[idx].z - p->color.z) / p->lifeMax;
}




void EftGlow_SpawnNext(EftPGlow *e, s32 objId) {
    EftPVec off;
    EftPVec v;
    s32 n = e->count;
    f32 angle;
    f32 step;
    EftPGlowPart * __ptr32 __uptr p;
    EftPGlowPart * __ptr32 __uptr q;
    s32 odd;
    s32 pair;
    s32 bit;
    s32 side;
    s32 armL = 3;
    s32 armR = 4;

    if (e->node == armL) {
        step = (-0xc80000p-19f);
        angle = (f32)n * step + (-0xa00000p-18f) + (f32)Port_Rand() / 0xffffffp7f * step;
        if (angle <= (-0xb40000p-16f)) {
            angle += 0xb40000p-15f;
        }
    } else if (e->node == armR) {
        step = 0xc80000p-19f;
        angle = (f32)n * step + 0xa00000p-18f + (f32)Port_Rand() / 0xffffffp7f * step;
        if (angle >= 0xb40000p-16f) {
            angle -= 0xb40000p-15f;
        }
    } else if (e->node == 3 || e->node == 6 || e->node == 8) {
        step = (-0x8c0000p-18f);
        angle = (f32)n * step + (-0xa00000p-19f) + (f32)Port_Rand() / 0xffffffp7f * step;
        if (angle <= (-0xb40000p-16f)) {
            angle += 0xb40000p-15f;
        }
    } else if (e->node == 4 || e->node == 7 || e->node == 9) {
        step = 0x8c0000p-18f;
        angle = (f32)n * step + 0xa00000p-19f + (f32)Port_Rand() / 0xffffffp7f * step;
        if (angle >= 0xb40000p-16f) {
            angle -= 0xb40000p-15f;
        }
    } else {
        step = 0xc80000p-19f;
        angle = (f32)n * step + (-0xc80000p-19f) + (f32)Port_Rand() / 0xffffffp7f * step;
        if (n >= 2) {
            angle += 0x820000p-16f;
        }
        if (angle >= 0xb40000p-16f) {
            angle -= 0xb40000p-15f;
        }
    }
    Vec3_Set(&v, 0x0p0f, 0x800000p-23f, 0x999999p-25f);
    Vec3_Normalize(&v, &v);
    Vec3_Scale(&off, &e->offset, e->scale);
    off.w = 0x800000p-23f;
    bit = 1 << e->node;
    if (e->nodeMask & bit) {
        e->nodeMask &= ~bit;
        odd = 1;
    } else {
        e->nodeMask |= bit;
        odd = 0;
    }
    side = 0;
    if (!(e->flags & 2)) {
        side = odd;
    }
    p = EftGlow_SpawnPart(e, objId, angle, &off, side, 0);
    if (p == 0) {
        return;
    }
    pair = 0;
    if (e->live < 0x41) {
        if (e->flags & 2) {
            pair = 1;
        } else if (!(e->flags & 8)) {
            if (e->count < 3) {
                if (!(Port_Rand() & 1)) {
                    pair = 1;
                }
            } else {
                pair = 1;
            }
        } else {
            pair = Port_Rand() % 5 == 0;
        }
        if (pair) {
            q = EftGlow_SpawnPart(e, objId, angle, &off, 0, 1);
            if (q != 0) {
                e->flags |= 8;
                if (e->flags & 2) {
                    EftGlow_PairPart(e, q, p);
                }
            }
        }
    }
    e->count++;
    if (e->count >= 4) {
        e->count = 0;
        if (e->flags & 2) {
            e->node--;
            if (e->node < 0) {
                e->node = 7;
            }
        } else {
            e->flags &= ~8;
            e->node++;
            if (e->node >= 10) {
                e->node = 0;
                e->offset.x = gEftGlowCfg->offX * ((f32)Port_Rand() / 0xffffffp7f - (f32)Port_Rand() / 0xffffffp7f);
                e->offset.y = gEftGlowCfg->offY * ((f32)Port_Rand() / 0xffffffp7f - (f32)Port_Rand() / 0xffffffp7f);
            }
        }
    }
}


void EftGlow_Begin(EftPGlow *e, s32 *arg) {
    Mtx44 m;
    s32 i;
    s32 j;

    e->flags = 1;
    e->kind = BtlCharApi_GetActionFxKind(arg[0]);
    e->step = 0;
    e->objId = arg[0];
    e->alphaA = 0xc0c0c0p-26f;
    e->alphaB = 0x808080p-26f;
    e->count = 0;
    for (j = 0; j < 10; j++) {
        BtlCharApi_GetNodePos(arg[0], gEftGlowCfg->node[j].node, &e->nodePos[j]);
    }
    e->offset.x = gEftGlowCfg->offX * ((f32)Port_Rand() / 0xffffffp7f - (f32)Port_Rand() / 0xffffffp7f);
    e->offset.y = gEftGlowCfg->offY * ((f32)Port_Rand() / 0xffffffp7f - (f32)Port_Rand() / 0xffffffp7f);
    e->offset.z = gEftGlowCfg->offZ;
    EftGlow_CalcFrame(&m, arg[0], e->kind);
    for (i = 4; i >= 0; i--) {
        Mtx_Copy(&e->frame[i], &m);
    }
    e->fade = 1;
    e->fadeTime = gEftGlowCfg->fadeIn;
    e->alpha = 0x0p0f;
    e->live = 0;
    e->scale = BtlCharApi_GetHeight(arg[0]) / 0x9accccp-19f;
}


void EftGlow_UpdateFrames(EftPGlow *e, s32 objId) {
    s32 i;

    if (e->flags & 2) {
        for (i = 4; i > 0; i--) {
            Mtx_Copy(&e->frame[i], &e->frame[i - 1]);
        }
    } else {
        EftGlow_CalcFrame(&e->frame[0], objId, e->kind);
        for (i = 4; i > 0; i--) {
            Mtx_Copy(&e->frame[i], &e->frame[i - 1]);
        }
    }
}


void EftGlow_Emit(EftPGlow *e, s32 objId) {
    s32 n;
    s32 i;

    if (e->live < 0x41) {
        n = 14;
        if (e->live + n >= 0x42) {
            n = 0x41 - e->live;
        }
        while (n > 0) {
            EftGlow_SpawnNext(e, objId);
            n--;
        }
    }
}


void EftGlow_Step(EftPGlow *e, s32 objId) {
    s32 i;
    f32 step;

    if (!(e->flags & 2)) {
        EftAura_IsVisible(objId);
    }
    for (i = 0; i < 10; i++) {
        BtlCharApi_GetNodePos(objId, gEftGlowCfg->node[i].node, &e->nodePos[i]);
    }
    EftGlow_UpdateFrames(e, objId);
    EftGlow_Emit(e, objId);
    if (e->fade != 0) {
        if (e->fade == 1) {
            step = 0x800000p-23f / gEftGlowCfg->fadeIn;
            e->alpha += step;
            if (e->alpha >= 0x800000p-23f) {
                e->alpha = 0x800000p-23f;
                e->fade = 0;
            }
        } else {
            step = 0x800000p-23f / gEftGlowCfg->fadeOut;
            e->alpha -= step;
            if (e->alpha <= 0x0p0f) {
                e->alpha = 0x0p0f;
                e->flags |= 4;
                e->fade = 0;
            }
        }
    }
}


void EftGlow_FreeParts(s32 objId) {
    EftPGlowPart * __ptr32 __uptr * __ptr32 __uptr link = &gEftGlow->active;
    EftPGlowPart * __ptr32 __uptr p;

    while (*link != 0) {
        p = *link;
        if (p->objId != objId) {
            link = &p->next;
        } else {
            *link = p->next;
            p->next = gEftGlow->free;
            gEftGlow->free = p;
        }
    }
}


void EftGlow_StepParts(EftPGlow *e, s32 objId) {
    Mtx44 rot;
    Mtx44 frame;
    EftPVec a;
    EftPVec b;
    EftPVec drift;
    EftPVec c;
    EftPGlowPart * __ptr32 __uptr * __ptr32 __uptr link;
    EftPGlowPart * __ptr32 __uptr p;

    e->live = 0;
    EftGlow_CalcDrift(&drift, objId);
    link = &gEftGlow->active;
    while (*link != 0) {
        p = *link;
        if (p->objId == objId) {
            if (!(p->life > 0x0p0f)) {
                *link = p->next;
                p->next = gEftGlow->free;
                gEftGlow->free = p;
            } else {
        Mtx_Copy(&frame, &e->frame[p->frame]);
        p->frame++;
        if (p->frame >= 5) {
            p->frame = 4;
        }
        Mtx_MulVec4(&a, &frame, &p->offset);
        Vec4_Add(&p->pos, &e->nodePos[p->node], &a);
        EftGlow_GetShapePoint(&p->point, objId, p->shape, e->scale * p->dist);
        EftGlow_GetShapeDir(&p->dir, objId, p->shape, p->dirY);
        Mtx_StoreIdentity(&rot);
        Mtx_RotateZ(&rot, &rot, p->angle * 0xc90fdap-22f / 0xb40000p-16f);
        Mtx_MulVec4(&b, &rot, &p->point);
        Mtx_MulVec4(&p->dir, &rot, &p->dir);
        Mtx_MulVec4(&b, &frame, &b);
        Vec4_Add(&p->pos, &p->pos, &b);
        p->pos.w = 0x800000p-23f;
        Mtx_MulVec4(&p->worldDir, &frame, &p->dir);
        if (!(p->flags & 2)) {
            Vec4_Add(&p->worldDir, &p->worldDir, &drift);
            Vec3_Normalize(&p->worldDir, &p->worldDir);
        }
        p->width += p->dWidth;
        p->length += p->dLength;
        if (p->width < 0x0p0f) {
            p->width = 0x0p0f;
        }
        if (p->length < 0x0p0f) {
            p->length = 0x0p0f;
        }
        if (!(p->flags & 4)) {
            if (gEftGlowCfg2->stage < 0x800000p-23f - p->life / p->lifeMax) {
                p->dWidth = (EftGlow_CalcWidth(p, 2) - p->width) / p->life;
                p->dLength = (EftGlow_CalcLength(p, 2) - p->length) / p->life;
                p->flags |= 4;
            }
        }
        if (!(p->lifeMax - p->life < gEftGlowCfg->fadeIn)) {
            if (p->life <= gEftGlowCfg->fadeOut) {
                if (!(p->flags & 1)) {
                    f32 inv = 0x800000p-23f / (p->life + 0x800000p-23f);
                    f32 d = p->color.w - e->colorB.w;

                    p->flags |= 1;
                    p->dColor.w = -d * inv;
                }
            } else {
                p->dColor.w = 0x0p0f;
            }
        }
        Vec4_Add(&p->color, &p->color, &p->dColor);
        Vec4_Clamp(&p->color, &p->color, 0x0p0f, 0x800000p-23f);
        if (p->flags & 2) {
            f32 t = p->life / p->lifeMax;

            Vec3_Scale(&c, &p->dir, gEftGlowCfg2->trailPush * (t * (t * t * t) * (p->offset.w * e->scale)));
            Vec4_Add(&p->offset, &p->offset, &c);
        }
        p->animTimer++;
        if (p->animTimer >= gEftGlowCfg2->animFrames) {
            p->animTimer = 0;
            p->flipB++;
            if (p->flipB >= 2) {
                p->flipB = 0;
            }
        }
        link = &p->next;
        p->life -= 0x800000p-23f;
        e->live++;
            }
        } else {
            link = &p->next;
        }
    }
}



void EftGlow_MakeFacingMtx(Mtx44 *m, EftPVec *dir, EftPVec *pos) {
    EftPVec x;
    EftPVec y;
    EftPVec z;
    EftPVec cam;
    EftPVec t;
    f32 d;
    f32 s = 0x0p0f;

    cam.x = gBtlCamView->view.m[0][2];
    cam.y = gBtlCamView->view.m[1][2];
    cam.z = gBtlCamView->view.m[2][2];
    cam.w = 0x800000p-23f;
    d = Vec3_Dot(&cam, dir);
    if (d < s) {
        s = -d * 0xccccccp-25f;
        Vec3_Set(&t, -cam.x, -cam.y, -cam.z);
    } else {
        s = d * 0xccccccp-25f;
        Vec3_Set(&t, cam.x, cam.y, cam.z);
    }
    Vec4_Sub(&t, dir, &t);
    Vec3_Normalize(&t, &t);
    Vec4_Scale(&t, &t, s);
    Vec4_Add(&z, dir, &t);
    Vec3_Normalize(&z, &z);
    Vec3_Cross(&x, &cam, &z);
    Vec3_Normalize(&x, &x);
    Vec3_Cross(&y, &z, &x);
    Vec3_Normalize(&y, &y);
    Mtx_StoreIdentity(m);
    m->m[0][0] = x.x;
    m->m[1][0] = y.x;
    m->m[2][0] = z.x;
    m->m[0][1] = x.y;
    m->m[1][1] = y.y;
    m->m[2][1] = z.y;
    m->m[0][2] = x.z;
    m->m[1][2] = y.z;
    m->m[2][2] = z.z;
    m->m[3][0] = pos->x;
    m->m[3][1] = pos->y;
    m->m[3][2] = pos->z;
}







void EftGlow_DrawParts(EftPGlow *e, s32 objId, f32 alpha) {
    Mtx44 m;
    EftPVec * __ptr32 __uptr vtx[2];
    EftPVec * __ptr32 __uptr uvA[4];
    EftPVec * __ptr32 __uptr uvB[2];
    EftPVec uv[4];
    EftPVec w;
    EftPVec v;
    EftPScr scr[4];
    s32 col[3];
    EftPGlowPart * __ptr32 __uptr * __ptr32 __uptr link;
    EftPGlowPart * __ptr32 __uptr p;
    EftPQuadPkt * __ptr32 __uptr pkt;
    u64 * __ptr32 __uptr pairTex;
    s32 clip;
    s32 i;
    s32 z;
    f32 sx;
    f32 sz;
    f32 a;
    f32 q;

    vtx[0] = gEftGlowCfg->vtx[0];
    vtx[1] = gEftGlowCfg->vtx[1];
    uvA[0] = gEftGlowCfg->uvA0;
    uvA[1] = gEftGlowCfg->uvA1;
    uvA[2] = gEftGlowCfg->uvA2;
    uvA[3] = gEftGlowCfg->uvA3;
    uvB[0] = gEftGlowCfg->uvB[0];
    uvB[1] = gEftGlowCfg->uvB[1];
    pairTex = &gEftGlow->pairTex;
    link = &gEftGlow->active;
    while (*link != 0) {
        p = *link;
        if (p->objId != objId) {
            goto next;
        }
        clip = 0;
        if (p->flags & 2) {
            clip = 1;
        }
        if (clip) {
            goto next;
        }
        extern int wristGlow702(int);
        int frame=wristGlow702(objId);
        float size=p->size;
        EftPVec pivot=p->pos;
        if(frame){
          EftPVec hand,tip,chest;
          BtlCharApi_GetNodePos(objId,35,&hand);
          BtlCharApi_GetNodePos(objId,39,&tip);
          BtlCharApi_GetNodePos(objId,46,&chest);
          float factor=.068f+.073f*(frame<24?frame/24.f:1.f);
          pivot.x=tip.x+.26f*(tip.x-hand.x)+(pivot.x-chest.x)*factor;
          pivot.y=tip.y+.26f*(tip.y-hand.y)+(pivot.y-chest.y+6)*factor;
          pivot.z=tip.z+.26f*(tip.z-hand.z)+(pivot.z-chest.z)*factor;
          size*=factor;
        }
        EftGlow_MakeFacingMtx(&m, &p->worldDir, &pivot);
        sx = size * p->width * p->widthScale;
        sz = size * p->length;
        for (i = 0; i < 4; i++) {
            v.x = vtx[p->pair][i].x * sx;
            v.y = vtx[p->pair][i].y * size;
            v.z = vtx[p->pair][i].z * sz;
            v.w = 0x800000p-23f;
            if (i >= 2) {
                v.z *= p->taper;
            }
            Mtx_MulVec4(&w, &m, &v);
            Vu0Cur_ProjectPoint(&scr[i], &w);
            if ((u32)scr[i].x > 0xFFF0) {
                clip = 1;
                break;
            }
            if ((u32)scr[i].y > 0xFFF0) {
                clip = 1;
                break;
            }
            if (scr[i].z < 0) {
                clip = 1;
                break;
            }
            q = 0x800000p-23f / (f32)scr[i].w;
            if (p->flags & 0x20) {
                Vec4_Scale(&uv[i], &uvB[p->flipA][i], q);
            } else {
                Vec4_Scale(&uv[i], &uvA[p->flipB * 2 + p->flipA][i], q);
            }
        }
        if (clip) {
            goto next;
        }
        col[0] = p->color.x * 0xff0000p-16f;
        col[1] = p->color.y * 0xff0000p-16f;
        col[2] = p->color.z * 0xff0000p-16f;
        a = p->color.w * 255.0f * e->alpha * alpha;
    extern int flight6127(int),purple6127(int);
    int n=flight6127(objId);
    if(n>=0)a*=n<120?(col[2]>105?.092f:.176f):n<192||n>=215?0.f:.33f;
    if(purple6127(objId)){col[0]=176;col[1]=24;col[2]=245;}
        pkt = (EftPQuadPkt * __ptr32 __uptr )gOtCur;
        gOtCur = (u32 * __ptr32 __uptr )(pkt + 1);
        if (pkt == 0) {
            return;
        }
        pkt->prim = 0x5C;
        pkt->tag = 0x20000008;
        pkt->vif0 = 0x10000000;
        pkt->vif1 = 0x50000008;
        pkt->gif0 = 0xE400000000008001;
        pkt->gif1 = 0x42142142142160;
        pkt->next = 0;
        pkt->v[0].rgba[0] = col[0];
        pkt->v[0].rgba[1] = col[1];
        pkt->v[0].rgba[2] = col[2];
        pkt->v[0].rgba[3] = a;
        pkt->v[0].q = uv[0].z;
        pkt->v[1].rgba[0] = col[0];
        pkt->v[1].rgba[1] = col[1];
        pkt->v[1].rgba[2] = col[2];
        pkt->v[1].rgba[3] = a;
        pkt->v[1].q = uv[1].z;
        pkt->v[2].rgba[0] = col[0];
        pkt->v[2].rgba[1] = col[1];
        pkt->v[2].rgba[2] = col[2];
        pkt->v[2].rgba[3] = a;
        pkt->v[2].q = uv[2].z;
        pkt->v[3].rgba[0] = col[0];
        pkt->v[3].rgba[1] = col[1];
        pkt->v[3].rgba[2] = col[2];
        pkt->v[3].rgba[3] = a;
        pkt->v[3].q = uv[3].z;
        pkt->v[0].s = uv[0].x;
        pkt->v[0].t = uv[0].y;
        pkt->v[1].s = uv[1].x;
        pkt->v[1].t = uv[1].y;
        pkt->v[2].s = uv[2].x;
        pkt->v[2].t = uv[2].y;
        pkt->v[3].s = uv[3].x;
        pkt->v[3].t = uv[3].y;
        pkt->v[0].xyz.x = scr[0].x;
        pkt->v[0].xyz.y = scr[0].y;
        pkt->v[0].xyz.z = scr[0].z;
        pkt->v[0].xyz.f = 0xFF;
        pkt->v[1].xyz.x = scr[1].x;
        pkt->v[1].xyz.y = scr[1].y;
        pkt->v[1].xyz.z = scr[1].z;
        pkt->v[1].xyz.f = 0xFF;
        pkt->v[2].xyz.x = scr[2].x;
        pkt->v[2].xyz.y = scr[2].y;
        pkt->v[2].xyz.z = scr[2].z;
        pkt->v[2].xyz.f = 0xFF;
        pkt->v[3].xyz.x = scr[3].x;
        pkt->v[3].xyz.y = scr[3].y;
        pkt->v[3].xyz.z = scr[3].z;
        pkt->v[3].xyz.f = 0xFF;
        if (p->flags & 0x20) {
            pkt->tex0 = *pairTex;
        } else if (e->flags & 0x20) {
            pkt->tex0 = e->tex[1 + p->tex];
        } else {
            pkt->tex0 = e->tex[0];
        }
        z = (scr[0].z + scr[1].z + scr[2].z + scr[3].z) >> 10;
        if (BtlCharApi_IsCircleDash(p->objId)) {
            EftPOt_Add((OtPrim * __ptr32 __uptr )pkt, z, 1);
        } else if (BtlScene_GetStageFlag()) {
            EftPOt_Add((OtPrim * __ptr32 __uptr )pkt, z, 1);
        } else {
            EftPOt_Add((OtPrim * __ptr32 __uptr )pkt, z, p->layer);
        }
    next:
        link = &p->next;
    }
}
