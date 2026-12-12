# 1 "/src/src/sys/iop_heap.c"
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
# 1 "/src/src/sys/iop_heap.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/sys/iop_heap.c" 2
# 1 "include/sys/iop_heap.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/iop_heap.h" 2




s32 sceSifInitIopHeap(void);
void *sceSifAllocIopHeap(s32 size);
s32 sceSifFreeIopHeap(void *addr);
s32 sceSifQueryMaxFreeMemSize(void);
s32 sceSifQueryTotalFreeMemSize(void);

void Sys_InitIopHeap(void);
void *IopHeap_Alloc(s32 size);
s32 IopHeap_Free(void *addr);
s32 IopHeap_GetTotalFree(void);
s32 IopHeap_GetMaxFree(void);
void IopHeap_PrintFree(void);
# 3 "/src/src/sys/iop_heap.c" 2







void Sys_InitIopHeap(void) {
    sceSifInitIopHeap();
}


void *IopHeap_Alloc(s32 size) {
    return sceSifAllocIopHeap(size);
}


s32 IopHeap_Free(void *addr) {
    return sceSifFreeIopHeap(addr);
}


s32 IopHeap_GetTotalFree(void) {
    return sceSifQueryTotalFreeMemSize();
}


s32 IopHeap_GetMaxFree(void) {
    return sceSifQueryMaxFreeMemSize();
}







void IopHeap_PrintFree(void) {
    s32 total = IopHeap_GetTotalFree();
    s32 max = IopHeap_GetMaxFree();

    if (total != 0) {
        total /= 1024;
        max /= 1024;
    }
}
