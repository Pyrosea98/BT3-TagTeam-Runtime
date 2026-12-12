# 1 "/src/src/battle/col_b.c"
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
# 1 "/src/src/battle/col_b.c" 2
# 34 "/src/src/battle/col_b.c"
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 35 "/src/src/battle/col_b.c" 2
# 1 "include/battle/col_b.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/col_b.h" 2
# 29 "include/battle/col_b.h"
typedef struct CpVec {
              f32 x;
              f32 y;
              f32 z;
              f32 w;
} __attribute__((aligned(16))) CpVec;


typedef struct CpVecA {
              f32 v[4];
} __attribute__((aligned(16))) CpVecA;


typedef struct CpBox {
               f32 min[3];
               f32 max[3];
} CpBox;


typedef struct CpSphere {
               CpVec pos;
               f32 radius;
               f32 radiusSq;
               f32 unk18[2];
} CpSphere;


typedef struct CpSeg {
               CpVec a;
               CpVec b;
} CpSeg;


typedef struct CpRay {
               CpVec origin;
               CpVec dir;
} CpRay;


typedef struct CpCapsule {
               CpVec a;
               CpVec b;
               f32 radius;
               f32 unk24[3];
} CpCapsule;




typedef struct CpTri {
               CpVec v[3];
               CpVec nrm;
} CpTri;


typedef struct CpSweep {
               CpCapsule cap;
               CpSphere sphere;
               CpVec delta;
               CpVec dir;
               f32 length;
} CpSweep;


typedef struct CpObb {
                CpVec center;
                CpVec half;
                CpVec axis[3];
                f32 mtx[4][4];
                CpVec local[8];
                CpVec world[8];
} CpObb;




typedef struct CbFontOut {
              u64 * __ptr32 __uptr p;
} CbFontOut;


typedef struct CbFontClip {
               u8 unk0[0x30];
               u16 x0;
               u16 y0;
               u16 x1;
               u16 y1;
} CbFontClip;


s32 ColLine2_Intersect(f32 *p, f32 *q, f32 *r, f32 *s, f32 *t);
s32 ColSweep_TestTri(CpSweep *sw, CpTri *tri, CpVec *pos, f32 *dist);
s32 ColSeg_TestTri(CpSeg *seg, CpTri *tri, CpVec *pos, f32 *dist);
s32 ColSphere_ContactObb(CpSphere *sph, CpObb *obb, CpVec *nrm, CpVec *pos, f32 *depth);
s32 ColSphere_TestObb(CpSphere *sph, CpObb *obb);
s32 ColSphere_TestRay(CpSphere *sph, CpRay *ray, f32 *t, CpVec *pos);
s32 ColSphere_TestLine(CpSphere *sph, CpVec *a, CpVec *b, s32 *count, f32 *t0, f32 *t1);
s32 ColSphere_TestSphere(CpSphere *a, CpSphere *b);
s32 ColSphere_ContactSphere(CpSphere *a, CpSphere *b, CpVec *nrm, CpVec *pos, f32 *depth);
s32 ColSphere_SweepSphere(CpSphere *a, CpSphere *b, CpVec *moveA, CpVec *moveB, f32 *t);
s32 ColSphere_SeparateSphere(CpSphere *a, CpSphere *b, CpVec *posA, CpVec *posB, CpVec *nrm);
f32 ColTri_DistSqPoint(CpVec *pt, CpTri *tri, f32 *s, f32 *t);
void ColTri_GetPoint(CpVec *out, CpTri *tri, f32 s, f32 t);
s32 ColSphere_TestTri(CpVec *pos, CpSphere *sph, CpTri *tri);
void ColBounds_OfCapsule(CpBox *box, CpCapsule *cap);
void ColBounds_OfSphere(CpBox *box, CpSphere *sph);
void ColRay_FromSeg(CpRay *ray, CpSeg *seg);
void ColBounds_AddSphere(CpBox *box, CpSphere *sph);
void ColBounds_OfObb(CpBox *box, CpObb *obb);
void ColBounds_OfSeg(CpBox *box, CpSeg *seg);
void ColCapsule_GetLongSeg(CpSeg *out, CpCapsule *cap);
void ColCapsule_GetLongSegDir(CpSeg *out, CpVec *dir, CpCapsule *cap);
void ColCapsule_GetBoundSphere(CpSphere *out, CpCapsule *cap);
s32 ColSeg_ClosestToSeg(CpSeg *a, CpSeg *b, CpVec *onA, CpVec *onB);
f32 ColLine_DistSqPoint(CpVec *pt, CpVec *a, CpVec *b, CpVec *out);
f32 ColLine_DistPoint(CpVec *pt, CpVec *a, CpVec *b, CpVec *out);
void ColSeg_NearestOnLine(CpVec *a, CpVec *l, CpVec *b, s32 infinite, f32 epsSq, CpVec *out, f32 *param);
void ColSeg_NearestParallel(CpSeg *a, CpVec *la, CpSeg *b, CpVec *lb, s32 infinite, f32 epsSq, CpVec *onA,
                            CpVec *onB);
void ColSeg_AdjustNearest(CpVec *a, CpVec *la, CpVec *b, CpVec *lb, f32 epsSq, f32 s, f32 t, CpVec *onA,
                          CpVec *onB);
s32 ColSeg_Nearest(CpSeg *a, CpSeg *b, CpVec *onA, CpVec *onB);
void ColCapsule_Set(CpCapsule *cap, CpVec *a, CpVec *b, f32 radius);
void ColSeg_GetMidpoint3(CpVec *out, CpSeg *seg);
void ColSweep_FromCapsule(CpSweep *sw, CpCapsule *cap);
void ColPlane_FromPoints(CpVec *plane, CpVec *a, CpVec *b, CpVec *c);
void ColPlane_ProjectPoint(CpVec *out, CpVec *plane, CpVec *pt);
f32 ColPlane_DistPoint(CpVec *plane, CpVec *pt);
void ColSeg_Set2(CpSeg *seg, CpVec *a, CpVec *b);
void ColSeg_Set(CpSeg *seg, CpVec *a, CpVec *b);
void ColSeg_GetMidpoint(CpSeg *seg, CpVec *out);
void ColSphere_Set(CpSphere *sph, CpVec *pos, f32 radius);
void ColTri_Set(CpTri *tri, CpVec *a, CpVec *b, CpVec *c, CpVec *nrm);
s32 ColTri_ContainsPoint(CpTri *tri, CpVec *pt);


s32 Font_IsInGsRange(s32 x0, s32 y0, s32 x1, s32 y1);
s32 Font_IsInClip(CbFontClip *clip, s32 x0, s32 y0, s32 x1, s32 y1);
void Font_BeginPacket(CbFontOut *out);
void Font_EndPacket(CbFontOut *out);
void Font_PutSprite(CbFontOut *out, s32 x0, s32 y0, s32 x1, s32 y1, s32 u0, s32 v0, s32 u1, s32 v1, u32 rgba,
                    u64 tex0);
# 36 "/src/src/battle/col_b.c" 2

extern f32 Port_sqrtf(f32 x);
# 49 "/src/src/battle/col_b.c"
extern void Vec4_Copy(CpVec *dst, CpVec *src);
extern void Vec4_Add(CpVec *out, CpVec *a, CpVec *b);
extern void Vec4_Sub(CpVec *out, CpVec *a, CpVec *b);
extern void Vec4_Scale(CpVec *out, CpVec *v, f32 s);
extern void Vec3_Scale(CpVec *out, CpVec *v, f32 s);
extern f32 Vec3_Dot(CpVec *a, CpVec *b);
extern void Vec3_Cross(CpVec *out, CpVec *a, CpVec *b);
extern void Vec3_Normalize(CpVec *out, CpVec *v);
extern f32 Vec3_LengthSq(CpVec *v);
extern f32 Vec3_Dist(CpVec *a, CpVec *b);


extern void StgAabb_SetEmpty(CpBox *box);
extern void ColBox_AddPoint(CpBox *box, CpVec *pt);
# 74 "/src/src/battle/col_b.c"
s32 ColLine2_Intersect(f32 *p, f32 *q, f32 *r, f32 *s, f32 *t) {
    CpVec d1;
    CpVec d2;
    f32 det;

    d1.x = q[0] - p[0];
    d1.y = q[1] - p[1];
    d2.x = r[0] - s[0];
    d2.y = r[1] - s[1];
    det = d2.y * d1.x - d2.x * d1.y;
    if (det == 0x0p0f) {
        return 0;
    }
    if (t != 0) {
        *t = (d2.x * (p[1] - r[1]) - d2.y * (p[0] - r[0])) / det;
    }
    return 1;
}
# 107 "/src/src/battle/col_b.c"
s32 ColSweep_TestTri(CpSweep *sw, CpTri *tri, CpVec *pos, f32 *dist) {
    CpVec off;
    CpVec dir;
    CpVec plane;
    CpVec p;
    CpVec q;
    CpVec e;
    CpVecA a;
    CpVecA b;
    CpVec pl;
    CpVec c;
    CpVec proj;
    CpVec near;
    CpVec n2;
    CpVecA hit;
    CpVecA hit2;
    CpVecA p0;
    CpVecA p1;
    CpVecA p2;
    CpVecA p3;
    CpVec at;
    CpVec va;
    CpVec vb;
    s32 cnt;
    f32 t0;
    f32 t1;
    f32 t;
    s32 kind;
    f32 best;
    f32 h;
    s32 i;

    Vec4_Copy(&dir, &sw->dir);
    if (Vec3_Dot(&dir, &tri->nrm) > (-0x83126ep-33f)) {
        return 0;
    }
    best = 0xfffffep104f;
    Vec4_Copy(&plane, &tri->nrm);
    plane.w = -plane.w;
    kind = -1;
    h = Vec3_Dot(&plane, &sw->sphere.pos) + plane.w;
    if (h < -sw->sphere.radius) {
        return 0;
    }
    if (h > sw->sphere.radius) {
        f32 dn;

        h -= sw->sphere.radius;
        dn = Vec3_Dot(&tri->nrm, &dir);
        if (dn != 0x0p0f) {
            h = -h / dn;
            p.x = sw->sphere.pos.x + dir.x * h;
            p.y = sw->sphere.pos.y + dir.y * h;
            p.z = sw->sphere.pos.z + dir.z * h;
            p.w = 0x800000p-23f;
            if (ColTri_ContainsPoint(tri, &p) && h < best) {
                Vec4_Copy(&off, &tri->nrm);
                best = h;
                kind = 0;
            }
        }
    }
    for (i = 0; i < 3; i++) {
        t0 = 0xfffffep104f;
        t1 = 0xfffffep104f;
        Vec4_Copy(&p, &tri->v[i]);
        Vec4_Sub(&q, &p, &dir);
        Vec4_Sub(&e, &q, &p);
        if (ColSphere_TestLine(&sw->sphere, &p, &q, &cnt, &t0, &t1)) {
            f32 m = t0;

            if (t1 < m) {
                m = t1;
            }
            if (m < 0x0p0f) {
                continue;
            }
            if (m < best) {
                best = m;
                a.v[0] = p.x + e.x * best;
                a.v[1] = p.y + e.y * best;
                a.v[2] = p.z + e.z * best;
                kind = 1;
                Vec4_Sub(&off, &sw->sphere.pos, (CpVec * __ptr32 __uptr )&a);
            }
        }
    }
    for (i = 0; i < 3; i++) {
        f32 rad;
        f32 d;
        f32 ax;
        f32 ay;
        f32 az;
        s32 i0;
        s32 i1;

        s32 j;

        Vec4_Copy((CpVec * __ptr32 __uptr )&a, &tri->v[i]);
        j = i + 1;
        if (j == 3) {
            j = 0;
        }
        Vec4_Copy((CpVec * __ptr32 __uptr )&b, &tri->v[j]);
        i0 = 0;
        i1 = 1;
        Vec4_Sub(&c, (CpVec * __ptr32 __uptr )&b, &dir);
        ColPlane_FromPoints(&pl, (CpVec * __ptr32 __uptr )&a, (CpVec * __ptr32 __uptr )&b, &c);
        d = Vec3_Dot(&pl, &sw->sphere.pos) + pl.w;
        if (d > sw->sphere.radius) {
            continue;
        }
        if (d < -sw->sphere.radius) {
            continue;
        }
        rad = Port_sqrtf(sw->sphere.radius * sw->sphere.radius - d * d);
        ColPlane_ProjectPoint(&proj, &pl, &sw->sphere.pos);
        ColLine_DistPoint(&proj, (CpVec * __ptr32 __uptr )&a, (CpVec * __ptr32 __uptr )&b, &near);
        Vec4_Sub(&n2, &near, &proj);
        Vec3_Normalize(&n2, &n2);
        hit.v[0] = n2.x * rad + proj.x;
        hit.v[1] = n2.y * rad + proj.y;
        hit.v[2] = n2.z * rad + proj.z;
        ax = __builtin_fabsf(pl.x);
        ay = __builtin_fabsf(pl.y);
        az = __builtin_fabsf(pl.z);
        if (ax > ay && ax > az) {
            i0 = 1;
            i1 = 2;
        } else if (ay > az) {
            i0 = 0;
            i1 = 2;
        }
        Vec4_Add((CpVec * __ptr32 __uptr )&hit2, (CpVec * __ptr32 __uptr )&hit, &dir);
        p0.v[0] = hit.v[i0];
        p0.v[1] = hit.v[i1];
        p1.v[0] = hit2.v[i0];
        p1.v[1] = hit2.v[i1];
        p2.v[0] = a.v[i0];
        p2.v[1] = a.v[i1];
        p3.v[0] = b.v[i0];
        p3.v[1] = b.v[i1];
        if (ColLine2_Intersect(p0.v, p1.v, p2.v, p3.v, &t)) {
            if (t < 0x0p0f) {
                continue;
            }
            at.x = hit.v[0] + dir.x * t;
            at.y = hit.v[1] + dir.y * t;
            at.z = hit.v[2] + dir.z * t;
            Vec4_Sub(&va, (CpVec * __ptr32 __uptr )&a, &at);
            Vec4_Sub(&vb, (CpVec * __ptr32 __uptr )&b, &at);
            if (Vec3_Dot(&va, &vb) > 0x0p0f) {
                continue;
            }
            if (t > best) {
                continue;
            }
            best = t;
            Vec4_Sub(&off, &sw->sphere.pos, (CpVec * __ptr32 __uptr )&hit);
            kind = 2;
        }
    }
    if (kind != -1) {
        pos->x = sw->cap.a.x + best * dir.x;
        pos->y = sw->cap.a.y + best * dir.y;
        pos->z = sw->cap.a.z + best * dir.z;
        *dist = best;
    }
    return kind != -1;
}





s32 ColSeg_TestTri(CpSeg *seg, CpTri *tri, CpVec *pos, f32 *dist) {
    CpVec e1;
    CpVec e2;
    CpVec n;
    CpVec d;
    CpVec c;
    CpVec w;
    f32 det;
    f32 u;
    f32 v;
    f32 inv;
    f32 k;
    s32 ret;

    Vec4_Sub(&e1, &tri->v[1], &tri->v[0]);
    Vec4_Sub(&e2, &tri->v[2], &tri->v[0]);
    Vec4_Sub(&d, &seg->a, &seg->b);
    Vec3_Cross(&n, &e1, &e2);
    det = Vec3_Dot(&d, &n);
    if (det <= 0x0p0f) {
        return 0;
    }
    Vec4_Sub(&w, &seg->a, &tri->v[0]);
    *dist = Vec3_Dot(&w, &n);
    if (*dist < 0x0p0f) {
        return 0;
    }
    if (*dist > det) {
        return 0;
    }
    Vec3_Cross(&c, &d, &w);
    u = Vec3_Dot(&e2, &c);
    if (u < 0x0p0f || u > det) {
        return 0;
    }
    v = -Vec3_Dot(&e1, &c);
    if (v < 0x0p0f || u + v > det) {
        return 0;
    }
    ret = 1;
    inv = 0x800000p-23f / det;
    u *= inv;
    v *= inv;
    *dist *= inv;
    k = 0x800000p-23f - u - v;
    pos->x = tri->v[0].x * k + tri->v[1].x * u + tri->v[2].x * v;
    pos->y = tri->v[0].y * k + tri->v[1].y * u + tri->v[2].y * v;
    pos->z = tri->v[0].z * k + tri->v[1].z * u + tri->v[2].z * v;
    pos->w = 0x800000p-23f;
    return ret;
}



s32 ColSphere_ContactObb(CpSphere *sph, CpObb *obb, CpVec *nrm, CpVec *pos, f32 *depth) {
    CpVec d;
    CpVec p;
    CpVec loc;
    CpVec l;
    f32 sx;
    f32 sy;
    f32 sz;

    Vec4_Sub(&d, &sph->pos, &obb->center);
    loc.x = d.x * obb->axis[0].x + d.y * obb->axis[0].y + d.z * obb->axis[0].z;
    loc.y = d.x * obb->axis[1].x + d.y * obb->axis[1].y + d.z * obb->axis[1].z;
    loc.z = d.x * obb->axis[2].x + d.y * obb->axis[2].y + d.z * obb->axis[2].z;
    sz = 0x800000p-23f;
    sy = 0x800000p-23f;
    sx = 0x800000p-23f;
    Vec4_Copy(&p, &loc);
    if (p.x < 0x0p0f) {
        p.x = -p.x;
        sx = (-0x800000p-23f);
    }
    if (p.y < 0x0p0f) {
        p.y = -p.y;
        sy = (-0x800000p-23f);
    }
    if (p.z < 0x0p0f) {
        p.z = -p.z;
        sz = (-0x800000p-23f);
    }
    p.x -= obb->half.x;
    p.y -= obb->half.y;
    p.z -= obb->half.z;
    if (p.x > sph->radius || p.y > sph->radius || p.z > sph->radius) {
        return 0;
    }
    if (p.x < 0x0p0f) {
        if (p.y < 0x0p0f) {
            nrm->x = obb->axis[2].x * sz;
            nrm->y = obb->axis[2].x * sz;
            nrm->z = obb->axis[2].x * sz;
            pos->x = sph->pos.x - nrm->x * sph->radius;
            pos->y = sph->pos.y - nrm->y * sph->radius;
            pos->z = sph->pos.z - nrm->z * sph->radius;
            *depth = sph->radius - p.z;
            return 1;
        } else if (p.z < 0x0p0f) {
            nrm->x = obb->axis[1].x * sz;
            nrm->y = obb->axis[1].x * sz;
            nrm->z = obb->axis[1].x * sz;
            pos->x = sph->pos.x - nrm->x * sph->radius;
            pos->y = sph->pos.y - nrm->y * sph->radius;
            pos->z = sph->pos.z - nrm->z * sph->radius;
            *depth = sph->radius - p.y;
            return 1;
        } else {
            f32 dd = p.y * p.y + p.z * p.z;
            f32 dist;

            if (dd <= sph->radius * sph->radius) {
                dist = Port_sqrtf(dd);
                l.x = 0x0p0f;
                l.y = sy * p.y / dist;
                l.z = sz * p.z / dist;
                nrm->x = obb->axis[0].x * l.x + l.y * obb->axis[1].x + l.z * obb->axis[2].x;
                nrm->y = obb->axis[0].y * l.x + l.y * obb->axis[1].y + l.z * obb->axis[2].y;
                nrm->z = obb->axis[0].z * l.x + l.y * obb->axis[1].z + l.z * obb->axis[2].z;
                pos->x = sph->pos.x - nrm->x * sph->radius;
                pos->y = sph->pos.y - nrm->y * sph->radius;
                pos->z = sph->pos.z - nrm->z * sph->radius;
                *depth = sph->radius - dist;
                return 1;
            }
        }
    } else if (p.y < 0x0p0f) {
        if (p.z < 0x0p0f) {
            nrm->x = obb->axis[0].x * sx;
            nrm->y = obb->axis[0].y * sx;
            nrm->z = obb->axis[0].z * sx;
            pos->x = sph->pos.x - nrm->x * sph->radius;
            pos->y = sph->pos.y - nrm->y * sph->radius;
            pos->z = sph->pos.z - nrm->z * sph->radius;
            *depth = sph->radius - p.x;
            return 1;
        } else {
            f32 dd = p.x * p.x + p.z * p.z;
            f32 dist;

            if (dd <= sph->radius * sph->radius) {
                dist = Port_sqrtf(dd);
                l.y = 0x0p0f;
                l.x = sx * p.x / dist;
                l.z = sz * p.z / dist;
                nrm->x = l.x * obb->axis[0].x + obb->axis[1].x * l.y + l.z * obb->axis[2].x;
                nrm->y = l.x * obb->axis[0].y + obb->axis[1].y * l.y + l.z * obb->axis[2].y;
                nrm->z = l.x * obb->axis[0].z + obb->axis[1].z * l.y + l.z * obb->axis[2].z;
                pos->x = sph->pos.x - nrm->x * sph->radius;
                pos->y = sph->pos.y - nrm->y * sph->radius;
                pos->z = sph->pos.z - nrm->z * sph->radius;
                *depth = sph->radius - dist;
                return 1;
            }
        }
    } else if (p.z < 0x0p0f) {
        f32 dd = p.x * p.x + p.y * p.y;
        f32 dist;

        if (dd <= sph->radius * sph->radius) {
            dist = Port_sqrtf(dd);
            l.z = 0x0p0f;
            l.x = sx * p.x / dist;
            l.y = sy * p.y / dist;
            nrm->x = l.x * obb->axis[0].x + l.y * obb->axis[1].x + obb->axis[2].x * l.z;
            nrm->y = l.x * obb->axis[0].y + l.y * obb->axis[1].y + obb->axis[2].y * l.z;
            nrm->z = l.x * obb->axis[0].z + l.y * obb->axis[1].z + obb->axis[2].z * l.z;
            pos->x = sph->pos.x - nrm->x * sph->radius;
            pos->y = sph->pos.y - nrm->y * sph->radius;
            pos->z = sph->pos.z - nrm->z * sph->radius;
            *depth = sph->radius - dist;
            return 1;
        }
    } else {
        f32 dd = p.x * p.x + p.y * p.y + p.z * p.z;
        f32 dist;

        if (dd <= sph->radius * sph->radius) {
            dist = Port_sqrtf(dd);
            l.x = sx * p.x / dist;
            l.y = sy * p.y / dist;
            l.z = sz * p.z / dist;
            nrm->x = l.x * obb->axis[0].x + l.y * obb->axis[1].x + l.z * obb->axis[2].x;
            nrm->y = l.x * obb->axis[0].y + l.y * obb->axis[1].y + l.z * obb->axis[2].y;
            nrm->z = l.x * obb->axis[0].z + l.y * obb->axis[1].z + l.z * obb->axis[2].z;
            pos->x = sph->pos.x - nrm->x * sph->radius;
            pos->y = sph->pos.y - nrm->y * sph->radius;
            pos->z = sph->pos.z - nrm->z * sph->radius;
            *depth = sph->radius - dist;
            return 1;
        }
    }
    return 0;
}


s32 ColSphere_TestObb(CpSphere *sph, CpObb *obb) {
    CpVec d;
    CpVec p;
    CpVec loc;

    Vec4_Sub(&d, &sph->pos, &obb->center);
    loc.x = d.x * obb->axis[0].x + d.y * obb->axis[0].y + d.z * obb->axis[0].z;
    loc.y = d.x * obb->axis[1].x + d.y * obb->axis[1].y + d.z * obb->axis[1].z;
    loc.z = d.x * obb->axis[2].x + d.y * obb->axis[2].y + d.z * obb->axis[2].z;
    Vec4_Copy(&p, &loc);
    if (p.x < 0x0p0f) {
        p.x = -p.x;
    }
    if (p.y < 0x0p0f) {
        p.y = -p.y;
    }
    if (p.z < 0x0p0f) {
        p.z = -p.z;
    }
    p.x -= obb->half.x;
    p.y -= obb->half.y;
    p.z -= obb->half.z;
    if (p.x > sph->radius || p.y > sph->radius || p.z > sph->radius) {
        return 0;
    }
    if (p.x < 0x0p0f) {
        if (p.y < 0x0p0f) {
            return 1;
        }
        if (p.z < 0x0p0f) {
            return 1;
        }
        return p.y * p.y + p.z * p.z <= sph->radius * sph->radius;
    }
    if (p.y < 0x0p0f) {
        if (p.z < 0x0p0f) {
            return 1;
        }
        return p.x * p.x + p.z * p.z <= sph->radius * sph->radius;
    }
    if (p.z < 0x0p0f) {
        if (p.x * p.x + p.y * p.y <= sph->radius * sph->radius) {
            return 1;
        }
    } else if (p.x * p.x + p.y * p.y + p.z * p.z <= sph->radius * sph->radius) {
        return 1;
    }
    return 0;
}


s32 ColSphere_TestRay(CpSphere *sph, CpRay *ray, f32 *t, CpVec *pos) {
    CpVec d;
    f32 b;
    f32 c;
    f32 disc;

    Vec4_Sub(&d, &ray->origin, &sph->pos);
    b = Vec3_Dot(&d, &ray->dir);
    c = Vec3_Dot(&d, &d) - sph->radius * sph->radius;
    if (c > 0x0p0f && b > 0x0p0f) {
        return 0;
    }
    disc = b * b - c;
    if (disc < 0x0p0f) {
        return 0;
    }
    *t = -b - Port_sqrtf(disc);
    if (*t < 0x0p0f) {
        *t = 0x0p0f;
    }
    pos->x = ray->origin.x + *t * ray->dir.x;
    pos->y = ray->origin.y + *t * ray->dir.y;
    pos->z = ray->origin.z + *t * ray->dir.z;
    pos->w = 0x800000p-23f;
    return 1;
}


s32 ColSphere_TestLine(CpSphere *sph, CpVec *a, CpVec *b, s32 *count, f32 *t0, f32 *t1) {
    f32 qa;
    f32 qb;
    f32 qc;
    f32 disc;

    qa = (b->x - a->x) * (b->x - a->x) + (b->y - a->y) * (b->y - a->y) + (b->z - a->z) * (b->z - a->z);
    qb = 0x800000p-22f * ((b->x - a->x) * (a->x - sph->pos.x) + (b->y - a->y) * (a->y - sph->pos.y) +
                 (b->z - a->z) * (a->z - sph->pos.z));
    qc = sph->pos.x * sph->pos.x + sph->pos.y * sph->pos.y + sph->pos.z * sph->pos.z + a->x * a->x + a->y * a->y +
         a->z * a->z - 0x800000p-22f * (sph->pos.x * a->x + sph->pos.y * a->y + sph->pos.z * a->z) -
         sph->radius * sph->radius;
    disc = qb * qb - 0x800000p-21f * qa * qc;
    if (disc < 0x0p0f) {
        return 0;
    }
    if (qa == 0x0p0f) {
        qa = 0xd1b717p-37f;
    }
    if (disc == 0x0p0f) {
        if (count != 0) {
            *count = 1;
        }
        if (t0 != 0) {
            *t0 = -qb / (0x800000p-22f * qa);
        }
        return 1;
    }
    if (count != 0) {
        *count = 2;
    }
    if (t0 != 0) {
        *t0 = (-qb + Port_sqrtf(qb * qb - 0x800000p-21f * qa * qc)) / (0x800000p-22f * qa);
    }
    if (t1 != 0) {
        *t1 = (-qb - Port_sqrtf(qb * qb - 0x800000p-21f * qa * qc)) / (0x800000p-22f * qa);
    }
    return 1;
}


s32 ColSphere_TestSphere(CpSphere *a, CpSphere *b) {
    CpVec d;
    f32 r = a->radius + b->radius;

    Vec4_Sub(&d, &a->pos, &b->pos);
    if (Vec3_LengthSq(&d) <= r * r) {
        return 1;
    }
    return 0;
}


s32 ColSphere_ContactSphere(CpSphere *a, CpSphere *b, CpVec *nrm, CpVec *pos, f32 *depth) {
    CpVec d;
    f32 r = a->radius + b->radius;
    f32 dist;

    Vec4_Sub(&d, &a->pos, &b->pos);
    dist = Vec3_LengthSq(&d);
    if (!(dist <= r * r)) {
        return 0;
    }
    dist = Port_sqrtf(dist);
    *depth = r - dist;
    nrm->x = d.x / dist;
    nrm->y = d.y / dist;
    nrm->z = d.z / dist;
    pos->x = a->pos.x + nrm->x * (b->radius - *depth * 0x800000p-24f);
    pos->y = a->pos.y + nrm->y * (b->radius - *depth * 0x800000p-24f);
    pos->z = a->pos.z + nrm->z * (b->radius - *depth * 0x800000p-24f);
    Vec3_Normalize(nrm, nrm);
    return 1;
}





s32 ColSphere_SweepSphere(CpSphere *a, CpSphere *b, CpVec *moveA, CpVec *moveB, f32 *t) {
    CpVec d;
    CpVec v;
    f32 r;
    f32 qa;
    f32 qb;
    f32 qc;
    f32 disc;

    Vec4_Sub(&d, &b->pos, &a->pos);
    Vec4_Sub(&v, moveB, moveA);
    r = b->radius + a->radius;
    qc = Vec3_Dot(&d, &d) - r * r;
    if (qc < 0x0p0f) {
        *t = 0x0p0f;
        return 1;
    }
    qa = Vec3_Dot(&v, &v);
    if (qa < 0xc80000p-143f) {
        return 0;
    }
    qb = Vec3_Dot(&v, &d);
    if (qb >= 0x0p0f) {
        return 0;
    }
    disc = qb * qb - qa * qc;
    if (disc < 0x0p0f) {
        return 0;
    }
    *t = (-qb - Port_sqrtf(disc)) / qa;
    return 1;
}



s32 ColSphere_SeparateSphere(CpSphere *a, CpSphere *b, CpVec *posA, CpVec *posB, CpVec *nrm) {
    f32 dist;
    f32 r;
    f32 push;

    Vec4_Sub(nrm, &b->pos, &a->pos);
    dist = Port_sqrtf(Vec3_Dot(nrm, nrm));
    push = dist;
    if (push != 0x0p0f) {
        f32 inv = 0x800000p-23f / push;

        nrm->x *= inv;
        nrm->y *= inv;
        nrm->z *= inv;
        nrm->w = 0x800000p-23f;
    } else {
        nrm->x = 0x800000p-23f;
        nrm->y = 0x0p0f;
        nrm->z = 0x0p0f;
        nrm->w = 0x800000p-23f;
    }
    r = a->radius + b->radius;
    if (dist > r) {
        if (__builtin_fabsf(dist - r) > 0x83126ep-33f) {
            return 0;
        }
    }
    push = (r - dist) * 0x800000p-24f + 0x83126ep-33f;
    posA->x = a->pos.x - nrm->x * push;
    posA->y = a->pos.y - nrm->y * push;
    posA->z = a->pos.z - nrm->z * push;
    posB->x = b->pos.x + nrm->x * push;
    posB->y = b->pos.y + nrm->y * push;
    posB->z = b->pos.z + nrm->z * push;
    return 1;
}



f32 ColTri_DistSqPoint(CpVec *pt, CpTri *tri, f32 *s, f32 *t) {
    CpVec e0;
    CpVec e1;
    CpVec diff;
    f32 fA00;
    f32 fA01;
    f32 fA11;
    f32 fB0;
    f32 fB1;
    f32 fC;
    f32 fDet;
    f32 fS;
    f32 fT;
    f32 fSqrDist;

    Vec4_Sub(&e0, &tri->v[1], &tri->v[0]);
    Vec4_Sub(&e1, &tri->v[2], &tri->v[0]);
    Vec4_Sub(&diff, &tri->v[0], pt);
    fA00 = Vec3_Dot(&e0, &e0);
    fA01 = Vec3_Dot(&e0, &e1);
    fA11 = Vec3_Dot(&e1, &e1);
    fB0 = Vec3_Dot(&diff, &e0);
    fB1 = Vec3_Dot(&diff, &e1);
    fC = Vec3_Dot(&diff, &diff);
    fDet = __builtin_fabsf(fA00 * fA11 - fA01 * fA01);
    fS = fA01 * fB1 - fA11 * fB0;
    fT = fA01 * fB0 - fA00 * fB1;
    if (__builtin_fabsf(fDet) < 0x89705fp-53f) {
        return 0xbebc20p3f;
    }
    if (fS + fT <= fDet) {
        if (fS < 0x0p0f) {
            if (fT < 0x0p0f) {
                if (fB0 < 0x0p0f) {
                    fT = 0x0p0f;
                    if (-fB0 >= fA00) {
                        fS = 0x800000p-23f;
                        fSqrDist = fA00 + 0x800000p-22f * fB0 + fC;
                    } else {
                        fS = -fB0 / fA00;
                        fSqrDist = fB0 * fS + fC;
                    }
                } else {
                    fS = 0x0p0f;
                    if (fB1 >= 0x0p0f) {
                        fT = 0x0p0f;
                        fSqrDist = fC;
                    } else if (-fB1 >= fA11) {
                        fT = 0x800000p-23f;
                        fSqrDist = fA11 + 0x800000p-22f * fB1 + fC;
                    } else {
                        fT = -fB1 / fA11;
                        fSqrDist = fB1 * fT + fC;
                    }
                }
            } else {
                fS = 0x0p0f;
                if (fB1 >= 0x0p0f) {
                    fT = 0x0p0f;
                    fSqrDist = fC;
                } else if (-fB1 >= fA11) {
                    fT = 0x800000p-23f;
                    fSqrDist = fA11 + 0x800000p-22f * fB1 + fC;
                } else {
                    fT = -fB1 / fA11;
                    fSqrDist = fB1 * fT + fC;
                }
            }
        } else if (fT < 0x0p0f) {
            fT = 0x0p0f;
            if (fB0 >= 0x0p0f) {
                fS = 0x0p0f;
                fSqrDist = fC;
            } else if (-fB0 >= fA00) {
                fS = 0x800000p-23f;
                fSqrDist = fA00 + 0x800000p-22f * fB0 + fC;
            } else {
                fS = -fB0 / fA00;
                fSqrDist = fB0 * fS + fC;
            }
        } else {
            f32 fInvDet = 0x800000p-23f / fDet;

            fS *= fInvDet;
            fT *= fInvDet;
            fSqrDist = fS * (fA00 * fS + fA01 * fT + 0x800000p-22f * fB0) + fT * (fA01 * fS + fA11 * fT + 0x800000p-22f * fB1) + fC;
        }
    } else {
        f32 fTmp0;
        f32 fTmp1;
        f32 fNumer;
        f32 fDenom;

        if (fS < 0x0p0f) {
            fTmp0 = fA01 + fB0;
            fTmp1 = fA11 + fB1;
            if (fTmp1 > fTmp0) {
                fNumer = fTmp1 - fTmp0;
                fDenom = fA00 - 0x800000p-22f * fA01 + fA11;
                if (fNumer >= fDenom) {
                    fS = 0x800000p-23f;
                    fT = 0x0p0f;
                    fSqrDist = fA00 + 0x800000p-22f * fB0 + fC;
                } else {
                    fS = fNumer / fDenom;
                    fT = 0x800000p-23f - fS;
                    fSqrDist =
                        fS * (fA00 * fS + fA01 * fT + 0x800000p-22f * fB0) + fT * (fA01 * fS + fA11 * fT + 0x800000p-22f * fB1) + fC;
                }
            } else {
                fS = 0x0p0f;
                if (fTmp1 <= 0x0p0f) {
                    fT = 0x800000p-23f;
                    fSqrDist = fA11 + 0x800000p-22f * fB1 + fC;
                } else if (fB1 >= 0x0p0f) {
                    fT = 0x0p0f;
                    fSqrDist = fC;
                } else {
                    fT = -fB1 / fA11;
                    fSqrDist = fB1 * fT + fC;
                }
            }
        } else if (fT < 0x0p0f) {
            fTmp0 = fA01 + fB1;
            fTmp1 = fA00 + fB0;
            if (fTmp1 > fTmp0) {
                fNumer = fTmp1 - fTmp0;
                fDenom = fA00 - 0x800000p-22f * fA01 + fA11;
                if (fNumer >= fDenom) {
                    fT = 0x800000p-23f;
                    fS = 0x0p0f;
                    fSqrDist = fA11 + 0x800000p-22f * fB1 + fC;
                } else {
                    fT = fNumer / fDenom;
                    fS = 0x800000p-23f - fT;
                    fSqrDist =
                        fS * (fA00 * fS + fA01 * fT + 0x800000p-22f * fB0) + fT * (fA01 * fS + fA11 * fT + 0x800000p-22f * fB1) + fC;
                }
            } else {
                fT = 0x0p0f;
                if (fTmp1 <= 0x0p0f) {
                    fS = 0x800000p-23f;
                    fSqrDist = fA00 + 0x800000p-22f * fB0 + fC;
                } else if (fB0 >= 0x0p0f) {
                    fS = 0x0p0f;
                    fSqrDist = fC;
                } else {
                    fS = -fB0 / fA00;
                    fSqrDist = fB0 * fS + fC;
                }
            }
        } else {
            fNumer = fA11 + fB1 - fA01 - fB0;
            if (fNumer <= 0x0p0f) {
                fS = 0x0p0f;
                fT = 0x800000p-23f;
                fSqrDist = fA11 + 0x800000p-22f * fB1 + fC;
            } else {
                fDenom = fA00 - 0x800000p-22f * fA01 + fA11;
                if (fNumer >= fDenom) {
                    fS = 0x800000p-23f;
                    fT = 0x0p0f;
                    fSqrDist = fA00 + 0x800000p-22f * fB0 + fC;
                } else {
                    fS = fNumer / fDenom;
                    fT = 0x800000p-23f - fS;
                    fSqrDist =
                        fS * (fA00 * fS + fA01 * fT + 0x800000p-22f * fB0) + fT * (fA01 * fS + fA11 * fT + 0x800000p-22f * fB1) + fC;
                }
            }
        }
    }
    if (s != 0) {
        *s = fS;
    }
    if (t != 0) {
        *t = fT;
    }
    return __builtin_fabsf(fSqrDist);
}


void ColTri_GetPoint(CpVec *out, CpTri *tri, f32 s, f32 t) {
    CpVec e0;
    CpVec e1;

    Vec4_Sub(&e0, &tri->v[1], &tri->v[0]);
    Vec4_Scale(&e0, &e0, s);
    Vec4_Add(&e0, &e0, &tri->v[0]);
    Vec4_Sub(&e1, &tri->v[2], &tri->v[0]);
    Vec4_Scale(&e1, &e1, t);
    Vec4_Add(out, &e0, &e1);
}



s32 ColSphere_TestTri(CpVec *pos, CpSphere *sph, CpTri *tri) {
    f32 st[2];

    if (ColTri_DistSqPoint(&sph->pos, tri, &st[0], &st[1]) > sph->radiusSq) {
        return 0;
    }
    ColTri_GetPoint(pos, tri, st[0], st[1]);
    return 1;
}


void ColBounds_OfCapsule(CpBox *box, CpCapsule *cap) {
    CpVecA p;
    s32 i;

    StgAabb_SetEmpty(box);
    for (i = 0; i < 3; i++) {
        Vec4_Copy((CpVec * __ptr32 __uptr )&p, &cap->a);
        p.v[i] += cap->radius;
        ColBox_AddPoint(box, (CpVec * __ptr32 __uptr )&p);
        Vec4_Copy((CpVec * __ptr32 __uptr )&p, &cap->a);
        p.v[i] -= cap->radius;
        ColBox_AddPoint(box, (CpVec * __ptr32 __uptr )&p);
        Vec4_Copy((CpVec * __ptr32 __uptr )&p, &cap->b);
        p.v[i] += cap->radius;
        ColBox_AddPoint(box, (CpVec * __ptr32 __uptr )&p);
        Vec4_Copy((CpVec * __ptr32 __uptr )&p, &cap->b);
        p.v[i] -= cap->radius;
        ColBox_AddPoint(box, (CpVec * __ptr32 __uptr )&p);
    }
}


void ColBounds_OfSphere(CpBox *box, CpSphere *sph) {
    CpVec p;

    StgAabb_SetEmpty(box);
    Vec4_Copy(&p, &sph->pos);
    p.x += sph->radius;
    p.y += sph->radius;
    p.z += sph->radius;
    ColBox_AddPoint(box, &p);
    Vec4_Copy(&p, &sph->pos);
    p.x -= sph->radius;
    p.y -= sph->radius;
    p.z -= sph->radius;
    ColBox_AddPoint(box, &p);
}


void ColRay_FromSeg(CpRay *ray, CpSeg *seg) {
    Vec4_Copy(&ray->origin, &seg->a);
    Vec4_Sub(&ray->dir, &seg->b, &seg->a);
    Vec3_Normalize(&ray->dir, &ray->dir);
}


void ColBounds_AddSphere(CpBox *box, CpSphere *sph) {
    CpVec p;

    Vec4_Copy(&p, &sph->pos);
    p.x += sph->radius;
    p.y += sph->radius;
    p.z += sph->radius;
    ColBox_AddPoint(box, &p);
    Vec4_Copy(&p, &sph->pos);
    p.x -= sph->radius;
    p.y -= sph->radius;
    p.z -= sph->radius;
    ColBox_AddPoint(box, &p);
}


void ColBounds_OfObb(CpBox *box, CpObb *obb) {
    s32 i;

    StgAabb_SetEmpty(box);
    for (i = 0; i < 8; i++) {
        ColBox_AddPoint(box, &obb->world[i]);
    }
}


void ColBounds_OfSeg(CpBox *box, CpSeg *seg) {
    StgAabb_SetEmpty(box);
    ColBox_AddPoint(box, &seg->a);
    ColBox_AddPoint(box, &seg->b);
}


void ColCapsule_GetLongSeg(CpSeg *out, CpCapsule *cap) {
    CpVec dir;

    Vec4_Sub(&dir, &cap->b, &cap->a);
    Vec3_Normalize(&dir, &dir);
    Vec4_Copy(&out->a, &cap->a);
    Vec4_Copy(&out->b, &cap->b);
    out->b.x += dir.x * cap->radius;
    out->b.y += dir.y * cap->radius;
    out->b.z += dir.z * cap->radius;
    out->a.x -= dir.x * cap->radius;
    out->a.y -= dir.y * cap->radius;
    out->a.z -= dir.z * cap->radius;
}


void ColCapsule_GetLongSegDir(CpSeg *out, CpVec *dir, CpCapsule *cap) {
    Vec4_Sub(dir, &cap->b, &cap->a);
    Vec3_Normalize(dir, dir);
    Vec4_Copy(&out->a, &cap->a);
    Vec4_Copy(&out->b, &cap->b);
    out->b.x += dir->x * cap->radius;
    out->b.y += dir->y * cap->radius;
    out->b.z += dir->z * cap->radius;
    out->a.x -= dir->x * cap->radius;
    out->a.y -= dir->y * cap->radius;
    out->a.z -= dir->z * cap->radius;
    dir->w = 0x800000p-23f;
}


void ColCapsule_GetBoundSphere(CpSphere *out, CpCapsule *cap) {
    f32 r;

    ColSeg_GetMidpoint3(&out->pos, (CpSeg * __ptr32 __uptr )cap);
    r = Vec3_Dist(&cap->a, &cap->b) * 0x800000p-24f + cap->radius;
    out->radius = r;
    out->radiusSq = r * r;
}



s32 ColSeg_ClosestToSeg(CpSeg *a, CpSeg *b, CpVec *onA, CpVec *onB) {
    CpSeg sa;
    CpSeg sb;

    Vec4_Copy(&sa.a, &a->a);
    Vec4_Copy(&sa.b, &a->b);
    Vec4_Copy(&sb.a, &b->a);
    Vec4_Copy(&sb.b, &b->b);
    if (ColSeg_Nearest(&sa, &sb, onA, onB)) {
        onA->w = 0x800000p-23f;
        onB->w = 0x800000p-23f;
        return 1;
    }
    return 0;
}


f32 ColLine_DistSqPoint(CpVec *pt, CpVec *a, CpVec *b, CpVec *out) {
    CpVec d;
    CpVec l;
    CpVec proj;
    f32 len;

    Vec4_Sub(&d, pt, a);
    Vec4_Sub(&l, b, a);
    len = Vec3_Dot(&l, &l);
    if (len == 0x0p0f) {
        len = 0xd1b717p-37f;
    }
    ({ __auto_type __r2l1 = (Vec3_Dot(&d, &l) / len); __auto_type __r2l2 = (&l); __auto_type __r2l3 = (&proj); Vec3_Scale(__r2l3, __r2l2, __r2l1); });
    Vec4_Add(out, a, &proj);
    Vec4_Sub(&d, &d, &proj);
    return Vec3_Dot(&d, &d);
}


f32 ColLine_DistPoint(CpVec *pt, CpVec *a, CpVec *b, CpVec *out) {
    return Port_sqrtf(ColLine_DistSqPoint(pt, a, b, out));
}



void ColSeg_NearestOnLine(CpVec *a, CpVec *l, CpVec *b, s32 infinite, f32 epsSq, CpVec *out, f32 *param) {
    CpVec ab;
    f32 d = Vec3_Dot(l, l);

    if (d < epsSq) {
        Vec4_Copy(out, a);
        return;
    }
    Vec4_Sub(&ab, b, a);
    *param = Vec3_Dot(l, &ab) / d;
    if (!infinite) {
        *param = (0x0p0f > ((0x800000p-23f > (*param) ? (*param) : 0x800000p-23f)) ? 0x0p0f : ((0x800000p-23f > (*param) ? (*param) : 0x800000p-23f)));
    }
    Vec4_Scale(out, l, *param);
    Vec4_Add(out, out, a);
}


void ColSeg_NearestParallel(CpSeg *a, CpVec *la, CpSeg *b, CpVec *lb, s32 infinite, f32 epsSq, CpVec *onA,
                            CpVec *onB) {
    f32 s[2];
    CpVec tp;
    f32 temp;

    ColSeg_NearestOnLine(&a->a, la, &b->a, 1, epsSq, onA, &s[0]);
    if (infinite == 1) {
        Vec4_Copy(onB, &b->a);
    } else {
        ColSeg_NearestOnLine(&a->a, la, &b->b, 1, epsSq, &tp, &s[1]);
        if (s[0] < 0x0p0f && s[1] < 0x0p0f) {
            Vec4_Copy(onA, &a->a);
            if (s[0] < s[1]) {
                Vec4_Copy(onB, &b->b);
            } else {
                Vec4_Copy(onB, &b->a);
            }
        } else if (s[0] > 0x800000p-23f && s[1] > 0x800000p-23f) {
            Vec4_Copy(onA, &a->b);
            if (s[0] < s[1]) {
                Vec4_Copy(onB, &b->a);
            } else {
                Vec4_Copy(onB, &b->b);
            }
        } else {
            temp = 0x800000p-24f * ((0x0p0f > ((0x800000p-23f > (s[0]) ? (s[0]) : 0x800000p-23f)) ? 0x0p0f : ((0x800000p-23f > (s[0]) ? (s[0]) : 0x800000p-23f))) + (0x0p0f > ((0x800000p-23f > (s[1]) ? (s[1]) : 0x800000p-23f)) ? 0x0p0f : ((0x800000p-23f > (s[1]) ? (s[1]) : 0x800000p-23f))));
            onA->x = a->a.x + temp * la->x;
            onA->y = a->a.y + temp * la->y;
            onA->z = a->a.z + temp * la->z;
            ColSeg_NearestOnLine(&b->a, lb, onA, 1, epsSq, onB, &temp);
        }
    }
}


void ColSeg_AdjustNearest(CpVec *a, CpVec *la, CpVec *b, CpVec *lb, f32 epsSq, f32 s, f32 t, CpVec *onA,
                          CpVec *onB) {
    if (((s) < 0x0p0f || (s) > 0x800000p-23f) && ((t) < 0x0p0f || (t) > 0x800000p-23f)) {
        s = (0x0p0f > ((0x800000p-23f > (s) ? (s) : 0x800000p-23f)) ? 0x0p0f : ((0x800000p-23f > (s) ? (s) : 0x800000p-23f)));
        onA->x = a->x + s * la->x;
        onA->y = a->y + s * la->y;
        onA->z = a->z + s * la->z;
        ColSeg_NearestOnLine(b, lb, onA, 1, epsSq, onB, &t);
        if (((t) < 0x0p0f || (t) > 0x800000p-23f)) {
            t = (0x0p0f > ((0x800000p-23f > (t) ? (t) : 0x800000p-23f)) ? 0x0p0f : ((0x800000p-23f > (t) ? (t) : 0x800000p-23f)));
            onB->x = b->x + t * lb->x;
            onB->y = b->y + t * lb->y;
            onB->z = b->z + t * lb->z;
            ColSeg_NearestOnLine(a, la, onB, 0, epsSq, onA, &s);
            ColSeg_NearestOnLine(b, lb, onA, 0, epsSq, onB, &t);
        }
    } else if (((s) < 0x0p0f || (s) > 0x800000p-23f)) {
        s = (0x0p0f > ((0x800000p-23f > (s) ? (s) : 0x800000p-23f)) ? 0x0p0f : ((0x800000p-23f > (s) ? (s) : 0x800000p-23f)));
        onA->x = a->x + s * la->x;
        onA->y = a->y + s * la->y;
        onA->z = a->z + s * la->z;
        ColSeg_NearestOnLine(b, lb, onA, 0, epsSq, onB, &t);
    } else if (((t) < 0x0p0f || (t) > 0x800000p-23f)) {
        t = (0x0p0f > ((0x800000p-23f > (t) ? (t) : 0x800000p-23f)) ? 0x0p0f : ((0x800000p-23f > (t) ? (t) : 0x800000p-23f)));
        onB->x = b->x + t * lb->x;
        onB->y = b->y + t * lb->y;
        onB->z = b->z + t * lb->z;
        ColSeg_NearestOnLine(a, la, onB, 0, epsSq, onA, &s);
    }
}





s32 ColSeg_Nearest(CpSeg *a, CpSeg *b, CpVec *onA, CpVec *onB) {
    CpVec la;
    CpVec lb;
    CpVec ab;
    CpVec mid;
    CpVec vec;
    f32 temp = 0x0p0f;
    f32 eps = 0x8637bdp-43f;
    f32 epsSq = eps * eps;
    f32 l11;
    f32 l22;

    Vec4_Sub(&la, &a->b, &a->a);
    Vec4_Sub(&lb, &b->b, &b->a);
    l11 = Vec3_Dot(&la, &la);
    l22 = Vec3_Dot(&lb, &lb);
    if (l11 < epsSq) {
        Vec4_Copy(onA, &a->a);
        ColSeg_NearestOnLine(&b->a, &lb, &a->a, 0, eps, onB, &temp);
    } else if (l22 < epsSq) {
        Vec4_Copy(onB, &b->a);
        ColSeg_NearestOnLine(&a->a, &la, &b->a, 0, eps, onA, &temp);
    } else {
        f32 l12;
        f32 detL;

        Vec4_Sub(&ab, &b->a, &a->a);
        l12 = -(la.x * lb.x) - (la.y * lb.y) - (la.z * lb.z);
        detL = l11 * l22 - l12 * l12;
        if (__builtin_fabsf(detL) < eps) {
            ColSeg_NearestParallel(a, &la, b, &lb, 0, eps, onA, onB);
        } else {
            f32 ra = la.x * ab.x + la.y * ab.y + la.z * ab.z;
            f32 rb = -lb.x * ab.x - lb.y * ab.y - lb.z * ab.z;
            f32 t = (l11 * rb - ra * l12) / detL;
            f32 s = (ra - l12 * t) / l11;

            onA->x = a->a.x + s * la.x;
            onA->y = a->a.y + s * la.y;
            onA->z = a->a.z + s * la.z;
            onB->x = b->a.x + t * lb.x;
            onB->y = b->a.y + t * lb.y;
            onB->z = b->a.z + t * lb.z;
            if (((s) < 0x0p0f || (s) > 0x800000p-23f) || ((t) < 0x0p0f || (t) > 0x800000p-23f)) {
                ColSeg_AdjustNearest(&a->a, &la, &b->a, &lb, eps, s, t, onA, onB);
            }
        }
    }
    mid.x = 0x800000p-24f * (onA->x + onB->x);
    mid.y = 0x800000p-24f * (onA->y + onB->y);
    mid.z = 0x800000p-24f * (onA->z + onB->z);
    vec.x = onB->x - onA->x;
    vec.y = onB->y - onA->y;
    vec.z = onB->z - onA->z;
    return (__builtin_fabsf(vec.x) + __builtin_fabsf(vec.y) + __builtin_fabsf(vec.z)) < eps ? 1 : 0;
}


void ColCapsule_Set(CpCapsule *cap, CpVec *a, CpVec *b, f32 radius) {
    Vec4_Copy(&cap->a, a);
    Vec4_Copy(&cap->b, b);
    cap->radius = radius;
}


void ColSeg_GetMidpoint3(CpVec *out, CpSeg *seg) {
    Vec4_Add(out, &seg->a, &seg->b);
    Vec3_Scale(out, out, 0x800000p-24f);
    out->w = 0x800000p-23f;
}


void ColSweep_FromCapsule(CpSweep *sw, CpCapsule *cap) {
    f32 len;

    sw->cap = *cap;
    Vec4_Copy(&sw->sphere.pos, &sw->cap.a);
    sw->sphere.radius = sw->cap.radius;
    sw->sphere.radiusSq = sw->cap.radius * sw->cap.radius;
    Vec4_Sub(&sw->delta, &sw->cap.b, &sw->cap.a);
    len = Port_sqrtf(Vec3_Dot(&sw->delta, &sw->delta));
    sw->length = len;
    if (len > 0x0p0f) {
        Vec4_Scale(&sw->dir, &sw->delta, 0x800000p-23f / len);
    } else {
        sw->dir.x = 0x0p0f;
        sw->dir.y = 0x0p0f;
        sw->dir.z = 0x0p0f;
        sw->dir.w = 0x800000p-23f;
    }
}


void ColPlane_FromPoints(CpVec *plane, CpVec *a, CpVec *b, CpVec *c) {
    CpVec e0;
    CpVec e1;
    CpVec n;

    Vec4_Sub(&e0, a, b);
    Vec4_Sub(&e1, c, b);
    Vec3_Cross(&n, &e1, &e0);
    Vec3_Normalize(&n, &n);
    Vec4_Copy(plane, &n);
    plane->w = -Vec3_Dot(a, plane);
}


void ColPlane_ProjectPoint(CpVec *out, CpVec *plane, CpVec *pt) {
    f32 d = Vec3_Dot(plane, pt) + plane->w;

    out->x = pt->x - plane->x * d;
    out->y = pt->y - plane->y * d;
    out->z = pt->z - plane->z * d;
    out->w = 0x800000p-23f;
}


f32 ColPlane_DistPoint(CpVec *plane, CpVec *pt) {
    return Vec3_Dot(plane, pt) - plane->w;
}


void ColSeg_Set2(CpSeg *seg, CpVec *a, CpVec *b) {
    seg->a.x = a->x;
    seg->a.y = a->y;
    seg->a.z = a->z;
    seg->a.w = 0x800000p-23f;
    seg->b.x = b->x;
    seg->b.y = b->y;
    seg->b.z = b->z;
    seg->b.w = 0x800000p-23f;
}


void ColSeg_Set(CpSeg *seg, CpVec *a, CpVec *b) {
    seg->a.x = a->x;
    seg->a.y = a->y;
    seg->a.z = a->z;
    seg->a.w = 0x800000p-23f;
    seg->b.x = b->x;
    seg->b.y = b->y;
    seg->b.z = b->z;
    seg->b.w = 0x800000p-23f;
}


void ColSeg_GetMidpoint(CpSeg *seg, CpVec *out) {
    Vec4_Copy(out, &seg->a);
    Vec4_Add(out, out, &seg->b);
    Vec4_Scale(out, out, 0x800000p-24f);
    out->w = 0x800000p-23f;
}


void ColSphere_Set(CpSphere *sph, CpVec *pos, f32 radius) {
    sph->pos.x = pos->x;
    sph->pos.y = pos->y;
    sph->pos.z = pos->z;
    sph->pos.w = 0x800000p-23f;
    sph->radius = radius;
    sph->radiusSq = radius * radius;
}


void ColTri_Set(CpTri *tri, CpVec *a, CpVec *b, CpVec *c, CpVec *nrm) {
    Vec4_Copy(&tri->v[0], a);
    Vec4_Copy(&tri->v[1], b);
    Vec4_Copy(&tri->v[2], c);
    Vec4_Copy(&tri->nrm, nrm);
}


s32 ColTri_ContainsPoint(CpTri *tri, CpVec *pt) {
    CpVec e0;
    CpVec e1;
    CpVec d;
    f32 a;
    f32 b;
    f32 c;
    f32 d0;
    f32 d1;
    f32 det;
    f32 inv;
    f32 u;
    f32 v;
    s32 ret;

    Vec4_Sub(&e0, &tri->v[1], &tri->v[0]);
    Vec4_Sub(&e1, &tri->v[2], &tri->v[0]);
    Vec4_Sub(&d, pt, &tri->v[0]);
    a = Vec3_Dot(&e0, &e0);
    b = Vec3_Dot(&e0, &e1);
    c = Vec3_Dot(&e1, &e1);
    d0 = Vec3_Dot(&d, &e0);
    d1 = Vec3_Dot(&d, &e1);
    det = b * b - a * c;
    if (det == 0x0p0f) {
        det = 0x83126ep-33f;
    }
    inv = 0x800000p-23f / det;
    u = (b * d1 - c * d0) * inv;
    if (u < 0x0p0f || u > 0x800000p-23f) {
        return 0;
    }
    v = (b * d0 - a * d1) * inv;
    if (v < 0x0p0f) {
        return 0;
    }
    ret = 1;
    if (u + v > 0x800000p-23f) {
        ret = 0;
    }
    return ret;
}
