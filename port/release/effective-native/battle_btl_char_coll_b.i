extern int Ui17(int,int,int,int);
# 1 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_char_coll_b.c"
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
# 1 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_char_coll_b.c" 2
# 1 "port/include/mod_combat_damage.h" 1




int Port_CombatDamageFrom(void *victim, int amount, int flags, int attacker);
# 2 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_char_coll_b.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 3 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_char_coll_b.c" 2

# 1 "port/include/mod_grab_interrupt.h" 1




int Port_GrabThirdParty(int source, int target);
void Port_GrabRecoil(int source, int target, int reaction, float push);
int Port_GrabInterrupted(int actor);
void Port_GrabClearInterruption(int actor);
# 5 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_char_coll_b.c" 2
# 1 "port/include/plat_stages.h" 1
# 13 "port/include/plat_stages.h"
void PortStages_Init(void);
int PortStages_ImportedArena(int stage);
int PortStages_Count(void);
const char *PortStages_File(int stage);
const char *PortStages_Name(int index);


int Port_IsAddedStage(int id);
int PortStages_IsOtherWorldTournament(int id);
int PortStages_GrandTournamentIsland(void);


int PortStages_Alias(const char *rel, char *out, unsigned n);
int PortStages_Find(const char *name);


extern char gPortStageNames[128][64];
extern int gPortExtraStageCount;
extern int gPortExtraStages[128];
# 6 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_char_coll_b.c" 2

# 1 "include/battle/btl_char_coll.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/btl_char_coll.h" 2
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
# 6 "include/battle/btl_char_coll.h" 2
# 23 "include/battle/btl_char_coll.h"
typedef struct BtlCollOwner {
              s32 side;
              s32 slot;

} BtlCollOwner;


typedef struct BtlCollAtk {
               u8 unk0[0x10];
               s16 side;
               u8 unk12[0x18 - 0x12];
               s16 kind;
               u8 unk1A[0x41 - 0x1A];
               u8 hits;
} BtlCollAtk;



typedef struct BtlCollHit {
               s32 ownerId;
               s32 unk4;
               s32 unk8;
               s32 type;
               u8 unk10[0x10];
               Vec4 pos;
               u8 unk30[0x10];
               Vec4 vel;
               s32 flags;
               s32 unk54;

               u8 unk58[0xC];
               BtlCollOwner * __ptr32 __uptr owner;
               BtlCollAtk * __ptr32 __uptr atk;
} BtlCollHit;


typedef struct BtlCollGauge {
               s32 health;
               u8 unk4[0x20 - 0x4];
               s32 unk20;
} BtlCollGauge;


typedef struct BtlCollVec {
    f32 x, y, z, w;
} __attribute__((aligned(8))) BtlCollVec;

typedef struct BtlCollPose {
               Vec4 pos;
               Vec4 rot;
               Vec4 unk20;
               u8 unk30[0x50];
               Vec4 unk80;
               f32 unk90;
               f32 yaw;
               f32 unk98;
               f32 velY;
               u8 unkA0[0x10];
               BtlCollVec groundPos;
               BtlCollVec groundNrm;
               s32 groundFlags;
} BtlCollPose;


typedef struct BtlCollGround {
               BtlCollVec pos;
               BtlCollVec nrm;
               s32 flags;
} BtlCollGround;


typedef struct BtlCollObjWork {
                  u8 unk0[0x18020];
                  s32 hitFlags;
                  u8 unk18024[0xC];
                  BtlCollGround ground;
                  u8 unk18058[0x8];
                  s32 unk18060;
} BtlCollObjWork;


typedef struct BtlCollObj {
                 u8 unk0[0xCAC];
                 s8 unkCAC;
                 s8 unkCAD;
                 u8 unkCAE[0x1660 - 0xCAE];
                 BtlCollObjWork * __ptr32 __uptr work;
} BtlCollObj;



typedef struct BtlCollThrow {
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
} BtlCollThrow;


typedef struct BtlCollReact {
               s32 id;

               s32 unk4[2];
               s32 back;

               s32 unk10[2];
               s32 unk18;
               f32 dirYaw;
               f32 faceYaw;
               f32 unk24;
               s32 unk28[2];
               s32 stun;
               s32 unk34;
               s32 unk38;
               s32 unk3C[2];
               s32 slot;
} BtlCollReact;


typedef struct BtlCollChr {
                 s32 side;
                 s32 pad;
                 s32 unk8;
                 s32 objId;
                 BtlCollPose pose;
                 u8 unkE8[0xE00 - 0xE8];
                 s32 dodgeA;
                 s32 dodgeB;
                 s32 unkE08;
                 s32 unkE0C;
                 s32 unkE10;
                 s32 unkE14;
                 s32 noFlinch;
                 u8 unkE1C[0xE44 - 0xE1C];
                 f32 unkE44;
                 u8 unkE48[0xE90 - 0xE48];
                 BtlCollThrow thr;
                 u8 unkEF8[0xF40 - 0xEF8];
                 s32 unkF40;
                 u8 unkF44[0xFB0 - 0xF44];
                 BtlCollReact react;
                 u8 unkFF8[0x106C - 0xFF8];
                 s32 unk106C;
                 s32 unk1070;
                 s32 unk1074;
                 u8 unk1078[0x1288 - 0x1078];
                 u64 actBits;
                 s32 unk1290;
                 s32 unk1294;
                 u8 unk1298[0x1360 - 0x1298];
                 Vec4 deflectDir;
                 u8 unk1370[0x1600 - 0x1370];
} BtlCollChr;

void BtlColl_Update(void);
void BtlColl_UpdateFrozen(BtlCollChr *chr);
s32 BtlColl_GetGuardKind(BtlCollChr *chr);
s32 BtlColl_IsGuarding(BtlCollChr *chr);
s32 BtlColl_StartThrow(BtlCollChr *atk, BtlCollChr *def, s32 slot, u32 techFlags);
s32 BtlColl_IsFacing(BtlCollChr *chr, f32 yaw);
f32 BtlColl_GetHitDir(BtlCollChr *chr, BtlCollHit *hit, Vec4 *outDir);
void BtlColl_PlayHitSound(BtlCollChr *chr, BtlCollHit *hit, u32 kind);
s32 BtlColl_GuardBlast(BtlCollChr *chr, BtlCollHit *hit);
s32 BtlColl_GuardStrike(BtlCollChr *chr, BtlCollHit *hit);
s32 BtlColl_GuardRush(BtlCollChr *chr, BtlCollHit *hit);
s32 BtlColl_HitByBlast(BtlCollChr *chr, BtlCollHit *hit);
s32 BtlColl_HitByStrike(BtlCollChr *chr, BtlCollHit *hit);
void BtlColl_ApplyRushHit(BtlCollChr *chr, BtlCollChr *atk, BtlCollHit *hit, s32 react, f32 yaw, s32 front, Vec4 *dir);
void BtlColl_ApplyRushNoFlinch(BtlCollChr *chr, BtlCollChr *atk, BtlCollHit *hit, f32 yaw, s32 front);
s32 BtlColl_StartRushCatch(BtlCollChr *chr, BtlCollChr *atk, BtlCollHit *hit, s32 react, f32 yaw);
s32 BtlColl_HitByRush(BtlCollChr *chr, BtlCollHit *hit);
s32 BtlColl_TryDodge(s32 objId, BtlCollHit *hit);
s32 BtlColl_TryDeflect(s32 objId, BtlCollHit *hit);
s32 BtlColl_TryReflect(s32 objId, BtlCollHit *hit);
s32 BtlColl_TryAbsorb(s32 objId, BtlCollHit *hit);
s32 BtlColl_TryGuard(s32 objId, BtlCollHit *hit);
s32 BtlColl_Hit(s32 objId, BtlCollHit *hit);
void BtlColl_PlayContactSound(BtlCollHit *hit);
void BtlColl_UpdateGround(BtlCollChr *chr);
void BtlColl_ClearActionBits(BtlCollChr *chr);
void BtlColl_AddActionBit(BtlCollChr *chr, s32 action);
void BtlColl_SetUnk1294(BtlCollChr *chr, s32 v);
void BtlColl_SetFramesToReach(BtlCollChr *chr, f32 scale);
void BtlColl_NextPoolMember(BtlCollChr *chr);
# 8 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_char_coll_b.c" 2

extern int Port_PowerArmorTier(int,int);
# 23 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_char_coll_b.c"
extern Vec4 D_002EC2A0;

extern s32 BtlChar_GetCount(void);
extern BtlCollChr *BtlChar_Get(s32 i);
extern BtlCollChr *BtlChar_FindByObjId(s32 objId);
extern BtlCollObj *BtlChar_GetObj(BtlCollChr *chr);
extern BtlCollPose *BtlChar_GetPos(BtlCollChr *chr);
extern s32 BtlChar_IsFrozen(BtlCollChr *chr);
extern s32 BtlChar_IsFree(BtlCollChr *chr);
extern s32 BtlChar_IsDead(BtlCollChr *chr);
extern s32 BtlChar_FrameMod(s32 n);
extern s32 BtlChar_IsStage4Or27(void);
extern f32 BtlChar_RingOutHeight(void);
extern void BtlChar_AddStageTimer(f32 seconds);
extern void BtlChar_Vibrate(BtlCollChr *chr, f32 power, f32 seconds);
extern void BtlChar_PlayVoice(BtlCollChr *chr, s32 kind);
extern s32 BtlChar_TestFlag(BtlCollChr *chr, s32 flag);
extern void BtlChar_SetFlag(BtlCollChr *chr, s32 flag);
extern void BtlChar_SetHeldFlag(BtlCollChr *chr, s32 flag);
extern void BtlChar_ClearFlag(BtlCollChr *chr, s32 flag);
extern s32 BtlInput_IsHeld(BtlCollChr *chr, u32 mask);
extern void ChrCam_AddShake(BtlCollChr *chr, f32 strength, f32 time);
extern void BtlCharApi_ShakeCamsNear(Vec4 *pos, f32 near, f32 far, f32 strength, f32 time);
extern void BtlCharApi_RumbleNear(Vec4 *pos, f32 near, f32 far, f32 power, f32 time);
extern void BtlEvent_Raise(s32 side, s32 ev);
extern f32 BtlUtil_WrapAngle(f32 a);
extern f32 BtlUtil_LengthXZ(Vec4 *v);

extern void Vec4_Copy(Vec4 *dst, Vec4 *src);
extern void Vec4_Sub(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec4_Scale(Vec4 *dst, Vec4 *src, f32 k);
extern f32 Vec3_Length(Vec4 *v);
extern void Vec3_Normalize(Vec4 *dst, Vec4 *src);
extern f32 Port_atan2f(f32 y, f32 x);

extern s32 BtlColl_GetGuardKind(BtlCollChr *chr);

extern s32 BtlAnim_GetId(BtlCollChr *chr);
extern u32 BtlAnim_GetFlags(s32 state);
extern f32 BtlAnim_GetFrame(BtlCollChr *chr);
extern f32 BtlAnim_GetLength(BtlCollChr *chr);
extern f32 BtlAnim_GetStep(BtlCollChr *chr);
extern BtlCollGauge *BtlMember_GetActiveGauge(BtlCollChr *chr);
extern s32 BtlMember_Damage(BtlCollChr *chr, s32 damage, s32 flags);
extern s32 BtlMember_AddKi(BtlCollChr *chr, s32 n);
extern void BtlMember_AddBlast(BtlCollChr *chr, s32 n);
extern void BtlMember_AddMaxPower(BtlCollChr *chr, s32 n);
extern s32 BtlMember_HasAbility(BtlCollChr *chr, s32 n);
extern void BtlChar_SetFxBit(BtlCollChr *chr, s32 n);
extern void BtlChar_GetSnapDelta(BtlCollChr *chr, Vec4 *out, s32 arg2, s32 arg3);
extern void BtlCharSnd_RequestAt(Vec4 *pos, s32 arg1, s32 sound, f32 near, f32 far);
extern void BtlCharSnd_PlayCommon(BtlCollChr *chr, s32 sound);
extern s32 BtlChar_IsFlagRaised(BtlCollChr *chr, s32 flag);
extern void BtlChar_RaiseFirstClash(BtlCollChr *chr);
extern void BtlOpp_GetDelta(BtlCollChr *chr, Vec4 *out);
extern f32 BtlOpp_GetYawFromFacing(BtlCollChr *chr);
extern f32 BtlOpp_GetHalfHeightDiff(BtlCollChr *chr);
extern void BtlMove_SetImpulseDir(BtlCollChr *chr, Vec4 *dir, f32 power);
extern s32 BtlAct_GetCurrent(BtlCollChr *chr);
extern s32 BtlAct_IsTechniqueId(s32 action);
extern s32 BtlAct_GetCurrentClass(BtlCollChr *chr);
extern s32 BtlAct_TestPoweredSkill(BtlCollChr *chr, s32 mask);
extern f32 BtlCharApi_GetHeight(s32 objId);
extern void BtlCharApi_GetNodePos(s32 objId, s32 node, Vec4 *out);
extern s32 BtlParam_GetFlags(BtlCollChr *chr);
extern s32 BtlParam_GetUnk2(BtlCollChr *chr);
extern f32 BtlParam_GetUnkC7Scale(BtlCollChr *chr);
extern s32 BtlObjAnim_QueryEvent(BtlCollObj *obj, u64 arg1, s32 arg2, s32 arg3);
extern s32 BtlStage_GetWaterLevel(f32 *height);
extern s32 EftHit_GetHitCount(BtlCollHit *hit);


extern s32 BtlKiBlast_GetFlagsOfHit(BtlCollHit *hit);
extern s32 BtlKiBlast_GetDamageOfHit(BtlCollHit *hit);
extern s32 BtlKiBlast_GetGuardDamageOfHit(BtlCollHit *hit);
extern s32 BtlKiBlast_GetKiCostOfHit(BtlCollHit *hit);
extern s32 BtlKiBlast_GetReactOfHit(BtlCollHit *hit);
extern s32 BtlKiBlast_GetReactS800OfHit(BtlCollHit *hit);
extern s32 BtlKiBlast_GetReactS4000OfHit(BtlCollHit *hit);
extern s32 BtlKiBlast_GetReactS200OfHit(BtlCollHit *hit);
extern s32 BtlKiBlast_GetTypeOfHit(BtlCollHit *hit);
extern f32 BtlKiBlast_GetPushOfHit(BtlCollHit *hit);
extern f32 BtlKiBlast_GetGuardPushOfHit(BtlCollHit *hit);


extern s32 BtlSuper_GetFlagsA(BtlCollChr *chr, s32 slot);
extern u32 BtlSuper_GetFlags(BtlCollChr *chr, s32 slot);
extern s32 BtlSuper_GetId(BtlCollChr *chr, s32 slot);
extern s32 BtlSuper_GetUnk1E(BtlCollChr *chr, s32 slot);
extern s32 BtlSuper_GetShots(BtlCollChr *chr, s32 slot);
extern s32 BtlSuper_GetHitsB(BtlCollChr *chr, s32 slot);
extern s32 BtlSuper_GetHitDirKind(BtlCollChr *chr, s32 slot);
extern s32 BtlSuper_GetType(BtlCollChr *chr, s32 slot);
extern s32 BtlSuper_GetReact(BtlCollChr *chr, s32 slot);
extern s32 BtlSuper_GetReactAlt(BtlCollChr *chr, s32 slot);
extern s32 BtlSuper_GetReactS800(BtlCollChr *chr, s32 slot);
extern s32 BtlSuper_GetReactAltS800(BtlCollChr *chr, s32 slot);
extern s32 BtlSuper_GetUnk14D(BtlCollChr *chr, s32 slot);
extern s32 BtlSuper_GetGuardKind(BtlCollChr *chr, s32 slot);
extern s32 BtlSuper_GetHitSound(BtlCollChr *chr, s32 slot, s32 alt);
extern s32 BtlSuper_GetStepCount(BtlCollChr *chr, s32 slot);
extern f32 BtlSuper_GetPush(BtlCollChr *chr, s32 slot);
extern f32 BtlSuper_GetGuardPush(BtlCollChr *chr, s32 slot);
extern s32 BtlSuper_GetKiCost(BtlCollChr *chr, s32 slot);
extern s32 BtlSuper_GetRecoilDamage(BtlCollChr *chr, s32 slot);
extern f32 BtlSuper_GetThrowAngleA(BtlCollChr *chr, s32 slot);
extern f32 BtlSuper_GetThrowAngleB(BtlCollChr *chr, s32 slot);
extern s32 BtlSuper_GetThrowChara(BtlCollChr *chr, s32 slot);
extern s32 BtlSuper_GetThrowCostume(BtlCollChr *chr, s32 slot);
extern s32 BtlSuper_GetThrowGauge20(BtlCollChr *chr, s32 slot);
extern s32 BtlSuper_GetUnk220(BtlCollChr *chr, s32 slot);
extern s32 BtlSuper_GetUnk226(BtlCollChr *chr, s32 slot);
extern s32 BtlSuper_GetLastStep(BtlCollChr *chr, s32 slot);
extern s32 BtlSuper_GetDamage(BtlCollChr *chr, s32 slot, s32 arg2, s32 arg3);


extern u32 BtlSkill_GetFlags(BtlCollChr *chr, s32 slot);
extern s32 BtlSkill_GetHitDirKind(BtlCollChr *chr, s32 slot);
extern s32 BtlSkill_GetReact(BtlCollChr *chr, s32 slot);
extern s32 BtlSkill_GetReactS800(BtlCollChr *chr, s32 slot);
extern s32 BtlSkill_GetHitSound(BtlCollChr *chr, s32 slot);
extern f32 BtlSkill_GetPush(BtlCollChr *chr, s32 slot);
extern f32 BtlSkill_GetGuardPush(BtlCollChr *chr, s32 slot);
extern s32 BtlSkill_GetDamage(BtlCollChr *chr, s32 slot, s32 arg2);
extern s32 BtlSkill_GetGuardDamage(BtlCollChr *chr, s32 slot, s32 arg2);
extern s32 BtlSkill_GetFrames(BtlCollChr *chr, s32 slot);


s32 BtlColl_StartThrow(BtlCollChr *atk, BtlCollChr *def, s32 slot, u32 techFlags) {

    extern int Port_ChangeLocal(void); if(Port_PowerArmorTier(atk->side,def->side)>=2 && !(slot==4 && BtlSuper_GetId(atk,slot)==640 && Port_ChangeLocal()))return 0;

    s32 pick = 0;
    s32 back;
    f32 yaw;

    if (atk->react.id >= 3) {
        return 0;
    }
    if (BtlChar_IsDead(atk)) {
        return 0;
    }
    if (BtlChar_IsDead(def)) {
        return 0;
    }
    if (!BtlChar_TestFlag(atk, 3)) {
        return 0;
    }
    BtlChar_SetFlag(atk, 0x72);
    atk->thr.tech = BtlSuper_GetId(atk, slot);
    atk->thr.atkSide = atk->side;
    atk->thr.defSide = def->side;
    atk->thr.slot = slot;
    atk->thr.unk10 = BtlSuper_GetStepCount(atk, slot);
    atk->thr.unk20 = BtlSuper_GetThrowChara(atk, slot);
    atk->thr.unk24 = BtlSuper_GetThrowCostume(atk, slot);
    atk->thr.unk28 = BtlSuper_GetThrowGauge20(atk, slot);
    atk->thr.unk2C = BtlSuper_GetUnk226(atk, slot);
    atk->thr.unk18 = BtlSuper_GetUnk220(atk, slot);
    atk->thr.unk1C = BtlSuper_GetLastStep(atk, slot);
    BtlChar_SetFlag(atk, 0x94);
    atk->react.faceYaw = BtlChar_GetPos(atk)->yaw;
    atk->react.unk24 = 0x0p0f;
    back = 0;
    if (techFlags & 0x10000000) {
        back = 1;
    }
    if (techFlags & 0x400) {
        pick = BtlChar_FrameMod(2) != 0;
    }
    atk->thr.unk34 = pick;
    atk->thr.unk14 = BtlSuper_GetUnk14D(atk, slot);
    if (techFlags & 0x400000) {
        atk->thr.unk30 = 1;
        atk->thr.unk60 = BtlSuper_GetThrowAngleA(atk, slot);
        atk->thr.unk64 = BtlSuper_GetThrowAngleB(atk, slot);
    } else {
        atk->thr.unk30 = 0;
        atk->thr.unk60 = 0x0p0f;
        atk->thr.unk64 = 0x0p0f;
    }
    atk->thr.unk40 = 0;
    if (BtlSuper_GetFlagsA(atk, slot) & 0x2000000) {
        atk->thr.unk40 = 1;
    }
    atk->thr.unk44 = 0;
    atk->thr.unk48 = 0;
    if (techFlags & 0x2000) {
        if (BtlMember_GetActiveGauge(atk)->unk20 == 0) {
            atk->thr.unk48 = 1;
        }
    }
    atk->thr.unk4C = 0;
    if (techFlags & 0x80000) {
        if (BtlMember_GetActiveGauge(def)->unk20 == 0) {
            atk->thr.unk4C = 1;
        }
    }
    atk->thr.unk50 = 0;
    if (techFlags & 0x800) {
        atk->thr.unk50 = 1;
    }
    atk->thr.unk54 = 0;
    if (techFlags & 0x10000) {
        atk->thr.unk54 = 1;
    }
    atk->thr.unk58 = 0;
    if (BtlAnim_GetFlags(BtlAnim_GetId(def)) & 0x800) {
        atk->thr.unk58 = 1;
    }
    atk->thr.unk5C = 0;
    if (techFlags & 0x4000000) {
        atk->thr.unk5C = 1;
    }
    def->react.id = 0x22;
    def->thr.tech = atk->thr.tech;
    def->thr.atkSide = atk->thr.atkSide;
    def->thr.defSide = atk->thr.defSide;
    def->thr.slot = atk->thr.slot;
    def->thr.unk10 = atk->thr.unk10;
    def->thr.unk20 = -1;
    def->thr.unk24 = 0;
    def->thr.unk28 = 0;
    def->thr.unk2C = 1;
    def->thr.unk18 = atk->thr.unk18;
    def->thr.unk1C = atk->thr.unk1C;
    def->thr.unk14 = atk->thr.unk14;
    def->thr.unk30 = atk->thr.unk30;
    def->thr.unk60 = atk->thr.unk60;
    def->thr.unk64 = atk->thr.unk64;
    def->thr.unk34 = atk->thr.unk34;
    def->thr.unk40 = atk->thr.unk40;
    def->thr.unk44 = atk->thr.unk44;
    def->thr.unk48 = atk->thr.unk48;
    def->thr.unk4C = atk->thr.unk4C;
    def->thr.unk50 = atk->thr.unk50;
    def->thr.unk54 = atk->thr.unk54;
    def->thr.unk58 = atk->thr.unk58;
    def->thr.unk5C = atk->thr.unk5C;
    BtlChar_SetFlag(def, 0x94);
    yaw = atk->react.faceYaw;
    def->react.faceYaw = yaw;
    def->react.unk24 = atk->react.unk24;
    def->react.dirYaw = yaw;
    def->react.back = back;
    BtlChar_SetFlag(atk, 0x44);
    BtlChar_SetFlag(atk, 0x45);
    BtlChar_SetFlag(atk, 0x46);
    BtlChar_SetFlag(def, 0x44);
    BtlChar_SetFlag(def, 0x45);
    BtlChar_SetFlag(def, 0x46);
    BtlChar_RaiseFirstClash(atk);
    BtlChar_SetFlag(atk, 0x128);
    switch (slot) {
    case 2:
        BtlEvent_Raise(atk->side, 0x2B);
        break;
    case 3:
        BtlEvent_Raise(atk->side, 0x2C);
        break;
    case 4:
        BtlEvent_Raise(atk->side, 0x2D);
        break;
    }

    {extern void Port_StoryPairedRushStarted(int,int,int);Port_StoryPairedRushStarted(atk->side,def->side,slot);}

    return 1;
}



s32 BtlColl_IsFacing(BtlCollChr *chr, f32 yaw) {
    if (__builtin_fabsf(BtlUtil_WrapAngle(BtlChar_GetPos(chr)->rot.y - yaw)) < 0xc90fdap-23f) {
        return 1;
    }
    return 0;
}


f32 BtlColl_GetHitDir(BtlCollChr *chr, BtlCollHit *hit, Vec4 *outDir) {
    Vec4 dir;
    Vec4 p;
    s32 fromPos = 0;
    s32 fromAtk = 0;
    BtlCollChr * __ptr32 __uptr atk;
    s32 slot;
    f32 yaw;

    if (hit->unk54 != 0 || Vec3_Length(&hit->vel) < 0xa3d70ap-30f) {
        fromPos = 1;
    }
    if (hit->type == 1 && hit->owner != 0) {
        slot = hit->owner->slot;
        atk = BtlChar_Get(hit->owner->side);
        switch (slot) {
        case 0 ... 1:
            fromPos = 0;
            fromAtk = 1;
            break;
        case 2 ... 4:
            if (BtlSuper_GetHitDirKind(atk, slot) == 3) {
                fromPos = 0;
                fromAtk = 1;
            }
            break;
        }
    }
    if (fromPos) {
        BtlCharApi_GetNodePos(chr->objId, 3, &p);
        Vec4_Sub(&dir, &p, &hit->pos);
    } else if (fromAtk) {
        BtlOpp_GetDelta(chr, &dir);
        dir.y += BtlOpp_GetHalfHeightDiff(chr);
        Vec4_Sub(&dir, &D_002EC2A0, &dir);
    } else {
        Vec4_Copy(&dir, &hit->vel);
    }
    if (__builtin_fabsf(dir.x) > 0x83126ep-33f || __builtin_fabsf(dir.z) > 0x83126ep-33f) {
        Vec3_Normalize(&dir, &dir);
        yaw = Port_atan2f(dir.x, dir.z);
    } else {
        if (__builtin_fabsf(dir.y) > 0x83126ep-33f) {
            Vec3_Normalize(&dir, &dir);
        }
        yaw = 0x0p0f;
    }
    if (outDir != 0) {
        Vec4_Copy(outDir, &dir);
    }
    return yaw;
}


void BtlColl_PlayHitSound(BtlCollChr *chr, BtlCollHit *hit, u32 kind) {
    switch (kind) {
    case 0:
        if (chr != 0) {
            BtlChar_PlayVoice(chr, 0);
        }
        break;
    case 1:
        if (hit != 0) {
            ({ __auto_type __r2l1 = (0xbb8000p-13f); __auto_type __r2l2 = (0xc80000p-16f); __auto_type __r2l3 = (BtlChar_FrameMod(2) ? 0x1B : 0x11); __auto_type __r2l4 = (&hit->pos); BtlCharSnd_RequestAt(__r2l4, 0, __r2l3, __r2l2, __r2l1); });
        }
        if (chr != 0) {
            BtlChar_PlayVoice(chr, 0);
        }
        break;
    case 2:
        if (hit != 0) {
            BtlCharSnd_RequestAt(&hit->pos, 0, 0x47, 0xc80000p-16f, 0xbb8000p-13f);
        }
        if (chr != 0) {
            BtlChar_PlayVoice(chr, 1);
        }
        break;
    case 3:
        if (hit != 0) {
            BtlCharSnd_RequestAt(&hit->pos, 0, 0x4A, 0xc80000p-16f, 0xbb8000p-13f);
        }
        if (chr != 0) {
            BtlChar_PlayVoice(chr, 3);
        }
        break;
    case 4:
        if (hit != 0) {
            BtlCharSnd_RequestAt(&hit->pos, 0, 0x12, 0xc80000p-16f, 0xbb8000p-13f);
        }
        if (chr != 0) {
            BtlChar_PlayVoice(chr, 3);
        }
        break;
    }
}



s32 BtlColl_GuardBlast(BtlCollChr *chr, BtlCollHit *hit) {
    Vec4 dir;
    s32 kind;
    f32 yaw;
    s32 dmg;
    f32 time;

    if (BtlChar_TestFlag(chr, 0x44)) {
        return 0;
    }
    kind = BtlColl_GetGuardKind(chr);
    yaw = BtlColl_GetHitDir(chr, hit, &dir);
    if (kind != 6) {
        if (BtlKiBlast_GetFlagsOfHit(hit) & 1) {
            return 0;
        }
        if (BtlColl_IsFacing(chr, yaw)) {
            return 0;
        }
    }
    dmg = BtlKiBlast_GetGuardDamageOfHit(hit);
    if (hit->atk->hits >= 2) {
        dmg /= hit->atk->hits;
    }
    if (kind == 0 || kind == 5) {
        return 0;
    }

    if(Port_PowerArmorTier(hit->atk->side,chr->side)>=2){chr->react.id=2;chr->react.unk38=3;}else

    BtlChar_SetFlag(chr, 0x66);
    Port_CombatDamageFrom(chr, dmg, 0xC, hit->atk->side);
    switch (BtlKiBlast_GetTypeOfHit(hit)) {
    case 2:
        BtlCharSnd_RequestAt(&hit->pos, 0, 0x42, 0xc80000p-16f, 0xbb8000p-13f);
        break;
    case 3:
        ({ __auto_type __r2l5 = (0xbb8000p-13f); __auto_type __r2l6 = (0xc80000p-16f); __auto_type __r2l7 = (BtlChar_FrameMod(2) ? 0xC : 0xD); __auto_type __r2l8 = (&hit->pos); BtlCharSnd_RequestAt(__r2l8, 0, __r2l7, __r2l6, __r2l5); });
        break;
    default:
        ({ __auto_type __r2l9 = (0xbb8000p-13f); __auto_type __r2l10 = (0xc80000p-16f); __auto_type __r2l11 = (BtlChar_FrameMod(2) ? 0x1B : 0x11); __auto_type __r2l12 = (&hit->pos); BtlCharSnd_RequestAt(__r2l12, 0, __r2l11, __r2l10, __r2l9); });
        break;
    }
    time = 0xccccccp-27f;

    if(Port_PowerArmorTier(hit->atk->side,chr->side)<2)

    ({ __auto_type __r2l13 = (BtlKiBlast_GetGuardPushOfHit(hit)); __auto_type __r2l14 = (&dir); __auto_type __r2l15 = (chr); BtlMove_SetImpulseDir(__r2l15, __r2l14, __r2l13); });
    ChrCam_AddShake(chr, 0xc00000p-22f, time);
    BtlChar_Vibrate(chr, 0x800000p-23f, time);
    return 1;
}


s32 BtlColl_GuardStrike(BtlCollChr *chr, BtlCollHit *hit) {
    Vec4 dir;
    s32 kind;
    BtlCollChr * __ptr32 __uptr atk;
    s32 slot;
    s32 dmg;
    f32 yaw;
    f32 time;

    if (BtlChar_TestFlag(chr, 0x45)) {
        return 0;
    }
    if (hit->owner == 0) {
        return 0;
    }
    kind = BtlColl_GetGuardKind(chr);
    yaw = BtlColl_GetHitDir(chr, hit, &dir);
    if (kind != 6) {
        if (BtlColl_IsFacing(chr, yaw)) {
            return 0;
        }
    }
    slot = hit->owner->slot;
    atk = BtlChar_Get(hit->owner->side);
    if (BtlSkill_GetFlags(atk, slot) & 0x200000) {
        return 0;
    }
    dmg = BtlSkill_GetGuardDamage(atk, slot, 0);
    if (kind == 0 || kind == 5) {
        return 0;
    }

    if(Port_PowerArmorTier(atk->side,chr->side)>=2){chr->react.id=2;chr->react.unk38=3;}else

    BtlChar_SetFlag(chr, 0x66);
    Port_CombatDamageFrom(chr, dmg, 0xC, atk->side);
    time = 0xccccccp-26f;
    ({ __auto_type __r2l16 = (BtlSkill_GetHitSound(atk, slot)); __auto_type __r2l17 = (hit); BtlColl_PlayHitSound(0, __r2l17, __r2l16); });

    if(Port_PowerArmorTier(atk->side,chr->side)<2)

    ({ __auto_type __r2l18 = (BtlSkill_GetGuardPush(atk, slot)); __auto_type __r2l19 = (&dir); __auto_type __r2l20 = (chr); BtlMove_SetImpulseDir(__r2l20, __r2l19, __r2l18); });
    ChrCam_AddShake(chr, 0xc00000p-22f, time);
    BtlChar_Vibrate(chr, 0x800000p-23f, time);
    return 1;
}



s32 BtlColl_GuardRush(BtlCollChr *chr, BtlCollHit *hit) {
    Vec4 dir;
    s32 weak = 0;
    BtlCollChr * __ptr32 __uptr atk;
    s32 slot;
    s32 kind;
    s32 alt;
    s32 n;
    f32 yaw;
    f32 time;

    if (BtlChar_TestFlag(chr, 0x46)) {
        return 0;
    }
    if (hit->owner == 0) {
        return 0;
    }
    slot = hit->owner->slot;
    atk = BtlChar_Get(hit->owner->side);
    kind = BtlColl_GetGuardKind(chr);
    alt = (hit->flags >> 4) & 1;
    switch (BtlSuper_GetReact(atk, slot)) {
    case 0x1D:
    case 0x1E:
    case 0x22:
        if (BtlParam_GetUnk2(chr) == 4 && !(BtlSuper_GetFlags(atk, slot) & 0x8000000)) {
            ({ __auto_type __r2l21 = (BtlSuper_GetHitSound(atk, slot, alt)); __auto_type __r2l22 = (hit); BtlColl_PlayHitSound(0, __r2l22, __r2l21); });
            return 1;
        }
        weak = 1;
        break;
    }
    if (BtlSuper_GetId(atk, slot) == 0x2D5) {
        if (BtlParam_GetUnkC7Scale(chr) < 0x83126ep-33f) {
            ({ __auto_type __r2l23 = (BtlSuper_GetHitSound(atk, slot, alt)); __auto_type __r2l24 = (hit); BtlColl_PlayHitSound(0, __r2l24, __r2l23); });
            return 1;
        }
    }
    yaw = BtlColl_GetHitDir(chr, hit, &dir);
    if (kind != 6) {
        if (BtlColl_IsFacing(chr, yaw)) {
            return 0;
        }
    }
    if (BtlSuper_GetFlags(atk, slot) & 1) {
        if (weak || kind != 6) {
            return 0;
        }
    }
    if ((BtlSuper_GetType(atk, slot) & 2) && atk->unkE44 >= 0xfff972p-24f && (BtlSuper_GetFlags(atk, slot) & 2)) {
        if (kind != 6) {
            return 0;
        }
    }
    if (kind == 0 || kind == 5) {
        return 0;
    }

    if(Port_PowerArmorTier(atk->side,chr->side)>=2){chr->react.id=2;chr->react.unk38=3;}else

    switch (BtlSuper_GetGuardKind(atk, slot)) {
    case 0:
        BtlChar_SetFlag(chr, 0x66);
        break;
    case 1:
        BtlChar_SetFlag(chr, 0x67);
        break;
    }
    ({ __auto_type __r2l25 = (atk->side); __auto_type __r2l26 = (BtlSuper_GetDamage(atk, slot, 1, 0)); __auto_type __r2l27 = (chr); Port_CombatDamageFrom(__r2l27, __r2l26, 0xC, __r2l25); });
    ({ __auto_type __r2l28 = (BtlSuper_GetHitSound(atk, slot, alt)); __auto_type __r2l29 = (hit); BtlColl_PlayHitSound(0, __r2l29, __r2l28); });
    if (alt) {

    if(Port_PowerArmorTier(atk->side,chr->side)<2)

        ({ __auto_type __r2l30 = (BtlSuper_GetGuardPush(atk, slot)); __auto_type __r2l31 = (&dir); __auto_type __r2l32 = (chr); BtlMove_SetImpulseDir(__r2l32, __r2l31, __r2l30); });
    }
    time = 0x999999p-25f;
    ChrCam_AddShake(chr, 0xa00000p-21f, time);
    BtlChar_Vibrate(chr, 0x800000p-23f, time);
    n = BtlSuper_GetRecoilDamage(atk, slot);
    if (n > 0) {
        if (BtlMember_Damage(atk, n, 0x42B)) {
            BtlChar_SetFlag(atk, 0x95);
        }
    }
    switch (slot) {
    case 2:
        BtlEvent_Raise(chr->side, 0x2E);
        break;
    case 3:
        BtlEvent_Raise(chr->side, 0x2F);
        break;
    case 4:
        BtlEvent_Raise(chr->side, 0x30);
        break;
    }
    return 1;
}



s32 BtlColl_HitByBlast(BtlCollChr *chr, BtlCollHit *hit) {
    Vec4 dir;
    BtlCollObj * __ptr32 __uptr obj = BtlChar_GetObj(chr);
    u32 stFlags;
    BtlCollChr * __ptr32 __uptr atk;
    f32 yaw;
    s32 front;
    s32 react;
    s32 n;
    s32 dmg;
    f32 time;

    if (hit->atk == 0) {
        return 0;
    }
    stFlags = BtlAnim_GetFlags(BtlAnim_GetId(chr));
    if (BtlChar_TestFlag(chr, 0x44)

        && !Port_GrabThirdParty(hit->atk->side, chr->side)

    ) {
        return 0;
    }
    if (BtlAct_IsTechniqueId(BtlAct_GetCurrent(chr))) {
        return 1;
    }
    atk = BtlChar_Get(hit->atk->side);
    yaw = BtlColl_GetHitDir(chr, hit, &dir);
    front = BtlColl_IsFacing(chr, yaw);
    if (chr->noFlinch > 0) {
        react = 2;
    } else if ((stFlags & 0x4000) || BtlAct_GetCurrent(chr) == 0xDF) {
        react = BtlKiBlast_GetReactS4000OfHit(hit);
    } else if (stFlags & 0x800) {
        react = BtlKiBlast_GetReactS800OfHit(hit);
    } else if (stFlags & 0x200) {
        react = BtlKiBlast_GetReactS200OfHit(hit);
    } else {
        n = 0;
        if (BtlParam_GetFlags(chr) & 4) {
            n = 1;
        }
        if (BtlParam_GetFlags(chr) & 8) {
            n--;
        }
        if (BtlParam_GetFlags(atk) & 4) {
            n--;
        }
        if (BtlParam_GetFlags(atk) & 8) {
            n++;
        }
        if (BtlAct_TestPoweredSkill(chr, 0x40)) {
            n++;
        }
        if (chr->unkE14 > 0) {
            n++;
        }
        if (BtlMember_HasAbility(chr, 0x45)) {
            n++;
        }
        if (BtlAct_TestPoweredSkill(atk, 0x100)) {
            n--;
        }
        if (BtlMember_HasAbility(atk, 0x47)) {
            n--;
        } else if (BtlMember_HasAbility(atk, 0x70)) {
            if (BtlChar_TestFlag(atk, 6)) {
                n--;
            }
        }
        if (n > 0 && (BtlKiBlast_GetFlagsOfHit(hit) & 0x10)) {
            react = 2;
        } else if ((stFlags & 0x100) && (BtlKiBlast_GetFlagsOfHit(hit) & 0x10)) {
            if (BtlObjAnim_QueryEvent(obj, 1, 0, 3) == 0) {
                react = 2;
            } else if (obj->unkCAD != ~obj->unkCAC) {
                react = 2;
            } else {
                react = BtlKiBlast_GetReactOfHit(hit);
            }
        } else {
            react = BtlKiBlast_GetReactOfHit(hit);
        }
    }

    if(Port_PowerArmorTier(atk->side,chr->side)>=2)react=2;

    if (react == 2) {
        BtlCollReact * __ptr32 __uptr g = &chr->react;

        g->id = react;
        g->unk38 = 3;
    } else {
        BtlCollReact * __ptr32 __uptr r = &chr->react;

        r->id = react;
        r->unk18 = 0;
        chr->react.faceYaw = 0x0p0f;
        chr->react.unk24 = 0x0p0f;
        r->dirYaw = yaw;
        r->back = front;

        ({ __auto_type __r2l33 = (BtlKiBlast_GetPushOfHit(hit)); __auto_type __r2l34 = (react); __auto_type __r2l35 = (chr->side); __auto_type __r2l36 = (atk->side); Port_GrabRecoil(__r2l36, __r2l35, __r2l34, __r2l33); });

        ({ __auto_type __r2l37 = (BtlKiBlast_GetPushOfHit(hit)); __auto_type __r2l38 = (&dir); __auto_type __r2l39 = (chr); BtlMove_SetImpulseDir(__r2l39, __r2l38, __r2l37); });
        BtlChar_PlayVoice(chr, 0);
    }
    BtlChar_SetFxBit(chr, 0x1D);
    if (BtlKiBlast_GetTypeOfHit(hit) == 2) {
        BtlCharSnd_RequestAt(&hit->pos, 0, 0x42, 0xc80000p-16f, 0xbb8000p-13f);
    } else {
        ({ __auto_type __r2l40 = (0xbb8000p-13f); __auto_type __r2l41 = (0xc80000p-16f); __auto_type __r2l42 = (BtlChar_FrameMod(2) ? 0x1B : 0x11); __auto_type __r2l43 = (&hit->pos); BtlCharSnd_RequestAt(__r2l43, 0, __r2l42, __r2l41, __r2l40); });
    }
    dmg = BtlKiBlast_GetDamageOfHit(hit);
    if (hit->atk->hits >= 2) {
        dmg /= hit->atk->hits;
    }
    time = 0xccccccp-27f;
    Port_CombatDamageFrom(chr, dmg, 0, atk->side);
    ChrCam_AddShake(chr, 0xc00000p-22f, time);
    BtlChar_Vibrate(chr, 0x800000p-23f, time);
    switch (hit->atk->kind) {
    case 1 ... 3:
        BtlEvent_Raise(hit->atk->side, 0x36);
        break;
    }
    if (!BtlChar_TestFlag(chr, 0x93)) {
        BtlChar_SetHeldFlag(chr, 5);
    }
    return 1;
}


s32 BtlColl_HitByStrike(BtlCollChr *chr, BtlCollHit *hit) {
    Vec4 dir;
    f32 yaw;
    s32 front;
    BtlCollChr * __ptr32 __uptr atk;
    s32 slot;
    s32 react;
    BtlCollReact * __ptr32 __uptr r;
    s32 fl;
    s32 dmg;
    f32 time;

    if (BtlChar_TestFlag(chr, 0x45)

        && !(hit->owner && Port_GrabThirdParty(hit->owner->side, chr->side))

    ) {
        return 0;
    }
    if (hit->owner == 0) {
        return 0;
    }
    yaw = BtlColl_GetHitDir(chr, hit, &dir);
    front = BtlColl_IsFacing(chr, yaw);
    slot = hit->owner->slot;
    atk = BtlChar_Get(hit->owner->side);
    if (BtlSkill_GetHitDirKind(atk, slot) != 4) {
        if (__builtin_fabsf(BtlOpp_GetYawFromFacing(atk)) > 0xc90fdap-23f) {
            return 0;
        }
    }
    if (BtlAnim_GetFlags(BtlAnim_GetId(chr)) & 0x800) {
        react = BtlSkill_GetReactS800(atk, slot);
    } else {
        react = BtlSkill_GetReact(atk, slot);
    }
    if (react == 0) {
        react = 3;
    }
    if (react == 1) {
        return 0;
    }

    if(Port_PowerArmorTier(atk->side,chr->side)>=2)react=2;

    r = &chr->react;
    if (chr->noFlinch > 0) {
        react = 2;
    }
    r->dirYaw = yaw;
    r->back = front;
    r->id = react;
    if (react != 2) {
        r->unk18 = 0;
        chr->react.faceYaw = 0x0p0f;
        chr->react.unk24 = 0x0p0f;
        BtlChar_SetFlag(chr, 0x94);
        if (front) {
            chr->react.faceYaw = yaw;
            chr->react.unk24 = 0x0p0f;
        } else {
            chr->react.faceYaw = BtlUtil_WrapAngle(yaw + 0xc90fdap-22f);
            chr->react.unk24 = 0x0p0f;
        }

        ({ __auto_type __r2l44 = (BtlSkill_GetPush(atk, slot)); __auto_type __r2l45 = (react); __auto_type __r2l46 = (chr->side); __auto_type __r2l47 = (atk->side); Port_GrabRecoil(__r2l47, __r2l46, __r2l45, __r2l44); });

        ({ __auto_type __r2l48 = (BtlSkill_GetPush(atk, slot)); __auto_type __r2l49 = (&dir); __auto_type __r2l50 = (chr); BtlMove_SetImpulseDir(__r2l50, __r2l49, __r2l48); });
        switch (react) {
        case 0x17 ... 0x1C:
            chr->react.stun = BtlSkill_GetFrames(atk, slot);
            if (BtlMember_HasAbility(chr, 0x3A)) {
                chr->react.stun /= 2;
            }
            if (BtlMember_HasAbility(atk, 0x3B)) {
                chr->react.stun += chr->react.stun / 2;
            }
            break;
        }
    }
    BtlChar_SetFxBit(chr, 0x1D);
    fl = 0;
    ({ __auto_type __r2l51 = (BtlSkill_GetHitSound(atk, slot)); __auto_type __r2l52 = (hit); __auto_type __r2l53 = (chr); BtlColl_PlayHitSound(__r2l53, __r2l52, __r2l51); });
    dmg = BtlSkill_GetDamage(atk, slot, 0);
    switch (slot) {
    case 0:
        fl = 0x200000;
        break;
    case 1:
        fl = 0x400000;
        break;
    }
    Port_CombatDamageFrom(chr, dmg, fl, atk->side);
    ChrCam_AddShake(chr, 0xc00000p-22f, 0xccccccp-26f);
    BtlChar_Vibrate(chr, 0x800000p-23f, 0xccccccp-26f);
    switch (slot) {
    case 0:
        BtlEvent_Raise(atk->side, 0x29);
        break;
    case 1:
        BtlEvent_Raise(atk->side, 0x2A);
        break;
    }
    return 1;
}


void BtlColl_ApplyRushHit(BtlCollChr *chr, BtlCollChr *atk, BtlCollHit *hit, s32 react, f32 yaw, s32 front, Vec4 *dir) {
    BtlCollReact * __ptr32 __uptr r = &chr->react;
    s32 slot = hit->owner->slot;
    s32 alt;
    s32 fl;
    s32 dmg;
    s32 n;

    extern int DFSupport(int,int);
    int support=slot==2&&DFSupport(atk->side,chr->side);
    if(support&&(hit->flags&16)&&react==15)react=3;
    r->id = react;
    r->unk18 = 0;
    r->slot = slot;
    alt = !support && ((hit->flags >> 4) & 1);
    BtlChar_SetFlag(chr, 0x94);
    if (front) {
        chr->react.faceYaw = yaw;
        chr->react.unk24 = 0x0p0f;
    } else {
        chr->react.faceYaw = BtlUtil_WrapAngle(yaw + 0xc90fdap-22f);
        chr->react.unk24 = 0x0p0f;
    }
    r->dirYaw = yaw;
    r->back = front;

    ({ __auto_type __r2l54 = (alt ? BtlSuper_GetPush(atk, slot) : 0x0p0f); __auto_type __r2l55 = (react); __auto_type __r2l56 = (chr->side); __auto_type __r2l57 = (atk->side); Port_GrabRecoil(__r2l57, __r2l56, __r2l55, __r2l54); });

    if (alt) {
        ({ __auto_type __r2l58 = (BtlSuper_GetPush(atk, slot)); __auto_type __r2l59 = (dir); __auto_type __r2l60 = (chr); BtlMove_SetImpulseDir(__r2l60, __r2l59, __r2l58); });
    }
    BtlChar_SetFxBit(chr, 0x1D);
    ({ __auto_type __r2l61 = (BtlSuper_GetHitSound(atk, slot, alt)); __auto_type __r2l62 = (hit); __auto_type __r2l63 = (chr); BtlColl_PlayHitSound(__r2l63, __r2l62, __r2l61); });
    fl = 0x100;
    dmg = BtlSuper_GetDamage(atk, slot, 0, 0);
    switch (slot) {
    case 2:
        fl = 0x800100;
        break;
    case 3:
        fl = 0x1000100;
        break;
    case 4:
        fl = 0x2000100;
        break;
    }
    Port_CombatDamageFrom(chr, dmg, fl, atk->side);

    {extern void Port_StoryAttackContact(int,int,int);Port_StoryAttackContact(atk->side,chr->side,0x100+slot);}

    BtlCharApi_ShakeCamsNear(&hit->pos, 0xc80000p-17f, 0xbb8000p-13f, 0xa00000p-21f, 0x999999p-25f);
    BtlCharApi_RumbleNear(&hit->pos, 0xc80000p-17f, 0xfa0000p-14f, 0x800000p-23f, 0x999999p-25f);
    BtlChar_SetHeldFlag(chr, 0x1D);
    BtlChar_SetHeldFlag(chr, 0x1E);
    if (BtlSuper_GetType(atk, slot) == 7) {
        BtlChar_SetFlag(atk, 0x73);
    }
    if (BtlSuper_GetType(atk, slot) == 8) {
        n = BtlSuper_GetRecoilDamage(atk, slot);
        if (n > 0) {
            if (BtlMember_Damage(atk, n, 0x42B)) {
                BtlChar_SetFlag(atk, 0x95);
            }
        }
    }
    chr->unk106C = 0;
    switch (slot) {
    case 2:
    case 3:
        BtlChar_AddStageTimer(0x800000p-22f);
        break;
    case 4:
        BtlChar_AddStageTimer(0xa00000p-21f);
        break;
    }
    if (slot == 4) {
        if (!BtlChar_TestFlag(chr, 0x13) && react != 0x22) {
            BtlChar_ClearFlag(chr, 5);
        }
    } else {
        if (!BtlChar_TestFlag(chr, 0x93)) {
            BtlChar_SetHeldFlag(chr, 5);
        }
    }
}


void BtlColl_ApplyRushNoFlinch(BtlCollChr *chr, BtlCollChr *atk, BtlCollHit *hit, f32 yaw, s32 front) {
    s32 fl = 0x100;
    BtlCollReact * __ptr32 __uptr r = &chr->react;
    s32 slot = hit->owner->slot;
    s32 alt;
    s32 dmg;
    s32 n;

    r->back = front;
    r->dirYaw = yaw;
    r->id = 2;
    alt = (hit->flags >> 4) & 1;
    BtlChar_SetFxBit(chr, 0x1D);
    ({ __auto_type __r2l64 = (BtlSuper_GetHitSound(atk, slot, alt)); __auto_type __r2l65 = (hit); __auto_type __r2l66 = (chr); BtlColl_PlayHitSound(__r2l66, __r2l65, __r2l64); });
    dmg = BtlSuper_GetDamage(atk, slot, 0, 0);
    switch (slot) {
    case 2:
        fl = 0x800100;
        break;
    case 3:
        fl = 0x1000100;
        break;
    case 4:
        fl = 0x2000100;
        break;
    }
    Port_CombatDamageFrom(chr, dmg, fl, atk->side);

    {extern void Port_StoryAttackContact(int,int,int);Port_StoryAttackContact(atk->side,chr->side,0x100+slot);}

    n = BtlSuper_GetRecoilDamage(atk, slot);
    if (n > 0) {
        if (BtlMember_Damage(atk, n, 0x42B)) {
            BtlChar_SetFlag(atk, 0x95);
        }
    }
    BtlCharApi_ShakeCamsNear(&hit->pos, 0xc80000p-17f, 0xbb8000p-13f, 0xa00000p-21f, 0x999999p-25f);
    BtlCharApi_RumbleNear(&hit->pos, 0xc80000p-17f, 0xfa0000p-14f, 0x800000p-23f, 0x999999p-25f);
}


s32 BtlColl_StartRushCatch(BtlCollChr *chr, BtlCollChr *atk, BtlCollHit *hit, s32 react, f32 yaw) {
    BtlCollReact * __ptr32 __uptr r = &chr->react;
    s32 slot = hit->owner->slot;
    s32 back;
    u32 tf;
    s32 alt;

    if (atk->react.id >= 3) {
        return 0;
    }
    if (BtlChar_IsDead(atk)) {
        return 0;
    }
    if (BtlChar_IsDead(chr)) {
        return 0;
    }
    if (!BtlChar_TestFlag(atk, 3)) {
        return 0;
    }

    {
        extern void Port_Dbg3(const char *what, int a, int b, int c, int d);
        Port_Dbg3("rush catch: victim / attacker / reaction / -", *(s32 * __ptr32 __uptr )chr, *(s32 * __ptr32 __uptr )atk, react, 0);
    }

    alt = (hit->flags >> 4) & 1;
    r->id = react;
    r->unk18 = 0;
    chr->react.faceYaw = 0x0p0f;
    chr->react.unk24 = 0x0p0f;
    atk->thr.tech = BtlSuper_GetId(atk, slot);
    atk->thr.atkSide = atk->side;
    atk->thr.defSide = chr->side;
    atk->thr.slot = slot;
    atk->thr.unk14 = BtlSuper_GetUnk14D(atk, slot);
    tf = BtlSuper_GetFlags(atk, slot);
    back = 0;
    if (tf & 0x10000000) {
        back = 1;
    }
    if (tf & 0x400000) {
        atk->thr.unk30 = 1;
        atk->thr.unk60 = BtlSuper_GetThrowAngleA(atk, slot);
        atk->thr.unk64 = BtlSuper_GetThrowAngleB(atk, slot);
    } else {
        atk->thr.unk30 = 0;
        atk->thr.unk60 = 0x0p0f;
        atk->thr.unk64 = 0x0p0f;
    }
    if (tf & 0x100000) {
        atk->thr.unk38 = 1;
    } else {
        atk->thr.unk38 = 0;
    }
    if (tf & 0x800000) {
        atk->thr.unk3C = 1;
    } else {
        atk->thr.unk3C = 0;
    }
    atk->thr.unk44 = 0;
    if (react == 0x1E) {
        atk->thr.unk44 = 1;
    }
    atk->thr.unk54 = 0;
    if (tf & 0x10000) {
        atk->thr.unk54 = 1;
    }
    atk->thr.unk58 = 0;
    if (BtlAnim_GetFlags(BtlAnim_GetId(chr)) & 0x800) {
        atk->thr.unk58 = 1;
    }
    atk->thr.unk48 = 0;
    atk->thr.unk18 = -1;
    atk->thr.unk1C = -1;
    atk->thr.unk4C = 0;
    atk->thr.unk50 = 0;
    atk->thr.unk5C = 0;
    BtlChar_SetFlag(atk, 0x73);
    chr->thr.tech = atk->thr.tech;
    chr->thr.atkSide = atk->thr.atkSide;
    chr->thr.defSide = atk->thr.defSide;
    chr->thr.slot = atk->thr.slot;
    chr->thr.unk14 = atk->thr.unk14;
    chr->thr.unk30 = atk->thr.unk30;
    chr->thr.unk38 = atk->thr.unk38;
    chr->thr.unk3C = atk->thr.unk3C;
    chr->thr.unk60 = atk->thr.unk60;
    chr->thr.unk64 = atk->thr.unk64;
    chr->react.dirYaw = yaw;
    chr->react.back = back;
    chr->thr.unk44 = atk->thr.unk44;
    chr->thr.unk48 = atk->thr.unk48;
    chr->thr.unk4C = atk->thr.unk4C;
    chr->thr.unk18 = atk->thr.unk18;
    chr->thr.unk1C = atk->thr.unk1C;
    chr->thr.unk50 = atk->thr.unk50;
    chr->thr.unk54 = atk->thr.unk54;
    chr->thr.unk58 = atk->thr.unk58;
    chr->thr.unk5C = atk->thr.unk5C;
    ({ __auto_type __r2l67 = (BtlSuper_GetHitSound(atk, slot, alt)); __auto_type __r2l68 = (hit); BtlColl_PlayHitSound(0, __r2l68, __r2l67); });
    return 1;
}



static int sCase07Release[16];

int Port_Case07ConsumeRelease(int actor, int object) {
    if ((unsigned)actor >= 16 || sCase07Release[actor] != object + 1)
        return 0;
    sCase07Release[actor] = 0;
    return 1;
}

static int case07_interruptible(BtlCollChr *chr) {
    extern int Port_Setting(const char *, int);
    int action = BtlAct_GetCurrent(chr);
    extern int Port_Case07DeathBallCommitted(int);
    int eligible = chr->thr.tech == 698 ||
                   (chr->thr.tech == 614 && !Port_Case07DeathBallCommitted(chr->side));
    return eligible && action >= 0x12D && action <= 0x12F &&
           Port_Setting("cinematic_interruptions", 0);
}

int Port_PowerArmorProtectsObjectFinish(int source_obj, int target_obj) {
    extern int Port_PowerArmorProtectsFinish(int, int);
    BtlCollChr * __ptr32 __uptr source = BtlChar_FindByObjId(source_obj);
    BtlCollChr * __ptr32 __uptr target = BtlChar_FindByObjId(target_obj);
    return source && target && Port_PowerArmorProtectsFinish(source->side, target->side);
}

int Port_Case07ExternalFinish(int source_obj, int target_obj) {
    extern int Port_Setting(const char *, int), Port_SequencePartner(int);
    extern int Port_NetActive(void), BattleReplay_IsActive(void);
    extern int Port_StoryActive(void), Port_ScenarioActive(void);
    BtlCollChr * __ptr32 __uptr source = BtlChar_FindByObjId(source_obj);
    BtlCollChr * __ptr32 __uptr target = BtlChar_FindByObjId(target_obj);
    if (!source || !target || source == target ||
        (!Port_Setting("cinematic_external_damage", 0) && !case07_interruptible(target)) || Port_NetActive() ||
        BattleReplay_IsActive() || Port_StoryActive() || Port_ScenarioActive())
        return 0;
    int partner = Port_SequencePartner(target->side);
    return partner >= 0 && source->side != partner;
}

static int case07_allow_external_technique(BtlCollChr *victim, BtlCollHit *hit) {
    extern int Port_Setting(const char *, int), Port_SequencePartner(int);
    extern int Port_IsEnemy(int, int), Port_NetActive(void), BattleReplay_IsActive(void);
    extern int Port_StoryActive(void), Port_ScenarioActive(void);
    if (hit->owner == 0 || hit->owner->slot < 2 || hit->owner->slot > 4 ||
        (!Port_Setting("cinematic_external_damage", 0) && !case07_interruptible(victim)) || Port_NetActive() ||
        BattleReplay_IsActive() || Port_StoryActive() || Port_ScenarioActive()) {
        return 0;
    }
    int by = hit->owner->side;
    int pair = Port_SequencePartner(victim->side);
    if (pair < 0 || by == victim->side || by == pair ||
        (unsigned)by >= (unsigned)BtlChar_GetCount() ||
        !Port_IsEnemy(by, victim->side) || Port_SequencePartner(by) >= 0) {
        return 0;
    }
    BtlCollChr * __ptr32 __uptr attacker = BtlChar_Get(by);
    int type = BtlSuper_GetType(attacker, hit->owner->slot);
    return type >= 0 && type <= 6;
}


s32 BtlColl_HitByRush(BtlCollChr *chr, BtlCollHit *hit) {
    Vec4 dir;
    f32 yaw;
    s32 front;
    BtlCollChr * __ptr32 __uptr atk;
    s32 slot;
    s32 react;


    const int external = case07_allow_external_technique(chr, hit);

    if (BtlChar_TestFlag(chr, 0x46)

        && !external && !(hit->owner && Port_GrabThirdParty(hit->owner->side, chr->side))

    ) {
        return 0;
    }
    if (hit->owner == 0) {
        return 0;
    }
    yaw = BtlColl_GetHitDir(chr, hit, &dir);
    front = BtlColl_IsFacing(chr, yaw);
    slot = hit->owner->slot;
    atk = BtlChar_Get(hit->owner->side);
    switch (BtlSuper_GetHitDirKind(atk, slot)) {
    case 0:
    case 2:
        if (__builtin_fabsf(BtlOpp_GetYawFromFacing(atk)) > 0xc90fdap-23f) {
            return 0;
        }
        break;
    }
    if (BtlAnim_GetFlags(BtlAnim_GetId(chr)) & 0x800) {
        if (hit->flags & 0x10) {
            react = BtlSuper_GetReactAltS800(atk, slot);
        } else {
            react = BtlSuper_GetReactS800(atk, slot);
        }
    } else {
        if (hit->flags & 0x10) {
            react = BtlSuper_GetReactAlt(atk, slot);
        } else {
            react = BtlSuper_GetReact(atk, slot);
        }
    }

    {extern int Port_BigBeamReturned(void*);


     if(Port_BigBeamReturned(hit->owner)&&(react==0x1D||react==0x1E||react==0x22))react=0xF;}

    if (react == 0) {
        react = 0xF;
    }
    if (react == 1) {
        return 0;
    }

    if(Port_PowerArmorTier(atk->side,chr->side)>=2)react=2;


    if (Port_GrabThirdParty(atk->side, chr->side) &&
        (react == 0x1D || react == 0x1E || react == 0x22))
        react = 0xF;


    if (external) {
        if (react == 0x1D || react == 0x1E || react == 0x22)
            return 0;
        extern int Port_SequencePartner(int), Port_Case07PowerTier(int, int);
        extern int Port_Setting(const char *, int);
        extern void Port_GrabDiscardDamage(int);
        int tier = Port_Case07PowerTier(atk->side, chr->side);
        int partner = Port_SequencePartner(chr->side);
        if (case07_interruptible(chr) && tier < 2 && partner >= 0 &&
            (unsigned)partner < 16 && (unsigned)chr->side < 16 &&
            Port_SequencePartner(partner) == chr->side &&
            (((hit->flags & 0x10) && BtlSuper_GetPush(atk, slot) != 0x0p0f) || (react >= 10 && react <= 19) || (react >= 31 && react <= 33) ||
             (react >= 37 && react <= 40))) {
            BtlCollChr * __ptr32 __uptr paired = BtlChar_Get(partner);
            extern int Port_FighterObjId(int);
            sCase07Release[chr->side] = Port_FighterObjId(chr->side) + 1;
            sCase07Release[paired->side] = Port_FighterObjId(paired->side) + 1;
            Port_GrabDiscardDamage(chr->side);
            BtlColl_ApplyRushHit(chr, atk, hit, react, yaw, front, &dir);
            return 1;
        }
        if (!Port_Setting("cinematic_external_damage", 0))
            return 0;
        int damage_flags = (0x800000 << (slot - 2)) | 0x500;
        ({ __auto_type __r2l69 = (atk->side); __auto_type __r2l70 = (damage_flags); __auto_type __r2l71 = (BtlSuper_GetDamage(atk, slot, 0, 0)); __auto_type __r2l72 = (chr); Port_CombatDamageFrom(__r2l72, __r2l71, __r2l70, __r2l69); });
        return 1;
    }

    if (react == 2) {
        BtlColl_ApplyRushNoFlinch(chr, atk, hit, yaw, front);
    } else if (react == 0x1D || react == 0x1E) {
        if (!BtlColl_StartRushCatch(chr, atk, hit, react, yaw)) {
            return 0;
        }
    } else if (react == 0x22) {
        if (!({ __auto_type __r2l73 = (BtlSuper_GetFlags(atk, slot)); __auto_type __r2l74 = (slot); __auto_type __r2l75 = (chr); __auto_type __r2l76 = (atk); BtlColl_StartThrow(__r2l76, __r2l75, __r2l74, __r2l73); })) {
            return 0;
        }
    } else if (chr->noFlinch > 0) {
        BtlColl_ApplyRushNoFlinch(chr, atk, hit, yaw, front);
    } else {
        BtlColl_ApplyRushHit(chr, atk, hit, react, yaw, front, &dir);
    }
    switch (slot) {
    case 2:
        BtlEvent_Raise(atk->side, 0x2B);
        break;
    case 3:
        BtlEvent_Raise(atk->side, 0x2C);
        break;
    case 4:
        BtlEvent_Raise(atk->side, 0x2D);
        break;
    }
    return 1;
}


s32 BtlColl_TryDodge(s32 objId, BtlCollHit *hit) {
    BtlCollChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);
    BtlCollChr * __ptr32 __uptr atk;
    s32 slot;
    s32 canDodge;
    s32 rush;
    s32 ok;
    s32 free;
    s32 used;
    s32 side;

    if (chr == 0) {
        return 0;
    }

    {extern int Port_ReviveProtected(int);if(Port_ReviveProtected(chr->side))return 1;}

    if (BtlChar_IsFrozen(chr)) {
        return 1;
    }

    if (case07_allow_external_technique(chr, hit))
        return 0;


    {extern int Port_StoryAuthoredVictim(int,int,int);
     if(hit->owner&&Port_StoryAuthoredVictim(hit->owner->side,chr->side,hit->owner->slot))return 0;}

    extern int UiVector17(int,int,int,int,float,float);
    extern void Shot21(int,float,float);
    if(!hit->owner||hit->owner->slot<2)Shot21(chr->side,hit->pos.y,hit->vel.y);
    if(hit->owner && UiVector17(chr->side,hit->owner->side,2,hit->owner->slot,hit->vel.x,hit->vel.z))return 1;
    if(!hit->owner && hit->atk && UiVector17(chr->side,hit->atk->side,2,-1,hit->vel.x,hit->vel.z))return 1;
    if (BtlChar_TestFlag(chr, 0xAA)) {
        return 1;
    }
    if (BtlChar_TestFlag(chr, 0x5A)) {
        return 0;
    }
    if (BtlAct_IsTechniqueId(BtlAct_GetCurrent(chr))) {
        slot = BtlAct_GetCurrentClass(chr);
        if (slot >= 2 && slot < 5) {
            if (BtlSuper_GetType(chr, slot) == 8) {
                if (BtlSuper_GetUnk1E(chr, slot) >= hit->unk8) {
                    return 1;
                }
            }
        }
    }
    if (hit->type == 0) {

        if (hit->atk && Port_GrabThirdParty(hit->atk->side, chr->side))
            return 0;

        return BtlChar_TestFlag(chr, 0x44) != 0;
    }
    canDodge = 0;
    rush = 0;
    if (hit->owner == 0) {
        return 0;
    }
    slot = hit->owner->slot;
    atk = BtlChar_Get(hit->owner->side);
    if (hit->owner != 0) {
        switch (slot) {
        case 0 ... 1:
            if (BtlChar_TestFlag(chr, 0x45)

                && !Port_GrabThirdParty(hit->owner->side, chr->side)

            ) {
                return 1;
            }
            if (BtlSkill_GetFlags(atk, slot) & 0x400000) {
                canDodge = 1;
            }
            break;
        case 2 ... 4:
            if (BtlChar_TestFlag(chr, 0x46)

                && !Port_GrabThirdParty(hit->owner->side, chr->side)

            ) {
                return 1;
            }
            canDodge = 1;
            rush = 1;
            break;
        }
    }
    if (!BtlChar_IsFree(chr)) {
        return 0;
    }
    if (!(BtlAnim_GetFlags(BtlAnim_GetId(chr)) & 0xB1) || EftHit_GetHitCount(hit)) {
        return 0;
    }
    if (canDodge) {
    ok = 0;
    free = 0;
    used = 0;
    if (chr->unk106C > 0) {
        ok = 1;
        free = 1;
    } else {
        if (chr->dodgeA > 0) {
            chr->dodgeA--;
            ok = 1;
            used = 1;
        }
        if (chr->dodgeB > 0) {
            chr->dodgeB--;
            ok = 1;
            used = 1;
        }
        if (BtlChar_TestFlag(chr, 0x56)) {
            ok = 1;
            used = 1;
        }
        if (BtlChar_TestFlag(chr, 0x57)) {
            ok = 1;
        }
    }
    if (ok) {
    side = BtlChar_FrameMod(2);
    if (BtlInput_IsHeld(chr, 0x40)) {
        side = 0;
    }
    if (BtlInput_IsHeld(chr, 0x80)) {
        side = 1;
    }
    switch (side) {
    case 0:
        BtlChar_SetFlag(chr, 0x74);
        break;
    case 1:
        BtlChar_SetFlag(chr, 0x75);
        break;
    }
    BtlChar_PlayVoice(chr, 0x1F);
    if (rush) {
        if (!BtlChar_TestFlag(chr, 0x80)) {
            if (free) {
                if (BtlMember_HasAbility(chr, 0x22)) {
                    BtlMember_AddBlast(chr, 100000);
                }
            }
        }
        BtlChar_SetHeldFlag(chr, 0x80);
    }
    if (used) {
        switch (chr->unkE0C) {
        case 0:
            BtlChar_SetFlag(chr, 0xDE);
            break;
        case 1:
            BtlChar_SetFlag(chr, 0xDF);
            break;
        }
    }
        return 1;
    }
    }
    return 0;
}



static int port_big_accept(s32 objId,BtlCollHit *hit,int wantedTier,int owner) {
    extern int Port_BigDeflectMatch(int,int),Port_PowerArmorTier(int,int);
    extern void Port_BigDeflectClear(int);
    BtlCollChr * __ptr32 __uptr chr=BtlChar_FindByObjId(objId);float len;
    if(!chr||owner<0||owner>=16)return 0;
    if(!BtlChar_TestFlag(chr,0x52)||!BtlChar_IsFree(chr))return 0;
    if(!Port_BigDeflectMatch(chr->side,owner))return 0;
    if(Port_PowerArmorTier(owner,chr->side)!=wantedTier)return 0;
    if(({ __auto_type __r2l77 = (BtlColl_GetHitDir(chr,hit,0)); __auto_type __r2l78 = (chr); BtlColl_IsFacing(__r2l78, __r2l77); }))return 0;
    if(!BtlMember_HasBlast(chr,300000))return 0;
    len=Vec3_Length(&hit->vel);
    if(len<0x83126ep-33f)({ __auto_type __r2l79 = (&BtlChar_GetPos(chr)->unk80); __auto_type __r2l80 = (&chr->deflectDir); Vec4_Copy(__r2l80, __r2l79); });
    else Vec4_Scale(&chr->deflectDir,&hit->vel,-0x800000p-23f/len);
    {

      extern void Port_Dbg3(const char*,int,int,int,int);
      int before=((s32* __ptr32 __uptr )BtlMember_GetActiveGauge(chr))[5];
      BtlMember_SubBlast(chr,300000);
      ({ __auto_type __r2l81 = (((s32* __ptr32 __uptr )BtlMember_GetActiveGauge(chr))[5]); __auto_type __r2l82 = (before); __auto_type __r2l83 = (wantedTier); __auto_type __r2l84 = (chr->side); __auto_type __r2l85 = ("big beam accepted actor/tier/stockBefore/stockAfter"); Port_Dbg3(__r2l85, __r2l84, __r2l83, __r2l82, __r2l81); });
    }
    Port_BigDeflectClear(chr->side);
    BtlChar_SetFxBit(chr,0x2E);BtlEvent_Raise(chr->side,0x58);
    BtlCharSnd_PlayCommon(chr,0x14);BtlChar_PlayVoice(chr,0xB);
    return 1;
}
static int port_big_contact(s32 objId,BtlCollHit *hit,int wantedTier) {
    if(hit->type!=0||!hit->atk||hit->unk54!=1)return 0;
    return port_big_accept(objId,hit,wantedTier,hit->atk->side);
}


int Port_BigBeamAccept(s32 objId,BtlCollHit *hit,int wantedTier) {
    if(hit->type!=1||!hit->owner||hit->owner->slot<2||hit->owner->slot>4)return 0;
    return port_big_accept(objId,hit,wantedTier,hit->ownerId);
}



s32 BtlColl_TryDeflect(s32 objId, BtlCollHit *hit) {

    if(port_big_contact(objId,hit,1))return 1;

    BtlCollChr * __ptr32 __uptr chr;
    s32 perfect = 0;
    Vec4 * __ptr32 __uptr vel;
    f32 len;

    chr = BtlChar_FindByObjId(objId);
    if (chr == 0) {
        return 0;
    }
    if (hit->type != 0) {
        return 0;
    }
    if (hit->unk54 == 1) {
        return 0;
    }
    if (hit->atk == 0) {
        return 0;
    }
    if (BtlKiBlast_GetFlagsOfHit(hit) & 2) {
        return 0;
    }
    if (!BtlChar_IsFree(chr)) {
        return 0;
    }
    if (!BtlChar_TestFlag(chr, 0x52) && !BtlChar_TestFlag(chr, 0x54) && BtlAct_TestPoweredSkill(chr, 0x80)) {
        switch (BtlKiBlast_GetTypeOfHit(hit)) {
        case 2 ... 3:
            ({ __auto_type __r2l86 = (BtlChar_FrameMod(2) ? 0xC : 0xD); __auto_type __r2l87 = (chr); BtlCharSnd_PlayCommon(__r2l87, __r2l86); });
            break;
        default:
            BtlCharSnd_PlayCommon(chr, 0x13);
            break;
        }
        return 1;
    }
    if (({ __auto_type __r2l88 = (BtlColl_GetHitDir(chr, hit, 0)); __auto_type __r2l89 = (chr); BtlColl_IsFacing(__r2l89, __r2l88); })) {
        return 0;
    }
    if (BtlChar_TestFlag(chr, 0x41)) {
        if (chr->unk1074 > 0) {
            if (!(BtlParam_GetFlags(chr) & 2)) {
                perfect = 1;
            }
        }
    }
    if (!perfect) {
        switch (hit->atk->kind) {
        case 0:
        case 4:
        case 8:
            if (!BtlChar_TestFlag(chr, 0x50)) {
                return 0;
            }
            break;
        default:
            if (!BtlChar_TestFlag(chr, 0x51)) {
                return 0;
            }
            break;
        }
    }
    switch (BtlKiBlast_GetTypeOfHit(hit)) {
    case 2 ... 3:
        ({ __auto_type __r2l90 = (BtlChar_FrameMod(2) ? 0xC : 0xD); __auto_type __r2l91 = (chr); BtlCharSnd_PlayCommon(__r2l91, __r2l90); });
        break;
    default:
        BtlCharSnd_PlayCommon(chr, 0x13);
        break;
    }
    BtlChar_PlayVoice(chr, 0xB);
    BtlMember_AddBlast(chr, 5000);
    if (perfect) {
        BtlChar_SetFlag(chr, 0x6B);
    }
    vel = &hit->vel;
    len = Vec3_Length(vel);
    if (len < 0x83126ep-33f) {
        ({ __auto_type __r2l92 = (&BtlChar_GetPos(chr)->unk80); __auto_type __r2l93 = (&chr->deflectDir); Vec4_Copy(__r2l93, __r2l92); });
    } else {
        Vec4_Scale(&chr->deflectDir, vel, -0x800000p-23f / len);
    }
    BtlChar_SetFxBit(chr, 0x2E);
    BtlEvent_Raise(chr->side, 0x58);
    return 1;
}


s32 BtlColl_TryReflect(s32 objId, BtlCollHit *hit) {

    if(port_big_contact(objId,hit,2))return 1;

    BtlCollChr * __ptr32 __uptr chr;
    Vec4 * __ptr32 __uptr vel;
    f32 len;

    chr = BtlChar_FindByObjId(objId);
    if (chr == 0) {
        return 0;
    }
    if (hit->type != 0) {
        return 0;
    }
    if (hit->unk54 == 1) {
        return 0;
    }
    if (hit->atk == 0) {
        return 0;
    }
    if (BtlKiBlast_GetFlagsOfHit(hit) & 2) {
        return 0;
    }
    if (!BtlChar_TestFlag(chr, 0x52)) {
        return 0;
    }
    if (!BtlChar_IsFree(chr)) {
        return 0;
    }
    if (({ __auto_type __r2l94 = (BtlColl_GetHitDir(chr, hit, 0)); __auto_type __r2l95 = (chr); BtlColl_IsFacing(__r2l95, __r2l94); })) {
        return 0;
    }
    switch (BtlKiBlast_GetTypeOfHit(hit)) {
    case 2 ... 3:
        ({ __auto_type __r2l96 = (BtlChar_FrameMod(2) ? 0xC : 0xD); __auto_type __r2l97 = (chr); BtlCharSnd_PlayCommon(__r2l97, __r2l96); });
        break;
    default:
        BtlCharSnd_PlayCommon(chr, 0x14);
        break;
    }
    BtlChar_PlayVoice(chr, 0xB);
    vel = &hit->vel;
    len = Vec3_Length(vel);
    if (len < 0x83126ep-33f) {
        ({ __auto_type __r2l98 = (&BtlChar_GetPos(chr)->unk80); __auto_type __r2l99 = (&chr->deflectDir); Vec4_Copy(__r2l99, __r2l98); });
    } else {
        Vec4_Scale(&chr->deflectDir, vel, -0x800000p-23f / len);
    }
    BtlChar_SetFxBit(chr, 0x2E);
    BtlEvent_Raise(chr->side, 0x58);
    return 1;
}


s32 BtlColl_TryAbsorb(s32 objId, BtlCollHit *hit) {
    BtlCollChr * __ptr32 __uptr chr;
    BtlCollChr * __ptr32 __uptr atk;
    s32 slot;
    s32 amount = 0;
    s32 alt = 0;
    s32 n;

    chr = BtlChar_FindByObjId(objId);
    if (chr == 0) {
        return 0;
    }
    if (hit->unk54 == 1) {
        return 0;
    }
    if (!BtlChar_TestFlag(chr, 0x54)) {
        if (BtlChar_TestFlag(chr, 0x41)) {
            if (chr->unk1074 > 0) {
                if (BtlParam_GetFlags(chr) & 2) {
                    alt = hit->type == 0;
                }
            }
        }
        if (!alt) {
            return 0;
        }
    }
    if (!BtlChar_IsFree(chr)) {
        return 0;
    }
    if (({ __auto_type __r2l100 = (BtlColl_GetHitDir(chr, hit, 0)); __auto_type __r2l101 = (chr); BtlColl_IsFacing(__r2l101, __r2l100); })) {
        return 0;
    }
    if (hit->type == 0) {
        if (BtlKiBlast_GetFlagsOfHit(hit) & 2) {
            return 0;
        }
        switch (BtlKiBlast_GetTypeOfHit(hit)) {
        case 2 ... 3:
            return 0;
        }
        amount = BtlKiBlast_GetKiCostOfHit(hit) * 3;
    } else {
        if (hit->owner == 0) {
            return 0;
        }
        slot = hit->owner->slot;
        atk = BtlChar_Get(hit->owner->side);
        switch (slot) {
        case 0 ... 1:
            return 0;
        case 2 ... 4:
            if (!(BtlSuper_GetFlags(atk, slot) & 4)) {
                return 0;
            }
            amount = BtlSuper_GetKiCost(atk, slot);
            n = BtlSuper_GetShots(atk, slot);
            n *= BtlSuper_GetHitsB(atk, slot);
            if (n >= 2) {
                amount /= n;
            }
            break;
        }
    }
    BtlCharSnd_PlayCommon(chr, 0x37);
    if (BtlMember_AddKi(chr, amount) > 0x0p0f) {
        if (!BtlChar_TestFlag(chr, 6)) {
            BtlMember_AddMaxPower(chr, amount * 30000 / 100000);
        }
    }
    BtlChar_SetFxBit(chr, 0x37);
    if (alt) {
        BtlChar_SetFlag(chr, 0x6B);
    }
    return 1;
}



s32 BtlColl_TryGuard(s32 objId, BtlCollHit *hit) {
    BtlCollChr * __ptr32 __uptr chr;
    s32 ret = 0;

    chr = BtlChar_FindByObjId(objId);
    if (chr == 0) {
        return 0;
    }
    if (BtlChar_TestFlag(chr, 0x59)) {
        return 1;
    }
    if (hit->type == 0) {
        ret = BtlColl_GuardBlast(chr, hit);
    } else if (hit->owner != 0) {
        switch (hit->owner->slot) {
        case 0 ... 1:
            ret = BtlColl_GuardStrike(chr, hit);
            break;
        case 2 ... 4:
            ret = BtlColl_GuardRush(chr, hit);
            break;
        }
    }
    return ret;
}



s32 BtlColl_Hit(s32 objId, BtlCollHit *hit) {
    BtlCollChr * __ptr32 __uptr chr;
    s32 ret = 0;

    chr = BtlChar_FindByObjId(objId);
    if (chr == 0) {
        return 0;
    }



    {extern int Port_StoryShieldBystander(int);
     if(Port_StoryShieldBystander(chr->side))return 1;}

    switch (chr->react.id) {
    case 9:
    case 10:
    case 11:
    case 12:
    case 17:
    case 19:
    case 20:
    case 21:
    case 22:
    case 29:
    case 30:
    case 34:
    case 37:
    case 39:
    case 40:
    case 41:
        return 1;
    }
    if (hit->type == 0) {
        ret = BtlColl_HitByBlast(chr, hit);
    } else if (hit->owner != 0) {
        switch (hit->owner->slot) {
        case 0:
        case 1:
            ret = BtlColl_HitByStrike(chr, hit);
            break;
        case 2:
        case 3:
            ret = BtlColl_HitByRush(chr, hit);
            break;
        case 4:
            ret = BtlColl_HitByRush(chr, hit);
            break;
        }
    }
    if (ret) {
        BtlChar_RaiseFirstClash(BtlChar_Get(hit->ownerId));
    }
    return ret;
}


void BtlColl_PlayContactSound(BtlCollHit *hit) {
    BtlCollChr * __ptr32 __uptr atk;
    s32 slot;
    s32 sound;

    switch (hit->type) {
    case 0:
        switch (BtlKiBlast_GetTypeOfHit(hit)) {
        case 2:
            sound = 0x42;
            break;
        case 3:
            sound = BtlChar_FrameMod(2) ? 0xC : 0xD;
            break;
        default:
            sound = BtlChar_FrameMod(2) ? 0x1B : 0x11;
            break;
        }
        if (sound >= 0) {
            BtlCharSnd_RequestAt(&hit->pos, 0, sound, 0xc80000p-16f, 0xbb8000p-13f);
        }
        break;
    case 1:
        if (hit->owner != 0) {
            atk = BtlChar_Get(hit->owner->side);
            slot = hit->owner->slot;
            switch (slot) {
            case 0 ... 1:
                ({ __auto_type __r2l102 = (BtlSkill_GetHitSound(atk, slot)); __auto_type __r2l103 = (hit); BtlColl_PlayHitSound(0, __r2l103, __r2l102); });
                break;
            case 2 ... 4:
                ({ __auto_type __r2l104 = (BtlSuper_GetHitSound(atk, slot, 1)); __auto_type __r2l105 = (hit); BtlColl_PlayHitSound(0, __r2l105, __r2l104); });
                break;
            }
        }
        break;
    }
}


static int BtlColl_RingOutEnabled(void) {

    extern int Battle_GetMode(void), BattleReplay_IsActive(void), Port_NetActive(void);
    extern int Port_StoryActive(void), Port_ScenarioActive(void), Port_Setting(const char *, int);
    int mode = Battle_GetMode();

    if ((mode == 0 || mode == 6) && !BattleReplay_IsActive() && !Port_NetActive() &&
        !Port_StoryActive() && !Port_ScenarioActive()) {
        return Port_Setting("match_ring_out", 1) != 0;
    }

    return 1;
}

void BtlColl_UpdateGround(BtlCollChr *chr) {
    Vec4 vel;
    f32 water;
    s32 landed = 0;
    BtlCollObj * __ptr32 __uptr obj = BtlChar_GetObj(chr);
    BtlCollPose * __ptr32 __uptr pose = BtlChar_GetPos(chr);
    BtlCollGround * __ptr32 __uptr g = &obj->work->ground;
    f32 margin;
    f32 floorY;
    f32 size;
    f32 lo;
    f32 hi;

    BtlChar_GetSnapDelta(chr, &vel, 0, 1);
    if (g->pos.y > 0xc35000p-7f) {
    } else {
        pose->groundPos = g->pos;
        pose->groundNrm = g->nrm;
        pose->groundFlags = g->flags;
    }
    margin = BtlUtil_LengthXZ(&vel) + 0x800000p-23f;
    if (!BtlChar_TestFlag(chr, 0xF)) {
        margin = 0x0p0f;
    }
    if (BtlChar_IsStage4Or27()) {
        if (!(g->flags & 0x80)) {
            margin = 0x0p0f;
        }
    }
    if (BtlChar_TestFlag(chr, 0xE)) {
        margin = 0x0p0f;
    }
    if (BtlChar_TestFlag(chr, 0x58)) {
        margin = 0x0p0f;
    }
    if (BtlChar_TestFlag(chr, 0x24)) {
        margin = 0x0p0f;
    }
    floorY = pose->groundPos.y - pose->unk20.y;
    if (floorY - margin < pose->pos.y) {
        pose->pos.y = floorY;
        if (vel.y > 0x0p0f) {
            pose->velY = 0x0p0f;
            landed = 1;
        }
    }
    if (BtlChar_TestFlag(chr, 0x10)) {
        landed = 1;
        pose->velY = 0x0p0f;
        pose->pos.y = pose->groundPos.y - pose->unk20.y;
    }
    if (obj->work->hitFlags & 0x40) {
        BtlChar_SetFlag(chr, 0x20);
        BtlChar_ClearFlag(chr, 0xF);
        if (BtlChar_TestFlag(chr, 0xA)) {
            if (obj->work->hitFlags & 0x80) {
                BtlMember_Damage(chr, 200, 0);
            }
            if (obj->work->hitFlags & 0x100) {
                BtlMember_Damage(chr, 600, 0);
            }
            if (obj->work->hitFlags & 0x200) {
                BtlMember_Damage(chr, 1000, 0);
            }
        }
    } else if (landed) {
        BtlChar_SetHeldFlag(chr, 0xF);
    } else {
        BtlChar_ClearFlag(chr, 0xF);
    }
    BtlChar_ClearFlag(chr, 0x11);
    BtlChar_ClearFlag(chr, 0x12);
    if (BtlStage_GetWaterLevel(&water)) {
        if (water < g->pos.y) {

            extern int PortStages_IslandWaterAction(void);
            extern void BtlChar_PlaceAtStart(void *);
            if (pose->pos.y + pose->unk20.y >= water) {
                int action = PortStages_IslandWaterAction();
                if (action == 2) {
                    BtlChar_PlaceAtStart(chr);
                    return;
                }
                if (action == 1) {
                    extern void IslandWaterRingSplash(int, float, float, float, float);
                    if (!BtlChar_TestFlag(chr, 7))
                        IslandWaterRingSplash(chr->objId, pose->pos.x, water, pose->pos.z, pose->velY);
                    BtlChar_SetHeldFlag(chr, 7);
                }
            }

            size = BtlCharApi_GetHeight(chr->objId);
            if (water < pose->pos.y - size * 0x800000p-24f) {
                BtlChar_SetHeldFlag(chr, 0x11);
            }
            lo = pose->pos.y - size;
            hi = pose->pos.y + pose->unk98 * 0xf00000p-19f * 0xa3d70ap-29f;
            if (lo < water && water < hi) {
                BtlChar_SetHeldFlag(chr, 0x12);
            }
        }
    }
    if (BtlChar_IsFlagRaised(chr, 0x11)) {
        BtlChar_GetPos(chr)->velY *= 0x800000p-24f;
    }
    if (BtlChar_IsStage4Or27()) {
        if (pose->groundPos.y < BtlChar_RingOutHeight()) {
            BtlChar_ClearFlag(chr, 0x17);
        }
        extern int DFProtectO(void*);if (!DFProtectO(chr)&&BtlColl_RingOutEnabled()) {
            if ((obj->work->hitFlags & 0x20) && !(obj->work->unk18060 & 0xC0)) {
                BtlChar_SetHeldFlag(chr, 7);
            }
            if (obj->work->hitFlags & 0x40) {
                BtlChar_SetHeldFlag(chr, 7);
            }
            if (landed && !(g->flags & 0xC0)) {
                BtlChar_SetHeldFlag(chr, 7);
            }
        }
    }
    if (obj->work->hitFlags & 0x20) {
        BtlChar_SetHeldFlag(chr, 0x1F);
    } else {
        BtlChar_ClearFlag(chr, 0x1F);
    }
}


void BtlColl_ClearActionBits(BtlCollChr *chr) {
    chr->actBits = 0;
    BtlColl_SetUnk1294(chr, -1);
}


void BtlColl_AddActionBit(BtlCollChr *chr, s32 action) {
    u64 bit = 0;

    switch (action) {
    case 0x70:
        bit = 1;
        break;
    case 0x73:
        bit = 2;
        break;
    case 0x74:
        bit = 4;
        break;
    case 0x77:
        bit = 8;
        break;
    case 0x7E:
        bit = 0x10;
        break;
    case 0x80:
        bit = 0x20;
        break;
    case 0x82:
        bit = 0x40;
        break;
    case 0x7B: case 0x7C:
        bit = 0x8000000;
        break;
    case 0x19:
        bit = 0x80;
        break;
    case 0x5A: case 0x5B: case 0x5C: case 0x5D:
        bit = 0x100;
        break;
    case 0x44:
        bit = 0x200;
        break;
    case 0x47: case 0x48: case 0x49: case 0x4A: case 0x4B: case 0x4C:
        bit = 0x400;
        break;
    case 0x53: case 0x54: case 0x55: case 0x56: case 0x57:
        bit = 0x800;
        break;
    case 0x6B: case 0x6C: case 0x6D: case 0x6E: case 0x6F:
        bit = 0x2000000000ULL;
        break;
    case 0xAE:
        bit = 0x1000;
        break;
    case 0xAF:
        bit = 0x2000;
        break;
    case 0xB0:
        bit = 0x4000;
        break;
    case 0xB1:
        bit = 0x8000;
        break;
    case 0xB2:
        bit = 0x10000;
        break;
    case 0xB3:
        bit = 0x20000;
        break;
    case 0x5E:
        bit = 0x40000;
        break;
    case 0x5F:
        bit = 0x80000;
        break;
    case 0x60:
        bit = 0x100000;
        break;
    case 0x61:
        bit = 0x200000;
        break;
    case 0x62:
        bit = 0x400000;
        break;
    case 0x63:
        bit = 0x800000;
        break;
    case 0x66:
        bit = 0x1000000;
        break;
    case 0x64: case 0x65:
        bit = 0x2000000;
        break;
    case 0x84: case 0x85:
        bit = 0x80000000ULL;
        break;
    case 0xB4:
        bit = 0x4000000;
        break;
    case 0xB6:
        bit = 0x40000000;
        break;
    case 0x90:
        bit = 0x20000000;
        break;
    case 0x9B:
        bit = 0x10000000;
        break;
    case 0x99:
        bit = 0x100000000ULL;
        break;
    case 0x93:
        bit = 0x200000000ULL;
        break;
    case 0x96:
        bit = 0x400000000ULL;
        break;
    case 0x34:
        bit = 0x800000000ULL;
        break;
    case 0xA2:
        bit = 0x1000000000ULL;
        break;
    case 0x25:
        bit = 0x20000000000ULL;
        break;
    case 0x26:
        bit = 0x40000000000ULL;
        break;
    case 0x28: case 0x2A:
        bit = 0x80000000000ULL;
        break;
    case 0xD7:
        bit = 0x100000000000ULL;
        break;
    case 0x24:
        bit = 0x200000000000ULL;
        break;
    case 0x42:
        bit = 0x400000000000ULL;
        break;
    default:
        break;
    }
    chr->actBits |= bit;
}


void BtlColl_SetUnk1294(BtlCollChr *chr, s32 v) {
    chr->unk1294 = v;
}


void BtlColl_SetFramesToReach(BtlCollChr *chr, f32 scale) {
    f32 len;
    f32 have;
    f32 rate;
    f32 need;

    len = BtlAnim_GetLength(chr);
    have = BtlAnim_GetFrame(chr);
    rate = BtlAnim_GetStep(chr);
    need = len * scale;
    if (need <= have) {
        return;
    }
    if (rate < 0xa3d70ap-30f) {
        return;
    }
    BtlColl_SetUnk1294(chr, (s32)((need - have) / rate + 0xfd70a3p-24f));
}
int UiForecast17(int id,void*raw){
 BtlCollHit*h=raw;
 BtlCollChr*c=BtlChar_FindByObjId(id);
 extern int UiReady17(int);
 extern int Port_StoryAuthoredVictim(int,int,int),Port_ReviveProtected(int);
 return c&&h->owner&&h->owner->slot>=2&&h->owner->slot<=4&&UiReady17(c->side)&&
 !Port_ReviveProtected(c->side)&&!BtlChar_IsFrozen(c)&&!case07_allow_external_technique(c,h)&&
 !Port_StoryAuthoredVictim(h->owner->side,c->side,h->owner->slot);
}
void UiAhead17(int id,void*raw,float x,float z){
 BtlCollHit*h=raw;
 BtlCollChr*c=BtlChar_FindByObjId(id);
 extern int UiVector17(int,int,int,int,float,float);
 UiVector17(c->side,h->owner->side,2,h->owner->slot,x,z);
}

void UiRadius17(int id,void*raw,float*lo,float*hi){
 BtlCollHit*h=raw;
 if(!h->owner||h->owner->slot<2||h->owner->slot>4)return;
 BtlCollChr*c=BtlChar_FindByObjId(id);
 extern void UiZone17(int,int,int,float*,float*);
 if(c)UiZone17(c->side,h->owner->side,h->owner->slot,lo,hi);
}
