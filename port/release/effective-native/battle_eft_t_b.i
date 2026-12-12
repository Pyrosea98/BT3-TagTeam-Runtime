# 1 "/src/port/build/gen/src/src/battle/eft_t_b.c"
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
# 1 "/src/port/build/gen/src/src/battle/eft_t_b.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/port/build/gen/src/src/battle/eft_t_b.c" 2
# 1 "include/battle/eft_t.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/eft_t.h" 2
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
# 6 "include/battle/eft_t.h" 2
# 25 "include/battle/eft_t.h"
typedef struct EftTVec {
              f32 x;
              f32 y;
              f32 z;
              f32 w;
} __attribute__((aligned(16))) EftTVec;

struct EftTTaskList;


typedef struct EftTTask {
               u8 flags;
               u8 unk1[7];
               u8 unk8[0x10];
               u8 unk18[0xC];
               struct EftTTaskList * __ptr32 __uptr children;
               void * __ptr32 __uptr * __ptr32 __uptr cls;
               u8 unk2C[0xC];
               void * __ptr32 __uptr work;
               s32 unk3C;
} EftTTask;


typedef struct EftTTaskList {
               s32 unk0;
               s32 count;
} EftTTaskList;


typedef struct EftTIVec {
              s32 x;
              s32 y;
              s32 z;
              s32 w;
} EftTIVec;


typedef struct EftTCamView {
                u8 unk0[0x40];
                Mtx44 view;
                u8 unk80[0xC0];
                Mtx44 screen;
                u8 unk180[0xA0];
                Vec4 pos;
} EftTCamView;


typedef struct EftTTex {
              u64 tex0;
              u64 unk8;
} EftTTex;




typedef struct EftChainArg {
               EftTVec pos;
               EftTVec dir;
               s32 objId;
               s32 unk24;
               f32 rate;
               f32 size;
               u8 * __ptr32 __uptr res;
               s32 * __ptr32 __uptr texA;
               s32 * __ptr32 __uptr texB;
} EftChainArg;


typedef struct EftChainLink {
               Vec4 unk0;
               Vec4 unk10;
               Vec4 pos;
               u8 unk30[0x24];
               struct EftChainLink * __ptr32 __uptr next;
} EftChainLink;


typedef struct EftChainStrand {
               Mtx44 mtx;
               u8 unk40[0x20];
               EftChainLink * __ptr32 __uptr head;
               s32 unk64;
               s32 flags;
               u8 unk6C[0x64];
} EftChainStrand;
# 118 "include/battle/eft_t.h"
typedef struct EftChainWork {
                EftChainArg arg;
                u8 unk40[0x100];
                EftChainStrand strand[16];
                Mtx44 rot;
                s32 flags;
                u8 type;
                u8 unkE85[0xB];
                s32 unkE90;
                u8 unkE94[0xC];
                f32 unkEA0;
                f32 unkEA4;
                u8 unkEA8[0xC];
                f32 pitch;
                f32 yaw;
                u8 unkEBC[0x54];
} EftChainWork;


typedef struct EftChainMgr {
              u8 * __ptr32 __uptr buf;
              s32 unk4;
} EftChainMgr;




typedef struct EftRayArg {
               EftTVec pos;
               s32 color[4];
               f32 life;
               f32 length;
               f32 width;
               f32 inner;
               f32 jitter;
               s32 mode;
               u32 count;
               s32 objId;
               s32 blend;
               s32 space;
               s32 delay;
               s32 fadeFrames;
               s32 autoKill;
               s32 unk54[3];
} EftRayArg;

typedef struct EftRay {
               u8 r, g, b, a;
               f32 angle;
               f32 length;
               f32 unkC;
               f32 width;
               f32 offset;
} EftRay;
# 188 "include/battle/eft_t.h"
typedef struct EftRayWork {
                EftRay ray[48];
                EftTVec pos;
                EftTVec scale;
                Mtx44 mtx;
                f32 shrink;
                f32 life;
                f32 alpha;
                f32 alphaStep;
                f32 inner;
                f32 jitter;
                s32 alphaRange;
                s32 count;
                s32 blend;
                s32 space;
                u32 mode;
                s32 objId;
                s32 delay;
                s32 flags;
                u8 type;
                u8 unk519[7];
} EftRayWork;


typedef struct EftRayMgr {
                EftTTex tex[32];
                s32 texCount;
                s32 unk204;
                EftTTaskList * __ptr32 __uptr list;
                s32 unk20C;
} EftRayMgr;


typedef struct EftTClipVtx {
               EftTVec pos;
               EftTVec st;
               EftTVec col;
} EftTClipVtx;


typedef struct EftTXyzf {
    u64 x : 16;
    u64 y : 16;
    u64 z : 24;
    u64 f : 8;
} EftTXyzf;

typedef struct EftTGsVtx {
               u8 rgba[4];
               f32 q;
               f32 s;
               f32 t;
               EftTXyzf xyz;
} EftTGsVtx;


typedef struct EftTQuadPkt {
               u32 tag;
               u32 next;
               u32 vif0;
               u32 vif1;
               u64 gif0;
               u64 gif1;
               u64 prim;
               u64 tex0;
               EftTGsVtx v[4];
} EftTQuadPkt;




typedef struct EftStreakDef {
               f32 widthMin;
               f32 widthRange;
               f32 lengthMin;
               f32 lengthRange;
               f32 lifeMin;
               f32 lifeRange;
               f32 delayMax;
               u8 unk1C[4];
               f32 startDelay;
               f32 fadeFrames;
               f32 posMin;
               f32 posRange;
               f32 speedMin;
               f32 speedRange;
               f32 spread;
               f32 hole;
               s32 endMode;
               s32 space;

               u8 blend;
               u8 count;
} EftStreakDef;

typedef struct EftStreak {
               EftTVec color;
               f32 width;
               f32 length;
               f32 pos;
               f32 speed;
               f32 offset;
               f32 time;
               f32 life;
               f32 delay;
               s32 flags;
               struct EftStreak * __ptr32 __uptr next;
               s32 unk38[2];
} EftStreak;
# 315 "include/battle/eft_t.h"
typedef struct EftStreakArg {
               EftStreakDef * __ptr32 __uptr def;
               EftTVec * __ptr32 __uptr colors;
               f32 angle;
               s32 kind;
               s32 color;
               s32 objId;
               f32 seconds;
} EftStreakArg;


typedef struct EftStreakWork {
               EftStreakDef * __ptr32 __uptr def;
               EftTVec * __ptr32 __uptr colors;
               EftTTex tex;
               EftTTex tex2;
               u8 unk28[8];
               EftTVec pos;
               EftTVec axis;
               f32 angle;
               f32 cover;
               f32 timer;
               f32 startDelay;
               f32 fade;
               f32 alpha;
               u8 spawned;
               u8 type;
               u8 color;
               u8 objId;
               s32 flags;
               EftStreak * __ptr32 __uptr head;
               EftStreak * __ptr32 __uptr tail;
               s32 unk78[2];
} EftStreakWork;


typedef struct EftStreakMgr {
                 EftTTex tex[8];

                 s32 texCount;
                 s32 flags;
                 void * __ptr32 __uptr list;
                 EftStreakDef * __ptr32 __uptr def[10];
                 EftTVec * __ptr32 __uptr colors;
                 s32 unkB8[2];
                 EftStreak pool[360];
                 u32 next;
                 s32 unk5AC4[3];
} EftStreakMgr;


typedef struct EftStreakRoot {
              EftStreakMgr * __ptr32 __uptr mgr;
} EftStreakRoot;



typedef struct EftTShotFxReq {
              s32 objId;
              s32 frameA;
              s32 frameB;
              s32 flags;
} EftTShotFxReq;


typedef struct EftTShotFxMgr {
               EftTShotFxReq * __ptr32 __uptr req;
               u8 * __ptr32 __uptr lines;
               u8 unk8[0x48];
               EftTTex * __ptr32 __uptr tex;
               u8 unk54[0xC];
} EftTShotFxMgr;
# 3 "/src/port/build/gen/src/src/battle/eft_t_b.c" 2
# 1 "include/sys/gfx_ot.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/gfx_ot.h" 2
# 19 "include/sys/gfx_ot.h"
typedef struct OtPrim {
               u16 qwc;
               u16 tagId;
               struct OtPrim * __ptr32 __uptr next;
               u32 vif[2];
} OtPrim;


typedef struct OtEntry {
               OtPrim * __ptr32 __uptr head;
               OtPrim * __ptr32 __uptr tail;
} OtEntry;


typedef struct OtSlot {
               OtEntry layer[2];
} OtSlot;


typedef struct Ot {
               OtSlot * __ptr32 __uptr slots[3];
               s32 unkC;
               u64 alpha1[2];
               u64 alpha2[2];
               void * __ptr32 __uptr headBuf[2];
               void * __ptr32 __uptr buf;
               s32 cur;
               s32 bufSize;
               s32 unk44;
} Ot;

extern Ot * __ptr32 __uptr gOt;
extern OtPrim * __ptr32 __uptr gOtHead;
extern OtPrim * __ptr32 __uptr gOtTail;
extern u32 * __ptr32 __uptr gOtCur;
extern OtSlot * __ptr32 __uptr gOtFirst;
extern OtSlot * __ptr32 __uptr gOtZ;
extern OtSlot * __ptr32 __uptr gOtLast;

void Ot_Init(void);
void Ot_Term(void);
void Ot_SetDefaultAlpha(void);
void Ot_ResetCursor(void);
s32 Ot_Reset(void);
s32 Ot_ResetEntries(OtEntry *entry, s32 count);
void Ot_SetLayerAlpha(s32 layer, u64 *alpha);
void Ot_Add(OtPrim *prim, OtEntry *entry);
void Ot_AddChain(OtPrim *first, OtPrim *last, OtEntry *entry);
void Ot_Link(OtEntry *entry, s32 count);
s32 Ot_Draw(void);
s32 Ot_Send(void);
void Ot_AddEnv(s32 test);
void Ot_AddRestoreEnv(void);
s32 Ot_Stub102C60(void);
s32 Ot_Stub102C68(void);
s32 Ot_GetCapacity(void);
void Ot_SetBuffer(void *buf, s32 size);
void Ot_InitLayers(void);
void Ot_FreeLayers(void);
OtPrim *Ot_NewHead(s32 layer);
void Ot_BuildHeads(s32 layer);
s32 Ot_Align64(s32 size);
# 4 "/src/port/build/gen/src/src/battle/eft_t_b.c" 2
# 20 "/src/port/build/gen/src/src/battle/eft_t_b.c"
extern EftTCamView * __ptr32 __uptr gBtlCamView;

extern void *memset(void *dst, s32 c, u32 n);
extern f32 Rand_FloatRange(f32 a, f32 b);

extern void Vec4_Set(Vec4 *dst, f32 x, f32 y, f32 z, f32 w);
extern void Vec4_Copy(Vec4 *dst, Vec4 *src);
extern void Vec3_Add(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec3_Sub(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec3_Scale(Vec4 *dst, Vec4 *src, f32 scale);
extern void Vec3_Normalize(Vec4 *dst, Vec4 *src);
extern f32 Vec3_Length(Vec4 *v);
extern void Mtx_StoreIdentity(Mtx44 *m);
extern void Mtx_MulVec4(Vec4 *dst, Mtx44 *m, Vec4 *src);
extern void Mtx_Translate(Mtx44 *dst, Mtx44 *src, Vec4 *pos);
extern void Mtx_Mul(Mtx44 *dst, Mtx44 *a, Mtx44 *b);
extern void Mtx_InverseRT(Mtx44 *dst, Mtx44 *src);
extern void Mtx_RotateZ(Mtx44 *dst, Mtx44 *src, f32 angle);
extern void Vu0Cur_Push(void);
extern void Vu0Cur_Pop(void);
extern void Vu0Cur_LoadMtx(Mtx44 *m);
extern void ClipVtx_Set(EftTClipVtx *out, Vec4 *pos, Vec4 *st, Vec4 *col);
extern void Vec3_Div(Vec4 *dst, Vec4 *src, f32 div);
extern void Vec4_ToInt(EftTIVec *dst, Vec4 *src);
extern s32 Mtx_ProjectPoint(EftTIVec *out, Mtx44 *m, Vec4 *pos);
extern void Vec3_ScaleAdd(Vec4 *dst, Vec4 *dir, Vec4 *pos, f32 scale);

extern s32 BtlPool_GetCurrent(void);
extern void *BtlPool_Alloc(s32 slot, s32 size);
extern void BtlPool_Free(s32 slot, void *ptr);
extern s32 *BtlScene_GetCommonEntry(s32 idx);
extern s32 BtlScene_IsEffectStopped(s32 objId, s32 type);
extern void *BtlTask_CreateChildList(EftTTask *task, s32 count, s32 workSize);
extern EftTTask *BtlTaskList_AddTail(void *list, void *cls, void *arg);
extern void BtlTask_SetDead(EftTTask *task);
extern u64 EftVram_AddImage(EftTTex *tex, s32 a, s32 b);
extern u64 EftVram_AddClut(EftTTex *tex);
extern void EftTexSet_Load8(void *tex, s32 *entry);

extern s32 EftCam_IsActive(void);
extern void EftGfx_DrawPolyScaledZ(EftTClipVtx *v, s32 blend, s32 a2, s32 a3, s32 a4, s32 a5, u64 tex0, f32 scale);

extern void BtlCharApi_GetNodePos(s32 objId, s32 node, Vec4 *out);
extern s32 BtlCharApi_GetOpponentObjId(s32 objId);
extern f32 BtlCharApi_GetHeight(s32 objId);
extern s32 BtlCharApi_IsInTechnique(s32 objId);

extern void * __ptr32 __uptr gEftStreakClass[6];

extern EftStreakRoot * __ptr32 __uptr gEftStreak;

void EftStreak_Update(EftTTask *task);
void EftStreak_SpawnAll(EftStreakWork *w);
EftStreak *EftStreak_Alloc(void);
void EftStreak_Roll(EftStreak *s, EftStreakWork *w, f32 offset);
void EftStreak_Step(EftStreakWork *w);
void EftStreak_DrawWorld(Vec4 *corner, EftTVec uv0, EftTVec uv1, EftTVec color, s32 blend, s32 tex, s32 flag,
                         EftStreakMgr *mgr);
void EftStreak_DrawScreen(Vec4 *corner, EftTVec color, s32 blend, s32 segs, s32 z, u64 tex0);
void EftStreak_StepTexture(EftStreakWork *w);



void EftStreakMgr_Init(EftTTask *task) {
    s32 i = 0;

    gEftStreak = ({ __auto_type __r2l1 = (sizeof(EftStreakRoot)); __auto_type __r2l2 = (BtlPool_GetCurrent()); BtlPool_Alloc(__r2l2, __r2l1); });
    gEftStreak->mgr = 0;
    gEftStreak->mgr = ({ __auto_type __r2l3 = (sizeof(EftStreakMgr)); __auto_type __r2l4 = (BtlPool_GetCurrent()); BtlPool_Alloc(__r2l4, __r2l3); });
    memset(gEftStreak->mgr, 0, sizeof(EftStreakMgr));
    {
        s32 ids[10] = { 0x24F, 0x250, 0x251, 0x252, 0x253, 0x254, 0x255, 0x256, 0x257, 0x258 };

        do {
            gEftStreak->mgr->def[i] = (EftStreakDef * __ptr32 __uptr )BtlScene_GetCommonEntry(ids[i]);
            i++;
        } while (i < 10);
    }
    gEftStreak->mgr->colors = (EftTVec * __ptr32 __uptr )BtlScene_GetCommonEntry(0x24E);
    ({ __auto_type __r2l5 = (BtlScene_GetCommonEntry(0x24D)); __auto_type __r2l6 = (gEftStreak->mgr); EftTexSet_Load8(__r2l6, __r2l5); });
    gEftStreak->mgr->list = BtlTask_CreateChildList(task, 3, sizeof(EftStreakWork));
}


void EftStreakMgr_Update(EftTTask *task) {
    gEftStreak->mgr->flags = 0;
}


void EftStreakMgr_Reset(EftTTask *task) {
}


void EftStreakMgr_Term(EftTTask *task) {
    ({ __auto_type __r2l7 = (gEftStreak->mgr); __auto_type __r2l8 = (BtlPool_GetCurrent()); BtlPool_Free(__r2l8, __r2l7); });
    ({ __auto_type __r2l9 = (gEftStreak); __auto_type __r2l10 = (BtlPool_GetCurrent()); BtlPool_Free(__r2l10, __r2l9); });
    gEftStreak = 0;
}


void EftStreak_Init(EftTTask *task, EftStreakArg *arg) {
    EftStreakWork * __ptr32 __uptr w = task->work;
    EftStreakDef * __ptr32 __uptr def = arg->def;
    EftStreakMgr * __ptr32 __uptr mgr;

    memset(w, 0, sizeof(EftStreakWork));
    w->def = arg->def;
    w->colors = arg->colors;
    w->color = arg->color;
    w->objId = arg->objId;
    w->type = 2;
    w->startDelay = def->startDelay;
    w->fade = def->fadeFrames;
    w->alpha = 0x800000p-23f;
    w->angle = arg->angle;
    w->cover = 0x800000p-23f;
    w->timer = arg->seconds * 0xf00000p-19f;
    w->head = 0;
    w->tail = 0;
    mgr = gEftStreak->mgr;
    w->tex = mgr->tex[0];
    w->tex2 = ((EftTTex * __ptr32 __uptr )mgr)[w->color];
    switch (def->space) {
        case 2:
        case 3:
            w->flags |= 0x100;
            break;
        case 0:
        case 1:
            w->flags |= 0x200;
            break;
    }
    switch (def->space) {
        case 1:
        case 3:
            w->flags |= 0x400;
            break;
    }
    w->flags |= 0x002;
}



void EftStreak_Update(EftTTask *task) {
    EftStreakWork * __ptr32 __uptr w = task->work;
    EftStreakDef * __ptr32 __uptr def = w->def;

    if (!BtlScene_IsEffectStopped(w->objId, w->type)) {
        if (0x0p0f <= w->startDelay) {
            w->startDelay -= 0x800000p-23f;
        } else {
            switch (def->endMode) {
                case 1: {
                    s32 hit = BtlCharApi_IsInTechnique(w->objId) != 0;

                    if (BtlCharApi_GetOpponentObjId(w->objId) >= 0) {
                        if (BtlCharApi_IsInTechnique(BtlCharApi_GetOpponentObjId(w->objId))) {
                            hit = 1;
                        }
                    }
                    if (hit) {
                        w->flags |= 0x008;
                    }
                    break;
                }
                case 2:
                    if (EftCam_IsActive()) {
                        w->flags |= 0x008;
                    }
                    break;
            }
            if (!(w->flags & 0x004)) {
                EftStreak_SpawnAll(w);
            }
            if (w->flags & 0x004) {
                f32 t = w->fade / def->fadeFrames;

                f32 a;

                if (t < 0x0p0f) {
                    a = 0x0p0f;
                } else if (0x800000p-23f < t) {
                    a = 0x800000p-23f;
                } else {
                    a = t;
                }
                w->alpha = a;
                w->fade -= 0x800000p-23f;
                if (w->fade < 0x0p0f) {
                    w->flags |= 0x008;
                }
            }
            EftStreak_Step(w);
            if (0x0p0f < w->timer) {
                w->timer -= 0x800000p-23f;
                if (w->timer < 0x0p0f) {
                    w->flags |= 0x004;
                }
            }
        }
        if (w->flags & 0x008) {
            w->flags &= ~0x002;
            BtlTask_SetDead(task);
        }
    }
    if (!(w->flags & 0x008)) {
        EftStreak_StepTexture(w);
    }
}


void EftStreak_PostUpdate(EftTTask *task) {
}
# 255 "/src/port/build/gen/src/src/battle/eft_t_b.c"
void EftStreak_Draw(EftTTask *task) {
    EftStreakWork * __ptr32 __uptr w = task->work;
    EftStreakDef * __ptr32 __uptr def = w->def;
    EftStreakMgr * __ptr32 __uptr mgr = gEftStreak->mgr;
    Mtx44 frame = { 0 };
    Vec4 node = { 0 };
    Mtx44 camInv = { 0 };
    EftTVec dir = { 0x0p0f, 0x0p0f, 0x800000p-23f, 0x800000p-23f };
    Vec4 center = { 0 };
    EftTIVec scr = { 0 };
    Vec4 d = { 0 };
    f32 dist = 0x0p0f;

    Mtx_StoreIdentity(&frame);
    Mtx_InverseRT(&camInv, &gBtlCamView->view);
    Vec4_Set((Vec4 * __ptr32 __uptr )camInv.m[3], 0x0p0f, 0x0p0f, 0x0p0f, 0x800000p-23f);
    Mtx_MulVec4((Vec4 * __ptr32 __uptr )&dir, &camInv, (Vec4 * __ptr32 __uptr )&dir);
    Vec3_Normalize((Vec4 * __ptr32 __uptr )&dir, (Vec4 * __ptr32 __uptr )&dir);
    if (!(w->flags & 0x800)) {
        if (w->flags & 0x400) {
            BtlCharApi_GetNodePos(w->objId, 3, &node);
            Vec3_Sub(&d, &node, &gBtlCamView->pos);
            dist = Vec3_Length(&d);
            dist += BtlCharApi_GetHeight(w->objId) * 0x800000p-24f;
        } else {
            dist = 0xf00000p-19f;
        }
        Vec3_ScaleAdd(&center, (Vec4 * __ptr32 __uptr )&dir, &gBtlCamView->pos, dist);
    } else {
        Vec4_Copy(&center, (Vec4 * __ptr32 __uptr )&w->pos);
    }
    Mtx_ProjectPoint(&scr, &gBtlCamView->screen, &center);
    if (w->flags & 0x200) {
        Mtx_Mul(&frame, &frame, &camInv);
        Vec4_Copy((Vec4 * __ptr32 __uptr )frame.m[3], &center);
    } else {
        if (scr.z < 0) {
            return;
        }
        frame.m[3][0] = (scr.x - 0x7000) >> 4;
        frame.m[3][1] = (scr.y - 0x7200) >> 4;
        frame.m[3][2] = 0x0p0f;
        frame.m[3][3] = 0x800000p-23f;
    }
    Vu0Cur_Push();
    Vu0Cur_LoadMtx(&gBtlCamView->screen);
    {
        Vec4 base[4] = { 0 };
        Vec4 corner[4] = { 0 };
        Vec4 along = { 0 };
        Vec4 across = { 0 };
        Vec4 uv[2] = { 0 };
        Mtx44 m = { 0 };
        EftStreak * __ptr32 __uptr s;
        s32 j;

        Vec4_Set(&base[0], (-0x800000p-24f), (-0x800000p-24f), 0x0p0f, 0x800000p-23f);
        Vec4_Set(&base[1], (-0x800000p-24f), 0x800000p-24f, 0x0p0f, 0x800000p-23f);
        Vec4_Set(&base[2], 0x800000p-24f, (-0x800000p-24f), 0x0p0f, 0x800000p-23f);
        Vec4_Set(&base[3], 0x800000p-24f, 0x800000p-24f, 0x0p0f, 0x800000p-23f);
        Vec4_Set(&uv[0], 0x0p0f, 0x0p0f, 0x0p0f, 0x800000p-23f);
        Vec4_Set(&uv[1], 0x800000p-23f, 0x0p0f, 0x800000p-23f, 0x800000p-23f);
        for (s = w->head; s != 0; s = s->next) {
            if (s->flags & 0x10) {
                Mtx_StoreIdentity(&m);
                Vec4_Set((Vec4 * __ptr32 __uptr )&w->axis, 0x800000p-23f, 0x0p0f, 0x0p0f, 0x800000p-23f);
                Vec3_Scale(&along, (Vec4 * __ptr32 __uptr )&w->axis, s->pos);
                Vec4_Set(&across, 0x0p0f, s->offset, 0x0p0f, 0x800000p-23f);
                Mtx_Translate(&m, &m, &across);
                Mtx_Translate(&m, &m, &along);
                Mtx_RotateZ(&m, &m, w->angle);
                for (j = 0; j < 4; j++) {
                    corner[j].x = base[j].x * s->width;
                    corner[j].y = base[j].y * s->length;
                    corner[j].z = base[j].z;
                    corner[j].w = 0x800000p-23f;
                    Mtx_MulVec4(&corner[j], &m, &corner[j]);
                    Mtx_MulVec4(&corner[j], &frame, &corner[j]);
                }
                if (w->flags & 0x200) {
                    s32 f = w->flags & 0x400;

                    f = f == 0;

                    if (w->flags & 0x800) {
                        f = 0;
                    }
                    EftStreak_DrawWorld(corner, *(EftTVec * __ptr32 __uptr )&uv[0], *(EftTVec * __ptr32 __uptr )&uv[1], s->color, def->blend, 0,
                                        f, mgr);
                } else {
                    EftStreak_DrawScreen(corner, s->color, def->blend, 4,
                                         (w->flags & 0x400) ? scr.z : 0xFFFFFF, mgr->tex[0].tex0);
                }
            }
        }
    }
    Vu0Cur_Pop();
}







void EftStreak_Reset(EftTTask *task) {
    EftStreakWork * __ptr32 __uptr w = task->work;

    w->flags &= ~0x002;
    BtlTask_SetDead(task);
}


void EftStreak_Term(EftTTask *task) {
    EftStreakWork * __ptr32 __uptr w = task->work;
    EftStreak * __ptr32 __uptr s;

    for (s = w->head; s != 0; s = s->next) {
        s->flags = 0;
    }
    memset(w, 0, sizeof(EftStreakWork));
}


void EftStreak_SpawnAll(EftStreakWork *w) {
    EftStreakDef * __ptr32 __uptr def = w->def;
    f32 gap = def->spread / (f32)def->count;

    if (w->spawned < def->count) {
        do {
            EftStreak * __ptr32 __uptr s = EftStreak_Alloc();

            if (s == 0) {
                break;
            }
            EftStreak_Roll(s, w, def->spread * 0x800000p-24f - gap * (f32)w->spawned);
            s->next = 0;
            s->flags = 0x02;
            if (w->head == 0) {
                w->head = s;
                w->tail = s;
            } else {
                w->tail->next = s;
                w->tail = s;
            }
            w->spawned++;
        } while (w->spawned < def->count);
    }
}


EftStreak *EftStreak_Alloc(void) {
    u32 i;

    if (gEftStreak->mgr->next >= 360) {
        gEftStreak->mgr->next = 0;
    }
    i = gEftStreak->mgr->next;
    do {
        EftStreak * __ptr32 __uptr s = &gEftStreak->mgr->pool[i];

        i++;
        if (i >= 360) {
            i = 0;
        }
        if (s->flags == 0) {
            gEftStreak->mgr->next = i;
            return s;
        }
    } while (i != gEftStreak->mgr->next);
    return 0;
}


void EftStreak_Roll(EftStreak *s, EftStreakWork *w, f32 offset) {
    EftStreakDef * __ptr32 __uptr def = w->def;

    Vec4_Copy((Vec4 * __ptr32 __uptr )&s->color, (Vec4 * __ptr32 __uptr )&w->colors[w->color]);
    s->width = Rand_FloatRange(def->widthMin, def->widthMin + def->widthRange);
    s->length = Rand_FloatRange(def->lengthMin, def->lengthMin + def->lengthRange);
    s->pos = Rand_FloatRange(def->posMin, def->posMin + def->posRange);
    s->speed = Rand_FloatRange(def->speedMin, def->speedMin + def->speedRange);
    s->life = Rand_FloatRange(def->lifeMin, def->lifeMin + def->lifeRange) * 0xf00000p-19f;
    s->time = 0x0p0f;
    s->delay = Rand_FloatRange(s->time, def->delayMax);
    s->offset = offset;
}



void EftStreak_Step(EftStreakWork *w) {
    EftStreakDef * __ptr32 __uptr def = w->def;
    EftTVec * __ptr32 __uptr colors;
    EftStreak * __ptr32 __uptr s;
    f32 half = 0x0p0f;
    f32 a;
    f32 in;
    f32 hole;
    f32 r;

    colors = w->colors;
    hole = def->hole * w->cover;
    a = 0x800000p-23f;
    in = 0xccccccp-25f;
    if (hole < half) {
        r = half;
    } else if (a < hole) {
        r = a;
    } else {
        r = hole;
    }
    half = def->spread * r * 0x800000p-24f;
    for (s = w->head; s != 0; s = s->next) {
        if (0x0p0f < s->delay) {
            s->delay -= 0x800000p-23f;
            continue;
        }
        s->pos += s->speed;
        if (0x0p0f < s->life) {
            f32 t = s->time / s->life;

            if (t < in) {
                f32 x = t / in;

                if (x < 0x0p0f) {
                    a = 0x0p0f;
                } else {
                    a = x;
                    if (0x800000p-23f < a) {
                        a = 0x800000p-23f;
                    }
                }
            } else {
                f32 x = 0x800000p-23f - (t - in) / (0x800000p-23f - in);


                if (x < 0x0p0f) {
                    a = 0x0p0f;
                } else {
                    a = 0x800000p-23f;
                    if (!(a < x)) {
                        a = x;
                    }
                }
            }
            s->time += 0x800000p-23f;
            if (s->life <= s->time) {
                s->flags |= 0x80;
            }
        }
        s->color.w = colors[w->color].w * w->alpha * a;
        if ((s->offset < half && -half < s->offset) || s->color.w <= 0x0p0f) {
            s->flags &= ~0x10;
        } else {
            s->flags |= 0x10;
        }
        if (s->flags & 0x80) {
            EftStreak_Roll(s, w, s->offset);
            s->flags = 0x02;
        }
    }
}


void EftStreak_DrawWorld(Vec4 *corner, EftTVec uv0, EftTVec uv1, EftTVec color, s32 blend, s32 tex, s32 flag,
                         EftStreakMgr *mgr) {
    Vec4 p[4];
    Vec4 st[4];
    EftTClipVtx tri[9];

    Vec4_Set(&st[0], uv0.x, uv0.y, 0x800000p-23f, 0x800000p-23f);
    Vec4_Set(&st[1], uv0.z, uv0.w, 0x800000p-23f, 0x800000p-23f);
    Vec4_Set(&st[2], uv1.x, uv1.y, 0x800000p-23f, 0x800000p-23f);
    Vec4_Set(&st[3], uv1.z, uv1.w, 0x800000p-23f, 0x800000p-23f);
    Vec4_Copy(&p[0], &corner[0]);
    Vec4_Copy(&p[1], &corner[1]);
    Vec4_Copy(&p[2], &corner[2]);
    Vec4_Copy(&p[3], &corner[3]);
    ClipVtx_Set(&tri[0], &p[0], &st[0], (Vec4 * __ptr32 __uptr )&color);
    ClipVtx_Set(&tri[1], &p[1], &st[1], (Vec4 * __ptr32 __uptr )&color);
    ClipVtx_Set(&tri[2], &p[2], &st[2], (Vec4 * __ptr32 __uptr )&color);
    EftGfx_DrawPolyScaledZ(tri, blend, 1, 0, flag, 0, mgr->tex[tex].tex0, 0x800000p-22f);
    ClipVtx_Set(&tri[0], &p[1], &st[1], (Vec4 * __ptr32 __uptr )&color);
    ClipVtx_Set(&tri[1], &p[2], &st[2], (Vec4 * __ptr32 __uptr )&color);
    ClipVtx_Set(&tri[2], &p[3], &st[3], (Vec4 * __ptr32 __uptr )&color);
    EftGfx_DrawPolyScaledZ(tri, blend, 1, 0, flag, 0, mgr->tex[tex].tex0, 0x800000p-22f);
}


static inline void EftTOt_Add(OtPrim *p, s32 z, s32 layer) {
    OtEntry * __ptr32 __uptr e;

    if (layer >= 2) {
        layer -= 2;
    }
    if (z < 0) {
        e = &gOtZ[0].layer[layer];
    } else if (z >= 0x1000) {
        e = &gOtZ[0xFFF].layer[layer];
    } else {
        e = &gOtZ[z].layer[layer];
    }
    e->tail->next = p;
    e->tail = p;
}
# 585 "/src/port/build/gen/src/src/battle/eft_t_b.c"
void EftStreak_DrawScreen(Vec4 *corner, EftTVec color, s32 blend, s32 segs, s32 z, u64 tex0) {
    Vec4 d[2] = { 0 };
    Vec4 p[4] = { 0 };
    EftTIVec scr[4] = { 0 };
    EftTIVec col = { 0 };
    Vec4 uv[2] = { { 0x0p0f, 0x0p0f, 0x0p0f, 0x800000p-23f }, { 0x800000p-23f, 0x0p0f, 0x800000p-23f, 0x800000p-23f } };
    Vec4 t = { 0 };
    f32 step[2] = { 0 };
    f32 fsegs = segs;
    s32 slot = 0;
    EftTQuadPkt * __ptr32 __uptr q;
    s32 zz;
    Vec4 * __ptr32 __uptr c3;
    Vec4 * __ptr32 __uptr c1 = corner + 1;

    Vec3_Sub(&d[0], &corner[0], c1);
    c3 = corner + 2;
    corner += 3;
    Vec3_Sub(&d[1], c3, corner);
    Vec3_Div(&d[0], &d[0], fsegs);
    Vec3_Div(&d[1], &d[1], fsegs);
    Vec4_Copy(&p[1], c1);
    Vec4_Copy(&p[3], corner);
    p[3].w = 0x800000p-23f;
    p[2].w = 0x800000p-23f;
    p[1].w = 0x800000p-23f;
    p[0].w = 0x800000p-23f;
    Vec4_ToInt(&col, (Vec4 * __ptr32 __uptr )&color);
    t.y = uv[0].w;
    t.w = uv[1].w;
    step[0] = (uv[0].y - uv[0].w) / fsegs;
    step[1] = (uv[1].y - uv[1].w) / fsegs;
    if (z != 0xFFFFFF) {
        slot = z >> 8;
        zz = slot << 8;
    } else {
        zz = 0xFFFFFF;
    }
    if (segs > 0) do {
        Vec3_Add(&p[0], &p[1], &d[0]);
        Vec3_Add(&p[2], &p[3], &d[1]);
        t.x = t.y + step[0];
        t.z = t.w + step[1];
        Vec4_ToInt(&scr[0], &p[0]);
        Vec4_ToInt(&scr[1], &p[1]);
        Vec4_ToInt(&scr[2], &p[2]);
        Vec4_ToInt(&scr[3], &p[3]);
        q = (EftTQuadPkt * __ptr32 __uptr )gOtCur;
        gOtCur = (u32 * __ptr32 __uptr )(q + 1);
        q->prim = 0x5C;
        q->tag = 0x20000008;
        q->vif0 = 0x10000000;
        q->vif1 = 0x50000008;
        q->gif0 = 0xE400000000008001;
        q->gif1 = 0x42142142142160;
        q->next = 0;
        q->v[0].rgba[0] = col.x;
        q->v[0].rgba[1] = col.y;
        q->v[0].rgba[2] = col.z;
        q->v[0].rgba[3] = col.w;
        q->v[0].q = 0x800000p-23f;
        q->v[1].rgba[0] = col.x;
        q->v[1].rgba[1] = col.y;
        q->v[1].rgba[2] = col.z;
        q->v[1].rgba[3] = col.w;
        q->v[1].q = 0x800000p-23f;
        q->v[2].rgba[0] = col.x;
        q->v[2].rgba[1] = col.y;
        q->v[2].rgba[2] = col.z;
        q->v[2].rgba[3] = col.w;
        q->v[2].q = 0x800000p-23f;
        q->v[3].rgba[0] = col.x;
        q->v[3].rgba[1] = col.y;
        q->v[3].rgba[2] = col.z;
        q->v[3].rgba[3] = col.w;
        q->v[3].q = 0x800000p-23f;
        q->v[0].s = uv[0].x;
        q->v[0].t = t.x;
        q->v[1].s = uv[0].z;
        q->v[1].t = t.y;
        q->v[2].s = uv[1].x;
        q->v[2].t = t.z;
        q->v[3].s = uv[1].z;
        q->v[3].t = t.w;
        q->v[0].xyz.x = (u16)scr[0].x * 16 + 0x7000;
        q->v[0].xyz.y = (u16)scr[0].y * 16 + 0x7200;
        q->v[0].xyz.z = zz;
        q->v[0].xyz.f = 0xFF;
        q->v[1].xyz.x = (u16)scr[1].x * 16 + 0x7000;
        q->v[1].xyz.y = (u16)scr[1].y * 16 + 0x7200;
        q->v[1].xyz.z = zz;
        q->v[1].xyz.f = 0xFF;
        q->v[2].xyz.x = (u16)scr[2].x * 16 + 0x7000;
        q->v[2].xyz.y = (u16)scr[2].y * 16 + 0x7200;
        q->v[2].xyz.z = zz;
        q->v[2].xyz.f = 0xFF;
        q->v[3].xyz.x = (u16)scr[3].x * 16 + 0x7000;
        q->v[3].xyz.y = (u16)scr[3].y * 16 + 0x7200;
        q->tex0 = tex0;
        q->v[3].xyz.z = zz;
        q->v[3].xyz.f = 0xFF;
        EftTOt_Add((OtPrim * __ptr32 __uptr )q, slot, blend);
        Vec4_Copy(&p[1], &p[0]);
        Vec4_Copy(&p[3], &p[2]);
        t.y = t.x;
        t.w = t.z;
    } while (--segs != 0);
}







void EftStreak_StepTexture(EftStreakWork *w) {
    EftStreakMgr * __ptr32 __uptr mgr = gEftStreak->mgr;

    if (!(mgr->flags & 1)) {
        u64 tex0 = EftVram_AddImage(&w->tex, 1, 0);

        tex0 |= (u64)EftVram_AddClut(&w->tex2) << 37;
        mgr->tex[0].tex0 = tex0;
        mgr->flags |= 1;
    }
}



EftTTask *EftStreak_Start(s32 objId, s32 kind, s32 color, f32 angle) {
    EftStreakArg arg;

    if (gEftStreak == 0) {
        return 0;
    }
    if (gEftStreak->mgr == 0) {
        return 0;
    }
    if (gEftStreak->mgr->list == 0) {
        return 0;
    }
    if (kind >= 10) {
        return 0;
    }
    arg.def = gEftStreak->mgr->def[kind];
    arg.colors = gEftStreak->mgr->colors;
    arg.objId = objId;
    arg.kind = kind;
    arg.angle = angle;
    arg.seconds = 0x0p0f;
    if (color < 7) {
        arg.color = color & 0xFF;
    } else if (color == 7) {
        arg.color = 1;
    } else {
        arg.color = 2;
    }
    return BtlTaskList_AddTail(gEftStreak->mgr->list, gEftStreakClass, &arg);
}




void EftStreak_Stop(EftTTask *task) {
    EftStreakWork * __ptr32 __uptr w;

    if (gEftStreak != 0 && gEftStreak->mgr != 0 && task != 0) {
        if (((task)->cls[0] == EftStreak_Update)) {
            w = task->work;
            if (w != 0) {
                if (w->flags & 0x002) {
                    w->flags |= 0x004;
                }
            }
        }
    }
}


void EftStreak_SetPos(EftTTask *task, EftTVec pos) {
    EftStreakWork * __ptr32 __uptr w;

    if (gEftStreak != 0 && gEftStreak->mgr != 0 && task != 0) {
        if (((task)->cls[0] == EftStreak_Update)) {
            w = task->work;
            if (w != 0) {
                if (w->flags & 0x002) {
                    Vec4_Copy((Vec4 * __ptr32 __uptr )&w->pos, (Vec4 * __ptr32 __uptr )&pos);
                    w->flags |= 0x800;
                }
            }
        }
    }
}


void EftStreak_SetCover(EftTTask *task, f32 cover) {
    EftStreakWork * __ptr32 __uptr w;

    if (gEftStreak != 0 && gEftStreak->mgr != 0 && task != 0) {
        if (((task)->cls[0] == EftStreak_Update)) {
            w = task->work;
            if (w != 0) {
                if (w->flags & 0x002) {
                    w->cover = cover;
                }
            }
        }
    }
}


s32 EftStreak_IsAlive(EftTTask *task) {
    EftStreakWork * __ptr32 __uptr w;

    if (gEftStreak == 0) {
        return 0;
    }
    if (gEftStreak->mgr == 0) {
        return 0;
    }
    if (task == 0) {
        return 0;
    }
    if (!((task)->cls[0] == EftStreak_Update)) {
        return 0;
    }
    w = task->work;
    if (w == 0) {
        return 0;
    }
    if (w->flags & 0x002) {
        return 1;
    }
    return 0;
}


void EftStreak_NopA(void) {
}

void EftStreak_NopB(void) {
}
