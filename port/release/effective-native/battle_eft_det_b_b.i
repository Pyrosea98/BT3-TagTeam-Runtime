# 1 "/src/src/battle/eft_det_b_b.c"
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
# 1 "/src/src/battle/eft_det_b_b.c" 2








# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 10 "/src/src/battle/eft_det_b_b.c" 2
# 1 "include/sys/common.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/common.h" 2
# 14 "include/sys/common.h"
typedef struct CommonRes {
               void * __ptr32 __uptr boot;
               void * __ptr32 __uptr data[3];
               s32 unk10;
               s32 size[3];
               u8 unk20[0x50];
} CommonRes;

extern CommonRes * __ptr32 __uptr gCommonRes;

void Common_LoadBoot(void);
void Common_Reload(void);
void Common_Init(void);
# 11 "/src/src/battle/eft_det_b_b.c" 2
# 1 "include/sys/heap.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/heap.h" 2






typedef struct HeapBlock {
               u32 magic;
               s32 used;
               s32 fromTail;
               u32 align;
               s32 size;
               u32 data;
               s32 dataSize;
               s32 unk1C;
} HeapBlock;

void Heap_Init(void);
void *Heap_Alloc(s32 size, u32 align, s32 fromTail, s32 heap);
void Heap_Free(void *ptr);
# 12 "/src/src/battle/eft_det_b_b.c" 2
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
# 13 "/src/src/battle/eft_det_b_b.c" 2

extern void *memset(void *dst, s32 c, u32 n);

extern void Vec4_Set(StgColVec *dst, f32 x, f32 y, f32 z, f32 w);
extern void Vec3_Sub(StgColVec *out, StgColVec *a, StgColVec *b);
extern f32 Vec3_Length(StgColVec *v);
extern s32 BtlStage_IsReady(void);
extern s32 Battle_GetStage(void);


typedef struct StgNavRes {
               u8 unk0[0x24];
               u32 * __ptr32 __uptr stageFile;
} StgNavRes;




s32 StgNav_IsReady(void) {
    if (gStgNav == 0) {
        return 0;
    }
    if (!gStgNav->ready) {
        return 0;
    }
    return BtlStage_IsReady() != 0;
}



s32 StgNav_Bind(void) {
    u32 * __ptr32 __uptr file;
    u32 start;
    u32 end;
    StgNavData * __ptr32 __uptr data;

    if (gStgNav->ready == 1) {
        return -1;
    }
    file = ((StgNavRes * __ptr32 __uptr )gCommonRes)->stageFile;
    start = file[0x10];
    end = file[0x11];
    data = (StgNavData * __ptr32 __uptr )&file[start / 4];
    if (end == start) {
        return -2;
    }
    gStgNav->data = data;
    gStgNav->data->nodes = (StgNavNode * __ptr32 __uptr )((u8 * __ptr32 __uptr )data + 0x10);
    if (gStgNav->data->version != 1) {
        return -3;
    }
    gStgNav->ready = gStgNav->data->version;
    return 0;
}


void StgNav_Term(void) {
    if (gStgNav != 0) {
        if (gStgNav->open != 0) {
            Heap_Free(gStgNav->open);
            gStgNav->open = 0;
        }
        if (gStgNav->closed != 0) {
            Heap_Free(gStgNav->closed);
            gStgNav->closed = 0;
        }
        if (gStgNav != 0) {
            Heap_Free(gStgNav);
            gStgNav = 0;
        }
    }
}


void StgNav_Rebind(void) {
    if (StgNav_IsReady()) {
        gStgNav->ready = 0;
        if (StgNav_Bind() == 0) {
            StgNav_BlockObj(-1);
        }
    }
}



s32 StgNav_Init(void) {
    if (gStgNav == 0) {
        gStgNav = Heap_Alloc(sizeof(StgNav), 0x20, 0, 2);
        memset(gStgNav, 0, sizeof(StgNav));
        gStgNav->ready = 0;
        gStgNav->data = 0;
        gStgNav->open = 0;
        gStgNav->closed = 0;
        gStgNav->stage = Battle_GetStage();
        gStgNav->open = Heap_Alloc(0xC00, 0x20, 0, 2);
        memset(gStgNav->open, 0, 0xC00);
        gStgNav->closed = Heap_Alloc(0xC00, 0x20, 0, 2);
        memset(gStgNav->closed, 0, 0xC00);
        StgNav_Bind();
    }
}



s32 StgNav_FindNearest(StgColVec *pos) {
    StgColVec d;
    s32 best = -1;
    f32 bestDist = 0x9c4000p-10f;
    s32 i;

    for (i = 0; i < gStgNav->data->count; i++) {
        StgNavNode * __ptr32 __uptr node = &gStgNav->data->nodes[i];
        f32 dist;

        if (node->flags & 1) {
            continue;
        }
        Vec3_Sub(&d, pos, (StgColVec * __ptr32 __uptr )node);
        dist = Vec3_Length(&d);
        if (bestDist < dist) {
            continue;
        }
        bestDist = dist;
        best = i;
    }
    return best;
}


void StgNavNode_Clear(StgNavNode *node) {
    s32 i;
    s16 none;

    Vec4_Set((StgColVec * __ptr32 __uptr )node, 0x0p0f, 0x0p0f, 0x0p0f, 0x0p0f);
    node->flags = 0;
    node->obj = -1;
    for (i = 2; i >= 0; i--) {
        node->unk18[i] = 0;
    }
    none = -1;
    for (i = 7; i >= 0; i--) {
        node->link[i] = none;
    }
}


void StgNav_SwapEntries(StgNavEntry *a, StgNavEntry *b) {
    StgNavEntry tmp;

    tmp = *a;
    *a = *b;
    *b = tmp;
}


void StgNav_SortEntries(s32 lo, s32 hi, StgNavEntry *list) {
    s32 last;
    s32 i;

    if (lo >= hi) {
        return;
    }
    StgNav_SwapEntries(&list[lo], &list[(lo + hi) / 2]);
    last = lo;
    for (i = lo + 1; i <= hi; i++) {
        if (list[i].steps > list[lo].steps) {
            ({ __auto_type __r2l1 = (&list[i]); __auto_type __r2l2 = (&list[++last]); StgNav_SwapEntries(__r2l2, __r2l1); });
        }
    }
    StgNav_SwapEntries(&list[last], &list[lo]);
    StgNav_SortEntries(lo, last - 1, list);
    StgNav_SortEntries(last + 1, hi, list);
}




void StgNav_FindPath(StgColVec *from, StgNavPoint *to, StgNavPath *path) {
    s32 closedCount = 0;
    s32 openCount;
    s32 start;
    s32 goal;
    StgNavEntry * __ptr32 __uptr e;
    StgNavEntry * __ptr32 __uptr p;
    StgNavNode * __ptr32 __uptr node;
    StgNavNode * __ptr32 __uptr n;
    s32 found;
    s32 i;
    s32 j;

    path->count = 0;
    if (!StgNav_IsReady()) {
        return;
    }
    start = StgNav_FindNearest(from);
    goal = StgNav_FindNearest((StgColVec * __ptr32 __uptr )to);
    if (start == -1) {
        return;
    }
    if (goal == -1) {
        return;
    }
    openCount = 1;
    e = gStgNav->open;
    e->node = start;
    e->from = 0;
    e->steps = 0;
    do {
        if (e->node == goal) {
            path->pts[path->count++] = *to;
            if (path->count >= 16) {
                return;
            }
            n = &gStgNav->data->nodes[e->node];
            path->pts[path->count++] = n->pos;
            p = e;
            while (p->from != 0) {
                p = p->from;
                if (path->count >= 16) {
                    return;
                }
                n = &gStgNav->data->nodes[p->node];
                path->pts[path->count++] = n->pos;
            }
            return;
        }
        gStgNav->closed[closedCount] = *e;
        closedCount++;
        openCount--;
        node = &gStgNav->data->nodes[e->node];
        for (i = 0; i < 8; i++) {
            if (node->link[i] == -1) {
                continue;
            }
            if (node->flags & 1) {
                continue;
            }
            found = 0;
            for (j = 0; j < closedCount; j++) {
                if (gStgNav->closed[j].node == node->link[i]) {
                    found = 1;
                    break;
                }
            }
            if (found == 1) {
                continue;
            }
            for (j = 0; j < openCount; j++) {
                if (gStgNav->open[j].node == node->link[i]) {
                    found = 1;
                    break;
                }
            }
            if (found == 1) {
                continue;
            }
            gStgNav->open[openCount].node = node->link[i];
            gStgNav->open[openCount].from = &gStgNav->closed[closedCount - 1];
            gStgNav->open[openCount].steps = e->steps + 1;
            openCount++;
        }
        StgNav_SortEntries(0, openCount - 1, gStgNav->open);
        e = &gStgNav->open[openCount - 1];
    } while (openCount != 0);
}


void StgNav_UnblockObj(s32 idx) {
    StgNavNode * __ptr32 __uptr node;

    if (!StgNav_IsReady()) {
        return;
    }
    for (node = gStgNav->data->nodes; node != &gStgNav->data->nodes[gStgNav->data->count]; node++) {
        if (node->flags & 2) {
            if (idx == -1 || idx == node->obj) {
                node->flags &= ~2;
            }
        }
    }
}


void StgNav_BlockObj(s32 idx) {
    StgNavNode * __ptr32 __uptr node;

    if (!StgNav_IsReady()) {
        return;
    }
    for (node = gStgNav->data->nodes; node != &gStgNav->data->nodes[gStgNav->data->count]; node++) {
        if (node->obj != -1) {
            if (idx == -1 || idx == node->obj) {
                node->flags |= 2;
            }
        }
    }
}
