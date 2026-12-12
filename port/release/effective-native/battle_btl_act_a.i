extern int PortStages_GrandTournamentIsland(void);
# 1 "/src/src/battle/btl_act_a.c"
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
# 1 "/src/src/battle/btl_act_a.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/battle/btl_act_a.c" 2
# 1 "include/battle/btl_act_a.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/btl_act_a.h" 2
# 1 "include/sys/math3d.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/math3d.h" 2



typedef struct Vec4 {
               float x;
               float y;
               float z;
               float w;
} Vec4;


typedef struct Quat {
               float x;
               float y;
               float z;
               float w;
} Quat;



typedef struct Mtx44 {
               float m[4][4];
} Mtx44;

void Vec3_Hermite(Vec4 *out, Vec4 *p0, Vec4 *p1, Vec4 *t0, Vec4 *t1, float t);
void Quat_SetIdentity(Quat *q);
void Quat_FromAxisAngle(Quat *out, float x, float y, float z, float angle);
void Quat_FromVectors(Quat *out, Vec4 *from, Vec4 *to, float t);
float Quat_LengthSq(Quat *q);
float Quat_Length(Quat *q);
void Quat_SlerpIdentity(Quat *out, Quat *q, float t);
float Quat_GetAngle(Quat *q);
void Quat_Conjugate(Quat *out, Quat *q);
void Quat_Inverse(Quat *out, Quat *q);
void Quat_Mul(Quat *out, Quat *a, Quat *b);
void Quat_Slerp(Quat *out, Quat *a, Quat *b, float t);
void Quat_ConjugateBy(Quat *out, Quat *q, Quat *r);
void Quat_LimitAngle(Quat *out, Quat *q, float maxAngle);
void Quat_Normalize(Quat *out, Quat *q);
u64 Quat_Pack(Quat *q);
void Quat_Unpack(Quat *out, u64 packed);
void Quat_ToMtx(Mtx44 *out, Quat *q);
void Quat_FromEuler(Quat *out, Vec4 *angles);
void Mtx_ToEuler(Vec4 *out, Mtx44 *m);
void Quat_ToEuler(Vec4 *out, Quat *q);
void Quat_FromMtx(Quat *out, Mtx44 *m);
# 6 "include/battle/btl_act_a.h" 2







typedef struct BtlActAPose {
               Vec4 pos;
               Vec4 rot;
               u8 unk20[0x80 - 0x20];
               Vec4 dir;
               f32 pitch;
               f32 yaw;
               f32 speed;
               f32 vspeed;
} BtlActAPose;


typedef struct BtlActAAttack {
               s32 flags;
               s16 motion;
               s16 motion2;
               s8 parts;
               u8 unk9;
               s8 cut;
               s8 follow[2];
               u8 padD[3];
               f32 unk10;
               f32 cancelAt;
               f32 unk18;
               f32 unk1C;
               s32 chained;
} BtlActAAttack;


typedef struct BtlActAObj {
                u8 unk0[0xBDC];
                f32 unkBDC;
                u8 unkBE0[0xCAC - 0xBE0];
                s8 unkCAC;
                s8 unkCAD;
} BtlActAObj;


typedef struct BtlActAChr {
                 s32 player;
                 s32 pad;
                 s32 side;
                 s32 objId;
                 u8 unk10[0x3D0 - 0x10];
                 s32 work[6];
                 f32 workF[14];
                 u8 unk420[0x4A8 - 0x420];
                 f32 camSide;
                 u8 unk4AC[0x964 - 0x4AC];
                 s32 actionFrame;
                 u8 unk968[0xCF8 - 0x968];
                 BtlActAAttack attack;
                 u8 unkD1C[0xD60 - 0xD1C];
                 s32 unkD60;
                 s32 unkD64;
                 s32 unkD68;
                 s32 unkD6C;
                 s32 unkD70;
                 s32 unkD74;
                 f32 unkD78;
                 f32 unkD7C;
                 s32 unkD80;
                 s32 unkD84;
                 s32 unkD88;
                 s32 unkD8C;
                 s32 attackId;
                 u8 unkD94[0x1354 - 0xD94];
                 s32 unk1354;
                 u8 unk1358[0x1600 - 0x1358];
} BtlActAChr;

s32 BtlAct_WaitHandler(BtlActAChr *chr, s32 phase);
f32 BtlAct_GetChargeRate(BtlActAChr *chr);
s32 BtlAct_StepCharge(BtlActAChr *chr);
void BtlAct_SetChargeFromAnim(BtlActAChr *chr);
void BtlAct_SetChargeAnimDuration(BtlActAChr *chr);
void BtlAct_SetChargeAnimStep(BtlActAChr *chr);
void BtlAct_CancelOnOppC9(BtlActAChr *chr, f32 after);
void BtlAct_PlayPickedVoice(BtlActAChr *chr);
s32 BtlAct_StartSub19B(BtlActAChr *chr);
void BtlAct_DecideAttackFollow(BtlActAChr *chr, BtlActAAttack *atk);
void BtlAct_RequestAttackEnd(BtlActAChr *chr, BtlActAAttack *atk);
s32 BtlAct_RushHandler(BtlActAChr *chr, s32 phase);
s32 BtlAct_RushAutoHandler(BtlActAChr *chr, s32 phase);
s32 BtlAct_RushRapidHandler(BtlActAChr *chr, s32 phase);
s32 BtlAct_SmashChargeHandler(BtlActAChr *chr, s32 phase);
s32 BtlAct_SmashFullHandler(BtlActAChr *chr, s32 phase);
s32 BtlAct_DashSmashHandler(BtlActAChr *chr, s32 phase);
s32 BtlAct_FlyingKickHandler(BtlActAChr *chr, s32 phase);
s32 BtlAct_LiftStrikeHandler(BtlActAChr *chr, s32 phase);
s32 BtlAct_SmashVanishHandler(BtlActAChr *chr, s32 phase);
s32 BtlAct_RushFinishHandler(BtlActAChr *chr, s32 phase);
# 3 "/src/src/battle/btl_act_a.c" 2
# 23 "/src/src/battle/btl_act_a.c"
extern f32 Port_floorf(f32 x);

extern s32 BtlAct_GetCurrent(BtlActAChr *chr);
extern f32 BtlAct_GetHeight(BtlActAChr *chr);
extern f32 BtlAct_GetHeightRatio(BtlActAChr *chr);
extern s32 BtlAct_GetPrev(BtlActAChr *chr);
extern s32 BtlAct_GetQueued(BtlActAChr *chr);
extern s32 BtlAct_HasQueued(BtlActAChr *chr);
extern void BtlAct_Request(BtlActAChr *chr, s32 id);
extern void BtlAct_SetQueue(BtlActAChr *chr, u32 slot, s32 id);
extern s32 BtlAct_TestAttackSkill(BtlActAChr *chr, s32 attack);
extern s32 BtlAct_TestPoweredSkill(BtlActAChr *chr, u32 mask);
extern s32 BtlAnim_Advance(BtlActAChr *chr, s32 flags);
extern void BtlAnim_AdvanceLoop(BtlActAChr *chr, s32 flags);

extern s32 BtlAnim_AdvanceThen(BtlActAChr *chr, s32 next, f32 blend, s32 flags);
extern f32 BtlAnim_GetFrame(BtlActAChr *chr);
extern s32 BtlAnim_GetId(BtlActAChr *chr);
extern f32 BtlAnim_GetLength(BtlActAChr *chr);
extern f32 BtlAnim_GetProgress(BtlActAChr *chr);
extern s32 BtlAnim_IsNew(BtlActAChr *chr);
extern void BtlAnim_Play(BtlActAChr *chr, s32 anim, f32 blend);
extern void BtlAnim_PlaySub(BtlActAChr *chr, s32 anim);
extern void BtlAnim_Request(BtlActAChr *chr, s32 anim, f32 blend);
extern void BtlAnim_SetDuration(BtlActAChr *chr, f32 seconds);
extern void BtlAnim_SetObjRate(BtlActAChr *chr, f32 rate);
extern void BtlAnim_SetStep(BtlActAChr *chr, f32 step);
extern void BtlChar_ClearFlag(BtlActAChr *chr, u32 n);
extern BtlActAObj *BtlChar_GetObj(BtlActAChr *chr);
extern BtlActAPose *BtlChar_GetPos(BtlActAChr *chr);
extern s32 BtlChar_IsFlagDropped(BtlActAChr *chr, u32 n);
extern void BtlChar_PlayVoice(BtlActAChr *chr, s32 kind);
extern void BtlChar_SetFlag(BtlActAChr *chr, u32 n);
extern void BtlChar_SetFxBit(BtlActAChr *chr, s32 n);
extern void BtlChar_SetHeldFlag(BtlActAChr *chr, u32 n);
extern void BtlChar_SetSmallVibration(BtlActAChr *chr, f32 seconds);
extern void BtlChar_SetVibration(BtlActAChr *chr, f32 power, f32 seconds);
extern void BtlCharSnd_PlayCommon(BtlActAChr *chr, s32 id);
extern s32 BtlChar_TestFlag(BtlActAChr *chr, u32 n);
extern s32 BtlChar_TestMemberUnk70(BtlActAChr *chr);
extern void BtlChar_ToggleHeldFlag(BtlActAChr *chr, u32 n);
extern void BtlColl_AddActionBit(BtlActAChr *chr, s32 action);
extern s32 BtlInput_TestAction(BtlActAChr *chr, s32 id, s32 want);
extern s32 BtlMember_SpendKi(BtlActAChr *chr, s32 amount, s32 force);
extern void BtlMove_Advance(BtlActAChr *chr, f32 speed, f32 accel);
extern void BtlMove_ApplyGravity(BtlActAChr *chr);
extern void BtlMove_BeginRiseToOpponent(BtlActAChr *chr);
extern void BtlMove_BrakeVertical(BtlActAChr *chr);
extern void BtlMove_Fall(BtlActAChr *chr);
extern s32 BtlMove_IsBlockedByOpponent(BtlActAChr *chr);
extern void BtlMove_SetDirection(BtlActAChr *chr, s32 mode);
extern void BtlMove_SetHeading(BtlActAChr *chr, f32 yaw, f32 pitch);
extern void BtlMove_SetLeanX(BtlActAChr *chr, f32 v);
extern void BtlMove_SnapToOpponent(BtlActAChr *chr);
extern void BtlMove_SteerAtOpponent(BtlActAChr *chr, f32 closeSpeed, f32 yawAccel, f32 pitchAccel, f32 yawMax, f32 pitchMax, f32 maxStep);
extern void BtlMove_Step(BtlActAChr *chr, s32 yawMode, s32 pitchMode, s32 dirMode, f32 speed, f32 accel);
extern void BtlMove_TurnModelYaw(BtlActAChr *chr, f32 maxStep, f32 rate);
extern void BtlMove_TurnPitch(BtlActAChr *chr, s32 mode, f32 maxStep);
extern void BtlMove_TurnYaw(BtlActAChr *chr, s32 mode, f32 maxStep);
extern void BtlMove_WarpAheadOfOpponent(BtlActAChr *chr, f32 lead);
extern f32 BtlOpp_GetGapXZ(BtlActAChr *chr);
extern s32 BtlOpp_GetSeenAction(BtlActAChr *chr);
extern f32 BtlOpp_GetYawFromFacing(BtlActAChr *chr);
extern s32 BtlUtil_Clamp(s32 v, s32 lo, s32 hi);
extern f32 BtlUtil_ClampF(f32 v, f32 lo, f32 hi);
extern f32 BtlUtil_MaxF(f32 a, f32 b);
extern f32 BtlUtil_MinF(f32 a, f32 b);
extern void ChrCam_EndCut(BtlActAChr *chr);
extern void ChrCam_RequestCut(BtlActAChr *chr, s32 arg1, s32 arg2);

extern s32 BtlDecide_Main(BtlActAChr *chr, u32 mask);
extern s32 BtlDecide_Attack(BtlActAChr *chr, u32 mask);
extern s32 BtlDecide_QueueAttack(BtlActAChr *chr, s32 action);
extern s32 BtlAct_QueueComboFinish(BtlActAChr *chr);
extern f32 BtlAtk_GetLaunchSpeed(BtlActAChr *chr);
extern f32 BtlAtk_GetLaunchAngleBOf(BtlActAChr *chr, s32 arg);
extern s32 BtlAtk_GetVoiceKind(BtlActAChr *chr);
extern s32 BtlParam_GetFlags2(BtlActAChr *chr);
extern f32 BtlParam_GetChargeRateA(BtlActAChr *chr);
extern f32 BtlParam_GetChargeRateB(BtlActAChr *chr);
extern s32 BtlObjAnim_MaskToNode(u32 bit);
extern s32 BtlObjAnim_QueryEvent(BtlActAObj *obj, u64 a, s32 b, s32 c);
extern s32 BtlParam_GetDashSound(BtlActAChr *chr);
extern f32 BtlMoveParam_GetSpeed(BtlActAChr *chr, s32 kind);
extern f32 BtlMoveParam_GetAngle58(BtlActAChr *chr);
extern s32 BtlMoveParam_GetKiCost(BtlActAChr *chr, s32 kind);
extern f32 BtlMoveParam_GetTurnAccel(BtlActAChr *chr, s32 axis);
extern f32 BtlMoveParam_GetTurnMax(BtlActAChr *chr, s32 axis);
extern s32 BtlObj_GetNodeSide(s32 a);


s32 BtlAct_WaitHandler(BtlActAChr *chr, s32 phase) {
    s32 anim;
    s32 air;
    f32 turn;

    if (phase == 0) {
        anim = 0;
        air = 0xa00000p-21f < BtlAct_GetHeight(chr);
        switch (BtlAct_GetCurrent(chr)) {
            case 7:
                anim = air ? 0x26 : 0;
                break;
            case 8:
                anim = air ? 0x27 : 1;
                break;
            case 9:
                anim = 0x196;
                break;
            case 10:
                anim = 0x17B;
                break;
        }
        turn = 0xc90fdap-22f;
        BtlAnim_Play(chr, anim, 0x999999p-26f);
        BtlChar_SetHeldFlag(chr, 5);
        BtlChar_SetFlag(chr, 0x29);
        BtlChar_GetPos(chr)->speed = 0x0p0f;
        BtlChar_GetPos(chr)->vspeed = 0x0p0f;
        BtlMove_TurnYaw(chr, 2, turn);
        BtlMove_TurnPitch(chr, 5, turn);
        BtlMove_TurnModelYaw(chr, turn, 0x800000p-23f);
    }
    if (phase == 1) {
        BtlAnim_AdvanceLoop(chr, 0);
        BtlMove_Step(chr, 6, 6, 7, 0x0p0f, 0xed0979p-24f);
        BtlMove_BrakeVertical(chr);
        BtlChar_SetFlag(chr, 0x5A);
        if (0xa00000p-21f < BtlAct_GetHeight(chr)) {
            BtlChar_SetFxBit(chr, 0x3A);
        } else {
            BtlChar_SetFxBit(chr, 0x3B);
        }
    }
    if (phase == 2) {
        if (BtlChar_IsFlagDropped(chr, 0xAF)) {
            BtlAct_Request(chr, 0xB);
        }
        if (BtlChar_IsFlagDropped(chr, 0xB0)) {
            BtlAct_Request(chr, 0xB);
        }
    }
}


f32 BtlAct_GetChargeRate(BtlActAChr *chr) {
    f32 t = (f32)chr->unkD80 / 0xc35000p-7f;
    f32 a = BtlParam_GetChargeRateA(chr);
    f32 b = BtlParam_GetChargeRateB(chr);

    return BtlUtil_MaxF((0x800000p-23f - t) * a + t * b, 0xccccccp-27f);
}


s32 BtlAct_StepCharge(BtlActAChr *chr) {
    f32 rate = BtlAct_GetChargeRate(chr);

    chr->unkD7C = BtlUtil_MinF(chr->unkD7C + rate * 0xb60b60p-28f, 0x800000p-23f);
    if (chr->unkD7C < 0x800000p-23f) {
        chr->unkD78 = chr->unkD7C / rate;
    } else {
        chr->unkD78 = 0x800000p-23f;
    }
    return 0x800000p-23f <= chr->unkD78;
}


void BtlAct_SetChargeFromAnim(BtlActAChr *chr) {
    chr->unkD78 = BtlAnim_GetProgress(chr);
}


void BtlAct_SetChargeAnimDuration(BtlActAChr *chr) {
    ({ __auto_type __r2l213 = (({ __auto_type __r2l1 = (0xc00000p-24f); __auto_type __r2l2 = (0xc00000p-23f / BtlAct_GetChargeRate(chr)); BtlUtil_MaxF(__r2l2, __r2l1); })); __auto_type __r2l214 = (chr); BtlAnim_SetDuration(__r2l214, __r2l213); });
}


void BtlAct_SetChargeAnimStep(BtlActAChr *chr) {
    f32 t = (f32)chr->unkD80 / 0xc35000p-7f;
    f32 a = BtlParam_GetChargeRateA(chr);
    f32 b = BtlParam_GetChargeRateB(chr);

    BtlAnim_SetStep(chr, ((0x800000p-23f - t) * a + t * b) * 0x800000p-22f);
}


void BtlAct_CancelOnOppC9(BtlActAChr *chr, f32 after) {
    if (BtlChar_TestFlag(chr, 0x5D) && BtlOpp_GetSeenAction(chr) == 0xC9) {
        if (!BtlAct_HasQueued(chr)) {
            BtlDecide_Attack(chr, 1);
        }
        if (after < BtlAnim_GetProgress(chr)) {
            ({ __auto_type __r2l3 = (BtlAct_GetQueued(chr)); __auto_type __r2l4 = (chr); BtlAct_Request(__r2l4, __r2l3); });
        }
    }
}


void BtlAct_PlayPickedVoice(BtlActAChr *chr) {
    s32 kind = BtlAtk_GetVoiceKind(chr);

    if (kind >= 0) {
        BtlChar_PlayVoice(chr, kind);
    }
}


s32 BtlAct_StartSub19B(BtlActAChr *chr) {
    s32 i;
    BtlActAObj * __ptr32 __uptr obj;
    u32 mask;
    s32 kind;

    i = 0;
    obj = BtlChar_GetObj(chr);
    BtlAnim_PlaySub(chr, 0x19B);
    mask = BtlObjAnim_QueryEvent(obj, 1, 1, 6);
    for (; i < 32; i++) {
        if (mask & (1 << i)) {
            kind = BtlObj_GetNodeSide(BtlObjAnim_MaskToNode(mask & (1 << i)));
            if (kind == 0) {
                return 0x2D;
            }
            if (kind == 1) {
                return 0x1F;
            }
        }
    }
    return 0x15;
}


void BtlAct_DecideAttackFollow(BtlActAChr *chr, BtlActAAttack *atk) {
    s32 i;

    if (BtlChar_TestFlag(chr, 0x5B)) {
        for (i = 0; i < 2; i++) {
            if (atk->follow[i] >= 0) {
                if (BtlDecide_QueueAttack(chr, atk->follow[i] + 0x70)) {
                    atk->chained = 1;
                }
            }
        }
        if (atk->flags & 1) {
            if (BtlDecide_Attack(chr, 0x80000)) {
                atk->chained = 0;
            }
        }
        if (atk->flags & 2) {
            if (BtlDecide_Attack(chr, 0x100000)) {
                atk->chained = 0;
            }
        }
        if (atk->flags & 4) {
            if (BtlDecide_Attack(chr, 1)) {
                atk->chained = 0;
            }
        }
        if (atk->flags & 8) {
            if (BtlInput_TestAction(chr, 0x34, 1)) {
                BtlAct_SetQueue(chr, 0, 0x46);
                atk->chained = 0;
            }
        }
        if (atk->flags & 0x100) {
            if (BtlAct_QueueComboFinish(chr)) {
                atk->chained = 0;
            }
        }
        if (atk->flags & 0x200) {
            if (BtlAct_QueueComboFinish(chr)) {
                atk->chained = 0;
            }
        }
        if (!BtlChar_TestFlag(chr, 0x5D)) {
            if (atk->cancelAt < BtlAnim_GetProgress(chr)) {
                ({ __auto_type __r2l5 = (BtlAct_GetQueued(chr)); __auto_type __r2l6 = (chr); BtlAct_Request(__r2l6, __r2l5); });
                if (atk->chained) {
                    if (atk->flags & 0x10) {
                        BtlChar_SetHeldFlag(chr, 0xDD);
                    }
                }
            }
        }
    }
}


void BtlAct_RequestAttackEnd(BtlActAChr *chr, BtlActAAttack *atk) {
    s32 id = 0xB;

    if (BtlChar_TestFlag(chr, 0x5C)) {
        if (atk->flags & 0x400) {
            id = 0xC;
        }
    }
    BtlAct_Request(chr, id);
}


s32 BtlAct_RushHandler(BtlActAChr *chr, s32 phase) {
    f32 * __ptr32 __uptr cancelAt = &chr->workF[0];
    BtlActAPose * __ptr32 __uptr pose;
    s32 next;
    s32 mode;
    s32 anim;

    if (phase == 0) {
        if (BtlAct_TestPoweredSkill(chr, 0x10)) {
            if (chr->unkD60 == 4) {
                chr->unkD60 = 5;
            }
            if (chr->unkD60 == 9) {
                chr->unkD60 = 0;
            }
        }
        if (BtlChar_TestFlag(chr, 0x86)) {
            if (chr->unkD60 < 5) {
                chr->unkD60 = 5;
            }
            BtlChar_ClearFlag(chr, 0x86);
        }
        anim = chr->unkD60 + 0x37;
        chr->unkD60++;
        chr->unkD60 %= 10;
        BtlAnim_Play(chr, anim, 0xccccccp-27f);
        BtlMove_BeginRiseToOpponent(chr);
        pose = BtlChar_GetPos(chr);
        pose->speed = BtlAtk_GetLaunchSpeed(chr);
    }
    if (phase == 1) {
        next = BtlChar_TestFlag(chr, 0xE) ? 0x26 : 0;
        switch (BtlAnim_GetId(chr)) {
            case 0x37:
            case 0x38:
            case 0x39:
            case 0x3A:
            case 0x3C:
            case 0x3D:
            case 0x3E:
            case 0x3F:
                BtlAnim_AdvanceThen(chr, next, 0x999999p-25f, 0);
                BtlChar_SetFlag(chr, 0x40);
                break;
            case 0x3B:
            case 0x40:
                if (BtlAnim_Advance(chr, 0)) {
                    BtlAct_Request(chr, 0xB);
                }
                if (BtlAnim_GetFrame(chr) < (f32)({ __auto_type __r2l7 = (BtlChar_GetObj(chr)); BtlObjAnim_QueryEvent(__r2l7, 2, 0, 2); })) {
                    BtlChar_SetFlag(chr, 0x40);
                }
                break;
            case 0:
            case 0x26:
                BtlAnim_Advance(chr, 1);
                if (!BtlChar_TestFlag(chr, 0x34)) {
                    BtlAct_Request(chr, 0xB);
                }
                BtlChar_SetFlag(chr, 0x87);
                break;
        }
        mode = 6;
        if (BtlChar_TestFlag(chr, 0x5B) || BtlChar_TestFlag(chr, 0x5D)) {
            mode = 2;
        }
        BtlMove_Step(chr, mode, 5, 2, 0x0p0f, 0xed0979p-24f);
        BtlMove_ApplyGravity(chr);
        BtlChar_SetFlag(chr, 0xD5);
        BtlChar_SetFlag(chr, 0x88);
        if (BtlChar_TestFlag(chr, 0x11)) {
            BtlChar_SetHeldFlag(chr, 0xE);
        }
    }
    if (phase == 2) {
        switch (BtlAnim_GetId(chr)) {
            case 0x37:
            case 0x38:
            case 0x39:
            case 0x3A:
            case 0x3C:
            case 0x3D:
            case 0x3E:
            case 0x3F:
                BtlDecide_Main(chr, 0x22000);
                BtlDecide_Attack(chr, 0x201073);
                if (BtlChar_TestFlag(chr, 0x31)) {
                    ({ __auto_type __r2l8 = (BtlAct_GetQueued(chr)); __auto_type __r2l9 = (chr); BtlAct_Request(__r2l9, __r2l8); });
                }
                break;
            case 0x3B:
                if (BtlChar_TestFlag(chr, 0x5B)) {
                    if (0xccccccp-25f < BtlAnim_GetProgress(chr)) {
                        if (({ __auto_type __r2l10 = (BtlAct_GetHeightRatio(chr) < 0x800000p-24f ? 0x7B : 0x7C); __auto_type __r2l11 = (chr); BtlDecide_QueueAttack(__r2l11, __r2l10); })) {
                            *cancelAt = 0x999999p-24f;
                        }
                    }
                    if (BtlParam_GetFlags2(chr) & 2) {
                        if (BtlInput_TestAction(chr, 0x2A, 1)) {
                            BtlAct_SetQueue(chr, 0, 0x1F);
                            *cancelAt = 0x800000p-24f;
                        }
                    }
                    if (*cancelAt < BtlAnim_GetProgress(chr)) {
                        ({ __auto_type __r2l12 = (BtlAct_GetQueued(chr)); __auto_type __r2l13 = (chr); BtlAct_Request(__r2l13, __r2l12); });
                    }
                }
                break;
            case 0x40:
                break;
            case 0:
            case 0x26:
                BtlDecide_Main(chr, 0x22000);
                BtlDecide_Attack(chr, 0x201073);
                ({ __auto_type __r2l14 = (BtlAct_GetQueued(chr)); __auto_type __r2l15 = (chr); BtlAct_Request(__r2l15, __r2l14); });
                break;
        }
    }
}


s32 BtlAct_RushAutoHandler(BtlActAChr *chr, s32 phase) {
    if (phase == 0) {
        if (BtlAct_GetPrev(chr) != 0x45) {
            BtlAnim_Play(chr, 0x37, 0xccccccp-27f);
        }
        ChrCam_RequestCut(chr, 1, chr->camSide < 0x0p0f ? 0x11 : 0x12);
    }
    if (phase == 1) {
        switch (BtlAnim_GetId(chr)) {
            case 0x37:
            case 0x38:
            case 0x39:
            case 0x3C:
            case 0x3D:
            case 0x3E:
            case 0x3F:
                BtlAnim_SetStep(chr, 0xc00000p-22f);
                ({ __auto_type __r2l16 = (0x0p0f); __auto_type __r2l17 = (BtlAnim_GetId(chr) + 1); __auto_type __r2l18 = (chr); BtlAnim_AdvanceThen(__r2l18, __r2l17, __r2l16, 0); });
                break;
            case 0x3A:
                BtlAnim_SetStep(chr, 0xc00000p-22f);
                BtlAnim_AdvanceThen(chr, 0x3C, 0x0p0f, 0);
                break;
            case 0x40:
                if (BtlAnim_Advance(chr, 0)) {
                    BtlAct_Request(chr, 0xB);
                }
                if (!BtlAnim_IsNew(chr)) {
                    if (BtlChar_GetObj(chr)->unkCAD == ~BtlChar_GetObj(chr)->unkCAC) {
                        BtlChar_SetFlag(chr, 0x90);
                    }
                }
                break;
            case 0x3B:
                break;
        }
        BtlMove_Step(chr, 2, 5, 2, 0x0p0f, 0xed0979p-24f);
        BtlMove_ApplyGravity(chr);
        BtlChar_SetFlag(chr, 0xD5);
        BtlChar_SetFlag(chr, 0x88);
        if (BtlChar_TestFlag(chr, 0x11)) {
            BtlChar_SetHeldFlag(chr, 0xE);
        }
    }
}


s32 BtlAct_RushRapidHandler(BtlActAChr *chr, s32 phase) {
    BtlActAPose * __ptr32 __uptr pose;
    s32 next;
    s32 can;
    s32 go;

    if (phase == 0) {
        if (BtlAct_GetPrev(chr) != 0x46) {
            chr->unkD64 = 0;
            ({ __auto_type __r2l19 = (BtlParam_GetDashSound(chr)); __auto_type __r2l20 = (chr); BtlCharSnd_PlayCommon(__r2l20, __r2l19); });
            BtlChar_PlayVoice(chr, 7);
        }
        chr->unkD64 = BtlUtil_Clamp(chr->unkD64, 0, 4);
        BtlAnim_Play(chr, chr->unkD64 + 0x3C, 0xccccccp-27f);
        chr->unkD64++;
        BtlMove_BeginRiseToOpponent(chr);
        BtlChar_SetHeldFlag(chr, 0xE);
        pose = BtlChar_GetPos(chr);
        pose->speed = BtlAtk_GetLaunchSpeed(chr);
        if (BtlChar_TestFlag(chr, 0x13)) {
            ChrCam_RequestCut(chr, 1, chr->camSide < 0x0p0f ? 0x1A : 0x1B);
        }
    }
    if (phase == 1) {
        next = BtlChar_TestFlag(chr, 0xE) ? 0x26 : 0;
        switch (BtlAnim_GetId(chr)) {
            case 0x3C:
            case 0x3D:
            case 0x3E:
            case 0x3F:
                BtlAnim_SetStep(chr, 0xc00000p-22f);
                BtlAnim_SetObjRate(chr, 0x800000p-22f);
                BtlAnim_AdvanceThen(chr, next, 0x999999p-25f, 0);
                BtlChar_SetFxBit(chr, 9);
                break;
            case 0x40:
                if (BtlAnim_GetFrame(chr) < (f32)({ __auto_type __r2l21 = (BtlChar_GetObj(chr)); BtlObjAnim_QueryEvent(__r2l21, 1, 0, 0); })) {
                    BtlAnim_SetStep(chr, 0xc00000p-22f);
                    BtlChar_SetFxBit(chr, 9);
                } else {
                    ChrCam_EndCut(chr);
                }
                if (BtlAnim_Advance(chr, 0)) {
                    BtlAct_Request(chr, 0xB);
                }
                if (BtlChar_TestFlag(chr, 0x5B)) {
                    BtlChar_GetPos(chr)->speed = 0x0p0f;
                }
                break;
            case 0:
            case 0x26:
                BtlAnim_Advance(chr, 1);
                if (!BtlChar_TestFlag(chr, 0x34)) {
                    BtlAct_Request(chr, 0xB);
                }
                break;
        }
        BtlMove_Step(chr, 2, 5, 2, 0x0p0f, 0xed0979p-24f);
        BtlMove_ApplyGravity(chr);
        BtlChar_SetFlag(chr, 0xD5);
    }
    if (phase == 2) {
        can = 0;
        go = 0;
        switch (BtlAnim_GetId(chr)) {
            case 0x3C:
            case 0x3D:
            case 0x3E:
            case 0x3F:
                can = 1;
                if (BtlChar_TestFlag(chr, 0x31)) {
                    go = 1;
                }
                break;
            case 0:
            case 0x26:
                can = 1;
                go = 1;
                break;
        }
        if (can) {
            if (BtlChar_TestFlag(chr, 6) && BtlAct_TestAttackSkill(chr, 0x3C) && !BtlChar_TestMemberUnk70(chr)) {
                BtlDecide_QueueAttack(chr, 0xAC);
            } else {
                BtlDecide_QueueAttack(chr, 0x9D);
            }
            if (BtlInput_TestAction(chr, 0x34, 1)) {
                BtlAct_SetQueue(chr, 0, 0x46);
            }
            if (go) {
                if (BtlChar_TestFlag(chr, 0x5B)) {
                    ({ __auto_type __r2l22 = (BtlAct_GetQueued(chr)); __auto_type __r2l23 = (chr); BtlAct_Request(__r2l23, __r2l22); });
                }
            }
        }
    }
}


s32 BtlAct_SmashChargeHandler(BtlActAChr *chr, s32 phase) {
    s32 * __ptr32 __uptr frames = &chr->work[2];
    f32 * __ptr32 __uptr cancelAt = &chr->workF[0];
    BtlActAPose * __ptr32 __uptr pose;
    s32 anim;
    s32 yawMode;
    s32 pitchMode;
    s32 charging;
    s32 id;
    f32 speed;
    f32 accel;
    f32 turn;

    if (phase == 0) {
        anim = 0;
        switch (BtlAct_GetCurrent(chr)) {
            case 0x47:
                anim = 0x50;
                break;
            case 0x48:
                anim = 0x53;
                break;
            case 0x49:
                anim = 0x56;
                break;
            case 0x4A:
                anim = 0x59;
                break;
            case 0x4B:
                anim = 0x4A;
                break;
            case 0x4C:
                anim = 0x4D;
                break;
        }
        BtlAnim_Play(chr, anim, 0x999999p-26f);
        BtlMove_BeginRiseToOpponent(chr);
        BtlCharSnd_PlayCommon(chr, 0x2E);
    }
    if (phase == 1) {
        speed = 0x0p0f;
        accel = 0xed0979p-24f;
        turn = speed;
        yawMode = 6;
        pitchMode = 5;
        charging = 0;
        if (BtlChar_TestFlag(chr, 0x81)) {
            speed = 0xed0979p-25f;
            yawMode = 2;
            turn = 0x80adfbp-28f;
        }
        switch (BtlAnim_GetId(chr)) {
            case 0x4A:
            case 0x4D:
            case 0x50:
            case 0x53:
            case 0x56:
            case 0x59:
                BtlAct_SetChargeAnimStep(chr);
                if (!BtlChar_TestFlag(chr, 0x84)) {
                    ({ __auto_type __r2l24 = (0x0p0f); __auto_type __r2l25 = (BtlAnim_GetId(chr) + 1); __auto_type __r2l26 = (chr); BtlAnim_AdvanceThen(__r2l26, __r2l25, __r2l24, 0); });
                } else {
                    BtlAnim_Advance(chr, 0);
                }
                charging = 1;
                break;
            case 0x4B:
            case 0x4E:
            case 0x51:
            case 0x54:
            case 0x57:
            case 0x5A:
                BtlAct_SetChargeAnimDuration(chr);
                if (!BtlChar_TestFlag(chr, 0x84)) {
                    if (BtlAnim_Advance(chr, 0)) {
                        chr->work[0] |= 1;
                    }
                } else {
                    BtlAnim_Advance(chr, 0);
                }
                charging = 1;
                break;
            case 0x4C:
            case 0x4F:
            case 0x52:
            case 0x55:
            case 0x58:
            case 0x5B:
                if (BtlAnim_IsNew(chr)) {
                    if (0xfd70a3p-24f < chr->unkD78) {
                        BtlCharSnd_PlayCommon(chr, 0x2F);
                        BtlChar_SetVibration(chr, 0x800000p-23f, 0x999999p-25f);
                    }
                    BtlAct_PlayPickedVoice(chr);
                    pose = BtlChar_GetPos(chr);
                    pose->speed = BtlAtk_GetLaunchSpeed(chr);
                }
                BtlAnim_SetObjRate(chr, chr->unkD78 + 0x800000p-23f);
                if (BtlAnim_Advance(chr, 0)) {
                    BtlAct_Request(chr, 0xB);
                }
                speed = 0x0p0f;
                yawMode = 6;
                turn = speed;
                if (BtlMove_IsBlockedByOpponent(chr)) {
                    if (BtlChar_TestFlag(chr, 0x5B) || BtlChar_TestFlag(chr, 0x5D)) {
                        turn = 0xc90fdap-22f;
                        yawMode = 2;
                    }
                }
                break;
        }
        if (charging) {
            if (!BtlChar_TestFlag(chr, 0x84)) {
                if (BtlAct_StepCharge(chr)) {
                    BtlChar_SetFxBit(chr, 0x1E);
                    if (chr->unkD84 == 0) {
                        BtlCharSnd_PlayCommon(chr, 0x13);
                        BtlCharSnd_PlayCommon(chr, 0xF);
                    }
                    chr->unkD84++;
                }
            } else {
                if (*frames == 0) {
                    BtlChar_SetFxBit(chr, 0xC);
                    BtlCharSnd_PlayCommon(chr, 0x20);
                }
                if (*frames >= 2) {
                    BtlChar_SetFlag(chr, 0xB);
                    speed = 0x81a12ep-18f;
                    yawMode = 2;
                    accel = 0x9c4000p-10f;
                    pitchMode = 4;
                    turn = 0xc90fdap-22f;
                }
                if (*frames >= 6) {
                    ({ __auto_type __r2l27 = (0x0p0f); __auto_type __r2l28 = (BtlAnim_GetId(chr) + 1); __auto_type __r2l29 = (chr); BtlAnim_Request(__r2l29, __r2l28, __r2l27); });
                }
                (*frames)++;
                BtlChar_SetFlag(chr, 0x42);
                BtlChar_SetFlag(chr, 0x43);
                BtlChar_SetFlag(chr, 0x44);
                BtlChar_SetFlag(chr, 0x45);
                BtlChar_SetFlag(chr, 0x46);
            }
        }
        BtlMove_TurnYaw(chr, yawMode, turn);
        BtlMove_TurnPitch(chr, pitchMode, 0xc90fdap-22f);
        BtlMove_TurnModelYaw(chr, 0xa0d97ap-24f, 0x999999p-25f);
        BtlMove_SetDirection(chr, 3);
        BtlMove_Advance(chr, speed, accel);
        BtlMove_ApplyGravity(chr);
        BtlChar_SetFlag(chr, 0xD5);
        if (BtlChar_TestFlag(chr, 0x11)) {
            BtlChar_SetHeldFlag(chr, 0xE);
        }
    }
    if (phase == 2) {
        switch (BtlAnim_GetId(chr)) {
            case 0x4A:
            case 0x4B:
            case 0x4D:
            case 0x4E:
            case 0x50:
            case 0x51:
            case 0x53:
            case 0x54:
            case 0x56:
            case 0x57:
            case 0x59:
            case 0x5A:
                if (!BtlChar_TestFlag(chr, 0x84)) {
                    if (BtlInput_TestAction(chr, 0x3F, 1)) {
                        chr->work[0] |= 1;
                    }
                    if (chr->work[0] & 1) {
                        if (chr->unkD84 == 1) {
                            BtlChar_SetHeldFlag(chr, 0x84);
                        } else if (chr->unkD84 > 0 && BtlAct_TestPoweredSkill(chr, 0x200) && BtlChar_TestFlag(chr, 0x13)) {
                            id = 0x51;
                            switch (BtlAct_GetCurrent(chr)) {
                                case 0x49:
                                    id = 0x4F;
                                    break;
                                case 0x4A:
                                    id = 0x50;
                                    break;
                                case 0x47:
                                    id = 0x4D;
                                    break;
                                case 0x48:
                                    id = 0x4E;
                                    break;
                                case 0x4B:
                                    id = 0x51;
                                    break;
                                case 0x4C:
                                    id = 0x52;
                                    break;
                            }
                            BtlAct_Request(chr, id);
                        } else {
                            chr->work[0] |= 2;
                        }
                    }
                    if (chr->work[0] & 2) {
                        ({ __auto_type __r2l30 = (0x0p0f); __auto_type __r2l31 = (BtlAnim_GetId(chr) + 1); __auto_type __r2l32 = (chr); BtlAnim_Request(__r2l32, __r2l31, __r2l30); });
                    }
                }
                break;
            case 0x4C:
            case 0x4F:
            case 0x52:
            case 0x55:
            case 0x58:
            case 0x5B:
                if (BtlChar_TestFlag(chr, 0x5B)) {
                    BtlChar_SetFlag(chr, 0x3D);
                    switch (BtlOpp_GetSeenAction(chr)) {
                        case 0xD5:
                            if (!BtlAct_HasQueued(chr)) {
                                if (BtlDecide_Attack(chr, 0x180000)) {
                                    *cancelAt = 0xb33333p-24f;
                                }
                            }
                            break;
                        case 0xD4:
                            if (!BtlAct_HasQueued(chr)) {
                                if (BtlDecide_Main(chr, 8)) {
                                    *cancelAt = 0xb33333p-24f;
                                }
                            }
                            break;
                        default:
                            if (!BtlAct_HasQueued(chr)) {
                                if (BtlDecide_Attack(chr, 1)) {
                                    *cancelAt = 0x999999p-24f;
                                }
                            }
                            break;
                    }
                    if (BtlAct_HasQueued(chr)) {
                        if (*cancelAt < BtlAnim_GetProgress(chr)) {
                            ({ __auto_type __r2l33 = (BtlAct_GetQueued(chr)); __auto_type __r2l34 = (chr); BtlAct_Request(__r2l34, __r2l33); });
                        }
                    }
                }
                BtlAct_CancelOnOppC9(chr, 0x999999p-24f);
                break;
        }
    }
}


s32 BtlAct_SmashFullHandler(BtlActAChr *chr, s32 phase) {
    f32 * __ptr32 __uptr cancelAt = &chr->workF[0];
    BtlActAPose * __ptr32 __uptr pose;
    s32 cut;
    s32 anim;
    s32 mode;

    if (phase == 0) {
        cut = 0;
        anim = 0;
        switch (BtlAct_GetCurrent(chr)) {
            case 0x4D:
                anim = 0x50;
                cut = 0x1E;
                break;
            case 0x4E:
                anim = 0x53;
                cut = 0x1F;
                break;
            case 0x4F:
                anim = 0x56;
                cut = 0x1C;
                break;
            case 0x50:
                anim = 0x59;
                cut = 0x1D;
                break;
            case 0x51:
                anim = 0x4A;
                cut = 0x1E;
                break;
            case 0x52:
                anim = 0x4D;
                cut = 0x1E;
                break;
        }
        BtlAnim_Play(chr, anim, 0x0p0f);
        BtlMove_BeginRiseToOpponent(chr);
        BtlChar_PlayVoice(chr, 7);
        ChrCam_RequestCut(chr, 1, cut);
    }
    if (phase == 1) {
        mode = 2;
        switch (BtlAnim_GetId(chr)) {
            case 0x4B:
            case 0x4E:
            case 0x51:
            case 0x54:
            case 0x57:
            case 0x5A:

                BtlAnim_SetDuration(chr, 0xccccccp-26f);
                ({ __auto_type __r2l35 = (0x0p0f); __auto_type __r2l36 = (BtlAnim_GetId(chr) + 1); __auto_type __r2l37 = (chr); BtlAnim_AdvanceThen(__r2l37, __r2l36, __r2l35, 0); });
                BtlChar_SetFlag(chr, 0x125);
                BtlChar_SetFlag(chr, 0x12A);
                chr->unkD78 = 0x800000p-23f;
                break;
            case 0x4A:
            case 0x4D:
            case 0x50:
            case 0x53:
            case 0x56:
            case 0x59:
                ({ __auto_type __r2l38 = (0x0p0f); __auto_type __r2l39 = (BtlAnim_GetId(chr) + 1); __auto_type __r2l40 = (chr); BtlAnim_AdvanceThen(__r2l40, __r2l39, __r2l38, 0); });
                BtlChar_SetFlag(chr, 0x125);
                BtlChar_SetFlag(chr, 0x12A);
                chr->unkD78 = 0x800000p-23f;
                break;
            case 0x4C:
            case 0x4F:
            case 0x52:
            case 0x55:
            case 0x58:
            case 0x5B:
                if (BtlAnim_Advance(chr, 0)) {
                    BtlAct_Request(chr, 0xB);
                }
                if (BtlAnim_IsNew(chr)) {
                    ChrCam_EndCut(chr);
                    BtlCharSnd_PlayCommon(chr, 0x2F);
                    pose = BtlChar_GetPos(chr);
                    pose->speed = BtlAtk_GetLaunchSpeed(chr);
                    BtlChar_SetVibration(chr, 0x800000p-23f, 0x999999p-25f);
                }
                if (BtlChar_TestFlag(chr, 0x5C)) {
                    mode = 6;
                }
                break;
        }
        BtlMove_Step(chr, mode, 5, 2, 0x0p0f, 0xed0979p-24f);
        BtlMove_ApplyGravity(chr);
        BtlChar_SetFlag(chr, 0xD5);
        if (BtlChar_TestFlag(chr, 0x11)) {
            BtlChar_SetHeldFlag(chr, 0xE);
        }
    }
    if (phase == 2) {
        switch (BtlAnim_GetId(chr)) {
            case 0x4A:
            case 0x4B:
            case 0x4D:
            case 0x4E:
            case 0x50:
            case 0x51:
            case 0x53:
            case 0x54:
            case 0x56:
            case 0x57:
            case 0x59:
            case 0x5A:
                break;
            case 0x4C:
            case 0x4F:
            case 0x52:
            case 0x55:
            case 0x58:
            case 0x5B:
                if (BtlChar_TestFlag(chr, 0x5B)) {
                    BtlChar_SetFlag(chr, 0x3D);
                    if (BtlOpp_GetSeenAction(chr) == 0xD5) {
                        if (!BtlAct_HasQueued(chr)) {
                            if (BtlDecide_Attack(chr, 0x180000)) {
                                *cancelAt = 0xb33333p-24f;
                            }
                        }
                    }
                    if (BtlAct_HasQueued(chr)) {
                        if (*cancelAt < BtlAnim_GetProgress(chr)) {
                            ({ __auto_type __r2l41 = (BtlAct_GetQueued(chr)); __auto_type __r2l42 = (chr); BtlAct_Request(__r2l42, __r2l41); });
                        }
                    }
                }
                break;
        }
    }
}


s32 BtlAct_DashSmashHandler(BtlActAChr *chr, s32 phase) {
    s32 anim;
    s32 cost;
    s32 steer;
    f32 speed;
    f32 accel;
    f32 closeSpeed;
    f32 yawAccel;
    f32 pitchAccel;
    f32 yawMax;
    f32 pitchMax;
    f32 scale;

    if (phase == 0) {
        anim = 0;
        switch (BtlAct_GetCurrent(chr)) {
            case 0x53:
                anim = 0x65;
                break;
            case 0x54:
                anim = 0x68;
                break;
            case 0x55:
                anim = 0x5F;
                break;
            case 0x56:
                anim = 0x62;
                break;
            case 0x57:
                anim = 0x5C;
                break;
        }
        BtlAnim_Play(chr, anim, 0x999999p-26f);
        BtlChar_SetHeldFlag(chr, 0xE);
        BtlCharSnd_PlayCommon(chr, 0x2E);
    }
    if (phase == 1) {
        speed = BtlMoveParam_GetSpeed(chr, 6);
        closeSpeed = speed;
        cost = BtlMoveParam_GetKiCost(chr, 0);
        accel = 0x9c4000p-10f;
        steer = 1;
        switch (BtlAnim_GetId(chr)) {
            case 0x5C:
            case 0x5F:
            case 0x62:
            case 0x65:
            case 0x68:
                ({ __auto_type __r2l43 = (0x0p0f); __auto_type __r2l44 = (BtlAnim_GetId(chr) + 1); __auto_type __r2l45 = (chr); BtlAnim_AdvanceThen(__r2l45, __r2l44, __r2l43, 0); });
                BtlChar_SetFxBit(chr, 4);
                BtlChar_SetFxBit(chr, 9);
                BtlChar_SetVibration(chr, 0xb33333p-24f, 0xccccccp-27f);
                BtlMember_SpendKi(chr, cost, 0);
                BtlChar_SetFlag(chr, 0x47);
                break;
            case 0x5D:
            case 0x60:
            case 0x63:
            case 0x66:
            case 0x69:
                BtlAct_SetChargeAnimDuration(chr);
                ({ __auto_type __r2l46 = (0x0p0f); __auto_type __r2l47 = (BtlAnim_GetId(chr) + 1); __auto_type __r2l48 = (chr); BtlAnim_AdvanceThen(__r2l48, __r2l47, __r2l46, 0); });
                if (chr->unkD68 > 0) {
                    BtlAct_StepCharge(chr);
                    BtlChar_SetFxBit(chr, 0x1E);
                } else if (BtlAct_StepCharge(chr)) {
                    if (chr->unkD84 == 0) {
                        BtlCharSnd_PlayCommon(chr, 0x13);
                        BtlCharSnd_PlayCommon(chr, 0xF);
                    }
                    chr->unkD84++;
                }
                BtlChar_SetFxBit(chr, 4);
                BtlChar_SetFxBit(chr, 9);
                BtlChar_SetVibration(chr, 0xb33333p-24f, 0xccccccp-27f);
                BtlMember_SpendKi(chr, cost, 0);
                BtlChar_SetFlag(chr, 0x47);
                break;
            case 0x5E:
            case 0x61:
            case 0x64:
            case 0x67:
            case 0x6A:
                if (BtlAnim_IsNew(chr)) {
                    BtlAct_PlayPickedVoice(chr);
                    BtlChar_SetVibration(chr, 0x800000p-23f, 0x999999p-25f);
                }
                if (BtlAnim_Advance(chr, 0)) {
                    BtlAct_Request(chr, 0xB);
                }
                BtlAnim_SetObjRate(chr, 0x800000p-22f);
                if (BtlChar_TestFlag(chr, 0x5B)) {
                    speed = 0x0p0f;
                    BtlChar_GetPos(chr)->speed = speed;
                }
                if (BtlChar_TestFlag(chr, 0x6C)) {
                    chr->work[0] |= 1;
                }
                if (chr->work[0] & 1) {
                    speed = 0x0p0f;
                    BtlChar_GetPos(chr)->speed = speed;
                }
                if (BtlChar_TestFlag(chr, 0x5C) || BtlChar_TestFlag(chr, 0x5D)) {
                    speed = 0x0p0f;
                    accel = 0xed0979p-24f;
                    steer = 0;
                    if (BtlMove_IsBlockedByOpponent(chr)) {
                        BtlChar_GetPos(chr)->speed = speed;
                    }
                }
                break;
        }
        if (BtlChar_TestFlag(chr, 5) && steer) {
            yawAccel = BtlMoveParam_GetTurnAccel(chr, 0);
            pitchAccel = BtlMoveParam_GetTurnAccel(chr, 1);
            yawMax = BtlMoveParam_GetTurnMax(chr, 0);
            pitchMax = BtlMoveParam_GetTurnMax(chr, 1);
            scale = ({ __auto_type __r2l49 = (0x800000p-23f); __auto_type __r2l50 = (BtlOpp_GetGapXZ(chr) * 0xa3d70ap-30f); BtlUtil_MinF(__r2l50, __r2l49); });
            BtlMove_SteerAtOpponent(chr, closeSpeed, yawAccel, pitchAccel, yawMax * scale, pitchMax * scale, 0xc90fdap-22f);
            BtlMove_TurnModelYaw(chr, 0xa0d97ap-24f, 0x800000p-23f);
            BtlMove_SetDirection(chr, 3);
            BtlMove_Advance(chr, speed, accel);
            BtlMove_ApplyGravity(chr);
        } else {
            BtlMove_Step(chr, 6, 6, 3, speed, accel);
            BtlMove_ApplyGravity(chr);
        }
        BtlChar_SetFlag(chr, 0x89);
        BtlChar_SetFlag(chr, 9);
        BtlChar_SetFlag(chr, 0xD5);
        BtlChar_SetFxBit(chr, 0x3A);
    }
    if (phase == 2) {
        switch (BtlAnim_GetId(chr)) {
            case 0x5C:
            case 0x5F:
            case 0x62:
            case 0x65:
            case 0x68:
                if (BtlInput_TestAction(chr, 0x3F, 1)) {
                    chr->work[0] |= 2;
                }
                break;
            case 0x5D:
            case 0x60:
            case 0x63:
            case 0x66:
            case 0x69:
                if (BtlInput_TestAction(chr, 0x3F, 1)) {
                    chr->work[0] |= 2;
                }
                if (!BtlChar_TestFlag(chr, 5)) {
                    chr->work[0] |= 2;
                }
                if (chr->work[0] & 2) {
                    ({ __auto_type __r2l51 = (0x0p0f); __auto_type __r2l52 = (BtlAnim_GetId(chr) + 1); __auto_type __r2l53 = (chr); BtlAnim_Request(__r2l53, __r2l52, __r2l51); });
                }
                break;
            case 0x5E:
            case 0x61:
            case 0x64:
            case 0x67:
            case 0x6A:
                if (BtlChar_TestFlag(chr, 0x5B)) {
                    BtlChar_SetFlag(chr, 0x3D);
                    switch (BtlOpp_GetSeenAction(chr)) {
                        case 0xD5:
                            if (!BtlAct_HasQueued(chr)) {
                                BtlDecide_Attack(chr, 0x180000);
                            }
                            if (0xb33333p-24f < BtlAnim_GetProgress(chr)) {
                                ({ __auto_type __r2l54 = (BtlAct_GetQueued(chr)); __auto_type __r2l55 = (chr); BtlAct_Request(__r2l55, __r2l54); });
                            }
                            break;
                        case 0xC6:
                            if (!BtlAct_HasQueued(chr)) {
                                BtlDecide_Main(chr, 0x8000);
                                BtlDecide_Attack(chr, 1);
                            }
                            if (0x999999p-24f < BtlAnim_GetProgress(chr)) {
                                ({ __auto_type __r2l56 = (BtlAct_GetQueued(chr)); __auto_type __r2l57 = (chr); BtlAct_Request(__r2l57, __r2l56); });
                            }
                            break;
                    }
                }
                break;
        }
    }
}


s32 BtlAct_FlyingKickHandler(BtlActAChr *chr, s32 phase) {
    f32 * __ptr32 __uptr cancelAt = &chr->workF[0];
    s32 steer;
    s32 i;
    f32 lean;
    f32 speed;
    f32 closeSpeed;
    f32 yawAccel;
    f32 scale;

    if (phase == 0) {
        BtlAnim_Play(chr, 0x6B, 0x999999p-26f);
        BtlChar_SetHeldFlag(chr, 0xE);
        BtlCharSnd_PlayCommon(chr, 0x2E);
        if (BtlChar_TestFlag(chr, 5)) {
            if (__builtin_fabsf(BtlOpp_GetYawFromFacing(chr)) < BtlMoveParam_GetAngle58(chr)) {
                chr->work[0] |= 1;
            }
        }
    }
    if (phase == 1) {
        lean = 0x0p0f;
        speed = ({ __auto_type __r2l58 = (BtlChar_TestFlag(chr, 0x11) ? 5 : 4); __auto_type __r2l59 = (chr); BtlMoveParam_GetSpeed(__r2l59, __r2l58); });
        closeSpeed = speed;
        steer = 0;
        if (chr->work[0] & 1) {
            steer = 1;
        }
        switch (BtlAnim_GetId(chr)) {
            case 0x6B:
                BtlAnim_AdvanceThen(chr, 0x6C, 0x0p0f, 0);
                BtlChar_SetFxBit(chr, 0xB);
                lean = 0x800000p-23f;
                break;
            case 0x6C:
                if (BtlAnim_AdvanceThen(chr, 0x6D, 0x0p0f, 0)) {
                    BtlCharSnd_PlayCommon(chr, 0x2F);
                    BtlChar_SetVibration(chr, 0x800000p-23f, 0x999999p-25f);
                }
                BtlAct_SetChargeFromAnim(chr);
                BtlChar_SetFxBit(chr, 0xB);
                lean = 0x800000p-23f;
                break;
            case 0x6D:
                if (BtlAnim_Advance(chr, 0)) {
                    BtlAct_Request(chr, 0xB);
                }
                if (BtlAnim_IsNew(chr)) {
                    BtlAct_PlayPickedVoice(chr);
                }
                if (BtlChar_TestFlag(chr, 0x5B)) {
                    speed = 0x0p0f;
                    BtlChar_GetPos(chr)->speed = speed;
                } else if (BtlChar_TestFlag(chr, 0x5C) || BtlChar_TestFlag(chr, 0x5D)) {
                    speed = 0x0p0f;
                    steer = 0;
                    if (BtlMove_IsBlockedByOpponent(chr)) {
                        BtlChar_GetPos(chr)->speed = 0x0p0f;
                    }
                } else {
                    BtlChar_SetFxBit(chr, 0xB);
                }
                lean = 0x800000p-23f - BtlAnim_GetProgress(chr);
                break;
        }
        if (steer && BtlChar_TestFlag(chr, 5)) {
            yawAccel = 0xa0d97ap-26f;
            if (chr->actionFrame == 0) {
                yawAccel = 0xc90fdap-22f;
            }
            scale = ({ __auto_type __r2l60 = (0x800000p-23f); __auto_type __r2l61 = (BtlOpp_GetGapXZ(chr) * 0xa3d70ap-30f); BtlUtil_MinF(__r2l61, __r2l60); });
            BtlMove_SteerAtOpponent(chr, closeSpeed, yawAccel, 0x0p0f, scale * 0xf14637p-24f, 0x0p0f, 0xc90fdap-22f);
            BtlMove_TurnModelYaw(chr, 0xa0d97ap-24f, 0x800000p-24f);
            BtlMove_SetDirection(chr, 3);
            BtlMove_Advance(chr, speed, 0xed0979p-24f);
        } else {
            BtlMove_Step(chr, 6, 6, 3, speed, 0xed0979p-24f);
        }
        BtlMove_ApplyGravity(chr);
        BtlChar_SetFlag(chr, 0xD5);
        ({ __auto_type __r2l62 = (BtlChar_GetPos(chr)->pitch * lean); __auto_type __r2l63 = (chr); BtlMove_SetLeanX(__r2l63, __r2l62); });
        BtlChar_SetFxBit(chr, 0x3A);
    }
    if (phase == 2) {
        switch (BtlAnim_GetId(chr)) {
            case 0x6B:
                break;
            case 0x6C:
                if (BtlInput_TestAction(chr, 0x41, 1)) {
                    BtlAnim_Request(chr, 0x6D, 0x0p0f);
                }
                break;
            case 0x6D:
                if (BtlChar_TestFlag(chr, 0x5B)) {
                    s32 follow[2] = { 0x87, 0x77 };

                    for (i = 0; i < 2; i++) {
                        if (BtlDecide_QueueAttack(chr, follow[i])) {
                            *cancelAt = 0xccccccp-25f;
                            break;
                        }
                    }
                    if (BtlDecide_Attack(chr, 1)) {
                        *cancelAt = 0x999999p-24f;
                    }
                    if (BtlAct_HasQueued(chr)) {
                        if (*cancelAt < BtlAnim_GetProgress(chr)) {
                            ({ __auto_type __r2l64 = (BtlAct_GetQueued(chr)); __auto_type __r2l65 = (chr); BtlAct_Request(__r2l65, __r2l64); });
                        }
                    }
                }
                BtlAct_CancelOnOppC9(chr, 0x999999p-24f);
                break;
        }
    }
}


s32 BtlAct_LiftStrikeHandler(BtlActAChr *chr, s32 phase) {
    f32 * __ptr32 __uptr cancelAt = &chr->workF[0];
    BtlActAPose * __ptr32 __uptr pose;
    s32 falling;
    s32 steer;
    f32 speed;
    f32 turn;

    if (phase == 0) {
        pose = BtlChar_GetPos(chr);
        BtlAnim_Play(chr, 0x6E, 0x999999p-26f);
        BtlChar_ClearFlag(chr, 0xE);
        BtlCharSnd_PlayCommon(chr, 0x2E);
        pose->vspeed = 0x0p0f;
        if (BtlChar_TestFlag(chr, 5) && __builtin_fabsf(BtlOpp_GetYawFromFacing(chr)) < BtlMoveParam_GetAngle58(chr)) {
            turn = 0xc90fdap-22f;
            BtlMove_TurnYaw(chr, 2, turn);
            BtlMove_TurnPitch(chr, 1, turn);
            pose->pitch = BtlUtil_ClampF(pose->pitch, (-0xb4f4aap-23f), (-0xf14637p-25f));
            chr->work[0] |= 1;
        } else {
            BtlMove_SetHeading(chr, pose->yaw, (-0xa0d97ap-24f));
        }
    }
    if (phase == 1) {
        speed = BtlMoveParam_GetSpeed(chr, 4);
        falling = 0;
        steer = 1;
        switch (BtlAnim_GetId(chr)) {
            case 0x6E:
                BtlAnim_AdvanceThen(chr, 0x6F, 0x0p0f, 0);
                break;
            case 0x6F:
                if (BtlAnim_AdvanceThen(chr, 0x70, 0x0p0f, 0)) {
                    BtlCharSnd_PlayCommon(chr, 0x2F);
                    BtlChar_SetVibration(chr, 0x800000p-23f, 0x999999p-25f);
                }
                BtlAct_SetChargeFromAnim(chr);
                break;
            case 0x70:
                if (BtlAnim_Advance(chr, 0)) {
                    BtlAct_Request(chr, 0xB);
                }
                if (BtlAnim_IsNew(chr)) {
                    BtlAct_PlayPickedVoice(chr);
                }
                speed = 0x0p0f;
                falling = 1;
                if (BtlChar_TestFlag(chr, 0x5B)) {
                    BtlChar_GetPos(chr)->speed = speed;
                } else if (BtlChar_TestFlag(chr, 0x5C) || BtlChar_TestFlag(chr, 0x5D)) {
                    steer = 0;
                    if (BtlMove_IsBlockedByOpponent(chr)) {
                        BtlChar_GetPos(chr)->speed = speed;
                    }
                }
                break;
        }
        BtlMove_Step(chr, ((chr->work[0] & 1) && steer) ? 2 : 6, 6, 3, speed, 0xed0979p-24f);
        if (falling && !BtlChar_TestFlag(chr, 0xE)) {
            BtlMove_Fall(chr);
        } else {
            BtlMove_BrakeVertical(chr);
        }
        BtlChar_SetFlag(chr, 0xD5);
        if (BtlChar_TestFlag(chr, 0x11)) {
            BtlChar_SetHeldFlag(chr, 0xE);
        }
        BtlChar_SetFxBit(chr, 0x3A);
    }
    if (phase == 2) {
        switch (BtlAnim_GetId(chr)) {
            case 0x6E:
                break;
            case 0x6F:
                if (BtlInput_TestAction(chr, 0x41, 1)) {
                    BtlAnim_Request(chr, 0x70, 0x0p0f);
                }
                break;
            case 0x70:
                if (BtlChar_TestFlag(chr, 0x5B)) {
                    if (BtlParam_GetFlags2(chr) & 0x400000) {
                        BtlColl_AddActionBit(chr, 0x5F);
                        if (BtlInput_TestAction(chr, 0x50, 1)) {
                            BtlAct_SetQueue(chr, 0, 0x5F);
                            *cancelAt = 0x999999p-25f;
                        }
                    }
                    if (BtlDecide_Attack(chr, 1)) {
                        *cancelAt = 0x999999p-24f;
                    }
                    if (BtlAct_HasQueued(chr)) {
                        if (*cancelAt < BtlAnim_GetProgress(chr)) {
                            ({ __auto_type __r2l66 = (BtlAct_GetQueued(chr)); __auto_type __r2l67 = (chr); BtlAct_Request(__r2l67, __r2l66); });
                        }
                    }
                }
                BtlAct_CancelOnOppC9(chr, 0x999999p-24f);
                break;
        }
    }
}


s32 BtlAct_SmashVanishHandler(BtlActAChr *chr, s32 phase) {
    s32 * __ptr32 __uptr anim = &chr->work[4];
    s32 * __ptr32 __uptr step = &chr->work[2];
    f32 * __ptr32 __uptr lead = &chr->workF[0];
    s32 * __ptr32 __uptr count = &chr->work[3];
    BtlActAObj * __ptr32 __uptr obj;
    s32 move;
    s32 a;
    f32 turn;

    if (phase == 0) {
        switch (BtlAct_GetCurrent(chr)) {
            case 0x5A:
                *anim = 0x65;
                break;
            case 0x5B:
                *anim = 0x68;
                break;
            case 0x5C:
                *anim = 0x5F;
                break;
            case 0x5D:
                *anim = 0x62;
                break;
        }
        switch (BtlAct_GetPrev(chr)) {
            case 0x47:
            case 0x48:
            case 0x49:
            case 0x4A:
            case 0x4B:
            case 0x4C:
                BtlChar_PlayVoice(chr, 0x1D);
                break;
            default:
                BtlChar_PlayVoice(chr, 5);
                break;
        }
        BtlChar_SetFxBit(chr, 0xC);
        BtlCharSnd_PlayCommon(chr, 0x20);
        BtlChar_SetSmallVibration(chr, 0xccccccp-26f);
        BtlChar_GetPos(chr)->speed = 0x0p0f;
        BtlChar_GetPos(chr)->vspeed = 0x0p0f;
        BtlChar_SetHeldFlag(chr, 0xE);
        chr->unkD70++;
        chr->attackId = BtlAct_GetCurrent(chr);
    }
    if (phase == 1) {
        obj = BtlChar_GetObj(chr);
        switch (*step) {
            case 0:
                BtlAnim_Advance(chr, 0);
                (*count)++;
                if (*count == 1) {
                    BtlAnim_PlaySub(chr, *anim);
                    *lead += obj->unkBDC * 0xf00000p-19f / 0xf00000p-18f;
                }
                if (*count == 2) {
                    BtlAnim_PlaySub(chr, *anim + 2);
                    a = BtlObjAnim_QueryEvent(obj, 1, 1, 0);
                    a += BtlObjAnim_QueryEvent(obj, 2, 1, 0);
                    *lead += (f32)a * 0x800000p-24f * 0xf00000p-19f / 0xf00000p-18f;
                    *lead = Port_floorf(*lead + 0x800000p-24f);
                }
                if (*count >= 4) {
                    BtlChar_SetFlag(chr, 0xB);
                }
                if (*count >= 8) {
                    *count = 0;
                    (*step)++;
                }
                break;
            case 1:
                BtlMove_SnapToOpponent(chr);
                BtlChar_SetFlag(chr, 0xB);
                BtlChar_SetFlag(chr, 0xCC);
                (*step)++;
                break;
            case 2:
                turn = 0xc90fdap-22f;
                BtlMove_WarpAheadOfOpponent(chr, *lead);
                BtlMove_TurnYaw(chr, 2, turn);
                BtlMove_TurnPitch(chr, 1, turn);
                BtlMove_TurnModelYaw(chr, turn, 0x800000p-23f);
                BtlMove_SetDirection(chr, 3);
                BtlChar_SetFlag(chr, 0x3F);
                BtlChar_SetFlag(chr, 0xB);
                BtlAnim_Request(chr, *anim, 0x0p0f);
                BtlChar_SetFxBit(chr, 0xD);
                BtlChar_SetFlag(chr, 0xCC);
                BtlChar_SetFlag(chr, 0x24);
                (*step)++;
                break;
            case 3:
                move = 1;
                switch (BtlAnim_GetId(chr)) {
                    case 0x5F:
                    case 0x62:
                    case 0x65:
                    case 0x68:
                        ({ __auto_type __r2l68 = (0x0p0f); __auto_type __r2l69 = (BtlAnim_GetId(chr) + 2); __auto_type __r2l70 = (chr); BtlAnim_AdvanceThen(__r2l70, __r2l69, __r2l68, 0); });
                        chr->unkD78 = 0x800000p-23f;
                        if (BtlAnim_GetProgress(chr) < 0xb33333p-24f) {
                            BtlChar_SetFlag(chr, 0xB);
                        }
                        if (BtlAnim_IsNew(chr)) {
                            BtlChar_SetFlag(chr, 0xCD);
                        }
                        break;
                    case 0x61:
                    case 0x64:
                    case 0x67:
                    case 0x6A:
                        if (BtlAnim_Advance(chr, 0)) {
                            switch (BtlOpp_GetSeenAction(chr)) {
                                case 0x89:
                                case 0x8A:
                                case 0x8B:
                                case 0x8C:
                                    BtlAct_Request(chr, 0xC);
                                    break;
                                default:
                                    BtlAct_Request(chr, 0xB);
                                    break;
                            }
                        }
                        BtlAnim_SetObjRate(chr, 0xc00000p-22f);
                        if (BtlChar_TestFlag(chr, 0x5B)) {
                            chr->work[0] |= 1;
                        }
                        move = !BtlChar_TestFlag(chr, 0x5C);
                        break;
                    case 0x60:
                    case 0x63:
                    case 0x66:
                    case 0x69:
                        break;
                }
                if (move) {
                    BtlMove_Step(chr, 2, 1, 5, 0x0p0f, 0xed0979p-24f);
                } else {
                    BtlMove_Step(chr, 6, 6, 5, 0x0p0f, 0xed0979p-24f);
                }
                break;
        }
        BtlChar_SetFxBit(chr, 0x3A);
        BtlChar_SetFlag(chr, 0x89);
    }
    if (phase == 2) {
        if (chr->work[0] & 1) {
            if (BtlChar_TestFlag(chr, 0x5B)) {
                BtlChar_SetFlag(chr, 0x3D);
                if (BtlOpp_GetSeenAction(chr) == 0xD5) {
                    if (!BtlAct_HasQueued(chr)) {
                        BtlDecide_Attack(chr, 0x180000);
                    }
                    if (0xb33333p-24f < BtlAnim_GetProgress(chr)) {
                        ({ __auto_type __r2l71 = (BtlAct_GetQueued(chr)); __auto_type __r2l72 = (chr); BtlAct_Request(__r2l72, __r2l71); });
                    }
                }
            }
        }
    }
}


s32 BtlAct_RushFinishHandler(BtlActAChr *chr, s32 phase) {
    f32 * __ptr32 __uptr cancelAt = &chr->workF[0];
    BtlActAObj * __ptr32 __uptr obj = BtlChar_GetObj(chr);
    BtlActAPose * __ptr32 __uptr pose;
    s32 follow[8];
    s32 anim;
    s32 mode;
    s32 count;
    s32 i;
    f32 speed;
    f32 turn;

    if (phase == 0) {
        anim = 0;
        switch (BtlAct_GetCurrent(chr)) {
            case 0x5E:
                anim = 0x41;
                break;
            case 0x5F:
                anim = 0x44;
                break;
            case 0x60:
                anim = 0x47;
                break;
            case 0x61:
            case 0x62:
                anim = 0x90;
                break;
            case 0x66:
                anim = 0x199;
                break;
            case 0x64:
                anim = 0x56;
                BtlChar_ToggleHeldFlag(chr, 0x8F);
                break;
            case 0x65:
                anim = 0x59;
                BtlChar_ToggleHeldFlag(chr, 0x8F);
                break;
        }
        BtlAnim_Play(chr, anim, 0xccccccp-27f);
        BtlMove_BeginRiseToOpponent(chr);
        BtlCharSnd_PlayCommon(chr, 0x2E);
        if (BtlAct_GetCurrent(chr) == 0x66) {
            chr->unk1354 = BtlAct_StartSub19B(chr);
        }
    }
    if (phase == 1) {
        speed = 0x0p0f;
        mode = 6;
        turn = speed;
        if (BtlChar_TestFlag(chr, 0x81)) {
            speed = 0xed0979p-25f;
            mode = 2;
            turn = 0x80adfbp-28f;
        }
        switch (BtlAnim_GetId(chr)) {
            case 0x41:
            case 0x44:
            case 0x47:
            case 0x56:
            case 0x59:
            case 0x90:
            case 0x199:
                BtlAct_SetChargeAnimStep(chr);
                ({ __auto_type __r2l73 = (0x0p0f); __auto_type __r2l74 = (BtlAnim_GetId(chr) + 1); __auto_type __r2l75 = (chr); BtlAnim_AdvanceThen(__r2l75, __r2l74, __r2l73, 0); });
                break;
            case 0x42:
            case 0x45:
            case 0x48:
            case 0x57:
            case 0x5A:
            case 0x91:
            case 0x19A:
                BtlAct_SetChargeAnimStep(chr);
                ({ __auto_type __r2l76 = (0x0p0f); __auto_type __r2l77 = (BtlAnim_GetId(chr) + 1); __auto_type __r2l78 = (chr); BtlAnim_AdvanceThen(__r2l78, __r2l77, __r2l76, 0); });
                BtlAct_SetChargeFromAnim(chr);
                if (BtlAct_GetCurrent(chr) == 0x66) {
                    if (BtlAnim_IsNew(chr)) {
                        BtlChar_SetFxBit(chr, 0x28);
                    }
                }
                break;
            case 0x43:
            case 0x46:
            case 0x49:
            case 0x58:
            case 0x5B:
            case 0x92:
            case 0x19B:
                speed = 0x0p0f;
                turn = speed;
                mode = 6;
                if (BtlAct_GetCurrent(chr) == 0x66) {
                    if (BtlAnim_IsNew(chr)) {
                        BtlAct_PlayPickedVoice(chr);
                        BtlChar_SetFxBit(chr, 0x29);
                    }
                    BtlChar_SetVibration(chr, 0x800000p-23f, 0xccccccp-27f);
                    ({ __auto_type __r2l79 = (0x0p0f); __auto_type __r2l80 = (BtlAnim_GetId(chr) + 1); __auto_type __r2l81 = (chr); BtlAnim_AdvanceThen(__r2l81, __r2l80, __r2l79, 0); });
                    speed = BtlAtk_GetLaunchSpeed(chr);
                    if (BtlChar_TestFlag(chr, 0x13)) {
                        BtlChar_SetFlag(chr, 0xDC);
                    }
                } else {
                    if (BtlAnim_IsNew(chr)) {
                        BtlAct_PlayPickedVoice(chr);
                        pose = BtlChar_GetPos(chr);
                        pose->speed = BtlAtk_GetLaunchSpeed(chr);
                        if (0xfd70a3p-24f < chr->unkD78) {
                            BtlChar_SetVibration(chr, 0x800000p-23f, 0x999999p-25f);
                        }
                    }
                    if (BtlAnim_Advance(chr, 0)) {
                        BtlAct_Request(chr, 0xB);
                    }
                }
                if (BtlMove_IsBlockedByOpponent(chr)) {
                    if (BtlChar_TestFlag(chr, 0x5B) || BtlChar_TestFlag(chr, 0x5D)) {
                        turn = 0xc90fdap-22f;
                        mode = 2;
                    }
                }
                break;
            case 0x19C:
                if (BtlAnim_IsNew(chr)) {
                    BtlChar_SetFxBit(chr, 0x2A);
                }
                BtlAnim_SetDuration(chr, 0x800000p-24f);
                if (BtlAnim_Advance(chr, 0)) {
                    BtlAct_Request(chr, 0xB);
                }
                speed = 0x0p0f;
                mode = 6;
                turn = speed;
                break;
        }
        BtlMove_TurnYaw(chr, mode, turn);
        BtlMove_TurnPitch(chr, 5, 0xc90fdap-22f);
        BtlMove_TurnModelYaw(chr, 0xa0d97ap-24f, 0x999999p-25f);
        BtlMove_SetDirection(chr, 2);
        BtlMove_Advance(chr, speed, 0xed0979p-24f);
        BtlMove_ApplyGravity(chr);
        BtlChar_SetFlag(chr, 0xD5);
        if (BtlChar_TestFlag(chr, 0x11)) {
            BtlChar_SetHeldFlag(chr, 0xE);
        }
    }
    if (phase == 2) {
        switch (BtlAnim_GetId(chr)) {
            case 0x41:
            case 0x44:
            case 0x47:
            case 0x56:
            case 0x59:
            case 0x90:
            case 0x199:
                break;
            case 0x42:
            case 0x45:
            case 0x48:
            case 0x57:
            case 0x5A:
            case 0x91:
            case 0x19A:
                if (BtlInput_TestAction(chr, 0x43, 1)) {
                    ({ __auto_type __r2l82 = (0x0p0f); __auto_type __r2l83 = (BtlAnim_GetId(chr) + 1); __auto_type __r2l84 = (chr); BtlAnim_Request(__r2l84, __r2l83, __r2l82); });
                }
                break;
            case 0x43:
                if (BtlChar_TestFlag(chr, 0x5B)) {
                    if (BtlOpp_GetSeenAction(chr) == 0xCE) {
                        BtlColl_AddActionBit(chr, 0x34);
                        if (BtlInput_TestAction(chr, 0x2A, 1)) {
                            speed = (f32)BtlObjAnim_QueryEvent(obj, 1, 0, 0);
                            turn = BtlAnim_GetLength(chr);
                            speed += 0xa00000p-19f;
                            speed /= turn;
                            *cancelAt = speed;
                            *cancelAt = BtlUtil_ClampF(*cancelAt, 0xccccccp-26f, 0xccccccp-24f);
                            BtlAct_SetQueue(chr, 0, 0x34);
                        }
                    }
                    if (BtlAct_HasQueued(chr)) {
                        if (*cancelAt < BtlAnim_GetProgress(chr)) {
                            ({ __auto_type __r2l85 = (BtlAct_GetQueued(chr)); __auto_type __r2l86 = (chr); BtlAct_Request(__r2l86, __r2l85); });
                        }
                    }
                }
                BtlAct_CancelOnOppC9(chr, 0x999999p-24f);
                break;
            case 0x46:
            case 0x49:
            case 0x58:
            case 0x5B:
            case 0x92:
                if (BtlChar_TestFlag(chr, 0x5B)) {
                    count = 0;
                    switch (BtlAct_GetCurrent(chr)) {
                        case 0x5E:
                            break;
                        case 0x5F:
                            follow[0] = 0x80;
                            follow[1] = 0x70;
                            count = 2;
                            break;
                        case 0x60:
                            follow[0] = 0x7E;
                            follow[1] = 0x74;
                            count = 2;
                            break;
                        case 0x61:
                            if (0xfd70a3p-24f < chr->unkD78) {
                                follow[0] = 0x73;
                                follow[1] = 0x96;
                                count = 2;
                            }
                            break;
                        case 0x62:
                            follow[0] = 0x82;
                            count = 1;
                            break;
                        case 0x64:
                            follow[0] = 0x99;
                            follow[1] = 0x85;
                            count = 2;
                            break;
                        case 0x65:
                            follow[0] = 0x99;
                            follow[1] = 0x84;
                            count = 2;
                            break;
                    }
                    for (i = 0; i < count; i++) {
                        if (BtlDecide_QueueAttack(chr, follow[i])) {
                            *cancelAt = 0xccccccp-25f;
                            break;
                        }
                    }
                    if (BtlDecide_Attack(chr, 3)) {
                        *cancelAt = 0x999999p-24f;
                    }
                    if (BtlAct_HasQueued(chr)) {
                        if (*cancelAt < BtlAnim_GetProgress(chr)) {
                            ({ __auto_type __r2l87 = (BtlAct_GetQueued(chr)); __auto_type __r2l88 = (chr); BtlAct_Request(__r2l88, __r2l87); });
                        }
                    }
                }
                BtlAct_CancelOnOppC9(chr, 0x999999p-24f);
                break;
            case 0x19B:
                break;
            case 0x19C:
                if (BtlChar_TestFlag(chr, 0x5B)) {
                    if (({ __auto_type __r2l89 = (!(BtlAtk_GetLaunchAngleBOf(chr, 0x86) < 0xb2b8c1p-26f) ? 0x93 : 0xA3); __auto_type __r2l90 = (chr); BtlDecide_QueueAttack(__r2l90, __r2l89); })) {
                        *cancelAt = 0xe66666p-24f;
                    }
                    if (BtlOpp_GetSeenAction(chr) != 0xD5) {
                        if (BtlDecide_Attack(chr, 3)) {
                            *cancelAt = 0x999999p-24f;
                        }
                    }
                    if (BtlAct_HasQueued(chr)) {
                        if (*cancelAt < BtlAnim_GetProgress(chr)) {
                            ({ __auto_type __r2l91 = (BtlAct_GetQueued(chr)); __auto_type __r2l92 = (chr); BtlAct_Request(__r2l92, __r2l91); });
                        }
                    }
                }
                BtlAct_CancelOnOppC9(chr, 0x999999p-24f);
                break;
        }
    }
    if (phase == 3) {
        if (BtlAct_GetCurrent(chr) == 0x66) {
            BtlChar_SetFxBit(chr, 0x2A);
        }
    }
}





# 1 "include/battle/btl_act_b.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/btl_act_b.h" 2
# 14 "include/battle/btl_act_b.h"
typedef struct BtlActBPose {
               Vec4 pos;
               Vec4 rot;
               Vec4 unk20;
               Vec4 unk30;
               Vec4 moved;
               u8 unk50[0x70 - 0x50];
               Vec4 impulse;
               Vec4 dir;
               f32 pitch;
               f32 yaw;
               f32 speed;
               f32 fallSpeed;
               f32 leanX;
               f32 leanZ;
               u8 unkA8[0xB0 - 0xA8];
               Vec4 ground;
               Vec4 groundNormal;
               s32 groundFlags;
} BtlActBPose;


typedef struct BtlActBGauge {
               u8 unk0[0x28];
               s32 unk28;
} BtlActBGauge;


typedef struct BtlActBAttack {
               s32 flags;
               s16 motion[2];
               s8 parts;
               s8 level;
               s8 cut;
               s8 follow[2];
               u8 padD[3];
               f32 rate;
               f32 unk14;
               f32 unk18;
               f32 speed;
               s32 unk20;
} BtlActBAttack;


typedef struct BtlActBObjSub {
                  u8 unk0[0x18060];
                  s32 unk18060;
} BtlActBObjSub;

typedef struct BtlActBObj {
                 u8 unk0[0x1660];
                 BtlActBObjSub * __ptr32 __uptr unk1660;
} BtlActBObj;


typedef struct BtlActBChr {
                 s32 player;
                 s32 pad;
                 s32 side;
                 s32 objId;
                 u8 unk10[0x3D0 - 0x10];
                 s32 work[0x14];

                 u8 unk420[0x964 - 0x420];
                 s32 actionFrame;
                 u8 unk968[0xCF8 - 0x968];
                 BtlActBAttack attack;
                 u8 unkD1C[0xD68 - 0xD1C];
                 s32 unkD68;
                 u8 unkD6C[0xD78 - 0xD6C];
                 f32 unkD78;
                 u8 unkD7C[0xFB8 - 0xD7C];
                 s32 animCycle;
                 u8 unkFBC[0xFC8 - 0xFBC];
                 f32 unkFC8;

                 u8 unkFCC[0xFE0 - 0xFCC];
                 s32 unkFE0;
                 u8 unkFE4[0xFF0 - 0xFE4];
                 s32 unkFF0;
                 u8 unkFF4[0x1000 - 0xFF4];
                 s32 unk1000;
                 u8 unk1004[0x1600 - 0x1004];
} BtlActBChr;


s32 BtlActB_NextVariant(BtlActBChr *chr, s32 n);
void BtlActB_SetReactionFlags(BtlActBChr *chr);
s32 BtlActB_PickDownAnim(BtlActBChr *chr, s32 cur);
void BtlActB_UpdateMashRate(BtlActBChr *chr, f32 *rate, s32 scaled);
s32 BtlActB_TickMemberChange(BtlActBChr *chr, s32 *frames);
# 1845 "/src/src/battle/btl_act_a.c" 2
# 1878 "/src/src/battle/btl_act_a.c"
extern f32 Vec3_Length(Vec4 *v);
extern void Vec3_Normalize(Vec4 *out, Vec4 *in);
extern f32 Vec3_Dot(Vec4 *a, Vec4 *b);
extern s32 Battle_GetMode(void);
extern void BtlEvent_Raise(s32 side, s32 event);
extern f32 BtlUtil_WrapAngle(f32 a);
extern f32 BtlUtil_ClampF(f32 v, f32 lo, f32 hi);
extern f32 BtlUtil_ApproachF(f32 cur, f32 target, f32 step);



extern s32 BtlChar_IsFree(BtlActBChr *chr);
extern s32 BtlChar_IsDead(BtlActBChr *chr);
extern s32 BtlChar_IsStage4Or27(void);



extern s32 BtlChar_TestPrevFlag(BtlActBChr *chr, s32 bit);
extern s32 BtlChar_IsFlagRaised(BtlActBChr *chr, s32 bit);




extern s32 BtlInput_IsHeld(BtlActBChr *chr, u32 mask);
extern s32 BtlInput_IsPressed(BtlActBChr *chr, u32 mask);
# 1924 "/src/src/battle/btl_act_a.c"
extern void BtlMove_MoveVertical(BtlActBChr *chr, f32 speed, f32 accel);


extern void BtlMove_SetLeanZ(BtlActBChr *chr, f32 v);


extern void BtlMove_DeflectAtStageLimit(BtlActBChr *chr, s32 back);
extern s32 BtlMove_IsHeadingIntoFloor(BtlActBChr *chr, f32 angle);
extern s32 BtlMove_IsHeadingIntoWall(BtlActBChr *chr, f32 angle);

extern s32 BtlMember_CountAlive(BtlActBChr *chr);
extern s32 BtlMember_HasKi(BtlActBChr *chr, s32 amount);

extern s32 BtlMember_IsKiEmpty(BtlActBChr *chr);
extern f32 BtlMember_GetHealthRatio(BtlActBChr *chr);


extern void BtlCharSnd_PlayBank8(BtlActBChr *chr, s32 id);
extern void BtlCharSnd_StopCommon(BtlActBChr *chr, s32 id);

extern s32 BtlOpp_GetSeenUnk964(BtlActBChr *chr);
extern f32 BtlOpp_GetPitchAdjusted(BtlActBChr *chr);
# 1954 "/src/src/battle/btl_act_a.c"
extern f32 BtlAct_GetGroundY(BtlActBChr *chr);

extern f32 BtlAct_GetFramesToGround(BtlActBChr *chr);
extern s32 BtlAct_IsAirMotion(BtlActBChr *chr, s32 useSaved);
extern s32 BtlAct_IsAttackId(s32 id);
extern void BtlAct_LatchAttack(BtlActBChr *chr);
# 1971 "/src/src/battle/btl_act_a.c"
extern s32 BtlAct_GetChainAction(BtlActBChr *chr, s32 kind);

extern s32 BtlParam_GetUnk88(BtlActBChr *chr, s32 which);
extern s32 BtlParam_GetKiDrain67(BtlActBChr *chr);


extern s32 BtlAct_GetIdleFollowUp(BtlActBChr *chr);
extern s32 BtlAct_GetDownAction(BtlActBChr *chr);
extern s32 BtlParam_CanFly(BtlActBChr *chr);
extern f32 BtlCharApi_GetHeight(s32 objId);
extern s32 BtlAct_QueueFlag21Action(BtlActBChr *chr);
extern s32 BtlAct_QueueFlag21ActionB(BtlActBChr *chr);

extern s32 BtlParam_GetRecoverKiCost(BtlActBChr *chr);
extern s32 BtlMember_Damage(BtlActBChr *chr, s32 amount, s32 flags);
extern void BtlCharApi_ShakeCamsNear(Vec4 *pos, f32 near, f32 far, f32 arg3, f32 arg4);
extern void BtlCharApi_RumbleNear(Vec4 *pos, f32 near, f32 far, f32 power, f32 time);
extern BtlActBGauge *BtlMember_GetActiveGauge(BtlActBChr *chr);
extern s32 BtlAct_CheckRecoveryInput(BtlActBChr *chr, s32 arg);
extern f32 BtlStage_GetBottom(void);



s32 BtlAct_Action63(BtlActBChr *chr, s32 phase) {
    if (phase == 0) {
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 anim, f32 blend))BtlAnim_Play))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 anim, f32 blend))BtlAnim_Play)))(chr, 0x93, 0xccccccp-27f);
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr))BtlMove_BeginRiseToOpponent))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr))BtlMove_BeginRiseToOpponent)))(chr);
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr))BtlAct_PlayPickedVoice))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr))BtlAct_PlayPickedVoice)))(chr);
    }
    if (phase == 1) {
        if (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 flags))BtlAnim_Advance))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 flags))BtlAnim_Advance)))(chr, 0)) {
            ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request)))(chr, 0xB);
        }
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 yawMode, s32 pitchMode, s32 dirMode, f32 speed, f32 accel))BtlMove_Step))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 yawMode, s32 pitchMode, s32 dirMode, f32 speed, f32 accel))BtlMove_Step)))(chr, 6, 5, 2, 0x0p0f, 0xed0979p-24f);
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr))BtlMove_ApplyGravity))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr))BtlMove_ApplyGravity)))(chr);
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0xD5);
        if (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag)))(chr, 0x11)) {
            ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetHeldFlag))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetHeldFlag)))(chr, 0xE);
        }
    }
    if (phase == 2) {
        ((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, u32 mask))BtlDecide_Attack))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, u32 mask))BtlDecide_Attack)))(chr, 3);
        if (((__typeof__(*(((f32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAnim_GetProgress))) *)(((f32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAnim_GetProgress)))(chr) > 0xe66666p-24f) {
            ({ __auto_type __r2l93 = (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAct_GetQueued))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAct_GetQueued)))(chr)); __auto_type __r2l94 = (chr); ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request)))(__r2l94, __r2l93); });
        }
    }
}
# 2040 "/src/src/battle/btl_act_a.c"
s32 BtlAct_AttackHandler(BtlActBChr *chr, s32 phase) {
    BtlActBAttack * __ptr32 __uptr atk = &chr->attack;
    s32 * __ptr32 __uptr part = &chr->work[2];
    BtlActBPose * __ptr32 __uptr pos;
    s32 cut;
    s32 homing;
    f32 speed;
    f32 accel;

    if (phase == 0) {
        BtlAct_LatchAttack(chr);
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 anim, f32 blend))BtlAnim_Play))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 anim, f32 blend))BtlAnim_Play)))(chr, atk->motion[0], 0x999999p-26f);
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr))BtlMove_BeginRiseToOpponent))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr))BtlMove_BeginRiseToOpponent)))(chr);
        pos = ((__typeof__(*(((BtlActBPose * __ptr32 __uptr (* __ptr32 __uptr )(BtlActBChr *chr))BtlChar_GetPos))) *)(((BtlActBPose * __ptr32 __uptr (* __ptr32 __uptr )(BtlActBChr *chr))BtlChar_GetPos)))(chr);
        pos->speed = ((__typeof__(*(((f32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAtk_GetLaunchSpeed))) *)(((f32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAtk_GetLaunchSpeed)))(chr);
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr))BtlAct_PlayPickedVoice))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr))BtlAct_PlayPickedVoice)))(chr);
        if (atk->flags & 0x80) {
            ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0xCD);
        }
        if (atk->cut >= 0) {
            cut = 0;
            if (!BtlAct_IsAttackId(((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlOpp_GetSeenAction))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlOpp_GetSeenAction)))(chr)) || chr->actionFrame < BtlOpp_GetSeenUnk964(chr)) {
                cut = 1;
            }
            if (cut) {
                ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 table, s32 index))ChrCam_RequestCut))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 table, s32 index))ChrCam_RequestCut)))(chr, 1, atk->cut);
                ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x27);
            }
        }
        switch (atk->level) {
            case 1:
            case 2:
            case 3:
                ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFxBit))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFxBit)))(chr, 0xD);
                break;
        }
    }
    if (phase == 1) {
        chr->unkD78 = 0x800000p-23f;
        if (*part < atk->parts - 1) {
            ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, f32 step))BtlAnim_SetStep))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, f32 step))BtlAnim_SetStep)))(chr, atk->rate * 0x800000p-22f);
            if (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 next, f32 blend, s32 flags))BtlAnim_AdvanceThen))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 next, f32 blend, s32 flags))BtlAnim_AdvanceThen)))(chr, atk->motion[*part + 1], 0x0p0f, 0)) {
                (*part)++;
            }
        } else if (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 flags))BtlAnim_Advance))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 flags))BtlAnim_Advance)))(chr, 0)) {
            ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, BtlActBAttack *atk))BtlAct_RequestAttackEnd))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, BtlActBAttack *atk))BtlAct_RequestAttackEnd)))(chr, atk);
        }
        if (atk->speed < 0xd1b717p-37f) {
            speed = 0x0p0f;
            accel = 0xed0979p-24f;
            homing = 0;
        } else {
            speed = atk->speed;
            accel = 0x9c4000p-10f;
            homing = 1;
        }
        if (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag)))(chr, 0x5B)) {
            speed = 0x0p0f;
            ((__typeof__(*(((BtlActBPose * __ptr32 __uptr (* __ptr32 __uptr )(BtlActBChr *chr))BtlChar_GetPos))) *)(((BtlActBPose * __ptr32 __uptr (* __ptr32 __uptr )(BtlActBChr *chr))BtlChar_GetPos)))(chr)->speed = speed;
        }
        if (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag)))(chr, 0x5C) || ((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag)))(chr, 0x5D)) {
            speed = 0x0p0f;
            accel = 0xed0979p-24f;
            homing = 0;
            if (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlMove_IsBlockedByOpponent))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlMove_IsBlockedByOpponent)))(chr)) {
                ((__typeof__(*(((BtlActBPose * __ptr32 __uptr (* __ptr32 __uptr )(BtlActBChr *chr))BtlChar_GetPos))) *)(((BtlActBPose * __ptr32 __uptr (* __ptr32 __uptr )(BtlActBChr *chr))BtlChar_GetPos)))(chr)->speed = speed;
            }
        }
        if (homing) {
            ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 yawMode, s32 pitchMode, s32 dirMode, f32 speed, f32 accel))BtlMove_Step))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 yawMode, s32 pitchMode, s32 dirMode, f32 speed, f32 accel))BtlMove_Step)))(chr, 2, 1, 3, speed, accel);
        } else {
            ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 yawMode, s32 pitchMode, s32 dirMode, f32 speed, f32 accel))BtlMove_Step))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 yawMode, s32 pitchMode, s32 dirMode, f32 speed, f32 accel))BtlMove_Step)))(chr, 6, 6, 3, speed, accel);
        }
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr))BtlMove_ApplyGravity))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr))BtlMove_ApplyGravity)))(chr);
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, f32 rate))BtlAnim_SetObjRate))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, f32 rate))BtlAnim_SetObjRate)))(chr, 0x800000p-22f);
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0xD5);
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFxBit))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFxBit)))(chr, 0x3A);
        if (atk->flags & 0x40) {
            if (BtlChar_IsFlagRaised(chr, 0x5B)) {
                if (atk->cut >= 0) {
                    ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr))ChrCam_EndCut))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr))ChrCam_EndCut)))(chr);
                }
            }
        }
    }
    if (phase == 2) {
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, BtlActBAttack *atk))BtlAct_DecideAttackFollow))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, BtlActBAttack *atk))BtlAct_DecideAttackFollow)))(chr, atk);
    }
}





s32 BtlAct_Action67to69(BtlActBChr *chr, s32 phase) {
    if (phase == 0) {
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 anim, f32 blend))BtlAnim_Play))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 anim, f32 blend))BtlAnim_Play)))(chr, 0xF7, 0x999999p-26f);
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 kind))BtlChar_PlayVoice))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 kind))BtlChar_PlayVoice)))(chr, 5);
    }
    if (phase == 1) {
        ({ __auto_type __r2l95 = (BtlParam_GetKiDrain67(chr)); __auto_type __r2l96 = (chr); ((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 amount, s32 force))BtlMember_SpendKi))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 amount, s32 force))BtlMember_SpendKi)))(__r2l96, __r2l95, 0); });
        if (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 flags))BtlAnim_Advance))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 flags))BtlAnim_Advance)))(chr, 0)) {
            if (BtlMember_IsKiEmpty(chr)) {
                ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request)))(chr, 0x38);
            }
            if (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 id, s32 want))BtlInput_TestAction))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 id, s32 want))BtlInput_TestAction)))(chr, 0x22, 0)) {
                ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request)))(chr, 0xB);
            }
        }
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 yawMode, s32 pitchMode, s32 dirMode, f32 speed, f32 accel))BtlMove_Step))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 yawMode, s32 pitchMode, s32 dirMode, f32 speed, f32 accel))BtlMove_Step)))(chr, 6, 6, 7, 0x0p0f, 0xed0979p-24f);
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr))BtlMove_ApplyGravity))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr))BtlMove_ApplyGravity)))(chr);
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0xD5);
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, f32 power, f32 seconds))BtlChar_SetVibration))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, f32 power, f32 seconds))BtlChar_SetVibration)))(chr, 0xb33333p-24f, 0xccccccp-27f);
        if (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag)))(chr, 0x11)) {
            ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetHeldFlag))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetHeldFlag)))(chr, 0xE);
        }
        if (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAct_GetCurrent))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAct_GetCurrent)))(chr) == 0x67 && chr->actionFrame < 10) {
            ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x4E);
        }
    }
    if (phase == 2) {
        if (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag)))(chr, 0x70)) {
            switch (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAct_GetCurrent))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAct_GetCurrent)))(chr)) {
                case 0x67:
                case 0x68:
                    ({ __auto_type __r2l215 = (({ __auto_type __r2l97 = (BtlParam_GetUnk88(chr, 0)); __auto_type __r2l98 = (chr); BtlAct_GetChainAction(__r2l98, __r2l97); })); __auto_type __r2l216 = (chr); ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request)))(__r2l216, __r2l215); });
                    break;
                case 0x69:
                    ({ __auto_type __r2l217 = (({ __auto_type __r2l99 = (BtlParam_GetUnk88(chr, 1)); __auto_type __r2l100 = (chr); BtlAct_GetChainAction(__r2l100, __r2l99); })); __auto_type __r2l218 = (chr); ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request)))(__r2l218, __r2l217); });
                    break;
            }
        }
    }
}



s32 BtlAct_Action6A(BtlActBChr *chr, s32 phase) {
    if (phase == 0) {
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 anim, f32 blend))BtlAnim_Play))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 anim, f32 blend))BtlAnim_Play)))(chr, 0xF8, 0x999999p-26f);
        ((__typeof__(*(((BtlActBPose * __ptr32 __uptr (* __ptr32 __uptr )(BtlActBChr *chr))BtlChar_GetPos))) *)(((BtlActBPose * __ptr32 __uptr (* __ptr32 __uptr )(BtlActBChr *chr))BtlChar_GetPos)))(chr)->speed = 0x9425ecp-20f;
    }
    if (phase == 1) {
        if (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 flags))BtlAnim_Advance))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 flags))BtlAnim_Advance)))(chr, 0)) {
            ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request)))(chr, 0xB);
        }
        chr->unkD78 = 0x800000p-23f;
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 yawMode, s32 pitchMode, s32 dirMode, f32 speed, f32 accel))BtlMove_Step))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 yawMode, s32 pitchMode, s32 dirMode, f32 speed, f32 accel))BtlMove_Step)))(chr, 2, 5, 2, 0x0p0f, 0xed0979p-24f);
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr))BtlMove_ApplyGravity))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr))BtlMove_ApplyGravity)))(chr);
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0xD5);
        if (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag)))(chr, 0x11)) {
            ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetHeldFlag))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetHeldFlag)))(chr, 0xE);
        }
    }
    if (phase == 2) {
        if (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag)))(chr, 0x5B)) {
            ((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 attack))BtlDecide_QueueAttack))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 attack))BtlDecide_QueueAttack)))(chr, 0xA2);
            if (((__typeof__(*(((f32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAnim_GetProgress))) *)(((f32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAnim_GetProgress)))(chr) > 0x999999p-24f) {
                ({ __auto_type __r2l101 = (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAct_GetQueued))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAct_GetQueued)))(chr)); __auto_type __r2l102 = (chr); ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request)))(__r2l102, __r2l101); });
            }
        }
    }
}
# 2217 "/src/src/battle/btl_act_a.c"
void BtlAct_AttackDashHandler(BtlActBChr *chr, s32 phase) {
    BtlActBAttack * __ptr32 __uptr atk = &chr->attack;
    s32 * __ptr32 __uptr frames = &chr->work[2];
    f32 lean;
    f32 accel;
    f32 speed;
    f32 pitch;
    s32 end;

    if (phase == 0) {
        BtlAct_LatchAttack(chr);
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 anim, f32 blend))BtlAnim_Play))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 anim, f32 blend))BtlAnim_Play)))(chr, 0x197, 0x0p0f);
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr))BtlAct_PlayPickedVoice))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr))BtlAct_PlayPickedVoice)))(chr);
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetHeldFlag))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetHeldFlag)))(chr, 0xE);
        ({ __auto_type __r2l103 = (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlParam_GetDashSound))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlParam_GetDashSound)))(chr)); __auto_type __r2l104 = (chr); ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 sound))BtlCharSnd_PlayCommon))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 sound))BtlCharSnd_PlayCommon)))(__r2l104, __r2l103); });
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetHeldFlag))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetHeldFlag)))(chr, 0x4F);
        if (atk->flags & 0x80) {
            ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0xCD);
        }
        if (atk->cut >= 0) {
            ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 table, s32 index))ChrCam_RequestCut))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 table, s32 index))ChrCam_RequestCut)))(chr, 1, atk->cut);
        }
        switch (atk->level) {
            case 1:
            case 2:
            case 3:
                ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFxBit))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFxBit)))(chr, 0xD);
                break;
        }
    }
    if (phase == 1) {
        lean = 0x0p0f;
        accel = 0xed0979p-24f;
        speed = 0x0p0f;
        switch (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAnim_GetId))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAnim_GetId)))(chr)) {
            case 0x197:
                ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 flags))BtlAnim_AdvanceLoop))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 flags))BtlAnim_AdvanceLoop)))(chr, 0);
                speed = atk->speed;
                lean = 0x800000p-23f;
                accel = 0x9c4000p-10f;
                ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFxBit))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFxBit)))(chr, 9);
                break;
            case 0x198:
                ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, f32 seconds))BtlAnim_SetDuration))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, f32 seconds))BtlAnim_SetDuration)))(chr, 0x999999p-25f);
                if (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 flags))BtlAnim_Advance))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 flags))BtlAnim_Advance)))(chr, 0)) {
                    ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, BtlActBAttack *atk))BtlAct_RequestAttackEnd))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, BtlActBAttack *atk))BtlAct_RequestAttackEnd)))(chr, atk);
                }
                ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x3F);
                lean = 0x800000p-23f - ((__typeof__(*(((f32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAnim_GetProgress))) *)(((f32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAnim_GetProgress)))(chr);
                break;
        }
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 yawMode, s32 pitchMode, s32 dirMode, f32 speed, f32 accel))BtlMove_Step))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 yawMode, s32 pitchMode, s32 dirMode, f32 speed, f32 accel))BtlMove_Step)))(chr, 6, 6, 3, speed, accel);
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr))BtlMove_ApplyGravity))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr))BtlMove_ApplyGravity)))(chr);
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x1A);
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0xD5);
        pitch = ((__typeof__(*(((BtlActBPose * __ptr32 __uptr (* __ptr32 __uptr )(BtlActBChr *chr))BtlChar_GetPos))) *)(((BtlActBPose * __ptr32 __uptr (* __ptr32 __uptr )(BtlActBChr *chr))BtlChar_GetPos)))(chr)->pitch;
        ({ __auto_type __r2l219 = (({ __auto_type __r2l105 = (pitch + 0xc90fdap-24f); __auto_type __r2l106 = (pitch - 0xc90fdap-24f); __auto_type __r2l107 = (BtlOpp_GetPitchAdjusted(chr)); BtlUtil_ClampF(__r2l107, __r2l106, __r2l105); }) * lean); __auto_type __r2l220 = (chr); ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, f32 v))BtlMove_SetLeanX))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, f32 v))BtlMove_SetLeanX)))(__r2l220, __r2l219); });
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x28);
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFxBit))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFxBit)))(chr, 0x3A);
        if (atk->flags & 0x40) {
            if (BtlChar_IsFlagRaised(chr, 0x5B)) {
                if (atk->cut >= 0) {
                    ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr))ChrCam_EndCut))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr))ChrCam_EndCut)))(chr);
                }
            }
        }
    }
    if (phase == 2) {
        switch (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAnim_GetId))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAnim_GetId)))(chr)) {
            case 0x197:
                end = 0;
                if (++*frames > 20) {
                    end = 1;
                    ((__typeof__(*(((BtlActBPose * __ptr32 __uptr (* __ptr32 __uptr )(BtlActBChr *chr))BtlChar_GetPos))) *)(((BtlActBPose * __ptr32 __uptr (* __ptr32 __uptr )(BtlActBChr *chr))BtlChar_GetPos)))(chr)->speed *= 0x800000p-24f;
                }
                if (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag)))(chr, 0x5B) || ((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag)))(chr, 0x5D)) {
                    end = 1;
                    ((__typeof__(*(((BtlActBPose * __ptr32 __uptr (* __ptr32 __uptr )(BtlActBChr *chr))BtlChar_GetPos))) *)(((BtlActBPose * __ptr32 __uptr (* __ptr32 __uptr )(BtlActBChr *chr))BtlChar_GetPos)))(chr)->speed = 0x0p0f;
                }
                if (end) {
                    ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 anim, f32 blend))BtlAnim_Request))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 anim, f32 blend))BtlAnim_Request)))(chr, 0x198, 0x0p0f);
                    ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_ClearFlag))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_ClearFlag)))(chr, 0x4F);
                }
                break;
            case 0x198:
                ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, BtlActBAttack *atk))BtlAct_DecideAttackFollow))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, BtlActBAttack *atk))BtlAct_DecideAttackFollow)))(chr, atk);
                break;
        }
    }
    if (phase == 3) {
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_ClearFlag))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_ClearFlag)))(chr, 0x4F);
    }
}






void BtlAct_AttackVolleyDashHandler(BtlActBChr *chr, s32 phase) {
    BtlActBAttack * __ptr32 __uptr atk = &chr->attack;
    s32 * __ptr32 __uptr pause = &chr->work[3];
    s32 * __ptr32 __uptr bursts = &chr->work[4];
    s32 * __ptr32 __uptr frames = &chr->work[2];
    f32 speed;
    f32 accel;
    f32 lean;
    s32 end;
    s32 more;

    if (phase == 0) {
        BtlAct_LatchAttack(chr);
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 anim, f32 blend))BtlAnim_Play))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 anim, f32 blend))BtlAnim_Play)))(chr, 0x2D, 0x999999p-26f);
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr))BtlAct_PlayPickedVoice))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr))BtlAct_PlayPickedVoice)))(chr);
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, f32 power, f32 seconds))BtlChar_SetVibration))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, f32 power, f32 seconds))BtlChar_SetVibration)))(chr, 0x800000p-23f, 0x999999p-25f);
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetHeldFlag))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetHeldFlag)))(chr, 0xE);
        if (atk->flags & 0x80) {
            ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0xCD);
        }
        if (atk->cut >= 0) {
            ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 table, s32 index))ChrCam_RequestCut))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 table, s32 index))ChrCam_RequestCut)))(chr, 1, atk->cut);
        }
        switch (atk->level) {
            case 1:
            case 2:
            case 3:
                ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFxBit))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFxBit)))(chr, 0xD);
                break;
        }
    }
    if (phase == 1) {
        speed = 0x0p0f;
        accel = 0xed0979p-24f;
        lean = 0x0p0f;
        switch (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAnim_GetId))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAnim_GetId)))(chr)) {
            case 0x2D:
                ((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 next, f32 blend, s32 flags))BtlAnim_AdvanceThen))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 next, f32 blend, s32 flags))BtlAnim_AdvanceThen)))(chr, 0x19, 0xccccccp-27f, 0);
                speed = 0x0p0f;
                break;
            case 0x19:
                ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 flags))BtlAnim_AdvanceLoop))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 flags))BtlAnim_AdvanceLoop)))(chr, 0);
                speed = atk->speed;
                accel = 0x9c4000p-10f;
                lean = 0x800000p-23f;
                if (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAnim_IsNew))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAnim_IsNew)))(chr)) {
                    ({ __auto_type __r2l108 = (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlParam_GetDashSound))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlParam_GetDashSound)))(chr)); __auto_type __r2l109 = (chr); ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 sound))BtlCharSnd_PlayCommon))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 sound))BtlCharSnd_PlayCommon)))(__r2l109, __r2l108); });
                    ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetHeldFlag))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetHeldFlag)))(chr, 0x4F);
                }
                ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFxBit))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFxBit)))(chr, 9);
                ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFxBit))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFxBit)))(chr, 4);
                break;
            case 0x1A:
                ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, f32 seconds))BtlAnim_SetDuration))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, f32 seconds))BtlAnim_SetDuration)))(chr, 0x999999p-25f);
                if (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 flags))BtlAnim_Advance))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 flags))BtlAnim_Advance)))(chr, 0)) {
                    ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, BtlActBAttack *atk))BtlAct_RequestAttackEnd))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, BtlActBAttack *atk))BtlAct_RequestAttackEnd)))(chr, atk);
                }
                speed = 0x0p0f;
                lean = 0x800000p-23f - ((__typeof__(*(((f32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAnim_GetProgress))) *)(((f32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAnim_GetProgress)))(chr);
                ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_ClearFlag))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_ClearFlag)))(chr, 0x4F);
                if (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlMove_IsBlockedByOpponent))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlMove_IsBlockedByOpponent)))(chr)) {
                    ((__typeof__(*(((BtlActBPose * __ptr32 __uptr (* __ptr32 __uptr )(BtlActBChr *chr))BtlChar_GetPos))) *)(((BtlActBPose * __ptr32 __uptr (* __ptr32 __uptr )(BtlActBChr *chr))BtlChar_GetPos)))(chr)->speed = speed;
                }
                break;
        }
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 yawMode, s32 pitchMode, s32 dirMode, f32 speed, f32 accel))BtlMove_Step))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 yawMode, s32 pitchMode, s32 dirMode, f32 speed, f32 accel))BtlMove_Step)))(chr, 2, 1, 3, speed, accel);
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr))BtlMove_ApplyGravity))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr))BtlMove_ApplyGravity)))(chr);
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x1A);
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0xD5);
        ({ __auto_type __r2l110 = (((__typeof__(*(((BtlActBPose * __ptr32 __uptr (* __ptr32 __uptr )(BtlActBChr *chr))BtlChar_GetPos))) *)(((BtlActBPose * __ptr32 __uptr (* __ptr32 __uptr )(BtlActBChr *chr))BtlChar_GetPos)))(chr)->pitch * lean); __auto_type __r2l111 = (chr); ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, f32 v))BtlMove_SetLeanX))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, f32 v))BtlMove_SetLeanX)))(__r2l111, __r2l110); });
        if (atk->flags & 0x40) {
            if (BtlChar_IsFlagRaised(chr, 0x5B)) {
                if (atk->cut >= 0) {
                    ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr))ChrCam_EndCut))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr))ChrCam_EndCut)))(chr);
                }
            }
        }
    }
    if (phase == 2) {
        switch (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAnim_GetId))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAnim_GetId)))(chr)) {
            case 0x19:
                end = 0;
                if (!((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag)))(chr, 0x4F)) {
                    if (*pause > 0) {
                        if (--*pause <= 0) {
                            ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetHeldFlag))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetHeldFlag)))(chr, 0x4F);
                        }
                    } else {
                        *pause = 2;
                        more = ++*bursts < 4;
                        end = !more;
                    }
                }
                if (++*frames > 23) {
                    end = 1;
                }
                if (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag)))(chr, 0x5C)) {
                    end = 1;
                }
                if (end) {
                    ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 anim, f32 blend))BtlAnim_Request))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 anim, f32 blend))BtlAnim_Request)))(chr, 0x1A, 0x999999p-26f);
                }
                break;
            case 0x1A:
                ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, BtlActBAttack *atk))BtlAct_DecideAttackFollow))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, BtlActBAttack *atk))BtlAct_DecideAttackFollow)))(chr, atk);
                break;
            case 0x2D:
                break;
        }
    }
    if (phase == 3) {
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_ClearFlag))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_ClearFlag)))(chr, 0x4F);
    }
}





s32 BtlAct_Action6Bto6F(BtlActBChr *chr, s32 phase) {
    s32 anim;
    s32 homing;
    f32 speed;
    f32 accel;

    if (phase == 0) {
        anim = 0;
        switch (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAct_GetCurrent))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAct_GetCurrent)))(chr)) {
            case 0x6B:
                anim = 0x67;
                break;
            case 0x6C:
                anim = 0x6A;
                break;
            case 0x6D:
                anim = 0x61;
                break;
            case 0x6E:
                anim = 0x64;
                break;
            case 0x6F:
                anim = 0x5E;
                break;
        }
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 anim, f32 blend))BtlAnim_Play))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 anim, f32 blend))BtlAnim_Play)))(chr, anim, 0xccccccp-27f);
        if (chr->unkD68 > 0) {
            ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 table, s32 index))ChrCam_RequestCut))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 table, s32 index))ChrCam_RequestCut)))(chr, 1, 0x20);
        }
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, f32 power, f32 seconds))BtlChar_SetVibration))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, f32 power, f32 seconds))BtlChar_SetVibration)))(chr, 0x800000p-23f, 0x999999p-25f);
    }
    if (phase == 1) {
        if (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 flags))BtlAnim_Advance))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 flags))BtlAnim_Advance)))(chr, 0)) {
            ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request)))(chr, 0xB);
        }
        speed = 0xde38e2p-20f;
        accel = 0x9c4000p-10f;
        homing = 1;
        if (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag)))(chr, 0x5B)) {
            speed = 0x0p0f;
            ((__typeof__(*(((BtlActBPose * __ptr32 __uptr (* __ptr32 __uptr )(BtlActBChr *chr))BtlChar_GetPos))) *)(((BtlActBPose * __ptr32 __uptr (* __ptr32 __uptr )(BtlActBChr *chr))BtlChar_GetPos)))(chr)->speed = speed;
        }
        if (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag)))(chr, 0x5C) || ((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag)))(chr, 0x5D)) {
            speed = 0x0p0f;
            accel = 0xed0979p-24f;
            homing = 0;
            if (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlMove_IsBlockedByOpponent))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlMove_IsBlockedByOpponent)))(chr)) {
                ((__typeof__(*(((BtlActBPose * __ptr32 __uptr (* __ptr32 __uptr )(BtlActBChr *chr))BtlChar_GetPos))) *)(((BtlActBPose * __ptr32 __uptr (* __ptr32 __uptr )(BtlActBChr *chr))BtlChar_GetPos)))(chr)->speed = speed;
            }
        }
        if (homing) {
            ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 yawMode, s32 pitchMode, s32 dirMode, f32 speed, f32 accel))BtlMove_Step))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 yawMode, s32 pitchMode, s32 dirMode, f32 speed, f32 accel))BtlMove_Step)))(chr, 2, 1, 3, speed, accel);
        } else {
            ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 yawMode, s32 pitchMode, s32 dirMode, f32 speed, f32 accel))BtlMove_Step))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 yawMode, s32 pitchMode, s32 dirMode, f32 speed, f32 accel))BtlMove_Step)))(chr, 6, 6, 3, speed, accel);
        }
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr))BtlMove_ApplyGravity))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr))BtlMove_ApplyGravity)))(chr);
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, f32 rate))BtlAnim_SetObjRate))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, f32 rate))BtlAnim_SetObjRate)))(chr, 0x800000p-22f);
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x89);
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 9);
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0xD5);
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFxBit))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFxBit)))(chr, 0x3A);
    }
    if (phase == 2) {
        if (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag)))(chr, 0x5B)) {
            ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x3D);
            switch (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlOpp_GetSeenAction))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlOpp_GetSeenAction)))(chr)) {
                case 0xD5:
                    if (!((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAct_HasQueued))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAct_HasQueued)))(chr)) {
                        ((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, u32 mask))BtlDecide_Attack))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, u32 mask))BtlDecide_Attack)))(chr, 0x180000);
                    }
                    if (((__typeof__(*(((f32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAnim_GetProgress))) *)(((f32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAnim_GetProgress)))(chr) > 0xb33333p-24f) {
                        ({ __auto_type __r2l112 = (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAct_GetQueued))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAct_GetQueued)))(chr)); __auto_type __r2l113 = (chr); ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request)))(__r2l113, __r2l112); });
                    }
                    break;
                case 0xC6:
                    if (!((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAct_HasQueued))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAct_HasQueued)))(chr)) {
                        ((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, u32 mask))BtlDecide_Main))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, u32 mask))BtlDecide_Main)))(chr, 0x8000);
                        ((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, u32 mask))BtlDecide_Attack))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, u32 mask))BtlDecide_Attack)))(chr, 1);
                    }
                    if (((__typeof__(*(((f32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAnim_GetProgress))) *)(((f32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAnim_GetProgress)))(chr) > 0x999999p-24f) {
                        ({ __auto_type __r2l114 = (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAct_GetQueued))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAct_GetQueued)))(chr)); __auto_type __r2l115 = (chr); ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request)))(__r2l115, __r2l114); });
                    }
                    break;
            }
        }
    }
}



s32 BtlActB_NextVariant(BtlActBChr *chr, s32 n) {
    if (n < 2) {
        return 0;
    }
    chr->animCycle++;
    chr->animCycle %= n;
    return chr->animCycle;
}


void BtlActB_SetReactionFlags(BtlActBChr *chr) {
    ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0xD5);
    ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x95);
    ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x96);
    if (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag)))(chr, 0x11)) {
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetHeldFlag))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetHeldFlag)))(chr, 0xE);
    }
}




s32 BtlActB_PickDownAnim(BtlActBChr *chr, s32 cur) {
    s32 air = BtlAct_IsAirMotion(chr, 0);
    s32 id;

    if (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag)))(chr, 0x11)) {
        id = air ? 0xD8 : 0xD7;
    } else if (Vec3_Length(&((__typeof__(*(((BtlActBPose * __ptr32 __uptr (* __ptr32 __uptr )(BtlActBChr *chr))BtlChar_GetPos))) *)(((BtlActBPose * __ptr32 __uptr (* __ptr32 __uptr )(BtlActBChr *chr))BtlChar_GetPos)))(chr)->moved) > 0xb1c71bp-22f) {
        id = air ? 0xD3 : 0xD2;
    } else {
        id = air ? 0xD6 : 0xD5;
    }
    return id;
}




void BtlActB_UpdateMashRate(BtlActBChr *chr, f32 *rate, s32 scaled) {
    f32 add = 0x800000p-23f;
    f32 target;

    if (scaled) {
        if (((__typeof__(*(((f32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAnim_GetProgress))) *)(((f32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAnim_GetProgress)))(chr) > 0xccccccp-26f) {
            add = (0x800000p-23f - chr->unkFC8) * 0x800000p-24f + 0x800000p-24f;
        }
    }
    target = add * 0x800000p-22f;
    if (BtlChar_IsFree(chr)) {
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0xE7);
        if (BtlInput_IsPressed(chr, 0x100000)) {
            *rate += add;
        }
    }
    *rate = BtlUtil_ClampF(*rate, 0x800000p-23f, 0x800000p-21f);
    ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, f32 step))BtlAnim_SetStep))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, f32 step))BtlAnim_SetStep)))(chr, *rate);
    *rate = BtlUtil_ApproachF(*rate, target, 0x888888p-26f);
}





s32 BtlActB_TickMemberChange(BtlActBChr *chr, s32 *frames) {
    if (Battle_GetMode() == 1 && !((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag)))(chr, 0x10E)) {
        return 0;
    }
    if (!((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag)))(chr, 3)) {
        return 0;
    }
    if (!BtlChar_IsDead(chr)) {
        return 0;
    }
    if (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag)))(chr, 0xAF)) {
        return 0;
    }


    { extern int Port_TagBenchAlive(const void *);
      if (Port_TagBenchAlive(chr) > 0) {
          if (frames == 0 || ++*frames > 30) {
              return 1;
          }
      }
      return 0; }
# 2619 "/src/src/battle/btl_act_a.c"
}







s32 BtlAct_HitStaggerHandler(BtlActBChr *chr, s32 phase) {
    s32 anim;
    s32 air;

    if (phase == 0) {
        anim = 0;
        air = BtlAct_IsAirMotion(chr, 1);
        switch (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAct_GetCurrent))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAct_GetCurrent)))(chr)) {
            case 0xC0:
                anim = BtlActB_NextVariant(chr, 4) + (air ? 0xA2 : 0x9E);
                break;
            case 0xC1:
                anim = BtlActB_NextVariant(chr, 4) + (air ? 0xAA : 0xA6);
                break;
            case 0xC2:
                anim = air ? 0xB1 : 0xB3;
                break;
            case 0xC3:
                anim = air ? 0xB1 : 0xB4;
                break;
            case 0xC4:
                anim = air ? 0xB1 : 0xB0;
                break;
            case 0xC5:
                anim = air ? 0xB1 : 0xB2;
                break;
            case 0xC6:
                anim = air ? 0xB1 : BtlActB_NextVariant(chr, 2) + 0xB5;
                break;
            case 0xC7:
                anim = 0xE0;
                break;
            case 0xC8:
                anim = 0xE1;
                break;
            case 0xC9:
                anim = 0xB8;
                break;
            case 0xCA:
                anim = 0xDF;
                break;
            case 0xBD:
                anim = 0x9C;
                break;
        }
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 anim, f32 blend))BtlAnim_Play))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 anim, f32 blend))BtlAnim_Play)))(chr, anim, 0x0p0f);
        ((__typeof__(*(((BtlActBPose * __ptr32 __uptr (* __ptr32 __uptr )(BtlActBChr *chr))BtlChar_GetPos))) *)(((BtlActBPose * __ptr32 __uptr (* __ptr32 __uptr )(BtlActBChr *chr))BtlChar_GetPos)))(chr)->speed = 0x0p0f;
        ((__typeof__(*(((BtlActBPose * __ptr32 __uptr (* __ptr32 __uptr )(BtlActBChr *chr))BtlChar_GetPos))) *)(((BtlActBPose * __ptr32 __uptr (* __ptr32 __uptr )(BtlActBChr *chr))BtlChar_GetPos)))(chr)->fallSpeed = 0x0p0f;
    }
    if (phase == 1) {
        if (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 flags))BtlAnim_Advance))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 flags))BtlAnim_Advance)))(chr, 0)) {
            ({ __auto_type __r2l116 = (BtlAct_GetIdleFollowUp(chr)); __auto_type __r2l117 = (chr); ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request)))(__r2l117, __r2l116); });
        }
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 yawMode, s32 pitchMode, s32 dirMode, f32 speed, f32 accel))BtlMove_Step))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 yawMode, s32 pitchMode, s32 dirMode, f32 speed, f32 accel))BtlMove_Step)))(chr, 6, 5, 2, 0x0p0f, 0xed0979p-24f);
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr))BtlMove_ApplyGravity))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr))BtlMove_ApplyGravity)))(chr);
        BtlActB_SetReactionFlags(chr);
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x41);
        if (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag)))(chr, 0xF)) {
            if (Vec3_Length(&((__typeof__(*(((BtlActBPose * __ptr32 __uptr (* __ptr32 __uptr )(BtlActBChr *chr))BtlChar_GetPos))) *)(((BtlActBPose * __ptr32 __uptr (* __ptr32 __uptr )(BtlActBChr *chr))BtlChar_GetPos)))(chr)->moved) > 0xed0979p-23f) {
                ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFxBit))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFxBit)))(chr, 0x32);
            }
        }
    }
    if (phase == 2) {
        if (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag)))(chr, 0x31)) {
            ({ __auto_type __r2l118 = (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAct_GetQueued))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAct_GetQueued)))(chr)); __auto_type __r2l119 = (chr); ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request)))(__r2l119, __r2l118); });
        }
        if (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag)))(chr, 0x13)) {
            if (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, u32 mask))BtlDecide_Main))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, u32 mask))BtlDecide_Main)))(chr, 0x10000000)) {
                ({ __auto_type __r2l120 = (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAct_GetQueued))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAct_GetQueued)))(chr)); __auto_type __r2l121 = (chr); ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request)))(__r2l121, __r2l120); });
            }
        }
        if (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, u32 mask))BtlDecide_Main))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, u32 mask))BtlDecide_Main)))(chr, 0x840000)) {
            ({ __auto_type __r2l122 = (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAct_GetQueued))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAct_GetQueued)))(chr)); __auto_type __r2l123 = (chr); ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request)))(__r2l123, __r2l122); });
        }
    }
    if (phase == 3) {
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x33);
        chr->unkFF0 = 15;
    }
}




s32 BtlAct_ActionCBtoCC(BtlActBChr *chr, s32 phase) {
    f32 * __ptr32 __uptr rate = (f32 * __ptr32 __uptr )&chr->work[6];
    s32 anim;
    s32 airSaved;
    s32 air;
    f32 t;
    f32 lean;

    if (phase == 0) {
        anim = 0;
        airSaved = BtlAct_IsAirMotion(chr, 1);
        switch (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAct_GetCurrent))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAct_GetCurrent)))(chr)) {
            case 0xCB:
            case 0xCC:
                anim = airSaved ? 0xAF : 0xAE;
                break;
        }
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 anim, f32 blend))BtlAnim_Play))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 anim, f32 blend))BtlAnim_Play)))(chr, anim, 0x0p0f);
        ((__typeof__(*(((BtlActBPose * __ptr32 __uptr (* __ptr32 __uptr )(BtlActBChr *chr))BtlChar_GetPos))) *)(((BtlActBPose * __ptr32 __uptr (* __ptr32 __uptr )(BtlActBChr *chr))BtlChar_GetPos)))(chr)->speed = 0x0p0f;
        ((__typeof__(*(((BtlActBPose * __ptr32 __uptr (* __ptr32 __uptr )(BtlActBChr *chr))BtlChar_GetPos))) *)(((BtlActBPose * __ptr32 __uptr (* __ptr32 __uptr )(BtlActBChr *chr))BtlChar_GetPos)))(chr)->fallSpeed = 0x0p0f;
        *rate = 0x800000p-22f;
    }
    if (phase == 1) {
        air = BtlAct_IsAirMotion(chr, 0);
        ({ __auto_type __r2l124 = (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAct_GetCurrent))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAct_GetCurrent)))(chr) == 0xCB); __auto_type __r2l125 = (rate); __auto_type __r2l126 = (chr); BtlActB_UpdateMashRate(__r2l126, __r2l125, __r2l124); });
        if (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 flags))BtlAnim_Advance))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 flags))BtlAnim_Advance)))(chr, 0)) {
            ({ __auto_type __r2l127 = (BtlAct_GetIdleFollowUp(chr)); __auto_type __r2l128 = (chr); ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request)))(__r2l128, __r2l127); });
        }
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 yawMode, s32 pitchMode, s32 dirMode, f32 speed, f32 accel))BtlMove_Step))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 yawMode, s32 pitchMode, s32 dirMode, f32 speed, f32 accel))BtlMove_Step)))(chr, 6, 5, 2, 0x0p0f, 0xed0979p-24f);
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr))BtlMove_ApplyGravity))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr))BtlMove_ApplyGravity)))(chr);
        BtlActB_SetReactionFlags(chr);
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x41);
        if (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAct_GetCurrent))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAct_GetCurrent)))(chr) == 0xCC) {
            t = 0x800000p-23f - ((__typeof__(*(((f32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAnim_GetProgress))) *)(((f32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAnim_GetProgress)))(chr);
            lean = t * (-0xc90fdap-23f);
            if (air) {
                lean = t * 0xc90fdap-24f;
            }
            ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, f32 v))BtlMove_SetLeanX))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, f32 v))BtlMove_SetLeanX)))(chr, lean);
        }
    }
    if (phase == 2) {
        if (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, u32 mask))BtlDecide_Main))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, u32 mask))BtlDecide_Main)))(chr, 0x10000000)) {
            ({ __auto_type __r2l129 = (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAct_GetQueued))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAct_GetQueued)))(chr)); __auto_type __r2l130 = (chr); ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request)))(__r2l130, __r2l129); });
        }
        if (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, u32 mask))BtlDecide_Main))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, u32 mask))BtlDecide_Main)))(chr, 0x800000)) {
            ({ __auto_type __r2l131 = (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAct_GetQueued))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAct_GetQueued)))(chr)); __auto_type __r2l132 = (chr); ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request)))(__r2l132, __r2l131); });
        }
    }
    if (phase == 3) {
        chr->unkFF0 = 15;
    }
}




s32 BtlAct_GroundBounceHandler(BtlActBChr *chr, s32 phase) {
    f32 * __ptr32 __uptr rate = (f32 * __ptr32 __uptr )&chr->work[6];
    s32 next;
    s32 id;

    if (phase == 0) {
        if (BtlAct_IsAirMotion(chr, 1)) {
            chr->work[0] |= 1;
        }
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 anim, f32 blend))BtlAnim_Play))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 anim, f32 blend))BtlAnim_Play)))(chr, 0xDC, 0x0p0f);
        *rate = 0x800000p-22f;
    }
    if (phase == 1) {
        BtlActB_UpdateMashRate(chr, rate, 1);
        switch (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAnim_GetId))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAnim_GetId)))(chr)) {
            case 0xDC:
                ((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 next, f32 blend, s32 flags))BtlAnim_AdvanceThen))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 next, f32 blend, s32 flags))BtlAnim_AdvanceThen)))(chr, 0xDD, 0x0p0f, 0);
                break;
            case 0xDD:
                if (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 flags))BtlAnim_Advance))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 flags))BtlAnim_Advance)))(chr, 0)) {
                    chr->work[1] = 1;
                }
                break;
        }
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 yawMode, s32 pitchMode, s32 dirMode, f32 speed, f32 accel))BtlMove_Step))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 yawMode, s32 pitchMode, s32 dirMode, f32 speed, f32 accel))BtlMove_Step)))(chr, 6, 5, (chr->work[0] & 1) ? 2 : 4, 0xed0979p-25f, 0xed0979p-24f);
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr))BtlMove_ApplyGravity))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr))BtlMove_ApplyGravity)))(chr);
        BtlActB_SetReactionFlags(chr);
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x41);
        if (BtlChar_IsStage4Or27()) {
            if (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag)))(chr, 0x17)) {
                ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetHeldFlag))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetHeldFlag)))(chr, 0xE);
            }
        }
    }
    if (phase == 2) {
        if (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, u32 mask))BtlDecide_Main))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, u32 mask))BtlDecide_Main)))(chr, 0x10000000)) {
            ({ __auto_type __r2l133 = (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAct_GetQueued))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAct_GetQueued)))(chr)); __auto_type __r2l134 = (chr); ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request)))(__r2l134, __r2l133); });
        }
        if (chr->work[1]) {
            next = 0xDB;
            if (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag)))(chr, 0xE)) {
                next = BtlChar_IsFree(chr) ? 0xE6 : 0xD9;
            } else if (BtlChar_IsFree(chr)) {
                if (!((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag)))(chr, 0x1E)) {
                    id = -1;
                    if (BtlInput_IsHeld(chr, 0x20)) {
                        id = 0x25;
                    }
                    if (BtlInput_IsHeld(chr, 0x10)) {
                        id = 0x25;
                    }
                    if (BtlInput_IsHeld(chr, 0x40)) {
                        id = 0xE2;
                    }
                    if (BtlInput_IsHeld(chr, 0x80)) {
                        id = 0xE3;
                    }
                    if (id >= 0) {
                        if (chr->work[0] & 1) {
                            ((__typeof__(*(((BtlActBPose * __ptr32 __uptr (* __ptr32 __uptr )(BtlActBChr *chr))BtlChar_GetPos))) *)(((BtlActBPose * __ptr32 __uptr (* __ptr32 __uptr )(BtlActBChr *chr))BtlChar_GetPos)))(chr)->yaw = BtlUtil_WrapAngle(((__typeof__(*(((BtlActBPose * __ptr32 __uptr (* __ptr32 __uptr )(BtlActBChr *chr))BtlChar_GetPos))) *)(((BtlActBPose * __ptr32 __uptr (* __ptr32 __uptr )(BtlActBChr *chr))BtlChar_GetPos)))(chr)->yaw + 0xc90fdap-22f);
                        }
                        next = id;
                    }
                }
            }
            ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request)))(chr, next);
        }
    }
}






s32 BtlAct_LaunchedHandler(BtlActBChr *chr, s32 phase) {
    if (phase == 0) {
        if (BtlAct_IsAirMotion(chr, 1)) {
            chr->work[0] |= 1;
        }
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 anim, f32 blend))BtlAnim_Play))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 anim, f32 blend))BtlAnim_Play)))(chr, 0xDA, 0x0p0f);
        ((__typeof__(*(((BtlActBPose * __ptr32 __uptr (* __ptr32 __uptr )(BtlActBChr *chr))BtlChar_GetPos))) *)(((BtlActBPose * __ptr32 __uptr (* __ptr32 __uptr )(BtlActBChr *chr))BtlChar_GetPos)))(chr)->fallSpeed = (chr->unkFC8 * 0x999999p-25f + 0xb33333p-24f) * (-0xb1c71bp-20f);
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_ClearFlag))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_ClearFlag)))(chr, 0xE);
    }
    if (phase == 1) {
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr))BtlMove_Fall))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr))BtlMove_Fall)))(chr);
        switch (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAnim_GetId))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAnim_GetId)))(chr)) {
            case 0xDA:
                ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 flags))BtlAnim_AdvanceLoop))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 flags))BtlAnim_AdvanceLoop)))(chr, 0);
                if (((__typeof__(*(((BtlActBPose * __ptr32 __uptr (* __ptr32 __uptr )(BtlActBChr *chr))BtlChar_GetPos))) *)(((BtlActBPose * __ptr32 __uptr (* __ptr32 __uptr )(BtlActBChr *chr))BtlChar_GetPos)))(chr)->fallSpeed > 0x0p0f) {
                    ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 anim, f32 blend))BtlAnim_Request))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 anim, f32 blend))BtlAnim_Request)))(chr, 0xDB, 0xccccccp-25f);
                }
                break;
            case 0xDB:
                ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 flags))BtlAnim_AdvanceLoop))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 flags))BtlAnim_AdvanceLoop)))(chr, 0);
                break;
        }
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 yawMode, s32 pitchMode, s32 dirMode, f32 speed, f32 accel))BtlMove_Step))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 yawMode, s32 pitchMode, s32 dirMode, f32 speed, f32 accel))BtlMove_Step)))(chr, 6, 5, (chr->work[0] & 1) ? 2 : 4, 0x9425ecp-20f, 0xed0979p-24f);
        BtlActB_SetReactionFlags(chr);
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFxBit))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFxBit)))(chr, 0x3B);
    }
    if (phase == 2) {
        if (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, u32 mask))BtlDecide_Main))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, u32 mask))BtlDecide_Main)))(chr, 0x10000000)) {
            ({ __auto_type __r2l135 = (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAct_GetQueued))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAct_GetQueued)))(chr)); __auto_type __r2l136 = (chr); ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request)))(__r2l136, __r2l135); });
        }
        if (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAnim_GetId))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAnim_GetId)))(chr) == 0xDB) {
            if (BtlAct_GetFramesToGround(chr) < 0x800000p-22f || BtlMove_IsHeadingIntoFloor(chr, (-0xc90fdap-21f))) {
                if (!BtlChar_IsStage4Or27() || BtlAct_GetGroundY(chr) < (-0xa00000p-20f)) {
                    ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request)))(chr, 0xDC);
                    if (BtlChar_IsFree(chr) && !((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag)))(chr, 0x1E) && BtlInput_IsHeld(chr, 0xF0)) {
                        if (!BtlParam_CanFly(chr)) {
                            ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request)))(chr, 0x25);
                        } else {
                            ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request)))(chr, 0x27);
                        }
                    }
                } else if (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag)))(chr, 7)) {
                    ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request)))(chr, 0xDC);
                }
            }
            if (BtlMove_IsHeadingIntoWall(chr, (-0xc90fdap-21f))) {
                if (((BtlActBObj * __ptr32 __uptr )((__typeof__(*(((void * __ptr32 __uptr (* __ptr32 __uptr )(BtlActBChr *chr))BtlChar_GetObj))) *)(((void * __ptr32 __uptr (* __ptr32 __uptr )(BtlActBChr *chr))BtlChar_GetObj)))(chr))->unk1660->unk18060 & 0x40) {
                    if (BtlChar_IsFree(chr)) {
                        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request)))(chr, 0xE8);
                    } else {
                        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request)))(chr, 0xE7);
                    }
                } else if (chr->work[0] & 1) {
                    ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request)))(chr, 0xDC);
                    if (BtlChar_IsFree(chr) && !((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag)))(chr, 0x1E) && BtlInput_IsHeld(chr, 0xF0)) {
                        if (!BtlParam_CanFly(chr)) {
                            ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request)))(chr, 0x25);
                        } else {
                            ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request)))(chr, 0x27);
                        }
                    }
                } else {
                    ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request)))(chr, 0xE7);
                    if (BtlChar_IsFree(chr) && !((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag)))(chr, 0x1E) && BtlInput_IsHeld(chr, 0xF0)) {
                        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request)))(chr, 0x29);
                    }
                }
            }
            if (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag)))(chr, 0x11)) {
                ({ __auto_type __r2l137 = (BtlAct_GetDownAction(chr)); __auto_type __r2l138 = (chr); ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request)))(__r2l138, __r2l137); });
            }
            if (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag)))(chr, 0x16)) {
                if (BtlChar_IsFree(chr)) {
                    ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request)))(chr, 0xE6);
                }
            }
            if (BtlChar_IsStage4Or27()) {
                if (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag)))(chr, 0x17)) {
                    if (BtlChar_IsFree(chr)) {
                        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request)))(chr, 0xE6);
                    }
                }
            }
        }
        if (chr->actionFrame > 8) {
            if (BtlChar_IsFree(chr)) {
                if (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 id, s32 want))BtlInput_TestAction))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 id, s32 want))BtlInput_TestAction)))(chr, 0x2F, 1)) {
                    ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request)))(chr, 0xE6);
                }
                if (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 id, s32 want))BtlInput_TestAction))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 id, s32 want))BtlInput_TestAction)))(chr, 0x30, 1)) {
                    ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetHeldFlag))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetHeldFlag)))(chr, 0xE);
                    ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request)))(chr, 0x68);
                }
            }
        }
    }
}





s32 BtlAct_ActionCFtoD1(BtlActBChr *chr, s32 phase) {
    s32 anim;
    s32 air;
    BtlActBPose * __ptr32 __uptr pos;
    f32 speed;
    s32 end;

    if (phase == 0) {
        anim = 0xC5;
        air = BtlAct_IsAirMotion(chr, 1);
        pos = ((__typeof__(*(((BtlActBPose * __ptr32 __uptr (* __ptr32 __uptr )(BtlActBChr *chr))BtlChar_GetPos))) *)(((BtlActBPose * __ptr32 __uptr (* __ptr32 __uptr )(BtlActBChr *chr))BtlChar_GetPos)))(chr);
        switch (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAct_GetCurrent))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAct_GetCurrent)))(chr)) {
            case 0xCF:
                anim = air ? 0xBC : 0xBB;
                ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_ClearFlag))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_ClearFlag)))(chr, 0xE);
                break;
            case 0xD0:
                if (air) {
                    pos->rot.y = BtlUtil_WrapAngle(pos->rot.y + 0xc90fdap-22f);
                    pos->yaw = BtlUtil_WrapAngle(pos->yaw + 0xc90fdap-22f);
                    pos->pitch = -pos->pitch;
                }
                ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_ClearFlag))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_ClearFlag)))(chr, 0xE);
                break;
            case 0xD1:
                anim = air ? 0x17D : 0x17C;
                break;
        }
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 anim, f32 blend))BtlAnim_Play))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 anim, f32 blend))BtlAnim_Play)))(chr, anim, 0x0p0f);
    }
    if (phase == 1) {
        speed = 0x0p0f;
        ((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 flags))BtlAnim_Advance))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 flags))BtlAnim_Advance)))(chr, 0);
        switch (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAct_GetCurrent))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAct_GetCurrent)))(chr)) {
            case 0xCF:
                speed = 0x9425ecp-21f;
                break;
            case 0xD0:
                speed = 0x9425ecp-21f;
                break;
            case 0xD1:
                speed = 0x0p0f;
                break;
        }
        ({ __auto_type __r2l139 = (0xed0979p-24f); __auto_type __r2l140 = (speed); __auto_type __r2l141 = (BtlAct_IsAirMotion(chr, 0) ? 3 : 5); __auto_type __r2l142 = (chr); ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 yawMode, s32 pitchMode, s32 dirMode, f32 speed, f32 accel))BtlMove_Step))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 yawMode, s32 pitchMode, s32 dirMode, f32 speed, f32 accel))BtlMove_Step)))(__r2l142, 6, 6, __r2l141, __r2l140, __r2l139); });
        if (((__typeof__(*(((f32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAct_GetHeight))) *)(((f32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAct_GetHeight)))(chr) > 0xa00000p-20f) {
            ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr))BtlMove_BrakeVertical))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr))BtlMove_BrakeVertical)))(chr);
        } else {
            ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr))BtlMove_Fall))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr))BtlMove_Fall)))(chr);
        }
        BtlActB_SetReactionFlags(chr);
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFxBit))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFxBit)))(chr, 0x3B);
    }
    if (phase == 2) {
        if (BtlChar_IsFree(chr)) {
            if (!((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag)))(chr, 0x1E)) {
                ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 action))BtlColl_AddActionBit))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 action))BtlColl_AddActionBit)))(chr, 0x25);
                ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 action))BtlColl_AddActionBit))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 action))BtlColl_AddActionBit)))(chr, 0x26);
            }
            if (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, u32 mask))BtlDecide_Main))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, u32 mask))BtlDecide_Main)))(chr, 0x10000000)) {
                ({ __auto_type __r2l143 = (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAct_GetQueued))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAct_GetQueued)))(chr)); __auto_type __r2l144 = (chr); ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request)))(__r2l144, __r2l143); });
            }
        }
        end = ((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag)))(chr, 0x31) != 0;
        if (((__typeof__(*(((f32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAnim_GetProgress))) *)(((f32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAnim_GetProgress)))(chr) > 0xb33333p-24f) {
            if (!((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag)))(chr, 0xF)) {
                end = 1;
            }
        }
        if (end) {
            if (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag)))(chr, 0xF)) {
                ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request)))(chr, 0xDB);
            } else {
                ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request)))(chr, 0xD9);
                if (BtlChar_IsStage4Or27()) {
                    if (BtlChar_IsFree(chr)) {
                        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request)))(chr, 0xE6);
                    }
                }
            }
            if (BtlChar_IsFree(chr)) {
                if (!((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag)))(chr, 0x1E)) {
                    if (BtlInput_IsHeld(chr, 0x10)) {
                        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetHeldFlag))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetHeldFlag)))(chr, 0xE);
                        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request)))(chr, 0x26);
                    } else if (BtlInput_IsHeld(chr, 0x20)) {
                        if (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag)))(chr, 0xF)) {
                            ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request)))(chr, 0x25);
                        } else {
                            ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request)))(chr, 0xE6);
                        }
                    }
                }
            }
        }
    }
}


s32 BtlAct_ActionD2(BtlActBChr *chr, s32 phase) {
    if (phase == 0) {
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 anim, f32 blend))BtlAnim_Play))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 anim, f32 blend))BtlAnim_Play)))(chr, 0xD9, 0x0p0f);
        ((__typeof__(*(((BtlActBPose * __ptr32 __uptr (* __ptr32 __uptr )(BtlActBChr *chr))BtlChar_GetPos))) *)(((BtlActBPose * __ptr32 __uptr (* __ptr32 __uptr )(BtlActBChr *chr))BtlChar_GetPos)))(chr)->speed = 0x0p0f;
        ((__typeof__(*(((BtlActBPose * __ptr32 __uptr (* __ptr32 __uptr )(BtlActBChr *chr))BtlChar_GetPos))) *)(((BtlActBPose * __ptr32 __uptr (* __ptr32 __uptr )(BtlActBChr *chr))BtlChar_GetPos)))(chr)->fallSpeed = 0x0p0f;
    }
    if (phase == 1) {
        if (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 flags))BtlAnim_Advance))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 flags))BtlAnim_Advance)))(chr, 0)) {
            ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_ClearFlag))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_ClearFlag)))(chr, 0xE);
            ({ __auto_type __r2l145 = (BtlAct_GetDownAction(chr)); __auto_type __r2l146 = (chr); ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request)))(__r2l146, __r2l145); });
        }
        if (!((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag)))(chr, 0xF)) {
            if (((__typeof__(*(((f32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAnim_GetProgress))) *)(((f32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAnim_GetProgress)))(chr) > 0xccccccp-25f) {
                ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request)))(chr, 0xD9);
            }
        }
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 yawMode, s32 pitchMode, s32 dirMode, f32 speed, f32 accel))BtlMove_Step))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 yawMode, s32 pitchMode, s32 dirMode, f32 speed, f32 accel))BtlMove_Step)))(chr, 6, 6, 6, 0x0p0f, 0xed0979p-24f);
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr))BtlMove_ApplyGravity))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr))BtlMove_ApplyGravity)))(chr);
        BtlActB_SetReactionFlags(chr);
    }
}






extern int PortStages_TournamentRecovery(void);
s32 BtlAct_KnockBackHandler(BtlActBChr *chr, s32 phase) {
    s32 * __ptr32 __uptr timer = &chr->work[2];
    f32 speed;
    f32 height;

    if (phase == 0) {
        ({ __auto_type __r2l147 = (0x0p0f); __auto_type __r2l148 = (BtlAct_IsAirMotion(chr, 1) ? 0xC0 : 0xBD); __auto_type __r2l149 = (chr); ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 anim, f32 blend))BtlAnim_Play))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 anim, f32 blend))BtlAnim_Play)))(__r2l149, __r2l148, __r2l147); });
        *timer = chr->unkFC8 * 0xf00000p-20f;
        if (PortStages_TournamentRecovery()) {
            *timer = *timer * (0x800000p-23f - BtlMember_GetHealthRatio(chr));
        }
        ((__typeof__(*(((BtlActBPose * __ptr32 __uptr (* __ptr32 __uptr )(BtlActBChr *chr))BtlChar_GetPos))) *)(((BtlActBPose * __ptr32 __uptr (* __ptr32 __uptr )(BtlActBChr *chr))BtlChar_GetPos)))(chr)->fallSpeed = 0x0p0f;
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_ClearFlag))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_ClearFlag)))(chr, 0xE);
        switch (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAct_GetPrev))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAct_GetPrev)))(chr)) {
            case 0xB8:
            case 0xBA:
                chr->work[0] |= 1;
                break;
        }
    }
    if (phase == 1) {
        speed = 0xcf684ap-21f;
        if (PortStages_TournamentRecovery()) {
            speed = ((0x800000p-23f - BtlMember_GetHealthRatio(chr)) * 0x800000p-24f + 0x800000p-24f) * speed;
        }
        switch (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAnim_GetId))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAnim_GetId)))(chr)) {
            case 0xBD:
            case 0xC0:
                ({ __auto_type __r2l150 = (0x0p0f); __auto_type __r2l151 = (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAnim_GetId))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAnim_GetId)))(chr) + 1); __auto_type __r2l152 = (chr); ((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 next, f32 blend, s32 flags))BtlAnim_AdvanceThen))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 next, f32 blend, s32 flags))BtlAnim_AdvanceThen)))(__r2l152, __r2l151, __r2l150, 0); });
                break;
            case 0xBE:
            case 0xC1:
                if (*timer > 0) {
                    ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 flags))BtlAnim_AdvanceLoop))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 flags))BtlAnim_AdvanceLoop)))(chr, 0);
                    (*timer)--;
                } else if (({ __auto_type __r2l153 = (0x0p0f); __auto_type __r2l154 = (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAnim_GetId))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAnim_GetId)))(chr) + 1); __auto_type __r2l155 = (chr); ((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 next, f32 blend, s32 flags))BtlAnim_AdvanceThen))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 next, f32 blend, s32 flags))BtlAnim_AdvanceThen)))(__r2l155, __r2l154, __r2l153, 0); })) {
                    if (BtlChar_IsFree(chr)) {
                        if (!((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag)))(chr, 0x1D)) {
                            if (BtlInput_IsHeld(chr, 0xF0) || PortStages_TournamentRecovery()) {
                                ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request)))(chr, 0xE6);
                            }
                        }
                    }
                }
                if (chr->actionFrame > 0) {
                    ({ __auto_type __r2l156 = (BtlAct_IsAirMotion(chr, 0)); __auto_type __r2l157 = (chr); BtlMove_DeflectAtStageLimit(__r2l157, __r2l156); });
                }
                break;
            case 0xBF:
            case 0xC2:
                if (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 flags))BtlAnim_Advance))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 flags))BtlAnim_Advance)))(chr, 0)) {
                    ({ __auto_type __r2l158 = (BtlAct_GetDownAction(chr)); __auto_type __r2l159 = (chr); ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request)))(__r2l159, __r2l158); });
                    BtlCharSnd_PlayBank8(chr, 2);
                }
                height = ((__typeof__(*(((f32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAct_GetHeight))) *)(((f32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAct_GetHeight)))(chr);
                if (BtlCharApi_GetHeight(chr->objId) < height) {
                    if (((__typeof__(*(((f32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAnim_GetProgress))) *)(((f32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAnim_GetProgress)))(chr) > 0x999999p-24f) {
                        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request)))(chr, 0xD9);
                    }
                }
                break;
        }
        ({ __auto_type __r2l160 = (0x9c4000p-10f); __auto_type __r2l161 = (speed); __auto_type __r2l162 = (BtlAct_IsAirMotion(chr, 0) ? 3 : 5); __auto_type __r2l163 = (chr); ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 yawMode, s32 pitchMode, s32 dirMode, f32 speed, f32 accel))BtlMove_Step))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 yawMode, s32 pitchMode, s32 dirMode, f32 speed, f32 accel))BtlMove_Step)))(__r2l163, 6, 6, __r2l162, __r2l161, __r2l160); });
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr))BtlMove_BrakeVertical))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr))BtlMove_BrakeVertical)))(chr);
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x1B);
        BtlActB_SetReactionFlags(chr);
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFxBit))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFxBit)))(chr, 0x3B);
        if (chr->work[0] & 1) {
            ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x138);
        }
    }
    if (phase == 2) {
        if (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, u32 mask))BtlDecide_Main))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, u32 mask))BtlDecide_Main)))(chr, 0x10000000)) {
            ({ __auto_type __r2l164 = (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAct_GetQueued))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAct_GetQueued)))(chr)); __auto_type __r2l165 = (chr); ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request)))(__r2l165, __r2l164); });
        }
    }
}
# 3159 "/src/src/battle/btl_act_a.c"
s32 BtlAct_BlowAwayHandler(BtlActBChr *chr, s32 phase) {
    s32 * __ptr32 __uptr timer = &chr->work[2];
    s32 * __ptr32 __uptr mash = &chr->work[3];
    f32 * __ptr32 __uptr spin = (f32 * __ptr32 __uptr )&chr->work[6];
    s32 sel;
    s32 air;
    s32 hit;
    f32 blend;
    f32 speed;
    Vec4 a;
    Vec4 b;

    if (phase == 0) {
        sel = 0;
        air = BtlAct_IsAirMotion(chr, 1);
        blend = 0x0p0f;
        if (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAct_GetPrev))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAct_GetPrev)))(chr) == 0xB8) {
            blend = 0x999999p-26f;
        }
        switch (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAct_GetCurrent))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAct_GetCurrent)))(chr)) {
            case 0xD5:
                *timer = 50;
                sel = air ? 0xC4 : 0xC3;
                ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 sound))BtlCharSnd_PlayCommon))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 sound))BtlCharSnd_PlayCommon)))(chr, 0x48);
                chr->work[0] |= 3;
                break;
            case 0xD6:
                *timer = 15;
                sel = air ? 0xC4 : 0xC3;
                chr->work[0] |= 6;
                break;
            case 0xDF:
                *timer = 32;
                sel = air ? 0xC7 : 0xC6;
                chr->work[0] |= 8;
                break;
        }
        if (PortStages_TournamentRecovery()) {
            *timer = *timer * (0x800000p-23f - BtlMember_GetHealthRatio(chr));
        }
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 anim, f32 blend))BtlAnim_Play))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 anim, f32 blend))BtlAnim_Play)))(chr, sel, blend);
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetHeldFlag))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetHeldFlag)))(chr, 0xE);
        ((__typeof__(*(((BtlActBPose * __ptr32 __uptr (* __ptr32 __uptr )(BtlActBChr *chr))BtlChar_GetPos))) *)(((BtlActBPose * __ptr32 __uptr (* __ptr32 __uptr )(BtlActBChr *chr))BtlChar_GetPos)))(chr)->fallSpeed = 0x0p0f;
        switch (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAct_GetPrev))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAct_GetPrev)))(chr)) {
            case 0xB8:
            case 0xBA:
                chr->work[0] |= 1;
                break;
        }
    }
    if (phase == 1) {
        air = BtlAct_IsAirMotion(chr, 0);
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 flags))BtlAnim_AdvanceLoop))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 flags))BtlAnim_AdvanceLoop)))(chr, 0);
        if (--*timer < 0) {
            if (PortStages_TournamentRecovery() && BtlChar_IsFree(chr)) {
                ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request)))(chr, 0xE6);
            } else {
                ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request)))(chr, 0xD9);
            }
        }
        if (chr->actionFrame > 0) {
            ({ __auto_type __r2l166 = (BtlAct_IsAirMotion(chr, 0)); __auto_type __r2l167 = (chr); BtlMove_DeflectAtStageLimit(__r2l167, __r2l166); });
        }
        sel = air ? 3 : 5;
        speed = 0x0p0f;
        if (PortStages_TournamentRecovery()) {
            switch (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAct_GetCurrent))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAct_GetCurrent)))(chr)) {
                case 0xD5:
                    speed = 0x9425ecp-20f;
                    break;
                case 0xD6:
                    speed = 0x9425ecp-20f;
                    break;
                case 0xDF:
                    speed = 0x9425ecp-20f;
                    break;
            }
        } else {
            switch (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAct_GetCurrent))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAct_GetCurrent)))(chr)) {
                case 0xD5:
                    speed = 0x9425ecp-20f;
                    break;
                case 0xD6:
                    speed = 0x9425ecp-19f;
                    break;
                case 0xDF:
                    speed = 0x9425ecp-19f;
                    break;
            }
        }
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 yawMode, s32 pitchMode, s32 dirMode, f32 speed, f32 accel))BtlMove_Step))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 yawMode, s32 pitchMode, s32 dirMode, f32 speed, f32 accel))BtlMove_Step)))(chr, 6, 6, sel, speed, 0x9c4000p-10f);
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr))BtlMove_ApplyGravity))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr))BtlMove_ApplyGravity)))(chr);
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x1B);
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0xA);
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x2A);
        BtlActB_SetReactionFlags(chr);
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFxBit))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFxBit)))(chr, 0x3B);
        if (chr->work[0] & 2) {
            ({ __auto_type __r2l168 = (((__typeof__(*(((BtlActBPose * __ptr32 __uptr (* __ptr32 __uptr )(BtlActBChr *chr))BtlChar_GetPos))) *)(((BtlActBPose * __ptr32 __uptr (* __ptr32 __uptr )(BtlActBChr *chr))BtlChar_GetPos)))(chr)->pitch); __auto_type __r2l169 = (chr); ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, f32 v))BtlMove_SetLeanX))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, f32 v))BtlMove_SetLeanX)))(__r2l169, __r2l168); });
        }
        if (chr->work[0] & 4) {
            *spin = BtlUtil_WrapAngle(*spin + 0xd6774ep-24f);
            BtlMove_SetLeanZ(chr, *spin);
        }
        if (chr->work[0] & 1) {
            ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x138);
        }
    }
    if (phase == 2) {
        if (BtlChar_IsFree(chr)) {
            if (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, u32 mask))BtlDecide_Main))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, u32 mask))BtlDecide_Main)))(chr, 0x10000000)) {
                ({ __auto_type __r2l170 = (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAct_GetQueued))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAct_GetQueued)))(chr)); __auto_type __r2l171 = (chr); ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request)))(__r2l171, __r2l170); });
            }
            if (!((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag)))(chr, 0x1E) && chr->actionFrame > 8) {
                if (({ __auto_type __r2l172 = (BtlParam_GetRecoverKiCost(chr)); __auto_type __r2l173 = (chr); BtlMember_HasKi(__r2l173, __r2l172); })) {
                    ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 action))BtlColl_AddActionBit))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 action))BtlColl_AddActionBit)))(chr, 0x25);
                    ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 action))BtlColl_AddActionBit))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 action))BtlColl_AddActionBit)))(chr, 0x2A);
                    if (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 id, s32 want))BtlInput_TestAction))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 id, s32 want))BtlInput_TestAction)))(chr, 0x28, 1)) {
                        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x21);
                    }
                    if (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 id, s32 want))BtlInput_TestAction))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 id, s32 want))BtlInput_TestAction)))(chr, 0x29, 1)) {
                        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x22);
                    }
                }
            }
            if (!((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag)))(chr, 0x1D)) {
                if (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlParam_GetFlags2))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlParam_GetFlags2)))(chr) & 0x40) {
                    ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 action))BtlColl_AddActionBit))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 action))BtlColl_AddActionBit)))(chr, 0xD7);
                    ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0xE7);
                    if (BtlInput_IsPressed(chr, 0x100000)) {
                        (*mash)++;
                        if (*mash >= (s32)((0x800000p-23f - BtlMember_GetHealthRatio(chr)) * 0xc00000p-20f) + 4) {
                            ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request)))(chr, 0xD7);
                        }
                    }
                }
            }
        }
        if (BtlMove_IsHeadingIntoFloor(chr, 0x9c61a9p-23f)) {
            if (BtlAct_QueueFlag21Action(chr)) {
                ({ __auto_type __r2l174 = (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAct_GetQueued))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAct_GetQueued)))(chr)); __auto_type __r2l175 = (chr); ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request)))(__r2l175, __r2l174); });
            } else {
                BtlMember_Damage(chr, 500, 0);
                ({ __auto_type __r2l176 = (0xccccccp-25f); __auto_type __r2l177 = (0xc00000p-22f); __auto_type __r2l178 = (0xfa0000p-14f); __auto_type __r2l179 = (0xc80000p-17f); __auto_type __r2l180 = (&((__typeof__(*(((BtlActBPose * __ptr32 __uptr (* __ptr32 __uptr )(BtlActBChr *chr))BtlChar_GetPos))) *)(((BtlActBPose * __ptr32 __uptr (* __ptr32 __uptr )(BtlActBChr *chr))BtlChar_GetPos)))(chr)->pos); BtlCharApi_ShakeCamsNear(__r2l180, __r2l179, __r2l178, __r2l177, __r2l176); });
                ({ __auto_type __r2l181 = (0xccccccp-26f); __auto_type __r2l182 = (0xccccccp-24f); __auto_type __r2l183 = (0xfa0000p-14f); __auto_type __r2l184 = (0xc80000p-17f); __auto_type __r2l185 = (&((__typeof__(*(((BtlActBPose * __ptr32 __uptr (* __ptr32 __uptr )(BtlActBChr *chr))BtlChar_GetPos))) *)(((BtlActBPose * __ptr32 __uptr (* __ptr32 __uptr )(BtlActBChr *chr))BtlChar_GetPos)))(chr)->pos); BtlCharApi_RumbleNear(__r2l185, __r2l184, __r2l183, __r2l182, __r2l181); });
                if (chr->work[0] & 8) {
                    ((__typeof__(*(((BtlActBPose * __ptr32 __uptr (* __ptr32 __uptr )(BtlActBChr *chr))BtlChar_GetPos))) *)(((BtlActBPose * __ptr32 __uptr (* __ptr32 __uptr )(BtlActBChr *chr))BtlChar_GetPos)))(chr)->speed = 0x0p0f;
                }
                ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request)))(chr, 0xDD);
            }
        } else if (BtlMove_IsHeadingIntoWall(chr, 0x9c61a9p-23f)) {
            if (((BtlActBObj * __ptr32 __uptr )((__typeof__(*(((void * __ptr32 __uptr (* __ptr32 __uptr )(BtlActBChr *chr))BtlChar_GetObj))) *)(((void * __ptr32 __uptr (* __ptr32 __uptr )(BtlActBChr *chr))BtlChar_GetObj)))(chr))->unk1660->unk18060 & 0x40) {
                if (BtlChar_IsFree(chr)) {
                    ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request)))(chr, 0xE8);
                } else {
                    ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request)))(chr, 0xE7);
                }
            } else if (BtlAct_QueueFlag21ActionB(chr)) {
                ({ __auto_type __r2l186 = (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAct_GetQueued))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAct_GetQueued)))(chr)); __auto_type __r2l187 = (chr); ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request)))(__r2l187, __r2l186); });
            } else {
                BtlMember_Damage(chr, 500, 0);
                ({ __auto_type __r2l188 = (0xccccccp-25f); __auto_type __r2l189 = (0xc00000p-22f); __auto_type __r2l190 = (0xfa0000p-14f); __auto_type __r2l191 = (0xc80000p-17f); __auto_type __r2l192 = (&((__typeof__(*(((BtlActBPose * __ptr32 __uptr (* __ptr32 __uptr )(BtlActBChr *chr))BtlChar_GetPos))) *)(((BtlActBPose * __ptr32 __uptr (* __ptr32 __uptr )(BtlActBChr *chr))BtlChar_GetPos)))(chr)->pos); BtlCharApi_ShakeCamsNear(__r2l192, __r2l191, __r2l190, __r2l189, __r2l188); });
                ({ __auto_type __r2l193 = (0xccccccp-26f); __auto_type __r2l194 = (0xccccccp-24f); __auto_type __r2l195 = (0xfa0000p-14f); __auto_type __r2l196 = (0xc80000p-17f); __auto_type __r2l197 = (&((__typeof__(*(((BtlActBPose * __ptr32 __uptr (* __ptr32 __uptr )(BtlActBChr *chr))BtlChar_GetPos))) *)(((BtlActBPose * __ptr32 __uptr (* __ptr32 __uptr )(BtlActBChr *chr))BtlChar_GetPos)))(chr)->pos); BtlCharApi_RumbleNear(__r2l197, __r2l196, __r2l195, __r2l194, __r2l193); });
                ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request)))(chr, 0xE7);
            }
        } else if (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag)))(chr, 0x14)) {
            ({ __auto_type __r2l198 = (&((__typeof__(*(((BtlActBPose * __ptr32 __uptr (* __ptr32 __uptr )(BtlActBChr *chr))BtlChar_GetPos))) *)(((BtlActBPose * __ptr32 __uptr (* __ptr32 __uptr )(BtlActBChr *chr))BtlChar_GetPos)))(chr)->pos); __auto_type __r2l199 = (&a); Vec3_Normalize(__r2l199, __r2l198); });
            ({ __auto_type __r2l200 = (&((__typeof__(*(((BtlActBPose * __ptr32 __uptr (* __ptr32 __uptr )(BtlActBChr *chr))BtlChar_GetPos))) *)(((BtlActBPose * __ptr32 __uptr (* __ptr32 __uptr )(BtlActBChr *chr))BtlChar_GetPos)))(chr)->unk30); __auto_type __r2l201 = (&b); Vec3_Normalize(__r2l201, __r2l200); });
            if (Vec3_Dot(&a, &b) > 0xb33333p-24f) {
                if (BtlChar_IsFree(chr)) {
                    ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request)))(chr, 0xE8);
                } else {
                    ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request)))(chr, 0xE7);
                }
            }
        } else if (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlMove_IsBlockedByOpponent))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlMove_IsBlockedByOpponent)))(chr)) {
            sel = BtlAct_IsAirMotion(chr, 0);
            if (__builtin_fabsf(((__typeof__(*(((f32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlOpp_GetYawFromFacing))) *)(((f32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlOpp_GetYawFromFacing)))(chr)) < 0xc90fdap-23f) {
                hit = sel;
            } else {
                hit = !sel;
            }
            if (hit) {
                if (BtlChar_IsFree(chr)) {
                    ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request)))(chr, 0xE9);
                } else {
                    ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request)))(chr, 0xE7);
                }
            }
        }
    }
    if (phase == 3) {
        if (chr->work[0] & 1) {
            BtlCharSnd_StopCommon(chr, 0x48);
        }
    }
}



s32 BtlAct_BlowRecoverHandler(BtlActBChr *chr, s32 phase) {
    BtlActBPose * __ptr32 __uptr pos;
    s32 air;
    f32 t;

    if (phase == 0) {
        ({ __auto_type __r2l202 = (0x999999p-26f); __auto_type __r2l203 = (BtlAct_IsAirMotion(chr, 0) ? 0x18E : 0x18D); __auto_type __r2l204 = (chr); ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 anim, f32 blend))BtlAnim_Play))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 anim, f32 blend))BtlAnim_Play)))(__r2l204, __r2l203, __r2l202); });
        pos = ((__typeof__(*(((BtlActBPose * __ptr32 __uptr (* __ptr32 __uptr )(BtlActBChr *chr))BtlChar_GetPos))) *)(((BtlActBPose * __ptr32 __uptr (* __ptr32 __uptr )(BtlActBChr *chr))BtlChar_GetPos)))(chr);
        pos->speed *= 0x800000p-24f;
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 sound))BtlCharSnd_PlayCommon))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 sound))BtlCharSnd_PlayCommon)))(chr, 0x1F);
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetHeldFlag))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetHeldFlag)))(chr, 0xE);
    }
    if (phase == 1) {
        air = BtlAct_IsAirMotion(chr, 0);
        if (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 flags))BtlAnim_Advance))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 flags))BtlAnim_Advance)))(chr, 0)) {
            if (BtlInput_IsHeld(chr, 0x10)) {
                ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request)))(chr, 0x19);
            } else {
                ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request)))(chr, 0xB);
            }
        }
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 yawMode, s32 pitchMode, s32 dirMode, f32 speed, f32 accel))BtlMove_Step))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 yawMode, s32 pitchMode, s32 dirMode, f32 speed, f32 accel))BtlMove_Step)))(chr, 6, 6, air ? 3 : 5, 0x0p0f, 0xed0979p-25f);
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr))BtlMove_ApplyGravity))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr))BtlMove_ApplyGravity)))(chr);
        t = 0x800000p-23f - ((__typeof__(*(((f32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAnim_GetProgress))) *)(((f32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAnim_GetProgress)))(chr);
        ({ __auto_type __r2l205 = (((__typeof__(*(((BtlActBPose * __ptr32 __uptr (* __ptr32 __uptr )(BtlActBChr *chr))BtlChar_GetPos))) *)(((BtlActBPose * __ptr32 __uptr (* __ptr32 __uptr )(BtlActBChr *chr))BtlChar_GetPos)))(chr)->pitch * t); __auto_type __r2l206 = (chr); ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, f32 v))BtlMove_SetLeanX))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, f32 v))BtlMove_SetLeanX)))(__r2l206, __r2l205); });
    }
}






s32 BtlAct_LieDownHandler(BtlActBChr *chr, s32 phase) {
    s32 * __ptr32 __uptr timer = &chr->work[2];
    s32 cur;
    s32 next;
    s32 down;
    f32 accel;
    f32 height;

    if (phase == 0) {
        ({ __auto_type __r2l221 = (0x999999p-26f); __auto_type __r2l222 = (({ __auto_type __r2l207 = (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAnim_GetId))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAnim_GetId)))(chr)); __auto_type __r2l208 = (chr); BtlActB_PickDownAnim(__r2l208, __r2l207); })); __auto_type __r2l223 = (chr); ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 anim, f32 blend))BtlAnim_Play))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 anim, f32 blend))BtlAnim_Play)))(__r2l223, __r2l222, __r2l221); });
        if (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag)))(chr, 0x11)) {
            ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetHeldFlag))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetHeldFlag)))(chr, 0xE);
        } else {
            ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_ClearFlag))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_ClearFlag)))(chr, 0xE);
        }
        BtlEvent_Raise(chr->player, 0x22);
    }
    if (phase == 1) {
        accel = 0xed0979p-24f;
        down = 0;
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 flags))BtlAnim_AdvanceLoop))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 flags))BtlAnim_AdvanceLoop)))(chr, 0);
        if (!((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag)))(chr, 0x34)) {
            cur = ((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAnim_GetId))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAnim_GetId)))(chr);
            next = BtlActB_PickDownAnim(chr, cur);
            if (cur != next) {
                ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 anim, f32 blend))BtlAnim_Request))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 anim, f32 blend))BtlAnim_Request)))(chr, next, 0x999999p-26f);
            }
        }
        switch (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAnim_GetId))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAnim_GetId)))(chr)) {
            case 0xD5:
            case 0xD6:
                ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr))BtlMove_Fall))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr))BtlMove_Fall)))(chr);
                down = 1;
                break;
            case 0xD2:
            case 0xD3:
                accel = 0x9e0650p-26f;
                ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr))BtlMove_Fall))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr))BtlMove_Fall)))(chr);
                if (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag)))(chr, 0xF)) {
                    ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFxBit))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFxBit)))(chr, 0x33);
                }
                break;
            case 0xD7:
            case 0xD8:
                BtlMove_MoveVertical(chr, 0x8e38e2p-25f, 0xed0979p-24f);
                down = 1;
                break;
        }
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 yawMode, s32 pitchMode, s32 dirMode, f32 speed, f32 accel))BtlMove_Step))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 yawMode, s32 pitchMode, s32 dirMode, f32 speed, f32 accel))BtlMove_Step)))(chr, 6, 5, 6, 0x0p0f, accel);
        if (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag)))(chr, 0x11)) {
            ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetHeldFlag))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetHeldFlag)))(chr, 0xE);
        }
        if (BtlMember_GetActiveGauge(chr)->unk28) {
            ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x96);
            if (BtlChar_IsFree(chr)) {
                ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0xE7);
                if (BtlInput_IsPressed(chr, 0x100000)) {
                    chr->unk1000--;
                }
            }
        }
        if (BtlChar_IsDead(chr)) {
            ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x137);
        }
        if (down) {
            if (BtlActB_TickMemberChange(chr, timer)) {
                ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request)))(chr, 0xF6);
            }
        }
    }
    if (phase == 2) {
        if (!((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag)))(chr, 0xF) && !BtlChar_TestPrevFlag(chr, 0xF) && !((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag)))(chr, 0x1F) &&
            !((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag)))(chr, 0x11)) {
            height = ((__typeof__(*(((f32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAct_GetHeight))) *)(((f32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAct_GetHeight)))(chr);
            if (BtlCharApi_GetHeight(chr->objId) * 0x999999p-25f < height) {
                ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request)))(chr, 0xD9);
            }
        }
        if (BtlChar_IsFree(chr)) {
            if (chr->actionFrame > 90) {
                if (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag)))(chr, 0x11)) {
                    ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request)))(chr, 0xE6);
                } else {
                    ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request)))(chr, 0xE1);
                }
            }
            if (!BtlMember_GetActiveGauge(chr)->unk28 || chr->unk1000 <= 0) {
                if (BtlAct_CheckRecoveryInput(chr, 0)) {
                    ({ __auto_type __r2l209 = (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAct_GetQueued))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAct_GetQueued)))(chr)); __auto_type __r2l210 = (chr); ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request)))(__r2l210, __r2l209); });
                }
            }
            if (BtlChar_IsStage4Or27()) {
                if (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag)))(chr, 0x17)) {
                    ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request)))(chr, 0xE6);
                }
            }
        }
        if (chr->unkFE0 > 0) {
            ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request)))(chr, 0xE0);
        }
    }
}





s32 BtlAct_FallHandler(BtlActBChr *chr, s32 phase) {
    BtlActBPose * __ptr32 __uptr pos;
    s32 air;
    s32 land;
    f32 blend;

    if (phase == 0) {
        blend = 0x999999p-26f;
        air = BtlAct_IsAirMotion(chr, 1);
        if (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAct_GetPrev))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAct_GetPrev)))(chr) == 0xD5) {
            blend = 0x999999p-25f;
        }
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 anim, f32 blend))BtlAnim_Play))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 anim, f32 blend))BtlAnim_Play)))(chr, air ? 0xC7 : 0xC6, blend);
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_ClearFlag))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_ClearFlag)))(chr, 0xE);
    }
    if (phase == 1) {
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 flags))BtlAnim_AdvanceLoop))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 flags))BtlAnim_AdvanceLoop)))(chr, 0);
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 yawMode, s32 pitchMode, s32 dirMode, f32 speed, f32 accel))BtlMove_Step))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 yawMode, s32 pitchMode, s32 dirMode, f32 speed, f32 accel))BtlMove_Step)))(chr, 6, 5, 7, 0x0p0f, 0x9e0650p-26f);
        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr))BtlMove_Fall))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr))BtlMove_Fall)))(chr);
        BtlActB_SetReactionFlags(chr);
        if (BtlMember_GetActiveGauge(chr)->unk28) {
            ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x96);
            if (BtlChar_IsFree(chr)) {
                if (!((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag)))(chr, 0x1D)) {
                    ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0xE7);
                    if (BtlInput_IsPressed(chr, 0x100000)) {
                        chr->unk1000--;
                    }
                }
            }
        }
    }
    if (phase == 2) {
        land = 0;
        if (BtlChar_IsStage4Or27()) {
            if (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag)))(chr, 0xF)) {
                land = 1;
            } else if (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag)))(chr, 0x17)) {
                if (BtlChar_IsFree(chr)) {
                    ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request)))(chr, 0xE6);
                }
            }
        } else {
            if (BtlAct_GetFramesToGround(chr) < 0x800000p-22f || ((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag)))(chr, 0xF) || ((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag)))(chr, 0x1F)) {
                land = 1;
            }
        }




        {extern int Port_StoryActive(void);float gap=((__typeof__(*(((f32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAct_GetHeight))) *)(((f32 (* __ptr32 __uptr )(BtlActBChr *chr))BtlAct_GetHeight)))(chr);
         if(!land&&Port_StoryActive()&&BtlChar_IsDead(chr)&&chr->actionFrame>6&&
            !((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag)))(chr,0x11)&&gap>=(-0xccccccp-27f)&&gap<=0xccccccp-27f){
          land=1;
          {extern char*getenv(const char*);extern void Port_Dbg3(const char*,int,int,int,int);
           if(getenv("BT3_STORY_ACTOR_LOG"))Port_Dbg3("story KO ground contact",chr->player,(int)(gap*1000),0xD9,0xDC);}
         }}

        if (land) {
            ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request)))(chr, 0xDC);
            if (BtlChar_IsFree(chr) && !((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag)))(chr, 0x1E)) {
                ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 action))BtlColl_AddActionBit))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 action))BtlColl_AddActionBit)))(chr, 0x25);
                if (BtlInput_IsHeld(chr, 0xF0)) {
                    if (!BtlParam_CanFly(chr)) {
                        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request)))(chr, 0x25);
                    } else {
                        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request)))(chr, 0x27);
                    }
                }
            }
            if (((__typeof__(*(((BtlActBPose * __ptr32 __uptr (* __ptr32 __uptr )(BtlActBChr *chr))BtlChar_GetPos))) *)(((BtlActBPose * __ptr32 __uptr (* __ptr32 __uptr )(BtlActBChr *chr))BtlChar_GetPos)))(chr)->groundFlags & 0x40) {
                pos = ((__typeof__(*(((BtlActBPose * __ptr32 __uptr (* __ptr32 __uptr )(BtlActBChr *chr))BtlChar_GetPos))) *)(((BtlActBPose * __ptr32 __uptr (* __ptr32 __uptr )(BtlActBChr *chr))BtlChar_GetPos)))(chr);
                if (BtlStage_GetBottom() < pos->pos.y) {
                    if (BtlActB_TickMemberChange(chr, 0)) {
                        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request)))(chr, 0xF6);
                    }
                }
            }
        }
        if (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag)))(chr, 0x11)) {
            ({ __auto_type __r2l211 = (BtlAct_GetDownAction(chr)); __auto_type __r2l212 = (chr); ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request)))(__r2l212, __r2l211); });
        }
        if (((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag)))(chr, 0x16)) {
            if (BtlChar_IsFree(chr)) {
                ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request)))(chr, 0xE6);
            }
        }
        if (BtlInput_IsPressed(chr, 0x100000)) {
            if (BtlChar_IsFree(chr)) {
                if (!((__typeof__(*(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(BtlActBChr *chr, s32 bit))BtlChar_TestFlag)))(chr, 0x1D)) {
                    if (!BtlMember_GetActiveGauge(chr)->unk28 || chr->unk1000 <= 0) {
                        ((__typeof__(*(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request))) *)(((void (* __ptr32 __uptr )(BtlActBChr *chr, s32 id))BtlAct_Request)))(chr, 0xE6);
                    }
                }
            }
        }
    }
}
