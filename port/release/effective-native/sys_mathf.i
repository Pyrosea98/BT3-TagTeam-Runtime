# 1 "/src/src/sys/mathf.c"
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
# 1 "/src/src/sys/mathf.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/sys/mathf.c" 2
# 1 "include/sys/mathf.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/mathf.h" 2







f32 Mathf_WrapAngle(f32 angle, f32 half);
f32 Mathf_Sin(f32 angle);
f32 Mathf_SinFast(f32 angle);
f32 Mathf_Cos(f32 angle);
f32 Mathf_CosFast(f32 angle);
f32 Mathf_Tan(f32 angle);
f32 Mathf_Sqrt(f32 x);
void Mathf_SinCos(f32 *out, f32 angle);
f32 Mathf_Asin(f32 x);
f32 Mathf_Acos(f32 x);
f32 Mathf_Atan(f32 x);
# 3 "/src/src/sys/mathf.c" 2
# 17 "/src/src/sys/mathf.c"
extern f32 Port_sinf(f32 x);
extern f32 Port_tanf(f32 x);
extern f32 Port_asinf(f32 x);
extern f32 Port_acosf(f32 x);
extern f32 Port_atanf(f32 x);


extern f32 gMathfSinCoef[4];
# 67 "/src/src/sys/mathf.c"
f32 Mathf_Sin(f32 angle) {
    return Port_sinf(Mathf_WrapAngle(angle, 0xc90fdap-22f));
}
# 108 "/src/src/sys/mathf.c"
f32 Mathf_Cos(f32 angle) {
    return Mathf_Sin(angle + 0xc90fdap-23f);
}


f32 Mathf_CosFast(f32 angle) {
    return Mathf_SinFast(angle + 0xc90fdap-23f);
}


f32 Mathf_Tan(f32 angle) {
    while (angle < (-0xc90fdap-22f)) {
        angle += 0xc90fdap-21f;
    }
    while (angle > 0xc90fdap-22f) {
        angle -= 0xc90fdap-21f;
    }
    return Port_tanf(angle);
}
# 147 "/src/src/sys/mathf.c"
void Mathf_SinCos(f32 *out, f32 angle) {
    out[0] = Mathf_Sin(angle);
    out[1] = Mathf_Cos(angle);
}


f32 Mathf_Asin(f32 x) {
    return Port_asinf(x < (-0x800000p-23f) ? (-0x800000p-23f) : x > 0x800000p-23f ? 0x800000p-23f : x);
}


f32 Mathf_Acos(f32 x) {
    return Port_acosf(x < (-0x800000p-23f) ? (-0x800000p-23f) : x > 0x800000p-23f ? 0x800000p-23f : x);
}


f32 Mathf_Atan(f32 x) {
    return Port_atanf(x);
}
