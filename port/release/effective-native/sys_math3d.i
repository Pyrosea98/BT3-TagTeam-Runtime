# 1 "/src/src/sys/math3d.c"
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
# 1 "/src/src/sys/math3d.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/sys/math3d.c" 2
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
# 3 "/src/src/sys/math3d.c" 2

extern float Port_sqrtf(float x);
extern float Port_fabsf(float x);
extern float Port_sinf(float x);
extern float Port_cosf(float x);
extern float Port_atan2f(float y, float x);
extern float Mathf_Acos(float x);
extern float Mathf_Asin(float x);

extern void Vec4_Copy(void *dst, void *src);
extern void Vec3_Normalize(Vec4 *dst, Vec4 *src);
extern void Vec3_Cross(Vec4 *dst, Vec4 *a, Vec4 *b);
extern float Vec3_Dot(Vec4 *a, Vec4 *b);
extern void Mtx_StoreIdentity(Mtx44 *m);


void Vec3_Hermite(Vec4 *out, Vec4 *p0, Vec4 *p1, Vec4 *t0, Vec4 *t1, float t) {
    float h0 = (t - 0x800000p-23f) * (t - 0x800000p-23f) * (0x800000p-22f * t + 0x800000p-23f);
    float h1 = t * t * (0xc00000p-22f - 0x800000p-22f * t);
    float h2 = (0x800000p-23f - t) * (0x800000p-23f - t) * t;
    float h3 = (t - 0x800000p-23f) * t * t;

    out->x = h0 * p0->x + h1 * p1->x + h2 * t0->x + h3 * t1->x;
    out->y = h0 * p0->y + h1 * p1->y + h2 * t0->y + h3 * t1->y;
    out->z = h0 * p0->z + h1 * p1->z + h2 * t0->z + h3 * t1->z;
}


void Quat_SetIdentity(Quat *q) {
    q->x = 0x0p0f;
    q->y = 0x0p0f;
    q->z = 0x0p0f;
    q->w = 0x800000p-23f;
}


void Quat_FromAxisAngle(Quat *out, float x, float y, float z, float angle) {
    float len = Port_sqrtf(x * x + y * y + z * z);

    if (len > 0x8637bdp-43f) {
        float half = angle * 0x800000p-24f;
        float s = Port_sinf(half);
        float inv = 0x800000p-23f / len;

        out->x = x * inv * s;
        out->y = y * inv * s;
        out->z = z * inv * s;
        out->w = Port_cosf(half);
    } else {
        out->x = 0x0p0f;
        out->y = 0x0p0f;
        out->z = 0x0p0f;
        out->w = 0x800000p-23f;
    }
}


void Quat_FromVectors(Quat *out, Vec4 *from, Vec4 *to, float t) {
    Vec4 a;
    Vec4 b;
    Vec4 axis;
    float s;
    float inv;

    Vec3_Normalize(&a, from);
    Vec3_Normalize(&b, to);
    Vec3_Cross(&axis, &a, &b);
    s = Port_sqrtf((Vec3_Dot(&a, &b) + 0x800000p-23f) * 0x800000p-22f);
    inv = 0x800000p-23f / s;
    out->x = axis.x * inv;
    out->y = axis.y * inv;
    out->z = axis.z * inv;
    out->w = s * 0x800000p-24f;
    if (t != 0x800000p-23f) {
        Quat_SlerpIdentity(out, out, t);
    }
}


float Quat_LengthSq(Quat *q) {
    return q->x * q->x + q->y * q->y + q->z * q->z + q->w * q->w;
}


float Quat_Length(Quat *q) {
    return Port_sqrtf(Quat_LengthSq(q));
}


void Quat_SlerpIdentity(Quat *out, Quat *q, float t) {
    float w;
    float angle;
    float s;

    w = Port_fabsf(q->w);
    if (w > 0x800000p-23f) {
        w = 0x800000p-23f;
    }
    angle = Mathf_Acos(w);
    s = Port_sinf(angle);
    if (s < 0x8637bdp-43f) {
        out->x = 0x0p0f;
        out->y = 0x0p0f;
        out->z = 0x0p0f;
        out->w = 0x800000p-23f;
    } else {
        float inv = 0x800000p-23f / s;
        float ka = Port_sinf(angle * (0x800000p-23f - t)) * inv;
        float kb = Port_sinf(angle * t) * inv;

        out->x = q->x * kb;
        out->y = q->y * kb;
        out->z = q->z * kb;
        out->w = ka + q->w * kb;
    }
}


float Quat_GetAngle(Quat *q) {
    float w = q->w;

    if (w < (-0x800000p-23f)) {
        w = (-0x800000p-23f);
    }
    if (w > 0x800000p-23f) {
        w = 0x800000p-23f;
    }
    return Mathf_Acos(w) * 0x800000p-22f;
}


void Quat_Conjugate(Quat *out, Quat *q) {
    out->x = -q->x;
    out->y = -q->y;
    out->z = -q->z;
    out->w = q->w;
}


void Quat_Inverse(Quat *out, Quat *q) {
    float inv = 0x800000p-23f / Quat_LengthSq(q);

    out->x = -q->x * inv;
    out->y = -q->y * inv;
    out->z = -q->z * inv;
    out->w = q->w * inv;
}


void Quat_Mul(Quat *out, Quat *a, Quat *b) {
    Quat unused;
    float x, y, z, w;

    w = a->w * b->w - a->x * b->x - a->y * b->y - a->z * b->z;
    x = a->w * b->x + a->x * b->w + a->y * b->z - a->z * b->y;
    y = a->w * b->y - a->x * b->z + a->y * b->w + a->z * b->x;
    z = a->w * b->z + a->x * b->y - a->y * b->x + a->z * b->w;
    out->x = x;
    out->y = y;
    out->z = z;
    out->w = w;
}


static inline float Quat_Dot(Quat *a, Quat *b) {
    return a->x * b->x + a->y * b->y + a->z * b->z + a->w * b->w;
}


void Quat_Slerp(Quat *out, Quat *a, Quat *b, float t) {
    Quat qa;
    Quat qb;
    float dot;
    float c;
    float angle;
    float s;

    Vec4_Copy(&qa, a);
    Vec4_Copy(&qb, b);
    dot = Quat_Dot(&qa, &qb);
    if (dot < 0x0p0f) {
        qb.x = -qb.x;
        qb.y = -qb.y;
        qb.z = -qb.z;
        qb.w = -qb.w;
        c = Quat_Dot(&qa, &qb);
    } else {
        c = dot;
    }
    if (c > 0x800000p-23f) {
        c = 0x800000p-23f;
    }
    angle = Mathf_Acos(c);
    s = Port_sinf(angle);
    if (s < 0x8637bdp-43f) {
        out->x = qa.x;
        out->y = qa.y;
        out->z = qa.z;
        out->w = qa.w;
    } else {
        float inv = 0x800000p-23f / s;
        float ka = Port_sinf(angle * (0x800000p-23f - t)) * inv;
        float kb = Port_sinf(angle * t) * inv;

        out->x = qa.x * ka + qb.x * kb;
        out->y = qa.y * ka + qb.y * kb;
        out->z = qa.z * ka + qb.z * kb;
        out->w = qa.w * ka + qb.w * kb;
    }
}


void Quat_ConjugateBy(Quat *out, Quat *q, Quat *r) {
    Quat inv;
    Quat tmp;

    Quat_Inverse(&inv, r);
    Quat_Mul(&tmp, q, &inv);
    Quat_Mul(&tmp, r, &tmp);
    out->x = tmp.x;
    out->y = tmp.y;
    out->z = tmp.z;
    out->w = tmp.w;
}


void Quat_LimitAngle(Quat *out, Quat *q, float maxAngle) {
    if (Port_fabsf(maxAngle) >= 0xc90fdap-22f) {
        Vec4_Copy(out, q);
        return;
    }
    if (Port_fabsf(q->w) > 0xffffefp-24f) {
        Vec4_Copy(out, q);
        return;
    }
    if (Port_cosf(maxAngle * 0x800000p-24f) < q->w) {
        Vec4_Copy(out, q);
        return;
    }
    Quat_FromAxisAngle(out, q->x, q->y, q->z, maxAngle);
}


void Quat_Normalize(Quat *out, Quat *q) {
    Quat tmp;
    float inv = 0x800000p-23f / Quat_Length(out);

    tmp.x = q->x * inv;
    tmp.y = q->y * inv;
    tmp.z = q->z * inv;
    tmp.w = q->w * inv;
    Vec4_Copy(out, &tmp);
}



u64 Quat_Pack(Quat *q) {
    float v[4];
    s32 largest;
    s32 i;
    float best;
    u64 packed;

    Vec4_Copy(v, q);
    largest = 0;
    best = Port_fabsf(v[0]);
    for (i = 1; i < 4; i++) {
        if (best < Port_fabsf(v[i])) {
            best = Port_fabsf(v[i]);
            largest = i;
        }
    }
    if (v[largest] < 0x0p0f) {
        v[0] = -v[0];
        v[1] = -v[1];
        v[2] = -v[2];
        v[3] = -v[3];
    }
    for (i = largest; i < 3; i++) {
        v[i] = v[i + 1];
    }
    packed = 0;
    for (i = 0; i < 3; i++) {
        s32 n = (v[i] * 0xb504f3p-24f + 0x800000p-24f) * 0xfffff0p-4f;

        if (n < 0) {
            n = 0;
        }
        if (n > 0xFFFFF) {
            n = 0xFFFFF;
        }
        packed |= (u64)n << (i * 20);
    }
    return packed | ((u64)largest << 60);
}


void Quat_Unpack(Quat *out, u64 packed) {
    float v[4];
    s32 largest;
    s32 i;
    float sum;
    float w;

    largest = packed >> 60;



    if(largest>3){out->x=out->y=out->z=0x0p0f;out->w=0x800000p-23f;return;}

    for (i = 0; i < 3; i++) {
        sum = (u32)(packed >> (i * 20)) & 0xFFFFF;
        v[i] = (sum * 0x800008p-43f - 0x800000p-24f) * 0xb504f3p-23f;
    }
    sum = 0x0p0f;
    for (i = 0; i < 3; i++) {
        sum += v[i] * v[i];
    }


    if(!(sum>=0x0p0f&&sum<=0x800053p-23f)){out->x=out->y=out->z=0x0p0f;out->w=0x800000p-23f;return;}
    if(sum>0x800000p-23f)sum=0x800000p-23f;

    w = Port_sqrtf(0x800000p-23f - sum);
    for (i = 3; i > largest; i--) {
        v[i] = v[i - 1];
    }
    v[largest] = w;
    Vec4_Copy(out, v);
}


void Quat_ToMtx(Mtx44 *out, Quat *q) {
    float x = q->x;
    float y = q->y;
    float z = q->z;
    float w = q->w;
    float xx = x * x;
    float yy = y * y;

    Mtx_StoreIdentity(out);
    out->m[0][0] = 0x800000p-23f - 0x800000p-22f * yy - 0x800000p-22f * (z * z);
    out->m[0][1] = 0x800000p-22f * x * y + 0x800000p-22f * w * z;
    out->m[0][2] = 0x800000p-22f * x * z - 0x800000p-22f * w * y;
    out->m[1][0] = 0x800000p-22f * x * y - 0x800000p-22f * w * z;
    out->m[1][1] = 0x800000p-23f - 0x800000p-22f * xx - 0x800000p-22f * (z * z);
    out->m[1][2] = 0x800000p-22f * y * z + 0x800000p-22f * w * x;
    out->m[2][0] = 0x800000p-22f * x * z + 0x800000p-22f * w * y;
    out->m[2][1] = 0x800000p-22f * y * z - 0x800000p-22f * w * x;
    out->m[2][2] = 0x800000p-23f - 0x800000p-22f * xx - 0x800000p-22f * yy;
}


void Quat_FromEuler(Quat *out, Vec4 *angles) {
    Quat qx;
    Quat qy;
    Quat qz;

    Quat_FromAxisAngle(&qx, 0x800000p-23f, 0x0p0f, 0x0p0f, angles->x);
    Quat_FromAxisAngle(&qy, 0x0p0f, 0x800000p-23f, 0x0p0f, angles->y);
    Quat_FromAxisAngle(&qz, 0x0p0f, 0x0p0f, 0x800000p-23f, angles->z);
    Quat_Mul(out, &qx, &qz);
    Quat_Mul(out, &qy, out);
}


void Mtx_ToEuler(Vec4 *out, Mtx44 *m) {
    float s = -m->m[2][1];

    if (s < (-0x800000p-23f)) {
        s = (-0x800000p-23f);
    }
    if (s > 0x800000p-23f) {
        s = 0x800000p-23f;
    }
    out->x = Mathf_Asin(s);
    if (m->m[2][1] < 0xfff972p-24f) {
        if (m->m[2][1] > (-0xfff972p-24f)) {
            out->y = Port_atan2f(m->m[2][0], m->m[2][2]);
            out->z = Port_atan2f(m->m[0][1], m->m[1][1]);
        } else {
            out->y = Port_atan2f(m->m[1][0], m->m[0][0]);
            out->z = 0x0p0f;
        }
    } else {
        out->y = -Port_atan2f(m->m[1][0], m->m[0][0]);
        out->z = 0x0p0f;
    }
    out->w = 0x0p0f;
}


void Quat_ToEuler(Vec4 *out, Quat *q) {
    Mtx44 m;

    Quat_ToMtx(&m, q);
    Mtx_ToEuler(out, &m);
}


void Quat_FromMtx(Quat *out, Mtx44 *m) {
    float tr = m->m[0][0] + 0x800000p-23f + m->m[1][1] + m->m[2][2];
    float s;

    if (tr > 0xd1b717p-37f) {
        s = 0x800000p-24f / Port_sqrtf(tr);
        out->w = 0x800000p-25f / s;
        out->x = (m->m[1][2] - m->m[2][1]) * s;
        out->y = (m->m[2][0] - m->m[0][2]) * s;
        out->z = (m->m[0][1] - m->m[1][0]) * s;
    } else if (m->m[0][0] > m->m[1][1] && m->m[0][0] > m->m[2][2]) {
        s = Port_sqrtf(m->m[0][0] + 0x800000p-23f - m->m[1][1] - m->m[2][2]) * 0x800000p-22f;
        out->x = s * 0x800000p-25f;
        out->y = (m->m[1][0] + m->m[0][1]) / s;
        out->z = (m->m[2][0] + m->m[0][2]) / s;
        out->w = (m->m[1][2] - m->m[2][1]) / s;
    } else if (m->m[1][1] > m->m[2][2]) {
        s = Port_sqrtf(m->m[1][1] + 0x800000p-23f - m->m[0][0] - m->m[2][2]) * 0x800000p-22f;
        out->x = (m->m[1][0] + m->m[0][1]) / s;
        out->y = s * 0x800000p-25f;
        out->z = (m->m[2][1] + m->m[1][2]) / s;
        out->w = (m->m[2][0] - m->m[0][2]) / s;
    } else {
        s = Port_sqrtf(m->m[2][2] + 0x800000p-23f - m->m[0][0] - m->m[1][1]) * 0x800000p-22f;
        out->x = (m->m[2][0] + m->m[0][2]) / s;
        out->y = (m->m[2][1] + m->m[1][2]) / s;
        out->z = s * 0x800000p-25f;
        out->w = (m->m[0][1] - m->m[1][0]) / s;
    }
}
