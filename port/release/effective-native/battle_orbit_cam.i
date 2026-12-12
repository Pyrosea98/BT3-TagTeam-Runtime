# 1 "/src/src/battle/orbit_cam.c"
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
# 1 "/src/src/battle/orbit_cam.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/battle/orbit_cam.c" 2
# 1 "include/battle/orbit_cam.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/orbit_cam.h" 2
# 1 "include/battle/btl_cam.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/btl_cam.h" 2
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
# 6 "include/battle/btl_cam.h" 2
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
# 6 "include/battle/orbit_cam.h" 2
# 23 "include/battle/orbit_cam.h"
typedef struct OrbitCam {
               Vec4 eye;
               Vec4 angles;
               Vec4 target;
               f32 dist;
               f32 distMin;
               f32 distMax;
               f32 pitchLimit;
               s32 padLocked;
               s32 floorClamp;
               u8 unk48[8];
               View view;
} OrbitCam;

extern OrbitCam * __ptr32 __uptr gOrbitCam;

void OrbitCam_Reset(void);
void OrbitCam_Init(void);
void OrbitCam_Term(void);
void OrbitCam_Update(s32 usePad);
void OrbitCam_SetTarget(f32 x, f32 y, f32 z);
void OrbitCam_SetAngles(f32 pitch, f32 yaw, f32 roll);
void OrbitCam_SetDist(f32 dist);
void OrbitCam_SetDistRange(f32 min, f32 max);
void OrbitCam_SetPitchLimit(f32 limit);
void OrbitCam_GetTarget(Vec4 *out);
void OrbitCam_GetAngles(Vec4 *out);
f32 OrbitCam_GetDist(void);
void OrbitCam_GetDistRange(f32 *min, f32 *max);
f32 OrbitCam_GetPitchLimit(void);
void OrbitCam_ClearAngles(void);
void OrbitCam_SetPadLocked(s32 locked);
void OrbitCam_SetFloorClamp(s32 clamp);
# 3 "/src/src/battle/orbit_cam.c" 2
# 1 "include/sys/heap.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/heap.h" 2






typedef struct HeapBlock {
               u32 magic;
               s32 used;
               s32 fromTail;
               u32 align;
               s32 size;
               u32 data;
               s32 dataSize;
               s32 unk1C;
} HeapBlock;

void Heap_Init(void);
void *Heap_Alloc(s32 size, u32 align, s32 fromTail, s32 heap);
void Heap_Free(void *ptr);
# 4 "/src/src/battle/orbit_cam.c" 2
# 1 "include/sys/pad.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/pad.h" 2
# 84 "include/sys/pad.h"
typedef struct Pad2SocketParam {
               u32 option;
               s32 port;
               s32 slot;
               s32 number;
               u8 name[16];
} Pad2SocketParam;


typedef struct Pad {
                u8 work[0x100];
                s32 socket;
                s32 state;
                s32 phase;
                u8 profile[4];
                s32 profileSize;
                u8 data[18];
                s32 dataSize;
                u16 vibData;
                u8 vibProfile[2];
                f32 left[2];
                f32 right[2];
                s32 unk140;
                s32 unk144;
                u32 held;
                u32 prev;
                u32 pressed;
                u32 repeat;
                s32 repeatTimer;
                u32 repeatLast;
                f32 vibPower;
                s32 vibSmall;
                u8 unk168[0x18];
                s32 status;
                s32 lastStatus;
                u32 gameHeld;
                u32 gamePressed;
                u32 gameRepeat;
                s32 gameRepeatTimer;
                u32 gameRepeatLast;
                s32 repeatDelay;
                s32 repeatInterval;
                f32 gameLeft[2];
                f32 gameRight[2];
                u8 unk1B4[0xC];
} __attribute__((aligned(16))) Pad;

extern Pad gPad[2];




extern Pad gPortPad[2];
Pad *Port_Pad(s32 pad);


void Pad_Init(void);
void Pad_Stub0(void);
void Pad_Stub1(void);
void Pad_Stub2(void);
void Pad_Stub3(void);
void Pad_Update(void);
s32 Pad_IsHeld(s32 pad, u32 mask);
s32 Pad_IsPressed(s32 pad, u32 mask);
s32 Pad_IsRepeat(s32 pad, u32 mask);
void Pad_GetSticks(s32 pad, f32 *left, f32 *right);
void Pad_AddVibration(s32 pad, s32 small, f32 power);
s32 Pad_GetVibProfile(s32 pad);
void Pad_SendActuator(s32 pad);
void Pad_Reset(s32 pad);
s32 Pad_IsDigitalOnly(s32 pad);
s32 Pad_TestMask(s32 pad, u32 bits, u32 mask);
f32 Pad_StickToFloat(u8 raw, s32 deadzone);
# 5 "/src/src/battle/orbit_cam.c" 2







extern void *memset(void *dst, s32 c, u32 n);
extern f32 Port_sinf(f32 x);
extern f32 Port_cosf(f32 x);

extern void Vec4_Copy(Vec4 *dst, Vec4 *src);
extern void Vec4_Sub(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec4_Scale(Vec4 *dst, Vec4 *src, f32 scale);

extern OrbitCam * __ptr32 __uptr gOrbitCam;


void OrbitCam_Reset(void) {
    memset(gOrbitCam, 0, sizeof(OrbitCam));
    View_InitLayout(&gOrbitCam->view, 0);
    OrbitCam_SetDist(0xa80000p-19f);
    OrbitCam_SetDistRange(0xa00000p-21f, 0xfa0000p-15f);
    OrbitCam_SetPitchLimit(0xc90fdap-23f);
    OrbitCam_SetTarget(0x0p0f, (-0x84a3d7p-20f), 0x0p0f);
    OrbitCam_SetAngles(0x0p0f, 0xc90fdap-22f, 0x0p0f);
}


void OrbitCam_Init(void) {
    gOrbitCam = Heap_Alloc(sizeof(OrbitCam), 0x20, 0, 2);
    OrbitCam_Reset();
}


void OrbitCam_Term(void) {
    Heap_Free(gOrbitCam);
    gOrbitCam = 0;
}


void OrbitCam_Update(s32 usePad) {
    Vec4 eye;
    Mtx44 unused;
    Vec4 unused2;
    Pad * __ptr32 __uptr p = &gPad[0];
    View * __ptr32 __uptr view = &gOrbitCam->view;
    Mtx44 * __ptr32 __uptr m;
    f32 max;
    f32 cur;
    f32 x = 0x0p0f;
    f32 y = 0x0p0f;
    f32 z = 0x0p0f;

    if (gOrbitCam->padLocked != 0) {
        usePad = 0;
    }
    if (usePad != 0) {
        if (p->gameLeft[0] > 0xccccccp-27f || p->gameLeft[0] < (-0xccccccp-27f)) {
            x = p->gameLeft[0];
        }
        if (p->gameLeft[1] > 0xccccccp-27f || p->gameLeft[1] < (-0xccccccp-27f)) {
            y = p->gameLeft[1];
        }
        if (p->gameRight[1] > 0xccccccp-27f || p->gameRight[1] < (-0xccccccp-27f)) {
            z = p->gameRight[1];
        }
    }
    gOrbitCam->angles.y += x * 0xccccccp-27f;
    if (gOrbitCam->angles.y < (-0xc90fdap-22f)) {
        gOrbitCam->angles.y += 0xc90fdap-21f;
    }
    if (gOrbitCam->angles.y > 0xc90fdap-22f) {
        gOrbitCam->angles.y -= 0xc90fdap-21f;
    }
    gOrbitCam->angles.x -= y * 0xccccccp-27f;
    if (gOrbitCam->floorClamp != 0) {
        if (gOrbitCam->angles.x < -gOrbitCam->pitchLimit) {
            gOrbitCam->angles.x = -gOrbitCam->pitchLimit;
        }
        max = 0x0p0f;
        cur = gOrbitCam->angles.x;
    } else {
        if (gOrbitCam->angles.x < -gOrbitCam->pitchLimit) {
            gOrbitCam->angles.x = -gOrbitCam->pitchLimit;
        }
        cur = gOrbitCam->angles.x;
        max = gOrbitCam->pitchLimit;
    }
    m = &view->world2view2;
    if (cur > max) {
        gOrbitCam->angles.x = max;
    }
    gOrbitCam->dist += z * 0x800000p-24f;
    if (gOrbitCam->dist < gOrbitCam->distMin) {
        gOrbitCam->dist = gOrbitCam->distMin;
    }
    if (gOrbitCam->dist > gOrbitCam->distMax) {
        gOrbitCam->dist = gOrbitCam->distMax;
    }
    eye.x = Port_cosf(gOrbitCam->angles.x) * Port_sinf(gOrbitCam->angles.y);
    eye.y = -Port_sinf(gOrbitCam->angles.x);
    eye.z = Port_cosf(gOrbitCam->angles.x) * Port_cosf(gOrbitCam->angles.y);
    eye.w = 0x800000p-23f;
    Vec4_Scale(&eye, &eye, gOrbitCam->dist);
    Vec4_Sub(&eye, &gOrbitCam->target, &eye);
    View_SetTransform(&view->world2view, m, &eye, &gOrbitCam->angles);
    (void)&unused;
    (void)&unused2;
    View_UpdateMatrices(view, &eye);
    View_Apply(view, 1);
    Vec4_Copy(&gOrbitCam->eye, &eye);
}


void OrbitCam_SetTarget(f32 x, f32 y, f32 z) {
    gOrbitCam->target.x = x;
    gOrbitCam->target.y = y;
    gOrbitCam->target.z = z;
    gOrbitCam->target.w = 0x800000p-23f;
}


void OrbitCam_SetAngles(f32 pitch, f32 yaw, f32 roll) {
    gOrbitCam->angles.x = pitch;
    gOrbitCam->angles.y = yaw;
    gOrbitCam->angles.z = roll;
    gOrbitCam->angles.w = 0x800000p-23f;
}


void OrbitCam_SetDist(f32 dist) {
    gOrbitCam->dist = dist;
}


void OrbitCam_SetDistRange(f32 min, f32 max) {
    gOrbitCam->distMin = min;
    gOrbitCam->distMax = max;
}


void OrbitCam_SetPitchLimit(f32 limit) {
    gOrbitCam->pitchLimit = limit;
}


void OrbitCam_GetTarget(Vec4 *out) {
    Vec4_Copy(out, &gOrbitCam->target);
}


void OrbitCam_GetAngles(Vec4 *out) {
    Vec4_Copy(out, &gOrbitCam->angles);
}


f32 OrbitCam_GetDist(void) {
    return gOrbitCam->dist;
}


void OrbitCam_GetDistRange(f32 *min, f32 *max) {
    *min = gOrbitCam->distMin;
    *max = gOrbitCam->distMax;
}


f32 OrbitCam_GetPitchLimit(void) {
    return gOrbitCam->pitchLimit;
}


void OrbitCam_ClearAngles(void) {
    gOrbitCam->angles.x = 0x0p0f;
    gOrbitCam->angles.y = 0x0p0f;
}


void OrbitCam_SetPadLocked(s32 locked) {
    gOrbitCam->padLocked = locked;
}


void OrbitCam_SetFloorClamp(s32 clamp) {
    gOrbitCam->floorClamp = clamp;
}
