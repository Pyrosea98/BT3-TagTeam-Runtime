# 1 "/src/src/sys/heap.c"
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
# 1 "/src/src/sys/heap.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/sys/heap.c" 2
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
# 3 "/src/src/sys/heap.c" 2

extern void *Port_Malloc(u32 size);
s32 Mem_Align4Pad(u32 value);
s32 Mem_Align4Rem(u32 value);

extern HeapBlock * __ptr32 __uptr gHeapStart[2];
extern HeapBlock * __ptr32 __uptr gHeapEnd[2];
extern s32 gHeapSize[2];

extern s32 gHeapDebugValue;
extern u8 gHeapDebugFlag;
extern s32 gHeapDebugUnused;
extern u8 D_3BE71C[];
extern s32 gHeapUnk70[2];
extern s32 gHeapUnk78[2];

void Heap_ReportBadFree(void);

u32 Heap_BlockData(HeapBlock *block) {
    return (u32)block + sizeof(HeapBlock);
}

void Heap_InitFreeBlock(HeapBlock *block, s32 size) {
    block->magic = 0x53484254;
    block->align = 0x20;
    block->dataSize = size - 0x20;
    block->used = 0;
    block->fromTail = 0;
    block->size = size;
    block->data = 0;
    *(s32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )block + size - 4) = size;
}

void Heap_InitUsedBlock(HeapBlock *block, s32 size, s32 dataSize, u32 align, s32 fromTail) {
    u32 data = Heap_BlockData(block);

    block->magic = 0x53484254;
    block->used = 1;
    block->fromTail = fromTail;
    block->align = align;
    block->size = size;
    block->data = data + (align - data % align) % align;
    block->dataSize = dataSize;
    *(s32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )block + size - 4) = size;
}

HeapBlock *Heap_PrevBlock(HeapBlock *block) {
    HeapBlock * __ptr32 __uptr prev = 0;

    if (block != 0) {
        if (block != gHeapStart[0] && block != gHeapStart[1]) {
            prev = (HeapBlock * __ptr32 __uptr )((u8 * __ptr32 __uptr )block - *(s32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )block - 4));
        }
    }
    return prev;
}

HeapBlock *Heap_NextBlock(HeapBlock *block) {
    HeapBlock * __ptr32 __uptr next = 0;

    if (block != 0) {
        block = (HeapBlock * __ptr32 __uptr )((u8 * __ptr32 __uptr )block + block->size);
        if (block != gHeapEnd[0] && block != gHeapEnd[1]) {
            next = block;
        }
    }
    return next;
}

void Heap_Create(void) {
    s32 size = 0x1EFB000 - (u32)D_3BE71C;
    HeapBlock * __ptr32 __uptr start;

    size += Mem_Align4Pad(size);
    start = Port_Malloc(size);
    gHeapSize[0] = size;
    gHeapEnd[0] = (HeapBlock * __ptr32 __uptr )((u8 * __ptr32 __uptr )start + size);
    gHeapStart[0] = start;
    Heap_InitFreeBlock(start, size);
}

HeapBlock *Heap_FindBlock(u32 data) {
    HeapBlock * __ptr32 __uptr found = 0;
    HeapBlock * __ptr32 __uptr block;
    s32 i;

    for (i = 0; i < 2; i++) {
        for (block = gHeapStart[i]; block != 0; block = Heap_NextBlock(block)) {
            if (block->used == 1 && block->data == data) {
                found = block;
                break;
            }
        }
    }
    return found;
}

HeapBlock *Heap_FindFreeFromHead(s32 heap, s32 size);

HeapBlock *Heap_SearchFromHead(s32 size, s32 heap) {
    HeapBlock * __ptr32 __uptr block = 0;
    s32 i;

    if (heap != 2) {
        block = Heap_FindFreeFromHead(heap, size);
    } else {
        for (i = 0; i < 2; i++) {
            block = Heap_FindFreeFromHead(i, size);
            if (block != 0) {
                break;
            }
        }
    }
    return block;
}

HeapBlock *Heap_FindFreeFromHead(s32 heap, s32 size) {
    HeapBlock * __ptr32 __uptr found = 0;
    HeapBlock * __ptr32 __uptr block;

    for (block = gHeapStart[heap]; block != 0; block = Heap_NextBlock(block)) {
        if (block->used == 0 && block->size >= size) {
            found = block;
            break;
        }
    }
    return found;
}

HeapBlock *Heap_FindFreeFromTail(s32 heap, s32 size);

HeapBlock *Heap_SearchFromTail(s32 size, s32 heap) {
    HeapBlock * __ptr32 __uptr block = 0;
    s32 i;

    if (heap != 2) {
        block = Heap_FindFreeFromTail(heap, size);
    } else {
        for (i = 2 - 1; i >= 0; i--) {
            block = Heap_FindFreeFromTail(i, size);
            if (block != 0) {
                break;
            }
        }
    }
    return block;
}

HeapBlock *Heap_FindFreeFromTail(s32 heap, s32 size) {
    HeapBlock * __ptr32 __uptr found = 0;
    HeapBlock * __ptr32 __uptr block;

    for (block = Heap_PrevBlock(gHeapEnd[heap]); block != 0; block = Heap_PrevBlock(block)) {
        if (block->used == 0 && block->size >= size) {
            found = block;
            break;
        }
    }
    return found;
}

HeapBlock *Heap_AllocBlock(s32 size, u32 align, s32 fromTail, s32 heap) {
    HeapBlock * __ptr32 __uptr block;
    HeapBlock * __ptr32 __uptr free;
    s32 need;

    if (size <= 0) {
        return 0;
    }
    need = size + align + 0x24;
    if (fromTail == 0) {
        block = Heap_SearchFromHead(need, heap);
    } else {
        block = Heap_SearchFromTail(need, heap);
    }
    if (block == 0) {
        return 0;
    }
    if (block->dataSize - need > 0x80) {
        if (fromTail == 0) {
            need += Mem_Align4Pad((u32)block + need);
            Heap_InitFreeBlock((HeapBlock * __ptr32 __uptr )((u8 * __ptr32 __uptr )block + need), block->size - need);
        } else {
            free = block;
            need += Mem_Align4Rem((u32)block + (block->size - need));
            block = (HeapBlock * __ptr32 __uptr )((u8 * __ptr32 __uptr )block + (free->size - need));
            free->dataSize -= need;
            free->size -= need;
            *(s32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )free + free->size - 4) = free->size;
        }
    } else {
        need = block->size;
    }
    Heap_InitUsedBlock(block, need, size, align, fromTail);
    return block;
}

void Heap_FreeBlock(HeapBlock *block) {
    HeapBlock * __ptr32 __uptr prev;
    HeapBlock * __ptr32 __uptr next;
    s32 merge = 0;

    Heap_InitFreeBlock(block, block->size);
    prev = Heap_PrevBlock(block);
    next = Heap_NextBlock(block);
    if (prev != 0) {
        merge = prev->used == 0;
    }
    if (next != 0 && next->used == 0) {
        merge |= 2;
    }
    switch (merge) {
    case 0:
        break;
    case 1:
        prev->size += block->size;
        prev->dataSize += block->size;
        *(s32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )prev + prev->size - 4) = prev->size;
        break;
    case 2:
        block->size += next->size;
        block->dataSize += next->size;
        *(s32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )block + block->size - 4) = block->size;
        break;
    case 3:
        prev->size += block->size + next->size;
        prev->dataSize += block->size + next->size;
        *(s32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )prev + prev->size - 4) = prev->size;
        break;
    }
}

void Heap_Init(void) {
    gHeapDebugValue = 0;
    gHeapDebugFlag = 0;
    gHeapDebugUnused = 0;
    Heap_Create();
}

void *Heap_Alloc(s32 size, u32 align, s32 fromTail, s32 heap) {
    HeapBlock * __ptr32 __uptr block = Heap_AllocBlock(size, align, fromTail, heap);
    void * __ptr32 __uptr data = 0;

    if (block != 0) {
        data = (void * __ptr32 __uptr )block->data;
    }
    return data;
}

void Heap_Free(void *ptr) {
    HeapBlock * __ptr32 __uptr block;


    {

        extern int Port_GameBigFree(unsigned addr);
        if (Port_GameBigFree((u32)ptr)) {
            return;
        }
    }

    block = Heap_FindBlock((u32)ptr);

    if (block == 0) {
        Heap_ReportBadFree();
    }
    Heap_FreeBlock(block);
}

void Heap_SetDebugValue(s32 value);
void Heap_SetDebugFlag(u8 flag);

void Heap_SetDebug(s32 value, u8 flag) {
    Heap_SetDebugValue(value);
    Heap_SetDebugFlag(flag);
}

void Heap_SetDebugValue(s32 value) {
    gHeapDebugValue = value;
}

void Heap_SetDebugFlag(u8 flag) {
    gHeapDebugFlag = flag;
}


s32 Heap_GetFreeSize(void) {
    s32 total = 0;
    HeapBlock * __ptr32 __uptr block;
    s32 i;

    for (i = 0; i < 2; i++) {
        for (block = gHeapStart[i]; block != 0; block = Heap_NextBlock(block)) {
            if (block->used == 0) {
                total += block->dataSize;
            }
        }
    }
    return total;
}


s32 Heap_GetUsedSize(void) {
    s32 total = 0;
    HeapBlock * __ptr32 __uptr block;
    s32 i;

    for (i = 0; i < 2; i++) {
        for (block = gHeapStart[i]; block != 0; block = Heap_NextBlock(block)) {
            if (block->used == 1) {
                total += block->dataSize;
            }
        }
    }
    return total;
}


u32 Heap_GetLargestFree(void) {
    u32 largest = 0;
    HeapBlock * __ptr32 __uptr block;
    s32 i;

    for (i = 0; i < 2; i++) {
        for (block = gHeapStart[i]; block != 0; block = Heap_NextBlock(block)) {
            if (block->used == 0) {
                if (largest < (u32)block->dataSize) {
                    largest = block->dataSize;
                }
            }
        }
    }
    return largest;
}

s32 Heap_GetTotalSize(void) {
    return gHeapSize[0] + gHeapSize[1];
}


void Heap_ReportBadFree(void) {
}

HeapBlock *Heap_GetStart(s32 heap) {
    return gHeapStart[heap];
}

HeapBlock *Heap_GetEnd(s32 heap) {
    return gHeapEnd[heap];
}

s32 Heap_GetSize(s32 heap) {
    return gHeapSize[heap];
}

s32 Heap_GetUnk70(s32 heap) {
    return gHeapUnk70[heap];
}

s32 Heap_GetUnk78(s32 heap) {
    return gHeapUnk78[heap];
}
