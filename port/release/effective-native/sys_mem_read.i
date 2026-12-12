# 1 "/src/src/sys/mem_read.c"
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
# 1 "/src/src/sys/mem_read.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/sys/mem_read.c" 2
# 1 "include/sys/mem_read.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/mem_read.h" 2



s32 Mem_LoadWord(const void *p);
f32 Mem_LoadFloat(const void *p);
u16 Mem_LoadHalf(const void *p);
s32 Mem_ReadS32(const void *p);
u32 Mem_ReadU32(const void *p);
f32 Mem_ReadF32(const void *p);
s32 Mem_ReadU16(const void *p);
s16 Mem_ReadS16(const void *p);
# 3 "/src/src/sys/mem_read.c" 2








s32 Mem_LoadWord(const void *p) {
    return *(const s32 * __ptr32 __uptr )p;
}


f32 Mem_LoadFloat(const void *p) {
    return *(const f32 * __ptr32 __uptr )p;
}


u16 Mem_LoadHalf(const void *p) {
    return *(const u16 * __ptr32 __uptr )p;
}


s32 Mem_ReadS32(const void *p) {
    return Mem_LoadWord(p);
}


u32 Mem_ReadU32(const void *p) {
    return Mem_LoadWord(p);
}


f32 Mem_ReadF32(const void *p) {
    return Mem_LoadFloat(p);
}


s32 Mem_ReadU16(const void *p) {
    return Mem_LoadHalf(p);
}


s16 Mem_ReadS16(const void *p) {
    return Mem_LoadHalf(p);
}
