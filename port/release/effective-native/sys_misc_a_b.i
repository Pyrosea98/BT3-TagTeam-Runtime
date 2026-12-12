# 1 "/src/src/sys/misc_a_b.c"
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
# 1 "/src/src/sys/misc_a_b.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/sys/misc_a_b.c" 2
# 1 "include/sys/misc_a.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/misc_a.h" 2
# 22 "include/sys/misc_a.h"
typedef struct OldPassChar {
               s32 charId;
               s32 item[7];
               s32 unk20;
               s32 unk24;
               s32 unk28;
               s32 unk2C;
} OldPassChar;


typedef struct OldPassShort {
               s32 charId;
               s32 unk04;
               s32 amount;
               s32 unk0C;
               s32 unk10;
               s32 unk14;
               s32 unk18;
} OldPassShort;

void OldPass_MtSeed(u32 seed);
void OldPass_MtSeedByArray(u32 *key, s32 keyLen);
u32 OldPass_MtNext(void);
void OldPass_ClearBits(void);
void OldPass_PutBits(u32 value, s32 pos, s32 count);
s32 OldPass_GetBit(s32 pos);
u32 OldPass_GetBits(s32 pos, s32 count);
void OldPass_BitsToText(s32 bitCount);
void OldPass_TextToBits(char *text);
void OldPass_Nop(void);
s32 OldPass_DecodeChar(OldPassChar *out, char *text);
s32 OldPass_DecodeShort(OldPassShort *out, char *text);
s32 OldPass_EncodeChar(OldPassChar *in);
s32 OldPass_EncodeShort(OldPassShort *in);
char *OldPass_GetText(void);
void OldPass_RandomChar(OldPassChar *out);
void OldPass_RandomShort(OldPassShort *out);
char *OldPass_GetDebugTextA(void);
char *OldPass_GetDebugTextB(void);




typedef struct ChrPassData {
               s32 charId;
               s32 item[8];
               s32 extraSlots;
               s32 unk28;
} ChrPassData;

void ChrPass_MtSeed(u32 seed);
void ChrPass_MtSeedByArray(u32 *key, s32 keyLen);
u32 ChrPass_MtNext(void);
void ChrPass_ClearBits(void);
void ChrPass_PutBits(u32 value, s32 pos, s32 count);
s32 ChrPass_GetBit(s32 pos);
u32 ChrPass_GetBits(s32 pos, s32 count);
void ChrPass_BitsToText(s32 bitCount);
void ChrPass_TextToBits(char *text);
void ChrPass_Nop(void);
s32 ChrPass_Decode(ChrPassData *out, char *text);
s32 ChrPass_Encode(ChrPassData *in);
char *ChrPass_GetText(void);
void ChrPass_Nop2(void);
void ChrPass_Random(ChrPassData *out);
char *ChrPass_GetDebugText(void);
# 3 "/src/src/sys/misc_a_b.c" 2




extern u32 strlen(const char *s);
extern s32 Port_Rand(void);

extern u32 gChrPassMtState[624];
extern u8 gChrPassBits[32];
extern char gChrPassText[0x30];

s32 gChrPassMtIndex = 0;
# 23 "/src/src/sys/misc_a_b.c"
void ChrPass_MtSeed(u32 seed) {
    s32 i;

    gChrPassMtState[0] = seed;
    for (i = 1; i < 624; i++) {
        gChrPassMtState[i] = 1812433253 * (gChrPassMtState[i - 1] ^ (gChrPassMtState[i - 1] >> 30)) + i;
    }
    gChrPassMtIndex = 1;
}


void ChrPass_MtSeedByArray(u32 *key, s32 keyLen) {
    s32 i = 1;
    s32 j = 0;
    s32 k = 624 > keyLen ? 624 : keyLen;

    ChrPass_MtSeed(19650218);
    for (; k; k--) {
        gChrPassMtState[i] =
            (gChrPassMtState[i] ^ ((gChrPassMtState[i - 1] ^ (gChrPassMtState[i - 1] >> 30)) * 1664525)) + key[j] + j;
        i++;
        j++;
        if (i >= 624) {
            gChrPassMtState[0] = gChrPassMtState[624 - 1];
            i = 1;
        }
        if (j >= keyLen) {
            j = 0;
        }
    }
    for (k = 624 - 1; k; k--) {
        gChrPassMtState[i] =
            (gChrPassMtState[i] ^ ((gChrPassMtState[i - 1] ^ (gChrPassMtState[i - 1] >> 30)) * 1566083941ULL)) - i;
        i++;
        if (i >= 624) {
            gChrPassMtState[0] = gChrPassMtState[624 - 1];
            i = 1;
        }
    }
}


u32 ChrPass_MtNext(void) {
    u32 y;

    y = gChrPassMtState[gChrPassMtIndex++];
    y ^= y >> 11;
    y ^= (y << 7) & 0x9D2C5680;
    y ^= (y << 15) & 0xEFC60000;
    y ^= y >> 18;
    return y;
}


void ChrPass_ClearBits(void) {
    s32 i;

    for (i = 0; i < 32; i++) {
        gChrPassBits[i] = 0;
    }
}


void ChrPass_PutBits(u32 value, s32 pos, s32 count) {
    s32 i;

    for (i = 0; i < count; i++) {
        s32 bit = (value >> i) & 1;
        s32 p = i + pos;

        if (bit) {
            gChrPassBits[p / 8] |= 1 << (p % 8);
        } else {
            gChrPassBits[p / 8] &= ~(1 << (p % 8));
        }
    }
}


s32 ChrPass_GetBit(s32 pos) {
    return (gChrPassBits[pos / 8] >> (pos % 8)) & 1;
}


u32 ChrPass_GetBits(s32 pos, s32 count) {
    u32 value;
    s32 i;

    value = 0;
    for (i = 0; i < count; i++) {
        value |= ChrPass_GetBit(i + pos) << i;
    }
    return value;
}


static inline s32 ChrPass_Div(s32 a, s32 b) {
    return a / b;
}


void ChrPass_BitsToText(s32 bitCount) {
    char * __ptr32 __uptr charset[64] = { "Q", "R", "S", "T", "2", "V", "W", "X", "1", "J", "K", "L", "M", "N", "5", "P", "0", "B", "C", "D", "3", "F", "G", "H", "Y", "Z", "4", "b", "c", "d", "9", "f", "w", "x", "y", "z", "!", "#", "$", "%", "6", "p", "q", "r", "s", "t", "8", "v", "g", "h", "7", "j", "k", "l", "m", "n", "&", "@", "-", "+", "*", "(", ")", "?" };
    s32 n;
    s32 i;
    u32 value;

    for (n = 0; n < ChrPass_Div(bitCount, 6); n++) {
        value = 0;
        for (i = 0; i < 6; i++) {
            value |= ChrPass_GetBit(n * 6 + i) << i;
        }
        gChrPassText[n] = *charset[value];
        gChrPassText[n + 1] = 0;
    }
}


void ChrPass_TextToBits(char *text) {
    char * __ptr32 __uptr charset[64] = { "Q", "R", "S", "T", "2", "V", "W", "X", "1", "J", "K", "L", "M", "N", "5", "P", "0", "B", "C", "D", "3", "F", "G", "H", "Y", "Z", "4", "b", "c", "d", "9", "f", "w", "x", "y", "z", "!", "#", "$", "%", "6", "p", "q", "r", "s", "t", "8", "v", "g", "h", "7", "j", "k", "l", "m", "n", "&", "@", "-", "+", "*", "(", ")", "?" };
    char * __ptr32 __uptr p = text;
    s32 pos = 0;
    s32 i;

    while (*p != 0) {
        for (i = 0; i < 64; i++) {
            if (*p == *charset[i]) {
                ChrPass_PutBits(i, pos, 6);
                pos += 6;
                break;
            }
        }
        p++;
    }
}


void ChrPass_Nop(void) {
}


static inline void ChrPass_SetKey(u32 seed) {
    u32 key[4] = { seed, seed * 2, seed * 3, seed * 4 };

    ChrPass_MtSeedByArray(key, 4);
}


s32 ChrPass_Decode(ChrPassData *out, char *text) {
    s32 i;
    s32 sum;
    u32 seed;
    s32 n;

    if (strlen(text) != 34) {
        return 0;
    }
    ChrPass_ClearBits();
    ChrPass_TextToBits(text);
    seed = ChrPass_GetBits(0, 32);
    ChrPass_SetKey(seed);
    for (i = 4; i < 26; i++) {
        gChrPassBits[i] ^= ChrPass_MtNext();
    }
    sum = 0;
    for (i = 0; i < 0x77; i++) {
        sum += ChrPass_GetBit(i);
    }
    if (sum != ChrPass_GetBits(0x77, 8)) {
        return 0;
    }
    sum = 0;
    for (i = 0; i < 0xC4; i++) {
        sum += ChrPass_GetBit(i);
    }
    if (sum != ChrPass_GetBits(0xC4, 8)) {
        return 0;
    }


    if ((sum & 0xF) != ChrPass_GetBits(0xC4, 4)) {
        return 0;
    }
    for (i = 0; i < 8; i++) {
        if (gChrPassBits[i + 16] != (gChrPassBits[i] ^ gChrPassBits[i + 8])) {
            return 0;
        }
    }
    out->charId = ChrPass_GetBits(0x20, 8);
    for (n = 0; n < 8; n++) {
        out->item[n] = ChrPass_GetBits(0x28 + n * 9, 9);
    }
    out->extraSlots = ChrPass_GetBits(0x70, 4);
    out->unk28 = ChrPass_GetBits(0x74, 1);
    return 1;
}


s32 ChrPass_Encode(ChrPassData *in) {
    s32 i;
    s32 sum;
    u32 seed;
    s32 hi;
    s32 lo;
    s32 n;

    hi = Port_Rand();
    lo = Port_Rand();
    seed = (hi << 16) | (lo & 0xFFFF);
    ChrPass_SetKey(seed);
    ChrPass_ClearBits();
    ChrPass_PutBits(seed, 0, 32);
    ChrPass_PutBits(in->charId, 0x20, 8);
    for (n = 0; n < 8; n++) {
        ChrPass_PutBits(in->item[n], 0x28 + n * 9, 9);
    }
    ChrPass_PutBits(in->extraSlots, 0x70, 4);
    ChrPass_PutBits(in->unk28, 0x74, 1);
    sum = 0;
    for (i = 0; i < 0x80; i++) {
        sum += ChrPass_GetBit(i);
    }
    ChrPass_PutBits(sum, 0x77, 8);
    for (i = 0; i < 8; i++) {
        gChrPassBits[i + 16] = gChrPassBits[i] ^ gChrPassBits[i + 8];
    }
    sum = 0;
    for (i = 0; i < 0xC4; i++) {
        sum += ChrPass_GetBit(i);
    }
    ChrPass_PutBits(sum, 0xC4, 8);
    ChrPass_PutBits(sum, 0xCC, 4);
    for (i = 4; i < 26; i++) {
        gChrPassBits[i] ^= ChrPass_MtNext();
    }
    ChrPass_BitsToText(0xD0);
    return 1;
}


char *ChrPass_GetText(void) {
    return gChrPassText;
}


void ChrPass_Nop2(void) {
}


void ChrPass_Random(ChrPassData *out) {
    s32 i;

    out->charId = Port_Rand() % 129;
    for (i = 0; i < 8; i++) {
        out->item[i] = Port_Rand() % 200;
    }
    out->extraSlots = Port_Rand() % 16;
}


char *ChrPass_GetDebugText(void) {
    return "No Debug\n";
}
