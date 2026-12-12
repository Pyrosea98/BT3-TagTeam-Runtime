# 1 "/src/src/battle/eft_det_b_c.c"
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
# 1 "/src/src/battle/eft_det_b_c.c" 2






# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 8 "/src/src/battle/eft_det_b_c.c" 2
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
# 9 "/src/src/battle/eft_det_b_c.c" 2


void BtlAiSeq_Reset(DetAiSeq *seq) {
    s32 i;

    seq->flags = 0;
    seq->depth = 0;
    seq->phase = 0;
    seq->stepCount = 0;
    seq->step = 0;
    for (i = 0; i < 8; i++) {
        seq->stack[i].id = 1;
        seq->stack[i].arg = 0;
    }
    seq->skip = 0;
}







void BtlAiSeq_PushRule(DetAiWork *ai, DetAiRule *rule) {
    DetAiSeq * __ptr32 __uptr seq = &ai->seq;
    s32 skips[5] = { 2, 3, 4, 5, 99999 };
    DetAiPlan * __ptr32 __uptr plan = (DetAiPlan * __ptr32 __uptr )ai->plan;
    DetAiSeqEntry * __ptr32 __uptr entry;
    s32 i;

    seq->depth = 0;
    seq->phase = 0;
    ai->pathCount = 0;
    seq->skip--;
    if (seq->skip < 0) {
        seq->skip = skips[ai->level >= 0 ? ai->level / 6 : 0];
    }
    for (i = 0; i < 4; i++) {
        entry = &seq->stack[seq->depth];
        if (rule->unk4[i + 16] == 0xFF) {
            break;
        }
        if (rule->unk4[i + 16] == 2 && seq->skip > 0 && rule->unk8[i + 16] == 0x80) {
            continue;
        }
        if (rule->unk4[i + 16] == 0x3D) {
            plan->timerA4 = 90;
        }
        entry->id = rule->unk4[i + 16];
        entry->arg = rule->unk8[i + 16] + 0x81;
        seq->depth++;
    }
}
