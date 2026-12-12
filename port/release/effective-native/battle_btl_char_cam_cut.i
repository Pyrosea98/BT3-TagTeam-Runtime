# 1 "/src/src/battle/btl_char_cam_cut.c"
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
# 1 "/src/src/battle/btl_char_cam_cut.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/battle/btl_char_cam_cut.c" 2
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
# 3 "/src/src/battle/btl_char_cam_cut.c" 2
# 14 "/src/src/battle/btl_char_cam_cut.c"
extern s32 gPortTarget[];
# 26 "/src/src/battle/btl_char_cam_cut.c"
void ChrCam_CalcCut(ChrCamChr *chr, Vec4 *eye, Vec4 *rot, Vec4 *target) {
    Vec4 look;
    Vec4 dir;
    Vec4 tmp0;
    Vec4 tmp1;
    Vec4 tmp2;
    Vec4 tmp3;
    ChrCamCut * __ptr32 __uptr cut = &chr->cut;
    s32 frozen;
    ChrCam * __ptr32 __uptr cam;
    s32 refreshed;
    s32 usedOpp;
    s32 usedMid;
    f32 t;
    s32 node;
    s32 other;
    s32 id;
    f32 eps;
    f32 yaw;
    f32 pitch;
    f32 dist;
    f32 len;
    f32 limit;
    f32 a;

    frozen = BtlChar_TestFlag(chr, 0xB4);
    cam = &chr->cam;
    t = 0x0p0f;
    refreshed = 0;
    usedOpp = 0;
    usedMid = 0;
    if (cut->total > 0) {
        t = 0x800000p-23f - (f32)cut->timer / (f32)cut->total;
    }

    node = cut->unk88;
    if (node >= 0) {
        other = 0;
        if (node & 0x40000000) {
            usedOpp = 1;
            id = BtlOpp_GetObjId(chr);
            other = 1;
        } else if (node & 0x20000000) {
            id = -1;
            usedMid = 1;
        } else {
            id = chr->objId;
        }
        if (id < 0) {
            ({ __auto_type __r2l1 = (&tmp0); __auto_type __r2l2 = (node & 0x9FFFFFFF); __auto_type __r2l3 = (BtlChar_Get((0) == 1 ? ((chr)->side < gPortTarget[(chr)->side] ? gPortTarget[(chr)->side] : (chr)->side) : ((chr)->side < gPortTarget[(chr)->side] ? (chr)->side : gPortTarget[(chr)->side]))->objId); BtlCharApi_GetNodePos(__r2l3, __r2l2, __r2l1); });
            ({ __auto_type __r2l4 = (&tmp1); __auto_type __r2l5 = (node & 0x9FFFFFFF); __auto_type __r2l6 = (BtlChar_Get((1) == 1 ? ((chr)->side < gPortTarget[(chr)->side] ? gPortTarget[(chr)->side] : (chr)->side) : ((chr)->side < gPortTarget[(chr)->side] ? (chr)->side : gPortTarget[(chr)->side]))->objId); BtlCharApi_GetNodePos(__r2l6, __r2l5, __r2l4); });
            Vec4_Lerp(&cut->vecA, &tmp0, &tmp1, 0x800000p-24f);
        } else if (frozen == 0 || other == 0) {
            BtlCharApi_GetNodePos(id, cut->unk88 & 0x9FFFFFFF, &cut->vecA);
        }
        refreshed = 1;
    }

    node = cut->unk8C;
    if (node >= 0) {
        if (cut->unk88 == node) {
            Vec4_SetZeroW1(&cut->vecADelta);
        } else {
            other = 0;
            if (node & 0x40000000) {
                usedOpp = 1;
                id = BtlOpp_GetObjId(chr);
                other = 1;
            } else if (node & 0x20000000) {
                id = -1;
                usedMid = 1;
            } else {
                id = chr->objId;
            }
            if (id < 0) {
                ({ __auto_type __r2l7 = (&tmp2); __auto_type __r2l8 = (node & 0x9FFFFFFF); __auto_type __r2l9 = (BtlChar_Get((0) == 1 ? ((chr)->side < gPortTarget[(chr)->side] ? gPortTarget[(chr)->side] : (chr)->side) : ((chr)->side < gPortTarget[(chr)->side] ? (chr)->side : gPortTarget[(chr)->side]))->objId); BtlCharApi_GetNodePos(__r2l9, __r2l8, __r2l7); });
                ({ __auto_type __r2l10 = (&tmp3); __auto_type __r2l11 = (node & 0x9FFFFFFF); __auto_type __r2l12 = (BtlChar_Get((1) == 1 ? ((chr)->side < gPortTarget[(chr)->side] ? gPortTarget[(chr)->side] : (chr)->side) : ((chr)->side < gPortTarget[(chr)->side] ? (chr)->side : gPortTarget[(chr)->side]))->objId); BtlCharApi_GetNodePos(__r2l12, __r2l11, __r2l10); });
                Vec4_Lerp(&tmp0, &tmp2, &tmp3, 0x800000p-24f);
            } else if (frozen == 0 || other == 0) {
                BtlCharApi_GetNodePos(id, cut->unk8C & 0x9FFFFFFF, &tmp0);
            }
            Vec4_Sub(&cut->vecADelta, &tmp0, &cut->vecA);
        }
        refreshed = 1;
    }

    node = cut->unk90;
    if (node >= 0) {
        other = 0;
        if (node & 0x40000000) {
            id = BtlOpp_GetObjId(chr);
            other = 1;
        } else if (node & 0x20000000) {
            id = -1;
        } else {
            id = chr->objId;
        }
        if (id < 0) {
            ({ __auto_type __r2l13 = (&tmp0); __auto_type __r2l14 = (node & 0x9FFFFFFF); __auto_type __r2l15 = (BtlChar_Get((0) == 1 ? ((chr)->side < gPortTarget[(chr)->side] ? gPortTarget[(chr)->side] : (chr)->side) : ((chr)->side < gPortTarget[(chr)->side] ? (chr)->side : gPortTarget[(chr)->side]))->objId); BtlCharApi_GetNodePos(__r2l15, __r2l14, __r2l13); });
            ({ __auto_type __r2l16 = (&tmp1); __auto_type __r2l17 = (node & 0x9FFFFFFF); __auto_type __r2l18 = (BtlChar_Get((1) == 1 ? ((chr)->side < gPortTarget[(chr)->side] ? gPortTarget[(chr)->side] : (chr)->side) : ((chr)->side < gPortTarget[(chr)->side] ? (chr)->side : gPortTarget[(chr)->side]))->objId); BtlCharApi_GetNodePos(__r2l18, __r2l17, __r2l16); });
            Vec4_Lerp(&cut->vecC, &tmp0, &tmp1, 0x800000p-24f);
        } else if (frozen == 0 || other == 0) {
            BtlCharApi_GetNodePos(id, node & 0x9FFFFFFF, &cut->vecC);
        }
    }

    node = cut->unk94;
    if (node >= 0) {
        if (cut->unk90 == node) {
            Vec4_SetZeroW1(&cut->vecCDelta);
        } else {
            other = 0;
            if (node & 0x40000000) {
                id = BtlOpp_GetObjId(chr);
                other = 1;
            } else if (node & 0x20000000) {
                id = -1;
            } else {
                id = chr->objId;
            }
            if (id < 0) {
                ({ __auto_type __r2l19 = (&tmp1); __auto_type __r2l20 = (node & 0x9FFFFFFF); __auto_type __r2l21 = (BtlChar_Get((0) == 1 ? ((chr)->side < gPortTarget[(chr)->side] ? gPortTarget[(chr)->side] : (chr)->side) : ((chr)->side < gPortTarget[(chr)->side] ? (chr)->side : gPortTarget[(chr)->side]))->objId); BtlCharApi_GetNodePos(__r2l21, __r2l20, __r2l19); });
                ({ __auto_type __r2l22 = (&tmp2); __auto_type __r2l23 = (node & 0x9FFFFFFF); __auto_type __r2l24 = (BtlChar_Get((1) == 1 ? ((chr)->side < gPortTarget[(chr)->side] ? gPortTarget[(chr)->side] : (chr)->side) : ((chr)->side < gPortTarget[(chr)->side] ? (chr)->side : gPortTarget[(chr)->side]))->objId); BtlCharApi_GetNodePos(__r2l24, __r2l23, __r2l22); });
                Vec4_Lerp(&tmp0, &tmp1, &tmp2, 0x800000p-24f);
            } else if (frozen == 0 || other == 0) {
                BtlCharApi_GetNodePos(id, node & 0x9FFFFFFF, &tmp0);
            }
            Vec4_Sub(&cut->vecCDelta, &tmp0, &cut->vecC);
        }
    }
    if (refreshed) {
        if (usedOpp) {
            ({ __auto_type __r2l25 = (*(Vec4 * __ptr32 __uptr * __ptr32 __uptr )((u8 * __ptr32 __uptr )BtlOpp_GetObj(chr) + 0xFA0)); __auto_type __r2l26 = (&cut->vecB); Vec4_Copy(__r2l26, __r2l25); });
        } else if (usedMid) {
            ({ __auto_type __r2l27 = (*(Vec4 * __ptr32 __uptr * __ptr32 __uptr )((u8 * __ptr32 __uptr )BtlOpp_GetObj(chr) + 0xFA0)); __auto_type __r2l28 = (&tmp0); Vec4_Copy(__r2l28, __r2l27); });
            ({ __auto_type __r2l29 = (*(Vec4 * __ptr32 __uptr * __ptr32 __uptr )((u8 * __ptr32 __uptr )BtlChar_GetObj(chr) + 0xFA0)); __auto_type __r2l30 = (&tmp1); Vec4_Copy(__r2l30, __r2l29); });
            Vec4_Lerp(&cut->vecB, &tmp0, &tmp1, 0x800000p-24f);
        } else {
            ({ __auto_type __r2l31 = (*(Vec4 * __ptr32 __uptr * __ptr32 __uptr )((u8 * __ptr32 __uptr )BtlChar_GetObj(chr) + 0xFA0)); __auto_type __r2l32 = (&cut->vecB); Vec4_Copy(__r2l32, __r2l31); });
        }
        Vec4_SetZeroW1(&cut->vecBDelta);
    }

    eps = 0x83126ep-33f;
    Vec4_Scale(eye, &cut->vecADelta, t);
    Vec4_Add(eye, &cut->vecA, eye);
    Vec4_Scale(target, &cut->vecBDelta, t);
    Vec4_Add(target, &cut->vecB, target);
    Vec4_Scale(&look, &cut->vecCDelta, t);
    Vec4_Add(&look, &cut->vecC, &look);
    yaw = cut->valA + cut->valADelta * t;
    pitch = -(cut->valB + cut->valBDelta * t);
    dist = cut->valC + cut->valCDelta * t;
    dir.x = Mathf_Cos(pitch) * Mathf_Sin(yaw);
    dir.y = Mathf_Sin(pitch);
    dir.z = Mathf_Cos(pitch) * Mathf_Cos(yaw);
    Vec4_Scale(&dir, &dir, dist);
    Vec4_Sub(eye, eye, &dir);
    Vec4_SetZero(rot);
    Vec4_Sub(&dir, &look, eye);
    len = Vec3_Length(&dir);
    if (eps < len) {
        Vec4_Scale(&dir, &dir, 0x800000p-23f / len);
        Vec3_Clamp(&dir, &dir, (-0x800000p-23f), 0x800000p-23f);
        rot->x = Mathf_Asin(-dir.y);
        if (__builtin_fabsf(dir.x) < eps && __builtin_fabsf(dir.z) < eps) {
            rot->y = 0x0p0f;
        } else {
            rot->y = Port_atan2f(dir.x, dir.z);
        }
    }

    if (cut->flags & 0x002) {
        BtlChar_SetFlag(chr, 0xCD);
    }
    if (cut->flags & 0x010) {
        BtlChar_SetFlag(chr, 0xD1);
    }
    if (cut->flags & 0x040) {
        BtlChar_SetFlag(chr, 0xD3);
    }
    if (cut->timer > 0) {
        cut->timer--;
        if (cut->timer == 0 && !(cut->flags & 0x080)) {
            if (cut->flags & 0x004) {
                BtlChar_SetFlag(chr, 0xCE);
            }
            ChrCam_EndCut(chr);
        }
    }
    if (cut->flags & 0x100) {
        ({ __auto_type __r2l33 = (&cam->eye); __auto_type __r2l34 = (&BtlChar_GetPos(chr)->pos); __auto_type __r2l35 = (&tmp2); Vec4_Sub(__r2l35, __r2l34, __r2l33); });
        if (0x83126ep-33f < __builtin_fabsf(tmp2.x) || 0x83126ep-33f < __builtin_fabsf(tmp2.z)) {
            limit = ChrCam_GetSideLimit(chr);
            a = Port_atan2f(tmp2.x, tmp2.z);
            chr->cam.side = ({ __auto_type __r2l36 = (limit); __auto_type __r2l37 = (-limit); __auto_type __r2l38 = (-BtlUtil_WrapAngle(a - BtlChar_GetPos(chr)->yaw)); BtlUtil_ClampF(__r2l38, __r2l37, __r2l36); });
        }
    }
    BtlChar_SetFlag(chr, 0xD4);
}
