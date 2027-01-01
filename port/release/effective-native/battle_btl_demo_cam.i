# 1 "/tmp/bt3-wish-pomulos/port/build/gen/src/src/battle/btl_demo_cam.c"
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
# 1 "/tmp/bt3-wish-pomulos/port/build/gen/src/src/battle/btl_demo_cam.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/tmp/bt3-wish-pomulos/port/build/gen/src/src/battle/btl_demo_cam.c" 2
# 1 "include/battle/battle.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/battle.h" 2
# 76 "include/battle/battle.h"
enum {
    BTL_MODE_VERSUS = 0,
    BTL_MODE_SCRIPT = 1,
    BTL_MODE_2 = 2,
    BTL_MODE_POOL = 3,
    BTL_MODE_4 = 4,
    BTL_MODE_5 = 5,
    BTL_MODE_TRAINING = 6,
    BTL_MODE_DEMO = 7,
    BTL_MODE_8 = 8,
    BTL_MODE_9 = 9
};
# 116 "include/battle/battle.h"
typedef struct BtlClock {
               u32 ticks;
               s16 hours;
               s16 minutes;
               s16 seconds;
               s16 ms;
               s16 timeLeft;
               s16 unkE;
} BtlClock;


typedef struct BattleItemSet {
               u16 id[8];
} BattleItemSet;


typedef struct BattleMember {
               s32 chara;
               s32 costume;
               s32 variant;
               s32 cpuLevel;
               f32 health;
               BattleItemSet items;
               s32 bonus[8];

               s32 aiType;

               s32 ability[4];
               void * __ptr32 __uptr data;

               void * __ptr32 __uptr buf[2];
} BattleMember;


typedef struct BattleForm {
               s32 chara;
               s32 costume;
               s32 variant;
} BattleForm;


typedef struct BattleCharaBits {
               u64 bits[8];
} BattleCharaBits;


typedef struct BattleSide {
                s32 memberCount;
                BattleMember members[5];
                s32 lead;
                s32 unk1FC;
                s32 unk200;
                s32 pad;
                s32 control;
                s32 unk20C;
                BattleCharaBits charaBits;
                BattleForm startForm;
                BattleForm form;
                s32 objId;
                s32 modelSlot;
} BattleSide;


typedef struct BattleRule {
               s32 mode;
               s32 bgm;
               s32 timeLimit;
               s32 announcer;
               s32 unk10;
               s32 stage;
               s32 unk18;
               s32 screenMode;
               s32 curStage;
} BattleRule;


typedef struct BattleOption {
               s32 isSet;
               s32 optA[2];
               s32 optB[2];
               s32 unk14;
               u8 unk18[0x78];
} BattleOption;


typedef struct BattleSetup {
                u8 magic[4];
                s32 version;
                BattleRule rule;
                BattleOption option;
                s32 script;
                BattleSide sides[2];
                s32 unk5A0;
                s32 unk5A4;
} BattleSetup;


typedef struct BattleMemberPool {
               s32 cur;
               s32 count;
               BattleMember members[50];
} BattleMemberPool;



typedef struct BattleResult {
               s32 winner;
               s32 reason;
               s32 unk8;
               s32 unkC;
               u64 eventSummary;
               s32 frames;
               s32 unk1C[2];
               s32 unk24[2];
               f32 health[2];
               BtlClock clock;
               s32 unk44;
} BattleResult;


typedef struct BattleEventSet {
               u64 now[2];
               u64 prev[2];
               u64 held[2];
} BattleEventSet;


typedef struct BattleEvents {
               s32 script;
               s32 unk4;
               BattleEventSet set[2];
               s32 interrupt;
               s32 waitFlag;
} BattleEvents;


typedef struct BattleWork {
                 BattleSetup setup;
                 BattleMemberPool pool;
                 BattleResult result;
                 BattleEvents events;
                 u64 flags;
                 s32 running;
                 s32 unk19FC;
} BattleWork;


BattleWork *Battle_GetWork(void);
BattleSetup *Battle_GetSetup(void);
BattleResult *Battle_GetResult(void);
BattleEvents *Battle_GetEventWork(void);
BattleMemberPool *Battle_GetWork5A8(void);

s32 Battle_IsSplitScreen(void);
s32 Battle_GetMode(void);

s32 Battle_Restart(void);
s32 Battle_Init(void);
s32 Battle_Term(void);
s32 Battle_Update(void);
s32 Battle_Draw(void);
s32 Battle_DrawSplit(void);
void Battle_Loop(void);
s32 Battle_Main(void);
# 3 "/tmp/bt3-wish-pomulos/port/build/gen/src/src/battle/btl_demo_cam.c" 2
# 1 "include/battle/btl_demo_cam.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/btl_demo_cam.h" 2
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
# 6 "include/battle/btl_demo_cam.h" 2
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
# 4 "/tmp/bt3-wish-pomulos/port/build/gen/src/src/battle/btl_demo_cam.c" 2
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
# 5 "/tmp/bt3-wish-pomulos/port/build/gen/src/src/battle/btl_demo_cam.c" 2



extern void *memset(void *dst, s32 c, u32 n);

extern void Vec4_Set(Vec4 *dst, f32 x, f32 y, f32 z, f32 w);
extern void Vec4_Copy(Vec4 *dst, Vec4 *src);
extern void Vec4_SetZeroW1(Vec4 *dst);
extern void Mtx_StoreIdentity(Mtx44 *dst);
extern void Mtx_Mul(Mtx44 *a, Mtx44 *b, Mtx44 *dst);
extern void Mtx_Copy(Mtx44 *dst, Mtx44 *src);
extern void Mtx_InverseRT(Mtx44 *dst, Mtx44 *src);
extern void Mtx_RotateZ(Mtx44 *dst, Mtx44 *src, f32 angle);
extern void Mtx_RotateX(Mtx44 *dst, Mtx44 *src, f32 angle);
extern void Mtx_RotateY(Mtx44 *dst, Mtx44 *src, f32 angle);
extern void Vu0View_LoadMtx(Mtx44 *m);

extern void *BtlObj_Get(s32 id);
extern void *BtlCharApi_GetPlayer(void *arg);
extern s32 BtlCharApi_HasMemberUnk70(void *arg);
extern void BtlCharApi_GetCamUnk460(void *arg, Vec4 *out);
extern s32 BtlStage_IsReady(void);
extern DemoCamAnim *BtlStage_GetFileMember(s32 idx);
extern u8 *BtlObj_GetNode(void *obj, s32 arg);


void DemoCam_FixupAnim(DemoCamAnim *anim) {
    s32 i;
    DemoCamChannel * __ptr32 __uptr ch;

    if (anim->needsFixup != 0) {
        anim->channels = (DemoCamChannel * __ptr32 __uptr )((u8 * __ptr32 __uptr )anim->channels + (s32)anim);
        anim->defaults = (DemoCamPose * __ptr32 __uptr )((u8 * __ptr32 __uptr )anim->defaults + (s32)anim);
        if (anim->unk1C != 0) {
            anim->unk1C = anim->unk1C + (s32)anim;
        }
        if (anim->version < 2) {
            anim->unk1C = 0;
        }
        ch = anim->channels;
        for (i = 0; i < anim->channelCount; i++) {
            ch->keys = (DemoCamKey * __ptr32 __uptr )((u8 * __ptr32 __uptr )ch->keys + (s32)anim);
            ch++;
        }
        anim->needsFixup = 0;
    }
}


void DemoCam_EvalAnim(DemoCamPose *out, f32 time) {
    DemoCamAnim * __ptr32 __uptr anim = gDemoCam->anim;
    DemoCamChannel * __ptr32 __uptr ch = anim->channels;
    s32 i;

    *out = *anim->defaults;
    for (i = 0; i < anim->channelCount; i++) {
        DemoCamKey * __ptr32 __uptr key = ch->keys;
        DemoCamKey * __ptr32 __uptr prev = 0;
        DemoCamKey * __ptr32 __uptr next = 0;
        s32 j;

        for (j = 0; j < ch->keyCount; j++) {
            if (key->time == time) {
                out->f.frame = (s32)key->time;
                prev = key;
                break;
            }
            if (key->time < time) {
                prev = key;
            }
            if (time < key->time) {
                next = key;
                break;
            }
            key++;
        }
        if (next != 0 && prev != 0) {
            if (prev->flags & 0x10) {
                out->v[ch->index] = prev->value;
            } else {
                out->v[ch->index] =
                    (next->value - prev->value) * ((time - prev->time) / (next->time - prev->time)) + prev->value;
            }
        } else if (prev != 0) {
            out->v[ch->index] = prev->value;
        } else if (next != 0) {
            out->v[ch->index] = next->value;
        }
        ch++;
    }
}


DemoCam *DemoCam_Get(void) {
    return gDemoCam;
}


void DemoCam_Reset(void) {
    memset(&gDemoCam->base, 0, 0xE0);
    View_InitLayout(&gDemoCam->view, 0);
    Mtx_StoreIdentity(&gDemoCam->base);
    Vec4_SetZeroW1(&gDemoCam->fixedPos);
    Vec4_SetZeroW1(&gDemoCam->fixedRot);
}


void DemoCam_Init(void) {
    gDemoCam = Heap_Alloc(sizeof(DemoCam), 0x20, 0, 2);
    memset(gDemoCam, 0, sizeof(DemoCam));
    View_InitLayout(&gDemoCam->view, 0);
    DemoCam_Reset();
}


void DemoCam_Term(void) {
    Heap_Free(gDemoCam);
    gDemoCam = 0;
}


void DemoCam_SetAnim(DemoCamAnim *anim) {


    {extern int Port_StoryFixedCameraOwned(void);if(gDemoCam->fixed&&Port_StoryFixedCameraOwned())return;}

    gDemoCam->anim = anim;
    DemoCam_FixupAnim(gDemoCam->anim);
    gDemoCam->unk2F8 = 0;
    gDemoCam->unk2FC = 0;
    gDemoCam->obj = 0;
    gDemoCam->chr = 0;
    Mtx_StoreIdentity(&gDemoCam->base);
}
# 154 "/tmp/bt3-wish-pomulos/port/build/gen/src/src/battle/btl_demo_cam.c"
static View sPortHeldView;
static s32 sPortHold;
void Port_DemoCamHold(s32 on) {
    if (on) {
        sPortHeldView = gDemoCam->view;
        sPortHold = 1;
        gDemoCam->anim = 0;
        gDemoCam->flags = 0;
        gDemoCam->fixed = 1;
    } else if (sPortHold) {
        sPortHold = 0;
        gDemoCam->fixed = 0;
    }
}


static int DemoCam_KeepRedRibbonEyeAboveFloor(Vec4 *eye) {
    extern int Battle_GetStage(void), PortStages_ImportedArena(int);
    if (!BtlStage_IsReady() || PortStages_ImportedArena(Battle_GetStage()) != 2
        || eye->y <= (-0x800000p-20f)) {
        return 0;
    }

    eye->y = (-0x800000p-20f);
    return 1;
}

s32 DemoCam_Update(void) {

    if (sPortHold) {
        gDemoCam->view = sPortHeldView;
        {extern int Port_FlightCam(Vec4*,Vec4*);extern int GiantShotView(int,Vec4*,Vec4*); Vec4 pe,pr;if(GiantShotView(-1,&pe,&pr)||Port_FlightCam(&pe,&pr)){
 View_SetTransform(&gDemoCam->view.world2view,&gDemoCam->view.world2view2,&pe,&pr);
 View_UpdateMatrices(&gDemoCam->view,&pe);}}
 View_Apply(&gDemoCam->view, 1);
        return 0;
    }

    if (gDemoCam->fixed != 0) {
        Vec4 posOfs;
        Vec4 rotOfs;
        Vec4 pos;
        Vec4 rot;

        memset(&posOfs, 0, sizeof(Vec4));
        posOfs.w = 0x800000p-23f;
        memset(&rotOfs, 0, sizeof(Vec4));
        rotOfs.w = 0x800000p-23f;
        memset(&pos, 0, sizeof(Vec4));
        pos.w = 0x800000p-23f;
        memset(&rot, 0, sizeof(Vec4));
        rot.w = 0x800000p-23f;
        Vec4_Copy(&pos, &gDemoCam->fixedPos);
        Vec4_Copy(&rot, &gDemoCam->fixedRot);
        CamShake_Calc(&gDemoCam->shake, &posOfs, &rotOfs);
        pos.x += posOfs.x;
        pos.y += posOfs.y;
        pos.z += posOfs.z;
        rot.x += rotOfs.x;
        rot.y += rotOfs.y;
        rot.z += rotOfs.z;
        CamShake_Tick(&gDemoCam->shake);

        DemoCam_KeepRedRibbonEyeAboveFloor(&pos);

        View_SetTransform(&gDemoCam->view.world2view, &gDemoCam->view.world2view2, &pos, &rot);
        View_UpdateMatrices(&gDemoCam->view, &pos);
        {extern int Port_FlightCam(Vec4*,Vec4*);extern int GiantShotView(int,Vec4*,Vec4*); Vec4 pe,pr;if(GiantShotView(-1,&pe,&pr)||Port_FlightCam(&pe,&pr)){
 View_SetTransform(&gDemoCam->view.world2view,&gDemoCam->view.world2view2,&pe,&pr);
 View_UpdateMatrices(&gDemoCam->view,&pe);}}
 View_Apply(&gDemoCam->view, 1);
        return 0;
    } else {
        Mtx44 inv;
        Mtx44 m;
        Vec4 rot;
        Vec4 shakePos;
        Vec4 shakeRot;
        Vec4 from;
        Vec4 to;
        Vec4 hit;
        f32 frac;
        DemoCamPose * __ptr32 __uptr pose;
        void * __ptr32 __uptr owner;
        f32 t;
        s32 i;

        if (gDemoCam->anim == 0) {
            return 1;
        }
        if (gDemoCam->flags & 4) {
            if (!(Battle_GetWork()->flags & 0x100)) {
                t = DemoCam_GetTime() + 0x800000p-22f;
                if (DemoCam_GetLength() < t) {
                    if (gDemoCam->flags & 8) {
                        DemoCam_Stop();
                    }
                    DemoCam_SetTime(DemoCam_GetLength());
                } else {
                    DemoCam_SetTime(t);
                }
            }
        }
        if (gDemoCam->obj != 0) {
            DemoCam_SetBase((Mtx44 * __ptr32 __uptr )(BtlObj_GetNode(gDemoCam->obj, 0) + 0x10));
        } else if (gDemoCam->chr != 0) {
            DemoCam_SetBase((Mtx44 * __ptr32 __uptr )((u8 * __ptr32 __uptr )gDemoCam->chr + 0x9A0));
        }
        pose = &gDemoCam->pose;
        DemoCam_EvalAnim(pose, gDemoCam->time);
        memset(&shakePos, 0, sizeof(Vec4));
        shakePos.w = 0x800000p-23f;
        Vec4_Set(&rot, pose->f.rot[0], pose->f.rot[1], pose->f.rot[2], 0x0p0f);
        CamShake_Calc(&gDemoCam->shake, &shakePos, &shakeRot);
        rot.x += shakeRot.x;
        rot.y += shakeRot.y;
        rot.z += shakeRot.z;
        CamShake_Tick(&gDemoCam->shake);
        for (i = 0; i < 3; i++) {
            f32 * __ptr32 __uptr a = &((f32 * __ptr32 __uptr )&rot)[i];

            if (*a > 0xc90fdap-22f) {
                *a -= 0xc90fdap-21f;
            }
            if (*a < (-0xc90fdap-22f)) {
                *a += 0xc90fdap-21f;
            }
            if (*a > 0xc90fdap-22f) {
                *a -= 0xc90fdap-21f;
            }
            if (*a < (-0xc90fdap-22f)) {
                *a += 0xc90fdap-21f;
            }
        }
        Mtx_StoreIdentity(&gDemoCam->view.world2view2);
        Mtx_StoreIdentity(&m);
        Mtx_RotateX(&m, &m, rot.x);
        Mtx_Mul(&gDemoCam->view.world2view2, &m, &gDemoCam->view.world2view2);
        Mtx_StoreIdentity(&m);
        Mtx_RotateY(&m, &m, rot.y);
        Mtx_Mul(&gDemoCam->view.world2view2, &m, &gDemoCam->view.world2view2);
        Mtx_StoreIdentity(&m);
        Mtx_RotateZ(&m, &m, rot.z);
        Mtx_Mul(&gDemoCam->view.world2view2, &m, &gDemoCam->view.world2view2);
        if (gDemoCam->obj != 0) {
            owner = gDemoCam->obj;
        } else {
            owner = gDemoCam->chr;
        }
        if (owner != 0 && BtlCharApi_HasMemberUnk70(BtlCharApi_GetPlayer(*(void * __ptr32 __uptr * __ptr32 __uptr )((u8 * __ptr32 __uptr )owner + 0x10))) != 0 &&
            gDemoCam->scaleHeight != 0) {
            f32 scale = (*(f32 * __ptr32 __uptr * __ptr32 __uptr )((u8 * __ptr32 __uptr )owner + 0x91C))[1] / 0x8cccccp-23f;

            gDemoCam->view.world2view2.m[3][0] = pose->f.pos[0] + shakePos.x;
            gDemoCam->view.world2view2.m[3][1] = pose->f.pos[1] * scale + shakePos.y;
            gDemoCam->view.world2view2.m[3][2] = pose->f.pos[2] + shakePos.z;
        } else {
            gDemoCam->view.world2view2.m[3][0] = pose->f.pos[0] + shakePos.x;
            gDemoCam->view.world2view2.m[3][1] = pose->f.pos[1] + shakePos.y;
            gDemoCam->view.world2view2.m[3][2] = pose->f.pos[2] + shakePos.z;
        }
        Mtx_Mul(&gDemoCam->view.world2view2, &gDemoCam->base, &gDemoCam->view.world2view2);
        Mtx_InverseRT(&gDemoCam->view.world2view2, &gDemoCam->view.world2view2);
        Vu0View_LoadMtx(&gDemoCam->view.world2view2);
        Mtx_InverseRT(&inv, &gDemoCam->view.world2view2);
        if (gDemoCam->obj != 0 || gDemoCam->chr != 0) {
            if (BtlStage_IsReady() != 0) {
                Vec4_Copy(&from, (Vec4 * __ptr32 __uptr )inv.m[3]);
                if (gDemoCam->obj != 0) {
                    BtlCharApi_GetCamUnk460(*(void * __ptr32 __uptr * __ptr32 __uptr )((u8 * __ptr32 __uptr )gDemoCam->obj + 0x10), &to);
                } else {
                    BtlCharApi_GetCamUnk460(*(void * __ptr32 __uptr * __ptr32 __uptr )((u8 * __ptr32 __uptr )gDemoCam->chr + 0x10), &to);
                }
                if (BtlCam_TraceStage(&hit, &from, &to, &frac, 0) != 0) {
                    Vec4_Copy((Vec4 * __ptr32 __uptr )inv.m[3], &hit);
                    Mtx_InverseRT(&gDemoCam->view.world2view2, &inv);
                    Vu0View_LoadMtx(&gDemoCam->view.world2view2);
                }
            }
        }

        if (DemoCam_KeepRedRibbonEyeAboveFloor((Vec4 * __ptr32 __uptr )inv.m[3])) {
            Mtx_InverseRT(&gDemoCam->view.world2view2, &inv);
            Vu0View_LoadMtx(&gDemoCam->view.world2view2);
        }

        View_UpdateMatrices(&gDemoCam->view, (Vec4 * __ptr32 __uptr )inv.m[3]);
        {extern int Port_FlightCam(Vec4*,Vec4*);extern int GiantShotView(int,Vec4*,Vec4*); Vec4 pe,pr;if(GiantShotView(-1,&pe,&pr)||Port_FlightCam(&pe,&pr)){
 View_SetTransform(&gDemoCam->view.world2view,&gDemoCam->view.world2view2,&pe,&pr);
 View_UpdateMatrices(&gDemoCam->view,&pe);}}
 View_Apply(&gDemoCam->view, 1);
        return 0;
    }
}





void DemoCam_SetBase(Mtx44 *base) {
    if (gDemoCam->anim != 0) {
        Mtx_Copy(&gDemoCam->base, base);
    }
}


f32 DemoCam_GetLength(void) {
    DemoCamAnim * __ptr32 __uptr anim = gDemoCam->anim;
    f32 ret = 0x0p0f;

    if (anim != 0) {
        ret = anim->length;
    }
    return ret;
}


f32 DemoCam_GetTime(void) {
    f32 ret = 0x0p0f;

    if (gDemoCam->anim != 0) {
        ret = gDemoCam->time;
    }
    return ret;
}


void DemoCam_SetTime(f32 time) {
    if (gDemoCam->anim != 0) {
        if (!(gDemoCam->time <= time)) {
            gDemoCam->prevTime = time;
        } else {
            gDemoCam->prevTime = gDemoCam->time;
        }
        gDemoCam->time = time;
    }
}


s32 DemoCam_IsActive(void) {
    s32 playing;
    s32 flags;

    if (gDemoCam->fixed != 0) {
        return 1;
    }
    if (gDemoCam->anim != 0) {
        flags = gDemoCam->flags;
        playing = flags & 1;
        flags &= 2;
        if (flags) {
            DemoCam_Reset();
        } else if (playing) {
            return 1;
        }
    }
    return 0;
}


s32 DemoCam_IsInUse(void) {
    if (gDemoCam->anim != 0) {
        return 1;
    }
    return gDemoCam->fixed != 0;
}


void DemoCam_Start(void) {


    {extern int Port_StoryFixedCameraOwned(void);if(gDemoCam->fixed&&Port_StoryFixedCameraOwned())return;}

    if (gDemoCam->anim != 0) {
        gDemoCam->fixed = 0;
        gDemoCam->flags = 1;
    }
}


void DemoCam_StartAuto(void) {


    {extern int Port_StoryFixedCameraOwned(void);if(gDemoCam->fixed&&Port_StoryFixedCameraOwned())return;}

    if (gDemoCam->anim != 0) {
        gDemoCam->fixed = 0;
        gDemoCam->flags = 1 | 4;
    }
}


void DemoCam_StartAutoOnce(void) {


    {extern int Port_StoryFixedCameraOwned(void);if(gDemoCam->fixed&&Port_StoryFixedCameraOwned())return;}

    if (gDemoCam->anim != 0) {
        gDemoCam->fixed = 0;
        gDemoCam->flags = 1 | 4 | 8;
    }
}


void DemoCam_Stop(void) {


    if (gDemoCam == 0) return;

    if (gDemoCam->anim != 0) {
        gDemoCam->flags |= 2;
    }
}


void DemoCam_SetObj(void *obj) {
    if (gDemoCam->anim != 0) {
        gDemoCam->obj = obj;
        gDemoCam->chr = 0;
    }
}


void DemoCam_SetChr(void *chr) {
    if (gDemoCam->anim != 0) {
        gDemoCam->chr = chr;
        gDemoCam->obj = 0;
    }
}


void DemoCam_AddShake(f32 time) {
    CamShake_Add(&gDemoCam->shake, 0x800000p-23f, time);
}


f32 DemoCam_GetShakeTime(void) {
    return CamShake_GetTime(&gDemoCam->shake);
}


void DemoCam_SetFixedPose(Vec4 *pos, Vec4 *rot) {
    if (gDemoCam->anim != 0) {
        gDemoCam->flags |= 2;
    }
    gDemoCam->fixed = 1;
    Vec4_Copy(&gDemoCam->fixedPos, pos);
    Vec4_Copy(&gDemoCam->fixedRot, rot);
    gDemoCam->fixedPos.w = 0x800000p-23f;
    gDemoCam->fixedRot.w = 0x800000p-23f;
}


void DemoCam_GetFixedPose(Vec4 *pos, Vec4 *rot) {
    Vec4_Copy(pos, &gDemoCam->fixedPos);
    Vec4_Copy(rot, &gDemoCam->fixedRot);
}


void DemoCam_SetScaleHeight(s32 on) {
    gDemoCam->scaleHeight = on;
}


void DemoCam_ClearFixed(void) {
    gDemoCam->fixed = 0;
}


s32 DemoCam_IsFixed(void) {
    return gDemoCam->fixed;
}


void DemoCam_PlayObjAnim(s32 objId, s32 idx) {
    u8 * __ptr32 __uptr obj = BtlObj_Get(objId);
    DemoCamAnim * __ptr32 __uptr anim = ((DemoCamAnim * __ptr32 __uptr * __ptr32 __uptr )(obj + 0xB0))[idx];

    if (anim != 0) {
        DemoCam_SetAnim(anim);
        DemoCam_SetObj(obj);
        DemoCam_SetTime(0x0p0f);
        DemoCam_StartAuto();
    }
}


void DemoCam_PlayCharAnim0(s32 objId) {
    u8 * __ptr32 __uptr obj = BtlObj_Get(objId);
    DemoCamAnim * __ptr32 __uptr anim = *(DemoCamAnim * __ptr32 __uptr * __ptr32 __uptr )(obj + 0x908);

    if (anim != 0) {
        DemoCam_SetAnim(anim);
        DemoCam_SetChr(obj);
        DemoCam_SetTime(0x0p0f);
        DemoCam_StartAuto();
    }
}


void DemoCam_PlayCharAnim1(s32 objId) {
    u8 * __ptr32 __uptr obj = BtlObj_Get(objId);
    DemoCamAnim * __ptr32 __uptr anim = *(DemoCamAnim * __ptr32 __uptr * __ptr32 __uptr )(obj + 0x90C);

    if (anim != 0) {
        DemoCam_SetAnim(anim);
        DemoCam_SetChr(obj);
        DemoCam_SetTime(0x0p0f);
        DemoCam_StartAuto();
    }
}


void DemoCam_PlayCharAnim2(s32 objId) {
    u8 * __ptr32 __uptr obj = BtlObj_Get(objId);
    DemoCamAnim * __ptr32 __uptr anim = *(DemoCamAnim * __ptr32 __uptr * __ptr32 __uptr )(obj + 0x910);

    if (anim != 0) {
        DemoCam_SetAnim(anim);
        DemoCam_SetObj(obj);
        DemoCam_SetTime(0x0p0f);
        DemoCam_StartAuto();
    }
}


s32 DemoCam_PlayStageAnim(s32 idx) {
    DemoCamAnim * __ptr32 __uptr anim = BtlStage_GetFileMember(idx);

    if (anim != 0) {
        DemoCam_SetAnim(anim);
        DemoCam_SetTime(0x0p0f);
        DemoCam_StartAutoOnce();
        return 1;
    }
    return 0;
}

extern int Port_PageAspectMilli(void);
void SpaceWish_ApplyCamera(float x,float y,float z,float pitch,float yaw) {
    View * __ptr32 __uptr view=&gDemoCam->view;
    Vec4 eye={x,y,z,1}, rot={pitch,yaw,0,1};
    int row, aspect=Port_PageAspectMilli();
    float horizontal=aspect>0 ? 0xa6aaaap-13f/aspect : 0x800000p-23f;
    View_SetTransform(&view->world2view,&view->world2view2,&eye,&rot);

    for(row=0; row<4; ++row) {
        view->world2view.m[row][0]*=horizontal;
        view->world2view2.m[row][0]*=horizontal;
    }
    View_UpdateMatrices(view,&eye);
    View_Apply(view,1);
}
