# 1 "/tmp/bt3-regresiones-ea69fb99-v2/port/build/gen/src/src/battle/eft_ae.c"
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
# 1 "/tmp/bt3-regresiones-ea69fb99-v2/port/build/gen/src/src/battle/eft_ae.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/tmp/bt3-regresiones-ea69fb99-v2/port/build/gen/src/src/battle/eft_ae.c" 2
# 1 "include/battle/eft_owner.h" 1
# 3 "/tmp/bt3-regresiones-ea69fb99-v2/port/build/gen/src/src/battle/eft_ae.c" 2
# 1 "include/battle/eft_ae.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/eft_ae.h" 2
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
# 6 "include/battle/eft_ae.h" 2
# 23 "include/battle/eft_ae.h"
struct BtlTask;
struct BtlTaskList;


typedef struct BtlTaskCls {
               void (* __ptr32 __uptr update)(struct BtlTask *task);
               void (* __ptr32 __uptr init)(struct BtlTask *task, void *arg);
               void (* __ptr32 __uptr term)(struct BtlTask *task);
               void (* __ptr32 __uptr postUpdate)(struct BtlTask *task);
               void (* __ptr32 __uptr reset)(struct BtlTask *task);
               void (* __ptr32 __uptr draw)(struct BtlTask *task);
} BtlTaskCls;







typedef struct BtlTaskBits {
    u8 dead : 1;
    u8 updated : 1;
    s8 rest : 6;
} BtlTaskBits;



typedef struct BtlTask {
               u8 bits;
               u8 chr;
               u16 index;
               u32 tag;
               s16 unk8;
               u8 unkA;
               u8 unkB;
               s32 unkC;
               Vec4 pos;
               struct BtlTaskList * __ptr32 __uptr list;
               struct BtlTaskList * __ptr32 __uptr child;
               BtlTaskCls * __ptr32 __uptr cls;
               struct BtlTask * __ptr32 __uptr prev;
               struct BtlTask * __ptr32 __uptr next;
               struct BtlTask * __ptr32 __uptr nextFree;
               void * __ptr32 __uptr work;
               s32 unk3C;
} BtlTask;

typedef struct BtlTaskList {
               BtlTask * __ptr32 __uptr parent;
               BtlTask * __ptr32 __uptr head;
               BtlTask * __ptr32 __uptr tail;
               BtlTask * __ptr32 __uptr free;
               BtlTask * __ptr32 __uptr tasks;
               void * __ptr32 __uptr work;
} BtlTaskList;




typedef struct EftAeImage {
               u8 unk0[0x10];
               s32 imageBlocks;
               s32 clutBlocks;
               u8 unk18[0x18];
               u64 tex0;
               u8 unk38[8];
} EftAeImage;


typedef struct EftAeTex {
              u64 tex0;
              EftAeImage * __ptr32 __uptr image;
              s32 unkC;
} EftAeTex;

typedef struct EftAeTexSet4 {
               EftAeTex tex[4];
               s32 count;
} EftAeTexSet4;

typedef struct EftAeTexSet8 {
               EftAeTex tex[8];
               s32 count;
} EftAeTexSet8;

typedef struct EftAeTexSet16 {
                EftAeTex tex[16];
                s32 count;
} EftAeTexSet16;

typedef struct EftAeTexSet32 {
                EftAeTex tex[32];
                s32 count;
                u32 kept;
} EftAeTexSet32;


typedef struct EftAeTexPack {
               s32 count;
               s32 unk4[3];
               EftAeImage * __ptr32 __uptr images;
} EftAeTexPack;


typedef struct EftAeVramEntry {
              EftAeTex * __ptr32 __uptr tex;
              s32 imageBlock;
              s32 clutBlock;
              s32 flags;
} EftAeVramEntry;


typedef struct EftAeVram {
# 144 "include/battle/eft_ae.h"
                EftAeVramEntry entry[512];
                u32 count;
                s32 imageNext;
                s32 clutNext;
} EftAeVram;




typedef struct EftSprKey {
               Vec4 pos;
               Vec4 rot;
               Vec4 scale;
               u8 color[4];
               s32 frame;
               s32 unk38[2];
} EftSprKey;
# 174 "include/battle/eft_ae.h"
typedef struct EftSprLayerDef {
               u8 tex;
               u8 unk1;
               u8 otLayer;
               u8 speed;
               u8 keyCount;
               u8 loopEndKey;
               u8 loopStartKey;
               s8 loopCount;
               s16 length;
               s16 jitterPeriod;
               s8 grid;
               s8 blinkOn;
               s8 blinkOff;
               s8 gridStep;
               u32 flags;
               EftSprKey * __ptr32 __uptr keys;
               s32 fade;
               s16 jitterX;
               s16 jitterY;
} EftSprLayerDef;

typedef struct EftSprPack {
               u32 magic;
               u8 layerCount;
               u8 loop;
               u8 unk6[2];
               s32 keysOfs;
               u8 unkC[0x14];
               EftSprLayerDef layer[1];
} EftSprPack;


typedef struct EftSprLayer {
               f32 loopStart;
               f32 frame;
               f32 time;
               f32 lastFrame;
               f32 fadeLen;
               f32 fadeLeft;
               f32 speed;
               s32 loops;
               s32 rand1;
               s32 rand2;
               s32 flags;
               f32 alpha;
               Vec4 rot;
               Vec4 spin;
               EftSprLayerDef * __ptr32 __uptr def;
               s32 unk54[3];
} EftSprLayer;


typedef struct EftSprSlot {
                EftSprLayer layer[16];
                s32 used;
                s32 flag;
                s32 unk608[2];
} EftSprSlot;
# 241 "include/battle/eft_ae.h"
typedef struct EftSprAnim {
               EftSprPack * __ptr32 __uptr pack;
               EftAeTexSet32 * __ptr32 __uptr tex;
               EftSprSlot * __ptr32 __uptr slot;
               s32 drawFlags;
               Vec4 pos;
               Vec4 dir;
               Vec4 scale;
               Vec4 color;
} EftSprAnim;
# 4 "/tmp/bt3-regresiones-ea69fb99-v2/port/build/gen/src/src/battle/eft_ae.c" 2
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
# 5 "/tmp/bt3-regresiones-ea69fb99-v2/port/build/gen/src/src/battle/eft_ae.c" 2

# 1 "include/battle/eft_det_b.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/eft_det_b.h" 2
# 32 "include/battle/eft_det_b.h"
typedef struct StgColVec {
              f32 x;
              f32 y;
              f32 z;
              f32 w;
} __attribute__((aligned(16))) StgColVec;


typedef struct StgColBox {
               f32 min[3];
               f32 max[3];
} StgColBox;


typedef struct StgColSphere {
               StgColVec pos;
               f32 radius;
               f32 radiusSq;
               f32 unk18[2];
} StgColSphere;


typedef struct StgColSeg {
               StgColVec a;
               StgColVec b;
} StgColSeg;


typedef struct StgColRay {
               StgColVec origin;
               StgColVec dir;
} StgColRay;


typedef struct StgColSweep {
               StgColVec a;
               StgColVec b;
               f32 radius;
               f32 unk24[3];
} StgColSweep;


typedef struct StgColPoly {
               s32 flags;
               s32 unk4;
               s32 unk8[2];
               StgColVec nrm;
} StgColPoly;
# 92 "include/battle/eft_det_b.h"
typedef struct StgColTri {
               StgColVec v[3];
               StgColVec nrm;
} StgColTri;


typedef struct StgColNode {
               u8 unk0[0x18];
               s32 poly;
} StgColNode;


typedef struct StgColRec {
              s32 broken;
              s32 obj;
              void * __ptr32 __uptr mesh;
              s32 unkC;
} StgColRec;


typedef struct StgColZone {
               s32 mark;
               void * __ptr32 __uptr mesh;
               s32 nearCount;
               s32 * __ptr32 __uptr near;
               s32 unk10;
               s32 recCount;
               StgColRec * __ptr32 __uptr recs;
               s32 unk1C;
               StgColVec center;
               StgColVec half;
} StgColZone;


typedef struct StgColObj {
               s32 state;
               u8 unk4[0x4C];
} StgColObj;


typedef struct StgColStage {
               u8 unk0[0x3C];
               StgColZone * __ptr32 __uptr zones;
               void * __ptr32 __uptr bounds;
               u32 objCount;
               StgColObj * __ptr32 __uptr objs;
} StgColStage;


typedef struct StgColResult {
               s32 hit;
               s32 ground;
               s32 rec;
               s32 obj;
               u64 recMask;
               u64 objMask;
} StgColResult;

typedef s32 (* __ptr32 __uptr StgColCb)(StgColNode *node, void *ctx);


typedef struct StgColSweepCtx {
               StgColSweep seg;
               StgColSphere sphere;
               StgColVec delta;
               StgColVec dir;
               f32 length;
               f32 unk74[3];
               f32 dist;
               f32 unk84[3];
               StgColVec pos;
               StgColTri tri;
               s32 hit;
} StgColSweepCtx;


typedef struct StgColPushCtx {
               s32 hit;
               StgColSphere sphere;
               StgColBox box;
               StgColPoly poly;
} StgColPushCtx;


typedef struct StgColTriList {
               u32 count;
               StgColTri tris[0x40];
} StgColTriList;


typedef struct StgColCtx {
               StgColSphere sphere;
               StgColSeg seg;
               StgColBox box;
               StgColRay ray;
               f32 dist;
               f32 unk84[3];
               StgColVec pos;
               StgColPoly poly;
               StgColTriList * __ptr32 __uptr list;
               s32 obj;
               s32 hit;
} StgColCtx;


typedef struct StgColHit {
               s32 hit;
               StgColVec pos;
               StgColPoly poly;
               s32 obj;
} StgColHit;


typedef struct StgShadowCtx {
               s32 max;
               s32 count;
               StgColTri * __ptr32 __uptr buf;
               StgColVec pt;
               f32 groundY;
               f32 bottomY;
               StgColBox probe;
               StgColBox box;
} StgShadowCtx;


typedef struct StgShadowOut {
              f32 alpha;
              s32 count;
} StgShadowOut;


typedef struct StgColBody {
               u8 unk0[0x50];
               StgColSphere * __ptr32 __uptr cur;
               StgColSphere * __ptr32 __uptr prev;
               u8 unk58[8];
               StgColVec push;
               u8 unk70[0x44];
               f32 radius;
               f32 curRadius;
               s32 teleported;
} StgColBody;


typedef struct StgColPose {
               StgColVec pos;
               u8 unk10[0xC4];
               s32 zone;
} StgColPose;


typedef struct StgColObjWork {
                  u8 unk0[0x18020];
                  s32 flags;
                  u8 unk18024[0x3C];
                  StgColPoly contact;
} StgColObjWork;
# 259 "include/battle/eft_det_b.h"
typedef struct StgColFighter {
                 u8 unk0[0x10];
                 s32 objId;
                 u8 unk14[0x950 - 0x14];
                 StgColPose pose;
                 u8 unkA30[0xF50 - 0xA30];
                 StgColBody body;
                 u8 unk1010[0x1660 - 0x1010];
                 StgColObjWork * __ptr32 __uptr work;
} StgColFighter;




typedef struct StgNavNode {
               struct StgNavPoint { f32 v[4]; } pos;
               s32 flags;
               s32 obj;
               s32 unk18[2];
               s16 link[8];
} StgNavNode;






typedef struct StgNavData {
               s32 version;
               s32 count;
               s32 unk8;
               StgNavNode * __ptr32 __uptr nodes;
} StgNavData;


typedef struct StgNavEntry {
              s32 node;
              struct StgNavEntry * __ptr32 __uptr from;
              s32 steps;
} StgNavEntry;


typedef struct StgNav {
               StgNavData * __ptr32 __uptr data;
               s32 ready;
               s32 stage;
               StgNavEntry * __ptr32 __uptr open;
               StgNavEntry * __ptr32 __uptr closed;
} StgNav;


typedef struct StgNavPoint StgNavPoint;

typedef struct StgNavPath {
                StgNavPoint pts[16];
                s32 count;
} StgNavPath;



typedef struct DetAiSeqEntry {
              u32 id;
              s8 arg;
} DetAiSeqEntry;


typedef struct DetAiSeq {
               s32 flags;
               s32 depth;
               s32 phase;
               s32 stepCount;
               s32 step;
               DetAiSeqEntry stack[8];
               u8 unk54[0x1C];
               s32 skip;
               u8 unk74[0x24];
} DetAiSeq;


typedef struct DetAiPlan {
               u8 unk0[0xA4];
               s32 timerA4;
} DetAiPlan;


typedef struct DetAiWork {
                s32 objId;
                s32 type;
                s32 level;
                u8 unkC[0x1C];
                DetAiSeq seq;
                u8 unkC0[0x120];
                s32 pathCount;
                u8 unk1E4[0x104];
                u8 plan[0xA4];
                s32 planTimerA4;
} DetAiWork;


typedef struct DetAiRule {
               u8 unk0[4];
               u8 unk4[4];
               u8 unk8[4];
               u8 unkC[8];
               u8 act[4];
               u8 arg[4];
} DetAiRule;

void BtlAiSeq_Reset(DetAiSeq *seq);
void BtlAiSeq_PushRule(DetAiWork *ai, DetAiRule *rule);

extern StgColHit gStgColHit;
extern StgColCtx gStgColCtx;
extern StgShadowOut gStgShadow;
extern StgNav * __ptr32 __uptr gStgNav;


void StgCol_SetModeAll(void);
void StgCol_SetModeObjects(void);
s32 StgCol_QueryZone(StgColResult *res, StgColZone *zone, StgColBox *box, void *ctx, StgColCb cb);
s32 StgCol_FirstBit(u64 mask);
s32 StgCol_SweepCb(StgColNode *node, StgColSweepCtx *ctx);
s32 StgCol_TraceSphere(s32 zoneIdx, StgColSweep *seg, StgColVec *hitPos, f32 *frac, StgColTri *tri);
s32 StgCol_SplitStep(StgColVec *out, StgColVec *delta, f32 radius, f32 dist);
void StgCol_StepSphere(StgColSphere *sphere, StgColBox *box, StgColVec *step);
void StgCol_PushSphere(StgColSphere *sphere, StgColBox *box, StgColVec *point);
s32 StgCol_PushCb(StgColNode *node, StgColPushCtx *ctx);
s32 StgCol_MoveFighter(StgColFighter *obj, StgColPushCtx *ctx, s32 zoneIdx, s32 steps, StgColVec *step,
                       StgColVec *delta, s32 crossZones, s32 keepSphere);
void StgCol_UpdateFighter(StgColFighter *obj, s32 keepSphere, s32 grow);
void StgCol_FighterBreakObj(StgColFighter *obj, s32 idx, StgColVec *hitPos);
s32 StgCol_SegCb(StgColNode *node, StgColCtx *ctx);
s32 StgCol_CollectCb(StgColNode *node, StgColCtx *ctx);
void StgCol_InitSegCtx(StgColCtx *ctx, StgColSeg *seg);
void StgCol_InitSphereCtx(StgColCtx *ctx, StgColSphere *sphere, StgColTriList *list);
void StgCol_GetZoneBox(StgColBox *box, s32 zoneIdx);
void StgCol_ClipSegToZone(StgColBox *out, s32 cur, s32 from, s32 to, StgColCtx *ctx, StgColBox *zoneBox,
                          StgColVec *entry);
void StgCol_TraceZone(s32 cur, s32 from, s32 to, StgColCtx *ctx);
void StgCol_CollectZone(s32 zoneIdx, StgColCtx *ctx);
s32 StgCol_TraceSegment(StgColSeg *seg);
s32 StgCol_GetHitPos(StgColVec *out);
StgColHit *StgCol_GetHit(void);
s32 StgCol_CollectSphere(StgColSphere *sphere, StgColTriList *list);
void StgShadow_InitCtx(StgShadowCtx *ctx, StgColBox *box, s32 max, StgColTri *buf);
s32 StgShadow_ProbeTri(StgColVec *pt, StgColTri *tri, f32 *y);
s32 StgShadow_AddTri(StgShadowCtx *ctx, StgColTri *tri, s32 flags);
s32 StgShadow_Cb(StgColNode *node, StgShadowCtx *ctx);
f32 StgShadow_CalcAlpha(f32 height);
void StgShadow_Finish(StgShadowCtx *ctx);
s32 StgShadow_Collect(s32 zoneIdx, StgColBox *box, s32 max, StgColTri *buf);
StgShadowOut *StgShadow_GetOut(void);


s32 StgNav_IsReady(void);
s32 StgNav_Bind(void);
void StgNav_Term(void);
void StgNav_Rebind(void);
s32 StgNav_Init(void);
s32 StgNav_FindNearest(StgColVec *pos);
void StgNavNode_Clear(StgNavNode *node);
void StgNav_SwapEntries(StgNavEntry *a, StgNavEntry *b);
void StgNav_SortEntries(s32 lo, s32 hi, StgNavEntry *list);
void StgNav_FindPath(StgColVec *from, StgNavPoint *to, StgNavPath *path);
void StgNav_UnblockObj(s32 idx);
void StgNav_BlockObj(s32 idx);
# 7 "/tmp/bt3-regresiones-ea69fb99-v2/port/build/gen/src/src/battle/eft_ae.c" 2
# 1 "port/include/mod_terrain_bridge.h" 1


# 1 "port/include/mod_terrain_dynamic.h" 1
# 17 "port/include/mod_terrain_dynamic.h"
# 1 "/usr/x86_64-w64-mingw32/include/math.h" 1 3
# 11 "/usr/x86_64-w64-mingw32/include/math.h" 3


# 1 "/usr/x86_64-w64-mingw32/include/crtdefs.h" 1 3
# 10 "/usr/x86_64-w64-mingw32/include/crtdefs.h" 3
# 1 "/usr/x86_64-w64-mingw32/include/corecrt.h" 1 3
# 10 "/usr/x86_64-w64-mingw32/include/corecrt.h" 3
# 1 "/usr/x86_64-w64-mingw32/include/_mingw.h" 1 3
# 10 "/usr/x86_64-w64-mingw32/include/_mingw.h" 3
# 1 "/usr/x86_64-w64-mingw32/include/_mingw_mac.h" 1 3
# 11 "/usr/x86_64-w64-mingw32/include/_mingw.h" 2 3
# 1 "/usr/x86_64-w64-mingw32/include/_mingw_secapi.h" 1 3
# 12 "/usr/x86_64-w64-mingw32/include/_mingw.h" 2 3
# 283 "/usr/x86_64-w64-mingw32/include/_mingw.h" 3
# 1 "/usr/lib/llvm-22/lib/clang/22/include/vadefs.h" 1 3
# 12 "/usr/lib/llvm-22/lib/clang/22/include/vadefs.h" 3
# 1 "/usr/x86_64-w64-mingw32/include/vadefs.h" 1 3








# 1 "/usr/x86_64-w64-mingw32/include/_mingw.h" 1 3
# 609 "/usr/x86_64-w64-mingw32/include/_mingw.h" 3
# 1 "/usr/x86_64-w64-mingw32/include/sdks/_mingw_ddk.h" 1 3
# 610 "/usr/x86_64-w64-mingw32/include/_mingw.h" 2 3
# 10 "/usr/x86_64-w64-mingw32/include/vadefs.h" 2 3




#pragma pack(push,8)
# 24 "/usr/x86_64-w64-mingw32/include/vadefs.h" 3
  typedef __builtin_va_list __gnuc_va_list;






  typedef __gnuc_va_list va_list;
# 103 "/usr/x86_64-w64-mingw32/include/vadefs.h" 3
#pragma pack(pop)
# 13 "/usr/lib/llvm-22/lib/clang/22/include/vadefs.h" 2 3
# 284 "/usr/x86_64-w64-mingw32/include/_mingw.h" 2 3
# 589 "/usr/x86_64-w64-mingw32/include/_mingw.h" 3
const char *__mingw_get_crt_info (void);
# 11 "/usr/x86_64-w64-mingw32/include/corecrt.h" 2 3




#pragma pack(push,8)
# 40 "/usr/x86_64-w64-mingw32/include/corecrt.h" 3
__extension__ typedef unsigned long long size_t;
# 50 "/usr/x86_64-w64-mingw32/include/corecrt.h" 3
__extension__ typedef long long ssize_t;






typedef size_t rsize_t;
# 67 "/usr/x86_64-w64-mingw32/include/corecrt.h" 3
__extension__ typedef long long intptr_t;
# 80 "/usr/x86_64-w64-mingw32/include/corecrt.h" 3
__extension__ typedef unsigned long long uintptr_t;
# 93 "/usr/x86_64-w64-mingw32/include/corecrt.h" 3
__extension__ typedef long long ptrdiff_t;
# 103 "/usr/x86_64-w64-mingw32/include/corecrt.h" 3
typedef unsigned short wchar_t;







typedef unsigned short wint_t;
typedef unsigned short wctype_t;





typedef int errno_t;




typedef long __time32_t;




__extension__ typedef long long __time64_t;
# 143 "/usr/x86_64-w64-mingw32/include/corecrt.h" 3
typedef __time64_t time_t;
# 435 "/usr/x86_64-w64-mingw32/include/corecrt.h" 3
struct threadlocaleinfostruct;
struct threadmbcinfostruct;
typedef struct threadlocaleinfostruct *pthreadlocinfo;
typedef struct threadmbcinfostruct *pthreadmbcinfo;
struct __lc_time_data;

typedef struct localeinfo_struct {
  pthreadlocinfo locinfo;
  pthreadmbcinfo mbcinfo;
} _locale_tstruct,*_locale_t;



typedef struct tagLC_ID {
  unsigned short wLanguage;
  unsigned short wCountry;
  unsigned short wCodePage;
} LC_ID,*LPLC_ID;




typedef struct threadlocaleinfostruct {





  int refcount;
  unsigned int lc_codepage;
  unsigned int lc_collate_cp;
  unsigned long lc_handle[6];
  LC_ID lc_id[6];
  struct {
    char *locale;
    wchar_t *wlocale;
    int *refcount;
    int *wrefcount;
  } lc_category[6];
  int lc_clike;
  int mb_cur_max;
  int *lconv_intl_refcount;
  int *lconv_num_refcount;
  int *lconv_mon_refcount;
  struct lconv *lconv;
  int *ctype1_refcount;
  unsigned short *ctype1;
  const unsigned short *pctype;
  const unsigned char *pclmap;
  const unsigned char *pcumap;
  struct __lc_time_data *lc_time_curr;

} threadlocinfo;
# 506 "/usr/x86_64-w64-mingw32/include/corecrt.h" 3
#pragma pack(pop)
# 11 "/usr/x86_64-w64-mingw32/include/crtdefs.h" 2 3
# 14 "/usr/x86_64-w64-mingw32/include/math.h" 2 3

struct _exception;

#pragma pack(push,8)
# 119 "/usr/x86_64-w64-mingw32/include/math.h" 3
  typedef union __mingw_dbl_type_t {
    double x;
    unsigned long long val;
    __extension__ struct {
      unsigned int low, high;
    } lh;
  } __mingw_dbl_type_t;

  typedef union __mingw_flt_type_t {
    float x;
    unsigned int val;
  } __mingw_flt_type_t;

  typedef union __mingw_ldbl_type_t
  {
    long double x;
    __extension__ struct {
      unsigned int low, high;
      int sign_exponent : 16;
      int res1 : 16;
      int res0 : 32;
    } lh;
  } __mingw_ldbl_type_t;




  extern double * __imp__HUGE;
# 158 "/usr/x86_64-w64-mingw32/include/math.h" 3
  struct _exception {
    int type;
    const char *name;
    double arg1;
    double arg2;
    double retval;
  };

  void __mingw_raise_matherr (int typ, const char *name, double a1, double a2,
         double rslt);
  void __mingw_setusermatherr (int (__cdecl *)(struct _exception *));
  __attribute__ ((__dllimport__)) void __setusermatherr(int (__cdecl *)(struct _exception *));



  double __cdecl sin(double _X);
  double __cdecl cos(double _X);
  double __cdecl tan(double _X);
  double __cdecl sinh(double _X);
  double __cdecl cosh(double _X);
  double __cdecl tanh(double _X);
  double __cdecl asin(double _X);
  double __cdecl acos(double _X);
  double __cdecl atan(double _X);
  double __cdecl atan2(double _Y,double _X);
  double __cdecl exp(double _X);
  double __cdecl log(double _X);
  double __cdecl log10(double _X);
  double __cdecl Port_pow(double _X,double _Y);
  double __cdecl sqrt(double _X);
  double __cdecl ceil(double _X);
  double __cdecl floor(double _X);


  extern float __cdecl Port_fabsf (float x);
  extern long double __cdecl fabsl (long double);
  extern double __cdecl fabs (double _X);
# 233 "/usr/x86_64-w64-mingw32/include/math.h" 3
  double __cdecl ldexp(double _X,int _Y);
  double __cdecl frexp(double _X,int *_Y);
  double __cdecl modf(double _X,double *_Y);
  double __cdecl fmod(double _X,double _Y);

  void __cdecl sincos (double __x, double *p_sin, double *p_cos);
  void __cdecl sincosl (long double __x, long double *p_sin, long double *p_cos);
  void __cdecl sincosf (float __x, float *p_sin, float *p_cos);



  int __cdecl abs(int _X);
  long __cdecl labs(long _X);



  double __cdecl atof(const char *_String);
  double __cdecl _atof_l(const char *_String,_locale_t _Locale);
# 260 "/usr/x86_64-w64-mingw32/include/math.h" 3
  struct _complex {
    double x;
    double y;
  };


  double __cdecl _cabs(struct _complex _ComplexA);
  double __cdecl _hypot(double _X,double _Y);
  __attribute__ ((__dllimport__)) double __cdecl _j0(double _X);
  __attribute__ ((__dllimport__)) double __cdecl _j1(double _X);
  __attribute__ ((__dllimport__)) double __cdecl _jn(int _X,double _Y);
  __attribute__ ((__dllimport__)) double __cdecl _y0(double _X);
  __attribute__ ((__dllimport__)) double __cdecl _y1(double _X);
  __attribute__ ((__dllimport__)) double __cdecl _yn(int _X,double _Y);


  __attribute__ ((__dllimport__)) int __cdecl _matherr (struct _exception *);
# 287 "/usr/x86_64-w64-mingw32/include/math.h" 3
  __attribute__ ((__dllimport__)) double __cdecl _chgsign (double _X);
  __attribute__ ((__dllimport__)) double __cdecl _copysign (double _Number,double _Sign);
  __attribute__ ((__dllimport__)) double __cdecl _logb (double);
  __attribute__ ((__dllimport__)) double __cdecl _nextafter (double, double);
  __attribute__ ((__dllimport__)) double __cdecl _scalb (double, long);
  __attribute__ ((__dllimport__)) int __cdecl _finite (double);
  __attribute__ ((__dllimport__)) int __cdecl _fpclass (double);
  __attribute__ ((__dllimport__)) int __cdecl _isnan (double);






__attribute__ ((__dllimport__)) double __cdecl j0 (double) ;
__attribute__ ((__dllimport__)) double __cdecl j1 (double) ;
__attribute__ ((__dllimport__)) double __cdecl jn (int, double) ;
__attribute__ ((__dllimport__)) double __cdecl y0 (double) ;
__attribute__ ((__dllimport__)) double __cdecl y1 (double) ;
__attribute__ ((__dllimport__)) double __cdecl yn (int, double) ;

__attribute__ ((__dllimport__)) double __cdecl chgsign (double);
# 317 "/usr/x86_64-w64-mingw32/include/math.h" 3
  __attribute__ ((__dllimport__)) int __cdecl finite (double);
  __attribute__ ((__dllimport__)) int __cdecl fpclass (double);
# 362 "/usr/x86_64-w64-mingw32/include/math.h" 3
typedef float float_t;
typedef double double_t;
# 397 "/usr/x86_64-w64-mingw32/include/math.h" 3
  extern int __cdecl __fpclassifyl (long double);
  extern int __cdecl __fpclassifyf (float);
  extern int __cdecl __fpclassify (double);
# 510 "/usr/x86_64-w64-mingw32/include/math.h" 3
  extern int __cdecl __isnan (double);
  extern int __cdecl __isnanf (float);
  extern int __cdecl __isnanl (long double);
# 597 "/usr/x86_64-w64-mingw32/include/math.h" 3
  extern int __cdecl __signbit (double);
  extern int __cdecl __signbitf (float);
  extern int __cdecl __signbitl (long double);
# 654 "/usr/x86_64-w64-mingw32/include/math.h" 3
  extern float __cdecl Port_sinf(float _X);
  extern long double __cdecl sinl(long double);

  extern float __cdecl Port_cosf(float _X);
  extern long double __cdecl cosl(long double);

  extern float __cdecl Port_tanf(float _X);
  extern long double __cdecl tanl(long double);
  extern float __cdecl Port_asinf(float _X);
  extern long double __cdecl asinl(long double);

  extern float __cdecl Port_acosf (float);
  extern long double __cdecl acosl (long double);

  extern float __cdecl Port_atanf (float);
  extern long double __cdecl atanl (long double);

  extern float __cdecl Port_atan2f (float, float);
  extern long double __cdecl atan2l (long double, long double);


  extern float __cdecl sinhf(float _X);



  extern long double __cdecl sinhl(long double);

  extern float __cdecl coshf(float _X);



  extern long double __cdecl coshl(long double);

  extern float __cdecl tanhf(float _X);



  extern long double __cdecl tanhl(long double);



  extern double __cdecl acosh (double);
  extern float __cdecl acoshf (float);
  extern long double __cdecl acoshl (long double);


  extern double __cdecl asinh (double);
  extern float __cdecl asinhf (float);
  extern long double __cdecl asinhl (long double);


  extern double __cdecl atanh (double);
  extern float __cdecl atanhf (float);
  extern long double __cdecl atanhl (long double);



  extern float __cdecl Port_expf(float _X);



  extern long double __cdecl expl(long double);


  extern double __cdecl exp2(double);
  extern float __cdecl exp2f(float);
  extern long double __cdecl exp2l(long double);



  extern double __cdecl expm1(double);
  extern float __cdecl expm1f(float);
  extern long double __cdecl expm1l(long double);


  extern float frexpf(float _X,int *_Y);



  extern long double __cdecl frexpl(long double,int *);




  extern int __cdecl ilogb (double);
  extern int __cdecl ilogbf (float);
  extern int __cdecl ilogbl (long double);


  extern float __cdecl ldexpf(float _X,int _Y);



  extern long double __cdecl ldexpl (long double, int);


  extern float __cdecl Port_logf (float);
  extern long double __cdecl logl(long double);


  extern float __cdecl log10f (float);
  extern long double __cdecl log10l(long double);


  extern double __cdecl log1p(double);
  extern float __cdecl log1pf(float);
  extern long double __cdecl log1pl(long double);


  extern double __cdecl log2 (double);
  extern float __cdecl log2f (float);
  extern long double __cdecl log2l (long double);


  extern double __cdecl logb (double);
  extern float __cdecl logbf (float);
  extern long double __cdecl logbl (long double);
# 857 "/usr/x86_64-w64-mingw32/include/math.h" 3
  extern float __cdecl modff (float, float*);
  extern long double __cdecl modfl (long double, long double*);


  extern double __cdecl scalbn (double, int);
  extern float __cdecl scalbnf (float, int);
  extern long double __cdecl scalbnl (long double, int);

  extern double __cdecl scalbln (double, long);
  extern float __cdecl scalblnf (float, long);
  extern long double __cdecl scalblnl (long double, long);



  extern double __cdecl cbrt (double);
  extern float __cdecl cbrtf (float);
  extern long double __cdecl cbrtl (long double);


  extern double __cdecl hypot (double, double) ;
  extern float __cdecl hypotf (float x, float y);



  extern long double __cdecl hypotl (long double, long double);


  extern float __cdecl Port_powf(float _X,float _Y);



  extern long double __cdecl powl (long double, long double);


  extern float __cdecl Port_sqrtf (float);
  extern long double sqrtl(long double);


  extern double __cdecl erf (double);
  extern float __cdecl erff (float);
  extern long double __cdecl erfl (long double);


  extern double __cdecl erfc (double);
  extern float __cdecl erfcf (float);
  extern long double __cdecl erfcl (long double);


  extern double __cdecl lgamma (double);
  extern float __cdecl lgammaf (float);
  extern long double __cdecl lgammal (long double);

  extern int signgam;


  extern double __cdecl tgamma (double);
  extern float __cdecl tgammaf (float);
  extern long double __cdecl tgammal (long double);


  extern float __cdecl Port_ceilf (float);
  extern long double __cdecl ceill (long double);


  extern float __cdecl Port_floorf (float);
  extern long double __cdecl floorl (long double);


  extern double __cdecl nearbyint ( double);
  extern float __cdecl nearbyintf (float);
  extern long double __cdecl nearbyintl (long double);



extern double __cdecl rint (double);
extern float __cdecl rintf (float);
extern long double __cdecl rintl (long double);


extern long __cdecl lrint (double);
extern long __cdecl lrintf (float);
extern long __cdecl lrintl (long double);

__extension__ long long __cdecl llrint (double);
__extension__ long long __cdecl llrintf (float);
__extension__ long long __cdecl llrintl (long double);
# 1024 "/usr/x86_64-w64-mingw32/include/math.h" 3
  extern double __cdecl round (double);
  extern float __cdecl roundf (float);
  extern long double __cdecl roundl (long double);


  extern long __cdecl lround (double);
  extern long __cdecl lroundf (float);
  extern long __cdecl lroundl (long double);
  __extension__ long long __cdecl llround (double);
  __extension__ long long __cdecl llroundf (float);
  __extension__ long long __cdecl llroundl (long double);



  extern double __cdecl trunc (double);
  extern float __cdecl truncf (float);
  extern long double __cdecl truncl (long double);


  extern float __cdecl Port_fmodf (float, float);
  extern long double __cdecl fmodl (long double, long double);


  extern double __cdecl remainder (double, double);
  extern float __cdecl remainderf (float, float);
  extern long double __cdecl remainderl (long double, long double);


  extern double __cdecl remquo(double, double, int *);
  extern float __cdecl remquof(float, float, int *);
  extern long double __cdecl remquol(long double, long double, int *);


  extern double __cdecl copysign (double, double);
  extern float __cdecl copysignf (float, float);
  extern long double __cdecl copysignl (long double, long double);
# 1081 "/usr/x86_64-w64-mingw32/include/math.h" 3
  extern double __cdecl nan(const char *tagp);
  extern float __cdecl nanf(const char *tagp);
  extern long double __cdecl nanl(const char *tagp);
# 1092 "/usr/x86_64-w64-mingw32/include/math.h" 3
  extern double __cdecl nextafter (double, double);
  extern float __cdecl nextafterf (float, float);
  extern long double __cdecl nextafterl (long double, long double);


  extern double __cdecl nexttoward (double, long double);
  extern float __cdecl nexttowardf (float, long double);
  extern long double __cdecl nexttowardl (long double, long double);



  extern double __cdecl fdim (double x, double y);
  extern float __cdecl fdimf (float x, float y);
  extern long double __cdecl fdiml (long double x, long double y);







  extern double __cdecl fmax (double, double);
  extern float __cdecl fmaxf (float, float);
  extern long double __cdecl fmaxl (long double, long double);


  extern double __cdecl fmin (double, double);
  extern float __cdecl fminf (float, float);
  extern long double __cdecl fminl (long double, long double);



  extern double __cdecl fma (double, double, double);
  extern float __cdecl fmaf (float, float, float);
  extern long double __cdecl fmal (long double, long double, long double);
# 1175 "/usr/x86_64-w64-mingw32/include/math.h" 3
   __attribute__ ((__dllimport__)) float __cdecl _copysignf (float _Number,float _Sign);
   __attribute__ ((__dllimport__)) float __cdecl _chgsignf (float _X);
   __attribute__ ((__dllimport__)) float __cdecl _logbf(float _X);
   __attribute__ ((__dllimport__)) float __cdecl _nextafterf(float _X,float _Y);
   __attribute__ ((__dllimport__)) int __cdecl _finitef(float _X);
   __attribute__ ((__dllimport__)) int __cdecl _isnanf(float _X);
   __attribute__ ((__dllimport__)) int __cdecl _fpclassf(float _X);



   extern long double __cdecl _chgsignl (long double);
# 1575 "/usr/x86_64-w64-mingw32/include/math.h" 3
#pragma pack(pop)
# 18 "port/include/mod_terrain_dynamic.h" 2








typedef struct {float ax,ay,az,bx,bz,r,depth,sx,sz;int kind,level,fx;} TdScar;
typedef struct {int enabled,count,serial,stage;TdScar scars[64];} TdState;
typedef struct {int kind,owner,fx,pad;float ax,ay,az,bx,bz,r,depth,sx,sz;} TdEvent;
typedef void (*TdEmit)(const float*,void*);

typedef struct {TdEmit cb;void*user;float rgb[3];} TdSoil;

static void td_copy(void*d,const void*s,int n){unsigned char*a=d;const unsigned char*b=s;while(n-->0)*a++=*b++;}
static float td_min(float a,float b){return a<b?a:b;}
static float td_max(float a,float b){return a>b?a:b;}
static float td_clamp(float a,float l,float h){return a<l?l:a>h?h:a;}
static int td_finite(float v){return ((__builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (v), double), __fpclassify(v), __builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (v), float), __fpclassifyf(v), __builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (v), long double), __fpclassifyl(v), (__builtin_trap(),0)))) & 0x0100) == 0)&&Port_fabsf(v)<0xf42400p-4f;}

static float td_dist2(const TdScar*s,float x,float z){
 float dx=s->bx-s->ax,dz=s->bz-s->az,l=dx*dx+dz*dz,t=l>0x83126ep-33f?td_clamp(((x-s->ax)*dx+(z-s->az)*dz)/l,0,1):0;
 x-=s->ax+t*dx;z-=s->az+t*dz;return x*x+z*z;
}
static void td_bounds(const TdScar*s,float*b){
 b[0]=td_min(s->ax,s->bx)-s->r;b[1]=td_min(s->az,s->bz)-s->r;b[2]=td_max(s->ax,s->bx)+s->r;b[3]=td_max(s->az,s->bz)+s->r;
}

static float td_spine_dist(const TdScar*p,const TdScar*q){
 float d=td_dist2(p,q->ax,q->az),e;
 e=td_dist2(p,q->bx,q->bz);if(e<d)d=e;e=td_dist2(q,p->ax,p->az);if(e<d)d=e;e=td_dist2(q,p->bx,p->bz);if(e<d)d=e;
 {float rx=p->bx-p->ax,rz=p->bz-p->az,sx=q->bx-q->ax,sz=q->bz-q->az,den=rx*sz-rz*sx;
  if(Port_fabsf(den)>0xd1b717p-37f){float t=((q->ax-p->ax)*sz-(q->az-p->az)*sx)/den,u=((q->ax-p->ax)*rz-(q->az-p->az)*rx)/den;if(t>=0&&t<=1&&u>=0&&u<=1)d=0;}}
 return Port_sqrtf(d);
}


static int TD_Add(TdState*t,const TdEvent*e){
 TdScar s;int i,small=0,large=0;
 if(!t->enabled||!e||!td_finite(e->ax)||!td_finite(e->ay)||!td_finite(e->az)||!td_finite(e->bx)||!td_finite(e->bz)||!((__builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (e->r), double), __fpclassify(e->r), __builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (e->r), float), __fpclassifyf(e->r), __builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (e->r), long double), __fpclassifyl(e->r), (__builtin_trap(),0)))) & 0x0100) == 0)
    ||!((__builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (e->depth), double), __fpclassify(e->depth), __builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (e->depth), float), __fpclassifyf(e->depth), __builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (e->depth), long double), __fpclassifyl(e->depth), (__builtin_trap(),0)))) & 0x0100) == 0)||e->r<3||e->r>600||e->depth<=0||e->depth>240||!((__builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (e->sx), double), __fpclassify(e->sx), __builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (e->sx), float), __fpclassifyf(e->sx), __builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (e->sx), long double), __fpclassifyl(e->sx), (__builtin_trap(),0)))) & 0x0100) == 0)||!((__builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (e->sz), double), __fpclassify(e->sz), __builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (e->sz), float), __fpclassifyf(e->sz), __builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (e->sz), long double), __fpclassifyl(e->sz), (__builtin_trap(),0)))) & 0x0100) == 0)||Port_fabsf(e->sx)>0xb33333p-24f||Port_fabsf(e->sz)>0xb33333p-24f)return 0;
 s=(TdScar){e->ax,e->ay,e->az,e->bx,e->bz,e->r,e->depth,e->sx,e->sz,e->kind,1,e->fx};
 if(e->kind==0){s.bx=s.ax;s.bz=s.az;}
 for(i=0;i<t->count;i++){
  TdScar*p=&t->scars[i];
  if(p->kind||p->r>60)large++;else small++;
  if(td_spine_dist(p,&s)<p->r+s.r+2&&Port_fabsf(p->ay-s.ay)<140){
   if(!s.kind&&!p->kind&&td_dist2(p,s.ax,s.az)<p->r*p->r*0x999999p-26f&&s.r<=p->r*0x866666p-23f&&p->level<3){
    p->depth=td_min(240,p->depth+s.depth*0xb33333p-25f);p->level++;t->serial++;return 2;
   }
   return 0;
  }
 }
 if(t->count>=64||((s.kind||s.r>60)?large>=32:small>=48))return 0;

 if(s.r>250){int big=0;for(i=0;i<t->count;i++)if(t->scars[i].r>250)big++;if(big>=2)return 0;}
 t->scars[t->count++]=s;t->serial++;return 1;
}

static float td_profile(const TdScar*s,float x,float z,float*shade,float*cover){
 float q=Port_sqrtf(td_dist2(s,x,z))/s->r,k=0xa99999p-21f/s->r,ph=s->ax*0xbd70a3p-25f+s->az*0x9c28f5p-24f,n,f,lip,scorch=0,p;
 if(shade)*shade=1;
 if(cover)*cover=0;
 if(q>=1)return 0;
 n=0x800000p-24f*Port_sinf(x*k+ph)+0x800000p-24f*Port_sinf(z*k*0xa7ae14p-23f+0xd99999p-23f*ph);
 q*=0x8f5c28p-23f+0xccccccp-27f*n;
 if(q>=1)return 0;
 if(cover)*cover=td_clamp((1-q)/0xccccccp-27f,0,1);
 if(q>0x999999p-24f)scorch=0xccccccp-26f*Port_sinf(0xc90fdap-22f*(q-0x999999p-24f)/0xccccccp-25f);
 if(q>=0xccccccp-24f){
  lip=(s->fx==6||s->fx==12)?0xa3d70ap-27f:0x8f5c28p-26f;f=-lip*Port_sinf(0xc90fdap-22f*(q-0xccccccp-24f)/0xccccccp-26f);
  if(shade)*shade=1-scorch;
  return s->depth*f;
 }
 q/=0xccccccp-24f;
 if(s->kind){float u=td_clamp((q-0x999999p-25f)/0xb33333p-24f,0,1);p=1-u*u*(3-2*u);}
 else if(s->fx==6||s->fx==12)p=Port_powf(1-q*q,0x999999p-24f);
 else p=1-q*q;
 if(shade)*shade=1-scorch-0x8cccccp-24f*p;
 return s->depth*p;
}
static float TD_Depth(const TdScar*s,float x,float z){return td_profile(s,x,z,0,0);}


static float td_weight(const TdScar*s,float x,float y,float z){
 float dy=y-(s->ay+s->sx*(x-s->ax)+s->sz*(z-s->az)),up=0xb33333p-25f*s->r+3,down=0x999999p-24f*s->r+3;
 if(dy<-up)return td_clamp(1-(-dy-up)/up,0,1);
 if(dy>down)return td_clamp(1-(dy-down)/down,0,1);
 return 1;
}
static void td_lerp(float*d,const float*a,const float*b,float t){int i;for(i=0;i<12;i++)d[i]=a[i]+(b[i]-a[i])*t;}

static int td_clip(float out[20][12],float in[20][12],int n,float ux,float uz,float cut,int keep){
 int i,m=0;
 for(i=0;i<n;i++){
  float*a=in[i],*b=in[(i+1)%n],da=(a[0]*ux+a[2]*uz-cut)*keep,db=(b[0]*ux+b[2]*uz-cut)*keep;int ia=da>=(-0xa7c5acp-40f),ib=db>=(-0xa7c5acp-40f);
  if(ia&&m<20)td_copy(out[m++],a,12*4);
  if(ia!=ib&&m<20)td_lerp(out[m++],a,b,td_clamp(da/(da-db),0,1));
 }
 return m;
}
static int td_poly_in_box(float p[20][12],int n,const float*box){
 int i;float x0=p[0][0],x1=x0,z0=p[0][2],z1=z0;
 if(!box)return 1;
 for(i=1;i<n;i++){x0=td_min(x0,p[i][0]);x1=td_max(x1,p[i][0]);z0=td_min(z0,p[i][2]);z1=td_max(z1,p[i][2]);}
 return x0<=box[2]&&x1>=box[0]&&z0<=box[3]&&z1>=box[1];
}


static void td_soil_uv(const TdScar*s,float x,float z,float*u,float*v){


 (void)s;*u=x/0xa00000p-18f;*v=z/0xa00000p-18f;
}


static void td_fan(float p[20][12],int n,const TdScar*s,const float*h,const float*shade,const float*cover,const float*box,const TdSoil*soil,TdEmit cb,void*user){
 float tri[3*12];int i,j;
 if(n<3||!td_poly_in_box(p,n,box))return;
 if(s)for(i=0;i<n;i++){
  float w=td_weight(s,p[i][0],p[i][1],p[i][2]),k=1-(1-shade[i])*w;
  p[i][1]+=h[i]*w;
  if(soil){float l=0x9eb851p-24f+0xc28f5cp-25f*k;p[i][4]=soil->rgb[0]*l;p[i][5]=soil->rgb[1]*l;p[i][6]=soil->rgb[2]*l;p[i][7]=128*cover[i]*w;td_soil_uv(s,p[i][0],p[i][2],&p[i][8],&p[i][9]);}
  else{p[i][4]*=k;p[i][5]*=k;p[i][6]*=k;}
 }
 if(s&&soil){for(i=0;i<n;i++)if(p[i][7]>0x800000p-24f)break;if(i==n)return;}
 for(i=1;i+1<n;i++){
  int ids[3]={0,i,i+1};
  float cx=(p[i][1]-p[0][1])*(p[i+1][2]-p[0][2])-(p[i][2]-p[0][2])*(p[i+1][1]-p[0][1]),cy=(p[i][2]-p[0][2])*(p[i+1][0]-p[0][0])-(p[i][0]-p[0][0])*(p[i+1][2]-p[0][2]),
        cz=(p[i][0]-p[0][0])*(p[i+1][1]-p[0][1])-(p[i][1]-p[0][1])*(p[i+1][0]-p[0][0]);
  if(cx*cx+cy*cy+cz*cz<0x8cbcccp-63f)continue;
  for(j=0;j<3;j++)td_copy(tri+j*12,p[ids[j]],12*4);
  if(s&&soil)soil->cb(tri,soil->user);else cb(tri,user);
 }
}



static void td_half(float p[20][12],int n,const TdScar*s,const float*f,const float*c,const float*box,const TdSoil*soil,TdEmit cb,void*user){
 float h[20],sh[20],cv[20];int i;

 for(i=0;i<n;i++){
  float a=td_clamp((p[i][0]*f[0]+p[i][2]*f[1]-f[4])*f[6],0,1)-c[0],b=td_clamp((p[i][0]*f[2]+p[i][2]*f[3]-f[5])*f[7],0,1)-c[1];
  h[i]=c[2]+a*c[3]+b*c[4];sh[i]=c[5]+a*c[6]+b*c[7];cv[i]=c[8]+a*c[9]+b*c[10];
 }
 td_fan(p,n,s,h,sh,cv,box,soil,cb,user);
}

static int td_remesh_one(const TdScar*s,const float*tri,const float*box,const TdSoil*soil,TdEmit cb,void*user){
 float rem[20][12],p[20][12],q[20][12],bb[4],x0,x1,z0,z1,wsum=0;
 float ux=s->bx-s->ax,uz=s->bz-s->az,len=Port_sqrtf(ux*ux+uz*uz),vx,vz,a0,c0,cuts[4],step_s,step_t,smin,smax,tmin,tmax;
 int i,j,k,n=3,ns,nt,i0,i1,j0,j1;
 x0=td_min(tri[0],td_min(tri[12],tri[24]));x1=td_max(tri[0],td_max(tri[12],tri[24]));z0=td_min(tri[2],td_min(tri[14],tri[26]));z1=td_max(tri[2],td_max(tri[14],tri[26]));
 td_bounds(s,bb);if(x0>=bb[2]||x1<=bb[0]||z0>=bb[3]||z1<=bb[1])return 0;
 for(i=0;i<3;i++){const float*v=tri+i*12;if(!td_finite(v[0])||!td_finite(v[1])||!td_finite(v[2]))return 0;wsum+=td_weight(s,v[0],v[1],v[2]);}
 if(wsum<=0){
  float d0=tri[1]-(s->ay+s->sx*(tri[0]-s->ax)+s->sz*(tri[2]-s->az)),d1=tri[13]-(s->ay+s->sx*(tri[12]-s->ax)+s->sz*(tri[14]-s->az)),d2=tri[25]-(s->ay+s->sx*(tri[24]-s->ax)+s->sz*(tri[26]-s->az));
  if((d0<0&&d1<0&&d2<0)||(d0>0&&d1>0&&d2>0))return 0;
 }
 if(len>0xf5c28fp-29f){ux/=len;uz/=len;}else{ux=1;uz=0;len=0;}
 vx=-uz;vz=ux;a0=s->ax*ux+s->az*uz;c0=s->ax*vx+s->az*vz;
 cuts[0]=a0-s->r;cuts[1]=a0+len+s->r;cuts[2]=c0-s->r;cuts[3]=c0+s->r;
 td_copy(rem,tri,3*12*4);
 for(k=0;k<4&&n>=3;k++){
  float lx=k<2?ux:vx,lz=k<2?uz:vz;int keep=(k&1)?-1:1,m=td_clip(p,rem,n,lx,lz,cuts[k],-keep);
  if(m>=3)td_fan(p,m,0,0,0,0,box,soil,cb,user);
  m=td_clip(q,rem,n,lx,lz,cuts[k],keep);td_copy(rem,q,m*12*4);n=m;
 }
 if(n<3)return 1;
 nt=(int)Port_ceilf(s->r/0x900000p-21f);if(nt<8)nt=8;if(nt>16)nt=16;
 ns=(int)Port_ceilf((len+2*s->r)/(s->r*2/nt));if(ns<nt)ns=nt;if(ns>48)ns=48;
 step_s=(len+2*s->r)/ns;step_t=2*s->r/nt;
 smin=smax=rem[0][0]*ux+rem[0][2]*uz;tmin=tmax=rem[0][0]*vx+rem[0][2]*vz;
 for(i=1;i<n;i++){float a=rem[i][0]*ux+rem[i][2]*uz,c=rem[i][0]*vx+rem[i][2]*vz;smin=td_min(smin,a);smax=td_max(smax,a);tmin=td_min(tmin,c);tmax=td_max(tmax,c);}
 i0=(int)Port_floorf((smin-cuts[0])/step_s);i1=(int)Port_floorf((smax-cuts[0])/step_s);j0=(int)Port_floorf((tmin-cuts[2])/step_t);j1=(int)Port_floorf((tmax-cuts[2])/step_t);
 if(i0<0)i0=0;
 if(j0<0)j0=0;
 if(i1>ns-1)i1=ns-1;
 if(j1>nt-1)j1=nt-1;
 if(box){
  float bs0=0xc9f2c9p76f,bs1=(-0xc9f2c9p76f),bt0=0xc9f2c9p76f,bt1=(-0xc9f2c9p76f);int e;
  for(e=0;e<4;e++){float x=box[(e&1)?2:0],z=box[(e&2)?3:1],a=x*ux+z*uz,c=x*vx+z*vz;bs0=td_min(bs0,a);bs1=td_max(bs1,a);bt0=td_min(bt0,c);bt1=td_max(bt1,c);}
  if(bs1<cuts[0]-step_s||bs0>cuts[1]+step_s||bt1<cuts[2]-step_t||bt0>cuts[3]+step_t)return 1;
  e=(int)Port_floorf((bs0-cuts[0])/step_s)-1;if(e>i0)i0=e;e=(int)Port_floorf((bs1-cuts[0])/step_s)+1;if(e<i1)i1=e;
  e=(int)Port_floorf((bt0-cuts[2])/step_t)-1;if(e>j0)j0=e;e=(int)Port_floorf((bt1-cuts[2])/step_t)+1;if(e<j1)j1=e;
  if(i0>i1||j0>j1)return 1;
 }
 for(i=i0;i<=i1;i++){
  int mi;float row[20][12],g[2][3][16 +1];
  float s0=cuts[0]+step_s*i,s1=i==ns-1?cuts[1]:cuts[0]+step_s*(i+1);
  mi=td_clip(q,rem,n,ux,uz,s0,1);mi=td_clip(row,q,mi,ux,uz,s1,-1);
  if(mi<3)continue;
  for(j=j0;j<=j1+1;j++){
   float tt=j==nt?cuts[3]:cuts[2]+step_t*j;
   g[0][0][j]=td_profile(s,ux*s0+vx*tt,uz*s0+vz*tt,&g[0][1][j],&g[0][2][j]);g[1][0][j]=td_profile(s,ux*s1+vx*tt,uz*s1+vz*tt,&g[1][1][j],&g[1][2][j]);
  }
  for(j=j0;j<=j1;j++){
   float t0=cuts[2]+step_t*j,t1=j==nt-1?cuts[3]:cuts[2]+step_t*(j+1),f[8]={ux,uz,vx,vz,s0,t0,1/(s1-s0),1/(t1-t0)},c[11];
   int m=td_clip(q,row,mi,vx,vz,t0,1),k2,e;m=td_clip(p,q,m,vx,vz,t1,-1);
   if(m<3)continue;
   if(g[0][0][j]==0&&g[1][0][j]==0&&g[0][0][j+1]==0&&g[1][0][j+1]==0&&g[0][1][j]==1&&g[1][1][j]==1&&g[0][1][j+1]==1&&g[1][1][j+1]==1){td_fan(p,m,0,0,0,0,box,soil,cb,user);continue;}

   if(Port_fabsf(g[0][0][j]-g[1][0][j+1])<=Port_fabsf(g[1][0][j]-g[0][0][j+1])){
    float nx=ux*f[6]-vx*f[7],nz=uz*f[6]-vz*f[7],cut=s0*f[6]-t0*f[7];
    k2=td_clip(q,p,m,nx,nz,cut,1);
    c[0]=0;c[1]=0;for(e=0;e<3;e++){c[2+e*3]=g[0][e][j];c[3+e*3]=g[1][e][j]-g[0][e][j];c[4+e*3]=g[1][e][j+1]-g[1][e][j];}
    if(k2>=3)td_half(q,k2,s,f,c,box,soil,cb,user);
    k2=td_clip(q,p,m,nx,nz,cut,-1);
    for(e=0;e<3;e++){c[3+e*3]=g[1][e][j+1]-g[0][e][j+1];c[4+e*3]=g[0][e][j+1]-g[0][e][j];}
    if(k2>=3)td_half(q,k2,s,f,c,box,soil,cb,user);
   }else{
    float nx=ux*f[6]+vx*f[7],nz=uz*f[6]+vz*f[7],cut=s0*f[6]+t0*f[7]+1;
    k2=td_clip(q,p,m,nx,nz,cut,-1);
    c[0]=0;c[1]=0;for(e=0;e<3;e++){c[2+e*3]=g[0][e][j];c[3+e*3]=g[1][e][j]-g[0][e][j];c[4+e*3]=g[0][e][j+1]-g[0][e][j];}
    if(k2>=3)td_half(q,k2,s,f,c,box,soil,cb,user);
    k2=td_clip(q,p,m,nx,nz,cut,1);
    c[0]=1;c[1]=1;for(e=0;e<3;e++){c[2+e*3]=g[1][e][j+1];c[3+e*3]=g[1][e][j+1]-g[0][e][j+1];c[4+e*3]=g[1][e][j+1]-g[1][e][j];}
    if(k2>=3)td_half(q,k2,s,f,c,box,soil,cb,user);
   }
  }
 }
 return 1;
}


typedef struct {const TdState*t;TdEmit cb;void*user;const float*box;int start;const TdSoil*soil;} TdNext;
static void td_next_emit(const float*,void*);
static void td_remesh_from(const TdState*t,const float*v,int start,const float*box,const TdSoil*soil,TdEmit cb,void*user){
 int i;
 for(i=start;i<t->count;i++){TdNext next={t,cb,user,box,i+1,soil};if(td_remesh_one(&t->scars[i],v,box,soil,td_next_emit,&next))return;}
 if(!soil)cb(v,user);
}
static void td_next_emit(const float*v,void*u){TdNext*n=u;td_remesh_from(n->t,v,n->start,n->box,n->soil,n->cb,n->user);}
static int td_remesh_top(const TdState*t,const float*v,const float*box,const TdSoil*soil,TdEmit cb,void*user){
 int i;float b[4],x0,x1,z0,z1;
 if(!t||!t->enabled||!t->count)return 0;
 x0=td_min(v[0],td_min(v[12],v[24]));x1=td_max(v[0],td_max(v[12],v[24]));z0=td_min(v[2],td_min(v[14],v[26]));z1=td_max(v[2],td_max(v[14],v[26]));
 for(i=0;i<t->count;i++){
  const TdScar*s=&t->scars[i];td_bounds(s,b);
  if(x0<b[2]&&x1>b[0]&&z0<b[3]&&z1>b[1]){
   float lo=td_min(v[1],td_min(v[13],v[25])),hi=td_max(v[1],td_max(v[13],v[25])),slack=(Port_fabsf(s->sx)+Port_fabsf(s->sz))*(s->r+td_max(x1-x0,z1-z0))+0x999999p-23f*s->r+8;
   if(hi>=s->ay-slack&&lo<=s->ay+slack){

    int j;for(j=0;j<t->count;j++){TdNext next={t,cb,user,box,j+1,soil};if(td_remesh_one(&t->scars[j],v,box,soil,td_next_emit,&next))return 1;}
    return 0;
   }
  }
 }
 return 0;
}



static int TD_RemeshBox(const TdState*t,const float*v,const float*box,TdEmit cb,void*user){return td_remesh_top(t,v,box,0,cb,user);}
static int TD_Remesh(const TdState*t,const float*v,TdEmit cb,void*user){return td_remesh_top(t,v,0,0,cb,user);}




static int TD_Soil(const TdState*t,const float*v,const float*rgb,TdEmit cb,void*user){
 TdSoil soil={cb,user,{rgb[0],rgb[1],rgb[2]}};return td_remesh_top(t,v,0,&soil,0,0);
}
# 4 "port/include/mod_terrain_bridge.h" 2
void Port_TerrainReset(void);
void Port_TerrainConfigure(int,int);
int Port_TerrainSnapshot(void*);
int Port_TerrainActive(void);
int Port_TerrainEnabled(void);
void Port_TerrainSetMaterial(int,int);
int Port_TerrainGetMaterial(int);
int Port_TerrainAdd(void*);
int Port_TerrainImpact(void*);
int Port_TerrainCharge(void*,int);
int Port_TerrainHasScar(void*);
int Port_TerrainRemeshBox(void*,const void*,const void*,void (*)(const float*,void*),void*);
int Port_TerrainRemesh(void*,const void*,void (*)(const float*,void*),void*);
void Port_TerrainCollectTriangle(void*,void*,const void*);
int Port_TerrainWalls(void*,const void*,void (*)(const float*,void*),void*);
# 8 "/tmp/bt3-regresiones-ea69fb99-v2/port/build/gen/src/src/battle/eft_ae.c" 2
# 25 "/tmp/bt3-regresiones-ea69fb99-v2/port/build/gen/src/src/battle/eft_ae.c"
typedef union EftAeVec {
    struct {
        f32 x, y, z, w;
    };
    f32 v[4];
} __attribute__((aligned(16))) EftAeVec;

typedef struct EftAeMtx {
    f32 m[4][4];
} __attribute__((aligned(16))) EftAeMtx;


typedef struct EftAeScr {
    s32 x, y, z, w;
} EftAeScr;


typedef struct EftAeView {
                u8 unk0[0x40];
                EftAeMtx view;
                u8 unk80[0xC0];
                EftAeMtx world2screen;
} EftAeView;


typedef struct EftAePktHead {
               u32 tag;
               u32 next;
               u32 vif0;
               u32 vif1;
               u64 gif0;
               u64 gif1;
} EftAePktHead;


typedef struct EftAeRegPkt {
               EftAePktHead h;
               u64 data0;
               u64 reg0;
               u64 data1;
               u64 reg1;
} EftAeRegPkt;


typedef struct EftAeXyzf {
    u64 x : 16;
    u64 y : 16;
    u64 z : 24;
    u64 f : 8;
} EftAeXyzf;

typedef struct EftAeGsVtx {
               u8 rgba[4];
               f32 q;
               f32 s;
               f32 t;
               EftAeXyzf xyz;
} EftAeGsVtx;


typedef struct EftAeTriPkt {
               EftAePktHead h;
               u64 prim;
               u64 tex0;
               u64 clamp;
               EftAeGsVtx v[3];
               u64 clampEnd;
               u64 pad;
} EftAeTriPkt;


typedef struct EftAeClipVtx {
               Vec4 pos;
               Vec4 uv;
               Vec4 col;
} EftAeClipVtx;

extern void ClipVtx_SetArray(EftAeClipVtx *out, Vec4 *pos, Vec4 *uv, Vec4 *color, s32 n);
extern s32 ClipPoly_ClipPlane(EftAeClipVtx *poly, Vec4 *plane, s32 count);
extern void ClipPoly_ProjectCur(EftAeScr *scr, Vec4 *stq, EftAeClipVtx *poly, s32 count);
extern void EftGfx_UpdateClipPlanes(void);
extern Vec4 *EftGfx_GetClipPlanes(void);

extern f32 gEftSprGridUv2x2[4][4];
extern f32 gEftSprGridUv4x2[8][4];
extern f32 gEftSprGridUv3x3[9][4];
extern f32 gEftSprGridUv4x4[16][4];
extern s32 gEftSprSubdivCorner[4][4];

extern EftAeView * __ptr32 __uptr gBtlCamView;
extern EftSprSlot * __ptr32 __uptr gEftSprAnimPool;
extern BtlTaskList * __ptr32 __uptr gBtlTaskRoot;
extern BtlTask * __ptr32 __uptr gBtlTaskCur;
extern EftAeVram * __ptr32 __uptr gEftVram;

extern void *memset(void *dst, s32 c, u32 n);
extern s32 Port_Rand(void);
extern void *Heap_Alloc(s32 size, s32 align, s32 a2, s32 a3);
extern void Heap_Free(void *p);
extern s32 BtlPool_GetCurrent(void);
extern void *BtlPool_Alloc(s32 slot, s32 size);
extern void BtlPool_Free(s32 slot, void *ptr);
extern void Res_RelocateOffsets(void *out, void *base, void *hdr);
extern void Vec4_Set(Vec4 *dst, f32 x, f32 y, f32 z, f32 w);
extern void Vec4_Copy(Vec4 *dst, Vec4 *src);
extern void Vec3_Add(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec3_Normalize(Vec4 *dst, Vec4 *src);
extern void Vec3_Cross(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Mtx_StoreIdentity(EftAeMtx *m);
extern void Mtx_MulVec4(Vec4 *dst, EftAeMtx *m, Vec4 *v);
extern void Mtx_Mul(EftAeMtx *dst, EftAeMtx *a, EftAeMtx *b);
extern void Mtx_InverseRT(EftAeMtx *dst, EftAeMtx *src);
extern void Mtx_RotateXYZ(EftAeMtx *dst, EftAeMtx *src, Vec4 *rot);
extern void Mtx_ScaleDiag(EftAeMtx *dst, EftAeMtx *src, Vec4 *scale);
extern void Vu0Cur_Push(void);
extern void Vu0Cur_LoadMtx(EftAeMtx *m);
extern void Vu0Cur_Pop(void);
extern s32 Vu0Cur_ProjectPoint(EftAeScr *out, Vec4 *pos);
extern void Vec4_Mul(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec4_Lerp(Vec4 *dst, Vec4 *a, Vec4 *b, f32 t);
extern void Vec3_Lerp(Vec4 *dst, Vec4 *a, Vec4 *b, f32 t);
extern f32 EftMath_WrapAngle(f32 a);
extern void EftVram_Upload(EftAeTex *tex, s32 imageBlock, s32 clutBlock);

s32 EftSprAnim_IsPlaying(EftSprAnim *anim);
void EftSprAnim_Start(EftSprAnim *anim);
void EftSprAnim_Restart(EftSprAnim *anim);
void EftSprAnim_WrapDegrees(Vec4 *v);
s32 EftSprAnim_BuildMatrices(EftSprAnim *anim, EftAeMtx *oriented, EftAeMtx *billboard);
void EftSprAnim_DrawLayer(EftSprLayerDef *def, s32 frame, s32 time, EftAeTexSet32 *tex, EftAeMtx *m,
                          EftAeMtx *oriented, Vec4 *pos, Vec4 *spin, Vec4 *color, s32 mode, s32 rand1, s32 rand2);
void EftSprAnim_DrawLayerAt(EftAeMtx *m, EftAeMtx *oriented, Vec4 *objPos, EftSprLayerDef *def, s32 frame, s32 time,
                            EftAeTexSet32 *tex, Vec4 *spin, Vec4 *color, s32 mode, s32 rand1, s32 rand2);
void EftSprAnim_Jitter(Vec4 *scale, EftSprLayerDef *def, s32 frame, s32 rand1, s32 rand2);
s32 EftSprAnim_GetGridCells(s32 grid);
void EftSprAnim_SetGridUv(Vec4 *uv, s32 grid, s32 cell);
void EftSprAnim_DrawQuad(u64 tex0, Vec4 *corner, Vec4 *uv, Vec4 *color, s32 otLayer, s32 z, s32 mode);
void EftSprAnim_DrawQuadSubdiv(u64 tex0, Vec4 *corner, Vec4 *uv, Vec4 *color, s32 otLayer, s32 z, s32 mode);
EftSprPack *EftSprPack_Get(EftSprPack *pack);
void EftSprPack_Bind(EftSprPack *pack);
s32 EftSprPack_GetLayerCount(EftSprPack *pack);
EftSprLayerDef *EftSprPack_GetLayers(EftSprPack *pack);
s32 EftSprPack_GetLoopEndFrame(EftSprLayerDef *def);
s32 EftSprPack_GetLoopStartFrame(EftSprLayerDef *def);
s32 EftSprPack_FindKey(EftSprLayerDef *def, s32 frame);
f32 EftSprPack_GetKeyT(EftSprLayerDef *def, s32 frame, s32 key);
s32 EftSprPack_IsValid(EftSprPack *pack);
void BtlTaskList_Update(BtlTaskList *list);
BtlTaskList *BtlTaskList_Create(BtlTask *parent, u32 count, u32 workSize);
void BtlTaskList_Destroy(BtlTaskList *list);
BtlTask *BtlTask_AddAfter(BtlTask *task, BtlTaskCls *cls, void *arg);
BtlTask *BtlTask_AddBefore(BtlTask *task, BtlTaskCls *cls, void *arg);
void BtlTask_Init(BtlTask *task, BtlTaskCls *cls, void *arg);
void BtlTaskList_KillAll(BtlTaskList *list);
void BtlTask_SetDead(BtlTask *task);
void BtlTask_Kill(BtlTask *task);
u64 EftVram_AddTex(EftAeTex *tex, s32 tcc, s32 tfx);
void EftTexSet_CheckCount(s32 count, s32 max) __attribute__((const));


s32 EftSpr_IsOffScreen(s32 x, s32 y, s32 z) {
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


void EftSprAnim_InitPool(void) {
    gEftSprAnimPool = Heap_Alloc(32 * sizeof(EftSprSlot), 0x20, 0, 2);
    memset(gEftSprAnimPool, 0, 32 * sizeof(EftSprSlot));
}


void EftSprAnim_TermPool(void) {
    Heap_Free(gEftSprAnimPool);
    gEftSprAnimPool = 0;
}


EftSprSlot *EftSprAnim_AllocSlot(void) {
    s32 * __ptr32 __uptr used = &gEftSprAnimPool->used;
    s32 i;

    for (i = 0; i < 32; i++) {
        if (*used == 0) {
            *used = 1;
            return &gEftSprAnimPool[i];
        }
        used = (s32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )used + sizeof(EftSprSlot));
    }
    return 0;
}


void EftSprAnim_FreeSlot(EftSprSlot *slot) {
    slot->used = 0;
}


void EftSprAnim_Create(EftSprAnim *anim, EftSprPack *pack, EftAeTexSet32 *tex) {
    memset(anim, 0, sizeof(EftSprAnim));
    anim->pack = pack;
    anim->tex = tex;
    anim->slot = EftSprAnim_AllocSlot();
    anim->slot->flag = 1;
    Vec4_Set(&anim->pos, 0x0p0f, 0x0p0f, 0x0p0f, 0x800000p-23f);
    Vec4_Set(&anim->dir, 0x0p0f, 0x0p0f, (-0x800000p-23f), 0x800000p-23f);
    Vec4_Set(&anim->scale, 0x800000p-23f, 0x800000p-23f, 0x800000p-23f, 0x800000p-23f);
    Vec4_Set(&anim->color, 0x800000p-23f, 0x800000p-23f, 0x800000p-23f, 0x800000p-23f);
    EftSprPack_Bind(anim->pack);
    EftSprAnim_Start(anim);
}


void EftSprAnim_Destroy(EftSprAnim *anim) {
    EftSprAnim_FreeSlot(anim->slot);
}


void EftSprAnim_Start(EftSprAnim *anim) {
    EftSprPack * __ptr32 __uptr pack = EftSprPack_Get(anim->pack);
    EftSprLayerDef * __ptr32 __uptr def = EftSprPack_GetLayers(pack);
    s32 n = EftSprPack_GetLayerCount(pack);
    EftSprLayer * __ptr32 __uptr st = anim->slot->layer;
    s32 i;

    for (i = 0; i < n; i++) {
        st->def = def;
        st->loopStart = 0x0p0f;
        st->lastFrame = def->length - 1;
        st->fadeLen = def->fade;
        st->fadeLeft = def->fade;
        st->frame = 0x0p0f;
        st->alpha = 0x800000p-23f;
        st->time = 0x0p0f;
        st->speed = def->speed;
        st->flags = 0;
        st->loops = 0;
        if (def->flags & 0x1) {
            st->loopStart = EftSprPack_GetLoopStartFrame(def);
            st->lastFrame = EftSprPack_GetLoopEndFrame(st->def);
            st->loops = st->def->loopCount;
        }
        if (st->def->flags & 0x40) {
            EftSprKey * __ptr32 __uptr key = st->def->keys;

            Vec4_Set(&st->rot, 0x0p0f, 0x0p0f, 0x0p0f, 0x800000p-23f);
            Vec4_Set(&st->spin, key->rot.x, key->rot.y, key->rot.z, 0x800000p-23f);
        }
        st++;
        def++;
    }
}



s32 EftSprAnim_Step(EftSprAnim *anim) {
    s32 quads = 0;
    s32 i = 0;
    EftSprPack * __ptr32 __uptr pack = EftSprPack_Get(anim->pack);
    EftSprLayer * __ptr32 __uptr st = anim->slot->layer;

    for (; i < pack->layerCount; i++) {
        st->frame += st->speed + st->speed;
        st->time += st->speed + st->speed;
        st->rand1 = Port_Rand();
        st->rand2 = Port_Rand();
        Vec3_Add(&st->rot, &st->rot, &st->spin);
        EftSprAnim_WrapDegrees(&st->rot);
        if (st->frame >= st->lastFrame) {
            if (st->loops > 0 || st->loops == -1) {
                st->frame = st->loopStart;
                if (st->loops != -1) {
                    st->loops--;
                }
            } else {
                st->frame = st->lastFrame;
                if (st->fadeLeft > 0x0p0f) {
                    st->fadeLeft -= 0x800000p-23f;
                    st->alpha = st->fadeLeft / st->fadeLen;
                    if (st->fadeLeft <= 0x0p0f) {
                        st->alpha = 0x0p0f;
                    }
                }
                if (st->fadeLeft <= 0x0p0f) {
                    st->flags |= 1;
                }
            }
        }
        if (st->def->flags & 0x8) {
            quads += 4;
        } else {
            quads += 1;
        }
        st++;
    }
    if (pack->loop && !EftSprAnim_IsPlaying(anim)) {
        EftSprAnim_Restart(anim);
    }
    return quads;
}
# 353 "/tmp/bt3-regresiones-ea69fb99-v2/port/build/gen/src/src/battle/eft_ae.c"
static inline s32 EftSprLayerDef_TestFlag(const EftSprLayerDef *def, s32 flag) {
    return (def->flags & flag) != 0;
}

void EftSprAnim_Draw(EftSprAnim *anim) {
    Vec4 color;
    EftAeMtx oriented;
    EftAeMtx billboard;
    s32 ok;
    EftSprPack * __ptr32 __uptr pack;
    EftSprLayer * __ptr32 __uptr st;
    EftAeMtx * __ptr32 __uptr m;
    s32 mode;
    s32 i = 0;

    Mtx_StoreIdentity(&oriented);
    Mtx_StoreIdentity(&billboard);
    ok = EftSprAnim_BuildMatrices(anim, &oriented, &billboard);
    Vu0Cur_Push();
    Vu0Cur_LoadMtx(&gBtlCamView->world2screen);
    pack = EftSprPack_Get(anim->pack);
    st = anim->slot->layer;
    for (; i < pack->layerCount; i++) {
        m = &oriented;
        mode = 0;
        if (EftSprLayerDef_TestFlag(st->def, 0x4)) {
            m = &billboard;
        }
        if (EftSprLayerDef_TestFlag(st->def, 0x2)) {
            mode = anim->slot->flag != 0;
        }
        if (anim->drawFlags & 0x1) {
            m = &billboard;
        }
        if (anim->drawFlags & 0x2) {
            m = &oriented;
        }
        if (anim->drawFlags & 0x4) {
            mode = 1;
        }
        if (anim->drawFlags & 0x8) {
            mode = 0;
        }
        if (anim->drawFlags & 0x10) {
            mode = 2;
        }
        Vec4_Copy(&color, &anim->color);
        color.w *= st->alpha;
        if (ok || m != &billboard) {
            EftSprAnim_DrawLayer(st->def, st->frame, st->time, anim->tex, m, &oriented, &anim->pos, &st->rot, &color,
                                 mode, st->rand1, st->rand2);
            st++;
        }
    }
    Vu0Cur_Pop();
}


s32 EftSprAnim_IsPlaying(EftSprAnim *anim) {
    EftSprPack * __ptr32 __uptr pack = EftSprPack_Get(anim->pack);
    EftSprLayer * __ptr32 __uptr st = anim->slot->layer;
    s32 i;

    for (i = 0; i < pack->layerCount; i++) {
        if (!(st->flags & 1)) {
            return 1;
        }
        st++;
    }
    return 0;
}


void EftSprAnim_SetPos(EftSprAnim *anim, Vec4 *pos) {
    anim->pos = *pos;
    anim->pos.w = 0x800000p-23f;
}


void EftSprAnim_SetDir(EftSprAnim *anim, Vec4 *dir) {
    anim->dir = *dir;
    anim->dir.w = 0x800000p-23f;
}


void EftSprAnim_SetScale(EftSprAnim *anim, Vec4 *scale) {
    anim->scale = *scale;
    anim->scale.w = 0x800000p-23f;
}


void EftSprAnim_SetColor(EftSprAnim *anim, Vec4 *color) {
    anim->color = *color;
}


void EftSprAnim_SetSlotFlag(EftSprAnim *anim, s32 flag) {
    anim->slot->flag = flag;
}


void EftSprAnim_SetDrawFlags(EftSprAnim *anim, s32 flags) {
    anim->drawFlags = flags;
}


void EftSprAnim_KeepTextures(EftSprAnim *anim) {
    EftSprPack * __ptr32 __uptr pack = EftSprPack_Get(anim->pack);
    EftAeTexSet32 * __ptr32 __uptr tex = anim->tex;
    EftSprLayer * __ptr32 __uptr st = anim->slot->layer;
    EftSprLayerDef * __ptr32 __uptr def;
    s32 i;

    for (i = 0; i < pack->layerCount; i++) {
        def = st->def;
        st++;
        if (!(tex->kept & (1 << def->tex))) {
            tex->tex[def->tex].tex0 = EftVram_AddTex(&tex->tex[def->tex], 1, 0);
            tex->kept |= 1 << def->tex;
        }
    }
}


void EftSprAnim_Restart(EftSprAnim *anim) {
    EftSprPack * __ptr32 __uptr pack = EftSprPack_Get(anim->pack);
    EftSprLayerDef * __ptr32 __uptr def = EftSprPack_GetLayers(pack);
    s32 n = EftSprPack_GetLayerCount(pack);
    EftSprLayer * __ptr32 __uptr st = anim->slot->layer;
    s32 i;

    for (i = 0; i < n; i++) {
        st->def = def;
        st->loopStart = 0x0p0f;
        st->lastFrame = def->length - 1;
        st->fadeLen = def->fade;
        st->fadeLeft = def->fade;
        st->frame = 0x0p0f;
        st->alpha = 0x800000p-23f;
        st->speed = def->speed;
        st->flags = 0;
        st->loops = 0;
        if (def->flags & 0x1) {
            st->loopStart = EftSprPack_GetLoopStartFrame(def);
            st->lastFrame = EftSprPack_GetLoopEndFrame(def);
            st->loops = def->loopCount;
        }
        st++;
        def++;
    }
}


void EftSprAnim_WrapDegrees(Vec4 *v) {
    if (v->x > 0xb40000p-15f) {
        v->x -= 0xb40000p-15f;
    }
    if (v->x < 0x0p0f) {
        v->x += 0xb40000p-15f;
    }
    if (v->y > 0xb40000p-15f) {
        v->y -= 0xb40000p-15f;
    }
    if (v->y < 0x0p0f) {
        v->y += 0xb40000p-15f;
    }
    if (v->z > 0xb40000p-15f) {
        v->z -= 0xb40000p-15f;
    }
    if (v->z < 0x0p0f) {
        v->z += 0xb40000p-15f;
    }
}


s32 EftSprAnim_BuildDirMtx(EftAeMtx *out, Vec4 *dir) {
    Vec4 up;
    Vec4 right;
    Vec4 fwd;

    Vec4_Set(&up, 0x0p0f, (-0x800000p-23f), 0x0p0f, 0x0p0f);
    if (dir->x == 0x0p0f && dir->y == (-0x800000p-23f) && dir->z == 0x0p0f) {
        Vec4_Set(&up, 0x0p0f, 0x0p0f, (-0x800000p-23f), 0x0p0f);
    }
    if (dir->x == 0x0p0f && dir->y == (-0x800000p-23f) && dir->z == 0x0p0f) {
        Vec4_Set(&up, 0x0p0f, 0x0p0f, 0x800000p-23f, 0x0p0f);
    }
    Vec3_Normalize(&fwd, dir);
    if (fwd.x == 0x0p0f && fwd.y == 0x0p0f && fwd.z == 0x0p0f) {
        return 0;
    }
    Vec3_Cross(&right, &up, &fwd);
    Vec3_Normalize(&right, &right);
    Vec3_Cross(&up, &right, &fwd);
    Vec3_Normalize(&up, &up);
    Mtx_StoreIdentity(out);
    out->m[0][0] = right.x;
    out->m[0][1] = right.y;
    out->m[0][2] = right.z;
    out->m[1][0] = up.x;
    out->m[1][1] = up.y;
    out->m[1][2] = up.z;
    out->m[2][0] = fwd.x;
    out->m[2][1] = fwd.y;
    out->m[2][2] = fwd.z;
    return 1;
}


s32 EftSprAnim_BuildMatrices(EftSprAnim *anim, EftAeMtx *oriented, EftAeMtx *billboard) {
    EftAeMtx dirM;
    EftAeMtx scaleM;
    EftAeMtx m;

    Mtx_StoreIdentity(oriented);
    Mtx_StoreIdentity(&scaleM);
    Mtx_StoreIdentity(&dirM);
    Mtx_StoreIdentity(&m);
    EftSprAnim_BuildDirMtx(&dirM, &anim->dir);
    Mtx_ScaleDiag(&scaleM, &scaleM, &anim->scale);
    Mtx_Mul(&m, &dirM, &scaleM);
    *oriented = m;
    oriented->m[3][0] = oriented->m[3][1] = oriented->m[3][2] = 0x0p0f;
    Mtx_InverseRT(billboard, &gBtlCamView->view);
    billboard->m[3][0] = billboard->m[3][1] = billboard->m[3][2] = 0x0p0f;
    Mtx_Mul(billboard, billboard, &scaleM);
    return 1;
}




int Port_EftSprAnimTerrainContact(void *raw, int owner, int technique, float *floorOffset, int *floorAge) {
    EftSprAnim * __ptr32 __uptr anim = raw;
    EftSprLayer * __ptr32 __uptr layer;
    EftSprLayerDef * __ptr32 __uptr def;
    EftAeMtx orientation, scaleMatrix, scaledOrientation;
    Vec4 offset, center, size;
    StgColSeg segment;
    StgColHit * __ptr32 __uptr hit;
    TdEvent event = {0};
    float t, radius, water;
    int turlesScenery = 0;
    int mountainRoad = 0;
    int key;
    extern int BtlStage_GetWaterLevel(float *);

    if (!Port_TerrainEnabled() || !anim->slot)
        return 0;
    layer = &anim->slot->layer[0];
    def = layer->def;
    if (!def || layer->alpha <= 0x0p0f || (layer->flags & 1))
        return 0;
    key = EftSprPack_FindKey(def, (int)layer->frame);
    if (key < 0)
        return 0;
    t = EftSprPack_GetKeyT(def, (int)layer->frame, key);
    Vec3_Lerp(&offset, &def->keys[key + 1].pos, &def->keys[key].pos, t);
    Vec3_Lerp(&size, &def->keys[key + 1].scale, &def->keys[key].scale, t);
    radius = 0xa00000p-21f * td_min(size.x * anim->scale.x, size.y * anim->scale.y);
    if (!((__builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (radius), double), __fpclassify(radius), __builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (radius), float), __fpclassifyf(radius), __builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (radius), long double), __fpclassifyl(radius), (__builtin_trap(),0)))) & 0x0100) == 0) || radius < 0x800000p-23f)
        return 0;
    Mtx_StoreIdentity(&orientation);
    EftSprAnim_BuildDirMtx(&orientation, &anim->dir);
    Mtx_StoreIdentity(&scaleMatrix);
    Mtx_ScaleDiag(&scaleMatrix, &scaleMatrix, &anim->scale);
    Mtx_Mul(&scaledOrientation, &orientation, &scaleMatrix);
    Mtx_MulVec4(&center, &scaledOrientation, &offset);
    Vec3_Add(&center, &center, &anim->pos);
    segment.a = (StgColVec){center.x, center.y, center.z, 0x800000p-23f};
    segment.b = segment.a;
    segment.b.y += radius;
    {
        extern int Battle_GetStage(void), EftShot_TestBits(int, unsigned int);
        extern int Port_LocalCinematicsEnabled(void);
        extern float BtlStage_GetBottom(void);
        const int stage = Battle_GetStage();
        const int local = Port_LocalCinematicsEnabled();
        if (local && technique == 614 && *floorAge == 0 && EftShot_TestBits(owner, 0x10))
            *floorAge = 1;
        if (local && (technique == 698 || *floorAge > 0) &&
            (stage == 1 || stage == 5 || (stage == 10 && technique == 698))) {
            StgColSeg below = segment;
            float desired = 0x0p0f;
            int found = 0;
            float gap = 0x0p0f;
            extern void Port_Dbg3(const char *, int, int, int, int);
            extern unsigned int gGsFrame;
            turlesScenery = technique == 698;
            mountainRoad = stage == 10;
            below.b.y = BtlStage_GetBottom();
            if (below.b.y > below.a.y && StgCol_TraceSegment(&below)) {
                const StgColHit * __ptr32 __uptr floor = StgCol_GetHit();
                if ((floor->obj < 0 || technique == 698) && floor->poly.nrm.y < (-0xd1eb85p-24f) &&
                    !(BtlStage_GetWaterLevel(&water) && floor->pos.y >= water)) {
                    found = 1;
                    gap = floor->pos.y - center.y - radius;
                    if (gap > 0x0p0f)
                        desired = gap + 0x800000p-25f;
                }
            }
            {

                const float t = ({ __auto_type __r2l1 = (0x800000p-23f); __auto_type __r2l2 = (0x0p0f); __auto_type __r2l3 = ((technique == 698 ? layer->frame : (float)(*floorAge)++) / 0x800000p-20f); td_clamp(__r2l3, __r2l2, __r2l1); });
                *floorOffset = found ? desired * t * t * (0xc00000p-22f - 0x800000p-22f * t) : 0x0p0f;
            }
            Port_Dbg3("case06 floor frame layer/last/found", gGsFrame,
                      (int)layer->frame, (int)layer->lastFrame, found);
            Port_Dbg3("case06 floor gap/offset/centerY/radius x100", (int)(gap*0xc80000p-17f),
                      (int)(*floorOffset*0xc80000p-17f), (int)(center.y*0xc80000p-17f), (int)(radius*0xc80000p-17f));
            segment.a.y += *floorOffset;
            segment.b.y += *floorOffset;
            center.y += *floorOffset;
        }
    }
    if (turlesScenery) {
        extern int Port_Case06BreakSphere(const StgColSphere *);
        StgColSphere sphere = {segment.a, radius, radius * radius, {0x0p0f, 0x0p0f}};
        Port_Case06BreakSphere(&sphere);
    }
    if (!StgCol_TraceSegment(&segment)) {
        StgColSeg upper = segment;
        if (!mountainRoad)
            return 0;

        upper.a.y -= radius;
        upper.b.y = segment.a.y;
        if (!StgCol_TraceSegment(&upper))
            return 0;
    }
    hit = StgCol_GetHit();
    if (hit->obj >= 0 || hit->poly.nrm.y >= (-0xd1eb85p-24f) ||
        (BtlStage_GetWaterLevel(&water) && hit->pos.y >= water))
        return 0;
    event.owner = owner;
    event.fx = 12;
    event.ax = event.bx = hit->pos.x;
    event.az = event.bz = hit->pos.z;
    event.ay = hit->pos.y;
    event.sx = -hit->poly.nrm.x / hit->poly.nrm.y;
    event.sz = -hit->poly.nrm.z / hit->poly.nrm.y;
    event.r = td_clamp(radius * 0x8cccccp-24f, 0xa00000p-20f, 0xb40000p-16f);
    event.depth = event.r * 0xb33333p-25f;
    {
        extern void Port_Dbg3(const char *, int, int, int, int);
        extern unsigned int gGsFrame;
        extern void Port_Case06TurlesFloorImpact(unsigned int);
        extern u64 Port_Case06SphereObjectMask(const StgColSphere *);
        if (technique == 698) {
            StgColSphere sphere = {segment.a, radius, radius * radius, {0x0p0f, 0x0p0f}};
            const u64 touching = Port_Case06SphereObjectMask(&sphere);
            sphere.radius += 0xc00000p-19f;
            sphere.radiusSq = sphere.radius * sphere.radius;
            const u64 nearby = Port_Case06SphereObjectMask(&sphere);
            Port_Dbg3("case06 sphere objects touchingLo/Hi nearby24Lo/Hi", (int)touching,
                      (int)(touching >> 32), (int)nearby, (int)(nearby >> 32));
        }
        int result = Port_TerrainImpact(&event);
        if (technique == 698) {
            Port_Case06TurlesFloorImpact(gGsFrame);
        }
        Port_Dbg3("cinematic sphere floor frame centerY100 radius100 result", gGsFrame,
                  (int)(center.y * 0xc80000p-17f), (int)(radius * 0xc80000p-17f), result);
    }
    return 1;
}



int Port_Case06Support(const f32 *pos, f32 referenceY, f32 *floorY, int *object) {
    extern f32 BtlStage_GetBottom(void);
    StgColSeg ray = {{pos[0], referenceY - 0x800000p-20f, pos[2], 0x800000p-23f},
                     {pos[0], BtlStage_GetBottom(), pos[2], 0x800000p-23f}};
    const StgColHit * __ptr32 __uptr hit;
    f32 water;
    if (ray.b.y <= ray.a.y || !StgCol_TraceSegment(&ray))
        return 0;
    hit = StgCol_GetHit();
    if (hit->poly.nrm.y >= (-0xd1eb85p-24f) || (BtlStage_GetWaterLevel(&water) && hit->pos.y >= water))
        return 0;
    *floorY = hit->pos.y;
    if (object)
        *object = hit->obj;
    return 1;
}

int Port_Case06BreakSupport(const f32 *pos, f32 previous, f32 proposed, int object) {
    extern int Port_Case06BreakObject(int, const StgColVec *);
    StgColSeg segment = {{pos[0], previous - 0x800000p-25f, pos[2], 0x800000p-23f},
                         {pos[0], proposed + 0x800000p-25f, pos[2], 0x800000p-23f}};
    StgColHit hit;
    if (object < 0 || proposed <= previous || !StgCol_TraceSegment(&segment))
        return 0;
    hit = *StgCol_GetHit();
    return hit.obj == object && Port_Case06BreakObject(object, &hit.pos);
}




void EftSprAnim_DrawLayer(EftSprLayerDef *def, s32 frame, s32 time, EftAeTexSet32 *tex, EftAeMtx *m,
                          EftAeMtx *oriented, Vec4 *pos, Vec4 *spin, Vec4 *color, s32 mode, s32 rand1, s32 rand2) {
    EftSprAnim_DrawLayerAt(m, oriented, pos, def, frame, time, tex, spin, color, mode, rand1, rand2);
}






void EftSprAnim_DrawLayerAt(EftAeMtx *m, EftAeMtx *oriented, Vec4 *objPos, EftSprLayerDef *def, s32 frame, s32 time,
                            EftAeTexSet32 *tex, Vec4 *spin, Vec4 *color, s32 mode, s32 rand1, s32 rand2) {
    Vec4 pos;
    Vec4 rot;
    Vec4 scale;
    Vec4 col;
    Vec4 ca;
    Vec4 cb;
    Vec4 corner[4];
    Vec4 uv[4];
    Vec4 colors[4];
    EftAeMtx local;
    EftAeMtx world;
    Vec4 center;
    EftAeScr scr;
    EftSprKey * __ptr32 __uptr k;
    EftSprKey * __ptr32 __uptr kn;
    EftAeRegPkt * __ptr32 __uptr p;
    OtEntry * __ptr32 __uptr e;
    f32 t;
    s32 key;
    s32 cell;
    s32 z;
    s32 otLayer;
    s32 lay;
    s32 i;

    key = EftSprPack_FindKey(def, frame);
    if (key == -1) {
        return;
    }
    t = EftSprPack_GetKeyT(def, frame, key);
    Vec3_Lerp(&pos, &def->keys[key + 1].pos, &def->keys[key].pos, t);
    Vec3_Lerp(&rot, &def->keys[key + 1].rot, &def->keys[key].rot, t);
    Vec3_Lerp(&scale, &def->keys[key + 1].scale, &def->keys[key].scale, t);
    k = (EftSprKey * __ptr32 __uptr )((key << 6) + (u32)def->keys);
    kn = k + 1;
    ca.x = kn->color[0];
    ca.y = kn->color[1];
    ca.z = kn->color[2];
    ca.w = kn->color[3];
    cb.x = k[0].color[0];
    cb.y = k[0].color[1];
    cb.z = k[0].color[2];
    cb.w = k[0].color[3];
    Vec4_Lerp(&col, &ca, &cb, t);
    Vec4_Mul(&col, &col, color);
    if (def->flags & (0x100 | 0x200 | 0x400)) {
        EftSprAnim_Jitter(&scale, def, frame, rand1, rand2);
    }
    if (def->flags & 0x40) {
        rot = *spin;
    }
    rot.x = EftMath_WrapAngle(rot.x * 0xc90fdap-22f / 0xb40000p-16f);
    rot.y = EftMath_WrapAngle(rot.y * 0xc90fdap-22f / 0xb40000p-16f);
    rot.z = EftMath_WrapAngle(rot.z * 0xc90fdap-22f / 0xb40000p-16f);
    Mtx_StoreIdentity(&local);
    Mtx_ScaleDiag(&local, &local, &scale);
    Mtx_RotateXYZ(&local, &local, &rot);
    Mtx_Mul(&world, m, &local);
    Mtx_MulVec4(&center, oriented, &pos);
    Vec3_Add(&center, &center, objPos);
    Vec4_Set(&corner[0], (-0xa00000p-21f), (-0xa00000p-21f), 0x0p0f, 0x800000p-23f);
    Vec4_Set(&corner[1], 0xa00000p-21f, (-0xa00000p-21f), 0x0p0f, 0x800000p-23f);
    Vec4_Set(&corner[2], (-0xa00000p-21f), 0xa00000p-21f, 0x0p0f, 0x800000p-23f);
    Vec4_Set(&corner[3], 0xa00000p-21f, 0xa00000p-21f, 0x0p0f, 0x800000p-23f);
    Vec4_Set(&uv[0], 0x0p0f, 0x0p0f, 0x800000p-23f, 0x800000p-23f);
    Vec4_Set(&uv[1], 0x800000p-23f, 0x0p0f, 0x800000p-23f, 0x800000p-23f);
    Vec4_Set(&uv[2], 0x0p0f, 0x800000p-23f, 0x800000p-23f, 0x800000p-23f);
    Vec4_Set(&uv[3], 0x800000p-23f, 0x800000p-23f, 0x800000p-23f, 0x800000p-23f);
    Vec4_Set(&colors[0], col.x, col.y, col.z, col.w);
    Vec4_Set(&colors[1], col.x, col.y, col.z, col.w);
    Vec4_Set(&colors[2], col.x, col.y, col.z, col.w);
    Vec4_Set(&colors[3], col.x, col.y, col.z, col.w);
    for (i = 0; i < 4; i++) {
        Mtx_MulVec4(&corner[i], &world, &corner[i]);
        Vec3_Add(&corner[i], &corner[i], &center);
        corner[i].w = 0x800000p-23f;
    }
    cell = 0;
    if (def->flags & 0x10) {
        s32 on = def->blinkOn;
        s32 off = def->blinkOff;
        s32 step = def->gridStep;
        s32 n;

        if (on + off != 0 && (time >> 1) % (on + off) >= on) {
            return;
        }
        n = EftSprAnim_GetGridCells(def->grid);
        if (def->flags & 0x20) {
            cell = rand1 % n;
        } else if (step != 0) {
            cell = (time >> 1) / step % n;
        }
        EftSprAnim_SetGridUv(uv, def->grid, cell);
    } else if (def->flags & 0x80) {
        s32 step = def->gridStep;

        if (step > 0) {
            s32 on = def->blinkOn + rand1 % step;
            s32 off = def->blinkOff + rand2 % step;

            if (on + off != 0 && (frame >> 1) % (on + off) >= on) {
                return;
            }
        }
    }
    Vu0Cur_ProjectPoint(&scr, &center);
    z = scr.z >> 8;
    if (mode == 2) {
        z = 0xFFF;
    }
    otLayer = def->otLayer;
    lay = otLayer;
    if (otLayer >= 2) {
        lay = otLayer - 2;
    }
    if (z < 0) {
        e = &gOtZ[0].layer[lay];
    } else if (z >= 0x1000) {
        e = &gOtZ[0xFFF].layer[lay];
    } else {
        e = &gOtZ[z].layer[lay];
    }
    p = (EftAeRegPkt * __ptr32 __uptr )gOtCur;
    gOtCur = (u32 * __ptr32 __uptr )(p + 1);
    p->h.tag = 0x20000003;
    p->h.vif0 = 0x10000000;
    p->h.vif1 = 0x50000003;
    p->h.gif0 = 0x1000000000008002;
    p->h.gif1 = 0xE;
    p->reg0 = 8;
    p->reg1 = 9;
    p->h.next = 0;
    p->data0 = 0;
    p->data1 = 0;
    e->tail->next = (OtPrim * __ptr32 __uptr )p;
    e->tail = (OtPrim * __ptr32 __uptr )p;
    if (def->flags & 0x8) {
        EftSprAnim_DrawQuadSubdiv(tex->tex[def->tex].tex0, corner, uv, colors, otLayer, z, mode);
    } else {
        EftSprAnim_DrawQuad(tex->tex[def->tex].tex0, corner, uv, colors, otLayer, z, mode);
    }
}



void EftSprAnim_Jitter(Vec4 *scale, EftSprLayerDef *def, s32 frame, s32 rand1, s32 rand2) {
    s32 on = 0;

    if (def->jitterPeriod > 0) {
        on = frame % def->jitterPeriod == 0;
    }
    if ((def->flags & 0x100) && def->jitterX > 0 && on) {
        f32 d = (rand1 % def->jitterX) * 0x83126ep-33f;

        scale->x += d;
        scale->y += d;
    }
    if ((def->flags & 0x200) && def->jitterX > 0 && on) {
        scale->x += (rand1 % def->jitterX) * 0x83126ep-33f;
    }
    if ((def->flags & 0x400) && def->jitterY > 0 && on) {
        scale->y += (rand2 % def->jitterY) * 0x83126ep-33f;
    }
}


s32 EftSprAnim_GetGridCells(s32 grid) {
    s32 n = 0;

    switch (grid) {
    case 0:
        n = 4;
        break;
    case 1:
        n = 8;
        break;
    case 2:
        n = 16;
        break;
    case 3:
        n = 9;
        break;
    }
    return n;
}


void EftSprAnim_SetGridUv(Vec4 *uv, s32 grid, s32 cell) {
    switch (grid) {
    case 0:
        uv[0].x = gEftSprGridUv2x2[cell][0];
        uv[0].y = gEftSprGridUv2x2[cell][1];
        uv[1].x = gEftSprGridUv2x2[cell][2];
        uv[1].y = gEftSprGridUv2x2[cell][1];
        uv[2].x = gEftSprGridUv2x2[cell][0];
        uv[2].y = gEftSprGridUv2x2[cell][3];
        uv[3].x = gEftSprGridUv2x2[cell][2];
        uv[3].y = gEftSprGridUv2x2[cell][3];
        break;
    case 1:
        uv[0].x = gEftSprGridUv4x2[cell][0];
        uv[0].y = gEftSprGridUv4x2[cell][1];
        uv[1].x = gEftSprGridUv4x2[cell][2];
        uv[1].y = gEftSprGridUv4x2[cell][1];
        uv[2].x = gEftSprGridUv4x2[cell][0];
        uv[2].y = gEftSprGridUv4x2[cell][3];
        uv[3].x = gEftSprGridUv4x2[cell][2];
        uv[3].y = gEftSprGridUv4x2[cell][3];
        break;
    case 2:
        uv[0].x = gEftSprGridUv4x4[cell][0];
        uv[0].y = gEftSprGridUv4x4[cell][1];
        uv[1].x = gEftSprGridUv4x4[cell][2];
        uv[1].y = gEftSprGridUv4x4[cell][1];
        uv[2].x = gEftSprGridUv4x4[cell][0];
        uv[2].y = gEftSprGridUv4x4[cell][3];
        uv[3].x = gEftSprGridUv4x4[cell][2];
        uv[3].y = gEftSprGridUv4x4[cell][3];
        break;
    case 3:
        uv[0].x = gEftSprGridUv3x3[cell][0];
        uv[0].y = gEftSprGridUv3x3[cell][1];
        uv[1].x = gEftSprGridUv3x3[cell][2];
        uv[1].y = gEftSprGridUv3x3[cell][1];
        uv[2].x = gEftSprGridUv3x3[cell][0];
        uv[2].y = gEftSprGridUv3x3[cell][3];
        uv[3].x = gEftSprGridUv3x3[cell][2];
        uv[3].y = gEftSprGridUv3x3[cell][3];
        break;
    }
}
# 1057 "/tmp/bt3-regresiones-ea69fb99-v2/port/build/gen/src/src/battle/eft_ae.c"
static inline void EftSprAnim_QueueTri(EftAeScr *v0, EftAeScr *v1, EftAeScr *v2, Vec4 *c0, Vec4 *c1, Vec4 *c2,
                                       Vec4 *uv0, Vec4 *uv1, Vec4 *uv2, s32 otLayer, s32 z, u64 tex0, s32 mode, s8 ctx) {
    s32 abe = 1;
    s32 l;
    EftAeTriPkt * __ptr32 __uptr p;
    OtEntry * __ptr32 __uptr e;

    if (c0->w <= 0x0p0f && c1->w <= 0x0p0f && c2->w <= 0x0p0f) {
        return;
    }
    p = (EftAeTriPkt * __ptr32 __uptr )gOtCur;
    gOtCur = (u32 * __ptr32 __uptr )(p + 1);
    p->prim = ((u64)abe << 6) | ((u64)ctx << 9) | 0x1B;
    p->h.gif1 = ((u64)ctx << 4) + ((u64)ctx << 48) + ((u64)ctx << 8) + 0xF8421421421860;
    p->h.vif1 = 0x50000008;
    p->h.tag = 0x20000008;
    p->h.vif0 = 0x10000000;
    p->h.gif0 = 0xE400000000008001;
    p->clamp = 5;
    p->h.next = 0;
    p->pad = 0;
    p->clampEnd = 0;
    p->v[0].rgba[0] = c0->x;
    p->v[0].rgba[1] = c0->y;
    p->v[0].rgba[2] = c0->z;
    p->v[0].rgba[3] = c0->w;
    p->v[0].q = uv0->z;
    p->v[1].rgba[0] = c1->x;
    p->v[1].rgba[1] = c1->y;
    p->v[1].rgba[2] = c1->z;
    p->v[1].rgba[3] = c1->w;
    p->v[1].q = uv1->z;
    p->v[2].rgba[0] = c2->x;
    p->v[2].rgba[1] = c2->y;
    p->v[2].rgba[2] = c2->z;
    p->v[2].rgba[3] = c2->w;
    p->v[2].q = uv2->z;
    p->tex0 = tex0;
    p->v[0].s = uv0->x;
    p->v[0].t = uv0->y;
    p->v[1].s = uv1->x;
    p->v[1].t = uv1->y;
    p->v[2].s = uv2->x;
    p->v[2].t = uv2->y;
    if (mode != 0) {
        p->v[0].xyz.x = v0->x;
        p->v[0].xyz.y = v0->y;
        p->v[0].xyz.z = 0xFFFFFF;
        p->v[0].xyz.f = 0xFF;
        p->v[1].xyz.x = v1->x;
        p->v[1].xyz.y = v1->y;
        p->v[1].xyz.z = 0xFFFFFF;
        p->v[1].xyz.f = 0xFF;
        p->v[2].xyz.x = v2->x;
        p->v[2].xyz.y = v2->y;
        p->v[2].xyz.z = 0xFFFFFF;
        p->v[2].xyz.f = 0xFF;
    } else {
        p->v[0].xyz.x = v0->x;
        p->v[0].xyz.y = v0->y;
        p->v[0].xyz.z = v0->z;
        p->v[0].xyz.f = 0xFF;
        p->v[1].xyz.x = v1->x;
        p->v[1].xyz.y = v1->y;
        p->v[1].xyz.z = v1->z;
        p->v[1].xyz.f = 0xFF;
        p->v[2].xyz.x = v2->x;
        p->v[2].xyz.y = v2->y;
        p->v[2].xyz.z = v2->z;
        p->v[2].xyz.f = 0xFF;
    }
    l = otLayer;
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


static inline void EftSprAnim_DrawTriClip(EftAeClipVtx *poly, s32 otLayer, s32 z, u64 tex0, s32 mode) {




    EftAeClipVtx portPoly[16];
    __builtin_memcpy(portPoly, poly, 3 * sizeof(EftAeClipVtx));
    poly = portPoly;

    EftAeScr scr[9];
    Vec4 stq[9];
    Vec4 * __ptr32 __uptr plane;
    s32 n = 3;
    s32 i;

    EftGfx_UpdateClipPlanes();
    plane = EftGfx_GetClipPlanes();
    for (i = 0; i < 5; i++) {
        n = ClipPoly_ClipPlane(poly, plane, n);
        plane++;
    }
    if (n != 0) {
        s8 ctx;

        ClipPoly_ProjectCur(scr, stq, poly, n);
        ctx = otLayer >= 2;
        for (i = 2; i < n; i++) {
            if (scr[0].z > 0xFFFFFF) {
                scr[0].z = 0xFFFFFF;
            }
            if (scr[i - 1].z > 0xFFFFFF) {
                scr[i - 1].z = 0xFFFFFF;
            }
            if (scr[i].z > 0xFFFFFF) {
                scr[i].z = 0xFFFFFF;
            }
            EftSprAnim_QueueTri(&scr[0], &scr[i - 1], &scr[i], &poly[0].col, &poly[i - 1].col, &poly[i].col,
                                &stq[0], &stq[i - 1], &stq[i], otLayer, z, tex0, mode, ctx);
        }
    }
}


void EftSprAnim_DrawQuad(u64 tex0, Vec4 *corner, Vec4 *uv, Vec4 *color, s32 otLayer, s32 z, s32 mode) {
    EftAeClipVtx poly[9];
    s32 j;

    memset(poly, 0, sizeof(poly));
    for (j = 0; j < 2; j++) {
        ClipVtx_SetArray(poly, &corner[j], &uv[j], &color[j], 3);
        EftSprAnim_DrawTriClip(poly, otLayer, z, tex0, mode);
    }
}

void EftSprAnim_DrawQuadSubdiv(u64 tex0, Vec4 *corner, Vec4 *uv, Vec4 *color, s32 otLayer, s32 z, s32 mode) {
    Vec4 quarter[4];
    Vec4 sub[4];
    Vec4 subUv[4];
    Vec4 off[4];
    EftAeClipVtx poly[15];
    s32 q;
    s32 k;
    s32 j;

    quarter[0].x = corner[0].x;
    quarter[0].y = corner[0].y;
    quarter[0].z = corner[0].z;
    quarter[0].w = 0x800000p-23f;
    quarter[1].x = (corner[0].x + corner[1].x) * 0x800000p-24f;
    quarter[1].y = (corner[0].y + corner[1].y) * 0x800000p-24f;
    quarter[1].z = (corner[0].z + corner[1].z) * 0x800000p-24f;
    quarter[1].w = 0x800000p-23f;
    quarter[2].x = (corner[0].x + corner[2].x) * 0x800000p-24f;
    quarter[2].y = (corner[0].y + corner[2].y) * 0x800000p-24f;
    quarter[2].z = (corner[0].z + corner[2].z) * 0x800000p-24f;
    quarter[2].w = 0x800000p-23f;
    quarter[3].x = (corner[0].x + corner[3].x) * 0x800000p-24f;
    quarter[3].y = (corner[0].y + corner[3].y) * 0x800000p-24f;
    quarter[3].z = (corner[0].z + corner[3].z) * 0x800000p-24f;
    quarter[3].w = 0x800000p-23f;
    off[0].x = 0x0p0f;
    off[0].y = 0x0p0f;
    off[0].z = 0x0p0f;
    off[1].x = quarter[1].x - corner[0].x;
    off[1].y = quarter[1].y - corner[0].y;
    off[1].z = quarter[1].z - corner[0].z;
    off[2].x = quarter[2].x - corner[0].x;
    off[2].y = quarter[2].y - corner[0].y;
    off[2].z = quarter[2].z - corner[0].z;
    off[3].x = quarter[3].x - corner[0].x;
    off[3].y = quarter[3].y - corner[0].y;
    off[3].z = quarter[3].z - corner[0].z;
    for (q = 0; q < 4; q++) {
        for (k = 0; k < 4; k++) {
            Vec3_Add(&sub[k], &quarter[k], &off[q]);
            Vec4_Copy(&subUv[k], &uv[gEftSprSubdivCorner[q][k]]);
            sub[k].w = 0x800000p-23f;
            subUv[k].z = 0x800000p-23f;
            subUv[k].w = 0x800000p-23f;
        }
        for (j = 0; j < 2; j++) {
            ClipVtx_SetArray(poly, &sub[j], &subUv[j], &color[j], 3);
            EftSprAnim_DrawTriClip(poly, otLayer, z, tex0, mode);
        }
    }
}






EftSprPack *EftSprPack_Get(EftSprPack *pack) {
    EftSprPack_IsValid(pack);
    return pack;
}


void EftSprPack_Bind(EftSprPack *pack) {
    EftSprLayerDef * __ptr32 __uptr def = EftSprPack_GetLayers(pack);
    EftSprKey * __ptr32 __uptr key = (EftSprKey * __ptr32 __uptr )((u8 * __ptr32 __uptr )pack + pack->keysOfs);
    s32 i;

    for (i = 0; i < pack->layerCount; i++) {
        def->keys = key;
        key += def->keyCount;
        def++;
    }
}


s32 EftSprPack_GetLayerCount(EftSprPack *pack) {
    EftSprPack_IsValid(pack);
    return pack->layerCount;
}


EftSprLayerDef *EftSprPack_GetLayers(EftSprPack *pack) {
    EftSprPack_IsValid(pack);
    return pack->layer;
}


s32 EftSprPack_GetLoopEndFrame(EftSprLayerDef *def) {
    return def->keys[def->loopEndKey].frame;
}


s32 EftSprPack_GetLoopStartFrame(EftSprLayerDef *def) {
    return def->keys[def->loopStartKey].frame;
}


s32 EftSprPack_GetKeyCount(EftSprLayerDef *def) {
    return def->keyCount;
}


s32 EftSprPack_FindKey(EftSprLayerDef *def, s32 frame) {
    s32 found = -1;
    s32 i;

    for (i = 0; i < def->keyCount - 1; i++) {
        if (frame >= def->keys[i].frame && frame <= def->keys[i + 1].frame) {
            found = i;
            break;
        }
    }
    return found;
}


f32 EftSprPack_GetKeyT(EftSprLayerDef *def, s32 frame, s32 key) {
    f32 zero = 0x0p0f;
    f32 t;

    if (key < 0) {
        return zero;
    }
    {
        s32 first = def->keys[key].frame;
        f32 span = def->keys[key + 1].frame - first;
        f32 at = frame - first;

        t = 0x800000p-23f;
        if (span != zero) {
            t = at / span;
        }
    }
    return t;
}


s32 EftSprPack_GetFirstFrame(EftSprLayerDef *def) {
    return def->keys[0].frame;
}


s32 EftSprPack_GetLastFrame(EftSprLayerDef *def) {
    return def->keys[def->keyCount - 1].frame;
}


s32 EftSprPack_IsValid(EftSprPack *pack) {
    return pack->magic == 0x30303056;
}


void BtlTaskList_UpdateRoot(void) {
    BtlTaskList_Update(gBtlTaskRoot);
}



void BtlTaskList_Update(BtlTaskList *list) {
    BtlTask * __ptr32 __uptr task = list->head;
    BtlTask * __ptr32 __uptr next;

    while (task != 0) {
        if (task->cls->update != 0) {
            gBtlTaskCur = task;
            ((__typeof__(*(task->cls->update)) *)(task->cls->update))(task);
            if (task->cls->draw != 0) {
                ((BtlTaskBits * __ptr32 __uptr )(task))->updated = 1;
            }
        }
        next = task->next;
        if (((BtlTaskBits * __ptr32 __uptr )(task))->dead) {
            BtlTask_Kill(task);
        } else if (task->child != 0) {
            BtlTaskList_Update(task->child);
        }
        task = next;
    }
}


void BtlTaskList_PostUpdate(BtlTaskList *list) {
    BtlTask * __ptr32 __uptr task = list->head;
    BtlTask * __ptr32 __uptr next;

    while (task != 0) {
        if (task->cls->postUpdate != 0) {
            ((__typeof__(*(task->cls->postUpdate)) *)(task->cls->postUpdate))(task);
        }
        next = task->next;
        if (!((BtlTaskBits * __ptr32 __uptr )(task))->dead && task->child != 0) {
            BtlTaskList_PostUpdate(task->child);
        }
        task = next;
    }
}



void BtlTaskList_Reset(BtlTaskList *list, s32 mask) {
    BtlTask * __ptr32 __uptr task = list->head;
    BtlTask * __ptr32 __uptr next;

    while (task != 0) {
        if (mask == 0) {
            if (task->cls->reset != 0) {
                ((__typeof__(*(task->cls->reset)) *)(task->cls->reset))(task);
            }
        } else if (mask == 0x800 && (task->tag & 0x800)) {
            if (task->cls->reset != 0) {
                ((__typeof__(*(task->cls->reset)) *)(task->cls->reset))(task);
            }
        } else if (mask == 0x1000 && (task->tag & 0x1000)) {
            if (task->cls->reset != 0) {
                ((__typeof__(*(task->cls->reset)) *)(task->cls->reset))(task);
            }
        } else if (mask == 0x2000 && (task->tag & 0x2000)) {
            if (task->cls->reset != 0) {
                ((__typeof__(*(task->cls->reset)) *)(task->cls->reset))(task);
            }

        } else if (((u32)mask & 0x01f00000u) != 0 && (task->tag & 0x01f00000u) == ((u32)mask & 0x01f00000u)) {
            if (task->cls->reset != 0) {
                ((__typeof__(*(task->cls->reset)) *)(task->cls->reset))(task);
            }

        }
        next = task->next;
        if (((BtlTaskBits * __ptr32 __uptr )(task))->dead) {
            BtlTask_Kill(task);
        } else if (task->child != 0) {
            BtlTaskList_Reset(task->child, mask);
        }
        task = next;
    }
}


void BtlTaskList_Draw(BtlTaskList *list) {
    BtlTask * __ptr32 __uptr task = list->head;
    BtlTask * __ptr32 __uptr next;

    while (task != 0) {
        if (task->cls->draw != 0 && ((BtlTaskBits * __ptr32 __uptr )(task))->updated) {
            ((__typeof__(*(task->cls->draw)) *)(task->cls->draw))(task);
        }
        next = task->next;
        if (!((BtlTaskBits * __ptr32 __uptr )(task))->dead && task->child != 0) {
            BtlTaskList_Draw(task->child);
        }
        task = next;
    }
}


void BtlTaskList_CreateRoot(u32 count, u32 workSize) {
    gBtlTaskRoot = BtlTaskList_Create(0, count, workSize);
}


BtlTaskList *BtlTask_CreateChildList(BtlTask *task, u32 count, u32 workSize) {
    return task->child = BtlTaskList_Create(task, count, workSize);
}


BtlTaskList *BtlTask_CreateChildListCur(u32 count, u32 workSize) {
    gBtlTaskCur->child = BtlTaskList_Create(gBtlTaskCur, count, workSize);
    return gBtlTaskCur->child;
}



BtlTaskList *BtlTaskList_Create(BtlTask *parent, u32 count, u32 workSize) {
    BtlTaskList * __ptr32 __uptr list;
    BtlTask * __ptr32 __uptr task;
    u8 * __ptr32 __uptr work;
    u16 i;

    if (parent != 0 && parent->child != 0) {
        return 0;
    }
    list = ({ __auto_type __r2l4 = (sizeof(BtlTaskList)); __auto_type __r2l5 = (BtlPool_GetCurrent()); BtlPool_Alloc(__r2l5, __r2l4); });
    if (list == 0) {
        return 0;
    }
    task = 0;
    if (count != 0) {
        task = ({ __auto_type __r2l6 = (count * sizeof(BtlTask)); __auto_type __r2l7 = (BtlPool_GetCurrent()); BtlPool_Alloc(__r2l7, __r2l6); });
    }
    if (task == 0) {
        ({ __auto_type __r2l8 = (list); __auto_type __r2l9 = (BtlPool_GetCurrent()); BtlPool_Free(__r2l9, __r2l8); });
        return 0;
    }
    workSize = (workSize + 3) / 4 * 4;
    work = 0;
    if (workSize != 0) {
        work = ({ __auto_type __r2l10 = (workSize * count); __auto_type __r2l11 = (BtlPool_GetCurrent()); BtlPool_Alloc(__r2l11, __r2l10); });
        if (work == 0) {
            ({ __auto_type __r2l12 = (task); __auto_type __r2l13 = (BtlPool_GetCurrent()); BtlPool_Free(__r2l13, __r2l12); });
            ({ __auto_type __r2l14 = (list); __auto_type __r2l15 = (BtlPool_GetCurrent()); BtlPool_Free(__r2l15, __r2l14); });
            return 0;
        }
    }
    list->parent = parent;
    list->head = 0;
    list->tail = 0;
    list->free = task;
    list->tasks = task;
    list->work = work;
    for (i = 0; i < count; i++) {
        task->index = i;
        task->work = work;
        if (work != 0) {
            work += workSize;
        }
        task->nextFree = task + 1;
        task->list = list;
        task++;
    }
    list->tasks[count - 1].nextFree = 0;
    return list;
}


void BtlTaskList_DestroyRoot(void) {
    BtlTaskList_Destroy(gBtlTaskRoot);
    gBtlTaskRoot = 0;
}


void BtlTask_DestroyChildList(BtlTask *task) {
    BtlTaskList_Destroy(task->child);
    task->child = 0;
}


void BtlTaskList_Destroy(BtlTaskList *list) {
    if (list != 0) {
        BtlTaskList_KillAll(list);
        if (list->work != 0) {
            ({ __auto_type __r2l16 = (list->work); __auto_type __r2l17 = (BtlPool_GetCurrent()); BtlPool_Free(__r2l17, __r2l16); });
        }
        ({ __auto_type __r2l18 = (list->tasks); __auto_type __r2l19 = (BtlPool_GetCurrent()); BtlPool_Free(__r2l19, __r2l18); });
        ({ __auto_type __r2l20 = (list); __auto_type __r2l21 = (BtlPool_GetCurrent()); BtlPool_Free(__r2l21, __r2l20); });
    }
}


BtlTask *BtlTaskList_AddFirst(BtlTaskList *list, BtlTaskCls *cls, void *arg) {
    BtlTask * __ptr32 __uptr task = list->free;

    list->tail = task;
    list->head = task;
    task->prev = 0;
    task->next = 0;
    list->free = task->nextFree;
    task->nextFree = 0;
    BtlTask_Init(task, cls, arg);
    return task;
}


BtlTask *BtlTaskList_AddHead(BtlTaskList *list, BtlTaskCls *cls, void *arg) {
    BtlTask * __ptr32 __uptr task;

    if (list->head == 0) {
        task = BtlTaskList_AddFirst(list, cls, arg);
    } else {
        task = BtlTask_AddBefore(list->head, cls, arg);
    }
    return task;
}


BtlTask *BtlTaskList_AddTail(BtlTaskList *list, BtlTaskCls *cls, void *arg) {
    BtlTask * __ptr32 __uptr task;

    if (list->tail == 0) {
        task = BtlTaskList_AddFirst(list, cls, arg);
    } else {
        task = BtlTask_AddAfter(list->tail, cls, arg);
    }
    return task;
}


BtlTask *BtlTask_AddAfterCur(BtlTaskCls *cls, void *arg) {
    return BtlTask_AddAfter(gBtlTaskCur, cls, arg);
}


BtlTask *BtlTask_AddAfter(BtlTask *task, BtlTaskCls *cls, void *arg) {
    BtlTaskList * __ptr32 __uptr list = task->list;
    BtlTask * __ptr32 __uptr add = list->free;
    BtlTask * __ptr32 __uptr next;

    if (add == 0) {
        return 0;
    }
    if (list->head == 0) {
        return BtlTaskList_AddFirst(list, cls, arg);
    }
    next = task->next;
    add->prev = task;
    add->next = next;
    if (task == list->tail) {
        list->tail = add;
    } else {
        task->next->prev = add;
    }
    task->next = add;
    list->free = add->nextFree;
    add->nextFree = 0;
    BtlTask_Init(add, cls, arg);
    return add;
}


BtlTask *BtlTask_AddBeforeCur(BtlTaskCls *cls, void *arg) {
    return BtlTask_AddBefore(gBtlTaskCur, cls, arg);
}


BtlTask *BtlTask_AddBefore(BtlTask *task, BtlTaskCls *cls, void *arg) {
    BtlTaskList * __ptr32 __uptr list = task->list;
    BtlTask * __ptr32 __uptr add = list->free;

    if (add == 0) {
        return 0;
    }
    if (list->head == 0) {
        return BtlTaskList_AddFirst(list, cls, arg);
    }
    add->next = task;
    add->prev = task->prev;
    if (task == list->head) {
        list->head = add;
    } else {
        task->prev->next = add;
    }
    task->prev = add;
    list->free = add->nextFree;
    add->nextFree = 0;
    BtlTask_Init(add, cls, arg);
    return add;
}


extern void * __ptr32 __uptr gEftImpactList;
extern void EftImpactMgr_Update(void*);
extern int TimeWorld(void);

static BtlTask * __ptr32 __uptr visibleFx[192];
static int fxReady,fxCount,fxStage,fxAge[192];
void TimeFxReset(void){fxReady=fxCount=fxStage=0;}
static void forgetFx(BtlTask*t){
 for(int j=0;j<fxCount;j++)if(visibleFx[j]==t)visibleFx[j]=0;
}
void BtlTask_Init(BtlTask *task, BtlTaskCls *cls, void *arg) {
    if(fxCount<192&&(fxStage||(task->list==gEftImpactList&&TimeWorld()))){
     visibleFx[fxCount]=task;fxAge[fxCount++]=fxStage?fxStage:5;
    }
    task->bits = ~3;
    task->pos.w = 0x800000p-23f;
    task->chr = 0;
    task->child = 0;
    task->cls = cls;
    task->tag = 0;
    task->unk8 = 0;
    task->unkA = 0;
    task->unkB = 0;
    task->pos.x = task->pos.y = task->pos.z = 0x0p0f;
    if (cls->init != 0) {
        ((__typeof__(*(cls->init)) *)(cls->init))(task, arg);
    }
}


void BtlTaskList_KillAll(BtlTaskList *list) {
    while (list->head != 0) {
        BtlTask_Kill(list->head);
    }
}


void BtlTask_SetDeadCur(void) {
    BtlTask_SetDead(gBtlTaskCur);
}


void BtlTask_SetDead(BtlTask *task) {
    ((BtlTaskBits * __ptr32 __uptr )(task))->dead = 1;
}


void BtlTask_KillCur(void) {
    BtlTask_Kill(gBtlTaskCur);
}


void BtlTask_Kill(BtlTask *task) {
    if(fxCount)forgetFx(task);
    BtlTaskList * __ptr32 __uptr list = task->list;

    if (task->cls->term != 0) {
        ((__typeof__(*(task->cls->term)) *)(task->cls->term))(task);
    }
    if (task->child != 0) {
        BtlTaskList_KillAll(task->child);
        BtlTaskList_Destroy(task->child);
        task->child = 0;
    }
    if (task == list->head) {
        list->head = task->next;
    } else {
        task->prev->next = task->next;
    }
    if (task == list->tail) {
        list->tail = task->prev;
    } else {
        task->next->prev = task->prev;
    }
    task->nextFree = list->free;
    list->free = task;
}


void BtlTask_SetTagBits(BtlTask *task, s32 bits) {
    task->tag |= bits;
}


void BtlTask_SetPos(BtlTask *task, EftAeVec pos) {
    if (!task) return;
    Vec4_Copy(&task->pos, (Vec4 * __ptr32 __uptr )&pos);
}


void BtlTask_SetOwnerTag(BtlTask *task, s32 bits) {

    task->tag = (task->tag & ~0x01f00000u) | bits;



}


BtlTaskList *BtlTaskList_GetRoot(void) {
    return gBtlTaskRoot;
}


BtlTask *BtlTask_GetCurrent(void) {
    return gBtlTaskCur;
}


BtlTask *BtlTask_GetParent(BtlTask *task) {
    return task->list->parent;
}
# 1757 "/tmp/bt3-regresiones-ea69fb99-v2/port/build/gen/src/src/battle/eft_ae.c"
extern void Port_Dbg3(const char *what, int a, int b, int c, int d);
extern void Port_VramFull(int what, int asked, int room);
static s32 sPortVramPeak[3];
static u8 sPortVramSaid[2];

static s32 sPortClutTop = 0x3480;
static s32 Port_VramRoom(s32 image, s32 clut, s32 *clutAt) {
    s32 full = -1, top = sPortClutTop;

    *clutAt = gEftVram->clutNext;
    if (clut != 0 && gEftVram->clutNext + clut > 0x2B00) {
        top -= clut;
        *clutAt = top;
    }
    if (gEftVram->count >= 512) {
        full = 0;
    } else if (gEftVram->imageNext + image > top) {
        full = 1;
    }
    if (full >= 0) {
        if (!sPortVramSaid[full]) {
            sPortVramSaid[full] = 1;
            Port_VramFull(full, full == 0 ? (s32)gEftVram->count + 1 : gEftVram->imageNext + image, full == 0 ? 512 : top);
        }
        return 0;
    }
    sPortClutTop = top;
    if ((s32)gEftVram->count + 1 > sPortVramPeak[0]) {
        sPortVramPeak[0] = gEftVram->count + 1;
    }
    if (gEftVram->clutNext - 0x2A00 + (0x3480 - top) + (*clutAt == top ? 0 : clut) > sPortVramPeak[1]) {
        sPortVramPeak[1] = gEftVram->clutNext - 0x2A00 + (0x3480 - top) + (*clutAt == top ? 0 : clut);
    }
    if (gEftVram->imageNext + image > sPortVramPeak[2]) {
        sPortVramPeak[2] = gEftVram->imageNext + image;
    }
    return 1;
}




static EftAeVram savedFX;
static int savedTop,validFX;
void TimeKeep(int freeze){
 if(!gEftVram)return;
 if(!freeze){
  validFX=gEftVram->count<=512;
  if(validFX){savedFX=*gEftVram;savedTop=sPortClutTop;}
 }else if(validFX && !gEftVram->count){
  *gEftVram=savedFX;sPortClutTop=savedTop;
 }
}
void EftVram_Init(void) {
 validFX=0;
    gEftVram = Heap_Alloc(sizeof(EftAeVram), 0x20, 0, 2);
    memset(gEftVram, 0, sizeof(EftAeVram));
    gEftVram->imageNext = 0x2B00;
    gEftVram->clutNext = 0x2A00;
}


void EftVram_Term(void) { validFX=0;

    Port_Dbg3("effect textures of a frame, the most: textures / blocks of palettes / images end at block / -", sPortVramPeak[0],
              sPortVramPeak[1], sPortVramPeak[2], 0);
    memset(sPortVramPeak, 0, sizeof(sPortVramPeak));
    memset(sPortVramSaid, 0, sizeof(sPortVramSaid));

    if (gEftVram != 0) {
        Heap_Free(gEftVram);
        gEftVram = 0;
    }
}


void EftVram_SetCursor(s32 imageBlock, s32 clutBlock) {
    gEftVram->imageNext = imageBlock;
    gEftVram->clutNext = clutBlock;
}


void EftVram_GetCursor(s32 *imageBlock, s32 *clutBlock) {
    *imageBlock = gEftVram->imageNext;
    *clutBlock = gEftVram->clutNext;
}



u64 EftVram_AddTex(EftAeTex *tex, s32 tcc, s32 tfx) {
    EftAeVramEntry * __ptr32 __uptr e = &gEftVram->entry[gEftVram->count];
    u64 tex0;


    {
        s32 clutAt;

        if (!Port_VramRoom(tex->image->imageBlocks, tex->image->clutBlocks, &clutAt)) {
            return tex->tex0;
        }
        if (clutAt != gEftVram->clutNext) {
            e->tex = tex;
            e->imageBlock = gEftVram->imageNext;
            e->clutBlock = clutAt;
            e->flags = 3;
            gEftVram->count++;
            tex->tex0 &= 0xFFF80003FFFFC000;
            tex0 = ((tex->tex0 | ((u64)tcc << 34)) | (((u64)tfx << 35) | (u32)gEftVram->imageNext)) | ((u64)(u32)clutAt << 37);
            gEftVram->imageNext += tex->image->imageBlocks;
            return tex0;
        }
    }

    e->tex = tex;
    e->imageBlock = gEftVram->imageNext;
    e->clutBlock = gEftVram->clutNext;
    e->flags = 3;
    gEftVram->count++;
    tex->tex0 &= 0xFFF80003FFFFC000;
    tex0 = ((tex->tex0 | ((u64)tcc << 34)) | (((u64)tfx << 35) | (u32)gEftVram->imageNext)) |
           ((u64)(u32)gEftVram->clutNext << 37);
    gEftVram->imageNext += tex->image->imageBlocks;
    gEftVram->clutNext += tex->image->clutBlocks;
    return tex0;
}


u64 EftVram_AddImage(EftAeTex *tex, s32 tcc, s32 tfx) {
    EftAeVramEntry * __ptr32 __uptr e = &gEftVram->entry[gEftVram->count];
    u64 tex0;


    {
        s32 clutAt;

        if (!Port_VramRoom(tex->image->imageBlocks, 0, &clutAt)) {
            return tex->tex0;
        }
    }

    e->tex = tex;
    e->imageBlock = gEftVram->imageNext;
    e->flags = 1;
    e->clutBlock = 0;
    gEftVram->count++;
    tex->tex0 &= 0xFFF80003FFFFC000;
    tex0 = (tex->tex0 | ((u64)tcc << 34)) | (((u64)tfx << 35) | (u32)gEftVram->imageNext);
    gEftVram->imageNext += tex->image->imageBlocks;
    return tex0;
}


u64 EftVram_AddClut(EftAeTex *tex) {
    EftAeVramEntry * __ptr32 __uptr e = &gEftVram->entry[gEftVram->count];
    u64 block;


    {
        s32 clutAt;

        if (!Port_VramRoom(0, tex->image->clutBlocks, &clutAt)) {
            return (u32)gEftVram->clutNext;
        }
        if (clutAt != gEftVram->clutNext) {
            e->tex = tex;
            e->imageBlock = 0;
            e->clutBlock = clutAt;
            e->flags = 2;
            gEftVram->count++;
            return (u32)clutAt;
        }
    }

    e->tex = tex;
    e->imageBlock = 0;
    e->clutBlock = gEftVram->clutNext;
    e->flags = 2;
    gEftVram->count++;
    block = (u32)gEftVram->clutNext;
    gEftVram->clutNext += tex->image->clutBlocks;
    return block;
}


u64 EftVram_AddTexAt(EftAeTex *tex, s32 imageBlock, s32 clutBlock, s32 tcc, s32 tfx) {
    EftAeVramEntry * __ptr32 __uptr e = &gEftVram->entry[gEftVram->count];


    {
        s32 clutAt;

        if (!Port_VramRoom(0, 0, &clutAt)) {
            return tex->tex0;
        }
    }

    e->flags = 3;
    e->imageBlock = imageBlock;
    e->clutBlock = clutBlock;
    e->tex = tex;
    gEftVram->count++;
    tex->tex0 &= 0xFFF80003FFFFC000;
    return ((tex->tex0 | ((u64)tcc << 34)) | (((u64)tfx << 35) | (u32)imageBlock)) | ((u64)clutBlock << 37);
}


void EftTexSet_Keep32(EftAeTexSet32 *set, s32 tcc, s32 tfx) {
    s32 i;

    for (i = 0; i < set->count; i++) {
        set->tex[i].tex0 = EftVram_AddTex(&set->tex[i], tcc, tfx);
    }
}


void EftTexSet_Keep4(EftAeTexSet4 *set, s32 tcc, s32 tfx) {
    s32 i;

    for (i = 0; i < set->count; i++) {
        set->tex[i].tex0 = EftVram_AddTex(&set->tex[i], tcc, tfx);
    }
}


void EftTexSet_Keep8(EftAeTexSet8 *set, s32 tcc, s32 tfx) {
    s32 i;

    for (i = 0; i < set->count; i++) {
        set->tex[i].tex0 = EftVram_AddTex(&set->tex[i], tcc, tfx);
    }
}


void EftTexSet_Keep16(EftAeTexSet16 *set, s32 tcc, s32 tfx) {
    s32 i;

    for (i = 0; i < set->count; i++) {
        set->tex[i].tex0 = EftVram_AddTex(&set->tex[i], tcc, tfx);
    }
}


void EftVram_UploadAll(void) {
    u32 i;

    for (i = 0; i < gEftVram->count; i++) {
        EftAeVramEntry * __ptr32 __uptr e = &gEftVram->entry[i];
        s32 clutBlock = -1;
        s32 imageBlock = -1;

        if (e->flags & 1) {
            imageBlock = e->imageBlock;
        }
        if (e->flags & 2) {
            clutBlock = e->clutBlock;
        }
        EftVram_Upload(e->tex, imageBlock, clutBlock);
    }
}


void EftVram_Reset(void) {
    gEftVram->imageNext = 0x2B00;
    gEftVram->clutNext = 0x2A00;
    gEftVram->count = 0;

    sPortClutTop = 0x3480;

}


void EftTexSet_CheckCount(s32 count, s32 max) {
}


void EftTexSet_Load32(EftAeTexSet32 *set, void *pack) {
    EftAeTexPack * __ptr32 __uptr hdr;
    s32 count;
    s32 i;

    memset(set, 0, sizeof(EftAeTexSet32));
    Res_RelocateOffsets(&hdr, pack, pack);
    count = hdr->count;
    set->count = count;
    EftTexSet_CheckCount(count, 32);
    for (i = 0; i < set->count; i++) {
        set->tex[i].image = &hdr->images[i];
        set->tex[i].tex0 = hdr->images[i].tex0;
    }
}


void EftTexSet_Load4(EftAeTexSet4 *set, void *pack) {
    EftAeTexPack * __ptr32 __uptr hdr;
    s32 count;
    s32 i;

    memset(set, 0, sizeof(EftAeTexSet4));
    Res_RelocateOffsets(&hdr, pack, pack);
    count = hdr->count;
    set->count = count;
    EftTexSet_CheckCount(count, 4);
    for (i = 0; i < set->count; i++) {
        set->tex[i].image = &hdr->images[i];
        set->tex[i].tex0 = hdr->images[i].tex0;
    }
}

void TimeFxDrawStep(void){
 if(!fxCount)return;
 BtlTask * __ptr32 __uptr saved=gBtlTaskCur;
 int j,began=0;
 for(j=0;j<fxCount;j++){
  BtlTask * __ptr32 __uptr task=visibleFx[j];
  if(!task||fxAge[j]<=0||((BtlTaskBits * __ptr32 __uptr )(task))->dead)continue;
  if(!began){TimeKeep(1);if(!fxReady){EftImpactMgr_Update(0);fxReady=1;}began=1;}
  fxStage=fxAge[j];gBtlTaskCur=task;
  if(task->cls->update){((__typeof__(*(task->cls->update)) *)(task->cls->update))(task);
   if(visibleFx[j]&&task->cls->draw)((BtlTaskBits * __ptr32 __uptr )(task))->updated=1;
  }
  fxStage=0;
 }

 for(j=0;j<fxCount;j++){
  BtlTask * __ptr32 __uptr task=visibleFx[j];
  if(!task||fxAge[j]<=0||((BtlTaskBits * __ptr32 __uptr )(task))->dead)continue;
  if(task->cls->postUpdate){((__typeof__(*(task->cls->postUpdate)) *)(task->cls->postUpdate))(task);}
  fxAge[j]--;
 }
 if(began)TimeKeep(0);gBtlTaskCur=saved;

}
