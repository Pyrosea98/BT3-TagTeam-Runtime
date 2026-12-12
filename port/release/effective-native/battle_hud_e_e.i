# 1 "/src/src/battle/hud_e_e.c"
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
# 1 "/src/src/battle/hud_e_e.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/battle/hud_e_e.c" 2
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
# 3 "/src/src/battle/hud_e_e.c" 2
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
# 4 "/src/src/battle/hud_e_e.c" 2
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
# 5 "/src/src/battle/hud_e_e.c" 2







s32 StgRigidList_Count(StgRigidNode * __ptr32 __uptr head) {
    StgRigidNode * __ptr32 __uptr * __ptr32 __uptr link = &head;
    s32 n = 0;

    while (*link != 0) {
        n++;
        link = &(*link)->next;
    }
    return n;
}



StgRigidNode *StgRigid_AllocNode(void) {
    StgRigidNode * __ptr32 __uptr n;

    if (gStgRigid->free != 0) {
        n = gStgRigid->free;
        gStgRigid->free = n->next;
    } else if (gStgRigid->used < 128 - 1) {
        n = &gStgRigid->nodes[gStgRigid->used++];
    } else {
        return 0;
    }
    n->resting = 0;
    return n;
}
