# 1 "/src/src/sys/randf.c"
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
# 1 "/src/src/sys/randf.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/sys/randf.c" 2
# 1 "include/sys/randf.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/randf.h" 2



void Rand_SeedFloat(f32 seed);
f32 Rand_Float01(void);
f32 Rand_FloatRange(f32 a, f32 b);
s32 Rand_Libc(void);
s32 Rand_IntRange(s32 a, s32 b);
# 3 "/src/src/sys/randf.c" 2
# 14 "/src/src/sys/randf.c"
extern void Port_Srand(u32 seed);
extern s32 Port_Rand(void);
# 63 "/src/src/sys/randf.c"
f32 Rand_FloatRange(f32 a, f32 b) {
    f32 tmp;

    if (b == a) {
        return b;
    }
    if (b < a) {
        tmp = a;
        a = b;
        b = tmp;
    }
    return a + Rand_Float01() * (b - a);
}


s32 Rand_Libc(void) {
    return Port_Rand();
}


s32 Rand_IntRange(s32 a, s32 b) {
    s32 tmp;

    if (b == a) {
        return a;
    }
    if (b < a) {
        tmp = a;
        a = b;
        b = tmp;
    }
    return a + Rand_Libc() % (b - a + 1);
}
