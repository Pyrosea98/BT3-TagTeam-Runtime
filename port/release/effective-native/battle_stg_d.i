# 1 "/src/src/battle/stg_d.c"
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
# 1 "/src/src/battle/stg_d.c" 2
# 12 "/src/src/battle/stg_d.c"
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 13 "/src/src/battle/stg_d.c" 2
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
# 14 "/src/src/battle/stg_d.c" 2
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
# 15 "/src/src/battle/stg_d.c" 2
# 1 "include/sys/randf.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/randf.h" 2



void Rand_SeedFloat(f32 seed);
f32 Rand_Float01(void);
f32 Rand_FloatRange(f32 a, f32 b);
s32 Rand_Libc(void);
s32 Rand_IntRange(s32 a, s32 b);
# 16 "/src/src/battle/stg_d.c" 2
# 1 "include/sys/rigid.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/rigid.h" 2
# 47 "include/sys/rigid.h"
typedef Mtx44 Mat3;



typedef struct RigidSphere {
               Vec4 center;
               f32 radius;
               f32 radiusSq;
               s64 pad18;
} RigidSphere;

typedef struct RigidBody {
                s32 flags;
                s32 prevFlags;
                f32 mass;
                s32 unkC;
                Vec4 inertia;
                Vec4 localCenter;
                Vec4 center;
                Vec4 pos;
                Mat3 rot;
                Vec4 vel;
                Vec4 angVel;
                Vec4 force;
                Vec4 torque;
                Vec4 angVelBody;
                s32 unkE0;
                s32 user;
                s32 unkE8[2];
                Vec4 prevPos;
                Mat3 prevRot;
                f32 moved;
                u8 unk144[0x8C];
                RigidSphere prevSphere;
                RigidSphere sphere;
                s64 unk210;
                f32 forceSum;
                s32 unk21C;
} RigidBody;

void Vec3_ScaleNeg(Vec4 *out, Vec4 *v, f32 scale);
void Rigid_EulerAccel(Vec4 *out, Vec4 *angVel, Vec4 *torque, Vec4 *inertia);
void Mat3_SetSkew(Mat3 *out, Vec4 *v);
void Mat3_Mul(Mat3 *out, Mat3 *a, Mat3 *b);
void Mat3_Add(Mat3 *out, Mat3 *a, Mat3 *b);
void Mat3_MulVecCols(Vec4 *out, Vec4 *v, Mat3 *m);
void Mat3_MulVecRows(Vec4 *out, Vec4 *v, Mat3 *m);
void Mat3_Orthonormalize(Mat3 *m);
void Rigid_Stub266CC0(void);
void Rigid_AddForceAt(RigidBody *body, Vec4 *point, Vec4 *force);
void Rigid_Integrate(RigidBody *body, f32 dt);
void Rigid_GetMatrix(Mtx44 *out, RigidBody *body);
void Rigid_AddGravity(RigidBody *body);
void Rigid_Damp(RigidBody *body, f32 k);
void Rigid_UpdateCenter(RigidBody *body);
void Rigid_AddContact(RigidBody *body, Vec4 *point, Vec4 *normal, f32 restitution, f32 friction, f32 depth);
void Rigid_Stub267390(void);
void Rigid_Step(RigidBody *body, f32 dt);
void Rigid_SetTransform(RigidBody *body, Vec4 *pos, Mtx44 *rot);
void Rigid_SetTransform2(RigidBody *body, Vec4 *pos, Mtx44 *rot);
void Rigid_BeginFrame(RigidBody *body);
void Rigid_SetVelocity(RigidBody *body, Vec4 *vel, Vec4 *angVel);
s32 Rigid_CheckRest(RigidBody *body);
void Rigid_SyncSpheres(RigidBody *body);
void Rigid_Init(RigidBody *body, s32 user, f32 radius, f32 density);
# 17 "/src/src/battle/stg_d.c" 2
# 1 "include/battle/stg_d.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/stg_d.h" 2
# 30 "include/battle/stg_d.h"
typedef struct StgRigidTri {
               Vec4 v[3];
               Vec4 normal;
} StgRigidTri;

typedef struct StgRigidHits {
               u32 count;
               s32 unk4[3];
               StgRigidTri tri[1];
} StgRigidHits;

typedef struct StgRigidNode {
                struct StgRigidNode * __ptr32 __uptr prev;
                struct StgRigidNode * __ptr32 __uptr next;
                f32 damp;
                s32 id;
                RigidBody body;
                s32 resting;
                s32 unk234[3];
} StgRigidNode;

typedef struct StgRigidPool {
                  StgRigidNode nodes[128];
                  StgRigidNode * __ptr32 __uptr free;
                  StgRigidNode * __ptr32 __uptr active;
                  s32 used;
                  s32 count;
} StgRigidPool;





typedef struct StgAabb {
               f32 min[3];
               f32 max[3];
} StgAabb;

extern StgRigidPool * __ptr32 __uptr gStgRigid;
extern f32 gStgRigidRestitution;
extern f32 gStgRigidFriction;
extern f32 gStgRigidDensity;

StgRigidNode *StgRigidList_Last(StgRigidNode *head);
StgRigidNode *StgRigid_Find(s32 id);
void StgRigid_ClampToStage(RigidBody *body);
void StgRigidList_BeginFrame(StgRigidNode *head);
void StgRigidList_UpdateCenters(StgRigidNode *head);
void StgRigidList_Collide(StgRigidNode *head);
void StgRigidList_AddForces(StgRigidNode *head);
void StgRigidList_Step(StgRigidNode *head);
void StgRigidList_EndFrame(StgRigidNode *head);
void StgRigid_Reset(void);
void StgRigid_Init(void);
void StgRigid_Term(void);
s32 StgRigid_Create(Vec4 *pos, f32 radius, s32 user);
void StgRigid_Launch(s32 id, Vec4 *push, s32 material);
void StgRigid_LaunchSpin(s32 id, Vec4 *push, Vec4 *angVel);
void StgRigid_Release(s32 id);
void StgRigid_Update(void);
s32 StgRigid_GetMatrix(Mtx44 *out, s32 id);
RigidSphere *StgRigid_GetSphere(s32 id);
void StgAabb_SetEmpty(StgAabb *box);


void StgModel_InitStage(void);
void StgModel_ResetAnims(void);
void StgModel_BindAnims(void);
void StgModel_ClearAnims(void);
void StgModel_UpdateAnims(void);
# 18 "/src/src/battle/stg_d.c" 2

extern void *memset(void *dst, s32 c, u32 n);
extern s32 Port_Rand(void);
extern f32 Port_sqrtf(f32 x);

extern void Vec4_Copy(Vec4 *dst, Vec4 *src);
extern void Vec4_Sub(Vec4 *dst, Vec4 *a, Vec4 *b);
extern f32 Vec3_Dot(Vec4 *a, Vec4 *b);
extern void ColSphere_Set(RigidSphere *out, Vec4 *center, f32 radius);
extern s32 ColSphere_TestTri(Vec4 *out, RigidSphere *sphere, StgRigidTri *tri);
extern void StgCol_CollectSphere(RigidSphere *sphere, s32 hits);

extern s32 BtlStage_IsReady(void);
extern f32 BtlStage_GetInnerRadius(void);
extern s32 BtlStage_GetWaterLevel(f32 *level);






extern s32 StgRigidList_Count(StgRigidNode *head);
extern StgRigidNode *StgRigid_AllocNode(void);


typedef struct StgRigidWork {
                 u8 unk0[0x19F0];
                 u64 flags;
} StgRigidWork;
extern StgRigidWork *Battle_GetWork(void);


StgRigidNode *StgRigidList_Last(StgRigidNode * __ptr32 __uptr head) {
    StgRigidNode * __ptr32 __uptr * __ptr32 __uptr link = &head;
    StgRigidNode * __ptr32 __uptr last = 0;

    while (*link != 0) {
        last = *link;
        link = &last->next;
    }
    return last;
}


StgRigidNode *StgRigid_Find(s32 id) {
    StgRigidNode * __ptr32 __uptr head = gStgRigid->active;
    StgRigidNode * __ptr32 __uptr * __ptr32 __uptr link = &head;
    StgRigidNode * __ptr32 __uptr n;

    while (*link != 0) {
        n = *link;
        if (n->id == id) {
            return n;
        }
        link = &n->next;
    }
    return 0;
}



void StgRigid_ClampToStage(RigidBody *body) {
    Vec4 v;
    f32 dist;
    f32 limit;

    v.y = 0x0p0f;
    v.x = body->pos.x;
    v.z = body->pos.z;
    dist = Port_sqrtf(v.x * v.x + v.z * v.z) + body->prevSphere.radius;
    limit = BtlStage_GetInnerRadius();
    if (limit < dist) {
        f32 k = limit / dist;

        body->pos.x *= k;
        body->pos.z *= k;
        body->angVel.x *= 0x800000p-24f;
        body->angVel.y *= 0x800000p-24f;
        body->angVel.z *= 0x800000p-24f;
        body->angVelBody.x *= 0x800000p-24f;
        body->angVelBody.y *= 0x800000p-24f;
        body->angVelBody.z *= 0x800000p-24f;
        Rigid_SyncSpheres(body);
    }
}



void StgRigidList_BeginFrame(StgRigidNode * __ptr32 __uptr head) {
    RigidSphere sphere;
    f32 water;
    StgRigidNode * __ptr32 __uptr n;
    StgRigidNode * __ptr32 __uptr * __ptr32 __uptr link;
    s32 hasWater;

    hasWater = BtlStage_GetWaterLevel(&water);
    for (link = &head; *link != 0; link = &n->next) {
        n = *link;
        Rigid_BeginFrame(&n->body);
        Rigid_SyncSpheres(&n->body);
        if (n->resting) {
            continue;
        }
        if (n->body.user != 0 && BtlStage_IsReady()) {
            ColSphere_Set(&sphere, &n->body.prevSphere.center, n->body.prevSphere.radius + n->body.moved + 0xccccccp-27f);
            StgCol_CollectSphere(&sphere, n->body.user);
        }
        n->damp = 0xc49ba5p-33f;
        if (BtlStage_IsReady() && hasWater) {
            if (n->body.user != 0 && water < n->body.prevSphere.center.y) {
                n->damp = 0xe45a1cp-27f;
            }
        }
    }
}


void StgRigidList_UpdateCenters(StgRigidNode * __ptr32 __uptr head) {
    StgRigidNode * __ptr32 __uptr n;
    StgRigidNode * __ptr32 __uptr * __ptr32 __uptr link;

    for (link = &head; *link != 0; link = &n->next) {
        n = *link;
        if (n->resting) {
            continue;
        }
        Rigid_UpdateCenter(&n->body);
        Rigid_SyncSpheres(&n->body);
    }
}


void StgRigidList_Collide(StgRigidNode * __ptr32 __uptr head) {
    Vec4 hit;
    Vec4 d;
    Vec4 point;
    StgRigidNode * __ptr32 __uptr n;
    StgRigidNode * __ptr32 __uptr * __ptr32 __uptr link;
    u32 i;

    for (link = &head; *link != 0; link = &n->next) {
        n = *link;
        if (!BtlStage_IsReady()) {
            continue;
        }
        if (n->resting) {
            continue;
        }
        if (n->body.user == 0) {
            continue;
        }
        for (i = 0; i < ((StgRigidHits * __ptr32 __uptr )n->body.user)->count; i++) {
            if (ColSphere_TestTri(&hit, &n->body.prevSphere, &((StgRigidHits * __ptr32 __uptr )n->body.user)->tri[i])) {
                f32 depth;

                Vec4_Sub(&d, &n->body.prevSphere.center, &hit);
                depth = n->body.prevSphere.radius - Port_sqrtf(Vec3_Dot(&d, &d));
                point.x = n->body.prevSphere.center.x + -((StgRigidHits * __ptr32 __uptr )n->body.user)->tri[i].normal.x * n->body.prevSphere.radius;
                point.y = n->body.prevSphere.center.y + -((StgRigidHits * __ptr32 __uptr )n->body.user)->tri[i].normal.y * n->body.prevSphere.radius;
                point.z = n->body.prevSphere.center.z + -((StgRigidHits * __ptr32 __uptr )n->body.user)->tri[i].normal.z * n->body.prevSphere.radius;
                point.w = 0x800000p-23f;
                Rigid_AddContact(&n->body, &point, &((StgRigidHits * __ptr32 __uptr )n->body.user)->tri[i].normal, gStgRigidRestitution,
                                 gStgRigidFriction, depth);
            }
        }
    }
}


void StgRigidList_AddForces(StgRigidNode * __ptr32 __uptr head) {
    StgRigidNode * __ptr32 __uptr n;
    StgRigidNode * __ptr32 __uptr * __ptr32 __uptr link;

    for (link = &head; *link != 0; link = &n->next) {
        n = *link;
        if (n->resting) {
            continue;
        }
        Rigid_AddGravity(&n->body);
        Rigid_Damp(&n->body, n->damp);
    }
}


void StgRigidList_Step(StgRigidNode * __ptr32 __uptr head) {
    StgRigidNode * __ptr32 __uptr n;
    StgRigidNode * __ptr32 __uptr * __ptr32 __uptr link;

    for (link = &head; *link != 0; link = &n->next) {
        n = *link;
        if (n->resting) {
            continue;
        }
        Rigid_Step(&n->body, 0x889d80p-29f);
    }
}


void StgRigidList_EndFrame(StgRigidNode * __ptr32 __uptr head) {
    StgRigidNode * __ptr32 __uptr n;
    StgRigidNode * __ptr32 __uptr * __ptr32 __uptr link;

    for (link = &head; *link != 0; link = &n->next) {
        n = *link;
        if (n->resting) {
            continue;
        }
        StgRigid_ClampToStage(&n->body);
        if (n->body.user != 0) {
            n->resting = Rigid_CheckRest(&n->body);
        } else {
            n->resting = 0;
        }
    }
}


void StgRigid_Reset(void) {
    gStgRigid->used = 0;
    gStgRigid->free = 0;
    gStgRigid->active = 0;
}


void StgRigid_Init(void) {
    s32 i;

    gStgRigid = Heap_Alloc(sizeof(StgRigidPool), 0x20, 0, 2);
    memset(gStgRigid, 0, sizeof(StgRigidPool));
    for (i = 0; i < 128; i++) {
        gStgRigid->nodes[i].id = i + 1;
    }
    StgRigid_Reset();
}


void StgRigid_Term(void) {
    if (gStgRigid != 0) {
        Heap_Free(gStgRigid);
        gStgRigid = 0;
    }
}


s32 StgRigid_Create(Vec4 *pos, f32 radius, s32 user) {
    Mtx44 rot;
    StgRigidNode * __ptr32 __uptr n;
    StgRigidNode * __ptr32 __uptr * __ptr32 __uptr link;
    StgRigidNode * __ptr32 __uptr last;

    memset(&rot, 0, sizeof(Mtx44));
    rot.m[0][0] = 0x800000p-23f;
    rot.m[1][1] = 0x800000p-23f;
    rot.m[2][2] = 0x800000p-23f;
    rot.m[3][3] = 0x800000p-23f;
    n = StgRigid_AllocNode();
    if (n == 0) {
        return -1;
    }
    last = StgRigidList_Last(gStgRigid->active);
    if (last == 0) {
        gStgRigid->active = n;
        n->prev = 0;
    } else {
        last->next = n;
        n->prev = last;
    }
    n->next = 0;
    Rigid_Init(&n->body, user, radius, gStgRigidDensity);
    Rigid_SetTransform(&n->body, pos, &rot);
    Rigid_SyncSpheres(&n->body);
    n->damp = 0xc49ba5p-33f;
    return n->id;
}



void StgRigid_Launch(s32 id, Vec4 *push, s32 material) {
    Vec4 spin;
    Vec4 vel;
    StgRigidNode * __ptr32 __uptr n;
    StgRigidNode * __ptr32 __uptr * __ptr32 __uptr link;
    f32 up;
    f32 d;

    memset(&vel, 0, sizeof(Vec4));
    vel.w = 0x800000p-23f;
    spin.x = Rand_FloatRange(0x0p0f, 0x800000p-23f) * (-0x999999p-25f);
    spin.y = Rand_FloatRange(0x0p0f, 0x800000p-23f) * (-0xb33333p-25f);
    spin.z = Rand_FloatRange(0x0p0f, 0x800000p-23f) * (-0x800000p-25f);
    spin.w = 0x800000p-23f;
    n = StgRigid_Find(id);
    if (n == 0) {
        BtlStage_IsReady();
        return;
    }
    Vec4_Copy(&vel, push);
    vel.y = 0x0p0f;
    d = Vec3_Dot(&vel, &vel);
    if (0x960000p-13f < d) {
        d = 0x960000p-13f / d;
        vel.x *= d;
        vel.z *= d;
    }
    switch (material) {
    case 0:
        up = (-0xa00000p-20f);
        break;
    case 1:
        up = (-0x880000p-19f);
        break;
    case 2:
        up = (-0xa80000p-19f);
        break;
    case 3:
        spin.z = 0x0p0f;
        spin.y = 0x0p0f;
        spin.x = 0x0p0f;
    default:
        up = (-0xa00000p-20f);
        break;
    }
    vel.y = up * 0x800000p-24f * Rand_FloatRange(0x0p0f, 0x800000p-23f) + up * 0x800000p-24f;
    if (Port_Rand() & 1) {
        spin.x = -spin.x;
    }
    if (Port_Rand() & 1) {
        spin.y = -spin.y;
    }
    if (Port_Rand() & 1) {
        spin.z = -spin.z;
    }
    if (Port_Rand() & 1) {
        vel.x += vel.x * Rand_FloatRange(0x0p0f, 0x800000p-23f);
    }
    if (Port_Rand() & 1) {
        vel.y += vel.y * Rand_FloatRange(0x0p0f, 0x800000p-23f);
    }
    if (Port_Rand() & 1) {
        vel.z += vel.z * Rand_FloatRange(0x0p0f, 0x800000p-23f);
    }
    Rigid_SetVelocity(&n->body, &vel, &spin);
}


void StgRigid_LaunchSpin(s32 id, Vec4 *push, Vec4 *angVel) {
    Vec4 vel;
    StgRigidNode * __ptr32 __uptr n;
    StgRigidNode * __ptr32 __uptr * __ptr32 __uptr link;
    f32 d;

    memset(&vel, 0, sizeof(Vec4));
    vel.w = 0x800000p-23f;
    n = StgRigid_Find(id);
    if (n == 0) {
        BtlStage_IsReady();
        return;
    }
    Vec4_Copy(&vel, push);
    vel.y = 0x0p0f;
    d = Vec3_Dot(&vel, &vel);
    if (0x960000p-13f < d) {
        d = 0x960000p-13f / d;
        vel.x *= d;
        vel.z *= d;
    }
    vel.y = Rand_FloatRange(0x0p0f, 0x800000p-23f) * (-0xa00000p-21f) + (-0xa00000p-21f);
    if (Port_Rand() & 1) {
        vel.x += vel.x * Rand_FloatRange(0x0p0f, 0x800000p-23f);
    }
    if (Port_Rand() & 1) {
        vel.y += vel.y * Rand_FloatRange(0x0p0f, 0x800000p-23f);
    }
    if (Port_Rand() & 1) {
        vel.z += vel.z * Rand_FloatRange(0x0p0f, 0x800000p-23f);
    }
    Rigid_SetVelocity(&n->body, &vel, angVel);
}


void StgRigid_Release(s32 id) {
    StgRigidNode * __ptr32 __uptr n = StgRigid_Find(id);

    if (n == 0) {
        return;
    }
    if (gStgRigid->active == n) {
        gStgRigid->active = n->next;
    } else {
        if (n->prev != 0) {
            n->prev->next = n->next;
        }
        if (n->next != 0) {
            n->next->prev = n->prev;
        }
    }
    n->next = gStgRigid->free;
    gStgRigid->free = n;
}


void StgRigid_Update(void) {
    f32 t = 0x0p0f;

    if (Battle_GetWork()->flags & 0x100) {
        return;
    }
    StgRigidList_BeginFrame(gStgRigid->active);
    do {
        t += 0x889d80p-29f;
        StgRigidList_UpdateCenters(gStgRigid->active);
        StgRigidList_Collide(gStgRigid->active);
        StgRigidList_AddForces(gStgRigid->active);
        StgRigidList_Step(gStgRigid->active);
    } while (t <= 0xaaaaaap-26f);
    StgRigidList_EndFrame(gStgRigid->active);
    gStgRigid->count = StgRigidList_Count(gStgRigid->active);
}


s32 StgRigid_GetMatrix(Mtx44 *out, s32 id) {
    StgRigidNode * __ptr32 __uptr n = StgRigid_Find(id);

    if (n != 0) {
        Rigid_GetMatrix(out, &n->body);
        return 1;
    }
    return 0;
}


RigidSphere *StgRigid_GetSphere(s32 id) {
    StgRigidNode * __ptr32 __uptr n = StgRigid_Find(id);

    if (n != 0) {
        return &n->body.prevSphere;
    }
    return 0;
}


void StgAabb_SetEmpty(StgAabb *box) {
    f32 big = 0x9502f9p10f;

    box->min[0] = big;
    box->min[1] = big;
    box->min[2] = big;
    box->max[0] = -big;
    box->max[1] = -big;
    box->max[2] = -big;
}
