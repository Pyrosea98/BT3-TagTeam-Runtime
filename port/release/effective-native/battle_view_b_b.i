# 1 "/src/src/battle/view_b_b.c"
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
# 1 "/src/src/battle/view_b_b.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/battle/view_b_b.c" 2
# 1 "include/battle/view_b.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/view_b.h" 2
# 29 "include/battle/view_b.h"
typedef struct TextBoxDraw {
               s32 align;
               u16 * __ptr32 __uptr str;
               s32 x;
               s32 y;
               f32 scaleX;
               f32 scaleY;
               u8 color[4];
               u8 shadow[4];
               s32 clip[4];
               s32 noFlush;
               s32 spacingX;
               s32 spacingY;
} TextBoxDraw;

typedef struct TextBoxFull {
               s32 flags;
               void * __ptr32 __uptr text;
               s32 unk8;
               s32 x;
               s32 y;
               s32 lineY[5];
               s32 maxW;
               s32 maxH;
               u8 color[4];
               u8 shadow[4];
               s32 clip[4];
               s32 spacingX;
               s32 spacingY;
               TextBoxDraw draw;
} TextBoxFull;


typedef struct TextBoxClipProp {
               u8 unk0[0x38];
               f32 x;
               f32 unk3C[2];
               f32 y;
               f32 unk48[3];
               f32 mul[4];
               s16 add[4];
} TextBoxClipProp;

struct TextBox;
struct Flash;
struct FlashRef;

void TextBox_SetMaxWidth(struct TextBox *box, s32 w);
void TextBox_SetMaxHeight(struct TextBox *box, s32 h);
void TextBox_SetMaxSize(struct TextBox *box, s32 w, s32 h);
void TextBox_SetLineOffsets(struct TextBox *box, s32 y1, s32 y2, s32 y3, s32 y4, s32 y5);
void TextBox_SetSpacing(struct TextBox *box, s32 x, s32 y);
s32 TextBox_DrawClip(TextBoxDraw *draw, TextBoxClipProp *prop);
void TextBox_AttachLine(struct Flash *flash, struct FlashRef *ref, s32 x, s32 y, s32 line, struct TextBox *box);
void TextBox_AttachString(struct Flash *flash, struct FlashRef *ref, s32 x, s32 y, u16 *str, struct TextBox *box);
# 93 "include/battle/view_b.h"
typedef struct ChrTblEntry {
               s32 aiType;
               s32 unk4;
               u16 flags;
               u16 costumes;
               u16 cost;
               u16 baseLevel;
               s32 exp[7];
               u8 link[4];
               f32 targetY;
               f32 dist;
               u8 unk38[4];
} ChrTblEntry;
# 121 "include/battle/view_b.h"
typedef struct ItemTblEntry {
               u8 type;
               u8 unk1[2];
               u8 slots;
               u8 unk4[8];
               s16 stat[4];
               s32 flags;
               s32 ability[4];
} ItemTblEntry;


typedef struct ChrTblFile {
               u32 unk0;
               u32 charaOffset;
               u32 itemOffset;
} ChrTblFile;


typedef struct ItemSetStats {
               s32 stat[4];
               s32 aiType;
} ItemSetStats;

s32 ChrTbl_WrapCostume(s32 chara, s32 *costume);
s32 ChrTbl_GetCost(s32 chara);
s32 ChrTbl_GetLevel(s32 chara, s32 slot, s32 fromRec);
s32 ChrTbl_GetExp(s32 chara, s32 slot);
s32 ChrTbl_GetMaxExp(s32 chara);
s32 ItemSet_Fit(u16 *ids, ItemTblEntry *table, s32 capacity, s32 *used);
void ItemSet_GetBonus(u16 *ids, ItemTblEntry *table, s32 *out);
void ItemSet_GetStats(u16 *ids, s32 *stats, s32 *ability, s32 chara);
void ItemSet_GetStatsList(s32 *ids, s32 count, s32 *stats, s32 *ability);
s32 ItemTbl_CanEquip(s32 item, s32 chara, ItemTblEntry *table);
s32 ItemTbl_GetClass(s32 item, ItemTblEntry *table);






typedef struct LipSync {
               s32 active;
               u8 * __ptr32 __uptr keys;
               u16 index;
               u16 count;
               f32 time;
               f32 length;
} LipSync;




typedef struct LipPackEntry {
               u32 ofs[2];
} LipPackEntry;

typedef struct LipPack {
               u32 unk0;
               LipPackEntry line[1];
} LipPack;







typedef struct ProgressTeam {
               s32 unk0;
               s32 chara[2][5];
} ProgressTeam;


typedef struct MenuUtilProgress {
                u8 unk0[0x14];
                s32 flags;
                u8 unk18[0xC];
                s32 demoPick;
                u8 unk28[0x69C - 0x28];
                ProgressTeam team[7];
                u8 unk7D0[0x2C];
} MenuUtilProgress;
# 215 "include/battle/view_b.h"
void Voice_PlayWithSubtitle(LipPack *pack, s32 base, s32 line);
void Voice_StopWithLip(void);
void SndOpt_Apply(void);
void Progress_ClearTeams(void);
s32 ChrTbl_IsRelated(s32 a, s32 b);
s32 CpuLevel_FromSetting(u32 setting);
s32 CpuLevel_ToSetting(s32 level);
void Demo_SetupBattle(void);
s32 MenuUtil_ClassifyId(s32 id);
void Text_FindBullet(u8 *text, s32 line, u16 * __ptr32 __uptr *out);
void Text_PutNumber(u16 *dst, u32 value);
void LipSync_Start(u8 *data);
void LipSync_Update(void);
s32 LipSync_IsOpen(void);
void LipSync_Clear(void);
# 244 "include/battle/view_b.h"
struct ShenSeq;


typedef struct ShenSeq {
               s32 step;
               s32 seStep;
               void * __ptr32 __uptr cam;
               void * __ptr32 __uptr cams[2];
               s32 camIdx;
               s32 (* __ptr32 __uptr fn)(struct ShenSeq *seq);
               s32 state;
} ShenSeq;


typedef struct ShenActor {
               s32 unk0[2];
               s32 id;
               u8 * __ptr32 __uptr obj;
               s32 ramp[6];
} ShenActor;


typedef struct ShenJob {
               s32 unk0;
               s32 (* __ptr32 __uptr step)(struct ShenJob *job);
               s32 state;
} ShenJob;

typedef struct ShenScene {
               ShenJob job;
               ShenActor actor[2];
               ShenSeq seq;
               s32 dragon;
               f32 time;
               s32 frame;
} ShenScene;

s32 ShenScene_StepSeq(ShenSeq *seq);
s32 ShenScene_StepLoad(ShenJob *job);
void ShenScene_InitCams(ShenSeq *seq);
s32 ShenScene_NextCam(ShenSeq *seq);
s32 ShenScene_IsCamEnd(void);
s32 ShenScene_RunSeq(void);
void ShenScene_StartSeq(void);
void ShenScene_Nop(void);
s32 ShenScene_GetState(void);
void ShenScene_SetState(s32 state);
void ShenScene_Nop2(void);
s32 ShenScene_Update(void);
void ShenScene_Init(s32 dragon);
void ShenScene_Term(void);
# 3 "/src/src/battle/view_b_b.c" 2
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
# 4 "/src/src/battle/view_b_b.c" 2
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
# 5 "/src/src/battle/view_b_b.c" 2








extern void *memset(void *dst, s32 c, u32 n);






s32 ChrTbl_WrapCostume(s32 chara, s32 *costume) {
    ChrTblFile * __ptr32 __uptr file = ((ChrTblFile * __ptr32 __uptr )gCommonRes->data[2]);
    ChrTblEntry * __ptr32 __uptr table = (ChrTblEntry * __ptr32 __uptr )((u8 * __ptr32 __uptr )(file) + (((file)->charaOffset >> 2) << 2));


    {
        extern s32 Port_Beta8CostumeCount(s32 chara, s32 *costume);
        s32 overridden = Port_Beta8CostumeCount(chara, costume);

        if (overridden >= 0) {
            return overridden;
        }
    }

    if (costume != 0 && !(*costume < table[chara].costumes)) {
        *costume = 0;
    }

    if(costume){extern int Port_Beta8CostumeSelectable(int,int);if(*costume<0||!Port_Beta8CostumeSelectable(chara,*costume))*costume=0;}

    return table[chara].costumes;
}


s32 ChrTbl_GetCost(s32 chara) {
    ChrTblFile * __ptr32 __uptr file = ((ChrTblFile * __ptr32 __uptr )gCommonRes->data[2]);
    ChrTblEntry * __ptr32 __uptr table = (ChrTblEntry * __ptr32 __uptr )((u8 * __ptr32 __uptr )(file) + (((file)->charaOffset >> 2) << 2));

    return table[chara].cost;
}


s32 ChrTbl_GetLevel(s32 chara, s32 slot, s32 fromRec) {
    s32 level;
    ChrTblFile * __ptr32 __uptr file;
    ChrTblEntry * __ptr32 __uptr table;

    if (fromRec != 0) {
        level = gSaveData->rec[slot].level;
    } else {
        level = gSaveData->custom[slot].level;
    }
    file = ((ChrTblFile * __ptr32 __uptr )gCommonRes->data[2]);
    table = (ChrTblEntry * __ptr32 __uptr )((u8 * __ptr32 __uptr )(file) + (((file)->charaOffset >> 2) << 2));
    return table[chara].baseLevel + level;
}


s32 ChrTbl_GetExp(s32 chara, s32 slot) {
    ChrTblFile * __ptr32 __uptr file = ((ChrTblFile * __ptr32 __uptr )gCommonRes->data[2]);
    ChrTblEntry * __ptr32 __uptr table = (ChrTblEntry * __ptr32 __uptr )((u8 * __ptr32 __uptr )(file) + (((file)->charaOffset >> 2) << 2));

    return table[chara].exp[gSaveData->custom[slot].level];
}


s32 ChrTbl_GetMaxExp(s32 chara) {
    ChrTblFile * __ptr32 __uptr file = ((ChrTblFile * __ptr32 __uptr )gCommonRes->data[2]);
    ChrTblEntry * __ptr32 __uptr table = (ChrTblEntry * __ptr32 __uptr )((u8 * __ptr32 __uptr )(file) + (((file)->charaOffset >> 2) << 2));
    s32 i;
    s32 max = 0;

    for (i = 0; i < 7; i++) {
        if (table[chara].exp[i] != 0) {
            max = table[chara].exp[i];
        } else {
            break;
        }
    }
    return max;
}




s32 ItemSet_Fit(u16 *ids, ItemTblEntry *table, s32 capacity, s32 *used) {
    s32 total = 0;
    s32 i;
    s32 j;
    s32 sum;
    u16 * __ptr32 __uptr p;

    if (used != 0) {
        *used = 0;
    }
    for (i = 0; i < 7; i++) {
        p = ids + i;
        if (*p != 0) {
            sum = total + table[*p - 1].slots;
            if (!(capacity < sum)) {
                total = sum;
                if (used != 0) {
                    *used = i + 1;
                }
            } else {
                for (j = i; j < 7; j++) {
                    ids[j] = 0;
                }
                break;
            }
        }
    }
    if (used != 0) {
        *used += capacity - total;
    }
    return total;
}



void ItemSet_GetBonus(u16 *ids, ItemTblEntry *table, s32 *out) {
    s32 i;
    s32 k;
    s32 idx;
    s32 div;

    memset(out, 0, 0x14);
    for (i = 0; i < 8; i++) {
        if (ids[i] != 0) {
            idx = ids[i] - 1;
            if (table[idx].type == 1) {
                out[0] += table[idx].slots;
            }
            for (k = 0; k < 4; k++) {
                out[1 + k] += table[idx].stat[k];
            }
        }
    }
    for (k = 0; k < 5; k++) {
        if (k == 0) {
            if (out[0] >= 8) {
                out[0] = 7;
            }
        } else if (out[k] > 20) {
            out[k] = 20;
        } else if (out[k] < -20) {
            out[k] = -20;
        }
    }
    div = 5;
    for (k = 0; k < 4; k++) {
        out[1 + k] /= div;
        if (out[1 + k] > 3) {
            out[1 + k] = 3;
        } else if (out[1 + k] < -3) {
            out[1 + k] = -3;
        }
    }
}



void ItemSet_GetStats(u16 *ids, s32 *stats, s32 *ability, s32 chara) {
    ChrTblFile * __ptr32 __uptr file = ((ChrTblFile * __ptr32 __uptr )gCommonRes->data[2]);
    ItemTblEntry * __ptr32 __uptr items = (ItemTblEntry * __ptr32 __uptr )((u8 * __ptr32 __uptr )(file) + (((file)->itemOffset >> 2) << 2));
    ChrTblEntry * __ptr32 __uptr charas = (ChrTblEntry * __ptr32 __uptr )((u8 * __ptr32 __uptr )(file) + (((file)->charaOffset >> 2) << 2));
    s32 i;
    s32 k;
    s32 m;
    s32 id;
    s32 idx;

    memset(stats, 0, 0x14);
    memset(ability, 0, 0x10);
    for (i = 0; i < 8; i++) {
        if (ids[i] != 0) {
            id = ids[i];
            idx = id - 1;
            if (items[idx].type == 2) {
                stats[4] = id - 0x87;
            } else {
                for (k = 0; k < 4; k++) {
                    stats[k] += items[idx].stat[k];
                    for (m = 0; m < 4; m++) {
                        ability[m] |= items[idx].ability[m];
                    }
                }
            }
        }
    }
    if (stats[4] == 0) {
        if (chara < 0) {
            stats[4] = 0;
        } else {
            stats[4] = charas[chara].aiType;
        }
    }
}


void ItemSet_GetStatsList(s32 *ids, s32 count, s32 *stats, s32 *ability) {
    ChrTblFile * __ptr32 __uptr file = ((ChrTblFile * __ptr32 __uptr )gCommonRes->data[2]);
    ItemTblEntry * __ptr32 __uptr items = (ItemTblEntry * __ptr32 __uptr )((u8 * __ptr32 __uptr )(file) + (((file)->itemOffset >> 2) << 2));
    s32 i;
    s32 k;
    s32 m;
    s32 id;
    s32 idx;

    memset(stats, 0, 0x14);
    memset(ability, 0, 0x10);
    for (i = 0; i < count; i++) {
        if (ids[i] != 0) {
            id = ids[i];
            idx = id - 1;
            if (items[idx].type == 2) {
                stats[4] = id - 0x87;
            } else {
                for (k = 0; k < 4; k++) {
                    stats[k] += items[idx].stat[k];
                    for (m = 0; m < 4; m++) {
                        ability[m] |= items[idx].ability[m];
                    }
                }
            }
        }
    }
    if (stats[4] == 0) {
        stats[4] = 0;
    }
}


s32 ItemTbl_CanEquip(s32 item, s32 chara, ItemTblEntry *table) {
    u32 flags = table[item].flags;
    ChrTblFile * __ptr32 __uptr file;
    ChrTblEntry * __ptr32 __uptr charas;

    if (flags & (1 | 4)) {
        return 0;
    }
    file = ((ChrTblFile * __ptr32 __uptr )gCommonRes->data[2]);
    charas = (ChrTblEntry * __ptr32 __uptr )((u8 * __ptr32 __uptr )(file) + (((file)->charaOffset >> 2) << 2));
    if (charas[chara].flags & 1) {
        if (flags & 8) {
            return 1;
        }
        return 0;
    }
    if (flags & 0x10) {
        return 1;
    }
    return 0;
}


s32 ItemTbl_GetClass(s32 item, ItemTblEntry *table) {
    u32 flags = table[item].flags;

    if (flags & 8) {
        if (flags & 0x10) {
            return 1;
        }
        return 0;
    }
    return 2;
}
