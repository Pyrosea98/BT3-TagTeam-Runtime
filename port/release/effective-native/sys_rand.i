# 1 "/src/src/sys/rand.c"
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
# 1 "/src/src/sys/rand.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/sys/rand.c" 2
# 1 "include/sys/rand.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/rand.h" 2








void Rand_Seed(u32 seed);
void Rand_SeedByArray(u32 *key, s32 keyLen);
u32 Rand_Next(void);
void Rand_Init(void);
u32 Rand_Range(u32 n);
# 3 "/src/src/sys/rand.c" 2

extern void *memset(void *dst, s32 c, u32 n);
extern void Port_Srand(u32 seed);
extern s32 Port_Rand(void);
extern long func_002BB390(void);

extern u32 gRandState[624];
extern s32 gRandIndex;
extern u32 gRandMag01[2];


void Rand_Seed(u32 seed) {
    gRandState[0] = seed;
    for (gRandIndex = 1; gRandIndex < 624; gRandIndex++) {
        gRandState[gRandIndex] =
            1812433253ULL * (gRandState[gRandIndex - 1] ^ (gRandState[gRandIndex - 1] >> 30)) + gRandIndex;
    }
}


void Rand_SeedByArray(u32 *key, s32 keyLen) {
    s32 i;
    s32 j;
    s32 k;

    Rand_Seed(19650218);
    i = 1;
    j = 0;
    k = 624 > keyLen ? 624 : keyLen;
    for (; k; k--) {
        gRandState[i] = (gRandState[i] ^ ((gRandState[i - 1] ^ (gRandState[i - 1] >> 30)) * 1664525ULL)) + key[j] + j;
        i++;
        j++;
        if (i >= 624) {
            gRandState[0] = gRandState[624 - 1];
            i = 1;
        }
        if (j >= keyLen) {
            j = 0;
        }
    }
    for (k = 624 - 1; k; k--) {
        gRandState[i] = (gRandState[i] ^ ((gRandState[i - 1] ^ (gRandState[i - 1] >> 30)) * 1566083941ULL)) - i;
        i++;
        if (i >= 624) {
            gRandState[0] = gRandState[624 - 1];
            i = 1;
        }
    }
    gRandState[0] = 0x80000000;
}




u32 Rand_Next(void) {
    u32 y;

    if (gRandIndex >= 624) {
        s32 kk;

        if (gRandIndex == 624 + 1) {
            Rand_Seed(5489);
        }
        for (kk = 0; kk < 624 - 397; kk++) {
            y = (gRandState[kk] & 0x80000000ULL) | (gRandState[kk + 1] & 0x7FFFFFFFULL);
            gRandState[kk] = gRandState[kk + 397] ^ (y >> 1) ^ gRandMag01[y & 1];
        }
        y = (gRandState[624 - 1] & 0x80000000ULL) | (gRandState[0] & 0x7FFFFFFFULL);
        gRandState[624 - 1] = gRandState[397 - 1] ^ (y >> 1) ^ gRandMag01[y & 1];
        gRandIndex = 0;
    }
    y = gRandState[gRandIndex++];
    y ^= y >> 11;
    y ^= (y << 7) & 0x9D2C5680;
    y ^= (y << 15) & 0xEFC60000;
    y ^= y >> 18;
    return y;
}


void Rand_Init(void) {
    u32 key[4];
    s32 i;

    memset(key, 0, sizeof(key));
    Port_Srand(func_002BB390());
    for (i = 0; i < 4; i++) {
        key[i] = Port_Rand();
    }
    Rand_SeedByArray(key, 4);
}


u32 Rand_Range(u32 n) {
    if (n == 0) {
        return 0;
    }
    return Rand_Next() % n;
}
