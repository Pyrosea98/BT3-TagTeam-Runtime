# 1 "/src/src/sys/debug.c"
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
# 1 "/src/src/sys/debug.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/sys/debug.c" 2
# 1 "include/sys/debug.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/debug.h" 2


void Dbg_Init(void);
void Dbg_EndFrame(void);
void Dbg_Stub2630A8(void);
void Dbg_BeginFrame(void);
void Dbg_Stub2630B8(void);
void Dbg_Stub2630C0(void);
s32 Dbg_Stub2630C8(void);
s32 Dbg_Stub2630D0(void);
void Dbg_AfterStoreImage(void);
void Dbg_Stub2630E0(void);
# 3 "/src/src/sys/debug.c" 2


void Dbg_Init(void) {
}


void Dbg_EndFrame(void) {
}


void Dbg_Stub2630A8(void) {
}


void Dbg_BeginFrame(void) {
}


void Dbg_Stub2630B8(void) {
}


void Dbg_Stub2630C0(void) {
}


s32 Dbg_Stub2630C8(void) {
    return 2;
}


s32 Dbg_Stub2630D0(void) {
    return 0;
}


void Dbg_AfterStoreImage(void) {
}


void Dbg_Stub2630E0(void) {
}
