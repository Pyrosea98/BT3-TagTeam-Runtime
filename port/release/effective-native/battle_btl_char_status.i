# 1 "/src/src/battle/btl_char_status.c"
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
# 1 "/src/src/battle/btl_char_status.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/battle/btl_char_status.c" 2
# 1 "include/battle/btl_char_status.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/btl_char_status.h" 2
# 33 "include/battle/btl_char_status.h"
typedef struct BtlStatMod {
               s8 base[2];
               s8 timed[2];
               s8 untilA[2];
               s8 untilB[2];
               s8 untilC[2];
               s8 penalty[2];
               s8 frame;
               u8 unkD[3];
               s32 timer[2];
} BtlStatMod;
# 75 "include/battle/btl_char_status.h"
typedef struct BtlAnimIds {
              s32 cur;
              s32 next;
              s32 prev;
              s32 sub;
} BtlAnimIds;


typedef struct BtlAnimObj {
                void * __ptr32 __uptr handle;
                f32 length;
                u8 unk8[0x98 - 0x8];
                void * __ptr32 __uptr subHandle;
                u8 unk9C[0x138 - 0x9C];
                f32 frame;
                f32 prevFrame;
                f32 step;
                f32 blend;
                f32 blendStep;
                f32 unk14C;
                u8 unk150[0x178 - 0x150];
                f32 rate;
} BtlAnimObj;


typedef struct BtlStatObj {
                u8 unk0[0xC];
                s32 model;
                u8 unk10[0xA40 - 0x10];
                u32 flags;
                u8 unkA44[0xB40 - 0xA44];
                BtlAnimObj anim;
} BtlStatObj;




typedef struct BtlStatGauge {
              s32 health;
              s32 healthMax;
} BtlStatGauge;


typedef struct BtlStatMember {
               u8 unk0[0xC];
               s32 bonus[7];
} BtlStatMember;


typedef struct BtlStatChr {
                 u8 unk0[0xC];
                 s32 objId;
                 u8 unk10[0x974 - 0x10];
                 BtlAnimIds anim;
                 f32 blendTime;
                 f32 animRate;
                 s32 stall;
                 s32 prevStall;
                 u8 unk994[0xE30 - 0x994];
                 s32 kind2On;
                 s32 kind3On;
                 s32 slotOn[2];
                 u8 unkE40[0xEE4 - 0xE40];
                 s32 unkEE4;
                 u8 unkEE8[0xF50 - 0xEE8];
                 BtlStatMod stat[4];
                 u8 unkFB0[0x1600 - 0xFB0];
} BtlStatChr;


typedef struct BtlStatRoster {
               u8 unk0[0x20];
               u32 * __ptr32 __uptr animFlags;
} BtlStatRoster;


void BtlStat_ClearSlotOn(BtlStatChr *chr, s32 slot, s32 kind);
void BtlStat_EndKind2(BtlStatChr *chr);
void BtlStat_EndKind3(BtlStatChr *chr);
void BtlStat_EndKind4(BtlStatChr *chr);
void BtlStat_ClearPenalty(BtlStatChr *chr);
void BtlStat_ClearFrameMods(BtlStatChr *chr);
void BtlStat_Reset(BtlStatChr *chr);
void BtlStat_Update(BtlStatChr *chr);
void BtlStat_SetBase(BtlStatChr *chr, s32 stat, s32 slot, s32 val, s32 add);
void BtlStat_SetFrameMod(BtlStatChr *chr, s32 stat, s32 val, s32 add);
void BtlStat_SetTimed(BtlStatChr *chr, s32 stat, s32 slot, s32 val, s32 add, s32 time);
void BtlStat_SetKind2(BtlStatChr *chr, s32 stat, s32 slot, s32 val, s32 add);
void BtlStat_SetKind3(BtlStatChr *chr, s32 stat, s32 slot, s32 val, s32 add);
void BtlStat_SetKind4(BtlStatChr *chr, s32 stat, s32 slot, s32 val, s32 add);
void BtlStat_SetPenalty(BtlStatChr *chr, s32 stat, s32 slot, s32 val);
s32 BtlStat_GetMod(BtlStatChr *chr, s32 stat);
s32 BtlStat_GetLevel0(BtlStatChr *chr);
s32 BtlStat_GetLevel1(BtlStatChr *chr);
s32 BtlStat_GetLevel2(BtlStatChr *chr);
s32 BtlStat_GetLevel3(BtlStatChr *chr);
s32 BtlStat_GetLevel4(BtlStatChr *chr);
s32 BtlStat_GetLevel5(BtlStatChr *chr);
s32 BtlStat_GetLevel6(BtlStatChr *chr);
f32 BtlStat_EvalCurve(s32 level, s32 row);
s32 BtlStat_GetKiChargeBonus(BtlStatChr *chr);
s32 BtlStat_GetKiRegenBonus(BtlStatChr *chr);
s32 BtlStat_GetKiRecoverBonus(BtlStatChr *chr);
s32 BtlStat_GetBlastGainBonus(BtlStatChr *chr);
f32 BtlStat_GetMeleeDamageScale(BtlStatChr *chr);
f32 BtlStat_GetGuardKiCostScale(BtlStatChr *chr);
f32 BtlStat_GetKiBlastDamageScale(BtlStatChr *chr);
f32 BtlStat_GetScale7(BtlStatChr *chr);
f32 BtlStat_GetSpeedScale(BtlStatChr *chr);
f32 BtlStat_GetBlast2DamageScale(BtlStatChr *chr);
f32 BtlStat_GetUltimateDamageScale(BtlStatChr *chr);
f32 BtlStat_GetMaxPowerChargeScale(BtlStatChr *chr);
f32 BtlStat_GetMaxPowerExtraTime(BtlStatChr *chr);


void BtlAnim_ApplyTableFlags(void *handle, s32 anim);
void BtlAnim_HideModelNodes(void *handle, s32 model);
void BtlAnim_HideModelNode10(void *handle, s32 model);
void BtlAnim_Play(BtlStatChr *chr, s32 anim, f32 blend);
void BtlAnim_PlayKeep(BtlStatChr *chr, s32 anim, f32 blend);
void BtlAnim_SubToMain(BtlStatChr *chr);
void BtlAnim_Request(BtlStatChr *chr, s32 anim, f32 blend);
void BtlAnim_RequestKeep(BtlStatChr *chr, s32 anim, f32 blend);
void BtlAnim_RequestSubToMain(BtlStatChr *chr);
void BtlAnim_SetBlend(BtlStatChr *chr, f32 blend);
void BtlAnim_SetNoBlend(BtlStatChr *chr);
void BtlAnim_FlushRequest(BtlStatChr *chr);
void BtlAnim_FlushRequestKeep(BtlStatChr *chr);
void BtlAnim_FlushSubToMain(BtlStatChr *chr);
void BtlAnim_ApplyBlend(BtlStatChr *chr);
void BtlAnim_PlaySub(BtlStatChr *chr, s32 anim);
void BtlAnim_SetUnkC8C(BtlStatChr *chr, f32 v);
void BtlAnim_SetStep(BtlStatChr *chr, f32 step);
void BtlAnim_SetDuration(BtlStatChr *chr, f32 seconds);
void BtlAnim_SetObjRate(BtlStatChr *chr, f32 rate);
void BtlAnim_SetRate(BtlStatChr *chr, f32 rate);
void BtlAnim_JumpToEnd(BtlStatChr *chr);
void BtlAnim_EnableHandle(BtlStatChr *chr);
s32 BtlAnim_GetId(BtlStatChr *chr);
s32 BtlAnim_GetNextId(BtlStatChr *chr);
s32 BtlAnim_GetPrevId(BtlStatChr *chr);
u32 BtlAnim_GetFlags(u32 anim);
f32 BtlAnim_GetFrame(BtlStatChr *chr);
f32 BtlAnim_GetProgress(BtlStatChr *chr);
f32 BtlAnim_GetLength(BtlStatChr *chr);
f32 BtlAnim_GetStep(BtlStatChr *chr);
f32 BtlAnim_GetObjRate(BtlStatChr *chr);
s32 BtlAnim_TestAttr(BtlStatChr *chr, u64 mask);
s32 BtlAnim_Advance(BtlStatChr *chr, s32 flags);
s32 BtlAnim_AdvanceThen(BtlStatChr *chr, s32 next, f32 blend, s32 flags);
void BtlAnim_AdvanceLoop(BtlStatChr *chr, s32 flags);
s32 BtlAnim_PassedRatio(BtlStatChr *chr, f32 ratio);
s32 BtlAnim_PassedFrame(BtlStatChr *chr, f32 frame);
s32 BtlAnim_InRatioRange(BtlStatChr *chr, f32 lo, f32 hi);
s32 BtlAnim_InFrameRange(BtlStatChr *chr, f32 lo, f32 hi);
s32 BtlAnim_IsNew(BtlStatChr *chr);
s32 BtlAnim_WasNew(BtlStatChr *chr);
# 3 "/src/src/battle/btl_char_status.c" 2
# 23 "/src/src/battle/btl_char_status.c"
extern s32 BtlSkill_GetStatKind(BtlStatChr *chr, s32 slot);
extern s32 BtlAct_GetCurrent(BtlStatChr *chr);
extern s32 BtlAct_GetPrev(BtlStatChr *chr);
extern s32 BtlAct_IsTechniqueId(s32 action);
extern s32 BtlChar_TestPrevFlag(BtlStatChr *chr, s32 flag);
extern s32 BtlChar_TestFlag(BtlStatChr *chr, s32 flag);
extern BtlStatMember *BtlMember_GetActive(BtlStatChr *chr);
extern BtlStatGauge *BtlMember_GetActiveGauge(BtlStatChr *chr);
extern s32 BtlMember_HasAbility(BtlStatChr *chr, s32 ability);
extern s32 Battle_GetStage(void);
extern s32 BtlUtil_Clamp(s32 v, s32 lo, s32 hi);

extern f32 gBtlStatCurve[13][3];


void BtlStat_ClearSlotOn(BtlStatChr *chr, s32 slot, s32 kind) {
    s32 i = slot != 0;

    if (BtlSkill_GetStatKind(chr, slot) == kind) {
        chr->slotOn[i] = 0;
    }
}


void BtlStat_EndKind2(BtlStatChr *chr) {
    s32 i;

    for (i = 0; i < 4; i++) {
        chr->stat[i].untilA[0] = 0;
        chr->stat[i].untilA[1] = 0;
    }
    chr->kind2On = 0;
    BtlStat_ClearSlotOn(chr, 0, 2);
    BtlStat_ClearSlotOn(chr, 1, 2);
}


void BtlStat_EndKind3(BtlStatChr *chr) {
    s32 i;

    for (i = 0; i < 4; i++) {
        chr->stat[i].untilB[0] = 0;
        chr->stat[i].untilB[1] = 0;
    }
    chr->kind3On = 0;
    BtlStat_ClearSlotOn(chr, 0, 3);
    BtlStat_ClearSlotOn(chr, 1, 3);
}


void BtlStat_EndKind4(BtlStatChr *chr) {
    s32 i;

    for (i = 0; i < 4; i++) {
        chr->stat[i].untilC[0] = 0;
        chr->stat[i].untilC[1] = 0;
    }
    BtlStat_ClearSlotOn(chr, 0, 4);
    BtlStat_ClearSlotOn(chr, 1, 4);
}


void BtlStat_ClearPenalty(BtlStatChr *chr) {
    s32 i;

    for (i = 0; i < 4; i++) {
        chr->stat[i].penalty[0] = 0;
        chr->stat[i].penalty[1] = 0;
    }
}


void BtlStat_ClearFrameMods(BtlStatChr *chr) {
    s32 i;

    for (i = 4 - 1; i >= 0; i--) {
        chr->stat[i].frame = 0;
    }
}


void BtlStat_Reset(BtlStatChr *chr) {
    s32 i;
    s32 j;

    for (i = 0; i < 4; i++) {
        for (j = 0; j < 2; j++) {
            chr->stat[i].base[j] = 0;
            chr->stat[i].timed[j] = 0;
            chr->stat[i].untilA[j] = 0;
            chr->stat[i].untilB[j] = 0;
            chr->stat[i].untilC[j] = 0;
            chr->stat[i].penalty[j] = 0;
            chr->stat[i].timer[j] = 0;
        }
        chr->stat[i].frame = 0;
    }
}


void BtlStat_Update(BtlStatChr *chr) {
    s32 i;
    s32 j;

    for (i = 0; i < 4; i++) {
        for (j = 0; j < 2; j++) {
            chr->stat[i].timer[j]--;
            if (chr->stat[i].timer[j] <= 0) {
                chr->stat[i].timer[j] = 0;
                chr->stat[i].timed[j] = 0;
                BtlStat_ClearSlotOn(chr, j, 1);
            }
        }
    }
    if (!BtlAct_IsTechniqueId(BtlAct_GetCurrent(chr)) && BtlAct_IsTechniqueId(BtlAct_GetPrev(chr)) && !BtlChar_TestPrevFlag(chr, 0xA4)) {
        BtlStat_EndKind2(chr);
    }
}


void BtlStat_SetBase(BtlStatChr *chr, s32 stat, s32 slot, s32 val, s32 add) {
    if (add) {
        chr->stat[stat].base[slot] += val;
    } else {
        chr->stat[stat].base[slot] = val;
    }
}


void BtlStat_SetFrameMod(BtlStatChr *chr, s32 stat, s32 val, s32 add) {
    if (add) {
        chr->stat[stat].frame += val;
    } else {
        chr->stat[stat].frame = val;
    }
}


void BtlStat_SetTimed(BtlStatChr *chr, s32 stat, s32 slot, s32 val, s32 add, s32 time) {
    if (add) {
        chr->stat[stat].timed[slot] += val;
    } else {
        chr->stat[stat].timed[slot] = val;
    }
    chr->stat[stat].timer[slot] = time;
}


void BtlStat_SetKind2(BtlStatChr *chr, s32 stat, s32 slot, s32 val, s32 add) {
    if (add) {
        chr->stat[stat].untilA[slot] += val;
    } else {
        chr->stat[stat].untilA[slot] = val;
    }
}


void BtlStat_SetKind3(BtlStatChr *chr, s32 stat, s32 slot, s32 val, s32 add) {
    if (add) {
        chr->stat[stat].untilB[slot] += val;
    } else {
        chr->stat[stat].untilB[slot] = val;
    }
}


void BtlStat_SetKind4(BtlStatChr *chr, s32 stat, s32 slot, s32 val, s32 add) {
    if (add) {
        chr->stat[stat].untilC[slot] += val;
    } else {
        chr->stat[stat].untilC[slot] = val;
    }
}


void BtlStat_SetPenalty(BtlStatChr *chr, s32 stat, s32 slot, s32 val) {
    chr->stat[stat].penalty[slot] = val;
}


s32 BtlStat_GetMod(BtlStatChr *chr, s32 stat) {
    BtlStatMod * __ptr32 __uptr m;
    s32 i;
    s32 sum;
    s32 lost;

    m = &chr->stat[stat];
    sum = 0;
    for (i = 0; i < 2; i++) {
        sum += m->base[i];
        sum += m->timed[i];
        sum += m->untilA[i];
        sum += m->untilB[i];
        sum += m->untilC[i];
    }
    if (!BtlChar_TestFlag(chr, 6)) {
        for (i = 0; i < 2; i++) {
            sum += m->penalty[i];
        }
    }
    sum += m->frame;
    lost = (BtlMember_GetActiveGauge(chr)->healthMax - BtlMember_GetActiveGauge(chr)->health) / 10000 * 3;
    switch (stat) {
        case 0:
            if (BtlMember_HasAbility(chr, 0x58)) {
                sum += lost;
            }
            break;
        case 1:
            if (BtlMember_HasAbility(chr, 0x71)) {
                sum += lost;
            }
            break;
        case 2:
            if (BtlMember_HasAbility(chr, 0x72)) {
                sum += lost;
            }
            break;
        case 3:
            if (BtlMember_HasAbility(chr, 0x73)) {
                sum += lost;
            }
            break;
    }
    switch (Battle_GetStage()) {
        case 2:
        case 3:
            if (BtlMember_HasAbility(chr, 0x59)) {
                sum += 15;
            }
            break;
        case 7:
        case 8:
        case 13:
        case 16:
        case 18:
        case 34:
            if (BtlMember_HasAbility(chr, 0x5B)) {
                sum += 10;
            }
            break;
        default:
            if (BtlMember_HasAbility(chr, 0x5A)) {
                sum += 5;
            }
            break;
    }
    return BtlUtil_Clamp(sum, -20, 20);
}


s32 BtlStat_GetLevel0(BtlStatChr *chr) {
    s32 bonus = BtlMember_GetActive(chr)->bonus[0];

    return ({ __auto_type __r2l1 = (bonus + BtlStat_GetMod(chr, 2)); BtlUtil_Clamp(__r2l1, -20, 80); });
}


s32 BtlStat_GetLevel1(BtlStatChr *chr) {
    s32 bonus = BtlMember_GetActive(chr)->bonus[1];

    return ({ __auto_type __r2l2 = (bonus + BtlStat_GetMod(chr, 0)); BtlUtil_Clamp(__r2l2, -20, 80); });
}


s32 BtlStat_GetLevel2(BtlStatChr *chr) {
    s32 bonus = BtlMember_GetActive(chr)->bonus[2];

    return ({ __auto_type __r2l3 = (bonus + BtlStat_GetMod(chr, 1)); BtlUtil_Clamp(__r2l3, -20, 80); });
}


s32 BtlStat_GetLevel3(BtlStatChr *chr) {
    s32 bonus = BtlMember_GetActive(chr)->bonus[3];

    return ({ __auto_type __r2l4 = (bonus + BtlStat_GetMod(chr, 2)); BtlUtil_Clamp(__r2l4, -20, 80); });
}


s32 BtlStat_GetLevel4(BtlStatChr *chr) {
    s32 bonus = BtlMember_GetActive(chr)->bonus[4];

    return ({ __auto_type __r2l5 = (bonus + BtlStat_GetMod(chr, 3)); BtlUtil_Clamp(__r2l5, -20, 80); });
}


s32 BtlStat_GetLevel5(BtlStatChr *chr) {
    s32 bonus = BtlMember_GetActive(chr)->bonus[5];

    return ({ __auto_type __r2l6 = (bonus + BtlStat_GetMod(chr, 3)); BtlUtil_Clamp(__r2l6, -20, 80); });
}


s32 BtlStat_GetLevel6(BtlStatChr *chr) {
    s32 bonus = BtlMember_GetActive(chr)->bonus[6];

    return ({ __auto_type __r2l7 = (bonus + BtlStat_GetMod(chr, 3)); BtlUtil_Clamp(__r2l7, -20, 80); });
}


f32 BtlStat_EvalCurve(s32 level, s32 row) {
    if (level >= 0) {
        return (gBtlStatCurve[row][0] - gBtlStatCurve[row][1]) * ((f32)level / 0xa00000p-17f) +
               gBtlStatCurve[row][1];
    }
    return (gBtlStatCurve[row][2] - gBtlStatCurve[row][1]) * ((f32)level / (-0xa00000p-19f)) +
           gBtlStatCurve[row][1];
}


s32 BtlStat_GetKiChargeBonus(BtlStatChr *chr) {
    return ({ __auto_type __r2l8 = (BtlStat_GetLevel0(chr)); BtlStat_EvalCurve(__r2l8, 0); }) / 0xf00000p-19f;
}


s32 BtlStat_GetKiRegenBonus(BtlStatChr *chr) {
    return ({ __auto_type __r2l9 = (BtlStat_GetLevel0(chr)); BtlStat_EvalCurve(__r2l9, 1); }) / 0xf00000p-19f;
}


s32 BtlStat_GetKiRecoverBonus(BtlStatChr *chr) {
    return ({ __auto_type __r2l10 = (BtlStat_GetLevel0(chr)); BtlStat_EvalCurve(__r2l10, 2); }) / 0xf00000p-19f;
}


s32 BtlStat_GetBlastGainBonus(BtlStatChr *chr) {
    return ({ __auto_type __r2l11 = (BtlStat_GetLevel4(chr)); BtlStat_EvalCurve(__r2l11, 3); }) / 0xf00000p-19f;
}


f32 BtlStat_GetMeleeDamageScale(BtlStatChr *chr) {
    return ({ __auto_type __r2l12 = (BtlStat_GetLevel1(chr)); BtlStat_EvalCurve(__r2l12, 4); });
}


f32 BtlStat_GetGuardKiCostScale(BtlStatChr *chr) {
    return ({ __auto_type __r2l13 = (BtlStat_GetLevel1(chr)); BtlStat_EvalCurve(__r2l13, 5); });
}


f32 BtlStat_GetKiBlastDamageScale(BtlStatChr *chr) {
    return ({ __auto_type __r2l14 = (BtlStat_GetLevel1(chr)); BtlStat_EvalCurve(__r2l14, 6); });
}


f32 BtlStat_GetScale7(BtlStatChr *chr) {
    return ({ __auto_type __r2l15 = (BtlStat_GetLevel2(chr)); BtlStat_EvalCurve(__r2l15, 7); });
}


f32 BtlStat_GetSpeedScale(BtlStatChr *chr) {
    return ({ __auto_type __r2l16 = (BtlStat_GetLevel3(chr)); BtlStat_EvalCurve(__r2l16, 8); });
}


f32 BtlStat_GetBlast2DamageScale(BtlStatChr *chr) {
    return ({ __auto_type __r2l17 = (BtlStat_GetLevel5(chr)); BtlStat_EvalCurve(__r2l17, 9); });
}


f32 BtlStat_GetUltimateDamageScale(BtlStatChr *chr) {
    return ({ __auto_type __r2l18 = (BtlStat_GetLevel6(chr)); BtlStat_EvalCurve(__r2l18, 10); });
}


f32 BtlStat_GetMaxPowerChargeScale(BtlStatChr *chr) {
    return ({ __auto_type __r2l19 = (BtlStat_GetLevel0(chr)); BtlStat_EvalCurve(__r2l19, 11); });
}


f32 BtlStat_GetMaxPowerExtraTime(BtlStatChr *chr) {
    return ({ __auto_type __r2l20 = (BtlStat_GetLevel0(chr)); BtlStat_EvalCurve(__r2l20, 12); });
}
