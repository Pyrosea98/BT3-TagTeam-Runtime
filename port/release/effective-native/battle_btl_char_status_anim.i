# 1 "/tmp/bt3-regresiones-010510/src/battle/btl_char_status_anim.c"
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
# 1 "/tmp/bt3-regresiones-010510/src/battle/btl_char_status_anim.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/tmp/bt3-regresiones-010510/src/battle/btl_char_status_anim.c" 2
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
# 3 "/tmp/bt3-regresiones-010510/src/battle/btl_char_status_anim.c" 2
# 20 "/tmp/bt3-regresiones-010510/src/battle/btl_char_status_anim.c"
extern BtlStatObj *BtlChar_GetObj(BtlStatChr *chr);
extern s32 BtlChar_TestFlag(BtlStatChr *chr, s32 flag);
extern void BtlChar_SetFlag(BtlStatChr *chr, s32 flag);
extern void BtlChar_SetHeldFlag(BtlStatChr *chr, s32 flag);
extern void BtlChar_ClearFlag(BtlStatChr *chr, s32 flag);
extern s32 BtlChar_TestPrevFlag(BtlStatChr *chr, s32 flag);
extern void BtlChar_ClearFlagRange(BtlStatChr *chr, s32 first, s32 last);
extern BtlStatObj *BtlOpp_GetObj(BtlStatChr *chr);
extern BtlStatChr *BtlChar_Get(s32 actor);
extern s32 BtlCharApi_IsInRushSequence(s32 objId);
extern void BtlObj_SetSubState(BtlStatObj *obj, s32 state, s32 arg);
extern void BtlObjAnim_StartBlend(BtlStatObj *obj, f32 blend);
extern void BtlObjAnim_ZeroRootAxes(void *handle, s32 a, s32 b, s32 c);
extern void BtlObjAnim_RebaseRoot(void *handle);
extern void BtlObjAnim_ClearNodeRot(void *handle, s32 node);
extern void BtlObjAnim_Play(BtlStatObj *obj, s32 layer, s32 anim, s32 reset);
extern void BtlObjAnim_PlayFrom(BtlStatObj *obj, BtlStatObj *other, s32 anim, s32 arg);
extern void BtlObjAnim_PromoteLayer(BtlStatObj *obj);
extern s32 BtlObjAnim_TestEvent(BtlStatObj *obj, u64 mask);
extern void BtlObj_SetEyeFrame(BtlStatObj *obj, s32 state);
extern s32 BtlObj_GetMouthMode(BtlStatObj *obj);

extern BtlStatRoster * __ptr32 __uptr gBtlChars;


void BtlAnim_ApplyTableFlags(void *handle, s32 anim) {
    if (handle != 0) {
        do {
            if (BtlAnim_GetFlags(anim) & 0x40000000) {
                BtlObjAnim_ZeroRootAxes(handle, 1, 1, 1);
            } else if (BtlAnim_GetFlags(anim) & 0x80000000) {
                BtlObjAnim_RebaseRoot(handle);
                if (BtlAnim_GetFlags(anim) & 0x00000002) {
                    BtlObjAnim_ZeroRootAxes(handle, 1, 0, 0);
                }
            }
        } while (0);
    }
}


void BtlAnim_HideModelNodes(void *handle, s32 model) {
    if (handle != 0) {
        do {
            switch (model) {
                case 0x98:
                    BtlObjAnim_ClearNodeRot(handle, 0x10);
                    BtlObjAnim_ClearNodeRot(handle, 0x11);
                    BtlObjAnim_ClearNodeRot(handle, 0x2E);
                    BtlObjAnim_ClearNodeRot(handle, 0x2F);
                    break;
                case 0x99:
                    BtlObjAnim_ClearNodeRot(handle, 0x11);
                    break;
                case 0x78:
                    BtlObjAnim_ClearNodeRot(handle, 0x11);
                    BtlObjAnim_ClearNodeRot(handle, 0x2E);
                    BtlObjAnim_ClearNodeRot(handle, 0x23);
                    BtlObjAnim_ClearNodeRot(handle, 0x15);
                    break;
            }
        } while (0);
    }
}


void BtlAnim_HideModelNode10(void *handle, s32 model) {
    if (handle != 0) {
        do {
            if (model == 0x78) {
                BtlObjAnim_ClearNodeRot(handle, 0x10);
            }
        } while (0);
    }
}


void BtlAnim_Play(BtlStatChr *chr, s32 anim, f32 blend) {
 {extern int DFKeep(int,int,int,int);extern int DFArmed(void);if(DFArmed()&&DFKeep(*(s32 * __ptr32 __uptr )chr,BtlAnim_GetId(chr),anim,(int)BtlAnim_GetFrame(chr))){BtlAnimObj * __ptr32 __uptr frozen=&BtlChar_GetObj(chr)->anim;if(frozen->frame<1.f&&frozen->length>1.f)frozen->frame=frozen->length-1.f;BtlAnim_SetObjRate(chr,0.f);return;}}
    BtlAnimIds * __ptr32 __uptr ids = &chr->anim;
    BtlStatObj * __ptr32 __uptr obj = BtlChar_GetObj(chr);
    s32 n;


    {extern int Port_StoryMotionDonor(int);int donor=Port_StoryMotionDonor(*(s32* __ptr32 __uptr )chr);
     if(donor>=0&&anim>=0x149&&anim<0x16B){
      ({ __auto_type __r2l1 = (anim); __auto_type __r2l2 = (BtlChar_GetObj(BtlChar_Get(donor))); __auto_type __r2l3 = (obj); BtlObjAnim_PlayFrom(__r2l3, __r2l2, __r2l1, 0); });
      if(BtlAnim_GetFlags(anim)&0x20000000)BtlAnim_HideModelNode10(obj->anim.handle,obj->model);
      goto story_motion_started;
     }}

    if (BtlAnim_GetFlags(anim) & 0x20000000) {
        s32 arg = 0;
        BtlStatObj * __ptr32 __uptr obj2;

        if (BtlCharApi_IsInRushSequence(chr->objId)) {
            arg = chr->unkEE4;
        }
        obj2 = BtlChar_GetObj(chr);

        {
            extern s32 Port_SequencePartner(s32);
            s32 partner = Port_SequencePartner(*(s32 * __ptr32 __uptr )chr);


            BtlStatObj * __ptr32 __uptr donor = partner >= 0
                ? BtlChar_GetObj(BtlChar_Get(partner)) : BtlOpp_GetObj(chr);
            BtlObjAnim_PlayFrom(obj2, donor, anim, arg);
        }



        BtlAnim_HideModelNode10(obj->anim.handle, obj->model);
    } else {
        BtlObjAnim_Play(obj, 0, anim, 1);
    }

story_motion_started:

    obj->flags &= ~0x20;
    obj->flags &= ~0x40;
    n = BtlObj_GetMouthMode(obj);
    if (n < 13) {
        if (n >= 9) {
            BtlObj_SetSubState(obj, 0, 0);
        }
    }
    BtlObj_SetEyeFrame(obj, 9);
    BtlChar_ClearFlag(chr, 0x30);
    BtlAnim_ApplyTableFlags(obj->anim.handle, anim);
    BtlAnim_HideModelNodes(obj->anim.handle, obj->model);
    BtlChar_ClearFlagRange(chr, 0x2D, 0x31);
    BtlChar_SetFlag(chr, 0x2B);
    ids->next = -1;
    ids->cur = anim;
    chr->stall = 0;
    if (blend > 0x0p0f) {
        BtlAnim_SetBlend(chr, blend);
        BtlAnim_ApplyBlend(chr);
    }
}


void BtlAnim_PlayKeep(BtlStatChr *chr, s32 anim, f32 blend) {
 {extern int DFKeep(int,int,int,int);extern int DFArmed(void);if(DFArmed()&&DFKeep(*(s32 * __ptr32 __uptr )chr,BtlAnim_GetId(chr),anim,(int)BtlAnim_GetFrame(chr))){BtlAnimObj * __ptr32 __uptr frozen=&BtlChar_GetObj(chr)->anim;if(frozen->frame<1.f&&frozen->length>1.f)frozen->frame=frozen->length-1.f;BtlAnim_SetObjRate(chr,0.f);return;}}
    BtlStatObj * __ptr32 __uptr obj = BtlChar_GetObj(chr);
    BtlAnimIds * __ptr32 __uptr ids = &chr->anim;

    BtlObjAnim_Play(obj, 0, anim, 0);
    BtlAnim_ApplyTableFlags(obj->anim.handle, anim);
    BtlAnim_HideModelNodes(obj->anim.handle, obj->model);
    BtlChar_ClearFlagRange(chr, 0x2D, 0x31);
    BtlChar_SetFlag(chr, 0x2C);
    ids->cur = anim;
    ids->next = -1;
    if (blend > 0x0p0f) {
        BtlAnim_SetBlend(chr, blend);
        BtlAnim_ApplyBlend(chr);
    }
}


void BtlAnim_SubToMain(BtlStatChr *chr) {
    BtlStatObj * __ptr32 __uptr obj = BtlChar_GetObj(chr);
    BtlAnimIds * __ptr32 __uptr ids = &chr->anim;

    BtlObjAnim_PromoteLayer(obj);
    ids->cur = ids->sub;
    obj->flags &= ~0x20;
    obj->flags &= ~0x40;
    BtlChar_ClearFlagRange(chr, 0x2D, 0x31);
    BtlChar_SetFlag(chr, 0x2B);
    chr->stall = 0;
}


void BtlAnim_Request(BtlStatChr *chr, s32 anim, f32 blend) {
    BtlChar_SetHeldFlag(chr, 0x2D);
    chr->anim.next = anim;
    BtlAnim_SetBlend(chr, blend);
}


void BtlAnim_RequestKeep(BtlStatChr *chr, s32 anim, f32 blend) {
    BtlChar_SetHeldFlag(chr, 0x2E);
    chr->anim.next = anim;
    BtlAnim_SetBlend(chr, blend);
}


void BtlAnim_RequestSubToMain(BtlStatChr *chr) {
    BtlChar_SetHeldFlag(chr, 0x2F);
}


void BtlAnim_SetBlend(BtlStatChr *chr, f32 blend) {
    BtlChar_SetHeldFlag(chr, 0x32);
    chr->blendTime = blend;
}


void BtlAnim_SetNoBlend(BtlStatChr *chr) {
    BtlAnim_SetBlend(chr, 0x0p0f);
}


void BtlAnim_FlushRequest(BtlStatChr *chr) {
    if (BtlChar_TestFlag(chr, 0x2D)) {
        BtlAnim_Play(chr, chr->anim.next, chr->blendTime);
    }
}


void BtlAnim_FlushRequestKeep(BtlStatChr *chr) {
    if (BtlChar_TestFlag(chr, 0x2E)) {
        BtlAnim_PlayKeep(chr, chr->anim.next, chr->blendTime);
    }
}


void BtlAnim_FlushSubToMain(BtlStatChr *chr) {
    if (BtlChar_TestFlag(chr, 0x2F)) {
        if (chr->anim.sub >= 0) {
            BtlAnim_SubToMain(chr);
        }
    }
}


void BtlAnim_ApplyBlend(BtlStatChr *chr) {
    BtlStatObj * __ptr32 __uptr obj = BtlChar_GetObj(chr);

    if (BtlChar_TestFlag(chr, 0x37)) {
        BtlObjAnim_StartBlend(obj, 0x0p0f);
        BtlChar_ClearFlag(chr, 0x32);
        chr->blendTime = 0x0p0f;
    } else if (BtlChar_TestFlag(chr, 0x32)) {
        BtlAnimObj * __ptr32 __uptr a;

        BtlObjAnim_StartBlend(obj, chr->blendTime);
        a = &obj->anim;
        BtlChar_ClearFlag(chr, 0x32);
        chr->blendTime = 0x0p0f;
        a->blend -= a->blendStep;
        if (a->blend < 0x0p0f) {
            a->blend = 0x0p0f;
        }
    }
}


void BtlAnim_PlaySub(BtlStatChr *chr, s32 anim) {
    if (chr->anim.sub != anim) {
        BtlAnimIds * __ptr32 __uptr ids = &chr->anim;
        BtlStatObj * __ptr32 __uptr obj = BtlChar_GetObj(chr);

        BtlObjAnim_Play(obj, 1, anim, 0);
        BtlAnim_ApplyTableFlags(obj->anim.subHandle, anim);
        BtlAnim_HideModelNodes(obj->anim.subHandle, obj->model);
        ids->sub = anim;
    }
}


void BtlAnim_SetUnkC8C(BtlStatChr *chr, f32 v) {
    BtlChar_GetObj(chr)->anim.unk14C = v;
}


void BtlAnim_SetStep(BtlStatChr *chr, f32 step) {
    BtlChar_GetObj(chr)->anim.step = step;
}


void BtlAnim_SetDuration(BtlStatChr *chr, f32 seconds) {
    BtlAnimObj * __ptr32 __uptr a = &BtlChar_GetObj(chr)->anim;

    if (seconds < 0x888888p-28f) {
        a->step = a->length;
    } else {
        a->step = a->length / (seconds * 0xf00000p-19f);
    }
}


void BtlAnim_SetObjRate(BtlStatChr *chr, f32 rate) {
    BtlChar_GetObj(chr)->anim.rate = rate;
}


void BtlAnim_SetRate(BtlStatChr *chr, f32 rate) {
    chr->animRate = rate;
}


void BtlAnim_JumpToEnd(BtlStatChr *chr) {
    BtlAnimObj * __ptr32 __uptr a = &BtlChar_GetObj(chr)->anim;

    a->blend = 0x0p0f;
    BtlChar_ClearFlag(chr, 0x34);
    BtlChar_SetHeldFlag(chr, 0x31);
    a->prevFrame = a->frame = a->length;
}


void BtlAnim_EnableHandle(BtlStatChr *chr) {
    if (!BtlChar_GetObj(chr)->anim.handle) return;
    ({ __auto_type __r2l4 = (BtlChar_GetObj(chr)->anim.handle); BtlObjAnim_ZeroRootAxes(__r2l4, 1, 1, 1); });
}


s32 BtlAnim_GetId(BtlStatChr *chr) {
    return chr->anim.cur;
}


s32 BtlAnim_GetNextId(BtlStatChr *chr) {
    return chr->anim.next;
}


s32 BtlAnim_GetPrevId(BtlStatChr *chr) {
    return chr->anim.prev;
}


u32 BtlAnim_GetFlags(u32 anim) {
    BtlStatRoster * __ptr32 __uptr roster = gBtlChars;
    u32 * __ptr32 __uptr tbl;

    if (roster == 0) {
        return 0;
    }
    tbl = roster->animFlags;
    if (tbl == 0) {
        return 0;
    }
    if (anim >= 0x19E) {
        return 0;
    }
    return tbl[anim];
}


f32 BtlAnim_GetFrame(BtlStatChr *chr) {
    return BtlChar_GetObj(chr)->anim.frame;
}


f32 BtlAnim_GetProgress(BtlStatChr *chr) {
    BtlAnimObj * __ptr32 __uptr a = &BtlChar_GetObj(chr)->anim;

    return a->frame / a->length;
}


f32 BtlAnim_GetLength(BtlStatChr *chr) {
    return BtlChar_GetObj(chr)->anim.length;
}


f32 BtlAnim_GetStep(BtlStatChr *chr) {
    return BtlChar_GetObj(chr)->anim.step;
}


f32 BtlAnim_GetObjRate(BtlStatChr *chr) {
    return BtlChar_GetObj(chr)->anim.rate;
}


s32 BtlAnim_TestAttr(BtlStatChr *chr, u64 mask) {
    BtlChar_GetObj(chr);
    if (chr->prevStall > 0) {
        return 0;
    }
    return ({ __auto_type __r2l5 = (mask); __auto_type __r2l6 = (BtlChar_GetObj(chr)); BtlObjAnim_TestEvent(__r2l6, __r2l5); });
}


s32 BtlAnim_Advance(BtlStatChr *chr, s32 flags) {
    s32 done = 0;
    BtlAnimObj * __ptr32 __uptr a = &BtlChar_GetObj(chr)->anim;

    a->blend -= a->blendStep;
    if (a->blend < 0x0p0f) {
        a->blend = 0x0p0f;
        BtlChar_ClearFlag(chr, 0x34);
    } else {
        BtlChar_SetHeldFlag(chr, 0x34);
    }
    a->prevFrame = a->frame;
    if (!(flags & 1) || a->blend == 0x0p0f) {
        a->frame += a->step;
        if (a->frame >= a->length - 0xccccccp-27f) {
            BtlChar_SetHeldFlag(chr, 0x31);
            done = 1;
            a->frame = a->length;
        }
    }
    chr->prevStall = chr->stall;
    if (a->prevFrame == a->frame) {
        chr->stall++;
    } else {
        chr->stall = 0;
    }
    return done;
}


s32 BtlAnim_AdvanceThen(BtlStatChr *chr, s32 next, f32 blend, s32 flags) {
    s32 done = BtlAnim_Advance(chr, flags);

    if (done) {
        BtlAnim_Request(chr, next, blend);
    }
    return done;
}


void BtlAnim_AdvanceLoop(BtlStatChr *chr, s32 flags) {
    BtlAnimObj * __ptr32 __uptr a = &BtlChar_GetObj(chr)->anim;

    a->blend -= a->blendStep;
    if (a->blend < 0x0p0f) {
        a->blend = 0x0p0f;
        BtlChar_ClearFlag(chr, 0x34);
    } else {
        BtlChar_SetHeldFlag(chr, 0x34);
    }
    a->prevFrame = a->frame;
    if (!(flags & 1) || a->blend == 0x0p0f) {
        a->frame += a->step;
        if (a->frame >= a->length - 0xccccccp-27f) {
            a->frame = 0x0p0f;
        }
    }
    chr->prevStall = chr->stall;
    if (a->prevFrame == a->frame) {
        chr->stall++;
    } else {
        chr->stall = 0;
    }
}


s32 BtlAnim_PassedRatio(BtlStatChr *chr, f32 ratio) {
    BtlAnimObj * __ptr32 __uptr a = &BtlChar_GetObj(chr)->anim;
    f32 t = a->length * ratio;

    if (a->frame >= a->prevFrame) {
        if (a->prevFrame <= t && t < a->frame) {
            return 1;
        }
    } else {
        if (a->prevFrame <= t || t < a->frame) {
            return 1;
        }
    }
    return 0;
}


s32 BtlAnim_PassedFrame(BtlStatChr *chr, f32 frame) {
    BtlAnimObj * __ptr32 __uptr a = &BtlChar_GetObj(chr)->anim;

    if (a->frame >= a->prevFrame) {
        if (a->prevFrame <= frame && frame < a->frame) {
            return 1;
        }
    } else {
        if (a->prevFrame <= frame || frame < a->frame) {
            return 1;
        }
    }
    return 0;
}


s32 BtlAnim_InRatioRange(BtlStatChr *chr, f32 lo, f32 hi) {
    f32 len = BtlChar_GetObj(chr)->anim.length;

    return BtlAnim_InFrameRange(chr, len * lo, len * hi);
}


s32 BtlAnim_InFrameRange(BtlStatChr *chr, f32 lo, f32 hi) {
    BtlAnimObj * __ptr32 __uptr a = &BtlChar_GetObj(chr)->anim;

    if (a->frame >= a->prevFrame) {
        if (a->prevFrame <= hi && lo <= a->frame) {
            return 1;
        }
    } else {
        if (a->prevFrame <= hi || lo <= a->frame) {
            return 1;
        }
    }
    return 0;
}


s32 BtlAnim_IsNew(BtlStatChr *chr) {
    return BtlChar_TestFlag(chr, 0x2B) != 0;
}


s32 BtlAnim_WasNew(BtlStatChr *chr) {
    return BtlChar_TestPrevFlag(chr, 0x2B) != 0;
}
