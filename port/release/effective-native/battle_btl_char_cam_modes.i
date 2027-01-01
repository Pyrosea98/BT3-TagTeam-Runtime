# 1 "/src/src/battle/btl_char_cam_modes.c"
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
# 1 "/src/src/battle/btl_char_cam_modes.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/battle/btl_char_cam_modes.c" 2
# 1 "include/battle/btl_char_cam_int.h" 1






# 1 "include/battle/btl_char_cam.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/btl_char_cam.h" 2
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
# 6 "include/battle/btl_char_cam.h" 2
# 1 "include/battle/btl_cam.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/btl_cam.h" 2
# 65 "include/battle/btl_cam.h"
typedef struct View {
                Mtx44 world2view;
                Mtx44 world2view2;
                Mtx44 view2screen;
                Mtx44 view2clip;
                Mtx44 unk100;
                Mtx44 world2screen;
                Mtx44 world2clip;
                Mtx44 unk1C0;
                s32 scissorX0;
                s32 scissorX1;
                s32 scissorY0;
                s32 scissorY1;
                Vec4 screenSize;
                Vec4 pos;
                f32 aspect;
                f32 screenDist;
                f32 aspectX;
                f32 aspectY;
                f32 centerX;
                f32 centerY;
                f32 zMin;
                f32 zMax;
                f32 nearZ;
                f32 farZ;
                f32 unk258;
                f32 unk25C;
} __attribute__((aligned(16))) View;







typedef struct BtlCamView {
                View view;
                Vec4 pos;
                Vec4 rot;
                s32 split;
                s32 index;
                s32 priority;
                s32 unk28C;
} BtlCamView;


typedef struct BtlCam {
                View layouts[3];
                BtlCamView views[2];
                BtlCamView * __ptr32 __uptr cur;
                u8 unkC44[0xC];
} BtlCam;


typedef struct CamShake {
               f32 time[4];
               f32 strength[4];
} CamShake;

extern BtlCam * __ptr32 __uptr gBtlCam;
extern View * __ptr32 __uptr gBtlCamView;

void View_BuildProjection(View *view);
void View_SetProjection(View *view, Vec4 *screenSize, f32 screenDist, f32 aspectX, f32 aspectY, f32 centerX,
                        f32 centerY, f32 zMin, f32 zMax, f32 nearZ, f32 farZ, f32 unk258);
void View_UpdateMatrices(View *view, Vec4 *pos);
void View_SetTransform(Mtx44 *dst0, Mtx44 *dst1, Vec4 *pos, Vec4 *rot);
void View_Apply(View *view, s32 scissor);
f32 View_GetDistXZ(Vec4 *pos);
void View_InitLayout(View *view, s32 layout);

void BtlCam_SetViewLayout(BtlCamView *view, s32 layout);
void BtlCam_InitViews(void);
void BtlCam_BuildView(BtlCamView *view, s32 apply);
void BtlCam_Reset(void);
void BtlCam_Init(void);
void BtlCam_Term(void);
void BtlCam_UpdateView(s32 side);
s32 BtlCam_TraceStage(Vec4 *out, Vec4 *from, Vec4 *to, f32 *frac, s32 *hitObj);
s32 BtlCam_GetDefaultView(void);
void BtlCam_SetLayout(s32 split, s32 apply);
s32 BtlCam_GetPriorityView(void);
void BtlCam_SelectView(s32 idx);
void BtlCam_ApplyView(s32 scissor);
s32 BtlCam_UpdateOverride(void);

void DbgCam_Init(void);
void DbgCam_Update(View *view, Vec4 *pos, Vec4 *rot, s32 pad, f32 speed);
void DbgCam_SetLocked(s32 locked);

void CamShake_Add(CamShake *shake, f32 strength, f32 time);
void CamShake_Tick(CamShake *shake);
void CamShake_Calc(CamShake *shake, Vec4 *posOfs, Vec4 *rotOfs);
f32 CamShake_GetTime(CamShake *shake);
# 7 "include/battle/btl_char_cam.h" 2
# 50 "include/battle/btl_char_cam.h"
typedef struct ChrCam {
                       Vec4 eye;
                       Vec4 pos;
                       Vec4 rot;
                       Vec4 target;
                       Vec4 unk40;
                       CamShake shake;
                       s32 hitObj;
                       s32 hit;
                       f32 hitFrac;
                       s32 distMode;
                       f32 yaw;
                       f32 yawStep;
                       f32 side;
                       f32 yawOfs;
                       f32 bob;
                       f32 rate;
                       s32 unk98;
                       s32 unk9C;
} ChrCam;
# 84 "include/battle/btl_char_cam.h"
typedef struct ChrCamCut {
                       s32 unk0;
                       s32 unk4;
                       u8 unk8[8];
                       Vec4 vecA;
                       Vec4 vecADelta;
                       Vec4 vecB;
                       Vec4 vecBDelta;
                       Vec4 vecC;
                       Vec4 vecCDelta;
                       f32 valA;
                       f32 valADelta;
                       f32 valB;
                       f32 valBDelta;
                       f32 valC;
                       f32 valCDelta;
                       s32 unk88;
                       s32 unk8C;
                       s32 unk90;
                       s32 unk94;
                       s32 timer;
                       s32 total;
                       s32 flags;
                       u8 unkA4[0xC];
} ChrCamCut;
# 129 "include/battle/btl_char_cam.h"
typedef struct ChrCamCutDef {
               u8 nodeA;
               u8 nodeA2;
               u8 nodeC;
               u8 nodeC2;
               f32 yaw;
               f32 yawDelta;
               f32 pitch;
               f32 pitchDelta;
               f32 dist;
               f32 distDelta;
               f32 seconds;
               u16 cutFlags;
               u16 flags;
} ChrCamCutDef;


typedef struct ChrCamMgr {
                u8 unk0[0x24];
                ChrCamCutDef * __ptr32 __uptr cutDefs;
                u8 unk28[0x274 - 0x28];
                s32 unk274;
} ChrCamMgr;


typedef struct ChrCamBody {
                      Vec4 pos;
                      u8 unk10[0x84];
                      f32 yaw;
} ChrCamBody;


typedef struct ChrCamChr {
                s32 side;
                s32 unk4;
                s32 unk8;
                s32 objId;
                ChrCamBody body;
                u8 unkA8[0x420 - 0xA8];
                ChrCam cam;
                ChrCamCut cut;
                u8 unk570[0x974 - 0x570];
                s32 unk974;
                u8 unk978[0x1600 - 0x978];
} ChrCamChr;

f32 ChrCam_GetOffset(ChrCamChr *chr, Vec4 *out, s32 mode);
f32 ChrCam_CalcRate(ChrCamChr *chr, Vec4 *eye, Vec4 *target);
f32 ChrCam_GetRate(ChrCamChr *chr, Vec4 *eye, Vec4 *target);
f32 ChrCam_GetBob(ChrCamChr *chr);
void ChrCam_CalcCut(ChrCamChr *chr, Vec4 *eye, Vec4 *rot, Vec4 *target);
void ChrCam_CalcFixed(ChrCamChr *chr, Vec4 *eye, Vec4 *rot, Vec4 *target);
void ChrCam_CalcLockOn(ChrCamChr *chr, Vec4 *eye, Vec4 *rot, Vec4 *target);
void ChrCam_CalcFree(ChrCamChr *chr, Vec4 *eye, Vec4 *rot, Vec4 *target);
void ChrCam_KeepBehindHead(ChrCamChr *chr, Vec4 *eye, Vec4 *rot);
void ChrCam_UpdateLockOnYaw(ChrCamChr *chr);
void ChrCam_UpdateFreeYaw(ChrCamChr *chr);
void ChrCam_TurnToOpponent(ChrCamChr *chr, Vec4 *rot);
void ChrCam_UpdateInput(ChrCamChr *chr);
void ChrCam_Update(ChrCamChr *chr);
f32 ChrCam_GetSideLimit(ChrCamChr *chr);
void ChrCam_AddShake(ChrCamChr *chr, f32 strength, f32 time);
void ChrCam_UpdateDemo(ChrCamChr *chr);
void ChrCam_SetCut(ChrCamChr *chr, Vec4 *vecA, Vec4 *vecADelta, Vec4 *vecB, Vec4 *vecBDelta, Vec4 *vecC,
                   Vec4 *vecCDelta, s32 unk88, f32 valA, f32 valADelta, f32 valB, f32 valBDelta, f32 valC,
                   f32 valCDelta, s32 unk8C, s32 unk90, s32 unk94, s32 time, s32 flags);
void ChrCam_BlendToCut(ChrCamChr *chr, Vec4 *vecADelta, Vec4 *vecBDelta, Vec4 *vecCDelta, s32 unk8C, s32 unk94,
                       f32 valADelta, f32 valBDelta, f32 valCDelta, s32 time, s32 flags);
void ChrCam_RequestCut(ChrCamChr *chr, s32 arg1, s32 arg2);
void ChrCam_StartCut(ChrCamChr *chr);
void ChrCam_EndCut(ChrCamChr *chr);
s32 ChrCam_IsCutActive(ChrCamChr *chr);
# 8 "include/battle/btl_char_cam_int.h" 2
# 1 "include/battle/btl_demo_cam.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/btl_demo_cam.h" 2
# 25 "include/battle/btl_demo_cam.h"
typedef struct DemoCamKey {
               u32 flags;
               f32 time;
               f32 value;
               u8 unkC[0x14];
} DemoCamKey;


typedef struct DemoCamChannel {
               s32 index;
               DemoCamKey * __ptr32 __uptr keys;
               s32 keyCount;
               s32 unkC;
} DemoCamChannel;


typedef union DemoCamPose {
    f32 v[8];
    struct {
                   f32 pos[3];
                   f32 rot[3];
                   s32 frame;
                   f32 unk1C;
    } f;
} DemoCamPose;


typedef struct DemoCamAnim {
               s32 unk0;
               s32 needsFixup;
               DemoCamChannel * __ptr32 __uptr channels;
               s32 channelCount;
               s32 unk10;
               f32 length;
               DemoCamPose * __ptr32 __uptr defaults;
               u8 * __ptr32 __uptr unk1C;
               s32 version;
} DemoCamAnim;
# 71 "include/battle/btl_demo_cam.h"
typedef struct DemoCam {
                View view;
                Mtx44 base;
                DemoCamPose pose;
                DemoCamAnim * __ptr32 __uptr anim;
                u8 unk2C4[0xC];
                Vec4 fixedPos;
                Vec4 fixedRot;
                f32 time;
                f32 prevTime;
                s32 unk2F8;
                s32 unk2FC;
                void * __ptr32 __uptr obj;
                void * __ptr32 __uptr chr;
                s32 flags;
                CamShake shake;
                s32 fixed;
                s32 scaleHeight;
                u8 unk334[0xC];
} DemoCam;

extern DemoCam * __ptr32 __uptr gDemoCam;

void DemoCam_FixupAnim(DemoCamAnim *anim);
void DemoCam_EvalAnim(DemoCamPose *out, f32 time);
DemoCam *DemoCam_Get(void);
void DemoCam_Reset(void);
void DemoCam_Init(void);
void DemoCam_Term(void);
void DemoCam_SetAnim(DemoCamAnim *anim);
s32 DemoCam_Update(void);
void DemoCam_SetBase(Mtx44 *base);
f32 DemoCam_GetLength(void);
f32 DemoCam_GetTime(void);
void DemoCam_SetTime(f32 time);
s32 DemoCam_IsActive(void);
s32 DemoCam_IsInUse(void);
void DemoCam_Start(void);
void DemoCam_StartAuto(void);
void DemoCam_StartAutoOnce(void);
void DemoCam_Stop(void);
void DemoCam_SetObj(void *obj);
void DemoCam_SetChr(void *chr);
void DemoCam_AddShake(f32 time);
f32 DemoCam_GetShakeTime(void);
void DemoCam_SetFixedPose(Vec4 *pos, Vec4 *rot);
void DemoCam_GetFixedPose(Vec4 *pos, Vec4 *rot);
void DemoCam_SetScaleHeight(s32 on);
void DemoCam_ClearFixed(void);
s32 DemoCam_IsFixed(void);
void DemoCam_PlayObjAnim(s32 objId, s32 idx);
void DemoCam_PlayCharAnim0(s32 objId);
void DemoCam_PlayCharAnim1(s32 objId);
void DemoCam_PlayCharAnim2(s32 objId);
s32 DemoCam_PlayStageAnim(s32 idx);
# 9 "include/battle/btl_char_cam_int.h" 2

extern f32 Port_atan2f(f32 y, f32 x);


extern void Vec4_Set(Vec4 *dst, f32 x, f32 y, f32 z, f32 w);
extern void Vec4_Copy(Vec4 *dst, Vec4 *src);
extern void Vec4_Add(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec4_Sub(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec4_Scale(Vec4 *dst, Vec4 *src, f32 scale);
extern f32 Vec3_Dot(Vec4 *a, Vec4 *b);
extern f32 Vec3_Length(Vec4 *v);
extern void Vec4_SetZeroW1(Vec4 *dst);
extern void Vec4_SetZero(Vec4 *dst);
extern void Vec4_Lerp(Vec4 *dst, Vec4 *a, Vec4 *b, f32 t);
extern void Vec4_RotateEuler(Vec4 *dst, Vec4 *angles, Vec4 *src);
extern void Vec3_Clamp(Vec4 *dst, Vec4 *src, f32 lo, f32 hi);
extern f32 Mathf_Sin(f32 a);
extern f32 Mathf_Cos(f32 a);
extern f32 Mathf_Tan(f32 a);
extern f32 Mathf_Asin(f32 a);
extern f32 Mathf_Atan(f32 a);
extern Vec4 D_002EC2A0[2];


extern f32 BtlUtil_WrapAngle(f32 a);
extern void BtlUtil_WrapAngles(Vec4 *dst, Vec4 *src);
extern f32 BtlUtil_LengthXZ(Vec4 *v);
extern f32 BtlUtil_ApproachF(f32 cur, f32 goal, f32 step);
extern f32 BtlUtil_ClampF(f32 v, f32 lo, f32 hi);
extern f32 BtlUtil_MinF(f32 a, f32 b);
extern f32 BtlUtil_MaxF(f32 a, f32 b);


extern ChrCamMgr * __ptr32 __uptr gBtlChars;
extern ChrCamChr *BtlChar_Get(s32 side);
extern s32 BtlChar_TestFlag(ChrCamChr *chr, s32 flag);
extern void BtlChar_SetFlag(ChrCamChr *chr, s32 flag);
extern s32 BtlChar_TestPrevFlag(ChrCamChr *chr, s32 flag);
extern s32 BtlChar_IsFlagRaised(ChrCamChr *chr, s32 flag);
extern ChrCamBody *BtlChar_GetPos(ChrCamChr *chr);
extern void *BtlChar_GetObj(ChrCamChr *chr);
extern s32 BtlAnim_GetId(ChrCamChr *chr);
extern s32 BtlChars_IsTimeStopped(void);
extern void BtlOpp_GetTargetPos(ChrCamChr *chr, Vec4 *out);
extern void BtlOpp_GetTargetRot(ChrCamChr *chr, Vec4 *out);
extern f32 BtlOpp_GetDistance(ChrCamChr *chr);
extern f32 BtlOpp_GetYaw(ChrCamChr *chr);
extern f32 BtlOpp_GetHalfHeightDiff(ChrCamChr *chr);
extern f32 BtlOpp_GetHeight(ChrCamChr *chr);
extern s32 BtlOpp_GetObjId(ChrCamChr *chr);
extern void *BtlOpp_GetObj(ChrCamChr *chr);
extern void BtlOpp_GetNodePos(ChrCamChr *chr, s32 node, Vec4 *out);


extern s32 BtlInput_IsPressed(ChrCamChr *chr, u32 mask);
extern s32 BtlInput_IsHeld(ChrCamChr *chr, u32 mask);
extern f32 BtlInput_GetStickX(ChrCamChr *chr);
extern s32 BtlInput_TestAction(ChrCamChr *chr, s32 action, s32 arg);


extern f32 BtlCharApi_GetHeight(s32 objId);
extern f32 BtlCharApi_GetBodyUnk1000(s32 objId);
extern void BtlCharApi_GetNodePos(s32 objId, s32 node, Vec4 *out);
extern f32 BtlStage_GetRadius(void);
extern f32 BtlStage_GetBottom(void);
extern s32 Battle_IsSplitScreen(void);
# 3 "/src/src/battle/btl_char_cam_modes.c" 2

extern s32 BtlChar_GetCount(void);






void ChrCam_CalcFixed(ChrCamChr *chr, Vec4 *eye, Vec4 *rot, Vec4 *target) {
    ChrCam * __ptr32 __uptr cam = &chr->cam;
    Vec4 pos;
    Vec4 opp;
    Vec4 toOpp;
    Vec4 dir;
    Vec4 ofs;
    Vec4 out;
    Vec4 ang;
    Vec4 ang2;
    f32 scale;
    f32 len;
    f32 a;
    f32 b;
    f32 horiz;
    f32 yaw;
    f32 camYaw;
    f32 sign;
    f32 s;
    f32 c;
    f32 t;
    f32 y;
    f32 maxPitch;
    f32 pitch;
    f32 k;
    f32 base;

    scale = BtlCharApi_GetHeight(chr->objId);
    ({ __auto_type __r2l1 = (&BtlChar_GetPos(chr)->pos); __auto_type __r2l2 = (&pos); Vec4_Copy(__r2l2, __r2l1); });
    BtlOpp_GetTargetPos(chr, &opp);
    Vec4_Sub(&toOpp, &opp, &pos);
    toOpp.y += BtlOpp_GetHalfHeightDiff(chr);
    len = Vec3_Length(&toOpp);
    if (len < 0xa3d70ap-30f) {
        Vec4_Set(&dir, 0x0p0f, 0x0p0f, 0x800000p-23f, 0x0p0f);
    } else {
        Vec4_Scale(&dir, &toOpp, 0x800000p-23f / len);
    }
    y = -(scale * 0xb33333p-24f);
    maxPitch = 0x8cbe4bp-23f;
    k = 0xccccccp-25f;
    base = (-0xccccccp-27f);
    Vec4_Set(target, 0x0p0f, y, 0x0p0f, 0x800000p-23f);
    ofs.x = 0x0p0f;
    ofs.y = -BtlCharApi_GetHeight(chr->objId) * k - 0xa00000p-20f;
    ofs.z = (-0x8c0000p-18f);
    Vec4_Sub(&ofs, &ofs, target);
    yaw = cam->yaw;
    camYaw = yaw;
    if (0x800000p-23f < dir.y) {
        dir.y = 0x800000p-23f;
    }
    if (dir.y < (-0x800000p-23f)) {
        dir.y = (-0x800000p-23f);
    }
    a = -Mathf_Asin(dir.y) / maxPitch;
    if (0x800000p-23f < a) {
        a = 0x800000p-23f;
    }
    if (a < (-0x800000p-23f)) {
        a = (-0x800000p-23f);
    }
    b = a;
    if (b < 0x0p0f) {
        b = 0x0p0f;
    }
    b = b * 0x800000p-22f - 0x800000p-23f;
    a = -a * __builtin_fabsf(a) + a * 0x800000p-22f;
    b = -b * __builtin_fabsf(b) + b * 0x800000p-22f;
    pitch = a * maxPitch * k;
    b = b * 0x800000p-24f + 0x800000p-24f;
    Vec4_Set(&ang, pitch, 0x0p0f, 0x0p0f, 0x0p0f);
    ofs.w = 0x0p0f;
    Vec4_RotateEuler(&ofs, &ang, &ofs);
    Vec4_Scale(&ofs, &ofs, 0x800000p-23f - b * 0x999999p-25f);
    base = pitch - b * base + base;
    horiz = BtlUtil_LengthXZ(&toOpp);
    sign = 0x800000p-23f;
    if (cam->side < 0x0p0f) {
        sign = (-0x800000p-23f);
    }
    Vec4_Set(&ang2, 0x0p0f, sign * 0xa0d97ap-23f, 0x0p0f, 0x0p0f);
    ofs.w = 0x0p0f;
    Vec4_RotateEuler(&ofs, &ang2, &ofs);
    t = Port_atan2f(-ofs.x, horiz * 0x800000p-24f - ofs.z);
    cam->yawOfs = t;
    yaw = BtlUtil_WrapAngle(yaw - t);
    target->x += pos.x;
    target->y += pos.y;
    target->z += pos.z;
    target->w = 0x800000p-23f;
    s = Mathf_Sin(camYaw);
    c = Mathf_Cos(camYaw);
    out.x = -c * ofs.x + s * ofs.z;
    out.y = ofs.y;
    out.z = s * ofs.x + c * ofs.z;
    out.w = 0x800000p-23f;
    eye->x = target->x + out.x;
    eye->y = target->y + out.y;
    eye->z = target->z + out.z;
    eye->w = 0x800000p-23f;
    rot->x = base;
    rot->y = yaw;
    rot->z = 0x0p0f;
    rot->w = 0x0p0f;
    eye->y += ChrCam_GetBob(chr);
}


void ChrCam_CalcLockOn(ChrCamChr *chr, Vec4 *eye, Vec4 *rot, Vec4 *target) {
    ChrCam * __ptr32 __uptr cam = &chr->cam;
    Vec4 pos;
    Vec4 opp;
    Vec4 toOpp;
    Vec4 dir;
    Vec4 ofs;
    Vec4 out;
    Vec4 ang;
    Vec4 ang2;
    f32 scale;
    f32 len;
    f32 a;
    f32 b;
    f32 u;
    f32 horiz;
    f32 ofsLen;
    f32 yaw;
    f32 camYaw;
    f32 s;
    f32 c;
    f32 maxPitch;
    f32 pitch;
    f32 base;
    f32 floorY;
    f32 limit;
    f32 width;
    f32 fov;
    f32 half;
    f32 tn;
    f32 spread;
    f32 side;
    f32 turn;
    f32 d;
    f32 m;

    scale = BtlCharApi_GetHeight(chr->objId);
    ({ __auto_type __r2l3 = (&BtlChar_GetPos(chr)->pos); __auto_type __r2l4 = (&pos); Vec4_Copy(__r2l4, __r2l3); });
    floorY = BtlStage_GetBottom() + scale * 0x800000p-24f;
    extern int Port_PitAnchor(void*);
    if (floorY < pos.y && !Port_PitAnchor(&pos)) {
        pos.y = floorY;
    }
    BtlOpp_GetTargetPos(chr, &opp);
    Vec4_Sub(&toOpp, &opp, &pos);
    toOpp.y += BtlOpp_GetHalfHeightDiff(chr);
    len = Vec3_Length(&toOpp);
    if (len < 0xa3d70ap-30f) {
        Vec4_Set(&dir, 0x0p0f, 0x0p0f, 0x800000p-23f, 0x0p0f);
    } else {
        Vec4_Scale(&dir, &toOpp, 0x800000p-23f / len);
    }
    Vec4_Set(target, 0x0p0f, -(scale * 0xb33333p-24f), 0x0p0f, 0x800000p-23f);
    base = ChrCam_GetOffset(chr, &ofs, cam->distMode);
    Vec4_Sub(&ofs, &ofs, target);
    yaw = cam->yaw;
    camYaw = yaw;
    if (len < 0x0p0f) {
        u = 0x0p0f;
    } else if (len < 0xc80000p-17f) {
        u = (len - 0x0p0f) / 0xc80000p-17f;
    } else {
        u = 0x800000p-23f;
    }
    u = u * 0x800000p-22f - 0x800000p-23f;
    u = -u * __builtin_fabsf(u) + u * 0x800000p-22f;
    u = u * 0x800000p-24f + 0x800000p-24f;
    u = u * 0xccccccp-26f + 0xccccccp-24f;
    Vec4_Scale(&ofs, &ofs, u);
    Vec4_Scale(target, target, 0x800000p-23f - (0x800000p-23f - u) * 0x800000p-24f);
    maxPitch = 0x8cbe4bp-23f;
    if (BtlChar_TestFlag(chr, 0xD6)) {
        maxPitch = 0xc70d21p-22f;
    }
    if (0x800000p-23f < dir.y) {
        dir.y = 0x800000p-23f;
    }
    if (dir.y < (-0x800000p-23f)) {
        dir.y = (-0x800000p-23f);
    }
    a = -Mathf_Asin(dir.y) / maxPitch;
    if (0x800000p-23f < a) {
        a = 0x800000p-23f;
    }
    if (a < (-0x800000p-23f)) {
        a = (-0x800000p-23f);
    }
    b = a;
    if (b < 0x0p0f) {
        b = 0x0p0f;
    }
    b = b * 0x800000p-22f - 0x800000p-23f;
    a = -a * __builtin_fabsf(a) + a * 0x800000p-22f;
    b = -b * __builtin_fabsf(b) + b * 0x800000p-22f;
    pitch = maxPitch * a * 0xccccccp-25f;
    b = b * 0x800000p-24f + 0x800000p-24f;
    Vec4_Set(&ang, pitch, 0x0p0f, 0x0p0f, 0x0p0f);
    ofs.w = 0x0p0f;
    Vec4_RotateEuler(&ofs, &ang, &ofs);
    Vec4_Scale(&ofs, &ofs, 0x800000p-23f - b * 0x999999p-25f);
    base = base + (pitch - base * b);
    limit = ChrCam_GetSideLimit(chr);
    horiz = BtlUtil_LengthXZ(&toOpp);
    ofsLen = BtlUtil_LengthXZ(&ofs);
    width = Battle_IsSplitScreen() ? 0x800000p-15f : 0x800000p-14f;
    fov = Mathf_Atan(width * 0x800000p-24f / 0xd88000p-15f) * 0x800000p-22f;
    half = fov * 0xb33333p-24f;
    tn = Mathf_Tan(half);
    if (0xa3d70ap-30f < horiz) {
        spread = Mathf_Atan(tn * (ofsLen / horiz));
    } else {
        spread = 0xc90fdap-23f;
        if (!(0x0p0f < tn * ofsLen * horiz)) {
            spread = (-0xc90fdap-23f);
        }
    }
    d = limit - fov;
    side = cam->side / limit;
    m = spread * d;
    m = m / limit;
    turn = half + m;
    Vec4_Set(&ang2, 0x0p0f, turn * side, 0x0p0f, 0x0p0f);
    ofs.w = 0x0p0f;
    Vec4_RotateEuler(&ofs, &ang2, &ofs);
    turn = turn + spread * (limit / 0xc90fdap-23f);
    turn = turn * 0x800000p-24f;
    turn = turn * side;
    cam->yawOfs = turn;
    yaw = BtlUtil_WrapAngle(yaw - turn);
    target->x += pos.x;
    target->y += pos.y;
    target->z += pos.z;
    target->w = 0x800000p-23f;
    s = Mathf_Sin(camYaw);
    c = Mathf_Cos(camYaw);
    out.x = -c * ofs.x + s * ofs.z;
    out.y = ofs.y;
    out.z = s * ofs.x + c * ofs.z;
    out.w = 0x800000p-23f;
    eye->x = target->x + out.x;
    eye->y = target->y + out.y;
    eye->z = target->z + out.z;
    eye->w = 0x800000p-23f;
    rot->x = base;
    rot->y = yaw;
    rot->z = 0x0p0f;
    rot->w = 0x0p0f;
    eye->y += ChrCam_GetBob(chr);

    {extern float Port_GiantCameraScale(const void*);f32 f=Port_GiantCameraScale(BtlChar_GetObj(chr));
     eye->x=target->x+(eye->x-target->x)*f;eye->y=target->y+(eye->y-target->y)*f;eye->z=target->z+(eye->z-target->z)*f;}

}


void ChrCam_CalcFree(ChrCamChr *chr, Vec4 *eye, Vec4 *rot, Vec4 *target) {
    ChrCam * __ptr32 __uptr cam = &chr->cam;
    Vec4 pos;
    Vec4 ofs;
    Vec4 look;
    f32 one;
    f32 scale;
    f32 pitch;
    f32 yaw;
    f32 s;
    f32 c;
    ChrCamBody * __ptr32 __uptr body;

    body = BtlChar_GetPos(chr);
    one = 0x800000p-23f;
    scale = BtlCharApi_GetHeight(chr->objId);
    Vec4_Copy(&pos, &body->pos);
    scale *= 0xb33333p-24f;
    look.w = one;
    look.x = 0x0p0f;
    look.z = 0x0p0f;
    look.y = -scale;
    pitch = ChrCam_GetOffset(chr, &ofs, cam->distMode);
    yaw = cam->yaw;
    s = Mathf_Sin(yaw);
    eye->x = pos.x + s * (ofs.z - look.z) + look.z;
    eye->y = pos.y + (ofs.y - look.y) + look.y;
    c = Mathf_Cos(yaw);
    eye->w = one;
    eye->z = pos.z + c * (ofs.z - look.z) + look.z;
    target->x = look.x + pos.x;
    target->y = look.y + pos.y;
    target->z = look.z + pos.z;
    target->w = one;
    rot->x = pitch;
    rot->y = yaw;
    rot->z = 0x0p0f;
    rot->w = 0x0p0f;
    eye->y += ChrCam_GetBob(chr);

    {extern float Port_GiantCameraScale(const void*);f32 f=Port_GiantCameraScale(BtlChar_GetObj(chr));
     eye->x=target->x+(eye->x-target->x)*f;eye->y=target->y+(eye->y-target->y)*f;eye->z=target->z+(eye->z-target->z)*f;}

}


void ChrCam_KeepBehindHead(ChrCamChr *chr, Vec4 *eye, Vec4 *rot) {
    Vec4 plane;
    Vec4 node;
    Vec4 dir;
    Vec4 push;
    f32 one;
    f32 margin;
    f32 d;

    one = 0x800000p-23f;
    BtlCharApi_GetNodePos(chr->objId, 0x30, &node);
    margin = BtlCharApi_GetHeight(chr->objId) * 0x999999p-26f;
    dir.x = Mathf_Sin(rot->y);
    dir.y = 0x0p0f;
    dir.z = Mathf_Cos(rot->y);
    plane.x = dir.x;
    plane.y = dir.y;
    plane.z = dir.z;
    dir.w = 0x0p0f;
    plane.w = -Vec3_Dot(&dir, &node);
    plane.w = plane.w + margin * (Mathf_Cos(rot->x) + one) + 0xa00000p-20f;
    d = Vec3_Dot(&plane, eye) + plane.w;
    if (0x0p0f < d) {
        Vec4_Scale(&push, &plane, d);
        Vec4_Sub(eye, eye, &push);
        eye->w = one;
    }
}


void ChrCam_UpdateLockOnYaw(ChrCamChr *chr) {
    ChrCam * __ptr32 __uptr cam;
    f32 step;
    f32 limit;
    f32 d;

    step = BtlOpp_GetYaw(chr);
    cam = &chr->cam;
    step = BtlUtil_WrapAngle(step - cam->yaw);
    if (!BtlChar_TestFlag(chr, 0xCD)) {
        step *= 0x800000p-25f;
    }
    cam->yaw = BtlUtil_WrapAngle(cam->yaw + step);
    cam->yawStep = step;
    if (BtlChar_TestFlag(chr, 0xD2)) {
        return;
    }
    limit = ChrCam_GetSideLimit(chr);
    if (BtlChar_IsFlagRaised(chr, 5)) {
        goto keep;
    }


    if (BtlChar_GetCount() < 3 && BtlInput_IsHeld(chr, 0x100)) {
        cam->side = -limit;
    } else if (BtlChar_GetCount() < 3 && BtlInput_IsHeld(chr, 0x400)) {





        cam->side = limit;
    } else if (BtlChar_TestFlag(chr, 0xD5)) {
    keep:
        if (0x0p0f < cam->side) {
            cam->side = limit;
        } else {
            cam->side = -limit;
        }
    } else {
        d = cam->yawStep;
        if (0xc90fdap-23f < d) {
            d -= 0xc90fdap-22f;
        }
        if (d < (-0xc90fdap-23f)) {
            d += 0xc90fdap-22f;
        }
        cam->side += d;
        if (cam->side < -limit) {
            cam->side = -limit;
        }
        if (limit < cam->side) {
            cam->side = limit;
        }
    }
}


void ChrCam_UpdateFreeYaw(ChrCamChr *chr) {
    ChrCam * __ptr32 __uptr cam = &chr->cam;
    f32 d;

    if (BtlChar_TestFlag(chr, 0xC9)) {
        cam->yaw = BtlUtil_WrapAngle(cam->yaw + BtlInput_GetStickX(chr) * 0x888888p-28f);
        if (BtlInput_TestAction(chr, 0x61, 1)) {
            cam->yaw -= 0xd6774ep-28f;
        }
        if (BtlInput_TestAction(chr, 0x62, 1)) {
            cam->yaw += 0xd6774ep-28f;
        }
    } else if (BtlChar_TestFlag(chr, 0xCA)) {
        d = BtlUtil_WrapAngle(BtlChar_GetPos(chr)->yaw - cam->yaw);
        cam->yaw = BtlUtil_WrapAngle(({ __auto_type __r2l15 = (({ __auto_type __r2l5 = (0x888888p-28f); __auto_type __r2l6 = (Mathf_Sin(__builtin_fabsf(d)) * 0xccccccp-28f); BtlUtil_MinF(__r2l6, __r2l5); })); __auto_type __r2l16 = (cam->yaw + d); __auto_type __r2l17 = (cam->yaw); BtlUtil_ApproachF(__r2l17, __r2l16, __r2l15); }));
    }
}


void ChrCam_TurnToOpponent(ChrCamChr *chr, Vec4 *rot) {
    Vec4 camPos;
    Vec4 pos;
    Vec4 opp;
    Vec4 d;
    ChrCam * __ptr32 __uptr cam;
    f32 t;
    f32 yaw;
    f32 dist;


    Vec4_Copy(&camPos, &chr->cam.pos);
    cam = &chr->cam;

    ({ __auto_type __r2l7 = (&BtlChar_GetPos(chr)->pos); __auto_type __r2l8 = (&pos); Vec4_Copy(__r2l8, __r2l7); });
    BtlOpp_GetTargetPos(chr, &opp);
    Vec4_Sub(&d, &opp, &camPos);
    yaw = Port_atan2f(d.x, d.z);
    dist = BtlOpp_GetDistance(chr);
    if (dist < 0xc80000p-18f) {
        t = 0x800000p-23f;
    } else if (dist < 0xfa0000p-14f) {
        t = 0x800000p-23f - (dist - 0xc80000p-18f) / 0xed8000p-14f;
    } else {
        t = 0x0p0f;
    }
    t = t * 0x800000p-22f - 0x800000p-23f;
    t = -t * __builtin_fabsf(t) + t * 0x800000p-22f;
    t = t * 0x800000p-24f + 0x800000p-24f;
    t *= 0x800000p-23f - cam->hitFrac;
    if (0x0p0f < t) {
        rot->y = BtlUtil_WrapAngle(rot->y + BtlUtil_WrapAngle(yaw - rot->y) * t);
    }
}


void ChrCam_UpdateInput(ChrCamChr *chr) {
    Vec4 * __ptr32 __uptr dst = &chr->cam.unk40;

    if (BtlInput_IsPressed(chr, 0x800000)) {
        chr->cam.distMode++;
        chr->cam.distMode %= 3;
    }
    if (BtlChar_TestFlag(chr, 5)) {
        ChrCam_UpdateLockOnYaw(chr);
    } else {
        ChrCam_UpdateFreeYaw(chr);
    }
    BtlAnim_GetId(chr);
    ({ __auto_type __r2l9 = (*(Vec4 * __ptr32 __uptr * __ptr32 __uptr )((u8 * __ptr32 __uptr )BtlChar_GetObj(chr) + 0xFA0)); __auto_type __r2l10 = (dst); Vec4_Copy(__r2l10, __r2l9); });
}


void ChrCam_Update(ChrCamChr *chr) {
    ChrCam * __ptr32 __uptr cam = &chr->cam;
    Vec4 eye;
    Vec4 rot;
    Vec4 target;
    Vec4 shakePos;
    Vec4 shakeRot;
    Vec4 d;
    s32 keepBehind = 0, fixedFollow = 0;
    s32 turn = 0;
    s32 smooth;
    f32 limit;
    f32 len;
    f32 rate;

    if (BtlChar_TestFlag(chr, 0xCC)) {
        Vec4_Copy(&eye, &chr->cam.pos);
        Vec4_Copy(&rot, &chr->cam.rot);
        Vec4_Copy(&target, &chr->cam.target);
        if (BtlChar_TestPrevFlag(chr, 0xD3)) {
            BtlChar_SetFlag(chr, 0xD3);
            goto shake;
        }
    } else if (ChrCam_IsCutActive(chr)) {
        ChrCam_CalcCut(chr, &eye, &rot, &target);
        goto shake;
    } else if (BtlChar_TestFlag(chr, 0xDC) || BtlChar_TestFlag(chr, 0xB8)) {
        ChrCam_CalcFixed(chr, &eye, &rot, &target);
        fixedFollow = 1;
        turn = 1;
    } else if (BtlChar_TestFlag(chr, 5)) {
        ChrCam_CalcLockOn(chr, &eye, &rot, &target);
        keepBehind = 1;
        turn = 1;
    } else {
        ChrCam_CalcFree(chr, &eye, &rot, &target);
        keepBehind = 1;
    }
shake:
    CamShake_Calc(&cam->shake, &shakePos, &shakeRot);
    Vec4_Add(&eye, &eye, &shakePos);
    CamShake_Tick(&cam->shake);
    limit = BtlStage_GetRadius();
    len = BtlUtil_LengthXZ(&eye);
    if (limit < len) {
        f32 k = limit / len;
        eye.x *= k;
        eye.z *= k;
    }
    len = BtlUtil_LengthXZ(&target);
    if (limit < len) {
        f32 k = limit / len;
        target.x *= k;
        target.z *= k;
    }
    smooth = BtlChar_TestFlag(chr, 0xCD) == 0;
    if (BtlChar_TestPrevFlag(chr, 0xCE)) {
        smooth = 0;
    }
    /* Only discard stale interpolation on the ordinary survivor chase camera.
       Use the requested offset as the scale, including giant and far camera modes.
       The native stage collision test still runs below. */
    extern int LocalTourWatch(int);
    if(keepBehind && LocalTourWatch(chr->side)){
        Vec4 delta;
        Vec4 *anchor=&BtlChar_GetPos(chr)->pos;
        Vec4_Sub(&delta,&eye,anchor);
        float desired=Vec3_Length(&delta);
        Vec4_Sub(&delta,&cam->eye,anchor);
        float old=Vec3_Length(&delta);
        int reset=smooth && desired>1.f && old>desired*2.f+10.f;
        if(reset)smooth=0;
        static int trace=-1,ticks[16];
        extern char *getenv(const char*);
        extern void Port_Dbg3(const char*,int,int,int,int);
        if(trace<0)trace=getenv("BT3_HEAPCHK")!=0;
        if(trace && (unsigned)chr->side<16 && (reset || !(ticks[chr->side]++%30)))
            Port_Dbg3("KO follow actor old desired reset",chr->side,(int)old,(int)desired,reset);
    }
    /* On the low side of a deep impact, make room for both fighters.
       Feed the offset to normal smoothing and the native collision test. */
    if(turn){
        extern int Port_PitAnchor(void*);
        Vec4 feet=BtlChar_GetPos(chr)->pos;
        if(Port_PitAnchor(&feet)){
            Vec4 opponent;
            BtlOpp_GetTargetPos(chr,&opponent);
            float height=BtlCharApi_GetHeight(chr->objId);
            float gap=feet.y-opponent.y;
            if(height>0.f && gap>height*.5f){
                float k=(gap/height-.5f)*.32f;
                if(k>.68f)k=.68f;
                Vec4 trial=eye;
                trial.x+=(eye.x-target.x)*k;
                trial.z+=(eye.z-target.z)*k;
                if(BtlUtil_LengthXZ(&trial)<limit)eye=trial;
            }
        }
    }
    rate = ChrCam_GetRate(chr, &eye, &target);
    if (smooth) {
        Vec4_Lerp(&cam->eye, &eye, &cam->eye, rate);
    } else {
        Vec4_Copy(&cam->eye, &eye);
        cam->rate = ChrCam_CalcRate(chr, &eye, &target);
    }
    Vec4_Copy(&cam->target, &target);
    if (keepBehind) {
        ChrCam_KeepBehindHead(chr, &cam->eye, &rot);
    }
    Vec4 safeEye=cam->eye;
    if(keepBehind || fixedFollow){
        extern void Port_PitEye(void*);
        float view[7]={safeEye.x,safeEye.y,safeEye.z,target.x,target.y,target.z,0.f};
        Port_PitEye(view);
        safeEye.y=view[1];rot.x+=view[6]*(turn?.53f:1.f);
    }
    cam->hit = BtlCam_TraceStage(&cam->pos, &safeEye, &cam->target, &cam->hitFrac, &cam->hitObj);
    if (cam->hit && turn) {
        ChrCam_TurnToOpponent(chr, &rot);
    }
    if (smooth) {
        Vec4_Sub(&d, &rot, &cam->rot);
        BtlUtil_WrapAngles(&d, &d);
        Vec4_Scale(&d, &d, rate);
        Vec4_Add(&cam->rot, &cam->rot, &d);
        BtlUtil_WrapAngles(&cam->rot, &cam->rot);
    } else {
        Vec4_Copy(&cam->rot, &rot);
    }
    Vec4_Add(&cam->rot, &cam->rot, &shakeRot);
    BtlUtil_WrapAngles(&cam->rot, &cam->rot);
    cam->eye.w = 0x800000p-23f;
    cam->rot.w = 0x0p0f;
    cam->pos.w = 0x800000p-23f;
    if(keepBehind || fixedFollow){
        extern void CameraClearWall(Vec4*,Vec4*,Vec4*,int);
        CameraClearWall(&cam->pos,&cam->target,&cam->rot,chr->side);
        /* A restored co-op partner can stand inside the chase lens after a
           melee step. Pull the rendered eye along the already cleared ray.
           Leave the chase state, aim and fighter positions alone. */
        {
            extern int Port_TargetHuman(int),Port_Team(int),Port_FusionConsumedActor(int);
            extern int Port_CoopActive(void),Port_NetActive(void),BattleReplay_IsActive(void),BtlSeq_GetState(void);
            int count=BtlChar_GetCount(),who=chr->side;
            if(count>=3 && who>=0 && who<count && Port_CoopActive() &&
               !Port_NetActive() && !BattleReplay_IsActive() && BtlSeq_GetState()==3 && Port_TargetHuman(who)){
                int j;
                for(j=0;j<count;j++){
                    if(j==who || Port_Team(j)!=Port_Team(who) || !Port_TargetHuman(j) || Port_FusionConsumedActor(j))continue;
                    ChrCamChr *ally=BtlChar_Get(j);
                    if(!ally || ally->objId<0)continue;
                    Vec4 *feet=&BtlChar_GetPos(ally)->pos;
                    float x=cam->pos.x-feet->x,z=cam->pos.z-feet->z,h=feet->y-cam->pos.y;
                    float height=BtlCharApi_GetHeight(ally->objId);
                    if(!(height>0.f && h>=0.f && h<1.3f*height))continue;
                    float radius=.46f*height;
                    if(x*x+z*z>=radius*radius)continue;
                    float dx=cam->target.x-cam->pos.x,dz=cam->target.z-cam->pos.z;
                    float r=Port_sqrtf(dx*dx+dz*dz);
                    if(!(r>1.f))continue;
                    float dot=(dx*x+dz*z)/r;
                    float step=Port_sqrtf(dot*dot+radius*radius-x*x-z*z)-dot;
                    if(!(step>0.f && step<.55f*r))continue;
                    float k=step/r;
                    cam->pos.x+=k*dx;
                    cam->pos.z+=k*dz;
                    cam->pos.y+=k*(cam->target.y-cam->pos.y);
                }
            }
        }

    }
    cam->target.w = 0x800000p-23f;
}


f32 ChrCam_GetSideLimit(ChrCamChr *chr) {
    f32 a;

    a = Mathf_Atan(BtlCharApi_GetBodyUnk1000(chr->objId));
    if (a < 0xc90fdap-24f) {
        a = 0xc90fdap-24f;
    }
    return a;
}


void ChrCam_AddShake(ChrCamChr *chr, f32 strength, f32 time) {
    if (chr->cam.unk98 != 0) {
        CamShake_Add(&chr->cam.shake, strength, time);
    }
}


void ChrCam_UpdateDemo(ChrCamChr *chr) {
    if (BtlChar_TestFlag(chr, 0xDA)) {
        DemoCam_Stop();
    }
    if (BtlChar_TestFlag(chr, 0xD7)) {
        DemoCam_PlayCharAnim0(chr->side);
    }
    if (BtlChar_TestFlag(chr, 0xD8)) {
        DemoCam_PlayCharAnim1(chr->side);
    }
    if (BtlChar_TestFlag(chr, 0xD9)) {
        DemoCam_PlayCharAnim2(chr->side);
    }
}


void ChrCam_SetCut(ChrCamChr *chr, Vec4 *vecA, Vec4 *vecADelta, Vec4 *vecB, Vec4 *vecBDelta, Vec4 *vecC,
                   Vec4 *vecCDelta, s32 unk88, f32 valA, f32 valADelta, f32 valB, f32 valBDelta, f32 valC,
                   f32 valCDelta, s32 unk8C, s32 unk90, s32 unk94, s32 time, s32 flags) {
    ChrCamCut * __ptr32 __uptr cut = &chr->cut;

    Vec4_Copy(&chr->cut.vecA, vecA);
    Vec4_Copy(&chr->cut.vecADelta, vecADelta);
    Vec4_Copy(&chr->cut.vecB, vecB);
    Vec4_Copy(&chr->cut.vecBDelta, vecBDelta);
    Vec4_Copy(&chr->cut.vecC, vecC);
    Vec4_Copy(&chr->cut.vecCDelta, vecCDelta);
    cut->unk88 = unk88;
    cut->unk8C = unk8C;
    cut->unk90 = unk90;
    cut->unk94 = unk94;
    cut->valA = valA;
    cut->valADelta = valADelta;
    cut->valB = valB;
    cut->valBDelta = valBDelta;
    cut->valC = valC;
    cut->valCDelta = valCDelta;
    cut->timer = time;
    cut->total = time;
    cut->flags = flags;
    if (flags & 0x001) {
        BtlChar_SetFlag(chr, 0xCD);
    }
    if (flags & 0x008) {
        BtlChar_SetFlag(chr, 0xD1);
    }
}


void ChrCam_BlendToCut(ChrCamChr *chr, Vec4 *vecADelta, Vec4 *vecBDelta, Vec4 *vecCDelta, s32 unk8C, s32 unk94,
                       f32 valADelta, f32 valBDelta, f32 valCDelta, s32 time, s32 flags) {
    Vec4 vecA;
    Vec4 vecB;
    Vec4 vecC;
    Vec4 dir;
    f32 valA;
    f32 valB;
    f32 valC;
    f32 pitch;
    ChrCamCut * __ptr32 __uptr cut = &chr->cut;
    ChrCam * __ptr32 __uptr cam;
    Vec4 * __ptr32 __uptr pb;
    Vec4 * __ptr32 __uptr pc;
    s32 unk88;
    s32 unk90;
    f32 t = 0x0p0f;

    if (cut->timer > 0 || (cut->flags & 0x080)) {
        if (cut->total > 0) {
            t = 0x800000p-23f - (f32)cut->timer / (f32)cut->total;
        }
        Vec4_Scale(&vecA, &chr->cut.vecADelta, t);
        Vec4_Add(&vecA, &chr->cut.vecA, &vecA);
        pb = &vecB;
        Vec4_Scale(pb, &chr->cut.vecBDelta, t);
        Vec4_Add(pb, &chr->cut.vecB, pb);
        pc = &vecC;
        Vec4_Scale(pc, &chr->cut.vecCDelta, t);
        Vec4_Add(pc, &chr->cut.vecC, pc);
        unk88 = cut->unk88;
        valA = cut->valA + cut->valADelta * t;
        valB = cut->valB + cut->valBDelta * t;
        unk90 = cut->unk90;
        valC = cut->valC + cut->valCDelta * t;
    } else {
        cam = &chr->cam;
        unk90 = -1;
        unk88 = -1;
        pb = &vecB;
        valB = cam->rot.x;
        valA = cam->rot.y;
        Vec4_Copy(pb, &chr->cam.target);
        pitch = -valB;
        Vec4_Sub(&dir, &chr->cam.target, &cam->eye);
        valC = Vec3_Length(&dir);
        dir.x = Mathf_Cos(pitch) * Mathf_Sin(valA);
        dir.y = Mathf_Sin(pitch);
        dir.z = Mathf_Cos(pitch) * Mathf_Cos(valA);
        Vec4_Scale(&dir, &dir, valC);
        Vec4_Add(&vecA, &cam->eye, &dir);
        pc = &vecC;
        Vec4_Copy(pc, &vecA);
    }
    flags &= ~9;
    ChrCam_SetCut(chr, &vecA, vecADelta, pb, vecBDelta, pc, vecCDelta, unk88, valA, valADelta, valB, valBDelta,
                  valC, valCDelta, unk8C, unk90, unk94, time, flags);
}


void ChrCam_RequestCut(ChrCamChr *chr, s32 table, s32 index) {
    chr->cut.unk0 = table;
    chr->cut.unk4 = index;
    BtlChar_SetFlag(chr, 0xDB);
}


void ChrCam_StartCut(ChrCamChr *chr) {
    Vec4 vecA;
    Vec4 vecADelta;
    Vec4 vecB;
    Vec4 vecC;
    Vec4 vecCDelta;
    Vec4 oppRot;
    Vec4 tmpA;
    Vec4 own;
    Vec4 opp;
    Vec4 mid;
    f32 scales[2];
    Vec4 tmpB;
    Vec4 own2;
    Vec4 opp2;
    Vec4 mid2;
    ChrCamCutDef * __ptr32 __uptr def = 0;
    s32 unk88;
    u8 * __ptr32 __uptr obj;
    u16 flags;
    s32 unk8C;
    s32 unk90;
    s32 unk94;
    f32 yaw;
    f32 scale;
    f32 pi;
    f32 half;
    f32 valA;
    f32 valADelta;
    f32 valB;
    f32 valBDelta;
    f32 valC;
    f32 valCDelta;
    s32 time;
    s32 cutFlags;

    obj = BtlChar_GetObj(chr);
    if (!BtlChar_TestFlag(chr, 0xDB)) {
        return;
    }
    switch (chr->cut.unk0) {
        case 0:
            def = &(*(ChrCamCutDef * __ptr32 __uptr * __ptr32 __uptr )(obj + 0x938))[chr->cut.unk4];
            break;
        case 1:
            def = &gBtlChars->cutDefs[chr->cut.unk4];
            break;
    }
    if (def == 0) {
        return;
    }
    flags = def->flags;
    if (flags & 0x0002) {
        BtlOpp_GetTargetRot(chr, &oppRot);
        yaw = oppRot.y;
        scale = BtlOpp_GetHeight(chr);
        if (flags & 0x0001) {
            Vec4_SetZeroW1(&vecA);
            Vec4_SetZeroW1(&vecADelta);
            unk88 = def->nodeA | 0x40000000;
            unk8C = def->nodeA2 | 0x40000000;
        } else {
            unk88 = -1;
            BtlOpp_GetNodePos(chr, def->nodeA, &vecA);
            BtlOpp_GetNodePos(chr, def->nodeA2, &tmpA);
            Vec4_Sub(&vecADelta, &tmpA, &vecA);
            unk8C = -1;
        }
        ({ __auto_type __r2l11 = (*(Vec4 * __ptr32 __uptr * __ptr32 __uptr )((u8 * __ptr32 __uptr )BtlOpp_GetObj(chr) + 0xFA0)); __auto_type __r2l12 = (&vecB); Vec4_Copy(__r2l12, __r2l11); });
    } else if (flags & 0x0080) {
        yaw = BtlChar_GetPos(chr)->yaw;
        scales[0] = BtlCharApi_GetHeight(chr->objId);
        scales[1] = BtlOpp_GetHeight(chr);
        scale = (scales[1] < scales[0]) ? scales[0] : scales[1];
        unk88 = -1;
        BtlCharApi_GetNodePos(chr->objId, def->nodeA, &own);
        half = 0x800000p-24f;
        BtlOpp_GetNodePos(chr, def->nodeA, &opp);
        Vec4_Lerp(&vecA, &own, &opp, half);
        unk8C = -1;
        BtlCharApi_GetNodePos(chr->objId, def->nodeA2, &own);
        BtlOpp_GetNodePos(chr, def->nodeA2, &opp);
        Vec4_Lerp(&mid, &own, &opp, half);
        Vec4_Sub(&vecADelta, &mid, &vecA);
        Vec4_Copy(&vecB, &vecA);
        if (flags & 0x0001) {
            Vec4_SetZeroW1(&vecA);
            Vec4_SetZeroW1(&vecADelta);
            unk88 = def->nodeA | 0x20000000;
            unk8C = def->nodeA2 | 0x20000000;
        }
    } else {
        yaw = BtlChar_GetPos(chr)->yaw;
        scale = BtlCharApi_GetHeight(chr->objId);
        if (flags & 0x0001) {
            Vec4_SetZeroW1(&vecA);
            Vec4_SetZeroW1(&vecADelta);
            unk88 = def->nodeA;
            unk8C = def->nodeA2;
        } else {
            unk88 = -1;
            BtlCharApi_GetNodePos(chr->objId, def->nodeA, &vecA);
            unk8C = -1;
            BtlCharApi_GetNodePos(chr->objId, def->nodeA2, &tmpB);
            Vec4_Sub(&vecADelta, &tmpB, &vecA);
        }
        ({ __auto_type __r2l13 = (*(Vec4 * __ptr32 __uptr * __ptr32 __uptr )((u8 * __ptr32 __uptr )BtlChar_GetObj(chr) + 0xFA0)); __auto_type __r2l14 = (&vecB); Vec4_Copy(__r2l14, __r2l13); });
    }
    if (flags & 0x0008) {
        if (flags & 0x0004) {
            Vec4_SetZeroW1(&vecC);
            unk90 = def->nodeC | 0x40000000;
        } else {
            BtlOpp_GetNodePos(chr, def->nodeC, &vecC);
            unk90 = -1;
        }
    } else if (flags & 0x0100) {
        if (flags & 0x0004) {
            Vec4_SetZeroW1(&vecC);
            unk90 = def->nodeC | 0x20000000;
        } else {
            BtlCharApi_GetNodePos(chr->objId, 3, &own2);
            BtlOpp_GetNodePos(chr, 3, &opp2);
            unk90 = -1;
            Vec4_Lerp(&vecC, &own2, &opp2, 0x800000p-24f);
        }
    } else {
        if (flags & 0x0004) {
            Vec4_SetZeroW1(&vecC);
            unk90 = def->nodeC;
        } else {
            BtlCharApi_GetNodePos(chr->objId, def->nodeC, &vecC);
            unk90 = -1;
        }
    }
    if (flags & 0x0020) {
        if (flags & 0x0010) {
            Vec4_SetZeroW1(&vecCDelta);
            unk94 = def->nodeC2 | 0x40000000;
        } else {
            BtlOpp_GetNodePos(chr, def->nodeC2, &own2);
            Vec4_Sub(&vecCDelta, &own2, &vecC);
            unk94 = -1;
        }
    } else if (flags & 0x0200) {
        if (flags & 0x0010) {
            Vec4_SetZeroW1(&vecCDelta);
            unk94 = def->nodeC2 | 0x20000000;
        } else {
            BtlCharApi_GetNodePos(chr->objId, 3, &own2);
            BtlOpp_GetNodePos(chr, 3, &opp2);
            unk94 = -1;
            Vec4_Lerp(&mid2, &own2, &opp2, 0x800000p-24f);
            Vec4_Sub(&vecCDelta, &mid2, &vecC);
        }
    } else {
        if (flags & 0x0010) {
            Vec4_SetZeroW1(&vecCDelta);
            unk94 = def->nodeC2;
        } else {
            BtlCharApi_GetNodePos(chr->objId, def->nodeC2, &own2);
            unk94 = -1;
            Vec4_Sub(&vecCDelta, &own2, &vecC);
        }
    }
    if (flags & 0x0400) {
        scale = BtlUtil_MaxF(scale, 0xf00000p-20f);
    }
    pi = 0xc90fdap-22f;
    valA = BtlUtil_WrapAngle(yaw + def->yaw * pi / 0xb40000p-16f);
    valADelta = def->yawDelta * pi / 0xb40000p-16f;
    valB = def->pitch * pi / 0xb40000p-16f;
    valBDelta = def->pitchDelta * pi / 0xb40000p-16f;
    valC = def->dist * scale;
    valCDelta = def->distDelta * scale;
    time = def->seconds * 0xf00000p-19f;
    if (time <= 0) {
        time = 1;
    }
    cutFlags = def->cutFlags;
    if (flags & 0x0040) {
        ChrCam_BlendToCut(chr, &vecADelta, (Vec4 * __ptr32 __uptr )&D_002EC2A0, &vecCDelta, unk8C, unk94, valADelta, valBDelta,
                          valCDelta, time, cutFlags);
    } else {
        ChrCam_SetCut(chr, &vecA, &vecADelta, &vecB, (Vec4 * __ptr32 __uptr )&D_002EC2A0, &vecC, &vecCDelta, unk88, valA,
                      valADelta, valB, valBDelta, valC, valCDelta, unk8C, unk90, unk94, time, cutFlags);
    }
}


void ChrCam_EndCut(ChrCamChr *chr) {
    ChrCamCut * __ptr32 __uptr cut = &chr->cut;

    if (cut->flags & 0x004) {
        BtlChar_SetFlag(chr, 0xCD);
    }
    if (cut->flags & 0x020) {
        BtlChar_SetFlag(chr, 0xD1);
    }
    cut->timer = 0;
    cut->flags = 0;
}


s32 ChrCam_IsCutActive(ChrCamChr *chr) {
    ChrCamCut * __ptr32 __uptr cut = &chr->cut;

    if (cut->timer > 0 || (cut->flags & 0x080)) {
        return 1;
    }
    return BtlChar_TestFlag(chr, 0xDB) != 0;
}
