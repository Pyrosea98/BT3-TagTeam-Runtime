# 1 "/tmp/bt3/src/battle/btl_tech_b.c"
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
# 1 "/tmp/bt3/src/battle/btl_tech_b.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/tmp/bt3/src/battle/btl_tech_b.c" 2
# 1 "include/battle/btl_tech_b.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/btl_tech_b.h" 2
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
# 6 "include/battle/btl_tech_b.h" 2
# 52 "include/battle/btl_tech_b.h"
typedef struct BtlTechBParam {
               u8 unk0[0x5C];
               f32 unk5C;
               f32 hitReactScale;
               f32 gauge99CTime;
               f32 unk68;
               f32 unk6C;
               s16 unk70;
               s16 unk72;
               f32 chargeRateA;
               f32 chargeRateB;
               f32 damageTaken;
               u8 unk80[0x8F - 0x80];
               u8 unk8F[0xC7 - 0x8F];
               u8 unkC7;
               f32 unkC8;
} BtlTechBParam;


typedef struct BtlKiBlastData {
               u16 flags;



               s8 type;
               s8 unk3;
               s32 damage;
               s32 guardDamage;
               s32 ki;
               f32 speed;
               f32 turn;
               f32 time;
               f32 push;
               f32 guardPush;
               s8 react;
               s8 reactS800;
               s8 reactS4000;
               s8 reactS200;
               f32 unk28;
               f32 unk2C;
               s8 hits;
               s8 unk31;
               u8 unk32[2];
} BtlKiBlastData;


typedef struct BtlMoveData {
               f32 speed[20];
               f32 accel[2];
               f32 angle58;
               f32 height[2];
               s32 kiCost[4];
               f32 turnRate[3];
               f32 turnAccel[4];
               f32 turnMax[4];
} BtlMoveData;


typedef struct BtlSuperData {
                u32 flagsA[3];
                u32 flags[3];
                s16 id[3];
                s16 unk1E[3];
                f32 shotTime[3];
                u8 unk30[0x54 - 0x30];
                f32 shotSpeed[3];
                f32 shotTurn[3];
                f32 shotUnk6C[3];
                u8 unk78[0x90 - 0x78];
                s8 unk90[3];
                s8 shots[3];
                s8 hitsB[3];
                s8 unk99[3];
                s8 hitsC[3];
                u8 unk9F[0x13B - 0x9F];
                s8 hitDirKind[3];
                s8 type[3];
                s8 react[3];
                s8 reactAlt[3];
                s8 reactS800[3];
                s8 reactAltS800[3];
                s8 unk14D[3];
                s8 guardKind[3];
                s8 hitSound[2][3];
                s8 steps[3];
                u8 unk15C[0x165 - 0x15C];
                s8 unk165[3];
                s8 lastStep[3];
                u8 unk16B;
                f32 push[3];
                f32 guardPush[3];
                s32 damage[3];
                s32 guardDamage[3];
                s32 ki[3];
                s32 recoil[3];
                s32 drain[3];
                f32 cooldown[3];
                f32 chargeLimit[3];
                f32 chargeScale[3];
                f32 throwAngleA[3];
                f32 throwAngleB[3];
                f32 rushSpeed[3];
                s16 throwChara[3];
                s16 throwCharaAlt[3];
                u8 unk214[0x220 - 0x214];
                s8 unk220[3];
                s8 unk223[3];
                s8 unk226[3];
                s8 promptRow[3];
                f32 time22C[3];
                f32 time238[3];
} BtlSuperData;


typedef struct BtlSkillData {
               u32 flagsA[2];
               u32 flags[2];

               s16 id[2];
               s16 unk14[2];
               f32 shotTime[2];
               f32 shotSpeed[2];
               f32 shotTurn[2];
               f32 shotUnk30[2];
               s8 unk38[2];
               s8 shots[2];
               s8 hitsB[2];
               s8 unk3E[2];
               s8 hitsC[2];
               u8 unk42[0x62 - 0x42];
               s8 hitDirKind[2];
               s8 sequence[2];
               s8 statKind[2];
               s8 react[2];
               s8 reactS800[2];
               s8 hitSound[2];
               u8 unk6E[0x74 - 0x6E];
               f32 push[2];
               f32 guardPush[2];
               s32 damage[2];
               s32 guardDamage[2];
               s8 stocks[2];
               s8 statLevel0[2];
               s8 statLevel2[2];
               s8 statLevel1[2];
               s8 statLevel3[2];
               s8 unk9E[2];
               f32 time[2];
               s32 healthPct[2];
               s32 ki[2];
               s32 valF[2];
               s32 valE[2];
} BtlSkillData;


typedef struct BtlTechBObj {
                u8 unk0[0xC];
                s32 chara;
                u8 unk10[0x91C - 0x10];
                BtlTechBParam * __ptr32 __uptr param;
                void * __ptr32 __uptr atk;
                BtlKiBlastData * __ptr32 __uptr kiBlast;
                BtlMoveData * __ptr32 __uptr move;
                BtlSuperData * __ptr32 __uptr super;
                BtlSkillData * __ptr32 __uptr skill;
} BtlTechBObj;


typedef struct BtlTechBPose {
               u8 unk0[0xAC];
               f32 unkAC;
} BtlTechBPose;


typedef struct BtlTechBShot {
               u8 unk0[0x10];
               s16 side;
               u8 unk12[0x18 - 0x12];
               s16 kind;
} BtlTechBShot;


typedef struct BtlTechBHit {
               u8 unk0[0x68];
               BtlTechBShot * __ptr32 __uptr shot;
} BtlTechBHit;


typedef struct BtlTechPlace {
              f32 x, y, z;
              f32 yaw;
} BtlTechPlace;

typedef struct BtlTechPlaceTbl {
              BtlTechPlace rec[5];
} BtlTechPlaceTbl;


typedef struct BtlTechBPromptRow {
               s8 kind[2];
               s8 dir;
               u8 unk3[0x14 - 3];
} BtlTechBPromptRow;

typedef struct BtlTechBRoster {
               u8 unk0[0x34];
               BtlTechBPromptRow * __ptr32 __uptr promptRows;
} BtlTechBRoster;


typedef struct BtlTechBMember {
              s32 chara;
              s32 costume;
} BtlTechBMember;

typedef struct BtlTechBGauge {
               s32 health;
               s32 healthMax;
               u8 unk8[0x20 - 0x8];
               s32 unk20;
} BtlTechBGauge;


typedef struct BtlTechBChr {
                 u8 unk0[0xDEC];
                 f32 kiBlastCharge;
                 u8 unkDF0[0xE44 - 0xDF0];
                 f32 techCharge;
                 u8 unkE48[0xE5C - 0xE48];
                 s32 unkE5C;
                 s32 unkE60;
                 u8 unkE64[0x15E8 - 0xE64];
                 BtlTechPlaceTbl * __ptr32 __uptr place[3];
                 u8 unk15F4[0x1600 - 0x15F4];
} BtlTechBChr;


f32 BtlParam_GetUnk5C(BtlTechBChr *chr);
f32 BtlParam_GetUnk68(BtlTechBChr *chr);
f32 BtlParam_GetUnk6C(BtlTechBChr *chr);
f32 BtlParam_GetHitReactScale(BtlTechBChr *chr);
s32 BtlParam_GetUnk70(BtlTechBChr *chr);
s32 BtlParam_GetUnk72(BtlTechBChr *chr);
f32 BtlParam_GetChargeRateA(BtlTechBChr *chr);
f32 BtlParam_GetChargeRateB(BtlTechBChr *chr);
f32 BtlParam_GetDamageTakenScale(BtlTechBChr *chr);
f32 BtlParam_GetGauge99CTime(BtlTechBChr *chr);
f32 BtlParam_GetUnkC7Scale(BtlTechBChr *chr);
f32 BtlParam_GetUnkC8(BtlTechBChr *chr);
s32 BtlParam_GetUnk8F(BtlTechBChr *chr, s32 n);
s32 BtlParam_GetDashSound(BtlTechBChr *chr);
s32 BtlParam_GetChargeStartSound(BtlTechBChr *chr);
s32 BtlParam_GetChargeLoopSound(BtlTechBChr *chr);
s32 BtlParam_GetMaxPowerSound(BtlTechBChr *chr);
s32 BtlParam_CanFly(BtlTechBChr *chr);



s32 BtlKiBlast_ScaleDamageByAbility(BtlTechBChr *chr, s32 damage, s32 kind);
f32 BtlKiBlast_ScaleSpeedByAbility(BtlTechBChr *chr, s32 kind, f32 speed);
s32 BtlKiBlast_ScaleKiByAbility(BtlTechBChr *chr, s32 ki, s32 kind);
s32 BtlKiBlast_MapReact(BtlTechBChr *chr, s32 react, s32 kind);
s32 BtlKiBlast_MapReactS800(BtlTechBChr *chr, s32 react, s32 kind);
s32 BtlKiBlast_GetCurrentKind(BtlTechBChr *chr);
BtlKiBlastData *BtlKiBlast_GetCurrent(BtlTechBChr *chr, s32 *outKind);
BtlKiBlastData *BtlKiBlast_GetOfHit(BtlTechBHit *hit, BtlTechBChr * __ptr32 __uptr *outChr, s32 *outKind);
BtlKiBlastData *BtlKiBlast_Get(BtlTechBChr *chr, u32 kind);
s32 BtlKiBlast_GetFlags(BtlTechBChr *chr);
s32 BtlKiBlast_GetFlagsOfHit(BtlTechBHit *hit);
s32 BtlKiBlast_GetFlagsOf(BtlTechBChr *chr, u32 kind);
s32 BtlKiBlast_GetDamage(BtlTechBChr *chr);
s32 BtlKiBlast_GetDamageOfHit(BtlTechBHit *hit);
s32 BtlKiBlast_GetDamageOf(BtlTechBChr *chr, u32 kind);
s32 BtlKiBlast_GetGuardDamage(BtlTechBChr *chr);
s32 BtlKiBlast_GetGuardDamageOfHit(BtlTechBHit *hit);
s32 BtlKiBlast_GetGuardDamageOf(BtlTechBChr *chr, u32 kind);
s32 BtlKiBlast_GetKiCost(BtlTechBChr *chr);
s32 BtlKiBlast_GetKiCostOfHit(BtlTechBHit *hit);
s32 BtlKiBlast_GetKiCostOf(BtlTechBChr *chr, u32 kind);
f32 BtlKiBlast_GetSpeed(BtlTechBChr *chr);
f32 BtlKiBlast_GetSpeedOfHit(BtlTechBHit *hit);
f32 BtlKiBlast_GetSpeedOf(BtlTechBChr *chr, u32 kind);
f32 BtlKiBlast_GetTurnRate(BtlTechBChr *chr);
f32 BtlKiBlast_GetTurnRateOfHit(BtlTechBHit *hit);
f32 BtlKiBlast_GetTurnRateOf(BtlTechBChr *chr, u32 kind);
s32 BtlKiBlast_GetFrames(BtlTechBChr *chr);
s32 BtlKiBlast_GetFramesOfHit(BtlTechBHit *hit);
s32 BtlKiBlast_GetFramesOf(BtlTechBChr *chr, u32 kind);
s32 BtlKiBlast_GetUnk31(BtlTechBChr *chr);
s32 BtlKiBlast_GetUnk31OfHit(BtlTechBHit *hit);
s32 BtlKiBlast_GetUnk31Of(BtlTechBChr *chr, u32 kind);
s32 BtlKiBlast_GetReact(BtlTechBChr *chr);
s32 BtlKiBlast_GetReactOfHit(BtlTechBHit *hit);
s32 BtlKiBlast_GetReactOf(BtlTechBChr *chr, u32 kind);
s32 BtlKiBlast_GetReactS800(BtlTechBChr *chr);
s32 BtlKiBlast_GetReactS800OfHit(BtlTechBHit *hit);
s32 BtlKiBlast_GetReactS800Of(BtlTechBChr *chr, u32 kind);
s32 BtlKiBlast_GetReactS4000(BtlTechBChr *chr);
s32 BtlKiBlast_GetReactS4000OfHit(BtlTechBHit *hit);
s32 BtlKiBlast_GetReactS4000Of(BtlTechBChr *chr, u32 kind);
s32 BtlKiBlast_GetReactS200(BtlTechBChr *chr);
s32 BtlKiBlast_GetReactS200OfHit(BtlTechBHit *hit);
s32 BtlKiBlast_GetReactS200Of(BtlTechBChr *chr, u32 kind);
s32 BtlKiBlast_GetType(BtlTechBChr *chr);
s32 BtlKiBlast_GetTypeOfHit(BtlTechBHit *hit);
s32 BtlKiBlast_GetTypeOf(BtlTechBChr *chr, u32 kind);
s32 BtlKiBlast_GetUnk3(BtlTechBChr *chr);
s32 BtlKiBlast_GetUnk3OfHit(BtlTechBHit *hit);
s32 BtlKiBlast_GetUnk3Of(BtlTechBChr *chr, u32 kind);
s32 BtlKiBlast_GetHits(BtlTechBChr *chr);
s32 BtlKiBlast_GetHitsOfHit(BtlTechBHit *hit);
s32 BtlKiBlast_GetHitsOf(BtlTechBChr *chr, u32 kind);
f32 BtlKiBlast_GetUnk28(BtlTechBChr *chr);
f32 BtlKiBlast_GetUnk28OfHit(BtlTechBHit *hit);
f32 BtlKiBlast_GetUnk28Of(BtlTechBChr *chr, u32 kind);
f32 BtlKiBlast_GetUnk2C(BtlTechBChr *chr);
f32 BtlKiBlast_GetUnk2COfHit(BtlTechBHit *hit);
f32 BtlKiBlast_GetUnk2COf(BtlTechBChr *chr, u32 kind);
f32 BtlKiBlast_GetPush(BtlTechBChr *chr);
f32 BtlKiBlast_GetPushOfHit(BtlTechBHit *hit);
f32 BtlKiBlast_GetPushOf(BtlTechBChr *chr, u32 kind);
f32 BtlKiBlast_GetGuardPush(BtlTechBChr *chr);
f32 BtlKiBlast_GetGuardPushOfHit(BtlTechBHit *hit);
f32 BtlKiBlast_GetGuardPushOf(BtlTechBChr *chr, u32 kind);


f32 BtlMoveParam_GetSpeed(BtlTechBChr *chr, s32 n);
f32 BtlMoveParam_GetAccel(BtlTechBChr *chr, s32 n);
f32 BtlMoveParam_GetAngle58(BtlTechBChr *chr);
f32 BtlMoveParam_GetHeight(BtlTechBChr *chr, s32 n);
s32 BtlMoveParam_GetKiCost(BtlTechBChr *chr, s32 n);
f32 BtlMoveParam_GetTurnRate(BtlTechBChr *chr, s32 n);
f32 BtlMoveParam_GetTurnAccel(BtlTechBChr *chr, s32 n);
f32 BtlMoveParam_GetTurnMax(BtlTechBChr *chr, s32 n);


s32 BtlSuper_GetHitCount(BtlTechBChr *chr, s32 slot);
u32 BtlSuper_GetFlagsA(BtlTechBChr *chr, s32 slot);
u32 BtlSuper_GetFlags(BtlTechBChr *chr, s32 slot);
s32 BtlSuper_GetId(BtlTechBChr *chr, s32 slot);
s32 BtlSuper_GetUnk1E(BtlTechBChr *chr, s32 slot);
f32 BtlSuper_GetShotTime(BtlTechBChr *chr, s32 slot);
f32 BtlSuper_GetShotSpeed(BtlTechBChr *chr, s32 slot);
f32 BtlSuper_GetShotTurnRate(BtlTechBChr *chr, s32 slot);
f32 BtlSuper_GetShotUnk6C(BtlTechBChr *chr, s32 slot);
s32 BtlSuper_GetUnk90(BtlTechBChr *chr, s32 slot);
s32 BtlSuper_GetShots(BtlTechBChr *chr, s32 slot);
s32 BtlSuper_GetHitsB(BtlTechBChr *chr, s32 slot);
s32 BtlSuper_GetHitsC(BtlTechBChr *chr, s32 slot);
s32 BtlSuper_GetHitDirKind(BtlTechBChr *chr, s32 slot);
s32 BtlSuper_GetType(BtlTechBChr *chr, s32 slot);
s32 BtlSuper_GetReact(BtlTechBChr *chr, s32 slot);
s32 BtlSuper_GetReactAlt(BtlTechBChr *chr, s32 slot);
s32 BtlSuper_GetReactS800(BtlTechBChr *chr, s32 slot);
s32 BtlSuper_GetReactAltS800(BtlTechBChr *chr, s32 slot);
s32 BtlSuper_GetUnk14D(BtlTechBChr *chr, s32 slot);
s32 BtlSuper_GetGuardKind(BtlTechBChr *chr, s32 slot);
s32 BtlSuper_GetHitSound(BtlTechBChr *chr, s32 slot, s32 alt);
s32 BtlSuper_GetStepCount(BtlTechBChr *chr, s32 slot);
f32 BtlSuper_GetPush(BtlTechBChr *chr, s32 slot);
f32 BtlSuper_GetGuardPush(BtlTechBChr *chr, s32 slot);
s32 BtlSuper_GetBaseDamage(BtlTechBChr *chr, s32 slot, s32 total);
s32 BtlSuper_GetBaseGuardDamage(BtlTechBChr *chr, s32 slot, s32 total);
s32 BtlSuper_GetKiCost(BtlTechBChr *chr, s32 slot);
s32 BtlSuper_GetRecoilDamage(BtlTechBChr *chr, s32 slot);
s32 BtlSuper_GetDrain(BtlTechBChr *chr, s32 slot);
s32 BtlSuper_GetCooldownFrames(BtlTechBChr *chr, s32 slot);
s32 BtlSuper_GetChargeLimitFrames(BtlTechBChr *chr, s32 slot);
f32 BtlSuper_GetChargeScale(BtlTechBChr *chr, s32 slot);
f32 BtlSuper_GetThrowAngleA(BtlTechBChr *chr, s32 slot);
f32 BtlSuper_GetThrowAngleB(BtlTechBChr *chr, s32 slot);
f32 BtlSuper_GetRushSpeed(BtlTechBChr *chr, s32 slot);
s32 BtlSuper_GetThrowChara(BtlTechBChr *chr, s32 slot);
s32 BtlSuper_GetThrowCostume(BtlTechBChr *chr, s32 slot);
s32 BtlSuper_GetThrowGauge20(BtlTechBChr *chr, s32 slot);
s32 BtlSuper_GetUnk220(BtlTechBChr *chr, s32 slot);
s32 BtlSuper_GetUnk223(BtlTechBChr *chr, s32 slot);
s32 BtlSuper_GetUnk226(BtlTechBChr *chr, s32 slot);
s32 BtlSuper_GetPromptRowIndex(BtlTechBChr *chr, s32 slot);
BtlTechBPromptRow *BtlSuper_GetPromptRow(BtlTechBChr *chr, s32 slot);
s32 BtlSuper_GetUnk165(BtlTechBChr *chr, s32 slot);
s32 BtlSuper_GetLastStep(BtlTechBChr *chr, s32 slot);
s32 BtlSuper_GetFrames22C(BtlTechBChr *chr, s32 slot);
s32 BtlSuper_GetFrames238(BtlTechBChr *chr, s32 slot);
s32 BtlSuper_GetDamage(BtlTechBChr *chr, s32 slot, s32 guard, s32 total);
void BtlSuper_GetStagePlacement(BtlTechBChr *chr, s32 slot, s32 n, Vec4 *pos, Vec4 *rot);
s32 BtlSuper_IsThrow(BtlTechBChr *chr, s32 slot);


s32 BtlSkill_GetHitCount(BtlTechBChr *chr, s32 slot);
u32 BtlSkill_GetFlagsA(BtlTechBChr *chr, s32 slot);
u32 BtlSkill_GetFlags(BtlTechBChr *chr, s32 slot);
s32 BtlSkill_GetId(BtlTechBChr *chr, s32 slot);
s32 BtlSkill_GetUnk14(BtlTechBChr *chr, s32 slot);
f32 BtlSkill_GetShotTime(BtlTechBChr *chr, s32 slot);
f32 BtlSkill_GetShotSpeed(BtlTechBChr *chr, s32 slot);
f32 BtlSkill_GetShotTurnRate(BtlTechBChr *chr, s32 slot);
f32 BtlSkill_GetShotUnk30(BtlTechBChr *chr, s32 slot);
s32 BtlSkill_GetUnk38(BtlTechBChr *chr, s32 slot);
s32 BtlSkill_GetShots(BtlTechBChr *chr, s32 slot);
s32 BtlSkill_GetHitsB(BtlTechBChr *chr, s32 slot);
s32 BtlSkill_GetHitsC(BtlTechBChr *chr, s32 slot);
s32 BtlSkill_GetHitDirKind(BtlTechBChr *chr, s32 slot);
s32 BtlSkill_GetSequence(BtlTechBChr *chr, s32 slot);
s32 BtlSkill_GetUnk9E(BtlTechBChr *chr, s32 slot);
s32 BtlSkill_GetStatKind(BtlTechBChr *chr, s32 slot);
s32 BtlSkill_GetReact(BtlTechBChr *chr, s32 slot);
s32 BtlSkill_GetReactS800(BtlTechBChr *chr, s32 slot);
s32 BtlSkill_GetHitSound(BtlTechBChr *chr, s32 slot);
f32 BtlSkill_GetPush(BtlTechBChr *chr, s32 slot);
f32 BtlSkill_GetGuardPush(BtlTechBChr *chr, s32 slot);
s32 BtlSkill_GetDamage(BtlTechBChr *chr, s32 slot, s32 total);
s32 BtlSkill_GetGuardDamage(BtlTechBChr *chr, s32 slot, s32 total);
s32 BtlSkill_GetBlastCost(BtlTechBChr *chr, s32 slot);
s32 BtlSkill_GetStatLevel0(BtlTechBChr *chr, s32 slot);
s32 BtlSkill_GetStatLevel2(BtlTechBChr *chr, s32 slot);
s32 BtlSkill_GetStatLevel1(BtlTechBChr *chr, s32 slot);
s32 BtlSkill_GetStatLevel3(BtlTechBChr *chr, s32 slot);
s32 BtlSkill_GetFrames(BtlTechBChr *chr, s32 slot);
s32 BtlSkill_GetHealthChange(BtlTechBChr *chr, s32 slot);
s32 BtlSkill_GetKiChange(BtlTechBChr *chr, s32 slot);
s32 BtlSkill_GetValF(BtlTechBChr *chr, s32 slot);
s32 BtlSkill_GetValE(BtlTechBChr *chr, s32 slot);


void BtlGame_Reset(void);
void BtlGame_Init(void);
void BtlGame_Term(void);
void BtlGame_PreUpdate(void);
s32 BtlGame_Update(void);
# 3 "/tmp/bt3/src/battle/btl_tech_b.c" 2
# 1 "/usr/x86_64-w64-mingw32/include/string.h" 1 3








# 1 "/usr/x86_64-w64-mingw32/include/crtdefs.h" 1 3
# 10 "/usr/x86_64-w64-mingw32/include/crtdefs.h" 3
# 1 "/usr/x86_64-w64-mingw32/include/corecrt.h" 1 3
# 10 "/usr/x86_64-w64-mingw32/include/corecrt.h" 3
# 1 "/usr/x86_64-w64-mingw32/include/_mingw.h" 1 3
# 10 "/usr/x86_64-w64-mingw32/include/_mingw.h" 3
# 1 "/usr/x86_64-w64-mingw32/include/_mingw_mac.h" 1 3
# 11 "/usr/x86_64-w64-mingw32/include/_mingw.h" 2 3
# 1 "/usr/x86_64-w64-mingw32/include/_mingw_secapi.h" 1 3
# 12 "/usr/x86_64-w64-mingw32/include/_mingw.h" 2 3
# 283 "/usr/x86_64-w64-mingw32/include/_mingw.h" 3
# 1 "/usr/lib/llvm-22/lib/clang/22/include/vadefs.h" 1 3
# 12 "/usr/lib/llvm-22/lib/clang/22/include/vadefs.h" 3
# 1 "/usr/x86_64-w64-mingw32/include/vadefs.h" 1 3








# 1 "/usr/x86_64-w64-mingw32/include/_mingw.h" 1 3
# 609 "/usr/x86_64-w64-mingw32/include/_mingw.h" 3
# 1 "/usr/x86_64-w64-mingw32/include/sdks/_mingw_ddk.h" 1 3
# 610 "/usr/x86_64-w64-mingw32/include/_mingw.h" 2 3
# 10 "/usr/x86_64-w64-mingw32/include/vadefs.h" 2 3




#pragma pack(push,8)
# 24 "/usr/x86_64-w64-mingw32/include/vadefs.h" 3
  typedef __builtin_va_list __gnuc_va_list;






  typedef __gnuc_va_list va_list;
# 103 "/usr/x86_64-w64-mingw32/include/vadefs.h" 3
#pragma pack(pop)
# 13 "/usr/lib/llvm-22/lib/clang/22/include/vadefs.h" 2 3
# 284 "/usr/x86_64-w64-mingw32/include/_mingw.h" 2 3
# 589 "/usr/x86_64-w64-mingw32/include/_mingw.h" 3
const char *__mingw_get_crt_info (void);
# 11 "/usr/x86_64-w64-mingw32/include/corecrt.h" 2 3




#pragma pack(push,8)
# 40 "/usr/x86_64-w64-mingw32/include/corecrt.h" 3
__extension__ typedef unsigned long long size_t;
# 50 "/usr/x86_64-w64-mingw32/include/corecrt.h" 3
__extension__ typedef long long ssize_t;






typedef size_t rsize_t;
# 67 "/usr/x86_64-w64-mingw32/include/corecrt.h" 3
__extension__ typedef long long intptr_t;
# 80 "/usr/x86_64-w64-mingw32/include/corecrt.h" 3
__extension__ typedef unsigned long long uintptr_t;
# 93 "/usr/x86_64-w64-mingw32/include/corecrt.h" 3
__extension__ typedef long long ptrdiff_t;
# 103 "/usr/x86_64-w64-mingw32/include/corecrt.h" 3
typedef unsigned short wchar_t;







typedef unsigned short wint_t;
typedef unsigned short wctype_t;





typedef int errno_t;




typedef long __time32_t;




__extension__ typedef long long __time64_t;
# 143 "/usr/x86_64-w64-mingw32/include/corecrt.h" 3
typedef __time64_t time_t;
# 435 "/usr/x86_64-w64-mingw32/include/corecrt.h" 3
struct threadlocaleinfostruct;
struct threadmbcinfostruct;
typedef struct threadlocaleinfostruct *pthreadlocinfo;
typedef struct threadmbcinfostruct *pthreadmbcinfo;
struct __lc_time_data;

typedef struct localeinfo_struct {
  pthreadlocinfo locinfo;
  pthreadmbcinfo mbcinfo;
} _locale_tstruct,*_locale_t;



typedef struct tagLC_ID {
  unsigned short wLanguage;
  unsigned short wCountry;
  unsigned short wCodePage;
} LC_ID,*LPLC_ID;




typedef struct threadlocaleinfostruct {





  int refcount;
  unsigned int lc_codepage;
  unsigned int lc_collate_cp;
  unsigned long lc_handle[6];
  LC_ID lc_id[6];
  struct {
    char *locale;
    wchar_t *wlocale;
    int *refcount;
    int *wrefcount;
  } lc_category[6];
  int lc_clike;
  int mb_cur_max;
  int *lconv_intl_refcount;
  int *lconv_num_refcount;
  int *lconv_mon_refcount;
  struct lconv *lconv;
  int *ctype1_refcount;
  unsigned short *ctype1;
  const unsigned short *pctype;
  const unsigned char *pclmap;
  const unsigned char *pcumap;
  struct __lc_time_data *lc_time_curr;

} threadlocinfo;
# 506 "/usr/x86_64-w64-mingw32/include/corecrt.h" 3
#pragma pack(pop)
# 11 "/usr/x86_64-w64-mingw32/include/crtdefs.h" 2 3
# 10 "/usr/x86_64-w64-mingw32/include/string.h" 2 3
# 45 "/usr/x86_64-w64-mingw32/include/string.h" 3
  __attribute__ ((__dllimport__)) void *__cdecl _memccpy(void *_Dst,const void *_Src,int _Val,size_t _MaxCount);
                void *__cdecl memchr(const void *_Buf ,int _Val,size_t _MaxCount);
  __attribute__ ((__dllimport__)) int __cdecl _memicmp(const void *_Buf1,const void *_Buf2,size_t _Size);
  __attribute__ ((__dllimport__)) int __cdecl _memicmp_l(const void *_Buf1,const void *_Buf2,size_t _Size,_locale_t _Locale);
  int __cdecl memcmp(const void *_Buf1,const void *_Buf2,size_t _Size);
  void * __cdecl memcpy(void * __restrict__ _Dst,const void * __restrict__ _Src,size_t _Size) ;
  __declspec(dllimport) errno_t __cdecl memcpy_s (void *_dest,size_t _numberOfElements,const void *_src,size_t _count);
  void * __cdecl mempcpy (void *_Dst, const void *_Src, size_t _Size);
  void * __cdecl memset(void *_Dst,int _Val,size_t _Size);

  void * __cdecl memccpy(void *_Dst,const void *_Src,int _Val,size_t _Size) ;
  int __cdecl memicmp(const void *_Buf1,const void *_Buf2,size_t _Size) ;


  char * __cdecl _strset(char *_Str,int _Val) ;
  char * __cdecl _strset_l(char *_Str,int _Val,_locale_t _Locale) ;
  char * __cdecl strcpy(char * __restrict__ _Dest,const char * __restrict__ _Source);
  char * __cdecl strcat(char * __restrict__ _Dest,const char * __restrict__ _Source);
  int __cdecl strcmp(const char *_Str1,const char *_Str2);
  size_t __cdecl strlen(const char *_Str);
  size_t __cdecl strnlen(const char *_Str,size_t _MaxCount);
  void *__cdecl memmove(void *_Dst,const void *_Src,size_t _Size) ;
  __attribute__ ((__dllimport__)) char *__cdecl _strdup(const char *_Src);
                char *__cdecl strchr(const char *_Str,int _Val);
  __attribute__ ((__dllimport__)) int __cdecl _stricmp(const char *_Str1,const char *_Str2);
  __attribute__ ((__dllimport__)) int __cdecl _strcmpi(const char *_Str1,const char *_Str2);
  __attribute__ ((__dllimport__)) int __cdecl _stricmp_l(const char *_Str1,const char *_Str2,_locale_t _Locale);
  int __cdecl strcoll(const char *_Str1,const char *_Str2);
  __attribute__ ((__dllimport__)) int __cdecl _strcoll_l(const char *_Str1,const char *_Str2,_locale_t _Locale);
  __attribute__ ((__dllimport__)) int __cdecl _stricoll(const char *_Str1,const char *_Str2);
  __attribute__ ((__dllimport__)) int __cdecl _stricoll_l(const char *_Str1,const char *_Str2,_locale_t _Locale);
  __attribute__ ((__dllimport__)) int __cdecl _strncoll (const char *_Str1,const char *_Str2,size_t _MaxCount);
  __attribute__ ((__dllimport__)) int __cdecl _strncoll_l(const char *_Str1,const char *_Str2,size_t _MaxCount,_locale_t _Locale);
  __attribute__ ((__dllimport__)) int __cdecl _strnicoll (const char *_Str1,const char *_Str2,size_t _MaxCount);
  __attribute__ ((__dllimport__)) int __cdecl _strnicoll_l(const char *_Str1,const char *_Str2,size_t _MaxCount,_locale_t _Locale);
  size_t __cdecl strcspn(const char *_Str,const char *_Control);
  __attribute__ ((__dllimport__)) char *__cdecl _strerror(const char *_ErrMsg) ;
  char *__cdecl strerror(int) ;
  __attribute__ ((__dllimport__)) char *__cdecl _strlwr(char *_String) ;
  char *strlwr_l(char *_String,_locale_t _Locale) ;
  char *__cdecl strncat(char * __restrict__ _Dest,const char * __restrict__ _Source,size_t _Count) ;
  int __cdecl strncmp(const char *_Str1,const char *_Str2,size_t _MaxCount);
  __attribute__ ((__dllimport__)) int __cdecl _strnicmp(const char *_Str1,const char *_Str2,size_t _MaxCount);
  __attribute__ ((__dllimport__)) int __cdecl _strnicmp_l(const char *_Str1,const char *_Str2,size_t _MaxCount,_locale_t _Locale);
  char *strncpy(char * __restrict__ _Dest,const char * __restrict__ _Source,size_t _Count) ;
  __attribute__ ((__dllimport__)) char *__cdecl _strnset(char *_Str,int _Val,size_t _MaxCount) ;
  __attribute__ ((__dllimport__)) char *__cdecl _strnset_l(char *str,int c,size_t count,_locale_t _Locale) ;
                char *__cdecl strpbrk(const char *_Str,const char *_Control);
                char *__cdecl strrchr(const char *_Str,int _Ch);
  __attribute__ ((__dllimport__)) char *__cdecl _strrev(char *_Str);
  size_t __cdecl strspn(const char *_Str,const char *_Control);
                char *__cdecl strstr(const char *_Str,const char *_SubStr);
  char *__cdecl strtok(char * __restrict__ _Str,const char * __restrict__ _Delim) ;


  char *strtok_r(char * __restrict__ _Str, const char * __restrict__ _Delim, char ** __restrict__ __last);

  __attribute__ ((__dllimport__)) char *__cdecl _strupr(char *_String) ;
  __attribute__ ((__dllimport__)) char *_strupr_l(char *_String,_locale_t _Locale) ;
  size_t __cdecl strxfrm(char * __restrict__ _Dst,const char * __restrict__ _Src,size_t _MaxCount);
  __attribute__ ((__dllimport__)) size_t __cdecl _strxfrm_l(char * __restrict__ _Dst,const char * __restrict__ _Src,size_t _MaxCount,_locale_t _Locale);


  char *__cdecl strdup(const char *_Src) ;
  int __cdecl strcmpi(const char *_Str1,const char *_Str2) ;
  int __cdecl stricmp(const char *_Str1,const char *_Str2) ;
  char *__cdecl strlwr(char *_Str) ;
  int __cdecl strnicmp(const char *_Str1,const char *_Str,size_t _MaxCount) ;
  int __cdecl strncasecmp (const char *, const char *, size_t);
  int __cdecl strcasecmp (const char *, const char *);







  char *__cdecl strnset(char *_Str,int _Val,size_t _MaxCount) ;
  char *__cdecl strrev(char *_Str) ;
  char *__cdecl strset(char *_Str,int _Val) ;
  char *__cdecl strupr(char *_Str) ;





  __attribute__ ((__dllimport__)) wchar_t *__cdecl _wcsdup(const wchar_t *_Str);
  wchar_t *__cdecl wcscat(wchar_t * __restrict__ _Dest,const wchar_t * __restrict__ _Source) ;
                wchar_t *__cdecl wcschr(const wchar_t *_Str,wchar_t _Ch);
  int __cdecl wcscmp(const wchar_t *_Str1,const wchar_t *_Str2);
  wchar_t *__cdecl wcscpy(wchar_t * __restrict__ _Dest,const wchar_t * __restrict__ _Source) ;
  size_t __cdecl wcscspn(const wchar_t *_Str,const wchar_t *_Control);
  size_t __cdecl wcslen(const wchar_t *_Str);
  size_t __cdecl wcsnlen(const wchar_t *_Src,size_t _MaxCount);
  wchar_t *wcsncat(wchar_t * __restrict__ _Dest,const wchar_t * __restrict__ _Source,size_t _Count) ;
  int __cdecl wcsncmp(const wchar_t *_Str1,const wchar_t *_Str2,size_t _MaxCount);
  wchar_t *wcsncpy(wchar_t * __restrict__ _Dest,const wchar_t * __restrict__ _Source,size_t _Count) ;
  wchar_t *__cdecl _wcsncpy_l(wchar_t * __restrict__ _Dest,const wchar_t * __restrict__ _Source,size_t _Count,_locale_t _Locale) ;
                wchar_t *__cdecl wcspbrk(const wchar_t *_Str,const wchar_t *_Control);
                wchar_t *__cdecl wcsrchr(const wchar_t *_Str,wchar_t _Ch);
  size_t __cdecl wcsspn(const wchar_t *_Str,const wchar_t *_Control);
                wchar_t *__cdecl wcsstr(const wchar_t *_Str,const wchar_t *_SubStr);
  wchar_t *__cdecl wcstok(wchar_t * __restrict__ _Str,const wchar_t * __restrict__ _Delim) ;
  __attribute__ ((__dllimport__)) wchar_t *__cdecl _wcserror(int _ErrNum) ;
  __attribute__ ((__dllimport__)) wchar_t *__cdecl __wcserror(const wchar_t *_Str) ;
  __attribute__ ((__dllimport__)) int __cdecl _wcsicmp(const wchar_t *_Str1,const wchar_t *_Str2);
  __attribute__ ((__dllimport__)) int __cdecl _wcsicmp_l(const wchar_t *_Str1,const wchar_t *_Str2,_locale_t _Locale);
  __attribute__ ((__dllimport__)) int __cdecl _wcsnicmp(const wchar_t *_Str1,const wchar_t *_Str2,size_t _MaxCount);
  __attribute__ ((__dllimport__)) int __cdecl _wcsnicmp_l(const wchar_t *_Str1,const wchar_t *_Str2,size_t _MaxCount,_locale_t _Locale);
  __attribute__ ((__dllimport__)) wchar_t *__cdecl _wcsnset(wchar_t *_Str,wchar_t _Val,size_t _MaxCount) ;
  __attribute__ ((__dllimport__)) wchar_t *__cdecl _wcsrev(wchar_t *_Str);
  __attribute__ ((__dllimport__)) wchar_t *__cdecl _wcsset(wchar_t *_Str,wchar_t _Val) ;
  __attribute__ ((__dllimport__)) wchar_t *__cdecl _wcslwr(wchar_t *_String) ;
  __attribute__ ((__dllimport__)) wchar_t *_wcslwr_l(wchar_t *_String,_locale_t _Locale) ;
  __attribute__ ((__dllimport__)) wchar_t *__cdecl _wcsupr(wchar_t *_String) ;
  __attribute__ ((__dllimport__)) wchar_t *_wcsupr_l(wchar_t *_String,_locale_t _Locale) ;
  size_t __cdecl wcsxfrm(wchar_t * __restrict__ _Dst,const wchar_t * __restrict__ _Src,size_t _MaxCount);
  __attribute__ ((__dllimport__)) size_t __cdecl _wcsxfrm_l(wchar_t * __restrict__ _Dst,const wchar_t * __restrict__ _Src,size_t _MaxCount,_locale_t _Locale);
  int __cdecl wcscoll(const wchar_t *_Str1,const wchar_t *_Str2);
  __attribute__ ((__dllimport__)) int __cdecl _wcscoll_l(const wchar_t *_Str1,const wchar_t *_Str2,_locale_t _Locale);
  __attribute__ ((__dllimport__)) int __cdecl _wcsicoll(const wchar_t *_Str1,const wchar_t *_Str2);
  __attribute__ ((__dllimport__)) int __cdecl _wcsicoll_l(const wchar_t *_Str1,const wchar_t *_Str2,_locale_t _Locale);
  __attribute__ ((__dllimport__)) int __cdecl _wcsncoll(const wchar_t *_Str1,const wchar_t *_Str2,size_t _MaxCount);
  __attribute__ ((__dllimport__)) int __cdecl _wcsncoll_l(const wchar_t *_Str1,const wchar_t *_Str2,size_t _MaxCount,_locale_t _Locale);
  __attribute__ ((__dllimport__)) int __cdecl _wcsnicoll(const wchar_t *_Str1,const wchar_t *_Str2,size_t _MaxCount);
  __attribute__ ((__dllimport__)) int __cdecl _wcsnicoll_l(const wchar_t *_Str1,const wchar_t *_Str2,size_t _MaxCount,_locale_t _Locale);


  wchar_t *__cdecl wcsdup(const wchar_t *_Str) ;

  int __cdecl wcsicmp(const wchar_t *_Str1,const wchar_t *_Str2) ;
  int __cdecl wcsnicmp(const wchar_t *_Str1,const wchar_t *_Str2,size_t _MaxCount) ;
  wchar_t *__cdecl wcsnset(wchar_t *_Str,wchar_t _Val,size_t _MaxCount) ;
  wchar_t *__cdecl wcsrev(wchar_t *_Str) ;
  wchar_t *__cdecl wcsset(wchar_t *_Str,wchar_t _Val) ;
  wchar_t *__cdecl wcslwr(wchar_t *_Str) ;
  wchar_t *__cdecl wcsupr(wchar_t *_Str) ;
  int __cdecl wcsicoll(const wchar_t *_Str1,const wchar_t *_Str2) ;







# 1 "/usr/x86_64-w64-mingw32/include/sec_api/string_s.h" 1 3








# 1 "/usr/x86_64-w64-mingw32/include/string.h" 1 3
# 10 "/usr/x86_64-w64-mingw32/include/sec_api/string_s.h" 2 3
# 24 "/usr/x86_64-w64-mingw32/include/sec_api/string_s.h" 3
  __attribute__ ((__dllimport__)) errno_t __cdecl _strset_s(char *_Dst,size_t _DstSize,int _Value);
  __attribute__ ((__dllimport__)) errno_t __cdecl _strerror_s(char *_Buf,size_t _SizeInBytes,const char *_ErrMsg);
  __declspec(dllimport) errno_t __cdecl strerror_s(char *_Buf,size_t _SizeInBytes,int _ErrNum);
  __attribute__ ((__dllimport__)) errno_t __cdecl _strlwr_s(char *_Str,size_t _Size);
  __attribute__ ((__dllimport__)) errno_t __cdecl _strlwr_s_l(char *_Str,size_t _Size,_locale_t _Locale);
  __attribute__ ((__dllimport__)) errno_t __cdecl _strnset_s(char *_Str,size_t _Size,int _Val,size_t _MaxCount);
  __attribute__ ((__dllimport__)) errno_t __cdecl _strupr_s(char *_Str,size_t _Size);
  __attribute__ ((__dllimport__)) errno_t __cdecl _strupr_s_l(char *_Str,size_t _Size,_locale_t _Locale);

  __attribute__ ((__dllimport__)) errno_t __cdecl strncat_s(char *_Dst,size_t _DstSizeInChars,const char *_Src,size_t _MaxCount);
  __attribute__ ((__dllimport__)) errno_t __cdecl _strncat_s_l(char *_Dst,size_t _DstSizeInChars,const char *_Src,size_t _MaxCount,_locale_t _Locale);
  __attribute__ ((__dllimport__)) errno_t __cdecl strcpy_s(char *_Dst, rsize_t _SizeInBytes, const char *_Src);

  __attribute__ ((__dllimport__)) errno_t __cdecl strncpy_s(char *_Dst, size_t _DstSizeInChars, const char *_Src, size_t _MaxCount);

  __attribute__ ((__dllimport__)) errno_t __cdecl _strncpy_s_l(char *_Dst, size_t _DstSizeInChars, const char *_Src, size_t _MaxCount, _locale_t _Locale);
                                                                                                                                         ;
  __attribute__ ((__dllimport__)) char *__cdecl strtok_s(char *_Str,const char *_Delim,char **_Context);
  __attribute__ ((__dllimport__)) char *__cdecl _strtok_s_l(char *_Str,const char *_Delim,char **_Context,_locale_t _Locale);
  __attribute__ ((__dllimport__)) errno_t __cdecl strcat_s(char *_Dst, rsize_t _SizeInBytes, const char * _Src);


  __declspec(dllimport) errno_t __cdecl memmove_s(void *_dest,size_t _numberOfElements,const void *_src,size_t _count);


  __attribute__ ((__dllimport__)) wchar_t *__cdecl wcstok_s(wchar_t *_Str,const wchar_t *_Delim,wchar_t **_Context);
  __attribute__ ((__dllimport__)) errno_t __cdecl _wcserror_s(wchar_t *_Buf,size_t _SizeInWords,int _ErrNum);
  __attribute__ ((__dllimport__)) errno_t __cdecl __wcserror_s(wchar_t *_Buffer,size_t _SizeInWords,const wchar_t *_ErrMsg);
  __attribute__ ((__dllimport__)) errno_t __cdecl _wcsnset_s(wchar_t *_Dst,size_t _DstSizeInWords,wchar_t _Val,size_t _MaxCount);
  __attribute__ ((__dllimport__)) errno_t __cdecl _wcsset_s(wchar_t *_Str,size_t _SizeInWords,wchar_t _Val);
  __attribute__ ((__dllimport__)) errno_t __cdecl _wcslwr_s(wchar_t *_Str,size_t _SizeInWords);

  __attribute__ ((__dllimport__)) errno_t __cdecl _wcslwr_s_l(wchar_t *_Str,size_t _SizeInWords,_locale_t _Locale);

  __attribute__ ((__dllimport__)) errno_t __cdecl _wcsupr_s(wchar_t *_Str,size_t _Size);

  __attribute__ ((__dllimport__)) errno_t __cdecl _wcsupr_s_l(wchar_t *_Str,size_t _Size,_locale_t _Locale);


  __attribute__ ((__dllimport__)) errno_t __cdecl wcscpy_s(wchar_t *_Dst, rsize_t _SizeInWords, const wchar_t *_Src);

  __attribute__ ((__dllimport__)) errno_t __cdecl wcscat_s(wchar_t * _Dst, rsize_t _SizeInWords, const wchar_t *_Src);


  __attribute__ ((__dllimport__)) errno_t __cdecl wcsncat_s(wchar_t *_Dst,size_t _DstSizeInChars,const wchar_t *_Src,size_t _MaxCount);
  __attribute__ ((__dllimport__)) errno_t __cdecl _wcsncat_s_l(wchar_t *_Dst,size_t _DstSizeInChars,const wchar_t *_Src,size_t _MaxCount,_locale_t _Locale);
  __attribute__ ((__dllimport__)) errno_t __cdecl wcsncpy_s(wchar_t *_Dst, size_t _DstSizeInChars, const wchar_t *_Src, size_t _MaxCount);
                                                                                                                        ;
  __attribute__ ((__dllimport__)) errno_t __cdecl _wcsncpy_s_l(wchar_t *_Dst, size_t _DstSizeInChars, const wchar_t *_Src, size_t _MaxCount, _locale_t _Locale);
                                                                                                                                               ;
  __attribute__ ((__dllimport__)) wchar_t *__cdecl _wcstok_s_l(wchar_t *_Str,const wchar_t *_Delim,wchar_t **_Context,_locale_t _Locale);
  __attribute__ ((__dllimport__)) errno_t __cdecl _wcsset_s_l(wchar_t *_Str,size_t _SizeInChars,unsigned int _Val,_locale_t _Locale);
  __attribute__ ((__dllimport__)) errno_t __cdecl _wcsnset_s_l(wchar_t *_Str,size_t _SizeInChars,unsigned int _Val, size_t _Count,_locale_t _Locale);

  extern __inline__ __attribute__((__always_inline__,__gnu_inline__)) size_t __cdecl wcsnlen_s(const wchar_t * _src, size_t _count) {
    return _src ? wcsnlen(_src, _count) : 0;
  }
# 191 "/usr/x86_64-w64-mingw32/include/string.h" 2 3
# 4 "/tmp/bt3/src/battle/btl_tech_b.c" 2
# 1 "port/include/mod_damage_safe.h" 1




static int MD_Clamp(long long v){return v>2147483647LL?2147483647:v<(-2147483647LL-1)?(-2147483647-1):(int)v;}
static int MD_Add(int a,int b){return MD_Clamp((long long)a+b);}
static int MD_MulDiv(int a,int b,int divisor){return divisor?MD_Clamp((long long)a*b/divisor):0;}
static int MD_FromDouble(double v){if(v!=v)return 0;return v>=0x1fffffffc00000p-22?2147483647:v<=(-0x10000000000000p-21)?(-2147483647-1):(int)v;}
static int MD_FloatScale(int value,float scale){float product=value*scale;return MD_FromDouble((double)product);}
static int MD_Round10(int value){int rem;if(value<10)return value;rem=value%10;return rem?MD_Add(value-rem,10):value;}
static int MD_ComboTimer(int damage){int v;if(damage>=20000)return 90;v=(int)(damage*0xf00000p-19f*0xd1b717p-37f)+30;return v>90?90:v;}
# 5 "/tmp/bt3/src/battle/btl_tech_b.c" 2
# 1 "port/include/mod_melee_profiles.h" 1



static const int sMdKeys[]={227,416,424,432,433,456,472,473,480,481,482,483,610,931,1176,1177,1178,1179,1192,1312,1328,1376,1552,1608,1609,1610,1611,1744,1752,1760,1768,1776,1784,1800,1808,1832,1840,1880,1904,1912,1928,1992,2352};
static const unsigned int sMdProfiles[][163]={
{2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,0,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647},
{1813287,1678574,1678574,1678574,1678574,1644922,5000000,5000000,2741882,2741882,2741882,2741882,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,0,1663767,1663767,1663767,1663767,1663767,1663767,1663767,1663767,1663767,1663767,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535},
{911105,911105,911105,909605,909605,909605,2250000,2250000,1234001,1234001,1234001,1234001,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,0,748789,748789,748789,748789,748789,748789,748789,748789,748789,748789,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908,1418908},
{14506296,14506296,14506296,13428595,13428595,13159377,40000000,40000000,21935056,21935056,21935056,21935056,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,0,13310139,13310139,13310139,13310139,13310139,13310139,13310139,13310139,13310139,13310139,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278},
{14506296,14506296,14506296,13428595,13428595,13159377,40000000,40000000,21935056,21935056,21935056,21935056,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,0,13310139,13310139,13310139,13310139,13310139,13310139,13310139,13310139,13310139,13310139,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278},
{67140,66377,66377,66377,66377,65919,100000,100000,100000,100000,100000,100000,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,0,60301,60301,60301,60301,60301,60301,60301,60301,60301,60301,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847},
{29012591,29012591,29012591,26857190,26857190,26318754,80000000,80000000,43870113,43870113,43870113,43870113,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,0,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557},
{29012591,29012591,29012591,26176276,26176276,26176276,80000000,80000000,43870113,43870113,43870113,43870113,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,0,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557},
{1813287,1813287,1813287,1678574,1678574,1644922,5000000,5000000,2741882,2741882,2741882,2741882,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,0,1663767,1663767,1663767,1663767,1663767,1663767,1663767,1663767,1663767,1663767,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535},
{1813287,1813287,1813287,1678574,1678574,1644922,5000000,5000000,2741882,2741882,2741882,2741882,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,0,1663767,1663767,1663767,1663767,1663767,1663767,1663767,1663767,1663767,1663767,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535},
{1813287,1813287,1813287,1678574,1678574,1644922,5000000,5000000,2741882,2741882,2741882,2741882,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,0,1663767,1663767,1663767,1663767,1663767,1663767,1663767,1663767,1663767,1663767,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535},
{1813287,1813287,1813287,1678574,1678574,1644922,5000000,5000000,2741882,2741882,2741882,2741882,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,0,1663767,1663767,1663767,1663767,1663767,1663767,1663767,1663767,1663767,1663767,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535},
{66529,66529,66529,66377,66377,66377,100000,100000,100000,100000,100000,100000,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,0,60301,60301,60301,60301,60301,60301,60301,60301,60301,60301,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847},
{9842,9842,9842,9842,9842,9842,30000,30000,15540,15540,15540,15540,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,0,9430,9430,9430,9430,9430,9430,9430,9430,9430,9430,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860},
{52491,52491,52491,52491,52491,51270,80000,80000,80000,80000,80000,80000,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,0,48240,48240,48240,48240,48240,48240,48240,48240,48240,48240,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077},
{52491,52491,52491,52491,52491,51270,80000,80000,80000,80000,80000,80000,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,0,48240,48240,48240,48240,48240,48240,48240,48240,48240,48240,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077},
{52491,52491,52491,52491,52491,51270,80000,80000,80000,80000,80000,80000,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,0,48240,48240,48240,48240,48240,48240,48240,48240,48240,48240,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077,19077},
{65614,65614,65614,65614,65614,64088,100000,100000,100000,100000,100000,100000,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,0,60301,60301,60301,60301,60301,60301,60301,60301,60301,60301,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847},
{13672084,13672084,13672084,13672084,13672084,13641566,40000000,40000000,20720531,20720531,20720531,20720531,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,0,12573434,12573434,12573434,12573434,12573434,12573434,12573434,12573434,12573434,12573434,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868,25146868},
{2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,0,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647,2147483647},
{3626574,3626574,3626574,3357149,3357149,3289844,10000000,10000000,5483764,5483764,5483764,5483764,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,0,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,3327535,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070,6655070},
{6527833,6527833,6527833,6042868,6042868,5921720,18000000,18000000,9870775,9870775,9870775,9870775,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,0,5989563,5989563,5989563,5989563,5989563,5989563,5989563,5989563,5989563,5989563,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125,11979125},
{66529,66529,66529,66377,66377,66377,100000,100000,100000,100000,100000,100000,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,0,60301,60301,60301,60301,60301,60301,60301,60301,60301,60301,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847,23847},
{20628,20628,20628,20600,20600,20333,50000,50000,32376,32376,32376,32376,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,0,19646,19646,19646,19646,19646,19646,19646,19646,19646,19646,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292},
{20628,20628,20628,20600,20600,20333,50000,50000,32376,32376,32376,32376,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,0,19646,19646,19646,19646,19646,19646,19646,19646,19646,19646,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292},
{20628,20628,20628,20600,20600,20333,50000,50000,32376,32376,32376,32376,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,0,19646,19646,19646,19646,19646,19646,19646,19646,19646,19646,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292},
{20628,20628,20628,20600,20600,20333,50000,50000,32376,32376,32376,32376,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,0,19646,19646,19646,19646,19646,19646,19646,19646,19646,19646,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292,39292},
{16077,16077,16077,16077,16077,16077,48000,48000,24865,24865,24865,24865,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,0,15088,15088,15088,15088,15088,15088,15088,15088,15088,15088,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176,30176},
{43519,41501,41501,41252,41252,41252,120000,120000,65805,65805,65805,65805,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,0,39930,39930,39930,39930,39930,39930,39930,39930,39930,39930,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861,79861},
{362657,362657,362657,327203,327203,327203,1000000,1000000,548376,548376,548376,548376,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,0,332753,332753,332753,332753,332753,332753,332753,332753,332753,332753,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507},
{725315,725315,725315,654407,654407,654407,2000000,2000000,1096753,1096753,1096753,1096753,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,0,665507,665507,665507,665507,665507,665507,665507,665507,665507,665507,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014,1331014},
{2901259,2901259,2901259,2617628,2617628,2617628,8000000,8000000,4387011,4387011,4387011,4387011,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,0,2662028,2662028,2662028,2662028,2662028,2662028,2662028,2662028,2662028,2662028,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056,5324056},
{29012591,29012591,29012591,26176276,26176276,26176276,80000000,80000000,43870113,43870113,43870113,43870113,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,0,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,26620278,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557,53240557},
{1051706,1051706,1051706,973573,973573,954055,2900000,2900000,1590292,1590292,1590292,1590292,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,0,964985,964985,964985,964985,964985,964985,964985,964985,964985,964985,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970},
{2103413,2103413,2103413,1947146,1947146,1908110,5800000,5800000,3180583,3180583,3180583,3180583,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,0,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940},
{8413651,8413651,8413651,7788585,7788585,7632439,23200000,23200000,12722333,12722333,12722333,12722333,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,0,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761},
{84136514,84136514,84136514,77885852,77885852,76324387,232000000,232000000,127223327,127223327,127223327,127223327,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,0,77198807,77198807,77198807,77198807,77198807,77198807,77198807,77198807,77198807,77198807,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614},
{2103413,2103413,2103413,1947146,1947146,1908110,5800000,5800000,3180583,3180583,3180583,3180583,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,0,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,1929970,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940},
{4206826,4206826,4206826,3894293,3894293,3816219,11600000,11600000,6361166,6361166,6361166,6361166,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,0,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,3859940,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881,7719881},
{16827303,16827303,16827303,15577170,15577170,15264877,46400000,46400000,25444665,25444665,25444665,25444665,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,0,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,15439761,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523,30879523},
{168273028,168273028,168273028,155771703,155771703,152648774,464000000,464000000,254446653,254446653,254446653,254446653,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,0,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,154397614,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229,308795229},
{1631958,1631958,1631958,1510717,1510717,1480430,4500000,4500000,2467694,2467694,2467694,2467694,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,0,1497391,1497391,1497391,1497391,1497391,1497391,1497391,1497391,1497391,1497391,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781,2994781},
{9842,9842,9842,9842,9842,9842,30000,30000,15540,15540,15540,15540,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,0,9430,9430,9430,9430,9430,9430,9430,9430,9430,9430,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860,18860},
};
static const int sMdPeaks[]={2147483647,5000000,2250000,40000000,40000000,100000,80000000,80000000,5000000,5000000,5000000,5000000,100000,30000,80000,80000,80000,100000,40000000,2147483647,10000000,18000000,100000,50000,50000,50000,50000,48000,120000,1000000,2000000,8000000,80000000,2900000,5800000,23200000,232000000,5800000,11600000,46400000,464000000,4500000,30000};
static const int sMdOldPeaks[]={65535,48288,28486,65535,65535,65535,65535,65535,65535,65535,65535,65535,65535,65535,65535,65535,65535,65535,65535,65535,48288,48288,65535,65535,65535,65535,65535,65535,65535,65535,65535,65535,65535,65535,48288,48288,65535,65535,48288,65535,65535,48288,65535};
static const float sMdDefence[]={0x8637bdp-43f,0xc24a53p-31f,0x90d0c2p-30f,0x89624ep-32f,0x89624ep-32f,0xabbae2p-28f,0xc24a53p-33f,0xc24a53p-33f,0xc24a53p-31f,0xc24a53p-31f,0xc24a53p-31f,0xc24a53p-31f,0xabbae2p-28f,0x9cc470p-27f,0xc00000p-28f,0xc00000p-28f,0xc00000p-28f,0xabbae2p-28f,0x89624ep-32f,0x8637bdp-43f,0x89624ep-31f,0xccccccp-32f,0xabbae2p-28f,0xf2dce8p-28f,0xf2dce8p-28f,0xf2dce8p-28f,0xf2dce8p-28f,0xf7def5p-28f,0x9cc470p-28f,0xd93923p-30f,0x999999p-30f,0x999999p-31f,0xc24a53p-33f,0xff1d9fp-31f,0xb464e0p-31f,0xb464e0p-32f,0xe42eb3p-34f,0xb464e0p-31f,0xff1d9fp-32f,0xff1d9fp-33f,0xa1596ep-34f,0xccccccp-31f,0x9cc470p-27f};
static int MD_MultiverseDonor(int id){
 switch(id){

  case 452:case 453:case 455:case 458:case 459:case 462:case 475:case 476:case 487:
  case 490:case 500:case 501:case 505:case 507:case 508:case 511:case 513:case 514:case 515:
  case 517:case 519:case 520:return 294;
  case 454:case 460:case 478:case 502:case 509:case 518:return 218;
  case 464:case 477:case 488:case 496:case 512:return 57;
  case 456:case 461:case 521:case 522:return 219;
  case 479:return 221;
  case 480:return 249;
  case 481:return 52;
  case 471:return 222;
  case 472:return 172;
  case 473:return 59;

  case 330:case 336:case 337:case 352:case 359:case 368:
  case 435:case 436:case 441:case 442:case 444:case 446:return 294;
  case 354:case 397:case 434:case 437:return 218;
  case 351:case 367:case 379:case 400:case 418:case 423:case 426:case 438:case 443:return 57;
  case 369:case 439:case 445:return 219;
  case 385:return 220;
  case 447:case 449:return 221;
  case 346:case 364:case 365:case 372:case 407:case 419:return 52;
  case 331:case 347:case 355:case 360:case 363:case 366:case 374:case 381:
  case 410:case 420:case 424:case 431:case 432:case 448:case 450:return 172;
  case 332:case 342:case 371:case 377:case 378:case 386:case 388:case 389:
  case 390:case 402:case 411:case 415:case 417:case 421:case 422:case 427:case 433:return 59;
  case 358:case 382:case 391:case 425:return 230;
  case 344:case 348:case 349:case 350:case 357:case 370:case 373:case 380:
  case 394:case 401:case 403:case 405:case 406:case 413:case 428:return 241;
  case 343:case 384:case 387:case 395:case 398:case 399:case 404:case 414:
  case 416:case 429:case 430:return 164;

  case 526:case 528:case 529:case 535:case 536:return 294;
  case 524:case 525:case 546:return 218;
  case 530:case 531:case 533:case 537:case 538:return 57;
  case 539:case 540:case 541:return 219;
  case 542:case 543:case 545:case 549:case 551:case 552:case 553:return 52;
  case 523:case 527:case 547:case 548:return 172;
  case 532:case 534:case 544:case 550:case 554:case 555:case 556:return 59;

  case 599:case 609:return 241;
  case 600:case 601:return 164;
  case 602:case 603:case 607:case 610:return 52;
  case 604:case 608:return 219;
  case 605:case 612:case 618:return 294;
  case 606:case 615:case 616:case 619:return 57;
  case 611:case 613:return 59;
  case 614:return 230;
  case 617:return 172;
  default:return -1;
 }
}
static float md_powf_ll(long long power){
 union{unsigned bits;float value;}n;unsigned long long v;unsigned mantissa;int exponent=0;
 if(power<=0)return 0x0p0f;v=(unsigned long long)power;
 while(v>1){v>>=1;exponent++;}
 mantissa=exponent>23?(unsigned)((unsigned long long)power>>(exponent-23)):(unsigned)power<<(23-exponent);
 n.bits=((unsigned)(127+exponent)<<23)|(mantissa&0x7fffffu);return n.value;
}
static float md_scale_factor(int id,unsigned int costume){
 extern long long Port_CharaPowerValue(int,int);
 extern float Port_powf(float,float);
 long long pw=Port_CharaPowerValue(id,(int)costume);
 if(pw<=0)return (-0x800000p-23f);
 float pM=md_powf_ll(pw)/0xf42400p-4f;
 if(pM<0x83126ep-33f)pM=0x83126ep-33f;
 return Port_powf(pM,0xd70a3dp-25f);
}
static float md_eq_curve(float f){
 extern float Port_logf(float);
 return 0x999999p-23f+0x8cccccp-23f*Port_logf(0x800000p-23f+f);
}
static int MD_ProfileIndex(int id,unsigned int costume){int lo=0,hi=(int)(sizeof(sMdKeys)/sizeof(sMdKeys[0])),mid,key;if(id>=330&&id<=417){int orig=id-330+165,k=orig*8+(int)costume,l=0,h=hi,m;while(l<h){m=l+(h-l)/2;if(sMdKeys[m]<k)l=m+1;else h=m;}if(l<hi&&sMdKeys[l]==k)return l;}{int md=MD_MultiverseDonor(id);if(md>=0){id=md;costume=0;}}if(id<0||id>=295||costume>7)return -1;key=id*8+(int)costume;while(lo<hi){mid=lo+(hi-lo)/2;if(sMdKeys[mid]<key)lo=mid+1;else hi=mid;}return lo<(int)(sizeof(sMdKeys)/sizeof(sMdKeys[0]))&&sMdKeys[lo]==key?lo:-1;}
static int MD_Offense(int id,unsigned int costume,int value){
 if(value<=0)return value;
 {
  float f=md_scale_factor(id,costume);
  if(f>0x0p0f){double scaled=(double)value*(double)f*0x13333333333333p-51;return scaled>=0x1fffffffc00000p-22?2147483647:scaled<0x10000000000000p-52?1:(int)scaled;}
 }
 int row=MD_ProfileIndex(id,costume);if(row<0)return value;if(sMdPeaks[row]==2147483647)return 2147483647;return MD_MulDiv(value,sMdPeaks[row],sMdOldPeaks[row]);
}
static float MD_Defence(int id,unsigned int costume,float original){
 {
  float f=md_scale_factor(id,costume);
  if(f>0x0p0f){float d=md_eq_curve(f)/(0x999999p-22f*f);return d<0x8637bdp-43f?0x8637bdp-43f:d>0xc00000p-20f?0xc00000p-20f:d;}
 }
 int row=MD_ProfileIndex(id,costume);return row<0?original:sMdDefence[row];
}
static unsigned int MD_Profile(int id,unsigned int costume,int attack,unsigned int original){
 int lo=0,hi=(int)(sizeof(sMdKeys)/sizeof(sMdKeys[0])),key,mid;
 (void)attack;
 if(original>0u&&md_scale_factor(id,costume)>0x0p0f){
  int scaled=MD_Offense(id,costume,original>0x7FFFFFFFu?0x7FFFFFFF:(int)original);
  return scaled>0?(unsigned int)scaled:1u;
 }
 {int md=MD_MultiverseDonor(id);if(md>=0){id=md;costume=0;}}
 if(id<0||id>=295||costume>7||attack<0||attack>=163||!original)return original;
 key=id*8+(int)costume;while(lo<hi){mid=lo+(hi-lo)/2;if(sMdKeys[mid]<key)lo=mid+1;else hi=mid;}
 return lo<(int)(sizeof(sMdKeys)/sizeof(sMdKeys[0]))&&sMdKeys[lo]==key?sMdProfiles[lo][attack]:original;
}
# 6 "/tmp/bt3/src/battle/btl_tech_b.c" 2
# 1 "port/include/mod_battle_scale.h" 1


# 1 "/usr/x86_64-w64-mingw32/include/math.h" 1 3
# 11 "/usr/x86_64-w64-mingw32/include/math.h" 3




struct _exception;

#pragma pack(push,8)
# 119 "/usr/x86_64-w64-mingw32/include/math.h" 3
  typedef union __mingw_dbl_type_t {
    double x;
    unsigned long long val;
    __extension__ struct {
      unsigned int low, high;
    } lh;
  } __mingw_dbl_type_t;

  typedef union __mingw_flt_type_t {
    float x;
    unsigned int val;
  } __mingw_flt_type_t;

  typedef union __mingw_ldbl_type_t
  {
    long double x;
    __extension__ struct {
      unsigned int low, high;
      int sign_exponent : 16;
      int res1 : 16;
      int res0 : 32;
    } lh;
  } __mingw_ldbl_type_t;




  extern double * __imp__HUGE;
# 158 "/usr/x86_64-w64-mingw32/include/math.h" 3
  struct _exception {
    int type;
    const char *name;
    double arg1;
    double arg2;
    double retval;
  };

  void __mingw_raise_matherr (int typ, const char *name, double a1, double a2,
         double rslt);
  void __mingw_setusermatherr (int (__cdecl *)(struct _exception *));
  __attribute__ ((__dllimport__)) void __setusermatherr(int (__cdecl *)(struct _exception *));



  double __cdecl sin(double _X);
  double __cdecl cos(double _X);
  double __cdecl tan(double _X);
  double __cdecl sinh(double _X);
  double __cdecl cosh(double _X);
  double __cdecl tanh(double _X);
  double __cdecl asin(double _X);
  double __cdecl acos(double _X);
  double __cdecl atan(double _X);
  double __cdecl atan2(double _Y,double _X);
  double __cdecl exp(double _X);
  double __cdecl log(double _X);
  double __cdecl log10(double _X);
  double __cdecl Port_pow(double _X,double _Y);
  double __cdecl sqrt(double _X);
  double __cdecl ceil(double _X);
  double __cdecl floor(double _X);


  extern float __cdecl Port_fabsf (float x);
  extern long double __cdecl fabsl (long double);
  extern double __cdecl fabs (double _X);
# 233 "/usr/x86_64-w64-mingw32/include/math.h" 3
  double __cdecl ldexp(double _X,int _Y);
  double __cdecl frexp(double _X,int *_Y);
  double __cdecl modf(double _X,double *_Y);
  double __cdecl fmod(double _X,double _Y);

  void __cdecl sincos (double __x, double *p_sin, double *p_cos);
  void __cdecl sincosl (long double __x, long double *p_sin, long double *p_cos);
  void __cdecl sincosf (float __x, float *p_sin, float *p_cos);



  int __cdecl abs(int _X);
  long __cdecl labs(long _X);



  double __cdecl atof(const char *_String);
  double __cdecl _atof_l(const char *_String,_locale_t _Locale);
# 260 "/usr/x86_64-w64-mingw32/include/math.h" 3
  struct _complex {
    double x;
    double y;
  };


  double __cdecl _cabs(struct _complex _ComplexA);
  double __cdecl _hypot(double _X,double _Y);
  __attribute__ ((__dllimport__)) double __cdecl _j0(double _X);
  __attribute__ ((__dllimport__)) double __cdecl _j1(double _X);
  __attribute__ ((__dllimport__)) double __cdecl _jn(int _X,double _Y);
  __attribute__ ((__dllimport__)) double __cdecl _y0(double _X);
  __attribute__ ((__dllimport__)) double __cdecl _y1(double _X);
  __attribute__ ((__dllimport__)) double __cdecl _yn(int _X,double _Y);


  __attribute__ ((__dllimport__)) int __cdecl _matherr (struct _exception *);
# 287 "/usr/x86_64-w64-mingw32/include/math.h" 3
  __attribute__ ((__dllimport__)) double __cdecl _chgsign (double _X);
  __attribute__ ((__dllimport__)) double __cdecl _copysign (double _Number,double _Sign);
  __attribute__ ((__dllimport__)) double __cdecl _logb (double);
  __attribute__ ((__dllimport__)) double __cdecl _nextafter (double, double);
  __attribute__ ((__dllimport__)) double __cdecl _scalb (double, long);
  __attribute__ ((__dllimport__)) int __cdecl _finite (double);
  __attribute__ ((__dllimport__)) int __cdecl _fpclass (double);
  __attribute__ ((__dllimport__)) int __cdecl _isnan (double);






__attribute__ ((__dllimport__)) double __cdecl j0 (double) ;
__attribute__ ((__dllimport__)) double __cdecl j1 (double) ;
__attribute__ ((__dllimport__)) double __cdecl jn (int, double) ;
__attribute__ ((__dllimport__)) double __cdecl y0 (double) ;
__attribute__ ((__dllimport__)) double __cdecl y1 (double) ;
__attribute__ ((__dllimport__)) double __cdecl yn (int, double) ;

__attribute__ ((__dllimport__)) double __cdecl chgsign (double);
# 317 "/usr/x86_64-w64-mingw32/include/math.h" 3
  __attribute__ ((__dllimport__)) int __cdecl finite (double);
  __attribute__ ((__dllimport__)) int __cdecl fpclass (double);
# 362 "/usr/x86_64-w64-mingw32/include/math.h" 3
typedef float float_t;
typedef double double_t;
# 397 "/usr/x86_64-w64-mingw32/include/math.h" 3
  extern int __cdecl __fpclassifyl (long double);
  extern int __cdecl __fpclassifyf (float);
  extern int __cdecl __fpclassify (double);
# 510 "/usr/x86_64-w64-mingw32/include/math.h" 3
  extern int __cdecl __isnan (double);
  extern int __cdecl __isnanf (float);
  extern int __cdecl __isnanl (long double);
# 597 "/usr/x86_64-w64-mingw32/include/math.h" 3
  extern int __cdecl __signbit (double);
  extern int __cdecl __signbitf (float);
  extern int __cdecl __signbitl (long double);
# 654 "/usr/x86_64-w64-mingw32/include/math.h" 3
  extern float __cdecl Port_sinf(float _X);
  extern long double __cdecl sinl(long double);

  extern float __cdecl Port_cosf(float _X);
  extern long double __cdecl cosl(long double);

  extern float __cdecl Port_tanf(float _X);
  extern long double __cdecl tanl(long double);
  extern float __cdecl Port_asinf(float _X);
  extern long double __cdecl asinl(long double);

  extern float __cdecl Port_acosf (float);
  extern long double __cdecl acosl (long double);

  extern float __cdecl Port_atanf (float);
  extern long double __cdecl atanl (long double);

  extern float __cdecl Port_atan2f (float, float);
  extern long double __cdecl atan2l (long double, long double);


  extern float __cdecl sinhf(float _X);



  extern long double __cdecl sinhl(long double);

  extern float __cdecl coshf(float _X);



  extern long double __cdecl coshl(long double);

  extern float __cdecl tanhf(float _X);



  extern long double __cdecl tanhl(long double);



  extern double __cdecl acosh (double);
  extern float __cdecl acoshf (float);
  extern long double __cdecl acoshl (long double);


  extern double __cdecl asinh (double);
  extern float __cdecl asinhf (float);
  extern long double __cdecl asinhl (long double);


  extern double __cdecl atanh (double);
  extern float __cdecl atanhf (float);
  extern long double __cdecl atanhl (long double);



  extern float __cdecl Port_expf(float _X);



  extern long double __cdecl expl(long double);


  extern double __cdecl exp2(double);
  extern float __cdecl exp2f(float);
  extern long double __cdecl exp2l(long double);



  extern double __cdecl expm1(double);
  extern float __cdecl expm1f(float);
  extern long double __cdecl expm1l(long double);


  extern float frexpf(float _X,int *_Y);



  extern long double __cdecl frexpl(long double,int *);




  extern int __cdecl ilogb (double);
  extern int __cdecl ilogbf (float);
  extern int __cdecl ilogbl (long double);


  extern float __cdecl ldexpf(float _X,int _Y);



  extern long double __cdecl ldexpl (long double, int);


  extern float __cdecl Port_logf (float);
  extern long double __cdecl logl(long double);


  extern float __cdecl log10f (float);
  extern long double __cdecl log10l(long double);


  extern double __cdecl log1p(double);
  extern float __cdecl log1pf(float);
  extern long double __cdecl log1pl(long double);


  extern double __cdecl log2 (double);
  extern float __cdecl log2f (float);
  extern long double __cdecl log2l (long double);


  extern double __cdecl logb (double);
  extern float __cdecl logbf (float);
  extern long double __cdecl logbl (long double);
# 857 "/usr/x86_64-w64-mingw32/include/math.h" 3
  extern float __cdecl modff (float, float*);
  extern long double __cdecl modfl (long double, long double*);


  extern double __cdecl scalbn (double, int);
  extern float __cdecl scalbnf (float, int);
  extern long double __cdecl scalbnl (long double, int);

  extern double __cdecl scalbln (double, long);
  extern float __cdecl scalblnf (float, long);
  extern long double __cdecl scalblnl (long double, long);



  extern double __cdecl cbrt (double);
  extern float __cdecl cbrtf (float);
  extern long double __cdecl cbrtl (long double);


  extern double __cdecl hypot (double, double) ;
  extern float __cdecl hypotf (float x, float y);



  extern long double __cdecl hypotl (long double, long double);


  extern float __cdecl Port_powf(float _X,float _Y);



  extern long double __cdecl powl (long double, long double);


  extern float __cdecl Port_sqrtf (float);
  extern long double sqrtl(long double);


  extern double __cdecl erf (double);
  extern float __cdecl erff (float);
  extern long double __cdecl erfl (long double);


  extern double __cdecl erfc (double);
  extern float __cdecl erfcf (float);
  extern long double __cdecl erfcl (long double);


  extern double __cdecl lgamma (double);
  extern float __cdecl lgammaf (float);
  extern long double __cdecl lgammal (long double);

  extern int signgam;


  extern double __cdecl tgamma (double);
  extern float __cdecl tgammaf (float);
  extern long double __cdecl tgammal (long double);


  extern float __cdecl Port_ceilf (float);
  extern long double __cdecl ceill (long double);


  extern float __cdecl Port_floorf (float);
  extern long double __cdecl floorl (long double);


  extern double __cdecl nearbyint ( double);
  extern float __cdecl nearbyintf (float);
  extern long double __cdecl nearbyintl (long double);



extern double __cdecl rint (double);
extern float __cdecl rintf (float);
extern long double __cdecl rintl (long double);


extern long __cdecl lrint (double);
extern long __cdecl lrintf (float);
extern long __cdecl lrintl (long double);

__extension__ long long __cdecl llrint (double);
__extension__ long long __cdecl llrintf (float);
__extension__ long long __cdecl llrintl (long double);
# 1024 "/usr/x86_64-w64-mingw32/include/math.h" 3
  extern double __cdecl round (double);
  extern float __cdecl roundf (float);
  extern long double __cdecl roundl (long double);


  extern long __cdecl lround (double);
  extern long __cdecl lroundf (float);
  extern long __cdecl lroundl (long double);
  __extension__ long long __cdecl llround (double);
  __extension__ long long __cdecl llroundf (float);
  __extension__ long long __cdecl llroundl (long double);



  extern double __cdecl trunc (double);
  extern float __cdecl truncf (float);
  extern long double __cdecl truncl (long double);


  extern float __cdecl Port_fmodf (float, float);
  extern long double __cdecl fmodl (long double, long double);


  extern double __cdecl remainder (double, double);
  extern float __cdecl remainderf (float, float);
  extern long double __cdecl remainderl (long double, long double);


  extern double __cdecl remquo(double, double, int *);
  extern float __cdecl remquof(float, float, int *);
  extern long double __cdecl remquol(long double, long double, int *);


  extern double __cdecl copysign (double, double);
  extern float __cdecl copysignf (float, float);
  extern long double __cdecl copysignl (long double, long double);
# 1081 "/usr/x86_64-w64-mingw32/include/math.h" 3
  extern double __cdecl nan(const char *tagp);
  extern float __cdecl nanf(const char *tagp);
  extern long double __cdecl nanl(const char *tagp);
# 1092 "/usr/x86_64-w64-mingw32/include/math.h" 3
  extern double __cdecl nextafter (double, double);
  extern float __cdecl nextafterf (float, float);
  extern long double __cdecl nextafterl (long double, long double);


  extern double __cdecl nexttoward (double, long double);
  extern float __cdecl nexttowardf (float, long double);
  extern long double __cdecl nexttowardl (long double, long double);



  extern double __cdecl fdim (double x, double y);
  extern float __cdecl fdimf (float x, float y);
  extern long double __cdecl fdiml (long double x, long double y);







  extern double __cdecl fmax (double, double);
  extern float __cdecl fmaxf (float, float);
  extern long double __cdecl fmaxl (long double, long double);


  extern double __cdecl fmin (double, double);
  extern float __cdecl fminf (float, float);
  extern long double __cdecl fminl (long double, long double);



  extern double __cdecl fma (double, double, double);
  extern float __cdecl fmaf (float, float, float);
  extern long double __cdecl fmal (long double, long double, long double);
# 1175 "/usr/x86_64-w64-mingw32/include/math.h" 3
   __attribute__ ((__dllimport__)) float __cdecl _copysignf (float _Number,float _Sign);
   __attribute__ ((__dllimport__)) float __cdecl _chgsignf (float _X);
   __attribute__ ((__dllimport__)) float __cdecl _logbf(float _X);
   __attribute__ ((__dllimport__)) float __cdecl _nextafterf(float _X,float _Y);
   __attribute__ ((__dllimport__)) int __cdecl _finitef(float _X);
   __attribute__ ((__dllimport__)) int __cdecl _isnanf(float _X);
   __attribute__ ((__dllimport__)) int __cdecl _fpclassf(float _X);



   extern long double __cdecl _chgsignl (long double);
# 1575 "/usr/x86_64-w64-mingw32/include/math.h" 3
#pragma pack(pop)
# 4 "port/include/mod_battle_scale.h" 2


static float PS_PositiveFloat(long long power){
 union {unsigned bits;float value;} n;unsigned long long v;unsigned mantissa;int exponent=0;
 if(power<=0)return 0x0p0f;v=(unsigned long long)power;
 while(v>1){v>>=1;exponent++;}
 mantissa=exponent>23?(unsigned)((unsigned long long)power>>(exponent-23)):(unsigned)power<<(23-exponent);
 n.bits=((unsigned)(127+exponent)<<23)|(mantissa&0x7fffffu);return n.value;
}

static float PS_Strength(long long power,int mode){
 float lp,z,v;if(mode==0||power<=0)return 0x800000p-23f;
 lp=Port_logf(PS_PositiveFloat(power));
 if(mode==1){

  z=(lp-0x933e57p-19f)/0x87bbcfp-20f;
  return 0x833333p-23f+0xe66666p-26f*z/Port_sqrtf(0x800000p-23f+z*z);
 }


 z=lp-Port_logf(0x9184e7p23f);v=Port_expf(z*(z<0x0p0f?0x800000p-25f:0x999999p-25f));
 return v;
}
# 7 "/tmp/bt3/src/battle/btl_tech_b.c" 2
# 29 "/tmp/bt3/src/battle/btl_tech_b.c"
extern BtlTechBRoster * __ptr32 __uptr gBtlChars;
extern s32 gBtlGameReplayActive;

extern BtlTechBObj *BtlChar_GetObj(BtlTechBChr *chr);
extern BtlTechBPose *BtlChar_GetPos(BtlTechBChr *chr);
extern BtlTechBChr *BtlChar_Get(s32 i);
extern s32 BtlChar_TestFlag(BtlTechBChr *chr, s32 flag);
extern s32 BtlChar_TestMemberUnk70(BtlTechBChr *chr);
extern s32 BtlUtil_RoundUp(s32 v, s32 unit);
extern s32 BtlMember_HasAbility(BtlTechBChr *chr, s32 n);
extern BtlTechBMember *BtlMember_GetActive(BtlTechBChr *chr);
extern BtlTechBGauge *BtlMember_GetActiveGauge(BtlTechBChr *chr);
extern s32 BtlOpp_HasAbility(BtlTechBChr *chr, s32 n);
extern f32 BtlOpp_GetUnk20F318(BtlTechBChr *chr);
extern void BtlCharSnd_PlayCommon(BtlTechBChr *chr, s32 sound);
extern s32 BtlAct_GetCurrent(BtlTechBChr *chr);
extern s32 BtlAnim_GetId(BtlTechBChr *chr);
extern f32 BtlStat_GetKiBlastDamageScale(BtlTechBChr *chr);
extern f32 BtlStat_GetSpeedScale(BtlTechBChr *chr);
extern f32 BtlStat_GetBlast2DamageScale(BtlTechBChr *chr);
extern f32 BtlStat_GetUltimateDamageScale(BtlTechBChr *chr);
extern s32 BtlParam_GetFlags(BtlTechBChr *chr);
extern s32 BtlParam_GetUnk0(BtlTechBChr *chr);
extern s32 Battle_GetStage(void);
extern s32 Battle_IsSplitScreen(void);
extern s32 BattleReplay_IsActive(void);
extern void BtlSeq_Reset(void);
extern void BtlSeq_Init(void);
extern void BtlSeq_Term(void);
extern void BtlSeq_PreUpdate(void);
extern s32 BtlSeq_Update(void);
extern void PauseMenu_Reset(void);
extern void BtlPause_Reset(void);
extern void Hud_Reset(void);
extern void Hud_Init(void);
extern void PauseMenu_Init(void);
extern void BtlPause_Init(s32 n);
extern void Hud_Term(void);
extern void PauseMenu_Term(void);
extern void BtlPause_Term(void);
extern void Hud_PreUpdate(void);

s32 BtlKiBlast_GetTypeOf(BtlTechBChr *chr, u32 kind);
s32 BtlSuper_GetShots(BtlTechBChr *chr, s32 slot);
s32 BtlSuper_GetHitsB(BtlTechBChr *chr, s32 slot);
s32 BtlSuper_GetHitsC(BtlTechBChr *chr, s32 slot);
s32 BtlSuper_GetStepCount(BtlTechBChr *chr, s32 slot);
s32 BtlSkill_GetShots(BtlTechBChr *chr, s32 slot);
s32 BtlSkill_GetHitsB(BtlTechBChr *chr, s32 slot);
s32 BtlSkill_GetHitsC(BtlTechBChr *chr, s32 slot);

# 1 "port/include/mod_story_combat.inc" 1


extern int Port_StoryActive(void),Port_StoryChapter(void),Port_StoryCastActor(int);
typedef struct StCombatAtk {u32 flags;u16 damage;u8 rest[0x2C-6];s8 armorIgnore;u8 unused;u16 damageHi;} StCombatAtk;

typedef struct StCombatData {
 int valid,chara;
 BtlTechBParam param;
 StCombatAtk atk[163];
 BtlKiBlastData ki[13];
 BtlSuperData super;
 BtlSkillData skill;
} StCombatData;



static StCombatData sStCombat[16][8];
static StCombatData *st_combat_form(int actor,int form,int create){
 int i;StCombatData*empty=0;
 for(i=0;i<8;i++){StCombatData*s=&sStCombat[actor][i];if(s->valid&&s->chara==form)return s;if(!s->valid&&!empty)empty=s;}
 if(create&&empty){empty->chara=form;return empty;}return 0;
}
extern void Port_BattleScaleReset(void);
void Port_StoryCombatReset(void){memset(sStCombat,0,sizeof(sStCombat));Port_BattleScaleReset();}
static int st_combat_raw(const StCombatAtk*r){return MD_Clamp((long long)r->damage+((long long)r->damageHi<<16));}
static void st_combat_write(StCombatAtk*r,int v){r->damage=(unsigned)v&65535;r->damageHi=(unsigned)v>>16;}
static int st_combat_scale(int v,int top,int old){return v>0&&top>0&&old>0?MD_MulDiv(v,top,old):v;}
static void st_combat_krillin(StCombatData*k,const StCombatData*g){
 int i,old=0,top=0,v;


 for(i=0;i<163;i++){
  v=st_combat_raw(&g->atk[i])/2;if(st_combat_raw(&k->atk[i])>v)st_combat_write(&k->atk[i],v);
  if(k->atk[i].armorIgnore>g->atk[i].armorIgnore)k->atk[i].armorIgnore=g->atk[i].armorIgnore;
 }
 for(i=0;i<3;i++){if(k->super.damage[i]>old)old=k->super.damage[i];if(g->super.damage[i]>top)top=g->super.damage[i];}
 top/=2;
 for(i=0;i<13;i++){k->ki[i].damage=st_combat_scale(k->ki[i].damage,top,old);k->ki[i].guardDamage=st_combat_scale(k->ki[i].guardDamage,top,old);}
 for(i=0;i<3;i++){k->super.damage[i]=st_combat_scale(k->super.damage[i],top,old);k->super.guardDamage[i]=st_combat_scale(k->super.guardDamage[i],top,old);}
 for(i=0;i<2;i++){k->skill.damage[i]=st_combat_scale(k->skill.damage[i],top,old);k->skill.guardDamage[i]=st_combat_scale(k->skill.guardDamage[i],top,old);}

 {u32 own,donor;memcpy(&own,k->param.unk0+0x10,4);memcpy(&donor,g->param.unk0+0x10,4);donor=(donor&~0x1000u)|(own&0x1000u);memcpy(k->param.unk0+0x10,&donor,4);}
 k->param.damageTaken=g->param.damageTaken*0xa00000p-23f;
 k->param.hitReactScale=g->param.hitReactScale;
}
extern int Port_StoryEraPower(int,int);
static void st_combat_era(StCombatData*s,int actor){
 int p=Port_StoryEraPower(actor,s->chara),i,j,n=0,positive[64],median,old=0,top;float scale;
 if(p<=0)return;scale=Port_sqrtf((float)p/0x960000p-13f);if(scale<0xccccccp-26f)scale=0xccccccp-26f;if(scale>13)scale=13;
 for(i=0;i<64;i++){int d=st_combat_raw(s->atk+i);if(d>0)positive[n++]=d;}
 for(i=1;i<n;i++){int v=positive[i];for(j=i;j>0&&positive[j-1]>v;j--)positive[j]=positive[j-1];positive[j]=v;}
 median=n?positive[n/2]:1;top=(int)(0xdc0000p-16f*scale);if(top<1)top=1;
 for(i=0;i<163;i++){
  int d=st_combat_raw(s->atk+i),v=st_combat_scale(d,top,median);if(v>top*4)v=top*4;st_combat_write(s->atk+i,v);
  if(s->atk[i].armorIgnore>1)s->atk[i].armorIgnore=1;
 }
 for(i=0;i<3;i++)if(s->super.damage[i]>old)old=s->super.damage[i];
 top=(int)(0xbb8000p-10f*scale);
 for(i=0;i<3;i++){int budget=(int)((i==0?0xcb2000p-11f:i==1?0x84d000p-10f:0xbb8000p-10f)*scale),raw=s->super.damage[i];
  if(!(s->super.chargeScale[i]>=0x800000p-23f)||s->super.chargeScale[i]>0xc00000p-23f)s->super.chargeScale[i]=0xc00000p-23f;
  if(raw>0){s->super.damage[i]=budget;s->super.guardDamage[i]=st_combat_scale(s->super.guardDamage[i],budget,raw);}}
 old=0;for(i=0;i<13;i++)if(s->ki[i].damage>old)old=s->ki[i].damage;
 top=(int)(0x960000p-13f*scale);for(i=0;i<13;i++){s->ki[i].damage=st_combat_scale(s->ki[i].damage,top,old);s->ki[i].guardDamage=st_combat_scale(s->ki[i].guardDamage,top,old);}
 old=0;for(i=0;i<2;i++)if(s->skill.damage[i]>old)old=s->skill.damage[i];
 top=(int)(0x9c4000p-11f*scale);for(i=0;i<2;i++){s->skill.damage[i]=st_combat_scale(s->skill.damage[i],top,old);s->skill.guardDamage[i]=st_combat_scale(s->skill.guardDamage[i],top,old);}
 s->param.damageTaken=0x800000p-23f/Port_sqrtf(scale);s->param.hitReactScale=0x800000p-23f;

 {unsigned short cls=0;unsigned flags;memcpy(s->param.unk0,&cls,2);memcpy(&flags,s->param.unk0+0x10,4);flags&=~12u;memcpy(s->param.unk0+0x10,&flags,4);}
}
void Port_StoryCombatBind(void *fighter,int initial){
 BtlTechBChr*c=fighter;BtlTechBObj*o;StCombatData*s;int a,k,role=-1,g;
 if(!c||!Port_StoryActive()||Port_NetActive()||BattleReplay_IsActive())return;
 a=*(int*)c;if(a<0||a>=16)return;
 for(k=0;k<16;k++)if(Port_StoryCastActor(k)==a){role=k;break;}
 if(role<0)return;
 o=BtlChar_GetObj(c);if(!o||!o->param||!o->atk||!o->kiBlast||!o->super||!o->skill)return;
 if(!initial)return;{BtlTechBMember*m=BtlMember_GetActive(c);s=st_combat_form(a,m?m->chara:-1,1);}if(!s||s->valid)return;
 memcpy(&s->param,o->param,sizeof(s->param));memcpy(s->atk,o->atk,sizeof(s->atk));
 memcpy(s->ki,o->kiBlast,sizeof(s->ki));memcpy(&s->super,o->super,sizeof(s->super));memcpy(&s->skill,o->skill,sizeof(s->skill));s->valid=1;{BtlTechBMember*m=BtlMember_GetActive(c);s->chara=m?m->chara:-1;}



 if(s->chara==22&&(Port_StoryChapter()==2||Port_StoryChapter()==6)){
  const int recovery[3]={20000,16624,8432};const int offsets[3]={0x28,0x30,0x34};int j;
  for(j=0;j<3;j++)memcpy(s->param.unk0+offsets[j],recovery+j,4);
 }
 {extern const void*Port_StoryGameplaySuper(int);const void*manual=0;
  if(Port_StoryChapter()==2&&s->chara==22&&role==1)manual=Port_StoryGameplaySuper(880);
  if(Port_StoryChapter()==1&&s->chara==25&&role==1)manual=Port_StoryGameplaySuper(1001);
  if(manual)memcpy(&s->super,manual,sizeof(s->super));}
 st_combat_era(s,a);
 {extern int Port_StoryFormSlot(int);int target=Port_StoryFormSlot(s->chara),j,have=0;unsigned char*p=(unsigned char*)&s->param;
  if(target>=0&&target<255){for(j=0;j<4;j++)if(p[0x98+j]==target)have=1;
   if(!have){for(j=0;j<4&&p[0x98+j]!=255;j++);if(j==4)j=3;
    p[0x98+j]=target;p[0x9c+j]=1;p[0xa0+j]=0;p[0xa4+j]=(target==30||target==180)?3:2;p[0xa8+j]=255;}}}
 {extern char*getenv(const char*);extern void Port_Dbg3(const char*,int,int,int,int);static int log=-1;if(log<0)log=getenv("BT3_STORY_FORM_LOG")!=0;
  if(log){unsigned char*p=(unsigned char*)&s->param;int j;for(j=0;j<4;j++)Port_Dbg3("story form slot",s->chara,j|p[0x98+j]<<8,p[0xa4+j],p[0x9c+j]|p[0xa0+j]<<8);}}

 if(BtlMember_GetActive(c)&&BtlMember_GetActive(c)->chara==0){u32 flags;memcpy(&flags,s->param.unk0+0x10,4);flags&=~0x1000u;memcpy(s->param.unk0+0x10,&flags,4);}
 if(Port_StoryChapter()==1&&role==1){g=Port_StoryCastActor(0);if(g>=0&&g<16){StCombatData*base=st_combat_form(g,0,0);if(base)st_combat_krillin(s,base);}}
}
# 1 "port/include/mod_battle_scale.inc" 1


# 1 "port/include/mod_power_armor.h" 1



static int PA_Physical(int kind,int action,int reaction){
 if(kind<0||action<0||action>=0xEC)return 0;

 if(kind==0x55||kind==0x56||kind==0x57||kind==0x66)return 0;
 if(reaction==1||reaction==9||reaction==0xE||reaction==0x1D||reaction==0x1E||reaction==0x22||reaction==0x29)return 0;
 return kind<=0x54||(kind>=0x59&&kind<=0x5E)||(kind>=0x67&&kind<=0x6B)||(kind>=0x7E&&kind<=0x86);
}
static int PA_Outclassed(long long attacker,long long defender){

 return attacker>0&&defender>0&&attacker<=defender/5;
}
static int PA_Tier(long long attacker,long long defender){
 if(attacker<=0||defender<=0)return 0;
 return attacker<=defender/50?2:PA_Outclassed(attacker,defender)?1:0;
}

enum { PA_ZERO_DEFAULT = 70, PA_PHYSICAL_DEFAULT = 80 };
static inline int PA_ValidThresholds(int zero, int physical) {
    return zero >= 1 && zero < physical && physical <= 100;
}
static inline int PA_BelowPercent(long long attacker, long long defender, int percent) {

    long long limit = (defender / 100) * percent + ((defender % 100) * percent + 99) / 100;
    return attacker < limit;
}
static inline int PA_PercentTier(long long attacker, long long defender, int zero, int physical) {
    if (attacker <= 0 || defender <= 0)
        return 0;
    if (PA_BelowPercent(attacker, defender, zero))
        return 2;
    return PA_BelowPercent(attacker, defender, physical);
}
# 4 "port/include/mod_battle_scale.inc" 2
static StCombatData sBtCombat[16];
static int sBtCostume[16],sBtMode[16],sBtRoundPreset=3;
static void*sBtObjects[16];
void Port_BattleScaleObjectChanged(void*obj){int i;if(!obj)return;for(i=0;i<16;i++)if(sBtObjects[i]==obj)sBtCombat[i].valid=0;}
extern int Port_Setting(const char*,int),Port_ScenarioActive(void);
extern long long Port_CharaPowerValue(int,int);
extern int Port_DragonStrength(int);
int Port_BattleScaleMode(void){int m;if(Port_DragonStrength(0))return -1;if(Port_StoryActive()||Port_ScenarioActive()||Port_NetActive()||BattleReplay_IsActive())return 3;m=sBtRoundPreset;return m>=0&&m<=3?m:3;}
static int sBtPercentArmor;
static int sBtZero = PA_ZERO_DEFAULT, sBtPhysical = PA_PHYSICAL_DEFAULT;

int Port_PercentArmorActive(void) {
    return !Port_DragonStrength(0) && sBtPercentArmor && sBtRoundPreset >= 2 && sBtRoundPreset <= 3 &&
           !Port_StoryActive() && !Port_ScenarioActive() &&
           !Port_NetActive() && !BattleReplay_IsActive();
}

int Port_PercentArmorTier(long long attacker, long long defender) {
    return PA_PercentTier(attacker, defender, sBtZero, sBtPhysical);
}

void Port_BattleScaleReset(void) {
    memset(sBtCombat, 0, sizeof(sBtCombat));
    memset(sBtObjects, 0, sizeof(sBtObjects));
    sBtRoundPreset = Port_Setting("power_scale_preset", 3);
    sBtPercentArmor = Port_Setting("power_gap_rule", 0) == 1;
    sBtZero = Port_Setting("power_gap_zero_percent", PA_ZERO_DEFAULT);
    sBtPhysical = Port_Setting("power_gap_armor_percent", PA_PHYSICAL_DEFAULT);
    if (!PA_ValidThresholds(sBtZero, sBtPhysical)) {
        sBtZero = PA_ZERO_DEFAULT;
        sBtPhysical = PA_PHYSICAL_DEFAULT;
    }
}
static int bt_scale_positive(int value,int top,int old){int n=st_combat_scale(value,top,old);return value>0&&top>0&&old>0&&n<1?1:n;}
extern unsigned Port_DragonCombatStrengthBits(int,int,int);
static float bt_dragon_form_factor(int actor,int chara,int costume){
 union {unsigned bits;float value;} result;
 result.bits=Port_DragonCombatStrengthBits(actor,chara,costume);return result.value;
}
/* The saved/effective power is not capped here. Only native signed damage
   fields saturate at their representable maximum, instead of wrapping. */
static int bt_safe_damage_top(float base,float strength){
 float result=base*strength;
 return result>=2147483648.f?2147483647:result>0?(int)result:0;
}

static void bt_scale_table(StCombatData*s,float strength,float hpScale,int nativeYajirobe){
 int i,old=0,top;
 float atk=strength*hpScale;
 for(i=0;i<(nativeYajirobe?64:163);i++){int v=st_combat_raw(s->atk+i);if(v>old)old=v;}
 top=bt_safe_damage_top(nativeYajirobe?0xa80000p-19f:0xfa0000p-13f,atk);
 for(i=0;i<163;i++){
  int normal=bt_scale_positive(st_combat_raw(s->atk+i),top,old),guard;
  unsigned short originalGuard;memcpy(&originalGuard,s->atk[i].rest,2);
  guard=bt_scale_positive(originalGuard,top,old);if(guard>normal)guard=normal;if(guard>65535)guard=65535;
  memcpy(s->atk[i].rest,&(unsigned short){(unsigned short)guard},2);st_combat_write(s->atk+i,normal);
 }
 old=0;for(i=0;i<13;i++)if(s->ki[i].damage>old)old=s->ki[i].damage;
 top=bt_safe_damage_top(nativeYajirobe?0xb68000p-14f:0x960000p-13f,atk);for(i=0;i<13;i++){s->ki[i].damage=bt_scale_positive(s->ki[i].damage,top,old);s->ki[i].guardDamage=bt_scale_positive(s->ki[i].guardDamage,top,old);}
 for(i=0;i<3;i++){int raw=s->super.damage[i];top=bt_safe_damage_top(nativeYajirobe?(i==0?0xeb0000p-16f:i==1?0xd70000p-16f:0xf28000p-15f):(i==0?0xcb2000p-11f:i==1?0x84d000p-10f:0xbb8000p-10f),atk);if(raw>0){s->super.damage[i]=top;s->super.guardDamage[i]=bt_scale_positive(s->super.guardDamage[i],top,raw);}}
 old=0;for(i=0;i<2;i++)if(s->skill.damage[i]>old)old=s->skill.damage[i];top=bt_safe_damage_top(nativeYajirobe?0xfa0000p-14f:0x9c4000p-11f,atk);
 for(i=0;i<2;i++){s->skill.damage[i]=bt_scale_positive(s->skill.damage[i],top,old);s->skill.guardDamage[i]=bt_scale_positive(s->skill.guardDamage[i],top,old);}
 s->param.damageTaken=(nativeYajirobe?0xf00000p-20f:0x800000p-23f)/strength;s->param.hitReactScale=0x800000p-23f;
 {unsigned short cls=0;unsigned flags;memcpy(s->param.unk0,&cls,2);memcpy(&flags,s->param.unk0+0x10,4);flags&=~12u;memcpy(s->param.unk0+0x10,&flags,4);}
}
extern int Port_WorldFinalRank(int);
extern long long Port_WorldFinalPower(int,long long);
extern long long world_final_factor(int rank,long long power,int mode);
/* The game object and the native port exchange integer fixed-point values. */
/* Split the positive fixed-point factor into exact 24-bit integers before
    converting to the game's software float. No new runtime conversion stub. */
static float world_final_inverse(long long factor){
    int hi=(int)(factor>>48),mid=(int)((factor>>24)&0xffffff),lo=(int)(factor&0xffffff);
    float value=(float)hi*281474976710656.f+(float)mid*16777216.f+(float)lo;
    return factor>0?1024.f/value:1.f;
}
static int world_final_damage(int damage,long long factor){
    const long long limit=2147483647LL*1024;
    if(damage<=0)return damage;
    if(factor>limit/damage)return 2147483647;
    return MD_Clamp((long long)damage*factor/1024);
}
static void world_final_strength(StCombatData *s,long long factor){
    int i;
    for(i=0;i<163;i++){
        unsigned short guard;
        int raised;
        memcpy(&guard,s->atk[i].rest,2);
        raised=world_final_damage(guard,factor);
        guard=(unsigned short)(raised>65535?65535:raised);
        memcpy(s->atk[i].rest,&guard,2);
        st_combat_write(s->atk+i,world_final_damage(st_combat_raw(s->atk+i),factor));
    }
    for(i=0;i<13;i++){
        s->ki[i].damage=world_final_damage(s->ki[i].damage,factor);
        s->ki[i].guardDamage=world_final_damage(s->ki[i].guardDamage,factor);
    }
    for(i=0;i<3;i++){
        s->super.damage[i]=world_final_damage(s->super.damage[i],factor);
        s->super.guardDamage[i]=world_final_damage(s->super.guardDamage[i],factor);
    }
    for(i=0;i<2;i++){
        s->skill.damage[i]=world_final_damage(s->skill.damage[i],factor);
        s->skill.guardDamage[i]=world_final_damage(s->skill.guardDamage[i],factor);
    }
    s->param.damageTaken *= world_final_inverse(factor);
}

static int bt_reference_power(int c){return c==301?970:c==323||c==324?800:c==326||c==327?8000:0;}

/* Apply the existing difficulty floor to the power used by the live profile,
   after move normalization. Resolve by actor, never by bracket position. */
static float final_profile_factor(void *c,int id,int costume){
 extern int Port_TagTourActive(void),Port_WorldFinalRank(int),BtlChar_GetCount(void);
 extern long long Port_CharaPowerValue(int,int),Port_WorldFinalPower(int,long long);
 extern float Port_powf(float,float);
 extern void Port_GroundTrace(const char*,int,int,int,int);
 if(!c||!Port_TagTourActive())return 0.f;
 int a=*(int*)c,count=BtlChar_GetCount();
 if(a<0||a>=count||BtlChar_Get(a)!=c){
  for(a=0;a<count&&BtlChar_Get(a)!=c;a++){}
  if(a>=count)return 0.f;
 }
 int rank=Port_WorldFinalRank(a);
 if(!rank)return 0.f;
 long long pw=Port_CharaPowerValue(id,costume),target=Port_WorldFinalPower(rank,pw);
 if(pw<=0||target<=pw)return 0.f;
 static int last=-1;
 if(last!=id){last=id;Port_GroundTrace("final actor/id/rank/powerMillions",a,id,rank,(int)(target/1000000LL));}
 return Port_powf(md_powf_ll(target)/1000000.f,0xd70a3dp-25f);
}
static int final_offense(float f,int value){
 if(value<=0)return value;
 double v=(double)value*(double)f*0x13333333333333p-51;
 return v>=2147483647.0?2147483647:v<1.0?1:(int)v;
}
static void *bt_combat_table(void*fighter,int kind,void*original){
 BtlTechBChr*c=fighter;BtlTechBMember*m;BtlTechBObj*o;StCombatData*s;int a,mode,rank,cacheKey;float strength;
 if(!c||Port_StoryActive()||Port_NetActive()||BattleReplay_IsActive())return original;
 mode=Port_BattleScaleMode();m=BtlMember_GetActive(c);rank=Port_WorldFinalRank(*(int*)fighter);cacheKey=mode+4*rank;if(!m||(mode==3&&!rank&&!bt_reference_power(m->chara)))return original;
 a=*(int*)fighter;if(a<0||a>=16)return original;o=BtlChar_GetObj(c);if(!o||!o->param||!o->atk||!o->kiBlast||!o->super||!o->skill)return original;
 s=&sBtCombat[a];if(!s->valid||sBtObjects[a]!=o||s->chara!=m->chara||sBtCostume[a]!=m->costume||sBtMode[a]!=cacheKey){
 memcpy(&s->param,o->param,sizeof(s->param));memcpy(s->atk,o->atk,sizeof(s->atk));memcpy(s->ki,o->kiBlast,sizeof(s->ki));memcpy(&s->super,o->super,sizeof(s->super));memcpy(&s->skill,o->skill,sizeof(s->skill));
 if(mode!=3 || bt_reference_power(m->chara)){strength=mode==-1?bt_dragon_form_factor(a,m->chara,m->costume):mode==3?Port_sqrtf((float)bt_reference_power(m->chara)/0x960000p-13f):PS_Strength(Port_WorldFinalPower(rank,Port_CharaPowerValue(m->chara,m->costume)),mode);
 {
  float hpScale=0x800000p-23f;
  if(mode==2){
   int hpMax=*(const int*)((const unsigned char*)m+0x44);
   if(hpMax>60000)hpScale=Port_powf((float)hpMax/0xea6000p-8f,0xd99999p-24f);
  }
  bt_scale_table(s,strength,hpScale,mode==3&&bt_reference_power(m->chara)>0);
 }}if(rank && !(mode==3 && m->chara!=301 && final_profile_factor(c,m->chara,m->costume)>0.f))world_final_strength(s,world_final_factor(rank,Port_CharaPowerValue(m->chara,m->costume),mode));s->valid=1;sBtObjects[a]=o;s->chara=m->chara;sBtCostume[a]=m->costume;sBtMode[a]=cacheKey;
 }
 switch(kind){case 0:return &s->param;case 1:return s->atk;case 2:return s->ki;case 3:return &s->super;case 4:return &s->skill;default:return original;}
}
int Port_BattleScaleHealth(int chara,int costume,int native){int mode=Port_BattleScaleMode();
 if(mode==-1)return 60000;
 if(mode==3)return chara==301&&!Port_StoryActive()?30000:native;
 if(mode==2){float strength=PS_Strength(Port_CharaPowerValue(chara,costume),mode),hp;

 hp=(float)(native>60000?native:60000)*(strength>0x800000p-23f?strength:0x800000p-23f);
 return hp>=0x800000p8f?2147483647:(int)hp;
 }
 if(mode==1)return (int)(0xea6000p-8f*PS_Strength(Port_CharaPowerValue(chara,costume),mode));
 return 60000;
}
int Port_BattleScaleDamageCap(int amount,int maximum){int mode=Port_BattleScaleMode(),cap;if(mode==3||amount<=0||maximum<=0)return amount;cap=maximum/(mode==2?4:mode==1?8:4);return amount>cap?cap:amount;}
# 103 "port/include/mod_story_combat.inc" 2
void *Port_StoryCombatTable(void *fighter,int kind,void *original){
 int a;StCombatData*s;
 if(!fighter||!Port_StoryActive()||Port_NetActive()||BattleReplay_IsActive())return bt_combat_table(fighter,kind,original);
 a=*(int*)fighter;if(a<0||a>=16)return original;
 if(kind==3){extern int Port_StorySbcProfileActor(int);if(Port_StorySbcProfileActor(a))return original;}
 if(kind==3){extern int Port_StoryTechniqueDonor(int);int donor=Port_StoryTechniqueDonor(a);
  if(donor>=0&&donor<16){BtlTechBChr*d=BtlChar_Get(donor);BtlTechBObj*o=d?BtlChar_GetObj(d):0;
   BtlTechBMember*m=d?BtlMember_GetActive(d):0;StCombatData*saved=m?st_combat_form(donor,m->chara,0):0;
   if(saved)return &saved->super;if(o&&o->super)return o->super;}}
 {BtlTechBMember*m=BtlMember_GetActive((BtlTechBChr*)fighter);s=st_combat_form(a,m?m->chara:-1,0);}if(!s)return original;
 switch(kind){case 0:return &s->param;case 1:return s->atk;case 2:return s->ki;case 3:return &s->super;case 4:return &s->skill;default:return original;}
}
# 81 "/tmp/bt3/src/battle/btl_tech_b.c" 2


extern void *Port_StoryCombatTable(void*,int,void*);
static BtlTechBParam *STC_param(BtlTechBChr *chr){return (BtlTechBParam* __ptr32 __uptr )({ __auto_type __r2l1 = (BtlChar_GetObj(chr)->param); __auto_type __r2l2 = (chr); Port_StoryCombatTable(__r2l2, 0, __r2l1); });}
static BtlKiBlastData *STC_kiBlast(BtlTechBChr *chr){return (BtlKiBlastData* __ptr32 __uptr )({ __auto_type __r2l3 = (BtlChar_GetObj(chr)->kiBlast); __auto_type __r2l4 = (chr); Port_StoryCombatTable(__r2l4, 2, __r2l3); });}
static BtlSuperData *STC_super(BtlTechBChr *chr){return (BtlSuperData* __ptr32 __uptr )({ __auto_type __r2l5 = (BtlChar_GetObj(chr)->super); __auto_type __r2l6 = (chr); Port_StoryCombatTable(__r2l6, 3, __r2l5); });}
static BtlSkillData *STC_skill(BtlTechBChr *chr){return (BtlSkillData* __ptr32 __uptr )({ __auto_type __r2l7 = (BtlChar_GetObj(chr)->skill); __auto_type __r2l8 = (chr); Port_StoryCombatTable(__r2l8, 4, __r2l7); });}




f32 BtlParam_GetUnk5C(BtlTechBChr *chr) {
    return STC_param(chr)->unk5C;
}


f32 BtlParam_GetUnk68(BtlTechBChr *chr) {
    return STC_param(chr)->unk68;
}


f32 BtlParam_GetUnk6C(BtlTechBChr *chr) {
    return STC_param(chr)->unk6C;
}


f32 BtlParam_GetHitReactScale(BtlTechBChr *chr) {
    return STC_param(chr)->hitReactScale;
}


s32 BtlParam_GetUnk70(BtlTechBChr *chr) {
    return STC_param(chr)->unk70;
}


s32 BtlParam_GetUnk72(BtlTechBChr *chr) {
    return STC_param(chr)->unk72;
}


f32 BtlParam_GetChargeRateA(BtlTechBChr *chr) {
    f32 v = STC_param(chr)->chargeRateA;

    if (BtlMember_HasAbility(chr, 0x4A)) {
        v *= 0x999999p-23f;
    }
    return v;
}


extern int Port_NetActive(void),BattleReplay_IsActive(void);
static int Port_CombatLocal(void){return !Port_NetActive()&&!BattleReplay_IsActive();}
static int Port_NormalizeKiBlast(BtlTechBChr *chr,int value){BtlKiBlastData*ki;int i,old=0;if(value<=0||!chr||!Port_CombatLocal()||Port_StoryActive()||Port_BattleScaleMode()!=3)return value;ki=STC_kiBlast(chr);for(i=0;i<13;i++)if(ki[i].damage>old)old=ki[i].damage;if(old>1500){int n=MD_MulDiv(value,1200,old);return n<1?1:n;}return value;}
static int Port_NormalizeSuper(BtlTechBChr *chr,int slot,int value){BtlSuperData*s;int raw,cap,top;if(value<=0||!chr||slot<2||slot>4||!Port_CombatLocal()||Port_StoryActive()||Port_BattleScaleMode()!=3)return value;s=STC_super(chr);raw=s->damage[slot-2];cap=slot==2?12000:slot==3?14000:18000;top=slot==2?6500:slot==3?8500:12000;if(raw>cap){int n=MD_MulDiv(value,top,raw);return n<1?1:n;}return value;}
static int Port_NormalizeSkill(BtlTechBChr *chr,int value){BtlSkillData*s;int old;if(value<=0||!chr||!Port_CombatLocal()||Port_StoryActive()||Port_BattleScaleMode()!=3)return value;s=STC_skill(chr);old=s->damage[0]>s->damage[1]?s->damage[0]:s->damage[1];if(old>7500){int n=MD_MulDiv(value,5000,old);return n<1?1:n;}return value;}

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
D64 ScaleCombat64(void *fighter,int value){BtlTechBChr* __ptr32 __uptr c=(BtlTechBChr* __ptr32 __uptr )fighter;BtlTechBMember* __ptr32 __uptr m;if(!c||!Port_CombatLocal()||Port_StoryActive()||Port_BattleScaleMode()!=3)return value;m=BtlMember_GetActive(c);float ff=m&&m->chara!=301?final_profile_factor(c,m->chara,m->costume):0.f;if(m&&!(ff>0.f))ff=md_scale_factor(m->chara,m->costume);
 if(ff>0.f&&value>0){D64 v=DReal((double)value*ff*0x13333333333333p-51);return v?v:1;}
 return m?MD_Offense(m->chara,m->costume,value):value;}
int Port_CombatScaleDamage(void *fighter,int value){return DNative(ScaleCombat64(fighter,value));}
static float Port_CombatDefence(BtlTechBChr*c,float original){BtlTechBMember* __ptr32 __uptr m;if(!c||!Port_CombatLocal()||Port_StoryActive()||Port_BattleScaleMode()!=3)return original;m=BtlMember_GetActive(c);if(m&&m->chara!=301){
 float ff=final_profile_factor(c,m->chara,m->costume);
 if(ff>0.f){float d=md_eq_curve(ff)/(0x999999p-22f*ff);return d<0x8637bdp-43f?0x8637bdp-43f:d>12.f?12.f:d;}
 }if(m && MD_ProfileIndex(m->chara,m->costume)>=0){int rank=Port_WorldFinalRank(*(int*)c);float scale=MD_Defence(m->chara,m->costume,original);if(rank)scale*=world_final_inverse(world_final_factor(rank,Port_CharaPowerValue(m->chara,m->costume),3));return scale;}return m?MD_Defence(m->chara,m->costume,original):original;}


f32 BtlParam_GetChargeRateB(BtlTechBChr *chr) {
    return STC_param(chr)->chargeRateB;
}


f32 BtlParam_GetDamageTakenScale(BtlTechBChr *chr) {
    return ({ __auto_type __r2l9 = (STC_param(chr)->damageTaken); __auto_type __r2l10 = (chr); Port_CombatDefence(__r2l10, __r2l9); });
}


f32 BtlParam_GetGauge99CTime(BtlTechBChr *chr) {
    f32 v = STC_param(chr)->gauge99CTime;

    if (BtlMember_HasAbility(chr, 0x34)) {
        v /= 0x999999p-23f;
    }
    if (BtlMember_HasAbility(chr, 0x1B)) {
        v += v;
    } else if (BtlMember_HasAbility(chr, 0x35)) {
        v /= 0xccccccp-24f;
    }
    return v;
}


f32 BtlParam_GetUnkC7Scale(BtlTechBChr *chr) {
    f32 v = STC_param(chr)->unkC7 * 0xa3d70ap-30f;

    if (BtlMember_HasAbility(chr, 0x48)) {
        v *= 0x800000p-24f;
    }
    if (BtlMember_HasAbility(chr, 0x49)) {
        v *= 0xc00000p-23f;
    }
    return v;
}


f32 BtlParam_GetUnkC8(BtlTechBChr *chr) {
    return STC_param(chr)->unkC8;
}


s32 BtlParam_GetUnk8F(BtlTechBChr *chr, s32 n) {
    return STC_param(chr)->unk8F[n];
}


s32 BtlParam_GetDashSound(BtlTechBChr *chr) {
    if (BtlParam_GetFlags(chr) & 0x10) {
        return 0x1D;
    }
    return 0x1C;
}


s32 BtlParam_GetChargeStartSound(BtlTechBChr *chr) {
    if (BtlParam_GetUnk0(chr) & 0x100) {
        BtlCharSnd_PlayCommon(chr, 0x3E);
    }
    return 0x15;
}


s32 BtlParam_GetChargeLoopSound(BtlTechBChr *chr) {
    if (BtlParam_GetUnk0(chr) & 0x100) {
        BtlCharSnd_PlayCommon(chr, 0x3F);
    }
    return 0x16;
}


s32 BtlParam_GetMaxPowerSound(BtlTechBChr *chr) {
    if (BtlParam_GetUnk0(chr) & 0x100) {
        BtlCharSnd_PlayCommon(chr, 0x40);
    }
    return 0x17;
}


s32 BtlParam_CanFly(BtlTechBChr *chr) {
    if (!(BtlParam_GetFlags(chr) & 0x1000)) {
        return 1;
    }
    return BtlMember_HasAbility(chr, 0x36) != 0;
}
# 234 "/tmp/bt3/src/battle/btl_tech_b.c"
s32 BtlKiBlast_ScaleDamageByAbility(BtlTechBChr *chr, s32 damage, s32 kind) {
    if (BtlMember_HasAbility(chr, 0xA)) {
        damage = MD_Add(damage,damage/2);
    }
    if (BtlMember_HasAbility(chr, 0xB)) {
        damage /= 2;
    }
    return damage;
}


f32 BtlKiBlast_ScaleSpeedByAbility(BtlTechBChr *chr, s32 kind, f32 speed) {
    switch (kind) {
    case 0:
    case 4:
    case 8:
        if (BtlMember_HasAbility(chr, 0xE)) {
            speed *= 0xccccccp-23f;
        } else if (BtlMember_HasAbility(chr, 0xD)) {
            speed *= 0xb33333p-23f;
        } else if (BtlMember_HasAbility(chr, 0xC)) {
            speed *= 0x999999p-23f;
        }
        break;
    }
    return speed;
}


s32 BtlKiBlast_ScaleKiByAbility(BtlTechBChr *chr, s32 ki, s32 kind) {
    if (BtlMember_HasAbility(chr, 0x2A)) {
        ki *= 2;
    }
    if (BtlMember_HasAbility(chr, 0x29)) {
        ki /= 2;
    }
    return ki;
}


s32 BtlKiBlast_MapReact(BtlTechBChr *chr, s32 react, s32 kind) {
    if (BtlMember_HasAbility(chr, 0x4B)) {
        switch (BtlKiBlast_GetTypeOf(chr, kind)) {
        case 0:
        case 1:
            switch (kind) {
            case 1:
                react = 0x17;
                break;
            case 2:
                react = 0x18;
                break;
            case 3:
                react = 0x19;
                break;
            case 4:
                break;
            case 5:
                react = 0x17;
                break;
            case 6:
                react = 0x18;
                break;
            case 7:
                react = 0x19;
                break;
            case 8:
                break;
            case 9:
                react = 0x17;
                break;
            case 10:
                react = 0x18;
                break;
            case 11:
                react = 0x19;
                break;
            }
            break;
        }
    }
    return react;
}


s32 BtlKiBlast_MapReactS800(BtlTechBChr *chr, s32 react, s32 kind) {
    if (BtlMember_HasAbility(chr, 0x4B)) {
        switch (BtlKiBlast_GetTypeOf(chr, kind)) {
        case 0:
        case 1:
            switch (kind) {
            case 1:
                react = 0x1A;
                break;
            case 2:
                react = 0x1B;
                break;
            case 3:
                react = 0x1C;
                break;
            case 4:
                break;
            case 5:
                react = 0x1A;
                break;
            case 6:
                react = 0x1B;
                break;
            case 7:
                react = 0x1C;
                break;
            case 8:
                break;
            case 9:
                react = 0x1A;
                break;
            case 10:
                react = 0x1B;
                break;
            case 11:
                react = 0x1C;
                break;
            }
            break;
        }
    }
    return react;
}


s32 BtlKiBlast_GetCurrentKind(BtlTechBChr *chr) {
    f32 lo = 0x999999p-25f;
    f32 hi = 0xe66666p-24f;

    if (BtlAct_GetCurrent(chr) == 0x95) {
        return 12;
    }
    switch (BtlAnim_GetId(chr)) {
    case 0x71:
    case 0x72:
        return 0;
    case 0x7B:
    case 0x7C:
        return 1;
    case 0x7D:
        if (chr->kiBlastCharge < lo) {
            return 1;
        }
        if (chr->kiBlastCharge < hi) {
            return 2;
        }
        return 3;
    case 0x77:
    case 0x78:
    case 0x79:
        return 4;
    case 0x84:
    case 0x85:
    case 0x87:
    case 0x88:
    case 0x8A:
    case 0x8B:
        return 5;
    case 0x86:
    case 0x89:
    case 0x8C:
        if (chr->kiBlastCharge < lo) {
            return 5;
        }
        if (chr->kiBlastCharge < hi) {
            return 6;
        }
        return 7;
    case 0x7A:
        return 8;
    case 0x8D:
    case 0x8E:
        return 9;
    case 0x8F:
        if (chr->kiBlastCharge < lo) {
            return 9;
        }
        if (chr->kiBlastCharge < hi) {
            return 10;
        }
        return 11;
    }
    return -1;
}


BtlKiBlastData *BtlKiBlast_GetCurrent(BtlTechBChr *chr, s32 *outKind) {
    s32 kind = BtlKiBlast_GetCurrentKind(chr);

    if (kind < 0) {
        kind = 0;
    }
    if (outKind != 0) {
        *outKind = kind;
    }
    return &STC_kiBlast(chr)[kind];
}


BtlKiBlastData *BtlKiBlast_GetOfHit(BtlTechBHit *hit, BtlTechBChr * __ptr32 __uptr *outChr, s32 *outKind) {
    BtlTechBChr * __ptr32 __uptr chr;
    s32 kind;

    if (hit->shot == 0) {
        return 0;
    }
    chr = BtlChar_Get(hit->shot->side);
    kind = hit->shot->kind;
    if (outKind != 0) {
        *outKind = kind;
    }
    if (outChr != 0) {
        *outChr = chr;
    }
    return &STC_kiBlast(chr)[kind];
}


BtlKiBlastData *BtlKiBlast_Get(BtlTechBChr *chr, u32 kind) {
    if (kind >= 13) {
        kind = 0;
    }
    return &STC_kiBlast(chr)[kind];
}


s32 BtlKiBlast_GetFlags(BtlTechBChr *chr) {
    s32 flags = BtlKiBlast_GetCurrent(chr, 0)->flags;

    switch (BtlChar_TestMemberUnk70(chr)) {
    case 0:
        break;
    default:
        flags &= ~3;
    }
    return flags;
}


s32 BtlKiBlast_GetFlagsOfHit(BtlTechBHit *hit) {
    s32 flags = BtlKiBlast_GetOfHit(hit, 0, 0)->flags;

    switch (BtlChar_TestMemberUnk70(BtlChar_Get(hit->shot->side))) {
    case 0:
        break;
    default:
        flags &= ~3;
    }
    return flags;
}


s32 BtlKiBlast_GetFlagsOf(BtlTechBChr *chr, u32 kind) {
    s32 flags = BtlKiBlast_Get(chr, kind)->flags;

    switch (BtlChar_TestMemberUnk70(chr)) {
    case 0:
        break;
    default:
        flags &= ~3;
    }
    return flags;
}


s32 BtlKiBlast_GetDamage(BtlTechBChr *chr) {
    s32 kind;
    BtlKiBlastData * __ptr32 __uptr rec = BtlKiBlast_GetCurrent(chr, &kind);
    s32 damage = rec->damage;
    s32 hits = rec->hits;

    damage = ({ __auto_type __r2l70 = (kind); __auto_type __r2l71 = (({ __auto_type __r2l11 = (BtlStat_GetKiBlastDamageScale(chr)); __auto_type __r2l12 = (Port_CombatScaleDamage(chr,Port_NormalizeKiBlast(chr,damage))); MD_FloatScale(__r2l12, __r2l11); })); __auto_type __r2l72 = (chr); BtlKiBlast_ScaleDamageByAbility(__r2l72, __r2l71, __r2l70); });
    if (hits >= 2) {
        damage /= hits;
    }
    return damage;
}


s32 BtlKiBlast_GetDamageOfHit(BtlTechBHit *hit) {
    BtlTechBChr * __ptr32 __uptr chr;
    s32 kind;
    BtlKiBlastData * __ptr32 __uptr rec = BtlKiBlast_GetOfHit(hit, &chr, &kind);
    s32 damage = rec->damage;
    s32 hits = rec->hits;

    damage = ({ __auto_type __r2l73 = (kind); __auto_type __r2l74 = (({ __auto_type __r2l13 = (BtlStat_GetKiBlastDamageScale(chr)); __auto_type __r2l14 = (Port_CombatScaleDamage(chr,Port_NormalizeKiBlast(chr,damage))); MD_FloatScale(__r2l14, __r2l13); })); __auto_type __r2l75 = (chr); BtlKiBlast_ScaleDamageByAbility(__r2l75, __r2l74, __r2l73); });
    if (hits >= 2) {
        damage /= hits;
    }
    return damage;
}


s32 BtlKiBlast_GetDamageOf(BtlTechBChr *chr, u32 kind) {
    BtlKiBlastData * __ptr32 __uptr rec = BtlKiBlast_Get(chr, kind);
    s32 damage = rec->damage;
    s32 hits = rec->hits;

    damage = ({ __auto_type __r2l76 = (kind); __auto_type __r2l77 = (({ __auto_type __r2l15 = (BtlStat_GetKiBlastDamageScale(chr)); __auto_type __r2l16 = (Port_CombatScaleDamage(chr,Port_NormalizeKiBlast(chr,damage))); MD_FloatScale(__r2l16, __r2l15); })); __auto_type __r2l78 = (chr); BtlKiBlast_ScaleDamageByAbility(__r2l78, __r2l77, __r2l76); });
    if (hits >= 2) {
        damage /= hits;
    }
    return damage;
}


s32 BtlKiBlast_GetGuardDamage(BtlTechBChr *chr) {
    s32 kind;
    BtlKiBlastData * __ptr32 __uptr rec = BtlKiBlast_GetCurrent(chr, &kind);
    s32 damage = rec->guardDamage;
    s32 hits = rec->hits;

    damage = ({ __auto_type __r2l79 = (kind); __auto_type __r2l80 = (({ __auto_type __r2l17 = (BtlStat_GetKiBlastDamageScale(chr)); __auto_type __r2l18 = (Port_CombatScaleDamage(chr,Port_NormalizeKiBlast(chr,damage))); MD_FloatScale(__r2l18, __r2l17); })); __auto_type __r2l81 = (chr); BtlKiBlast_ScaleDamageByAbility(__r2l81, __r2l80, __r2l79); });
    if (hits > 0) {
        damage /= hits;
    }
    return damage;
}


s32 BtlKiBlast_GetGuardDamageOfHit(BtlTechBHit *hit) {
    BtlTechBChr * __ptr32 __uptr chr;
    s32 kind;
    BtlKiBlastData * __ptr32 __uptr rec = BtlKiBlast_GetOfHit(hit, &chr, &kind);
    s32 damage = rec->guardDamage;
    s32 hits = rec->hits;

    damage = ({ __auto_type __r2l82 = (kind); __auto_type __r2l83 = (({ __auto_type __r2l19 = (BtlStat_GetKiBlastDamageScale(chr)); __auto_type __r2l20 = (Port_CombatScaleDamage(chr,Port_NormalizeKiBlast(chr,damage))); MD_FloatScale(__r2l20, __r2l19); })); __auto_type __r2l84 = (chr); BtlKiBlast_ScaleDamageByAbility(__r2l84, __r2l83, __r2l82); });
    if (hits > 0) {
        damage /= hits;
    }
    return damage;
}


s32 BtlKiBlast_GetGuardDamageOf(BtlTechBChr *chr, u32 kind) {
    BtlKiBlastData * __ptr32 __uptr rec = BtlKiBlast_Get(chr, kind);
    s32 damage = rec->guardDamage;
    s32 hits = rec->hits;

    damage = ({ __auto_type __r2l85 = (kind); __auto_type __r2l86 = (({ __auto_type __r2l21 = (BtlStat_GetKiBlastDamageScale(chr)); __auto_type __r2l22 = (Port_CombatScaleDamage(chr,Port_NormalizeKiBlast(chr,damage))); MD_FloatScale(__r2l22, __r2l21); })); __auto_type __r2l87 = (chr); BtlKiBlast_ScaleDamageByAbility(__r2l87, __r2l86, __r2l85); });
    if (hits > 0) {
        damage /= hits;
    }
    return damage;
}


s32 BtlKiBlast_GetKiCost(BtlTechBChr *chr) {
    s32 kind;

    return ({ __auto_type __r2l23 = (kind); __auto_type __r2l24 = (BtlKiBlast_GetCurrent(chr, &kind)->ki); __auto_type __r2l25 = (chr); BtlKiBlast_ScaleKiByAbility(__r2l25, __r2l24, __r2l23); });
}


s32 BtlKiBlast_GetKiCostOfHit(BtlTechBHit *hit) {
    BtlTechBChr * __ptr32 __uptr chr;
    s32 kind;

    return ({ __auto_type __r2l26 = (kind); __auto_type __r2l27 = (BtlKiBlast_GetOfHit(hit, &chr, &kind)->ki); __auto_type __r2l28 = (chr); BtlKiBlast_ScaleKiByAbility(__r2l28, __r2l27, __r2l26); });
}


s32 BtlKiBlast_GetKiCostOf(BtlTechBChr *chr, u32 kind) {
    return ({ __auto_type __r2l29 = (kind); __auto_type __r2l30 = (BtlKiBlast_Get(chr, kind)->ki); __auto_type __r2l31 = (chr); BtlKiBlast_ScaleKiByAbility(__r2l31, __r2l30, __r2l29); });
}


f32 BtlKiBlast_GetSpeed(BtlTechBChr *chr) {
    s32 kind;

    return ({ __auto_type __r2l32 = (BtlKiBlast_GetCurrent(chr, &kind)->speed * 0xa00000p-20f * 0x97b425p-30f); __auto_type __r2l33 = (kind); __auto_type __r2l34 = (chr); BtlKiBlast_ScaleSpeedByAbility(__r2l34, __r2l33, __r2l32); });
}


f32 BtlKiBlast_GetSpeedOfHit(BtlTechBHit *hit) {
    BtlTechBChr * __ptr32 __uptr chr;
    s32 kind;

    return ({ __auto_type __r2l35 = (BtlKiBlast_GetOfHit(hit, &chr, &kind)->speed * 0xa00000p-20f * 0x97b425p-30f); __auto_type __r2l36 = (kind); __auto_type __r2l37 = (chr); BtlKiBlast_ScaleSpeedByAbility(__r2l37, __r2l36, __r2l35); });
}


f32 BtlKiBlast_GetSpeedOf(BtlTechBChr *chr, u32 kind) {
    return ({ __auto_type __r2l38 = (BtlKiBlast_Get(chr, kind)->speed * 0xa00000p-20f * 0x97b425p-30f); __auto_type __r2l39 = (kind); __auto_type __r2l40 = (chr); BtlKiBlast_ScaleSpeedByAbility(__r2l40, __r2l39, __r2l38); });
}


f32 BtlKiBlast_GetTurnRate(BtlTechBChr *chr) {
    return BtlKiBlast_GetCurrent(chr, 0)->turn / 0xf00000p-19f * 0xc90fdap-22f / 0xb40000p-16f;
}


f32 BtlKiBlast_GetTurnRateOfHit(BtlTechBHit *hit) {
    return BtlKiBlast_GetOfHit(hit, 0, 0)->turn / 0xf00000p-19f * 0xc90fdap-22f / 0xb40000p-16f;
}


f32 BtlKiBlast_GetTurnRateOf(BtlTechBChr *chr, u32 kind) {
    return BtlKiBlast_Get(chr, kind)->turn / 0xf00000p-19f * 0xc90fdap-22f / 0xb40000p-16f;
}


s32 BtlKiBlast_GetFrames(BtlTechBChr *chr) {
    return BtlKiBlast_GetCurrent(chr, 0)->time * 0xf00000p-19f;
}


s32 BtlKiBlast_GetFramesOfHit(BtlTechBHit *hit) {
    return BtlKiBlast_GetOfHit(hit, 0, 0)->time * 0xf00000p-19f;
}


s32 BtlKiBlast_GetFramesOf(BtlTechBChr *chr, u32 kind) {
    return BtlKiBlast_Get(chr, kind)->time * 0xf00000p-19f;
}


s32 BtlKiBlast_GetUnk31(BtlTechBChr *chr) {
    return BtlKiBlast_GetCurrent(chr, 0)->unk31;
}


s32 BtlKiBlast_GetUnk31OfHit(BtlTechBHit *hit) {
    return BtlKiBlast_GetOfHit(hit, 0, 0)->unk31;
}


s32 BtlKiBlast_GetUnk31Of(BtlTechBChr *chr, u32 kind) {
    return BtlKiBlast_Get(chr, kind)->unk31;
}


s32 BtlKiBlast_GetReact(BtlTechBChr *chr) {
    s32 kind;

    return ({ __auto_type __r2l41 = (kind); __auto_type __r2l42 = (BtlKiBlast_GetCurrent(chr, &kind)->react); __auto_type __r2l43 = (chr); BtlKiBlast_MapReact(__r2l43, __r2l42, __r2l41); });
}


s32 BtlKiBlast_GetReactOfHit(BtlTechBHit *hit) {
    BtlTechBChr * __ptr32 __uptr chr;
    s32 kind;

    return ({ __auto_type __r2l44 = (kind); __auto_type __r2l45 = (BtlKiBlast_GetOfHit(hit, &chr, &kind)->react); __auto_type __r2l46 = (chr); BtlKiBlast_MapReact(__r2l46, __r2l45, __r2l44); });
}


s32 BtlKiBlast_GetReactOf(BtlTechBChr *chr, u32 kind) {
    return ({ __auto_type __r2l47 = (kind); __auto_type __r2l48 = (BtlKiBlast_Get(chr, kind)->react); __auto_type __r2l49 = (chr); BtlKiBlast_MapReact(__r2l49, __r2l48, __r2l47); });
}


s32 BtlKiBlast_GetReactS800(BtlTechBChr *chr) {
    s32 kind;
    BtlKiBlastData * __ptr32 __uptr rec = BtlKiBlast_GetCurrent(chr, &kind);

    return BtlKiBlast_MapReactS800(chr, rec->reactS800 != 0 ? rec->reactS800 : rec->react, kind);
}


s32 BtlKiBlast_GetReactS800OfHit(BtlTechBHit *hit) {
    BtlTechBChr * __ptr32 __uptr chr;
    s32 kind;
    BtlKiBlastData * __ptr32 __uptr rec = BtlKiBlast_GetOfHit(hit, &chr, &kind);
    s32 react = rec->reactS800 != 0 ? rec->reactS800 : rec->react;

    return BtlKiBlast_MapReactS800(chr, react, kind);
}


s32 BtlKiBlast_GetReactS800Of(BtlTechBChr *chr, u32 kind) {
    BtlKiBlastData * __ptr32 __uptr rec = BtlKiBlast_Get(chr, kind);

    return BtlKiBlast_MapReactS800(chr, rec->reactS800 != 0 ? rec->reactS800 : rec->react, kind);
}


s32 BtlKiBlast_GetReactS4000(BtlTechBChr *chr) {
    BtlKiBlastData * __ptr32 __uptr rec = BtlKiBlast_GetCurrent(chr, 0);

    return rec->reactS4000 != 0 ? rec->reactS4000 : rec->react;
}


s32 BtlKiBlast_GetReactS4000OfHit(BtlTechBHit *hit) {
    BtlKiBlastData * __ptr32 __uptr rec = BtlKiBlast_GetOfHit(hit, 0, 0);

    return rec->reactS4000 != 0 ? rec->reactS4000 : rec->react;
}


s32 BtlKiBlast_GetReactS4000Of(BtlTechBChr *chr, u32 kind) {
    BtlKiBlastData * __ptr32 __uptr rec = BtlKiBlast_Get(chr, kind);

    return rec->reactS4000 != 0 ? rec->reactS4000 : rec->react;
}


s32 BtlKiBlast_GetReactS200(BtlTechBChr *chr) {
    BtlKiBlastData * __ptr32 __uptr rec = BtlKiBlast_GetCurrent(chr, 0);

    return rec->reactS200 != 0 ? rec->reactS200 : rec->react;
}


s32 BtlKiBlast_GetReactS200OfHit(BtlTechBHit *hit) {
    BtlKiBlastData * __ptr32 __uptr rec = BtlKiBlast_GetOfHit(hit, 0, 0);

    return rec->reactS200 != 0 ? rec->reactS200 : rec->react;
}


s32 BtlKiBlast_GetReactS200Of(BtlTechBChr *chr, u32 kind) {
    BtlKiBlastData * __ptr32 __uptr rec = BtlKiBlast_Get(chr, kind);

    return rec->reactS200 != 0 ? rec->reactS200 : rec->react;
}


s32 BtlKiBlast_GetType(BtlTechBChr *chr) {
    return BtlKiBlast_GetCurrent(chr, 0)->type;
}


s32 BtlKiBlast_GetTypeOfHit(BtlTechBHit *hit) {
    return BtlKiBlast_GetOfHit(hit, 0, 0)->type;
}


s32 BtlKiBlast_GetTypeOf(BtlTechBChr *chr, u32 kind) {
    return BtlKiBlast_Get(chr, kind)->type;
}


s32 BtlKiBlast_GetUnk3(BtlTechBChr *chr) {
    return BtlKiBlast_GetCurrent(chr, 0)->unk3;
}


s32 BtlKiBlast_GetUnk3OfHit(BtlTechBHit *hit) {
    return BtlKiBlast_GetOfHit(hit, 0, 0)->unk3;
}


s32 BtlKiBlast_GetUnk3Of(BtlTechBChr *chr, u32 kind) {
    return BtlKiBlast_Get(chr, kind)->unk3;
}


s32 BtlKiBlast_GetHits(BtlTechBChr *chr) {
    return BtlKiBlast_GetCurrent(chr, 0)->hits;
}


s32 BtlKiBlast_GetHitsOfHit(BtlTechBHit *hit) {
    return BtlKiBlast_GetOfHit(hit, 0, 0)->hits;
}


s32 BtlKiBlast_GetHitsOf(BtlTechBChr *chr, u32 kind) {
    return BtlKiBlast_Get(chr, kind)->hits;
}


f32 BtlKiBlast_GetUnk28(BtlTechBChr *chr) {
    return BtlKiBlast_GetCurrent(chr, 0)->unk28;
}


f32 BtlKiBlast_GetUnk28OfHit(BtlTechBHit *hit) {
    return BtlKiBlast_GetOfHit(hit, 0, 0)->unk28;
}


f32 BtlKiBlast_GetUnk28Of(BtlTechBChr *chr, u32 kind) {
    return BtlKiBlast_Get(chr, kind)->unk28;
}


f32 BtlKiBlast_GetUnk2C(BtlTechBChr *chr) {
    return BtlKiBlast_GetCurrent(chr, 0)->unk2C;
}


f32 BtlKiBlast_GetUnk2COfHit(BtlTechBHit *hit) {
    return BtlKiBlast_GetOfHit(hit, 0, 0)->unk2C;
}


f32 BtlKiBlast_GetUnk2COf(BtlTechBChr *chr, u32 kind) {
    return BtlKiBlast_Get(chr, kind)->unk2C;
}


f32 BtlKiBlast_GetPush(BtlTechBChr *chr) {
    BtlKiBlastData * __ptr32 __uptr rec = BtlKiBlast_GetCurrent(chr, 0);
    f32 push = rec->push * 0xa00000p-20f * 0x97b425p-30f;
    s32 hits = rec->hits;

    if (hits > 0) {
        push /= hits;
    }
    return push;
}


f32 BtlKiBlast_GetPushOfHit(BtlTechBHit *hit) {
    BtlKiBlastData * __ptr32 __uptr rec = BtlKiBlast_GetOfHit(hit, 0, 0);
    f32 push = rec->push * 0xa00000p-20f * 0x97b425p-30f;
    s32 hits = rec->hits;

    if (hits > 0) {
        push /= hits;
    }
    return push;
}


f32 BtlKiBlast_GetPushOf(BtlTechBChr *chr, u32 kind) {
    BtlKiBlastData * __ptr32 __uptr rec = BtlKiBlast_Get(chr, kind);
    f32 push = rec->push * 0xa00000p-20f * 0x97b425p-30f;
    s32 hits = rec->hits;

    if (hits > 0) {
        push /= hits;
    }
    return push;
}


f32 BtlKiBlast_GetGuardPush(BtlTechBChr *chr) {
    BtlKiBlastData * __ptr32 __uptr rec = BtlKiBlast_GetCurrent(chr, 0);
    f32 push = rec->guardPush * 0xa00000p-20f * 0x97b425p-30f;
    s32 hits = rec->hits;

    if (hits > 0) {
        push /= hits;
    }
    return push;
}


f32 BtlKiBlast_GetGuardPushOfHit(BtlTechBHit *hit) {
    BtlKiBlastData * __ptr32 __uptr rec = BtlKiBlast_GetOfHit(hit, 0, 0);
    f32 push = rec->guardPush * 0xa00000p-20f * 0x97b425p-30f;
    s32 hits = rec->hits;

    if (hits > 0) {
        push /= hits;
    }
    return push;
}


f32 BtlKiBlast_GetGuardPushOf(BtlTechBChr *chr, u32 kind) {
    BtlKiBlastData * __ptr32 __uptr rec = BtlKiBlast_Get(chr, kind);
    f32 push = rec->guardPush * 0xa00000p-20f * 0x97b425p-30f;
    s32 hits = rec->hits;

    if (hits > 0) {
        push /= hits;
    }
    return push;
}




f32 BtlMoveParam_GetSpeed(BtlTechBChr *chr, s32 n) {
    f32 v = BtlChar_GetObj(chr)->move->speed[n] * 0xa00000p-20f * 0x97b425p-30f;

    switch (n) {
    case 15:
    case 19:
        break;
    case 4:
    case 5:
        v *= BtlChar_GetPos(chr)->unkAC;
        v *= BtlStat_GetSpeedScale(chr);
        break;
    default:
        v *= BtlStat_GetSpeedScale(chr);
        break;
    }
    if (0x9425ecp-18f < v) {
        v = 0x9425ecp-18f;
    }
    return v;
}


f32 BtlMoveParam_GetAccel(BtlTechBChr *chr, s32 n) {
    return BtlChar_GetObj(chr)->move->accel[n] * 0xa00000p-20f * 0x8e38e3p-25f * 0x91a2b3p-33f;
}


f32 BtlMoveParam_GetAngle58(BtlTechBChr *chr) {
    return BtlChar_GetObj(chr)->move->angle58 * 0xc90fdap-22f / 0xb40000p-16f;
}


f32 BtlMoveParam_GetHeight(BtlTechBChr *chr, s32 n) {
    return BtlChar_GetObj(chr)->move->height[n] * 0xa00000p-20f;
}


s32 BtlMoveParam_GetKiCost(BtlTechBChr *chr, s32 n) {
    s32 v = BtlChar_GetObj(chr)->move->kiCost[n] / 30;

    switch (n) {
    case 0:
    case 1:
    case 2:
        if (BtlMember_HasAbility(chr, 0x26)) {
            v = 0;
        } else if (BtlMember_HasAbility(chr, 0x25)) {
            v /= 2;
        }
        break;
    case 3:
        if (BtlMember_HasAbility(chr, 0x27)) {
            v /= 2;
        }
        break;
    }
    return v;
}


f32 BtlMoveParam_GetTurnRate(BtlTechBChr *chr, s32 n) {
    f32 v = BtlChar_GetObj(chr)->move->turnRate[n] * 0xc90fdap-22f / 0xb40000p-16f * 0x888888p-28f;

    if (n == 0) {
        v *= BtlChar_GetPos(chr)->unkAC;
    }
    return v;
}


f32 BtlMoveParam_GetTurnAccel(BtlTechBChr *chr, s32 n) {
    return BtlChar_GetObj(chr)->move->turnAccel[n] * 0xc90fdap-22f / 0xb40000p-16f * 0x888888p-28f;
}


f32 BtlMoveParam_GetTurnMax(BtlTechBChr *chr, s32 n) {
    return BtlChar_GetObj(chr)->move->turnMax[n] * 0xc90fdap-22f / 0xb40000p-16f;
}
# 996 "/tmp/bt3/src/battle/btl_tech_b.c"
s32 BtlSuper_GetHitCount(BtlTechBChr *chr, s32 slot) {
    s32 n = BtlSuper_GetShots(chr, slot);

    n *= BtlSuper_GetHitsB(chr, slot);
    n *= BtlSuper_GetHitsC(chr, slot);
    if (n > 0) {
        return n;
    }
    return 1;
}


u32 BtlSuper_GetFlagsA(BtlTechBChr *chr, s32 slot) {
    BtlSuperData * __ptr32 __uptr tbl = STC_super(chr);

    slot -= 2;
    return tbl->flagsA[slot];
}


u32 BtlSuper_GetFlags(BtlTechBChr *chr, s32 slot) {
    BtlSuperData * __ptr32 __uptr tbl = STC_super(chr);

    slot -= 2;
    return tbl->flags[slot];
}


s32 BtlSuper_GetId(BtlTechBChr *chr, s32 slot) {
    return STC_super(chr)->id[slot - 2];
}


s32 BtlSuper_GetUnk1E(BtlTechBChr *chr, s32 slot) {
    return STC_super(chr)->unk1E[slot - 2];
}


f32 BtlSuper_GetShotTime(BtlTechBChr *chr, s32 slot) {
    return STC_super(chr)->shotTime[slot - 2];
}


f32 BtlSuper_GetShotSpeed(BtlTechBChr *chr, s32 slot) {
    return STC_super(chr)->shotSpeed[slot - 2] * 0xa00000p-20f * 0x97b425p-30f;
}


f32 BtlSuper_GetShotTurnRate(BtlTechBChr *chr, s32 slot) {
    return STC_super(chr)->shotTurn[slot - 2] * 0xc90fdap-22f / 0xb40000p-16f * 0x888888p-28f;
}


f32 BtlSuper_GetShotUnk6C(BtlTechBChr *chr, s32 slot) {
    return STC_super(chr)->shotUnk6C[slot - 2];
}


s32 BtlSuper_GetUnk90(BtlTechBChr *chr, s32 slot) {
    return STC_super(chr)->unk90[slot - 2];
}


s32 BtlSuper_GetShots(BtlTechBChr *chr, s32 slot) {
    s32 n = STC_super(chr)->shots[slot - 2];

    if (n < 1) {
        n = 1;
    }
    return n;
}


s32 BtlSuper_GetHitsB(BtlTechBChr *chr, s32 slot) {
    s32 n = STC_super(chr)->hitsB[slot - 2];

    if (n < 1) {
        n = 1;
    }
    return n;
}


s32 BtlSuper_GetHitsC(BtlTechBChr *chr, s32 slot) {
    return STC_super(chr)->hitsC[slot - 2] + 1;
}


s32 BtlSuper_GetHitDirKind(BtlTechBChr *chr, s32 slot) {
    return STC_super(chr)->hitDirKind[slot - 2];
}


s32 BtlSuper_GetType(BtlTechBChr *chr, s32 slot) {
    return STC_super(chr)->type[slot - 2];
}


s32 BtlSuper_GetReact(BtlTechBChr *chr, s32 slot) {
    return STC_super(chr)->react[slot - 2];
}


s32 BtlSuper_GetReactAlt(BtlTechBChr *chr, s32 slot) {
    BtlSuperData * __ptr32 __uptr tbl = STC_super(chr);

    return tbl->reactAlt[slot - 2] > 0 ? tbl->reactAlt[slot - 2] : tbl->react[slot - 2];
}


s32 BtlSuper_GetReactS800(BtlTechBChr *chr, s32 slot) {
    return STC_super(chr)->reactS800[slot - 2];
}


s32 BtlSuper_GetReactAltS800(BtlTechBChr *chr, s32 slot) {
    BtlSuperData * __ptr32 __uptr tbl = STC_super(chr);

    return tbl->reactAltS800[slot - 2] > 0 ? tbl->reactAltS800[slot - 2] : tbl->reactS800[slot - 2];
}


s32 BtlSuper_GetUnk14D(BtlTechBChr *chr, s32 slot) {
    return STC_super(chr)->unk14D[slot - 2];
}


s32 BtlSuper_GetGuardKind(BtlTechBChr *chr, s32 slot) {
    return STC_super(chr)->guardKind[slot - 2];
}


s32 BtlSuper_GetHitSound(BtlTechBChr *chr, s32 slot, s32 alt) {
    return STC_super(chr)->hitSound[alt][slot - 2];
}


s32 BtlSuper_GetStepCount(BtlTechBChr *chr, s32 slot) {
    s32 n = STC_super(chr)->steps[slot - 2];

    if (n < 1) {
        n = 1;
    }
    return n;
}


f32 BtlSuper_GetPush(BtlTechBChr *chr, s32 slot) {
    return STC_super(chr)->push[slot - 2] * 0xa00000p-20f * 0x97b425p-30f;
}


f32 BtlSuper_GetGuardPush(BtlTechBChr *chr, s32 slot) {
    return STC_super(chr)->guardPush[slot - 2] * 0xa00000p-20f * 0x97b425p-30f;
}


static D64 WideBtlSuper_GetBaseDamage(BtlTechBChr *chr, s32 slot, s32 total) {
    D64 damage = STC_super(chr)->damage[slot - 2];

    damage=ScaleCombat64(chr,Port_NormalizeSuper(chr,slot,damage));
    switch (slot) {
    case 2:
    case 3:
        damage = ({ __auto_type __r2l50 = (BtlStat_GetBlast2DamageScale(chr)); __auto_type __r2l51 = (damage); DScale(__r2l51, __r2l50); });
        break;
    case 4:
        damage = ({ __auto_type __r2l52 = (BtlStat_GetUltimateDamageScale(chr)); __auto_type __r2l53 = (damage); DScale(__r2l53, __r2l52); });
        break;
    }
    if (!total) {
        damage /= BtlSuper_GetHitCount(chr, slot);
    }
    return damage;
}
s32 BtlSuper_GetBaseDamage(BtlTechBChr *chr, s32 slot, s32 total) {return DNative(WideBtlSuper_GetBaseDamage(chr,slot,total));}



static D64 WideBtlSuper_GetBaseGuardDamage(BtlTechBChr *chr, s32 slot, s32 total) {
    D64 damage = STC_super(chr)->guardDamage[slot - 2];

    damage=ScaleCombat64(chr,Port_NormalizeSuper(chr,slot,damage));
    switch (slot) {
    case 2:
    case 3:
        damage = ({ __auto_type __r2l54 = (BtlStat_GetBlast2DamageScale(chr)); __auto_type __r2l55 = (damage); DScale(__r2l55, __r2l54); });
        break;
    case 4:
        damage = ({ __auto_type __r2l56 = (BtlStat_GetUltimateDamageScale(chr)); __auto_type __r2l57 = (damage); DScale(__r2l57, __r2l56); });
        break;
    }
    if (!total) {
        damage /= BtlSuper_GetHitCount(chr, slot);
    }
    return damage;
}
s32 BtlSuper_GetBaseGuardDamage(BtlTechBChr *chr, s32 slot, s32 total) {return DNative(WideBtlSuper_GetBaseGuardDamage(chr,slot,total));}



s32 BtlSuper_GetKiCost(BtlTechBChr *chr, s32 slot) {
    s32 ki = STC_super(chr)->ki[slot - 2];

    if (BtlMember_HasAbility(chr, 0x2B)) {
        ki /= 2;
    }
    return ki;
}


s32 BtlSuper_GetRecoilDamage(BtlTechBChr *chr, s32 slot) {
    return STC_super(chr)->recoil[slot - 2];
}


s32 BtlSuper_GetDrain(BtlTechBChr *chr, s32 slot) {
    return STC_super(chr)->drain[slot - 2];
}


s32 BtlSuper_GetCooldownFrames(BtlTechBChr *chr, s32 slot) {
    return STC_super(chr)->cooldown[slot - 2] * 0xf00000p-19f;
}


s32 BtlSuper_GetChargeLimitFrames(BtlTechBChr *chr, s32 slot) {
    return STC_super(chr)->chargeLimit[slot - 2] * 0xf00000p-19f;
}


f32 BtlSuper_GetChargeScale(BtlTechBChr *chr, s32 slot) {
    return STC_super(chr)->chargeScale[slot - 2];
}


f32 BtlSuper_GetThrowAngleA(BtlTechBChr *chr, s32 slot) {
    return STC_super(chr)->throwAngleA[slot - 2] * 0xc90fdap-22f / 0xb40000p-16f;
}


f32 BtlSuper_GetThrowAngleB(BtlTechBChr *chr, s32 slot) {
    return STC_super(chr)->throwAngleB[slot - 2] * 0xc90fdap-22f / 0xb40000p-16f;
}


f32 BtlSuper_GetRushSpeed(BtlTechBChr *chr, s32 slot) {
    return STC_super(chr)->rushSpeed[slot - 2] * 0xa00000p-20f * 0x97b425p-30f;
}


s32 BtlSuper_GetThrowChara(BtlTechBChr *chr, s32 slot) {
    BtlTechBObj * __ptr32 __uptr obj = BtlChar_GetObj(chr);
    s32 i = slot - 2;
    BtlSuperData * __ptr32 __uptr tbl = STC_super(chr);
    s32 chara = tbl->throwChara[i];
    s32 alt = tbl->throwCharaAlt[i];

    if (obj->chara != chara) {
        if (chara >= 0x100 && (tbl->flags[i] & 0x40000000)) {
            if (BtlMember_GetActive(chr)->costume == 1) {
                return alt;
            }
        }
        return chara;
    }
    return alt;
}


s32 BtlSuper_GetThrowCostume(BtlTechBChr *chr, s32 slot) {
    BtlSuperData * __ptr32 __uptr tbl = STC_super(chr);

    slot -= 2;
    if (tbl->throwChara[slot] < 0x100) {
        if (tbl->flags[slot] & 0x40000000) {
            return BtlMember_GetActive(chr)->costume;
        }
        if (tbl->id[slot] == 0x27F) {
            return 1;
        }
    }
    return 0;
}


s32 BtlSuper_GetThrowGauge20(BtlTechBChr *chr, s32 slot) {
    BtlSuperData * __ptr32 __uptr tbl = STC_super(chr);

    slot -= 2;
    if (tbl->throwChara[slot] < 0x100) {
        if (tbl->flags[slot] & 0x40000000) {
            return BtlMember_GetActiveGauge(chr)->unk20;
        }
    }
    return 0;
}


s32 BtlSuper_GetUnk220(BtlTechBChr *chr, s32 slot) {
    return STC_super(chr)->unk220[slot - 2];
}


s32 BtlSuper_GetUnk223(BtlTechBChr *chr, s32 slot) {
    s32 n = STC_super(chr)->unk223[slot - 2];

    if (n < 0) {
        n = 999;
    }
    return n;
}


s32 BtlSuper_GetUnk226(BtlTechBChr *chr, s32 slot) {
    return STC_super(chr)->unk226[slot - 2];
}


s32 BtlSuper_GetPromptRowIndex(BtlTechBChr *chr, s32 slot) {
    return STC_super(chr)->promptRow[slot - 2];
}


BtlTechBPromptRow *BtlSuper_GetPromptRow(BtlTechBChr *chr, s32 slot) {
    return &gBtlChars->promptRows[BtlSuper_GetPromptRowIndex(chr, slot)];
}


s32 BtlSuper_GetUnk165(BtlTechBChr *chr, s32 slot) {
    return STC_super(chr)->unk165[slot - 2];
}


s32 BtlSuper_GetLastStep(BtlTechBChr *chr, s32 slot) {
    s32 n = STC_super(chr)->lastStep[slot - 2];

    if (n < 0) {
        n = BtlSuper_GetStepCount(chr, slot) - 1;
    }
    return n;
}


s32 BtlSuper_GetFrames22C(BtlTechBChr *chr, s32 slot) {
    return STC_super(chr)->time22C[slot - 2] * 0xf00000p-19f;
}


s32 BtlSuper_GetFrames238(BtlTechBChr *chr, s32 slot) {
    return STC_super(chr)->time238[slot - 2] * 0xf00000p-19f;
}
# 1361 "/tmp/bt3/src/battle/btl_tech_b.c"
static D64 super_damage(BtlTechBChr *chr,s32 slot,s32 guard,s32 total,int directBase) {
    u32 flags = BtlSuper_GetFlags(chr, slot);
    D64 damage;

    if (directBase>=0) {
        damage=directBase;
    } else if (guard) {
        damage = WideBtlSuper_GetBaseGuardDamage(chr, slot, total);
    } else {
        damage = WideBtlSuper_GetBaseDamage(chr, slot, total);
    }
    damage = DRound(damage);
    if (BtlChar_TestFlag(chr, 0xA4)) {
        {extern int DFShotPercent(int); int pct=DFShotPercent(*(int * __ptr32 __uptr )chr);
        damage = DRound(DRatio(damage,pct,100));}
    }
    if (BtlChar_TestFlag(chr, 6) && slot != 4) {
        damage = DRound(DAdd(damage,damage/5));
    }
    if (BtlChar_TestFlag(chr, 0x9C)) {
        damage = DRound(DAdd(damage,damage/10));
    }
    if ((flags & 0x8000) && BtlChar_TestFlag(chr, 0x98)) {
        damage = DRound(({ __auto_type __r2l58 = (DRatio(damage,3,10)); __auto_type __r2l59 = (damage); DAdd(__r2l59, __r2l58); }));
    }
    damage = DReal((double)((float)damage + (float)damage * (chr->techCharge * (BtlSuper_GetChargeScale(chr, slot) - 0x800000p-23f))));
    if (flags & 0x10) {
        if (BtlOpp_HasAbility(chr, 0x37)) {
            damage = 1;
        }
    }
    switch (BtlSuper_GetId(chr, slot)) {
    case 0x268:
        switch (chr->unkE5C) {
        case 1:
            damage = DAdd(damage,damage/2);
            break;
        case 2:
            damage = ({ __auto_type __r2l60 = (DRatio(damage,13,10)); __auto_type __r2l61 = (damage); DAdd(__r2l61, __r2l60); });
            break;
        case 3:
            damage = ({ __auto_type __r2l62 = (DRatio(damage,25,10)); __auto_type __r2l63 = (damage); DAdd(__r2l63, __r2l62); });
            break;
        }
        damage = DRound(damage);
        break;
    case 0x2CD:
        damage = DRound(({ __auto_type __r2l64 = (DRatio(damage,chr->unkE60,5)); __auto_type __r2l65 = (damage); DAdd(__r2l65, __r2l64); }));
        break;
    case 0x2D5:
        damage = DRound(({ __auto_type __r2l66 = (BtlOpp_GetUnk20F318(chr)); __auto_type __r2l67 = (damage); DScale(__r2l67, __r2l66); }));
        break;
    }
    if (slot == 4 && directBase<0) {
        if (BtlMember_HasAbility(chr, 0x6F)) {
            damage = DRound(DAdd(damage,damage/5));
        }
    }
    if (directBase<0 && !Port_StoryActive() && BtlMember_HasAbility(chr, 0x77)) {
        damage = ScaleCombat64(chr,999999) / BtlSuper_GetHitCount(chr, slot);
    }

    {extern int Port_AssistDamage(int,int,int);if(!total)damage=Port_AssistDamage(*(int* __ptr32 __uptr )chr,slot,DNative(damage));}

    return damage;
}

s32 BtlSuper_GetDamage(BtlTechBChr *chr,s32 slot,s32 guard,s32 total){
    return DNative(super_damage(chr,slot,guard,total,-1));
}




int Port_SatanBuuRushTotal(void *fighter,int costume){
    BtlTechBChr * __ptr32 __uptr chr=fighter;
    BtlTechBMember * __ptr32 __uptr member=BtlMember_GetActive(chr);
    int mode=Port_BattleScaleMode();
    int base;
    extern long long Port_CharaPowerValue(int,int);
    if(!Port_CombatLocal()||Port_StoryActive()||!member||member->chara!=55)return -1;
    base=BtlChar_GetObj(chr)->super->damage[2];
    if(mode==3)base=MD_Offense(112,costume,base);
    else if(base>0)base=({ __auto_type __r2l88 = (({ __auto_type __r2l68 = (mode); __auto_type __r2l69 = (Port_CharaPowerValue(112,costume)); PS_Strength(__r2l69, __r2l68); })); MD_FloatScale(12000, __r2l88); });
    return DNative(super_damage(chr,4,0,1,base));
}
int Port_SatanBuuRushCap(int costume){
    return Port_BattleScaleMode()==3?MD_Offense(112,costume,15000):15000;
}



void BtlSuper_GetStagePlacement(BtlTechBChr *chr, s32 slot, s32 n, Vec4 *pos, Vec4 *rot) {
    s32 stage = Battle_GetStage();
    extern int Port_IsAddedStage(int);
    /* Added maps do not add rows to the character's native technique files.
       Their own stage placement is applied by BtlChar_PlaceRelative. */
    if(Port_IsAddedStage(stage))stage=0;
    Vec4_Set(pos,0.f,0.f,0.f,1.f);
    Vec4_Set(rot,0.f,0.f,0.f,0.f);
    if((u32)n>=5)return;
    BtlTechPlaceTbl * __ptr32 __uptr tbl;

    if ((u32)(slot - 2) < 3 && (tbl = chr->place[slot - 2]) != 0) {
        pos->x = tbl->rec[stage * 5 + n].x;
        pos->y = tbl->rec[stage * 5 + n].y;
        pos->z = tbl->rec[stage * 5 + n].z;
        pos->w = 0x800000p-23f;
        rot->x = 0x0p0f;
        rot->y = tbl->rec[stage * 5 + n].yaw * 0xc90fdap-22f / 0xb40000p-16f;
        rot->z = 0x0p0f;
        rot->w = 0x0p0f;
    }
}


s32 BtlSuper_IsThrow(BtlTechBChr *chr, s32 slot) {
    if (BtlSuper_GetReact(chr, slot) == 0x22 || BtlSuper_GetReactAlt(chr, slot) == 0x22 || BtlSuper_GetReactS800(chr, slot) == 0x22) {
        return 1;
    }
    return BtlSuper_GetReactAltS800(chr, slot) == 0x22;
}




s32 BtlSkill_GetHitCount(BtlTechBChr *chr, s32 slot) {
    s32 n = BtlSkill_GetShots(chr, slot);

    n *= BtlSkill_GetHitsB(chr, slot);
    n *= BtlSkill_GetHitsC(chr, slot);
    return n;
}


u32 BtlSkill_GetFlagsA(BtlTechBChr *chr, s32 slot) {
    BtlSkillData * __ptr32 __uptr tbl = STC_skill(chr);

    return tbl->flagsA[slot];
}


u32 BtlSkill_GetFlags(BtlTechBChr *chr, s32 slot) {
    BtlSkillData * __ptr32 __uptr tbl = STC_skill(chr);

    return tbl->flags[slot];
}


s32 BtlSkill_GetId(BtlTechBChr *chr, s32 slot) {
    return STC_skill(chr)->id[slot];
}


s32 BtlSkill_GetUnk14(BtlTechBChr *chr, s32 slot) {
    return STC_skill(chr)->unk14[slot];
}


f32 BtlSkill_GetShotTime(BtlTechBChr *chr, s32 slot) {
    return STC_skill(chr)->shotTime[slot];
}


f32 BtlSkill_GetShotSpeed(BtlTechBChr *chr, s32 slot) {
    return STC_skill(chr)->shotSpeed[slot] * 0xa00000p-20f * 0x97b425p-30f;
}


f32 BtlSkill_GetShotTurnRate(BtlTechBChr *chr, s32 slot) {
    return STC_skill(chr)->shotTurn[slot] * 0xc90fdap-22f / 0xb40000p-16f * 0x888888p-28f;
}


f32 BtlSkill_GetShotUnk30(BtlTechBChr *chr, s32 slot) {
    return STC_skill(chr)->shotUnk30[slot];
}


s32 BtlSkill_GetUnk38(BtlTechBChr *chr, s32 slot) {
    return STC_skill(chr)->unk38[slot];
}


s32 BtlSkill_GetShots(BtlTechBChr *chr, s32 slot) {
    s32 n = STC_skill(chr)->shots[slot];

    if (n < 1) {
        n = 1;
    }
    return n;
}


s32 BtlSkill_GetHitsB(BtlTechBChr *chr, s32 slot) {
    s32 n = STC_skill(chr)->hitsB[slot];

    if (n < 1) {
        n = 1;
    }
    return n;
}


s32 BtlSkill_GetHitsC(BtlTechBChr *chr, s32 slot) {
    return STC_skill(chr)->hitsC[slot] + 1;
}


s32 BtlSkill_GetHitDirKind(BtlTechBChr *chr, s32 slot) {
    return STC_skill(chr)->hitDirKind[slot];
}


s32 BtlSkill_GetSequence(BtlTechBChr *chr, s32 slot) {
    return STC_skill(chr)->sequence[slot];
}


s32 BtlSkill_GetUnk9E(BtlTechBChr *chr, s32 slot) {
    return STC_skill(chr)->unk9E[slot];
}


s32 BtlSkill_GetStatKind(BtlTechBChr *chr, s32 slot) {
    return STC_skill(chr)->statKind[slot];
}


s32 BtlSkill_GetReact(BtlTechBChr *chr, s32 slot) {
    return STC_skill(chr)->react[slot];
}


s32 BtlSkill_GetReactS800(BtlTechBChr *chr, s32 slot) {
    BtlSkillData * __ptr32 __uptr tbl = STC_skill(chr);

    s32 react = tbl->reactS800[slot];

    if (react > 0) {
        return react;
    }
    return tbl->react[slot];
}


s32 BtlSkill_GetHitSound(BtlTechBChr *chr, s32 slot) {
    return STC_skill(chr)->hitSound[slot];
}


f32 BtlSkill_GetPush(BtlTechBChr *chr, s32 slot) {
    BtlSkillData * __ptr32 __uptr tbl = STC_skill(chr);

    return tbl->push[slot] / BtlSkill_GetHitCount(chr, slot);
}


f32 BtlSkill_GetGuardPush(BtlTechBChr *chr, s32 slot) {
    BtlSkillData * __ptr32 __uptr tbl = STC_skill(chr);

    return tbl->guardPush[slot] / BtlSkill_GetHitCount(chr, slot);
}


s32 BtlSkill_GetDamage(BtlTechBChr *chr, s32 slot, s32 total) {
    s32 damage = STC_skill(chr)->damage[slot];

    damage=Port_CombatScaleDamage(chr,Port_NormalizeSkill(chr,damage));
    if (!total) {
        damage /= BtlSkill_GetHitCount(chr, slot);
    }
    return damage;
}


s32 BtlSkill_GetGuardDamage(BtlTechBChr *chr, s32 slot, s32 total) {
    s32 damage = STC_skill(chr)->guardDamage[slot];

    damage=Port_CombatScaleDamage(chr,Port_NormalizeSkill(chr,damage));
    if (!total) {
        damage /= BtlSkill_GetHitCount(chr, slot);
    }
    return damage;
}


s32 BtlSkill_GetBlastCost(BtlTechBChr *chr, s32 slot) {
    s32 n = STC_skill(chr)->stocks[slot];

    if (BtlMember_HasAbility(chr, 0x15)) {
        n--;
    }
    if (n < 1) {
        n = 1;
    }
    return n * 100000;
}


s32 BtlSkill_GetStatLevel0(BtlTechBChr *chr, s32 slot) {
    return STC_skill(chr)->statLevel0[slot];
}


s32 BtlSkill_GetStatLevel2(BtlTechBChr *chr, s32 slot) {
    return STC_skill(chr)->statLevel2[slot];
}


s32 BtlSkill_GetStatLevel1(BtlTechBChr *chr, s32 slot) {
    return STC_skill(chr)->statLevel1[slot];
}


s32 BtlSkill_GetStatLevel3(BtlTechBChr *chr, s32 slot) {
    return STC_skill(chr)->statLevel3[slot];
}


s32 BtlSkill_GetFrames(BtlTechBChr *chr, s32 slot) {
    return STC_skill(chr)->time[slot] * 0xf00000p-19f;
}


s32 BtlSkill_GetHealthChange(BtlTechBChr *chr, s32 slot) {
    BtlSkillData * __ptr32 __uptr tbl = STC_skill(chr);

    return BtlMember_GetActiveGauge(chr)->healthMax * tbl->healthPct[slot] / 100;
}


s32 BtlSkill_GetKiChange(BtlTechBChr *chr, s32 slot) {
    return STC_skill(chr)->ki[slot];
}


s32 BtlSkill_GetValF(BtlTechBChr *chr, s32 slot) {
    return STC_skill(chr)->valF[slot];
}


s32 BtlSkill_GetValE(BtlTechBChr *chr, s32 slot) {
    return STC_skill(chr)->valE[slot];
}
# 1707 "/tmp/bt3/src/battle/btl_tech_b.c"
void BtlGame_Reset(void) {
    PauseMenu_Reset();
    BtlPause_Reset();
    Hud_Reset();
    BtlSeq_Reset();
    if (BattleReplay_IsActive()) {
        gBtlGameReplayActive = 1;
    } else {
        gBtlGameReplayActive = 0;
    }
}


void BtlGame_Init(void) {
    Hud_Init();
    PauseMenu_Init();
    if (Battle_IsSplitScreen()) {
        BtlPause_Init(2);
    } else {
        BtlPause_Init(1);
    }
    BtlSeq_Init();
}


void BtlGame_Term(void) {
    Hud_Term();
    PauseMenu_Term();
    BtlPause_Term();
    BtlSeq_Term();
}


void BtlGame_PreUpdate(void) {
    Hud_PreUpdate();
    BtlSeq_PreUpdate();
}


s32 BtlGame_Update(void) {
    return BtlSeq_Update();
}

D64 RushBase64(void *p,int slot){return super_damage(p,slot,0,1,-1);}
