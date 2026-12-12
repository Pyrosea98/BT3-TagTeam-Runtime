# 1 "/src/src/battle/stg_d_b.c"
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
# 1 "/src/src/battle/stg_d_b.c" 2
# 11 "/src/src/battle/stg_d_b.c"
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 12 "/src/src/battle/stg_d_b.c" 2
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
# 13 "/src/src/battle/stg_d_b.c" 2
# 1 "include/sys/randf.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/randf.h" 2



void Rand_SeedFloat(f32 seed);
f32 Rand_Float01(void);
f32 Rand_FloatRange(f32 a, f32 b);
s32 Rand_Libc(void);
s32 Rand_IntRange(s32 a, s32 b);
# 14 "/src/src/battle/stg_d_b.c" 2
# 1 "include/sys/vu1_packet.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/vu1_packet.h" 2
# 34 "include/sys/vu1_packet.h"
typedef struct Vu1Node {
               s32 size;
               s32 popCount;
               s32 last;
               s32 hasMesh;
               f32 pos[4];
               f32 rot[4];
               f32 unk30[4];
               f32 unk40[4];
               f32 parent[16];
               f32 world[16];
               f32 unkD0[4];
               f32 unkE0[4];
               u32 vif[1];
} Vu1Node;


typedef struct Vu1Key {
               f32 pos[3];
               u32 frame;
               f32 rot[4];
} Vu1Key;


typedef struct Vu1Track {
               u8 unk00[0xA];
               u16 keyCount;
               u32 unk0C;
               Vu1Key key[1];
} Vu1Track;


extern u8 D_002BF6B0[], D_002BFAB0[], D_002BFEA0[], D_002C01C0[], D_002C04F0[], D_002C1180[], D_002C1F00[], D_002C2D30[],
    D_002C3080[], D_002C3380[];

u32 *Vu1Pkt_CallProg7(u32 chain, f32 w);
u32 *Vu1Pkt_LoadProg7(void);
u32 *Vu1Pkt_CallProg0(u32 chain);
u32 *Vu1Pkt_LoadProg0(void);
u32 *Vu1Pkt_CallProg1(u32 obj);
u32 *Vu1Pkt_LoadProg1(void);
u32 *Vu1Pkt_CallProg2(u32 obj);
u32 *Vu1Pkt_LoadProg2(s32 alt);
void Vu1Pkt_CallProg4(u32 chain);
void Vu1Pkt_LoadProg4(void *mtx);
void Vu1Pkt_CallProg5(u32 chain, void *mtx);
void Vu1Pkt_LoadProg5(void *mtx);
void Vu1Node_OrFlags(Vu1Node *node, u32 bits0, u32 bits1);
void Vu1Node_Animate(Vu1Node *node, Vu1Track *track, void *mtx, f32 frame);
void Vu1Node_Draw(Vu1Node *node);
u32 *Vu1Pkt_CallProg8(Vu1Node *node);
u32 *Vu1Pkt_LoadProg8(void);
void Vu1Pkt_CallProg6(u32 chain);
void Vu1Pkt_LoadProg6(u8 *obj, void *mtx, f32 *vec);
# 15 "/src/src/battle/stg_d_b.c" 2
# 1 "include/battle/stg_d.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/stg_d.h" 2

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
# 7 "include/battle/stg_d.h" 2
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
# 16 "/src/src/battle/stg_d_b.c" 2


typedef struct StgAnimTable {
               s32 unk0;
               s32 unk4;
               s32 count;
               s32 relocated;
               s32 entries[1];
} StgAnimTable;


typedef struct StgAnimTrack {
               u8 unk0[0xC];
               u16 length;
} StgAnimTrack;


typedef struct StgAnimObjDef {
               s32 hp;
               s32 type;
               s32 anim;
               s32 parent;
               u8 unk10[0xC];
               f32 frame;
               u8 unk20[0x20];
} StgAnimObjDef;


typedef struct StgAnimData {
               s32 unk0;
               s32 unk4;
               s32 objCount;
               StgAnimObjDef * __ptr32 __uptr objDefs;
} StgAnimData;

typedef struct StgAnimStage {
               s32 unk0;
               StgAnimData * __ptr32 __uptr data;
} StgAnimStage;


typedef struct StgAnimRes {
               u8 unk0[0x24];
               u32 * __ptr32 __uptr stage;
} StgAnimRes;


typedef struct StgAnimWork {
                 u8 unk0[0x19F0];
                 u64 flags;
} StgAnimWork;

extern StgAnimRes * __ptr32 __uptr gCommonRes;
extern StgAnimStage * __ptr32 __uptr gBtlStage;

StgAnimTable * __ptr32 __uptr gStgAnimTable = 0;

extern StgAnimWork *Battle_GetWork(void);
extern void BtlStage_Init(void *stage, void *arg);
extern s32 BtlStage_IsObjBroken(s32 idx);
extern void StgOfsTable_Relocate(StgAnimTable *t);
extern void *StgOfsTable_Get(StgAnimTable *t, s32 i);
extern s32 StgOfsTable_GetCount(StgAnimTable *t);
extern void Res_RelocateOffsets(void *out, void *base, void *hdr);


void StgModel_InitStage(void) {
    u32 * __ptr32 __uptr file = gCommonRes->stage;
    void * __ptr32 __uptr stage = (u8 * __ptr32 __uptr )file + file[1] / 4 * 4;

    BtlStage_Init(stage, stage);
}


void StgModel_ResetAnims(void) {
    StgAnimData * __ptr32 __uptr data;
    StgAnimObjDef * __ptr32 __uptr def;
    s32 i;
    s32 anim;

    if (gStgAnimTable == 0) {
        return;
    }
    data = gBtlStage->data;
    def = data->objDefs;
    for (i = 0; i < data->objCount; i++) {
        anim = def->anim;
        if (anim <= 0) {
            def++;
            continue;
        }
        if (!(def->type & 0x40000000) && BtlStage_IsObjBroken(i)) {
            def++;
            continue;
        }
        {
            StgAnimTrack * __ptr32 __uptr track = StgOfsTable_Get(gStgAnimTable, anim * 3 - 1);

            def->frame = Rand_FloatRange(0x0p0f, 0x800000p-23f) * (f32)track->length;
        }
        def++;
    }
}


void StgModel_BindAnims(void) {
    u32 * __ptr32 __uptr file = gCommonRes->stage;
    void * __ptr32 __uptr res;
    u32 * __ptr32 __uptr node;
    s32 i;
    s32 count;

    if (file == 0) {
        return;
    }
    if (file[10] == file[9]) {
        gStgAnimTable = 0;
        return;
    }
    gStgAnimTable = (StgAnimTable * __ptr32 __uptr )((u8 * __ptr32 __uptr )file + file[9] / 4 * 4);
    StgOfsTable_Relocate(gStgAnimTable);
    count = StgOfsTable_GetCount(gStgAnimTable);
    for (i = 0; i < count; i += 3) {
        res = StgOfsTable_Get(gStgAnimTable, i);
        Res_RelocateOffsets(&res, res, res);
        node = StgOfsTable_Get(gStgAnimTable, i + 1);
        Vu1Node_OrFlags((Vu1Node * __ptr32 __uptr )((u8 * __ptr32 __uptr )node + node[0] / 4 * 4), 0x3480, 0x3700);
    }
    StgModel_ResetAnims();
}


void StgModel_ClearAnims(void) {
    gStgAnimTable = 0;
}


void StgModel_UpdateAnims(void) {
    StgAnimData * __ptr32 __uptr data;
    StgAnimObjDef * __ptr32 __uptr def;
    s32 i;
    s32 anim;
    StgAnimTrack * __ptr32 __uptr track;

    if (gStgAnimTable == 0) {
        return;
    }
    if (Battle_GetWork()->flags & 0x100) {
        return;
    }
    data = gBtlStage->data;
    def = data->objDefs;
    for (i = 0; i < data->objCount; i++) {
        anim = def->anim;
        if (anim <= 0) {
            def++;
            continue;
        }
        if (!(def->type & 0x40000000) && BtlStage_IsObjBroken(i)) {
            def++;
            continue;
        }
        def->frame += 0x800000p-22f;
        track = StgOfsTable_Get(gStgAnimTable, anim * 3 - 1);
        if ((f32)track->length < def->frame) {
            def->frame = 0x0p0f;
        }
        def++;
    }
}
