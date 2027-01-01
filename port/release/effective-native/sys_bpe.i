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


static void *DecodeBlock(void *src, void *dst, s32 *rawSize, int motion) {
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
    s32 blockSize;
    s32 remaining, written = 0;
    s32 hi;
    void * __ptr32 __uptr buf;

    if (!src) { if (rawSize) *rawSize = 0; return 0; }
    size = *(s32 * __ptr32 __uptr )src;
    src = (s32 * __ptr32 __uptr )src + 1;
    packSize = *(s32 * __ptr32 __uptr )src;
    src = (s32 * __ptr32 __uptr )src + 1;
    if (size < 0 || packSize < 0) {
        if (rawSize) *rawSize = 0;
        return 0;
    }
    if (rawSize != 0) {
        *rawSize = size;
    }
    if (dst != 0) {
        buf = dst;
    } else {
        buf = Heap_Alloc(size, 0x20, 0, 2);
    }
    if (!buf) { if (rawSize) *rawSize = 0; return 0; }
    out = buf;
    in = src;
    int clipped=0;
    if(motion && packSize>motion){
        clipped=packSize-motion;
        if(clipped>3 || !dst || !rawSize)goto invalid;
        packSize=motion;
    }
    remaining = packSize;
    while (remaining > 0) {
        if (remaining == 0) goto invalid;
        remaining--;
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
            if (c > 255 || count >= 256 - c) goto invalid;
            for (i = 0; i <= count; i++, c++) {
                if (remaining == 0) goto invalid;
                remaining--;
                left[c] = *in++;
                if (c != left[c]) {
                    if (remaining == 0) goto invalid;
                    remaining--;
                    right[c] = *in++;
                }
            }
            if (c == 256) {
                break;
            }
            if (remaining == 0) goto invalid;
            remaining--;
            count = *in++;
        }
        if (remaining == 0) goto invalid;
        remaining--;
        hi = *in++;
        if (remaining == 0) goto invalid;
        remaining--;
        blockSize = *in++ + (hi << 8);
        /* A word-rounded entry can end inside the last literal block.
           Never borrow bytes from the following motion or pad a dictionary. */
        if(clipped && blockSize>remaining){
            if(blockSize-remaining!=clipped || remaining==0)goto invalid;
            blockSize=remaining;
        }
        i = 0;
        for (;;) {
            if (i != 0) {
                c = stack[--i];
            } else {
                if (blockSize-- == 0) {
                    break;
                }
                if (remaining == 0) goto invalid;
                remaining--;
                c = *in++;
            }
            if (c == left[c]) {
                if (written >= size) goto invalid;
                written++;
                *out++ = c;
            } else {
                if (i > 254) goto invalid;
                stack[i++] = right[c];
                stack[i++] = left[c];
            }
        }
    }
    /* The animation loader must exclude word padding from its bounds,
       even when the common decoder accepts the declared length. */
    if(motion && rawSize && size-written<=3)*rawSize=written;
    if (size - written > 3) {
        /* Only the fighter loader validates partial output. Never expose unwritten bytes. */
        if (!motion || !dst || !rawSize || written<148 || size>49152 ||
            size-written>96 || (size-written)*20>size) goto invalid;
        *rawSize=written;
    }
    return buf;
invalid:
    if (rawSize) *rawSize = 0;
    if (!dst) Heap_Free(buf);
    return 0;
}

void *Bpe_Decode(void *src, void *dst, s32 *rawSize){
    return DecodeBlock(src,dst,rawSize,0);
}
void Bpe_FighterMotion(void *src,void *dst,s32 *rawSize,int span){
    if(span<=0){*rawSize=0;return;}
    DecodeBlock(src,dst,rawSize,span);
}
