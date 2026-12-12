# 1 "/src/src/sys/save.c"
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
# 1 "/src/src/sys/save.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/sys/save.c" 2
# 1 "include/sys/save.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/save.h" 2
# 25 "include/sys/save.h"
s32 Save_GetStoryRank(s32 chapter);
void Save_RaiseStoryRank(s32 chapter, s32 rank);
# 59 "include/sys/save.h"
typedef struct SaveSlot {
               s32 flags;
               s32 val[3];
} SaveSlot;


typedef struct SaveCustom {
               u16 item[3][8];
               s32 unk30;
               u16 level;
               u16 unk36;
} SaveCustom;


typedef struct SaveRec {
               u8 unk0[0x14];
               u16 level;
               u16 unk16;
               s32 chara;
} SaveRec;

typedef struct SaveData {
                 s32 unk0;
                 s32 unk4;
                 s32 unlockFlags;
                 s32 unkC;
                 SaveSlot slot[9];
                 u8 unkA0[0x208 - 0xA0];
                 s32 unk208;
                 s32 unk20C;
                 u8 unk210[0x77C - 0x210];
                 s32 unk77C;
                 u8 unk780[0xA08 - 0x780];
                 s32 unkA08;
                 s32 unkA0C;
                 s32 unkA10;
                 u8 unkA14[0xC10 - 0xA14];
                 u64 charaBits[3];
                 u64 stageBits;
                 u32 bgmBits;
                 s32 rule[6];
                 u8 unkC4C[0x1008 - 0xC4C];
                 s32 unk1008;
                 s32 unk100C;
                 u8 unk1010[0x1208 - 0x1010];
                 s32 unk1208;
                 u8 unk120C[0x1608 - 0x120C];
                 s32 flags;
                 s32 key[2][8];
                 s32 keyEdit[2][8];
                 s32 unk168C[2];
                 s32 unk1694;
                 s32 unk1698;
                 s32 screenX;
                 s32 screenY;
                 s32 soundMode;
                 s32 bgmVolume;
                 s32 seVolume;
                 u8 unk16B0[0x1808 - 0x16B0];
                 SaveCustom custom[97];
                 SaveRec rec[14];
                 u8 item[350];
                 u8 unk3026[2];
                 s32 money;
                 u8 unk302C[0x4000 - 0x302C];
} SaveData;


typedef struct ItemFile {
               s32 unk0;
               u32 charaOffset;
               u32 itemOffset;
} ItemFile;

typedef struct ItemInfo {
               u8 unk0[0x14];
               s32 flags;
               u8 unk18[0x10];
} ItemInfo;

extern SaveData * __ptr32 __uptr gSaveData;





void Save_UnlockAll(SaveData *opt);
void Save_SetDefaults(SaveData *opt);
void Save_Stub266600(SaveData *opt);
void Save_Init(void);
void Save_AddItem(s32 idx);
void Save_AddMoney(s32 amount);
void Save_ResetRules(void);
# 3 "/src/src/sys/save.c" 2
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
# 4 "/src/src/sys/save.c" 2
# 1 "include/sys/rand.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/rand.h" 2








void Rand_Seed(u32 seed);
void Rand_SeedByArray(u32 *key, s32 keyLen);
u32 Rand_Next(void);
void Rand_Init(void);
u32 Rand_Range(u32 n);
# 5 "/src/src/sys/save.c" 2
# 1 "include/sys/common.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/common.h" 2
# 14 "include/sys/common.h"
typedef struct CommonRes {
               void * __ptr32 __uptr boot;
               void * __ptr32 __uptr data[3];
               s32 unk10;
               s32 size[3];
               u8 unk20[0x50];
} CommonRes;

extern CommonRes * __ptr32 __uptr gCommonRes;

void Common_LoadBoot(void);
void Common_Reload(void);
void Common_Init(void);
# 6 "/src/src/sys/save.c" 2

extern void *memset(void *dst, s32 value, u32 size);

extern void Progress_ClearSession(void);


void Save_UnlockAll(SaveData *opt) {
    SaveSlot * __ptr32 __uptr slot = opt->slot;
    s32 i;
    s32 * __ptr32 __uptr v;

    for (i = 0; i < 3; i++) {
        opt->charaBits[i] = 0;
    }
    for (i = 0; i < 161; i++) {
        (*((gSaveData)->charaBits + (i) / 64)) |= (1LL << ((i) % 64));
    }
    gSaveData->stageBits = 0;
    for (i = 0; i < 35; i++) {
        gSaveData->stageBits |= 1LL << i;
    }
    for (i = 0; i < 25; i++) {
        if (i >= 20) {
            break;
        }
        gSaveData->bgmBits |= 1 << i;
    }
    for (i = 0; i < 7; i++) {
        gSaveData->unlockFlags |= 1 << i;
    }
    for (i = 0; i < 350; i++) {
        opt->item[i] |= 1;
        if (Rand_Range(100) & 1) {
            opt->item[i] |= 2;
        }
    }
    opt->money = 4850000;
    for (i = 0; i < 14; i++) {
        opt->rec[i].chara = -1;
    }
    opt->unk20C = 20;
    opt->unk208 |= 1;
    for (i = 0; i < 9; i++) {
        slot[i].flags |= 3;
        v = opt->slot[i].val;
        v[0] = 0xFFFF;
        v[1] = 0xFFFF;
        v[2] = 0xFFFF;
    }
}


void Save_SetDefaults(SaveData *opt) {
    s32 i;
    ItemInfo * __ptr32 __uptr info;

    info = (ItemInfo * __ptr32 __uptr )((u8 * __ptr32 __uptr )gCommonRes->data[2] + ((ItemFile * __ptr32 __uptr )gCommonRes->data[2])->itemOffset / 4 * 4);
    Progress_ClearSession();
    memset(opt, 0, 0x4000);
    opt->slot[0].flags |= 3;
    opt->slot[0].val[0] |= 1;
    opt->slot[0].val[2] |= 1;
    opt->unkC = 1;
    Save_ResetRules();
    for (i = 0; i < 161; i++) {
        switch (i) {
        case 7:
        case 8:
        case 9:
        case 10:
        case 0x18:
        case 0x26:
        case 0x36:
        case 0x45:
        case 0x46:
        case 0x47:
        case 0x48:
        case 0x4B:
        case 0x4C:
        case 0x61:
        case 0x6E:
        case 0x78:
        case 0x91:
        case 0x95:
        case 0x96:
        case 0x97:
        case 0x98:
        case 0x99:
        case 0x9A:
        case 0x9B:
        case 0x9C:
        case 0x9D:
        case 0x9E:
        case 0x9F:
        case 0xA0:
            break;
        default:
            (*((gSaveData)->charaBits + (i) / 64)) |= (1LL << ((i) % 64));
            break;
        }
    }
    for (i = 0; i < 35; i++) {
        switch (i) {
        case 0x11:
        case 0x12:
        case 0x13:
        case 0x14:
        case 0x15:
        case 0x16:
        case 0x1F:
        case 0x20:
            break;
        default:
            gSaveData->stageBits |= 1LL << i;
            break;
        }
    }
    for (i = 0; i < 25; i++) {
        if (i >= 20) {
            break;
        }
        gSaveData->bgmBits |= 1 << i;
    }
    for (i = 0; i < 350; i++) {
        if (info[i].flags & 2) {
            Save_AddItem(i);
        }
    }
    for (i = 0; i < 14; i++) {
        opt->rec[i].chara = -1;
    }
    opt->unk20C = 5;
    opt->unk77C = 99;
    for (i = 0; i < 2; i++) {
        opt->key[i][0] = 2;
        opt->key[i][1] = 1;
        opt->key[i][2] = 0;
        opt->key[i][3] = 3;
        opt->key[i][4] = 4;
        opt->key[i][5] = 5;
        opt->key[i][6] = 6;
        opt->key[i][7] = 7;
        opt->keyEdit[i][0] = 2;
        opt->keyEdit[i][1] = 1;
        opt->keyEdit[i][2] = 0;
        opt->keyEdit[i][3] = 3;
        opt->keyEdit[i][4] = 4;
        opt->keyEdit[i][5] = 5;
        opt->keyEdit[i][6] = 6;
        opt->keyEdit[i][7] = 7;
    }
    opt->flags |= 7;
    opt->unk1694 = 0;
    opt->bgmVolume = 9;
    opt->seVolume = 9;
}


void Save_Stub266600(SaveData *opt) {
}


void Save_Init(void) {
    gSaveData = Heap_Alloc(0x4000, 0x20, 0, 2);
    memset(gSaveData, 0, 0x4000);
    Save_SetDefaults(gSaveData);
    Save_Stub266600(gSaveData);
}


void Save_AddItem(s32 idx) {
    if (!(gSaveData->item[idx] & 1)) {
        gSaveData->item[idx] |= 1;
        gSaveData->item[idx] |= 2;
    }
}


void Save_AddMoney(s32 amount) {

    s64 total = (s64)gSaveData->money + amount;
    gSaveData->money = total > 999999999 ? 999999999 : total < 0 ? 0 : (s32)total;
# 196 "/src/src/sys/save.c"
}





s32 Save_GetMoney(void) { return gSaveData != 0 ? gSaveData->money : 0; }



s32 Save_GrantDragonBall(s32 ball) {
    s32 mask;

    if (gSaveData == 0 || ball < 1 || ball > 7) {
        return 0;
    }
    mask = 1 << (ball - 1);
    if (gSaveData->unlockFlags & mask) {
        return 0;
    }
    gSaveData->unlockFlags |= mask;
    return 1;
}

s32 Save_GetStoryBits(void) {
    return gSaveData != 0 ? (gSaveData->slot[0].flags >> 24) & 0xFF : 0;
}

void Save_OrStoryBits(s32 bits) {
    if (gSaveData != 0) {
        gSaveData->slot[0].flags |= (bits & 0xFF) << 24;
    }
}



s32 Save_GetStoryBitsGroup(s32 group) {
    return gSaveData != 0 && group >= 0 && group < 9 ? ((u32)gSaveData->slot[group].flags >> 24) & 0xFF : 0;
}

void Save_OrStoryBitsGroup(s32 group, s32 bits) {
    if (gSaveData != 0 && group >= 0 && group < 9) {
        gSaveData->slot[group].flags |= (s32)((u32)(bits & 0xFF) << 24);
    }
}





s32 Save_GetStoryRank(s32 chapter) {
    if (gSaveData == 0 || chapter < 0 || chapter >= 9 * 8) return 0;
    return ((u32)gSaveData->slot[chapter / 8].flags >> (8 + (chapter % 8) * 2)) & 3u;
}

void Save_ClearStoryRank(s32 chapter) {
    if(gSaveData && chapter>=0 && chapter<9*8)
        gSaveData->slot[chapter/8].flags &= ~(3u << (8+(chapter%8)*2));
}

void Save_RaiseStoryRank(s32 chapter, s32 rank) {
    s32 shift;
    u32 flags, mask;
    if (gSaveData == 0 || chapter < 0 || chapter >= 9 * 8 || rank < 1 || rank > 3) return;
    if (rank <= Save_GetStoryRank(chapter)) return;
    shift = 8 + (chapter % 8) * 2;
    flags = (u32)gSaveData->slot[chapter / 8].flags;
    mask = 3u << shift;
    gSaveData->slot[chapter / 8].flags = (s32)((flags & ~mask) | ((u32)rank << shift));
}



void Save_ResetRules(void) {
    gSaveData->rule[0] = 3;
    gSaveData->rule[1] = 2;
    gSaveData->rule[2] = 2;
    gSaveData->rule[3] = 0;
    gSaveData->rule[4] = 0;
    gSaveData->rule[5] = 0;
}
