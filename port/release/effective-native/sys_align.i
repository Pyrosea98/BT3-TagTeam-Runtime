# 1 "/src/src/sys/align.c"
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
# 1 "/src/src/sys/align.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/sys/align.c" 2
# 1 "include/sys/align.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/align.h" 2

s32 Mem_Align4Rem(u32 value);
s32 Mem_Align8Rem(u32 value);
s32 Mem_Align16Rem(u32 value);
s32 Mem_Align32Rem(u32 value);
s32 Mem_Align64Rem(u32 value);
s32 Mem_Align128Rem(u32 value);
s32 Mem_Align4Pad(u32 value);
s32 Mem_Align8Pad(u32 value);
s32 Mem_Align16Pad(u32 value);
s32 Mem_Align32Pad(u32 value);
s32 Mem_Align64Pad(u32 value);
s32 Mem_Align128Pad(u32 value);
u32 Mem_Align4Up(u32 value);
u32 Mem_Align8Up(u32 value);
u32 Mem_Align16Up(u32 value);
u32 Mem_Align32Up(u32 value);
u32 Mem_Align64Up(u32 value);
u32 Mem_Align128Up(u32 value);
# 3 "/src/src/sys/align.c" 2


s32 Mem_Align4Rem(u32 value) {
    return value & 3;
}


s32 Mem_Align8Rem(u32 value) {
    return value & 7;
}


s32 Mem_Align16Rem(u32 value) {
    return value & 15;
}


s32 Mem_Align32Rem(u32 value) {
    return value & 31;
}


s32 Mem_Align64Rem(u32 value) {
    return value & 63;
}


s32 Mem_Align128Rem(u32 value) {
    return value & 127;
}


s32 Mem_Align4Pad(u32 value) {
    return -(value & 3) & 3;
}


s32 Mem_Align8Pad(u32 value) {
    return -(value & 7) & 7;
}


s32 Mem_Align16Pad(u32 value) {
    return -(value & 15) & 15;
}


s32 Mem_Align32Pad(u32 value) {
    return -(value & 31) & 31;
}


s32 Mem_Align64Pad(u32 value) {
    return -(value & 63) & 63;
}


s32 Mem_Align128Pad(u32 value) {
    return -(value & 127) & 127;
}


u32 Mem_Align4Up(u32 value) {
    return value + Mem_Align4Pad(value);
}


u32 Mem_Align8Up(u32 value) {
    return value + Mem_Align8Pad(value);
}


u32 Mem_Align16Up(u32 value) {
    return value + Mem_Align16Pad(value);
}


u32 Mem_Align32Up(u32 value) {
    return value + Mem_Align32Pad(value);
}


u32 Mem_Align64Up(u32 value) {
    return value + Mem_Align64Pad(value);
}


u32 Mem_Align128Up(u32 value) {
    return value + Mem_Align128Pad(value);
}
