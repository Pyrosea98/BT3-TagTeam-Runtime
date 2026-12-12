# 1 "/src/src/sys/gfxm_b_c.c"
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
# 1 "/src/src/sys/gfxm_b_c.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/sys/gfxm_b_c.c" 2






# 1 "include/sys/gfxm_b_c.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/gfxm_b_c.h" 2


typedef struct FlashHeader {
               u8 magic[4];
               char kind[4];
} FlashHeader;


typedef struct FlashTag {
               u8 code;
               u8 unk01;
               u16 count;
               u32 size;
} FlashTag;


typedef struct FlashMtx {
    f32 m[9];
} FlashMtx;

s32 Flash_CheckHeader(u8 *data);
u8 *Flash_FindTag(u8 *data, u8 code);
u8 *Flash_SkipRecords(u8 *tag, u16 count);
u8 *Flash_GetRecord(u8 *data, u8 code, u16 index);
s32 Flash_GetRecordCount(u8 *data, u8 code);
u8 *Flash_SkipNamed(u8 *p, u32 count);
s32 Flash_FindName(u8 *p, char *name);
void Flash_ReadString(char *dst, u8 *p, s32 *ofs);
u32 Flash_ReadBits(u8 *data, u32 *bitPos, u8 bits);
s32 Flash_ReadSBits(u8 *data, u32 *bitPos, u8 bits);
void Flash_MtxIdentity(FlashMtx *m);
void Flash_ReadMtx(u8 *data, FlashMtx *m, s32 *ofs);
# 9 "/src/src/sys/gfxm_b_c.c" 2

extern void *memcpy(void *dst, const void *src, u32 size);
extern void *memset(void *dst, s32 c, u32 n);
extern s32 strcmp(const char *a, const char *b);
extern u32 strlen(const char *s);


s32 Flash_CheckHeader(u8 *data) {
    FlashHeader hdr;
    u8 ver;

    memset(&hdr, 0, sizeof(hdr));
    memcpy(&hdr, data, sizeof(hdr));
    if (hdr.magic[0] != 'F' || hdr.magic[1] != 'O' || hdr.magic[2] != 'D') {
        return 0;
    }
    ver = hdr.magic[3];
    if (ver != 0x11) {
        return 0;
    }
    return strcmp(hdr.kind, "LIT") == 0;
}


u8 *Flash_FindTag(u8 *data, u8 code) {
    s32 ofs = 0;
    u8 * __ptr32 __uptr found = 0;
    FlashTag tag;

    do {
        memset(&tag, 0, sizeof(tag));
        memcpy(&tag, data + ofs, sizeof(tag));
        if (tag.code == code) {
            found = data + ofs;
            break;
        }
        ofs = ofs + tag.size + 8;
    } while (tag.code != 0);
    return found;
}


u8 *Flash_SkipRecords(u8 *tag, u16 count) {
    FlashTag hdr;
    FlashTag rec;
    s32 n = count;

    memset(&hdr, 0, sizeof(hdr));
    memcpy(&hdr, tag, sizeof(hdr));
    tag += 8;
    while (n != 0) {
        memset(&rec, 0, sizeof(rec));
        n--;
        memcpy(&rec, tag, sizeof(rec));
        tag += 8;
        tag += rec.size;
    }
    return tag;
}


u8 *Flash_GetRecord(u8 *data, u8 code, u16 index) {
    return ({ __auto_type __r2l1 = (index); __auto_type __r2l2 = (Flash_FindTag(data, code)); Flash_SkipRecords(__r2l2, __r2l1); });
}


s32 Flash_GetRecordCount(u8 *data, u8 code) {
    s32 count = 0;
    u8 * __ptr32 __uptr tag = Flash_FindTag(data, code);

    if (tag != 0) {
        count = ((FlashTag * __ptr32 __uptr )tag)->count;
    }
    return count;
}


u8 *Flash_SkipNamed(u8 *p, u32 count) {
    u32 i;
    s32 ofs = 0;
    u16 size;

    for (i = 0; i < count; i++) {
        while (p[ofs++] != 0) {
        }
        memcpy(&size, p + ofs, 2);
        ofs += 2;
        if (size != 0) {
            ofs += size;
        } else {
            return 0;
        }
    }
    return p + ofs;
}


s32 Flash_FindName(u8 *p, char *name) {
    char buf[0x100];
    s32 ofs = 0;
    u16 size = 0;
    s32 i = 0;

    do {
        ofs += size;
        memset(buf, 0, 0xFF);
        Flash_ReadString(buf, p, &ofs);
        if (strcmp(buf, name) == 0) {
            return i;
        }
        i++;
        memcpy(&size, p + ofs, 2);
        ofs += 2;
    } while (size != 0);
    return -1;
}


void Flash_ReadString(char *dst, u8 *p, s32 *ofs) {
    char * __ptr32 __uptr src = (char * __ptr32 __uptr )(p + *ofs);
    s32 n = strlen(src) + 1;

    memcpy(dst, src, n);
    *ofs += n;
}


u32 Flash_ReadBits(u8 *data, u32 *bitPos, u8 bits) {
    u32 pos = *bitPos;
    u32 value = 0;
    u32 byte = pos >> 3;
    u32 bit = pos & 7;
    s32 i;

    if (bits == 0) {
        return 0;
    }
    for (i = 0; i < bits; i++) {
        value <<= 1;
        if (data[byte] & (0x80 >> bit)) {
            value |= 1;
        }
        bit++;
        if (bit >= 8) {
            byte++;
            bit = 0;
        }
    }
    *bitPos = pos + bits;
    return value;
}


s32 Flash_ReadSBits(u8 *data, u32 *bitPos, u8 bits) {
    s32 value = Flash_ReadBits(data, bitPos, bits);

    if (bits == 0) {
        return 0;
    }
    if ((value >> (bits - 1)) & 1) {
        value |= -1 << bits;
    }
    return value;
}


void Flash_MtxIdentity(FlashMtx *m) {
    m->m[0] = 0x800000p-23f;
    m->m[1] = 0x0p0f;
    m->m[2] = 0x0p0f;
    m->m[3] = 0x0p0f;
    m->m[4] = 0x800000p-23f;
    m->m[5] = 0x0p0f;
    m->m[6] = 0x0p0f;
    m->m[7] = 0x0p0f;
    m->m[8] = 0x800000p-23f;
}



void Flash_ReadMtx(u8 *data, FlashMtx *m, s32 *ofs) {
    u32 bitPos = 0;
    u8 flags;
    u8 bits;

    Flash_MtxIdentity(m);
    flags = data[*ofs];
    *ofs += 1;
    if (flags & 0x11) {
        bits = Flash_ReadBits(data + *ofs, &bitPos, 5);
        if ((u8)(flags & 1)) {
            m->m[0] = Flash_ReadSBits(data + *ofs, &bitPos, bits) * 0x800000p-39f;
        }
        if (flags & 0x10) {
            m->m[4] = Flash_ReadSBits(data + *ofs, &bitPos, bits) * 0x800000p-39f;
        }
    }
    if (flags & 0xA) {
        bits = Flash_ReadBits(data + *ofs, &bitPos, 5);
        if (flags & 2) {
            m->m[1] = Flash_ReadSBits(data + *ofs, &bitPos, bits) * 0x800000p-39f;
        }
        if (flags & 8) {
            m->m[3] = Flash_ReadSBits(data + *ofs, &bitPos, bits) * 0x800000p-39f;
        }
    }
    if (flags & 0x24) {
        bits = Flash_ReadBits(data + *ofs, &bitPos, 5);
        if (flags & 4) {
            m->m[2] = Flash_ReadSBits(data + *ofs, &bitPos, bits) * 0xccccccp-28f;
        }
        if (flags & 0x20) {
            m->m[5] = Flash_ReadSBits(data + *ofs, &bitPos, bits) * 0xccccccp-28f;
        }
    }
    *ofs += bitPos >> 3;
    if (bitPos & 7) {
        *ofs += 1;
    }
}
