# 1 "/src/src/battle/eft_q.c"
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
# 1 "/src/src/battle/eft_q.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/battle/eft_q.c" 2

# 1 "include/battle/eft_owner.h" 1
# 4 "/src/src/battle/eft_q.c" 2
# 1 "include/battle/eft_q.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/eft_q.h" 2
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
# 6 "include/battle/eft_q.h" 2
# 30 "include/battle/eft_q.h"
typedef struct EftQTask {
               u8 flags;
               u8 step;
               u8 unk2[0x26];
               void * __ptr32 __uptr * __ptr32 __uptr cls;
               u8 unk2C[0xC];
               void * __ptr32 __uptr work;
} EftQTask;



typedef struct EftQTaskFlags {
    u8 dead : 1;
} EftQTaskFlags;



typedef struct EftQVec {
              f32 x;
              f32 y;
              f32 z;
              f32 w;
} __attribute__((aligned(16))) EftQVec;


typedef struct EftQTex {
              u64 tex0;
              u64 unk8;
} EftQTex;

typedef struct EftQTexSet {
                EftQTex entry[32];
                s32 count;
                s32 unk204;
} EftQTexSet;




typedef struct EftGlow {
                s32 flags;
                s32 unk4;
                s32 paramFlags;
                s32 unkC;
                s32 step;
                s32 unk14;
                s32 unk18;
                s32 type;
                s32 type2;
                s32 layers;
                s32 texFirst;
                s32 texCount;
                s32 unk30;
                s32 fade;
                f32 fadeTime;
                f32 fadeFrom;
                u8 unk40[8];
                f32 scale;
                s32 objId;
                u8 unk50[0x140];
                Vec4 colorA;
                Vec4 colorB;
                u8 unk1B0[0xB0];
                Vec4 color[4];
                u64 tex[8];
} EftGlow;


typedef struct EftGlowTexView {
                u8 unk0[0x2A0];
                u64 tex[7];
} EftGlowTexView;
# 110 "include/battle/eft_q.h"
typedef struct EftGlowRes {
                s32 ready;
                u8 unk4[0x14];
                s32 * __ptr32 __uptr entry;
                s32 unk1C;
                EftQTexSet tex;
} EftGlowRes;


typedef struct EftGlowMgr {
                s32 charCount;
                s32 partMax;
                void * __ptr32 __uptr parts;
                s32 unkC;
                s32 unk10;
                s32 unk14;
                s32 live;
                u8 unk1C[0x284];
                EftGlowRes res[2];
                EftQTask * __ptr32 __uptr * __ptr32 __uptr tasks;
                s32 * __ptr32 __uptr cfg;
                u8 unk6F8[8];
} EftGlowMgr;






typedef struct EftGlowCfg {
                u8 unk0[0x1AC];
                f32 fadeOutTime;
                u8 unk1B0[0x470];
                Vec4 color[9 * 5];
                Vec4 colorTex[4 * 5];
} EftGlowCfg;




typedef struct EftQEmitState {
    u8 unk0[0x2CC];
} EftQEmitState;

typedef struct EftQEmitGroupDef {
              u8 unk0;
              u8 count;
} EftQEmitGroupDef;

typedef struct EftQEmitGroup {
              EftQEmitGroupDef * __ptr32 __uptr def;
              u8 unk4[0xC];
} EftQEmitGroup;


typedef struct EftQEmitSet {
                u32 * __ptr32 __uptr mask;
                u8 unk4[8];
                EftQEmitGroup group[0x13];
                u8 unk13C[0x1E0];
                s32 unk31C;
                s32 * __ptr32 __uptr pack;
} EftQEmitSet;


typedef struct EftQSetMgr {
              EftQEmitSet * __ptr32 __uptr set;
} EftQSetMgr;




typedef struct EftRushBurstArg {
               EftQVec dir;
               s32 objId;
               s32 node;
               f32 scale;
               s32 unk1C;
} EftRushBurstArg;
# 200 "include/battle/eft_q.h"
typedef struct EftRushBurst {
                Vec4 pos;
                Vec4 dir;
                EftRushBurstArg arg;
                EftQEmitSet * __ptr32 __uptr set;
                EftQEmitState state;
                u8 nodes[0x250];
                u32 flags;
                f32 scale;
                u32 phase;
                f32 timer;
                f32 life;
                u8 unk574[0xC];
} EftRushBurst;






typedef struct EftCharEntry {
               EftQTask * __ptr32 __uptr task;
               void * __ptr32 __uptr list;
               void * __ptr32 __uptr lists[10];
} EftCharEntry;


typedef struct EftCharRoot {
              void * __ptr32 __uptr list;
              EftCharEntry * __ptr32 __uptr chars;
              s32 count;
} EftCharRoot;




typedef struct EftFlashArg {
               EftQVec color;
               f32 in;
               f32 hold;
               f32 out;
               s32 objId;
               s32 wait;
               u8 unk24[0xC];
} EftFlashArg;


typedef struct EftFlash {
               EftFlashArg arg;
               f32 fade;
               f32 inMax;
               f32 outMax;
               s32 pause;
               s32 phase;
               s32 frames;
               u8 unk48[8];
} EftFlash;


typedef struct EftFlashMgr {
              void * __ptr32 __uptr list;
              s32 flags;
              s32 rushState;
              s32 rushBits;
} EftFlashMgr;


typedef struct EftQScr {
              s32 x;
              s32 y;
              s32 z;
              s32 unkC;
} EftQScr;


typedef struct EftQVert {
    u8 unk0[0x30];
} EftQVert;


typedef struct EftQXyzf {
    u64 x : 16;
    u64 y : 16;
    u64 z : 24;
    u64 f : 8;
} EftQXyzf;

typedef struct EftQRgbaq {
    u8 r, g, b, a;
    f32 q;
} EftQRgbaq;

typedef struct EftQSt {
    f32 s, t;
} EftQSt;


typedef struct EftQSpritePkt {
               u32 dmaTag;
               struct EftQSpritePkt * __ptr32 __uptr next;
               u32 vif0;
               u32 vif1;
               u64 gifTag;
               u64 regs;
               u64 prim;
               EftQRgbaq rgbaq;
               EftQXyzf xyz0;
               EftQXyzf xyz1;
} EftQSpritePkt;


typedef struct EftQQuadPkt {
               u32 dmaTag;
               struct EftQQuadPkt * __ptr32 __uptr next;
               u32 vif0;
               u32 vif1;
               u64 gifTag;
               u64 regs;
               u64 prim;
               u64 tex0;
               EftQRgbaq rgbaq;
               EftQSt st0;
               EftQXyzf xyz0;
               EftQSt st1;
               EftQXyzf xyz1;
               EftQSt st2;
               EftQXyzf xyz2;
               EftQSt st3;
               EftQXyzf xyz3;
               u64 nop;
} EftQQuadPkt;






typedef struct EftTrailTexTbl {
                EftQTex tex[16];
                s32 unk100;
                u32 loaded;
} EftTrailTexTbl;


typedef struct EftTrailMgr {
                void * __ptr32 __uptr list;
                s32 unk4;
                EftTrailTexTbl tbl;
} EftTrailMgr;


typedef struct EftTrail {
                EftTrailTexTbl * __ptr32 __uptr tbl;
                s32 objId;
                u8 kind;
                f32 speed;
                f32 accel;
                f32 turn;
                f32 turnAccel;
                f32 width;
                f32 width0;
                s32 life;
                s32 flags;
                s32 fadeFrames;
                Vec4 * __ptr32 __uptr target;
                u8 unk34[0xC];
                Vec4 pos;
                Vec4 dir;
                Vec4 color;
                Vec4 pts[20];
                s32 count;
                s32 texFirst;
                s32 texCount;
                s32 unk1BC;
                EftQTex tex[4];
                u64 tex0[4];
} EftTrail;




typedef struct EftCharaFxArg {
              s32 objId;
              f32 scale;
} EftCharaFxArg;
# 395 "include/battle/eft_q.h"
typedef struct EftCharaFx {
                Vec4 pos[2];
                Vec4 dir;
                EftCharaFxArg arg;
                EftQEmitSet * __ptr32 __uptr set;
                EftQEmitState state[2];
                u8 unk5D4[0xC];
                u8 nodes[0x250];
                u32 flags;
                f32 scale;
                u32 phase;
                f32 unk83C;
                f32 life;
                s32 node;
                s32 nodeA;
                s32 nodeB;
                f32 offset;
                u8 unk854[0xC];
} EftCharaFx;



void EftGlow_UpdateTextures(EftGlow *w);
void EftGlow_SetType(EftGlow *w, s32 objId, s32 type, s32 paramFlags);
void EftGlow_Setup(EftGlow *w, s32 objId);
void EftGlowTask_Init(EftQTask *task, s32 *arg);
void EftGlowTask_Term(EftQTask *task);
void EftGlowTask_Update(EftQTask *task);
void EftGlowTask_PostUpdate(EftQTask *task);
void EftGlowTask_Reset(EftQTask *task);
void EftGlowTask_Draw(EftQTask *task);
void EftGlowMgr_Init(EftQTask *task);
void EftGlowMgr_Term(EftQTask *task);
void EftGlowMgr_Update(EftQTask *task);
s32 EftGlow_Start(s32 objId);
s32 EftGlow_FadeOut(s32 objId);
s32 EftGlow_Kill(s32 objId);
s32 EftGlow_Request(s32 objId, s32 cmd);
s32 EftGlow_IsActive(s32 objId);
void EftGlow_ChangeType(s32 objId, s32 type, s32 paramFlags);
Vec4 *EftGlow_GetColors(s32 type, s32 paramFlags);
void EftRushBurst_Emit(s32 objId, EftQTask *task, EftQEmitSet *set);
void EftRushBurst_Init(EftQTask *task, EftRushBurstArg *arg);
void EftRushBurst_Term(EftQTask *task);
void EftRushBurst_Update(EftQTask *task);
void EftRushBurst_Reset(EftQTask *task);
void EftRushBurst_PostUpdate(EftQTask *task);
void EftRushBurst_Draw(EftQTask *task);
void EftRushBurstMgr_Init(EftQTask *task, s32 *arg);
void EftRushBurstMgr_Term(EftQTask *task);
void EftRushBurstMgr_Update(EftQTask *task);
void EftRushBurst_Start(EftRushBurstArg *arg);
s32 EftRushBurst_Stage2(s32 objId);
s32 EftRushBurst_Stop(s32 objId);
void EftRushBurst_Nop(void);
void EftCharRoot_Init(EftQTask *task);
void EftCharRoot_Term(EftQTask *task);
void EftCharRoot_Update(EftQTask *task);
void EftChar_Init(EftQTask *task, s32 chr);
void EftChar_Term(EftQTask *task);
void EftChar_Update(EftQTask *task);
void EftChar_SetPool(s32 chr);
void EftChar_ResetPool(s32 chr);
void EftChar_CreateKind(s32 chr, s32 kind, s32 mode);
void EftChar_Kill(s32 chr);
void EftChar_Create(s32 chr);
void EftChar_SetList(s32 chr, s32 kind, void *list);
void *EftChar_GetList(s32 chr, s32 kind);
EftQTask *EftCharNull_Start(s32 chr);
void EftCharNullMgr_Init(EftQTask *task, s32 *arg);
void EftCharNullMgr_Term(EftQTask *task);
void EftCharNullMgr_Update(EftQTask *task);
void EftCharNull_Init(EftQTask *task, s32 chr);
void EftCharNull_Term(EftQTask *task);
void EftCharNull_Reset(EftQTask *task);
void EftCharNull_Update(EftQTask *task);
void EftCharNull_PostUpdate(EftQTask *task);
void EftCharNull_Draw(EftQTask *task);
EftQTask *EftFlash_Start(EftFlashArg *arg);
EftQTask *EftFlash_StartOwned(EftFlashArg *arg);
s32 EftFlash_GetPhase(EftQTask *task);
void EftFlash_SetPause(EftQTask *task, s32 pause);
void EftFlashMgr_Init(EftQTask *task);
void EftFlashMgr_Term(EftQTask *task);
void EftFlashMgr_Update(EftQTask *task);
void EftFlashMgr_Reset(EftQTask *task);
void EftFlash_Init(EftQTask *task, EftFlashArg *arg);
void EftFlash_Term(EftQTask *task);
void EftFlash_Reset(EftQTask *task);
void EftFlash_Update(EftQTask *task);
void EftFlash_Draw(EftQTask *task);
s32 EftFlash_GetRushState(void);
void EftTrail_Start(Vec4 *pos, Vec4 *dir, s32 life, Vec4 *target, f32 speed, f32 accel, f32 turn, f32 turnAccel);
void EftTrail_StartOwned(u8 kind, s32 objId, Vec4 *pos, Vec4 *color, EftTrailTexTbl *tbl, f32 width);
void EftTrail_End(EftQTask *task, s32 frames);
void EftTrail_SetColor(EftQTask *task, Vec4 *color);
void EftTrail_GetPos(EftQTask *task, Vec4 *out);
void EftTrail_SetPos(EftQTask *task, Vec4 *pos);
void EftTrail_SetWidth(EftQTask *task, f32 width);
void EftTrailMgr_Init(EftQTask *task);
void EftTrailMgr_Term(EftQTask *task);
void EftTrailMgr_Update(EftQTask *task);
void EftTrail_Init(EftQTask *task, EftTrail *arg);
void EftTrail_Term(EftQTask *task);
void EftTrail_Reset(EftQTask *task);
void EftTrail_Update(EftQTask *task);
void EftTrail_Draw(EftQTask *task);
void EftTrail_UpdateTextures(EftTrail *w);
void EftTrail_SetTextures(EftTrail *w, EftQTex *src);
void EftTrail_DrawSprite(u8 r, u8 g, u8 b, u8 a, f32 x, f32 y, f32 z, f32 w, f32 h, f32 u0, f32 v0, f32 u1, f32 v1, f32 scale, f32 rot, s32 layer, u64 tex0);
void EftCharaFx_Emit(s32 objId, EftQTask *task, EftQEmitSet *set, EftQEmitState *state, Vec4 *pos);
void EftCharaFx_Init(EftQTask *task, EftCharaFxArg *arg);
void EftCharaFx_Term(EftQTask *task);
void EftCharaFx_Update(EftQTask *task);
void EftCharaFx_Reset(EftQTask *task);
void EftCharaFx_PostUpdate(EftQTask *task);
void EftCharaFx_Draw(EftQTask *task);
void EftCharaFxMgr_Init(EftQTask *task, s32 *arg);
void EftCharaFxMgr_Term(EftQTask *task);
void EftCharaFxMgr_Update(EftQTask *task);
s32 EftCharaFx_Start(EftCharaFxArg *arg);
# 5 "/src/src/battle/eft_q.c" 2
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
# 6 "/src/src/battle/eft_q.c" 2





typedef struct EftQBattleWork {
                 u8 unk0[0x19F0];
                 u64 flags;
} EftQBattleWork;


typedef struct EftQView {
                u8 unk0[0x140];
                Mtx44 world2screen;
                u8 unk180[0xA0];
                Vec4 pos;
} EftQView;

extern EftQView * __ptr32 __uptr gBtlCamView;

extern void *memset(void *dst, s32 c, u32 n);
extern void Vec4_Set(Vec4 *dst, f32 x, f32 y, f32 z, f32 w);
extern void Vec4_Copy(Vec4 *dst, Vec4 *src);
extern void Vec4_Sub(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec3_Add(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec3_Sub(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec4_Scale(Vec4 *dst, Vec4 *src, f32 s);
extern void Vec3_Scale(Vec4 *dst, Vec4 *src, f32 s);
extern f32 Vec3_Dot(Vec4 *a, Vec4 *b);
extern void Vec3_Cross(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec3_Normalize(Vec4 *dst, Vec4 *src);
extern void Vu0Cur_Push(void);
extern void Vu0Cur_LoadMtx(Mtx44 *m);
extern void Vu0Cur_Pop(void);
extern void Vec4_Lerp(Vec4 *dst, Vec4 *a, Vec4 *b, f32 t);
extern void Mtx_MulVec4(Vec4 *dst, Mtx44 *m, Vec4 *v);

extern void Vec3_ScaleAdd(Vec4 *dst, Vec4 *dir, Vec4 *from, f32 len);




extern f32 Vec3_Dist(Vec4 *a, Vec4 *b);
extern s32 Vu0Cur_ProjectPoints(EftQScr *out, Vec4 *pos, s32 count);
extern void ClipVtx_Set(EftQVert *out, Vec4 *pos, Vec4 *uv, Vec4 *col);
extern void EftGfx_DrawPolyAvgZ(EftQVert *verts, s32 arg1, s32 arg2, s32 arg3, s32 flip, u64 tex, s32 zOfs);
extern void EftMath_MtxFromDir(Mtx44 *out, Vec4 *dir, f32 angle);
extern void Mtx_ProjectPoints(EftQScr *out, Mtx44 *m, Vec4 *pos, s32 count);
extern s32 IVec4_InGsRange4(EftQScr *a, EftQScr *b, EftQScr *c, EftQScr *d);

extern EftQBattleWork *Battle_GetWork(void);
extern s32 Battle_IsSplitScreen(void);
extern s32 BtlPool_GetCurrent(void);
extern void BtlPool_SetCurrent(s32 slot);
extern void BtlPool_Reset(s32 slot);
extern void *BtlPool_Alloc(s32 slot, s32 size);
extern void BtlPool_Free(s32 slot, void *ptr);
extern s32 BtlScene_GetCharCount(void);
extern s32 *BtlScene_GetCommonEntry(s32 idx);
extern s32 *BtlScene_GetCharPackEntry(s32 side, s32 idx);
extern s32 BtlScene_TestCharPackBit(s32 side, s32 bit);
extern s32 BtlScene_IsCharInView(s32 objId);
extern s32 BtlScene_IsEffectStopped(s32 objId, s32 kind);
extern s32 BtlScene_IsEffectHidden(s32 objId, s32 kind);
extern void BtlScene_Reset(s32 mode);
extern void *BtlTask_CreateChildList(EftQTask *task, s32 count, s32 workSize);
extern EftQTask *BtlTaskList_AddTail(void *list, void *cls, void *arg);
extern void BtlTask_Kill(EftQTask *task);
extern void BtlTask_SetDead(EftQTask *task);
extern void BtlTask_SetOwnerTag(EftQTask *task, s32 flag);
extern EftQTask *BtlTask_GetParent(EftQTask *task);
extern u64 EftVram_AddTex(EftQTex *tex, s32 a, s32 b);
extern u64 EftVram_AddImage(EftQTex *tex, s32 a, s32 b);
extern u64 EftVram_AddClut(EftQTex *tex);
extern void EftTexSet_Load32(EftQTexSet *set, s32 *entry);

extern s32 BtlCharApi_GetChara(s32 objId);
extern f32 BtlCharApi_GetHeight(s32 objId);
extern s32 BtlCharApi_ObjGetParamFlags0(s32 objId);
extern s32 BtlCharApi_GetAuraType(s32 objId);
extern s32 BtlCharApi_HasKiBlastType2(s32 objId);
extern s32 BtlCharApi_HasKiBlastType3(s32 objId);
extern void BtlCharApi_GetNodePos(s32 objId, s32 node, Vec4 *out);
extern void BtlCharApi_GetNodeMtx(s32 objId, s32 node, Mtx44 *out);
extern s32 BtlCharApi_IsHidden(s32 objId);
extern s32 BtlCharApi_IsModelNew(s32 objId);
extern s32 BtlCharApi_ObjTestFlagBit21(s32 objId);
extern s32 BtlCharApi_IsFlag8Action104(s32 objId);
extern s32 BtlCharApi_GetMemberUnk60(s32 objId);
extern s32 BtlCharApi_TestFlag2B(s32 objId);
extern s32 BtlCharApi_IsInRushSequence(s32 objId);
extern s32 BtlCharApi_GetRushFinishPhase(s32 objId);



extern EftGlowMgr * __ptr32 __uptr gEftGlow;
extern EftGlowCfg * __ptr32 __uptr gEftGlowCfg;
extern EftGlowCfg * __ptr32 __uptr gEftGlowCfg2;
extern void * __ptr32 __uptr gEftGlowList;
extern u8 gEftGlowClass[0x18];


extern void EftGlow_BuildTables(void);
extern void EftGlow_Begin(EftGlow *w, s32 *arg);
extern void EftGlow_Step(EftGlow *w, s32 objId);
extern void EftGlow_FreeParts(s32 objId);
extern void EftGlow_StepParts(EftGlow *w, s32 objId);
extern void EftGlow_DrawParts(EftGlow *w, s32 objId, f32 alpha);




static inline void EftGlow_ColorFromBytes(Vec4 *dst, Vec4 *src) {
    Vec4_Scale(dst, src, 0x808080p-31f);
}




static inline void EftGlow_SetBaseColors(EftGlow *w, u8 textured, s32 row) {
    if (textured) {
        Vec4_Scale(&w->colorA, &gEftGlowCfg->colorTex[row * 5], 0x808080p-31f);
        Vec4_Scale(&w->colorB, &gEftGlowCfg->colorTex[row * 5], 0x808080p-31f);
        w->colorB.w = 0x0p0f;
    } else {
        Vec4_Scale(&w->colorA, &gEftGlowCfg->color[w->type * 5], 0x808080p-31f);
        Vec4_Scale(&w->colorB, &gEftGlowCfg->color[w->type * 5], 0x808080p-31f);
        w->colorB.w = 0x0p0f;
    }
}


void EftGlow_UpdateTextures(EftGlow *w) {
    EftGlowMgr * __ptr32 __uptr mgr = gEftGlow;
    EftQTexSet * __ptr32 __uptr set = &mgr->res[0].tex;
    EftGlowRes * __ptr32 __uptr res;
    s32 i;

    if (w->flags & 0x20) {
        u64 tex0 = EftVram_AddImage(&mgr->res[0].tex.entry[8], 1, 0);

        for (i = w->texFirst; i < w->texFirst + w->texCount; i++) {
            EftGlowTexView * __ptr32 __uptr v = (EftGlowTexView * __ptr32 __uptr )&w->paramFlags;

            v->tex[i - w->texFirst] = tex0 | ((u64)EftVram_AddClut(&set->entry[i]) << 37);
        }
    } else {
        w->tex[0] = EftVram_AddImage(&set->entry[0], 1, 0);
        w->tex[0] |= (u64)EftVram_AddClut(&set->entry[w->type]) << 37;
    }
    mgr = gEftGlow;
    res = &mgr->res[1];
    if (res->ready == 0) {
        EftQTexSet * __ptr32 __uptr set2 = &mgr->res[1].tex;

        for (i = 0; i < set2->count; i++) {
            set2->entry[i].tex0 = EftVram_AddTex(&set2->entry[i], 1, 0);
        }
        res->ready = 1;
    }
}



void EftGlow_SetType(EftGlow *w, s32 objId, s32 type, s32 paramFlags) {
    s32 row = 0;
    s32 i;
    s32 textured;

    w->paramFlags = paramFlags;
    w->flags &= ~0x20;
    if ((u32)(type - 8) < 3) {
        w->flags |= 0x20;
        type = 8;
        w->texCount = 1;
        w->texFirst = type;
    }
    switch (type) {
    case 8:
        w->texFirst = type;
        w->texCount = 2;
        break;
    case 9:
        w->texFirst = 10;
        w->texCount = 2;
        row = 2;
        break;
    case 10:
        w->texFirst = 12;
        w->texCount = 2;
        row = 3;
        break;
    }
    w->type = type;
    w->type2 = type;
    w->layers = 1;
    textured = w->flags & 0x20;
    if (textured) {
        w->layers = 2;
    }
    EftGlow_SetBaseColors(w, textured, row);
    for (i = 0; i < 4; i++) {
        if (w->flags & 0x20) {
            EftGlow_ColorFromBytes(&w->color[i], &gEftGlowCfg->colorTex[row * 5 + i + 1]);
        } else {
            s32 j;

            if (w->type < 8) {
                j = 0;
            } else {
                j = i;
            }
            EftGlow_ColorFromBytes(&w->color[i], &gEftGlowCfg->color[w->type * 5 + j + 1]);
        }
    }
}


void EftGlow_Setup(EftGlow *w, s32 objId) {
    s32 paramFlags = BtlCharApi_ObjGetParamFlags0(objId);
    s32 type = BtlCharApi_GetAuraType(objId);

    EftGlow_SetType(w, objId, type, paramFlags);
    w->scale = BtlCharApi_GetHeight(objId) / 0x9accccp-19f;
}


void EftGlowTask_Init(EftQTask *task, s32 *arg) {
    EftGlow * __ptr32 __uptr w = task->work;

    memset(w, 0, sizeof(EftGlow));
    EftGlow_Setup(w, arg[0]);
    EftGlow_Begin(w, arg);
    gEftGlow->live++;
}


void EftGlowTask_Term(EftQTask *task) {
    EftGlow * __ptr32 __uptr w = task->work;
    s32 * __ptr32 __uptr objId = &w->objId;

    EftGlow_FreeParts(*objId);
    w->flags = 0;
    gEftGlow->live--;
    gEftGlow->tasks[*objId] = 0;
}


void EftGlowTask_Update(EftQTask *task) {
    EftGlow * __ptr32 __uptr w = task->work;
    s32 * __ptr32 __uptr objId = &w->objId;

    if (BtlCharApi_IsModelNew(*objId)) {
        w->flags |= 0x10;
    }
    EftGlow_Setup(w, *objId);
    w->flags &= ~0x10;
    if (!(Battle_GetWork()->flags & 0x100)) {
        EftGlow_Step(w, *objId);
        switch (w->step) {
        case 0:
            w->step = 1;
            break;
        case 1:
            w->step = 2;
            break;
        case 2:
            break;
        }
        EftGlow_StepParts(w, *objId);
    }
    if (w->flags & 0x04) {
        BtlTask_SetDead(task);
    } else {
        EftGlow_UpdateTextures(w);
    }
}


void EftGlowTask_PostUpdate(EftQTask *task) {
    if (Battle_GetWork()->flags & 0x100) {
    }
}


void EftGlowTask_Reset(EftQTask *task) {
    BtlTask_SetDead(task);
}


void EftGlowTask_Draw(EftQTask *task) {
    f32 alpha = 0x800000p-23f;
    EftGlow * __ptr32 __uptr w = task->work;
    s32 * __ptr32 __uptr objId = &w->objId;

    if (BtlCharApi_IsHidden(*objId)) {
        return;
    }
    if (BtlScene_IsCharInView(*objId) && BtlCharApi_ObjTestFlagBit21(*objId)) {
        alpha = 0x999999p-25f;
    }
    Vu0Cur_Push();
    Vu0Cur_LoadMtx(&gBtlCamView->world2screen);
    EftGlow_DrawParts(w, *objId, alpha);
    Vu0Cur_Pop();
}


void EftGlowMgr_Init(EftQTask *task) {
    s32 i;

    gEftGlow = ({ __auto_type __r2l1 = (sizeof(EftGlowMgr)); __auto_type __r2l2 = (BtlPool_GetCurrent()); BtlPool_Alloc(__r2l2, __r2l1); });
    memset(gEftGlow, 0, sizeof(EftGlowMgr));
    gEftGlow->charCount = BtlScene_GetCharCount();
    gEftGlow->partMax = gEftGlow->charCount * 70;
    gEftGlow->unkC = 0;
    gEftGlow->unk10 = 0;
    gEftGlow->unk14 = 0;
    gEftGlow->parts = ({ __auto_type __r2l3 = (gEftGlow->partMax * 0xC0); __auto_type __r2l4 = (BtlPool_GetCurrent()); BtlPool_Alloc(__r2l4, __r2l3); });
    memset(gEftGlow->parts, 0, gEftGlow->partMax * 0xC0);
    gEftGlow->tasks = ({ __auto_type __r2l5 = (gEftGlow->charCount * 4); __auto_type __r2l6 = (BtlPool_GetCurrent()); BtlPool_Alloc(__r2l6, __r2l5); });
    memset(gEftGlow->tasks, 0, gEftGlow->charCount * 4);
    gEftGlow->res[0].entry = BtlScene_GetCommonEntry(9);
    gEftGlow->res[1].entry = BtlScene_GetCommonEntry(8);
    for (i = 0; i < 2; i++) {
        EftTexSet_Load32(&gEftGlow->res[i].tex, gEftGlow->res[i].entry);
    }
    gEftGlow->cfg = BtlScene_GetCommonEntry(7);
    gEftGlowCfg2 = gEftGlowCfg = (EftGlowCfg * __ptr32 __uptr )gEftGlow->cfg;
    for (i = 0; i < gEftGlow->charCount; i++) {
        gEftGlow->tasks[i] = 0;
    }
    EftGlow_BuildTables();
    gEftGlowList = BtlTask_CreateChildList(task, gEftGlow->charCount, sizeof(EftGlow));
}


void EftGlowMgr_Term(EftQTask *task) {
    ({ __auto_type __r2l7 = (gEftGlow->tasks); __auto_type __r2l8 = (BtlPool_GetCurrent()); BtlPool_Free(__r2l8, __r2l7); });
    ({ __auto_type __r2l9 = (gEftGlow->parts); __auto_type __r2l10 = (BtlPool_GetCurrent()); BtlPool_Free(__r2l10, __r2l9); });
    ({ __auto_type __r2l11 = (gEftGlow); __auto_type __r2l12 = (BtlPool_GetCurrent()); BtlPool_Free(__r2l12, __r2l11); });
    gEftGlow = 0;
}


void EftGlowMgr_Update(EftQTask *task) {
    s32 i;

    for (i = 0; i < 2; i++) {
        gEftGlow->res[i].ready = 0;
    }
}


s32 EftGlow_Start(s32 objId) {
    s32 arg[4];
    EftQTask * __ptr32 __uptr task;

    if (gEftGlow->tasks[objId] == 0) {
        arg[0] = objId;
        task = BtlTaskList_AddTail(gEftGlowList, gEftGlowClass, arg);
        if (task == 0) {
            return 0;
        }
        gEftGlow->tasks[objId] = task;
    } else {
        EftGlow * __ptr32 __uptr w = gEftGlow->tasks[objId]->work;

        EftGlow_Begin(w, &w->objId);
    }
    return 1;
}


s32 EftGlow_FadeOut(s32 objId) {
    EftQTask * __ptr32 __uptr task = gEftGlow->tasks[objId];

    if (task != 0) {
        EftGlow * __ptr32 __uptr w = task->work;

        if (!(w->flags & 0x01)) {
            return 0;
        }
        if (w->flags & 0x02) {
            return 0;
        }
        w->flags |= 0x02;
        w->fade = 2;
        w->fadeTime = gEftGlowCfg->fadeOutTime;
        w->fadeFrom = 0x800000p-23f;
        w->unk14 = 9;
    }
    return 1;
}


s32 EftGlow_Kill(s32 objId) {
    EftQTask * __ptr32 __uptr task = gEftGlow->tasks[objId];

    if (task != 0) {
        EftGlow * __ptr32 __uptr w = task->work;

        if (!(w->flags & 0x01)) {
            return 0;
        }
        w->flags |= 0x04;
    }
    return 1;
}


s32 EftGlow_Request(s32 objId, s32 cmd) {
    if (gEftGlow == 0) {
        return 0;
    }
    switch (cmd) {
    case 0:
        EftGlow_Start(objId);
        break;
    case 1:
        EftGlow_FadeOut(objId);
        break;
    case 2:
        EftGlow_Kill(objId);
        break;
    }
    return 1;
}


s32 EftGlow_IsActive(s32 objId) {
    s32 ret = 1;
    EftQTask * __ptr32 __uptr task;

    if (gEftGlow == 0) {
        return 0;
    }
    task = gEftGlow->tasks[objId];
    if (task != 0) {
        if (!(((EftGlow * __ptr32 __uptr )task->work)->flags & 0x01)) {
            ret = 0;
        }
    } else {
        return 0;
    }
    return ret;
}


void EftGlow_ChangeType(s32 objId, s32 type, s32 paramFlags) {
    if (objId < 2) {
        if (gEftGlow == 0) {
            return;
        }
        if (type < 0) {
            return;
        }
        if (gEftGlow->tasks[objId] == 0) {
            return;
        }
        EftGlow_SetType(gEftGlow->tasks[objId]->work, objId, type, paramFlags);
    }
}


Vec4 *EftGlow_GetColors(s32 type, s32 paramFlags) {
    if (gEftGlow == 0) {
        return 0;
    }
    if (type < 0) {
        return 0;
    }
    if (!(paramFlags & 0x5E)) {
        if (type >= 9) {
            return 0;
        }
        return &gEftGlowCfg->color[type * 5];
    }
    if (type >= 5) {
        return 0;
    }
    return &gEftGlowCfg->colorTex[type * 5];
}



extern void EftEmit_LoadSet(void *arg, EftQEmitSet *set, s32 a2, s32 *pack, s32 a4, s32 a5);
extern void EftEmit_FreeSet(EftQEmitSet *set);
extern void EftEmit_BeginFrame(EftQEmitSet *set);
extern s32 EftEmit_GetEndFrames(EftQEmitSet *set);
extern void EftEmit_InitState(EftQEmitSet *set, EftQEmitState *state);
extern void EftEmit_TermState(EftQEmitSet *set, EftQEmitState *state);
extern s32 EftEmit_GetFlagsFromMask(EftQEmitSet *set, EftQEmitState *state, s32 objId, s32 group, s32 sub, s32 end,
                                    s32 fast, s32 mask);
extern void EftEmit_Spawn(EftQEmitSet *set, EftQEmitState *state, void *nodes, Vec4 *pos, Vec4 *dir, s32 objId, s32 node,
                          s32 arg7, s32 group, s32 sub, s32 flags, f32 scale);
extern void EftEmit_KillAll(EftQEmitSet *set, EftQEmitState *state);
extern s32 EftEmit_UpdateAlive(EftQEmitSet *set, EftQEmitState *state);
extern void EftEmit_SetNode(void *nodes, s32 slot, s32 node, Vec4 *pos);
extern void EftEmit_RefreshFixedNodes(s32 objId, void *nodes);

extern void EftCharSlot_Set2(s32 objId, EftQTask *task);
extern void EftCharSlot_Clear2(s32 objId);
extern EftQTask *EftCharSlot_Get2(s32 objId);

extern u8 gEftRushBurstClass[0x18];

void EftChar_SetList(s32 objId, s32 kind, void *list);
void *EftChar_GetList(s32 objId, s32 kind);


void EftRushBurst_Emit(s32 objId, EftQTask *task, EftQEmitSet *set) {
    EftRushBurst * __ptr32 __uptr w = task->work;
    s32 group;
    s32 sub;

    for (group = 0; group < 0x13; group++) {
        if (*set->mask & (1 << group)) {
            EftQEmitGroupDef * __ptr32 __uptr def = set->group[group].def;

            for (sub = 0; sub < def->count; sub++) {
                s32 spawn = EftEmit_GetFlagsFromMask(set, &w->state, objId, group, sub, w->flags & 0x02, 0,
                                                     w->phase);

                if (spawn != 0) {
                    EftEmit_Spawn(set, &w->state, w->nodes, &w->pos, &w->dir, objId, 0, 3, group, sub, spawn, w->scale);
                }
            }
        }
    }
}


void EftRushBurst_Init(EftQTask *task, EftRushBurstArg *arg) {
    EftQSetMgr * __ptr32 __uptr mgr = BtlTask_GetParent(task)->work;
    EftRushBurst * __ptr32 __uptr w = task->work;
    Vec4 * __ptr32 __uptr dir = &w->dir;
    EftQEmitSet * __ptr32 __uptr set = mgr->set;

    memset(w, 0, sizeof(EftRushBurst));
    w->arg = *arg;
    w->flags |= 0x01;
    w->scale = arg->scale;
    BtlCharApi_GetNodePos(arg->objId, arg->node, &w->pos);
    Vec4_Copy(dir, (Vec4 * __ptr32 __uptr )&arg->dir);
    w->dir.w = 0x800000p-23f;
    Vec3_Normalize(dir, dir);
    w->set = set;
    EftEmit_InitState(set, &w->state);
    w->phase |= 1;
    EftEmit_SetNode(w->nodes, 0, arg->node, 0);
    w->flags |= 0x20;
    w->life = EftEmit_GetEndFrames(w->set);
    BtlTask_SetOwnerTag(task, ((arg->objId)==0 ? 0x800u : ((unsigned)(arg->objId)-2<14) ? ((unsigned)((arg->objId)-1)<<20) : 0x1000u));
}


void EftRushBurst_Term(EftQTask *task) {
    EftRushBurst * __ptr32 __uptr w = task->work;
    EftRushBurstArg * __ptr32 __uptr arg = &w->arg;

    EftEmit_TermState(w->set, &w->state);
    w->flags = 0;
    EftCharSlot_Clear2(arg->objId);
}


void EftRushBurst_Update(EftQTask *task) {
    EftRushBurst * __ptr32 __uptr w = task->work;
    EftRushBurstArg * __ptr32 __uptr arg = &w->arg;
    void * __ptr32 __uptr nodes;

    if (!BtlScene_IsEffectStopped(arg->objId, 3)) {
        if (w->flags & 0x04) {
            if (!(w->flags & 0x08)) {
                w->phase |= 2;
                nodes = w->nodes;
                EftEmit_SetNode(nodes, 1, arg->node, 0);
                w->flags |= 0x08;
            } else {
                nodes = w->nodes;
            }
        } else {
            nodes = w->nodes;
        }
        BtlCharApi_GetNodePos(arg->objId, arg->node, &w->pos);
        EftEmit_RefreshFixedNodes(arg->objId, nodes);
        EftRushBurst_Emit(arg->objId, task, w->set);
        if (w->flags & 0x02) {
            w->timer += 0x800000p-23f;
            if (w->timer >= w->life) {
                w->flags |= 0x10;
            }
        }
    }
    if (w->flags & 0x10) {
        BtlTask_SetDead(task);
    }
}


void EftRushBurst_Reset(EftQTask *task) {
    EftRushBurst * __ptr32 __uptr w = task->work;

    if (!(w->flags & 0x80)) {
        w->flags |= 0x80;
        EftEmit_KillAll(w->set, &w->state);
    }
    BtlTask_SetDead(task);
}


void EftRushBurst_PostUpdate(EftQTask *task) {
    EftRushBurst * __ptr32 __uptr w = task->work;

    if (w->flags & 0x40) {
        if (!EftEmit_UpdateAlive(w->set, &w->state)) {
            w->flags &= ~0x20;
        } else {
            w->flags |= 0x20;
        }
        w->phase = 0;
    }
    w->flags |= 0x40;
}


void EftRushBurst_Draw(EftQTask *task) {
}



void EftRushBurstMgr_Init(EftQTask *task, s32 *arg) {
    EftQSetMgr * __ptr32 __uptr mgr = task->work;
    EftQEmitSet * __ptr32 __uptr set;
    s32 * __ptr32 __uptr pack;
    void * __ptr32 __uptr list;

    mgr->set = ({ __auto_type __r2l13 = (sizeof(EftQEmitSet)); __auto_type __r2l14 = (BtlPool_GetCurrent()); BtlPool_Alloc(__r2l14, __r2l13); });
    memset(mgr->set, 0, sizeof(EftQEmitSet));
    set = mgr->set;
    pack = BtlScene_GetCharPackEntry(arg[0], 7);
    set->pack = pack;
    if (pack != 0) {
        EftEmit_LoadSet(0, set, 0, pack, 2, 1);
    }
    list = BtlTask_CreateChildList(task, 4, sizeof(EftRushBurst));
    EftChar_SetList(arg[0], arg[1], list);
}


void EftRushBurstMgr_Term(EftQTask *task) {
    EftQSetMgr * __ptr32 __uptr mgr = task->work;

    if (mgr->set->pack != 0) {
        EftEmit_FreeSet(mgr->set);
    }
    if (mgr->set != 0) {
        ({ __auto_type __r2l15 = (mgr->set); __auto_type __r2l16 = (BtlPool_GetCurrent()); BtlPool_Free(__r2l16, __r2l15); });
    }
}


void EftRushBurstMgr_Update(EftQTask *task) {
    EftQSetMgr * __ptr32 __uptr mgr = task->work;

    if (mgr->set->pack != 0) {
        EftEmit_BeginFrame(mgr->set);
    }
}


void EftRushBurst_Start(EftRushBurstArg *arg) {
    EftRushBurstArg init;
    void * __ptr32 __uptr list;
    EftQTask * __ptr32 __uptr task;

    init = *arg;
    list = EftChar_GetList(init.objId, 5);
    if (list != 0) {
        task = BtlTaskList_AddTail(list, gEftRushBurstClass, &init);
        if (task != 0) {
            EftCharSlot_Set2(init.objId, task);
        }
    }
}


s32 EftRushBurst_Stage2(s32 objId) {
    EftQTask * __ptr32 __uptr task = EftCharSlot_Get2(objId);
    EftRushBurst * __ptr32 __uptr w;

    if (task == 0) {
        return 0;
    }
    w = task->work;
    if (!(w->flags & 0x01)) {
        return 0;
    }
    w->flags |= 0x04;
    return 1;
}


s32 EftRushBurst_Stop(s32 objId) {
    EftQTask * __ptr32 __uptr task = EftCharSlot_Get2(objId);
    EftRushBurst * __ptr32 __uptr w;

    if (task == 0) {
        return 0;
    }
    w = task->work;
    if (!(w->flags & 0x01)) {
        return 0;
    }
    w->flags |= 0x02;
    return 1;
}


void EftRushBurst_Nop(void) {
}



extern EftCharRoot * __ptr32 __uptr gEftChar;
extern u8 gEftCharClass[0x18];
extern void * __ptr32 __uptr gEftCharKindClass[11];
extern u8 gEftKiBombMgrClass[0x18];
extern u8 D_002C3E00[0x18];







void EftChar_SetPool(s32 chr);
void EftChar_ResetPool(s32 chr);
void EftChar_CreateKind(s32 chr, s32 kind, s32 mode);


void EftCharRoot_Init(EftQTask *task) {
    s32 i;
    s32 size;

    BtlPool_SetCurrent(6);
    gEftChar = ({ __auto_type __r2l17 = (sizeof(EftCharRoot)); __auto_type __r2l18 = (BtlPool_GetCurrent()); BtlPool_Alloc(__r2l18, __r2l17); });
    memset(gEftChar, 0, sizeof(EftCharRoot));
    gEftChar->count = BtlScene_GetCharCount();
    size = gEftChar->count * sizeof(EftCharEntry);
    gEftChar->chars = ({ __auto_type __r2l19 = (size); __auto_type __r2l20 = (BtlPool_GetCurrent()); BtlPool_Alloc(__r2l20, __r2l19); });
    memset(gEftChar->chars, 0, size);
    gEftChar->list = BtlTask_CreateChildList(task, gEftChar->count, 0);
    for (i = 0; i < gEftChar->count; i++) {
        EftCharEntry * __ptr32 __uptr c = &gEftChar->chars[i];

        c->task = BtlTaskList_AddTail(gEftChar->list, gEftCharClass, (void * __ptr32 __uptr )i);
    }
}


void EftCharRoot_Term(EftQTask *task) {
    BtlPool_SetCurrent(6);
    ({ __auto_type __r2l21 = (gEftChar->chars); __auto_type __r2l22 = (BtlPool_GetCurrent()); BtlPool_Free(__r2l22, __r2l21); });
    ({ __auto_type __r2l23 = (gEftChar); __auto_type __r2l24 = (BtlPool_GetCurrent()); BtlPool_Free(__r2l24, __r2l23); });
    gEftChar = 0;
    BtlPool_Reset(6);
    BtlPool_Reset(7);
    BtlPool_Reset(8);

    {
        s32 k;

        for (k = 0; k < 14; k++) {
            BtlPool_Reset((10 + 2 * (k)));
        }
    }

}


void EftCharRoot_Update(EftQTask *task) {
}



void EftChar_Init(EftQTask *task, s32 chr) {
    EftCharEntry * __ptr32 __uptr c;
    s32 kind;
    s32 on;
    s32 mode;

    EftChar_SetPool(chr);
    task->step = chr;
    c = &gEftChar->chars[chr];
    c->list = BtlTask_CreateChildList(task, 10, 4);
    for (kind = 0; kind < 10; kind++) {
        mode = 0;
        if (kind == 3) {
            on = BtlScene_TestCharPackBit(chr, 3);
        } else if (kind == 6) {
            on = 0;
        } else {
            on = BtlScene_TestCharPackBit(chr, kind + 1);
        }
        if (BtlCharApi_HasKiBlastType2(chr) && kind == 1) {
            on = 1;
            mode = 2;
        }
        if (BtlCharApi_HasKiBlastType3(chr) && kind == 2) {
            on = 1;
            mode = 4;
        }
        if (BtlCharApi_HasKiBlastType3(chr) && kind == 3) {
            on = 0;
        }
        if (on) {
            EftChar_CreateKind(chr, kind, mode);
        }
    }
}


void EftChar_Term(EftQTask *task) {
    s32 chr = task->step;
    s32 i;

    if (gEftChar != 0) {
        EftCharEntry * __ptr32 __uptr c = &gEftChar->chars[chr];

        for (i = 10 - 1; i >= 0; i--) {
            c->lists[i] = 0;
        }
    }
    EftChar_ResetPool(chr);
}


void EftChar_Update(EftQTask *task) {
}


void EftChar_SetPool(s32 chr) {
    BtlPool_SetCurrent(((chr) == 0 ? 7 : (chr) >= 2 ? (10 + 2 * ((chr) - 2)) : 8));
}


void EftChar_ResetPool(s32 chr) {
    BtlPool_Reset(((chr) == 0 ? 7 : (chr) >= 2 ? (10 + 2 * ((chr) - 2)) : 8));
}


void EftChar_CreateKind(s32 chr, s32 kind, s32 mode) {
    s32 arg[2];
    EftCharEntry * __ptr32 __uptr c = &gEftChar->chars[chr];
    void * __ptr32 __uptr cls = 0;

    if (mode != 0) {
        if (mode & 2) {
            cls = D_002C3E00;
        }
        if (mode & 4) {
            cls = gEftKiBombMgrClass;
        }
    } else {
        cls = gEftCharKindClass[kind];
    }
    c->lists[kind] = 0;
    arg[0] = chr;
    arg[1] = kind;
    BtlTaskList_AddTail(c->list, cls, arg);
}



void EftChar_Kill(s32 chr) {
    EftCharEntry * __ptr32 __uptr c = &gEftChar->chars[chr];

    if (c->task != 0) {
        BtlScene_Reset(((chr)==0 ? 2 : ((unsigned)(chr)-2<14) ? (chr)+3 : 3));
        EftChar_SetPool(chr);
        BtlTask_Kill(c->task);
        c->task = 0;
    }
}


void EftChar_Create(s32 chr) {
    EftCharEntry * __ptr32 __uptr c = &gEftChar->chars[chr];

    if (c->task == 0) {
        c->task = BtlTaskList_AddTail(gEftChar->list, gEftCharClass, (void * __ptr32 __uptr )chr);
    }
}


void EftChar_SetList(s32 chr, s32 kind, void *list) {
    EftCharEntry * __ptr32 __uptr c = &gEftChar->chars[chr];

    c->lists[kind] = list;
}


void *EftChar_GetList(s32 chr, s32 kind) {
    EftCharEntry * __ptr32 __uptr c = &gEftChar->chars[chr];

    return c->lists[kind];
}



extern u8 gEftCharNullClass[0x18];


EftQTask *EftCharNull_Start(s32 chr) {
    void * __ptr32 __uptr list = EftChar_GetList(chr, 0);

    if (list != 0) {
        return BtlTaskList_AddTail(list, gEftCharNullClass, (void * __ptr32 __uptr )chr);
    }
}


void EftCharNullMgr_Init(EftQTask *task, s32 *arg) {
    void * __ptr32 __uptr * __ptr32 __uptr mgr = task->work;
    void * __ptr32 __uptr list;

    *mgr = 0;
    *mgr = ({ __auto_type __r2l25 = (BtlPool_GetCurrent()); BtlPool_Alloc(__r2l25, 4); });
    memset(*mgr, 0, 4);
    list = BtlTask_CreateChildList(task, 1, 4);
    EftChar_SetList(arg[0], arg[1], list);
}


void EftCharNullMgr_Term(EftQTask *task) {
    void * __ptr32 __uptr * __ptr32 __uptr mgr = task->work;

    if (*mgr != 0) {
        ({ __auto_type __r2l26 = (*mgr); __auto_type __r2l27 = (BtlPool_GetCurrent()); BtlPool_Free(__r2l27, __r2l26); });
        *mgr = 0;
    }
}


void EftCharNullMgr_Update(EftQTask *task) {
}


void EftCharNull_Init(EftQTask *task, s32 chr) {
    s32 * __ptr32 __uptr w = task->work;

    *w = 0;
    BtlTask_SetOwnerTag(task, ((chr)==0 ? 0x800u : ((unsigned)(chr)-2<14) ? ((unsigned)((chr)-1)<<20) : 0x1000u));
}


void EftCharNull_Term(EftQTask *task) {
}


void EftCharNull_Reset(EftQTask *task) {
    BtlTask_SetDead(task);
}


void EftCharNull_Update(EftQTask *task) {
    BtlTask_SetDead(task);
}


void EftCharNull_PostUpdate(EftQTask *task) {
}


void EftCharNull_Draw(EftQTask *task) {
}



extern EftFlashMgr * __ptr32 __uptr gEftFlash;
extern u8 gEftFlashClass[0x18];

void EftFlash_Update(EftQTask *task);
s32 EftFlash_GetRushState(void);


EftQTask *EftFlash_Start(EftFlashArg *arg) {
    arg->objId = -1;
    return BtlTaskList_AddTail(gEftFlash->list, gEftFlashClass, arg);
}


EftQTask *EftFlash_StartOwned(EftFlashArg *arg) {
    return BtlTaskList_AddTail(gEftFlash->list, gEftFlashClass, arg);
}


s32 EftFlash_GetPhase(EftQTask *task) {
    if (task == 0) {
        return 0;
    }
    if (task->cls[0] != EftFlash_Update) {
        return 0;
    }
    if (((EftQTaskFlags * __ptr32 __uptr )&(task)->flags)->dead) {
        return 0;
    }
    return ((EftFlash * __ptr32 __uptr )task->work)->phase;
}


void EftFlash_SetPause(EftQTask *task, s32 pause) {
    if (task == 0) {
        return;
    }
    if (task->cls[0] != EftFlash_Update) {
        return;
    }
    if (((EftQTaskFlags * __ptr32 __uptr )&(task)->flags)->dead) {
        return;
    }
    ((EftFlash * __ptr32 __uptr )task->work)->pause = pause;
}


void EftFlashMgr_Init(EftQTask *task) {
    gEftFlash = ({ __auto_type __r2l28 = (sizeof(EftFlashMgr)); __auto_type __r2l29 = (BtlPool_GetCurrent()); BtlPool_Alloc(__r2l29, __r2l28); });
    memset(gEftFlash, 0, sizeof(EftFlashMgr));
    gEftFlash->list = BtlTask_CreateChildList(task, 1, sizeof(EftFlash));
}


void EftFlashMgr_Term(EftQTask *task) {
    ({ __auto_type __r2l30 = (gEftFlash); __auto_type __r2l31 = (BtlPool_GetCurrent()); BtlPool_Free(__r2l31, __r2l30); });
    gEftFlash = 0;
}



void EftFlashMgr_Update(EftQTask *task) {
    s32 count = BtlScene_GetCharCount();
    s32 i;

    if (gEftFlash == 0) {
        return;
    }
    for (i = 0; i < count; i++) {
        if (BtlCharApi_IsFlag8Action104(i)) {
            EftFlashArg arg = { { 0xff0000p-16f, 0xff0000p-16f, 0xff0000p-16f, 0x800000p-16f }, 0x800000p-24f, 0x800000p-23f, 0x800000p-24f, -1, 0 };

            if (!(gEftFlash->flags & 1)) {


                arg.objId = i;
                EftFlash_StartOwned(&arg);
                gEftFlash->flags |= (i+1)<<8;



                if (i == 0) {
                    gEftFlash->flags |= 2;
                } else if (i == 1) {
                    gEftFlash->flags |= 4;
                }
            }
        }
    }
    if (gEftFlash->flags & 1) {
        gEftFlash->rushState = EftFlash_GetRushState();
    }
}


void EftFlashMgr_Reset(EftQTask *task) {
    if (gEftFlash != 0) {
        gEftFlash->flags = 0;
    }
}


void EftFlash_Init(EftQTask *task, EftFlashArg *arg) {
    EftFlash * __ptr32 __uptr w = task->work;

    memset(w, 0, sizeof(EftFlash));
    w->arg = *arg;
    w->arg.in *= 0xf00000p-19f;
    w->arg.hold *= 0xf00000p-19f;
    w->arg.out *= 0xf00000p-19f;
    w->inMax = w->arg.in;
    w->outMax = w->arg.out;
    w->fade = 0x800000p-23f;
    w->phase = 1;
    gEftFlash->flags = 1;
    gEftFlash->rushBits = 0;
    gEftFlash->rushState = 0;
}


void EftFlash_Term(EftQTask *task) {
    gEftFlash->flags = 0;
}


void EftFlash_Reset(EftQTask *task) {
    BtlTask_SetDead(task);
}




void EftFlash_Update(EftQTask *task) {
    EftFlash * __ptr32 __uptr w = task->work;

    if (Battle_GetWork()->flags & 0x100) {
        return;
    }
    if (w->pause != 0) {
        return;
    }
    switch (task->step) {
    case 0:
        w->arg.in -= 0x800000p-23f;
        w->phase = 1;
        w->fade = w->arg.in / w->inMax;
        if (w->arg.in <= 0x0p0f) {
            w->arg.in = 0x0p0f;
            task->step = 1;
        }
        break;
    case 1:
        w->frames++;
        if (w->frames >= 180) {
            task->step = 2;
        }
        if (w->arg.wait != 0) {
            if (gEftFlash->rushState == 2) {
                task->step = 2;
                break;
            }
        } else {

            {int owner=(gEftFlash->flags>>8)-1;
             if(owner>=2){

              if(owner>=BtlScene_GetCharCount()||!BtlCharApi_GetMemberUnk60(owner))break;
             }else

            if (gEftFlash->rushState != 0 && gEftFlash->rushState != 2) {
                break;
            }

            }

            if (gEftFlash->flags & 2) {
                if (!BtlCharApi_GetMemberUnk60(0)) {
                    break;
                }
            }
            if (gEftFlash->flags & 4) {
                if (!BtlCharApi_GetMemberUnk60(1)) {
                    break;
                }
            }
        }
        w->arg.hold -= 0x800000p-23f;
        w->phase = 2;
        if (w->arg.hold <= 0x0p0f) {
            w->arg.hold = 0x0p0f;
            task->step = 2;
        }
        break;
    case 2:
        w->arg.out -= 0x800000p-23f;
        w->phase = 4;
        w->fade = 0x800000p-23f - w->arg.out / w->outMax;
        if (w->arg.out <= 0x0p0f) {
            w->arg.out = 0x0p0f;
            BtlTask_SetDead(task);
        }
        break;
    }
}



void EftFlash_Draw(EftQTask *task) {
    EftFlash * __ptr32 __uptr w = task->work;
    EftQVec col;
    EftQVec clear = { 0xff0000p-16f, 0xff0000p-16f, 0xff0000p-16f, 0x0p0f };
    EftQSpritePkt * __ptr32 __uptr p;
    OtEntry * __ptr32 __uptr e;




    {extern int Port_StoryActive(void);if(w->arg.objId>=0&&Port_StoryActive())return;}

    Vec4_Lerp((Vec4 * __ptr32 __uptr )&col, (Vec4 * __ptr32 __uptr )&clear, (Vec4 * __ptr32 __uptr )&w->arg.color, w->fade);
    p = (EftQSpritePkt * __ptr32 __uptr )gOtCur;
    gOtCur = (u32 * __ptr32 __uptr )(p + 1);
    p->dmaTag = 0x20000003;
    p->vif1 = 0x50000003;
    p->prim = 0x46;
    p->vif0 = 0x10000000;
    p->gifTag = 0x4400000000008001;
    p->regs = 0x4410;
    p->next = 0;
    p->rgbaq.r = col.x;
    p->rgbaq.g = col.y;
    p->rgbaq.b = col.z;
    p->rgbaq.a = col.w;
    p->xyz0.x = 0x7000;
    p->xyz0.y = 0x7200;
    p->xyz1.x = -0x7000;
    p->xyz1.y = -0x7200;
    p->xyz0.z = 0xFFFFFF;
    p->xyz1.z = 0xFFFFFF;
    p->rgbaq.q = 0x800000p-23f;
    p->xyz0.f = 0xFF;
    p->xyz1.f = 0xFF;
    e = &gOtLast->layer[1];
    e->tail->next = (OtPrim * __ptr32 __uptr )p;
    e->tail = (OtPrim * __ptr32 __uptr )p;
}



s32 EftFlash_GetRushState(void) {
    s32 i = 0;
    s32 ret = 0;
    s32 count = BtlScene_GetCharCount();

    for (; i < count; i++) {
        if (BtlCharApi_IsInRushSequence(i)) {
            s32 phase = BtlCharApi_GetRushFinishPhase(i);



            if (phase == 1) {
                goto phase1;
            }
            if (phase == 0) {
                continue;
            }
            if (phase == 2) {
                goto phase2;
            }
            if (phase == -1) {
                goto phaseNone;
            }
            continue;
        phase1:
            if (i == 0) {
                gEftFlash->rushBits |= 1;
            } else {
                gEftFlash->rushBits |= 2;
            }
            continue;
        phase2:
            if (i == 0) {
                gEftFlash->rushBits |= 4;
            } else {
                gEftFlash->rushBits |= 8;
            }
            continue;
        phaseNone:
            gEftFlash->rushBits = 0;
        } else {
            gEftFlash->rushBits = 0;
        }
    }
    if (gEftFlash->rushBits == 0) {
        ret = 0;
    } else if ((gEftFlash->rushBits & 3) == 1) {
        ret = 1;
        if (BtlCharApi_TestFlag2B(0)) {
            ret = 2;
        }
    } else if ((gEftFlash->rushBits & 3) == 2) {
        ret = 1;
        if (BtlCharApi_TestFlag2B(1)) {
            ret = 2;
        }
    } else if ((gEftFlash->rushBits & 3) == 3) {
        ret = 1;
        if (BtlCharApi_TestFlag2B(0)) {
            gEftFlash->rushBits |= 4;
        }
        if (BtlCharApi_TestFlag2B(1)) {
            gEftFlash->rushBits |= 8;
        }
        if ((gEftFlash->rushBits & 0xC) == 0xC) {
            ret = 2;
        }
    }
    return ret;
}



extern EftTrailMgr * __ptr32 __uptr gEftTrail;
extern u8 gEftTrailClass[0x18];
extern Vec4 gEftTrailOrigin;

void EftTrail_Update(EftQTask *task);
void EftTrail_UpdateTextures(EftTrail *w);
void EftTrail_SetTextures(EftTrail *w, EftQTex *src);
void EftTrail_DrawSprite(u8 r, u8 g, u8 b, u8 a, f32 x, f32 y, f32 z, f32 w, f32 h, f32 u0, f32 v0, f32 u1, f32 v1, f32 scale,
                         f32 rot, s32 layer, u64 tex0);


void EftTrail_Start(Vec4 *pos, Vec4 *dir, s32 life, Vec4 *target, f32 speed, f32 accel, f32 turn, f32 turnAccel) {
    EftTrail init;
    s32 i;

    memset(&init, 0, sizeof(EftTrail));
    init.count = 20;
    if (Battle_IsSplitScreen()) {
        init.count = 15;
    }
    Vec4_Copy(&init.pos, pos);
    for (i = 0; i < init.count; i++) {
        Vec4_Copy(&init.pts[i], pos);
    }
    Vec4_Copy(&init.dir, dir);
    Vec3_Normalize(&init.dir, &init.dir);
    init.speed = speed;
    init.accel = accel;
    init.turn = turn;
    init.turnAccel = turnAccel;
    init.life = life;
    init.target = target;
    init.texCount = 4;
    init.tbl = &gEftTrail->tbl;
    init.texFirst = 0;
    BtlTaskList_AddTail(gEftTrail->list, gEftTrailClass, &init);
}


void EftTrail_StartOwned(u8 kind, s32 objId, Vec4 *pos, Vec4 *color, EftTrailTexTbl *tbl, f32 width) {
    EftTrail init;
    Vec4 dir;
    s32 i;

    memset(&dir, 0, sizeof(Vec4));
    dir.w = 0x800000p-23f;
    memset(&init, 0, sizeof(EftTrail));
    init.objId = objId;
    init.kind = kind;
    init.count = 20;
    if (Battle_IsSplitScreen()) {
        init.count = 8;
    }
    Vec4_Copy(&init.pos, pos);
    for (i = 0; i < init.count; i++) {
        Vec4_Copy(&init.pts[i], pos);
    }
    Vec4_Copy(&init.dir, &dir);
    Vec3_Normalize(&init.dir, &init.dir);
    Vec4_Copy(&init.color, color);
    init.speed = 0x800000p-23f;
    init.accel = 0x800000p-23f;
    init.turn = 0xccccccp-26f;
    init.turnAccel = 0xa3d70ap-30f;
    init.width = width;
    init.width0 = width;
    init.life = -1;
    init.tbl = tbl;
    init.texFirst = 0;
    init.texCount = 4;
    init.target = &gEftTrailOrigin;
    EftTrail_SetTextures(&init, tbl->tex);
    BtlTaskList_AddTail(gEftTrail->list, gEftTrailClass, &init);
}


void EftTrail_End(EftQTask *task, s32 frames) {
    EftTrail * __ptr32 __uptr w;

    if (task == 0) {
        return;
    }
    if (task->cls[0] != EftTrail_Update) {
        return;
    }
    w = task->work;
    w->fadeFrames = frames;
    w->flags |= 1;
}


void EftTrail_SetColor(EftQTask *task, Vec4 *color) {
    if (task == 0) {
        return;
    }
    if (task->cls[0] != EftTrail_Update) {
        return;
    }
    Vec4_Copy(&((EftTrail * __ptr32 __uptr )task->work)->color, color);
}


void EftTrail_GetPos(EftQTask *task, Vec4 *out) {
    if (task == 0) {
        return;
    }
    if (task->cls[0] != EftTrail_Update) {
        return;
    }
    Vec4_Copy(out, &((EftTrail * __ptr32 __uptr )task->work)->pos);
}


void EftTrail_SetPos(EftQTask *task, Vec4 *pos) {
    if (task == 0) {
        return;
    }
    if (task->cls[0] != EftTrail_Update) {
        return;
    }
    Vec4_Copy(&((EftTrail * __ptr32 __uptr )task->work)->pos, pos);
}


void EftTrail_SetWidth(EftQTask *task, f32 width) {
    EftTrail * __ptr32 __uptr w;

    if (task == 0) {
        return;
    }
    if (task->cls[0] != EftTrail_Update) {
        return;
    }
    w = task->work;
    w->width = width;
    w->width0 = width;
}


void EftTrailMgr_Init(EftQTask *task) {
    gEftTrail = ({ __auto_type __r2l32 = (sizeof(EftTrailMgr)); __auto_type __r2l33 = (BtlPool_GetCurrent()); BtlPool_Alloc(__r2l33, __r2l32); });
    memset(gEftTrail, 0, sizeof(EftTrailMgr));
    gEftTrail->list = BtlTask_CreateChildList(task, 15, sizeof(EftTrail));
}


void EftTrailMgr_Term(EftQTask *task) {
    ({ __auto_type __r2l34 = (gEftTrail); __auto_type __r2l35 = (BtlPool_GetCurrent()); BtlPool_Free(__r2l35, __r2l34); });
    gEftTrail = 0;
}


void EftTrailMgr_Update(EftQTask *task) {
    gEftTrail->tbl.loaded = 0;
}


void EftTrail_Init(EftQTask *task, EftTrail *arg) {
    EftTrail * __ptr32 __uptr w = task->work;

    *w = *arg;
}


void EftTrail_Term(EftQTask *task) {
}


void EftTrail_Reset(EftQTask *task) {
    BtlTask_SetDead(task);
}



void EftTrail_Update(EftQTask *task) {
    EftTrail * __ptr32 __uptr w = task->work;
    Vec4 v;
    s32 i;

    if (!BtlScene_IsEffectStopped(w->objId, w->kind)) {
        if (!(w->flags & 1)) {
            Vec4 * __ptr32 __uptr pos;
            Vec4 * __ptr32 __uptr dir;

            for (i = w->count - 1; i > 0; i--) {
                Vec4_Copy(&w->pts[i], &w->pts[i - 1]);
            }
            pos = &w->pos;
            Vec3_Sub(&v, w->target, pos);
            dir = &w->dir;
            Vec3_Normalize(&v, &v);
            Vec3_Scale(&v, &v, w->turn);
            Vec3_Add(dir, dir, &v);
            Vec3_Normalize(dir, dir);
            Vec4_Scale(&v, dir, w->speed);
            Vec4_Copy(&w->pts[0], pos);
        }
        w->speed += w->accel;
        if (w->speed > 0xc80000p-17f) {
            w->speed = 0xc80000p-17f;
        }
        w->turn += w->turnAccel;
        if (w->flags & 1) {
            w->width -= w->width0 / (f32)w->fadeFrames;
            if (w->width <= 0xccccccp-27f) {
                BtlTask_SetDead(task);
            }
        }
        if (w->life >= 0) {
            if (--w->life <= 0) {
                BtlTask_SetDead(task);
            }
        }
    }
    EftTrail_UpdateTextures(w);
}
# 1541 "/src/src/battle/eft_q.c"
void EftTrail_Draw(EftQTask *task) {
    s32 i;
    s32 first = 1;
    f32 limit = 0xd1eb85p-24f;
    s32 ibias = -7;
    EftTrail * __ptr32 __uptr w = task->work;
    f32 width = w->width;
    EftQVert v[9];
    Vec4 side;
    Vec4 prevSide;
    Vec4 mid;
    Vec4 color;
    Vec4 camPos;
    Vec4 toCam;
    Vec4 quad[4];
    Vec4 prev[4];
    EftQScr scr[4];
    EftQVec uv[4] = { { 0x800000p-23f, 0x0p0f, 0x800000p-23f, 0x800000p-23f }, { 0x800000p-23f, 0x800000p-23f, 0x800000p-23f, 0x800000p-23f }, { 0x0p0f, 0x0p0f, 0x800000p-23f, 0x800000p-23f },
                      { 0x0p0f, 0x800000p-23f, 0x800000p-23f, 0x800000p-23f } };
    Vec4 * __ptr32 __uptr p;
    s32 j;
    s32 seg;
    s32 z;

    if (BtlScene_IsEffectHidden(w->objId, w->kind)) {
        return;
    }
    Vu0Cur_Push();
    p = &w->pts[0];
    i = 0;
    Vu0Cur_LoadMtx(&gBtlCamView->world2screen);
    Vec4_Copy(&camPos, &gBtlCamView->pos);
    for (; i < w->count - 1; i++) {
        seg = 1;
        if (i == 0) {
            seg = 2;
        }
        if (i == w->count - 2) {
            seg = 0;
        }
        Vec4_Copy(&color, &w->color);
        Vec4_Sub(&side, p + 1, p);
        Vec4_Sub(&toCam, p, &camPos);
        Vec3_Cross(&side, &side, &toCam);
        Vec3_Normalize(&side, &side);
        if (first) {
            Vec3_ScaleAdd(&quad[0], &side, p, width);
            Vec3_ScaleAdd(&quad[1], &side, p, -width);
            first = 0;
        } else {
            if (Vec3_Dot(&side, &prevSide) < 0x0p0f) {
                Vec3_Scale(&side, &side, (-0x800000p-23f));
            }
            if (__builtin_fabsf(Vec3_Dot(&side, &prevSide)) < limit) {
                color.w = 0x0p0f;
                if (w->flags & 1) {
                    color.w = w->color.w;
                }
                if (Vec3_Dist(p, p + 1) > 0xccccccp-24f) {
                    f32 bias = ibias;
                    f32 sz;

                    mid.x = (p->x + p[1].x) * 0x800000p-24f;
                    mid.y = (p->y + p[1].y) * 0x800000p-24f;
                    mid.z = (p->z + p[1].z) * 0x800000p-24f;
                    sz = 0x9759d3p-20f;
                    EftTrail_DrawSprite(w->color.x + bias, w->color.y + bias, w->color.z + bias, w->color.w * 0xccccccp-24f, p->x, p->y, p->z, sz, sz, 0x0p0f, 0x0p0f, 0x800000p-23f, 0x800000p-23f, w->width, 0x0p0f, 1, w->tex0[3]);
                    sz = 0x9759d3p-20f;
                    EftTrail_DrawSprite(w->color.x + bias, w->color.y + bias, w->color.z + bias, w->color.w * 0xccccccp-24f, mid.x, mid.y, mid.z, sz, sz, 0x0p0f, 0x0p0f, 0x800000p-23f, 0x800000p-23f, w->width, 0x0p0f, 1, w->tex0[3]);
                    sz = 0x9759d3p-20f;
                    EftTrail_DrawSprite(w->color.x + bias, w->color.y + bias, w->color.z + bias, w->color.w * 0xccccccp-24f, p[1].x, p[1].y, p[1].z, sz, sz, 0x0p0f, 0x0p0f, 0x800000p-23f, 0x800000p-23f, w->width, 0x0p0f, 1, w->tex0[3]);
                }
            }
            Vec4_Copy(&quad[0], &prev[0]);
            Vec4_Copy(&quad[1], &prev[1]);
        }
        Vec3_ScaleAdd(&quad[2], &side, p + 1, width);
        Vec3_ScaleAdd(&quad[3], &side, p + 1, -width);
        Vec4_Copy(&prevSide, &side);
        Vec4_Copy(&prev[0], &quad[2]);
        Vec4_Copy(&prev[1], &quad[3]);
        quad[3].w = 0x800000p-23f;
        quad[2].w = 0x800000p-23f;
        quad[1].w = 0x800000p-23f;
        quad[0].w = 0x800000p-23f;
        Vu0Cur_ProjectPoints(scr, quad, 4);
        z = (scr[0].z + scr[1].z + scr[2].z + scr[3].z) >> 10;
        for (j = 0; j < 2; j++) {
            ClipVtx_Set(&v[0], &quad[j], (Vec4 * __ptr32 __uptr )&uv[j], &color);
            ClipVtx_Set(&v[1], &quad[j + 1], (Vec4 * __ptr32 __uptr )&uv[j + 1], &color);
            ClipVtx_Set(&v[2], &quad[j + 2], (Vec4 * __ptr32 __uptr )&uv[j + 2], &color);
            EftGfx_DrawPolyAvgZ(v, 1, 0, 0, 0, w->tex0[seg], z);
        }
        p++;
    }
    Vu0Cur_Pop();
}



void EftTrail_UpdateTextures(EftTrail *w) {
    s32 i;

    if (!(w->tbl->loaded & (1 << w->texFirst))) {
        for (i = 0; i < w->texCount; i++) {
            w->tex0[i] = EftVram_AddTex(&w->tex[i], 1, 0);
            w->tbl->tex[w->texFirst + i].tex0 = w->tex0[i];
        }
        w->tbl->loaded |= 1 << w->texFirst;
    } else {
        for (i = 0; i < w->texCount; i++) {
            w->tex0[i] = w->tbl->tex[w->texFirst + i].tex0;
        }
    }
}


void EftTrail_SetTextures(EftTrail *w, EftQTex *src) {
    s32 i;

    for (i = 0; i < 4; i++) {
        w->tex[i] = src[i];
    }
}



void EftTrail_DrawSprite(u8 r, u8 g, u8 b, u8 a, f32 x, f32 y, f32 z, f32 w, f32 h, f32 u0, f32 v0, f32 u1, f32 v1, f32 scale,
                         f32 rot, s32 layer, u64 tex0) {
    EftQScr scr[4];
    Vec4 c[4];
    Vec4 pos;
    Vec4 dir;
    Mtx44 m;
    EftQQuadPkt * __ptr32 __uptr p;
    OtEntry * __ptr32 __uptr e;
    s32 i;
    s32 l;
    s32 oz;
    f32 hh;
    f32 ww;

    if (rot > 0xc90fdap-22f) {
        rot -= 0xc90fdap-21f;
    } else if (rot < (-0xc90fdap-22f)) {
        rot += 0xc90fdap-21f;
    }
    ww = w * scale;
    hh = h * scale;
    ww *= 0x800000p-27f;
    hh *= 0x800000p-27f;
    Vec4_Set(&pos, x, y, z, 0x800000p-23f);
    Vec4_Sub(&dir, &gBtlCamView->pos, &pos);
    Vec3_Normalize(&dir, &dir);
    EftMath_MtxFromDir(&m, &dir, rot);
    Vec4_Set(&c[0], -ww, -hh, 0x0p0f, 0x800000p-23f);
    Vec4_Set(&c[1], ww, -hh, 0x0p0f, 0x800000p-23f);
    Vec4_Set(&c[2], -ww, hh, 0x0p0f, 0x800000p-23f);
    Vec4_Set(&c[3], ww, hh, 0x0p0f, 0x800000p-23f);
    for (i = 0; i < 4; i++) {
        Mtx_MulVec4(&c[i], &m, &c[i]);
        Vec3_Add(&c[i], &c[i], &pos);
        c[i].w = 0x800000p-23f;
    }
    Mtx_ProjectPoints(scr, &gBtlCamView->world2screen, c, 4);
    if (IVec4_InGsRange4(&scr[0], &scr[1], &scr[2], &scr[3])) {
        return;
    }
    p = (EftQQuadPkt * __ptr32 __uptr )gOtCur;
    gOtCur = (u32 * __ptr32 __uptr )(p + 1);
    p->prim = 0x54;
    p->dmaTag = 0x20000007;
    p->vif0 = 0x10000000;
    p->vif1 = 0x50000007;
    p->gifTag = 0xC400000000008001;
    p->regs = 0xF42424242160;
    l = layer;
    if (l >= 2) {
        l -= 2;
    }
    p->rgbaq.r = r;
    p->rgbaq.g = g;
    p->rgbaq.b = b;
    p->rgbaq.a = a;
    p->rgbaq.q = 0x800000p-23f;
    p->tex0 = tex0;
    p->next = 0;
    p->st0.s = u0;
    p->st0.t = v0;
    p->st1.s = u1;
    p->st1.t = v0;
    p->st2.s = u0;
    p->st2.t = v1;
    p->st3.s = u1;
    p->st3.t = v1;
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
    oz = scr[0].z >> 8;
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




extern void EftCharSlot_Set3(s32 objId, EftQTask *task);
extern void EftCharSlot_Clear3(s32 objId);
extern EftQTask *EftCharSlot_Get3(s32 objId);

extern u8 gEftCharaFxClass[0x18];


void EftCharaFx_Emit(s32 objId, EftQTask *task, EftQEmitSet *set, EftQEmitState *state, Vec4 *pos) {
    EftCharaFx * __ptr32 __uptr w = task->work;
    s32 group;
    s32 sub;

    for (group = 0; group < 0x13; group++) {
        if (*set->mask & (1 << group)) {
            EftQEmitGroupDef * __ptr32 __uptr def = set->group[group].def;

            for (sub = 0; sub < def->count; sub++) {
                s32 spawn = EftEmit_GetFlagsFromMask(set, state, objId, group, sub, w->flags & 0x02, 0, w->phase);

                if (spawn != 0) {
                    EftEmit_Spawn(set, state, w->nodes, pos, &w->dir, objId, 0, 6, group, sub, spawn, w->scale);
                }
            }
        }
    }
}


void EftCharaFx_Init(EftQTask *task, EftCharaFxArg *arg) {
    EftQSetMgr * __ptr32 __uptr mgr = BtlTask_GetParent(task)->work;
    EftCharaFx * __ptr32 __uptr w = task->work;
    Vec4 * __ptr32 __uptr dir = &w->dir;
    EftQEmitSet * __ptr32 __uptr set = mgr->set;
    Vec4 from;
    s32 chara;

    memset(w, 0, sizeof(EftCharaFx));
    w->arg = *arg;
    w->flags |= 0x01;
    w->scale = arg->scale;
    chara = BtlCharApi_GetChara(arg->objId);
    if (chara == 0x37) {
        w->nodeA = 0x37;
        w->offset = 0xc00000p-23f;
        w->node = 0x38;
        w->nodeB = 0x38;
        w->flags |= 0x40;
    } else if (chara == 0x98) {
        w->node = 0x74;
        w->nodeA = 0x74;
        w->nodeB = 0x75;
    } else if (chara == 0x99) {
        w->node = 0x3D;
        w->nodeA = 0x3D;
        w->nodeB = 0x3E;
        w->scale += w->scale;
    }
    BtlCharApi_GetNodePos(arg->objId, w->node, &w->pos[0]);
    BtlCharApi_GetNodePos(arg->objId, w->node, &w->pos[1]);
    BtlCharApi_GetNodePos(arg->objId, w->nodeB, &from);
    BtlCharApi_GetNodePos(arg->objId, w->nodeA, dir);
    Vec3_Sub(dir, &from, dir);
    w->dir.w = 0x800000p-23f;
    Vec3_Normalize(dir, dir);
    w->set = set;
    EftEmit_InitState(set, &w->state[0]);
    EftEmit_InitState(w->set, &w->state[1]);
    w->phase |= 1;
    EftEmit_SetNode(w->nodes, 0, w->node, 0);
    w->flags |= 0x08;
    w->life = EftEmit_GetEndFrames(w->set);
    BtlTask_SetOwnerTag(task, ((arg->objId)==0 ? 0x800u : ((unsigned)(arg->objId)-2<14) ? ((unsigned)((arg->objId)-1)<<20) : 0x1000u));
}


void EftCharaFx_Term(EftQTask *task) {
    EftCharaFx * __ptr32 __uptr w = task->work;
    EftCharaFxArg * __ptr32 __uptr arg = &w->arg;

    EftEmit_TermState(w->set, &w->state[0]);
    EftEmit_TermState(w->set, &w->state[1]);
    w->flags = 0;
    EftCharSlot_Clear3(arg->objId);
}



void EftCharaFx_Update(EftQTask *task) {
    EftCharaFx * __ptr32 __uptr w = task->work;
    EftCharaFxArg * __ptr32 __uptr arg = &w->arg;
    Vec4 from;
    Mtx44 m;
    Vec4 side;
    s32 i;

    if (!BtlScene_IsEffectStopped(arg->objId, 6)) {
        Vec4 * __ptr32 __uptr dir;

        BtlCharApi_GetNodePos(arg->objId, w->node, &w->pos[0]);
        dir = &w->dir;
        BtlCharApi_GetNodePos(arg->objId, w->node, &w->pos[1]);
        BtlCharApi_GetNodePos(arg->objId, w->nodeB, &from);
        BtlCharApi_GetNodePos(arg->objId, w->nodeA, dir);
        Vec3_Sub(dir, &from, dir);
        w->dir.w = 0x800000p-23f;
        Vec3_Normalize(dir, dir);
        EftEmit_RefreshFixedNodes(arg->objId, w->nodes);
        if (w->flags & 0x40) {
            BtlCharApi_GetNodeMtx(arg->objId, w->node, &m);
            Vec4_Set(&side, m.m[0][0], m.m[0][1], m.m[0][2], 0x800000p-23f);
            Vec3_Normalize(&side, &side);
            Vec3_Scale(&side, &side, w->offset);
            for (i = 0; i < 2; i++) {
                if (i == 0) {
                    Vec3_Add(&w->pos[0], &w->pos[0], &side);
                } else {
                    Vec3_Sub(&w->pos[i], &w->pos[i], &side);
                }
            }
        }
        for (i = 0; i < 2; i++) {
            if ((w->flags & 0x40) || i <= 0) {
                EftCharaFx_Emit(arg->objId, task, w->set, &w->state[i], &w->pos[i]);
            }
        }
        if (w->flags & 0x02) {
            w->flags |= 0x04;
            if (!(w->flags & 0x20)) {
                w->flags |= 0x20;
                EftEmit_KillAll(w->set, &w->state[0]);
                EftEmit_KillAll(w->set, &w->state[1]);
            }
        }
    }
    if (w->flags & 0x04) {
        BtlTask_SetDead(task);
    }
}


void EftCharaFx_Reset(EftQTask *task) {
    EftCharaFx * __ptr32 __uptr w = task->work;

    if (!(w->flags & 0x20)) {
        w->flags |= 0x20;
        EftEmit_KillAll(w->set, &w->state[0]);
        EftEmit_KillAll(w->set, &w->state[1]);
    }
    BtlTask_SetDead(task);
}


void EftCharaFx_PostUpdate(EftQTask *task) {
    EftCharaFx * __ptr32 __uptr w = task->work;

    if (w->flags & 0x10) {
        if (!EftEmit_UpdateAlive(w->set, &w->state[0])) {
            w->flags &= ~0x08;
        } else {
            w->flags |= 0x08;
        }
        EftEmit_UpdateAlive(w->set, &w->state[1]);
        w->phase = 0;
    }
    w->flags |= 0x10;
}


void EftCharaFx_Draw(EftQTask *task) {
}



void EftCharaFxMgr_Init(EftQTask *task, s32 *arg) {
    EftQSetMgr * __ptr32 __uptr mgr = task->work;
    EftQEmitSet * __ptr32 __uptr set;
    s32 * __ptr32 __uptr pack;
    void * __ptr32 __uptr list;

    mgr->set = ({ __auto_type __r2l36 = (sizeof(EftQEmitSet)); __auto_type __r2l37 = (BtlPool_GetCurrent()); BtlPool_Alloc(__r2l37, __r2l36); });
    memset(mgr->set, 0, sizeof(EftQEmitSet));
    set = mgr->set;
    pack = BtlScene_GetCharPackEntry(arg[0], 9);
    set->pack = pack;
    if (pack != 0) {
        EftEmit_LoadSet(0, set, 0, pack, 2, 1);
    }
    list = BtlTask_CreateChildList(task, 4, sizeof(EftCharaFx));
    EftChar_SetList(arg[0], arg[1], list);
}


void EftCharaFxMgr_Term(EftQTask *task) {
    EftQSetMgr * __ptr32 __uptr mgr = task->work;

    if (mgr->set->pack != 0) {
        EftEmit_FreeSet(mgr->set);
    }
    if (mgr->set != 0) {
        ({ __auto_type __r2l38 = (mgr->set); __auto_type __r2l39 = (BtlPool_GetCurrent()); BtlPool_Free(__r2l39, __r2l38); });
    }
}


void EftCharaFxMgr_Update(EftQTask *task) {
    EftQSetMgr * __ptr32 __uptr mgr = task->work;

    if (mgr->set->pack != 0) {
        EftEmit_BeginFrame(mgr->set);
    }
}


s32 EftCharaFx_Start(EftCharaFxArg *arg) {
    EftCharaFxArg init;
    void * __ptr32 __uptr list;
    EftQTask * __ptr32 __uptr task;

    init = *arg;
    if (EftCharSlot_Get3(init.objId) != 0) {
        return 0;
    }
    list = EftChar_GetList(init.objId, 7);
    if (list == 0) {
        return 0;
    }
    task = BtlTaskList_AddTail(list, gEftCharaFxClass, &init);
    if (task == 0) {
        return 0;
    }
    EftCharSlot_Set3(init.objId, task);
    return 1;
}
