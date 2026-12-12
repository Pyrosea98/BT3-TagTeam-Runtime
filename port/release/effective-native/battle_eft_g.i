# 1 "/tmp/bt3/port/build/gen/src/src/battle/eft_g.c"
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
# 1 "/tmp/bt3/port/build/gen/src/src/battle/eft_g.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/tmp/bt3/port/build/gen/src/src/battle/eft_g.c" 2
# 1 "include/battle/btl_pool.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/btl_pool.h" 2
# 24 "include/battle/btl_pool.h"
typedef struct BtlPoolSlot {
               u8 * __ptr32 __uptr base;
               u8 * __ptr32 __uptr cur;
               s32 size;
               s32 used;
} BtlPoolSlot;


typedef struct BtlPool {
               BtlPoolSlot slots[37];
               u8 * __ptr32 __uptr arenaMem;
               s32 current;

    u64 arenaMask;



} BtlPool;

void BtlPool_Init(s32 arg);
void BtlPool_Term(void);
void *BtlPool_Alloc(s32 slot, s32 size);
void BtlPool_Free(s32 slot, void *ptr);
void BtlPool_Reset(s32 slot);
void BtlPool_SetCurrent(s32 slot);
s32 BtlPool_GetCurrent(void);
void BtlPool_SetInitArg(s32 arg);
s32 BtlPool_AlignUp32(s32 size);
# 3 "/tmp/bt3/port/build/gen/src/src/battle/eft_g.c" 2
# 1 "include/battle/eft_g.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/eft_g.h" 2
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
# 6 "include/battle/eft_g.h" 2
# 22 "include/battle/eft_g.h"
typedef struct EftTask {
               u8 flags;
               u8 chr;
               u8 unk2[0x26];
               void * __ptr32 __uptr * __ptr32 __uptr cls;
               u8 unk2C[0xC];
               void * __ptr32 __uptr work;
} EftTask;


typedef struct EftScrXyz {
               s32 x;
               s32 y;
               s32 z;
               s32 unkC;
} EftScrXyz;


typedef struct EftTexEntry {
               u64 tex0;
               u64 unk8;
} EftTexEntry;

typedef struct EftTexSet {
                EftTexEntry entry[32];
                s32 count;
                s32 unk204;
} EftTexSet;




typedef struct EftShotDef {
               s16 id;
               s16 unk2;
               s8 unk4;
               s8 kind;
               u8 unk6[0x36];
               s32 flags;
               u8 unk40[0x4C];
} EftShotDef;


typedef struct EftShotSlot {
               u8 unk0[0x1C];
               void * __ptr32 __uptr pack;
               s32 unk20;
               EftShotDef * __ptr32 __uptr def;
               u8 unk28[0x28];
} EftShotSlot;


typedef struct EftRecView {
               u8 unk0[0x64];
               EftShotSlot * __ptr32 __uptr src;
} EftRecView;



typedef struct EftStormBolt {
               Vec4 pos;
               s32 life;
               s32 lifeMax;
               s32 texA;
               s32 texB;
               s32 wait;
               s32 kind;
               s32 unk28[2];
} EftStormBolt;

typedef struct EftStormDrop {
               Vec4 pos;
               Vec4 vel;
} EftStormDrop;





typedef struct EftStorm {
                 EftTexSet tex;
                 s32 unk208[2];
                 EftStormBolt bolt[4];
                 u8 unk2D0[0x8400];
                 EftStormDrop drop[64];
                 Vec4 prevCam[2];
} EftStorm;




typedef struct EftSmokeArg {
               Vec4 pos;
               Vec4 ambient;
               Vec4 diffuse;
               f32 size;
               f32 alpha;
               f32 speed;
               f32 damp;
               s32 lifeBase;
               s32 lifeRange;
               s32 rate;
               s32 unk4C;
} __attribute__((aligned(16))) EftSmokeArg;


typedef struct EftSmokeSrc {
               f32 pos[3];
               f32 damp;
               f32 size;
               f32 speed;
               u16 lifeBase;
               u16 rate;
               u8 ambient[4];
               u8 diffuse[4];
               u8 unk24[0xC];
} EftSmokeSrc;

typedef struct EftSmokePart {
               Vec4 pos;
               Vec4 vel;
               u16 life;
               u8 unk22[0xE];
} EftSmokePart;




typedef struct EftSmoke {
                void * __ptr32 __uptr tex;
                s32 unk4[3];
                EftSmokeArg arg;
                s32 flags;
                s32 unk64[3];
                EftSmokePart part[40];
} EftSmoke;


typedef struct EftSmokeMgr {
               void * __ptr32 __uptr list;
               s32 unk4;
               u8 tex[0x20];
               u64 tex0;
               u8 unk30[0x60];
} EftSmokeMgr;




typedef struct EftVecArg {
    f32 v[4];
} __attribute__((aligned(16))) EftVecArg;

typedef struct EftMtxArg {
    f32 m[4][4];
} __attribute__((aligned(16))) EftMtxArg;

typedef struct EftBoundVtx {
               EftVecArg pos;
               EftVecArg unk10;
               EftVecArg st;
               EftVecArg col;
} EftBoundVtx;


typedef struct EftBoundIdx {
    s32 i[4];
} __attribute__((aligned(8))) EftBoundIdx;

typedef struct EftBoundQuad {
               EftBoundIdx idx;
               Vec4 normal;
} EftBoundQuad;

typedef struct EftBoundMesh {
                s32 active;
                s16 quadCount;
                s16 unk6;
                f32 dist;
                f32 arc;
                f32 cols;
                f32 rows;
                f32 phase;
                f32 scrollS;
                f32 scrollT;
                f32 unk24[3];
                Vec4 center;
                EftBoundVtx vtx[24];
                EftBoundQuad quad[15];

} EftBoundMesh;


typedef struct EftBoundParam {
               f32 range;
               f32 height;
               f32 unk8;
               f32 radiusAdd;
               f32 unk10;
               f32 alpha;
               f32 fadeDist;
               f32 arc;
               f32 texArc;
               f32 texHeight;
               f32 unk28;
               f32 scrollS;
               f32 scrollT;
               f32 phaseRate;
               s32 otZ;
} EftBoundParam;


typedef struct EftBoundChar {
                 s32 objId;
                 f32 radius;
                 f32 unk8;
                 f32 unkC;
                 f32 angle;
                 f32 scale;
                 f32 charRadius;
                 f32 unk1C;
                 Vec4 pos;
                 EftBoundMesh wall;
                 EftBoundMesh unk850;
} EftBoundChar;


typedef struct EftBound {
                s32 texStepped;
                s32 enabled;
                s32 unk8;
                void * __ptr32 __uptr texPack;
                EftTexSet tex;
                struct EftBoundParam * __ptr32 __uptr param;
                f32 * __ptr32 __uptr color;
} EftBound;





typedef struct EftShotChar {
                EftShotSlot slot[5];
                u8 unk190[0x50];
                EftShotDef def[5];
                u8 unk49C[0x8C];
                void * __ptr32 __uptr list;
                void * __ptr32 __uptr task;
                s32 curSlot;
                s32 unk534[3];
} EftShotChar;


typedef struct EftShotMgr {
               void * __ptr32 __uptr list;
               EftShotChar * __ptr32 __uptr chr;
               s32 count;
} EftShotMgr;

extern EftStorm * __ptr32 __uptr gEftStorm;
extern EftSmokeMgr * __ptr32 __uptr gEftSmokeMgr;
extern EftBound * __ptr32 __uptr gEftBound;
extern void * __ptr32 __uptr gEftBoundList;
extern EftShotMgr * __ptr32 __uptr gEftShot;

s32 EftRec_GetDefClass(EftRecView *rec);
void EftUtil_MakeFacingMtx(Mtx44 *out, Vec4 *dir, Vec4 *pos);
void EftUtil_ClipSegToWater(Vec4 *out, Vec4 *a, Vec4 *b);
s32 EftUtil_IsCamUnderWater(void);
s32 EftUtil_IsScreenPosClipped(EftScrXyz *p);

void EftStorm_Init(EftTask *task);
void EftStorm_Term(void);
void EftStorm_Update(void);
void EftStorm_DrawBolts(EftStormBolt *bolt);
void EftStorm_Draw(void);
void EftStorm_PostUpdate(void);
void EftStorm_Reset(EftTask *task);
void EftStorm_SpawnBolt(EftStormBolt *bolt);
void EftStorm_InitRain(void);
void EftStorm_MoveRain(void);
void EftStorm_DrawRainLines(EftStormDrop *drop, s32 count, Vec4 *streak);
void EftStorm_WrapRain(Vec4 *center, EftStormDrop *drop, s32 count);
void EftStorm_DrawRain(void);

void *EftSmoke_Create(EftSmokeArg *arg);
void EftSmoke_Stop(EftTask *task);
Vec4 *EftSmoke_GetPos(EftTask *task);
void EftSmoke_SetPos(EftTask *task, Vec4 *pos);
void EftSmokeMgr_Init(EftTask *task);
void EftSmokeMgr_Term(void);
void EftSmokeMgr_Update(void);
void EftSmoke_Init(EftTask *task, EftSmokeArg *arg);
void EftSmoke_Term(void);
void EftSmoke_Reset(void);
void EftSmoke_Update(EftTask *task);
void EftSmoke_Draw(EftTask *task);

void EftBound_UpdateAngle(EftBoundChar *work, EftBoundChar *src);
void EftBound_BuildWall(EftBoundChar *work, EftBoundChar *src);
void EftBound_DrawTri(EftMtxArg m, EftVecArg p0, EftVecArg p1, EftVecArg p2, EftVecArg st0, EftVecArg st1,
                      EftVecArg st2, EftVecArg c0, EftVecArg c1, EftVecArg c2, s32 otZ, u64 tex0);
void EftBound_DrawMeshCulled(EftBoundMesh *mesh);
void EftBound_DrawMesh(EftBoundMesh *mesh);
void EftBound_Init(EftTask *task, s32 *arg);
void EftBound_Term(void);
void EftBound_Update(EftTask *task);
void EftBound_PostUpdate(void);
void EftBound_Reset(void);
void EftBound_Draw(EftTask *task);
void EftBoundMgr_Init(EftTask *task);
void EftBoundMgr_Term(void);
void EftBoundMgr_Update(void);
s32 EftBoundMgr_AddChar(s32 objId);
void EftBoundMgr_Enable(void);
void EftBoundMgr_Disable(void);

u64 EftShot_AttrMaskFromBits(u64 bits);
s32 EftShot_TestBits(s32 objId, s32 mask);
s32 EftShot_GetAttrValue(s32 objId, u64 bits);
s32 EftShot_GetAttrKind(s32 objId, u64 bits);
s32 EftShot_IsSlotFlag2000(s32 chr, s32 slot);
s32 EftShot_HasTwoAttrs(s32 objId, u64 bits);
s32 EftShot_GetAttrPair(s32 objId, u64 bits, s32 *outA, s32 *outB);
void EftShot_SetHeldFlagA8(s32 objId);
void EftShot_SetHeldFlagA9(s32 objId);
void EftShot_Nop(void);
void EftShot_SetCurSlot(s32 chr, s32 slot);
s32 EftShot_GetCurSlot(s32 chr);
void EftShot_PlayFireSound(s32 objId, EftShotSlot *slot);
void EftShotMgr_Init(EftTask *task);
void EftShotMgr_Term(void);
void EftShotMgr_Update(void);
void EftShotChar_Init(EftTask *task, s32 *arg);
void EftShotChar_Term(EftTask *task);
void EftShotChar_Update(void);
void EftShot_SetCharPool(s32 chr);
void EftShot_ResetCharPool(s32 chr);
s32 EftShot_InitSlot(s32 chr, s32 slot, void *pack);
# 4 "/tmp/bt3/port/build/gen/src/src/battle/eft_g.c" 2

static EftTask* __ptr32 __uptr sStoryNimbusSmoke[2];
static int story_nimbus_smoke(EftTask*t){return t&&(t==sStoryNimbusSmoke[0]||t==sStoryNimbusSmoke[1]);}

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
# 9 "/tmp/bt3/port/build/gen/src/src/battle/eft_g.c" 2
# 37 "/tmp/bt3/port/build/gen/src/src/battle/eft_g.c"
typedef struct EftCamView {
                u8 unk0[0x40];
                Mtx44 view;
                u8 unk80[0xC0];
                Mtx44 screen;
                u8 unk180[0xA0];
                Vec4 pos;
                u8 unk230[0x54];
                s32 index;
} EftCamView;

typedef struct EftCam {
                u8 unk0[0xC40];
                EftCamView * __ptr32 __uptr cur;
} EftCam;

extern EftCamView * __ptr32 __uptr gBtlCamView;
extern EftCam * __ptr32 __uptr gBtlCam;

extern void *memset(void *dst, s32 c, u32 n);
extern void *memcpy(void *dst, const void *src, u32 n);
extern f32 Port_fabsf(f32 x);
extern s32 Port_Rand(void);
extern f32 Port_sinf(f32 x);
extern f32 Port_cosf(f32 x);
extern f32 Port_sqrtf(f32 x);
extern f32 Port_atan2f(f32 y, f32 x);
extern f32 Rand_FloatRange(f32 a, f32 b);
extern void Vec4_Set(Vec4 *dst, f32 x, f32 y, f32 z, f32 w);
extern void Vec4_Copy(Vec4 *dst, Vec4 *src);
extern void Vec4_Add(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec4_Sub(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec4_Scale(Vec4 *dst, Vec4 *src, f32 scale);
extern void Vec3_Add(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec3_Sub(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec3_Scale(Vec4 *dst, Vec4 *src, f32 scale);
extern void Vec3_Normalize(Vec4 *dst, Vec4 *src);
extern void Vec3_Cross(Vec4 *dst, Vec4 *a, Vec4 *b);
extern f32 Vec3_Dot(Vec4 *a, Vec4 *b);
extern void Mtx_StoreIdentity(Mtx44 *m);
extern void Mtx_MulVec4(Vec4 *dst, Mtx44 *m, Vec4 *src);

extern s32 BtlScene_GetStageData(void);
extern s32 *BtlScene_GetPackEntry(s32 *base, s32 idx);
extern s32 BtlScene_IsTimeStopped(void);
extern s32 BtlScene_GetCharCount(void);
extern void *BtlTask_CreateChildList(void *task, s32 count, s32 workSize);
extern void *BtlTaskList_AddTail(void *list, void *cls, void *arg);
extern void *Battle_GetWork(void);
extern s32 Battle_IsSplitScreen(void);

extern void EftWater_GetSurfaceY(f32 *y);
extern void Vec4_Lerp(Vec4 *out, Vec4 *a, Vec4 *b, f32 t);
extern void Mtx_InverseRT(Mtx44 *out, Mtx44 *m);
extern void BtlStage_GetWaterLevel(f32 *y);
extern void EftTexSet_Load32(void *set, void *pack);
extern void EftTexSet_Load8(void *tex, void *pack);
extern void EftTexSet_Keep32(void *set, s32 a, s32 b);
extern u64 EftVram_AddTex(void *entry, s32 a, s32 b);
extern f32 EftStage_GetTintScale(void);
extern s32 EftStage_IsDrawOn(void);
extern void Vu0Cur_Push(void);
extern void Vu0Cur_Pop(void);
extern void Vu0Cur_LoadMtx(Mtx44 *m);
extern s32 Vu0Cur_ProjectPoint(EftScrXyz *out, Vec4 *pos);
extern s32 Vu0Cur_ProjectPoints(EftScrXyz *out, Vec4 *pos, s32 count);
extern void BtlStage_GetLightVecB(Vec4 *dir);
extern f32 EftMath_WrapAngle(f32 angle);
extern f32 BtlStage_GetInnerRadius(void);
extern f32 BtlStage_GetTop(void);
extern f32 BtlStage_GetBottom(void);
extern s32 BtlStage_GetFxResB(void);
extern s32 BtlStage_GetFxResA(void);
extern EftSmokeSrc *BtlStage_GetFxResB2(void);
extern void BtlTaskList_KillAll(void *list);
extern void BtlTask_SetDead(void *task);
extern s32 EftTechEvt_GetEvents(s32 objId);
extern void *EftShot_GetCharPack(s32 chr, s32 slot);
extern void EftShot_BuildParam(s32 chr, s32 slot, EftShotDef *def, s32 clear);
extern void EftShot_CreateSlotTask(s32 chr, s32 slot);
extern void EftShot_Start(void *req);

extern void BtlCharApi_GetNodePos(s32 objId, s32 node, Vec4 *out);
extern f32 BtlCharApi_GetHeight(s32 objId);
extern f32 BtlCharApi_GetRadius(s32 objId);
extern s32 BtlCharApi_IsHidden(s32 objId);
extern s32 BtlCharApi_IsLockedOn(s32 objId);
extern s32 BtlCharApi_IsInTechnique(s32 objId);
extern s32 BtlCharApi_IsRushConnected(s32 objId);
extern s32 BtlCharApi_IsInSkill(s32 objId);
extern s32 BtlCharApi_GetOpponentObjId(s32 objId);
extern s32 BtlCharApi_ObjTestAttr(s32 objId, u64 mask);
extern s32 BtlCharApi_ObjGetAttrValue(s32 objId, u64 mask);
extern s32 BtlCharApi_ObjGetAttrKind(s32 objId, u64 mask);
extern void BtlCharApi_SetHeldFlagA8(s32 objId);
extern void BtlCharApi_SetHeldFlagA9(s32 objId);
extern s32 BtlCharApi_PlayTechniqueSound(s32 objId, u32 n);

extern void * __ptr32 __uptr gEftSmokeClass[6];
extern void * __ptr32 __uptr gEftBoundClass[6];
extern void * __ptr32 __uptr gEftShotCharClass[6];
extern void * __ptr32 __uptr gEftTechEvtClass[6];
extern f32 D_002FE9E4[];

typedef struct EftStageView {
               s32 unk0[2];
               s32 flags;
} EftStageView;

extern EftStageView * __ptr32 __uptr gBtlStage;


typedef struct EftClipVtx {
               f32 pos[4];
               f32 st[4];
               f32 col[4];
} EftClipVtx;

extern void ClipVtx_Set(EftClipVtx *out, EftVecArg *pos, EftVecArg *st, EftVecArg *col);
extern void EftGfx_DrawPolyScaledZ(EftClipVtx *v, s32 otZ, s32 a3, s32 a4, s32 a5, s32 a6, u64 tex0, f32 unk);

extern void EftSpr_DrawFlat(s32 r, s32 g, s32 b, s32 a, f32 u0, f32 v0, f32 u1, f32 v1, Vec4 *pos, u32 w, u32 h, s32 unk, s32 unkS0, void *tex);







typedef struct EftGsXyzf {
    u64 x : 16;
    u64 y : 16;
    u64 z : 24;
    u64 f : 8;
} EftGsXyzf;

typedef struct EftGsVtx {
               u8 rgba[4];
               f32 q;
               f32 s;
               f32 t;
               EftGsXyzf xyz;
} EftGsVtx;


typedef struct EftTriPkt {
               u32 tag;
               u32 next;
               u32 vif0;
               u32 vif1;
               u64 gif0;
               u64 gif1;
               u64 prim;
               u64 tex0;
               EftGsVtx v[3];
               u64 pad;
} EftTriPkt;


typedef struct EftStripPkt {
               u32 tag;
               u32 next;
               u32 vif0;
               u32 vif1;
               u64 gif0;
               u64 gif1;
               u64 prim;
               u64 tex0;
               u8 rgba[4];
               f32 q;
               struct {
        f32 s;
        f32 t;
        EftGsXyzf xyz;
    } v[4];
               u64 pad;
} EftStripPkt;


typedef struct EftLinePkt {
               u32 tag;
               u32 next;
               u32 vif0;
               u32 vif1;
               u64 gif0;
               u64 gif1;
               u64 prim;
               u8 rgba[4];
               f32 q;
               EftGsXyzf xyz[2];
} EftLinePkt;


static inline s32 EftScr_IsValid(EftScrXyz *p) {
    s32 ok = 0;

    if (p->z > 0 && p->x <= 0xFFFF && p->x > 0) {
        if (p->y <= 0xFFFF) {
            if (p->y > 0) ok = 1; else ok = 0;
        }
    }
    return ok;
}


static inline void EftOt_Add(OtPrim *p, s32 z, s32 layer) {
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

static inline void *EftOt_Alloc(s32 size) {
    u32 * __ptr32 __uptr p = gOtCur;

    gOtCur = (u32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )p + size);
    return p;
}


s32 EftRec_GetDefClass(EftRecView *rec) {
    s32 cls = 0;
    EftShotDef * __ptr32 __uptr def;
    s32 kind;
    s32 id;

    if (rec->src == 0) {
        return 0;
    }
    def = rec->src->def;
    kind = def->kind;
    id = def->id;
    if (kind != 3) {
        if (kind == 4) {
            cls = 2;
        }
    } else {
        cls = 3;
    }
    if (id == 0x1C8 || id == 0x159 || id == 0x270) {
        cls = 3;
    }
    if (id == 0x16F) {
        cls = 4;
    }
    return cls;
}


void EftUtil_MakeFacingMtx(Mtx44 *out, Vec4 *dir, Vec4 *pos) {
    Vec4 a;
    Vec4 x;
    Vec4 y;
    Vec4 z;
    Vec4 cam;
    f32 d;
    f32 s = 0x0p0f;

    cam.x = gBtlCamView->view.m[0][2];
    cam.y = gBtlCamView->view.m[1][2];
    cam.z = gBtlCamView->view.m[2][2];
    cam.w = 0x800000p-23f;
    d = Vec3_Dot(&cam, dir);
    if (d < s) {
        d = -d;
        a.x = -cam.x;
        a.y = -cam.y;
        a.z = -cam.z;
        a.w = 0x800000p-23f;
        s = d * 0x800000p-24f;
    } else {
        s = d * 0x800000p-24f;
        a.x = cam.x;
        a.y = cam.y;
        a.z = cam.z;
        a.w = 0x800000p-23f;
    }
    Vec4_Sub(&a, dir, &a);
    Vec3_Normalize(&a, &a);
    Vec4_Scale(&a, &a, s);
    z.x = dir->x + a.x;
    z.y = dir->y + a.y;
    z.z = dir->z + a.z;
    z.w = 0x800000p-23f;
    Vec3_Normalize(&z, &z);
    Vec3_Cross(&x, &cam, &z);
    Vec3_Normalize(&x, &x);
    Vec3_Cross(&y, &x, &z);
    Vec3_Normalize(&y, &y);
    Mtx_StoreIdentity(out);
    out->m[0][0] = x.x;
    out->m[1][0] = y.x;
    out->m[2][0] = z.x;
    out->m[0][1] = x.y;
    out->m[1][1] = y.y;
    out->m[2][1] = z.y;
    out->m[0][2] = x.z;
    out->m[1][2] = y.z;
    out->m[2][2] = z.z;
    out->m[3][0] = pos->x;
    out->m[3][1] = pos->y;
    out->m[3][2] = pos->z;
}


void EftUtil_ClipSegToWater(Vec4 *out, Vec4 *a, Vec4 *b) {
    Vec4 plane;
    Vec4 dir;
    Vec4 p;
    f32 da;
    f32 dd;

    memset(&p, 0, sizeof(p));
    p.w = 0x800000p-23f;
    EftWater_GetSurfaceY(&p.y);
    plane.x = 0x0p0f;
    plane.y = (-0x800000p-23f);
    plane.z = 0x0p0f;
    plane.w = -Vec3_Dot(&plane, &p);
    Vec4_Sub(&dir, a, b);
    da = Vec3_Dot(&plane, a);
    dd = Vec3_Dot(&plane, &dir);
    Vec4_Lerp(out, a, b, 0x800000p-23f - (da + plane.w) / dd);
    out->w = 0x800000p-23f;
}


s32 EftUtil_IsCamUnderWater(void) {
    Mtx44 m;
    f32 y;

    y = 0x0p0f;
    Mtx_InverseRT(&m, &gBtlCamView->view);
    BtlStage_GetWaterLevel(&y);
    return m.m[3][1] >= y;
}


s32 EftUtil_IsScreenPosClipped(EftScrXyz *p) {
    s32 r;

    if (p->z <= 0) {
        return 1;
    }
    if (p->x > 0xFFEF) {
        return 1;
    }
    if (p->x <= 0) {
        return 1;
    }
    r = p->y < 1;
    if (p->y > 0xFFEF) {
        r = 1;
    }
    return r;
}


void EftUtil_DrawTri(EftScrXyz *xyz0, EftScrXyz *xyz1, EftScrXyz *xyz2, f32 *col0, f32 *col1, f32 *col2,
                     f32 *st0, f32 *st1, f32 *st2, s32 layer, s32 z, u64 tex0) {
    u64 gif1 = 0xF42142142160;
    EftTriPkt * __ptr32 __uptr p = (EftTriPkt * __ptr32 __uptr )gOtCur;

    gOtCur = (u32 * __ptr32 __uptr )(p + 1);
    p->tag = 0x20000007;
    p->vif1 = 0x50000007;
    p->prim = 0x5B;
    p->vif0 = 0x10000000;
    p->gif0 = 0xC400000000008001;
    p->gif1 = gif1;
    p->next = 0;
    p->pad = 0;
    p->v[0].rgba[0] = (u32)col0[0];
    p->v[0].rgba[1] = (u32)col0[1];
    p->v[0].rgba[2] = (u32)col0[2];
    p->v[0].rgba[3] = (u32)col0[3];
    p->v[0].q = st0[2];
    p->v[1].rgba[0] = (u32)col1[0];
    p->v[1].rgba[1] = (u32)col1[1];
    p->v[1].rgba[2] = (u32)col1[2];
    p->v[1].rgba[3] = (u32)col1[3];
    p->v[1].q = st1[2];
    p->v[2].rgba[0] = (u32)col2[0];
    p->v[2].rgba[1] = (u32)col2[1];
    p->v[2].rgba[2] = (u32)col2[2];
    p->v[2].rgba[3] = (u32)col2[3];
    p->v[2].q = st2[2];
    p->tex0 = tex0;
    p->v[0].s = st0[0];
    p->v[0].t = st0[1];
    p->v[1].s = st1[0];
    p->v[1].t = st1[1];
    p->v[2].s = st2[0];
    p->v[2].t = st2[1];
    p->v[0].xyz.x = xyz0->x;
    p->v[0].xyz.y = xyz0->y;
    p->v[0].xyz.z = xyz0->z;
    p->v[0].xyz.f = 0xFF;
    p->v[1].xyz.x = xyz1->x;
    p->v[1].xyz.y = xyz1->y;
    p->v[1].xyz.z = xyz1->z;
    p->v[1].xyz.f = 0xFF;
    p->v[2].xyz.x = xyz2->x;
    p->v[2].xyz.y = xyz2->y;
    p->v[2].xyz.z = xyz2->z;
    p->v[2].xyz.f = 0xFF;
    EftOt_Add((OtPrim * __ptr32 __uptr )p, z, layer);
}


static EftStorm sChargeBolts;
static u32 sChargeBoltRng;
static int sChargeBoltsBound;
static int sChargeBoltsLive;
extern unsigned gGsFrame;
extern void Port_GroundTrace(const char *, int, int, int, int);
static int sChargeBoltTrace;


static s32 storm_random(u32 *state) {
    if (!state) return Port_Rand();
    *state ^= *state << 13;
    *state ^= *state >> 17;
    *state ^= *state << 5;
    return (s32)(*state & 0x7fffffffu);
}
static void storm_spawn_bolt(EftStorm *work, EftStormBolt *bolt, u32 *rng);



void EftStorm_Init(EftTask *task) {
    s32 pack = BtlScene_GetStageData();

    if (gEftStorm != 0) {
        ({ __auto_type __r2l1 = (gEftStorm); __auto_type __r2l2 = (BtlPool_GetCurrent()); BtlPool_Free(__r2l2, __r2l1); });
        gEftStorm = 0;
    }
    gEftStorm = ({ __auto_type __r2l3 = (sizeof(EftStorm)); __auto_type __r2l4 = (BtlPool_GetCurrent()); BtlPool_Alloc(__r2l4, __r2l3); });
    memset(gEftStorm, 0, sizeof(EftStorm));
    ({ __auto_type __r2l5 = (BtlScene_GetPackEntry((s32 * __ptr32 __uptr )pack, 14)); __auto_type __r2l6 = (gEftStorm); EftTexSet_Load32(__r2l6, __r2l5); });
    EftStorm_Reset(task);
    EftStorm_InitRain();
}


void EftStorm_Term(void) {
    ({ __auto_type __r2l7 = (gEftStorm); __auto_type __r2l8 = (BtlPool_GetCurrent()); BtlPool_Free(__r2l8, __r2l7); });
}


void EftStorm_Update(void) {
    EftStormBolt * __ptr32 __uptr bolt = gEftStorm->bolt;
    s32 i;

    EftTexSet_Keep32(gEftStorm, 1, 0);
    if (*(u64 * __ptr32 __uptr )((u8 * __ptr32 __uptr )Battle_GetWork() + 0x19F0) & 0x100) {
        return;
    }
    for (i = 0; i < 4; i++, bolt++) {
        if (bolt->wait != 0) {
            bolt->wait--;
        } else if (bolt->life != 0) {
            bolt->life--;
        } else {
            EftStorm_SpawnBolt(bolt);
        }
    }
    EftStorm_MoveRain();
}
# 583 "/tmp/bt3/port/build/gen/src/src/battle/eft_g.c"
static void storm_draw_bolts(EftStorm *work, EftStormBolt *bolt, int opacity) {
    Mtx44 cam;
    Vec4 corner[4];
    Vec4 world[4];
    EftScrXyz xyz[4];
    s32 i;
    u32 tag;
    u32 vif;
    EftStripPkt * __ptr32 __uptr p;
    f32 col;
    s32 j;

    Vec4_Set(&corner[0], (-0x800000p-21f), (-0xc00000p-23f), 0x0p0f, 0x0p0f);
    Vec4_Set(&corner[1], 0x800000p-21f, 0x800000p-20f, 0x0p0f, 0x0p0f);
    Vec4_Set(&corner[2], (-0x800000p-20f), (-0xc00000p-22f), 0x0p0f, 0x0p0f);
    Vec4_Set(&corner[3], 0x800000p-20f, D_002FE9E4[0], 0x0p0f, 0x0p0f);
    col = EftStage_GetTintScale() * 0x800000p-16f;
    Vec4_Scale(&corner[0], &corner[0], 0x960000p-16f);
    Vec4_Scale(&corner[1], &corner[1], 0x960000p-16f);
    Vec4_Scale(&corner[2], &corner[2], 0x960000p-16f);
    Vec4_Scale(&corner[3], &corner[3], 0x960000p-16f);
    Mtx_StoreIdentity(&cam);
    if (gBtlCamView != 0) {
        Mtx_InverseRT(&cam, &gBtlCamView->view);
    }
    tag = 0x20000000;
    Mtx_MulVec4(&corner[0], &cam, &corner[0]);
    vif = 0x50000000;
    Mtx_MulVec4(&corner[1], &cam, &corner[1]);
    Mtx_MulVec4(&corner[2], &cam, &corner[2]);
    Mtx_MulVec4(&corner[3], &cam, &corner[3]);
    Vu0Cur_Push();
    tag |= 7;
    vif |= 7;
    Vu0Cur_LoadMtx(&gBtlCamView->screen);
    for (i = 3; i >= 0; i--, bolt++) {
        if (bolt->life == 0 || bolt->wait != 0) {
            continue;
        }
        for (j = 0; j < 4; j++) {
            bolt->pos.w = 0x800000p-23f;
            Vec4_Add(&world[j], &corner[j], &bolt->pos);
            Vu0Cur_ProjectPoint(&xyz[j], &world[j]);
            if (!EftScr_IsValid(&xyz[j])) {
                break;
            }
        }
        if (j != 4) {
            continue;
        }
        if (work == &sChargeBolts && sChargeBoltTrace < 12) {
            sChargeBoltTrace++;
            Port_GroundTrace("ruined-bolt(frame,life,opacity,texture)",
                             gGsFrame, bolt->life, opacity, bolt->texB);
        }
        if (bolt->kind != 0) {
            do { p = EftOt_Alloc(sizeof(EftStripPkt)); p->gif1 = 0xF42424242160; p->vif0 = 0x10000000; p->tag = (tag); p->next = 0; p->gif0 = 0xC400000000008001; p->vif1 = (vif); p->prim = 0x54; p->rgba[0] = (u32)(col); p->rgba[1] = (u32)(col); p->rgba[2] = (u32)(col); p->rgba[3] = ((bolt->life << 7) / bolt->lifeMax) * opacity / 128; p->q = 0x800000p-23f; p->v[0].xyz.x = (&xyz[2])->x; p->v[0].xyz.y = (&xyz[2])->y; p->v[0].xyz.z = (&xyz[2])->z; p->v[0].xyz.f = 0xFF; p->v[1].xyz.x = (&xyz[3])->x; p->v[1].xyz.y = (&xyz[2])->y; p->v[1].xyz.z = (&xyz[2])->z; p->v[1].xyz.f = 0xFF; p->v[2].xyz.x = (&xyz[2])->x; p->v[2].xyz.y = (&xyz[3])->y; p->v[2].xyz.z = (&xyz[2])->z; p->v[2].xyz.f = 0xFF; p->v[3].xyz.x = (&xyz[3])->x; p->v[3].xyz.y = (&xyz[3])->y; p->v[3].xyz.z = (&xyz[2])->z; p->v[3].xyz.f = 0xFF; p->v[0].s = 0x0p0f; p->v[0].t = 0x0p0f; p->v[1].s = 0x800000p-23f; p->v[1].t = 0x0p0f; p->v[2].s = 0x0p0f; p->v[2].t = 0x800000p-23f; p->v[3].s = 0x800000p-23f; p->v[3].t = 0x800000p-23f; p->tex0 = (work->tex.entry[bolt->texB].tex0); EftOt_Add((OtPrim * __ptr32 __uptr )p, (&xyz[2])->z >> 8, 1); } while (0);
        } else {
            do { p = EftOt_Alloc(sizeof(EftStripPkt)); p->gif1 = 0xF42424242160; p->vif0 = 0x10000000; p->tag = (tag); p->next = 0; p->gif0 = 0xC400000000008001; p->vif1 = (vif); p->prim = 0x54; p->rgba[0] = (u32)(col); p->rgba[1] = (u32)(col); p->rgba[2] = (u32)(col); p->rgba[3] = ((bolt->life << 7) / bolt->lifeMax) * opacity / 128; p->q = 0x800000p-23f; p->v[0].xyz.x = (&xyz[0])->x; p->v[0].xyz.y = (&xyz[0])->y; p->v[0].xyz.z = (&xyz[0])->z; p->v[0].xyz.f = 0xFF; p->v[1].xyz.x = (&xyz[1])->x; p->v[1].xyz.y = (&xyz[0])->y; p->v[1].xyz.z = (&xyz[0])->z; p->v[1].xyz.f = 0xFF; p->v[2].xyz.x = (&xyz[0])->x; p->v[2].xyz.y = (&xyz[1])->y; p->v[2].xyz.z = (&xyz[0])->z; p->v[2].xyz.f = 0xFF; p->v[3].xyz.x = (&xyz[1])->x; p->v[3].xyz.y = (&xyz[1])->y; p->v[3].xyz.z = (&xyz[0])->z; p->v[3].xyz.f = 0xFF; p->v[0].s = 0x0p0f; p->v[0].t = 0x0p0f; p->v[1].s = 0x800000p-23f; p->v[1].t = 0x0p0f; p->v[2].s = 0x0p0f; p->v[2].t = 0x800000p-23f; p->v[3].s = 0x800000p-23f; p->v[3].t = 0x800000p-23f; p->tex0 = (work->tex.entry[bolt->texA].tex0); EftOt_Add((OtPrim * __ptr32 __uptr )p, (&xyz[0])->z >> 8, 1); } while (0);
            do { p = EftOt_Alloc(sizeof(EftStripPkt)); p->gif1 = 0xF42424242160; p->vif0 = 0x10000000; p->tag = (tag); p->next = 0; p->gif0 = 0xC400000000008001; p->vif1 = (vif); p->prim = 0x54; p->rgba[0] = (u32)(col); p->rgba[1] = (u32)(col); p->rgba[2] = (u32)(col); p->rgba[3] = ((bolt->life << 7) / bolt->lifeMax) * opacity / 128; p->q = 0x800000p-23f; p->v[0].xyz.x = (&xyz[2])->x; p->v[0].xyz.y = (&xyz[2])->y; p->v[0].xyz.z = (&xyz[2])->z; p->v[0].xyz.f = 0xFF; p->v[1].xyz.x = (&xyz[3])->x; p->v[1].xyz.y = (&xyz[2])->y; p->v[1].xyz.z = (&xyz[2])->z; p->v[1].xyz.f = 0xFF; p->v[2].xyz.x = (&xyz[2])->x; p->v[2].xyz.y = (&xyz[3])->y; p->v[2].xyz.z = (&xyz[2])->z; p->v[2].xyz.f = 0xFF; p->v[3].xyz.x = (&xyz[3])->x; p->v[3].xyz.y = (&xyz[3])->y; p->v[3].xyz.z = (&xyz[2])->z; p->v[3].xyz.f = 0xFF; p->v[0].s = 0x0p0f; p->v[0].t = 0x0p0f; p->v[1].s = 0x800000p-23f; p->v[1].t = 0x0p0f; p->v[2].s = 0x0p0f; p->v[2].t = 0x800000p-23f; p->v[3].s = 0x800000p-23f; p->v[3].t = 0x800000p-23f; p->tex0 = (work->tex.entry[bolt->texB].tex0); EftOt_Add((OtPrim * __ptr32 __uptr )p, (&xyz[2])->z >> 8, 1); } while (0);
        }
    }
    Vu0Cur_Pop();
}
void EftStorm_DrawBolts(EftStormBolt *bolt) {
    storm_draw_bolts(gEftStorm, bolt, 128);
}

void Port_ChargeBoltsBind(void *pack) {
    memset(&sChargeBolts, 0, sizeof(sChargeBolts));
    sChargeBoltRng = 0x94ac21feu;
    sChargeBoltsLive = 0;
    sChargeBoltTrace = 0;
    sChargeBoltsBound = pack != 0;
    if (pack) EftTexSet_Load32(&sChargeBolts, pack);
}

void Port_ChargeBoltsUpdate(int level, int stopped) {
    int i;
    if (!sChargeBoltsBound || !level) {
        if (sChargeBoltsLive) {
            memset(sChargeBolts.bolt, 0, sizeof(sChargeBolts.bolt));
            sChargeBoltsLive = 0;
        }
        return;
    }
    EftTexSet_Keep32(&sChargeBolts, 1, 0);
    if (stopped) return;
    sChargeBoltsLive = 1;
    for (i = 0; i < 4; i++) {
        EftStormBolt * __ptr32 __uptr bolt = &sChargeBolts.bolt[i];
        if (bolt->wait) bolt->wait--;
        else if (bolt->life) bolt->life--;
        else storm_spawn_bolt(&sChargeBolts, bolt, &sChargeBoltRng);
    }
}

void Port_ChargeBoltsDraw(int level) {
    int opacity = level * 128 / 225;
    if (!level || !sChargeBoltsLive || !gBtlCamView) return;
    if (opacity > 128) opacity = 128;
    storm_draw_bolts(&sChargeBolts, sChargeBolts.bolt, opacity);
}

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
# 688 "/tmp/bt3/port/build/gen/src/src/battle/eft_g.c" 2
extern int PortStages_GrandTournamentIsland(void), Battle_GetStage(void), Port_GroundChargeSkyLevel(void);
extern const char *Port_FileRoot(void);
static unsigned char islandBoltSheet[100672] __attribute__((aligned(16)));
static int islandBoltsBound;
void IslandBoltsStart(void){
    FILE * __ptr32 __uptr f;
    char path[1024];
    unsigned h=2166136261u;
    int stage=Battle_GetStage();
    islandBoltsBound=0;
    if(stage<0 || stage!=PortStages_GrandTournamentIsland())return;
    ({ __auto_type __r2l9 = (((void * __ptr64)(Port_FileRoot()))); __auto_type __r2l10 = ("%s/pak3us1/01156.bin"); __auto_type __r2l11 = (sizeof(path)); __auto_type __r2l12 = (path); snprintf(__r2l12, __r2l11, __r2l10, __r2l9); });
    f=fopen(path,"rb");if(!f)return;
    int ok=fseek(f,3139968,0)==0 && fread(islandBoltSheet,1,sizeof(islandBoltSheet),f)==sizeof(islandBoltSheet);
    fclose(f);if(!ok)return;
    for(unsigned i=0;i<sizeof(islandBoltSheet);i++)h=(h^islandBoltSheet[i])*16777619u;
    if(h!=0x6d3426ecu)return;
    Port_ChargeBoltsBind(islandBoltSheet);
    islandBoltsBound=1;
    Port_GroundTrace("isla-bolts(stage,bytes,bound,pad)",stage,sizeof(islandBoltSheet),1,0);
}
void IslandBoltsTick(void){if(islandBoltsBound)({ __auto_type __r2l13 = (Port_GroundChargeSkyLevel()); Port_ChargeBoltsUpdate(__r2l13, 0); });}
void IslandBoltsRender(void){if(islandBoltsBound)Port_ChargeBoltsDraw(Port_GroundChargeSkyLevel());}
void IslandBoltsStop(void){if(islandBoltsBound)Port_ChargeBoltsBind(0);islandBoltsBound=0;}





void EftStorm_Draw(void) {
    EftStorm_DrawBolts(gEftStorm->bolt);
    EftStorm_DrawRain();
}


void EftStorm_PostUpdate(void) {
}


void EftStorm_Reset(EftTask *task) {
    EftStormBolt * __ptr32 __uptr bolt = gEftStorm->bolt;
    s32 i;

    for (i = 0; i < 4; i++, bolt++) {
        EftStorm_SpawnBolt(bolt);
    }
}




void EftStorm_SpawnBolt(EftStormBolt *bolt) {
    storm_spawn_bolt(gEftStorm, bolt, 0);
}
static void storm_spawn_bolt(EftStorm *work, EftStormBolt *bolt, u32 *rng) {







    Vec4 d;
    f32 dist;
    EftStormBolt * __ptr32 __uptr other;
    s32 i;
    s32 r;
    s32 r2;

    dist = (f32)((storm_random(rng) & 0x3FF) - 0x1FF) + 0x9c4000p-11f;
    bolt->pos.x = (storm_random(rng) & 0x1FF) - 0xFF;
    bolt->pos.y = 0x0p0f;
    bolt->pos.z = (storm_random(rng) & 0xFF) - 0x1F;
    bolt->pos.w = 0x800000p-23f;
    if (bolt->pos.x == 0x0p0f && bolt->pos.z == 0x0p0f) {
        bolt->pos.x = 0x800000p-23f;
    }
    Vec3_Normalize(&bolt->pos, &bolt->pos);
    Vec4_Scale(&bolt->pos, &bolt->pos, dist);
    bolt->lifeMax = bolt->life = (u32)((storm_random(rng) & 0x1F) + 0x20) >> 1;
    bolt->texA = (u32)storm_random(rng) % 3;
    r = storm_random(rng);
    r2 = storm_random(rng) & 1;
    bolt->pos.y = (-0xaf0000p-14f);
    bolt->texB = (r & 1) + r2 + 3;
    storm_random(rng);
    bolt->wait = 1;
    if (dist < 0x9c4000p-11f) {
        r2 = 1;
        bolt->kind = r2;
    } else {
        r2 = storm_random(rng) & 1;
        bolt->kind = r2;
    }
    for (other = work->bolt, i = 0; i < 4; other++) {
        i++;
        if (other == bolt) {
            continue;
        }
        if (other->life == 0) {
            continue;
        }
        Vec4_Sub(&d, &other->pos, &bolt->pos);
        if (Vec3_Dot(&d, &d) < 0xef4200p-5f) {
            bolt->life = 0;
            break;
        }
    }


}


void EftStorm_InitRain(void) {
    EftStormDrop * __ptr32 __uptr drop = gEftStorm->drop;
    s32 i;

    for (i = 0; i < 64; i++, drop++) {
        drop->pos.x = (f32)((Port_Rand() & 0x3FF) - 0x1FF) + 0x0p0f;
        drop->pos.y = (f32)((Port_Rand() & 0x3FF) - 0x1FF) + 0x0p0f;
        drop->pos.z = (f32)((Port_Rand() & 0x3FF) - 0x1FF) + 0x0p0f;
        drop->pos.w = 0x800000p-23f;
        drop->vel.x = 0x0p0f;
        drop->vel.y = 0x9cccccp-19f;
        drop->vel.z = 0x0p0f;
        drop->vel.w = 0x0p0f;
    }
}


void EftStorm_MoveRain(void) {
    EftStormDrop * __ptr32 __uptr drop = gEftStorm->drop;
    s32 i;

    for (i = 0; i < 64; i++, drop++) {
        Vec4_Add(&drop->pos, &drop->pos, &drop->vel);
    }
}


void EftStorm_DrawRainLines(EftStormDrop *drop, s32 count, Vec4 *streak) {
    EftScrXyz xyz[2];
    Vec4 pos[2];
    EftLinePkt * __ptr32 __uptr p;
    s32 i;

    for (i = 0; i < count; i++, drop++) {
        Vec4_Copy(&pos[0], &drop->pos);
        Vec4_Add(&pos[1], &drop->pos, streak);
        if (Vu0Cur_ProjectPoints(xyz, pos, 2) != 0 && EftScr_IsValid(&xyz[0]) && EftScr_IsValid(&xyz[1])) {
        { u32 * __ptr32 __uptr cur = gOtCur; p = (EftLinePkt * __ptr32 __uptr )cur; cur += 16; gOtCur = cur; }
        p->prim = 0x41;
        p->tag = 0x20000003;
        p->vif0 = 0x10000000;
        p->vif1 = 0x50000003;
        p->gif0 = 0x4400000000008001;
        p->gif1 = 0x4410;
        p->rgba[3] = 0x20;
        p->q = 0x800000p-23f;
        p->next = 0;
        p->rgba[0] = 0x60;
        p->rgba[1] = 0x60;
        p->rgba[2] = 0x60;
        p->xyz[0].x = xyz[0].x;
        p->xyz[0].y = xyz[0].y;
        p->xyz[0].z = xyz[0].z;
        p->xyz[0].f = 0xFF;
        p->xyz[1].x = xyz[1].x;
        p->xyz[1].y = xyz[1].y;
        p->xyz[1].z = xyz[1].z;
        p->xyz[1].f = 0xFF;
        EftOt_Add((OtPrim * __ptr32 __uptr )p, 0, 0);
        }
    }
}



void EftStorm_WrapRain(Vec4 *center, EftStormDrop *drop, s32 count) {
    s32 i;

    for (i = 0; i < count; i++, drop++) {
        if (center->x + 0xc80000p-17f < drop->pos.x) {
            drop->pos.x -= 0xc80000p-16f;
        }
        if (drop->pos.x < center->x - 0xc80000p-17f) {
            drop->pos.x += 0xc80000p-16f;
        }
        if (center->y + 0xc80000p-17f < drop->pos.y) {
            drop->pos.x = center->x + (f32)((Port_Rand() & 0x3FF) - 0x1FF) * 0x800000p-25f;
            drop->pos.y -= 0xc80000p-16f;
            drop->pos.z = center->z + (f32)((Port_Rand() & 0x3FF) - 0x1FF) * 0x800000p-25f;
        }
        if (drop->pos.y < center->y - 0xc80000p-17f) {
            drop->pos.x = center->x + (f32)((Port_Rand() & 0x3FF) - 0x1FF) * 0x800000p-25f;
            drop->pos.y += 0xc80000p-16f;
            drop->pos.z = center->z + (f32)((Port_Rand() & 0x3FF) - 0x1FF) * 0x800000p-25f;
        }
        if (center->z + 0xc80000p-17f < drop->pos.z) {
            drop->pos.z -= 0xc80000p-16f;
        }
        if (drop->pos.z < center->z - 0xc80000p-17f) {
            drop->pos.z += 0xc80000p-16f;
        }
    }
}



void EftStorm_DrawRain(void) {
    Vec4 center;
    Vec4 streak;
    Vec4 delta;
    Mtx44 cam;
    s32 view;



    if (gBtlCam == 0 || gBtlCam->cur == 0 || gBtlCamView == 0) return;

    view = gBtlCam->cur->index;

    Vec4_Set(&center, 0x0p0f, 0x0p0f, 0x960000p-16f, 0x800000p-23f);
    Vec4_Set(&streak, 0x0p0f, 0xc80000p-17f, 0x0p0f, 0x0p0f);
    Mtx_InverseRT(&cam, &gBtlCamView->view);
    Mtx_MulVec4(&center, &cam, &center);
    Vec4_Sub(&delta, &gEftStorm->prevCam[view], (Vec4 * __ptr32 __uptr )cam.m[3]);
    Vec4_Add(&streak, &streak, &delta);
    Vec3_Normalize(&streak, &streak);
    Vec4_Scale(&streak, &streak, 0xa00000p-19f);
    Vec4_Copy(&gEftStorm->prevCam[view], (Vec4 * __ptr32 __uptr )cam.m[3]);
    Vu0Cur_Push();
    Vu0Cur_LoadMtx(&gBtlCamView->screen);
    if (!Battle_IsSplitScreen()) {
        EftStorm_WrapRain(&center, gEftStorm->drop, 64);
        EftStorm_DrawRainLines(gEftStorm->drop, 64, &streak);
    } else if (view != 0) {
        EftStorm_WrapRain(&center, gEftStorm->drop, 64 / 2);
        EftStorm_DrawRainLines(gEftStorm->drop, 64 / 2, &streak);
    } else {
        EftStorm_WrapRain(&center, &gEftStorm->drop[64 / 2], 64 / 2);
        EftStorm_DrawRainLines(&gEftStorm->drop[64 / 2], 64 / 2, &streak);
    }
    Vu0Cur_Pop();
}


void *EftSmoke_Create(EftSmokeArg *arg) {
    if (gEftSmokeMgr == 0) {
        return 0;
    }
    return BtlTaskList_AddTail(gEftSmokeMgr->list, gEftSmokeClass, arg);
}


void EftSmoke_Stop(EftTask *task) {
    if (task != 0 && task->cls[0] == (void * __ptr32 __uptr )EftSmoke_Update && !(task->flags & 1)) {
        ((EftSmoke * __ptr32 __uptr )task->work)->flags |= 1;
    }
}


Vec4 *EftSmoke_GetPos(EftTask *task) {
    if (task == 0) {
        return 0;
    }
    if (task->cls[0] != (void * __ptr32 __uptr )EftSmoke_Update) {
        return 0;
    }
    if (task->flags & 1) {
        return 0;
    }
    return &((EftSmoke * __ptr32 __uptr )task->work)->arg.pos;
}


void EftSmoke_SetPos(EftTask *task, Vec4 *pos) {
    if (task != 0 && task->cls[0] == (void * __ptr32 __uptr )EftSmoke_Update && !(task->flags & 1)) {
        Vec4_Copy(&((EftSmoke * __ptr32 __uptr )task->work)->arg.pos, pos);
    }
}



void EftSmokeMgr_Init(EftTask *task) {
    EftSmokeArg arg;
    s32 pack = BtlScene_GetStageData();
    s32 count = BtlStage_GetFxResB();
    EftSmokeSrc * __ptr32 __uptr src;
    EftSmokeSrc * __ptr32 __uptr list;
    s32 i;

    gEftSmokeMgr = ({ __auto_type __r2l14 = (sizeof(EftSmokeMgr)); __auto_type __r2l15 = (BtlPool_GetCurrent()); BtlPool_Alloc(__r2l15, __r2l14); });
    memset(gEftSmokeMgr, 0, sizeof(EftSmokeMgr));
    ({ __auto_type __r2l16 = (BtlScene_GetPackEntry((s32 * __ptr32 __uptr )pack, 18)); __auto_type __r2l17 = (gEftSmokeMgr->tex); EftTexSet_Load8(__r2l17, __r2l16); });
    gEftSmokeMgr->list = ({ __auto_type __r2l18 = (sizeof(EftSmoke)); __auto_type __r2l19 = (count + BtlStage_GetFxResA()); __auto_type __r2l20 = (task); BtlTask_CreateChildList(__r2l20, __r2l19, __r2l18); });
    list = BtlStage_GetFxResB2();
    if (list == 0) {
        return;
    }
    for (i = 0; i < count; i++) {
        src = &list[i];
        memset(&arg, 0, sizeof(arg));
        arg.pos.x = src->pos[0];
        arg.pos.y = src->pos[1];
        arg.pos.z = src->pos[2];
        arg.pos.w = 0x800000p-23f;
        arg.ambient.x = src->ambient[0];
        arg.ambient.y = src->ambient[1];
        arg.ambient.z = src->ambient[2];
        arg.ambient.w = src->ambient[3];
        arg.diffuse.x = src->diffuse[0];
        arg.diffuse.y = src->diffuse[1];
        arg.diffuse.z = src->diffuse[2];
        arg.diffuse.w = src->diffuse[3];
        arg.alpha = src->ambient[3];
        arg.size = src->size;
        arg.damp = src->damp;
        arg.lifeBase = src->lifeBase;
        arg.lifeRange = 30;
        arg.rate = src->rate;
        arg.speed = src->speed;
        EftSmoke_Create(&arg);
    }
}


void EftSmokeMgr_Term(void) {

 extern void Port_StoryNimbusSmokeReset(void);Port_StoryNimbusSmokeReset();

    ({ __auto_type __r2l21 = (gEftSmokeMgr); __auto_type __r2l22 = (BtlPool_GetCurrent()); BtlPool_Free(__r2l22, __r2l21); });
    gEftSmokeMgr = 0;
}


void EftSmokeMgr_Update(void) {
    if (((void * __ptr32 __uptr * __ptr32 __uptr )gEftSmokeMgr->list)[1] != 0) {
        gEftSmokeMgr->tex0 = EftVram_AddTex(&gEftSmokeMgr->tex0, 1, 0);
    }
}


void EftSmoke_Init(EftTask *task, EftSmokeArg *arg) {
    EftSmoke * __ptr32 __uptr work = task->work;
    s32 n;
    s32 i;

    memset(work, 0, sizeof(EftSmoke));
    work->arg = *arg;
    work->tex = gEftSmokeMgr->tex;
    n = Port_Rand() % 30 + 60;
    for (i = 0; i < n; i++) {
        EftSmoke_Update(task);
    }
}


void EftSmoke_Term(void) {
}


void EftSmoke_Reset(void) {
}




void EftSmoke_Update(EftTask *task) {
    EftSmoke * __ptr32 __uptr work = task->work;
    EftSmokePart * __ptr32 __uptr part;
    s32 i;
    s32 n;
    f32 x;
    f32 z;
    u32 flags;

    if (BtlScene_IsTimeStopped()

        && !story_nimbus_smoke(task)

    ) {
        return;
    }
    flags = work->flags;
    if (!(flags & 1)) {
        if (Port_Rand() % work->arg.rate == 0) {
            part = work->part;
            for (i = 0; i < 40; i++, part++) {
                if (part->life == 0) {
                    Vec4_Copy(&part->pos, &work->arg.pos);
                    x = Rand_FloatRange((-0xc80000p-18f), 0xc80000p-18f);
                    z = Rand_FloatRange((-0xc80000p-18f), 0xc80000p-18f);
                    Vec4_Set(&part->vel, x, (-0xc80000p-17f), z, 0x800000p-23f);
                    Vec3_Normalize(&part->vel, &part->vel);
                    Vec4_Scale(&part->vel, &part->vel, work->arg.speed);
                    part->life = work->arg.lifeBase + Port_Rand() % work->arg.lifeRange;

                    if(story_nimbus_smoke(task))part->unk22[0]=(u8)part->life;

                    break;
                }
            }
        }
    }
    part = work->part;
    if (work->flags & 1) {
        n = 0;
        for (i = 0; i < 40; i++, part++) {
            if (part->life != 0) {
                n++;
            }
        }
        if (n == 0) {
            BtlTask_SetDead(task);
            return;
        }
    }
    part = work->part;
    for (i = 0; i < 40; i++, part++) {
        if (part->life != 0) {
            Vec3_Add(&part->pos, &part->pos, &part->vel);
            part->vel.x *= work->arg.damp;
            part->vel.z *= work->arg.damp;
            part->life--;
        }
    }
}
# 1130 "/tmp/bt3/port/build/gen/src/src/battle/eft_g.c"
void EftSmoke_Draw(EftTask *task) {
    Vec4 base;
    Vec4 light;
    Vec4 col;
    Vec4 diffuse;
    Vec4 ambient;
    Vec4 d;
    void * __ptr32 __uptr tex;
    EftSmoke * __ptr32 __uptr work = task->work;
    EftSmokePart * __ptr32 __uptr part;
    f32 bright;
    f32 alpha;
    f32 one;
    f32 zero;
    f32 hi;
    f32 lo;
    s32 life;
    s32 fade = 50;
    s32 i;

    tex = (u8 * __ptr32 __uptr )work->tex + 0x20;
    if (gBtlStage->flags & 1) {
        return;
    }
    if (!EftStage_IsDrawOn()

        && !story_nimbus_smoke(task)

    ) {
        return;
    }
    part = work->part;
    bright = EftStage_GetTintScale();
    one = 0x800000p-23f;
    zero = 0x0p0f;
    Vu0Cur_Push();
    Vu0Cur_LoadMtx(&gBtlCamView->screen);
    BtlStage_GetLightVecB(&light);
    Vec3_Normalize(&light, &light);
    Vec4_Set(&base, work->arg.pos.x, work->arg.pos.y - 0xc80000p-18f, work->arg.pos.z, one);
    Vec4_Set(&ambient, work->arg.ambient.x, work->arg.ambient.y, work->arg.ambient.z, zero);
    Vec4_Set(&diffuse, work->arg.diffuse.x, work->arg.diffuse.y, work->arg.diffuse.z, zero);
    hi = one;
    lo = zero;
    for (i = 0; i < 40; i++, part++) {
        if (part->life != 0) {
            life = part->life;
            alpha = work->arg.alpha;
            if (life < fade) {
                alpha = alpha * (f32)life / (f32)fade;
            }
            Vec3_Sub(&d, &part->pos, &base);
            d.y *= 0xccccccp-24f;
            Vec3_Normalize(&d, &d);
            ({ __auto_type __r2l23 = (Vec3_Dot(&d, &light)); __auto_type __r2l24 = (&diffuse); __auto_type __r2l25 = (&col); Vec3_Scale(__r2l25, __r2l24, __r2l23); });
            if (col.x < 0x0p0f) {
                col.x = 0x0p0f;
            }
            if (col.y < 0x0p0f) {
                col.y = 0x0p0f;
            }
            if (col.z < 0x0p0f) {
                col.z = 0x0p0f;
            }
            Vec3_Add(&col, &col, &ambient);
            if (col.x > 0xff0000p-16f) {
                col.x = 0xff0000p-16f;
            }
            if (col.y > 0xff0000p-16f) {
                col.y = 0xff0000p-16f;
            }
            if (col.z > 0xff0000p-16f) {
                col.z = 0xff0000p-16f;
            }
            part->pos.w = hi;
            one = alpha;
            zero = alpha;
            ({ __auto_type __r2l26 = (tex); __auto_type __r2l27 = (work->arg.size * 0x800000p-16f * (story_nimbus_smoke(task)?(0xa66666p-24f+0x999999p-23f*(0x800000p-23f-(float)life/(part->unk22[0]?part->unk22[0]:1))):0x800000p-23f)); __auto_type __r2l28 = (work->arg.size * 0x800000p-16f * (story_nimbus_smoke(task)?(0xa66666p-24f+0x999999p-23f*(0x800000p-23f-(float)life/(part->unk22[0]?part->unk22[0]:1))):0x800000p-23f)); __auto_type __r2l29 = (&part->pos); __auto_type __r2l30 = (hi); __auto_type __r2l31 = (hi); __auto_type __r2l32 = (lo); __auto_type __r2l33 = (lo); __auto_type __r2l34 = (alpha); __auto_type __r2l35 = (col.z * bright); __auto_type __r2l36 = (col.y * bright); __auto_type __r2l37 = (col.x * bright); EftSpr_DrawFlat(__r2l37, __r2l36, __r2l35, __r2l34, __r2l33, __r2l32, __r2l31, __r2l30, __r2l29, __r2l28, __r2l27, 0, 0, __r2l26); });
# 1217 "/tmp/bt3/port/build/gen/src/src/battle/eft_g.c"
        }
    }
    Vu0Cur_Pop();
}

static inline void EftVec3_SubInl(Vec4 *out, Vec4 *a, Vec4 *b) {
    out->x = a->x - b->x;
    out->y = a->y - b->y;
    out->z = a->z - b->z;
}


void EftBound_UpdateAngle(EftBoundChar *work, EftBoundChar *src) {
    Vec4 dir;

    BtlCharApi_GetNodePos(src->objId, 3, &work->pos);
    Vec3_Normalize(&dir, &work->pos);
    work->angle = Port_atan2f(dir.x, dir.z);
}
# 1259 "/tmp/bt3/port/build/gen/src/src/battle/eft_g.c"
void EftBound_BuildWall(EftBoundChar *work, EftBoundChar *src) {
    struct {
        Vec4 d;
        EftBoundIdx idx;
    } loc;
    Vec4 e1;
    Vec4 e2;
    EftBoundIdx tri;
    EftBoundParam * __ptr32 __uptr param = gEftBound->param;
    f32 * __ptr32 __uptr color = gEftBound->color;
    EftBoundMesh * __ptr32 __uptr mesh = &work->wall;
    EftBoundVtx * __ptr32 __uptr vtx;
    f32 alpha;
    EftBoundMesh * __ptr32 __uptr m;
    EftBoundMesh * __ptr32 __uptr m2;
    EftBoundQuad * __ptr32 __uptr q = 0;
    f32 one = 0x800000p-23f;
    f32 fade;
    f32 y0;
    f32 pulse;
    f32 a;
    f32 t;
    f32 u;
    f32 k;
    f32 len;
    s32 i;
    s32 j;
    s32 n;
    s32 col;
    s32 * __ptr32 __uptr pi;

    mesh->center.x = Port_sinf(work->angle) * work->radius;
    mesh->center.y = work->pos.y;
    mesh->center.z = Port_cosf(work->angle) * work->radius;
    mesh->center.w = one;
    Vec3_Sub(&loc.d, &work->wall.center, &work->pos);
    mesh->dist = Port_sqrtf(loc.d.x * loc.d.x + loc.d.z * loc.d.z);
    mesh->dist -= work->charRadius;
    if (mesh->dist < 0x0p0f) {
        mesh->dist = 0x0p0f;
    }
    fade = (param->range - mesh->dist) / param->range;
    if (fade < 0x0p0f) {
        fade = 0x0p0f;
    }
    if (!BtlScene_IsTimeStopped()) {
        mesh->scrollS += param->scrollS;
        if (mesh->scrollS > one) {
            mesh->scrollS -= one;
        }
        mesh->scrollT += param->scrollT;
        if (mesh->scrollT > one) {
            mesh->scrollT -= one;
        }
        mesh->phase += param->phaseRate * 0xc90fdap-21f;
        mesh->phase = EftMath_WrapAngle(mesh->phase);
    }
    if (BtlCharApi_IsInTechnique(src->objId) || BtlCharApi_IsRushConnected(src->objId)) {
        fade = 0x0p0f;
    }
    if (!(fade > 0x0p0f)) {
        mesh->active = 0;
        return;
    }
    mesh->active = 1;
    mesh->arc = param->arc;
    mesh->cols = 0xc00000p-21f;
    mesh->rows = 0x800000p-21f;
    y0 = work->pos.y - param->height * 0x800000p-24f;
    pulse = Port_fabsf(Port_cosf(mesh->phase));
    for (j = 0; j < (s32)mesh->rows; j++) {
        for (i = 0; i < (s32)mesh->cols; i++) {
            vtx = &mesh->vtx[j * (s32)mesh->cols + i];
            a = work->angle - mesh->arc * 0x800000p-24f + mesh->arc * ((f32)i / (mesh->cols - 0x800000p-23f));
            vtx->pos.v[0] = Port_sinf(a) * work->radius;
            vtx->pos.v[2] = Port_cosf(a) * work->radius;
            vtx->pos.v[1] = y0 + (f32)j / (mesh->rows - 0x800000p-23f) * param->height;
            vtx->pos.v[3] = 0x800000p-23f;
            u = mesh->scrollS + a / param->texArc;
            t = mesh->scrollT + vtx->pos.v[1] / param->texHeight;
            vtx->st.v[0] = u;
            vtx->st.v[1] = t;
            vtx->st.v[2] = 0x800000p-23f;
            vtx->st.v[3] = 0x0p0f;
            loc.d.x = vtx->pos.v[0] - mesh->center.x;
            loc.d.y = vtx->pos.v[1] - mesh->center.y;
            loc.d.z = vtx->pos.v[2] - mesh->center.z;
            len = Port_sqrtf(loc.d.x * loc.d.x + loc.d.y * loc.d.y + loc.d.z * loc.d.z);
            k = (param->fadeDist - len) / param->fadeDist;
            if (k < 0x0p0f) {
                k = 0x0p0f;
            } else if (k > 0x800000p-23f) {
                k = 0x800000p-23f;
            }
            vtx->col.v[0] = color[0];
            vtx->col.v[1] = color[1];
            vtx->col.v[2] = color[2];
            alpha = param->alpha * fade * k;
            alpha = alpha + alpha * pulse;
            vtx->col.v[3] = alpha;
            if (alpha > 0xff0000p-16f) {
                vtx->col.v[3] = 0xff0000p-16f;
            }
        }
    }
    mesh->quadCount = ((s32)mesh->cols - 1) * ((s32)mesh->rows - 1);
    pi = &loc.idx.i[1];
    pi[-1] = 0;
    pi[0] = 1;
    pi[1] = (s32)mesh->cols;
    pi[2] = (s32)mesh->cols + 1;
    col = 0;
    for (n = 0; n < mesh->quadCount; n++) {
        m2 = (EftBoundMesh * __ptr32 __uptr )((u8 * __ptr32 __uptr )mesh + n * sizeof(EftBoundQuad));
        q = &m2->quad[0];
        q->idx = loc.idx;
        col = (col + 1) % ((s32)mesh->cols - 1);
        pi = loc.idx.i;
        for (j = 0; j < 4; j++, pi++) {
            if (col == 0) {
                *pi += 2;
            } else {
                *pi += 1;
            }
        }
    }
    vtx = mesh->vtx;
    for (i = 0; i < mesh->quadCount; i++) {
        m = (EftBoundMesh * __ptr32 __uptr )((u8 * __ptr32 __uptr )mesh + i * sizeof(EftBoundQuad));
        memcpy(&tri, &m->quad[0].idx, 12);
        Vec3_Sub(&e1, (Vec4 * __ptr32 __uptr )&vtx[tri.i[1]].pos, (Vec4 * __ptr32 __uptr )&vtx[tri.i[0]].pos);
        Vec3_Sub(&e2, (Vec4 * __ptr32 __uptr )&vtx[tri.i[2]].pos, (Vec4 * __ptr32 __uptr )&vtx[tri.i[1]].pos);
        Vec3_Cross(&m->quad[0].normal, &e2, &e1);
        Vec3_Normalize(&m->quad[0].normal, &m->quad[0].normal);
    }
}



void EftBound_DrawTri(EftMtxArg m, EftVecArg p0, EftVecArg p1, EftVecArg p2, EftVecArg st0, EftVecArg st1,
                      EftVecArg st2, EftVecArg c0, EftVecArg c1, EftVecArg c2, s32 otZ, u64 tex0) {
    EftClipVtx v[9];
    f32 fs;
    f32 ft;

    memset(v, 0, sizeof(v));
    ClipVtx_Set(&v[0], &p0, &st0, &c0);
    ClipVtx_Set(&v[1], &p1, &st1, &c1);
    ClipVtx_Set(&v[2], &p2, &st2, &c2);
    fs = (s32)st0.v[0];
    ft = (s32)st0.v[1];
    v[0].st[0] -= fs;
    v[1].st[0] -= fs;
    v[2].st[0] -= fs;
    v[0].st[1] -= ft;
    v[1].st[1] -= ft;
    v[2].st[1] -= ft;
    EftGfx_DrawPolyScaledZ(v, otZ, 1, 0, 0, 0, tex0, 0x800000p-22f);
}


extern void Port_WallMesh(const void *key, int second, int culled, const float *screen, const float *cam, const float *vtx,
                          int quadCount, const void *quads, unsigned long long tex0);
extern s32 BtlScene_IsSecondView(void);



void EftBound_DrawMeshCulled(EftBoundMesh *mesh) {
    Vec4 cam;
    Vec4 d;
    EftBoundIdx idx;
    EftBoundParam * __ptr32 __uptr param = gEftBound->param;
    EftTexEntry * __ptr32 __uptr tex = gEftBound->tex.entry;
    EftBoundVtx * __ptr32 __uptr vtx = mesh->vtx;
    EftBoundMesh * __ptr32 __uptr m;
    s32 i;

    Vec4_Copy(&cam, &gBtlCamView->pos);



    ({ __auto_type __r2l38 = (tex->tex0); __auto_type __r2l39 = (mesh->quad); __auto_type __r2l40 = (mesh->quadCount); __auto_type __r2l41 = ((const float * __ptr32 __uptr )mesh->vtx); __auto_type __r2l42 = ((const float * __ptr32 __uptr )&gBtlCamView->pos); __auto_type __r2l43 = ((const float * __ptr32 __uptr )&gBtlCamView->screen); __auto_type __r2l44 = (BtlScene_IsSecondView()); __auto_type __r2l45 = (mesh); Port_WallMesh(__r2l45, __r2l44, 1, __r2l43, __r2l42, __r2l41, __r2l40, __r2l39, __r2l38); });

    Vu0Cur_Push();
    Vu0Cur_LoadMtx(&gBtlCamView->screen);
    for (i = 0; i < mesh->quadCount; i++) {
        m = (EftBoundMesh * __ptr32 __uptr )((u8 * __ptr32 __uptr )mesh + i * sizeof(EftBoundQuad));
        idx = m->quad[0].idx;
        Vec3_Sub(&d, (Vec4 * __ptr32 __uptr )&vtx[idx.i[1]].pos, &cam);
        Vec3_Normalize(&d, &d);
        if (Vec3_Dot(&m->quad[0].normal, &d) < 0x0p0f) {
            EftBound_DrawTri(*(EftMtxArg * __ptr32 __uptr )&gBtlCamView->screen, vtx[idx.i[0]].pos, vtx[idx.i[1]].pos,
                             vtx[idx.i[2]].pos, vtx[idx.i[0]].st, vtx[idx.i[1]].st, vtx[idx.i[2]].st,
                             vtx[idx.i[0]].col, vtx[idx.i[1]].col, vtx[idx.i[2]].col, param->otZ, tex->tex0);
            EftBound_DrawTri(*(EftMtxArg * __ptr32 __uptr )&gBtlCamView->screen, vtx[idx.i[2]].pos, vtx[idx.i[1]].pos,
                             vtx[idx.i[3]].pos, vtx[idx.i[2]].st, vtx[idx.i[1]].st, vtx[idx.i[3]].st,
                             vtx[idx.i[2]].col, vtx[idx.i[1]].col, vtx[idx.i[3]].col, param->otZ, tex->tex0);
        }
    }
    Vu0Cur_Pop();
}


void EftBound_DrawMesh(EftBoundMesh *mesh) {
    EftBoundIdx idx;
    EftBoundParam * __ptr32 __uptr param = gEftBound->param;
    EftTexEntry * __ptr32 __uptr tex = gEftBound->tex.entry;
    EftBoundVtx * __ptr32 __uptr vtx = mesh->vtx;
    s32 i;


    ({ __auto_type __r2l46 = (tex->tex0); __auto_type __r2l47 = (mesh->quad); __auto_type __r2l48 = (mesh->quadCount); __auto_type __r2l49 = ((const float * __ptr32 __uptr )mesh->vtx); __auto_type __r2l50 = ((const float * __ptr32 __uptr )&gBtlCamView->pos); __auto_type __r2l51 = ((const float * __ptr32 __uptr )&gBtlCamView->screen); __auto_type __r2l52 = (BtlScene_IsSecondView()); __auto_type __r2l53 = (mesh); Port_WallMesh(__r2l53, __r2l52, 0, __r2l51, __r2l50, __r2l49, __r2l48, __r2l47, __r2l46); });

    Vu0Cur_Push();
    Vu0Cur_LoadMtx(&gBtlCamView->screen);
    for (i = 0; i < mesh->quadCount; i++) {
        idx = mesh->quad[i].idx;
        EftBound_DrawTri(*(EftMtxArg * __ptr32 __uptr )&gBtlCamView->screen, vtx[idx.i[0]].pos, vtx[idx.i[1]].pos,
                         vtx[idx.i[2]].pos, vtx[idx.i[0]].st, vtx[idx.i[1]].st, vtx[idx.i[2]].st,
                         vtx[idx.i[0]].col, vtx[idx.i[1]].col, vtx[idx.i[2]].col, param->otZ, tex->tex0);
        EftBound_DrawTri(*(EftMtxArg * __ptr32 __uptr )&gBtlCamView->screen, vtx[idx.i[2]].pos, vtx[idx.i[1]].pos,
                         vtx[idx.i[3]].pos, vtx[idx.i[2]].st, vtx[idx.i[1]].st, vtx[idx.i[3]].st,
                         vtx[idx.i[2]].col, vtx[idx.i[1]].col, vtx[idx.i[3]].col, param->otZ, tex->tex0);
    }
    Vu0Cur_Pop();
}


void EftBound_Init(EftTask *task, s32 *arg) {
    EftBoundChar * __ptr32 __uptr work = task->work;
    EftBoundParam * __ptr32 __uptr param = gEftBound->param;
    f32 h;

    memset(work, 0, sizeof(EftBoundChar));
    work->objId = *arg;
    work->scale = BtlCharApi_GetHeight(*arg) / 0x9accccp-19f;
    if (work->scale < 0xb33333p-24f) {
        work->scale = 0xb33333p-24f;
    }
    work->charRadius = BtlCharApi_GetRadius(*arg);
    work->radius = BtlStage_GetInnerRadius() + param->radiusAdd;
    work->unk8 = param->unk10 - BtlStage_GetTop();
    h = BtlStage_GetBottom();
    work->unkC = h - work->unk8;
    work->wall.scrollS = 0x0p0f;
    work->wall.scrollT = 0x0p0f;
    work->unk850.scrollS = 0x0p0f;
    work->unk850.scrollT = 0x0p0f;
    work->wall.active = 0;
    work->unk850.active = 0;
}


void EftBound_Term(void) {
}



void EftBound_Update(EftTask *task) {
    EftBoundChar * __ptr32 __uptr work = task->work;
    EftTexSet * __ptr32 __uptr tex;
    s32 i;

    EftBound_UpdateAngle(work, work);
    EftBound_BuildWall(work, work);
    if (gEftBound->texStepped == 0) {
        tex = &gEftBound->tex;
        if (work->wall.active != 0 || work->unk850.active != 0) {
            for (i = 0; i < tex->count; i++) {
                tex->entry[i].tex0 = EftVram_AddTex(&tex->entry[i], 1, 0);
            }
            gEftBound->texStepped = 1;
        }
    }
}


void EftBound_PostUpdate(void) {
    if (BtlScene_IsTimeStopped()) {
        return;
    }
}


void EftBound_Reset(void) {
}



void EftBound_Draw(EftTask *task) {
    EftBoundChar * __ptr32 __uptr work = task->work;

    if (!EftStage_IsDrawOn()) {
        return;
    }
    if (BtlCharApi_IsHidden(work->objId)) {
        return;
    }
    if (BtlCharApi_IsLockedOn(work->objId)) {
        if (BtlCharApi_IsRushConnected(work->objId)) {
            return;
        }
        if (BtlCharApi_IsRushConnected(BtlCharApi_GetOpponentObjId(work->objId))) {
            return;
        }
    }
    if (gEftBound->enabled != 1) {
        return;
    }
    if (work->wall.active != 0) {
        EftBound_DrawMeshCulled(&work->wall);
    }
    if (work->unk850.active != 0) {
        EftBound_DrawMesh(&work->unk850);
    }
}



void EftBoundMgr_Init(EftTask *task) {
    s32 pack = BtlScene_GetStageData();

    gEftBound = ({ __auto_type __r2l54 = (sizeof(EftBound)); __auto_type __r2l55 = (BtlPool_GetCurrent()); BtlPool_Alloc(__r2l55, __r2l54); });
    memset(gEftBound, 0, sizeof(EftBound));
    gEftBound->texPack = BtlScene_GetPackEntry((s32 * __ptr32 __uptr )pack, 21);
    gEftBound->param = (struct EftBoundParam * __ptr32 __uptr )BtlScene_GetPackEntry((s32 * __ptr32 __uptr )pack, 23);
    gEftBound->color = (f32 * __ptr32 __uptr )BtlScene_GetPackEntry((s32 * __ptr32 __uptr )pack, 22);
    EftTexSet_Load32(&gEftBound->tex, gEftBound->texPack);
    EftBoundMgr_Enable();
    gEftBoundList = BtlTask_CreateChildList(task, 2, sizeof(EftBoundChar));
    EftBoundMgr_AddChar(0);
    EftBoundMgr_AddChar(1);
}


void EftBoundMgr_Term(void) {
    BtlTaskList_KillAll(gEftBoundList);
    ({ __auto_type __r2l56 = (gEftBound); __auto_type __r2l57 = (BtlPool_GetCurrent()); BtlPool_Free(__r2l57, __r2l56); });
    gEftBound = 0;
}


void EftBoundMgr_Update(void) {
    gEftBound->texStepped = 0;
}


s32 EftBoundMgr_AddChar(s32 objId) {
    s32 arg[4];

    arg[0] = objId;
    return BtlTaskList_AddTail(gEftBoundList, gEftBoundClass, arg) != 0;
}


void EftBoundMgr_Enable(void) {
    if (gEftBound != 0) {
        gEftBound->enabled = 1;
    }
}


void EftBoundMgr_Disable(void) {
    if (gEftBound != 0) {
        gEftBound->enabled = 0;
    }
}


u64 EftShot_AttrMaskFromBits(u64 bits) {
    u64 mask = (bits << 8) & 0x200;

    if (bits & 4) {
        mask |= 0x400;
    }
    if (bits & 8) {
        mask |= 0x800;
    }
    if (bits & 0x10) {
        mask |= 0x1000;
    }
    if (bits & 0x20) {
        mask |= 0x2000;
    }
    if (bits & 0x40) {
        mask |= 0x4000;
    }
    if (bits & 0x80) {
        mask |= 0x200000;
    }
    if (bits & 0x100) {
        mask |= 0x400000;
    }
    if (bits & 0x200) {
        mask |= 0x800000;
    }
    return mask;
}


s32 EftShot_TestBits(s32 objId, s32 mask) {
    return (EftTechEvt_GetEvents(objId) & mask) != 0;
}


s32 EftShot_GetAttrValue(s32 objId, u64 bits) {
    u64 mask = EftShot_AttrMaskFromBits(bits);
    s32 r = BtlCharApi_ObjTestAttr(objId, mask);

    if (r != 0) {
        return BtlCharApi_ObjGetAttrValue(objId, mask);
    }
    return r;
}




s32 EftShot_GetAttrKind(s32 objId, u64 bits) {
    s32 slot = EftShot_GetCurSlot(objId);
    u64 mask;
    s32 r;

    if (slot < 0) {
        return 0x11;
    }
    if (EftShot_HasTwoAttrs(objId, bits)) {
        return 0x11;
    }
    if (EftShot_IsSlotFlag2000(objId, slot)) {
        return 0x36;
    }
    mask = EftShot_AttrMaskFromBits(bits);
    r = BtlCharApi_ObjTestAttr(objId, mask);
    if (r != 0) {
        return BtlCharApi_ObjGetAttrKind(objId, mask);
    }
    return r;
}


s32 EftShot_IsSlotFlag2000(s32 chr, s32 slot) {
    EftShotChar * __ptr32 __uptr c = &gEftShot->chr[chr];
    EftShotSlot * __ptr32 __uptr s = &c->slot[slot];

    if (s->def->flags & 0x2000) {
        return 1;
    }
    return 0;
}


s32 EftShot_HasTwoAttrs(s32 objId, u64 bits) {
    s32 v = EftShot_GetAttrValue(objId, bits);
    s32 n = 0;

    if (v & 0x20000) {
        n = 1;
    }
    if (v & 0x10000) {
        n++;
    }
    if (v & 0x40000) {
        n++;
    }
    if (n < 2) {
        return 0;
    }
    return 1;
}



s32 EftShot_GetAttrPair(s32 objId, u64 bits, s32 *outA, s32 *outB) {
    s32 v = EftShot_GetAttrValue(objId, bits);
    s32 a;
    s32 b;

    *outA = 0x11;
    *outB = 0x11;
    if (!(v & 0x70000)) {
        return 0;
    }
    a = v & 0x20000;
    if (a) {
        *outA = 0x2D;
    }
    b = v & 0x10000;
    if (b) {
        *outB = 0x1F;
    }
    if (v & 0x40000) {
        if (a) {
            *outB = 0x36;
        }
        if (b) {
            *outA = 0x36;
        }
    }
    return 1;
}


void EftShot_SetHeldFlagA8(s32 objId) {
    BtlCharApi_SetHeldFlagA8(objId);
}


void EftShot_SetHeldFlagA9(s32 objId) {
    BtlCharApi_SetHeldFlagA9(objId);
}


void EftShot_Request(void *req) {
    EftShot_Start(req);
}


void EftShot_Nop(void) {
}


void EftShot_SetCurSlot(s32 chr, s32 slot) {
    EftShotChar * __ptr32 __uptr c = &gEftShot->chr[chr];

    c->curSlot = slot;
}


s32 EftShot_GetCurSlot(s32 chr) {
    EftShotChar * __ptr32 __uptr c = &gEftShot->chr[chr];

    return c->curSlot;
}



void EftShot_PlayFireSound(s32 objId, EftShotSlot *slot) {
    s32 snd = -1;

    if (slot->def->unk4 == 0) {
        if (EftShot_TestBits(objId, 2)) {
            if (slot->def->id != 0x27) {
                snd = 0;
            }
        }
        if (EftShot_TestBits(objId, 4)) {
            snd = 1;
        }
        if (BtlCharApi_ObjTestAttr(objId, 0x40000)) {
            snd = 2;
        }
    }
    if (snd >= 0) {
        BtlCharApi_PlayTechniqueSound(objId, snd);
    }
}



void EftShotMgr_Init(EftTask *task) {
    s32 arg[2];
    s32 size;
    EftShotChar * __ptr32 __uptr c;

    BtlPool_SetCurrent(3);
    gEftShot = ({ __auto_type __r2l58 = (sizeof(EftShotMgr)); __auto_type __r2l59 = (BtlPool_GetCurrent()); BtlPool_Alloc(__r2l59, __r2l58); });
    memset(gEftShot, 0, sizeof(EftShotMgr));
    gEftShot->count = BtlScene_GetCharCount();
    size = gEftShot->count * sizeof(EftShotChar);
    gEftShot->chr = ({ __auto_type __r2l60 = (size); __auto_type __r2l61 = (BtlPool_GetCurrent()); BtlPool_Alloc(__r2l61, __r2l60); });
    memset(gEftShot->chr, 0, size);
    gEftShot->list = BtlTask_CreateChildList(task, gEftShot->count + 1, 0);
    BtlTaskList_AddTail(gEftShot->list, gEftTechEvtClass, 0);
    arg[0] = 0;
    arg[1] = 1;
    c = gEftShot->chr;
    c->task = BtlTaskList_AddTail(gEftShot->list, gEftShotCharClass, &arg[0]);
    c = gEftShot->chr + 1;
    c->task = BtlTaskList_AddTail(gEftShot->list, gEftShotCharClass, &arg[1]);

    {



        s32 n;

        for (n = 2; n < gEftShot->count; n++) {
            c = gEftShot->chr + n;
            c->task = BtlTaskList_AddTail(gEftShot->list, gEftShotCharClass, &n);
        }
    }

}


void EftShotMgr_Term(void) {
    BtlPool_SetCurrent(3);
    ({ __auto_type __r2l62 = (gEftShot->chr); __auto_type __r2l63 = (BtlPool_GetCurrent()); BtlPool_Free(__r2l63, __r2l62); });
    ({ __auto_type __r2l64 = (gEftShot); __auto_type __r2l65 = (BtlPool_GetCurrent()); BtlPool_Free(__r2l65, __r2l64); });
    gEftShot = 0;
    BtlPool_Reset(3);
    BtlPool_Reset(4);
    BtlPool_Reset(5);

    {
        s32 k;

        for (k = 0; k < (37 - 9) / 2; k++) {
            BtlPool_Reset((9 + 2 * (k)));
        }
    }

}


void EftShotMgr_Update(void) {
}



void EftShotChar_Init(EftTask *task, s32 *arg) {
    EftShotChar * __ptr32 __uptr chr;
    s32 i;

    chr = &gEftShot->chr[*arg];
    task->chr = *arg;
    EftShot_SetCharPool(*arg);
    chr->list = BtlTask_CreateChildList(task, 6, 0x2000);
    for (i = 0; i < 5; i++) {
        if (({ __auto_type __r2l66 = (EftShot_GetCharPack(*arg, i)); __auto_type __r2l67 = (i); __auto_type __r2l68 = (*arg); EftShot_InitSlot(__r2l68, __r2l67, __r2l66); })) {
            EftShot_CreateSlotTask(*arg, i);
        }
    }
}


void EftShotChar_Term(EftTask *task) {
    EftShot_ResetCharPool(task->chr);
}



void EftShotChar_Update(void) {
    EftShotChar * __ptr32 __uptr chr;
    s32 i;

    for (i = 0; i < gEftShot->count; i++) {
        chr = &gEftShot->chr[i];
        if (!BtlCharApi_IsInTechnique(i) && !BtlCharApi_IsInSkill(i)) {
            chr->curSlot = -1;
        }
    }
}


void EftShot_SetCharPool(s32 chr) {
    s32 pool;

    if (chr == 0) {
        pool = 4;
    } else {
        pool = 5;
    }

    if (chr >= 2) {
        pool = (9 + 2 * (chr - 2));
    }

    BtlPool_SetCurrent(pool);
}


void EftShot_ResetCharPool(s32 chr) {
    s32 pool;

    if (chr == 0) {
        pool = 4;
    } else {
        pool = 5;
    }

    if (chr >= 2) {
        pool = (9 + 2 * (chr - 2));
    }

    BtlPool_Reset(pool);
}



s32 EftShot_InitSlot(s32 chr, s32 slot, void *pack) {
    EftShotChar * __ptr32 __uptr c = &gEftShot->chr[chr];
    EftShotSlot * __ptr32 __uptr s = &c->slot[slot];
    EftShotDef * __ptr32 __uptr def;

    memset(s, 0, sizeof(EftShotSlot));
    if (pack == 0) {
        def = &c->def[slot];
        s->def = def;
        EftShot_BuildParam(chr, slot, def, 1);
        return 0;
    }
    s->pack = pack;
    s->def = &c->def[slot];
    EftShot_BuildParam(chr, slot, &c->def[slot], 0);
    return 1;
}


void Port_StoryNimbusSmoke(const Vec4*p,float h,int on){EftSmokeArg a;int i=on==2?1:0,j;
 if(!on){for(j=0;j<2;j++){if(sStoryNimbusSmoke[j])EftSmoke_Stop(sStoryNimbusSmoke[j]);sStoryNimbusSmoke[j]=0;}return;}
 if(!p)return;
 if(!sStoryNimbusSmoke[i]){memset(&a,0,sizeof(a));a.pos=*p;a.ambient=(Vec4){205,145,12,0};a.diffuse=(Vec4){50,65,28,0};a.size=h*(i?0xd99999p-24f:0xb851ebp-25f)/0x800000p-16f;a.alpha=i?170:155;a.speed=h*(i?0x83126ep-32f:0xc49ba5p-31f);a.damp=0xf33333p-24f;a.lifeBase=i?42:30;a.lifeRange=8;a.rate=i?4:3;sStoryNimbusSmoke[i]=EftSmoke_Create(&a);}
 else EftSmoke_SetPos(sStoryNimbusSmoke[i],(Vec4* __ptr32 __uptr )p);
}



void Port_StoryNimbusSmokeReset(void){sStoryNimbusSmoke[0]=sStoryNimbusSmoke[1]=0;}



u64 Port_StoryNimbusTexture(void){return gEftSmokeMgr?gEftSmokeMgr->tex0:0;}
