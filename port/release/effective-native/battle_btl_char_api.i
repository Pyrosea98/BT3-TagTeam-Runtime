# 1 "/src/src/battle/btl_char_api.c"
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
# 1 "/src/src/battle/btl_char_api.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/battle/btl_char_api.c" 2
# 1 "include/battle/btl_char_api.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/btl_char_api.h" 2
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
# 6 "include/battle/btl_char_api.h" 2
# 18 "include/battle/btl_char_api.h"
typedef struct BtlCharApiVitals {
               s32 hp;
               s32 hpMax;
               u8 unk8[0x20 - 0x8];
               s32 unk20;
               u8 unk24[0x30 - 0x24];
               s32 unk30;
} BtlCharApiVitals;


typedef struct BtlCharApiChr {
                 s32 side;
                 s32 pad;
                 u8 unk8[0xC - 0x8];
                 s32 objId;
                 Vec4 pos;
                 u8 unk20[0x420 - 0x20];
                 Vec4 camUnk420;
                 Vec4 camPos;
                 Vec4 camRot;
                 u8 unk450[0x460 - 0x450];
                 Vec4 camUnk460;
                 u8 camShake[0x494 - 0x470];
                 s32 camUnk494;
                 u8 unk498[0x4A0 - 0x498];
                 f32 camUnk4A0;
                 u8 unk4A4[0x4B8 - 0x4A4];
                 s32 camShakeOn;
                 u8 unk4BC[0x948 - 0x4BC];
                 s32 action;
                 u8 unk94C[0x974 - 0x94C];
                 s32 unk974;
                 u8 unk978[0x990 - 0x978];
                 s32 unk990;
                 s32 member;
                 u8 unk998[0xE44 - 0x998];
                 f32 unkE44;
                 u8 unkE48[0xE5C - 0xE48];
                 s32 unkE5C;
                 s32 unkE60;
                 u8 unkE64[0xEFC - 0xE64];
                 f32 unkEFC[4];
                 u8 unkF0C[0x1278 - 0xF0C];
                 s32 injectOn;
                 u32 injectButtons;
                 f32 injectStickX;
                 f32 injectStickY;
                 u64 unk1288;
                 u8 unk1290[0x1320 - 0x1290];
                 s32 unk1320;
                 u8 unk1324[0x15D0 - 0x1324];
                 s32 rumbleOn;
                 f32 rumblePower;
                 s32 rumbleFrames;
                 s32 rumbleFrames2;
                 u8 unk15E0[0x1600 - 0x15E0];
} BtlCharApiChr;


typedef struct BtlCharApiObj {
                u8 unk0[0xA40];
                union {
        u64 flags64;
        s32 flags;
    } u;
                u8 unkA48[0xC78 - 0xA48];
                f32 unkC78;
                u8 unkC7C[0xC80 - 0xC7C];
                f32 unkC80;
                u8 unkC84[0xCAC - 0xC84];
                s8 unkCAC;
                s8 unkCAD;
                s8 attrCount;
} BtlCharApiObj;


typedef struct BtlCharApiSound {
              s32 handle;
              s32 unk4;
              u8 unk8;
} BtlCharApiSound;

typedef struct BtlCharApiSoundSet {
               BtlCharApiSound slot[4];
               s32 next;
} BtlCharApiSoundSet;


typedef struct BtlCharApiMgr {
               s32 count;
               BtlCharApiChr * __ptr32 __uptr chars;
               void * __ptr32 __uptr unk8;
               BtlCharApiSoundSet * __ptr32 __uptr sounds;
               u8 unk10[0x1C - 0x10];
               s32 unk1C;
               void * __ptr32 __uptr * __ptr32 __uptr unk20;


} BtlCharApiMgr;

s32 BtlCharApi_ObjHasFlags22(s32 objId);
s32 BtlCharApi_ObjHasFlags42(s32 objId);
s32 BtlCharApi_AnyHasFlag128(void);
s32 BtlCharApi_IsHpEmpty(s32 objId);
s32 BtlCharApi_TestFlagA4(s32 objId);
s32 BtlCharApi_GetMemberUnk60(s32 objId);
s32 BtlCharApi_IsFlag8Action104(s32 objId);
s32 BtlCharApi_IsAction103OrFlagA6(s32 objId);
s32 BtlCharApi_HasMemberUnk70(s32 objId);
void BtlCharApi_SetHeldFlagA7(s32 objId);
void BtlCharApi_SetHeldFlagA8(s32 objId);
void BtlCharApi_SetHeldFlagA9(s32 objId);
void BtlCharApi_SetHeldFlagAA(s32 objId);
void BtlCharApi_SetHeldFlagAB(s32 objId);
void BtlCharApi_PlaySoundAt(Vec4 *pos, s32 kind, s32 id, f32 near, f32 far);
s32 BtlCharApi_PlayTechniqueSound(s32 objId, u32 n);
s32 BtlCharApi_GetSoundCount(s32 side);
void BtlCharApi_GetSound(s32 side, s32 n, s32 *handle, s32 *out3, s32 *out4);
void BtlCharApi_ObjClearMaskBit3(s32 objId);
void BtlCharApi_ObjSetMaskBit3(s32 objId);
s32 BtlCharApi_ObjTestFlagBit21(s32 objId);
f32 BtlCharApi_GetUnkE44(s32 objId);
f32 BtlCharApi_GetUnkE5CRatio(s32 objId);
f32 BtlCharApi_GetUnkE60Ratio(s32 objId);
void BtlCharApi_ObjSetFlag100(s32 objId, s32 on);
s32 BtlCharApi_ObjHasFlags102(s32 objId);
s32 BtlCharApi_IsTargetBelowHalfHp(s32 objId, s32 targetId);
s32 BtlCharApi_CanTechniqueFinish(s32 objId, s32 targetId);
f32 BtlCharApi_GetMgrTimerRatio(void);
void BtlCharApi_RumbleNear(Vec4 *pos, f32 near, f32 far, f32 power, f32 time);
s32 BtlCharApi_ObjTestAttr(s32 objId, u64 mask);
s32 BtlCharApi_ObjGetAttrValue(s32 objId, u64 mask);
s32 BtlCharApi_ObjGetAttrKind(s32 objId, u64 mask);
f32 BtlCharApi_GetChargedUnkC78(s32 objId);
f32 BtlCharApi_ObjGetUnkC78(s32 objId);
f32 BtlCharApi_ObjGetUnkC80(s32 objId);
s32 BtlCharApi_ObjQuery24D610(s32 objId, s32 arg1, s32 arg2);
s32 BtlCharApi_GetUnk974(s32 objId);
void *BtlCharApi_GetUnk974Data(s32 objId);
s32 BtlCharApi_TestFlag2B(s32 objId);
s32 BtlCharApi_GetCamPose(s32 objId, Vec4 *pos, Vec4 *rot);
f32 BtlCharApi_GetCamUnk4A0(s32 objId);
s32 BtlCharApi_HasCamPriority(s32 objId);
void BtlCharApi_ShakeCamsNear(Vec4 *pos, f32 near, f32 far, f32 arg3, f32 arg4);
s32 BtlCharApi_IsCamShown(s32 objId);
void BtlCharApi_GetCamUnk460(s32 objId, Vec4 *out);
s32 BtlCharApi_GetMgrUnk134(void);
s32 BtlCharApi_AnyCamPriority(void);
s32 BtlCharApi_IsInputInjected(s32 objId);
void BtlCharApi_SetInjectedInput(s32 objId, u32 buttons, f32 stickX, f32 stickY);
s32 BtlCharApi_TestFlag0F(s32 objId);
s32 BtlCharApi_TestFlag05(s32 objId);
s32 BtlCharApi_GetParamByte84(s32 objId, u32 n);
s32 BtlCharApi_GetParamByte8A(s32 objId);
s32 BtlCharApi_GetParamByte8D(s32 objId);
u64 BtlCharApi_GetUnk1288(s32 objId);
s32 BtlCharApi_CheckUnkCAC(s32 objId);
s32 BtlCharApi_TestFlag60(s32 objId);
# 3 "/src/src/battle/btl_char_api.c" 2
# 22 "/src/src/battle/btl_char_api.c"
extern BtlCharApiMgr * __ptr32 __uptr gBtlChars;

extern s32 BtlChar_GetCount(void);
extern BtlCharApiChr *BtlChar_Get(s32 idx);
extern BtlCharApiChr *BtlChar_FindByObjId(s32 objId);
extern BtlCharApiObj *BtlObj_Get(s32 objId);
extern s32 BtlChar_TestFlag(BtlCharApiChr *chr, s32 flag);
extern void BtlChar_SetHeldFlag(BtlCharApiChr *chr, s32 flag);

extern void Vec4_Copy(Vec4 *dst, Vec4 *src);
extern void Vec4_Sub(Vec4 *dst, Vec4 *a, Vec4 *b);
extern f32 Vec3_Length(Vec4 *v);
extern void Vec4_SetZeroW1(Vec4 *dst);
extern void Vec4_SetZero(Vec4 *dst);
extern f32 Vec3_Dist(Vec4 *a, Vec4 *b);

extern f32 BtlAnim_GetFrame(BtlCharApiChr *chr);
extern s32 BtlAnim_GetId(BtlCharApiChr *chr);
extern void *BtlAnim_GetFlags(s32 idx);
extern s32 BtlAnim_TestAttr(BtlCharApiChr *chr, u64 mask);
extern void ChrCam_AddShake(BtlCharApiChr *chr, f32 a, f32 b);
extern s32 ChrCam_IsCutActive(BtlCharApiChr *chr);
extern BtlCharApiVitals *BtlMember_GetActiveGauge(BtlCharApiChr *chr);
extern s32 BtlReplay_GetViewSide(void);
extern void BtlCharSnd_RequestAt(Vec4 *pos, s32 kind, s32 id, f32 near, f32 far);
extern void BtlCharSnd_PlayOwn(BtlCharApiChr *chr, s32 id);
extern s32 BtlCharSnd_GetBankMask(s32 idx);
extern s32 BtlOpp_GetObjId(BtlCharApiChr *chr);
extern f32 BtlUtil_ClampF(f32 v, f32 lo, f32 hi);
extern BtlCharApiObj *BtlChar_GetObj(BtlCharApiChr *chr);
extern Vec4 *BtlChar_GetPos(BtlCharApiChr *chr);
extern s32 BtlChar_IsFrozen(BtlCharApiChr *chr);
extern s32 BtlChar_IsDead(BtlCharApiChr *chr);
extern s32 BtlChar_TestMemberUnk70(BtlCharApiChr *chr);
extern void BtlChar_SetVibration(BtlCharApiChr *chr, f32 power, f32 time);
extern void BtlChar_SetSmallVibration(BtlCharApiChr *chr, f32 time);
extern s32 BtlAct_GetCurrent(BtlCharApiChr *chr);
extern s32 BtlAct_IsTechniqueId(s32 action);
extern s32 BtlAct_GetCurrentClass(BtlCharApiChr *chr);
extern s32 BtlAct_GetMotionLevel(BtlCharApiChr *chr, s32 action);
extern s32 BtlCharApi_IsInRushSequence(s32 objId);
extern s32 BtlCharApi_IsInClashA(s32 objId);
extern s32 BtlCharApi_IsInClashBC(s32 objId);
extern s32 BtlParam_GetUnk84(BtlCharApiChr *chr, u32 n);
extern s32 BtlParam_GetUnk8A(BtlCharApiChr *chr, u32 n);
extern s32 BtlSuper_GetFlags(BtlCharApiChr *chr, s32 slot);
extern s32 BtlSuper_IsThrow(BtlCharApiChr *chr, s32 slot);
extern s32 BtlObjAnim_TestEvent(BtlCharApiObj *obj, u64 mask);
extern s32 BtlObjAnim_GetEventArg(BtlCharApiObj *obj, u64 mask);
extern s32 BtlObjAnim_MaskToNode(s32 bits);
extern s32 BtlObjAnim_QueryEvent(BtlCharApiObj *obj, u64 arg1, s32 arg2, s32 arg3);
extern void BtlObj_SetColorMode(BtlCharApiObj *obj, s32 bit, s32 on);

extern s32 DemoCam_IsActive(void);
extern s32 Battle_IsSplitScreen(void);
extern s32 BattleReplay_IsActive(void);
extern s32 BtlCam_GetDefaultView(void);


s32 BtlCharApi_ObjHasFlags22(s32 objId) {
    BtlCharApiObj * __ptr32 __uptr obj = BtlObj_Get(objId);

    if (obj != 0) {
        return (obj->u.flags64 & 0x22) == 0x22;
    }
    return 0;
}


s32 BtlCharApi_ObjHasFlags42(s32 objId) {
    BtlCharApiObj * __ptr32 __uptr obj = BtlObj_Get(objId);

    if (obj != 0) {
        return (obj->u.flags64 & 0x42) == 0x42;
    }
    return 0;
}


s32 BtlCharApi_AnyHasFlag128(void) {
    s32 i;

    if (gBtlChars == 0) {
        return 0;
    }
    for (i = 0; i < BtlChar_GetCount(); i++) {




        {extern s32 Port_StorySceneParked(s32);if(Port_StorySceneParked(i))continue;}

        if (({ __auto_type __r2l1 = (BtlChar_Get(i)); BtlChar_TestFlag(__r2l1, 0x128); })) {
            return 1;
        }
    }
    return 0;
}





s32 Port_AiPairHasFlag128(s32 objId) {
    BtlCharApiChr * __ptr32 __uptr chr;
    s32 who, target, count = BtlChar_GetCount();
    extern s32 gPortTarget[];
    extern s32 Port_NetActive(void), BattleReplay_IsActive(void);
    if (count < 3 || Port_NetActive() || BattleReplay_IsActive())
        return BtlCharApi_AnyHasFlag128();
    chr = BtlChar_FindByObjId(objId);
    if (!chr) return BtlCharApi_AnyHasFlag128();
    who = chr->side;
    if ((u32)who >= (u32)count) return BtlCharApi_AnyHasFlag128();
    target = gPortTarget[who];
    if ((u32)target >= (u32)count || target == who)
        return BtlCharApi_AnyHasFlag128();
    return BtlChar_TestFlag(chr, 0x128) || ({ __auto_type __r2l2 = (BtlChar_Get(target)); BtlChar_TestFlag(__r2l2, 0x128); });
}



s32 BtlCharApi_IsHpEmpty(s32 objId) {
    BtlCharApiChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);

    if (chr != 0) {
        return BtlChar_IsDead(chr);
    }
    return 0;
}


s32 BtlCharApi_TestFlagA4(s32 objId) {
    BtlCharApiChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);

    if (chr != 0) {
        return BtlChar_TestFlag(chr, 0xA4);
    }
    return 0;
}


s32 BtlCharApi_GetMemberUnk60(s32 objId) {
    BtlCharApiChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);

    if (chr != 0) {
        return BtlMember_GetActiveGauge(chr)->unk20;
    }
    return 0;
}


s32 BtlCharApi_IsFlag8Action104(s32 objId) {
    BtlCharApiChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);

    if (chr != 0) {
        if (BtlChar_TestFlag(chr, 8) && BtlAct_GetCurrent(chr) == 0x104) {
            return 1;
        }
        return 0;
    }
    return 0;
}


s32 BtlCharApi_IsAction103OrFlagA6(s32 objId) {
    BtlCharApiChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);

    if (chr != 0) {
        if (BtlAct_GetCurrent(chr) == 0x103) {
            return 1;
        }
        return BtlChar_TestFlag(chr, 0xA6) != 0;
    }
    return 0;
}


s32 BtlCharApi_HasMemberUnk70(s32 objId) {
    BtlCharApiChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);

    if (chr != 0) {
        return BtlChar_TestMemberUnk70(chr);
    }
    return 0;
}


void BtlCharApi_SetHeldFlagA7(s32 objId) {
    BtlCharApiChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);

    if (chr != 0) {
        BtlChar_SetHeldFlag(chr, 0xA7);
    }
}


void BtlCharApi_SetHeldFlagA8(s32 objId) {
    BtlCharApiChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);

    if (chr != 0) {
        BtlChar_SetHeldFlag(chr, 0xA8);
    }
}


void BtlCharApi_SetHeldFlagA9(s32 objId) {
    BtlCharApiChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);

    if (chr != 0) {
        BtlChar_SetHeldFlag(chr, 0xA9);
    }
}


void BtlCharApi_SetHeldFlagAA(s32 objId) {
    BtlCharApiChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);

    if (chr != 0) {
        BtlChar_SetHeldFlag(chr, 0xAA);
    }
}


void BtlCharApi_SetHeldFlagAB(s32 objId) {
    BtlCharApiChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);

    if (chr != 0) {
        BtlChar_SetHeldFlag(chr, 0xAB);
    }
}


void BtlCharApi_PlaySoundAt(Vec4 *pos, s32 kind, s32 id, f32 near, f32 far) {
    BtlCharSnd_RequestAt(pos, kind, id, near, far);
}




s32 BtlCharApi_PlayTechniqueSound(s32 objId, u32 n) {
    s32 base = -1;
    BtlCharApiChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);

    if (chr != 0 && n < 4) {
        switch (BtlAct_GetCurrentClass(chr)) {
        case 0:
            base = 0x25;
            break;
        case 1:
            base = 0x29;
            break;
        }
        if (base >= 0) {
            BtlCharSnd_PlayOwn(chr, base + n);
        }
    }
}


s32 BtlCharApi_GetSoundCount(s32 side) {
    s32 count = 0;
    s32 i;

    BtlCharApiSound * __ptr32 __uptr e;

    if (gBtlChars == 0) {
        return 0;
    }
    e = gBtlChars->sounds[side].slot;
    for (i = 0; i < 4; i++, e++) {
        if (e->handle >= 0) {
            count++;
        }
    }
    return count;
}


void BtlCharApi_GetSound(s32 side, s32 n, s32 *handle, s32 *out3, s32 *out4) {
    s32 count = 0;
    s32 i;
    BtlCharApiSound * __ptr32 __uptr e;

    if (gBtlChars == 0) {
        return;
    }
    e = gBtlChars->sounds[side].slot;
    for (i = 0; i < 4; i++, e++) {
        if (e->handle >= 0) {
            if (count == n) {
                if (handle != 0) {
                    *handle = e->handle;
                }
                if (out3 != 0) {
                    *out3 = BtlCharSnd_GetBankMask(e->unk8);
                }
                if (out4 != 0) {
                    *out4 = e->unk4;
                }
                return;
            }
            count++;
        }
    }
}


void BtlCharApi_ObjClearMaskBit3(s32 objId) {
    BtlCharApiObj * __ptr32 __uptr obj = BtlObj_Get(objId);

    if (obj != 0) {
        BtlObj_SetColorMode(obj, 3, 0);
    }
}


void BtlCharApi_ObjSetMaskBit3(s32 objId) {
    BtlCharApiObj * __ptr32 __uptr obj = BtlObj_Get(objId);

    if (obj != 0) {
        BtlObj_SetColorMode(obj, 3, 1);
    }
}


s32 BtlCharApi_ObjTestFlagBit21(s32 objId) {
    BtlCharApiObj * __ptr32 __uptr obj = BtlObj_Get(objId);

    if (obj != 0) {
        return (obj->u.flags >> 21) & 1;
    }
    return 0;
}


f32 BtlCharApi_GetUnkE44(s32 objId) {
    BtlCharApiChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);

    if (chr != 0) {
        return chr->unkE44;
    }
    return 0x0p0f;
}


f32 BtlCharApi_GetUnkE5CRatio(s32 objId) {
    BtlCharApiChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);


    if (chr == 0) {
        return 0x0p0f;
    }
    return BtlUtil_ClampF((f32)chr->unkE5C / 0xc00000p-22f, 0x0p0f, 0x800000p-23f);
}


f32 BtlCharApi_GetUnkE60Ratio(s32 objId) {
    BtlCharApiChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);

    if (chr == 0) {
        return 0x0p0f;
    }
    return BtlUtil_ClampF((f32)chr->unkE60 / 0xa00000p-21f, 0x0p0f, 0x800000p-23f);
}


void BtlCharApi_ObjSetFlag100(s32 objId, s32 on) {
    BtlCharApiObj * __ptr32 __uptr obj = BtlObj_Get(objId);

    if (obj != 0) {
        if (on) {
            obj->u.flags |= 0x100;
        } else {
            obj->u.flags &= ~0x100;
        }
    }
}


s32 BtlCharApi_ObjHasFlags102(s32 objId) {
    BtlCharApiObj * __ptr32 __uptr obj = BtlObj_Get(objId);

    if (obj != 0) {
        return (obj->u.flags64 & 0x102) == 0x102;
    }
    return 0;
}


s32 BtlCharApi_IsTargetBelowHalfHp(s32 objId, s32 targetId) {
    BtlCharApiChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);
    BtlCharApiChr * __ptr32 __uptr target = BtlChar_FindByObjId(targetId);

    s32 result = 0;

    if (chr != 0 && target != 0) {
        if (BtlChar_IsDead(chr)) {
            return 0;
        }
        if (BtlChar_IsDead(target)) {
            return 0;
        }
        return BtlMember_GetActiveGauge(target)->hp < BtlMember_GetActiveGauge(target)->hpMax / 2;
    }
    return result;
}


s32 BtlCharApi_CanTechniqueFinish(s32 objId, s32 targetId) {
    BtlCharApiChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);
    BtlCharApiChr * __ptr32 __uptr target = BtlChar_FindByObjId(targetId);
    s32 slot;
    s32 result = 0;

    if (chr != 0 && target != 0) {
        if (!BtlAct_IsTechniqueId(BtlAct_GetCurrent(chr))) {
            return 0;
        }
        slot = BtlAct_GetCurrentClass(chr);
        if (!(BtlSuper_GetFlags(chr, slot) & 0x80000)) {
            return 0;
        }
        if (BtlSuper_IsThrow(chr, slot)) {
            return 0;
        }
        return BtlMember_GetActiveGauge(target)->unk20 == 0;
    }
    return result;
}


f32 BtlCharApi_GetMgrTimerRatio(void) {
    if (gBtlChars == 0) {
        return 0x0p0f;
    }
    return BtlUtil_ClampF((f32)gBtlChars->unk1C / 0xb40000p-17f, 0x0p0f, 0x800000p-23f);
}


void BtlCharApi_RumbleNear(Vec4 *pos, f32 near, f32 far, f32 power, f32 time) {
    Vec4 diff;
    s32 i;
    BtlCharApiChr * __ptr32 __uptr chr;
    f32 rate;
    f32 t;

    if (gBtlChars == 0) {
        return;
    }
    for (i = 0; i < BtlChar_GetCount(); i++) {
        chr = BtlChar_Get(i);
        ({ __auto_type __r2l3 = (pos); __auto_type __r2l4 = (BtlChar_GetPos(chr)); __auto_type __r2l5 = (&diff); Vec4_Sub(__r2l5, __r2l4, __r2l3); });
        rate = 0x800000p-23f - (Vec3_Length(&diff) - near) / (far - near);
        if (rate < 0x0p0f) {
            continue;
        }
        if (rate > 0x800000p-23f) {
            rate = 0x800000p-23f;
        }
        t = time * rate;
        BtlChar_SetVibration(chr, power * rate, t);
        if (rate > 0x800000p-24f) {
            BtlChar_SetSmallVibration(chr, t);
        }
    }
}


s32 BtlCharApi_ObjTestAttr(s32 objId, u64 mask) {
    BtlCharApiChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);
    BtlCharApiObj * __ptr32 __uptr obj;

    if (chr != 0) {
        return BtlAnim_TestAttr(chr, mask);
    }
    obj = BtlObj_Get(objId);
    if (obj != 0) {
        return BtlObjAnim_TestEvent(obj, mask);
    }
    return 0;
}


s32 BtlCharApi_ObjGetAttrValue(s32 objId, u64 mask) {
    BtlCharApiObj * __ptr32 __uptr obj = BtlObj_Get(objId);

    if (obj != 0) {
        return BtlObjAnim_GetEventArg(obj, mask);
    }
    return 0;
}


s32 BtlCharApi_ObjGetAttrKind(s32 objId, u64 mask) {
    BtlCharApiObj * __ptr32 __uptr obj = BtlObj_Get(objId);
    s32 bits;
    s32 kind;

    if (obj != 0) {
        bits = BtlObjAnim_GetEventArg(obj, mask);
        kind = 0;
        if (bits != 0) {
            kind = BtlObjAnim_MaskToNode(bits);
        }
        return kind;
    }
    return 0;
}


f32 BtlCharApi_GetChargedUnkC78(s32 objId) {
    BtlCharApiChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);
    f32 value;
    s32 n;
    s32 i;

    if (chr == 0) {
        return 0x0p0f;
    }
    value = BtlAnim_GetFrame(chr);
    if (BtlCharApi_IsInRushSequence(objId)) {
        n = ({ __auto_type __r2l6 = (BtlAnim_GetId(chr)); __auto_type __r2l7 = (chr); BtlAct_GetMotionLevel(__r2l7, __r2l6); });
        for (i = 0; i < n; i++) {
            value += chr->unkEFC[i] + 0x800000p-23f;
        }
    }
    return value;
}


f32 BtlCharApi_ObjGetUnkC78(s32 objId) {
    BtlCharApiObj * __ptr32 __uptr obj = BtlObj_Get(objId);

    if (obj != 0) {
        return obj->unkC78;
    }
    return 0x0p0f;
}


f32 BtlCharApi_ObjGetUnkC80(s32 objId) {
    BtlCharApiObj * __ptr32 __uptr obj = BtlObj_Get(objId);

    if (obj != 0) {
        return obj->unkC80;
    }
    return 0x0p0f;
}


s32 BtlCharApi_ObjQuery24D610(s32 objId, s32 arg1, s32 arg2) {
    BtlCharApiObj * __ptr32 __uptr obj = BtlObj_Get(objId);

    if (obj != 0) {
        return BtlObjAnim_QueryEvent(obj, arg1, 0, arg2);
    }
    return 0;
}


s32 BtlCharApi_GetUnk974(s32 objId) {
    BtlCharApiChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);

    if (chr != 0) {
        return BtlAnim_GetId(chr);
    }
    return 0;
}


void *BtlCharApi_GetUnk974Data(s32 objId) {
    BtlCharApiChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);

    if (chr != 0) {
        return BtlAnim_GetFlags(BtlAnim_GetId(chr));
    }
    return 0;
}


s32 BtlCharApi_TestFlag2B(s32 objId) {
    BtlCharApiChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);

    if (chr != 0) {
        return BtlChar_TestFlag(chr, 0x2B);
    }
    return 0;
}


s32 BtlCharApi_GetCamPose(s32 objId, Vec4 *pos, Vec4 *rot) {
    BtlCharApiChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);

    if (chr != 0) {
        Vec4_Copy(pos, &chr->camPos);
        Vec4_Copy(rot, &chr->camRot);
        return chr->camUnk494;
    }
    Vec4_SetZeroW1(pos);
    Vec4_SetZero(rot);
    return 0;
}


f32 BtlCharApi_GetCamUnk4A0(s32 objId) {
    BtlCharApiChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);

    if (chr != 0) {
        return chr->camUnk4A0;
    }
    return 0x0p0f;
}
# 644 "/src/src/battle/btl_char_api.c"
extern s32 gPortTarget[];
extern s32 BattleSide_IsCpu(s32 side);
static s32 Port_IsWatched(s32 i) {
    extern s32 Port_SpectateOf(s32 i);
    if (Port_SpectateOf(i)) {
        return 1;
    }
    if (i == 0 || i == 1) {
        return !BattleSide_IsCpu(i) || (i == 0 && BattleSide_IsCpu(1));
    }
    {
        extern s32 Port_TargetHuman(s32 i);
        return Port_TargetHuman(i);
    }
}
extern void Port_CamLog(int fighter, int target, int shown);


s32 Port_AboutPlayer(s32 i) {
    if (BtlChar_GetCount() < 3 || (u32)i >= (u32)BtlChar_GetCount()) {
        return 1;
    }
    return Port_IsWatched(i) || Port_IsWatched(gPortTarget[i]);
}
static s32 Port_CutShown(s32 i) {
    s32 shown;
    {extern s32 Port_StorySceneParked(s32);if(Port_StorySceneParked(i))return 0;}
    {extern int Port_StoryCameraActor(void);int actor=Port_StoryCameraActor();
     if(actor>=0&&(i==actor||i==gPortTarget[actor]))return 1;}

    if (BtlChar_GetCount() < 3 || (u32)i >= (u32)BtlChar_GetCount()) {
        return 1;
    }
    {extern int Port_FormPresentationOwner(void);s32 owner=Port_FormPresentationOwner();
     if(owner>=0)return i==owner;}
    shown = Port_AboutPlayer(i);
    Port_CamLog(i, gPortTarget[i], shown);
    return shown;
}







s32 Port_WatchedStopped(void) {
    extern s32 Port_HudFighter(s32 side);
    extern s32 BtlChar_IsFrozen(BtlCharApiChr *chr);
    s32 s;

    extern s32 Port_QuadMode(void);
    extern s32 Port_QuarterFighter(s32 q);
    extern s32 Port_Spectated(s32 p);
    s32 quad = Port_QuadMode();

    extern s32 Port_QuadThree(void);
    for (s = 0; s < (quad ? (Port_QuadThree() ? 3 : 4) : 2); s++) {
        s32 i = quad ? Port_Spectated(Port_QuarterFighter(s)) : Port_HudFighter(s);
        if ((u32)i < (u32)BtlChar_GetCount() &&
            (BtlChar_IsFrozen(BtlChar_Get(i)) || BtlCharApi_IsInRushSequence(BtlChar_Get(i)->objId))) {
            return 1;
        }
    }
    return 0;
}



s32 Port_CutShownObj(s32 objId) {
    BtlCharApiChr * __ptr32 __uptr chr;

    if (BtlChar_GetCount() < 3 || objId < 0) {
        return 1;
    }
    {


        extern s32 Port_QuadMode(void);
        if (Port_QuadMode()) {
            return 0;
        }
    }
    chr = BtlChar_FindByObjId(objId);
    return chr == 0 || Port_CutShown(chr->side);
}



s32 BtlCharApi_HasCamPriority(s32 objId) {
    BtlCharApiChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);

    if (chr != 0) {

        return BtlChar_TestFlag(chr, 0xD3) != 0 && Port_CutShown(chr->side);



    }
    return 0;
}


void BtlCharApi_ShakeCamsNear(Vec4 *pos, f32 near, f32 far, f32 arg3, f32 arg4) {
    s32 i;
    BtlCharApiChr * __ptr32 __uptr chr;
    f32 dist;
    f32 rate;

    if (gBtlChars == 0) {
        return;
    }
    for (i = 0; i < BtlChar_GetCount(); i++) {
        chr = BtlChar_Get(i);
        if (BtlChar_IsFrozen(chr)) {
            continue;
        }
        dist = Vec3_Dist(&chr->camUnk420, pos);
        if (dist < far) {
            rate = BtlUtil_ClampF(0x800000p-23f - (dist - near) / (far - near), 0x0p0f, 0x800000p-23f);
            ChrCam_AddShake(chr, arg3 * rate, arg4 * rate);
        }
    }
}


s32 BtlCharApi_IsCamShown(s32 objId) {
    BtlCharApiChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);
    s32 mine;
    s32 other;

    if (chr == 0) {
        return 0;
    }
    if (BtlCharApi_IsInClashA(objId)) {
        return 0;
    }
    if (BtlCharApi_IsInClashBC(objId)) {
        return 0;
    }
    if (DemoCam_IsActive()) {
        return 1;
    }
    mine = BtlCharApi_HasCamPriority(objId);
    other = BtlCharApi_HasCamPriority(BtlOpp_GetObjId(chr));
    if (other < mine) {
        return 1;
    }
    if (mine < other) {
        return 0;
    }
    if (Battle_IsSplitScreen()) {
        if (!BattleReplay_IsActive()) {
            return 1;
        }
    }
    return chr->side == BtlCam_GetDefaultView();
}


void BtlCharApi_GetCamUnk460(s32 objId, Vec4 *out) {
    BtlCharApiChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);

    if (chr != 0) {
        Vec4_Copy(out, &chr->camUnk460);
    }
}


s32 BtlCharApi_GetMgrUnk134(void) {
    return BtlReplay_GetViewSide();
}


s32 BtlCharApi_AnyCamPriority(void) {
    s32 i;
    BtlCharApiChr * __ptr32 __uptr chr;

    if (gBtlChars == 0) {
        return 0;
    }
    for (i = 0; i < gBtlChars->count; i++) {
        chr = BtlChar_Get(i);

        if (ChrCam_IsCutActive(chr) && BtlChar_TestFlag(chr, 0xD3) && Port_CutShown(chr->side)) {



            return 1;
        }
    }
    return 0;
}


s32 BtlCharApi_IsInputInjected(s32 objId) {
    BtlCharApiChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);

    if (chr != 0) {
        return chr->injectOn;
    }
    return 0;
}


void BtlCharApi_SetInjectedInput(s32 objId, u32 buttons, f32 stickX, f32 stickY) {
    BtlCharApiChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);

    if (chr != 0) {
        chr->injectButtons = buttons;
        chr->injectStickX = stickX;
        chr->injectStickY = stickY;
    }
}


s32 BtlCharApi_TestFlag0F(s32 objId) {
    BtlCharApiChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);

    if (chr != 0) {
        return BtlChar_TestFlag(chr, 0xF);
    }
    return 0;
}


s32 BtlCharApi_TestFlag05(s32 objId) {
    BtlCharApiChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);

    if (chr != 0) {
        return BtlChar_TestFlag(chr, 5);
    }
    return 0;
}


s32 BtlCharApi_GetParamByte84(s32 objId, u32 n) {
    BtlCharApiChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);

    if (chr != 0) {
        return BtlParam_GetUnk84(chr, n);
    }
    return 0;
}


s32 BtlCharApi_GetParamByte8A(s32 objId) {
    BtlCharApiChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);

    if (chr != 0) {
        return BtlParam_GetUnk8A(chr, 0);
    }
    return 0;
}


s32 BtlCharApi_GetParamByte8D(s32 objId) {
    BtlCharApiChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);

    if (chr != 0) {
        return BtlParam_GetUnk8A(chr, 3);
    }
    return 0;
}


u64 BtlCharApi_GetUnk1288(s32 objId) {
    BtlCharApiChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);

    if (chr != 0) {
        return chr->unk1288;
    }
    return 0;
}


s32 BtlCharApi_CheckUnkCAC(s32 objId) {
    BtlCharApiChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);
    BtlCharApiObj * __ptr32 __uptr obj;

    if (chr == 0) {
        return 0;
    }
    obj = BtlChar_GetObj(chr);
    if (obj == 0) {
        return 0;
    }
    if (obj->unkCAD != ~obj->unkCAC) {
        return 1;
    }
    if (BtlChar_TestFlag(chr, 0x60) == 1) {
        return 0;
    }
    return obj->unkCAD >= 0;
}


s32 BtlCharApi_TestFlag60(s32 objId) {
    BtlCharApiChr * __ptr32 __uptr chr = BtlChar_FindByObjId(objId);

    if (chr != 0) {
        return BtlChar_TestFlag(chr, 0x60);
    }
    return 0;
}
