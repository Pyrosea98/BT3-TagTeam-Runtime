# 1 "/src/src/sys/heap_info.c"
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
# 1 "/src/src/sys/heap_info.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/sys/heap_info.c" 2
# 1 "include/sys/heap.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/heap.h" 2






typedef struct HeapBlock {
               u32 magic;
               s32 used;
               s32 fromTail;
               u32 align;
               s32 size;
               u32 data;
               s32 dataSize;
               s32 unk1C;
} HeapBlock;

void Heap_Init(void);
void *Heap_Alloc(s32 size, u32 align, s32 fromTail, s32 heap);
void Heap_Free(void *ptr);
# 3 "/src/src/sys/heap_info.c" 2
# 1 "include/sys/heap_info.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/heap_info.h" 2

s32 Heap_CountBlocks(s32 heap);
s32 Heap_CountFreeBlocks(s32 heap);
s32 Heap_CountUsedBlocks(s32 heap);
# 4 "/src/src/sys/heap_info.c" 2

extern HeapBlock * __ptr32 __uptr gHeapStart[2];

HeapBlock *Heap_NextBlock(HeapBlock *block);


s32 Heap_CountBlocks(s32 heap) {
    return Heap_CountFreeBlocks(heap) + Heap_CountUsedBlocks(heap);
}


s32 Heap_CountFreeBlocks(s32 heap) {
    s32 count = 0;
    HeapBlock * __ptr32 __uptr block;

    for (block = gHeapStart[heap]; block != 0; block = Heap_NextBlock(block)) {
        if (block->used == 0) {
            count++;
        }
    }
    return count;
}


s32 Heap_CountUsedBlocks(s32 heap) {
    s32 count = 0;
    HeapBlock * __ptr32 __uptr block;

    for (block = gHeapStart[heap]; block != 0; block = Heap_NextBlock(block)) {
        if (block->used == 1) {
            count++;
        }
    }
    return count;
}
