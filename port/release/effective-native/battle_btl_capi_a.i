# 1 "/src/src/battle/btl_capi_a.c"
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
# 1 "/src/src/battle/btl_capi_a.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/battle/btl_capi_a.c" 2
# 1 "include/battle/btl_capi_a.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/btl_capi_a.h" 2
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
# 6 "include/battle/btl_capi_a.h" 2
# 24 "include/battle/btl_capi_a.h"
typedef struct BtlCapiPose {
               Vec4 pos;
               Vec4 rot;
               Vec4 dispOfs;
               Vec4 vel;
               Vec4 move;
               Vec4 rootPos;
               Vec4 rootRot;
               Vec4 impulse;
               Vec4 dir;
               f32 pitch;
               f32 yaw;
               f32 speed;
               f32 fallSpeed;
               u8 unkA0[0xB0 - 0xA0];
               Vec4 ground;
               u8 unkC0[0xF0 - 0xC0];
} BtlCapiPose;


typedef struct BtlCapiChr {
                 s32 player;
                 s32 pad;
                 s32 side;
                 s32 objId;
                 BtlCapiPose pose;
                 u8 unk100[0xD78 - 0x100];
                 f32 charge;
                 u8 unkD7C[0xDEC - 0xD7C];
                 f32 blastCharge;
                 u8 unkDF0[0xE90 - 0xDF0];
                 s32 thrTech;
                 s32 thrAtkSide;
                 u8 unkE98[0xEA0 - 0xE98];
                 s32 thrUnk10;
                 u8 unkEA4[0xEAC - 0xEA4];
                 s32 thrUnk1C;
                 u8 unkEB0[0xED8 - 0xEB0];
                 s32 thrUnk48;
                 s32 thrUnk4C;
                 u8 unkEE0[0xFFC - 0xEE0];
                 s32 unkFFC;

                 u8 unk1000[0x1330 - 0x1000];
                 s32 partnerOn;
                 u8 unk1334[0x1338 - 0x1334];
                 s32 partnerObjId;
                 u8 unk133C[0x1600 - 0x133C];
} BtlCapiChr;


typedef struct BtlCapiParam {
               u16 flags0;
               u8 unk2;
               s8 auraType;
               u8 unk4[0xC - 0x4];
               f32 radius;
               s32 flags;
               u8 unk14[0xC8 - 0x14];
               f32 unkC8;
} BtlCapiParam;


typedef struct BtlCapiKiBlast {
               u8 unk0[2];
               s8 type;
               u8 unk3[0x34 - 3];
} BtlCapiKiBlast;


typedef struct BtlCapiNode {
               u8 unk0[0x10];
               Mtx44 mtx;
               Mtx44 unk50;
               Vec4 unk90;
               Quat rot;
} BtlCapiNode;


typedef struct BtlCapiPart {
               u8 unk0[0x5C];
               f32 unk5C;
} BtlCapiPart;


typedef struct BtlCapiObj {
                u8 unk0[0xC];
                s32 chara;
                u8 unk10[0x58 - 0x10];
                s32 unk58;
                u8 unk5C[0x9C - 0x5C];
                s32 unk9C[5];
                u8 unkB0[0x91C - 0xB0];
                BtlCapiParam * __ptr32 __uptr param;
                u8 unk920[4];
                BtlCapiKiBlast * __ptr32 __uptr kiBlasts;
                u8 unk928[4];
                void * __ptr32 __uptr supers;
                void * __ptr32 __uptr skills;
                u8 unk934[0x960 - 0x934];
                Vec4 rot;
                Vec4 pos;
                u8 unk980[0xA40 - 0x980];
                union {
        u64 flags64;
        s32 flags;
    } u;
                u8 unkA48[0xFA0 - 0xA48];
                Vec4 * __ptr32 __uptr bodyPos;
                u8 unkFA4[0xFF0 - 0xFA4];
                f32 unkFF0;
                f32 height;
                f32 unkFF8;
                f32 centerHeight;
                 f32 unk1000;
} BtlCapiObj;


typedef struct BtlCapiMgr {
               u8 unk0[0x5C];
               f32 clashBias;
} BtlCapiMgr;

s32 BtlCharApi_GetChara(s32 objId);
f32 BtlCharApi_GetHeight(s32 objId);
f32 BtlCharApi_GetBodyUnkFF8(s32 objId);
f32 BtlCharApi_GetCenterHeight(s32 objId);
f32 BtlCharApi_GetBodyUnk1000(s32 objId);
s32 BtlCharApi_ObjGetParamFlags0(s32 objId);
s32 BtlCharApi_ObjGetParamFlags(s32 objId);
s32 BtlCharApi_GetAuraType(s32 objId);
f32 BtlCharApi_GetParamUnkC8(s32 objId);
s32 BtlCharApi_GetCostume(s32 objId);
s32 BtlCharApi_HasKiBlastType2(s32 objId);
s32 BtlCharApi_HasKiBlastType3(s32 objId);
s32 BtlCharApi_IsFighter(s32 objId);
s32 BtlCharApi_GetObjIdOfPlayer(s32 player);
s32 BtlCharApi_GetPlayer(s32 objId);
s32 BtlCharApi_GetOpponentObjId(s32 objId);
s32 BtlCharApi_GetPartnerObjId(s32 objId);
s32 BtlCharApi_GetPlayerObjUnk9C(s32 player, u32 n);
void *BtlCharApi_GetPlayerSuperData(s32 player);
void *BtlCharApi_GetPlayerSkillData(s32 player);
s32 BtlCharApi_GetPlayerObjUnk58(s32 player);
void BtlCharApi_GetPos(s32 objId, Vec4 *out);
void BtlCharApi_GetBasePos(s32 objId, Vec4 *out);
void BtlCharApi_GetRot(s32 objId, Vec4 *out);
void BtlCharApi_GetModelRot(s32 objId, Vec4 *out);
f32 BtlCharApi_GetYaw(s32 objId);
void BtlCharApi_GetVelocity(s32 objId, Vec4 *out);
void BtlCharApi_GetFrameMove(s32 objId, Vec4 *out);
void BtlCharApi_GetDir(s32 objId, Vec4 *out);
f32 BtlCharApi_GetSpeed(s32 objId);
f32 BtlCharApi_GetFallSpeed(s32 objId);
f32 BtlCharApi_GetGroundY(s32 objId);
f32 BtlCharApi_GetAltitude(s32 objId);
void BtlCharApi_GetNodePos(s32 objId, s32 node, Vec4 *out);
void BtlCharApi_GetNodeUnk90(s32 objId, s32 node, Vec4 *out);
void BtlCharApi_GetNodeMtx(s32 objId, s32 node, Mtx44 *out);
void BtlCharApi_GetNodeMtx50(s32 objId, s32 node, Mtx44 *out);
void BtlCharApi_GetNodeRot(s32 objId, s32 node, Vec4 *out);
void BtlCharApi_GetNodeQuat(s32 objId, s32 node, Quat *out);
f32 BtlCharApi_GetPartUnk5C(s32 objId, s32 n);
f32 BtlCharApi_GetCloseRange(s32 objId);
f32 BtlCharApi_ObjExistsF(s32 objId);
s32 BtlCharApi_IsClose(s32 objId);
s32 BtlCharApi_IsSightBlocked(s32 objId);
s32 BtlCharApi_IsOnGround(s32 objId);
s32 BtlCharApi_IsInWater(s32 objId);
s32 BtlCharApi_IsHidden(s32 objId);
s32 BtlCharApi_IsFrozen(s32 objId);
s32 BtlCharApi_AnyFrozen(void);
s32 BtlCharApi_TestStageBreakA(s32 objId);
s32 BtlCharApi_TestStageBreakB(s32 objId);
f32 BtlCharApi_GetChargeRate(s32 objId);
s32 BtlCharApi_GetActionFxKind(s32 objId);
f32 BtlCharApi_GetClashBias(void);
f32 BtlCharApi_GetBlindRatio(s32 objId);
s32 BtlCharApi_GetRushFinishPhase(s32 objId);
void BtlCharApi_ObjPushYaw(s32 objId, f32 yaw, f32 len, f32 arg);
void BtlCharApi_ObjPushDir(s32 objId, Vec4 *dir, f32 len, f32 arg);
f32 BtlCharApi_GetRadius(s32 objId);
void BtlCharApi_GetBodyPos(s32 objId, Vec4 *out);
void BtlCharApi_CalcAimDir(s32 objId, s32 node, Vec4 *from, Vec4 *out, f32 minPitch, f32 maxPitch);
void BtlCharApi_CalcAimDir45(s32 objId, Vec4 *from, Vec4 *out);
void BtlCharApi_GetDeflectDir(s32 objId, Vec4 *out);
s32 BtlCharApi_IsLockedOn(s32 objId);
s32 BtlCharApi_IsChargingKiBlast(s32 objId);
s32 BtlCharApi_IsInTechnique(s32 objId);
s32 BtlCharApi_EnteredTechnique(s32 objId);
s32 BtlCharApi_IsRushConnected(s32 objId);
s32 BtlCharApi_IsInRushSequence(s32 objId);
s32 BtlCharApi_IsInSkill(s32 objId);
s32 BtlCharApi_IsSkillStart(s32 objId);
s32 BtlCharApi_IsSkillApplied(s32 objId);
s32 BtlCharApi_IsInClashA(s32 objId);
s32 BtlCharApi_IsInClashBC(s32 objId);
s32 BtlCharApi_IsChargingKi(s32 objId);
s32 BtlCharApi_IsMaxPowerStart(s32 objId);
s32 BtlCharApi_IsChanging(s32 objId);
s32 BtlCharApi_TestAnimFlag10(s32 objId);
s32 BtlCharApi_IsCircleDash(s32 objId);
s32 BtlCharApi_IsModelNew(s32 objId);
s32 BtlCharApi_HasWeaponOut(s32 objId);
# 3 "/src/src/battle/btl_capi_a.c" 2
# 25 "/src/src/battle/btl_capi_a.c"
extern BtlCapiMgr * __ptr32 __uptr gBtlChars;
extern f32 Port_sqrtf(f32 x);

extern s32 BtlChar_GetCount(void);
extern BtlCapiChr *BtlChar_Get(s32 idx);
extern BtlCapiChr *BtlChar_FindByObjId(s32 objId);
extern BtlCapiObj *BtlObj_Get(s32 objId);
extern BtlCapiObj *BtlChar_GetObj(BtlCapiChr *chr);
extern BtlCapiPose *BtlChar_GetPos(BtlCapiChr *chr);
extern s32 BtlChar_TestFlag(BtlCapiChr *chr, s32 flag);
extern s32 BtlChar_IsFrozen(BtlCapiChr *chr);
extern f32 BtlChar_RandF(void);
extern f32 BtlChar_GetSpacing(BtlCapiChr *chr, s32 mode);
extern void *BtlMember_GetActive(BtlCapiChr *chr);
extern s32 BtlOpp_GetObjId(BtlCapiChr *chr);
extern void BtlOpp_GetNodePos(BtlCapiChr *chr, s32 node, Vec4 *out);
extern void BtlOpp_GetDelta(BtlCapiChr *chr, Vec4 *out);
extern s32 BtlAct_GetCurrent(BtlCapiChr *chr);
extern s32 BtlAct_GetPrev(BtlCapiChr *chr);
extern s32 BtlAct_IsTechniqueId(s32 action);
extern s32 BtlAct_GetCurrentClass(BtlCapiChr *chr);
extern s32 BtlAct_GetMotionLevel(BtlCapiChr *chr, s32 anim);
extern s32 BtlAnim_GetId(BtlCapiChr *chr);
extern s32 BtlAnim_GetFlags(s32 anim);
extern s32 BtlParam_GetFlags(BtlCapiChr *chr);
extern s32 BtlParam_GetAuraKind(BtlCapiChr *chr);
extern s32 BtlSuper_GetFlags(BtlCapiChr *chr, s32 slot);
extern BtlCapiNode *BtlObj_GetNode(BtlCapiObj *obj, s32 node);
extern BtlCapiPart *BtlObj_FindBound(BtlCapiObj *obj, s32 n);
extern void BtlObj_GetNodeVelocity(BtlCapiObj *obj, s32 node, Vec4 *out);
extern void BtlObj_AddPush(BtlCapiObj *obj, Vec4 *v, f32 arg);

extern void Vec4_Copy(Vec4 *dst, Vec4 *src);
extern void Vec4_Add(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec4_Sub(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec4_Scale(Vec4 *dst, Vec4 *src, f32 scale);
extern f32 Vec3_Length(Vec4 *v);
extern void Vec3_Normalize(Vec4 *dst, Vec4 *src);
extern void Vec4_SetZeroW1(Vec4 *dst);
extern void Vec4_SetZero(Vec4 *dst);
extern void Mtx_Copy(Mtx44 *dst, Mtx44 *src);
extern void Vec3_RotateAxis(Vec4 *out, Vec4 *v, Vec4 *axis, f32 angle);
extern void Mtx_StoreIdentity(Mtx44 *m);
extern f32 Mathf_Sin(f32 angle);
extern f32 Mathf_Cos(f32 angle);
extern f32 BtlUtil_ClampF(f32 v, f32 lo, f32 hi);
extern f32 BtlUtil_LengthXZ(Vec4 *v);
extern void BtlUtil_WrapAngles(Vec4 *dst, Vec4 *src);
extern void Quat_ToEuler(Vec4 *out, Quat *q);
extern void Quat_SetIdentity(Quat *q);


s32 BtlCharApi_GetChara(s32 objId) {
    BtlCapiObj * __ptr32 __uptr obj = BtlObj_Get(objId);

    if (obj != 0) {
        return obj->chara;
    }
    return 0;
}


f32 BtlCharApi_GetHeight(s32 objId) {
    BtlCapiObj * __ptr32 __uptr obj = BtlObj_Get(objId);

    if (obj != 0) {
        return obj->height;
    }
    return 0xa00000p-20f;
}


f32 BtlCharApi_GetBodyUnkFF8(s32 objId) {
    BtlCapiObj * __ptr32 __uptr obj = BtlObj_Get(objId);

    if (obj != 0) {
        return obj->unkFF8;
    }
    return 0xa00000p-20f;
}



f32 BtlCharApi_GetCenterHeight(s32 objId) {
    BtlCapiObj * __ptr32 __uptr obj = BtlObj_Get(objId);

    if (obj != 0) {
        return obj->centerHeight;
    }
    return 0xa00000p-21f;
}


f32 BtlCharApi_GetBodyUnk1000(s32 objId) {
    BtlCapiObj * __ptr32 __uptr obj = BtlObj_Get(objId);

    if (obj != 0) {
        return obj->unk1000;
    }
    return 0xa00000p-21f;
}


s32 BtlCharApi_ObjGetParamFlags0(s32 objId) {
    BtlCapiObj * __ptr32 __uptr obj = BtlObj_Get(objId);

    if (obj != 0) {
        return obj->param->flags0;
    }
    return 0;
}


s32 BtlCharApi_ObjGetParamFlags(s32 objId) {
    BtlCapiObj * __ptr32 __uptr obj = BtlObj_Get(objId);

    if (obj != 0) {
        return obj->param->flags;
    }
    return 0;
}



s32 BtlCharApi_GetAuraType(s32 objId) {
    BtlCapiChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);
    BtlCapiObj * __ptr32 __uptr obj;

    if (chr != 0) {
        if (BtlChar_GetObj(chr)->u.flags & 0x40000) {
            return 3;
        }
        return BtlParam_GetAuraKind(chr);
    }
    obj = BtlObj_Get(objId);
    if (obj != 0) {
        if (obj->param == 0) {
            return 0;
        }
        if (obj->u.flags & 0x40000) {
            return 3;
        }
        return obj->param->auraType;
    }
    return 0;
}


f32 BtlCharApi_GetParamUnkC8(s32 objId) {
    BtlCapiObj * __ptr32 __uptr obj = BtlObj_Get(objId);

    if (obj != 0 && obj->param != 0) {
        return obj->param->unkC8;
    }
    return 0x0p0f;
}


s32 BtlCharApi_GetCostume(s32 objId) {
    BtlCapiChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);

    if (chr != 0) {
        return ((s32 * __ptr32 __uptr )BtlMember_GetActive(chr))[1];
    }
    return 0;
}






s32 BtlCharApi_HasKiBlastType2(s32 objId) {
    BtlCapiObj * __ptr32 __uptr obj = BtlObj_Get(objId);
    BtlCapiKiBlast * __ptr32 __uptr e;
    s32 i;

    if (obj == 0) {
        return 0;
    }
    e = obj->kiBlasts;
    if (e == 0) {
        return 0;
    }
    for (i = 0; i < 13; i++) {
        if (e[i].type == 2) {
            return 1;
        }
    }
    return 0;
}


s32 BtlCharApi_HasKiBlastType3(s32 objId) {
    BtlCapiObj * __ptr32 __uptr obj = BtlObj_Get(objId);
    BtlCapiKiBlast * __ptr32 __uptr e;
    s32 i;

    if (obj == 0) {
        return 0;
    }
    e = obj->kiBlasts;
    if (e == 0) {
        return 0;
    }
    for (i = 0; i < 13; i++) {
        if (e[i].type == 3) {
            return 1;
        }
    }
    return 0;
}


s32 BtlCharApi_IsFighter(s32 objId) {
    return BtlChar_FindByObjId(objId) != 0;
}


s32 BtlCharApi_GetObjIdOfPlayer(s32 player) {
    BtlCapiChr * __ptr32 __uptr chr = BtlChar_Get(player);

    if (chr != 0) {
        return chr->objId;
    }
    return player;
}


s32 BtlCharApi_GetPlayer(s32 objId) {
    BtlCapiChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);

    if (chr != 0) {
        return chr->player;
    }
    return -1;
}


s32 BtlCharApi_GetOpponentObjId(s32 objId) {
    BtlCapiChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);

    if (chr != 0) {
        return BtlOpp_GetObjId(chr);
    }
    return 0;
}


s32 BtlCharApi_GetPartnerObjId(s32 objId) {
    BtlCapiChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);


    if (chr == 0) {
        return objId;
    }
    if (chr->partnerOn == 0) {
        return objId;
    }
    return chr->partnerObjId;
}


s32 BtlCharApi_GetPlayerObjUnk9C(s32 player, u32 n) {
    BtlCapiChr * __ptr32 __uptr chr = BtlChar_Get(player);
    BtlCapiObj * __ptr32 __uptr obj;

    if (chr != 0) {
        obj = BtlChar_GetObj(chr);
        if (obj != 0) {
            if (n >= 5) {
                return 0;
            }
            return obj->unk9C[n];
        }
        return 0;
    }
    return 0;
}


void *BtlCharApi_GetPlayerSuperData(s32 player) {
    BtlCapiChr * __ptr32 __uptr chr = BtlChar_Get(player);
    BtlCapiObj * __ptr32 __uptr obj;

    if (chr != 0) {
        obj = BtlChar_GetObj(chr);
        if (obj != 0) {
            return obj->supers;
        }
        return 0;
    }
    return 0;
}


void *BtlCharApi_GetPlayerSkillData(s32 player) {
    BtlCapiChr * __ptr32 __uptr chr = BtlChar_Get(player);
    BtlCapiObj * __ptr32 __uptr obj;

    if (chr != 0) {
        obj = BtlChar_GetObj(chr);
        if (obj != 0) {
            return obj->skills;
        }
        return 0;
    }
    return 0;
}


s32 BtlCharApi_GetPlayerObjUnk58(s32 player) {
    BtlCapiChr * __ptr32 __uptr chr = BtlChar_Get(player);
    BtlCapiObj * __ptr32 __uptr obj;

    if (chr != 0) {
        obj = BtlChar_GetObj(chr);
        if (obj != 0) {
            return obj->unk58;
        }
        return 0;
    }
    return 0;
}


void BtlCharApi_GetPos(s32 objId, Vec4 *out) {
    BtlCapiChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);
    BtlCapiObj * __ptr32 __uptr obj;

    if (chr != 0) {
        ({ __auto_type __r2l1 = (&BtlChar_GetPos(chr)->dispOfs); __auto_type __r2l2 = (&BtlChar_GetPos(chr)->pos); __auto_type __r2l3 = (out); Vec4_Add(__r2l3, __r2l2, __r2l1); });
        return;
    }
    obj = BtlObj_Get(objId);
    if (obj != 0) {
        Vec4_Copy(out, &obj->pos);
        return;
    }
    Vec4_SetZeroW1(out);
}


void BtlCharApi_GetBasePos(s32 objId, Vec4 *out) {
    BtlCapiChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);
    BtlCapiObj * __ptr32 __uptr obj;

    if (chr != 0) {
        ({ __auto_type __r2l4 = (&BtlChar_GetPos(chr)->pos); __auto_type __r2l5 = (out); Vec4_Copy(__r2l5, __r2l4); });
        return;
    }
    obj = BtlObj_Get(objId);
    if (obj != 0) {
        Vec4_Copy(out, &obj->pos);
        return;
    }
    Vec4_SetZeroW1(out);
}


void BtlCharApi_GetRot(s32 objId, Vec4 *out) {
    BtlCapiChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);
    BtlCapiObj * __ptr32 __uptr obj;

    if (chr != 0) {
        ({ __auto_type __r2l6 = (&BtlChar_GetPos(chr)->rot); __auto_type __r2l7 = (out); Vec4_Copy(__r2l7, __r2l6); });
        return;
    }
    obj = BtlObj_Get(objId);
    if (obj != 0) {
        Vec4_Copy(out, &obj->rot);
        return;
    }
    Vec4_SetZero(out);
}



void BtlCharApi_GetModelRot(s32 objId, Vec4 *out) {
    Quat q;
    Vec4 euler;
    BtlCapiChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);
    BtlCapiObj * __ptr32 __uptr obj;
    BtlCapiNode * __ptr32 __uptr node;

    if (chr != 0) {
        ({ __auto_type __r2l8 = (&BtlChar_GetPos(chr)->rot); __auto_type __r2l9 = (out); Vec4_Copy(__r2l9, __r2l8); });
        ({ __auto_type __r2l10 = (&BtlChar_GetPos(chr)->rootRot); __auto_type __r2l11 = (out); __auto_type __r2l12 = (out); Vec4_Add(__r2l12, __r2l11, __r2l10); });
        BtlUtil_WrapAngles(out, out);
    } else {
        obj = BtlObj_Get(objId);
        if (obj != 0) {
            Vec4_Copy(out, &obj->rot);
            node = BtlObj_GetNode(obj, 0);
            if (node != 0) {
                Vec4_Copy((Vec4 * __ptr32 __uptr )&q, (Vec4 * __ptr32 __uptr )&node->rot);
                Quat_ToEuler(&euler, &q);
                Vec4_Add(out, out, &euler);
                BtlUtil_WrapAngles(out, out);
            }
        } else {
            Vec4_SetZero(out);
        }
    }
}


f32 BtlCharApi_GetYaw(s32 objId) {
    BtlCapiChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);
    BtlCapiObj * __ptr32 __uptr obj;

    if (chr != 0) {
        return BtlChar_GetPos(chr)->yaw;
    }
    obj = BtlObj_Get(objId);
    if (obj != 0) {
        return obj->rot.y;
    }
    return 0x0p0f;
}


void BtlCharApi_GetVelocity(s32 objId, Vec4 *out) {
    BtlCapiChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);

    if (chr != 0) {
        ({ __auto_type __r2l13 = (&BtlChar_GetPos(chr)->vel); __auto_type __r2l14 = (out); Vec4_Copy(__r2l14, __r2l13); });
        return;
    }
    Vec4_SetZero(out);
}


void BtlCharApi_GetFrameMove(s32 objId, Vec4 *out) {
    BtlCapiChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);

    if (chr != 0) {
        ({ __auto_type __r2l15 = (&BtlChar_GetPos(chr)->move); __auto_type __r2l16 = (out); Vec4_Copy(__r2l16, __r2l15); });
        return;
    }
    Vec4_SetZero(out);
}


void BtlCharApi_GetDir(s32 objId, Vec4 *out) {
    BtlCapiChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);

    if (chr != 0) {
        ({ __auto_type __r2l17 = (&BtlChar_GetPos(chr)->dir); __auto_type __r2l18 = (out); Vec4_Copy(__r2l18, __r2l17); });
        return;
    }
    Vec4_SetZero(out);
}


f32 BtlCharApi_GetSpeed(s32 objId) {
    BtlCapiChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);

    if (chr != 0) {
        return BtlChar_GetPos(chr)->speed;
    }
    return 0x0p0f;
}


f32 BtlCharApi_GetFallSpeed(s32 objId) {
    BtlCapiChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);

    if (chr != 0) {
        return BtlChar_GetPos(chr)->fallSpeed;
    }
    return 0x0p0f;
}


f32 BtlCharApi_GetGroundY(s32 objId) {
    BtlCapiChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);

    if (chr != 0) {
        return BtlChar_GetPos(chr)->ground.y;
    }
    return 0x0p0f;
}


f32 BtlCharApi_GetAltitude(s32 objId) {
    Vec4 pos;

    BtlCharApi_GetPos(objId, &pos);
    return BtlCharApi_GetGroundY(objId) - pos.y;
}


# 1 "port/include/mod_imported_muzzle.h" 1




static int MIM_Repair(int chara,int node,float rootY,const float *anchor,const float *left,const float *right,float *out){
 int i;float y;if((chara!=213&&chara!=245)||node!=0x36||!left||!right)return 0;
 for(i=0;i<3;i++)if(!(left[i]>-100000&&left[i]<100000&&right[i]>-100000&&right[i]<100000))return 0;
 y=(left[1]+right[1])*0x800000p-24f;if(!(rootY-y>0x800000p-24f)|| (anchor&&anchor[1]<(rootY+y)*0x800000p-24f))return 0;
 for(i=0;i<3;i++)out[i]=(left[i]+right[i])*0x800000p-24f;out[3]=1;return 1;
}
# 519 "/src/src/battle/btl_capi_a.c" 2
static int Port_ImportedMuzzle(BtlCapiObj*obj,int node,BtlCapiNode*n,Vec4*out){
 BtlCapiNode* __ptr32 __uptr l,* __ptr32 __uptr r;if(!obj||(obj->chara!=213&&obj->chara!=245)||node!=0x36)return 0;
 l=BtlObj_GetNode(obj,0x15);r=BtlObj_GetNode(obj,0x23);
 return MIM_Repair(obj->chara,node,obj->pos.y,n?(float* __ptr32 __uptr )&n->mtx.m[3]:0,l?(float* __ptr32 __uptr )&l->mtx.m[3]:0,r?(float* __ptr32 __uptr )&r->mtx.m[3]:0,(float* __ptr32 __uptr )out);
}


void BtlCharApi_GetNodePos(s32 objId, s32 node, Vec4 *out) {
    BtlCapiObj * __ptr32 __uptr obj = BtlObj_Get(objId);
    BtlCapiNode * __ptr32 __uptr n;

    if (obj != 0) {
        n = BtlObj_GetNode(obj, node);

        if(Port_ImportedMuzzle(obj,node,n,out))return;

        if (n != 0) {
            Vec4_Copy(out, (Vec4 * __ptr32 __uptr )&n->mtx.m[3]);
            return;
        }
        Vec4_Copy(out, &obj->pos);
    }
    if (obj == 0) {
        Vec4_SetZeroW1(out);
        return;
    }
}


void BtlCharApi_GetNodeUnk90(s32 objId, s32 node, Vec4 *out) {
    BtlCapiObj * __ptr32 __uptr obj = BtlObj_Get(objId);
    BtlCapiNode * __ptr32 __uptr n;

    if (obj != 0) {
        n = BtlObj_GetNode(obj, node);
        if (n != 0) {
            Vec4_Copy(out, &n->unk90);
            return;
        }
        Vec4_Copy(out, &obj->pos);
    }
    if (obj == 0) {
        Vec4_SetZeroW1(out);
        return;
    }
}


void BtlCharApi_GetNodeMtx(s32 objId, s32 node, Mtx44 *out) {
    BtlCapiObj * __ptr32 __uptr obj = BtlObj_Get(objId);
    BtlCapiNode * __ptr32 __uptr n;

    if (obj != 0) {
        n = BtlObj_GetNode(obj, node);
        if (n != 0) {
            Mtx_Copy(out, &n->mtx);

            {Vec4 fixed;if(Port_ImportedMuzzle(obj,node,n,&fixed))Vec4_Copy((Vec4* __ptr32 __uptr )&out->m[3],&fixed);}

            return;
        }
        Mtx_StoreIdentity(out);

        {Vec4 fixed;if(Port_ImportedMuzzle(obj,node,0,&fixed))Vec4_Copy((Vec4* __ptr32 __uptr )&out->m[3],&fixed);}

    }
    if (obj == 0) {
        Mtx_StoreIdentity(out);
        return;
    }
}


void BtlCharApi_GetNodeMtx50(s32 objId, s32 node, Mtx44 *out) {
    BtlCapiObj * __ptr32 __uptr obj = BtlObj_Get(objId);
    BtlCapiNode * __ptr32 __uptr n;

    if (obj != 0) {
        n = BtlObj_GetNode(obj, node);
        if (n != 0) {
            Mtx_Copy(out, &n->unk50);
            return;
        }
        Mtx_StoreIdentity(out);
    }
    if (obj == 0) {
        Mtx_StoreIdentity(out);
        return;
    }
}


void BtlCharApi_GetNodeRot(s32 objId, s32 node, Vec4 *out) {
    BtlCapiObj * __ptr32 __uptr obj = BtlObj_Get(objId);

    if (obj != 0) {
        BtlObj_GetNodeVelocity(obj, node, out);
        return;
    }
    Vec4_SetZero(out);
}


void BtlCharApi_GetNodeQuat(s32 objId, s32 node, Quat *out) {
    BtlCapiObj * __ptr32 __uptr obj = BtlObj_Get(objId);
    BtlCapiNode * __ptr32 __uptr n;

    if (obj != 0) {
        n = BtlObj_GetNode(obj, node);
        if (n != 0) {
            Vec4_Copy((Vec4 * __ptr32 __uptr )out, (Vec4 * __ptr32 __uptr )&n->rot);
            return;
        }
        Quat_SetIdentity(out);
    }
    if (obj == 0) {
        Quat_SetIdentity(out);
        return;
    }
}


f32 BtlCharApi_GetPartUnk5C(s32 objId, s32 n) {
    BtlCapiObj * __ptr32 __uptr obj = BtlObj_Get(objId);
    BtlCapiPart * __ptr32 __uptr part;

    if (obj != 0) {
        part = BtlObj_FindBound(obj, n);
        if (part != 0) {
            return part->unk5C;
        }
        return 0x800000p-23f;
    }
    return 0x800000p-23f;
}


f32 BtlCharApi_GetCloseRange(s32 objId) {
    BtlCapiChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);

    if (chr == 0) {
        return 0x0p0f;
    }
    return BtlChar_GetSpacing(chr, 0);
}


f32 BtlCharApi_ObjExistsF(s32 objId) {
    if (BtlObj_Get(objId) == 0) {
        return 0x0p0f;
    }
    return 0x800000p-23f;
}


s32 BtlCharApi_IsClose(s32 objId) {
    BtlCapiChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);

    if (chr != 0) {
        return BtlChar_TestFlag(chr, 0x13);
    }
    return 0;
}


s32 BtlCharApi_IsSightBlocked(s32 objId) {
    BtlCapiChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);

    if (chr != 0) {
        return BtlChar_TestFlag(chr, 0xBA);
    }
    return 0;
}


s32 BtlCharApi_IsOnGround(s32 objId) {
    BtlCapiChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);

    if (chr != 0) {
        return BtlChar_TestFlag(chr, 0xF);
    }
    return 0;
}


s32 BtlCharApi_IsInWater(s32 objId) {
    BtlCapiChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);

    if (chr != 0) {
        return BtlChar_TestFlag(chr, 0x11);
    }
    return 0;
}


s32 BtlCharApi_IsHidden(s32 objId) {
    BtlCapiObj * __ptr32 __uptr obj = BtlObj_Get(objId);

    if (obj != 0) {
        return !((obj->u.flags >> 1) & 1);
    }
    return 0;
}


s32 BtlCharApi_IsFrozen(s32 objId) {
    BtlCapiChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);

    if (chr != 0) {
        return BtlChar_IsFrozen(chr);
    }
    return 0;
}


s32 BtlCharApi_AnyFrozen(void) {
    s32 i;

    if (gBtlChars != 0) {
        for (i = 0; i < BtlChar_GetCount(); i++) {
            if (BtlChar_IsFrozen(BtlChar_Get(i))) {
                return 1;
            }
        }
    }
    return 0;
}


s32 BtlCharApi_TestStageBreakA(s32 objId) {
    BtlCapiChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);

    if (chr != 0) {
        if ((BtlParam_GetFlags(chr) & 0x800) && !BtlChar_TestFlag(chr, 0xA)) {
            return 1;
        }
        return BtlChar_TestFlag(chr, 9);
    }
    return 0;
}


s32 BtlCharApi_TestStageBreakB(s32 objId) {
    BtlCapiChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);

    if (chr != 0) {
        if (BtlChar_TestFlag(chr, 0x21)) {
            return 0;
        }
        if (BtlChar_TestFlag(chr, 0x22)) {
            return 0;
        }
        return BtlChar_TestFlag(chr, 0xA);
    }
    return 0;
}


f32 BtlCharApi_GetChargeRate(s32 objId) {
    BtlCapiChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);
    f32 t = 0x0p0f;

    if (chr == 0) {
        return 0x0p0f;
    }
    if (chr->charge > t) {
        t = chr->charge;
    }
    if (chr->blastCharge > t) {
        t = chr->blastCharge;
    }
    return t;
}



s32 BtlCharApi_GetActionFxKind(s32 objId) {
    BtlCapiChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);

    if (chr != 0) {
        switch (BtlAct_GetCurrent(chr)) {
        case 0xBB:
            return 4;
        case 0x17:
            return 3;
        case 0x18:
            return 4;
        case 0xF3:
            return 3;
        case 0x12D:
        case 0x12E:
        case 0x12F:
            return 5;
        default:
            return 1;
        }
    }
    return 0;
}


f32 BtlCharApi_GetClashBias(void) {
    if (gBtlChars != 0) {
        return gBtlChars->clashBias;
    }
    return 0x0p0f;
}


f32 BtlCharApi_GetBlindRatio(s32 objId) {
    BtlCapiChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);

    if (chr == 0) {
        return 0x0p0f;
    }
    return BtlUtil_ClampF((f32)chr->unkFFC / 0xb40000p-17f, 0x0p0f, 0x800000p-23f);
}



s32 BtlCharApi_GetRushFinishPhase(s32 objId) {
    s32 level = -1;
    BtlCapiChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);

    if (chr == 0) {
        return -1;
    }
    if (!BtlCharApi_IsInRushSequence(objId)) {
        return -1;
    }
    if (chr->player == chr->thrAtkSide) {
        if (chr->thrUnk48 != 0) {
            level = chr->thrUnk10 - 1;
        }
    } else {
        if (chr->thrUnk4C != 0) {
            level = chr->thrUnk1C;
        }
    }
    if (level < 0) {
        return 0;
    }
    return (({ __auto_type __r2l19 = (BtlAnim_GetId(chr)); __auto_type __r2l20 = (chr); BtlAct_GetMotionLevel(__r2l20, __r2l19); }) >= level) ? 1 : 2;
}


void BtlCharApi_ObjPushYaw(s32 objId, f32 yaw, f32 len, f32 arg) {
    Vec4 v;
    BtlCapiObj * __ptr32 __uptr obj = BtlObj_Get(objId);

    if (obj != 0) {
        v.x = Mathf_Sin(yaw) * len;
        v.y = 0x0p0f;
        v.z = Mathf_Cos(yaw) * len;
        v.w = 0x0p0f;
        BtlObj_AddPush(obj, &v, arg);
    }
}


void BtlCharApi_ObjPushDir(s32 objId, Vec4 *dir, f32 len, f32 arg) {
    Vec4 v;
    BtlCapiObj * __ptr32 __uptr obj = BtlObj_Get(objId);
    f32 l;

    if (obj != 0) {
        l = Vec3_Length(dir);
        if (l < 0xd1b717p-37f) {
            return;
        }
        Vec4_Scale(&v, dir, 0x800000p-23f / l);
        Vec4_Scale(&v, &v, len);
        BtlObj_AddPush(obj, &v, arg);
    }
}


f32 BtlCharApi_GetRadius(s32 objId) {
    BtlCapiObj * __ptr32 __uptr obj = BtlObj_Get(objId);
    f32 r = (-0x800000p-23f);

    if (obj != 0) {
        if (obj->param != 0) {
            extern int Port_YakonCombat(const void*);
            r = Port_YakonCombat(obj) ? 9.5f : obj->param->radius;


            // Only the 60-unit giant costume. Preserve smaller variants and replay/network.
            extern int Port_BergamoSpacing(const void*);
            if(Port_BergamoSpacing(obj))r=9.5f;
            if(r>0){extern float Port_GiantScale(const void*);r*=Port_GiantScale(obj);}

        }
        if (r <= 0x0p0f) {
            r = obj->unkFF0 * 0xe66666p-23f;
        }
        return r;
    }
    return 0x0p0f;
}


void BtlCharApi_GetBodyPos(s32 objId, Vec4 *out) {
    BtlCapiObj * __ptr32 __uptr obj = BtlObj_Get(objId);

    if (obj != 0) {
        Vec4_Copy(out, obj->bodyPos);
    }
}





void BtlCharApi_CalcAimDir(s32 objId, s32 node, Vec4 *from, Vec4 *out, f32 minPitch, f32 maxPitch) {
    Vec4 pos;
    Vec4 delta;
    BtlCapiChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);
    BtlCapiPose * __ptr32 __uptr pose;
    f32 len;
    f32 lo;
    f32 hi;

    if (chr == 0) {
        Vec4_SetZero(out);
        return;
    }
    pose = BtlChar_GetPos(chr);
    BtlOpp_GetNodePos(chr, node, &pos);
    Vec4_Sub(out, &pos, from);
    if (BtlCharApi_IsInTechnique(objId)) {
        if (({ __auto_type __r2l21 = (BtlAct_GetCurrentClass(chr)); __auto_type __r2l22 = (chr); BtlSuper_GetFlags(__r2l22, __r2l21); }) & 0x40000) {
            len = BtlUtil_LengthXZ(out);
            out->x = Mathf_Sin(pose->yaw) * len;
            out->z = Mathf_Cos(pose->yaw) * len;
        }
    }
    len = Vec3_Length(out);
    if (len < 0xd1b717p-37f) {
        out->x = Mathf_Sin(pose->rot.y);
        out->y = 0x0p0f;
        out->z = Mathf_Cos(pose->rot.y);
        out->w = 0x0p0f;
        return;
    }
    Vec4_Scale(out, out, 0x800000p-23f / len);
    BtlOpp_GetDelta(chr, &delta);
    if (out->x * delta.x + out->z * delta.z < 0x0p0f) {
        out->x = -out->x;
        out->z = -out->z;
    }
    lo = Mathf_Sin(minPitch);
    hi = Mathf_Sin(maxPitch);
    if (out->y < lo) {
        if (__builtin_fabsf(out->y) < 0xffbe76p-24f) {
            f32 xz = Port_sqrtf(0x800000p-23f - lo * lo);
            f32 k = xz / Port_sqrtf(0x800000p-23f - out->y * out->y);

            out->y = lo;
            out->x *= k;
            out->z *= k;
        } else {
            f32 xz = Port_sqrtf(0x800000p-23f - lo * lo);
            f32 s = Mathf_Sin(pose->rot.y);

            out->y = lo;
            out->x = xz * s;
            out->z = xz * Mathf_Cos(pose->rot.y);
        }
    }
    if (hi < out->y) {
        if (__builtin_fabsf(out->y) < 0xffbe76p-24f) {
            f32 xz = Port_sqrtf(0x800000p-23f - hi * hi);
            f32 k = xz / Port_sqrtf(0x800000p-23f - out->y * out->y);

            out->y = hi;
            out->x *= k;
            out->z *= k;
        } else {
            f32 xz = Port_sqrtf(0x800000p-23f - hi * hi);
            f32 s = Mathf_Sin(pose->rot.y);

            out->y = hi;
            out->x = xz * s;
            out->z = xz * Mathf_Cos(pose->rot.y);
        }
    }
    out->w = 0x0p0f;
}


void BtlCharApi_CalcAimDir45(s32 objId, Vec4 *from, Vec4 *out) {
    BtlCharApi_CalcAimDir(objId, 0x11, from, out, (-0xc90fdap-24f), 0xc90fdap-24f);
}




void BtlCharApi_GetDeflectDir(s32 objId, Vec4 *out) {
    Vec4 v;
    Vec4 side;
    Vec4 fwd;
    BtlCapiChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);
    f32 c;

    if (chr == 0) {
        Vec4_SetZero(out);
        return;
    }
    fwd.x = Mathf_Sin(BtlChar_GetPos(chr)->rot.y);
    fwd.y = 0x0p0f;
    c = Mathf_Cos(BtlChar_GetPos(chr)->rot.y);
    fwd.z = c;
    fwd.w = 0x0p0f;
    side.x = fwd.z;
    side.y = 0x0p0f;
    side.z = -fwd.x;
    side.w = 0x0p0f;
    Vec4_Copy(&v, &fwd);
    switch (BtlAnim_GetId(chr)) {
    case 0xF9:
        ({ __auto_type __r2l23 = (BtlChar_RandF() * 0x999999p-25f + 0x999999p-25f); __auto_type __r2l24 = (&side); __auto_type __r2l25 = (&v); __auto_type __r2l26 = (&v); Vec3_RotateAxis(__r2l26, __r2l25, __r2l24, __r2l23); });
        ({ __auto_type __r2l27 = (-(BtlChar_RandF() * 0xccccccp-24f + 0x800000p-24f)); __auto_type __r2l28 = (&fwd); __auto_type __r2l29 = (&v); __auto_type __r2l30 = (&v); Vec3_RotateAxis(__r2l30, __r2l29, __r2l28, __r2l27); });
        break;
    case 0xFA:
        ({ __auto_type __r2l31 = (BtlChar_RandF() * 0x999999p-25f + 0x999999p-25f); __auto_type __r2l32 = (&side); __auto_type __r2l33 = (&v); __auto_type __r2l34 = (&v); Vec3_RotateAxis(__r2l34, __r2l33, __r2l32, __r2l31); });
        ({ __auto_type __r2l35 = (BtlChar_RandF() * 0xccccccp-24f + 0x800000p-24f); __auto_type __r2l36 = (&fwd); __auto_type __r2l37 = (&v); __auto_type __r2l38 = (&v); Vec3_RotateAxis(__r2l38, __r2l37, __r2l36, __r2l35); });
        break;
    case 0x19:
    case 0xFB:
        ({ __auto_type __r2l39 = (BtlChar_RandF() * 0x800000p-24f + 0xa00000p-22f); __auto_type __r2l40 = (&side); __auto_type __r2l41 = (&v); __auto_type __r2l42 = (&v); Vec3_RotateAxis(__r2l42, __r2l41, __r2l40, __r2l39); });
        ({ __auto_type __r2l43 = (BtlChar_RandF() * 0xe66666p-23f - 0xe66666p-24f); __auto_type __r2l44 = (&fwd); __auto_type __r2l45 = (&v); __auto_type __r2l46 = (&v); Vec3_RotateAxis(__r2l46, __r2l45, __r2l44, __r2l43); });
        break;
    case 0xFC:
        ({ __auto_type __r2l47 = (BtlChar_RandF() * 0x999999p-25f + 0x999999p-25f); __auto_type __r2l48 = (&side); __auto_type __r2l49 = (&v); __auto_type __r2l50 = (&v); Vec3_RotateAxis(__r2l50, __r2l49, __r2l48, __r2l47); });
        ({ __auto_type __r2l51 = (BtlChar_RandF() * 0x999999p-23f - 0x999999p-24f); __auto_type __r2l52 = (&fwd); __auto_type __r2l53 = (&v); __auto_type __r2l54 = (&v); Vec3_RotateAxis(__r2l54, __r2l53, __r2l52, __r2l51); });
        break;
    default:
        BtlOpp_GetDelta(chr, &fwd);
        Vec3_Normalize(&fwd, &fwd);
        side.x = fwd.z;
        side.y = 0x0p0f;
        side.w = 0x0p0f;
        side.z = -fwd.x;
        Vec3_Normalize(&side, &side);
        Vec4_Copy(&v, &fwd);
        ({ __auto_type __r2l55 = (BtlChar_RandF() * 0x999999p-24f - 0x999999p-25f); __auto_type __r2l56 = (&side); __auto_type __r2l57 = (&v); __auto_type __r2l58 = (&v); Vec3_RotateAxis(__r2l58, __r2l57, __r2l56, __r2l55); });
        ({ __auto_type __r2l59 = (BtlChar_RandF() * 0xc90fdap-21f - 0xc90fdap-22f); __auto_type __r2l60 = (&fwd); __auto_type __r2l61 = (&v); __auto_type __r2l62 = (&v); Vec3_RotateAxis(__r2l62, __r2l61, __r2l60, __r2l59); });
        break;
    }
    Vec4_Copy(out, &v);
}


s32 BtlCharApi_IsLockedOn(s32 objId) {
    BtlCapiChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);

    if (chr != 0) {
        return BtlChar_TestFlag(chr, 5);
    }
    return 0;
}


s32 BtlCharApi_IsChargingKiBlast(s32 objId) {
    BtlCapiChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);

    if (chr != 0) {
        return BtlChar_TestFlag(chr, 0x8E);
    }
    return 0;
}


s32 BtlCharApi_IsInTechnique(s32 objId) {
    BtlCapiChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);

    if (chr != 0) {
        return BtlAct_IsTechniqueId(BtlAct_GetCurrent(chr));
    }
    return 0;
}


s32 BtlCharApi_EnteredTechnique(s32 objId) {
    BtlCapiChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);

    if (chr != 0) {
        if (BtlAct_IsTechniqueId(BtlAct_GetCurrent(chr)) && !BtlAct_IsTechniqueId(BtlAct_GetPrev(chr))) {
            return 1;
        }
        return 0;
    }
    return 0;
}


s32 BtlCharApi_IsRushConnected(s32 objId) {
    BtlCapiChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);

    if (chr != 0) {
        return BtlChar_TestFlag(chr, 0xA1);
    }
    return 0;
}


s32 BtlCharApi_IsInRushSequence(s32 objId) {
    BtlCapiChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);

    if (chr != 0) {
        switch (BtlAct_GetCurrent(chr)) {
        case 0x12D:
        case 0x12E:
        case 0x12F:
        case 0x139:
        case 0x13A:
        case 0x13B:
            return 1;
        }
        return 0;
    }
    return 0;
}


s32 BtlCharApi_IsInSkill(s32 objId) {
    BtlCapiChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);

    if (chr != 0) {
        return (u32)(BtlAct_GetCurrent(chr) - 0xFD) < 6;
    }
    return 0;
}


s32 BtlCharApi_IsSkillStart(s32 objId) {
    BtlCapiChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);

    if (chr != 0) {
        if (BtlCharApi_IsInSkill(objId)) {
            return BtlChar_TestFlag(chr, 8);
        }
        return 0;
    }
    return 0;
}


s32 BtlCharApi_IsSkillApplied(s32 objId) {
    BtlCapiChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);

    if (chr != 0) {
        return BtlChar_TestFlag(chr, 0x9A);
    }
    return 0;
}


s32 BtlCharApi_IsInClashA(s32 objId) {
    BtlCapiChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);

    if (chr != 0) {
        switch (BtlAct_GetCurrent(chr)) {
        case 0x130:
        case 0x131:
        case 0x132:
            return 1;
        }
        return 0;
    }
    return 0;
}


s32 BtlCharApi_IsInClashBC(s32 objId) {
    BtlCapiChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);
    s32 action;

    if (chr != 0) {
        action = BtlAct_GetCurrent(chr);
        if (action == 0xFA || action == 0xFC) {
            return 1;
        }
        return 0;
    }
    return 0;
}


s32 BtlCharApi_IsChargingKi(s32 objId) {
    BtlCapiChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);

    if (chr != 0) {
        return BtlChar_TestFlag(chr, 0xC);
    }
    return 0;
}


s32 BtlCharApi_IsMaxPowerStart(s32 objId) {
    BtlCapiChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);

    if (chr != 0) {
        return BtlChar_TestFlag(chr, 0xD);
    }
    return 0;
}


s32 BtlCharApi_IsChanging(s32 objId) {
    BtlCapiChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);

    if (chr != 0) {
        switch (BtlAct_GetCurrent(chr)) {
        case 0xEC:
        case 0xED:
        case 0xEE:
        case 0xEF:
        case 0xF0:
        case 0xF1:
        case 0xF2:
        case 0xF3:
        case 0xF4:
        case 0xF5:
        case 0xF6:
        case 0xF7:
        case 0xF8:
        case 0x103:
        case 0x104:
            return 1;
        }
        return 0;
    }
    return 0;
}


s32 BtlCharApi_TestAnimFlag10(s32 objId) {
    BtlCapiChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);

    if (chr != 0) {
        return (BtlAnim_GetFlags(BtlAnim_GetId(chr)) >> 4) & 1;
    }
    return 0;
}


s32 BtlCharApi_IsCircleDash(s32 objId) {
    BtlCapiChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);

    if (chr != 0) {
        return BtlAct_GetCurrent(chr) == 0x33;
    }
    return 0;
}


s32 BtlCharApi_IsModelNew(s32 objId) {
    BtlCapiChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);

    if (chr != 0) {
        return BtlChar_TestFlag(chr, 0x12B);
    }
    return 0;
}


s32 BtlCharApi_HasWeaponOut(s32 objId) {
    BtlCapiObj * __ptr32 __uptr obj = BtlObj_Get(objId);

    if (obj != 0) {
        if (obj->param == 0) {
            return 0;
        }
        if ((obj->param->flags & 0x40) && (obj->u.flags64 & 0x22) == 0x22) {
            return 1;
        }
        if ((obj->param->flags & 0x80) && (obj->u.flags64 & 0x42) == 0x42) {
            return 1;
        }
        return 0;
    }
    return 0;
}
