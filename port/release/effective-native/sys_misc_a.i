# 1 "/src/src/sys/misc_a.c"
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
# 1 "/src/src/sys/misc_a.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/sys/misc_a.c" 2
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
# 3 "/src/src/sys/misc_a.c" 2




extern u32 strlen(const char *s);
extern s32 Port_Rand(void);

extern u32 gOldPassMtState[624];
extern u8 gOldPassBits[32];
extern char gOldPassText[0x30];

s32 gOldPassMtIndex = 0;
# 23 "/src/src/sys/misc_a.c"
void OldPass_MtSeed(u32 seed) {
    s32 i;

    gOldPassMtState[0] = seed;
    for (i = 1; i < 624; i++) {
        gOldPassMtState[i] = 1812433253 * (gOldPassMtState[i - 1] ^ (gOldPassMtState[i - 1] >> 30)) + i;
    }
    gOldPassMtIndex = 1;
}


void OldPass_MtSeedByArray(u32 *key, s32 keyLen) {
    s32 i = 1;
    s32 j = 0;
    s32 k = 624 > keyLen ? 624 : keyLen;

    OldPass_MtSeed(19650218);
    for (; k; k--) {
        gOldPassMtState[i] =
            (gOldPassMtState[i] ^ ((gOldPassMtState[i - 1] ^ (gOldPassMtState[i - 1] >> 30)) * 1664525)) + key[j] + j;
        i++;
        j++;
        if (i >= 624) {
            gOldPassMtState[0] = gOldPassMtState[624 - 1];
            i = 1;
        }
        if (j >= keyLen) {
            j = 0;
        }
    }
    for (k = 624 - 1; k; k--) {
        gOldPassMtState[i] =
            (gOldPassMtState[i] ^ ((gOldPassMtState[i - 1] ^ (gOldPassMtState[i - 1] >> 30)) * 1566083941ULL)) - i;
        i++;
        if (i >= 624) {
            gOldPassMtState[0] = gOldPassMtState[624 - 1];
            i = 1;
        }
    }
}


u32 OldPass_MtNext(void) {
    u32 y;

    y = gOldPassMtState[gOldPassMtIndex++];
    y ^= y >> 11;
    y ^= (y << 7) & 0x9D2C5680;
    y ^= (y << 15) & 0xEFC60000;
    y ^= y >> 18;
    return y;
}


void OldPass_ClearBits(void) {
    s32 i;

    for (i = 0; i < 32; i++) {
        gOldPassBits[i] = 0;
    }
}


void OldPass_PutBits(u32 value, s32 pos, s32 count) {
    s32 i;

    for (i = 0; i < count; i++) {
        s32 bit = (value >> i) & 1;
        s32 p = i + pos;

        if (bit) {
            gOldPassBits[p / 8] |= 1 << (p % 8);
        } else {
            gOldPassBits[p / 8] &= ~(1 << (p % 8));
        }
    }
}


s32 OldPass_GetBit(s32 pos) {
    return (gOldPassBits[pos / 8] >> (pos % 8)) & 1;
}


u32 OldPass_GetBits(s32 pos, s32 count) {
    u32 value;
    s32 i;

    value = 0;
    for (i = 0; i < count; i++) {
        value |= OldPass_GetBit(i + pos) << i;
    }
    return value;
}


static inline s32 OldPass_Div(s32 a, s32 b) {
    return a / b;
}


void OldPass_BitsToText(s32 bitCount) {
    char * __ptr32 __uptr charset[64] = { "Q", "R", "S", "T", "U", "V", "W", "X", "I", "J", "K", "L", "M", "N", "O", "P", "A", "B", "C", "D", "E", "F", "G", "H", "Y", "Z", "a", "b", "c", "d", "e", "f", "w", "x", "y", "z", "!", "#", "$", "%", "o", "p", "q", "r", "s", "t", "u", "v", "g", "h", "i", "j", "k", "l", "m", "n", "&", "@", "-", "+", "*", "(", ")", "?" };
    s32 n;
    s32 i;
    u32 value;

    for (n = 0; n < OldPass_Div(bitCount, 6); n++) {
        value = 0;
        for (i = 0; i < 6; i++) {
            value |= OldPass_GetBit(n * 6 + i) << i;
        }
        gOldPassText[n] = *charset[value];
        gOldPassText[n + 1] = 0;
    }
}


void OldPass_TextToBits(char *text) {
    char * __ptr32 __uptr charset[64] = { "Q", "R", "S", "T", "U", "V", "W", "X", "I", "J", "K", "L", "M", "N", "O", "P", "A", "B", "C", "D", "E", "F", "G", "H", "Y", "Z", "a", "b", "c", "d", "e", "f", "w", "x", "y", "z", "!", "#", "$", "%", "o", "p", "q", "r", "s", "t", "u", "v", "g", "h", "i", "j", "k", "l", "m", "n", "&", "@", "-", "+", "*", "(", ")", "?" };
    char * __ptr32 __uptr p = text;
    s32 pos = 0;
    s32 i;

    while (*p != 0) {
        for (i = 0; i < 64; i++) {
            if (*p == *charset[i]) {
                OldPass_PutBits(i, pos, 6);
                pos += 6;
                break;
            }
        }
        p++;
    }
}


void OldPass_Nop(void) {
}


static inline void OldPass_SetKey(u32 seed) {
    u32 key[4] = { seed, seed * 2, seed * 3, seed * 4 };

    OldPass_MtSeedByArray(key, 4);
}


s32 OldPass_DecodeChar(OldPassChar *out, char *text) {
    s32 i;
    s32 sum;
    u32 seed;
    s32 n;

    if (strlen(text) != 32) {
        return 0;
    }
    OldPass_TextToBits(text);
    seed = OldPass_GetBits(0, 32);
    OldPass_SetKey(seed);
    for (i = 4; i < 24; i++) {
        gOldPassBits[i] ^= OldPass_MtNext();
    }
    sum = 0;
    for (i = 0; i < 0x77; i++) {
        sum += OldPass_GetBit(i);
    }
    if (sum != OldPass_GetBits(0x77, 8)) {
        return 0;
    }
    for (i = 0; i < 8; i++) {
        if (gOldPassBits[i + 16] != (gOldPassBits[i] ^ gOldPassBits[i + 8])) {
            return 0;
        }
    }
    out->charId = OldPass_GetBits(0x20, 8);
    for (n = 0; n < 7; n++) {
        out->item[n] = OldPass_GetBits(0x28 + n * 10, 10);
    }
    out->unk20 = OldPass_GetBits(0x6E, 3);
    out->unk24 = OldPass_GetBits(0x71, 1);
    out->unk28 = OldPass_GetBits(0x72, 4);
    out->unk2C = OldPass_GetBits(0x76, 1);
    return 1;
}


s32 OldPass_DecodeShort(OldPassShort *out, char *text) {
    s32 i;
    s32 sum;
    u32 seed;

    if (strlen(text) != 20) {
        return 0;
    }
    OldPass_TextToBits(text);
    seed = OldPass_GetBits(0, 32);
    OldPass_SetKey(seed);
    for (i = 4; i < 15; i++) {
        gOldPassBits[i] ^= OldPass_MtNext();
    }
    sum = 0;
    for (i = 0; i < 0x44; i++) {
        sum += OldPass_GetBit(i);
    }
    if (sum != OldPass_GetBits(0x44, 8)) {
        return 0;
    }
    for (i = 0; i < 5; i++) {
        if (gOldPassBits[i + 10] != (gOldPassBits[i] ^ gOldPassBits[i + 5])) {
            return 0;
        }
    }
    out->charId = OldPass_GetBits(0x20, 8);
    out->unk04 = 0;
    out->amount = OldPass_GetBits(0x28, 20) * 100;
    out->unk0C = OldPass_GetBits(0x3C, 2);
    out->unk10 = OldPass_GetBits(0x3E, 1);
    out->unk14 = OldPass_GetBits(0x3F, 4);
    out->unk18 = OldPass_GetBits(0x43, 1);
    return 1;
}


s32 OldPass_EncodeChar(OldPassChar *in) {
    s32 i;
    s32 sum;
    u32 seed;
    s32 hi;
    s32 lo;
    s32 n;

    hi = Port_Rand();
    lo = Port_Rand();
    seed = (hi << 16) | (lo & 0xFFFF);
    OldPass_SetKey(seed);
    OldPass_ClearBits();
    OldPass_PutBits(seed, 0, 32);
    OldPass_PutBits(in->charId, 0x20, 8);
    for (n = 0; n < 7; n++) {
        OldPass_PutBits(in->item[n], 0x28 + n * 10, 10);
    }
    OldPass_PutBits(in->unk20, 0x6E, 3);
    OldPass_PutBits(in->unk24, 0x71, 1);
    OldPass_PutBits(in->unk28, 0x72, 4);
    OldPass_PutBits(in->unk2C, 0x76, 1);
    sum = 0;
    for (i = 0; i < 0x80; i++) {
        sum += OldPass_GetBit(i);
    }
    OldPass_PutBits(sum, 0x77, 8);
    for (i = 0; i < 8; i++) {
        gOldPassBits[i + 16] = gOldPassBits[i] ^ gOldPassBits[i + 8];
    }
    for (i = 4; i < 24; i++) {
        gOldPassBits[i] ^= OldPass_MtNext();
    }
    OldPass_BitsToText(0xC0);
    return 1;
}


s32 OldPass_EncodeShort(OldPassShort *in) {
    s32 i;
    s32 sum;
    u32 seed;
    s32 hi;
    s32 lo;
    s32 n;

    hi = Port_Rand();
    lo = Port_Rand();
    seed = (hi << 16) | (lo & 0xFFFF);
    OldPass_SetKey(seed);
    OldPass_ClearBits();
    OldPass_PutBits(seed, 0, 32);
    OldPass_PutBits(in->charId, 0x20, 8);
    if (in->amount > 104857500) {
        in->amount = 104857500;
    }
    OldPass_PutBits(in->amount / 100, 0x28, 20);
    OldPass_PutBits(in->unk0C, 0x3C, 2);
    OldPass_PutBits(in->unk10, 0x3E, 1);
    OldPass_PutBits(in->unk14, 0x3F, 4);
    OldPass_PutBits(in->unk18, 0x43, 1);
    sum = 0;
    for (i = 0; i < 0x44; i++) {
        sum += OldPass_GetBit(i);
    }
    OldPass_PutBits(sum, 0x44, 8);
    for (i = 0; i < 5; i++) {
        gOldPassBits[i + 10] = gOldPassBits[i] ^ gOldPassBits[i + 5];
    }
    for (i = 4; i < 15; i++) {
        gOldPassBits[i] ^= OldPass_MtNext();
    }
    OldPass_BitsToText(0x78);
    return 1;
}


char *OldPass_GetText(void) {
    return gOldPassText;
}


void OldPass_RandomChar(OldPassChar *out) {
    s32 i;

    out->charId = Port_Rand() % 129;
    for (i = 0; i < 7; i++) {
        out->item[i] = Port_Rand() % 566;
    }
    out->unk20 = Port_Rand() % 3;
    out->unk28 = Port_Rand() % 7;
    out->unk24 = Port_Rand() % 2;
}


void OldPass_RandomShort(OldPassShort *out) {
    out->charId = Port_Rand() % 129;
    out->unk04 = Port_Rand() % 129;
    out->unk0C = Port_Rand() % 3;
    out->amount = (Port_Rand() % 0xFFFFF) * 100;
    out->unk14 = Port_Rand() % 7;
    out->unk10 = Port_Rand() % 2;
}


char *OldPass_GetDebugTextA(void) {
    return "No Debug\n";
}


char *OldPass_GetDebugTextB(void) {
    return "No Debug\n";
}
