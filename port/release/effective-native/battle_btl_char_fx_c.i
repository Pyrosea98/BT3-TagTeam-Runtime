# 1 "/src/src/battle/btl_char_fx_c.c"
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
# 1 "/src/src/battle/btl_char_fx_c.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/battle/btl_char_fx_c.c" 2
# 1 "include/battle/btl_char_fx.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/btl_char_fx.h" 2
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
# 6 "include/battle/btl_char_fx.h" 2








typedef struct FxPose {
                       Vec4 pos;
                       Vec4 rot;
                       u8 unk20[0x40 - 0x20];
                       Vec4 vel;
                       u8 unk50[0x80 - 0x50];
                       Vec4 unk80;
                       f32 unk90;
                       f32 yaw;
                       f32 unk98;
                       u8 unk9C[0xB0 - 0x9C];
                       Vec4 unkB0;
                       Vec4 unkC0;
                       u32 unkD0;
} FxPose;


typedef struct FxGauge {
               s32 health;
               s32 healthMax;
               s32 unk8;
               s32 ki;
               s32 kiMax;
} FxGauge;


typedef struct FxObjAction {
               u8 unk0[0x10];
               u32 attr;
} FxObjAction;


typedef struct FxAnimHead {
              u16 unk0;
              u16 unk2;
} FxAnimHead;


typedef struct FxObjAnim {
                        FxAnimHead * __ptr32 __uptr head;
                        f32 end;
                        u8 unk8[0x130 - 0x8];
                        s32 unk130;
                        s32 unk134;
                        f32 frame;
                        f32 prevFrame;
                        f32 step;
} FxObjAnim;
# 74 "include/battle/btl_char_fx.h"
typedef struct FxObj {
                u8 unk0[0xC];
                s32 chara;
                s32 id;
                u8 unk14[0x91C - 0x14];
                FxObjAction * __ptr32 __uptr action;
                u8 unk920[0x950 - 0x920];
                Vec4 pos;
                Vec4 rot;
                u8 unk970[0x9A0 - 0x970];
                u8 mtx[0x40];
                u8 unk9E0[0xA24 - 0x9E0];
                s32 unkA24;
                u8 unkA28[0xA40 - 0xA28];
                u32 flags;

                u8 unkA44[0xB40 - 0xA44];
                FxObjAnim anim;
} FxObj;


typedef struct FxPartner {
              s32 active;
              s32 res;
              s32 objId;
} FxPartner;


typedef struct FxChr {
                 s32 player;
                 s32 pad;
                 s32 side;
                 s32 objId;
                 u8 unk10[0x494 - 0x10];
                 s32 camTrace;
                 u8 unk498[0x4A0 - 0x498];
                 f32 camYaw;
                 u8 unk4A4[0xDD0 - 0x4A4];
                 Vec4 hitPos;
                 u8 unkDE0[0xDF0 - 0xDE0];
                 s32 hitKind;
                 u8 unkDF4[0x1330 - 0xDF4];
                 FxPartner partner;
                 s32 unk133C;
                 f32 filter;
                 s32 unk1344;
                 s32 charaFxOn;
                 s32 trigger1E;
                 s32 trigger1F;
                 s32 unk1354;
                 u8 unk1358[0x1360 - 0x1358];
                 Vec4 unk1360;
} FxChr;


typedef struct FxPosArg {
               Vec4 pos;
               Vec4 pos2;
               s32 kind;
               s32 objId;
               s32 unk28;
               s32 unk2C;
} FxPosArg;


typedef struct FxHitArg {
               Vec4 pos;
               s32 objId;
               s32 kind;
               s32 unk18;
               f32 scale;
} FxHitArg;


typedef struct FxHitArg2 {
               Vec4 pos;
               u16 objId;
               u16 objId2;
               u16 code;
               u16 unk16;
               s16 level;
               u8 type;
               u8 unk1B;
               s16 unk1C;
               f32 unk20;
               f32 unk24;
               f32 unk28;
               f32 unk2C;
               s32 size;
               s32 unk34;
               s32 unk38;
               s32 unk3C;
               u8 unk40;
               u8 unk41;
               u8 unk42[0xE];
} FxHitArg2;


typedef struct FxArg3 {
              s32 objId;
              s32 unk4;
              f32 scale;
              s32 unkC;
} FxArg3;


typedef struct FxArg2 {
              s32 objId;
              f32 scale;
              s32 unk8[2];
} FxArg2;


typedef struct FxDirArg {
               Vec4 dir;
               s32 objId;
               s32 unk14;
               f32 scale;
               s32 unk1C;
} FxDirArg;


typedef struct FxLineArg {
               Vec4 pos;
               s32 r;

               s32 gba[3];
               f32 unk20;
               f32 unk24;
               f32 unk28;
               f32 unk2C;
               f32 unk30;
               s32 unk34;
               s32 unk38;
               s32 objId;
               s32 unk40;
               s32 unk44;
               s32 unk48;
               s32 unk4C;
               s32 unk50;
} __attribute__((aligned(16))) FxLineArg;


typedef struct FxSave {
                 u8 unk0[0x1608];
                 s32 flags;
} FxSave;


void BtlFx_SpawnFlashReq20(FxChr *chr);
void BtlFx_SpawnFlashReq2B(FxChr *chr);
void BtlFx_SpawnHitSparkReq17(FxChr *chr);
s32 BtlFx_UpdateAura(FxChr *chr);
void BtlFx_UpdateChargeFx(FxChr *chr);
s32 BtlFx_UpdatePowerUpLook(FxChr *chr);
void BtlFx_SpawnReq6(FxChr *chr);
void BtlFx_UpdateScreenFilter(FxChr *chr);
void BtlFx_SpawnBurstReqC(FxChr *chr);
void BtlFx_SpawnFastMoveFx(FxChr *chr);
void BtlFx_SpawnSpeedLines(FxChr *chr);


void BtlFx_SpawnReq18(FxChr *chr);
void BtlFx_UpdateGroundFx(FxChr *chr);
void BtlFx_UpdateWaterFx(FxChr *chr);
void BtlFx_UpdateAimedFxReq28(FxChr *chr);
void BtlFx_UpdateReq1A(FxChr *chr);
void BtlFx_UpdateReq38(FxChr *chr);
void BtlFx_SpawnReq37(FxChr *chr);
void BtlFx_SpawnFlashReq2E(FxChr *chr);
void BtlFx_UpdateCharaFx(FxChr *chr);
void BtlFx_SpawnClashFlash(FxChr *chr);
void BtlFx_TriggerObjReq1D(FxChr *chr);
void BtlFx_TriggerObjReq1E(FxChr *chr);
void BtlFx_TriggerObjReq1F(FxChr *chr);
void BtlFx_UpdateObjFlagReq3(FxChr *chr);
void BtlFx_UpdateOccludedFlag(FxChr *chr);
void BtlFx_UpdateObjCmdFlag137(FxChr *chr);
void BtlFx_UpdateSubStateFlag96(FxChr *chr);
void BtlFx_UpdateObjFlag80(FxChr *chr);
void BtlFx_FireKiBlast(FxChr *chr);


void BtlFx_HandleImpactEvents(FxChr *chr);
void BtlFx_HandleEvent1(FxChr *chr);
void BtlFx_HandleFlag30Events(FxChr *chr);
void BtlFx_PlaySwingSound(FxChr *chr);
void BtlFx_SpawnPartFxEvent8(FxChr *chr);
void BtlFx_SpawnPartFlashes(FxChr *chr);
s32 BtlFx_PushBackOnEvent400(FxChr *chr);
s32 BtlFx_SetObjMaskOnEvent400(FxChr *chr);
void BtlFx_ShakeCamOnEvent(FxChr *chr);
void BtlFx_VibrateOnEvent(FxChr *chr);
void BtlFxObj_HandleFlagEvents(FxObj *obj);
void BtlFxObj_PlayEventSounds(FxObj *obj);
void BtlFxObj_HandleSubStateEvents(FxObj *obj);
void BtlFx_UpdateObjEvents(FxChr *chr);
void BtlFx_UpdateAll(FxChr *chr);
void BtlFx_UpdateAfterHits(FxChr *chr);
void BtlFx_UpdatePostScene(FxChr *chr);
void BtlFx_UpdateLate(FxChr *chr);
void BtlFx_UpdateStageFxRequest(FxChr *chr);
void BtlFx_UpdateStageFx(void);
void BtlFx_UpdateRoster(void);
void BtlFxObj_Place(FxObj *obj, Vec4 *pos, Vec4 *rot);
void BtlPartner_HandleEvents(FxObj *obj, FxChr *chr);
s32 BtlPartner_IsActive(FxChr *chr);
void BtlPartner_Attach(FxChr *chr, s32 res, s32 objId);
void BtlPartner_Release(FxChr *chr);
void BtlPartner_Update(FxChr *chr);
void BtlPartner_UpdateEvents(FxChr *chr);
void BtlPartner_PlayAnim(FxChr *chr, s32 anim);
s32 BtlPartner_StepAnim(FxChr *chr);
void BtlPartner_SetFlag10(FxChr *chr, s32 on);
void BtlPartner_LinkToOwner(FxChr *chr);
FxObj *BtlPartner_GetObj(FxChr *chr);
void BtlPartner_PushAngle(FxChr *chr, f32 yaw, f32 speed, f32 arg);
void BtlPartner_PushDir(FxChr *chr, Vec4 *dir, f32 speed, f32 arg);
void BtlPartner_SetObjFloats(FxChr *chr, f32 a, f32 b);
void BtlPartner_SetFlag80(FxChr *chr, s32 on);
# 3 "/src/src/battle/btl_char_fx_c.c" 2








extern void Vec4_Copy(Vec4 *dst, Vec4 *src);
extern f32 Vec3_Length(Vec4 *v);
extern f32 Mathf_Sin(f32 a);
extern f32 Mathf_Cos(f32 a);
extern f32 BtlUtil_WrapAngle(f32 a);
extern FxObj *BtlChar_GetObj(FxChr *chr);
extern FxPose *BtlChar_GetPos(FxChr *chr);
extern s32 BtlChar_TestFlag(FxChr *chr, s32 flag);
extern void BtlChar_SetFxBit(FxChr *chr, s32 bit);
extern s32 BtlChar_TestFxBit(FxChr *chr, s32 bit);
extern void BtlCharApi_GetNodePos(s32 objId, s32 part, Vec4 *out);
extern void BtlCharSnd_PlayCommon(FxChr *chr, s32 sound);
extern void BtlObj_SetColorMode(FxObj *obj, s32 bit, s32 on);
extern void EftShotFx_Start(s32 objId, s32 kind);
extern void EftImpact_SpawnHit(FxPosArg *arg);
extern s32 *BtlMember_GetActive(FxChr *chr);
extern void BtlObj_SetEyeFrame(FxObj *obj, s32 arg);
extern s32 BtlObj_GetMouthMode(FxObj *obj);
extern void BtlObj_SetSubState(FxObj *obj, s32 state, s32 arg);
extern s32 BtlAnim_TestAttr(FxChr *chr, u64 mask);
extern f32 BtlAnim_GetFrame(FxChr *chr);
extern s32 BtlAnim_GetId(FxChr *chr);
extern s32 BtlAnim_GetFlags(s32 anim);
extern s32 BtlOpp_GetPlayer(FxChr *chr);
extern s32 BtlAct_GetCurrent(FxChr *chr);
extern s32 BtlAct_IsTechniqueId(s32 action);
extern s32 BtlAct_GetCurrentClass(FxChr *chr);
extern void BtlAct_PushAngle(FxChr *chr, f32 yaw, f32 a, f32 b);
extern s32 BtlCharApi_IsInRushSequence(s32 objId);
extern s32 BtlCharApi_IsInSkill(s32 objId);
extern s32 BtlCharApi_HasWeaponOut(s32 objId);
extern s32 BtlAtk_GetId(FxChr *chr);
extern s32 BtlAtk_GetFlags(FxChr *chr);
extern s32 BtlAtk_GetHitSoundLevel(FxChr *chr);
extern s32 BtlSuper_GetFlagsA(FxChr *chr, s32 slot);
extern s32 BtlSkill_GetId(FxChr *chr, s32 slot);
extern s32 BtlChar_GetHitSoundLine(s32 kind);
extern s32 BtlObjAnim_GetEventArg(FxObj *obj, u64 mask);
extern s32 BtlObjAnim_MaskToNode(s32 bits);
extern s32 BtlObjAnim_QueryEvent(FxObj *obj, u64 a, s32 b, s32 c);
extern void BtlObj_GetNodeVelocity(FxObj *obj, s32 part, Vec4 *out);
extern void Mtx_MulVec4(Vec4 *out, void *mtx, Vec4 *in);
extern void EftSpdLine_SpawnPartStreaks(s32 objId, Vec4 *pos, s32 part);
extern s32 BtlChar_FrameMod(s32 n);
extern void BtlChar_Vibrate(FxChr *chr, f32 power, f32 seconds);
extern void BtlChar_SetHeldFlag(FxChr *chr, s32 flag);
extern void BtlChar_ClearFlag(FxChr *chr, s32 flag);
extern FxChr *BtlChar_Get(s32 i);
extern s32 BtlChar_IsFrozen(FxChr *chr);
extern void BtlChar_PlayVoice(FxChr *chr, s32 kind);
extern void ChrCam_AddShake(FxChr *chr, f32 strength, f32 time);
extern s32 BtlObjAnim_TestEvent(FxObj *obj, u64 mask);
extern void BtlCharSnd_RequestAt(Vec4 *pos, s32 kind, s32 id, f32 near, f32 far);
extern void BtlObjXf_Update(FxObj *obj);
extern void BtlObjAnim_PlayModel(FxObj *obj, s32 anim, s32 arg);
extern void BtlObj_SaveNodePositions(FxObj *obj, s32 arg);
extern void BtlObjAnim_SamplePose(FxObj *obj);
extern void BtlObjAnim_UpdateEvents(FxObj *obj);
extern void BtlObjPose_CalcMatrices(FxObj *obj);
extern void BtlObj_UpdateChains(FxObj *obj);
extern void BtlObj_CopyLipTables(FxObj *obj, FxObj *owner);
extern void BtlObj_AddPush(FxObj *obj, Vec4 *v, f32 arg);
extern void BtlObj_AddSway(FxObj *obj, f32 a, f32 b);
extern void StgTint_Start(s32 a, s32 b, f32 time);
extern void BtlChar_SpawnFxBits3C(FxChr *chr);
extern void BtlChar_SpawnFxBits0(FxChr *chr);
extern void BtlChar_SpawnHitFx(FxChr *chr);
extern s32 BtlChar_TestPrevFxBit(FxChr *chr, s32 bit);
extern s32 BtlChar_GetCount(void);
extern FxObj *BtlObj_Get(s32 id);
extern s32 BtlObj_Destroy(s32 id);
extern void BtlRes_Free(s32 number);
extern void Vec4_Scale(Vec4 *out, Vec4 *in, f32 s);
extern FxSave * __ptr32 __uptr gSaveData;
# 93 "/src/src/battle/btl_char_fx_c.c"
void BtlFx_HandleImpactEvents(FxChr *chr) {
    FxPosArg arg;
    f32 time = 0x0p0f;
    s32 work = 0;
    s32 on = 0;
    s32 kind = 0;
    s32 altKind = 0;
    s32 mask = 0;
    s32 sound = 0;
    f32 strength = time;
    FxObj * __ptr32 __uptr obj = BtlChar_GetObj(chr);
    FxChr * __ptr32 __uptr other;
    s32 ok;

    if (BtlAnim_TestAttr(chr, 0x100)) {
        kind = 0xF;
        if (BtlAct_GetCurrentClass(chr) < 0) {
            kind = 0;
        }
        strength = 0xa00000p-21f;
        sound = BtlChar_FrameMod(2) + 2;
        time = 0xccccccp-27f;
        on = 1;
        mask = 0x100;
        altKind = 9;
        work = 0x4D;
    }
    if (BtlAnim_TestAttr(chr, 0x80)) {
        kind = 3;
        if (!(BtlAct_GetCurrentClass(chr) < 0)) {
            kind = 0x10;
        }
        strength = 0xa00000p-20f;
        time = 0xccccccp-26f;
        on = 1;
        mask = 0x80;
        altKind = 0xA;
        sound = 0x49;
        work = 0x36;
    }
    if (on) {
        if (!BtlCharApi_IsInRushSequence(chr->objId) && BtlCharApi_HasWeaponOut(chr->objId)) {
            sound = work;
            kind = altKind;
        }
        if (obj->flags & 2) {
            if (!BtlAnim_TestAttr(chr, 0x8000000)) {
                ({ __auto_type __r2l1 = (&arg.pos); __auto_type __r2l2 = (BtlObjAnim_MaskToNode(BtlObjAnim_GetEventArg(obj, mask))); __auto_type __r2l3 = (chr->objId); BtlCharApi_GetNodePos(__r2l3, __r2l2, __r2l1); });
                arg.pos.w = 0x800000p-23f;
                arg.pos2.x = Mathf_Sin(BtlChar_GetPos(chr)->rot.y);
                arg.pos2.y = 0x0p0f;
                arg.pos2.z = Mathf_Cos(BtlChar_GetPos(chr)->rot.y);
                arg.kind = kind;
                arg.objId = chr->objId;
                arg.pos2.w = 0x0p0f;
                arg.unk28 = 0;
                EftImpact_SpawnHit(&arg);
            }
            ChrCam_AddShake(chr, strength, time);
        }
        BtlCharSnd_PlayCommon(chr, sound);
        if (BtlAnim_GetFlags(BtlAnim_GetId(chr)) & 0x10) {
            work = (s32)chr;
            other = BtlChar_Get(BtlOpp_GetPlayer((FxChr * __ptr32 __uptr )work));
        } else {
            other = chr;
            work = (s32)BtlChar_Get(BtlOpp_GetPlayer(other));
        }
        ok = !BtlChar_TestFlag(other, 0x13B);
        if (BtlChar_IsFrozen((FxChr * __ptr32 __uptr )work)) {
            ok = 0;
        }
        if (ok) {
            BtlChar_PlayVoice((FxChr * __ptr32 __uptr )work, 1);
        }
    }
}


void BtlFx_HandleEvent1(FxChr *chr) {
    FxObj * __ptr32 __uptr obj = BtlChar_GetObj(chr);

    if (BtlAnim_TestAttr(chr, 1)) {
        if (BtlAtk_GetId(chr) != -1) {
            if (BtlAtk_GetFlags(chr) & 0x80000) {
                if (BtlObjAnim_QueryEvent(obj, 1, 0, 5) == 1) {
                    BtlChar_SetFxBit(chr, 0x1B);
                }
            }
        }
    }
}


void BtlFx_HandleFlag30Events(FxChr *chr) {
    if (BtlAnim_TestAttr(chr, 0x2000000)) {
        BtlChar_SetHeldFlag(chr, 0x30);
    }
    if (BtlAnim_TestAttr(chr, 0x4000000)) {
        BtlChar_ClearFlag(chr, 0x30);
    }
}


void BtlFx_PlaySwingSound(FxChr *chr) {
    s32 sound;

    if (!BtlChar_TestFlag(chr, 0x91)) {
        if (BtlAnim_TestAttr(chr, 2)) {
            if (!BtlChar_TestFlag(chr, 0x60) || BtlChar_TestFlag(chr, 0x5C)) {
                sound = BtlChar_GetHitSoundLine(BtlAtk_GetHitSoundLevel(chr));
                if (sound >= 0) {
                    BtlCharSnd_PlayCommon(chr, sound);
                }
            }
        }
    }
}


void BtlFx_SpawnPartFxEvent8(FxChr *chr) {
    Vec4 pos;
    FxObj * __ptr32 __uptr obj = BtlChar_GetObj(chr);
    s32 bits;
    s32 i;
    s32 part;
    s32 bit;

    if (BtlAnim_TestAttr(chr, 8)) {
        bits = BtlObjAnim_GetEventArg(obj, 8);
        for (i = 0; i < 0x13; i++) {
            bit = bits & (1U << i);
            if (bit != 0) {
                part = BtlObjAnim_MaskToNode(bit);
                BtlObj_GetNodeVelocity(obj, part, &pos);
                pos.w = 0x0p0f;
                Mtx_MulVec4(&pos, obj->mtx, &pos);
                EftSpdLine_SpawnPartStreaks(chr->objId, &pos, part);
            }
        }
    }
}


void BtlFx_SpawnPartFlashes(FxChr *chr) {
    FxPosArg arg;
    FxObj * __ptr32 __uptr obj = BtlChar_GetObj(chr);
    s32 bits;
    s32 i;
    s32 bit;

    if (BtlAnim_TestAttr(chr, 0x1000000)) {
        bits = BtlObjAnim_GetEventArg(obj, 0x1000000);
        if (bits != 0) {
            arg.pos2.x = Mathf_Sin(BtlChar_GetPos(chr)->rot.y);
            arg.pos2.y = 0x0p0f;
            arg.pos2.z = Mathf_Cos(BtlChar_GetPos(chr)->rot.y);
            arg.kind = 0xC;
            arg.objId = chr->objId;
            arg.pos2.w = 0x0p0f;
            arg.unk28 = 0;
            for (i = 0; i < 0x20; i++) {
                bit = bits & (1U << i);
                if (bit != 0) {
                    ({ __auto_type __r2l4 = (&arg.pos); __auto_type __r2l5 = (BtlObjAnim_MaskToNode(bit)); __auto_type __r2l6 = (chr->objId); BtlCharApi_GetNodePos(__r2l6, __r2l5, __r2l4); });
                    arg.pos.w = 0x800000p-23f;
                    EftImpact_SpawnHit(&arg);
                }
            }
            BtlCharSnd_PlayCommon(chr, 0x4B);
        }
    }
}





s32 BtlFx_PushBackOnEvent400(FxChr *chr) {
    if (BtlAct_IsTechniqueId(BtlAct_GetCurrent(chr))) {
        if (BtlCharApi_IsInRushSequence(chr->objId)) {
            if (!(({ __auto_type __r2l7 = (BtlAct_GetCurrentClass(chr)); __auto_type __r2l8 = (chr); BtlSuper_GetFlagsA(__r2l8, __r2l7); }) & 0x1000000)) {
                if (BtlAnim_TestAttr(chr, 0x400)) {
                    BtlChar_SetHeldFlag(chr, 0x9F);
                }
                if (BtlChar_TestFlag(chr, 0x9F)) {
                    ({ __auto_type __r2l9 = (0xa00000p-21f); __auto_type __r2l10 = (0x800000p-23f); __auto_type __r2l11 = (BtlUtil_WrapAngle(BtlChar_GetPos(chr)->rot.y + 0xc90fdap-22f)); __auto_type __r2l12 = (chr); BtlAct_PushAngle(__r2l12, __r2l11, __r2l10, __r2l9); });
                    if (BtlPartner_IsActive(chr)) {
                        ({ __auto_type __r2l13 = (0xa00000p-21f); __auto_type __r2l14 = (0x800000p-23f); __auto_type __r2l15 = (BtlUtil_WrapAngle(BtlChar_GetPos(chr)->rot.y + 0xc90fdap-22f)); __auto_type __r2l16 = (chr); BtlPartner_PushAngle(__r2l16, __r2l15, __r2l14, __r2l13); });
                    }
                }
            }
        }
    }
}


s32 BtlFx_SetObjMaskOnEvent400(FxChr *chr) {
    FxObj * __ptr32 __uptr obj = BtlChar_GetObj(chr);

    if (BtlCharApi_IsInSkill(chr->objId)) {
        if (({ __auto_type __r2l17 = (BtlAct_GetCurrentClass(chr)); __auto_type __r2l18 = (chr); BtlSkill_GetId(__r2l18, __r2l17); }) == 0x18) {
            if (BtlAnim_TestAttr(chr, 0x400)) {
                BtlObj_SetColorMode(obj, 2, 1);
            }
        }
    }
}

static inline void Fx_ShakeCam(FxChr *chr, f32 strength) {
    ChrCam_AddShake(chr, strength, 0x999999p-25f);
}


void BtlFx_ShakeCamOnEvent(FxChr *chr) {
    if (BtlAnim_TestAttr(chr, 0x400000000000)) {
        Fx_ShakeCam(chr, 0xc00000p-22f);
    }
}

static inline void Fx_Vibrate(FxChr *chr, f32 power) {
    BtlChar_Vibrate(chr, power, 0xccccccp-26f);
}


void BtlFx_VibrateOnEvent(FxChr *chr) {
    if (BtlAnim_TestAttr(chr, 0x200000000000)) {
        Fx_Vibrate(chr, 0x800000p-23f);
    }
}


void BtlFxObj_HandleFlagEvents(FxObj *obj) {
    if (BtlObjAnim_TestEvent(obj, 0x40000000000)) {
        EftShotFx_Start(obj->id, 0);
    }
    if (BtlObjAnim_TestEvent(obj, 0x20)) {
        obj->flags |= 0x20;
    }
    if (BtlObjAnim_TestEvent(obj, 0x40)) {
        obj->flags &= ~0x20;
    }
    if (BtlObjAnim_TestEvent(obj, 0x80000000000)) {
        obj->flags |= 0x40;
    }
    if (BtlObjAnim_TestEvent(obj, 0x100000000000)) {
        obj->flags &= ~0x40;
    }
}


void BtlFxObj_PlayEventSounds(FxObj *obj) {
    Vec4 pos;
    s32 id;

    BtlCharApi_GetNodePos(obj->id, 3, &pos);
    if (BtlObjAnim_TestEvent(obj, 0x10)) {
        ({ __auto_type __r2l19 = (0xbb8000p-13f); __auto_type __r2l20 = (0xc80000p-16f); __auto_type __r2l21 = (BtlChar_FrameMod(3) + 0x28); __auto_type __r2l22 = (&pos); BtlCharSnd_RequestAt(__r2l22, 0, __r2l21, __r2l20, __r2l19); });
    }
    if (BtlObjAnim_TestEvent(obj, 0x10000000)) {
        BtlCharSnd_RequestAt(&pos, 0, 0x1E, 0xc80000p-16f, 0xbb8000p-13f);
    }
    if (BtlObjAnim_TestEvent(obj, 0x20000000)) {
        ({ __auto_type __r2l23 = (0xbb8000p-13f); __auto_type __r2l24 = (0xc80000p-16f); __auto_type __r2l25 = (BtlChar_FrameMod(2)); __auto_type __r2l26 = (&pos); BtlCharSnd_RequestAt(__r2l26, 0, __r2l25, __r2l24, __r2l23); });
    }
    if (BtlObjAnim_TestEvent(obj, 0x40000000)) {
        ({ __auto_type __r2l27 = (0xbb8000p-13f); __auto_type __r2l28 = (0xc80000p-16f); __auto_type __r2l29 = (BtlChar_FrameMod(3) + 6); __auto_type __r2l30 = (&pos); BtlCharSnd_RequestAt(__r2l30, 0, __r2l29, __r2l28, __r2l27); });
    }
    if (BtlObjAnim_TestEvent(obj, 0x800000000)) {
        BtlCharSnd_RequestAt(&pos, 0, 0x20, 0xc80000p-16f, 0xbb8000p-13f);
    }
    if (BtlObjAnim_TestEvent(obj, 0x1000000000)) {
        BtlCharSnd_RequestAt(&pos, 0, 0x4D, 0xc80000p-16f, 0xbb8000p-13f);
    }
    if (BtlObjAnim_TestEvent(obj, 0x2000000000)) {
        BtlCharSnd_RequestAt(&pos, 0, 0x25, 0xc80000p-16f, 0xbb8000p-13f);
    }
    if (BtlObjAnim_TestEvent(obj, 0x4000000000)) {
        id = 0x33;
        if (obj->action != 0) {
            if (obj->action->attr & 0x8000) {
                id = 0xB;
            }
        }
        BtlCharSnd_RequestAt(&pos, 0, id, 0xc80000p-16f, 0xbb8000p-13f);
    }
    if (BtlObjAnim_TestEvent(obj, 0x10000000000)) {
        BtlCharSnd_RequestAt(&pos, 0, 0x30, 0xc80000p-16f, 0xbb8000p-13f);
    }
    if (BtlObjAnim_TestEvent(obj, 0x20000000000)) {
        BtlCharSnd_RequestAt(&pos, 4, 0x8D3B, 0xc80000p-16f, 0xbb8000p-13f);
    }
    if (BtlObjAnim_TestEvent(obj, 0x80000000000000)) {
        BtlCharSnd_RequestAt(&pos, 4, 0x8D3D, 0xc80000p-16f, 0xbb8000p-13f);
    }
    if (BtlObjAnim_TestEvent(obj, 0x800000000000)) {
        BtlCharSnd_RequestAt(&pos, 0, 0x48, 0xc80000p-16f, 0xbb8000p-13f);
    }
    if (BtlObjAnim_TestEvent(obj, 0x1000000000000)) {
        BtlCharSnd_RequestAt(&pos, 0, 0x12, 0xc80000p-16f, 0xbb8000p-13f);
    }
    if (BtlObjAnim_TestEvent(obj, 0x2000000000000)) {
        BtlCharSnd_RequestAt(&pos, 0, 0x18, 0xc80000p-16f, 0xbb8000p-13f);
    }
    if (BtlObjAnim_TestEvent(obj, 0x4000000000000)) {
        BtlCharSnd_RequestAt(&pos, 0, 0x2C, 0xc80000p-16f, 0xbb8000p-13f);
    }
    if (BtlObjAnim_TestEvent(obj, 0x8000000000000)) {
        BtlCharSnd_RequestAt(&pos, 0, 0x1F, 0xc80000p-16f, 0xbb8000p-13f);
    }
    if (BtlObjAnim_TestEvent(obj, 0x10000000000000)) {
        BtlCharSnd_RequestAt(&pos, 0, 0x31, 0xc80000p-16f, 0xbb8000p-13f);
    }
    if (BtlObjAnim_TestEvent(obj, 0x20000000000000)) {
        ({ __auto_type __r2l31 = (0xbb8000p-13f); __auto_type __r2l32 = (0xc80000p-16f); __auto_type __r2l33 = (BtlChar_FrameMod(2) + 4); __auto_type __r2l34 = (&pos); BtlCharSnd_RequestAt(__r2l34, 0, __r2l33, __r2l32, __r2l31); });
    }
    if (BtlObjAnim_TestEvent(obj, 0x80000000)) {
        ({ __auto_type __r2l35 = (0xbb8000p-13f); __auto_type __r2l36 = (0xc80000p-16f); __auto_type __r2l37 = (BtlChar_FrameMod(2)); __auto_type __r2l38 = (&pos); BtlCharSnd_RequestAt(__r2l38, 1, __r2l37, __r2l36, __r2l35); });
    }
}


void BtlFxObj_HandleSubStateEvents(FxObj *obj) {
    if (BtlObjAnim_TestEvent(obj, 0x100000000000000)) {
        BtlObj_SetSubState(obj, 9, 0);
    }
    if (BtlObjAnim_TestEvent(obj, 0x200000000000000)) {
        BtlObj_SetSubState(obj, 0xA, 0);
    }
    if (BtlObjAnim_TestEvent(obj, 0x400000000000000)) {
        BtlObj_SetSubState(obj, 0xB, 0);
    }
    if (BtlObjAnim_TestEvent(obj, 0x800000000000000)) {
        BtlObj_SetEyeFrame(obj, 2);
    }
    if (BtlObjAnim_TestEvent(obj, 0x1000000000000000)) {
        switch (BtlObj_GetMouthMode(obj)) {
        case 9:
        case 10:
        case 11:
        case 12:
            BtlObj_SetSubState(obj, 0, 0);
            break;
        }
        BtlObj_SetEyeFrame(obj, 9);
    }
}


void BtlFx_UpdateObjEvents(FxChr *chr) {
    BtlFxObj_HandleSubStateEvents(BtlChar_GetObj(chr));
}


void BtlFx_UpdateAll(FxChr *chr) {
    FxObj * __ptr32 __uptr obj = BtlChar_GetObj(chr);

    BtlFx_UpdateAura(chr);
    BtlFx_UpdateChargeFx(chr);
    BtlChar_SpawnFxBits3C(chr);
    BtlFx_FireKiBlast(chr);
    BtlFx_SpawnHitSparkReq17(chr);
    BtlChar_SpawnFxBits0(chr);
    BtlFx_UpdateObjFlagReq3(chr);
    BtlFx_HandleImpactEvents(chr);
    BtlFx_HandleFlag30Events(chr);
    BtlFx_PlaySwingSound(chr);
    BtlFxObj_HandleFlagEvents(obj);
    BtlFxObj_PlayEventSounds(obj);
    BtlFx_UpdatePowerUpLook(chr);
    BtlFx_SpawnReq6(chr);
    BtlFx_UpdateScreenFilter(chr);
    BtlFx_SpawnBurstReqC(chr);
    BtlFx_SpawnPartFxEvent8(chr);
    BtlFx_SpawnFastMoveFx(chr);
    BtlFx_SpawnSpeedLines(chr);
    BtlFx_SpawnReq18(chr);
    BtlFx_UpdateGroundFx(chr);
    BtlFx_UpdateWaterFx(chr);
    BtlFx_UpdateAimedFxReq28(chr);
    BtlFx_UpdateReq1A(chr);
    BtlFx_UpdateReq38(chr);
    BtlFx_TriggerObjReq1E(chr);
    BtlFx_TriggerObjReq1F(chr);
    BtlFx_SpawnFlashReq2B(chr);
    BtlFx_UpdateObjCmdFlag137(chr);
    BtlFx_UpdateSubStateFlag96(chr);
    BtlFx_UpdateObjFlag80(chr);
    BtlFx_SpawnPartFlashes(chr);
    BtlFx_PushBackOnEvent400(chr);
    BtlFx_SetObjMaskOnEvent400(chr);
    BtlFx_ShakeCamOnEvent(chr);
    BtlFx_VibrateOnEvent(chr);
    BtlFx_UpdateCharaFx(chr);
}


void BtlFx_UpdateAfterHits(FxChr *chr) {
    BtlFx_TriggerObjReq1D(chr);
    BtlFx_HandleEvent1(chr);
    BtlChar_SpawnHitFx(chr);
    BtlFx_SpawnFlashReq20(chr);
    BtlFx_SpawnClashFlash(chr);
}


void BtlFx_UpdatePostScene(FxChr *chr) {
    BtlFx_SpawnReq37(chr);
    BtlFx_SpawnFlashReq2E(chr);
}


void BtlFx_UpdateLate(FxChr *chr) {
    BtlFx_UpdateOccludedFlag(chr);
}


void BtlFx_UpdateStageFxRequest(FxChr *chr) {
    s32 on;

    if (BtlChar_TestFxBit(chr, 0x10)) {
        on = 0;
        if (!BtlAct_IsTechniqueId(BtlAct_GetCurrent(chr)) || ({ __auto_type __r2l39 = (BtlAct_GetCurrentClass(chr)); __auto_type __r2l40 = (chr); BtlSuper_GetFlagsA(__r2l40, __r2l39); }) >= 0) {
            on = 1;
        }
        if (on) {
            BtlChar_SetFxBit(chr, 0x12);
        }
    }
    if (BtlChar_TestFxBit(chr, 0x11)) {
        if (BtlAnim_TestAttr(chr, 0x200)) {
            BtlChar_SetHeldFlag(chr, 0x12E);
        }
        if (BtlChar_TestFlag(chr, 0x12E)) {
            BtlChar_SetFxBit(chr, 0x12);
        }
    } else {
        BtlChar_ClearFlag(chr, 0x12E);
    }
}


void BtlFx_UpdateStageFx(void) {
    s32 i;
    s32 prev = 0;
    s32 now = 0;
    FxChr * __ptr32 __uptr chr;

    for (i = 0; i < BtlChar_GetCount(); i++) {

        {extern int Port_StorySceneParked(int);if(Port_StorySceneParked(i))continue;}

        BtlFx_UpdateStageFxRequest(BtlChar_Get(i));
    }
    for (i = 0; i < BtlChar_GetCount(); i++) {
        chr = BtlChar_Get(i);

        {extern int Port_StorySceneParked(int);if(Port_StorySceneParked(i))continue;}

        now |= BtlChar_TestFxBit(chr, 0x12);
        prev |= BtlChar_TestPrevFxBit(chr, 0x12);
    }

    {extern int Port_StoryActive(void);static int storyWas,storyOn;int active=Port_StoryActive();if(active){prev=storyOn?storyWas:0;storyWas=now;}storyOn=active;}

    if (now && !prev) {
        StgTint_Start(0, 0, 0xccccccp-26f);
    }
    if (!now && prev) {
        StgTint_Start(0, 1, 0xccccccp-26f);
    }
}


void BtlFx_UpdateRoster(void) {
    BtlFx_UpdateStageFx();
}


void BtlFxObj_Place(FxObj *obj, Vec4 *pos, Vec4 *rot) {
    Vec4_Copy(&obj->pos, pos);
    Vec4_Copy(&obj->rot, rot);
    BtlObjXf_Update(obj);
}
# 585 "/src/src/battle/btl_char_fx_c.c"
void BtlPartner_HandleEvents(FxObj *obj, FxChr *chr) {
    Vec4 pos;
    FxPosArg arg;
    s32 on;
    s32 mask;
    s32 kind;
    s32 sound;

    BtlCharApi_GetNodePos(obj->id, 3, &pos);
    if (BtlObjAnim_TestEvent(obj, 0x2000000)) {
        obj->flags &= ~2;
    }
    if (BtlObjAnim_TestEvent(obj, 0x4000000)) {
        obj->flags |= 2;
    }
    on = 0;
    mask = 0;
    kind = 0;
    sound = 0;
    if (BtlObjAnim_TestEvent(obj, 0x100)) {
        on = 1;
        mask = 0x100;
        sound = BtlChar_FrameMod(2) + 2;
        kind = 0xF;
    }
    if (BtlObjAnim_TestEvent(obj, 0x80)) {
        on = 1;
        mask = 0x80;
        kind = 0x10;
        sound = 0x49;
    }
    if (on) {
        ({ __auto_type __r2l41 = (&arg.pos); __auto_type __r2l42 = (BtlObjAnim_MaskToNode(BtlObjAnim_GetEventArg(obj, mask))); __auto_type __r2l43 = (obj->id); BtlCharApi_GetNodePos(__r2l43, __r2l42, __r2l41); });
        arg.pos.w = 0x800000p-23f;
        arg.pos2.x = Mathf_Sin(obj->rot.y);
        arg.pos2.y = 0x0p0f;
        arg.pos2.z = Mathf_Cos(obj->rot.y);
        arg.kind = kind;
        arg.objId = obj->id;
        arg.pos2.w = 0x0p0f;
        arg.unk28 = 0;
        EftImpact_SpawnHit(&arg);
        BtlCharSnd_RequestAt(&pos, 0, sound, 0xc80000p-16f, 0xbb8000p-13f);
        ({ __auto_type __r2l44 = (BtlChar_Get(BtlOpp_GetPlayer(chr))); BtlChar_PlayVoice(__r2l44, 1); });
    }
    BtlFxObj_HandleFlagEvents(obj);
    BtlFxObj_PlayEventSounds(obj);
    sound = 0xCC32;
    if (!(gSaveData->flags & 1)) {
        sound = 0x8D4E;
    }
    kind = -1;
    mask = -1;
    on = -1;
    if (BtlChar_TestFlag(chr, 0x130)) {
        mask = 0x5F;
        if (!BtlObjAnim_TestEvent(obj, 0x8000)) {
            mask = on;
        }
        if (BtlObjAnim_TestEvent(obj, 0x8000000000)) {
            mask = 0x60;
        }
        if (BtlObjAnim_TestEvent(obj, 0x20000)) {
            mask = 0x61;
        }
    }
    if (BtlChar_TestFlag(chr, 0x131)) {
        if (BtlObjAnim_TestEvent(obj, 0x8000008000)) {
            kind = 0x62;
            mask = 0x62;
        }
    }
    if (kind >= 0) {
        BtlCharSnd_RequestAt(&pos, 7, sound + obj->chara * 100 + kind, 0xc80000p-16f, 0xbb8000p-13f);
    }
    if (mask >= 0) {
        BtlObj_SetSubState(obj, 2, mask);
    }
    switch (BtlAct_GetCurrentClass(chr)) {
    case 2:
        on = 0x57;
        break;
    case 3:
        on = 0x59;
        break;
    case 4:
        on = 0x5B;
        break;
    }
    if (on >= 0) {
        if (BtlObjAnim_TestEvent(obj, 0x8000)) {
            ({ __auto_type __r2l45 = (0xbb8000p-13f); __auto_type __r2l46 = (0xc80000p-16f); __auto_type __r2l47 = (sound + *BtlMember_GetActive(chr) * 100 + on); __auto_type __r2l48 = (&pos); BtlCharSnd_RequestAt(__r2l48, 7, __r2l47, __r2l46, __r2l45); });
            BtlObj_SetSubState(obj, 2, on);
        }
        if (BtlObjAnim_TestEvent(obj, 0x8000000000)) {
            ({ __auto_type __r2l49 = (0xbb8000p-13f); __auto_type __r2l50 = (0xc80000p-16f); __auto_type __r2l51 = (sound + (on + *BtlMember_GetActive(chr) * 100) + 1); __auto_type __r2l52 = (&pos); BtlCharSnd_RequestAt(__r2l52, 7, __r2l51, __r2l50, __r2l49); });
            BtlObj_SetSubState(obj, 2, on + 1);
        }
    }
}


s32 BtlPartner_IsActive(FxChr *chr) {
    return chr->partner.active;
}


void BtlPartner_Attach(FxChr *chr, s32 res, s32 objId) {
    FxPartner * __ptr32 __uptr p = &chr->partner;

    if (!p->active) {
        p->res = res;
        p->objId = objId;
        p->active = 1;
    }
}




static int sStorySbcRetained=-1,sStorySbcReleasing;
int Port_StorySbcRetainedOwner(void){return sStorySbcRetained;}
void Port_StorySbcReleaseRetained(void){
 int owner=sStorySbcRetained;extern void BtlPartner_Release(FxChr*);
 sStorySbcRetained=-1;sStorySbcReleasing=1;
 if(owner>=0){FxChr* __ptr32 __uptr c=BtlChar_Get(owner);if(c)BtlPartner_Release(c);}
 sStorySbcReleasing=0;
}


void BtlPartner_Release(FxChr *chr) {
    FxPartner * __ptr32 __uptr p = &chr->partner;

    {extern int Port_StorySbcMovieOwner(void);
     if(p->active&&!sStorySbcReleasing&&(chr->player==sStorySbcRetained||chr->player==Port_StorySbcMovieOwner())){
       sStorySbcRetained=chr->player;return;
     }}


    if (p->active) {
        BtlObj_Destroy(p->objId);
        BtlRes_Free(p->res);
        p->res = 0;
        p->objId = 0;
        p->active = 0;
    }
}
# 740 "/src/src/battle/btl_char_fx_c.c"
extern int Port_ThirdChara(void);
extern void BtlChange_RequestObject(s32 player, s32 id, s32 costume, s32 variant, s32 slot);
extern s32 BtlChange_IsLoadedFor(s32 player);
extern void BtlChange_SetReady(s32 player);
extern void BtlChange_SetDone(s32 player);
void BtlPartner_PlayAnim(FxChr *chr, s32 anim);
s32 BtlPartner_StepAnim(FxChr *chr);
static s32 sThirdState, sThirdWait;
static void Port_ThirdBody(FxChr *chr) {
    FxPartner * __ptr32 __uptr p = &chr->partner;
    s32 chara = Port_ThirdChara();

    if (chara < 0 || chr->player != 1) {
        return;
    }
    if (sThirdState == 3 && !p->active) {
        sThirdState = 0;
        sThirdWait = 0;
    }
    switch (sThirdState) {
    case 0:
        if (++sThirdWait > 90) {
            BtlChange_RequestObject(1, chara, 0, 0, 2);
            sThirdState = 1;
        }
        break;
    case 1:
        if (BtlChange_IsLoadedFor(1)) {
            BtlChange_SetReady(1);
            sThirdState = 2;
        }
        break;
    case 2:
        if (p->active) {
            BtlChange_SetDone(1);
            BtlPartner_PlayAnim(chr, 0x1A2);
            sThirdState = 3;
        }
        break;
    case 3:
        if (BtlPartner_StepAnim(chr)) {
            BtlPartner_PlayAnim(chr, 0x1A2);
        }
        break;
    }
    if (sThirdState == 3 && p->active) {


        FxObj * __ptr32 __uptr body = BtlObj_Get(p->objId);
        if (body != 0) {
            body->flags |= 2;
        }
    }
}


void BtlPartner_Update(FxChr *chr) {
    FxPartner * __ptr32 __uptr p = &chr->partner;
    FxObj * __ptr32 __uptr obj;
    FxObj * __ptr32 __uptr partner;
    Vec4 * __ptr32 __uptr pos;


    Port_ThirdBody(chr);
    if(chr->player==sStorySbcRetained)return;

    if (p->active) {
        obj = BtlChar_GetObj(chr);
        pos = &obj->pos;
        partner = BtlObj_Get(p->objId);

        if (Port_ThirdChara() >= 0 && chr->player == 1 && sThirdState >= 2) {
            Vec4 beside = *pos;
            beside.x += 0xc80000p-16f;
            BtlFxObj_Place(partner, &beside, &obj->rot);
        } else

        BtlFxObj_Place(partner, pos, &obj->rot);
        BtlObj_SaveNodePositions(partner, 0);
        BtlObjAnim_SamplePose(partner);
        BtlObjAnim_UpdateEvents(partner);
        BtlFxObj_HandleSubStateEvents(partner);
        BtlObjPose_CalcMatrices(partner);
        BtlObj_UpdateChains(partner);
        BtlObjPose_CalcMatrices(partner);
        partner->flags &= ~0x2000000;
    }
}


void BtlPartner_UpdateEvents(FxChr *chr) {
    FxPartner * __ptr32 __uptr p = &chr->partner;


    if(chr->player==sStorySbcRetained)return;

    if (p->active) {
        ({ __auto_type __r2l53 = (chr); __auto_type __r2l54 = (BtlObj_Get(p->objId)); BtlPartner_HandleEvents(__r2l54, __r2l53); });
    }
}


void BtlPartner_PlayAnim(FxChr *chr, s32 anim) {
    FxPartner * __ptr32 __uptr p = &chr->partner;
    FxObj * __ptr32 __uptr obj;

    if (!p->active) {
        return;
    }
    if (anim < 0x19E) {
        return;
    }
    obj = BtlObj_Get(p->objId);
    BtlObjAnim_PlayModel(obj, anim - 0x19E, 0);
    if (obj->anim.head == 0) {
        obj->flags &= ~2;
    } else if (obj->anim.head->unk2 == 0) {
        obj->flags &= ~2;
    }
    obj->flags &= ~0x20;
    obj->flags &= ~0x40;
    switch (BtlObj_GetMouthMode(obj)) {
    case 9:
    case 10:
    case 11:
    case 12:
        BtlObj_SetSubState(obj, 0, 0);
        break;
    }
    obj->anim.unk130 = 1;
}


s32 BtlPartner_StepAnim(FxChr *chr) {
    FxPartner * __ptr32 __uptr p = &chr->partner;
    s32 done = 0;
    FxObjAnim * __ptr32 __uptr anim;

    if (!p->active) {
        return 1;
    }
    anim = &BtlObj_Get(p->objId)->anim;
    anim->prevFrame = anim->frame;



    if ((BtlAct_GetCurrent(chr)==0xF1 || BtlAct_GetCurrent(chr)==0xF2) &&
        (BtlAnim_GetId(chr)==0x1A2 || BtlAnim_GetId(chr)==0x1A3)) {
        anim->frame=BtlAnim_GetFrame(chr);
    } else

    anim->frame += anim->step;
    if (anim->frame >= anim->end) {
        anim->frame = anim->end;
        done = 1;
    }
    return done;
}


void BtlPartner_SetFlag10(FxChr *chr, s32 on) {
    FxPartner * __ptr32 __uptr p = &chr->partner;
    FxObj * __ptr32 __uptr obj;

    if (p->active) {
        obj = BtlObj_Get(p->objId);
        if (on) {
            obj->flags |= 0x10;
        } else {
            obj->flags &= ~0x10;
        }
    }
}


void BtlPartner_LinkToOwner(FxChr *chr) {
    FxPartner * __ptr32 __uptr p = &chr->partner;

    if (p->active) {
        ({ __auto_type __r2l55 = (BtlChar_GetObj(chr)); __auto_type __r2l56 = (BtlObj_Get(p->objId)); BtlObj_CopyLipTables(__r2l56, __r2l55); });
    }
}


FxObj *BtlPartner_GetObj(FxChr *chr) {
    FxPartner * __ptr32 __uptr p = &chr->partner;

    if (p->active) {
        return BtlObj_Get(p->objId);
    }
}


void BtlPartner_PushAngle(FxChr *chr, f32 yaw, f32 speed, f32 arg) {
    FxPartner * __ptr32 __uptr p = &chr->partner;
    Vec4 v;
    FxObj * __ptr32 __uptr obj;

    if (p->active) {
        obj = BtlObj_Get(p->objId);
        v.x = Mathf_Sin(yaw) * speed;
        v.y = 0x0p0f;
        v.z = Mathf_Cos(yaw) * speed;
        v.w = 0x0p0f;
        BtlObj_AddPush(obj, &v, arg);
    }
}


void BtlPartner_PushDir(FxChr *chr, Vec4 *dir, f32 speed, f32 arg) {
    FxPartner * __ptr32 __uptr p = &chr->partner;
    Vec4 v;
    FxObj * __ptr32 __uptr obj;
    f32 len;

    if (p->active) {
        obj = BtlObj_Get(p->objId);
        len = Vec3_Length(dir);
        if (!(len < 0xd1b717p-37f)) {
            Vec4_Scale(&v, dir, 0x800000p-23f / len);
            Vec4_Scale(&v, &v, speed);
            BtlObj_AddPush(obj, &v, arg);
        }
    }
}


void BtlPartner_SetObjFloats(FxChr *chr, f32 a, f32 b) {
    FxPartner * __ptr32 __uptr p = &chr->partner;

    if (p->active) {
        ({ __auto_type __r2l57 = (b); __auto_type __r2l58 = (a); __auto_type __r2l59 = (BtlObj_Get(p->objId)); BtlObj_AddSway(__r2l59, __r2l58, __r2l57); });
    }
}


void BtlPartner_SetFlag80(FxChr *chr, s32 on) {
    FxPartner * __ptr32 __uptr p = &chr->partner;
    s32 set = 0;
    FxObj * __ptr32 __uptr obj;

    if (p->active) {
        obj = BtlObj_Get(p->objId);
        if (obj != 0 && obj->action != 0) {
            if (obj->action->attr & 0x200000) {
                set = on != 0;
            }
        }
        if (set) {
            if ((*(u64 * __ptr32 __uptr )&obj->flags & 0x82) != 0x82) {
                obj->flags |= 0x80;
            }
        } else {
            if ((*(u64 * __ptr32 __uptr )&obj->flags & 0x82) == 0x82) {
                obj->flags &= ~0x80;
            }
        }
    }
}







void *Port_StoryGenkiRenderSource(void *raw){
 extern int Port_StoryChapter(void),Port_StoryCastActor(int),Port_StoryGenkiCast(int),Port_FighterObjId(int);
 int owner,kid;FxChr* __ptr32 __uptr c;FxObj* __ptr32 __uptr partner,* __ptr32 __uptr real;
 if(Port_StoryChapter()!=11)return 0;
 owner=Port_StoryCastActor(2);kid=Port_StoryGenkiCast(owner);
 if(kid<0||(c=BtlChar_Get(owner))==0||!c->partner.active)return 0;
 partner=BtlObj_Get(c->partner.objId);real=BtlObj_Get(Port_FighterObjId(kid));
 return partner&&real&&partner!=real&&raw==real?partner:0;
}
void *Port_StoryGenkiDrawObject(void *raw){
 extern int Port_StoryChapter(void),Port_StoryCastActor(int),Port_StoryGenkiCast(int),Port_FighterObjId(int);
 extern FxChr *BtlChar_Get(int);extern void Port_StoryCopyGenkiPose(void*,void*);
 int owner,kid;FxChr* __ptr32 __uptr c;FxObj* __ptr32 __uptr partner,* __ptr32 __uptr real;
 if(Port_StoryChapter()==2){
  extern int Port_StorySbcMovieOwner(void);
  owner=sStorySbcRetained>=0?sStorySbcRetained:Port_StorySbcMovieOwner();
  if(owner>=0&&(c=BtlChar_Get(owner))!=0&&c->partner.active){
   partner=BtlObj_Get(c->partner.objId);real=BtlObj_Get(Port_FighterObjId(Port_StoryCastActor(0)));


   if(partner&&real&&partner!=real){
    if(sStorySbcRetained>=0){
     if(raw==partner)return 0;
     if(raw==real){Port_StoryCopyGenkiPose(real,partner);partner->flags|=2;return partner;}
    }else{



     if(raw==partner&&partner->anim.head){extern int Port_StorySbcHasContact(void);if(partner->anim.frame<0x800000p-23f||!Port_StorySbcHasContact())Port_StoryCopyGenkiPose(real,partner);}
     if(raw==real&&(partner->flags&2))return 0;
    }
   }
  }
  return raw;
 }
 if(Port_StoryChapter()!=11)return raw;
 owner=Port_StoryCastActor(2);kid=Port_StoryGenkiCast(owner);
 if(kid<0||(c=BtlChar_Get(owner))==0||!c->partner.active)return raw;
 partner=BtlObj_Get(c->partner.objId);real=BtlObj_Get(Port_FighterObjId(kid));
 if(!partner||!real||partner==real)return raw;
 if(raw==real)return 0;
 if(raw==partner){Port_StoryCopyGenkiPose(partner,real);return real;}
 return raw;
}



int Port_StoryVisualObjectId(int actor,int fallback){
 extern int Port_StoryChapter(void),Port_StoryCastActor(int),Port_StorySbcMovieOwner(void);
 int owner;FxChr* __ptr32 __uptr c;
 if(Port_StoryChapter()!=2||actor!=Port_StoryCastActor(0))return fallback;
 owner=sStorySbcRetained>=0?sStorySbcRetained:Port_StorySbcMovieOwner();
 if(owner<0||(c=BtlChar_Get(owner))==0||!c->partner.active)return fallback;
 return c->partner.objId;
}



int Port_StorySbcHelperVisible(void){
 extern int Port_StorySbcMovieOwner(void);int owner=Port_StorySbcMovieOwner();FxChr* __ptr32 __uptr c;FxObj* __ptr32 __uptr p;
 if(owner<0||!(c=BtlChar_Get(owner))||!c->partner.active)return 0;
 p=BtlObj_Get(c->partner.objId);return p&&(p->flags&2)&&p->anim.head&&p->anim.frame>=0x800000p-23f;
}
