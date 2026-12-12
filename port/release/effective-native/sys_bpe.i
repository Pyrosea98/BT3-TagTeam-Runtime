# 1 "/src/src/sys/bpe.c"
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
# 1 "/src/src/sys/bpe.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/sys/bpe.c" 2
# 1 "include/sys/bpe.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/bpe.h" 2


typedef struct BpeHeader {
               s32 rawSize;
               s32 packSize;
} BpeHeader;

void *Bpe_Decode(void *src, void *dst, s32 *rawSize);
# 3 "/src/src/sys/bpe.c" 2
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
# 4 "/src/src/sys/bpe.c" 2


void *Bpe_Decode(void *src, void *dst, s32 *rawSize) {
    u8 left[256];
    u8 right[256];
    u8 stack[256];
    s32 size;
    s32 packSize;
    u8 * __ptr32 __uptr in;
    u8 * __ptr32 __uptr out;
    s16 c;
    s16 count;
    s16 i;
    s16 blockSize;
    s32 hi;
    void * __ptr32 __uptr buf;

    size = *(s32 * __ptr32 __uptr )src;
    src = (s32 * __ptr32 __uptr )src + 1;
    packSize = *(s32 * __ptr32 __uptr )src;
    src = (s32 * __ptr32 __uptr )src + 1;
    if (rawSize != 0) {
        *rawSize = size;
    }
    if (dst != 0) {
        buf = dst;
    } else {
        buf = Heap_Alloc(size, 0x20, 0, 2);
    }
    out = buf;
    in = src;
    while (in - (u8 * __ptr32 __uptr )src != packSize) {
        count = *in++;
        for (i = 0; i < 256; i++) {
            left[i] = i;
        }
        c = 0;
        for (;;) {
            if (count > 127) {
                c += count - 127;
                count = 0;
            }
            if (c == 256) {
                break;
            }
            for (i = 0; i <= count; i++, c++) {
                left[c] = *in++;
                if (c != left[c]) {
                    right[c] = *in++;
                }
            }
            if (c == 256) {
                break;
            }
            count = *in++;
        }
        hi = *in++;
        blockSize = *in++ + (hi << 8);
        i = 0;
        for (;;) {
            if (i != 0) {
                c = stack[--i];
            } else {
                if (blockSize-- == 0) {
                    break;
                }
                c = *in++;
            }
            if (c == left[c]) {
                *out++ = c;
            } else {
                stack[i++] = right[c];
                stack[i++] = left[c];
            }
        }
    }
    return buf;
}
