# 1 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_act_f.c"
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
# 1 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_act_f.c" 2
# 1 "port/include/mod_damage_safe.h" 1




static int MD_Clamp(long long v){return v>2147483647LL?2147483647:v<(-2147483647LL-1)?(-2147483647-1):(int)v;}
static int MD_Add(int a,int b){return MD_Clamp((long long)a+b);}
static int MD_MulDiv(int a,int b,int divisor){return divisor?MD_Clamp((long long)a*b/divisor):0;}
static int MD_FromDouble(double v){if(v!=v)return 0;return v>=0x1fffffffc00000p-22?2147483647:v<=(-0x10000000000000p-21)?(-2147483647-1):(int)v;}
static int MD_FloatScale(int value,float scale){float product=value*scale;return MD_FromDouble((double)product);}
static int MD_Round10(int value){int rem;if(value<10)return value;rem=value%10;return rem?MD_Add(value-rem,10):value;}
static int MD_ComboTimer(int damage){int v;if(damage>=20000)return 90;v=(int)(damage*0xf00000p-19f*0xd1b717p-37f)+30;return v>90?90:v;}
# 2 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_act_f.c" 2
extern int Port_CombatScaleDamage(void*,int);
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 4 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_act_f.c" 2
# 1 "include/battle/btl_act_f.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/btl_act_f.h" 2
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
# 6 "include/battle/btl_act_f.h" 2
# 21 "include/battle/btl_act_f.h"
typedef struct BtlSuperPose {
               Vec4 pos;
               Vec4 rot;
               u8 unk20[0x98 - 0x20];
               f32 unk98;
               f32 velY;
} BtlSuperPose;


typedef struct BtlSuperAnimData {
              u16 unk0;
              u16 frames;
} BtlSuperAnimData;


typedef struct BtlSuperObj {
                u8 unk0[0xA40];
                u32 flags;
                u8 unkA44[0xBD8 - 0xA44];
                BtlSuperAnimData * __ptr32 __uptr subAnim;
} BtlSuperObj;


typedef struct BtlSuperGauge {
               s32 health;
               u8 unk4[0x20 - 0x4];
               s32 variant;
               u8 unk24[0x38 - 0x24];
               s32 used[5];
               s32 fired[5];
} BtlSuperGauge;


typedef struct BtlSuperChr {
                 s32 player;
                 u8 unk4[0x3D0 - 0x4];
                 s32 work[0x14];
                 u8 unk420[0x964 - 0x420];
                 s32 actionFrame;
                 u8 unk968[0xD94 - 0x968];


                 s32 dmgUnk0;
                 s32 dmgTotal;
                 s32 dmgPerHit;
                 s32 dmgHits;
                 s32 dmgFlags;
                 s32 dmgUnk14;
                 s32 drainHealth;
                 s32 drainHealthStep;
                 s32 dmgUnk20;
                 s32 drainKi;
                 s32 drainKiStep;
                 s32 drainFrom;
                 s32 drainTo;
                 u8 unkDC8[0xE40 - 0xDC8];
                 s32 cooldown;
                 f32 charge;
                 s32 chargeFull;
                 u8 unkE4C[0xE5C - 0xE4C];
                 s32 unkE5C;
                 s32 unkE60;
                 u8 unkE64[0xEC4 - 0xE64];
                 s32 unkEC4;
                 u8 unkEC8[0xEE8 - 0xEC8];
                 s32 unkEE8;
                 u8 unkEEC[0xEF8 - 0xEEC];

                 s32 rushHits;
                 u8 unkEFC[0xF10 - 0xEFC];
                 s32 rushFrames;
                 s32 rushFrameA;
                 s32 rushFrameB;
                 s32 rushStepA;
                 s32 rushStepB;
                 u8 unkF24[0x12D0 - 0xF24];

                 s32 formChara;
                 s32 formCostume;
                 u8 unk12D8[0x12E0 - 0x12D8];
                 s32 form14;
                 s32 form18;
                 s32 form1C;
                 s32 form20;
                 u8 unk12F0[0x1594 - 0x12F0];
                 s32 inputClass;
                 u8 unk1598[0x1600 - 0x1598];
} BtlSuperChr;

void BtlSuper_RequestCut(BtlSuperChr *chr, s32 cls);
void BtlSuper_SetStartFx(BtlSuperChr *chr, s32 cls);
void BtlSuper_SetClassFlag(BtlSuperChr *chr, s32 cls, s32 force);
void BtlSuper_RequestHitStop(BtlSuperChr *chr, s32 light);
void BtlSuper_SetFiringFlags(BtlSuperChr *chr);
void BtlSuper_SetClass(BtlSuperChr *chr, s32 cls);
void BtlSuper_SetRushFlags(BtlSuperChr *chr);
void BtlSuper_ShakeOnEvent(BtlSuperChr *chr, s32 cls, s32 kind);
void BtlSuper_FitAnimToEvent(BtlSuperChr *chr, f32 seconds);
void BtlSuper_SetObjUnk(BtlSuperChr *chr);
void BtlSuper_VibrateCharge(BtlSuperChr *chr);
void BtlSuper_Recoil(BtlSuperChr *chr, s32 cls, s32 loop);
void BtlSuper_MeasureRushStep(BtlSuperChr *chr, s32 cls, s32 step);
void BtlSuper_Begin(BtlSuperChr *chr, s32 cls, s32 force);
void BtlSuper_PlayStartSound(BtlSuperChr *chr, s32 cls, s32 force);
void BtlSuper_Leave(BtlSuperChr *chr, s32 cls);
void BtlSuper_SetupRushDamage(BtlSuperChr *chr, s32 cls, s32 fromAnim);
void BtlSuper_Finish(BtlSuperChr *chr, s32 cls);
void BtlAct_SuperBeamHandler(BtlSuperChr *chr, s32 phase);
void BtlAct_SuperWarpBeamHandler(BtlSuperChr *chr, s32 phase);
void BtlAct_SuperLongBeamHandler(BtlSuperChr *chr, s32 phase);
void BtlAct_SuperChargeHandler(BtlSuperChr *chr, s32 phase);
void BtlAct_SuperRepeatHandler(BtlSuperChr *chr, s32 phase);
void BtlAct_SuperQuickBeamHandler(BtlSuperChr *chr, s32 phase);
void BtlAct_SuperQuickLongBeamHandler(BtlSuperChr *chr, s32 phase);
# 5 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_act_f.c" 2
# 42 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_act_f.c"
extern BtlSuperObj *BtlChar_GetObj(BtlSuperChr *chr);
extern BtlSuperPose *BtlChar_GetPos(BtlSuperChr *chr);
extern s32 BtlChar_TestFlag(BtlSuperChr *chr, s32 bit);
extern void BtlChar_SetFlag(BtlSuperChr *chr, s32 bit);
extern void BtlChar_SetHeldFlag(BtlSuperChr *chr, s32 bit);
extern void BtlChar_ClearFlag(BtlSuperChr *chr, s32 bit);
extern void BtlChar_ClearFlagRange(BtlSuperChr *chr, u32 a, u32 b);
extern s32 BtlChar_IsFlagRaised(BtlSuperChr *chr, u32 n);
extern void BtlChar_SetFxBit(BtlSuperChr *chr, s32 n);
extern void BtlCharSnd_PlayCommon(BtlSuperChr *chr, s32 id);
extern void ChrCam_RequestCut(BtlSuperChr *chr, s32 arg1, s32 arg2);
extern void ChrCam_EndCut(BtlSuperChr *chr);
extern void ChrCam_AddShake(BtlSuperChr *chr, f32 strength, f32 time);
extern void BtlCharApi_RumbleNear(Vec4 *pos, f32 near, f32 far, f32 power, f32 time);
extern void BtlCharApi_ShakeCamsNear(Vec4 *pos, f32 near, f32 far, f32 arg3, f32 arg4);
extern void BtlChar_SetVibration(BtlSuperChr *chr, f32 power, f32 seconds);
extern void BtlChar_Vibrate(BtlSuperChr *chr, f32 power, f32 seconds);
extern f32 BtlUtil_WrapAngle(f32 a);
extern s32 BtlUtil_Min(s32 a, s32 b);
extern s32 BtlUtil_Clamp(s32 v, s32 lo, s32 hi);
extern void BtlAct_Request(BtlSuperChr *chr, s32 id);
extern s32 BtlAct_GetRequested(BtlSuperChr *chr);
extern s32 BtlAct_IsTechniqueId(s32 id);
extern void BtlAct_PushAngle(BtlSuperChr *chr, f32 angle, f32 speed, f32 arg);
extern void BtlAct_SetObjUnk(BtlSuperChr *chr, f32 a, f32 b);
extern void BtlAnim_PlaySub(BtlSuperChr *chr, s32 anim);
extern void BtlAnim_SetStep(BtlSuperChr *chr, f32 step);
extern void BtlAnim_SetDuration(BtlSuperChr *chr, f32 seconds);
extern f32 BtlAnim_GetFrame(BtlSuperChr *chr);
extern s32 BtlAnim_TestAttr(BtlSuperChr *chr, u64 mask);
extern s32 BtlAnim_PassedFrame(BtlSuperChr *chr, f32 frame);
extern BtlSuperGauge *BtlMember_GetActiveGauge(BtlSuperChr *chr);
extern s32 BtlOpp_GetParamWord0(BtlSuperChr *chr);
extern void BtlOpp_GetTargetRot(BtlSuperChr *chr, Vec4 *out);
extern void BtlOpp_GetObjVecFA0(BtlSuperChr *chr, Vec4 *out);
extern void BtlMove_SetHeading(BtlSuperChr *chr, f32 yaw, f32 pitch);
extern void BtlChar_SetUnk1310(BtlSuperChr *chr, Vec4 *v);

extern s32 BtlAct_GetCurrentClass(BtlSuperChr *chr);
extern s32 BtlAct_GetPrev(BtlSuperChr *chr);

extern int Port_StoryClothesProtected(int);




extern void BtlAct_SetFormCurrent(BtlSuperChr *chr);
extern void BtlAct_SetPitchMotion(BtlSuperChr *chr, s32 motionUp, s32 motionDown, s32 recalc);
extern void BtlAnim_Play(BtlSuperChr *chr, s32 anim, f32 blend);
extern void BtlAnim_Request(BtlSuperChr *chr, s32 anim, f32 blend);
extern s32 BtlAnim_GetId(BtlSuperChr *chr);
extern s32 BtlAnim_Advance(BtlSuperChr *chr, s32 flags);


extern s32 BtlAnim_AdvanceThen(BtlSuperChr *chr, s32 next, f32 blend, s32 flags);
extern void BtlAnim_AdvanceLoop(BtlSuperChr *chr, s32 flags);
extern s32 BtlAnim_IsNew(BtlSuperChr *chr);
extern void BtlMove_TurnYaw(BtlSuperChr *chr, s32 mode, f32 maxStep);
extern void BtlMove_TurnPitch(BtlSuperChr *chr, s32 mode, f32 maxStep);
extern void BtlMove_TurnModelYaw(BtlSuperChr *chr, f32 maxStep, f32 rate);
extern void BtlMove_SetDirection(BtlSuperChr *chr, s32 mode);
extern void BtlMove_Step(BtlSuperChr *chr, s32 yawMode, s32 pitchMode, s32 dirMode, f32 speed, f32 accel);
extern void BtlMove_ApplyGravity(BtlSuperChr *chr);
extern void BtlMove_WarpInFrontOfOpponent(BtlSuperChr *chr, f32 gap);
extern void BtlMove_SnapToOpponent(BtlSuperChr *chr);
extern s32 BtlMove_CountOwnBeams(BtlSuperChr *chr);
extern s32 BtlMember_SpendKi(BtlSuperChr *chr, s32 amount, s32 force);
extern s32 BtlMember_Damage(BtlSuperChr *chr, s32 amount, s32 flags);
extern s32 BtlMember_HasAbility(BtlSuperChr *chr, s32 n);
extern void BtlChar_ResetLook(BtlSuperChr *chr);
extern void BtlChar_SavePlacement(BtlSuperChr *chr);
extern s32 BtlInput_TestAction(BtlSuperChr *chr, s32 id, s32 want);
extern void BtlChange_RequestChara(s32 player, s32 chara, s32 costume, s32 variant, s32 animChara, s32 unk18,
                                   s32 voiceChara);
extern s32 BtlChange_IsLoadedFor(s32 player);
extern void BtlChange_SetReady(s32 player);
extern void BtlChange_SetDone(s32 player);


extern s32 BtlSuper_GetFlagsA(BtlSuperChr *chr, s32 cls);
extern s32 BtlSuper_GetFlags(BtlSuperChr *chr, s32 cls);
extern s32 BtlSuper_GetId(BtlSuperChr *chr, s32 cls);
extern f32 BtlSuper_GetShotTime(BtlSuperChr *chr, s32 cls);
extern s32 BtlSuper_GetShots(BtlSuperChr *chr, s32 cls);
extern s32 BtlSuper_GetRecoilDamage(BtlSuperChr *chr, s32 cls);
extern s32 BtlSuper_GetHitDirKind(BtlSuperChr *chr, s32 cls);
extern s32 BtlSuper_GetStepCount(BtlSuperChr *chr, s32 cls);
extern s32 BtlSuper_GetDrain(BtlSuperChr *chr, s32 cls);
extern s32 BtlSuper_GetCooldownFrames(BtlSuperChr *chr, s32 cls);
extern s32 BtlSuper_GetChargeLimitFrames(BtlSuperChr *chr, s32 cls);
extern s32 BtlSuper_GetDamage(BtlSuperChr *chr, s32 cls, s32 a2, s32 a3);
extern s32 BtlSuper_GetKiCost(BtlSuperChr *chr, s32 cls);
extern s32 BtlSuper_IsThrow(BtlSuperChr *chr, s32 cls);

extern s32 BtlObjAnim_QueryEvent(BtlSuperObj *obj, u64 mask, s32 layer, s32 mode);
extern void BtlObj_SetColorMode(BtlSuperObj *obj, s32 bit, s32 on);


void BtlSuper_RequestCut(BtlSuperChr *chr, s32 cls) {
    s32 cut = 0;

    switch (cls) {
    case 2:
        cut = 0;
        break;
    case 3:
        cut = 1;
        break;
    case 4:
        cut = 2;
        break;
    }
    ChrCam_RequestCut(chr, 0, cut);
}


void BtlSuper_SetStartFx(BtlSuperChr *chr, s32 cls) {
    s32 bit = 0;

    switch (cls) {
    case 2:
        bit = 0x3E;
        break;
    case 3:
        bit = 0x3F;
        break;
    case 4:
        bit = 0x40;
        break;
    }
    BtlChar_SetFxBit(chr, bit);
}


void BtlSuper_SetClassFlag(BtlSuperChr *chr, s32 cls, s32 force) {
    s32 flag = 0;

    if (force == 0 && cls == 4) {
        return;
    }
    switch (cls) {
    case 2:
        flag = 0xE0;
        break;
    case 3:
        flag = 0xE1;
        break;
    case 4:
        flag = 0xE2;
        break;
    }
    BtlChar_SetFlag(chr, flag);
}


void BtlSuper_RequestHitStop(BtlSuperChr *chr, s32 light) {
    if (light) {
        BtlChar_SetFlag(chr, 0x44);
        BtlChar_SetFlag(chr, 0x45);
        BtlChar_SetFlag(chr, 0x126);
    } else {
        BtlChar_SetFlag(chr, 0x42);
        BtlChar_SetFlag(chr, 0x43);
        BtlChar_SetFlag(chr, 0x44);
        BtlChar_SetFlag(chr, 0x45);
        BtlChar_SetFlag(chr, 0x46);
        BtlChar_SetFlag(chr, 0x125);
        BtlChar_SetFlag(chr, 0x12A);
    }
    BtlChar_SetFlag(chr, 0x128);
}


void BtlSuper_SetFiringFlags(BtlSuperChr *chr) {
    BtlChar_SetFlag(chr, 0xD5);
    BtlChar_SetFlag(chr, 0xBB);
    BtlChar_SetFlag(chr, 0x127);
    if (!BtlChar_TestFlag(chr, 0xE) && !BtlChar_TestFlag(chr, 0xF)) {
        BtlChar_SetHeldFlag(chr, 0xE);
    }
}



void BtlSuper_SetClass(BtlSuperChr *chr, s32 cls) {
    chr->inputClass = cls;
}


void BtlSuper_SetRushFlags(BtlSuperChr *chr) {
    BtlChar_SetFlag(chr, 0xD5);
    BtlChar_SetFlag(chr, 0x1A);
    BtlChar_SetFlag(chr, 0x3F);
    BtlChar_SetFlag(chr, 0xBB);
    BtlChar_SetFlag(chr, 0x128);
    BtlChar_SetFlag(chr, 0x18);
    BtlChar_SetFlag(chr, 0x12D);
}


void BtlSuper_ShakeOnEvent(BtlSuperChr *chr, s32 cls, s32 kind) {
    BtlSuperObj * __ptr32 __uptr obj = BtlChar_GetObj(chr);
    u32 flags = BtlSuper_GetFlagsA(chr, cls);

    switch (kind) {
    case 0:
        if (flags & 0x4000000) {
            s32 n = BtlObjAnim_QueryEvent(obj, 0x400, 0, 3);

            if (n == 1) {
                s32 frame = BtlObjAnim_QueryEvent(obj, 0x400, 0, 0) - 4;

                if (frame < 0) {
                    frame = 0;
                }
                if (BtlAnim_PassedFrame(chr, frame)) {
                    if (flags & 0x10000000) {
                        ({ __auto_type __r2l1 = (0xccccccp-26f); __auto_type __r2l2 = (0xa00000p-20f); __auto_type __r2l3 = (0xfa0000p-14f); __auto_type __r2l4 = (0xc80000p-17f); __auto_type __r2l5 = (&BtlChar_GetPos(chr)->pos); BtlCharApi_ShakeCamsNear(__r2l5, __r2l4, __r2l3, __r2l2, __r2l1); });
                        ({ __auto_type __r2l6 = (0x999999p-25f); __auto_type __r2l7 = (0x800000p-23f); __auto_type __r2l8 = (0xfa0000p-14f); __auto_type __r2l9 = (0xc80000p-17f); __auto_type __r2l10 = (&BtlChar_GetPos(chr)->pos); BtlCharApi_RumbleNear(__r2l10, __r2l9, __r2l8, __r2l7, __r2l6); });
                    } else {
                        ChrCam_AddShake(chr, 0xa00000p-20f, 0xccccccp-26f);
                        BtlChar_Vibrate(chr, 0x800000p-23f, 0x999999p-25f);
                    }
                }
            } else if (n >= 2) {
                if (BtlAnim_TestAttr(chr, 0x400)) {
                    if (flags & 0x10000000) {
                        ({ __auto_type __r2l11 = (0xccccccp-27f); __auto_type __r2l12 = (0xa00000p-20f); __auto_type __r2l13 = (0xfa0000p-14f); __auto_type __r2l14 = (0xc80000p-17f); __auto_type __r2l15 = (&BtlChar_GetPos(chr)->pos); BtlCharApi_ShakeCamsNear(__r2l15, __r2l14, __r2l13, __r2l12, __r2l11); });
                        ({ __auto_type __r2l16 = (0xccccccp-26f); __auto_type __r2l17 = (0x800000p-23f); __auto_type __r2l18 = (0xfa0000p-14f); __auto_type __r2l19 = (0xc80000p-17f); __auto_type __r2l20 = (&BtlChar_GetPos(chr)->pos); BtlCharApi_RumbleNear(__r2l20, __r2l19, __r2l18, __r2l17, __r2l16); });
                    } else {
                        ChrCam_AddShake(chr, 0xa00000p-20f, 0xccccccp-27f);
                        BtlChar_Vibrate(chr, 0x800000p-23f, 0xccccccp-26f);
                    }
                }
            }
        }
        break;
    case 1:
        if (flags & 0x8000000) {
            if (flags & 0x10000000) {
                ({ __auto_type __r2l21 = (0xccccccp-27f); __auto_type __r2l22 = (0xc00000p-22f); __auto_type __r2l23 = (0xfa0000p-14f); __auto_type __r2l24 = (0xc80000p-17f); __auto_type __r2l25 = (&BtlChar_GetPos(chr)->pos); BtlCharApi_ShakeCamsNear(__r2l25, __r2l24, __r2l23, __r2l22, __r2l21); });
                ({ __auto_type __r2l26 = (0xccccccp-27f); __auto_type __r2l27 = (0x800000p-23f); __auto_type __r2l28 = (0xfa0000p-14f); __auto_type __r2l29 = (0xc80000p-17f); __auto_type __r2l30 = (&BtlChar_GetPos(chr)->pos); BtlCharApi_RumbleNear(__r2l30, __r2l29, __r2l28, __r2l27, __r2l26); });
            } else {
                ChrCam_AddShake(chr, 0xc00000p-22f, 0xccccccp-27f);
                BtlChar_Vibrate(chr, 0x800000p-23f, 0xccccccp-27f);
            }
        }
        break;
    }
}


void BtlSuper_FitAnimToEvent(BtlSuperChr *chr, f32 seconds) {
    f32 event = ({ __auto_type __r2l31 = (BtlChar_GetObj(chr)); BtlObjAnim_QueryEvent(__r2l31, 0x400, 0, 0); });
    f32 frame;
    f32 step;

    if (event < 0x0p0f) {
        BtlAnim_SetDuration(chr, 0xccccccp-27f);
        return;
    }
    frame = BtlAnim_GetFrame(chr);
    if (event - 0x800000p-22f < frame) {
        return;
    }
    if (seconds < 0x888888p-28f) {
        step = event - frame;
    } else {
        f32 rest = event - frame;

        step = event / (seconds * 0xf00000p-19f);
        if (rest < step) {
            step = rest;
        }
    }
    BtlAnim_SetStep(chr, step);
}


void BtlSuper_SetObjUnk(BtlSuperChr *chr) {
    BtlAct_SetObjUnk(chr, 0xccccccp-26f, 0x800000p-22f);
}


void BtlSuper_VibrateCharge(BtlSuperChr *chr) {
    BtlChar_SetVibration(chr, 0xccccccp-24f, 0xccccccp-27f);
}



void BtlSuper_Recoil(BtlSuperChr *chr, s32 cls, s32 loop) {
    s32 push = 0;

    switch (BtlSuper_GetHitDirKind(chr, cls)) {
    case 0:
    case 9:
        push = 1;
        break;
    case 1:
    case 2:
    case 3:
    case 4:
    case 6:
    case 8:
        push = loop == 0;
        break;
    case 5:
    case 7:
        break;
    }
    if (push) {
        ({ __auto_type __r2l32 = (0xa00000p-21f); __auto_type __r2l33 = (0x800000p-23f); __auto_type __r2l34 = (BtlUtil_WrapAngle(BtlChar_GetPos(chr)->rot.y + 0xc90fdap-22f)); __auto_type __r2l35 = (chr); BtlAct_PushAngle(__r2l35, __r2l34, __r2l33, __r2l32); });
    }
}



void BtlSuper_MeasureRushStep(BtlSuperChr *chr, s32 cls, s32 step) {
    s32 count = BtlSuper_GetStepCount(chr, cls);
    BtlSuperObj * __ptr32 __uptr obj;

    if (step < count) {
        obj = BtlChar_GetObj(chr);
        if (step == 0) {
            chr->rushHits = 0;
            chr->rushFrameA = 0;
            chr->rushFrameB = 0;
            chr->rushStepA = -1;
            chr->rushStepB = -1;
            chr->rushFrames = 0;
        }
        BtlAnim_PlaySub(chr, step + cls * 0x22 + 0xD8);
        if (obj->subAnim != 0) {
            chr->rushHits += BtlObjAnim_QueryEvent(obj, 0x200000000, 1, 3);
            if (chr->rushStepA < 0) {
                if (BtlObjAnim_QueryEvent(obj, 0x20000, 1, 3) > 0) {
                    chr->rushFrameA += BtlObjAnim_QueryEvent(obj, 0x20000, 1, 0);
                    chr->rushStepA = step;
                } else {
                    chr->rushFrameA = chr->rushFrameA + (obj->subAnim->frames + 0x800000p-23f);
                }
            }
            if (chr->rushStepB < 0) {
                if (BtlObjAnim_QueryEvent(obj, 0x40000, 1, 3) > 0) {
                    chr->rushFrameB += BtlObjAnim_QueryEvent(obj, 0x40000, 1, 2);
                    chr->rushStepB = step;
                } else {
                    chr->rushFrameB = chr->rushFrameB + (obj->subAnim->frames + 0x800000p-23f);
                }
            }
            chr->rushFrames += obj->subAnim->frames;
            if (step < count - 1) {
                chr->rushFrames = chr->rushFrames + 0x800000p-23f;
            }
        }
    }
}



void BtlSuper_Begin(BtlSuperChr *chr, s32 cls, s32 force) {
    if (force == 0 && cls == 4) {
        return;
    }
    BtlChar_GetPos(chr)->unk98 = 0x0p0f;
    BtlChar_GetPos(chr)->velY = 0x0p0f;
    BtlChar_ClearFlagRange(chr, 0x9B, 0xA0);
    BtlChar_ClearFlagRange(chr, 0xA7, 0xAA);
    BtlChar_SetFlag(chr, 0x29);
    chr->charge = 0x0p0f;
    chr->chargeFull = 0;
    BtlMember_GetActiveGauge(chr)->used[cls]++;
    if (!BtlChar_TestFlag(chr, 0xF)) {
        BtlChar_SetHeldFlag(chr, 0xE);
    }
    if ((BtlSuper_GetFlags(chr, cls) & 0x8000) && !BtlChar_TestFlag(chr, 0x98)) {
        ({ __auto_type __r2l36 = (BtlChar_GetObj(chr)); BtlObj_SetColorMode(__r2l36, 2, 1); });
    }
}


void BtlSuper_PlayStartSound(BtlSuperChr *chr, s32 cls, s32 force) {
    if (force == 0 && cls == 4) {
        return;
    }
    BtlCharSnd_PlayCommon(chr, 0x2B);
}



void BtlSuper_Leave(BtlSuperChr *chr, s32 cls) {
    BtlSuperObj * __ptr32 __uptr obj;

    if (BtlAct_IsTechniqueId(BtlAct_GetRequested(chr))) {
        return;
    }
    chr->cooldown = BtlSuper_GetCooldownFrames(chr, cls);
    BtlChar_ClearFlagRange(chr, 0xA7, 0xAA);
    BtlChar_ClearFlag(chr, 0x11F);
    if ((BtlSuper_GetFlags(chr, cls) & 0x8000) && !BtlChar_TestFlag(chr, 0x98)) {
        obj = BtlChar_GetObj(chr);
        if (obj->flags & 0x40000) {
            BtlObj_SetColorMode(obj, 2, 0);
        }
    }
    switch (BtlSuper_GetId(chr, cls)) {
    case 0x268:
        chr->unkE5C = 0;
        break;
    case 0x2CD:
        chr->unkE60 = 0;
        break;
    }
}


static int sSatanBuuRushHit[16];



/* Wide positive combat amounts. Round at the original formula boundaries.
   Split multiply/divide so a representable quotient never wraps. */
typedef long long D64;
static D64 DReal(double x){
    return !(x>0)?0:x>=0x1p63?9223372036854775807LL:(D64)x;
}
static int DNative(D64 v){return v>2147483647LL?2147483647:v<0?0:(int)v;}
static D64 DAdd(D64 a,D64 b){
    return b>0 && a>9223372036854775807LL-b?9223372036854775807LL:a+b;
}
static D64 DRatio(D64 v,int m,int n){
    if(v<=0 || m<=0 || n<=0)return 0;
    D64 q=v/n;
    if(q>9223372036854775807LL/m)return 9223372036854775807LL;
    return DAdd(q*m,(v%n)*m/n);
}
static D64 DScale(D64 v,float k){
    float old=(float)v*k;
    if(v<=2147483647 && old<0x1p31f)return DReal(old);
    return DReal((double)v*(double)k);
}
static D64 DRound(D64 v){return v<10 || !(v%10)?v:DAdd(v,10-v%10);}

static D64 Share64(D64 damage,int hits,D64 cap,int grab){
 if(damage<=0||hits<0)return 0;
 D64 raw=damage/(hits+5LL);
 if(raw>cap)raw=cap;
 D64 up=raw%10?DAdd(raw,10-raw%10):raw;
 if(grab)return hits&&up>(damage-1)/hits?raw:up;
 return hits>1&&up>(damage-1)/(hits-1)?raw:up;
}
extern D64 RushBase64(void*,int),MeleeDamage64(void*),ScaleCombat64(void*,int);
extern void Queue64(int,D64,D64);
static D64 rush_damage_total(BtlSuperChr *chr,D64 damage){
    damage=DRound(damage);
    if(BtlChar_TestFlag(chr,0xA0))damage=DAdd(damage,damage/2);
    if(chr->unkEE8)damage/=2;
    return damage;
}

void BtlSuper_SetupRushDamage(BtlSuperChr *chr, s32 cls, s32 fromAnim) {
    Vec4 v;
    Vec4 rot;
    D64 damage;
    s32 drain;
    s32 from;
    s32 to;
    s32 tmp;
    s32 immune;

    int player=chr->player;Queue64(player,0,0);
    if(player>=0&&player<16)sSatanBuuRushHit[player]=-1;

    BtlChar_SetFlag(chr, 0xA1);
    chr->dmgHits = 0;
    chr->dmgUnk0 = 0;
    chr->dmgTotal = 0;
    chr->dmgPerHit = 0;
    chr->dmgFlags = 0;
    chr->dmgUnk14 = 0;
    chr->drainHealth = 0;
    chr->drainHealthStep = 0;
    chr->dmgUnk20 = 0;
    chr->drainKi = 0;
    chr->drainKiStep = 0;
    chr->drainFrom = -1;
    chr->drainTo = -1;
    if (!(BtlSuper_GetFlags(chr, cls) & 0x1000000)) {
        damage=({ __auto_type __r2l37 = (RushBase64(chr,cls)); __auto_type __r2l38 = (chr); rush_damage_total(__r2l38, __r2l37); });
        if (fromAnim) {
            chr->dmgHits = ({ __auto_type __r2l39 = (BtlChar_GetObj(chr)); BtlObjAnim_QueryEvent(__r2l39, 0x200000000, 0, 3); });
        } else {
            chr->dmgHits = chr->rushHits;
        }
        D64 per=Share64(damage,chr->dmgHits,ScaleCombat64(chr,15000),0);
        Queue64(player,damage,per);
        chr->dmgUnk0=chr->dmgTotal=DNative(damage);
        chr->dmgPerHit=DNative(per);
        chr->dmgFlags = 0x180;
        switch (cls) {
        case 2:
            chr->dmgFlags = 0x800180;
            break;
        case 3:
            chr->dmgFlags = 0x1000180;
            break;
        case 4:
            chr->dmgFlags = 0x2000180;
            break;
        }

        if(player>=0&&player<16&&cls==4&&BtlSuper_GetId(chr,cls)==740){
            extern int Port_SatanBuuRushTotal(void*,int),Port_SatanBuuRushCap(int);
            extern s32 BtlSuper_GetThrowCostume(BtlSuperChr*,s32);
            int costume=BtlSuper_GetThrowCostume(chr,cls);
            int total=Port_SatanBuuRushTotal(chr,costume);
            if(total>=0)sSatanBuuRushHit[player]=({ __auto_type __r2l43 = (Port_SatanBuuRushCap(costume)); __auto_type __r2l44 = (chr->dmgHits); __auto_type __r2l45 = (rush_damage_total(chr,total)); DNative(Share64(__r2l45,__r2l44,__r2l43,0)); });
        }

        immune = BtlOpp_GetParamWord0(chr) & 0x80;
        if (!immune) {
            drain = BtlSuper_GetDrain(chr, cls);
            if (drain > 0) {
                from = chr->rushFrameA;
                to = chr->rushFrameB;
                from = BtlUtil_Min(from, chr->rushFrames - 30);
                to = BtlUtil_Min(to, chr->rushFrames - 30);
                if (to < from) {
                    s32 swap = from;

                    from = to;
                    to = swap;
                }
                chr->dmgUnk14 = drain;
                chr->drainHealth = drain;
                tmp = (to - from) / 2;
                if (tmp <= immune) {
                    tmp = 1;
                }
                chr->drainHealthStep = drain / tmp + 1;
                chr->drainFrom = from;
                chr->drainTo = to;
            }
        }
        if (BtlSuper_GetFlags(chr, cls) & 0x400) {
            chr->dmgPerHit = 0;
            Queue64(player,damage,0);
            chr->dmgFlags |= 0x200;
            if (chr->unkEC4) {
                Queue64(player,1,0);chr->dmgUnk0 = 1;
                chr->dmgTotal = 1;
                chr->dmgFlags |= 3;
            }
        }
    }
    if (BtlSuper_GetFlags(chr, cls) & 0x200000) {
        BtlOpp_GetTargetRot(chr, &rot);
        BtlMove_SetHeading(chr, rot.y, 0x0p0f);
        BtlChar_SetFlag(chr, 0x9B);
        BtlOpp_GetObjVecFA0(chr, &v);
        BtlChar_SetUnk1310(chr, &v);
    }
    if (BtlSuper_GetId(chr, cls) == 0x2EF) {
        if (!(BtlOpp_GetParamWord0(chr) & 0x80)) {
            chr->unkE60 = BtlUtil_Clamp(chr->unkE60 + 5, 0, 10);
        }
    }

    {extern void Port_AssistRushSetup(int,int,int);Port_AssistRushSetup(chr->player,cls,fromAnim);}

}


void BtlSuper_Finish(BtlSuperChr *chr, s32 cls) {
    if (BtlSuper_GetFlags(chr, cls) & 0x4000) {
        BtlChar_SetHeldFlag(chr, 0x1D);
        BtlChar_SetHeldFlag(chr, 0x1E);
        BtlChar_SetFlag(chr, 0x35);
        BtlAct_Request(chr, 0xD9);
    } else {
        BtlAct_Request(chr, 0xB);
    }
}
# 606 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_act_f.c"
void BtlAct_SuperBeamHandler(BtlSuperChr *chr, s32 phase) {
    s32 * __ptr32 __uptr timer = &chr->work[2];
    s32 cls = BtlAct_GetCurrentClass(chr);
    u32 flagsB = BtlSuper_GetFlags(chr, cls);

    if (phase == 0) {
        BtlAnim_Play(chr, ((cls) * 0x22 + 0xC1 + (0)), 0x0p0f);
        BtlSuper_Begin(chr, cls, 0);
        BtlSuper_PlayStartSound(chr, cls, 0);
        BtlMove_TurnYaw(chr, 2, 0xc90fdap-22f);
        BtlMove_TurnPitch(chr, 5, 0xc90fdap-22f);
        BtlMove_TurnModelYaw(chr, 0xc90fdap-22f, 0x800000p-23f);
        BtlSuper_SetStartFx(chr, cls);
        BtlSuper_SetClassFlag(chr, cls, 0);
        BtlSuper_RequestCut(chr, cls);
        ({ __auto_type __r2l46 = (BtlSuper_GetKiCost(chr, cls)); __auto_type __r2l47 = (chr); BtlMember_SpendKi(__r2l47, __r2l46, 1); });
        BtlChar_ResetLook(chr);
        if ((flagsB & 0x2000) && BtlMember_GetActiveGauge(chr)->variant == 0 && (!Port_StoryClothesProtected(chr->player))) {
            chr->work[0] |= 1;
        }
    }
    if (phase == 1) {
        BtlSuperObj * __ptr32 __uptr obj = BtlChar_GetObj(chr);
        s32 aim = 0;

        if (BtlSuper_GetFlagsA(chr, cls) & 0x800) {
            aim = 1;
        }
        if (chr->actionFrame == 1 && (chr->work[0] & 1)) {
            BtlChar_SavePlacement(chr);
            BtlAct_SetFormCurrent(chr);
            BtlChange_RequestChara(chr->player, chr->formChara, chr->formCostume, chr->form14, chr->form18,
                                   chr->form1C, chr->form20);
        }
        switch (BtlAnim_GetId(chr)) {
        case 0x105:
        case 0x127:
        case 0x149:
            aim = 1;
            BtlAnim_AdvanceThen(chr, ((cls) * 0x22 + 0xC1 + (1)), 0x0p0f, 0);
            BtlSuper_RequestHitStop(chr, 0);
            BtlSuper_SetClass(chr, cls);
            break;
        case 0x106:
        case 0x128:
        case 0x14A:
            aim = 1;
            BtlAnim_AdvanceLoop(chr, 0);
            BtlSuper_RequestHitStop(chr, 0);
            BtlSuper_SetClass(chr, cls);
            BtlSuper_SetObjUnk(chr);
            BtlSuper_VibrateCharge(chr);
            if (++*timer > 150) {
                BtlChar_SetHeldFlag(chr, 0xA7);
            }

            {extern int Port_StoryBeamChargeGate(int);extern int DFChargeLock(int);int gate=DFChargeLock(chr->player);if(!gate)gate=Port_StoryBeamChargeGate(chr->player);
             if(gate==1){*timer=0;BtlChar_ClearFlag(chr,0xA7);}
             else if(gate==2)BtlChar_SetHeldFlag(chr,0xA7);}

            if (BtlChar_TestFlag(chr, 0xA7)) {
                if (chr->work[0] & 1) {
                    if (BtlChange_IsLoadedFor(chr->player)) {
                        BtlChange_SetReady(chr->player);
                        BtlAnim_Request(chr, ((cls) * 0x22 + 0xC1 + (2)), 0x0p0f);
                        *timer = 0;
                    }
                } else {
                    BtlAnim_Request(chr, ((cls) * 0x22 + 0xC1 + (2)), 0x0p0f);
                    *timer = 0;
                }
            }
            break;
        case 0x107:
        case 0x129:
        case 0x14B:
            BtlAnim_AdvanceThen(chr, ((cls) * 0x22 + 0xC1 + (3)), 0x0p0f, 0);
            BtlSuper_ShakeOnEvent(chr, cls, 0);
            BtlSuper_Recoil(chr, cls, 0);
            BtlSuper_SetClass(chr, cls);
            if (BtlAnim_GetFrame(chr) < BtlObjAnim_QueryEvent(obj, 0x400, 0, 0)) {
                aim = 1;
                BtlSuper_RequestHitStop(chr, 1);
            }
            if (BtlAnim_IsNew(chr)) {
                ChrCam_EndCut(chr);
                if (flagsB & 0x2000) {
                    ({ __auto_type __r2l48 = (BtlMember_GetActiveGauge(chr)->health - 1); __auto_type __r2l49 = (chr); BtlMember_Damage(__r2l49, __r2l48, 0x5B); });
                    BtlMember_GetActiveGauge(chr)->fired[cls]++;
                }
                if (chr->work[0] & 1) {
                    BtlChange_SetDone(chr->player);
                    BtlChar_SetFlag(chr, 0xF5);
                    BtlChar_SetFlag(chr, 0x55);
                }
            }
            break;
        case 0x108:
        case 0x12A:
        case 0x14C:
            BtlAnim_AdvanceLoop(chr, 0);
            BtlSuper_ShakeOnEvent(chr, cls, 1);
            BtlSuper_Recoil(chr, cls, 1);

            {extern int Port_StorySpiritBallPending(int);
             if(Port_StorySpiritBallPending(chr->player))*timer=0;}

            if (++*timer > 150) {
                BtlChar_SetHeldFlag(chr, 0xA8);
            }
            if (BtlChar_TestFlag(chr, 0xA8)) {
                BtlAnim_Request(chr, ((cls) * 0x22 + 0xC1 + (6)), 0x0p0f);
                *timer = 0;
            }
            break;
        case 0x10B:
        case 0x12D:
        case 0x14F:
            if (BtlAnim_Advance(chr, 0)) {
                chr->work[1] = 1;
            }
            break;
        }
        if (BtlSuper_IsThrow(chr, cls)) {
            BtlSuper_MeasureRushStep(chr, cls, chr->actionFrame);
        }
        if (!(flagsB & 0x1000)) {
            ({ __auto_type __r2l50 = (aim); __auto_type __r2l51 = (BtlAnim_GetId(chr) + 0xE); __auto_type __r2l52 = (BtlAnim_GetId(chr) + 7); __auto_type __r2l53 = (chr); BtlAct_SetPitchMotion(__r2l53, __r2l52, __r2l51, __r2l50); });
        }
        if (aim) {
            BtlMove_Step(chr, 2, 5, 2, 0x0p0f, 0xed0979p-24f);
            BtlMove_ApplyGravity(chr);
        } else {
            BtlMove_Step(chr, 6, 5, 2, 0x0p0f, 0xed0979p-24f);
            BtlMove_ApplyGravity(chr);
        }
        BtlChar_SetFxBit(chr, 0x10);
        BtlSuper_SetFiringFlags(chr);
        if (BtlInput_TestAction(chr, 0x6F, 1)) {
            BtlChar_SetHeldFlag(chr, 0x9E);
            BtlChar_SetHeldFlag(chr, 0x9D);
            BtlChar_SetHeldFlag(chr, 0x9C);
            if (BtlChar_IsFlagRaised(chr, 0x9C)) {
                BtlCharSnd_PlayCommon(chr, 0x14);
                BtlCharSnd_PlayCommon(chr, 0x15);
                BtlCharSnd_PlayCommon(chr, 0x1C);
            }
        }
    }
    if (phase == 2) {
        if (BtlChar_TestFlag(chr, 0x73)) {
            BtlAct_Request(chr, cls + 0x128);
        }
        if (BtlChar_TestFlag(chr, 0x72)) {
            BtlAct_Request(chr, cls + 0x12B);
        }
        if (chr->work[1]) {
            BtlSuper_Finish(chr, cls);
        }
    }
    if (phase == 3) {
        BtlSuper_Leave(chr, cls);
    }
}





void BtlAct_SuperWarpBeamHandler(BtlSuperChr *chr, s32 phase) {
    s32 * __ptr32 __uptr sub = &chr->work[3];
    s32 * __ptr32 __uptr stage = &chr->work[4];
    s32 * __ptr32 __uptr timer = &chr->work[2];
    s32 cls = BtlAct_GetCurrentClass(chr);

    if (phase == 0) {
        BtlAnim_Play(chr, ((cls) * 0x22 + 0xC1 + (0)), 0x0p0f);
        BtlSuper_Begin(chr, cls, 0);
        BtlSuper_PlayStartSound(chr, cls, 0);
        BtlMove_TurnYaw(chr, 2, 0xc90fdap-22f);
        BtlMove_TurnPitch(chr, 5, 0xc90fdap-22f);
        BtlMove_TurnModelYaw(chr, 0xc90fdap-22f, 0x800000p-23f);
        BtlSuper_SetStartFx(chr, cls);
        BtlSuper_SetClassFlag(chr, cls, 0);
        BtlSuper_RequestCut(chr, cls);
        ({ __auto_type __r2l54 = (BtlSuper_GetKiCost(chr, cls)); __auto_type __r2l55 = (chr); BtlMember_SpendKi(__r2l55, __r2l54, 1); });
        BtlChar_ResetLook(chr);
    }
    if (phase == 1) {
        s32 warped = 0;
        BtlSuperObj * __ptr32 __uptr obj = BtlChar_GetObj(chr);
        s32 aim = 0;
        f32 event;
        f32 frame;

        if (BtlSuper_GetFlagsA(chr, cls) & 0x800) {
            aim = 1;
        }
        switch (BtlAnim_GetId(chr)) {
        case 0x105:
        case 0x127:
        case 0x149:
            aim = 1;
            BtlAnim_AdvanceThen(chr, ((cls) * 0x22 + 0xC1 + (1)), 0x0p0f, 0);
            BtlSuper_RequestHitStop(chr, 0);
            BtlSuper_SetClass(chr, cls);
            break;
        case 0x106:
        case 0x128:
        case 0x14A:
            BtlAnim_AdvanceLoop(chr, 0);
            BtlSuper_SetObjUnk(chr);
            BtlSuper_VibrateCharge(chr);
            aim = 1;
            switch (*stage) {
            case 0:
                BtlSuper_RequestHitStop(chr, 0);
                BtlSuper_SetClass(chr, cls);
                if (++*timer > 150) {
                    BtlChar_SetHeldFlag(chr, 0xA7);
                }
                if (BtlChar_TestFlag(chr, 0xA7)) {
                    ++*stage;
                    *sub = 0;
                    *timer = 0;
                    BtlChar_SetFxBit(chr, 0xC);
                    BtlCharSnd_PlayCommon(chr, 0x20);
                }
                break;
            case 1:
                BtlSuper_RequestHitStop(chr, 0);
                if (++*sub > 3) {
                    BtlChar_SetFlag(chr, 0xB);
                }
                if (*sub >= 7) {
                    ++*stage;
                    *sub = 0;
                }
                break;
            case 2:
                BtlSuper_RequestHitStop(chr, 0);
                BtlMove_SnapToOpponent(chr);
                BtlChar_SetFlag(chr, 0xB);
                warped = 1;
                BtlChar_SetFlag(chr, 0xCC);
                ++*stage;
                *sub = 0;
                break;
            case 3:
                BtlSuper_RequestHitStop(chr, 0);
                BtlMove_WarpInFrontOfOpponent(chr, 0xa00000p-18f);
                warped = 1;
                BtlChar_GetPos(chr)->pos.y += 0xa00000p-19f;
                BtlMove_TurnYaw(chr, 2, 0xc90fdap-22f);
                BtlMove_TurnPitch(chr, 1, 0xc90fdap-22f);
                BtlMove_TurnModelYaw(chr, 0xc90fdap-22f, 0x800000p-23f);
                BtlMove_SetDirection(chr, 3);
                BtlChar_SetFlag(chr, 0x3F);
                BtlChar_SetFlag(chr, 0xB);
                BtlChar_SetFxBit(chr, 0xD);
                BtlChar_SetFlag(chr, 0xCC);
                BtlChar_SetFlag(chr, 0xCE);
                BtlChar_SetFlag(chr, 0x24);
                ++*stage;
                *sub = 0;
                break;
            case 4:
                BtlSuper_RequestHitStop(chr, 1);
                if (++*sub == 1) {
                    ChrCam_EndCut(chr);
                }
                if (*sub < 3) {
                    BtlChar_SetFlag(chr, 0xB);
                }
                if (*sub >= 7) {
                    BtlAnim_Request(chr, ((cls) * 0x22 + 0xC1 + (2)), 0x0p0f);
                }
                break;
            }
            break;
        case 0x107:
        case 0x129:
        case 0x14B:
            BtlAnim_AdvanceThen(chr, ((cls) * 0x22 + 0xC1 + (3)), 0x0p0f, 0);
            BtlSuper_ShakeOnEvent(chr, cls, 0);
            BtlSuper_Recoil(chr, cls, 0);
            event = BtlObjAnim_QueryEvent(obj, 0x400, 0, 0);
            frame = BtlAnim_GetFrame(chr);
            if (frame < event - 0x800000p-21f) {
                BtlSuper_RequestHitStop(chr, 1);
            }
            if (frame < event) {
                aim = 1;
            }
            break;
        case 0x108:
        case 0x12A:
        case 0x14C:
            BtlAnim_AdvanceLoop(chr, 0);
            BtlSuper_ShakeOnEvent(chr, cls, 1);
            BtlSuper_Recoil(chr, cls, 1);
            if (++*timer > 150) {
                BtlChar_SetHeldFlag(chr, 0xA8);
            }
            if (BtlChar_TestFlag(chr, 0xA8)) {
                BtlAnim_Request(chr, ((cls) * 0x22 + 0xC1 + (6)), 0x0p0f);
                *timer = 0;
            }
            break;
        case 0x10B:
        case 0x12D:
        case 0x14F:
            if (BtlAnim_Advance(chr, 0)) {
                chr->work[1] = 1;
            }
            break;
        }
        if (!(BtlSuper_GetFlags(chr, cls) & 0x1000)) {
            ({ __auto_type __r2l56 = (aim); __auto_type __r2l57 = (BtlAnim_GetId(chr) + 0xE); __auto_type __r2l58 = (BtlAnim_GetId(chr) + 7); __auto_type __r2l59 = (chr); BtlAct_SetPitchMotion(__r2l59, __r2l58, __r2l57, __r2l56); });
        }
        if (!warped) {
            if (aim) {
                BtlMove_Step(chr, 2, 5, 2, 0x0p0f, 0xed0979p-24f);
                BtlMove_ApplyGravity(chr);
            } else {
                BtlMove_Step(chr, 6, 5, 2, 0x0p0f, 0xed0979p-24f);
                BtlMove_ApplyGravity(chr);
            }
        }
        BtlChar_SetFxBit(chr, 0x10);
        BtlSuper_SetFiringFlags(chr);
        if (BtlInput_TestAction(chr, 0x6F, 1)) {
            BtlChar_SetHeldFlag(chr, 0x9E);
            BtlChar_SetHeldFlag(chr, 0x9D);
            BtlChar_SetHeldFlag(chr, 0x9C);
            if (BtlChar_IsFlagRaised(chr, 0x9C)) {
                BtlCharSnd_PlayCommon(chr, 0x14);
                BtlCharSnd_PlayCommon(chr, 0x15);
                BtlCharSnd_PlayCommon(chr, 0x1C);
            }
        }
    }
    if (phase == 2) {
        if (chr->work[1]) {
            BtlSuper_Finish(chr, cls);
        }
    }
    if (phase == 3) {
        BtlSuper_Leave(chr, cls);
    }
}





void BtlAct_SuperLongBeamHandler(BtlSuperChr *chr, s32 phase) {
    s32 * __ptr32 __uptr timer = &chr->work[2];
    s32 cls = BtlAct_GetCurrentClass(chr);

    if (phase == 0) {
        BtlAnim_Play(chr, ((cls) * 0x22 + 0xC1 + (0)), 0x0p0f);
        BtlSuper_Begin(chr, cls, 0);
        BtlSuper_PlayStartSound(chr, cls, 0);
        BtlMove_TurnYaw(chr, 2, 0xc90fdap-22f);
        BtlMove_TurnPitch(chr, 5, 0xc90fdap-22f);
        BtlMove_TurnModelYaw(chr, 0xc90fdap-22f, 0x800000p-23f);
        BtlSuper_SetStartFx(chr, cls);
        BtlSuper_SetClassFlag(chr, cls, 0);
        BtlSuper_RequestCut(chr, cls);
        ({ __auto_type __r2l60 = (BtlSuper_GetKiCost(chr, cls)); __auto_type __r2l61 = (chr); BtlMember_SpendKi(__r2l61, __r2l60, 1); });
        BtlChar_ResetLook(chr);
    }
    if (phase == 1) {
        s32 aim = 0;

        if (BtlSuper_GetFlagsA(chr, cls) & 0x800) {
            aim = 1;
        }
        switch (BtlAnim_GetId(chr)) {
        case 0x105:
        case 0x127:
        case 0x149:
            aim = 1;
            BtlAnim_AdvanceThen(chr, ((cls) * 0x22 + 0xC1 + (1)), 0x0p0f, 0);
            BtlSuper_RequestHitStop(chr, 0);
            BtlSuper_SetClass(chr, cls);
            break;
        case 0x106:
        case 0x128:
        case 0x14A:
            aim = 1;
            BtlAnim_AdvanceLoop(chr, 0);
            BtlSuper_RequestHitStop(chr, 0);
            BtlSuper_SetClass(chr, cls);
            BtlSuper_SetObjUnk(chr);
            BtlSuper_VibrateCharge(chr);
            if (++*timer > 150) {
                BtlChar_SetHeldFlag(chr, 0xA7);
            }
            if (BtlChar_TestFlag(chr, 0xA7)) {
                BtlAnim_Request(chr, ((cls) * 0x22 + 0xC1 + (2)), 0x0p0f);
                *timer = 0;
            }
            break;
        case 0x107:
        case 0x129:
        case 0x14B:
            BtlAnim_AdvanceThen(chr, ((cls) * 0x22 + 0xC1 + (3)), 0x0p0f, 0);
            BtlSuper_RequestHitStop(chr, 1);
            BtlSuper_ShakeOnEvent(chr, cls, 0);
            BtlSuper_Recoil(chr, cls, 0);
            BtlSuper_SetClass(chr, cls);
            if (BtlAnim_IsNew(chr)) {
                ChrCam_EndCut(chr);
            }
            break;
        case 0x108:
        case 0x12A:
        case 0x14C:
            BtlAnim_AdvanceLoop(chr, 0);
            BtlSuper_RequestHitStop(chr, 1);
            BtlSuper_ShakeOnEvent(chr, cls, 1);
            BtlSuper_Recoil(chr, cls, 1);
            if (++*timer > 150) {
                BtlChar_SetHeldFlag(chr, 0xA8);
            }
            if (BtlChar_TestFlag(chr, 0xA8)) {
                BtlAnim_Request(chr, ((cls) * 0x22 + 0xC1 + (4)), 0x0p0f);
                *timer = 0;
            }
            break;
        case 0x109:
        case 0x12B:
        case 0x14D:
            BtlAnim_AdvanceThen(chr, ((cls) * 0x22 + 0xC1 + (5)), 0x0p0f, 0);
            break;
        case 0x10A:
        case 0x12C:
        case 0x14E:
            BtlAnim_AdvanceLoop(chr, 0);
            if (++*timer > 150) {
                BtlChar_SetHeldFlag(chr, 0xA9);
            }
            if (BtlChar_TestFlag(chr, 0xA9)) {
                BtlAnim_Request(chr, ((cls) * 0x22 + 0xC1 + (6)), 0x0p0f);
                *timer = 0;
            }
            break;
        case 0x10B:
        case 0x12D:
        case 0x14F:
            if (BtlAnim_Advance(chr, 0)) {
                chr->work[1] = 1;
            }
            break;
        }
        if (!(BtlSuper_GetFlags(chr, cls) & 0x1000)) {
            ({ __auto_type __r2l62 = (aim); __auto_type __r2l63 = (BtlAnim_GetId(chr) + 0xE); __auto_type __r2l64 = (BtlAnim_GetId(chr) + 7); __auto_type __r2l65 = (chr); BtlAct_SetPitchMotion(__r2l65, __r2l64, __r2l63, __r2l62); });
        }
        if (aim) {
            BtlMove_Step(chr, 2, 5, 2, 0x0p0f, 0xed0979p-24f);
            BtlMove_ApplyGravity(chr);
        } else {
            BtlMove_Step(chr, 6, 5, 2, 0x0p0f, 0xed0979p-24f);
            BtlMove_ApplyGravity(chr);
        }
        BtlChar_SetFxBit(chr, 0x10);
        BtlSuper_SetFiringFlags(chr);
        if (BtlInput_TestAction(chr, 0x6F, 1)) {
            BtlChar_SetHeldFlag(chr, 0x9E);
            BtlChar_SetHeldFlag(chr, 0x9D);
            BtlChar_SetHeldFlag(chr, 0x9C);
            if (BtlChar_IsFlagRaised(chr, 0x9C)) {
                BtlCharSnd_PlayCommon(chr, 0x14);
                BtlCharSnd_PlayCommon(chr, 0x15);
                BtlCharSnd_PlayCommon(chr, 0x1C);
            }
        }
    }
    if (phase == 2) {
        if (chr->work[1]) {
            BtlSuper_Finish(chr, cls);
        }
    }
    if (phase == 3) {
        BtlSuper_Leave(chr, cls);
    }
}






void BtlAct_SuperChargeHandler(BtlSuperChr *chr, s32 phase) {
    s32 * __ptr32 __uptr timer = &chr->work[2];
    s32 cls = BtlAct_GetCurrentClass(chr);

    if (phase == 0) {
        BtlAnim_Play(chr, ((cls) * 0x22 + 0xC1 + (0)), 0x999999p-26f);
        BtlSuper_Begin(chr, cls, 0);
        BtlSuper_PlayStartSound(chr, cls, 0);
        BtlSuper_SetStartFx(chr, cls);
        BtlSuper_SetClassFlag(chr, cls, 0);
        ({ __auto_type __r2l66 = (BtlSuper_GetKiCost(chr, cls)); __auto_type __r2l67 = (chr); BtlMember_SpendKi(__r2l67, __r2l66, 1); });
    }
    if (phase == 1) {
        BtlSuperObj * __ptr32 __uptr obj = BtlChar_GetObj(chr);
        s32 limit = BtlSuper_GetChargeLimitFrames(chr, cls);
        s32 aim = 0;

        if (BtlSuper_GetFlagsA(chr, cls) & 0x800) {
            aim = 1;
        }
        switch (BtlAnim_GetId(chr)) {
        case 0x105:
        case 0x127:
        case 0x149:
            aim = 1;
            BtlAnim_AdvanceThen(chr, ((cls) * 0x22 + 0xC1 + (1)), 0x0p0f, 0);
            BtlSuper_SetClass(chr, cls);
            BtlChar_SetFlag(chr, 0x53);
            break;
        case 0x106:
        case 0x128:
        case 0x14A:
            BtlAnim_AdvanceLoop(chr, 0);
            BtlSuper_SetObjUnk(chr);
            BtlSuper_VibrateCharge(chr);
            aim = 1;
            BtlSuper_SetClass(chr, cls);
            BtlChar_SetFlag(chr, 0x53);
            if (++*timer >= limit) {
                chr->work[0] |= 1;
            }
            chr->charge = *timer * 0x800000p-22f / limit;
            if (BtlMember_HasAbility(chr, 0x4A)) {
                chr->charge *= 0xc00000p-23f;
            }
            if (chr->charge >= 0x800000p-23f) {
                chr->charge = 0x800000p-23f;
                BtlChar_SetFxBit(chr, 0x1E);
                if (chr->chargeFull == 0) {
                    BtlCharSnd_PlayCommon(chr, 0x14);
                    BtlCharSnd_PlayCommon(chr, 0x15);
                    BtlCharSnd_PlayCommon(chr, 0x1C);
                }
                chr->chargeFull++;
            }

            {extern int Port_StoryBeamChargeGate(int);extern int DFChargeLock(int);int gate=DFChargeLock(chr->player);if(!gate)gate=Port_StoryBeamChargeGate(chr->player);
             if(gate==1){*timer=0;chr->work[0]&=~1;}
             else if(gate==2){chr->work[0]|=1;chr->charge=0x800000p-23f;}}

            if (chr->work[0] & 1) {
                BtlAnim_Request(chr, ((cls) * 0x22 + 0xC1 + (2)), 0x0p0f);
                *timer = 0;
            }
            break;
        case 0x107:
        case 0x129:
        case 0x14B:
            BtlAnim_AdvanceThen(chr, ((cls) * 0x22 + 0xC1 + (3)), 0x0p0f, 0);
            BtlSuper_ShakeOnEvent(chr, cls, 0);
            BtlSuper_Recoil(chr, cls, 0);
            BtlChar_SetFlag(chr, 0x53);
            if (BtlAnim_GetFrame(chr) < BtlObjAnim_QueryEvent(obj, 0x400, 0, 0)) {
                aim = 1;
            }
            break;
        case 0x108:
        case 0x12A:
        case 0x14C:
            BtlAnim_AdvanceLoop(chr, 0);
            BtlSuper_ShakeOnEvent(chr, cls, 1);
            BtlSuper_Recoil(chr, cls, 1);
            if (++*timer > 150) {
                BtlChar_SetHeldFlag(chr, 0xA8);
            }
            if (BtlChar_TestFlag(chr, 0xA8)) {
                BtlAnim_Request(chr, ((cls) * 0x22 + 0xC1 + (6)), 0x0p0f);
                *timer = 0;
            }
            break;
        case 0x10B:
        case 0x12D:
        case 0x14F:
            if (BtlAnim_Advance(chr, 0)) {
                chr->work[1] = 1;
            }
            break;
        }
        if (!(BtlSuper_GetFlags(chr, cls) & 0x1000)) {
            ({ __auto_type __r2l68 = (aim); __auto_type __r2l69 = (BtlAnim_GetId(chr) + 0xE); __auto_type __r2l70 = (BtlAnim_GetId(chr) + 7); __auto_type __r2l71 = (chr); BtlAct_SetPitchMotion(__r2l71, __r2l70, __r2l69, __r2l68); });
        }
        if (aim) {
            BtlMove_Step(chr, 2, 5, 2, 0x0p0f, 0xed0979p-24f);
            BtlMove_ApplyGravity(chr);
        } else {
            BtlMove_Step(chr, 6, 5, 2, 0x0p0f, 0xed0979p-24f);
            BtlMove_ApplyGravity(chr);
        }
        BtlChar_SetFxBit(chr, 0x10);
        BtlSuper_SetFiringFlags(chr);
        BtlChar_SetFlag(chr, 0xA2);
    }
    if (phase == 2) {
        switch (BtlAnim_GetId(chr)) {
        case 0x105:
        case 0x127:
        case 0x149:
            break;
        case 0x106:
        case 0x128:
        case 0x14A:
            if (BtlInput_TestAction(chr, 0x6F, 1)) {
                BtlChar_SetHeldFlag(chr, 0x9E);
                BtlChar_SetHeldFlag(chr, 0x9D);
                chr->work[0] |= 1;
                if (chr->charge >= 0x800000p-23f) {
                    BtlChar_SetHeldFlag(chr, 0x9C);
                }
            }
            break;
        case 0x107:
        case 0x129:
        case 0x14B:
            break;
        case 0x108:
        case 0x12A:
        case 0x14C:
            break;
        case 0x10B:
        case 0x12D:
        case 0x14F:
            break;
        }
        if (chr->work[1]) {
            BtlSuper_Finish(chr, cls);
        }
    }
    if (phase == 3) {
        BtlSuper_Leave(chr, cls);
    }
}


static inline s32 BtlSuper_IsLastShot(BtlSuperChr *chr, s32 cls, s32 *shots) {
    if (BtlMember_GetActiveGauge(chr)->health == 1) {
        return 1;
    }
    if (*shots < BtlSuper_GetShots(chr, cls)) {
        return 0;
    }
    return 1;
}





void BtlAct_SuperRepeatHandler(BtlSuperChr *chr, s32 phase) {
    s32 * __ptr32 __uptr timer = &chr->work[2];
    s32 * __ptr32 __uptr shots = &chr->work[3];
    s32 cls = BtlAct_GetCurrentClass(chr);

    if (phase == 0) {
        BtlAnim_Play(chr, ((cls) * 0x22 + 0xC1 + (0)), 0x0p0f);
        BtlSuper_Begin(chr, cls, 0);
        BtlSuper_PlayStartSound(chr, cls, 0);
        BtlMove_TurnYaw(chr, 2, 0xc90fdap-22f);
        BtlMove_TurnPitch(chr, 5, 0xc90fdap-22f);
        BtlMove_TurnModelYaw(chr, 0xc90fdap-22f, 0x800000p-23f);
        BtlSuper_SetStartFx(chr, cls);
        BtlSuper_SetClassFlag(chr, cls, 0);
        BtlSuper_RequestCut(chr, cls);
        ({ __auto_type __r2l72 = (BtlSuper_GetKiCost(chr, cls)); __auto_type __r2l73 = (chr); BtlMember_SpendKi(__r2l73, __r2l72, 1); });
        BtlChar_ResetLook(chr);
    }
    if (phase == 1) {
        BtlSuperObj * __ptr32 __uptr obj = BtlChar_GetObj(chr);
        s32 aim = 0;

        if (BtlSuper_GetFlagsA(chr, cls) & 0x800) {
            aim = 1;
        }
        switch (BtlAnim_GetId(chr)) {
        case 0x105:
        case 0x127:
        case 0x149:
            BtlAnim_AdvanceThen(chr, ((cls) * 0x22 + 0xC1 + (1)), 0x0p0f, 0);
            BtlSuper_RequestHitStop(chr, 0);
            BtlSuper_SetClass(chr, cls);
            if (BtlInput_TestAction(chr, 0x6F, 1)) {
                BtlChar_SetHeldFlag(chr, 0x9E);
                BtlChar_SetHeldFlag(chr, 0x9D);
                BtlChar_SetHeldFlag(chr, 0x9C);
                if (BtlChar_IsFlagRaised(chr, 0x9C)) {
                    BtlCharSnd_PlayCommon(chr, 0x14);
                    BtlCharSnd_PlayCommon(chr, 0x15);
                    BtlCharSnd_PlayCommon(chr, 0x1C);
                }
            }
            aim = 1;
            break;
        case 0x106:
        case 0x128:
        case 0x14A:
            BtlAnim_AdvanceLoop(chr, 0);
            BtlSuper_RequestHitStop(chr, 0);
            BtlSuper_SetObjUnk(chr);
            BtlSuper_VibrateCharge(chr);
            BtlSuper_SetClass(chr, cls);
            if (BtlInput_TestAction(chr, 0x6F, 1)) {
                BtlChar_SetHeldFlag(chr, 0x9E);
                BtlChar_SetHeldFlag(chr, 0x9D);
                BtlChar_SetHeldFlag(chr, 0x9C);
                if (BtlChar_IsFlagRaised(chr, 0x9C)) {
                    BtlCharSnd_PlayCommon(chr, 0x14);
                    BtlCharSnd_PlayCommon(chr, 0x15);
                    BtlCharSnd_PlayCommon(chr, 0x1C);
                }
            }
            aim = 1;
            if (++*timer > 150) {
                BtlChar_SetHeldFlag(chr, 0xA7);
            }


            {extern int Port_StoryBeamChargeGate(int);extern int DFChargeLock(int);int gate=DFChargeLock(chr->player);if(!gate)gate=Port_StoryBeamChargeGate(chr->player);
             if(gate==1){*timer=0;BtlChar_ClearFlag(chr,0xA7);}
             else if(gate==2)BtlChar_SetHeldFlag(chr,0xA7);}

            if (BtlChar_TestFlag(chr, 0xA7)) {
                BtlAnim_Request(chr, ((cls) * 0x22 + 0xC1 + (2)), 0x0p0f);
                *timer = 0;
            }
            break;
        case 0x107:
        case 0x129:
        case 0x14B:
            BtlAnim_AdvanceThen(chr, ((cls) * 0x22 + 0xC1 + (3)), 0x0p0f, 0);
            BtlSuper_ShakeOnEvent(chr, cls, 0);
            BtlSuper_Recoil(chr, cls, 0);
            if (BtlAnim_GetFrame(chr) < BtlObjAnim_QueryEvent(obj, 0x400, 0, 0)) {
                aim = 1;
                BtlSuper_RequestHitStop(chr, 1);
            }
            if (BtlAnim_IsNew(chr)) {
                ({ __auto_type __r2l74 = (BtlSuper_GetRecoilDamage(chr, cls)); __auto_type __r2l75 = (chr); BtlMember_Damage(__r2l75, __r2l74, 0x42B); });
                ++*shots;
                *timer = 0;
                ChrCam_EndCut(chr);
                if (*shots == 1) {
                    BtlChar_ClearFlag(chr, 0x9E);
                    BtlChar_ClearFlag(chr, 0x9D);
                }
            }
            break;
        case 0x108:
        case 0x12A:
        case 0x14C:
            BtlAnim_AdvanceLoop(chr, 0);
            BtlSuper_ShakeOnEvent(chr, cls, 1);
            BtlSuper_Recoil(chr, cls, 1);
            break;
        case 0x10B:
        case 0x12D:
        case 0x14F:
            if (BtlAnim_Advance(chr, 0)) {
                chr->work[1] = 1;
            }
            break;
        }
        if (!(BtlSuper_GetFlags(chr, cls) & 0x1000)) {
            ({ __auto_type __r2l76 = (aim); __auto_type __r2l77 = (BtlAnim_GetId(chr) + 0xE); __auto_type __r2l78 = (BtlAnim_GetId(chr) + 7); __auto_type __r2l79 = (chr); BtlAct_SetPitchMotion(__r2l79, __r2l78, __r2l77, __r2l76); });
        }
        if (aim) {
            BtlMove_Step(chr, 2, 5, 2, 0x0p0f, 0xed0979p-24f);
            BtlMove_ApplyGravity(chr);
        } else {
            BtlMove_Step(chr, 6, 5, 2, 0x0p0f, 0xed0979p-24f);
            BtlMove_ApplyGravity(chr);
        }
        BtlChar_SetFxBit(chr, 0x10);
        BtlSuper_SetFiringFlags(chr);
        BtlChar_SetFlag(chr, 0xA3);
    }
    if (phase == 2) {
        s32 stop;

        switch (BtlAnim_GetId(chr)) {
        case 0x105:
        case 0x127:
        case 0x149:
            break;
        case 0x106:
        case 0x128:
        case 0x14A:
            break;
        case 0x107:
        case 0x129:
        case 0x14B:
            if (!BtlSuper_IsLastShot(chr, cls, shots)) {
                BtlSuper_SetClass(chr, cls);
            }
            break;
        case 0x108:
        case 0x12A:
        case 0x14C:
            ++*timer;
            if (*timer >= (s32)(BtlSuper_GetShotTime(chr, cls) * 0xf00000p-19f) - 1) {
                stop = 1;
            } else if (BtlMember_GetActiveGauge(chr)->health == 1) {
                stop = 1;
            } else if (*shots < BtlSuper_GetShots(chr, cls)) {
                stop = 0;
            } else {
                stop = 1;
            }
            if (stop) {
                if (BtlMove_CountOwnBeams(chr) <= 0) {
                    BtlAnim_Request(chr, ((cls) * 0x22 + 0xC1 + (6)), 0x0p0f);
                    *timer = 0;
                }
            } else {
                BtlSuper_SetClass(chr, cls);
                if (*timer >= 16) {
                    if (BtlInput_TestAction(chr, 0x6F, 1)) {
                        BtlAnim_Request(chr, ((cls) * 0x22 + 0xC1 + (2)), 0x0p0f);
                    }
                }
            }
            break;
        case 0x10B:
        case 0x12D:
        case 0x14F:
            break;
        }
        if (chr->work[1]) {
            BtlSuper_Finish(chr, cls);
        }
    }
    if (phase == 3) {
        BtlSuper_Leave(chr, cls);
    }
}





void BtlAct_SuperQuickBeamHandler(BtlSuperChr *chr, s32 phase) {
    s32 * __ptr32 __uptr timer = &chr->work[2];
    s32 cls = BtlAct_GetCurrentClass(chr);

    if (phase == 0) {
        BtlAnim_Play(chr, ((cls) * 0x22 + 0xC1 + (0)), 0x0p0f);
        BtlSuper_Begin(chr, cls, 1);
        BtlSuper_SetStartFx(chr, cls);
        BtlChar_SetHeldFlag(chr, 0xE);
        if (BtlAct_GetPrev(chr) == 0x2E) {
            BtlChar_SetFlag(chr, 0xCD);
        }
    }
    if (phase == 1) {
        BtlSuperObj * __ptr32 __uptr obj = BtlChar_GetObj(chr);
        s32 aim = 0;

        if (BtlSuper_GetFlagsA(chr, cls) & 0x800) {
            aim = 1;
        }
        switch (BtlAnim_GetId(chr)) {
        case 0x105:
        case 0x127:
        case 0x149:
            BtlAnim_SetDuration(chr, 0xccccccp-27f);
            aim = 1;
            BtlAnim_AdvanceThen(chr, ((cls) * 0x22 + 0xC1 + (2)), 0x0p0f, 0);
            chr->charge = 0x0p0f;
            break;
        case 0x107:
        case 0x129:
        case 0x14B:
            BtlSuper_FitAnimToEvent(chr, 0xccccccp-27f);
            BtlAnim_AdvanceThen(chr, ((cls) * 0x22 + 0xC1 + (3)), 0x0p0f, 0);
            BtlSuper_ShakeOnEvent(chr, cls, 0);
            BtlSuper_Recoil(chr, cls, 0);
            if (BtlAnim_GetFrame(chr) < BtlObjAnim_QueryEvent(obj, 0x400, 0, 0)) {
                aim = 1;
            }
            break;
        case 0x108:
        case 0x12A:
        case 0x14C:
            BtlAnim_AdvanceLoop(chr, 0);
            BtlSuper_ShakeOnEvent(chr, cls, 1);
            BtlSuper_Recoil(chr, cls, 1);
            if (++*timer > 150) {
                BtlChar_SetHeldFlag(chr, 0xA8);
            }
            if (BtlChar_TestFlag(chr, 0xA8)) {
                BtlAnim_Request(chr, ((cls) * 0x22 + 0xC1 + (6)), 0x0p0f);
                *timer = 0;
            }
            break;
        case 0x10B:
        case 0x12D:
        case 0x14F:
            if (BtlAnim_Advance(chr, 0)) {
                chr->work[1] = 1;
            }
            break;
        }
        if (!(BtlSuper_GetFlags(chr, cls) & 0x1000)) {
            ({ __auto_type __r2l80 = (aim); __auto_type __r2l81 = (BtlAnim_GetId(chr) + 0xE); __auto_type __r2l82 = (BtlAnim_GetId(chr) + 7); __auto_type __r2l83 = (chr); BtlAct_SetPitchMotion(__r2l83, __r2l82, __r2l81, __r2l80); });
        }
        if (aim) {
            BtlMove_Step(chr, 2, 5, 2, 0x0p0f, 0xed0979p-24f);
            BtlMove_ApplyGravity(chr);
        } else {
            BtlMove_Step(chr, 6, 5, 2, 0x0p0f, 0xed0979p-24f);
            BtlMove_ApplyGravity(chr);
        }
        BtlChar_SetFxBit(chr, 0x10);
        BtlChar_SetFlag(chr, 0xD5);
        BtlChar_SetFlag(chr, 0xA4);
    }
    if (phase == 2) {
        if (chr->work[1]) {
            BtlSuper_Finish(chr, cls);
        }
    }
    if (phase == 3) {
        BtlSuper_Leave(chr, cls);
    }
}





void BtlAct_SuperQuickLongBeamHandler(BtlSuperChr *chr, s32 phase) {
    s32 * __ptr32 __uptr timer = &chr->work[2];
    s32 cls = BtlAct_GetCurrentClass(chr);

    if (phase == 0) {
        BtlAnim_Play(chr, ((cls) * 0x22 + 0xC1 + (0)), 0x0p0f);
        BtlSuper_Begin(chr, cls, 0);
        BtlSuper_SetStartFx(chr, cls);
        BtlChar_SetHeldFlag(chr, 0xE);
        if (BtlAct_GetPrev(chr) == 0x2E) {
            BtlChar_SetFlag(chr, 0xCD);
        }
    }
    if (phase == 1) {
        s32 aim = 0;

        if (BtlSuper_GetFlagsA(chr, cls) & 0x800) {
            aim = 1;
        }
        switch (BtlAnim_GetId(chr)) {
        case 0x105:
        case 0x127:
        case 0x149:
            BtlAnim_SetDuration(chr, 0xccccccp-27f);
            aim = 1;
            BtlAnim_AdvanceThen(chr, ((cls) * 0x22 + 0xC1 + (2)), 0x0p0f, 0);
            chr->charge = 0x0p0f;
            break;
        case 0x107:
        case 0x129:
        case 0x14B:
            BtlSuper_FitAnimToEvent(chr, 0xccccccp-27f);
            BtlAnim_AdvanceThen(chr, ((cls) * 0x22 + 0xC1 + (4)), 0x0p0f, 0);
            BtlSuper_ShakeOnEvent(chr, cls, 0);
            BtlSuper_Recoil(chr, cls, 0);
            if (BtlAnim_IsNew(chr)) {
                ChrCam_EndCut(chr);
            }
            break;
        case 0x109:
        case 0x12B:
        case 0x14D:
            BtlSuper_FitAnimToEvent(chr, 0xccccccp-27f);
            BtlAnim_AdvanceThen(chr, ((cls) * 0x22 + 0xC1 + (5)), 0x0p0f, 0);
            break;
        case 0x10A:
        case 0x12C:
        case 0x14E:
            BtlAnim_AdvanceLoop(chr, 0);
            if (++*timer > 150) {
                BtlChar_SetHeldFlag(chr, 0xA9);
            }
            if (BtlChar_TestFlag(chr, 0xA9)) {
                BtlAnim_Request(chr, ((cls) * 0x22 + 0xC1 + (6)), 0x0p0f);
                *timer = 0;
            }
            break;
        case 0x10B:
        case 0x12D:
        case 0x14F:
            if (BtlAnim_Advance(chr, 0)) {
                chr->work[1] = 1;
            }
            break;
        }
        if (!(BtlSuper_GetFlags(chr, cls) & 0x1000)) {
            ({ __auto_type __r2l84 = (aim); __auto_type __r2l85 = (BtlAnim_GetId(chr) + 0xE); __auto_type __r2l86 = (BtlAnim_GetId(chr) + 7); __auto_type __r2l87 = (chr); BtlAct_SetPitchMotion(__r2l87, __r2l86, __r2l85, __r2l84); });
        }
        if (aim) {
            BtlMove_Step(chr, 2, 5, 2, 0x0p0f, 0xed0979p-24f);
            BtlMove_ApplyGravity(chr);
        } else {
            BtlMove_Step(chr, 6, 5, 2, 0x0p0f, 0xed0979p-24f);
            BtlMove_ApplyGravity(chr);
        }
        BtlChar_SetFxBit(chr, 0x10);
        BtlChar_SetFlag(chr, 0xD5);
        BtlChar_SetFlag(chr, 0xA4);
    }
    if (phase == 2) {
        if (chr->work[1]) {
            BtlSuper_Finish(chr, cls);
        }
    }
    if (phase == 3) {
        BtlSuper_Leave(chr, cls);
    }
}





# 1 "include/battle/btl_act_g.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/btl_act_g.h" 2
# 15 "include/battle/btl_act_g.h"
typedef struct ActGPose {
               Vec4 pos;
               Vec4 rot;
               Vec4 unk20;
               Vec4 unk30;
               Vec4 moved;
               Vec4 unk50;
               Vec4 unk60;
               Vec4 impulse;
               Vec4 dir;
               f32 pitch;
               f32 yaw;
               f32 speed;
               f32 fallSpeed;
} ActGPose;


typedef struct ActGThrow {
               s32 tech;
               s32 atkSide;
               s32 defSide;
               s32 slot;
               s32 unk10;
               s32 unk14;
               s32 unk18;
               s32 unk1C;
               s32 unk20;
               s32 unk24;
               s32 unk28;
               s32 unk2C;
               s32 unk30;
               s32 unk34;
               s32 unk38;
               s32 unk3C;
               s32 unk40;
               s32 unk44;
               s32 unk48;
               s32 unk4C;
               s32 unk50;
               s32 unk54;
               s32 unk58;
               s32 unk5C;
               f32 unk60;
               f32 unk64;
} ActGThrow;


typedef struct ActGReact {
               s32 reaction;
               s32 unk4;
               s32 unk8;
               s32 back;
               s32 unk10;
               s32 silent;
               f32 scale;
               f32 yaw;
               f32 turnYaw;
               f32 turnPitch;
               f32 launchA;
               f32 launchB;
               s32 stun;
               s32 unk34;
               s32 unk38;
               s32 damage;
               s32 unk40;
               s32 slot;
               s32 unk48;
} ActGReact;


typedef struct ActGForm {
               s32 unk0;
               s32 chara;
               s32 costume;
               s32 unkC;
               s32 unk10;
               s32 unk14;
               s32 unk18;
               s32 unk1C;
               s32 unk20;
               s32 unk24;
               s32 unk28;
               s32 unk2C;
} ActGForm;


typedef struct ActGGauge {
               s32 health;
               s32 healthMax;
               s32 unk8;
               s32 ki;
               s32 kiMax;
               s32 blast;
               s32 blastMax;
               s32 unk1C;
               s32 variant;
               u8 unk24[0x4C - 0x24];
               s32 unk4C[5];
} ActGGauge;


typedef struct ActGQueue {
               s32 unk0;
               s32 total;
               s32 perHit;
               s32 hits;
               s32 flags;
               s32 unk14;
               s32 drainHealth;
               s32 drainHealthStep;
               s32 unk20;
               s32 drainKi;
               s32 drainKiStep;
               s32 drainFrom;
               s32 drainTo;
} ActGQueue;


typedef struct ActGTrack {
               u16 flags;
               u16 count;
               u32 key[6];
} ActGTrack;

typedef struct ActGAnim {
               u8 unk0[6];
               u16 rootTrack;
} ActGAnim;


typedef struct ActGObj {
                u8 unk0[0xB40];
                ActGAnim * __ptr32 __uptr anim;
} ActGObj;


typedef struct ActGChr {
                 s32 player;
                 s32 pad;
                 s32 side;
                 s32 objId;
                 u8 unk10[0x3D0 - 0x10];
                 s32 work[0x14];
                 u8 unk420[0x964 - 0x420];
                 s32 actionFrame;
                 u8 unk968[0x970 - 0x968];
                 s32 holdAction;
                 u8 unk974[0xD94 - 0x974];
                 ActGQueue queue;
                 u8 unkDC8[0xE4C - 0xDC8];
                 s32 clashPower;
                 u8 unkE50[0xE90 - 0xE50];
                 ActGThrow thr;
                 s32 rushHits;
                 f32 stepFrame[5];
                 u8 unkF10[0xFB0 - 0xF10];
                 ActGReact react;
                 u8 unkFFC[0x12CC - 0xFFC];
                 ActGForm form;
                 u8 unk12FC[0x1600 - 0x12FC];
} ActGChr;

void BtlAct_SuperRushDashHandler(ActGChr *chr, s32 phase);
void BtlAct_SuperRushStrikeHandler(ActGChr *chr, s32 phase);
void BtlAct_SuperRushSequenceHandler(ActGChr *chr, s32 phase);
void BtlAct_SuperRushFlyHandler(ActGChr *chr, s32 phase);
void BtlAct_SuperRushFollowHandler(ActGChr *chr, s32 phase);
void BtlAct_SuperRushFinishHandler(ActGChr *chr, s32 phase);
void BtlAct_SuperRushCaughtHandler(ActGChr *chr, s32 phase);
s32 BtlAct_UltimateStartHandler(ActGChr *chr, s32 phase);
void BtlAct_ClashStruggleHandler(ActGChr *chr, s32 phase);
void BtlAct_ClashLostHandler(ActGChr *chr, s32 phase);
s32 BtlAct_SuperLaunchedUpHandler(ActGChr *chr, s32 phase);
s32 BtlAct_ChangeRandomCharaHandler(ActGChr *chr, s32 phase);
void BtlActThrow_SetupDamage(ActGChr *chr, s32 extraHit);
void BtlActThrow_TurnByRootYaw(ActGChr *chr);
# 1643 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_act_f.c" 2
# 1683 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_act_f.c"
extern f32 Vec3_Length(Vec4 *v);
extern f32 BtlUtil_WrapAngle(f32 a);
extern f32 BtlUtil_MinF(f32 a, f32 b);
extern f32 BtlUtil_ClampF(f32 v, f32 lo, f32 hi);
# 1698 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_act_f.c"
extern void BtlChar_SetSmallVibration(ActGChr *chr, f32 seconds);





extern f32 BtlOpp_GetGapXZ(ActGChr *chr);
extern void BtlColl_SetFramesToReach(ActGChr *chr, f32 scale);


extern s32 BtlAct_GetCurrent(ActGChr *chr);

extern s32 BtlAct_GetQueued(ActGChr *chr);
# 1720 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_act_f.c"
extern s32 BtlAnim_WasNew(ActGChr *chr);
extern f32 BtlAnim_GetProgress(ActGChr *chr);







extern void BtlMove_Advance(ActGChr *chr, f32 speed, f32 accel);
extern void BtlMove_SetLeanX(ActGChr *chr, f32 v);
extern void BtlMove_SteerAtOpponent(ActGChr *chr, f32 closeSpeed, f32 yawAccel, f32 pitchAccel, f32 yawMax, f32 pitchMax, f32 maxStep);
# 1745 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_act_f.c"
extern s32 BtlAct_GetLandingAction(ActGChr *chr, s32 slot, s32 arg2);
extern f32 BtlOpp_GetTargetYaw(ActGChr *chr);

extern void BtlMove_MoveVertical(ActGChr *chr, f32 speed, f32 accel);
extern s32 BtlSuper_GetUnk1E(ActGChr *chr, s32 slot);






extern void BtlAct_SetFormRandom(ActGChr *chr);



extern void BtlChange_RequestChara(s32 player, s32 chara, s32 costume, s32 variant, s32 animChara, s32 unk18, s32 voiceChara);
extern s32 BtlChange_IsLoadedFor(s32 player);
extern void BtlChange_SetReady(s32 player);
extern void BtlChange_SetDone(s32 player);
extern void BtlAnim_JumpToEnd(ActGChr *chr);
extern void BtlAnim_EnableHandle(ActGChr *chr);

extern s32 BtlAtk_GetDamage(ActGChr *chr);
extern s32 BtlAtk_GetThrowParamC(ActGChr *chr);
extern s32 BtlAtk_GetThrowParamE(ActGChr *chr);

extern s32 BtlOpp_GetPlayer(ActGChr *chr);
extern ActGChr *BtlChar_Get(s32 i);
extern s32 BtlChar_IsDead(ActGChr *chr);
extern void BtlChar_RequestPlaceRelative(ActGChr *chr, s32 slot, s32 step, s32 self);
extern void BtlChar_ResetUnk1310(ActGChr *chr);
extern void BtlChange_RequestObject(s32 player, s32 id, s32 costume, s32 variant, s32 slot);
extern void BtlPartner_LinkToOwner(ActGChr *chr);
extern void BtlPartner_SetFlag80(ActGChr *chr, s32 on);
extern void BtlPartner_PlayAnim(ActGChr *chr, s32 anim);
extern s32 BtlPartner_StepAnim(ActGChr *chr);
extern void BtlPartner_Release(ActGChr *chr);


extern s32 BtlAct_GetMotionLevel(ActGChr *chr, s32 motion);

extern s32 BtlSuper_GetUnk223(ActGChr *chr, s32 slot);

extern s32 BtlSuper_GetFrames22C(ActGChr *chr, s32 slot);
extern s32 BtlSuper_GetFrames238(ActGChr *chr, s32 slot);
extern f32 BtlCharApi_GetGroundY(s32 objId);
extern f32 BtlAct_GetHeight(ActGChr *chr);
extern void BtlChar_AddStageTimer(f32 seconds);
extern void BtlMove_BrakeVertical(ActGChr *chr);



extern f32 BtlMoveParam_GetTurnAccel(ActGChr *chr, s32 n);
extern f32 BtlMoveParam_GetTurnMax(ActGChr *chr, s32 n);



extern f32 BtlSuper_GetRushSpeed(ActGChr *chr, s32 slot);
# 1828 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_act_f.c"
extern int Port_ChangeLocal(void);
void BtlAct_SuperRushDashHandler(ActGChr *chr, s32 phase) {
    s32 * __ptr32 __uptr still = &chr->work[2];
    s32 * __ptr32 __uptr frames = &chr->work[3];
    s32 slot = ((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr))BtlAct_GetCurrentClass))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr))BtlAct_GetCurrentClass)))(chr);

    BtlSuperChr * __ptr32 __uptr sc=(BtlSuperChr * __ptr32 __uptr)chr;
    int local=slot==4&&BtlSuper_GetId(sc,slot)==640&&Port_ChangeLocal();
    extern void Port_FlightReset(int);extern int Port_FlightHit(int);
    if(local&&phase==0)Port_FlightReset(chr->player);
    if(local&&phase==3&&!Port_FlightHit(chr->player))Port_FlightReset(chr->player);
    if (phase == 0) {
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 anim, f32 blend))BtlAnim_Play))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 anim, f32 blend))BtlAnim_Play)))(chr, ((slot) * 0x22 + 0xC1 + (0)), 0x999999p-26f);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 mode, f32 maxStep))BtlMove_TurnYaw))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 mode, f32 maxStep))BtlMove_TurnYaw)))(chr, 2, 0xc90fdap-22f);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 mode, f32 maxStep))BtlMove_TurnPitch))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 mode, f32 maxStep))BtlMove_TurnPitch)))(chr, 1, 0xc90fdap-22f);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, f32 maxStep, f32 rate))BtlMove_TurnModelYaw))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, f32 maxStep, f32 rate))BtlMove_TurnModelYaw)))(chr, 0xc90fdap-22f, 0x800000p-23f);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 slot, s32 always))BtlSuper_Begin))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 slot, s32 always))BtlSuper_Begin)))(chr, slot, 0);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 slot, s32 always))BtlSuper_PlayStartSound))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 slot, s32 always))BtlSuper_PlayStartSound)))(chr, slot, 0);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 slot))BtlSuper_SetStartFx))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 slot))BtlSuper_SetStartFx)))(chr, slot);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 slot, s32 always))BtlSuper_SetClassFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 slot, s32 always))BtlSuper_SetClassFlag)))(chr, slot, 0);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 slot))BtlSuper_RequestCut))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 slot))BtlSuper_RequestCut)))(chr, slot);
        ({ __auto_type __r2l88 = (((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 slot))BtlSuper_GetKiCost))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 slot))BtlSuper_GetKiCost)))(chr, slot) / 2); __auto_type __r2l89 = (chr); ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 amount, s32 arg2))BtlMember_SpendKi))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 amount, s32 arg2))BtlMember_SpendKi)))(__r2l89, __r2l88, 1); });
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetHeldFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetHeldFlag)))(chr, 0xE);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr))BtlChar_ResetLook))) *)(((void (* __ptr32 __uptr )(ActGChr *chr))BtlChar_ResetLook)))(chr);
        switch (BtlAct_GetCurrent(chr)) {
            case 0x11E:
            case 0x11F:
            case 0x120:
                chr->work[0] |= 1;
                break;
        }
    }
    if(local&&phase==0){extern void Port_PrimeBeam(int);Port_PrimeBeam(chr->player);BtlAnim_Play(sc,354,0);*frames=0;}
    if (phase == 1) {
        ActGPose * __ptr32 __uptr pose = ((__typeof__(*(((ActGPose * __ptr32 __uptr (* __ptr32 __uptr )(ActGChr *chr))BtlChar_GetPos))) *)(((ActGPose * __ptr32 __uptr (* __ptr32 __uptr )(ActGChr *chr))BtlChar_GetPos)))(chr);
        s32 moving = 0;
        f32 lean = 0x0p0f;
        f32 blend;

        if(local&&(BtlAnim_GetId(sc)==0x14B||BtlAnim_GetId(sc)==354)){
          if(BtlAnim_GetId(sc)==0x14B){extern void Port_PrimeBeam(int);Port_PrimeBeam(chr->player);ChrCam_EndCut(sc);BtlAnim_Play(sc,354,.1f);*frames=0;}
          pose->speed=0;BtlSuper_SetClass(sc,slot);
          BtlSuper_SetFiringFlags(sc);
          if(BtlInput_TestAction(sc,0x6F,1)){
             BtlChar_SetHeldFlag(sc,0x9E);BtlChar_SetHeldFlag(sc,0x9D);BtlChar_SetHeldFlag(sc,0x9C);
             if(BtlChar_IsFlagRaised(sc,0x9C)){
              BtlCharSnd_PlayCommon(sc,0x14);BtlCharSnd_PlayCommon(sc,0x15);BtlCharSnd_PlayCommon(sc,0x1C);
             }
          }
          extern int Port_BeamReleased(int);if(*frames==51)ChrCam_EndCut(sc);
          if(++*frames<95)BtlAnim_Advance(sc,0);
          if(Port_BeamReleased(chr->player)||*frames>=104){BtlChar_SetFlag(sc,0x49);BtlChar_SetFlag(sc,0x47);}
          return;
        }
        switch (((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr))BtlAnim_GetId))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr))BtlAnim_GetId)))(chr)) {
            case 0x105:
            case 0x127:
            case 0x149:
                ((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 next, f32 blend, s32 flags))BtlAnim_AdvanceThen))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 next, f32 blend, s32 flags))BtlAnim_AdvanceThen)))(chr, ((slot) * 0x22 + 0xC1 + (1)), 0x0p0f, 0);
                ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 light))BtlSuper_RequestHitStop))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 light))BtlSuper_RequestHitStop)))(chr, 0);
                lean = 0x0p0f;
                ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 slot))BtlSuper_SetClass))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 slot))BtlSuper_SetClass)))(chr, slot);
                break;
            case 0x106:
            case 0x128:
            case 0x14A:
                ((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 next, f32 blend, s32 flags))BtlAnim_AdvanceThen))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 next, f32 blend, s32 flags))BtlAnim_AdvanceThen)))(chr, ((slot) * 0x22 + 0xC1 + (2)), 0x0p0f, 0);
                ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 light))BtlSuper_RequestHitStop))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 light))BtlSuper_RequestHitStop)))(chr, 0);
                lean = 0x0p0f;
                ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 slot))BtlSuper_SetClass))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 slot))BtlSuper_SetClass)))(chr, slot);
                break;
            case 0x107:
            case 0x129:
            case 0x14B:
                ((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 next, f32 blend, s32 flags))BtlAnim_AdvanceThen))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 next, f32 blend, s32 flags))BtlAnim_AdvanceThen)))(chr, ((slot) * 0x22 + 0xC1 + (3)), 0x0p0f, 0);
                ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 slot))BtlSuper_SetClass))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 slot))BtlSuper_SetClass)))(chr, slot);
                if (((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr))BtlAnim_IsNew))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr))BtlAnim_IsNew)))(chr)) {
                    ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, f32 power, f32 seconds))BtlChar_Vibrate))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, f32 power, f32 seconds))BtlChar_Vibrate)))(chr, 0xccccccp-24f, 0x999999p-25f);
                    ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0xD0);
                    ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr))ChrCam_EndCut))) *)(((void (* __ptr32 __uptr )(ActGChr *chr))ChrCam_EndCut)))(chr);
                }
                ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFxBit))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFxBit)))(chr, 4);
                ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x47);
                moving = 1;
                if ((chr->work[0] & 1) && !((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr))BtlAnim_IsNew))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr))BtlAnim_IsNew)))(chr) && !BtlAnim_WasNew(chr)) {
                    ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x49);
                }
                lean = BtlAnim_GetProgress(chr);
                break;
            case 0x108:
            case 0x12A:
            case 0x14C:
                moving = 1;
                ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 flags))BtlAnim_AdvanceLoop))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 flags))BtlAnim_AdvanceLoop)))(chr, 0);
                lean = 0x800000p-23f;
                ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x49);
                ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x47);
                ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFxBit))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFxBit)))(chr, 4);
                BtlChar_SetSmallVibration(chr, 0xccccccp-27f);
                break;
            case 0x10B:
            case 0x12D:
            case 0x14F:
                if (((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 flags))BtlAnim_Advance))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 flags))BtlAnim_Advance)))(chr, 0)) {
                    chr->work[1] = 1;
                }
                lean = 0x800000p-23f - BtlAnim_GetProgress(chr);
                break;
        }
        if(moving && slot==4 && BtlSuper_GetId((BtlSuperChr * __ptr32 __uptr)chr,slot)==640 && Port_ChangeLocal()){
            pose->speed=0.0f;
        } else if (moving) {
            f32 speed = BtlSuper_GetRushSpeed(chr, slot);

            if (chr->work[0] & 1) {
                ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 yawMode, s32 pitchMode, s32 dirMode, f32 speed, f32 accel))BtlMove_Step))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 yawMode, s32 pitchMode, s32 dirMode, f32 speed, f32 accel))BtlMove_Step)))(chr, 6, 6, 3, speed, 0x9c4000p-10f);
            } else {
                f32 yawAccel = BtlMoveParam_GetTurnAccel(chr, 2);
                f32 pitchAccel = BtlMoveParam_GetTurnAccel(chr, 3);
                f32 yawMax = BtlMoveParam_GetTurnMax(chr, 2);
                f32 pitchMax = BtlMoveParam_GetTurnMax(chr, 3);
                f32 ratio = ({ __auto_type __r2l90 = (0x800000p-23f); __auto_type __r2l91 = (BtlOpp_GetGapXZ(chr) * 0xa3d70ap-30f); BtlUtil_MinF(__r2l91, __r2l90); });

                BtlMove_SteerAtOpponent(chr, speed, yawAccel, pitchAccel, yawMax * ratio, pitchMax * ratio, 0xc90fdap-22f);
                ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, f32 maxStep, f32 rate))BtlMove_TurnModelYaw))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, f32 maxStep, f32 rate))BtlMove_TurnModelYaw)))(chr, 0xa0d97ap-24f, 0x800000p-24f);
                ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 mode))BtlMove_SetDirection))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 mode))BtlMove_SetDirection)))(chr, 3);
                BtlMove_Advance(chr, speed, 0x9c4000p-10f);
                ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr))BtlMove_ApplyGravity))) *)(((void (* __ptr32 __uptr )(ActGChr *chr))BtlMove_ApplyGravity)))(chr);
            }
            ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 9);
        } else {
            ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 yawMode, s32 pitchMode, s32 dirMode, f32 speed, f32 accel))BtlMove_Step))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 yawMode, s32 pitchMode, s32 dirMode, f32 speed, f32 accel))BtlMove_Step)))(chr, 6, 6, 7, 0x0p0f, 0xed0979p-23f);
        }
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr))BtlMove_ApplyGravity))) *)(((void (* __ptr32 __uptr )(ActGChr *chr))BtlMove_ApplyGravity)))(chr);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0xBB);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFxBit))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFxBit)))(chr, 0x10);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFxBit))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFxBit)))(chr, 0x3A);
        if (chr->work[0] & 1) {
            ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x1A);
        }
        if (((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_TestFlag)))(chr, 5) && ((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 slot))BtlSuper_GetFlags))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 slot))BtlSuper_GetFlags)))(chr, slot) >= 0) {
            ({ __auto_type __r2l92 = (BtlUtil_ClampF(pose->pitch, (-0x8cbe4bp-23f), 0x8cbe4bp-23f) * lean); __auto_type __r2l93 = (chr); BtlMove_SetLeanX(__r2l93, __r2l92); });
        }
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 slot, s32 frame))BtlSuper_MeasureRushStep))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 slot, s32 frame))BtlSuper_MeasureRushStep)))(chr, slot, chr->actionFrame);
        if (((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 id, s32 want))BtlInput_TestAction))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 id, s32 want))BtlInput_TestAction)))(chr, 0x6F, 1)) {
            ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetHeldFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetHeldFlag)))(chr, 0x9E);
            ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetHeldFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetHeldFlag)))(chr, 0x9D);
            ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetHeldFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetHeldFlag)))(chr, 0x9C);
            if (((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_IsFlagRaised))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_IsFlagRaised)))(chr, 0x9C)) {
                ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 id))BtlCharSnd_PlayCommon))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 id))BtlCharSnd_PlayCommon)))(chr, 0x14);
                ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 id))BtlCharSnd_PlayCommon))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 id))BtlCharSnd_PlayCommon)))(chr, 0x15);
                ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 id))BtlCharSnd_PlayCommon))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 id))BtlCharSnd_PlayCommon)))(chr, 0x1C);
            }
        }
    }
    if (phase == 2) {
        ActGPose * __ptr32 __uptr pose = ((__typeof__(*(((ActGPose * __ptr32 __uptr (* __ptr32 __uptr )(ActGChr *chr))BtlChar_GetPos))) *)(((ActGPose * __ptr32 __uptr (* __ptr32 __uptr )(ActGChr *chr))BtlChar_GetPos)))(chr);

        if(local&&BtlAnim_GetId(sc)==354&&(BtlChar_TestFlag(sc,0x63)||*frames>=230)){
            Port_FlightReset(chr->player);BtlAct_Request(sc,0xB);return;
        }
        switch (((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr))BtlAnim_GetId))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr))BtlAnim_GetId)))(chr)) {
            case 0x105:
            case 0x127:
            case 0x149:
            case 0x106:
            case 0x128:
            case 0x14A:
            case 0x10B:
            case 0x12D:
            case 0x14F:
                break;
            case 0x107:
            case 0x129:
            case 0x14B:
                if ((chr->work[0] & 1) && ((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_TestFlag)))(chr, 0x63)) {
                    ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 anim, f32 blend))BtlAnim_Request))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 anim, f32 blend))BtlAnim_Request)))(chr, ((slot) * 0x22 + 0xC1 + (6)), 0x999999p-26f);
                    pose->speed = 0x0p0f;
                }
                break;
            case 0x108:
            case 0x12A:
            case 0x14C: {
                s32 stop = 0;

                if (Vec3_Length(&pose->moved) < 0xed0979p-24f) {
                    if (++*still >= 16) {
                        pose->speed = 0x0p0f;
                        stop = 1;
                    }
                } else {
                    *still = 0;
                }
                if ((f32)++*frames > ((__typeof__(*(((f32 (* __ptr32 __uptr )(ActGChr *chr, s32 slot))BtlSuper_GetShotTime))) *)(((f32 (* __ptr32 __uptr )(ActGChr *chr, s32 slot))BtlSuper_GetShotTime)))(chr, slot) * 0xf00000p-19f) {
                    pose->speed = 0x0p0f;
                    stop = 1;
                }
                if (!((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_TestFlag)))(chr, 5)) {
                    stop = 1;
                }
                if (((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_TestFlag)))(chr, 0x63)) {
                    pose->speed = 0x0p0f;
                    stop = 1;
                }
                if (stop) {
                    ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 anim, f32 blend))BtlAnim_Request))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 anim, f32 blend))BtlAnim_Request)))(chr, ((slot) * 0x22 + 0xC1 + (6)), 0x999999p-26f);
                }
                break;
            }
        }
        if (chr->work[1] != 0) {
            ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 id))BtlAct_Request))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 id))BtlAct_Request)))(chr, 0xB);
        }
        if (((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_TestFlag)))(chr, 0x64)) {
            ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x36);
            ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 id))BtlAct_Request))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 id))BtlAct_Request)))(chr, 0xCF);
        }
        if (((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_TestFlag)))(chr, 0x72)) {
            ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFxBit))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFxBit)))(chr, 5);
            ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 id))BtlAct_Request))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 id))BtlAct_Request)))(chr, slot + 0x12B);
        }
    }
    if (phase == 3) {
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 slot))BtlSuper_Leave))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 slot))BtlSuper_Leave)))(chr, slot);
    }
}
# 2035 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_act_f.c"
void BtlAct_SuperRushStrikeHandler(ActGChr *chr, s32 phase) {
    s32 slot = ((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr))BtlAct_GetCurrentClass))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr))BtlAct_GetCurrentClass)))(chr);

    if (phase == 0) {
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 anim, f32 blend))BtlAnim_Play))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 anim, f32 blend))BtlAnim_Play)))(chr, ((slot) * 0x22 + 0xC1 + (0)), 0x999999p-26f);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 mode, f32 maxStep))BtlMove_TurnYaw))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 mode, f32 maxStep))BtlMove_TurnYaw)))(chr, 2, 0xc90fdap-22f);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 mode, f32 maxStep))BtlMove_TurnPitch))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 mode, f32 maxStep))BtlMove_TurnPitch)))(chr, 1, 0xc90fdap-22f);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, f32 maxStep, f32 rate))BtlMove_TurnModelYaw))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, f32 maxStep, f32 rate))BtlMove_TurnModelYaw)))(chr, 0xc90fdap-22f, 0x800000p-23f);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 slot, s32 always))BtlSuper_Begin))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 slot, s32 always))BtlSuper_Begin)))(chr, slot, 0);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 slot, s32 always))BtlSuper_PlayStartSound))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 slot, s32 always))BtlSuper_PlayStartSound)))(chr, slot, 0);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 slot))BtlSuper_SetStartFx))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 slot))BtlSuper_SetStartFx)))(chr, slot);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 slot, s32 always))BtlSuper_SetClassFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 slot, s32 always))BtlSuper_SetClassFlag)))(chr, slot, 0);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 slot))BtlSuper_RequestCut))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 slot))BtlSuper_RequestCut)))(chr, slot);
        ({ __auto_type __r2l94 = (((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 slot))BtlSuper_GetKiCost))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 slot))BtlSuper_GetKiCost)))(chr, slot) / 2); __auto_type __r2l95 = (chr); ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 amount, s32 arg2))BtlMember_SpendKi))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 amount, s32 arg2))BtlMember_SpendKi)))(__r2l95, __r2l94, 1); });
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetHeldFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetHeldFlag)))(chr, 0xE);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr))BtlChar_ResetLook))) *)(((void (* __ptr32 __uptr )(ActGChr *chr))BtlChar_ResetLook)))(chr);
    }
    if (phase == 1) {
        s32 moving = 0;

        switch (((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr))BtlAnim_GetId))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr))BtlAnim_GetId)))(chr)) {
            case 0x105:
            case 0x127:
            case 0x149:
                ((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 next, f32 blend, s32 flags))BtlAnim_AdvanceThen))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 next, f32 blend, s32 flags))BtlAnim_AdvanceThen)))(chr, ((slot) * 0x22 + 0xC1 + (1)), 0x0p0f, 0);
                ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 light))BtlSuper_RequestHitStop))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 light))BtlSuper_RequestHitStop)))(chr, 0);
                ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 slot))BtlSuper_SetClass))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 slot))BtlSuper_SetClass)))(chr, slot);
                break;
            case 0x106:
            case 0x128:
            case 0x14A:
                ((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 next, f32 blend, s32 flags))BtlAnim_AdvanceThen))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 next, f32 blend, s32 flags))BtlAnim_AdvanceThen)))(chr, ((slot) * 0x22 + 0xC1 + (2)), 0x0p0f, 0);
                ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 light))BtlSuper_RequestHitStop))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 light))BtlSuper_RequestHitStop)))(chr, 0);
                ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 slot))BtlSuper_SetClass))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 slot))BtlSuper_SetClass)))(chr, slot);
                break;
            case 0x107:
            case 0x129:
            case 0x14B:
                ((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 next, f32 blend, s32 flags))BtlAnim_AdvanceThen))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 next, f32 blend, s32 flags))BtlAnim_AdvanceThen)))(chr, ((slot) * 0x22 + 0xC1 + (6)), 0x0p0f, 0);
                ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 slot))BtlSuper_SetClass))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 slot))BtlSuper_SetClass)))(chr, slot);
                if (((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr))BtlAnim_IsNew))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr))BtlAnim_IsNew)))(chr)) {
                    ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr))ChrCam_EndCut))) *)(((void (* __ptr32 __uptr )(ActGChr *chr))ChrCam_EndCut)))(chr);
                }
                if (0x800000p-24f < BtlAnim_GetProgress(chr)) {
                    ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x49);
                }
                BtlColl_SetFramesToReach(chr, 0x800000p-24f);
                moving = 1;
                break;
            case 0x10B:
            case 0x12D:
            case 0x14F:
                if (((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 flags))BtlAnim_Advance))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 flags))BtlAnim_Advance)))(chr, 0)) {
                    chr->work[1] = 1;
                }
                break;
        }
        if (moving) {
            ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 yawMode, s32 pitchMode, s32 dirMode, f32 speed, f32 accel))BtlMove_Step))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 yawMode, s32 pitchMode, s32 dirMode, f32 speed, f32 accel))BtlMove_Step)))(chr, 6, 5, 2, 0xed0979p-24f, 0xed0979p-24f);
        } else {
            ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 yawMode, s32 pitchMode, s32 dirMode, f32 speed, f32 accel))BtlMove_Step))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 yawMode, s32 pitchMode, s32 dirMode, f32 speed, f32 accel))BtlMove_Step)))(chr, 6, 5, 2, 0x0p0f, 0xed0979p-24f);
        }
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr))BtlMove_ApplyGravity))) *)(((void (* __ptr32 __uptr )(ActGChr *chr))BtlMove_ApplyGravity)))(chr);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0xBB);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFxBit))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFxBit)))(chr, 0x10);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFxBit))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFxBit)))(chr, 0x3A);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0xA5);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x53);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 slot, s32 frame))BtlSuper_MeasureRushStep))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 slot, s32 frame))BtlSuper_MeasureRushStep)))(chr, slot, chr->actionFrame);
        if (((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 id, s32 want))BtlInput_TestAction))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 id, s32 want))BtlInput_TestAction)))(chr, 0x6F, 1)) {
            ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetHeldFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetHeldFlag)))(chr, 0x9E);
            ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetHeldFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetHeldFlag)))(chr, 0x9D);
            ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetHeldFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetHeldFlag)))(chr, 0x9C);
            if (((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_IsFlagRaised))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_IsFlagRaised)))(chr, 0x9C)) {
                ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 id))BtlCharSnd_PlayCommon))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 id))BtlCharSnd_PlayCommon)))(chr, 0x14);
                ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 id))BtlCharSnd_PlayCommon))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 id))BtlCharSnd_PlayCommon)))(chr, 0x15);
                ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 id))BtlCharSnd_PlayCommon))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 id))BtlCharSnd_PlayCommon)))(chr, 0x1C);
            }
        }
    }
    if (phase == 2) {
        ((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr))BtlAnim_GetId))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr))BtlAnim_GetId)))(chr);
        if (chr->work[1] != 0) {
            ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 id))BtlAct_Request))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 id))BtlAct_Request)))(chr, 0xB);
        }
        if (((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_TestFlag)))(chr, 0x7A)) {
            ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 id))BtlAct_Request))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 id))BtlAct_Request)))(chr, 0xCA);
        }
        if (((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_TestFlag)))(chr, 0x64)) {
            ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x36);
            ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 id))BtlAct_Request))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 id))BtlAct_Request)))(chr, 0xCF);
        }
        if (((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_TestFlag)))(chr, 0x72)) {
            ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 id))BtlAct_Request))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 id))BtlAct_Request)))(chr, slot + 0x12B);
        }
    }
    if (phase == 3) {
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 slot))BtlSuper_Leave))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 slot))BtlSuper_Leave)))(chr, slot);
    }
}
# 2179 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_act_f.c"
extern s32 BtlChar_GetCount(void);
extern void Port_Dbg3(const char *what, int a, int b, int c, int d);
static s32 Port_RushLoaded(ActGChr *chr, s32 side, s32 level) {
    ActGChr * __ptr32 __uptr other;
    s32 action;

    if (BtlChange_IsLoadedFor(side)) {
        return 1;
    }
    if (BtlChar_GetCount() <= 2 || side == chr->player || (u32)side >= (u32)BtlChar_GetCount()) {
        return 0;
    }
    other = (ActGChr * __ptr32 __uptr )BtlChar_Get(side);
    action = BtlAct_GetCurrent(other);
    if (!((action >= 0x12D && action <= 0x12F) || (action >= 0x139 && action <= 0x13B)) ||
        ({ __auto_type __r2l96 = (((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr))BtlAnim_GetId))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr))BtlAnim_GetId)))(other)); __auto_type __r2l97 = (other); BtlAct_GetMotionLevel(__r2l97, __r2l96); }) > level) {
        Port_Dbg3("rush sequence: fighter / goes on without the load of / that one's action / step", chr->player, side, action, level);
        return 1;
    }
    return 0;
}




s32 Port_SequencePartner(s32 i) {
    ActGChr * __ptr32 __uptr chr = (ActGChr * __ptr32 __uptr )BtlChar_Get(i);
    s32 action = BtlAct_GetCurrent(chr);
    s32 other;

    if (action >= 0x12D && action <= 0x12F) {
        other = chr->thr.defSide;
    } else if (action >= 0x139 && action <= 0x13B) {
        other = chr->thr.atkSide;
    } else {
        return -1;
    }
    return (u32)other < (u32)BtlChar_GetCount() && other != i ? other : -1;
}





static int sCase07Committed[16];

int Port_Case07DeathBallCommitted(int actor) {
    return (unsigned)actor < 16 && sCase07Committed[actor];
}





int Port_SatanBuuRushHit(void *fighter,int *costume){
    ActGChr * __ptr32 __uptr chr=fighter;
    int level;
    if(chr->thr.tech!=740||chr->thr.unk20!=112||(chr->work[0]&3)!=3||
       BtlAct_GetCurrent(chr)!=0x12F||chr->player<0||chr->player>=16)return -1;
    level=({ __auto_type __r2l98 = (((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr))BtlAnim_GetId))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr))BtlAnim_GetId)))(chr)); __auto_type __r2l99 = (chr); BtlAct_GetMotionLevel(__r2l99, __r2l98); });
    if(level!=2&&level!=3)return -1;
    *costume=chr->thr.unk24;
    return sSatanBuuRushHit[chr->player];
}


void BtlAct_SuperRushSequenceHandler(ActGChr *chr, s32 phase) {

    if ((unsigned)chr->player < 16) {
        if (phase == 0 || phase == 3) {
            sCase07Committed[chr->player] = 0;
        } else if (phase == 1 && (chr->work[0] & 1) && chr->thr.tech == 614) {
            extern int EftShot_TestBits(int, int);
            if (EftShot_TestBits(chr->objId, 0x10))
                sCase07Committed[chr->player] = 1;
        }
    }

    s32 * __ptr32 __uptr stepA = &chr->work[3];
    s32 * __ptr32 __uptr stepB = &chr->work[2];
    s32 slot = ((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr))BtlAct_GetCurrentClass))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr))BtlAct_GetCurrentClass)))(chr);

    if (phase == 0) {
        s32 anim = 0;

        extern void Port_LocalCinematicBegin(ActGChr *);
        if (BtlAct_GetCurrent(chr) >= 0x12D && BtlAct_GetCurrent(chr) <= 0x12F)
            Port_LocalCinematicBegin(chr);


        switch (BtlAct_GetCurrent(chr)) {
            case 0x12D:
            case 0x12E:
            case 0x12F:
                anim = ((slot) * 0x22 + 0xC1 + (0x17));
                chr->work[0] |= 1;
                break;
            case 0x139:
            case 0x13A:
            case 0x13B:
                anim = ((slot) * 0x22 + 0xC1 + (0x1C));
                break;
        }
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 anim, f32 blend))BtlAnim_Play))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 anim, f32 blend))BtlAnim_Play)))(chr, anim, 0x0p0f);
        ((__typeof__(*(((ActGPose * __ptr32 __uptr (* __ptr32 __uptr )(ActGChr *chr))BtlChar_GetPos))) *)(((ActGPose * __ptr32 __uptr (* __ptr32 __uptr )(ActGChr *chr))BtlChar_GetPos)))(chr)->speed = 0x0p0f;
        ((__typeof__(*(((ActGPose * __ptr32 __uptr (* __ptr32 __uptr )(ActGChr *chr))BtlChar_GetPos))) *)(((ActGPose * __ptr32 __uptr (* __ptr32 __uptr )(ActGChr *chr))BtlChar_GetPos)))(chr)->fallSpeed = 0x0p0f;
        chr->stepFrame[0] = 0x0p0f;
        chr->stepFrame[1] = 0x0p0f;
        chr->stepFrame[2] = 0x0p0f;
        chr->stepFrame[3] = 0x0p0f;
        chr->stepFrame[4] = 0x0p0f;
        if (chr->thr.tech == 0x280) {
            chr->work[0] |= 4;
        }
        if (chr->work[0] & 1) {
            ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 slot, s32 fromAnim))BtlSuper_SetupRushDamage))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 slot, s32 fromAnim))BtlSuper_SetupRushDamage)))(chr, slot, 0);
            switch (((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr))BtlAct_GetPrev))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr))BtlAct_GetPrev)))(chr)) {
                case 0x11B:
                case 0x11C:
                case 0x11D:
                case 0x11E:
                case 0x11F:
                case 0x120:
                case 0x121:
                case 0x122:
                case 0x123:
                    ({ __auto_type __r2l100 = (((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 slot))BtlSuper_GetKiCost))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 slot))BtlSuper_GetKiCost)))(chr, slot) / 2); __auto_type __r2l101 = (chr); ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 amount, s32 arg2))BtlMember_SpendKi))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 amount, s32 arg2))BtlMember_SpendKi)))(__r2l101, __r2l100, 1); });
                    break;
            }
            if (chr->thr.unk20 >= 0) {

                extern void Port_ChangeRequestTechniqueObject(s32,s32,s32,s32,s32,s32);
                extern s32 BtlSuper_GetType(ActGChr *, s32);
                s32 shortChocolate = chr->thr.unk20 == 274 && chr->thr.tech == 449 &&
                                     BtlSuper_GetType(chr, slot) == 7;
                Port_ChangeRequestTechniqueObject(chr->player, chr->thr.unk20, chr->thr.unk24, chr->thr.unk28,
                                                 chr->thr.unk2C, shortChocolate);



                chr->work[0] |= 2;
            }
        }
    }
    if (phase == 1) {
        {extern void Port_FlightFace(int);if(chr->thr.tech==640&&(chr->work[0]&1))Port_FlightFace(chr->player);
        if(chr->thr.tech==640&&Port_ChangeLocal()){
         extern int Port_FlightStep(int);int beat=Port_FlightStep(chr->thr.atkSide);
         if(beat>0&&beat<24)return;
         if(beat>=67&&BtlAnim_GetId((BtlSuperChr * __ptr32 __uptr)chr)>=354)BtlAnim_JumpToEnd(chr);
        }}
        s32 level = ({ __auto_type __r2l102 = (((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr))BtlAnim_GetId))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr))BtlAnim_GetId)))(chr)); __auto_type __r2l103 = (chr); BtlAct_GetMotionLevel(__r2l103, __r2l102); });

        if (((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr))BtlAnim_IsNew))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr))BtlAnim_IsNew)))(chr)) {
            if (level != 0 || chr->thr.unk50 != 0) {
                BtlChar_RequestPlaceRelative(chr, slot, level, chr->work[0] & 1);
            }
        }
        if (level == chr->thr.unk18) {
            if (((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 flags))BtlAnim_Advance))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 flags))BtlAnim_Advance)))(chr, 0)) {
                if (Port_RushLoaded(chr, chr->thr.atkSide, level)) {
                    if (chr->work[0] & 2) {
                        BtlChange_SetReady(chr->player);
                    }
                    ({ __auto_type __r2l104 = (0x0p0f); __auto_type __r2l105 = (((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr))BtlAnim_GetId))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr))BtlAnim_GetId)))(chr) + 1); __auto_type __r2l106 = (chr); ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 anim, f32 blend))BtlAnim_Request))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 anim, f32 blend))BtlAnim_Request)))(__r2l106, __r2l105, __r2l104); });
                }
            }
        } else if (chr->work[0] & 4) {
            if(chr->thr.tech==640&&Port_ChangeLocal()&&level<2&&chr->actionFrame>4)BtlAnim_JumpToEnd(chr);
            if (level < chr->thr.unk10 - 1) {
                ({ __auto_type __r2l107 = (0x0p0f); __auto_type __r2l108 = (((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr))BtlAnim_GetId))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr))BtlAnim_GetId)))(chr) + 1); __auto_type __r2l109 = (chr); ((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 next, f32 blend, s32 flags))BtlAnim_AdvanceThen))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 next, f32 blend, s32 flags))BtlAnim_AdvanceThen)))(__r2l109, __r2l108, __r2l107, 0); });
            } else {
                switch (*stepA) {
                    case 0:
                        if ((chr->work[0] & 1) && ((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr))BtlAnim_IsNew))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr))BtlAnim_IsNew)))(chr)) {
                            BtlAct_SetFormRandom(chr);
                            BtlChange_RequestChara(chr->player, chr->form.chara, chr->form.costume, chr->form.unk14,
                                                   chr->form.unk18, chr->form.unk1C, chr->form.unk20);
                        }
                        if (((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 flags))BtlAnim_Advance))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 flags))BtlAnim_Advance)))(chr, 0)) {
                            ++*stepA;
                        }
                        break;
                    case 1:
                        if (Port_RushLoaded(chr, chr->thr.atkSide, level)) {
                            if (chr->work[0] & 1) {
                                BtlChange_SetReady(chr->thr.atkSide);
                                ({ __auto_type __r2l110 = (0x0p0f); __auto_type __r2l111 = (((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr))BtlAnim_GetId))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr))BtlAnim_GetId)))(chr)); __auto_type __r2l112 = (chr); ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 anim, f32 blend))BtlAnim_Request))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 anim, f32 blend))BtlAnim_Request)))(__r2l112, __r2l111, __r2l110); });
                            }
                            ++*stepA;
                        }
                        break;
                    case 2:
                        if (chr->work[0] & 1) {
                            BtlChange_SetDone(chr->thr.atkSide);
                            BtlChar_RequestPlaceRelative(chr, slot, level, chr->work[0] & 1);
                            BtlAnim_JumpToEnd(chr);
                        }
                        chr->work[1] = 1;
                        break;
                }
            }
        } else {
            s32 okA = 0;
            s32 okB = 0;

            if (chr->work[0] & 2) {
                if (chr->thr.unk18 < level) {
                    if (((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr))BtlAnim_IsNew))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr))BtlAnim_IsNew)))(chr)) {
                        if (level == chr->thr.unk18 + 1) {
                            BtlChange_SetDone(chr->player);
                            if (chr->thr.tech == 0x2E8) {
                                BtlPartner_LinkToOwner(chr);
                                if (((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 n))BtlMember_HasAbility))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 n))BtlMember_HasAbility)))(chr, 0x79)) {
                                    BtlPartner_SetFlag80(chr, 1);
                                }
                            }
                        }
                        {extern int D701Pair(int);if(!D701Pair(chr->player)||level<=2)BtlPartner_PlayAnim(chr, level - chr->thr.unk18 + 0x19D);}
                    }
                    BtlPartner_StepAnim(chr);
                }
            }
            ((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 flags))BtlAnim_Advance))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 flags))BtlAnim_Advance)))(chr, 0);
            if (chr->thr.unk4C != 0 && chr->thr.unk1C == level && (!Port_StoryClothesProtected(chr->thr.defSide))) {
                switch (*stepB) {
                    case 0:
                        if (!(chr->work[0] & 1) && ((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr))BtlAnim_IsNew))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr))BtlAnim_IsNew)))(chr)) {
                            ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr))BtlAct_SetFormCurrent))) *)(((void (* __ptr32 __uptr )(ActGChr *chr))BtlAct_SetFormCurrent)))(chr);
                            BtlChange_RequestChara(chr->player, chr->form.chara, chr->form.costume, chr->form.unk14,
                                                   chr->form.unk18, chr->form.unk1C, chr->form.unk20);
                        }
                        if (((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_TestFlag)))(chr, 0x31)) {
                            ++*stepB;
                        }
                        break;
                    case 1:
                        if (Port_RushLoaded(chr, chr->thr.defSide, level)) {
                            if (!(chr->work[0] & 1)) {
                                BtlChar_ResetUnk1310(chr);
                                BtlChange_SetReady(chr->thr.defSide);
                                ({ __auto_type __r2l113 = (0x0p0f); __auto_type __r2l114 = (((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr))BtlAnim_GetId))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr))BtlAnim_GetId)))(chr)); __auto_type __r2l115 = (chr); ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 anim, f32 blend))BtlAnim_Request))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 anim, f32 blend))BtlAnim_Request)))(__r2l115, __r2l114, __r2l113); });
                            }
                            ++*stepB;
                        }
                        break;
                    case 2:
                        if (!(chr->work[0] & 1)) {
                            BtlChange_SetDone(chr->thr.defSide);
                            BtlChar_RequestPlaceRelative(chr, slot, level, chr->work[0] & 1);
                            ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x55);
                            BtlAnim_JumpToEnd(chr);
                        }
                        ++*stepB;
                        break;
                    case 3:
                        okB = 1;
                        break;
                }
            } else {
                okB = 1;
            }
            if (chr->thr.unk48 != 0 && chr->thr.unk10 - 1 == level && (!Port_StoryClothesProtected(chr->thr.atkSide))) {
                switch (*stepA) {
                    case 0:
                        if ((chr->work[0] & 1) && ((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr))BtlAnim_IsNew))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr))BtlAnim_IsNew)))(chr)) {
                            ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr))BtlAct_SetFormCurrent))) *)(((void (* __ptr32 __uptr )(ActGChr *chr))BtlAct_SetFormCurrent)))(chr);
                            BtlChange_RequestChara(chr->player, chr->form.chara, chr->form.costume, chr->form.unk14,
                                                   chr->form.unk18, chr->form.unk1C, chr->form.unk20);
                        }
                        if (((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_TestFlag)))(chr, 0x31)) {
                            ++*stepA;
                        }
                        break;
                    case 1:
                        if (Port_RushLoaded(chr, chr->thr.atkSide, level)) {
                            if (chr->work[0] & 1) {
                                BtlChar_ResetUnk1310(chr);
                                BtlChange_SetReady(chr->thr.atkSide);
                                ({ __auto_type __r2l116 = (0x0p0f); __auto_type __r2l117 = (((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr))BtlAnim_GetId))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr))BtlAnim_GetId)))(chr)); __auto_type __r2l118 = (chr); ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 anim, f32 blend))BtlAnim_Request))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 anim, f32 blend))BtlAnim_Request)))(__r2l118, __r2l117, __r2l116); });
                            }
                            ++*stepA;
                        }
                        break;
                    case 2:
                        if (chr->work[0] & 1) {
                            BtlChange_SetDone(chr->thr.atkSide);
                            BtlChar_RequestPlaceRelative(chr, slot, level, chr->work[0] & 1);
                            ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x55);
                            BtlAnim_JumpToEnd(chr);
                        }
                        ++*stepA;
                        break;
                    case 3:
                        okA = 1;
                        break;
                }
            } else {
                okA = 1;
            }
            if (((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_TestFlag)))(chr, 0x31) && okA && okB) {
                if (level < chr->thr.unk10 - 1) {
                    ({ __auto_type __r2l119 = (0x0p0f); __auto_type __r2l120 = (((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr))BtlAnim_GetId))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr))BtlAnim_GetId)))(chr) + 1); __auto_type __r2l121 = (chr); ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 anim, f32 blend))BtlAnim_Request))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 anim, f32 blend))BtlAnim_Request)))(__r2l121, __r2l120, __r2l119); });
                } else {
                    chr->work[1] = 1;
                }
            }
        }
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 yawMode, s32 pitchMode, s32 dirMode, f32 speed, f32 accel))BtlMove_Step))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 yawMode, s32 pitchMode, s32 dirMode, f32 speed, f32 accel))BtlMove_Step)))(chr, 6, 6, 7, 0x0p0f, 0xed0979p-24f);
        BtlMove_BrakeVertical(chr);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr))BtlSuper_SetRushFlags))) *)(((void (* __ptr32 __uptr )(ActGChr *chr))BtlSuper_SetRushFlags)))(chr);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x42);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x43);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x44);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x45);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x46);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 9);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x136);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x58);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFxBit))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFxBit)))(chr, 0x3B);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x1B);
        if (chr->thr.tech == 0x2E4 && level == 0) {
            ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x13B);
        }
        if (chr->work[0] & 1) {
            ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x8B);
            if (level < BtlSuper_GetUnk223(chr, slot)) {
                ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFxBit))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFxBit)))(chr, 0x11);
            }
            if (((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 slot))BtlSuper_GetFlagsA))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 slot))BtlSuper_GetFlagsA)))(chr, slot) & 0x20000000) {
                ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFxBit))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFxBit)))(chr, 0x14);
            }
            if (((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 slot))BtlSuper_GetFlags))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 slot))BtlSuper_GetFlags)))(chr, slot) & 0x20000000) {
                ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x13B);
            }
            if (((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 slot))BtlSuper_GetFlags))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 slot))BtlSuper_GetFlags)))(chr, slot) & 8) {
                ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x13C);
            }
            if (chr->work[0] & 4) {
                ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0xA6);
            }
        } else {
            ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x97);
            ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x95);
            if (({ __auto_type __r2l122 = (slot); __auto_type __r2l123 = (BtlChar_Get(BtlOpp_GetPlayer(chr))); ((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 slot))BtlSuper_GetFlagsA))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 slot))BtlSuper_GetFlagsA)))(__r2l123, __r2l122); }) & 0x40000000) {
                ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFxBit))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFxBit)))(chr, 0x14);
            }
        }



        if(!(chr->work[0]&1)&&level==chr->thr.unk10-2){extern void Port_StoryYamchaWarning(int);Port_StoryYamchaWarning(chr->player);}
        if(!(chr->work[0]&1)&&level==chr->thr.unk10-1){extern void Port_StoryYamchaFinalShot(int);Port_StoryYamchaFinalShot(chr->player);}

        chr->stepFrame[level] = ((__typeof__(*(((f32 (* __ptr32 __uptr )(ActGChr *chr))BtlAnim_GetFrame))) *)(((f32 (* __ptr32 __uptr )(ActGChr *chr))BtlAnim_GetFrame)))(chr);
        if (chr->work[1] != 0 && (chr->work[0] & 1) && (((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 slot))BtlSuper_GetFlags))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 slot))BtlSuper_GetFlags)))(chr, slot) & 0x2000)) {
            ({ __auto_type __r2l124 = (((__typeof__(*(((ActGGauge * __ptr32 __uptr (* __ptr32 __uptr )(ActGChr *chr))BtlMember_GetActiveGauge))) *)(((ActGGauge * __ptr32 __uptr (* __ptr32 __uptr )(ActGChr *chr))BtlMember_GetActiveGauge)))(chr)->health - 1); __auto_type __r2l125 = (chr); ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 amount, s32 flags))BtlMember_Damage))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 amount, s32 flags))BtlMember_Damage)))(__r2l125, __r2l124, 0x5B); });
            ((__typeof__(*(((ActGGauge * __ptr32 __uptr (* __ptr32 __uptr )(ActGChr *chr))BtlMember_GetActiveGauge))) *)(((ActGGauge * __ptr32 __uptr (* __ptr32 __uptr )(ActGChr *chr))BtlMember_GetActiveGauge)))(chr)->unk4C[slot]++;
        }
    }
    if (phase == 2) {
        if (chr->work[1] != 0) {



            if(!(chr->work[0]&1)){extern void Port_StoryYamchaCinematicEnd(int);Port_StoryYamchaCinematicEnd(chr->player);}

            if (chr->work[0] & 1) {
                ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x8C);
                ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x33);
                BtlChar_AddStageTimer(0xc00000p-22f);
                ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 slot))BtlSuper_Finish))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 slot))BtlSuper_Finish)))(chr, slot);
            } else {
                ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x33);
                if (chr->thr.unk34 != 0) {
                    ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetHeldFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetHeldFlag)))(chr, 0xE);
                    ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 id))BtlAct_Request))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 id))BtlAct_Request)))(chr, 0xB);
                } else if (chr->thr.unk40 != 0 && BtlChar_IsDead(chr)) {
                    ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 id))BtlAct_Request))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 id))BtlAct_Request)))(chr, 0xEB);
                } else {
                    s32 next;

                    ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetHeldFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetHeldFlag)))(chr, 0x1D);
                    ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetHeldFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetHeldFlag)))(chr, 0x1E);
                    next = BtlAct_GetLandingAction(chr, slot, chr->thr.unk14);
                    if (chr->thr.unk30 != 0) {
                        f32 yaw;
                        f32 addYaw;
                        f32 pitch;

                        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x94);
                        yaw = ((__typeof__(*(((ActGPose * __ptr32 __uptr (* __ptr32 __uptr )(ActGChr *chr))BtlChar_GetPos))) *)(((ActGPose * __ptr32 __uptr (* __ptr32 __uptr )(ActGChr *chr))BtlChar_GetPos)))(chr)->rot.y;
                        addYaw = chr->thr.unk60;
                        pitch = chr->thr.unk64;
                        if (chr->react.back != 0) {
                            chr->react.turnYaw = BtlUtil_WrapAngle(yaw + addYaw);
                            chr->react.turnPitch = pitch;
                        } else {
                            chr->react.turnYaw = BtlUtil_WrapAngle(BtlUtil_WrapAngle(yaw + addYaw) + 0xc90fdap-22f);
                            chr->react.turnPitch = -pitch;
                        }
                    } else {
                        if (chr->react.back != 0) {
                            f32 yaw = BtlUtil_WrapAngle(((__typeof__(*(((ActGPose * __ptr32 __uptr (* __ptr32 __uptr )(ActGChr *chr))BtlChar_GetPos))) *)(((ActGPose * __ptr32 __uptr (* __ptr32 __uptr )(ActGChr *chr))BtlChar_GetPos)))(chr)->yaw + 0xc90fdap-22f);

                            ({ __auto_type __r2l126 = (((__typeof__(*(((ActGPose * __ptr32 __uptr (* __ptr32 __uptr )(ActGChr *chr))BtlChar_GetPos))) *)(((ActGPose * __ptr32 __uptr (* __ptr32 __uptr )(ActGChr *chr))BtlChar_GetPos)))(chr)->pitch); __auto_type __r2l127 = (yaw); __auto_type __r2l128 = (chr); ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, f32 yaw, f32 pitch))BtlMove_SetHeading))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, f32 yaw, f32 pitch))BtlMove_SetHeading)))(__r2l128, __r2l127, __r2l126); });
                        }
                    }
                    if (chr->react.back != 0) {
                        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x35);
                    }
                    ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 id))BtlAct_Request))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 id))BtlAct_Request)))(chr, next);
                }
            }
        }
    }
    if(phase==3&&chr->thr.tech==640){extern void Port_FlightReset(int);Port_FlightReset(chr->player);}
    if (phase == 3) {
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x37);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0xCD);
        if (chr->work[0] & 1) {
            int keepAirHeight = 0;

            {
                const int tech = BtlSuper_GetId((BtlSuperChr * __ptr32 __uptr )chr, slot);
                extern int Port_LocalCinematicsEnabled(void);
                if (Port_LocalCinematicsEnabled() && (tech == 614 || tech == 698) &&
                    BtlAct_GetHeight(chr) > 0xa00000p-21f) {
                    extern void Port_Dbg3(const char *, int, int, int, int);
                    extern unsigned int gGsFrame;
                    keepAirHeight = 1;
                    ({ __auto_type __r2l129 = ((int)(BtlAct_GetHeight(chr)*0xc80000p-17f)); __auto_type __r2l130 = (tech); __auto_type __r2l131 = (chr->objId); __auto_type __r2l132 = (gGsFrame); __auto_type __r2l133 = ("case06 airy release frame object technique height100"); Port_Dbg3(__r2l133, __r2l132, __r2l131, __r2l130, __r2l129); });
                }
            }

            ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 slot))BtlSuper_Leave))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 slot))BtlSuper_Leave)))(chr, slot);
            if (chr->thr.unk5C != 0 && !keepAirHeight) {
                ActGPose * __ptr32 __uptr pose = ((__typeof__(*(((ActGPose * __ptr32 __uptr (* __ptr32 __uptr )(ActGChr *chr))BtlChar_GetPos))) *)(((ActGPose * __ptr32 __uptr (* __ptr32 __uptr )(ActGChr *chr))BtlChar_GetPos)))(chr);

                pose->pos.y += BtlAct_GetHeight(chr);
            } else {
                ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetHeldFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetHeldFlag)))(chr, 0xE);
            }
            if (chr->work[0] & 2) {
                BtlPartner_Release(chr);
            }
            BtlChar_AddStageTimer(0xc00000p-22f);
        }
    }
}







void BtlAct_SuperRushFlyHandler(ActGChr *chr, s32 phase) {
    s32 slot = ((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr))BtlAct_GetCurrentClass))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr))BtlAct_GetCurrentClass)))(chr);

    if (phase == 0) {
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 anim, f32 blend))BtlAnim_Play))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 anim, f32 blend))BtlAnim_Play)))(chr, ((slot) * 0x22 + 0xC1 + (0)), 0x999999p-26f);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 slot, s32 always))BtlSuper_Begin))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 slot, s32 always))BtlSuper_Begin)))(chr, slot, 0);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 slot, s32 always))BtlSuper_PlayStartSound))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 slot, s32 always))BtlSuper_PlayStartSound)))(chr, slot, 0);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 mode, f32 maxStep))BtlMove_TurnYaw))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 mode, f32 maxStep))BtlMove_TurnYaw)))(chr, 2, 0xc90fdap-22f);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 mode, f32 maxStep))BtlMove_TurnPitch))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 mode, f32 maxStep))BtlMove_TurnPitch)))(chr, 1, 0xc90fdap-22f);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, f32 maxStep, f32 rate))BtlMove_TurnModelYaw))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, f32 maxStep, f32 rate))BtlMove_TurnModelYaw)))(chr, 0xc90fdap-22f, 0x800000p-23f);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 slot))BtlSuper_SetStartFx))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 slot))BtlSuper_SetStartFx)))(chr, slot);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 slot, s32 always))BtlSuper_SetClassFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 slot, s32 always))BtlSuper_SetClassFlag)))(chr, slot, 0);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 slot))BtlSuper_RequestCut))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 slot))BtlSuper_RequestCut)))(chr, slot);
        ({ __auto_type __r2l134 = (((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 slot))BtlSuper_GetKiCost))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 slot))BtlSuper_GetKiCost)))(chr, slot)); __auto_type __r2l135 = (chr); ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 amount, s32 arg2))BtlMember_SpendKi))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 amount, s32 arg2))BtlMember_SpendKi)))(__r2l135, __r2l134, 1); });
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetHeldFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetHeldFlag)))(chr, 0xE);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr))BtlChar_ResetLook))) *)(((void (* __ptr32 __uptr )(ActGChr *chr))BtlChar_ResetLook)))(chr);
    }
    if (phase == 1) {
        f32 lean = 0x0p0f;
        s32 moving = 0;

        switch (((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr))BtlAnim_GetId))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr))BtlAnim_GetId)))(chr)) {
            case 0x105:
            case 0x127:
            case 0x149:
                ((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 next, f32 blend, s32 flags))BtlAnim_AdvanceThen))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 next, f32 blend, s32 flags))BtlAnim_AdvanceThen)))(chr, ((slot) * 0x22 + 0xC1 + (1)), 0x0p0f, 0);
                ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 light))BtlSuper_RequestHitStop))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 light))BtlSuper_RequestHitStop)))(chr, 0);
                lean = 0x0p0f;
                ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 slot))BtlSuper_SetClass))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 slot))BtlSuper_SetClass)))(chr, slot);
                break;
            case 0x106:
            case 0x128:
            case 0x14A:
                ((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 next, f32 blend, s32 flags))BtlAnim_AdvanceThen))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 next, f32 blend, s32 flags))BtlAnim_AdvanceThen)))(chr, ((slot) * 0x22 + 0xC1 + (2)), 0x0p0f, 0);
                ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 light))BtlSuper_RequestHitStop))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 light))BtlSuper_RequestHitStop)))(chr, 0);
                lean = 0x0p0f;
                ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 slot))BtlSuper_SetClass))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 slot))BtlSuper_SetClass)))(chr, slot);
                break;
            case 0x107:
            case 0x129:
            case 0x14B:
                if (((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 next, f32 blend, s32 flags))BtlAnim_AdvanceThen))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 next, f32 blend, s32 flags))BtlAnim_AdvanceThen)))(chr, ((slot) * 0x22 + 0xC1 + (3)), 0x0p0f, 0)) {
                    ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, f32 power, f32 seconds))BtlChar_Vibrate))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, f32 power, f32 seconds))BtlChar_Vibrate)))(chr, 0xccccccp-24f, 0x999999p-25f);
                    ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0xD0);
                }
                ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 slot))BtlSuper_SetClass))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 slot))BtlSuper_SetClass)))(chr, slot);
                if (((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr))BtlAnim_IsNew))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr))BtlAnim_IsNew)))(chr)) {
                    ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr))ChrCam_EndCut))) *)(((void (* __ptr32 __uptr )(ActGChr *chr))ChrCam_EndCut)))(chr);
                }
                lean = BtlAnim_GetProgress(chr);
                break;
            case 0x108:
            case 0x12A:
            case 0x14C:
                ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 flags))BtlAnim_AdvanceLoop))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 flags))BtlAnim_AdvanceLoop)))(chr, 0);
                if (((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr))BtlAnim_IsNew))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr))BtlAnim_IsNew)))(chr)) {
                    ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 mode, f32 maxStep))BtlMove_TurnYaw))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 mode, f32 maxStep))BtlMove_TurnYaw)))(chr, 2, 0xc90fdap-22f);
                    ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 mode, f32 maxStep))BtlMove_TurnPitch))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 mode, f32 maxStep))BtlMove_TurnPitch)))(chr, 1, 0xc90fdap-22f);
                    ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, f32 maxStep, f32 rate))BtlMove_TurnModelYaw))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, f32 maxStep, f32 rate))BtlMove_TurnModelYaw)))(chr, 0xc90fdap-22f, 0x800000p-23f);
                }
                moving = 1;
                lean = 0x800000p-23f;
                BtlChar_SetSmallVibration(chr, 0xccccccp-27f);
                break;
            case 0x10B:
            case 0x12D:
            case 0x14F:
                if (((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 flags))BtlAnim_Advance))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 flags))BtlAnim_Advance)))(chr, 0)) {
                    chr->work[1] = 1;
                }
                lean = 0x800000p-23f - BtlAnim_GetProgress(chr);
                break;
        }
        if (moving) {
            f32 speed = BtlSuper_GetRushSpeed(chr, slot);

            ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 mode, f32 maxStep))BtlMove_TurnYaw))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 mode, f32 maxStep))BtlMove_TurnYaw)))(chr, 1, 0x80adfbp-26f);
            ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 mode, f32 maxStep))BtlMove_TurnPitch))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 mode, f32 maxStep))BtlMove_TurnPitch)))(chr, 0, 0xc104f9p-27f);
            ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, f32 maxStep, f32 rate))BtlMove_TurnModelYaw))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, f32 maxStep, f32 rate))BtlMove_TurnModelYaw)))(chr, 0xc90fdap-22f, 0x800000p-24f);
            ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 mode))BtlMove_SetDirection))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 mode))BtlMove_SetDirection)))(chr, 3);
            BtlMove_Advance(chr, speed, 0x9c4000p-10f);
            ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr))BtlMove_ApplyGravity))) *)(((void (* __ptr32 __uptr )(ActGChr *chr))BtlMove_ApplyGravity)))(chr);
            ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 9);
        } else {
            ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 yawMode, s32 pitchMode, s32 dirMode, f32 speed, f32 accel))BtlMove_Step))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 yawMode, s32 pitchMode, s32 dirMode, f32 speed, f32 accel))BtlMove_Step)))(chr, 6, 6, 7, 0x0p0f, 0xed0979p-23f);
        }
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr))BtlMove_ApplyGravity))) *)(((void (* __ptr32 __uptr )(ActGChr *chr))BtlMove_ApplyGravity)))(chr);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0xBB);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFxBit))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFxBit)))(chr, 0x10);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x1A);
        if (((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_TestFlag)))(chr, 5)) {
            ({ __auto_type __r2l136 = (((__typeof__(*(((ActGPose * __ptr32 __uptr (* __ptr32 __uptr )(ActGChr *chr))BtlChar_GetPos))) *)(((ActGPose * __ptr32 __uptr (* __ptr32 __uptr )(ActGChr *chr))BtlChar_GetPos)))(chr)->pitch * lean); __auto_type __r2l137 = (chr); BtlMove_SetLeanX(__r2l137, __r2l136); });
        }
        if (((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 id, s32 want))BtlInput_TestAction))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 id, s32 want))BtlInput_TestAction)))(chr, 0x6F, 1)) {
            ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetHeldFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetHeldFlag)))(chr, 0x9E);
            ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetHeldFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetHeldFlag)))(chr, 0x9D);
            ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetHeldFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetHeldFlag)))(chr, 0x9C);
            if (((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_IsFlagRaised))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_IsFlagRaised)))(chr, 0x9C)) {
                ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 id))BtlCharSnd_PlayCommon))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 id))BtlCharSnd_PlayCommon)))(chr, 0x14);
                ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 id))BtlCharSnd_PlayCommon))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 id))BtlCharSnd_PlayCommon)))(chr, 0x15);
                ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 id))BtlCharSnd_PlayCommon))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 id))BtlCharSnd_PlayCommon)))(chr, 0x1C);
            }
        }
    }
    if (phase == 2) {
        ActGPose * __ptr32 __uptr pose = ((__typeof__(*(((ActGPose * __ptr32 __uptr (* __ptr32 __uptr )(ActGChr *chr))BtlChar_GetPos))) *)(((ActGPose * __ptr32 __uptr (* __ptr32 __uptr )(ActGChr *chr))BtlChar_GetPos)))(chr);

        switch (((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr))BtlAnim_GetId))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr))BtlAnim_GetId)))(chr)) {
            case 0x105:
            case 0x127:
            case 0x149:
            case 0x106:
            case 0x128:
            case 0x14A:
            case 0x107:
            case 0x129:
            case 0x14B:
            case 0x10B:
            case 0x12D:
            case 0x14F:
                break;
            case 0x108:
            case 0x12A:
            case 0x14C: {
                s32 stop = 0;

                if (((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_TestFlag)))(chr, 0xA8)) {
                    pose->speed = 0x0p0f;
                    stop = 1;
                }
                if (!((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_TestFlag)))(chr, 5)) {
                    stop = 1;
                }
                if (stop) {
                    ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 anim, f32 blend))BtlAnim_Request))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 anim, f32 blend))BtlAnim_Request)))(chr, ((slot) * 0x22 + 0xC1 + (6)), 0x999999p-26f);
                }
                break;
            }
        }
        if (chr->work[1] != 0) {
            ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 slot))BtlSuper_Finish))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 slot))BtlSuper_Finish)))(chr, slot);
        }
    }
    if (phase == 3) {
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 slot))BtlSuper_Leave))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 slot))BtlSuper_Leave)))(chr, slot);
    }
}
# 2787 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_act_f.c"
void BtlAct_SuperRushFollowHandler(ActGChr *chr, s32 phase);
void BtlAct_SuperRushFollowHandler(ActGChr *chr, s32 phase) {
    s32 slot = ((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr))BtlAct_GetCurrentClass))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr))BtlAct_GetCurrentClass)))(chr);

    if (phase == 0) {
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 anim, f32 blend))BtlAnim_Play))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 anim, f32 blend))BtlAnim_Play)))(chr, ((slot) * 0x22 + 0xC1 + (0)), 0x999999p-26f);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 slot, s32 always))BtlSuper_Begin))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 slot, s32 always))BtlSuper_Begin)))(chr, slot, 0);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 slot, s32 always))BtlSuper_PlayStartSound))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 slot, s32 always))BtlSuper_PlayStartSound)))(chr, slot, 0);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 mode, f32 maxStep))BtlMove_TurnYaw))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 mode, f32 maxStep))BtlMove_TurnYaw)))(chr, 2, 0xc90fdap-22f);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 mode, f32 maxStep))BtlMove_TurnPitch))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 mode, f32 maxStep))BtlMove_TurnPitch)))(chr, 1, 0xc90fdap-22f);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, f32 maxStep, f32 rate))BtlMove_TurnModelYaw))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, f32 maxStep, f32 rate))BtlMove_TurnModelYaw)))(chr, 0xc90fdap-22f, 0x800000p-23f);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 slot))BtlSuper_SetStartFx))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 slot))BtlSuper_SetStartFx)))(chr, slot);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetHeldFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetHeldFlag)))(chr, 0xE);
        if (((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr))BtlAct_GetPrev))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr))BtlAct_GetPrev)))(chr) == 0x2E) {
            ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0xCD);
        }
    }
    if (phase == 1) {
        f32 lean = 0x0p0f;
        s32 moving = 0;

        switch (((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr))BtlAnim_GetId))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr))BtlAnim_GetId)))(chr)) {
            case 0x105:
            case 0x127:
            case 0x149:
                ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, f32 seconds))BtlAnim_SetDuration))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, f32 seconds))BtlAnim_SetDuration)))(chr, 0xccccccp-27f);
                ((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 next, f32 blend, s32 flags))BtlAnim_AdvanceThen))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 next, f32 blend, s32 flags))BtlAnim_AdvanceThen)))(chr, ((slot) * 0x22 + 0xC1 + (2)), 0x0p0f, 0);
                lean = 0x0p0f;
                break;
            case 0x107:
            case 0x129:
            case 0x14B:
                ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, f32 seconds))BtlAnim_SetDuration))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, f32 seconds))BtlAnim_SetDuration)))(chr, 0xccccccp-27f);
                if (((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 next, f32 blend, s32 flags))BtlAnim_AdvanceThen))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 next, f32 blend, s32 flags))BtlAnim_AdvanceThen)))(chr, ((slot) * 0x22 + 0xC1 + (3)), 0x0p0f, 0)) {
                    ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, f32 power, f32 seconds))BtlChar_Vibrate))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, f32 power, f32 seconds))BtlChar_Vibrate)))(chr, 0xccccccp-24f, 0x999999p-25f);
                    ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0xD0);
                }
                lean = BtlAnim_GetProgress(chr);
                break;
            case 0x108:
            case 0x12A:
            case 0x14C:
                ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 flags))BtlAnim_AdvanceLoop))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 flags))BtlAnim_AdvanceLoop)))(chr, 0);
                if (((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr))BtlAnim_IsNew))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr))BtlAnim_IsNew)))(chr)) {
                    ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 mode, f32 maxStep))BtlMove_TurnYaw))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 mode, f32 maxStep))BtlMove_TurnYaw)))(chr, 2, 0xc90fdap-22f);
                    ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 mode, f32 maxStep))BtlMove_TurnPitch))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 mode, f32 maxStep))BtlMove_TurnPitch)))(chr, 1, 0xc90fdap-22f);
                    ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, f32 maxStep, f32 rate))BtlMove_TurnModelYaw))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, f32 maxStep, f32 rate))BtlMove_TurnModelYaw)))(chr, 0xc90fdap-22f, 0x800000p-23f);
                }
                moving = 1;
                lean = 0x800000p-23f;
                BtlChar_SetSmallVibration(chr, 0xccccccp-27f);
                break;
            case 0x10B:
            case 0x12D:
            case 0x14F:
                if (((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 flags))BtlAnim_Advance))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 flags))BtlAnim_Advance)))(chr, 0)) {
                    chr->work[1] = 1;
                }
                lean = 0x800000p-23f - BtlAnim_GetProgress(chr);
                break;
        }
        if (moving) {
            f32 speed = BtlSuper_GetRushSpeed(chr, slot);

            ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 mode, f32 maxStep))BtlMove_TurnYaw))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 mode, f32 maxStep))BtlMove_TurnYaw)))(chr, 1, 0x80adfbp-26f);
            ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 mode, f32 maxStep))BtlMove_TurnPitch))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 mode, f32 maxStep))BtlMove_TurnPitch)))(chr, 0, 0xc104f9p-27f);
            ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, f32 maxStep, f32 rate))BtlMove_TurnModelYaw))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, f32 maxStep, f32 rate))BtlMove_TurnModelYaw)))(chr, 0xc90fdap-22f, 0x800000p-24f);
            ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 mode))BtlMove_SetDirection))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 mode))BtlMove_SetDirection)))(chr, 3);
            BtlMove_Advance(chr, speed, 0x9c4000p-10f);
            ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr))BtlMove_ApplyGravity))) *)(((void (* __ptr32 __uptr )(ActGChr *chr))BtlMove_ApplyGravity)))(chr);
            ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 9);
        } else {
            ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 yawMode, s32 pitchMode, s32 dirMode, f32 speed, f32 accel))BtlMove_Step))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 yawMode, s32 pitchMode, s32 dirMode, f32 speed, f32 accel))BtlMove_Step)))(chr, 6, 6, 7, 0x0p0f, 0xed0979p-23f);
        }
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr))BtlMove_ApplyGravity))) *)(((void (* __ptr32 __uptr )(ActGChr *chr))BtlMove_ApplyGravity)))(chr);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0xBB);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFxBit))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFxBit)))(chr, 0x10);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x1A);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0xA4);
        if (((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_TestFlag)))(chr, 5)) {
            ({ __auto_type __r2l138 = (((__typeof__(*(((ActGPose * __ptr32 __uptr (* __ptr32 __uptr )(ActGChr *chr))BtlChar_GetPos))) *)(((ActGPose * __ptr32 __uptr (* __ptr32 __uptr )(ActGChr *chr))BtlChar_GetPos)))(chr)->pitch * lean); __auto_type __r2l139 = (chr); BtlMove_SetLeanX(__r2l139, __r2l138); });
        }
    }
    if (phase == 2) {
        ActGPose * __ptr32 __uptr pose = ((__typeof__(*(((ActGPose * __ptr32 __uptr (* __ptr32 __uptr )(ActGChr *chr))BtlChar_GetPos))) *)(((ActGPose * __ptr32 __uptr (* __ptr32 __uptr )(ActGChr *chr))BtlChar_GetPos)))(chr);

        switch (((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr))BtlAnim_GetId))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr))BtlAnim_GetId)))(chr)) {
            case 0x105:
            case 0x127:
            case 0x149:
            case 0x106:
            case 0x128:
            case 0x14A:
            case 0x107:
            case 0x129:
            case 0x14B:
            case 0x10B:
            case 0x12D:
            case 0x14F:
                break;
            case 0x108:
            case 0x12A:
            case 0x14C: {
                s32 stop = 0;

                if (((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_TestFlag)))(chr, 0xA8)) {
                    pose->speed = 0x0p0f;
                    stop = 1;
                }
                if (!((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_TestFlag)))(chr, 5)) {
                    stop = 1;
                }
                if (stop) {
                    ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 anim, f32 blend))BtlAnim_Request))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 anim, f32 blend))BtlAnim_Request)))(chr, ((slot) * 0x22 + 0xC1 + (6)), 0x999999p-26f);
                }
                break;
            }
        }
        if (chr->work[1] != 0) {
            ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 slot))BtlSuper_Finish))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 slot))BtlSuper_Finish)))(chr, slot);
        }
    }
    if (phase == 3) {
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 slot))BtlSuper_Leave))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 slot))BtlSuper_Leave)))(chr, slot);
    }
}
# 2921 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_act_f.c"
void BtlAct_SuperRushFinishHandler(ActGChr *chr, s32 phase) {
    s32 slot = ((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr))BtlAct_GetCurrentClass))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr))BtlAct_GetCurrentClass)))(chr);

    if (phase == 0) {
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 anim, f32 blend))BtlAnim_Play))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 anim, f32 blend))BtlAnim_Play)))(chr, ((slot) * 0x22 + 0xC1 + (0x15)), 0x0p0f);
        ((__typeof__(*(((ActGPose * __ptr32 __uptr (* __ptr32 __uptr )(ActGChr *chr))BtlChar_GetPos))) *)(((ActGPose * __ptr32 __uptr (* __ptr32 __uptr )(ActGChr *chr))BtlChar_GetPos)))(chr)->speed = 0x0p0f;
        ((__typeof__(*(((ActGPose * __ptr32 __uptr (* __ptr32 __uptr )(ActGChr *chr))BtlChar_GetPos))) *)(((ActGPose * __ptr32 __uptr (* __ptr32 __uptr )(ActGChr *chr))BtlChar_GetPos)))(chr)->fallSpeed = 0x0p0f;
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 slot, s32 fromAnim))BtlSuper_SetupRushDamage))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 slot, s32 fromAnim))BtlSuper_SetupRushDamage)))(chr, slot, 1);
    }
    if (phase == 1) {
        s32 cutOn;
        s32 cutOff;

        if (((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 flags))BtlAnim_Advance))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 flags))BtlAnim_Advance)))(chr, 0)) {
            chr->work[1] = 1;
        }
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 yawMode, s32 pitchMode, s32 dirMode, f32 speed, f32 accel))BtlMove_Step))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 yawMode, s32 pitchMode, s32 dirMode, f32 speed, f32 accel))BtlMove_Step)))(chr, 6, 6, 7, 0x0p0f, 0xed0979p-24f);
        BtlMove_BrakeVertical(chr);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr))BtlSuper_SetRushFlags))) *)(((void (* __ptr32 __uptr )(ActGChr *chr))BtlSuper_SetRushFlags)))(chr);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x42);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x43);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x44);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x45);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x46);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFxBit))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFxBit)))(chr, 0x10);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x136);
        if (chr->thr.unk38 != 0) {
            ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x8B);
            ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 9);
        }
        cutOn = BtlSuper_GetFrames22C(chr, slot);
        cutOff = BtlSuper_GetFrames238(chr, slot);
        if (cutOn >= 0 && cutOff >= 0) {
            if (chr->actionFrame == cutOn) {
                ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 arg1, s32 arg2))ChrCam_RequestCut))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 arg1, s32 arg2))ChrCam_RequestCut)))(chr, 0, 9);
            }
            if (chr->actionFrame == cutOff) {
                ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr))ChrCam_EndCut))) *)(((void (* __ptr32 __uptr )(ActGChr *chr))ChrCam_EndCut)))(chr);
            }
        }
    }
    if (phase == 2) {
        if (chr->work[1] != 0) {
            ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x8C);
            ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x33);
            ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 slot))BtlSuper_Finish))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 slot))BtlSuper_Finish)))(chr, slot);
        }
    }
    if (phase == 3) {
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 slot))BtlSuper_Leave))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 slot))BtlSuper_Leave)))(chr, slot);
        BtlChar_AddStageTimer(0xc00000p-22f);
        if (BtlAct_GetHeight(chr) < 0xa00000p-21f) {
            ActGPose * __ptr32 __uptr pose;

            ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetHeldFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetHeldFlag)))(chr, 0xF);
            pose = ((__typeof__(*(((ActGPose * __ptr32 __uptr (* __ptr32 __uptr )(ActGChr *chr))BtlChar_GetPos))) *)(((ActGPose * __ptr32 __uptr (* __ptr32 __uptr )(ActGChr *chr))BtlChar_GetPos)))(chr);
            pose->pos.y = BtlCharApi_GetGroundY(chr->objId);
            ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_ClearFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_ClearFlag)))(chr, 0xE);
        } else {
            ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetHeldFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetHeldFlag)))(chr, 0xE);
        }
    }
}
# 2993 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_act_f.c"
void BtlAct_SuperRushCaughtHandler(ActGChr *chr, s32 phase) {
    s32 slot = ((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr))BtlAct_GetCurrentClass))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr))BtlAct_GetCurrentClass)))(chr);

    if (phase == 0) {
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 anim, f32 blend))BtlAnim_Play))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 anim, f32 blend))BtlAnim_Play)))(chr, ((slot) * 0x22 + 0xC1 + (0x16)), 0x0p0f);
        ((__typeof__(*(((ActGPose * __ptr32 __uptr (* __ptr32 __uptr )(ActGChr *chr))BtlChar_GetPos))) *)(((ActGPose * __ptr32 __uptr (* __ptr32 __uptr )(ActGChr *chr))BtlChar_GetPos)))(chr)->speed = 0x0p0f;
        ((__typeof__(*(((ActGPose * __ptr32 __uptr (* __ptr32 __uptr )(ActGChr *chr))BtlChar_GetPos))) *)(((ActGPose * __ptr32 __uptr (* __ptr32 __uptr )(ActGChr *chr))BtlChar_GetPos)))(chr)->fallSpeed = 0x0p0f;
        if (chr->thr.unk44 != 0) {
            ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 id))BtlCharSnd_PlayCommon))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 id))BtlCharSnd_PlayCommon)))(chr, 0x12);
        }
        if (chr->thr.unk3C != 0) {
            ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 mode, f32 maxStep))BtlMove_TurnYaw))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 mode, f32 maxStep))BtlMove_TurnYaw)))(chr, 2, 0xc90fdap-22f);
            ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 mode, f32 maxStep))BtlMove_TurnPitch))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 mode, f32 maxStep))BtlMove_TurnPitch)))(chr, 5, 0xc90fdap-22f);
        }
    }
    if (phase == 1) {
        if (chr->thr.unk44 != 0) {
            ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 flags))BtlAnim_AdvanceLoop))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 flags))BtlAnim_AdvanceLoop)))(chr, 0);
        } else if (((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 flags))BtlAnim_Advance))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 flags))BtlAnim_Advance)))(chr, 0)) {
            chr->work[1] = 1;
        }
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 yawMode, s32 pitchMode, s32 dirMode, f32 speed, f32 accel))BtlMove_Step))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 yawMode, s32 pitchMode, s32 dirMode, f32 speed, f32 accel))BtlMove_Step)))(chr, 6, 6, 7, 0x0p0f, 0xed0979p-24f);
        BtlMove_BrakeVertical(chr);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr))BtlSuper_SetRushFlags))) *)(((void (* __ptr32 __uptr )(ActGChr *chr))BtlSuper_SetRushFlags)))(chr);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x95);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x96);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x136);
        if (chr->thr.unk44 != 0) {
            ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x42);
            ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x43);
            ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x44);
            ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x45);
        } else {
            ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x42);
            ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x43);
            ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x44);
            ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x45);
            ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x46);
        }
        if (chr->thr.unk38 != 0) {
            ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x97);
            ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0xA);
        }
    }
    if (phase == 2) {
        if (chr->thr.unk44 != 0) {
            if (!((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_TestFlag)))(chr, 0xAF)) {
                chr->work[1] = 1;
            }
        }
        if (chr->work[1] != 0) {
            s32 next;

            ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetHeldFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetHeldFlag)))(chr, 0x1D);
            ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetHeldFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetHeldFlag)))(chr, 0x1E);
            next = BtlAct_GetLandingAction(chr, slot, chr->thr.unk14);
            if (chr->thr.unk30 != 0) {
                f32 yaw;
                f32 addYaw;
                f32 pitch;

                ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x94);
                yaw = BtlOpp_GetTargetYaw(chr);
                addYaw = chr->thr.unk60;
                pitch = chr->thr.unk64;
                if (chr->react.back != 0) {
                    chr->react.turnYaw = BtlUtil_WrapAngle(yaw + addYaw);
                    chr->react.turnPitch = pitch;
                } else {
                    chr->react.turnYaw = BtlUtil_WrapAngle(BtlUtil_WrapAngle(yaw + addYaw) + 0xc90fdap-22f);
                    chr->react.turnPitch = -pitch;
                }
            } else {
                if (chr->react.back != 0) {
                    f32 yaw = BtlUtil_WrapAngle(((__typeof__(*(((ActGPose * __ptr32 __uptr (* __ptr32 __uptr )(ActGChr *chr))BtlChar_GetPos))) *)(((ActGPose * __ptr32 __uptr (* __ptr32 __uptr )(ActGChr *chr))BtlChar_GetPos)))(chr)->yaw + 0xc90fdap-22f);

                    ({ __auto_type __r2l140 = (((__typeof__(*(((ActGPose * __ptr32 __uptr (* __ptr32 __uptr )(ActGChr *chr))BtlChar_GetPos))) *)(((ActGPose * __ptr32 __uptr (* __ptr32 __uptr )(ActGChr *chr))BtlChar_GetPos)))(chr)->pitch); __auto_type __r2l141 = (yaw); __auto_type __r2l142 = (chr); ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, f32 yaw, f32 pitch))BtlMove_SetHeading))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, f32 yaw, f32 pitch))BtlMove_SetHeading)))(__r2l142, __r2l141, __r2l140); });
                }
            }
            if (chr->react.back != 0) {
                ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x35);
            }
            ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 id))BtlAct_Request))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 id))BtlAct_Request)))(chr, next);
        }
    }
    if (phase == 3) {
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x33);
    }
}






s32 BtlAct_UltimateStartHandler(ActGChr *chr, s32 phase) {
    s32 slot = ((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr))BtlAct_GetCurrentClass))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr))BtlAct_GetCurrentClass)))(chr);

    if (phase == 0) {
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 anim, f32 blend))BtlAnim_Play))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 anim, f32 blend))BtlAnim_Play)))(chr, 0x16B, 0x0p0f);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 slot, s32 always))BtlSuper_Begin))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 slot, s32 always))BtlSuper_Begin)))(chr, slot, 1);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 slot, s32 always))BtlSuper_PlayStartSound))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 slot, s32 always))BtlSuper_PlayStartSound)))(chr, slot, 1);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 mode, f32 maxStep))BtlMove_TurnYaw))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 mode, f32 maxStep))BtlMove_TurnYaw)))(chr, 2, 0xc90fdap-22f);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 mode, f32 maxStep))BtlMove_TurnPitch))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 mode, f32 maxStep))BtlMove_TurnPitch)))(chr, 5, 0xc90fdap-22f);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, f32 maxStep, f32 rate))BtlMove_TurnModelYaw))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, f32 maxStep, f32 rate))BtlMove_TurnModelYaw)))(chr, 0xc90fdap-22f, 0x800000p-23f);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 slot, s32 always))BtlSuper_SetClassFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 slot, s32 always))BtlSuper_SetClassFlag)))(chr, slot, 1);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 arg1, s32 arg2))ChrCam_RequestCut))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 arg1, s32 arg2))ChrCam_RequestCut)))(chr, 0, 3);
        ((__typeof__(*(((ActGPose * __ptr32 __uptr (* __ptr32 __uptr )(ActGChr *chr))BtlChar_GetPos))) *)(((ActGPose * __ptr32 __uptr (* __ptr32 __uptr )(ActGChr *chr))BtlChar_GetPos)))(chr)->speed = 0x0p0f;
        ((__typeof__(*(((ActGPose * __ptr32 __uptr (* __ptr32 __uptr )(ActGChr *chr))BtlChar_GetPos))) *)(((ActGPose * __ptr32 __uptr (* __ptr32 __uptr )(ActGChr *chr))BtlChar_GetPos)))(chr)->fallSpeed = 0x0p0f;
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr))BtlChar_ResetLook))) *)(((void (* __ptr32 __uptr )(ActGChr *chr))BtlChar_ResetLook)))(chr);
    }
    if (phase == 1) {
        ((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 flags))BtlAnim_Advance))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 flags))BtlAnim_Advance)))(chr, 0);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 slot))BtlSuper_SetClass))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 slot))BtlSuper_SetClass)))(chr, slot);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 yawMode, s32 pitchMode, s32 dirMode, f32 speed, f32 accel))BtlMove_Step))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 yawMode, s32 pitchMode, s32 dirMode, f32 speed, f32 accel))BtlMove_Step)))(chr, 6, 5, 2, 0x0p0f, 0xed0979p-24f);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr))BtlMove_ApplyGravity))) *)(((void (* __ptr32 __uptr )(ActGChr *chr))BtlMove_ApplyGravity)))(chr);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFxBit))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFxBit)))(chr, 0x10);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 light))BtlSuper_RequestHitStop))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 light))BtlSuper_RequestHitStop)))(chr, 0);
        if (BtlAct_GetQueued(chr) == 0x114) {
            ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0xA3);
        }
        if (((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 id, s32 want))BtlInput_TestAction))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 id, s32 want))BtlInput_TestAction)))(chr, 0x6F, 1)) {
            ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetHeldFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetHeldFlag)))(chr, 0x9E);
            ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetHeldFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetHeldFlag)))(chr, 0x9D);
            ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetHeldFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetHeldFlag)))(chr, 0x9C);
            if (((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_IsFlagRaised))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_IsFlagRaised)))(chr, 0x9C)) {
                ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 id))BtlCharSnd_PlayCommon))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 id))BtlCharSnd_PlayCommon)))(chr, 0x14);
                ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 id))BtlCharSnd_PlayCommon))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 id))BtlCharSnd_PlayCommon)))(chr, 0x15);
                ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 id))BtlCharSnd_PlayCommon))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 id))BtlCharSnd_PlayCommon)))(chr, 0x1C);
            }
        }
    }
    if (phase == 2) {
        if (((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_TestFlag)))(chr, 0x31)) {
            ({ __auto_type __r2l143 = (BtlAct_GetQueued(chr)); __auto_type __r2l144 = (chr); ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 id))BtlAct_Request))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 id))BtlAct_Request)))(__r2l144, __r2l143); });
        }
    }
}
# 3145 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_act_f.c"
void BtlAct_ClashStruggleHandler(ActGChr *chr, s32 phase) {
    s32 slot = ((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr))BtlAct_GetCurrentClass))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr))BtlAct_GetCurrentClass)))(chr);

    if (phase == 0) {
        s32 anim = ((slot) * 0x22 + 0xC1 + (3));

        if (((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 slot))BtlSuper_GetHitDirKind))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 slot))BtlSuper_GetHitDirKind)))(chr, slot) == 1) {
            anim = 0x16C;
        }
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 anim, f32 blend))BtlAnim_Play))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 anim, f32 blend))BtlAnim_Play)))(chr, anim, 0x999999p-26f);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_ClearFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_ClearFlag)))(chr, 0xAA);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, u32 a, u32 b))BtlChar_ClearFlagRange))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, u32 a, u32 b))BtlChar_ClearFlagRange)))(chr, 0xBF, 0xC3);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_ClearFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_ClearFlag)))(chr, 0x11F);
        chr->clashPower = BtlSuper_GetUnk1E(chr, slot) / 20;
        if (((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 n))BtlMember_HasAbility))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 n))BtlMember_HasAbility)))(chr, 0x14)) {
            chr->clashPower += 10;
        } else if (((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 n))BtlMember_HasAbility))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 n))BtlMember_HasAbility)))(chr, 0x13)) {
            chr->clashPower += 6;
        } else if (((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 n))BtlMember_HasAbility))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 n))BtlMember_HasAbility)))(chr, 0x12)) {
            chr->clashPower += 3;
        }
        if (((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 n))BtlMember_HasAbility))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 n))BtlMember_HasAbility)))(chr, 0x6A)) {
            chr->clashPower -= 10;
        } else if (((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 n))BtlMember_HasAbility))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 n))BtlMember_HasAbility)))(chr, 0x69)) {
            chr->clashPower -= 6;
        } else if (((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 n))BtlMember_HasAbility))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 n))BtlMember_HasAbility)))(chr, 0x68)) {
            chr->clashPower -= 3;
        }
    }

    if(phase==0){extern void Port_ClashCpuReset(int,int,int);Port_ClashCpuReset(chr->player,chr->clashPower,1);}


    extern int Port_ClashCpuPoint(int,int,int);

    if (phase == 1) {
        s32 up = -1;
        s32 down = -1;

        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 flags))BtlAnim_AdvanceLoop))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 flags))BtlAnim_AdvanceLoop)))(chr, 0);
        switch (((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr))BtlAnim_GetId))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr))BtlAnim_GetId)))(chr)) {
            case 0x108:
            case 0x12A:
            case 0x14C:
                up = ((slot) * 0x22 + 0xC1 + (0xA));
                down = ((slot) * 0x22 + 0xC1 + (0x11));
                break;
            case 0x16C:
                up = 0x16E;
                down = 0x170;
                break;
        }
        if (up >= 0 && down >= 0 && !(((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 slot))BtlSuper_GetFlags))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 slot))BtlSuper_GetFlags)))(chr, slot) & 0x1000)) {
            ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 motionUp, s32 motionDown, s32 recalc))BtlAct_SetPitchMotion))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 motionUp, s32 motionDown, s32 recalc))BtlAct_SetPitchMotion)))(chr, up, down, 1);
        }
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 yawMode, s32 pitchMode, s32 dirMode, f32 speed, f32 accel))BtlMove_Step))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 yawMode, s32 pitchMode, s32 dirMode, f32 speed, f32 accel))BtlMove_Step)))(chr, 2, 5, 2, 0x0p0f, 0xed0979p-24f);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr))BtlMove_ApplyGravity))) *)(((void (* __ptr32 __uptr )(ActGChr *chr))BtlMove_ApplyGravity)))(chr);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0xBB);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x128);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFxBit))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFxBit)))(chr, 0x10);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, f32 strength, f32 time))ChrCam_AddShake))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, f32 strength, f32 time))ChrCam_AddShake)))(chr, 0xa00000p-21f, 0xccccccp-27f);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0xE6);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, f32 power, f32 seconds))BtlChar_Vibrate))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, f32 power, f32 seconds))BtlChar_Vibrate)))(chr, 0x800000p-23f, 0xccccccp-27f);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0xD2);
        ({ __auto_type __r2l145 = (0xa00000p-21f); __auto_type __r2l146 = (0x800000p-23f); __auto_type __r2l147 = (BtlUtil_WrapAngle(((__typeof__(*(((ActGPose * __ptr32 __uptr (* __ptr32 __uptr )(ActGChr *chr))BtlChar_GetPos))) *)(((ActGPose * __ptr32 __uptr (* __ptr32 __uptr )(ActGChr *chr))BtlChar_GetPos)))(chr)->rot.y + 0xc90fdap-22f)); __auto_type __r2l148 = (chr); ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, f32 angle, f32 speed, f32 arg))BtlAct_PushAngle))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, f32 angle, f32 speed, f32 arg))BtlAct_PushAngle)))(__r2l148, __r2l147, __r2l146, __r2l145); });
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x42);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x43);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x44);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x45);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x46);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x134);
        if (chr->actionFrame >= 0x10 && ((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 id, s32 want))BtlInput_TestAction))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 id, s32 want))BtlInput_TestAction)))(chr, 0x33, 1)

            && Port_ClashCpuPoint(chr->player,chr->actionFrame,1)

        ) {
            chr->clashPower++;

            Port_ClashLog(chr->player, "beam clash", 1, chr->clashPower, chr->actionFrame);

        }
    }
    if (phase == 2) {
        if (((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_TestFlag)))(chr, 0xC3)) {
            ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 id))BtlAct_Request))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 id))BtlAct_Request)))(chr, 0xB);
        }
        if (((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_TestFlag)))(chr, 0xC2)) {
            ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 id))BtlAct_Request))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 id))BtlAct_Request)))(chr, 0x104);
        }
        if (((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_TestFlag))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_TestFlag)))(chr, 0x72)) {
            ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 id))BtlAct_Request))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 id))BtlAct_Request)))(chr, slot + 0x12B);
        }
    }
    if (phase == 3) {
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 slot))BtlSuper_Leave))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 slot))BtlSuper_Leave)))(chr, slot);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, u32 a, u32 b))BtlChar_ClearFlagRange))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, u32 a, u32 b))BtlChar_ClearFlagRange)))(chr, 0xBF, 0xC3);

        Port_ClashLog(chr->player, "beam clash", 0, chr->clashPower, chr->actionFrame);

        chr->clashPower = 0;
    }
}
# 3256 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_act_f.c"
void BtlAct_ClashLostHandler(ActGChr *chr, s32 phase) {
    s32 * __ptr32 __uptr step = &chr->work[2];




    if(!(!Port_StoryClothesProtected(chr->player))){
        if(phase==0){extern s32 BtlAct_IsAirMotion(ActGChr*,s32);chr->work[0]&=~3;chr->work[1]=1;
            ({ __auto_type __r2l149 = (0xccccccp-27f); __auto_type __r2l150 = (BtlAct_IsAirMotion(chr,1)?0xC7:0xC6); __auto_type __r2l151 = (chr); ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 anim, f32 blend))BtlAnim_Play))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 anim, f32 blend))BtlAnim_Play)))(__r2l151, __r2l150, __r2l149); });((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr))ChrCam_EndCut))) *)(((void (* __ptr32 __uptr )(ActGChr *chr))ChrCam_EndCut)))(chr);}
        if(phase==1){((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 yawMode, s32 pitchMode, s32 dirMode, f32 speed, f32 accel))BtlMove_Step))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 yawMode, s32 pitchMode, s32 dirMode, f32 speed, f32 accel))BtlMove_Step)))(chr,6,5,2,0x0p0f,0xed0979p-24f);((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr))BtlMove_ApplyGravity))) *)(((void (* __ptr32 __uptr )(ActGChr *chr))BtlMove_ApplyGravity)))(chr);}
        if(phase==2){((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetHeldFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetHeldFlag)))(chr,0x1D);((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetHeldFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetHeldFlag)))(chr,0x1E);((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 id))BtlAct_Request))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 id))BtlAct_Request)))(chr,0xD9);}
        if(phase==3){((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr))ChrCam_EndCut))) *)(((void (* __ptr32 __uptr )(ActGChr *chr))ChrCam_EndCut)))(chr);((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, u32 a, u32 b))BtlChar_ClearFlagRange))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, u32 a, u32 b))BtlChar_ClearFlagRange)))(chr,0xBF,0xC3);BtlChar_AddStageTimer(0x800000p-21f);}
        return;
    }

    if (phase == 0) {
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 anim, f32 blend))BtlAnim_Play))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 anim, f32 blend))BtlAnim_Play)))(chr, 0x172, 0x0p0f);

        {extern int Port_Team(int);int team=Port_Team(chr->player);((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 arg1, s32 arg2))ChrCam_RequestCut))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 arg1, s32 arg2))ChrCam_RequestCut)))(chr,1,0x21+(team==1));}



        if (((__typeof__(*(((ActGGauge * __ptr32 __uptr (* __ptr32 __uptr )(ActGChr *chr))BtlMember_GetActiveGauge))) *)(((ActGGauge * __ptr32 __uptr (* __ptr32 __uptr )(ActGChr *chr))BtlMember_GetActiveGauge)))(chr)->variant == 0) {
            chr->work[0] |= 1;
            ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr))BtlAct_SetFormCurrent))) *)(((void (* __ptr32 __uptr )(ActGChr *chr))BtlAct_SetFormCurrent)))(chr);
        }
    }
    if (phase == 1) {
        if ((chr->work[0] & 1) && chr->actionFrame == 1) {
            ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr))BtlChar_SavePlacement))) *)(((void (* __ptr32 __uptr )(ActGChr *chr))BtlChar_SavePlacement)))(chr);
            BtlChange_RequestChara(chr->player, chr->form.chara, chr->form.costume, chr->form.unk14, chr->form.unk18,
                                   chr->form.unk1C, chr->form.unk20);
        }
        if (((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 flags))BtlAnim_Advance))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 flags))BtlAnim_Advance)))(chr, 0)) {
            chr->work[0] |= 2;



            ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr))ChrCam_EndCut))) *)(((void (* __ptr32 __uptr )(ActGChr *chr))ChrCam_EndCut)))(chr);

        }
        if (chr->work[0] & 2) {
            if (chr->work[0] & 1) {
                switch (*step) {
                    case 0:
                        if (BtlChange_IsLoadedFor(chr->player)) {
                            ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 anim, f32 blend))BtlAnim_Request))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 anim, f32 blend))BtlAnim_Request)))(chr, 0x172, 0x0p0f);
                            BtlChange_SetReady(chr->player);
                            ++*step;
                        }
                        break;
                    case 1:
                        BtlAnim_JumpToEnd(chr);
                        BtlAnim_EnableHandle(chr);
                        BtlChange_SetDone(chr->player);
                        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0xF5);
                        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x55);
                        chr->work[1] = 1;
                        break;
                }
            } else {
                chr->work[1] = 1;
            }
        }
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 yawMode, s32 pitchMode, s32 dirMode, f32 speed, f32 accel))BtlMove_Step))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 yawMode, s32 pitchMode, s32 dirMode, f32 speed, f32 accel))BtlMove_Step)))(chr, 6, 5, 2, 0x0p0f, 0xed0979p-24f);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr))BtlMove_ApplyGravity))) *)(((void (* __ptr32 __uptr )(ActGChr *chr))BtlMove_ApplyGravity)))(chr);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x125);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0xBB);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x128);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0xD2);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x95);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x96);
        ({ __auto_type __r2l152 = (0xa00000p-21f); __auto_type __r2l153 = (0x800000p-23f); __auto_type __r2l154 = (BtlUtil_WrapAngle(((__typeof__(*(((ActGPose * __ptr32 __uptr (* __ptr32 __uptr )(ActGChr *chr))BtlChar_GetPos))) *)(((ActGPose * __ptr32 __uptr (* __ptr32 __uptr )(ActGChr *chr))BtlChar_GetPos)))(chr)->rot.y + 0xc90fdap-22f)); __auto_type __r2l155 = (chr); ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, f32 angle, f32 speed, f32 arg))BtlAct_PushAngle))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, f32 angle, f32 speed, f32 arg))BtlAct_PushAngle)))(__r2l155, __r2l154, __r2l153, __r2l152); });
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x42);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x43);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x44);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x45);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x46);
        chr->holdAction = 1;
    }
    if (phase == 2) {
        if (chr->work[1] != 0) {
            ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetHeldFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetHeldFlag)))(chr, 0x1D);
            ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetHeldFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetHeldFlag)))(chr, 0x1E);
            ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 id))BtlAct_Request))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 id))BtlAct_Request)))(chr, 0xD9);
        }
    }
    if (phase == 3) {

        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr))ChrCam_EndCut))) *)(((void (* __ptr32 __uptr )(ActGChr *chr))ChrCam_EndCut)))(chr);

        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, u32 a, u32 b))BtlChar_ClearFlagRange))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, u32 a, u32 b))BtlChar_ClearFlagRange)))(chr, 0xBF, 0xC3);
        BtlChar_AddStageTimer(0x800000p-21f);
    }
}





s32 BtlAct_SuperLaunchedUpHandler(ActGChr *chr, s32 phase) {
    s32 slot = ((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr))BtlAct_GetCurrentClass))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr))BtlAct_GetCurrentClass)))(chr);

    if (phase == 0) {
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 anim, f32 blend))BtlAnim_Play))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 anim, f32 blend))BtlAnim_Play)))(chr, ((slot) * 0x22 + 0xC1 + (0x21)), 0x0p0f);
    }
    if (phase == 1) {
        if (((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 flags))BtlAnim_Advance))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr, s32 flags))BtlAnim_Advance)))(chr, 0)) {
            ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 id))BtlAct_Request))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 id))BtlAct_Request)))(chr, 0xD0);
        }
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 yawMode, s32 pitchMode, s32 dirMode, f32 speed, f32 accel))BtlMove_Step))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 yawMode, s32 pitchMode, s32 dirMode, f32 speed, f32 accel))BtlMove_Step)))(chr, 6, 5, 2, 0x0p0f, 0xed0979p-24f);
        BtlMove_MoveVertical(chr, (-0xde38e2p-20f), 0x9c4000p-10f);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0xD5);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x95);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x96);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFxBit))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFxBit)))(chr, 0x3B);
    }
}






s32 BtlAct_ChangeRandomCharaHandler(ActGChr *chr, s32 phase) {
    s32 * __ptr32 __uptr step = &chr->work[2];

    if (phase == 1) {
        switch (*step) {
            case 0:
                ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr))BtlChar_SavePlacement))) *)(((void (* __ptr32 __uptr )(ActGChr *chr))BtlChar_SavePlacement)))(chr);
                BtlAct_SetFormRandom(chr);
                BtlChange_RequestChara(chr->player, chr->form.chara, chr->form.costume, chr->form.unk14,
                                       chr->form.unk18, chr->form.unk1C, chr->form.unk20);
                ++*step;
                break;
            case 1:
                if (BtlChange_IsLoadedFor(chr->player)) {
                    BtlChange_SetReady(chr->player);
                    ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 anim, f32 blend))BtlAnim_Request))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 anim, f32 blend))BtlAnim_Request)))(chr, 0, 0x0p0f);
                    ++*step;
                }
                break;
            case 2:
                BtlChange_SetDone(chr->player);
                ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0xF5);
                ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x55);
                ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 id))BtlAct_Request))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 id))BtlAct_Request)))(chr, 0xB);
                break;
        }
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x125);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x136);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x42);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x43);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x44);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x45);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x46);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0xBB);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x3F);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x128);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x1B);
        ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, s32 bit))BtlChar_SetFlag)))(chr, 0x1A);
    }
}







void BtlActThrow_SetupDamage(ActGChr *chr, s32 extraHit) {
    ActGObj * __ptr32 __uptr obj = ((__typeof__(*(((ActGObj * __ptr32 __uptr (* __ptr32 __uptr )(ActGChr *chr))BtlChar_GetObj))) *)(((ActGObj * __ptr32 __uptr (* __ptr32 __uptr )(ActGChr *chr))BtlChar_GetObj)))(chr);
    D64 damage;
    s32 immune;
    s32 drainKi;
    s32 drainHealth;
    s32 from;
    s32 to;
    s32 span;

    chr->queue.hits = ((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGObj *obj, u64 mask, s32 layer, s32 mode))BtlObjAnim_QueryEvent))) *)(((s32 (* __ptr32 __uptr )(ActGObj *obj, u64 mask, s32 layer, s32 mode))BtlObjAnim_QueryEvent)))(obj, 0x200000000, 0, 3);
    if (extraHit) {
        chr->queue.hits++;
    }
    damage=MeleeDamage64(chr);
    D64 per=Share64(damage,chr->queue.hits,9223372036854775807LL,1);
    Queue64(chr->player,damage,per);
    chr->queue.unk0=chr->queue.total=DNative(damage);
    chr->queue.perHit=DNative(per);
    chr->queue.flags=damage>0?0x10000000:0x10000200;
    chr->queue.unk14 = 0;
    chr->queue.drainHealth = 0;
    chr->queue.drainHealthStep = 0;
    chr->queue.unk20 = 0;
    chr->queue.drainKi = 0;
    chr->queue.drainKiStep = 0;
    chr->queue.drainFrom = -1;
    chr->queue.drainTo = -1;
    immune = ((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGChr *chr))BtlOpp_GetParamWord0))) *)(((s32 (* __ptr32 __uptr )(ActGChr *chr))BtlOpp_GetParamWord0)))(chr) & 0x80;
    if (!immune) {
        drainHealth = BtlAtk_GetThrowParamC(chr);
        drainKi = BtlAtk_GetThrowParamE(chr);
        if (drainHealth > 0 || drainKi > 0) {
            from = ((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGObj *obj, u64 mask, s32 layer, s32 mode))BtlObjAnim_QueryEvent))) *)(((s32 (* __ptr32 __uptr )(ActGObj *obj, u64 mask, s32 layer, s32 mode))BtlObjAnim_QueryEvent)))(obj, 0x20000, 0, 0);
            to = ((__typeof__(*(((s32 (* __ptr32 __uptr )(ActGObj *obj, u64 mask, s32 layer, s32 mode))BtlObjAnim_QueryEvent))) *)(((s32 (* __ptr32 __uptr )(ActGObj *obj, u64 mask, s32 layer, s32 mode))BtlObjAnim_QueryEvent)))(obj, 0x40000, 0, 2);
            span = (to - from) / 2;
            if (span <= immune) {
                span = 1;
            }
            chr->queue.unk14 = drainHealth;
            chr->queue.drainHealth = drainHealth;
            chr->queue.drainHealthStep = drainHealth / span + 1;
            chr->queue.unk20 = drainKi;
            chr->queue.drainKi = drainKi;
            chr->queue.drainKiStep = drainKi / span + 1;
            chr->queue.drainFrom = from;
            chr->queue.drainTo = to;
        }
    }
}


void BtlActThrow_TurnByRootYaw(ActGChr *chr) {
    ActGAnim * __ptr32 __uptr anim;
    ActGTrack * __ptr32 __uptr track;
    Quat q;
    Vec4 euler;
    f32 yaw;
    s32 count;
    u64 packed;

    anim = ((__typeof__(*(((ActGObj * __ptr32 __uptr (* __ptr32 __uptr )(ActGChr *chr))BtlChar_GetObj))) *)(((ActGObj * __ptr32 __uptr (* __ptr32 __uptr )(ActGChr *chr))BtlChar_GetObj)))(chr)->anim;
    if (anim != 0 && anim->rootTrack != 0) {
        yaw = 0x0p0f;
        track = (ActGTrack * __ptr32 __uptr )((u32 * __ptr32 __uptr )anim + anim->rootTrack);
        count = track->count;
        if (count > 0) {
            if ((u16)(track->flags & 1)) {
                u32 * __ptr32 __uptr key = track->key;

                packed = (u64)key[0] + ((u64)key[1] << 32);
            } else {
                u32 * __ptr32 __uptr key = track->key;

                packed = (u64)key[4] + ((u64)key[5] << 32);
            }
            Quat_Unpack(&q, packed);
            Quat_ToEuler(&euler, &q);
            yaw = euler.y;
        }
        ({ __auto_type __r2l156 = (0x0p0f); __auto_type __r2l157 = (BtlUtil_WrapAngle(((__typeof__(*(((ActGPose * __ptr32 __uptr (* __ptr32 __uptr )(ActGChr *chr))BtlChar_GetPos))) *)(((ActGPose * __ptr32 __uptr (* __ptr32 __uptr )(ActGChr *chr))BtlChar_GetPos)))(chr)->yaw - yaw)); __auto_type __r2l158 = (chr); ((__typeof__(*(((void (* __ptr32 __uptr )(ActGChr *chr, f32 yaw, f32 pitch))BtlMove_SetHeading))) *)(((void (* __ptr32 __uptr )(ActGChr *chr, f32 yaw, f32 pitch))BtlMove_SetHeading)))(__r2l158, __r2l157, __r2l156); });
    }
}
