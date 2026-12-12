# 1 "/src/src/sys/rigid.c"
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
# 1 "/src/src/sys/rigid.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/sys/rigid.c" 2
# 1 "include/sys/rigid.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/rigid.h" 2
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
# 6 "include/sys/rigid.h" 2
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
# 3 "/src/src/sys/rigid.c" 2



extern void *memset(void *dst, s32 value, u32 size);
extern f32 Port_sqrtf(f32 x);

extern void Vec4_Copy(Vec4 *dst, Vec4 *src);
extern void Vec4_Sub(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec3_Normalize(Vec4 *dst, Vec4 *src);
extern void Vec3_Cross(Vec4 *dst, Vec4 *a, Vec4 *b);
extern f32 Vec3_Dot(Vec4 *a, Vec4 *b);
extern void Mtx_StoreIdentity(Mtx44 *dst);
extern void Mtx_Copy(Mtx44 *dst, Mtx44 *src);
extern f32 Vec3_Dist(Vec4 *a, Vec4 *b);
extern f32 Mathf_Sqrt(f32 x);
extern void ColSphere_Set(RigidSphere *out, Vec4 *center, f32 radius);


void Vec3_ScaleNeg(Vec4 *out, Vec4 *v, f32 scale) {
    scale = -scale;
    out->x = scale * v->x;
    out->y = scale * v->y;
    out->z = scale * v->z;
}


void Rigid_EulerAccel(Vec4 *out, Vec4 *angVel, Vec4 *torque, Vec4 *inertia) {
    out->x = (torque->x + (inertia->y - inertia->z) * angVel->y * angVel->z) / inertia->x;
    out->y = (torque->y + (inertia->z - inertia->x) * angVel->z * angVel->x) / inertia->y;
    out->z = (torque->z + (inertia->x - inertia->y) * angVel->x * angVel->y) / inertia->z;
}


void Mat3_SetSkew(Mat3 *out, Vec4 *v) {
    out->m[0][0] = 0x0p0f;
    out->m[0][1] = v->z;
    out->m[0][2] = -v->y;
    out->m[1][0] = -v->z;
    out->m[1][1] = 0x0p0f;
    out->m[1][2] = v->x;
    out->m[2][0] = v->y;
    out->m[2][1] = -v->x;
    out->m[2][2] = 0x0p0f;
}


void Mat3_Mul(Mat3 *out, Mat3 *a, Mat3 *b) {
    out->m[0][0] = a->m[0][0] * b->m[0][0] + a->m[0][1] * b->m[1][0] + a->m[0][2] * b->m[2][0];
    out->m[0][1] = a->m[0][0] * b->m[0][1] + a->m[0][1] * b->m[1][1] + a->m[0][2] * b->m[2][1];
    out->m[0][2] = a->m[0][0] * b->m[0][2] + a->m[0][1] * b->m[1][2] + a->m[0][2] * b->m[2][2];
    out->m[1][0] = a->m[1][0] * b->m[0][0] + a->m[1][1] * b->m[1][0] + a->m[1][2] * b->m[2][0];
    out->m[1][1] = a->m[1][0] * b->m[0][1] + a->m[1][1] * b->m[1][1] + a->m[1][2] * b->m[2][1];
    out->m[1][2] = a->m[1][0] * b->m[0][2] + a->m[1][1] * b->m[1][2] + a->m[1][2] * b->m[2][2];
    out->m[2][0] = a->m[2][0] * b->m[0][0] + a->m[2][1] * b->m[1][0] + a->m[2][2] * b->m[2][0];
    out->m[2][1] = a->m[2][0] * b->m[0][1] + a->m[2][1] * b->m[1][1] + a->m[2][2] * b->m[2][1];
    out->m[2][2] = a->m[2][0] * b->m[0][2] + a->m[2][1] * b->m[1][2] + a->m[2][2] * b->m[2][2];
}


void Mat3_Add(Mat3 *out, Mat3 *a, Mat3 *b) {
    out->m[0][0] = a->m[0][0] + b->m[0][0];
    out->m[0][1] = a->m[0][1] + b->m[0][1];
    out->m[0][2] = a->m[0][2] + b->m[0][2];
    out->m[1][0] = a->m[1][0] + b->m[1][0];
    out->m[1][1] = a->m[1][1] + b->m[1][1];
    out->m[1][2] = a->m[1][2] + b->m[1][2];
    out->m[2][0] = a->m[2][0] + b->m[2][0];
    out->m[2][1] = a->m[2][1] + b->m[2][1];
    out->m[2][2] = a->m[2][2] + b->m[2][2];
}


void Mat3_MulVecCols(Vec4 *out, Vec4 *v, Mat3 *m) {
    out->x = v->x * m->m[0][0] + v->y * m->m[0][1] + v->z * m->m[0][2];
    out->y = v->x * m->m[1][0] + v->y * m->m[1][1] + v->z * m->m[1][2];
    out->z = v->x * m->m[2][0] + v->y * m->m[2][1] + v->z * m->m[2][2];
}


void Mat3_MulVecRows(Vec4 *out, Vec4 *v, Mat3 *m) {
    out->x = v->x * m->m[0][0] + v->y * m->m[1][0] + v->z * m->m[2][0];
    out->y = v->x * m->m[0][1] + v->y * m->m[1][1] + v->z * m->m[2][1];
    out->z = v->x * m->m[0][2] + v->y * m->m[1][2] + v->z * m->m[2][2];
}


void Mat3_Orthonormalize(Mat3 *m) {
    Vec4 z;
    Vec4 y;
    Vec4 x;

    z.x = m->m[2][0];
    z.y = m->m[2][1];
    z.z = m->m[2][2];
    Vec3_Normalize(&z, &z);
    m->m[2][0] = z.x;
    m->m[2][1] = z.y;
    m->m[2][2] = z.z;
    y.x = m->m[1][0];
    y.y = m->m[1][1];
    y.z = m->m[1][2];
    Vec3_Cross(&x, &y, &z);
    Vec3_Normalize(&x, &x);
    m->m[0][0] = x.x;
    m->m[0][1] = x.y;
    m->m[0][2] = x.z;
    Vec3_Cross(&y, &z, &x);
    m->m[1][0] = y.x;
    m->m[1][1] = y.y;
    m->m[1][2] = y.z;
}


void Rigid_Stub266CC0(void) {
}


void Rigid_AddForceAt(RigidBody *body, Vec4 *point, Vec4 *force) {
    Vec4 torque;
    Vec4 arm;

    Vec4_Sub(&arm, point, &body->center);
    Vec3_Cross(&torque, &arm, force);
    body->force.x += force->x;
    body->force.y += force->y;
    body->force.z += force->z;
    body->torque.x += torque.x;
    body->torque.y += torque.y;
    body->torque.z += torque.z;
}


void Rigid_Integrate(RigidBody *body, f32 dt) {
    Vec4 torque;
    Vec4 accel;
    f32 k;

    Rigid_Stub266CC0();
    k = dt / body->mass;
    body->vel.x += body->force.x * k;
    body->vel.y += body->force.y * k;
    body->vel.z += body->force.z * k;
    Mat3_MulVecCols(&torque, &body->torque, &body->rot);
    Rigid_EulerAccel(&accel, &body->angVelBody, &torque, &body->inertia);
    body->angVelBody.x += dt * accel.x * 0xffbe76p-24f;
    body->angVelBody.y += dt * accel.y * 0xffbe76p-24f;
    body->angVelBody.z += dt * accel.z * 0xffbe76p-24f;
    Mat3_MulVecRows(&body->angVel, &body->angVelBody, &body->rot);
    body->forceSum += Port_sqrtf(Vec3_Dot(&body->force, &body->force));
    body->force.x = 0x0p0f;
    body->force.y = 0x0p0f;
    body->force.z = 0x0p0f;
    body->force.w = 0x800000p-23f;
    body->torque.x = 0x0p0f;
    body->torque.y = 0x0p0f;
    body->torque.z = 0x0p0f;
    body->torque.w = 0x800000p-23f;
}


void Rigid_GetMatrix(Mtx44 *out, RigidBody *body) {
    Mtx_StoreIdentity(out);
    out->m[0][0] = body->rot.m[0][0];
    out->m[0][1] = body->rot.m[0][1];
    out->m[0][2] = body->rot.m[0][2];
    out->m[1][0] = body->rot.m[1][0];
    out->m[1][1] = body->rot.m[1][1];
    out->m[1][2] = body->rot.m[1][2];
    out->m[2][0] = body->rot.m[2][0];
    out->m[2][1] = body->rot.m[2][1];
    out->m[2][2] = body->rot.m[2][2];
    out->m[3][0] = body->pos.x;
    out->m[3][1] = body->pos.y;
    out->m[3][2] = body->pos.z;
}


void Rigid_AddGravity(RigidBody *body) {
    Vec4 force;

    force.x = 0x0p0f;
    force.y = body->mass * 0x9cccccp-20f;
    force.z = 0x0p0f;
    Rigid_AddForceAt(body, &body->center, &force);
}


void Rigid_Damp(RigidBody *body, f32 k) {
    body->vel.x -= body->vel.x * k;
    body->vel.y -= body->vel.y * k;
    body->vel.z -= body->vel.z * k;
    body->angVelBody.x -= body->angVelBody.x * k;
    body->angVelBody.y -= body->angVelBody.y * k;
    body->angVelBody.z -= body->angVelBody.z * k;
}


void Rigid_UpdateCenter(RigidBody *body) {
    Mat3_MulVecRows(&body->center, &body->localCenter, &body->rot);
    body->center.x += body->pos.x;
    body->center.y += body->pos.y;
    body->center.z += body->pos.z;
}



void Rigid_AddContact(RigidBody *body, Vec4 *point, Vec4 *normal, f32 restitution, f32 friction, f32 depth) {
    Vec4 arm;
    Vec4 vel;
    Vec4 force;
    Vec4 torque;
    Vec4 arm2;
    Vec4 frictionTorque;
    Vec4 tangent;
    Vec4 frictionForce;
    f32 damp;
    f32 spring;
    f32 mag;
    f32 d;

    damp = (0x800000p-23f - restitution) * 0x9cccccp-19f * body->mass;
    spring = body->mass * 0x92ffffp-16f;
    Vec4_Sub(&arm, point, &body->center);
    Vec3_Cross(&vel, &body->angVel, &arm);
    vel.x += body->vel.x;
    vel.y += body->vel.y;
    vel.z += body->vel.z;
    mag = spring * depth - damp * Vec3_Dot(&vel, normal);
    if (mag < 0x0p0f) {
        return;
    }
    force.x = mag * normal->x;
    force.y = mag * normal->y;
    force.z = mag * normal->z;
    Vec4_Sub(&arm2, point, &body->center);
    Vec3_Cross(&torque, &arm2, &force);
    Vec3_Dot(&torque, &torque);
    body->force.x += force.x;
    body->force.y += force.y;
    body->force.z += force.z;
    body->torque.x += torque.x;
    body->torque.y += torque.y;
    body->torque.z += torque.z;
    if (0x0p0f < friction) {
        d = Vec3_Dot(&vel, normal);
        tangent.x = vel.x - d * normal->x;
        tangent.y = vel.y - d * normal->y;
        tangent.z = vel.z - d * normal->z;
        Vec3_Normalize(&tangent, &tangent);
        Vec3_ScaleNeg(&frictionForce, &tangent, mag * 0xe66666p-24f);
        Vec3_Cross(&frictionTorque, &arm2, &frictionForce);
        Mathf_Sqrt(Vec3_Dot(&frictionTorque, &frictionTorque));
        body->force.x += frictionForce.x;
        body->force.y += frictionForce.y;
        body->force.z += frictionForce.z;
        body->torque.x += frictionTorque.x;
        body->torque.y += frictionTorque.y;
        body->torque.z += frictionTorque.z;
    }
}


void Rigid_Stub267390(void) {
}


void Rigid_Step(RigidBody *body, f32 dt) {
    Vec4 pos;
    Vec4 angle;
    Mat3 rot;
    Mat3 skew;
    Mat3 delta;

    Rigid_Integrate(body, dt);
    pos.x = body->pos.x + dt * body->vel.x;
    pos.y = body->pos.y + dt * body->vel.y;
    pos.z = body->pos.z + dt * body->vel.z;
    angle.x = dt * body->angVel.x;
    angle.y = dt * body->angVel.y;
    angle.z = dt * body->angVel.z;
    Mat3_SetSkew(&skew, &angle);
    Mat3_Mul(&delta, &body->rot, &skew);
    Mat3_Add(&rot, &body->rot, &delta);
    Mat3_Orthonormalize(&rot);
    Vec4_Copy(&body->pos, &pos);
    Mtx_Copy(&body->rot, &rot);
}


void Rigid_SetTransform(RigidBody *body, Vec4 *pos, Mtx44 *rot) {
    Vec4_Copy(&body->pos, pos);
    Mtx_Copy(&body->rot, rot);
    Vec4_Copy(&body->prevPos, &body->pos);
    Mtx_Copy(&body->prevRot, &body->rot);
    body->vel.x = 0x0p0f;
    body->vel.y = 0x0p0f;
    body->vel.z = 0x0p0f;
    body->vel.w = 0x800000p-23f;
    body->force.x = 0x0p0f;
    body->force.y = 0x0p0f;
    body->force.z = 0x0p0f;
    body->force.w = 0x800000p-23f;
    body->torque.x = 0x0p0f;
    body->torque.y = 0x0p0f;
    body->torque.z = 0x0p0f;
    body->torque.w = 0x800000p-23f;
    body->angVel.x = 0x0p0f;
    body->angVel.y = 0x0p0f;
    body->angVel.z = 0x0p0f;
    body->angVel.w = 0x800000p-23f;
    body->angVelBody.x = 0x0p0f;
    body->angVelBody.y = 0x0p0f;
    body->angVelBody.z = 0x0p0f;
    body->angVelBody.w = 0x800000p-23f;
    body->moved = 0x0p0f;
}


void Rigid_SetTransform2(RigidBody *body, Vec4 *pos, Mtx44 *rot) {
    Rigid_SetTransform(body, pos, rot);
}


void Rigid_BeginFrame(RigidBody *body) {
    body->prevFlags = body->flags;
    Vec4_Copy(&body->prevPos, &body->pos);
    Mtx_Copy(&body->prevRot, &body->rot);
    body->flags &= 0xFF;
    body->unk210 = 0;
}


void Rigid_SetVelocity(RigidBody *body, Vec4 *vel, Vec4 *angVel) {
    Vec4 a;
    Vec4 b;
    Vec4 w;

    Vec4_Copy(&w, angVel);
    Mat3_MulVecRows(&a, &w, &body->rot);
    Mat3_MulVecCols(&b, &a, &body->rot);
    body->angVelBody.x -= b.x;
    body->angVelBody.y -= b.y;
    body->angVelBody.z -= b.z;
    w.x = 0x0p0f;
    w.z = 0x0p0f;
    w.y = angVel->y;
    Mat3_MulVecCols(&b, &w, &body->rot);
    body->angVelBody.x += b.x;
    body->angVelBody.y += b.y;
    body->angVelBody.z += b.z;
    body->vel.x = vel->x;
    body->vel.y = vel->y;
    body->vel.z = vel->z;
}


s32 Rigid_CheckRest(RigidBody *body) {
    f32 sum;
    s32 ret;

    body->moved = Vec3_Dist(&body->pos, &body->prevPos);
    sum = ((body->angVel.x) < 0x0p0f ? -(body->angVel.x) : (body->angVel.x));
    sum += ((body->angVel.y) < 0x0p0f ? -(body->angVel.y) : (body->angVel.y));
    sum += ((body->angVel.z) < 0x0p0f ? -(body->angVel.z) : (body->angVel.z));
    if (__builtin_fabsf(body->angVel.x) < 0xccccccp-27f) {
        body->angVel.x *= 0xccccccp-26f;
    }
    if (__builtin_fabsf(body->angVel.y) < 0xccccccp-27f) {
        body->angVel.y *= 0xccccccp-26f;
    }
    if (__builtin_fabsf(body->angVel.z) < 0xccccccp-27f) {
        body->angVel.z *= 0xccccccp-26f;
    }
    if (__builtin_fabsf(body->angVelBody.x) < 0xccccccp-27f) {
        body->angVelBody.x *= 0xccccccp-26f;
    }
    if (__builtin_fabsf(body->angVelBody.y) < 0xccccccp-27f) {
        body->angVelBody.y *= 0xccccccp-26f;
    }
    if (__builtin_fabsf(body->angVelBody.z) < 0xccccccp-27f) {
        body->angVelBody.z *= 0xccccccp-26f;
    }
    if (__builtin_fabsf(body->angVel.x) < 0x999999p-26f) {
        body->angVel.x *= 0xb33333p-24f;
    }
    if (__builtin_fabsf(body->angVel.y) < 0x999999p-26f) {
        body->angVel.y *= 0xb33333p-24f;
    }
    if (__builtin_fabsf(body->angVel.z) < 0x999999p-26f) {
        body->angVel.z *= 0xb33333p-24f;
    }
    if (__builtin_fabsf(body->angVelBody.x) < 0x800000p-25f) {
        body->angVelBody.x *= 0xb33333p-24f;
    }
    if (__builtin_fabsf(body->angVelBody.y) < 0x800000p-25f) {
        body->angVelBody.y *= 0xb33333p-24f;
    }
    if (__builtin_fabsf(body->angVelBody.z) < 0x800000p-25f) {
        body->angVelBody.z *= 0xb33333p-24f;
    }
    ret = 0;
    if (body->moved <= 0xf5c28fp-30f && sum < 0xccccccp-26f) {
        Vec4_Copy(&body->pos, &body->prevPos);
        Mtx_Copy(&body->rot, &body->prevRot);
        ret = 1;
    }
    return ret;
}


void Rigid_SyncSpheres(RigidBody *body) {
    Vec4_Copy(&body->prevSphere.center, &body->pos);
    Vec4_Copy(&body->sphere.center, &body->pos);
}
# 435 "/src/src/sys/rigid.c"
void Rigid_Init(RigidBody *body, s32 user, f32 radius, f32 density) {
    Vec4 zero = { 0x0p0f, 0x0p0f, 0x0p0f, 0x800000p-23f };
    f32 inertia;

    body++;
    body--;
    memset(body, 0, sizeof(RigidBody));
    body->flags = 1;
    ColSphere_Set(&body->sphere, &zero, radius);
    Vec4_Copy(&body->localCenter, &zero);
    body->mass = radius * 0x96cbe3p-22f * radius * radius * density;
    inertia = body->mass * radius * radius * 0x800000p-22f / 0xa00000p-21f * 0xa00000p-19f;
    body->inertia.x = inertia;
    body->inertia.y = inertia;
    body->inertia.z = inertia;
    body->inertia.w = 0x800000p-23f;
    body->prevSphere = body->sphere;
    body->user = user;
}
