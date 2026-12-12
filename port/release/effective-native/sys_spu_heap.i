# 1 "/src/src/sys/spu_heap.c"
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
# 1 "/src/src/sys/spu_heap.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/sys/spu_heap.c" 2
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
# 3 "/src/src/sys/spu_heap.c" 2
# 1 "include/sys/spu_heap.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/spu_heap.h" 2
# 16 "include/sys/spu_heap.h"
enum {
    SPU_BLOCK_NONE = 0,
    SPU_BLOCK_FREE = 1,
    SPU_BLOCK_USED = 2
};


typedef struct SpuBlock {
               s32 state;
               s32 addr;
               s32 size;
} SpuBlock;

void SpuBlock_Clear(SpuBlock *block);
void SpuBlock_SetFree(SpuBlock *block, s32 addr, s32 size);
void SpuBlock_SetUsed(SpuBlock *block, s32 addr, s32 size);
SpuBlock *SpuHeap_FindBlock(s32 addr, s32 byEnd);
void SpuHeap_Init(void);
s32 SpuHeap_Alloc(s32 size);
void SpuHeap_Free(s32 addr);
s32 SpuHeap_GetUsedSize(void);
s32 SpuHeap_GetFreeSize(void);
s32 SpuHeap_GetMaxFree(void);
void SpuHeap_Walk(void);
# 4 "/src/src/sys/spu_heap.c" 2
# 21 "/src/src/sys/spu_heap.c"
extern void *memset(void *dst, s32 c, u32 n);

extern SpuBlock gSpuHeapBlocks[17];


void SpuBlock_Clear(SpuBlock *block) {
    block->state = SPU_BLOCK_NONE;
    block->addr = 0;
    block->size = 0;
}


void SpuBlock_SetFree(SpuBlock *block, s32 addr, s32 size) {
    if (size <= 0) {
        SpuBlock_Clear(block);
        return;
    }
    block->size = size;
    block->addr = addr;
    block->state = SPU_BLOCK_FREE;
}


void SpuBlock_SetUsed(SpuBlock *block, s32 addr, s32 size) {
    block->state = SPU_BLOCK_USED;
    block->addr = addr;
    block->size = size;
}


SpuBlock *SpuHeap_FindBlock(s32 addr, s32 byEnd) {
    SpuBlock * __ptr32 __uptr found = 0;
    SpuBlock * __ptr32 __uptr block = gSpuHeapBlocks;
    s32 key = 0;
    s32 i;

    for (i = 0; i < 17; i++, block++) {
        switch (byEnd) {
        case 0:
            key = block->addr;
            break;
        case 1:
            key = block->addr + block->size;
            break;
        }
        if (key == addr) {
            found = block;
            break;
        }
    }
    return found;
}


void SpuHeap_Init(void) {
    memset(gSpuHeapBlocks, 0, sizeof(gSpuHeapBlocks));
    SpuBlock_SetFree(&gSpuHeapBlocks[0], 0x5010, 0x1F0FD0);
}


s32 SpuHeap_Alloc(s32 size) {
    s32 addr = 0x5010;
    SpuBlock * __ptr32 __uptr fit = 0;
    SpuBlock * __ptr32 __uptr used = 0;
    SpuBlock * __ptr32 __uptr block;
    s32 i;

    size += Mem_Align16Pad(size);
    while ((block = SpuHeap_FindBlock(addr, 0)) != 0) {
        if (block->state == SPU_BLOCK_FREE && block->size >= size) {
            fit = block;
            break;
        }
        addr += block->size;
    }
    for (i = 0, block = gSpuHeapBlocks; i < 17; i++, block++) {
        if (block->state == SPU_BLOCK_NONE) {
            used = block;
            break;
        }
    }
    SpuBlock_SetUsed(used, fit->addr, size);
    SpuBlock_SetFree(fit, fit->addr + used->size, fit->size - used->size);
    return used->addr;
}


void SpuHeap_Free(s32 addr) {
    SpuBlock * __ptr32 __uptr block;
    SpuBlock * __ptr32 __uptr prev;
    SpuBlock * __ptr32 __uptr next;
    s32 end;
    s32 merge;

    block = SpuHeap_FindBlock(addr, 0);
    end = block->addr + block->size;
    merge = 0;
    prev = SpuHeap_FindBlock(addr, 1);
    next = SpuHeap_FindBlock(end, 0);

    if (prev != 0) {
        merge = prev->state == SPU_BLOCK_FREE;
    }
    if (next != 0 && next->state == SPU_BLOCK_FREE) {
        merge |= 2;
    }
    switch (merge) {
    case 0:
        SpuBlock_SetFree(block, block->addr, block->size);
        break;
    case 1:
        SpuBlock_SetFree(prev, prev->addr, prev->size + block->size);
        SpuBlock_Clear(block);
        break;
    case 2:
        SpuBlock_SetFree(block, block->addr, block->size + next->size);
        SpuBlock_Clear(next);
        break;
    case 3:
        SpuBlock_SetFree(prev, prev->addr, prev->size + block->size + next->size);
        SpuBlock_Clear(block);
        SpuBlock_Clear(next);
        break;
    }
}


s32 SpuHeap_GetUsedSize(void) {
    s32 total = 0;
    s32 i;

    for (i = 0; i < 17; i++) {
        if (gSpuHeapBlocks[i].state == SPU_BLOCK_USED) {
            total += gSpuHeapBlocks[i].size;
        }
    }
    return total;
}


s32 SpuHeap_GetFreeSize(void) {
    s32 total = 0;
    s32 i;

    for (i = 0; i < 17; i++) {
        if (gSpuHeapBlocks[i].state == SPU_BLOCK_FREE) {
            total += gSpuHeapBlocks[i].size;
        }
    }
    return total;
}


s32 SpuHeap_GetMaxFree(void) {
    s32 max = 0;
    s32 i;

    for (i = 0; i < 17; i++) {
        if (gSpuHeapBlocks[i].state == SPU_BLOCK_FREE) {
            if (max < gSpuHeapBlocks[i].size) {
                max = gSpuHeapBlocks[i].size;
            }
        }
    }
    return max;
}


void SpuHeap_Walk(void) {
    s32 addr = 0x5010;
    SpuBlock * __ptr32 __uptr block;

    while ((block = SpuHeap_FindBlock(addr, 0)) != 0) {
        addr += block->size;
    }
}
