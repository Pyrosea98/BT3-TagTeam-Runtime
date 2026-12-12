# 1 "/tmp/bt3-base-armadura-rayos-20261209/port/build/gen/src/src/battle/eft_b.c"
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
# 1 "/tmp/bt3-base-armadura-rayos-20261209/port/build/gen/src/src/battle/eft_b.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/tmp/bt3-base-armadura-rayos-20261209/port/build/gen/src/src/battle/eft_b.c" 2
# 1 "include/battle/eft_b.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/eft_b.h" 2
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
# 6 "include/battle/eft_b.h" 2
# 28 "include/battle/eft_b.h"
typedef struct EftBTaskFlags {
    u8 dying : 1;
} EftBTaskFlags;


typedef struct EftBubbleChrFlags {
    u8 trail : 1;
    u8 bursting : 1;
} EftBubbleChrFlags;



typedef struct EftBTask {
               u8 flags;
               u8 state;
               u8 unk2[0x26];
               void * __ptr32 __uptr * __ptr32 __uptr cls;
               u8 unk2C[0xC];
               void * __ptr32 __uptr work;
               s32 unk3C;
} EftBTask;


typedef struct EftBTex {
               u64 tex0;
               struct EftBTexImg * __ptr32 __uptr img;
               s32 unkC;
} EftBTex;

typedef struct EftBTexImg {
               u8 unk0[0x10];
               s32 texBlocks;
               s32 clutBlocks;
} EftBTexImg;

typedef struct EftBTexSet {
                EftBTex tex[32];
                s32 count;
                s32 unk204;
} EftBTexSet;



typedef Vec4 EftBVec __attribute__((aligned(16)));
typedef Mtx44 EftBMtx __attribute__((aligned(16)));


typedef struct EftBIVec {
               s32 x;
               s32 y;
               s32 z;
               s32 w;
} __attribute__((aligned(16))) EftBIVec;




typedef struct EftBubbleChr {
               s32 objId;
               s32 unk4;
               f32 burst;
               u8 flags;
} EftBubbleChr;

typedef struct EftBubble {
               Vec4 pos;
               Vec4 vel;
               f32 drag;
               f32 size;
               f32 rot;
               f32 alpha;
               f32 alphaStep;
               f32 rise;
               f32 riseGrow;
               f32 phase;
               f32 amp;
               f32 phaseStep;
               s32 objId;
               s32 view;
               u8 r, g, b;
               u8 tex;
               u8 layer;
               s32 active;
               struct EftBubble * __ptr32 __uptr prev;
               struct EftBubble * __ptr32 __uptr next;
               u8 unk64[0xC];
} EftBubble;



typedef struct EftBubbleWork {
                EftBubbleChr * __ptr32 __uptr chr;
                EftBubble * __ptr32 __uptr pool;
                EftBubble * __ptr32 __uptr head;
                EftBubble * __ptr32 __uptr tail;
                s32 count;
                u8 unk14[0xC];
                Mtx44 camMtx;
                f32 camTimer[2];
                EftBTexSet tex;
} EftBubbleWork;



typedef struct EftStageScroll {
                u8 unk0[8];
                EftBTexSet tex;
                u8 model[0x90];
                f32 dirX;
                f32 dirY;
                f32 offX;
                f32 offY;
                f32 speed;
                f32 size;
                f32 unk2B8;
                f32 angle;
                s32 enabled;
                u8 unk2C4[0xC];
} EftStageScroll;




typedef struct EftGeyserParam {
               Vec4 pos;
               Vec4 base;
               Vec4 color;
               Vec4 curColor;
               f32 width;
               f32 height;
               f32 unk48;
               f32 unk4C;
               f32 sink;
               f32 scroll;
               s32 hold;
               s32 fade;
               s32 wait;
               u8 unk64[0xC];
} __attribute__((aligned(16))) EftGeyserParam;

typedef struct EftGeyser {
               EftGeyserParam init;
               EftGeyserParam cur;
               f32 alphaStep;
               f32 texV;
               EftBTexSet * __ptr32 __uptr tex;
               void * __ptr32 __uptr emitterA;
               void * __ptr32 __uptr emitterB;
               s32 delay;
               u8 unkF8[8];
} EftGeyser;


typedef struct EftGeyserRec {
               f32 x, y, z;
               f32 width;
               f32 height;
               f32 scroll;
               u16 hold;
               u16 fade;
               u16 wait;
               u8 r, g, b, a;
               u8 unk22[0xE];
} EftGeyserRec;

typedef struct EftGeyserMgr {
                void * __ptr32 __uptr list;
                s32 unk4;
                EftBTexSet tex;
} EftGeyserMgr;

extern EftBubbleWork * __ptr32 __uptr gEftBubble;
extern EftStageScroll * __ptr32 __uptr gEftStageScroll;
extern EftGeyserMgr * __ptr32 __uptr gEftGeyserMgr;

void EftPrim_DrawBillboard(Vec4 *pos, Vec4 *color, s32 layer, s32 noDepth, u64 tex0, f32 w, f32 h, f32 u0, f32 v0,
                           f32 u1, f32 v1, f32 rot, f32 zScale);
s32 EftPrim_IsOffScreen(s32 x, s32 y, s32 z);

s32 EftBubble_StartBurst(s32 objId);
void EftBubble_Add(EftBVec pos, EftBVec vel, f32 drag, f32 size, f32 alpha, f32 rot, f32 rise, f32 riseGrow, f32 phase,
                   f32 amp, u8 r, u8 g, u8 b, s32 objId, s32 view, u8 tex, f32 phaseStep, f32 life, u8 layer);

void EftStageScroll_Draw(void);

void *EftGeyser_Create(EftGeyserParam *param);
EftGeyser *EftGeyser_GetWork(EftBTask *task);
void EftGeyser_Kill(EftBTask *task);
# 3 "/tmp/bt3-base-armadura-rayos-20261209/port/build/gen/src/src/battle/eft_b.c" 2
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
# 4 "/tmp/bt3-base-armadura-rayos-20261209/port/build/gen/src/src/battle/eft_b.c" 2


extern f32 Port_WideFactor(void);
# 29 "/tmp/bt3-base-armadura-rayos-20261209/port/build/gen/src/src/battle/eft_b.c"
typedef struct EftBBattle {
                 u8 unk0[0x19F0];
                 u64 flags;
} EftBBattle;



typedef struct EftBView {
                Mtx44 world2view;
                Mtx44 world2view2;
                u8 unk80[0xC0];
                Mtx44 world2screen;
                u8 unk180[0xA0];
                Vec4 pos;
                f32 aspect;
                f32 screenDist;
                u8 unk238[0x28];
                Vec4 camPos;
                u8 unk270[0x20];
} EftBView;

typedef struct EftBCam {
                u8 layouts[0x720];
                EftBView views[2];
} EftBCam;


typedef struct EftBCommonRes {
               u8 unk0[0x24];
               u8 * __ptr32 __uptr stage;
} EftBCommonRes;


typedef struct EftBStage {
               u8 unk0[8];
               s32 flags;
} EftBStage;



typedef struct EftBCamAt {
                u8 layouts[0x720];
                EftBView view;
} EftBCamAt;


extern EftBView * __ptr32 __uptr gBtlCamView;
extern EftBCam * __ptr32 __uptr gBtlCam;
extern EftBCommonRes * __ptr32 __uptr gCommonRes;
extern EftBStage * __ptr32 __uptr gBtlStage;

extern void *memset(void *dst, s32 c, u32 n);
extern s32 Port_Rand(void);
extern f32 Port_sinf(f32 x);
extern f32 Port_cosf(f32 x);
extern f32 Mathf_SinFast(f32 angle);
extern f32 Mathf_CosFast(f32 angle);

extern void Vec4_Set(Vec4 *dst, f32 x, f32 y, f32 z, f32 w);
extern void Vec4_Copy(Vec4 *dst, Vec4 *src);
extern void Vec4_Add(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec3_Add(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec4_Sub(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec4_Scale(Vec4 *dst, Vec4 *src, f32 s);
extern void Vec3_Scale(Vec4 *dst, Vec4 *src, f32 s);
extern void Vec3_Cross(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec3_Normalize(Vec4 *dst, Vec4 *src);
extern f32 Vec3_Length(Vec4 *v);
extern void Mtx_StoreIdentity(Mtx44 *m);
extern void Mtx_MulVec4(Vec4 *dst, Mtx44 *m, Vec4 *src);
extern void Mtx_Mul(Mtx44 *dst, Mtx44 *a, Mtx44 *b);
extern void Mtx_Copy(Mtx44 *dst, Mtx44 *src);
extern void Mtx_InverseRT(Mtx44 *dst, Mtx44 *src);
extern void Mtx_RotateZ(Mtx44 *dst, Mtx44 *src, f32 angle);
extern void Mtx_RotateY(Mtx44 *dst, Mtx44 *src, f32 angle);
extern void Vu0Cur_Push(void);
extern void Vu0Cur_Pop(void);
extern void Vu0Cur_LoadMtx(Mtx44 *m);
extern s32 Vu0Cur_ProjectPoint(EftBIVec *out, Vec4 *pos);
extern s32 Vu0Cur_ProjectPoints(EftBIVec *out, Vec4 *pos, s32 count);
extern void ClipVtx_Set(void *out, Vec4 *pos, Vec4 *uv, Vec4 *color);
extern void Vec4_Mul(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec4_ToInt(EftBIVec *dst, Vec4 *src);
extern void Mtx_ProjectPoint(EftBIVec *out, Mtx44 *m, Vec4 *pos);
extern void Vec3_ScaleAdd(Vec4 *dst, Vec4 *dir, Vec4 *base, f32 s);
extern f32 EftMath_WrapAngle(f32 angle);
extern void EftGfx_UpdateClipPlanes(void);
extern void EftGfx_DrawPolyFixedZ(void *verts, s32 a1, s32 a2, s32 a3, s32 a4, s32 a5, u64 tex0, s32 z);
extern s32 EftStage_IsDrawOn(void);
extern f32 EftStage_GetTintScale(void);
extern void EftSteam_Stop(void *emitter);
extern void EftSteam_SetPaused(void *emitter, s32 on);
extern void EftSteam_SetPos(void *emitter, EftGeyser *work);
extern s32 EftWater_GetSurfaceY(f32 *outY);
extern void EftSmoke_Stop(void *emitter);
extern void EftSmoke_SetPos(void *emitter, EftGeyser *work);
extern void EftGeyser_StartSmoke(EftBTask *task);
extern void EftGeyser_StartSteam(EftBTask *task);
extern void Tex_Upload(EftBTexImg *img, s32 tbp, s32 cbp);
extern void EftMesh_Init(void *model, void *data);
extern void EftMesh_SetTex(void *model, EftBTexSet *tex);
extern void EftMesh_SetMtx(void *model, Mtx44 *m);
extern void EftMesh_SetClip(void *model, s32 on);
extern void EftMesh_SetRepeat(void *model, s32 on);
extern void EftMesh_SetUvOfs(void *model, f32 x, f32 y);
extern void EftMesh_SetUvScale(void *model, f32 size);
extern void EftMesh_DrawNow(void *model, s32 on);
extern void BtlTask_SetDead(void *task);
extern u64 EftVram_AddTex(EftBTex *tex, s32 a, s32 b);
extern void EftTexSet_Load32(EftBTexSet *set, void *pack);

extern EftBBattle *Battle_GetWork(void);
extern s32 Battle_IsSplitScreen(void);
extern s32 BtlStage_IsReady(void);
extern s32 BtlStage_GetFxResA(void);
extern EftGeyserRec *BtlStage_GetFxResA2(void);
extern s32 BtlPool_GetCurrent(void);
extern void *BtlPool_Alloc(s32 slot, s32 size);
extern void BtlPool_Free(s32 slot, void *ptr);
extern s32 *BtlScene_GetStageData(void);
extern s32 *BtlScene_GetPackEntry(s32 *base, s32 idx);
extern s32 BtlScene_GetPackEntrySize(s32 *base, s32 idx);
extern s32 BtlScene_IsSecondView(void);
extern s32 BtlScene_IsTimeStopped(void);
extern void *BtlTask_CreateChildList(void *task, s32 count, s32 workSize);
extern void *BtlTaskList_AddTail(void *list, void *cls, void *arg);
extern u64 *Dma_BeginDirect(void);
extern void Dma_EndDirect(u64 *end);

extern f32 BtlCharApi_GetHeight(s32 objId);
extern void BtlCharApi_GetPos(s32 objId, Vec4 *out);
extern void BtlCharApi_GetDir(s32 objId, Vec4 *out);
extern f32 BtlCharApi_GetSpeed(s32 objId);
extern void BtlCharApi_GetNodePos(s32 objId, s32 node, Vec4 *out);
extern s32 BtlCharApi_IsInWater(s32 objId);

extern Vec4 gEftBubbleZeroVel;
extern void * __ptr32 __uptr gEftGeyserClass[6];






void EftBubble_EmitBody(s32 objId, s32 chance, s32 view);
void EftBubble_EmitBurst(s32 objId, s32 count);
void EftBubble_EmitCamera(s32 view);
void EftBubble_UpdateChrs(void);
void EftBubble_UpdateTrail(EftBubbleChr *chr);
void EftBubble_UpdateBurst(EftBubbleChr *chr);
void EftBubble_UpdateAmbient(void);
EftBubble *EftBubble_AllocSlot(void);
void EftBubble_UpdateList(EftBubble * __ptr32 __uptr *head, EftBubble * __ptr32 __uptr *tail);
s32 EftBubble_Step(EftBubble *b);
void EftBubble_DrawList(EftBubble *b);
s32 EftBubble_IsOnScreen(EftBIVec v);
void EftBubble_RandDir(EftBVec v);
void EftBubble_DrawOne(EftBVec pos, EftBMtx m, f32 size, f32 rot, u8 r, u8 g, u8 b, u8 a, EftBTex *tex, u8 layer);
void EftBubble_SetTexMode(s32 a, s32 b);
void EftStageScroll_PlaceTextures(s32 tcc, s32 tfx);

static void stage_scroll_upload(EftBTexSet *set, s32 tcc, s32 tfx);

void EftStageScroll_Load(void);
void EftGeyser_Update(EftBTask *task);
void EftGeyser_Restart(EftBTask *task, EftGeyser *w);
void EftGeyser_DrawColumn(EftBTask *task);


typedef struct EftBXyzf {
    u64 x : 16;
    u64 y : 16;
    u64 z : 24;
    u64 f : 8;
} EftBXyzf;

typedef struct EftBRgbaq {
    u8 r, g, b, a;
    f32 q;
} EftBRgbaq;

typedef struct EftBSt {
    f32 s, t;
} EftBSt;


typedef struct EftBQuadPkt {
               u32 dmaTag;
               struct EftBQuadPkt * __ptr32 __uptr next;
               u32 vif0;
               u32 vif1;
               u64 gifTag;
               u64 regs;
               u64 prim;
               u64 tex0;
               EftBRgbaq rgbaq;
               EftBSt st0;
               EftBXyzf xyz0;
               EftBSt st1;
               EftBXyzf xyz1;
               EftBSt st2;
               EftBXyzf xyz2;
               EftBSt st3;
               EftBXyzf xyz3;
               u64 nop;
} EftBQuadPkt;


typedef struct EftBTriPkt {
               u32 dmaTag;
               struct EftBTriPkt * __ptr32 __uptr next;
               u32 vif0;
               u32 vif1;
               u64 gifTag;
               u64 regs;
               u64 prim;
               u64 tex0;
               EftBRgbaq rgbaq0;
               EftBSt st0;
               EftBXyzf xyz0;
               EftBRgbaq rgbaq1;
               EftBSt st1;
               EftBXyzf xyz1;
               EftBRgbaq rgbaq2;
               EftBSt st2;
               EftBXyzf xyz2;
               u64 nop;
} EftBTriPkt;


typedef struct EftBClampPkt {
               u32 dmaTag;
               struct EftBClampPkt * __ptr32 __uptr next;
               u32 vif0;
               u32 vif1;
               u64 gifTag;
               u64 regs;
               u64 clamp1;
               u64 clamp1Reg;
               u64 clamp2;
               u64 clamp2Reg;
} EftBClampPkt;


typedef struct EftBStripPkt {
               u32 dmaTag;
               struct EftBStripPkt * __ptr32 __uptr next;
               u32 vif0;
               u32 vif1;
               u64 gifTag;
               u64 regs;
               u64 prim;
               u64 tex0;
               EftBRgbaq rgbaq0;
               EftBSt st0;
               EftBXyzf xyz0;
               EftBRgbaq rgbaq1;
               EftBSt st1;
               EftBXyzf xyz1;
               EftBRgbaq rgbaq2;
               EftBSt st2;
               EftBXyzf xyz2;
               EftBRgbaq rgbaq3;
               EftBSt st3;
               EftBXyzf xyz3;
} EftBStripPkt;




void EftPrim_DrawBillboard(Vec4 *pos, Vec4 *color, s32 layer, s32 noDepth, u64 tex0, f32 w, f32 h, f32 u0, f32 v0,
                           f32 u1, f32 v1, f32 rot, f32 zScale) {
    Mtx44 m;
    Vec4 aspect;
    Vec4 a;
    Vec4 b;
    EftBIVec scr;
    EftBIVec ia;
    EftBIVec ib;
    f32 scale = gBtlCamView->screenDist;
    s32 sw;
    s32 sh;
    s32 z;
    s32 oz;
    s32 x0, y0, zz, x1, y1, x2, y2, x3, y3;
    s32 abe = 1;
    s32 ctx;
    s32 l;
    u32 alpha;
    EftBQuadPkt * __ptr32 __uptr p;
    OtEntry * __ptr32 __uptr e;


    ({ __auto_type __r2l1 = (0x800000p-23f); __auto_type __r2l2 = (0x800000p-23f); __auto_type __r2l3 = (0x955555p-23f * Port_WideFactor()); __auto_type __r2l4 = (0x800000p-23f); __auto_type __r2l5 = (&aspect); Vec4_Set(__r2l5, __r2l4, __r2l3, __r2l2, __r2l1); });



    pos->w = 0x800000p-23f;
    Vu0Cur_ProjectPoint(&scr, pos);
    sw = w;
    sh = h;
    scale *= 0x800000p-11f;
    z = scr.z >> 8;
    scale /= scr.w;
    sw = (sw * (s32)scale) >> 12;
    sh = (sh * (s32)scale) >> 12;
    if (sw < 2 || sh < 2) {
        return;
    }
    w = sw;
    h = sh;
    Vec4_Set(&a, w, h, 0x0p0f, 0x800000p-23f);
    Vec4_Set(&b, -w, h, 0x0p0f, 0x800000p-23f);
    Mtx_StoreIdentity(&m);
    Mtx_RotateZ(&m, &m, rot);
    Mtx_MulVec4(&a, &m, &a);
    Mtx_MulVec4(&b, &m, &b);
    Vec4_Mul(&a, &a, &aspect);
    Vec4_Mul(&b, &b, &aspect);
    Vec4_ToInt(&ia, &a);
    Vec4_ToInt(&ib, &b);
    if (EftPrim_IsOffScreen(scr.x - ia.x, scr.y - ia.y, scr.z)) {
        return;
    }
    if (EftPrim_IsOffScreen(scr.x + ib.x, scr.y + ib.y, scr.z)) {
        return;
    }
    if (EftPrim_IsOffScreen(scr.x - ib.x, scr.y - ib.y, scr.z)) {
        return;
    }
    if (EftPrim_IsOffScreen(scr.x + ia.x, scr.y + ia.y, scr.z)) {
        return;
    }
    if (noDepth) {
        scr.z = 0xFFFFFF;
    }
    p = (EftBQuadPkt * __ptr32 __uptr )gOtCur;
    gOtCur = (u32 * __ptr32 __uptr )(p + 1);
    x0 = scr.x - ia.x;
    y0 = scr.y - ia.y;
    x1 = scr.x + ib.x;
    y1 = scr.y + ib.y;
    x2 = scr.x - ib.x;
    y2 = scr.y - ib.y;
    x3 = scr.x + ia.x;
    y3 = scr.y + ia.y;
    zz = scr.z;
    if (p == 0) {
        return;
    }
    ctx = layer >= 2;
    p->prim = ((u64)abe << 6) | ((u64)ctx << 9) | 0x14;
    p->dmaTag = 0x20000007;
    p->vif0 = 0x10000000;
    p->vif1 = 0x50000007;
    p->gifTag = 0xC400000000008001;
    p->regs = 0xF42424242160 + (ctx << 4);
    p->next = 0;
    p->rgbaq.r = color->x;
    p->rgbaq.g = color->y;
    p->rgbaq.b = color->z;
    alpha = color->w;
    p->xyz0.x = x0;
    p->xyz0.y = y0;
    l = layer;
    p->xyz1.x = x1;
    p->xyz1.y = y1;
    p->xyz2.x = x2;
    p->xyz2.y = y2;
    p->xyz3.x = x3;
    p->xyz3.y = y3;
    oz = z * zScale;
    p->xyz0.z = zz;
    p->xyz1.z = zz;
    p->xyz2.z = zz;
    p->xyz3.z = zz;
    if (l >= 2) {
        l -= 2;
    }
    p->rgbaq.a = alpha;
    p->rgbaq.q = 0x800000p-23f;
    p->st0.s = u0;
    p->st0.t = v0;
    p->st1.s = u0;
    p->st1.t = v1;
    p->st2.s = u1;
    p->st2.t = v0;
    p->st3.s = u1;
    p->st3.t = v1;
    p->xyz0.f = 0xFF;
    p->xyz1.f = 0xFF;
    p->xyz2.f = 0xFF;
    p->xyz3.f = 0xFF;
    p->tex0 = tex0;
    if (oz < 0) {
        e = &gOtZ[0].layer[l];
    } else if (oz >= 0x1000) {
        e = &gOtZ[0xFFF].layer[l];
    } else {
        e = &gOtZ[oz].layer[l];
    }
    e->tail->next = (OtPrim * __ptr32 __uptr )p;
    e->tail = (OtPrim * __ptr32 __uptr )p;
}


typedef struct EftBVert {
               Vec4 pos;
               Vec4 uv;
               Vec4 color;
} EftBVert;



void EftPrim_DrawQuadDepth(Vec4 *pos, Vec4 *color, s32 arg2, s32 arg3, u64 tex0, f32 w, f32 h, f32 u0, f32 v0, f32 u1,
                           f32 v1, f32 rot) {
    EftBVert vert[9];
    Mtx44 m;
    Mtx44 inv;
    Vec4 corner[4];
    Vec4 uv[4];
    EftBIVec scr;
    s32 i;
    s32 z;

    Vec4_Set(&corner[0], -w, -h, 0x0p0f, 0x800000p-23f);
    Vec4_Set(&corner[1], w, -h, 0x0p0f, 0x800000p-23f);
    Vec4_Set(&corner[2], -w, h, 0x0p0f, 0x800000p-23f);
    Vec4_Set(&corner[3], w, h, 0x0p0f, 0x800000p-23f);
    Mtx_StoreIdentity(&m);
    Mtx_RotateZ(&m, &m, rot);
    Mtx_InverseRT(&inv, &gBtlCamView->world2view2);
    inv.m[3][2] = inv.m[3][1] = inv.m[3][0] = 0x0p0f;
    Mtx_Mul(&m, &inv, &m);
    for (i = 0; i < 4; i++) {
        Mtx_MulVec4(&corner[i], &m, &corner[i]);
        Vec3_Add(&corner[i], &corner[i], pos);
        corner[i].w = 0x800000p-23f;
    }
    Vu0Cur_ProjectPoint(&scr, pos);
    z = scr.z >> 8;
    if (scr.z >= 0) {
        Vec4_Set(&uv[0], u0, v0, 0x800000p-23f, 0x0p0f);
        Vec4_Set(&uv[1], u1, v0, 0x800000p-23f, 0x0p0f);
        Vec4_Set(&uv[2], u0, v1, 0x800000p-23f, 0x0p0f);
        Vec4_Set(&uv[3], u1, v1, 0x800000p-23f, 0x0p0f);
        for (i = 0; i < 2; i++) {
            ClipVtx_Set(&vert[0], &corner[i], &uv[i], color);
            ClipVtx_Set(&vert[1], &corner[i + 1], &uv[i + 1], color);
            ClipVtx_Set(&vert[2], &corner[i + 2], &uv[i + 2], color);
            EftGfx_DrawPolyFixedZ(vert, arg2, 0, 0, arg3, 0, tex0, z);
        }
    }
}






void EftPrim_DrawQuadDepthScaled(Vec4 *pos, Vec4 *color, f32 w, f32 h, f32 u0, f32 v0, f32 u1, f32 v1, f32 rot,
                                 s32 arg2, s32 arg3, u64 tex0, f32 zScale) {
    EftBVert vert[9];
    Mtx44 m;
    Mtx44 inv;
    Vec4 corner[4];
    Vec4 uv[4];
    EftBIVec scr;
    s32 i;
    s32 z;

    Vec4_Set(&corner[0], -w, -h, 0x0p0f, 0x800000p-23f);
    Vec4_Set(&corner[1], w, -h, 0x0p0f, 0x800000p-23f);
    Vec4_Set(&corner[2], -w, h, 0x0p0f, 0x800000p-23f);
    Vec4_Set(&corner[3], w, h, 0x0p0f, 0x800000p-23f);
    Mtx_StoreIdentity(&m);
    Mtx_RotateZ(&m, &m, rot);
    Mtx_InverseRT(&inv, &gBtlCamView->world2view2);
    inv.m[3][2] = inv.m[3][1] = inv.m[3][0] = 0x0p0f;
    Mtx_Mul(&m, &inv, &m);
    for (i = 0; i < 4; i++) {
        Mtx_MulVec4(&corner[i], &m, &corner[i]);
        Vec3_Add(&corner[i], &corner[i], pos);
        corner[i].w = 0x800000p-23f;
    }
    Vu0Cur_ProjectPoint(&scr, pos);
    z = scr.z >> 8;
    if (scr.z >= 0) {
        Vec4_Set(&uv[0], u0, v0, 0x800000p-23f, 0x0p0f);
        Vec4_Set(&uv[1], u1, v0, 0x800000p-23f, 0x0p0f);
        Vec4_Set(&uv[2], u0, v1, 0x800000p-23f, 0x0p0f);
        Vec4_Set(&uv[3], u1, v1, 0x800000p-23f, 0x0p0f);
        for (i = 0; i < 2; i++) {
            ClipVtx_Set(&vert[0], &corner[i], &uv[i], color);
            ClipVtx_Set(&vert[1], &corner[i + 1], &uv[i + 1], color);
            ClipVtx_Set(&vert[2], &corner[i + 2], &uv[i + 2], color);
            EftGfx_DrawPolyFixedZ(vert, arg2, 0, 0, arg3, 0, tex0, z * zScale);
        }
    }
}




void EftPrim_DrawTriangle(EftBIVec *v0, EftBIVec *v1, EftBIVec *v2, Vec4 *c0, Vec4 *c1, Vec4 *c2, Vec4 *uv0, Vec4 *uv1,
                          Vec4 *uv2, s32 unk1, s32 unk2, s32 layer, s32 z, u64 tex0) {
    s32 abe = 1;
    s32 ctx;
    s32 l;
    EftBTriPkt * __ptr32 __uptr p;
    OtEntry * __ptr32 __uptr e;

    if (c0->w <= 0xa3d70ap-30f && c1->w <= 0xa3d70ap-30f && c2->w <= 0xa3d70ap-30f) {
        return;
    }
    if (layer < 0) {
        layer = 0;
        abe = 0;
    }
    ctx = layer >= 2;
    p = (EftBTriPkt * __ptr32 __uptr )gOtCur;
    gOtCur = (u32 * __ptr32 __uptr )(p + 1);
    p->prim = ((u64)abe << 6) | ((u64)ctx << 9) | 0x1B;
    p->dmaTag = 0x20000007;
    p->vif0 = 0x10000000;
    p->vif1 = 0x50000007;
    p->gifTag = 0xC400000000008001;
    p->regs = 0xF42142142160 + (ctx << 4);
    p->next = 0;
    p->nop = 0;
    p->rgbaq0.r = c0->x;
    p->rgbaq0.g = c0->y;
    p->rgbaq0.b = c0->z;
    p->rgbaq0.a = c0->w;
    p->rgbaq0.q = uv0->z;
    p->rgbaq1.r = c1->x;
    p->rgbaq1.g = c1->y;
    p->rgbaq1.b = c1->z;
    p->rgbaq1.a = c1->w;
    p->rgbaq1.q = uv1->z;
    p->rgbaq2.r = c2->x;
    p->rgbaq2.g = c2->y;
    p->rgbaq2.b = c2->z;
    p->rgbaq2.a = c2->w;
    l = layer;
    if (l >= 2) {
        l -= 2;
    }
    p->rgbaq2.q = uv2->z;
    p->tex0 = tex0;
    p->st0.s = uv0->x;
    p->st0.t = uv0->y;
    p->st1.s = uv1->x;
    p->st1.t = uv1->y;
    p->st2.s = uv2->x;
    p->st2.t = uv2->y;
    p->xyz0.x = v0->x;
    p->xyz0.y = v0->y;
    p->xyz0.z = v0->z;
    p->xyz0.f = 0xFF;
    p->xyz1.x = v1->x;
    p->xyz1.y = v1->y;
    p->xyz1.z = v1->z;
    p->xyz1.f = 0xFF;
    p->xyz2.x = v2->x;
    p->xyz2.y = v2->y;
    p->xyz2.z = v2->z;
    p->xyz2.f = 0xFF;
    if (z < 0) {
        e = &gOtZ[0].layer[l];
    } else if (z >= 0x1000) {
        e = &gOtZ[0xFFF].layer[l];
    } else {
        e = &gOtZ[z].layer[l];
    }
    e->tail->next = (OtPrim * __ptr32 __uptr )p;
    e->tail = (OtPrim * __ptr32 __uptr )p;
}


s32 EftPrim_IsOffScreen(s32 x, s32 y, s32 z) {
    if (z <= 0) {
        return 1;
    } else if (x > 0xFFEF) {
        return 1;
    } else if (x <= 0) {
        return 1;
    } else if (y > 0xFFEF) {
        return 1;
    } else if (y <= 0) {
        return 1;
    }
    return 0;
}


s32 EftBubble_StartBurst(s32 objId) {
    EftBubbleChr * __ptr32 __uptr chr;
    f32 n;

    if (gEftBubble == 0) {
        return 0;
    }
    chr = &gEftBubble->chr[objId];
    if (((EftBubbleChrFlags * __ptr32 __uptr )&(chr)->flags)->bursting) {
        return 0;
    }
    n = BtlCharApi_GetSpeed(objId) * 0xa00000p-21f;
    chr->objId = objId;
    if (n < 0xa00000p-18f) {
        chr->burst = 0xa00000p-18f;
    } else if (n > 0xf00000p-18f) {
        chr->burst = 0xf00000p-18f;
    } else {
        chr->burst = n;
    }
    chr->unk4 = 0;
    ((EftBubbleChrFlags * __ptr32 __uptr )&(chr)->flags)->bursting = 1;
    return 1;
}


void EftBubble_OnBlastRecord(void *rec) {
}
# 663 "/tmp/bt3-base-armadura-rayos-20261209/port/build/gen/src/src/battle/eft_b.c"
void EftBubble_Init(EftBTask *task) {
    s32 * __ptr32 __uptr stage;

    if (gEftBubble == 0) {
        gEftBubble = ({ __auto_type __r2l6 = (sizeof(EftBubbleWork)); __auto_type __r2l7 = (BtlPool_GetCurrent()); BtlPool_Alloc(__r2l7, __r2l6); });
        memset(gEftBubble, 0, sizeof(EftBubbleWork));
    }
    if (gEftBubble->chr == 0) {
        gEftBubble->chr = ({ __auto_type __r2l8 = (12 * sizeof(EftBubbleChr)); __auto_type __r2l9 = (BtlPool_GetCurrent()); BtlPool_Alloc(__r2l9, __r2l8); });
        memset(gEftBubble->chr, 0, 12 * sizeof(EftBubbleChr));
    }
    if (gEftBubble->pool == 0) {
        gEftBubble->pool = ({ __auto_type __r2l10 = (100 * sizeof(EftBubble)); __auto_type __r2l11 = (BtlPool_GetCurrent()); BtlPool_Alloc(__r2l11, __r2l10); });
        memset(gEftBubble->pool, 0, 100 * sizeof(EftBubble));
    }
    stage = BtlScene_GetStageData();
    if (BtlScene_GetPackEntrySize(stage, 0x12) > 0) {
        ({ __auto_type __r2l12 = (BtlScene_GetPackEntry(stage, 0x12)); __auto_type __r2l13 = (&gEftBubble->tex); EftTexSet_Load32(__r2l13, __r2l12); });
        if (gEftBubble->tex.count < 6) {
            BtlTask_SetDead(task);
        }
    } else {
        BtlTask_SetDead(task);
    }
}


void EftBubble_Term(void) {
    if (gEftBubble->pool != 0) {
        ({ __auto_type __r2l14 = (gEftBubble->pool); __auto_type __r2l15 = (BtlPool_GetCurrent()); BtlPool_Free(__r2l15, __r2l14); });
        gEftBubble->pool = 0;
    }
    if (gEftBubble->chr != 0) {
        ({ __auto_type __r2l16 = (gEftBubble->chr); __auto_type __r2l17 = (BtlPool_GetCurrent()); BtlPool_Free(__r2l17, __r2l16); });
        gEftBubble->chr = 0;
    }
    if (gEftBubble != 0) {
        ({ __auto_type __r2l18 = (gEftBubble); __auto_type __r2l19 = (BtlPool_GetCurrent()); BtlPool_Free(__r2l19, __r2l18); });
        gEftBubble = 0;
    }
}


void EftBubble_Update(void) {
    EftBubble_UpdateChrs();
    EftBubble_UpdateAmbient();
    EftBubble_UpdateList(&gEftBubble->head, &gEftBubble->tail);
}


void EftBubble_PostUpdate(void) {
    EftBubble_SetTexMode(1, 0);
}


void EftBubble_Draw(void) {
    if (EftStage_IsDrawOn()) {
        if (BtlStage_IsReady()) {
            Mtx_InverseRT(&gEftBubble->camMtx, &gBtlCamView->world2view2);
            gEftBubble->camMtx.m[3][0] = gEftBubble->camMtx.m[3][1] = gEftBubble->camMtx.m[3][2] = 0x0p0f;
            EftBubble_DrawList(gEftBubble->head);
        }
    }
}


typedef struct EftBubbleBone {
              s32 from;
              s32 to;
} EftBubbleBone;




void EftBubble_EmitBody(s32 objId, s32 chance, s32 view) {

    EftBubbleBone bones[20] = {
        { 0x0B, 0x0A },
        { 0x0A, 0x09 },
        { 0x09, 0x08 },
        { 0x08, -1 },
        { 0x0F, 0x0E },
        { 0x0E, 0x0D },
        { 0x0D, 0x0C },
        { 0x0C, -1 },
        { 0x12, 0x13 },
        { 0x13, 0x14 },
        { 0x14, 0x15 },
        { 0x15, -1 },
        { 0x20, 0x21 },
        { 0x21, 0x22 },
        { 0x22, 0x23 },
        { 0x23, -1 },
        { 0x03, 0x10 },
        { 0x10, 0x11 },
        { 0x11, 0x30 },
        { 0x30, -1 },
    };
    Vec4 a;
    Vec4 dir;
    Vec4 base;
    Vec4 step;
    Vec4 b;
    Vec4 vel;
    f32 spacing;
    f32 len;
    f32 size;
    f32 amp;
    f32 rise;
    f32 life;
    s32 i;
    s32 j;
    s32 n;

    BtlCharApi_GetDir(objId, &dir);
    spacing = BtlCharApi_GetHeight(objId) * 0x800000p-25f;
    if (spacing < 0xc00000p-21f) {
        spacing = 0xc00000p-21f;
    }
    for (i = 0; i < 20; i++) {
        BtlCharApi_GetNodePos(objId, bones[i].from, &a);
        Vec4_Copy(&base, &a);
        if (bones[i].to >= 0) {
            BtlCharApi_GetNodePos(objId, bones[i].to, &b);
            Vec4_Sub(&b, &b, &a);
            len = Vec3_Length(&b);
            if (spacing < len) {
                n = len / spacing + 0x800000p-23f;
                Vec3_Scale(&step, &b, 0x800000p-23f / n);
            } else {
                Vec4_Set(&step, 0x0p0f, 0x0p0f, 0x0p0f, 0x800000p-23f);
                n = 1;
            }
        } else {
            Vec4_Set(&step, 0x0p0f, 0x0p0f, 0x0p0f, 0x800000p-23f);
            n = 1;
        }
        for (j = 0; j < n; j++) {
            if (Port_Rand() % chance == 0) {
                size = ((f32)Port_Rand() / 0xffffffp7f) * 0xccccccp-25f + 0xccccccp-25f;
                amp = ((f32)Port_Rand() / 0xffffffp7f) * 0xccccccp-26f + 0xccccccp-27f;
                rise = ((f32)Port_Rand() / 0xffffffp7f) * (-0xccccccp-28f) - 0xccccccp-28f;
                life = ((f32)Port_Rand() / 0xffffffp7f) * 0xccccccp-25f + 0x999999p-24f;
                size *= BtlCharApi_GetHeight(objId) * 0xccccccp-28f;
                amp *= BtlCharApi_GetHeight(objId) * 0xccccccp-28f;
                rise *= BtlCharApi_GetHeight(objId) * 0xccccccp-28f;
                ({ __auto_type __r2l20 = (((f32)Port_Rand() / 0xffffffp7f) * 0x999999p-25f + 0xb33333p-24f); __auto_type __r2l21 = (&dir); __auto_type __r2l22 = (&vel); Vec4_Scale(__r2l22, __r2l21, __r2l20); });
                a.x = base.x + j * step.x;
                a.y = base.y + j * step.y;
                a.z = base.z + j * step.z;
                ({ __auto_type __r2l23 = (life); __auto_type __r2l24 = (0x800000p-25f); __auto_type __r2l25 = (view); __auto_type __r2l26 = (objId); __auto_type __r2l27 = (amp); __auto_type __r2l28 = (((f32)Port_Rand() / 0xffffffp7f) * 0xc90fdap-22f); __auto_type __r2l29 = (0xc00000p-21f); __auto_type __r2l30 = (rise); __auto_type __r2l31 = (((f32)Port_Rand() / 0xffffffp7f) * 0xb40000p-15f); __auto_type __r2l32 = (0x800000p-16f); __auto_type __r2l33 = (size); __auto_type __r2l34 = ((-0x800000p-20f)); __auto_type __r2l35 = (vel); __auto_type __r2l36 = (a); EftBubble_Add(__r2l36, __r2l35, __r2l34, __r2l33, __r2l32, __r2l31, __r2l30, __r2l29, __r2l28, __r2l27, 0x80, 0x80, 0x80, __r2l26, __r2l25, 5, __r2l24, __r2l23, 0); });
            }
        }
    }
}


void EftBubble_EmitBurst(s32 objId, s32 count) {
    Vec4 pos;
    Vec4 dir;
    Vec4 p;
    f32 size;
    f32 rise;
    f32 amp;
    f32 dist;
    f32 rot;
    f32 phase;
    s32 i;

    BtlCharApi_GetPos(objId, &pos);
    BtlCharApi_GetDir(objId, &dir);
    for (i = 0; i < count; i++) {
        size = ((f32)Port_Rand() / 0xffffffp7f) * 0x900000p-21f + 0xc00000p-22f;
        rise = ((f32)Port_Rand() / 0xffffffp7f) * (-0xccccccp-26f) - 0xccccccp-26f;
        amp = ((f32)Port_Rand() / 0xffffffp7f) * 0x800000p-24f + 0x999999p-25f;
        dist = ((f32)Port_Rand() / 0xffffffp7f) * 0xa00000p-20f;
        size *= BtlCharApi_GetHeight(objId) * 0xccccccp-28f;
        rise *= BtlCharApi_GetHeight(objId) * 0xccccccp-28f;
        amp *= BtlCharApi_GetHeight(objId) * 0xccccccp-28f;
        dist *= BtlCharApi_GetHeight(objId) * 0xccccccp-28f;

        EftBubble_RandDir(p);
        Vec4_Scale(&p, &p, dist);
        Vec4_Add(&p, &p, &pos);
        ({ __auto_type __r2l37 = (((f32)Port_Rand() / 0xffffffp7f) * 0x999999p-25f + 0xb33333p-24f); __auto_type __r2l38 = (&dir); __auto_type __r2l39 = (&dir); Vec4_Scale(__r2l39, __r2l38, __r2l37); });
        rot = ((f32)Port_Rand() / 0xffffffp7f) * 0xb40000p-15f;
        phase = ((f32)Port_Rand() / 0xffffffp7f) * 0xc90fdap-22f;
        ({ __auto_type __r2l40 = ((-0x800000p-23f)); __auto_type __r2l41 = (0x800000p-24f); __auto_type __r2l42 = ((Port_Rand() & 3) ? 7 : 8); __auto_type __r2l43 = (objId); __auto_type __r2l44 = (amp); __auto_type __r2l45 = (phase); __auto_type __r2l46 = (0xc00000p-21f); __auto_type __r2l47 = (rise); __auto_type __r2l48 = (rot); __auto_type __r2l49 = (0xe00000p-17f); __auto_type __r2l50 = (size); __auto_type __r2l51 = ((-0x800000p-20f)); __auto_type __r2l52 = (dir); __auto_type __r2l53 = (p); EftBubble_Add(__r2l53, __r2l52, __r2l51, __r2l50, __r2l49, __r2l48, __r2l47, __r2l46, __r2l45, __r2l44, 0x80, 0x80, 0x80, __r2l43, -1, __r2l42, __r2l41, __r2l40, 0); });
    }
}


void EftBubble_EmitCamera(s32 view) {
    Vec4 pos;
    Vec4 tmp;
    Mtx44 m;
    EftBView * __ptr32 __uptr v = &gBtlCam->views[view];
    f32 x;
    f32 y;
    f32 size;
    s32 tex;

    Mtx_InverseRT(&m, &v->world2view2);
    Vec4_Scale(&pos, (Vec4 * __ptr32 __uptr )m.m[2], 0xa00000p-20f);
    Vec4_Add(&pos, &pos, &v->camPos);
    pos.y += 0xa00000p-19f;
    x = (Port_Rand() % 2001 - 1000) * 0xf5c28fp-30f;
    y = (Port_Rand() % 2001 - 1000) * 0xf5c28fp-30f;
    Vec4_Scale(&tmp, (Vec4 * __ptr32 __uptr )m.m[0], x);
    Vec4_Add(&pos, &pos, &tmp);
    Vec4_Scale(&tmp, (Vec4 * __ptr32 __uptr )m.m[1], y);
    Vec4_Add(&pos, &pos, &tmp);
    if (Port_Rand() % 6 != 0) {
        tex = 5;
        size = ((f32)Port_Rand() / 0xffffffp7f) * 0x999999p-26f + 0x999999p-26f;
    } else {
        tex = 6;
        size = ((f32)Port_Rand() / 0xffffffp7f) * 0xc00000p-23f + 0xc00000p-23f;
    }
    ({ __auto_type __r2l54 = ((-0x800000p-23f)); __auto_type __r2l55 = (0x800000p-25f); __auto_type __r2l56 = (tex); __auto_type __r2l57 = (view); __auto_type __r2l58 = (0xccccccp-27f); __auto_type __r2l59 = (((f32)Port_Rand() / 0xffffffp7f) * 0xc90fdap-22f); __auto_type __r2l60 = (0x0p0f); __auto_type __r2l61 = ((-0x999999p-25f)); __auto_type __r2l62 = (0x0p0f); __auto_type __r2l63 = (0x800000p-16f); __auto_type __r2l64 = (size); __auto_type __r2l65 = (0x0p0f); __auto_type __r2l66 = (gEftBubbleZeroVel); __auto_type __r2l67 = (pos); EftBubble_Add(__r2l67, __r2l66, __r2l65, __r2l64, __r2l63, __r2l62, __r2l61, __r2l60, __r2l59, __r2l58, 0x80, 0x80, 0x80, -1, __r2l57, __r2l56, __r2l55, __r2l54, 0); });
}


void EftBubble_UpdateChrs(void) {
    EftBubbleChr * __ptr32 __uptr chr;
    s32 i;

    if (Battle_GetWork()->flags & 0x100) {
        return;
    }
    chr = gEftBubble->chr;
    for (i = 0; i < 12; i++, chr++) {
        if (((EftBubbleChrFlags * __ptr32 __uptr )&(chr)->flags)->trail) {
            EftBubble_UpdateTrail(chr);
        }
        if (((EftBubbleChrFlags * __ptr32 __uptr )&(chr)->flags)->bursting) {
            EftBubble_UpdateBurst(chr);
        }
    }
}


void EftBubble_UpdateTrail(EftBubbleChr *chr) {
    EftBubble_EmitBody(chr->objId, 20, chr->objId);
}


void EftBubble_UpdateBurst(EftBubbleChr *chr) {
    if (chr->burst > 0x0p0f) {
        EftBubble_EmitBurst(chr->objId, chr->burst);
        chr->burst -= 0x800000p-20f;
    } else {
        chr->burst = 0x0p0f;
        ((EftBubbleChrFlags * __ptr32 __uptr )&(chr)->flags)->bursting = 0;
    }
}


void EftBubble_UpdateAmbient(void) {
    f32 water = 0x0p0f;
    EftBubbleChr * __ptr32 __uptr chr;
    s32 views;
    s32 i;




    if (gBtlCam == 0) return;


    if (Battle_GetWork()->flags & 0x100) {
        return;
    }
    if (Battle_IsSplitScreen()) {
        return;
    }
    EftWater_GetSurfaceY(&water);
    views = Battle_IsSplitScreen() ? 2 : 1;
    chr = gEftBubble->chr;
    for (i = 0; i < views; i++) {
        if (!(((EftBCamAt * __ptr32 __uptr )((u8 * __ptr32 __uptr )gBtlCam + (i) * sizeof(EftBView)))->view.camPos.y < water)) {
            gEftBubble->camTimer[i] += (Port_Rand() & 3) ? 0xccccccp-28f : 0xccccccp-27f;
            if (gEftBubble->camTimer[i] > 0x800000p-23f) {
                gEftBubble->camTimer[i] -= 0x800000p-23f;
                EftBubble_EmitCamera(i);
            }
            if (!((EftBubbleChrFlags * __ptr32 __uptr )&(&chr[i])->flags)->trail) {
                if (BtlCharApi_IsInWater(chr[i].objId)) {
                    EftBubble_EmitBody(chr[i].objId, 120, i);
                }
            }
        }
    }
}


EftBubble *EftBubble_AllocSlot(void) {
    EftBubble * __ptr32 __uptr b = gEftBubble->pool;
    s32 i;

    for (i = 0; i < 100; i++, b++) {
        if (!b->active) {
            memset(b, 0, sizeof(EftBubble));
            return b;
        }
    }
    return 0;
}


void EftBubble_Add(EftBVec pos, EftBVec vel, f32 drag, f32 size, f32 alpha, f32 rot, f32 rise, f32 riseGrow, f32 phase,
                   f32 amp, u8 r, u8 g, u8 b, s32 objId, s32 view, u8 tex, f32 phaseStep, f32 life, u8 layer) {
    EftBubble * __ptr32 __uptr bub = EftBubble_AllocSlot();

    if (bub != 0) {
        if (gEftBubble->head == 0) {
            gEftBubble->head = bub;
            bub->prev = 0;
            bub->next = 0;
        } else {
            bub->prev = gEftBubble->tail;
            bub->next = 0;
        }
        if (gEftBubble->tail != 0) {
            gEftBubble->tail->next = bub;
        }
        gEftBubble->tail = bub;
        Vec4_Copy(&bub->pos, &pos);
        Vec4_Copy(&bub->vel, &vel);
        if (drag == 0x0p0f) {
            bub->drag = 0x0p0f;
        } else {
            bub->drag = 0x800000p-23f / drag;
        }
        bub->rot = rot;
        bub->size = size;
        bub->alpha = alpha;
        if (life <= 0x0p0f) {
            bub->alphaStep = 0x0p0f;
        } else {
            bub->alphaStep = -alpha / (life * 0xf00000p-19f);
        }
        bub->rise = rise;
        if (riseGrow == 0x0p0f) {
            bub->riseGrow = 0x0p0f;
        } else {
            bub->riseGrow = 0x800000p-23f / riseGrow;
        }
        bub->phase = phase;
        bub->amp = amp;
        bub->phaseStep = phaseStep;
        bub->r = r;
        bub->g = g;
        bub->b = b;
        bub->objId = objId;
        bub->view = view;
        bub->tex = tex;
        bub->layer = layer;
        bub->active = 1;
        gEftBubble->count++;
    }
}


void EftBubble_UpdateList(EftBubble * __ptr32 __uptr *head, EftBubble * __ptr32 __uptr *tail) {
    EftBubble * __ptr32 __uptr b;
    EftBubble * __ptr32 __uptr cur;
    s32 dead;

    if (gEftBubble->count == 0) {
        return;
    }
    if (Battle_GetWork()->flags & 0x100) {
        return;
    }
    b = *head;
    while (b != 0) {
        cur = b;
        dead = EftBubble_Step(b);
        b = b->next;
        if (dead) {
            cur->active = 0;
            if (cur->prev == 0) {
                *head = cur->next;
            } else {
                cur->prev->next = cur->next;
            }
            if (cur->next == 0) {
                *tail = cur->prev;
            } else {
                cur->next->prev = cur->prev;
            }
            cur->prev = 0;
            cur->next = 0;
            gEftBubble->count--;
        }
    }
}


s32 EftBubble_Step(EftBubble *b) {
    f32 water;

    Vec4_Add(&b->pos, &b->pos, &b->vel);
    b->vel.x += b->vel.x * b->drag;
    b->pos.y += b->rise;
    b->vel.y += b->vel.y * b->drag;
    b->rise += b->rise * b->riseGrow;
    b->vel.z += b->vel.z * b->drag;
    b->pos.x += Mathf_CosFast(b->phase) * b->amp;
    b->pos.z += Mathf_SinFast(b->phase) * b->amp;
    b->phase += b->phaseStep;
    if (b->phase > 0xc90fdap-22f) {
        b->phase -= 0xc90fdap-21f;
    }
    b->alpha += b->alphaStep;
    if (b->alpha <= 0x0p0f) {
        b->alpha = 0x0p0f;
        return 1;
    }
    if (!EftWater_GetSurfaceY(&water)) {
        water = 0xa00000p-21f;
    }
    if (b->pos.y - b->size * 0x800000p-24f < water) {
        return 1;
    }
    if (b->view != -1) {
        if (gBtlCam->views[b->view].camPos.y < water) {
            return 1;
        }
    }
    return 0;
}


void EftBubble_DrawList(EftBubble *b) {
    Mtx44 m;
    Vec4 pos;

    Mtx_Copy(&m, &gBtlCamView->world2screen);
    for (; b != 0; b = b->next) {
        if (b->active) {
            Vec4_Copy(&pos, &b->pos);
            if (b->view == BtlScene_IsSecondView() || b->view == -1) {
                EftBubble_DrawOne(pos, m, b->size, b->rot, b->r, b->g, b->b, (u32)b->alpha,
                                  &gEftBubble->tex.tex[b->tex], b->layer);
            }
        }
    }
}


s32 EftBubble_IsOnScreen(EftBIVec v) {
    if (v.z <= 0) {
        return 0;
    }
    if (v.x > 0x97FF) {
        return 0;
    }
    if (v.x <= 0x6800) {
        return 0;
    }
    if (v.y > 0x94FF) {
        return 0;
    }
    if (v.y <= 0x6B00) {
        return 0;
    }
    return 1;
}


void EftBubble_RandDir(EftBVec v) {
    Mtx44 m;
    f32 a;

    a = ((f32)Port_Rand() / 0xffffffp7f) * 0xc90fdap-21f;
    v.x = Mathf_SinFast(a);
    v.y = Mathf_CosFast(a);
    v.z = v.w = 0x0p0f;
    a = ((f32)Port_Rand() / 0xffffffp7f) * 0xc90fdap-21f;
    Mtx_StoreIdentity(&m);
    ({ __auto_type __r2l68 = (EftMath_WrapAngle(a)); __auto_type __r2l69 = (&m); __auto_type __r2l70 = (&m); Mtx_RotateY(__r2l70, __r2l69, __r2l68); });
    Mtx_MulVec4(&v, &m, &v);
}



void EftBubble_DrawOne(EftBVec pos, EftBMtx m, f32 size, f32 rot, u8 r, u8 g, u8 b, u8 a, EftBTex *tex, u8 layer) {
    Mtx44 view;
    Vec4 corner[4];
    EftBIVec scr[4];
    Mtx44 rotM;
    f32 half;
    s32 i;
    s32 z;
    s32 l;
    EftBQuadPkt * __ptr32 __uptr p;
    OtEntry * __ptr32 __uptr e;

    Mtx_Copy(&view, &gEftBubble->camMtx);
    if (rot != 0x0p0f) {
        Mtx_StoreIdentity(&rotM);
        ({ __auto_type __r2l71 = (EftMath_WrapAngle(rot * 0xc90fdap-22f / 0xb40000p-16f)); __auto_type __r2l72 = (&rotM); __auto_type __r2l73 = (&rotM); Mtx_RotateZ(__r2l73, __r2l72, __r2l71); });
        Mtx_Mul(&view, &view, &rotM);
    }
    half = size * 0x800000p-24f;
    Vec4_Copy((Vec4 * __ptr32 __uptr )view.m[3], &pos);
    Vec4_Set(&corner[0], -half, -half, 0x0p0f, 0x800000p-23f);
    Vec4_Set(&corner[1], half, -half, 0x0p0f, 0x800000p-23f);
    Vec4_Set(&corner[2], -half, half, 0x0p0f, 0x800000p-23f);
    Vec4_Set(&corner[3], half, half, 0x0p0f, 0x800000p-23f);
    for (i = 0; i < 4; i++) {
        Mtx_MulVec4(&corner[i], &view, &corner[i]);
        Mtx_ProjectPoint(&scr[i], &m, &corner[i]);
        if (!EftBubble_IsOnScreen(scr[i])) {
            return;
        }
    }
    p = (EftBQuadPkt * __ptr32 __uptr )gOtCur;
    gOtCur = (u32 * __ptr32 __uptr )(p + 1);
    if (p == 0) {
        return;
    }
    l = layer;
    if (l >= 2) {
        l -= 2;
    }
    p->prim = 0x54;
    p->dmaTag = 0x20000007;
    p->vif0 = 0x10000000;
    p->vif1 = 0x50000007;
    p->gifTag = 0xC400000000008001;
    p->regs = 0xF42424242160;
    p->rgbaq.r = r;
    p->rgbaq.g = g;
    p->rgbaq.b = b;
    p->rgbaq.a = a;
    p->next = 0;
    p->rgbaq.q = 0x800000p-23f;
    p->st0.s = 0x0p0f;
    p->st0.t = 0x0p0f;
    p->st1.s = 0x800000p-23f;
    p->st1.t = 0x0p0f;
    p->st2.s = 0x0p0f;
    p->st2.t = 0x800000p-23f;
    p->st3.s = 0x800000p-23f;
    p->st3.t = 0x800000p-23f;
    p->xyz0.x = scr[0].x;
    p->xyz0.y = scr[0].y;
    p->xyz0.z = scr[0].z;
    p->xyz0.f = 0xFF;
    p->xyz1.x = scr[1].x;
    p->xyz1.y = scr[1].y;
    p->xyz1.z = scr[1].z;
    p->xyz1.f = 0xFF;
    p->xyz2.x = scr[2].x;
    p->xyz2.y = scr[2].y;
    p->xyz2.z = scr[2].z;
    p->xyz2.f = 0xFF;
    p->xyz3.x = scr[3].x;
    p->xyz3.y = scr[3].y;
    p->xyz3.z = scr[3].z;
    p->xyz3.f = 0xFF;
    z = (scr[0].z + scr[2].z + (scr[3].z + scr[1].z)) >> 10;
    p->tex0 = tex->tex0;
    if (z < 0) {
        e = &gOtZ[0].layer[l];
    } else if (z >= 0x1000) {
        e = &gOtZ[0xFFF].layer[l];
    } else {
        e = &gOtZ[z].layer[l];
    }
    e->tail->next = (OtPrim * __ptr32 __uptr )p;
    e->tail = (OtPrim * __ptr32 __uptr )p;
}


void EftBubble_SetTexMode(s32 a, s32 b) {
    s32 i;

    if (gEftBubble->count != 0) {
        for (i = 5; i < 9; i++) {
            gEftBubble->tex.tex[i].tex0 = EftVram_AddTex(&gEftBubble->tex.tex[i], a, b);
        }
    }
}



# 1 "port/include/mod_sky_scroll.h" 1




static unsigned SS_Hash(const void*data,unsigned size){const unsigned char*p=data;unsigned h=2166136261u;while(size--)h=(h^*p++)*16777619u;return h;}

static unsigned SS_TexHash(const void*data,unsigned size){const unsigned char*p=data;unsigned i,h=2166136261u,n,entry;
 if(size<32)return 0;n=*(const unsigned*)p;entry=*(const unsigned*)(p+4);if(n<1||n>32||entry>size/4)return 0;entry*=4;if(entry>size||n>(size-entry)/64)return 0;
 for(i=0;i<size;i++){unsigned v=p[i];if((i>=16&&i<20)||(i>=entry&&i<entry+n*64&&((i-entry)%64)>=56))v=0;h=(h^v)*16777619u;}return h;
}
typedef struct {int stage;unsigned textureBytes,scrollBytes,textureHash,scrollHash;} SsProfile;
static const SsProfile sSkyProfiles[]={
 {2,66944u,3776u,0x01dc049du,0x0c8023cdu},
 {29,66944u,3776u,0x0f3f2030u,0x481c4680u},
 {0,66944u,3776u,0x0569f320u,0x04c06b52u},
 {1,66944u,3776u,0xba72ba6au,0x5729a938u},
 {3,66944u,3776u,0x2fa174dbu,0xf88c3d7cu},
 {6,66944u,9408u,0x48858b38u,0x851aeeafu},
 {7,66944u,3776u,0xddce1aadu,0xc1bad585u},
 {9,66944u,3776u,0x831d963fu,0xb6d9600eu},
 {10,66944u,3776u,0x5af68a6au,0x9bc6f4adu},
 {39,66944u,3776u,0x5af68a6au,0x9bc6f4adu},
 {11,66944u,3776u,0x3aecaa80u,0x02c278e4u},
 {12,66944u,3776u,0x3aecaa80u,0x9a36bc26u},
 {13,66944u,3776u,0x3aecaa80u,0x3cede1f7u},
 {14,33216u,3776u,0x8e7e25c7u,0x4e6cb280u},
 {15,33216u,3776u,0x8e7e25c7u,0x12b685f6u},
 {17,16832u,5376u,0xc1e2e59cu,0xab30c87cu},
 {19,66944u,9408u,0xc19f362au,0xa007611cu},
 {20,66944u,3776u,0x0569f320u,0x04c06b52u},
 {21,66944u,3776u,0x829085e5u,0x70d6fe8eu},
 {22,66944u,3776u,0xf6239665u,0xad989b4du},
 {23,66944u,3776u,0x25c9195cu,0x859add4au},
 {24,66944u,3776u,0x01dc049du,0x310afa46u},
 {26,33216u,3776u,0x8e7e25c7u,0x4e6cb280u},
 {27,66944u,3776u,0xf5703c36u,0x66501305u},
 {28,66944u,9408u,0xc19f362au,0xa007611cu},
 {30,66944u,5312u,0xc2827a72u,0xd1b27439u},
 {31,66944u,9408u,0xc19f362au,0xa007611cu},
 {34,66944u,3776u,0x49a1c963u,0xc746bb14u},
 {40,66944u,3776u,0x49983d40u,0xb6d9600eu},
};
static int SS_Verified(int stage,const void*tex,unsigned tn,const void*scroll,unsigned sn){unsigned i;
 if(!tex||!scroll||tn<32||tn>2097152||sn<32||sn>1048576)return 0;
 for(i=0;i<sizeof(sSkyProfiles)/sizeof(*sSkyProfiles);i++){const SsProfile*p=sSkyProfiles+i;if(p->stage==stage&&p->textureBytes==tn&&p->scrollBytes==sn)return SS_TexHash(tex,tn)==p->textureHash&&SS_Hash(scroll,sn)==p->scrollHash;}return 0;
}
# 1257 "/tmp/bt3-base-armadura-rayos-20261209/port/build/gen/src/src/battle/eft_b.c" 2
static int sChargeSkySheet;
# 1 "/usr/x86_64-w64-mingw32/include/stdio.h" 1 3








# 1 "/usr/x86_64-w64-mingw32/include/corecrt_stdio_config.h" 1 3
# 10 "/usr/x86_64-w64-mingw32/include/corecrt_stdio_config.h" 3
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
# 11 "/usr/x86_64-w64-mingw32/include/corecrt_stdio_config.h" 2 3
# 10 "/usr/x86_64-w64-mingw32/include/stdio.h" 2 3

#pragma pack(push,8)
# 24 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
  struct _iobuf {
    char *_ptr;
    int _cnt;
    char *_base;
    int _flag;
    int _file;
    int _charbuf;
    int _bufsiz;
    char *_tmpfname;
  };
  typedef struct _iobuf FILE;
# 78 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
# 1 "/usr/x86_64-w64-mingw32/include/_mingw_off_t.h" 1 3




  typedef long _off_t;

  typedef long off32_t;





  __extension__ typedef long long _off64_t;

  __extension__ typedef long long off64_t;
# 26 "/usr/x86_64-w64-mingw32/include/_mingw_off_t.h" 3
typedef off32_t off_t;
# 79 "/usr/x86_64-w64-mingw32/include/stdio.h" 2 3

__attribute__ ((__dllimport__)) FILE *__cdecl __acrt_iob_func(unsigned index);


  __attribute__ ((__dllimport__)) FILE *__cdecl __iob_func(void);
# 102 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
  __extension__ typedef long long fpos_t;
# 142 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
extern
  __attribute__((__format__ (gnu_scanf, 2, 3))) __attribute__ ((__nonnull__ (2)))
  int __cdecl __mingw_sscanf(const char * __restrict__ _Src,const char * __restrict__ _Format,...);
extern
  __attribute__((__format__ (gnu_scanf, 2, 0))) __attribute__ ((__nonnull__ (2)))
  int __cdecl __mingw_vsscanf (const char * __restrict__ _Str,const char * __restrict__ Format,va_list argp);
extern
  __attribute__((__format__ (gnu_scanf, 1, 2))) __attribute__ ((__nonnull__ (1)))
  int __cdecl __mingw_scanf(const char * __restrict__ _Format,...);
extern
  __attribute__((__format__ (gnu_scanf, 1, 0))) __attribute__ ((__nonnull__ (1)))
  int __cdecl __mingw_vscanf(const char * __restrict__ Format, va_list argp);
extern
  __attribute__((__format__ (gnu_scanf, 2, 3))) __attribute__ ((__nonnull__ (2)))
  int __cdecl __mingw_fscanf(FILE * __restrict__ _File,const char * __restrict__ _Format,...);
extern
  __attribute__((__format__ (gnu_scanf, 2, 0))) __attribute__ ((__nonnull__ (2)))
  int __cdecl __mingw_vfscanf (FILE * __restrict__ fp, const char * __restrict__ Format,va_list argp);

extern
  __attribute__((__format__ (gnu_printf, 3, 0))) __attribute__ ((__nonnull__ (3)))
  int __cdecl __mingw_vsnprintf(char * __restrict__ _DstBuf,size_t _MaxCount,const char * __restrict__ _Format,
                               va_list _ArgList);
extern
  __attribute__((__format__ (gnu_printf, 3, 4))) __attribute__ ((__nonnull__ (3)))
  int __cdecl __mingw_snprintf(char * __restrict__ s, size_t n, const char * __restrict__ format, ...);
extern
  __attribute__((__format__ (gnu_printf, 1, 2))) __attribute__ ((__nonnull__ (1)))
  int __cdecl __mingw_printf(const char * __restrict__ , ... ) __attribute__ ((__nothrow__));
extern
  __attribute__((__format__ (gnu_printf, 1, 0))) __attribute__ ((__nonnull__ (1)))
  int __cdecl __mingw_vprintf (const char * __restrict__ , va_list) __attribute__ ((__nothrow__));
extern
  __attribute__((__format__ (gnu_printf, 2, 3))) __attribute__ ((__nonnull__ (2)))
  int __cdecl __mingw_fprintf (FILE * __restrict__ , const char * __restrict__ , ...) __attribute__ ((__nothrow__));
extern
  __attribute__((__format__ (gnu_printf, 2, 0))) __attribute__ ((__nonnull__ (2)))
  int __cdecl __mingw_vfprintf (FILE * __restrict__ , const char * __restrict__ , va_list) __attribute__ ((__nothrow__));
extern
  __attribute__((__format__ (gnu_printf, 2, 3))) __attribute__ ((__nonnull__ (2)))
  int __cdecl __mingw_sprintf (char * __restrict__ , const char * __restrict__ , ...) __attribute__ ((__nothrow__));
extern
  __attribute__((__format__ (gnu_printf, 2, 0))) __attribute__ ((__nonnull__ (2)))
  int __cdecl __mingw_vsprintf (char * __restrict__ , const char * __restrict__ , va_list) __attribute__ ((__nothrow__));
extern
  __attribute__((__format__ (gnu_printf, 2, 3))) __attribute__((nonnull (1,2)))
  int __cdecl __mingw_asprintf(char ** __restrict__ , const char * __restrict__ , ...) __attribute__ ((__nothrow__));
extern
  __attribute__((__format__ (gnu_printf, 2, 0))) __attribute__((nonnull (1,2)))
  int __cdecl __mingw_vasprintf(char ** __restrict__ , const char * __restrict__ , va_list) __attribute__ ((__nothrow__));

extern
  __attribute__((__format__ (ms_scanf, 2, 3))) __attribute__ ((__nonnull__ (2)))
  int __cdecl __ms_sscanf(const char * __restrict__ _Src,const char * __restrict__ _Format,...);
extern
  __attribute__((__format__ (ms_scanf, 1, 2))) __attribute__ ((__nonnull__ (1)))
  int __cdecl __ms_scanf(const char * __restrict__ _Format,...);
extern
  __attribute__((__format__ (ms_scanf, 2, 3))) __attribute__ ((__nonnull__ (2)))
  int __cdecl __ms_fscanf(FILE * __restrict__ _File,const char * __restrict__ _Format,...);

extern
  __attribute__((__format__ (ms_printf, 1, 2))) __attribute__ ((__nonnull__ (1)))
  int __cdecl __ms_printf(const char * __restrict__ , ... ) __attribute__ ((__nothrow__));
extern
  __attribute__((__format__ (ms_printf, 1, 0))) __attribute__ ((__nonnull__ (1)))
  int __cdecl __ms_vprintf (const char * __restrict__ , va_list) __attribute__ ((__nothrow__));
extern
  __attribute__((__format__ (ms_printf, 2, 3))) __attribute__ ((__nonnull__ (2)))
  int __cdecl __ms_fprintf (FILE * __restrict__ , const char * __restrict__ , ...) __attribute__ ((__nothrow__));
extern
  __attribute__((__format__ (ms_printf, 2, 0))) __attribute__ ((__nonnull__ (2)))
  int __cdecl __ms_vfprintf (FILE * __restrict__ , const char * __restrict__ , va_list) __attribute__ ((__nothrow__));
extern
  __attribute__((__format__ (ms_printf, 2, 3))) __attribute__ ((__nonnull__ (2)))
  int __cdecl __ms_sprintf (char * __restrict__ , const char * __restrict__ , ...) __attribute__ ((__nothrow__));
extern
  __attribute__((__format__ (ms_printf, 2, 0))) __attribute__ ((__nonnull__ (2)))
  int __cdecl __ms_vsprintf (char * __restrict__ , const char * __restrict__ , va_list) __attribute__ ((__nothrow__));
# 560 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
  __attribute__((__format__ (ms_printf, 2, 3))) __attribute__ ((__nonnull__ (2)))
  int __cdecl fprintf(FILE * __restrict__ _File,const char * __restrict__ _Format,...);
  __attribute__((__format__ (ms_printf, 1, 2))) __attribute__ ((__nonnull__ (1)))
  int __cdecl printf(const char * __restrict__ _Format,...);
  __attribute__((__format__ (ms_printf, 2, 3))) __attribute__ ((__nonnull__ (2)))
  int __cdecl sprintf(char * __restrict__ _Dest,const char * __restrict__ _Format,...) ;

  __attribute__((__format__ (ms_printf, 2, 0))) __attribute__ ((__nonnull__ (2)))
  int __cdecl vfprintf(FILE * __restrict__ _File,const char * __restrict__ _Format,va_list _ArgList);
  __attribute__((__format__ (ms_printf, 1, 0))) __attribute__ ((__nonnull__ (1)))
  int __cdecl vprintf(const char * __restrict__ _Format,va_list _ArgList);
  __attribute__((__format__ (ms_printf, 2, 0))) __attribute__ ((__nonnull__ (2)))
  int __cdecl vsprintf(char * __restrict__ _Dest,const char * __restrict__ _Format,va_list _Args) ;

  __attribute__((__format__ (ms_scanf, 2, 3))) __attribute__ ((__nonnull__ (2)))
  int __cdecl fscanf(FILE * __restrict__ _File,const char * __restrict__ _Format,...) ;
  __attribute__((__format__ (ms_scanf, 1, 2))) __attribute__ ((__nonnull__ (1)))
  int __cdecl scanf(const char * __restrict__ _Format,...) ;
  __attribute__((__format__ (ms_scanf, 2, 3))) __attribute__ ((__nonnull__ (2)))
  int __cdecl sscanf(const char * __restrict__ _Src,const char * __restrict__ _Format,...) ;






#pragma GCC diagnostic push
#pragma GCC diagnostic ignored "-Wshadow"


  __attribute__((__format__ (ms_scanf, 1, 0))) __attribute__ ((__nonnull__ (1)))
  int __cdecl __ms_vscanf(const char * __restrict__ Format, va_list argp);
  __attribute__((__format__ (ms_scanf, 2, 0))) __attribute__ ((__nonnull__ (2)))
  int __cdecl __ms_vfscanf (FILE * __restrict__ fp, const char * __restrict__ Format,va_list argp);
  __attribute__((__format__ (ms_scanf, 2, 0))) __attribute__ ((__nonnull__ (2)))
  int __cdecl __ms_vsscanf (const char * __restrict__ _Str,const char * __restrict__ Format,va_list argp);

  static __attribute__ ((__unused__)) __inline__ __cdecl
  __attribute__((__format__ (ms_scanf, 2, 0))) __attribute__ ((__nonnull__ (2)))
  int vfscanf (FILE *__stream, const char *__format, __builtin_va_list __local_argv)
  {
    return __ms_vfscanf (__stream, __format, __local_argv);
  }

  static __attribute__ ((__unused__)) __inline__ __cdecl
  __attribute__((__format__ (ms_scanf, 2, 0))) __attribute__ ((__nonnull__ (2)))
  int vsscanf (const char * __restrict__ __source, const char * __restrict__ __format, __builtin_va_list __local_argv)
  {
    return __ms_vsscanf( __source, __format, __local_argv );
  }
  static __attribute__ ((__unused__)) __inline__ __cdecl
  __attribute__((__format__ (ms_scanf, 1, 0))) __attribute__ ((__nonnull__ (1)))
  int vscanf(const char *__format, __builtin_va_list __local_argv)
  {
    return __ms_vscanf (__format, __local_argv);
  }


#pragma GCC diagnostic pop






  __attribute__ ((__dllimport__)) int __cdecl _filbuf(FILE *_File);
  __attribute__ ((__dllimport__)) int __cdecl _flsbuf(int _Ch,FILE *_File);



  __attribute__ ((__dllimport__)) FILE *__cdecl _fsopen(const char *_Filename,const char *_Mode,int _ShFlag);

  void __cdecl clearerr(FILE *_File);
  int __cdecl fclose(FILE *_File);
  __attribute__ ((__dllimport__)) int __cdecl _fcloseall(void);



  __attribute__ ((__dllimport__)) FILE *__cdecl _fdopen(int _FileHandle,const char *_Mode);

  int __cdecl feof(FILE *_File);
  int __cdecl ferror(FILE *_File);
  int __cdecl fflush(FILE *_File);
  int __cdecl fgetc(FILE *_File);
  __attribute__ ((__dllimport__)) int __cdecl _fgetchar(void);
  int __cdecl fgetpos(FILE * __restrict__ _File ,fpos_t * __restrict__ _Pos);
  int __cdecl fgetpos64(FILE * __restrict__ _File ,fpos_t * __restrict__ _Pos);
  char *__cdecl fgets(char * __restrict__ _Buf,int _MaxCount,FILE * __restrict__ _File);
  __attribute__ ((__dllimport__)) int __cdecl _fileno(FILE *_File);



  __attribute__ ((__dllimport__)) char *__cdecl _tempnam(const char *_DirName,const char *_FilePrefix);
  __attribute__ ((__dllimport__)) int __cdecl _flushall(void);
  FILE *__cdecl fopen(const char * __restrict__ _Filename,const char * __restrict__ _Mode) ;
  FILE *fopen64(const char * __restrict__ filename,const char * __restrict__ mode);
  int __cdecl fputc(int _Ch,FILE *_File);
  __attribute__ ((__dllimport__)) int __cdecl _fputchar(int _Ch);
  int __cdecl fputs(const char * __restrict__ _Str,FILE * __restrict__ _File);
  size_t __cdecl fread(void * __restrict__ _DstBuf,size_t _ElementSize,size_t _Count,FILE * __restrict__ _File);
  FILE *__cdecl freopen(const char * __restrict__ _Filename,const char * __restrict__ _Mode,FILE * __restrict__ _File) ;
  int __cdecl fsetpos(FILE *_File,const fpos_t *_Pos);
  int __cdecl fsetpos64(FILE *_File,const fpos_t *_Pos);
  int __cdecl fseek(FILE *_File,long _Offset,int _Origin);
  long __cdecl ftell(FILE *_File);



  __attribute__ ((__dllimport__)) int __cdecl _fseeki64(FILE *_File,long long _Offset,int _Origin);
  __attribute__ ((__dllimport__)) long long __cdecl _ftelli64(FILE *_File);
# 684 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
  int fseeko64(FILE* stream, _off64_t offset, int whence);
  int fseeko(FILE* stream, _off_t offset, int whence);

  _off_t ftello(FILE * stream);
  _off64_t ftello64(FILE * stream);
# 705 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
  size_t __cdecl fwrite(const void * __restrict__ _Str,size_t _Size,size_t _Count,FILE * __restrict__ _File);
  int __cdecl getc(FILE *_File);
  int __cdecl getchar(void);
  __attribute__ ((__dllimport__)) int __cdecl _getmaxstdio(void);
  char *__cdecl gets(char *_Buffer) ;
  int __cdecl _getw(FILE *_File);


  void __cdecl perror(const char *_ErrMsg);


  __attribute__ ((__dllimport__)) int __cdecl _pclose(FILE *_File);
  __attribute__ ((__dllimport__)) FILE *__cdecl _popen(const char *_Command,const char *_Mode);





  int __cdecl putc(int _Ch,FILE *_File);
  int __cdecl putchar(int _Ch);
  int __cdecl puts(const char *_Str);
  __attribute__ ((__dllimport__)) int __cdecl _putw(int _Word,FILE *_File);


  int __cdecl remove(const char *_Filename);
  int __cdecl rename(const char *_OldFilename,const char *_NewFilename);
  __attribute__ ((__dllimport__)) int __cdecl _unlink(const char *_Filename);

  int __cdecl unlink(const char *_Filename) ;


  void __cdecl rewind(FILE *_File);
  __attribute__ ((__dllimport__)) int __cdecl _rmtmp(void);
  void __cdecl setbuf(FILE * __restrict__ _File,char * __restrict__ _Buffer) ;
  __attribute__ ((__dllimport__)) int __cdecl _setmaxstdio(int _Max);
  __attribute__ ((__dllimport__)) unsigned int __cdecl _set_output_format(unsigned int _Format);
  __attribute__ ((__dllimport__)) unsigned int __cdecl _get_output_format(void);
  int __cdecl setvbuf(FILE * __restrict__ _File,char * __restrict__ _Buf,int _Mode,size_t _Size);
# 765 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
  __attribute__ ((__dllimport__)) int __cdecl _scprintf(const char * __restrict__ _Format,...);
  __attribute__ ((__dllimport__)) int __cdecl _snscanf(const char * __restrict__ _Src,size_t _MaxCount,const char * __restrict__ _Format,...) ;

  FILE *__cdecl tmpfile(void) ;
  char *__cdecl tmpnam(char *_Buffer);
  int __cdecl ungetc(int _Ch,FILE *_File);
# 787 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
  __attribute__((__format__ (ms_printf, 3, 4))) __attribute__ ((__nonnull__ (3)))
  __attribute__ ((__dllimport__)) int __cdecl _snprintf(char * __restrict__ _Dest,size_t _Count,const char * __restrict__ _Format,...) ;
  __attribute__((__format__ (ms_printf, 3, 0))) __attribute__ ((__nonnull__ (3)))
  __attribute__ ((__dllimport__)) int __cdecl _vsnprintf(char * __restrict__ _Dest,size_t _Count,const char * __restrict__ _Format,va_list _Args) ;
# 854 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
#pragma GCC diagnostic push
#pragma GCC diagnostic ignored "-Wshadow"






  __attribute__((__format__ (ms_printf, 3, 0))) __attribute__ ((__nonnull__ (3)))
  int __cdecl __ms_vsnprintf(char * __restrict__ d,size_t n,const char * __restrict__ format,va_list arg)
                                                                         ;

  static __attribute__ ((__unused__)) __inline__ __cdecl
  __attribute__((__format__ (ms_printf, 3, 0))) __attribute__ ((__nonnull__ (3)))
  int vsnprintf (char * __restrict__ __stream, size_t __n, const char * __restrict__ __format, va_list __local_argv)
  {



    return __ms_vsnprintf (__stream, __n, __format, __local_argv);
  }

  __attribute__((__format__ (ms_printf, 3, 4))) __attribute__ ((__nonnull__ (3)))
  int __cdecl __ms_snprintf(char * __restrict__ s, size_t n, const char * __restrict__ format, ...);
# 892 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
static __attribute__ ((__unused__)) __inline__ __cdecl
__attribute__((__format__ (ms_printf, 3, 4))) __attribute__ ((__nonnull__ (3)))
int snprintf (char * __restrict__ __stream, size_t __n, const char * __restrict__ __format, ...)
{
  int __retval;
  __builtin_va_list __local_argv; __builtin_va_start( __local_argv, __format );
  __retval = __ms_vsnprintf (__stream, __n, __format, __local_argv);
  __builtin_va_end( __local_argv );
  return __retval;
}
# 947 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
#pragma GCC diagnostic pop




  __attribute__ ((__dllimport__)) int __cdecl _vscprintf(const char * __restrict__ _Format,va_list _ArgList);

  __attribute__ ((__dllimport__)) int __cdecl _set_printf_count_output(int _Value);
  __attribute__ ((__dllimport__)) int __cdecl _get_printf_count_output(void);




                                                     __attribute__ ((__nonnull__ (2)))
  int __cdecl __mingw_swscanf(const wchar_t * __restrict__ _Src,const wchar_t * __restrict__ _Format,...);
                                                     __attribute__ ((__nonnull__ (2)))
  int __cdecl __mingw_vswscanf (const wchar_t * __restrict__ _Str,const wchar_t * __restrict__ Format,va_list argp);
                                                     __attribute__ ((__nonnull__ (1)))
  int __cdecl __mingw_wscanf(const wchar_t * __restrict__ _Format,...);
                                                     __attribute__ ((__nonnull__ (1)))
  int __cdecl __mingw_vwscanf(const wchar_t * __restrict__ Format, va_list argp);
                                                     __attribute__ ((__nonnull__ (2)))
  int __cdecl __mingw_fwscanf(FILE * __restrict__ _File,const wchar_t * __restrict__ _Format,...);
                                                     __attribute__ ((__nonnull__ (2)))
  int __cdecl __mingw_vfwscanf (FILE * __restrict__ fp, const wchar_t * __restrict__ Format,va_list argp);

                                                      __attribute__ ((__nonnull__ (2)))
  int __cdecl __mingw_fwprintf(FILE * __restrict__ _File,const wchar_t * __restrict__ _Format,...);
                                                      __attribute__ ((__nonnull__ (1)))
  int __cdecl __mingw_wprintf(const wchar_t * __restrict__ _Format,...);
                                                     __attribute__ ((__nonnull__ (2)))
  int __cdecl __mingw_vfwprintf(FILE * __restrict__ _File,const wchar_t * __restrict__ _Format,va_list _ArgList);
                                                     __attribute__ ((__nonnull__ (1)))
  int __cdecl __mingw_vwprintf(const wchar_t * __restrict__ _Format,va_list _ArgList);
                                                      __attribute__ ((__nonnull__ (3)))
  int __cdecl __mingw_snwprintf (wchar_t * __restrict__ s, size_t n, const wchar_t * __restrict__ format, ...);
                                                      __attribute__ ((__nonnull__ (3)))
  int __cdecl __mingw_vsnwprintf (wchar_t * __restrict__ , size_t, const wchar_t * __restrict__ , va_list);
                                                      __attribute__ ((__nonnull__ (2)))
  int __cdecl __mingw_swprintf(wchar_t * __restrict__ , const wchar_t * __restrict__ , ...);
                                                      __attribute__ ((__nonnull__ (2)))
  int __cdecl __mingw_vswprintf(wchar_t * __restrict__ , const wchar_t * __restrict__ ,va_list);

                                                    __attribute__ ((__nonnull__ (2)))
  int __cdecl __ms_swscanf(const wchar_t * __restrict__ _Src,const wchar_t * __restrict__ _Format,...);
                                                    __attribute__ ((__nonnull__ (1)))
  int __cdecl __ms_wscanf(const wchar_t * __restrict__ _Format,...);
                                                    __attribute__ ((__nonnull__ (2)))
  int __cdecl __ms_fwscanf(FILE * __restrict__ _File,const wchar_t * __restrict__ _Format,...);

                                                     __attribute__ ((__nonnull__ (2)))
  int __cdecl __ms_fwprintf(FILE * __restrict__ _File,const wchar_t * __restrict__ _Format,...);
                                                     __attribute__ ((__nonnull__ (1)))
  int __cdecl __ms_wprintf(const wchar_t * __restrict__ _Format,...);
                                                    __attribute__ ((__nonnull__ (2)))
  int __cdecl __ms_vfwprintf(FILE * __restrict__ _File,const wchar_t * __restrict__ _Format,va_list _ArgList);
                                                    __attribute__ ((__nonnull__ (1)))
  int __cdecl __ms_vwprintf(const wchar_t * __restrict__ _Format,va_list _ArgList);
                                                     __attribute__ ((__nonnull__ (2)))
  int __cdecl __ms_swprintf(wchar_t * __restrict__ , const wchar_t * __restrict__ , ...);
                                                     __attribute__ ((__nonnull__ (2)))
  int __cdecl __ms_vswprintf(wchar_t * __restrict__ , const wchar_t * __restrict__ ,va_list);
# 1239 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
  int __cdecl fwscanf(FILE * __restrict__ _File,const wchar_t * __restrict__ _Format,...) ;
  int __cdecl swscanf(const wchar_t * __restrict__ _Src,const wchar_t * __restrict__ _Format,...) ;
  int __cdecl wscanf(const wchar_t * __restrict__ _Format,...) ;

  int __cdecl __ms_vwscanf (const wchar_t * __restrict__ , va_list);
  int __cdecl __ms_vfwscanf (FILE * __restrict__ ,const wchar_t * __restrict__ ,va_list);
  int __cdecl __ms_vswscanf (const wchar_t * __restrict__ ,const wchar_t * __restrict__ ,va_list);

  static __attribute__ ((__unused__)) __inline__ __cdecl
  __attribute__ ((__nonnull__ (2)))
  int vfwscanf (FILE *__stream, const wchar_t *__format, __builtin_va_list __local_argv)
  {
    return __ms_vfwscanf (__stream, __format, __local_argv);
  }

  static __attribute__ ((__unused__)) __inline__ __cdecl
  __attribute__ ((__nonnull__ (2)))
  int vswscanf (const wchar_t * __restrict__ __source, const wchar_t * __restrict__ __format, __builtin_va_list __local_argv)
  {
    return __ms_vswscanf( __source, __format, __local_argv );
  }
  static __attribute__ ((__unused__)) __inline__ __cdecl
  __attribute__ ((__nonnull__ (1)))
  int vwscanf(const wchar_t *__format, __builtin_va_list __local_argv)
  {
    return __ms_vwscanf (__format, __local_argv);
  }



  int __cdecl fwprintf(FILE * __restrict__ _File,const wchar_t * __restrict__ _Format,...);
  int __cdecl wprintf(const wchar_t * __restrict__ _Format,...);
  int __cdecl vfwprintf(FILE * __restrict__ _File,const wchar_t * __restrict__ _Format,va_list _ArgList);
  int __cdecl vwprintf(const wchar_t * __restrict__ _Format,va_list _ArgList);
# 1283 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
  __attribute__ ((__dllimport__)) FILE *__cdecl _wfsopen(const wchar_t *_Filename,const wchar_t *_Mode,int _ShFlag);


  wint_t __cdecl fgetwc(FILE *_File);
  __attribute__ ((__dllimport__)) wint_t __cdecl _fgetwchar(void);
  wint_t __cdecl fputwc(wchar_t _Ch,FILE *_File);
  __attribute__ ((__dllimport__)) wint_t __cdecl _fputwchar(wchar_t _Ch);
  wint_t __cdecl getwc(FILE *_File);
  wint_t __cdecl getwchar(void);
  wint_t __cdecl putwc(wchar_t _Ch,FILE *_File);
  wint_t __cdecl putwchar(wchar_t _Ch);
  wint_t __cdecl ungetwc(wint_t _Ch,FILE *_File);
  wchar_t *__cdecl fgetws(wchar_t * __restrict__ _Dst,int _SizeInWords,FILE * __restrict__ _File);
  int __cdecl fputws(const wchar_t * __restrict__ _Str,FILE * __restrict__ _File);
  __attribute__ ((__dllimport__)) wchar_t *__cdecl _getws(wchar_t *_String) ;
  __attribute__ ((__dllimport__)) int __cdecl _putws(const wchar_t *_Str);
# 1365 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
  __attribute__ ((__dllimport__)) int __cdecl _scwprintf(const wchar_t * __restrict__ _Format,...);
  __attribute__ ((__dllimport__)) int __cdecl _swprintf_c(wchar_t * __restrict__ _DstBuf,size_t _SizeInWords,const wchar_t * __restrict__ _Format,...);
  __attribute__ ((__dllimport__)) int __cdecl _vswprintf_c(wchar_t * __restrict__ _DstBuf,size_t _SizeInWords,const wchar_t * __restrict__ _Format,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _snwprintf(wchar_t * __restrict__ _Dest,size_t _Count,const wchar_t * __restrict__ _Format,...) ;
  __attribute__ ((__dllimport__)) int __cdecl _vsnwprintf(wchar_t * __restrict__ _Dest,size_t _Count,const wchar_t * __restrict__ _Format,va_list _Args) ;
  __attribute__ ((__dllimport__)) int __cdecl _vscwprintf(const wchar_t * __restrict__ _Format,va_list _ArgList);
# 1379 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
  int __cdecl __ms_snwprintf (wchar_t * __restrict__ s, size_t n, const wchar_t * __restrict__ format, ...);
  int __cdecl __ms_vsnwprintf (wchar_t * __restrict__ , size_t, const wchar_t * __restrict__ , va_list);
  static __attribute__ ((__unused__)) __inline__ __cdecl
  int snwprintf (wchar_t * __restrict__ s, size_t n, const wchar_t * __restrict__ format, ...)
  {
    int r;
    va_list argp;
    __builtin_va_start (argp, format);
    r = _vsnwprintf (s, n, format, argp);
    __builtin_va_end (argp);
    return r;
  }
  static __attribute__ ((__unused__)) __inline__ __cdecl
  int __cdecl vsnwprintf (wchar_t * __restrict__ s, size_t n, const wchar_t * __restrict__ format, va_list arg)
  {
    return _vsnwprintf(s,n,format,arg);
  }





  __attribute__ ((__dllimport__)) int __cdecl _swprintf(wchar_t * __restrict__ _Dest,const wchar_t * __restrict__ _Format,...);
  __attribute__ ((__dllimport__)) int __cdecl _vswprintf(wchar_t * __restrict__ _Dest,const wchar_t * __restrict__ _Format,va_list _Args);



# 1 "/usr/x86_64-w64-mingw32/include/swprintf.inl" 1 3
# 10 "/usr/x86_64-w64-mingw32/include/swprintf.inl" 3
# 1 "/usr/lib/llvm-22/lib/clang/22/include/vadefs.h" 1 3
# 11 "/usr/x86_64-w64-mingw32/include/swprintf.inl" 2 3
# 25 "/usr/x86_64-w64-mingw32/include/swprintf.inl" 3
static __attribute__ ((__unused__)) __inline__ __cdecl
                                                      __attribute__ ((__nonnull__ (3)))
int vswprintf (wchar_t *__stream, size_t __count, const wchar_t *__format, __builtin_va_list __local_argv)
{
  return vsnwprintf( __stream, __count, __format, __local_argv );
}

static __attribute__ ((__unused__)) __inline__ __cdecl
                                                      __attribute__ ((__nonnull__ (3)))
int swprintf (wchar_t *__stream, size_t __count, const wchar_t *__format, ...)
{
  int __retval;
  __builtin_va_list __local_argv;

  __builtin_va_start( __local_argv, __format );
  __retval = vswprintf( __stream, __count, __format, __local_argv );
  __builtin_va_end( __local_argv );
  return __retval;
}
# 1407 "/usr/x86_64-w64-mingw32/include/stdio.h" 2 3
# 1416 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
  __attribute__ ((__dllimport__)) wchar_t *__cdecl _wtempnam(const wchar_t *_Directory,const wchar_t *_FilePrefix);
  __attribute__ ((__dllimport__)) int __cdecl _snwscanf(const wchar_t * __restrict__ _Src,size_t _MaxCount,const wchar_t * __restrict__ _Format,...);
  __attribute__ ((__dllimport__)) FILE *__cdecl _wfdopen(int _FileHandle ,const wchar_t *_Mode);
  __attribute__ ((__dllimport__)) FILE *__cdecl _wfopen(const wchar_t * __restrict__ _Filename,const wchar_t *__restrict__ _Mode) ;
  __attribute__ ((__dllimport__)) FILE *__cdecl _wfreopen(const wchar_t * __restrict__ _Filename,const wchar_t * __restrict__ _Mode,FILE * __restrict__ _OldFile) ;



  __attribute__ ((__dllimport__)) void __cdecl _wperror(const wchar_t *_ErrMsg);

  __attribute__ ((__dllimport__)) FILE *__cdecl _wpopen(const wchar_t *_Command,const wchar_t *_Mode);




  __attribute__ ((__dllimport__)) int __cdecl _wremove(const wchar_t *_Filename);
  __attribute__ ((__dllimport__)) wchar_t *__cdecl _wtmpnam(wchar_t *_Buffer);
  __attribute__ ((__dllimport__)) wint_t __cdecl _fgetwc_nolock(FILE *_File);
  __attribute__ ((__dllimport__)) wint_t __cdecl _fputwc_nolock(wchar_t _Ch,FILE *_File);
  __attribute__ ((__dllimport__)) wint_t __cdecl _ungetwc_nolock(wint_t _Ch,FILE *_File);
# 1472 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
  __attribute__ ((__dllimport__)) void __cdecl _lock_file(FILE *_File);
  __attribute__ ((__dllimport__)) void __cdecl _unlock_file(FILE *_File);
  __attribute__ ((__dllimport__)) int __cdecl _fclose_nolock(FILE *_File);
  __attribute__ ((__dllimport__)) int __cdecl _fflush_nolock(FILE *_File);
  __attribute__ ((__dllimport__)) size_t __cdecl _fread_nolock(void * __restrict__ _DstBuf,size_t _ElementSize,size_t _Count,FILE * __restrict__ _File);
  __attribute__ ((__dllimport__)) int __cdecl _fseek_nolock(FILE *_File,long _Offset,int _Origin);
  __attribute__ ((__dllimport__)) long __cdecl _ftell_nolock(FILE *_File);
  __extension__ __attribute__ ((__dllimport__)) int __cdecl _fseeki64_nolock(FILE *_File,long long _Offset,int _Origin);
  __extension__ __attribute__ ((__dllimport__)) long long __cdecl _ftelli64_nolock(FILE *_File);
  __attribute__ ((__dllimport__)) size_t __cdecl _fwrite_nolock(const void * __restrict__ _DstBuf,size_t _Size,size_t _Count,FILE * __restrict__ _File);
  __attribute__ ((__dllimport__)) int __cdecl _ungetc_nolock(int _Ch,FILE *_File);





  char *__cdecl tempnam(const char *_Directory,const char *_FilePrefix) ;
  int __cdecl fcloseall(void) ;
  FILE *__cdecl fdopen(int _FileHandle,const char *_Format) ;
  int __cdecl fgetchar(void) ;
  int __cdecl fileno(FILE *_File) ;
  int __cdecl flushall(void) ;
  int __cdecl fputchar(int _Ch) ;
  int __cdecl getw(FILE *_File) ;
  int __cdecl putw(int _Ch,FILE *_File) ;
  int __cdecl rmtmp(void) ;
# 1514 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
int __cdecl __mingw_str_wide_utf8 (const wchar_t * const wptr, char **mbptr, size_t * buflen);
# 1528 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
int __cdecl __mingw_str_utf8_wide (const char *const mbptr, wchar_t ** wptr, size_t * buflen);
# 1537 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
void __cdecl __mingw_str_free(void *ptr);






  __attribute__ ((__dllimport__)) intptr_t __cdecl _wspawnl(int _Mode,const wchar_t *_Filename,const wchar_t *_ArgList,...);
  __attribute__ ((__dllimport__)) intptr_t __cdecl _wspawnle(int _Mode,const wchar_t *_Filename,const wchar_t *_ArgList,...);
  __attribute__ ((__dllimport__)) intptr_t __cdecl _wspawnlp(int _Mode,const wchar_t *_Filename,const wchar_t *_ArgList,...);
  __attribute__ ((__dllimport__)) intptr_t __cdecl _wspawnlpe(int _Mode,const wchar_t *_Filename,const wchar_t *_ArgList,...);
  __attribute__ ((__dllimport__)) intptr_t __cdecl _wspawnv(int _Mode,const wchar_t *_Filename,const wchar_t *const *_ArgList);
  __attribute__ ((__dllimport__)) intptr_t __cdecl _wspawnve(int _Mode,const wchar_t *_Filename,const wchar_t *const *_ArgList,const wchar_t *const *_Env);
  __attribute__ ((__dllimport__)) intptr_t __cdecl _wspawnvp(int _Mode,const wchar_t *_Filename,const wchar_t *const *_ArgList);
  __attribute__ ((__dllimport__)) intptr_t __cdecl _wspawnvpe(int _Mode,const wchar_t *_Filename,const wchar_t *const *_ArgList,const wchar_t *const *_Env);
# 1568 "/usr/x86_64-w64-mingw32/include/stdio.h" 3
  __attribute__ ((__dllimport__)) intptr_t __cdecl _spawnv(int _Mode,const char *_Filename,const char *const *_ArgList);
  __attribute__ ((__dllimport__)) intptr_t __cdecl _spawnve(int _Mode,const char *_Filename,const char *const *_ArgList,const char *const *_Env);
  __attribute__ ((__dllimport__)) intptr_t __cdecl _spawnvp(int _Mode,const char *_Filename,const char *const *_ArgList);
  __attribute__ ((__dllimport__)) intptr_t __cdecl _spawnvpe(int _Mode,const char *_Filename,const char *const *_ArgList,const char *const *_Env);







#pragma pack(pop)

# 1 "/usr/x86_64-w64-mingw32/include/sec_api/stdio_s.h" 1 3








# 1 "/usr/x86_64-w64-mingw32/include/stdio.h" 1 3
# 10 "/usr/x86_64-w64-mingw32/include/sec_api/stdio_s.h" 2 3
# 29 "/usr/x86_64-w64-mingw32/include/sec_api/stdio_s.h" 3
  __attribute__ ((__dllimport__)) errno_t __cdecl clearerr_s(FILE *_File);

  size_t __cdecl fread_s(void *_DstBuf,size_t _DstSize,size_t _ElementSize,size_t _Count,FILE *_File);
# 494 "/usr/x86_64-w64-mingw32/include/sec_api/stdio_s.h" 3
  int __cdecl fprintf_s(FILE *_File,const char *_Format,...);
  __attribute__ ((__dllimport__)) int __cdecl _fscanf_s_l(FILE *_File,const char *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl fscanf_s(FILE *_File, const char *_Format, ...);
  int __cdecl printf_s(const char *_Format,...);
  __attribute__ ((__dllimport__)) int __cdecl _scanf_l(const char *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _scanf_s_l(const char *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl scanf_s(const char *_Format, ...);
  __attribute__ ((__dllimport__)) int __cdecl _snprintf_c(char *_DstBuf,size_t _MaxCount,const char *_Format,...);
  __attribute__ ((__dllimport__)) int __cdecl _vsnprintf_c(char *_DstBuf,size_t _MaxCount,const char *_Format,va_list _ArgList);

  __attribute__ ((__dllimport__)) int __cdecl _fscanf_l(FILE *_File,const char *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _sscanf_l(const char *_Src,const char *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _sscanf_s_l(const char *_Src,const char *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl sscanf_s(const char *_Src,const char *_Format,...);
  __attribute__ ((__dllimport__)) int __cdecl _snscanf_s(const char *_Src,size_t _MaxCount,const char *_Format,...);
  __attribute__ ((__dllimport__)) int __cdecl _snscanf_l(const char *_Src,size_t _MaxCount,const char *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _snscanf_s_l(const char *_Src,size_t _MaxCount,const char *_Format,_locale_t _Locale,...);
  int __cdecl vfprintf_s(FILE *_File,const char *_Format,va_list _ArgList);
  int __cdecl vprintf_s(const char *_Format,va_list _ArgList);

  int __cdecl vsnprintf_s(char *_DstBuf,size_t _DstSize,size_t _MaxCount,const char *_Format,va_list _ArgList);

  __attribute__ ((__dllimport__)) int __cdecl _vsnprintf_s(char *_DstBuf,size_t _DstSize,size_t _MaxCount,const char *_Format,va_list _ArgList);

  __declspec(dllimport) int __cdecl vsprintf_s(char *_DstBuf,size_t _Size,const char *_Format,va_list _ArgList);

  __declspec(dllimport) int __cdecl sprintf_s(char *_DstBuf,size_t _DstSize,const char *_Format,...);

  __attribute__ ((__dllimport__)) int __cdecl _snprintf_s(char *_DstBuf,size_t _DstSize,size_t _MaxCount,const char *_Format,...);

  __attribute__ ((__dllimport__)) int __cdecl _fprintf_p(FILE *_File,const char *_Format,...);
  __attribute__ ((__dllimport__)) int __cdecl _printf_p(const char *_Format,...);
  __attribute__ ((__dllimport__)) int __cdecl _sprintf_p(char *_Dst,size_t _MaxCount,const char *_Format,...);
  __attribute__ ((__dllimport__)) int __cdecl _vfprintf_p(FILE *_File,const char *_Format,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _vprintf_p(const char *_Format,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _vsprintf_p(char *_Dst,size_t _MaxCount,const char *_Format,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _scprintf_p(const char *_Format,...);
  __declspec(dllimport) int __cdecl _vscprintf_p(const char *_Format,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _printf_l(const char *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _printf_p_l(const char *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _vprintf_l(const char *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _vprintf_p_l(const char *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _fprintf_l(FILE *_File,const char *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _fprintf_p_l(FILE *_File,const char *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _vfprintf_l(FILE *_File,const char *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _vfprintf_p_l(FILE *_File,const char *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _sprintf_l(char *_DstBuf,const char *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _sprintf_p_l(char *_DstBuf,size_t _MaxCount,const char *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _vsprintf_l(char *_DstBuf,const char *_Format,_locale_t,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _vsprintf_p_l(char *_DstBuf,size_t _MaxCount,const char *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _scprintf_l(const char *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _scprintf_p_l(const char *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _vscprintf_l(const char *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _vscprintf_p_l(const char *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _printf_s_l(const char *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _vprintf_s_l(const char *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _fprintf_s_l(FILE *_File,const char *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _vfprintf_s_l(FILE *_File,const char *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _sprintf_s_l(char *_DstBuf,size_t _DstSize,const char *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _vsprintf_s_l(char *_DstBuf,size_t _DstSize,const char *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _snprintf_s_l(char *_DstBuf,size_t _DstSize,size_t _MaxCount,const char *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _vsnprintf_s_l(char *_DstBuf,size_t _DstSize,size_t _MaxCount,const char *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _snprintf_l(char *_DstBuf,size_t _MaxCount,const char *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _snprintf_c_l(char *_DstBuf,size_t _MaxCount,const char *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _vsnprintf_l(char *_DstBuf,size_t _MaxCount,const char *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _vsnprintf_c_l(char *_DstBuf,size_t _MaxCount,const char *,_locale_t _Locale,va_list _ArgList);
# 568 "/usr/x86_64-w64-mingw32/include/sec_api/stdio_s.h" 3
  __attribute__ ((__dllimport__)) errno_t __cdecl fopen_s(FILE **_File,const char *_Filename,const char *_Mode);
  __attribute__ ((__dllimport__)) errno_t __cdecl freopen_s(FILE** _File, const char *_Filename, const char *_Mode, FILE *_Stream);

  __attribute__ ((__dllimport__)) char* __cdecl gets_s(char*,rsize_t);


  __attribute__ ((__dllimport__)) errno_t __cdecl tmpnam_s(char*,rsize_t);





  __attribute__ ((__dllimport__)) wchar_t *__cdecl _getws_s(wchar_t *_Str,size_t _SizeInWords);
# 786 "/usr/x86_64-w64-mingw32/include/sec_api/stdio_s.h" 3
  int __cdecl fwprintf_s(FILE *_File,const wchar_t *_Format,...);
  int __cdecl wprintf_s(const wchar_t *_Format,...);
  int __cdecl vfwprintf_s(FILE *_File,const wchar_t *_Format,va_list _ArgList);
  int __cdecl vwprintf_s(const wchar_t *_Format,va_list _ArgList);

  int __cdecl vswprintf_s(wchar_t *_Dst,size_t _SizeInWords,const wchar_t *_Format,va_list _ArgList);

  int __cdecl swprintf_s(wchar_t *_Dst,size_t _SizeInWords,const wchar_t *_Format,...);

  __attribute__ ((__dllimport__)) int __cdecl _vsnwprintf_s(wchar_t *_DstBuf,size_t _DstSizeInWords,size_t _MaxCount,const wchar_t *_Format,va_list _ArgList);

  __attribute__ ((__dllimport__)) int __cdecl _snwprintf_s(wchar_t *_DstBuf,size_t _DstSizeInWords,size_t _MaxCount,const wchar_t *_Format,...);


  __attribute__ ((__dllimport__)) int __cdecl _wprintf_s_l(const wchar_t *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _vwprintf_s_l(const wchar_t *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _fwprintf_s_l(FILE *_File,const wchar_t *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _vfwprintf_s_l(FILE *_File,const wchar_t *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _swprintf_s_l(wchar_t *_DstBuf,size_t _DstSize,const wchar_t *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _vswprintf_s_l(wchar_t *_DstBuf,size_t _DstSize,const wchar_t *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _snwprintf_s_l(wchar_t *_DstBuf,size_t _DstSize,size_t _MaxCount,const wchar_t *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _vsnwprintf_s_l(wchar_t *_DstBuf,size_t _DstSize,size_t _MaxCount,const wchar_t *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _fwscanf_s_l(FILE *_File,const wchar_t *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl fwscanf_s(FILE *_File, const wchar_t *_Format, ...);
  __attribute__ ((__dllimport__)) int __cdecl _swscanf_s_l(const wchar_t *_Src,const wchar_t *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl swscanf_s(const wchar_t *_Src,const wchar_t *_Format,...);
  __attribute__ ((__dllimport__)) int __cdecl _snwscanf_s(const wchar_t *_Src,size_t _MaxCount,const wchar_t *_Format,...);
  __attribute__ ((__dllimport__)) int __cdecl _snwscanf_s_l(const wchar_t *_Src,size_t _MaxCount,const wchar_t *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _wscanf_s_l(const wchar_t *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl wscanf_s(const wchar_t *_Format, ...);







  __attribute__ ((__dllimport__)) errno_t __cdecl _wfopen_s(FILE **_File,const wchar_t *_Filename,const wchar_t *_Mode);
  __attribute__ ((__dllimport__)) errno_t __cdecl _wfreopen_s(FILE **_File,const wchar_t *_Filename,const wchar_t *_Mode,FILE *_OldFile);

  __attribute__ ((__dllimport__)) errno_t __cdecl _wtmpnam_s(wchar_t *_DstBuf,size_t _SizeInWords);



  __attribute__ ((__dllimport__)) int __cdecl _fwprintf_p(FILE *_File,const wchar_t *_Format,...);
  __attribute__ ((__dllimport__)) int __cdecl _wprintf_p(const wchar_t *_Format,...);
  __attribute__ ((__dllimport__)) int __cdecl _vfwprintf_p(FILE *_File,const wchar_t *_Format,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _vwprintf_p(const wchar_t *_Format,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _swprintf_p(wchar_t *_DstBuf,size_t _MaxCount,const wchar_t *_Format,...);
  __declspec(dllimport) int __cdecl _vswprintf_p(wchar_t *_DstBuf,size_t _MaxCount,const wchar_t *_Format,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _scwprintf_p(const wchar_t *_Format,...);
  __declspec(dllimport) int __cdecl _vscwprintf_p(const wchar_t *_Format,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _wprintf_l(const wchar_t *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _wprintf_p_l(const wchar_t *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _vwprintf_l(const wchar_t *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _vwprintf_p_l(const wchar_t *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _fwprintf_l(FILE *_File,const wchar_t *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _fwprintf_p_l(FILE *_File,const wchar_t *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _vfwprintf_l(FILE *_File,const wchar_t *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _vfwprintf_p_l(FILE *_File,const wchar_t *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _swprintf_c_l(wchar_t *_DstBuf,size_t _MaxCount,const wchar_t *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _swprintf_p_l(wchar_t *_DstBuf,size_t _MaxCount,const wchar_t *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _vswprintf_c_l(wchar_t *_DstBuf,size_t _MaxCount,const wchar_t *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _vswprintf_p_l(wchar_t *_DstBuf,size_t _MaxCount,const wchar_t *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _scwprintf_l(const wchar_t *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _scwprintf_p_l(const wchar_t *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _vscwprintf_p_l(const wchar_t *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _snwprintf_l(wchar_t *_DstBuf,size_t _MaxCount,const wchar_t *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _vsnwprintf_l(wchar_t *_DstBuf,size_t _MaxCount,const wchar_t *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl __swprintf_l(wchar_t *_Dest,const wchar_t *_Format,_locale_t _Plocinfo,...);
  __attribute__ ((__dllimport__)) int __cdecl __vswprintf_l(wchar_t *_Dest,const wchar_t *_Format,_locale_t _Plocinfo,va_list _Args);
  __attribute__ ((__dllimport__)) int __cdecl _vscwprintf_l(const wchar_t *_Format,_locale_t _Locale,va_list _ArgList);
  __attribute__ ((__dllimport__)) int __cdecl _fwscanf_l(FILE *_File,const wchar_t *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _swscanf_l(const wchar_t *_Src,const wchar_t *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _snwscanf_l(const wchar_t *_Src,size_t _MaxCount,const wchar_t *_Format,_locale_t _Locale,...);
  __attribute__ ((__dllimport__)) int __cdecl _wscanf_l(const wchar_t *_Format,_locale_t _Locale,...);





  __attribute__ ((__dllimport__)) size_t __cdecl _fread_nolock_s(void *_DstBuf,size_t _DstSize,size_t _ElementSize,size_t _Count,FILE *_File);
# 1582 "/usr/x86_64-w64-mingw32/include/stdio.h" 2 3
# 1259 "/tmp/bt3-base-armadura-rayos-20261209/port/build/gen/src/src/battle/eft_b.c" 2
static EftBTexSet sChargeStormTex;static u8* __ptr32 __uptr sChargeStormData;
extern int Port_GroundChargeStormLevel(void);
static void charge_storm_load(void){
 FILE* __ptr32 __uptr f=fopen("assets/terrain/storm_clouds.tex","rb");long bytes;if(!f)return;
 fseek(f,0,2);bytes=ftell(f);rewind(f);
 if(bytes==66944){sChargeStormData=({ __auto_type __r2l74 = (bytes); __auto_type __r2l75 = (BtlPool_GetCurrent()); BtlPool_Alloc(__r2l75, __r2l74); });if(sChargeStormData&&fread(sChargeStormData,1,bytes,f)==bytes&&SS_TexHash(sChargeStormData,bytes)==0xc2827a72u){EftTexSet_Load32(&sChargeStormTex,sChargeStormData);}else if(sChargeStormData){({ __auto_type __r2l76 = (sChargeStormData); __auto_type __r2l77 = (BtlPool_GetCurrent()); BtlPool_Free(__r2l77, __r2l76); });sChargeStormData=0;}}
 fclose(f);
}
extern int Port_GroundChargeSkyLevel(void),Battle_GetStage(void);
extern void IslandBoltsStart(void), IslandBoltsStop(void), IslandBoltsTick(void), IslandBoltsRender(void);
extern int PortStages_GrandTournamentIsland(void);



extern int Port_StoryActive(void);
extern int Port_GroundStageMaterial(int);
extern int PortStages_ImportedArena(int);
int Port_GeroUsesRuinedLightning(void) {
    int stage = Battle_GetStage();
    return stage == 42 || ((stage == 39 || PortStages_ImportedArena(stage) == 3) &&
                           Port_GroundStageMaterial(stage) == 1);
}
extern const char *Port_FileRoot(void);
extern void EftMesh_SetColor(void *, u8, u8, u8, u8);
extern void IslandPrivate_Port_ChargeBoltsBind(void *);
extern void IslandPrivate_Port_ChargeBoltsUpdate(int, int);
extern void IslandPrivate_Port_ChargeBoltsDraw(int);

enum {
    CHARGE_SKY_BYTES = 33216,
    CHARGE_MESH_BYTES = 3776,
    CHARGE_BOLT_BYTES = 100672,
};
static u8 sRuinedSkyData[CHARGE_SKY_BYTES] __attribute__((aligned(16)));
static u8 sRuinedMeshData[CHARGE_MESH_BYTES] __attribute__((aligned(16)));
static u8 sRuinedBoltData[CHARGE_BOLT_BYTES] __attribute__((aligned(16)));
static EftStageScroll sRuinedSky __attribute__((aligned(16)));
extern unsigned gGsFrame;
extern void Port_GroundTrace(const char *, int, int, int, int);
static int sRuinedWasVisible;



static void charge_ruined_load(void) {
    char path[1024];
    FILE * __ptr32 __uptr file;
    int written;

    sRuinedSky.enabled = 0;
    IslandPrivate_Port_ChargeBoltsBind(0);
    if (Battle_GetStage()==PortStages_GrandTournamentIsland()) { IslandBoltsStart(); return; }
    if ((!sChargeSkySheet && Battle_GetStage()!=42) || Port_StoryActive() || Battle_GetStage() == 15 ||
        (Battle_GetStage()!=42 && ({ __auto_type __r2l78 = (BtlScene_GetStageData()); BtlScene_GetPackEntrySize(__r2l78, 0xE); }) > 0)) {
        return;
    }
    written = ({ __auto_type __r2l79 = (((void * __ptr64)(Port_FileRoot()))); __auto_type __r2l80 = ("%s/pak3us1/01156.bin"); __auto_type __r2l81 = (sizeof(path)); __auto_type __r2l82 = (path); snprintf(__r2l82, __r2l81, __r2l80, __r2l79); });
    if (written < 0 || (size_t)written >= sizeof(path)) {
        return;
    }
    file = fopen(path, "rb");
    if (!file) {
        return;
    }
    if (fseek(file, 2821632, 0) ||
        fread(sRuinedSkyData, 1, sizeof(sRuinedSkyData), file) != sizeof(sRuinedSkyData) ||
        fread(sRuinedMeshData, 1, sizeof(sRuinedMeshData), file) != sizeof(sRuinedMeshData) ||
        fseek(file, 3139968, 0) ||
        fread(sRuinedBoltData, 1, sizeof(sRuinedBoltData), file) != sizeof(sRuinedBoltData)) {
        fclose(file);
        return;
    }
    fclose(file);
    if (!SS_Verified(15, sRuinedSkyData, sizeof(sRuinedSkyData),
                     sRuinedMeshData, sizeof(sRuinedMeshData)) ||
        SS_Hash(sRuinedBoltData, sizeof(sRuinedBoltData)) != 0x6d3426ecu) {
        return;
    }
    memset(&sRuinedSky, 0, sizeof(sRuinedSky));
    sRuinedSky.size = 0x800000p-21f;
    sRuinedSky.speed = 0xd1b717p-34f;
    EftTexSet_Load32(&sRuinedSky.tex, sRuinedSkyData);
    EftMesh_Init(sRuinedSky.model, sRuinedMeshData + 16);
    EftMesh_SetTex(sRuinedSky.model, &sRuinedSky.tex);
    EftMesh_SetClip(sRuinedSky.model, 1);
    IslandPrivate_Port_ChargeBoltsBind(sRuinedBoltData);
    sRuinedSky.enabled = 1;
    ({ __auto_type __r2l83 = (CHARGE_BOLT_BYTES); __auto_type __r2l84 = (CHARGE_MESH_BYTES); __auto_type __r2l85 = (CHARGE_SKY_BYTES); __auto_type __r2l86 = (Battle_GetStage()); __auto_type __r2l87 = ("ruined-bind(stage,sky,mesh,bolts)"); Port_GroundTrace(__r2l87, __r2l86, __r2l85, __r2l84, __r2l83); });
}

static int charge_ruined_level(void) {
    return sRuinedSky.enabled && !Port_StoryActive() ? Port_GroundChargeSkyLevel() : 0;
}

void EftStageScroll_Init(void) {
    gEftStageScroll = ({ __auto_type __r2l88 = (sizeof(EftStageScroll)); __auto_type __r2l89 = (BtlPool_GetCurrent()); BtlPool_Alloc(__r2l89, __r2l88); });
    memset(gEftStageScroll, 0, sizeof(EftStageScroll));
    EftStageScroll_Load();

    if (Port_StoryActive()) charge_storm_load();
    charge_ruined_load();

}


void EftStageScroll_Term(void) {

    IslandBoltsStop();


    sRuinedSky.enabled = 0;
    IslandPrivate_Port_ChargeBoltsBind(0);
    sChargeSkySheet=0;if(sChargeStormData){({ __auto_type __r2l90 = (sChargeStormData); __auto_type __r2l91 = (BtlPool_GetCurrent()); BtlPool_Free(__r2l91, __r2l90); });sChargeStormData=0;}memset(&sChargeStormTex,0,sizeof(sChargeStormTex));

    ({ __auto_type __r2l92 = (gEftStageScroll); __auto_type __r2l93 = (BtlPool_GetCurrent()); BtlPool_Free(__r2l93, __r2l92); });
    gEftStageScroll = 0;
}


void EftStageScroll_Update(void) {

    int ruined = BtlStage_IsReady() ? charge_ruined_level() : 0;
    int stopped = BtlScene_IsTimeStopped() || (Battle_GetWork()->flags & 0x100);
    if ((ruined > 0) != sRuinedWasVisible) {
        sRuinedWasVisible = ruined > 0;
        ({ __auto_type __r2l94 = (Port_GroundChargeStormLevel()); __auto_type __r2l95 = (ruined); __auto_type __r2l96 = (gGsFrame); __auto_type __r2l97 = (Battle_GetStage()); __auto_type __r2l98 = ("ruined-ramp(stage,frame,level,max)"); Port_GroundTrace(__r2l98, __r2l97, __r2l96, __r2l95, __r2l94); });
    }
    if (Battle_GetStage()==PortStages_GrandTournamentIsland()) { if(!stopped) IslandBoltsTick(); }
    else IslandPrivate_Port_ChargeBoltsUpdate(ruined, stopped);
    if (ruined && !stopped) {
        sRuinedSky.offX += sRuinedSky.speed * (0x800000p-23f + (Battle_GetStage()==42?0xb851ebp-27f:0xf5c28fp-30f) * ruined);
        if (sRuinedSky.offX >= sRuinedSky.size) sRuinedSky.offX -= sRuinedSky.size;
    }

    if (Battle_GetWork()->flags & 0x100) {
        return;
    }
    if (!BtlStage_IsReady()) {
        return;
    }
    if (!gEftStageScroll->enabled) {
        return;
    }

    {int level=sChargeSkySheet && (Port_StoryActive() || Battle_GetStage() == 15 || Battle_GetStage()==42)
                   ? Port_GroundChargeSkyLevel() : 0;float speed=gEftStageScroll->speed*(0x800000p-23f+(float)level*(Battle_GetStage()==42?0xb851ebp-27f:0xf5c28fp-30f));

     {static int lastStage=-1,lastLevel=-1;int stage=Battle_GetStage();if(stage!=lastStage||(level>0)!=(lastLevel>0)){extern void Port_GroundTrace(const char*,int,int,int,int);({ __auto_type __r2l99 = ((int)(speed*0x9c4000p-10f)); __auto_type __r2l100 = (Port_GroundChargeSkyLevel()); __auto_type __r2l101 = (sChargeSkySheet); __auto_type __r2l102 = (stage); __auto_type __r2l103 = ("sky(stage,verified,level,speedx10000)"); Port_GroundTrace(__r2l103, __r2l102, __r2l101, __r2l100, __r2l99); });lastStage=stage;lastLevel=level;}}
     gEftStageScroll->offX+=gEftStageScroll->dirX*speed;
     gEftStageScroll->offY+=gEftStageScroll->dirY*speed;}




    if (gEftStageScroll->offX > gEftStageScroll->size) {
        gEftStageScroll->offX = gEftStageScroll->offX - gEftStageScroll->size;
    } else if (gEftStageScroll->offX < -gEftStageScroll->size) {
        gEftStageScroll->offX = gEftStageScroll->offX + gEftStageScroll->size;
    }
    if (gEftStageScroll->offY > gEftStageScroll->size) {
        gEftStageScroll->offY = gEftStageScroll->offY - gEftStageScroll->size;
    } else if (gEftStageScroll->offY < -gEftStageScroll->size) {
        gEftStageScroll->offY = gEftStageScroll->offY + gEftStageScroll->size;
    }
}


void EftStageScroll_Reset(void) {
    EftStageScroll_Load();

    charge_ruined_load();

}


void EftStageScroll_DrawStub(void) {
    if (!BtlStage_IsReady()) {
        return;
    }

    if (gBtlCamView && EftStage_IsDrawOn() &&
        !(Battle_GetWork()->flags & 0x0080000000000000ULL)) {
        if (Battle_GetStage()==PortStages_GrandTournamentIsland()) IslandBoltsRender();
        else IslandPrivate_Port_ChargeBoltsDraw(charge_ruined_level());
    }

}


void EftStageScroll_Draw(void) {
    Mtx44 m;
    u64 * __ptr32 __uptr p;

    if (gEftStageScroll == 0) {
        return;
    }
    if (!BtlStage_IsReady()) {
        return;
    }
    EftGfx_UpdateClipPlanes();
    if (!gEftStageScroll->enabled) {
        return;
    }
    if (!EftStage_IsDrawOn()) {
        return;
    }
    EftStageScroll_PlaceTextures(1, 0);
    p = Dma_BeginDirect();
    p[0] = 0x1000000000008003;
    p[1] = 0xE;
    p += 2;
    p[0] = 0x44;
    p[1] = 0x42;
    p += 2;
    p[0] = 0x50000;
    p[1] = 0x47;
    p += 2;
    p[0] = 0;
    p[1] = 8;
    p += 2;
    Dma_EndDirect(p);
    Mtx_StoreIdentity(&m);
    m.m[3][0] = 0x0p0f;
    m.m[3][1] = 0x0p0f;
    m.m[3][2] = 0x0p0f;
    EftMesh_SetRepeat(gEftStageScroll->model, 1);
    EftMesh_SetUvScale(gEftStageScroll->model, gEftStageScroll->size);
    EftMesh_SetUvOfs(gEftStageScroll->model, gEftStageScroll->offX, gEftStageScroll->offY);
    EftMesh_SetMtx(gEftStageScroll->model, &m);
    EftMesh_DrawNow(gEftStageScroll->model, 1);

    {
        int level = charge_ruined_level();
        if (level) {
            int alpha = level * 128 / 225;
            if (alpha > 128) alpha = 128;
            stage_scroll_upload(&sRuinedSky.tex, 1, 0);
            if (Battle_GetStage()==42) EftMesh_SetColor(sRuinedSky.model, 128, 112, 62, (u8)(alpha*3/4));
            else EftMesh_SetColor(sRuinedSky.model, 128, 128, 128, (u8)alpha);
            EftMesh_SetUvScale(sRuinedSky.model, sRuinedSky.size);
            EftMesh_SetUvOfs(sRuinedSky.model, sRuinedSky.offX, 0x0p0f);
            EftMesh_SetMtx(sRuinedSky.model, &m);
            EftMesh_DrawNow(sRuinedSky.model, 1);
        }
    }

}




void EftStageScroll_PlaceTextures(s32 tcc, s32 tfx) {
    EftBTexSet * __ptr32 __uptr set = &gEftStageScroll->tex;
    if (Port_StoryActive() && sChargeSkySheet && sChargeStormData &&
        Port_GroundChargeStormLevel() > 0) {
        set = &sChargeStormTex;
    }
    EftMesh_SetTex(gEftStageScroll->model, set);
    stage_scroll_upload(set, tcc, tfx);
}

static void stage_scroll_upload(EftBTexSet *set, s32 tcc, s32 tfx) {




    s32 tbp = 0x2A20;
    s32 cbp = 0x2A00;
    s32 i;

    for (i = 0; i < set->count; i++) {
        set->tex[i].tex0 = (set->tex[i].tex0 & 0xFFF80003FFFFC000) | ((u64)tcc << 34) | (((u64)tfx << 35) | (u32)tbp)
                           | ((u64)cbp << 37);
        Tex_Upload(set->tex[i].img, tbp, cbp);
        tbp += set->tex[i].img->texBlocks;
        cbp += set->tex[i].img->clutBlocks;
    }
}


void EftStageScroll_Load(void) {
    Vec4 dir;
    s32 v;
    u8 * __ptr32 __uptr file = gCommonRes->stage;
    u8 * __ptr32 __uptr p;
    u8 * __ptr32 __uptr texPack;
    f32 deg;
    f32 angle;

    p = file + (*(u32 * __ptr32 __uptr )(file + 0x1C) / 4) * 4;
    texPack = file + (*(u32 * __ptr32 __uptr )(file + 0x18) / 4) * 4;

    {u32 t=*(u32* __ptr32 __uptr )(file+0x18),a=*(u32* __ptr32 __uptr )(file+0x1C),b=*(u32* __ptr32 __uptr )(file+0x20);
     extern int PortStages_ImportedArena(int);
     int stage = Battle_GetStage();
     sChargeSkySheet = !(stage == 15 && Port_StoryActive()) && t<=a && a<=b && b<=16777216u
         ? ({ __auto_type __r2l104 = (b-a); __auto_type __r2l105 = (p); __auto_type __r2l106 = (a-t); __auto_type __r2l107 = (texPack); __auto_type __r2l108 = (PortStages_ImportedArena(stage)==1 ? 10 : (PortStages_ImportedArena(stage)==3 ? 39 : PortStages_ImportedArena(stage)==5 ? 11 : stage)); SS_Verified(__r2l108, __r2l107, __r2l106, __r2l105, __r2l104); }) : 0;}

    gEftStageScroll->enabled = 1;
    (__builtin_memcpy((u8 * __ptr32 __uptr )&(v), (p), 4), (p) += 4);
    gEftStageScroll->size = v;
    (__builtin_memcpy((u8 * __ptr32 __uptr )&(v), (p), 4), (p) += 4);
    gEftStageScroll->unk2B8 = v;
    (__builtin_memcpy((u8 * __ptr32 __uptr )&(v), (p), 4), (p) += 4);
    gEftStageScroll->speed = v * 0xa7c5acp-40f * gEftStageScroll->size;
    (__builtin_memcpy((u8 * __ptr32 __uptr )&(v), (p), 4), (p) += 4);
    gEftStageScroll->angle = v;
    if (gEftStageScroll->angle < 0x0p0f) {
        deg = ((f32)Port_Rand() / 0xffffffp7f) * 0xb40000p-15f;
    } else {
        deg = gEftStageScroll->angle;
    }
    angle = EftMath_WrapAngle(deg * 0xc90fdap-22f / 0xb40000p-16f);
    dir.x = Port_cosf(angle);
    dir.y = 0x0p0f;
    dir.z = Port_sinf(angle);
    dir.w = 0x800000p-23f;
    gEftStageScroll->dirX = dir.x;
    gEftStageScroll->dirY = dir.z;
    EftTexSet_Load32(&gEftStageScroll->tex, texPack);
    EftMesh_Init(gEftStageScroll->model, p);
    EftMesh_SetTex(gEftStageScroll->model, &gEftStageScroll->tex);
    EftMesh_SetClip(gEftStageScroll->model, 1);
}


void *EftGeyser_Create(EftGeyserParam *param) {
    if (gEftGeyserMgr == 0) {
        return 0;
    }
    return BtlTaskList_AddTail(gEftGeyserMgr->list, gEftGeyserClass, param);
}


EftGeyser *EftGeyser_GetWork(EftBTask *task) {
    if (task == 0) {
        return 0;
    }
    if (task->cls[0] != EftGeyser_Update) {
        return 0;
    }
    if (((EftBTaskFlags * __ptr32 __uptr )&(task)->flags)->dying) {
        return 0;
    }
    return task->work;
}


void EftGeyser_Kill(EftBTask *task) {
    if (task == 0) {
        return;
    }
    if (task->cls[0] != EftGeyser_Update) {
        return;
    }
    if (((EftBTaskFlags * __ptr32 __uptr )&(task)->flags)->dying) {
        return;
    }
    BtlTask_SetDead(task);
}


void EftGeyser_MgrInit(EftBTask *task) {
    EftGeyserParam param;
    s32 * __ptr32 __uptr stage = BtlScene_GetStageData();
    s32 count = BtlStage_GetFxResA();
    EftGeyserRec * __ptr32 __uptr res;
    EftGeyserRec * __ptr32 __uptr rec;
    s32 i;

    gEftGeyserMgr = ({ __auto_type __r2l109 = (sizeof(EftGeyserMgr)); __auto_type __r2l110 = (BtlPool_GetCurrent()); BtlPool_Alloc(__r2l110, __r2l109); });
    memset(gEftGeyserMgr, 0, sizeof(EftGeyserMgr));
    gEftGeyserMgr->list = BtlTask_CreateChildList(task, count + 1, sizeof(EftGeyser));
    ({ __auto_type __r2l111 = (BtlScene_GetPackEntry(stage, 0x12)); __auto_type __r2l112 = (&gEftGeyserMgr->tex); EftTexSet_Load32(__r2l112, __r2l111); });
    res = BtlStage_GetFxResA2();
    if (res != 0) {
        for (i = 0; i < count; i++) {
            rec = &res[i];
            memset(&param, 0, sizeof(EftGeyserParam));
            Vec4_Set(&param.color, rec->r, rec->g, rec->b, rec->a);
            Vec4_Copy(&param.curColor, &param.color);
            param.width = rec->width;
            param.height = rec->height;
            param.unk48 = 0x800000p-23f;
            param.unk4C = 0x800000p-23f;
            param.sink = 0x800000p-22f;
            param.scroll = rec->scroll;
            param.hold = rec->hold;
            param.fade = rec->fade;
            param.wait = rec->wait;
            param.pos.x = rec->x;
            param.pos.y = rec->y;
            param.pos.z = rec->z;
            param.pos.w = 0x800000p-23f;
            Vec4_Copy(&param.base, &param.pos);
            param.base.y = param.pos.y + param.height;
            EftGeyser_Create(&param);
        }
    }
}


void EftGeyser_MgrTerm(void) {
    ({ __auto_type __r2l113 = (gEftGeyserMgr); __auto_type __r2l114 = (BtlPool_GetCurrent()); BtlPool_Free(__r2l114, __r2l113); });
    gEftGeyserMgr = 0;
}


void EftGeyser_MgrUpdate(void) {
    if (((s32 * __ptr32 __uptr )gEftGeyserMgr->list)[1] != 0) {
        gEftGeyserMgr->tex.tex[1].tex0 = EftVram_AddTex(&gEftGeyserMgr->tex.tex[1], 1, 0);
    }
}


void EftGeyser_Init(EftBTask *task, EftGeyserParam *param) {
    EftGeyser * __ptr32 __uptr w = task->work;

    memset(w, 0, sizeof(EftGeyser));
    w->init = *param;
    w->cur = *param;
    w->tex = &gEftGeyserMgr->tex;
    w->delay = Port_Rand() % 180;
    EftGeyser_Restart(task, w);
    EftGeyser_StartSmoke(task);
    EftGeyser_StartSteam(task);
}


void EftGeyser_Term(EftBTask *task) {
    EftGeyser * __ptr32 __uptr w = task->work;

    if (w->emitterB != 0) {
        EftSteam_Stop(w->emitterB);
        w->emitterB = 0;
    }
    if (w->emitterA != 0) {
        EftSmoke_Stop(w->emitterA);
        w->emitterA = 0;
    }
}


void EftGeyser_ResetStub(void) {
}


void EftGeyser_Update(EftBTask *task) {
    EftGeyser * __ptr32 __uptr w = task->work;

    if (BtlScene_IsTimeStopped()) {
        return;
    }
    switch (task->state) {
    case 0:
        if (--w->delay <= 0) {
            task->state = 1;
        }
        break;
    case 1:
        EftGeyser_Restart(task, w);
        task->state++;

    case 2:
        w->cur.base.y = w->cur.pos.y;
        task->state++;
        break;
    case 3:
        w->cur.curColor.w += w->alphaStep;
        if (w->cur.curColor.w > w->init.color.w) {
            w->cur.curColor.w = w->init.color.w;
        }
        if (--w->cur.hold <= 0) {
            EftSteam_SetPaused(w->emitterB, 1);
            w->cur.hold = 0;
            task->state++;
        }
        break;
    case 4:
        w->cur.curColor.w -= w->alphaStep;
        w->cur.base.y += w->cur.sink;
        if (w->cur.curColor.w <= 0x0p0f) {
            w->cur.curColor.w = 0x0p0f;
            task->state++;
        }
        break;
    case 5:
        if (--w->cur.wait <= 0) {
            w->cur.wait = 0;
            task->state = 1;
        }
        break;
    }
    w->texV -= w->cur.scroll;
    if (w->texV > 0x800000p-23f) {
        w->texV -= 0x800000p-23f;
    }
    if (w->texV < 0x0p0f) {
        w->texV += 0x800000p-23f;
    }
}


void EftGeyser_Draw(EftBTask *task) {
    if (gBtlStage->flags & 1) {
        return;
    }
    if (!EftStage_IsDrawOn()) {
        return;
    }
    Vu0Cur_Push();
    Vu0Cur_LoadMtx(&gBtlCamView->world2screen);
    EftGeyser_DrawColumn(task);
    Vu0Cur_Pop();
}


void EftGeyser_Restart(EftBTask *task, EftGeyser *w) {
    w->cur = w->init;
    Vec4_Copy(&w->cur.curColor, &w->cur.color);
    w->cur.curColor.w = 0x0p0f;
    w->alphaStep = w->init.color.w / w->cur.fade;
    EftSteam_SetPaused(w->emitterB, 0);
    EftSteam_SetPos(w->emitterB, w);
    EftSmoke_SetPos(w->emitterA, w);
}







void EftGeyser_DrawColumn(EftBTask *task) {
    Vec4 pt[4];
    Vec4 cam;
    Vec4 toCam;
    Vec4 col[4];
    Vec4 side;
    Vec4 prev[2];
    EftBIVec scr[4];
    Vec4 quad[4];
    Vec4 uv[4];
    EftBVec uvInit[4] = {
        { 0x0p0f, 0x0p0f, 0x800000p-23f, 0x800000p-23f },
        { 0x800000p-23f, 0x0p0f, 0x800000p-23f, 0x800000p-23f },
        { 0x0p0f, 0x800000p-23f, 0x800000p-23f, 0x800000p-23f },
        { 0x800000p-23f, 0x800000p-23f, 0x800000p-23f, 0x800000p-23f },
    };
    s32 first = 1;
    EftGeyser * __ptr32 __uptr w = task->work;
    f32 v = 0xaaaaaap-25f;
    f32 dv = v;
    f32 vPrev = 0x0p0f;
    f32 width = w->cur.width;
    f32 texV = w->texV;
    f32 fade;
    s32 i;
    s32 z;
    s32 abe;
    u64 tex0;
    EftBClampPkt * __ptr32 __uptr q;
    EftBStripPkt * __ptr32 __uptr p;
    OtEntry * __ptr32 __uptr e;

    fade = EftStage_GetTintScale();
    Vec4_Copy(&cam, &gBtlCamView->pos);
    for (i = 0; i < 4; i++) {
        Vec4_Copy(&uv[i], &uvInit[i]);
    }
    for (i = 0; i < 4; i++) {
        pt[i].x = w->cur.base.x;
        pt[i].y = w->cur.base.y - w->cur.height * 0x800000p-25f * i;
        pt[i].z = w->cur.base.z;
        pt[i].w = 0x800000p-23f;
    }
    Vec3_Scale(&col[0], &w->cur.curColor, fade);
    Vec3_Scale(&col[1], &w->cur.curColor, fade);
    Vec3_Scale(&col[2], &w->cur.curColor, fade);
    Vec3_Scale(&col[3], &w->cur.curColor, fade);
    for (i = 0; i < 3; i++) {
        Vec4_Sub(&side, &pt[i + 1], &pt[i]);
        Vec4_Sub(&toCam, &pt[i], &cam);
        Vec3_Cross(&side, &side, &toCam);
        Vec3_Normalize(&side, &side);
        if (first) {
            Vec3_ScaleAdd(&quad[0], &side, &pt[i], width);
            Vec3_ScaleAdd(&quad[1], &side, &pt[i], -width);
            first = 0;
        } else {
            Vec4_Copy(&quad[0], &prev[0]);
            Vec4_Copy(&quad[1], &prev[1]);
        }
        Vec3_ScaleAdd(&quad[2], &side, &pt[i + 1], width);
        Vec3_ScaleAdd(&quad[3], &side, &pt[i + 1], -width);
        Vec4_Copy(&prev[0], &quad[2]);
        Vec4_Copy(&prev[1], &quad[3]);
        quad[0].w = quad[3].w = quad[2].w = quad[1].w = 0x800000p-23f;
        if (Vu0Cur_ProjectPoints(scr, quad, 4)) {
            uv[1].y = vPrev + texV;
            uv[3].y = v + texV;
            uv[0].y = vPrev + texV;
            z = (scr[0].z + scr[2].z + (scr[3].z + scr[1].z)) >> 10;
            uv[2].y = v + texV;
            if (i == 2) {
                col[2].w = 0x0p0f;
                col[3].w = 0x0p0f;
            }
            abe = 1;
            tex0 = w->tex->tex[1].tex0;
            if (!(col[0].w <= 0x0p0f && col[1].w <= 0x0p0f && col[2].w <= 0x0p0f)) {
                if (z < 0) {
                    e = &gOtZ[0].layer[0];
                } else if (z >= 0x1000) {
                    e = &gOtZ[0xFFF].layer[0];
                } else {
                    e = &gOtZ[z].layer[0];
                }
                q = (EftBClampPkt * __ptr32 __uptr )gOtCur;
                gOtCur = (u32 * __ptr32 __uptr )(q + 1);
                q->dmaTag = 0x20000003;
                q->vif1 = 0x50000003;
                q->gifTag = 0x1000000000008002;
                q->regs = 0xE;
                q->clamp1Reg = 8;
                q->clamp2Reg = 9;
                q->next = 0;
                q->vif0 = 0x10000000;
                q->clamp1 = 0;
                q->clamp2 = 0;
                e->tail->next = (OtPrim * __ptr32 __uptr )q;
                e->tail = (OtPrim * __ptr32 __uptr )q;
                p = (EftBStripPkt * __ptr32 __uptr )gOtCur;
                gOtCur = (u32 * __ptr32 __uptr )(p + 1);
                p->vif0 = 0x10000000;
                p->prim = ((u64)abe << 6) | 0x1C;
                p->dmaTag = 0x20000008;
                p->vif1 = 0x50000008;
                p->gifTag = 0xE400000000008001;
                p->regs = 0x42142142142160;
                p->next = 0;
                p->rgbaq0.r = col[0].x;
                p->rgbaq0.g = col[0].y;
                p->rgbaq0.b = col[0].z;
                p->rgbaq0.a = col[0].w;
                p->rgbaq0.q = uv[0].z;
                p->rgbaq1.r = col[1].x;
                p->rgbaq1.g = col[1].y;
                p->rgbaq1.b = col[1].z;
                p->rgbaq1.a = col[1].w;
                p->rgbaq1.q = uv[1].z;
                p->rgbaq2.r = col[2].x;
                p->rgbaq2.g = col[2].y;
                p->rgbaq2.b = col[2].z;
                p->rgbaq2.a = col[2].w;
                p->rgbaq2.q = uv[2].z;
                p->rgbaq3.r = col[3].x;
                p->rgbaq3.g = col[3].y;
                p->rgbaq3.b = col[3].z;
                p->rgbaq3.a = col[3].w;
                p->tex0 = tex0;
                p->rgbaq3.q = uv[3].z;
                p->st0.s = uv[0].x;
                p->st0.t = uv[0].y;
                p->st1.s = uv[1].x;
                p->st1.t = uv[1].y;
                p->st2.s = uv[2].x;
                p->st2.t = uv[2].y;
                p->st3.s = uv[3].x;
                p->st3.t = uv[3].y;
                p->xyz0.x = scr[0].x;
                p->xyz0.y = scr[0].y;
                p->xyz0.z = scr[0].z;
                p->xyz0.f = 0xFF;
                p->xyz1.x = scr[1].x;
                p->xyz1.y = scr[1].y;
                p->xyz1.z = scr[1].z;
                p->xyz1.f = 0xFF;
                p->xyz2.x = scr[2].x;
                p->xyz2.y = scr[2].y;
                p->xyz2.z = scr[2].z;
                p->xyz2.f = 0xFF;
                p->xyz3.x = scr[3].x;
                p->xyz3.y = scr[3].y;
                p->xyz3.z = scr[3].z;
                p->xyz3.f = 0xFF;
                if (z < 0) {
                    e = &gOtZ[0].layer[0];
                } else if (z >= 0x1000) {
                    e = &gOtZ[0xFFF].layer[0];
                } else {
                    e = &gOtZ[z].layer[0];
                }
                e->tail->next = (OtPrim * __ptr32 __uptr )p;
                e->tail = (OtPrim * __ptr32 __uptr )p;
            }
            vPrev += dv;
            v += dv;
            if (i >= 2) {
                v = 0x800000p-23f;
            }
        }
    }
}
# 1972 "/tmp/bt3-base-armadura-rayos-20261209/port/build/gen/src/src/battle/eft_b.c"
void Port_EftSolidTriangle(EftBIVec*a,EftBIVec*b,EftBIVec*c,Vec4*ca,Vec4*cb,Vec4*cc,Vec4*ua,Vec4*ub,Vec4*uc,s32 z){
 EftBTriPkt* __ptr32 __uptr p=(EftBTriPkt* __ptr32 __uptr )gOtCur;EftPrim_DrawTriangle(a,b,c,ca,cb,cc,ua,ub,uc,0,0,0,z,0);
 if((void* __ptr32 __uptr )gOtCur!=(void* __ptr32 __uptr )p)p->prim&=~(u64)0x10;
}



extern void EftMesh_QueueTri(void*,void*,void*,void*,void*,void*,void*,void*,void*,s32,s32,s32,s32,s32,u64);
void Port_EftGroundTriangle(EftBIVec*a,EftBIVec*b,EftBIVec*c,Vec4*ca,Vec4*cb,Vec4*cc,Vec4*ua,Vec4*ub,Vec4*uc,s32 z,u64 tex,int opaque){

 EftMesh_QueueTri(a,b,c,ca,cb,cc,ua,ub,uc,opaque?0:1,0,tex!=0,opaque?-1:0,z,tex);
}
