# 1 "/src/src/battle/btl_pool.c"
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
# 1 "/src/src/battle/btl_pool.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/battle/btl_pool.c" 2
# 1 "include/battle/btl_pool.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/btl_pool.h" 2
# 24 "include/battle/btl_pool.h"
typedef struct BtlPoolSlot {
               u8 * __ptr32 __uptr base;
               u8 * __ptr32 __uptr cur;
               s32 size;
               s32 used;
} BtlPoolSlot;


typedef struct BtlPool {
               BtlPoolSlot slots[37];
               u8 * __ptr32 __uptr arenaMem;
               s32 current;

    u64 arenaMask;



} BtlPool;

void BtlPool_Init(s32 arg);
void BtlPool_Term(void);
void *BtlPool_Alloc(s32 slot, s32 size);
void BtlPool_Free(s32 slot, void *ptr);
void BtlPool_Reset(s32 slot);
void BtlPool_SetCurrent(s32 slot);
s32 BtlPool_GetCurrent(void);
void BtlPool_SetInitArg(s32 arg);
s32 BtlPool_AlignUp32(s32 size);
# 3 "/src/src/battle/btl_pool.c" 2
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
# 4 "/src/src/battle/btl_pool.c" 2

extern void *memset(void *dst, s32 c, u32 n);

extern BtlPool * __ptr32 __uptr gBtlPool;

extern s32 gBtlPoolInitArg;





s32 BtlPool_CalcArenaSize(void);
void BtlPool_CarveArenas(void);
u8 *BtlPool_InitSlot(BtlPoolSlot *slot, s32 size, u8 *mem);






extern int gPortExtraObjs;
extern unsigned Port_GameBigAlloc(int size);
static u8 * __ptr32 __uptr sPortArenaMem;





extern void Port_Dbg3(const char *what, int a, int b, int c, int d);
extern void Port_PoolFull(int slot, int size, int used);
static s32 sPortPoolPeak[37];
static void Port_PoolWatch(s32 slot, BtlPoolSlot *s) {
    if (s->used > sPortPoolPeak[slot]) {
        if (s->used > s->size && sPortPoolPeak[slot] <= s->size) {
            Port_PoolFull(slot, s->size, s->used);
        }
        sPortPoolPeak[slot] = s->used;
    }
}
static void Port_PoolExtraArenas(void) {
    s32 each = BtlPool_AlignUp32(0x19000);
    s32 size = (gPortExtraObjs - 1) * 2 * each;
    u8 * __ptr32 __uptr mem;
    s32 k;

    if (gPortExtraObjs < 2) {
        return;
    }
    sPortArenaMem = (u8 * __ptr32 __uptr )Port_GameBigAlloc(size);
    if (sPortArenaMem == 0) {
        sPortArenaMem = Heap_Alloc(size, 0x20, 0, 2);
    }
    memset(sPortArenaMem, 0, size);
    mem = sPortArenaMem;
    for (k = 1; k < gPortExtraObjs; k++) {
        gBtlPool->arenaMask |= (1ull << (((9 + 2 * (k))) + 1)) | (1ull << (((10 + 2 * (k))) + 1));
        mem = BtlPool_InitSlot(&gBtlPool->slots[(9 + 2 * (k))], each, mem);
        mem = BtlPool_InitSlot(&gBtlPool->slots[(10 + 2 * (k))], each, mem);
    }
}
# 72 "/src/src/battle/btl_pool.c"
static s32 Port_PoolGrow(s32 slot) {
    static const s32 kEach[9] = { 0x100, 0xC000, 0, 0x800, 0, 0, 0x100, 0, 0 };

    return gPortExtraObjs > 1 ? (gPortExtraObjs - 1) * kEach[slot] : 0;
}






void BtlPool_Init(s32 arg) {
    s32 size;

    gBtlPoolInitArg = arg;
    gBtlPool = Heap_Alloc(sizeof(BtlPool), 0x20, 0, 2);
    memset(gBtlPool, 0, sizeof(BtlPool));
    gBtlPool->arenaMask = 0x3FE;

    gBtlPool->arenaMask |= (1ull << ((9) + 1)) | (1ull << ((10) + 1));

    size = BtlPool_CalcArenaSize();
    if (size > 0) {


        (*&gBtlPool->arenaMem) = gPortExtraObjs > 1 ? (u8 * __ptr32 __uptr )Port_GameBigAlloc(size) : 0;
        if ((*&gBtlPool->arenaMem) == 0)

        (*&gBtlPool->arenaMem) = Heap_Alloc(size, 0x20, 0, 2);
        memset((*&gBtlPool->arenaMem), 0, size);
        BtlPool_CarveArenas();
    }

    Port_PoolExtraArenas();

}


void BtlPool_Term(void) {

    if (gBtlPool != 0) {
        s32 i;

        for (i = 0; i < 37; i++) {
            if (sPortPoolPeak[i] != 0) {
                Port_Dbg3("effect arena: number / size / most used / fighters", i, gBtlPool->slots[i].size, sPortPoolPeak[i], 2 + gPortExtraObjs);
            }
            sPortPoolPeak[i] = 0;
        }
    }
    if (sPortArenaMem != 0) {
        Heap_Free(sPortArenaMem);
        sPortArenaMem = 0;
    }

    if ((*&gBtlPool->arenaMem) != 0) {
        Heap_Free((*&gBtlPool->arenaMem));
        (*&gBtlPool->arenaMem) = 0;
    }
    if (gBtlPool != 0) {
        Heap_Free(gBtlPool);
        gBtlPool = 0;
    }
}


void *BtlPool_Alloc(s32 slot, s32 size) {
    s32 aligned = BtlPool_AlignUp32(size);
    BtlPoolSlot * __ptr32 __uptr s = &gBtlPool->slots[slot];
    void * __ptr32 __uptr ptr;

    if (gBtlPool->arenaMask & (1ull << ((slot) + 1))) {
        ptr = s->cur;
        s->cur += aligned;
        s->used += aligned;

        Port_PoolWatch(slot, s);

    } else {
        s->used += aligned;
        ptr = Heap_Alloc(size, 0x20, 0, 2);
    }
    return ptr;
}


void BtlPool_Free(s32 slot, void *ptr) {
    if (!(gBtlPool->arenaMask & (1ull << ((slot) + 1)))) {
        if (ptr != 0) {
            Heap_Free(ptr);
        }
    }
}


void BtlPool_Reset(s32 slot) {
    BtlPoolSlot * __ptr32 __uptr s = &gBtlPool->slots[slot];

    if (gBtlPool->arenaMask & (1ull << ((slot) + 1))) {
        s->cur = s->base;
        s->used = 0;
    }
}


void BtlPool_SetCurrent(s32 slot) {
    gBtlPool->current = slot;
}


s32 BtlPool_GetCurrent(void) {
    return gBtlPool->current;
}


void BtlPool_SetInitArg(s32 arg) {
    gBtlPoolInitArg = arg;
}


s32 BtlPool_CalcArenaSize(void) {
    s32 total = 0;

    if (gBtlPool->arenaMask & (1ull << ((0) + 1))) {
        total = BtlPool_AlignUp32((0xA000) + Port_PoolGrow(0));
    }
    if (gBtlPool->arenaMask & (1ull << ((1) + 1))) {
        total += BtlPool_AlignUp32((0x113000) + Port_PoolGrow(1));
    }
    if (gBtlPool->arenaMask & (1ull << ((2) + 1))) {
        total += BtlPool_AlignUp32((0x1E000) + Port_PoolGrow(2));
    }
    if (gBtlPool->arenaMask & (1ull << ((3) + 1))) {
        total += BtlPool_AlignUp32((0x1400) + Port_PoolGrow(3));
    }
    if (gBtlPool->arenaMask & (1ull << ((4) + 1))) {
        total += BtlPool_AlignUp32((0x19000) + Port_PoolGrow(4));
    }
    if (gBtlPool->arenaMask & (1ull << ((5) + 1))) {
        total += BtlPool_AlignUp32((0x19000) + Port_PoolGrow(5));
    }
    if (gBtlPool->arenaMask & (1ull << ((6) + 1))) {
        total += BtlPool_AlignUp32((0x400) + Port_PoolGrow(6));
    }
    if (gBtlPool->arenaMask & (1ull << ((7) + 1))) {
        total += BtlPool_AlignUp32((0x19000) + Port_PoolGrow(7));
    }
    if (gBtlPool->arenaMask & (1ull << ((8) + 1))) {
        total += BtlPool_AlignUp32((0x19000) + Port_PoolGrow(8));
    }

    total += 2 * BtlPool_AlignUp32(0x19000);

    return total;
}


void BtlPool_CarveArenas(void) {
    u8 * __ptr32 __uptr mem = gBtlPool->arenaMem;

    if (gBtlPool->arenaMask & (1ull << ((0) + 1))) {
        mem = ({ __auto_type __r2l1 = (mem); __auto_type __r2l2 = (BtlPool_AlignUp32((0xA000) + Port_PoolGrow(0))); __auto_type __r2l3 = (&gBtlPool->slots[0]); BtlPool_InitSlot(__r2l3, __r2l2, __r2l1); });
    }
    if (gBtlPool->arenaMask & (1ull << ((1) + 1))) {
        mem = ({ __auto_type __r2l4 = (mem); __auto_type __r2l5 = (BtlPool_AlignUp32((0x113000) + Port_PoolGrow(1))); __auto_type __r2l6 = (&gBtlPool->slots[1]); BtlPool_InitSlot(__r2l6, __r2l5, __r2l4); });
    }
    if (gBtlPool->arenaMask & (1ull << ((2) + 1))) {
        mem = ({ __auto_type __r2l7 = (mem); __auto_type __r2l8 = (BtlPool_AlignUp32((0x1E000) + Port_PoolGrow(2))); __auto_type __r2l9 = (&gBtlPool->slots[2]); BtlPool_InitSlot(__r2l9, __r2l8, __r2l7); });
    }
    if (gBtlPool->arenaMask & (1ull << ((3) + 1))) {
        mem = ({ __auto_type __r2l10 = (mem); __auto_type __r2l11 = (BtlPool_AlignUp32((0x1400) + Port_PoolGrow(3))); __auto_type __r2l12 = (&gBtlPool->slots[3]); BtlPool_InitSlot(__r2l12, __r2l11, __r2l10); });
    }
    if (gBtlPool->arenaMask & (1ull << ((4) + 1))) {
        mem = ({ __auto_type __r2l13 = (mem); __auto_type __r2l14 = (BtlPool_AlignUp32((0x19000) + Port_PoolGrow(4))); __auto_type __r2l15 = (&gBtlPool->slots[4]); BtlPool_InitSlot(__r2l15, __r2l14, __r2l13); });
    }
    if (gBtlPool->arenaMask & (1ull << ((4) + 1))) {
        mem = ({ __auto_type __r2l16 = (mem); __auto_type __r2l17 = (BtlPool_AlignUp32((0x19000) + Port_PoolGrow(5))); __auto_type __r2l18 = (&gBtlPool->slots[5]); BtlPool_InitSlot(__r2l18, __r2l17, __r2l16); });
    }
    if (gBtlPool->arenaMask & (1ull << ((6) + 1))) {
        mem = ({ __auto_type __r2l19 = (mem); __auto_type __r2l20 = (BtlPool_AlignUp32((0x400) + Port_PoolGrow(6))); __auto_type __r2l21 = (&gBtlPool->slots[6]); BtlPool_InitSlot(__r2l21, __r2l20, __r2l19); });
    }
    if (gBtlPool->arenaMask & (1ull << ((7) + 1))) {
        mem = ({ __auto_type __r2l22 = (mem); __auto_type __r2l23 = (BtlPool_AlignUp32((0x19000) + Port_PoolGrow(7))); __auto_type __r2l24 = (&gBtlPool->slots[7]); BtlPool_InitSlot(__r2l24, __r2l23, __r2l22); });
    }
    if (gBtlPool->arenaMask & (1ull << ((7) + 1))) {
        mem = ({ __auto_type __r2l25 = (mem); __auto_type __r2l26 = (BtlPool_AlignUp32((0x19000) + Port_PoolGrow(8))); __auto_type __r2l27 = (&gBtlPool->slots[8]); BtlPool_InitSlot(__r2l27, __r2l26, __r2l25); });
    }

    mem = ({ __auto_type __r2l28 = (mem); __auto_type __r2l29 = (BtlPool_AlignUp32(0x19000)); __auto_type __r2l30 = (&gBtlPool->slots[9]); BtlPool_InitSlot(__r2l30, __r2l29, __r2l28); });
    mem = ({ __auto_type __r2l31 = (mem); __auto_type __r2l32 = (BtlPool_AlignUp32(0x19000)); __auto_type __r2l33 = (&gBtlPool->slots[10]); BtlPool_InitSlot(__r2l33, __r2l32, __r2l31); });

}


u8 *BtlPool_InitSlot(BtlPoolSlot *slot, s32 size, u8 *mem) {
    slot->size = size;
    slot->base = mem;
    slot->cur = mem;
    return mem + size;
}


s32 BtlPool_AlignUp32(s32 size) {
    if (size % 32) {
        size = size / 32 * 32 + 32;
    }
    return size;
}
