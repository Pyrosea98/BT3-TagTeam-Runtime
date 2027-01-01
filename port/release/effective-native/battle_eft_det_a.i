# 1 "/src/src/battle/eft_det_a.c"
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
# 1 "/src/src/battle/eft_det_a.c" 2

# 1 "port/include/port_body_contacts.h" 1




extern unsigned int gPortBodyTouch[32];
static inline int Port_BodyObjectValid(int id){return (unsigned)id<32;}
static inline unsigned int Port_BodyObjectBit(int id){return Port_BodyObjectValid(id)?1u<<(unsigned)id:0u;}
# 3 "/src/src/battle/eft_det_a.c" 2

# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 5 "/src/src/battle/eft_det_a.c" 2
# 1 "include/battle/eft_det_a.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/eft_det_a.h" 2
# 28 "include/battle/eft_det_a.h"
typedef union EftDetVec {
    struct {
                  f32 x;
                  f32 y;
                  f32 z;
                  f32 w;
    };
    f32 v[4];
} __attribute__((aligned(16))) EftDetVec;


typedef struct EftDetMtx {
               EftDetVec row[4];
} EftDetMtx;


typedef struct EftDetSphere {
               EftDetVec pos;
               f32 radius;
               f32 unk14[3];
} EftDetSphere;


typedef struct EftDetCapsule {
               EftDetVec start;
               EftDetVec end;
               f32 radius;
               f32 unk24[3];
} EftDetCapsule;


typedef struct EftDetBox {
               f32 min[3];
               f32 max[3];
} EftDetBox;


typedef struct EftDetTri {
               EftDetVec v[3];
               EftDetVec nrm;
} EftDetTri;
# 88 "include/battle/eft_det_a.h"
typedef struct EftDetShape {
               s32 type;
               f32 scale;
               f32 unk8;
               void * __ptr32 __uptr a;
               void * __ptr32 __uptr b;
               s32 unk14[3];
               EftDetVec hitPos;
               EftDetVec contact;
               EftDetTri tri;
               s32 zone;
               EftDetBox bounds;
               s32 unk9C;
               EftDetVec delta;
               EftDetVec dir;
               f32 dist;
               f32 stageDist;
               s32 hitFlags;
               u8 unkCC[0x120 - 0xCC];
} EftDetShape;


typedef struct EftDetDef {
               u8 unk0[4];
               s8 cls;
               s8 kind;
} EftDetDef;


typedef struct EftDetSrc {
               u8 unk0[0x24];
               EftDetDef * __ptr32 __uptr def;
} EftDetSrc;


typedef struct EftDetRec {
                s32 objId;
                s32 unk4;
                s32 level;
                s32 type;
                EftDetVec unk10;
                EftDetVec pos;
                EftDetVec prevPos;
                EftDetVec vel;
                s32 flags;
                s32 unk54[3];
                void * __ptr32 __uptr task;
                EftDetSrc * __ptr32 __uptr src;
                void * __ptr32 __uptr atk;
                s32 unk6C;
                EftDetShape shape;
} EftDetRec;

typedef struct EftDetList {
                 EftDetRec rec[64];
                 s32 count;
} EftDetList;


typedef struct EftDetStageCtx {
               EftDetVec unk0[2];
               f32 radius;
               f32 unk24[3];
               EftDetVec unk30[2];
               EftDetVec unk50;
               EftDetVec unk60;
               f32 length;
               f32 unk74[3];
               EftDetShape * __ptr32 __uptr shape;
               f32 best;
               s32 hit;
               s32 unk8C;
} EftDetStageCtx;


typedef struct EftDetNode {
               u8 unk0[0x18];
               s32 poly;
} EftDetNode;


typedef struct EftDetPoly {
               s32 flags;
               s32 unk4[3];
               EftDetVec nrm;
} EftDetPoly;


typedef struct EftDetResult {
               s32 hit;
               s32 ground;
               s32 rec;
               s32 obj;
               u64 recMask;
               u64 objMask;
} EftDetResult;


typedef struct StgGroundOut {
               f32 x;
               f32 y;
               f32 z;
               f32 w;
               EftDetVec nrm;
               s32 flags;
} StgGroundOut;


typedef struct StgGroundCtx {
              StgGroundOut * __ptr32 __uptr out;
              f32 minY;
} StgGroundCtx;


typedef struct EftDetPart {
                s32 flags;
                u8 unk4[0x1C];
                u8 box[0x20];
                u8 vol[0x190];
} EftDetPart;


typedef struct EftDetObjWork {
                  u8 unk0[0x18020];
                  s32 hitFlags;

                  u8 unk18024[0xC];
                  StgGroundOut ground;
                  u8 unk18060[0x20];
                  EftDetBox atkBounds;
                  u8 unk18098[8];
                  EftDetSphere atkSphere[19];
                  u8 atkVol[19][0x190];
                  s32 atkSphereCount;
                  s32 atkVolCount;
} EftDetObjWork;


typedef struct EftDetBodyPos {
              f32 x;
              f32 y;
} EftDetBodyPos;


typedef struct EftDetNodeMtx {
               u8 unk0[0x10];
               f32 mtx[4][4];
} EftDetNodeMtx;


typedef struct EftDetObj {
                 u8 unk0[0x10];
                 s32 id;
                 u8 unk14[0x950 - 0x14];
                 u8 unk950[0x20];
                 EftDetVec pos;
                 u8 unk980[0xA24 - 0x980];
                 s32 area;
                 u8 unkA28[0xCAD - 0xA28];
                 s8 unkCAD;
                 u8 unkCAE[0xF50 - 0xCAE];
                 EftDetPart * __ptr32 __uptr parts;
                 u8 unkF54[0xFA0 - 0xF54];
                 EftDetBodyPos * __ptr32 __uptr bodyPos;
                 u8 unkFA4[0xFC0 - 0xFA4];
                 EftDetBox box;
                 EftDetBox hitBox;
                 u8 unkFF0[0x1660 - 0xFF0];
                 EftDetObjWork * __ptr32 __uptr work;
} EftDetObj;


typedef struct EftTexSetEntry {
              u64 tex0;
              void * __ptr32 __uptr image;
              s32 unkC;
} EftTexSetEntry;

typedef struct EftTexSet8 {
               EftTexSetEntry tex[8];
               s32 count;
} EftTexSet8;

typedef struct EftTexSet16 {
                EftTexSetEntry tex[16];
                s32 count;
} EftTexSet16;

typedef struct EftTexSet34 {
                EftTexSetEntry tex[34];
                s32 count;
} EftTexSet34;


typedef struct EftTexPackImage {
               u8 unk0[0x30];
               u64 tex0;
               u8 unk38[8];
} EftTexPackImage;


typedef struct EftTexPack {
               s32 count;
               s32 unk4[3];
               EftTexPackImage * __ptr32 __uptr images;
} EftTexPack;


typedef struct EftVramImage {
               u8 unk0[8];
               s32 imageSize;
               s32 clutSize;
               u8 unk10[8];
               u32 imageWidth;
               u32 clutWidth;
               u8 unk20[0x18];
               void * __ptr32 __uptr image;
               void * __ptr32 __uptr clut;
} EftVramImage;

typedef struct EftVramTex {
              u8 unk0[8];
              EftVramImage * __ptr32 __uptr img;
} EftVramTex;


typedef struct EftVram {
                u8 entries[0x800];
                u32 count;
                s32 next;
                s32 unk808;
} EftVram;


typedef struct EftVolleyAimShot {
               EftDetVec pos;
               EftDetVec dir;
               s32 script;
               f32 speed;
               f32 maxTurn;
} EftVolleyAimShot;


typedef struct EftVolleyAimStep {
              s32 op;
              u8 t0;
              u8 t1;
              u8 v0;
              u8 v1;
} EftVolleyAimStep;
# 346 "include/battle/eft_det_a.h"
void EftTexSet_Load8(EftTexSet8 *set, void *pack);
void EftTexSet_Load16(EftTexSet16 *set, void *pack);
void EftTexSet_Load34(EftTexSet34 *set, void *pack);
s32 EftVram_GetUsed(void);
s32 EftVram_GetCapacity(void);
void EftVram_Upload(EftVramTex *tex, s32 imageBlock, s32 clutBlock);

f32 EftVolleyAim_Lerp(f32 a, f32 b, f32 t);
f32 EftVolleyAim_GetFighterDistSq(void);
void EftVolleyAim_GetToOpponent(s32 objId, EftDetVec *out);
s32 EftVolleyAim_GetNodeSide(s32 node);
void EftVolleyAim_InitShot(s32 objId, EftVolleyAimShot *shot, s32 kind, s32 side, s32 index, s32 count, f32 speed,
                           f32 maxTurn);
s32 EftVolleyAim_Spread(s32 objId, EftDetVec *dir, s32 kind, s32 lockedOn, s32 side, s32 index, s32 count);
void EftVolleyAim_Steer(EftVolleyAimShot *shot, s32 objId, EftDetVec *offset, s32 frontOnly);
void EftVolleyAim_Update(s32 objId, EftVolleyAimShot *shot, EftDetVec *offset, s32 exact, f32 time, f32 speed,
                         f32 maxTurn);

static float touch17[32][32][3],center17[3];
static int valid17[32][32];
int UiVolume17(int a,int d,float *out){
 if((unsigned)a>=32||(unsigned)d>=32||!valid17[a][d])return 0;
 valid17[a][d]=0;
 __builtin_memcpy(out,touch17[a][d],12);return 1;
}
void UiExpire17(int id){
 if((unsigned)id<32)__builtin_memset(valid17[id],0,sizeof valid17[id]);
}
s32 BtlBodyHit_TestVolumes(EftDetObjWork *work, EftDetPart * __ptr32 __uptr *body);
s32 BtlBodyHit_Test(EftDetObj *atk, EftDetObj *def);
void BtlBodyHit_Update(void);

s32 EftDet_PrepareSpheres(EftDetShape *shape);
s32 EftDet_PrepareCapsule(EftDetShape *shape);
s32 EftDet_PrepareNone(EftDetShape *shape);
void EftDet_PrepareAll(void);
void EftDet_Update(void);
s32 EftDet_SpheresVsFighter(EftDetObj *obj, EftDetShape *shape);
s32 EftDet_CapsuleVsFighter(EftDetObj *obj, EftDetShape *shape);
s32 EftDet_NoneVsFighter(EftDetObj *obj, EftDetShape *shape);
void EftDet_HitFighter(EftDetRec *rec, s32 target, s32 idx);
s32 EftDet_HitFighterMulti(EftDetRec *rec, s32 target, s32 idx);
void EftDet_FighterPass(void);
s32 EftDet_SpheresVsSpheres(EftDetShape *a, EftDetShape *b);
s32 EftDet_CapsuleVsCapsule(EftDetShape *a, EftDetShape *b);
s32 EftDet_CapsuleVsSpheres(EftDetShape *a, EftDetShape *b);
void EftDet_ClashPass(void);
s32 EftDet_StageCb(EftDetNode *node, EftDetStageCtx *ctx);
s32 EftDet_TestStage(EftDetShape *shape, s32 isBlast, s32 objectsOnly);
void EftDet_StagePass(void);

void StgGround_ExtendBoxDown(EftDetBox *box);
s32 StgGround_TestTri(StgGroundOut *out, EftDetTri *tri, s32 flags, f32 minY);
s32 StgGround_Cb(EftDetNode *node, StgGroundCtx *ctx);
void StgGround_Probe(s32 zone, EftDetBox *box, StgGroundOut *out, f32 minY);
void StgGround_UpdateFighter(EftDetObj *obj);
# 6 "/src/src/battle/eft_det_a.c" 2
# 27 "/src/src/battle/eft_det_a.c"
extern void *memset(void *dst, s32 c, u32 n);
extern f32 Port_sqrtf(f32 x);
extern f32 Port_powf(f32 x, f32 y);
extern f32 Port_atan2f(f32 y, f32 x);

extern void Res_RelocateOffsets(void *out, void *base, void *hdr);
extern void Dma_AddData(void *src, s32 size);
extern void Dma_AddRef(void *addr, s32 size);




extern void EftTexSet_CheckCount(s32 count, s32 max) __attribute__((const));

extern void Vec4_Set(EftDetVec *dst, f32 x, f32 y, f32 z, f32 w);
extern void Vec4_Copy(EftDetVec *dst, EftDetVec *src);
extern void Vec4_Add(EftDetVec *dst, EftDetVec *a, EftDetVec *b);
extern void Vec4_Sub(EftDetVec *dst, EftDetVec *a, EftDetVec *b);
extern void Vec4_Scale(EftDetVec *dst, EftDetVec *src, f32 scale);
extern void Vec3_Add(EftDetVec *dst, EftDetVec *a, EftDetVec *b);
extern void Vec3_Sub(EftDetVec *dst, EftDetVec *a, EftDetVec *b);
extern void Vec3_Scale(EftDetVec *dst, EftDetVec *src, f32 scale);
extern void Vec3_Normalize(EftDetVec *dst, EftDetVec *src);
extern void Vec3_Cross(EftDetVec *dst, EftDetVec *a, EftDetVec *b);
extern f32 Vec3_Dot(EftDetVec *a, EftDetVec *b);
extern void Mtx_StoreIdentity(EftDetMtx *m);
extern void Mtx_MulVec4(EftDetVec *dst, EftDetMtx *m, EftDetVec *src);
extern void Mtx_RotateX(EftDetMtx *dst, EftDetMtx *src, f32 angle);
extern void Mtx_RotateY(EftDetMtx *dst, EftDetMtx *src, f32 angle);
extern void Vec3_Copy(void *dst, EftDetVec *src);
extern void Vec3_Clamp(EftDetVec *dst, EftDetVec *src, f32 lo, f32 hi);
extern f32 Vec3_LengthSq(EftDetVec *v);
extern f32 Vec3_Dist(void *a, EftDetVec *b);
extern void Vec3_RotateAxis(EftDetVec *out, EftDetVec *v, EftDetVec *axis, f32 angle);
extern f32 Mathf_SinFast(f32 angle);
extern f32 Mathf_CosFast(f32 angle);
extern f32 Mathf_Asin(f32 x);
extern f32 Mathf_Acos(f32 x);
extern f32 EftMath_WrapAngle(f32 angle);

extern f32 BtlScene_RandRangeF(f32 a, f32 b);
extern s32 BtlScene_RandRange(s32 a, s32 b);

extern s32 BtlCharApi_GetOpponentObjId(s32 objId);
extern void BtlCharApi_GetBasePos(s32 objId, EftDetVec *out);
extern void BtlCharApi_GetFrameMove(s32 objId, EftDetVec *out);
extern f32 BtlCharApi_GetAltitude(s32 objId);
extern void BtlCharApi_GetNodePos(s32 objId, s32 node, EftDetVec *out);
extern s32 BtlCharApi_IsSightBlocked(s32 objId);
extern s32 BtlCharApi_IsLockedOn(s32 objId);
extern void BtlCharApi_SetHeldFlagAA(s32 objId);
extern void BtlCharApi_ShakeCamsNear(EftDetVec *pos, f32 near, f32 far, f32 arg3, f32 arg4);
extern void BtlCharApi_RumbleNear(EftDetVec *pos, f32 near, f32 far, f32 power, f32 time);
extern s32 BtlSeq_GetState(void);
extern s32 BattleSide_GetObjId(s32 side);
extern EftDetObj *BtlObj_Get(s32 objId);
extern EftDetNodeMtx *BtlObj_GetNode(EftDetObj *obj, s32 node);


typedef struct EftDetBattle {
                 u8 unk0[0x19F0];
                 u64 flags;
} EftDetBattle;
extern EftDetBattle *Battle_GetWork(void);


extern EftDetList *EftHit_GetList(void);

extern void EftHit_SetTaskFlag(u32 idx, s32 bits, EftDetVec pos);




extern s32 EftHit_CanHit(EftDetRec *rec, s32 mode);
extern s32 EftHit_IsStoppedByHit(EftDetRec *rec);
extern s32 EftHit_RearmImpact(EftDetRec *rec);
extern s32 EftHit_Clash(EftDetRec *a, EftDetRec *b);
extern s32 EftHit_IsMultiHit(EftDetRec *rec);
extern void EftHit_IncHitCount(EftDetRec *rec);
extern s32 EftHit_GetHitCount(EftDetRec *rec);
extern s32 EftHit_GetMaxHits(EftDetRec *rec);
extern s32 EftHit_GetDefUnkB(EftDetRec *rec);
extern void EftHit_IncCountA(EftDetRec *rec);
extern void EftHit_SetCountA(EftDetRec *rec, s32 value);
extern s32 EftHit_GetCountA(EftDetRec *rec);
extern s32 EftHit_HasDefFlag20(EftDetRec *rec);
extern void EftHit_MarkLastHit(EftDetRec *rec);
extern s32 EftHit_NotifyBlastTask(u32 idx, void *tri);


extern s32 BtlColl_TryDodge(s32 objId, EftDetRec *hit);
extern s32 BtlColl_TryDeflect(s32 objId, EftDetRec *hit);
extern s32 BtlColl_TryReflect(s32 objId, EftDetRec *hit);
extern s32 BtlColl_TryAbsorb(s32 objId, EftDetRec *hit);
extern s32 BtlColl_TryGuard(s32 objId, EftDetRec *hit);
extern s32 BtlColl_Hit(s32 objId, EftDetRec *hit);
extern void BtlColl_PlayContactSound(EftDetRec *hit);


extern s32 EftStruggle_IsActive(void);
extern void EftStruggle_Start(EftDetVec *pos, EftDetRec *a, EftDetRec *b);


extern void ColBox_SetCenterHalf(EftDetBox *box, EftDetVec *center, EftDetVec *extent);
extern void ColBox_GetCenter(EftDetBox *box, EftDetVec *center);
extern void ColBox_GetHalf(EftDetBox *box, EftDetVec *extent);
extern void ColMesh_GetPolyVerts(void *mesh, EftDetPoly *poly, EftDetVec *v0, EftDetVec *v1, EftDetVec *v2);
extern EftDetPoly *ColMesh_GetPoly(void *mesh, s32 poly);
extern s32 ColBox_Overlaps(EftDetBox *a, EftDetBox *b);
extern s32 ColObb_Overlaps(void *vol, void *partVol);



extern s32 ColSweep_TestTri(EftDetStageCtx *sweep, EftDetTri *tri, EftDetVec *hit, f32 *dist);



extern s32 ColSphere_ContactObb(EftDetSphere *sphere, void *partVol, EftDetVec *out0, EftDetVec *out1, f32 *t);
extern s32 ColSphere_TestSphere(EftDetSphere *sphere, void *box);
extern s32 ColSphere_SweepSphere(EftDetSphere *a, void *b, EftDetVec *moveA, EftDetVec *moveB, f32 *t);
extern s32 ColSphere_SeparateSphere(EftDetSphere *a, EftDetSphere *b, EftDetVec *posA, EftDetVec *posB, EftDetVec *nrm);
extern void ColBounds_OfCapsule(EftDetBox *box, void *capsule);
extern void ColCapsule_Set(EftDetCapsule *cap, void *from, void *to, f32 radius);
extern void ColSweep_FromCapsule(EftDetStageCtx *sweep, EftDetCapsule *cap);
extern void ColSphere_Set(EftDetSphere *sphere, void *center, f32 radius);


extern s32 BtlStage_FindZoneNear(s32 zone, void *pos);
extern void *BtlStage_GetZone(s32 zone);
extern s32 BtlStage_DestroyObj(s32 objId, s32 idx, EftDetVec *hitPos);
extern s32 BtlStage_DamageObj(s32 idx, s32 damage);
extern void StgCol_SetModeAll(void);
extern void StgCol_SetModeObjects(void);
extern s32 StgCol_QueryZone(EftDetResult *result, void *zone, EftDetBox *box, void *ctx, void *callback);
extern s32 StgCol_FirstBit(u64 mask);
extern void StgCol_FighterBreakObj(EftDetObj *obj, s32 idx, EftDetVec *hitPos);

extern EftVram * __ptr32 __uptr gEftVram;
extern EftVolleyAimStep * __ptr32 __uptr gEftVolleyAimScripts[];
extern void * __ptr32 __uptr gStgColMesh;
extern EftDetResult gStgGroundResult;
extern EftDetVec D_002EC2C0;
extern EftDetVec D_002EC2E0;
extern const f32 D_002FEAF8[];
extern const f32 D_002FEAFC[];





void EftTexSet_Load8(EftTexSet8 *set, void *pack) {
    EftTexPack * __ptr32 __uptr hdr;
    s32 count;
    s32 i;

    memset(set, 0, sizeof(EftTexSet8));
    Res_RelocateOffsets(&hdr, pack, pack);
    count = hdr->count;
    set->count = count;
    EftTexSet_CheckCount(count, 8);
    for (i = 0; i < set->count; i++) {
        set->tex[i].image = &hdr->images[i];
        set->tex[i].tex0 = hdr->images[i].tex0;
    }
}


void EftTexSet_Load16(EftTexSet16 *set, void *pack) {
    EftTexPack * __ptr32 __uptr hdr;
    s32 count;
    s32 i;

    memset(set, 0, sizeof(EftTexSet16));
    Res_RelocateOffsets(&hdr, pack, pack);
    count = hdr->count;
    set->count = count;
    EftTexSet_CheckCount(count, 16);
    for (i = 0; i < set->count; i++) {
        set->tex[i].image = &hdr->images[i];
        set->tex[i].tex0 = hdr->images[i].tex0;
    }
}


void EftTexSet_Load34(EftTexSet34 *set, void *pack) {
    EftTexPack * __ptr32 __uptr hdr;
    s32 count;
    s32 i;

    memset(set, 0, sizeof(EftTexSet34));
    Res_RelocateOffsets(&hdr, pack, pack);
    count = hdr->count;
    set->count = count;
    EftTexSet_CheckCount(count, 34);
    for (i = 0; i < set->count; i++) {
        set->tex[i].image = &hdr->images[i];
        set->tex[i].tex0 = hdr->images[i].tex0;
    }
}


s32 EftVram_GetUsed(void) {
    if (gEftVram == 0) {
        return 0;
    }
    return gEftVram->next - 0x2B00;
}


s32 EftVram_GetCapacity(void) {
    return 0x14FF;
}




void EftVram_Upload(EftVramTex *tex, s32 imageBlock, s32 clutBlock) {
    u32 pkt[12] = {
        0x10000002, 0x00000000, 0x00000000, 0x50000002, 0x00008001, 0x10000000,
        0x0000000E, 0x00000000, 0x00000000, 0x00000000, 0x00000050, 0x00000000,
    };
    EftVramImage * __ptr32 __uptr img = tex->img;







    if (img == 0) {
        return;
    }

    if (imageBlock >= 0 && img->imageSize != 0) {
        pkt[8] = (((s64)(imageBlock) << 32) | ((u64)(img->imageWidth) << 48));
        pkt[9] = (((s64)(imageBlock) << 32) | ((u64)(img->imageWidth) << 48)) >> 32;
        Dma_AddData(pkt, sizeof(pkt));
        Dma_AddRef(img->image, img->imageSize);
    }
    if (clutBlock >= 0 && img->clutSize != 0) {
        pkt[8] = (((s64)(clutBlock) << 32) | ((u64)(img->clutWidth) << 48));
        pkt[9] = (((s64)(clutBlock) << 32) | ((u64)(img->clutWidth) << 48)) >> 32;
        Dma_AddData(pkt, sizeof(pkt));
        Dma_AddRef(img->clut, img->clutSize);
    }
}


f32 EftVolleyAim_Lerp(f32 a, f32 b, f32 t) {
    return a + (b - a) * t;
}


f32 EftVolleyAim_GetFighterDistSq(void) {
    EftDetVec a;
    EftDetVec b;
    EftDetVec d;

    BtlCharApi_GetBasePos(0, &a);
    BtlCharApi_GetBasePos(1, &b);
    Vec4_Sub(&d, &a, &b);
    return Vec3_Dot(&d, &d);
}


void EftVolleyAim_GetToOpponent(s32 objId, EftDetVec *out) {
    EftDetVec a;
    EftDetVec b;

    ({ __auto_type __r2l1 = (&a); __auto_type __r2l2 = (BtlCharApi_GetOpponentObjId(objId)); BtlCharApi_GetBasePos(__r2l2, __r2l1); });
    BtlCharApi_GetBasePos(objId, &b);
    Vec4_Sub(out, &a, &b);
}


s32 EftVolleyAim_GetNodeSide(s32 node) {
    s32 side = 0;

    switch (node) {
    case 0x12:
    case 0x13:
    case 0x14:
    case 0x15:
    case 0x16:
    case 0x17:
    case 0x18:
    case 0x19:
    case 0x1A:
    case 0x1B:
    case 0x1C:
    case 0x1D:
    case 0x1E:
    case 0x1F:
    case 0x36:
        side = 0;
        break;
    case 0x20:
    case 0x21:
    case 0x22:
    case 0x23:
    case 0x24:
    case 0x25:
    case 0x26:
    case 0x27:
    case 0x28:
    case 0x29:
    case 0x2A:
    case 0x2B:
    case 0x2C:
    case 0x2D:
        side = 1;
        break;
    }
    return side;
}


void EftVolleyAim_InitShot(s32 objId, EftVolleyAimShot *shot, s32 kind, s32 side, s32 index, s32 count, f32 speed,
                           f32 maxTurn) {
    s32 script = ({ __auto_type __r2l3 = (count); __auto_type __r2l4 = (index); __auto_type __r2l5 = (side); __auto_type __r2l6 = (BtlCharApi_IsLockedOn(objId)); __auto_type __r2l7 = (kind); __auto_type __r2l8 = (&shot->dir); __auto_type __r2l9 = (objId); EftVolleyAim_Spread(__r2l9, __r2l8, __r2l7, __r2l6, __r2l5, __r2l4, __r2l3); });

    shot->speed = speed;
    shot->maxTurn = maxTurn;
    shot->script = script;
}



s32 EftVolleyAim_Spread(s32 objId, EftDetVec *dir, s32 kind, s32 lockedOn, s32 side, s32 index, s32 count) {
    EftDetMtx m;
    f32 jitV = 0x8efa34p-29f;
    f32 jitH = jitV;
    s32 script = -1;
    f32 distSq = EftVolleyAim_GetFighterDistSq();
    f32 sprH = 0xdf66f1p-26f;
    f32 sprV = 0xb2b8c1p-26f;
    f32 yaw;
    f32 pitch;
    f32 a;
    f32 t;
    s32 half;

    if (kind == 9) {
        return -1;
    }
    if (kind == 7) {
        sprH = 0xdf66f1p-27f;
        jitH = 0x8efa34p-30f;
    } else if (kind == 8) {
        sprH = 0xdf66f1p-27f;
        jitH = 0x8efa34p-30f;
    } else if (kind == 10) {
        sprH = 0x8efa33p-31f;
        jitH = 0xb702d1p-35f;
        sprV = 0x8efa33p-30f;
        jitV = 0xe4c385p-34f;
    } else if (kind == 12) {
        jitH = 0xe4c385p-34f;
        sprH = 0xb2b8c0p-30f;
        sprV = 0x8efa33p-30f;
        jitV = 0xe4c385p-34f;
    } else if (index == 0) {
        sprH = 0xb2b8c0p-29f;
        sprV = 0x8efa33p-29f;
    } else if (distSq < 0xf42400p-6f) {
        if (0x9c4000p-10f < distSq) {
            t = EftVolleyAim_Lerp(0x800000p-24f, 0x800000p-23f, (distSq - 0x9c4000p-10f) / 0xea6000p-6f);
        } else {
            t = 0x800000p-24f;
        }
        sprH *= t;
        sprV *= t;
    }
    switch (kind) {
    case 0:
        yaw = BtlScene_RandRangeF(-sprH - jitH, sprH + jitH);
        pitch = BtlScene_RandRangeF(-sprV - jitV, sprV + jitV);
        break;
    case 1:
        yaw = sprH * 0x800000p-22f / (f32)count * (f32)index - sprH + BtlScene_RandRangeF(-jitH, jitH);
        pitch = BtlScene_RandRangeF((-sprV - jitV) * 0x800000p-24f, (sprV + jitV) * 0x800000p-24f);
        break;
    case 2:
        if (index >= 4) {
            t = Port_powf(0x800000p-24f, (f32)(index / 4));
            sprH *= t;
            sprV *= t;
        }
        yaw = sprH + BtlScene_RandRangeF(-jitH, jitH);
        if (index % 2 != side) {
            yaw = -yaw;
        }
        pitch = BtlScene_RandRangeF(-sprV - jitV, sprV + jitV);
        break;
    case 3:
        a = BtlScene_RandRangeF((-0xc90fdap-22f), 0xc90fdap-22f);
        yaw = sprH * Mathf_SinFast(a) + BtlScene_RandRangeF(-jitH, jitH);
        pitch = sprV * Mathf_CosFast(a) + BtlScene_RandRangeF(-jitV, jitV);
        break;
    case 4:
        a = 0xc90fdap-21f / (f32)(count + 2);
        half = index / 2;
        if (index % 2 == side) {
            a = a * (f32)(half + 1) + (-0xc90fdap-23f);
        } else {
            a = EftMath_WrapAngle((-0xc90fdap-23f) - a * (f32)(half + 1));
        }
        yaw = sprH * Mathf_CosFast(a) + BtlScene_RandRangeF(-jitH, jitH);
        pitch = sprV * Mathf_SinFast(a) + BtlScene_RandRangeF(-jitV, jitV);
        break;
    case 5:
        a = 0xc90fdap-22f / (f32)(count - 1);
        half = index / 2;
        if (index % 2 == side) {
            a = a * (f32)half;
        } else {
            a = 0xc90fdap-22f - a * (f32)half;
        }
        yaw = sprH * Mathf_CosFast(a) + BtlScene_RandRangeF(-jitH, jitH);
        pitch = sprV * Mathf_SinFast(a) + BtlScene_RandRangeF(-jitV, jitV);
        break;
    case 6:
        a = 0xc90fdap-22f / (f32)(count - 1);
        if (index % 2 == side) {
            a = a * (f32)(index / 2);
        } else {
            a = 0xc90fdap-22f - a * (f32)(index / 2);
        }
        if ((index / 2) % 2 == 1) {
            sprH *= 0x800000p-24f;
            sprV *= 0x800000p-24f;
        }
        yaw = sprH * Mathf_CosFast(a) + BtlScene_RandRangeF(-jitH, jitH);
        pitch = sprV * Mathf_SinFast(a) + BtlScene_RandRangeF(-jitV, jitV);
        break;
    case 7:
        pitch = 0xc90fdap-23f;
        script = 0;
        yaw = BtlScene_RandRangeF(-sprH - jitH, sprH + jitH);
        dir->y = 0x0p0f;
        break;
    case 8:
        pitch = 0xc90fdap-24f;
        script = 1;
        yaw = BtlScene_RandRangeF(-sprH - jitH, sprH + jitH);
        dir->y = 0x0p0f;
        break;
    case 10:
        yaw = sprH + jitH;
        pitch = BtlScene_RandRangeF(-sprV - jitV, sprV + jitV);
        if (index & 1) {
            yaw = -yaw;
        }
        break;
    case 11:
        yaw = sprH - sprH * 0x800000p-22f / (f32)count * (f32)index + BtlScene_RandRangeF(-jitH, jitH);
        pitch = BtlScene_RandRangeF((-sprV - jitV) * 0x800000p-24f, (sprV + jitV) * 0x800000p-24f);
        break;
    case 12:
        if (index == 0) {
            yaw = 0x0p0f;
        } else if (index & 1) {
            yaw = (f32)(index / 2) * sprH + sprH + BtlScene_RandRangeF(0x0p0f, jitH);
        } else {
            yaw = -((f32)(index / 2) * sprH + sprH + BtlScene_RandRangeF(0x0p0f, jitH));
        }
        pitch = BtlScene_RandRangeF(-sprV - jitV, sprV + jitV);
        break;
    default:
        yaw = 0x0p0f;
        pitch = yaw;
        break;
    }
    if (!(kind == 7 || kind == 8)) {
        if (BtlCharApi_GetAltitude(objId) < 0xf00000p-19f) {
            if (pitch < 0x0p0f) {
                pitch *= 0xccccccp-25f;
            }
        }
    }
    {
        EftDetVec fwd = { { 0x0p0f, 0x0p0f, 0x800000p-23f, 0x800000p-23f } };

        f32 rx;
        f32 ry;

        Vec3_Clamp(dir, dir, (-0x800000p-23f), 0x800000p-23f);
        rx = Mathf_Asin(-dir->y);
        ry = Port_atan2f(dir->x, dir->z);
        rx = EftMath_WrapAngle(rx + pitch);
        ry = EftMath_WrapAngle(ry + yaw);
        Mtx_StoreIdentity(&m);
        Mtx_RotateX(&m, &m, rx);
        Mtx_RotateY(&m, &m, ry);
        Mtx_MulVec4(dir, &m, &fwd);
    }
    return script;
}



void EftVolleyAim_Steer(EftVolleyAimShot *shot, s32 objId, EftDetVec *offset, s32 frontOnly) {
    EftDetVec target;
    EftDetVec move;
    EftDetVec d;
    EftDetVec axis;
    EftDetVec step;
    s32 opp = BtlCharApi_GetOpponentObjId(objId);
    f32 t;
    f32 dot;
    f32 c;


    {extern void Port_StoryShotSteer(int, float *, float *);Port_StoryShotSteer(objId, (float * __ptr32 __uptr )&shot->pos, (float * __ptr32 __uptr )&shot->dir);}

    if (opp < 0) {
        return;
    }
    BtlCharApi_GetNodePos(opp, 0x11, &target);
    if (offset != 0) {
        Vec3_Add(&target, &target, offset);
    }
    Vec4_Sub(&d, &target, &shot->pos);
    t = Port_sqrtf(Vec3_Dot(&d, &d)) / shot->speed;
    if (0xf00000p-20f < t) {
        t = 0xf00000p-20f;
    }
    BtlCharApi_GetFrameMove(opp, &move);
    Vec4_Scale(&move, &move, t * 0x800000p-24f);
    Vec4_Add(&target, &target, &move);
    Vec4_Sub(&d, &target, &shot->pos);
    Vec3_Normalize(&d, &d);
    Vec3_Normalize(&shot->dir, &shot->dir);
    dot = Vec3_Dot(&d, &shot->dir);
    if (frontOnly == 0 || (frontOnly == 1 && 0x0p0f < dot)) {
        if (dot < 0x0p0f) {
            c = 0x0p0f;
        } else if (0x800000p-23f < dot) {
            c = 0x800000p-23f;
        } else {
            c = dot;
        }
        t = Mathf_Acos(c);
        if (shot->maxTurn < t) {
            t = shot->maxTurn;
        }
        Vec3_Cross(&axis, &shot->dir, &d);
        Vec3_Normalize(&axis, &axis);
        Vec3_RotateAxis(&shot->dir, &shot->dir, &axis, t);
        Vec3_Normalize(&shot->dir, &shot->dir);
    }
    Vec4_Scale(&step, &shot->dir, shot->speed);
    Vec4_Add(&shot->pos, &shot->pos, &step);
    shot->pos.w = 0x800000p-23f;
}



void EftVolleyAim_Update(s32 objId, EftVolleyAimShot *shot, EftDetVec *offset, s32 exact, f32 time, f32 speed,
                         f32 maxTurn) {
    EftDetVec tmp;
    EftVolleyAimStep * __ptr32 __uptr p = 0;
    s32 frontOnly = 0;
    f32 lenSq;
    f32 scale;
    f32 r;
    f32 t;
    f32 a;
    f32 b;

    if ((u32)shot->script < 2) {
        p = gEftVolleyAimScripts[shot->script];
    }
    if (p != 0) {
        for (; p->op != 0; p++) {
            if ((f32)p->t0 <= time && time <= (f32)p->t1) {
                switch (p->op) {
                case 1:
                    a = maxTurn * (f32)p->v0 * 0xccccccp-27f;
                    b = maxTurn * (f32)p->v1 * 0xccccccp-27f;
                    t = 0x800000p-23f;
                    if (time != (f32)p->t0) {
                        t = (time - (f32)p->t0) / (f32)(p->t1 - p->t0);
                    }
                    shot->maxTurn = EftVolleyAim_Lerp(a, b, t);
                    break;
                case 2:
                    a = speed * (f32)p->v0 * 0xccccccp-27f;
                    b = speed * (f32)p->v1 * 0xccccccp-27f;
                    t = 0x800000p-23f;
                    if (time != (f32)p->t0) {
                        t = (time - (f32)p->t0) / (f32)(p->t1 - p->t0);
                    }
                    shot->speed = EftVolleyAim_Lerp(a, b, t);
                    break;
                case 3:
                    if (BtlScene_RandRange(0, p->v1) == 0 || exact) {
                        Vec4_Set(offset, 0x0p0f, 0x0p0f, 0x0p0f, 0x800000p-23f);
                        r = (f32)p->v0 * 0xa3d70ap-28f;
                    } else if (BtlScene_RandRange(0, p->v1 >> 1) == 0) {
                        Vec4_Set(offset, 0x0p0f, 0x0p0f, 0x0p0f, 0x800000p-23f);
                        r = (f32)p->v0 * 0xccccccp-25f;
                    } else {
                        EftVolleyAim_GetToOpponent(objId, offset);
                        lenSq = Vec3_LengthSq(offset);
                        scale = (lenSq < (f32)(p->v0 * p->v0) ? Port_sqrtf(lenSq) : (f32)p->v0) * (-0x800000p-24f);
                        Vec3_Normalize(offset, offset);
                        Vec3_Scale(offset, offset, scale);
                        r = (f32)p->v0;
                    }
                    offset->x += BtlScene_RandRangeF(-r, r);
                    offset->y = 0x0p0f;
                    offset->z += BtlScene_RandRangeF(-r, r);
                    break;
                case 4:
                    EftVolleyAim_GetToOpponent(objId, offset);
                    offset->y = 0x0p0f;
                    Vec3_Normalize(offset, offset);
                    Vec3_Scale(offset, offset, (-0xfa0000p-14f));
                    break;
                case 5:
                    EftVolleyAim_GetToOpponent(objId, offset);
                    offset->y = 0x0p0f;
                    Vec3_Normalize(offset, offset);
                    Vec3_Scale(offset, offset, (-0xfa0000p-14f));
                    Vec3_Normalize(&tmp, &shot->pos);
                    tmp.y = 0x0p0f;
                    Vec4_Scale(&tmp, &tmp, (-0xc80000p-15f));
                    Vec4_Add(offset, offset, &tmp);
                    offset->y -= 0xfa0000p-14f;
                    break;
                case 6:
                    if (p->v0 != 0) {
                        frontOnly = 1;
                    }
                    break;
                }
            }
        }
    }
    EftVolleyAim_Steer(shot, objId, offset, frontOnly);
}


s32 BtlBodyHit_TestVolumes(EftDetObjWork *work, EftDetPart * __ptr32 __uptr *body) {
    EftDetVec out0;
    EftDetVec out1;
    f32 t;
    EftDetPart * __ptr32 __uptr part;
    s32 i;

    for (i = 0; i < work->atkSphereCount; i++) {
        part = *body;
        do {
            if (ColSphere_ContactObb(&work->atkSphere[i], part->vol, &out0, &out1, &t)) { __builtin_memcpy(center17,&work->atkSphere[i].pos,12);
                return 1;
            }
        } while (!((part++)->flags & 1));
    }
    for (i = 0; i < work->atkVolCount; i++) {
        part = *body;
        do {
            if (ColObb_Overlaps(work->atkVol[i], part->vol)) { __builtin_memcpy(center17,work->atkVol[i],12);
                return 1;
            }
        } while (!((part++)->flags & 1));
    }
    return 0;
}
# 705 "/src/src/battle/eft_det_a.c"
unsigned int gPortBodyTouch[32];



static int giantLowGrab(EftDetObj *atk,EftDetObj *def){
 extern float Port_GiantScale(const void*);
 extern int BtlChar_GetCount(void),BtlAct_GetCurrent(void*);
 extern void *BtlChar_Get(int),*BtlChar_GetObj(void*);
 EftDetObjWork *w=atk->work;
 float scale;int i,act=-1;
 if(!w->atkVolCount&&(!w->atkSphereCount||w->atkBounds.max[0]<def->box.min[0]||w->atkBounds.min[0]>def->box.max[0]||w->atkBounds.max[2]<def->box.min[2]||w->atkBounds.min[2]>def->box.max[2]))return 0;
 scale=Port_GiantScale(atk);
 if(scale<=1||Port_GiantScale(def)>1)return 0;
 for(i=0;i<BtlChar_GetCount();i++){
  void *c=BtlChar_Get(i);
  if(c&&BtlChar_GetObj(c)==atk){act=BtlAct_GetCurrent(c);break;}
 }
 if(act<180||act>182)return 0;
 for(i=0;i<w->atkSphereCount;i++){
  EftDetSphere s=w->atkSphere[i];EftDetVec x,y;float depth;EftDetPart *part=def->parts;
  ((float*)&s.pos)[1]+=s.radius*(1-1/scale);
  do{if(ColSphere_ContactObb(&s,part->vol,&x,&y,&depth))return 1;}while(!((part++)->flags&1));
 }
 if(w->atkVolCount){
  extern void BtlCharApi_GetPos(int,EftDetVec*);
  EftDetVec root;BtlCharApi_GetPos(atk->id,&root);
  for(i=0;i<w->atkVolCount;i++){
   float *center=(float*)w->atkVol[i],*p=(float*)&root;
   EftDetSphere s={0};float *v=(float*)&s.pos;
   float k=1-(1-1/scale)/3;
   EftDetVec x,y;float depth;EftDetPart *part=def->parts;
   v[0]=p[0]+k*(center[0]-p[0]);v[2]=p[2]+k*(center[2]-p[2]);
   v[1]=p[1]+(center[1]-p[1])/scale;v[3]=1;
   s.radius=10*scale;
   do{if(ColSphere_ContactObb(&s,part->vol,&x,&y,&depth))return 1;}while(!((part++)->flags&1));
  }
 }
 return 0;
}
s32 BtlBodyHit_Test(EftDetObj *atk, EftDetObj *def) {
    EftDetObjWork * __ptr32 __uptr work;
    EftDetObjWork * __ptr32 __uptr defWork;
    EftDetPart * __ptr32 __uptr * __ptr32 __uptr body;

    if (atk->unkCAD < 0) {
        return 0;
    }
    work = atk->work;
    defWork = def->work;
    if (work == 0) {
        return 0;
    }
    if (defWork == 0) {
        return 0;
    }
    body = &def->parts;
    if (body == 0) {
        return 0;
    }
    int contact17=ColBox_Overlaps(&work->atkBounds,&def->box)&&BtlBodyHit_TestVolumes(work,body);
    if(Port_BodyObjectValid(atk->id)&&Port_BodyObjectValid(def->id)){
        valid17[atk->id][def->id]=contact17;
        if(contact17)__builtin_memcpy(touch17[atk->id][def->id],center17,12);
    }
    if(!contact17&&!giantLowGrab(atk,def))return 0;
    if (Port_BodyObjectValid(atk->id) && Port_BodyObjectValid(def->id)) {
        gPortBodyTouch[atk->id] |= Port_BodyObjectBit(def->id);
    }
    work->hitFlags |= 1u << ((def->id & 3) + 0x18);
    if ((u32)atk->id < 4) {
        defWork->hitFlags |= 1u << (atk->id + 0x1C);
    }




    return 1;
}


void BtlBodyHit_Update(void) {
    EftDetObj * __ptr32 __uptr a;

    a = BtlObj_Get(BattleSide_GetObjId(0));
    ({ __auto_type __r2l10 = (BtlObj_Get(BattleSide_GetObjId(1))); __auto_type __r2l11 = (a); BtlBodyHit_Test(__r2l11, __r2l10); });
    a = BtlObj_Get(BattleSide_GetObjId(1));
    ({ __auto_type __r2l12 = (BtlObj_Get(BattleSide_GetObjId(0))); __auto_type __r2l13 = (a); BtlBodyHit_Test(__r2l13, __r2l12); });

    {




        extern s32 Port_FighterObjId(s32 i);
        extern s32 BtlChar_GetCount(void);
        s32 n, k;

        for (n = 2; n < BtlChar_GetCount(); n++) {
            s32 extra = Port_FighterObjId(n);

            for (k = 0; k < n && extra >= 0; k++) {
                a = BtlObj_Get(Port_FighterObjId(k));
                ({ __auto_type __r2l14 = (BtlObj_Get(extra)); __auto_type __r2l15 = (a); BtlBodyHit_Test(__r2l15, __r2l14); });
                a = BtlObj_Get(extra);
                ({ __auto_type __r2l16 = (BtlObj_Get(Port_FighterObjId(k))); __auto_type __r2l17 = (a); BtlBodyHit_Test(__r2l17, __r2l16); });
            }
        }
    }

}


s32 EftDet_PrepareSpheres(EftDetShape *shape) {
    EftDetCapsule cap;
    EftDetSphere * __ptr32 __uptr a = shape->a;
    EftDetSphere * __ptr32 __uptr b = shape->b;

    ColCapsule_Set(&cap, b, a, a->radius);
    ColBounds_OfCapsule(&shape->bounds, &cap);
    Vec3_Sub(&shape->delta, &a->pos, &b->pos);
    Vec3_Normalize(&shape->dir, &shape->delta);
    shape->zone = BtlStage_FindZoneNear(shape->zone, a);
    return 1;
}


s32 EftDet_PrepareCapsule(EftDetShape *shape) {
    EftDetCapsule * __ptr32 __uptr a = shape->a;
    EftDetVec * __ptr32 __uptr end = &a->end;

    ColBounds_OfCapsule(&shape->bounds, a);
    Vec3_Sub(&shape->delta, end, &a->start);
    Vec3_Normalize(&shape->dir, &shape->delta);
    shape->zone = BtlStage_FindZoneNear(shape->zone, end);
    return 1;
}


s32 EftDet_PrepareNone(EftDetShape *shape) {
    return 1;
}


void EftDet_PrepareAll(void) {
    s32 (* __ptr32 __uptr prepare[7])(EftDetShape *) = {
        EftDet_PrepareSpheres, EftDet_PrepareCapsule, EftDet_PrepareNone, EftDet_PrepareNone,
        EftDet_PrepareNone, EftDet_PrepareNone, EftDet_PrepareNone,
    };
    EftDetList * __ptr32 __uptr list;
    s32 i;

    list = EftHit_GetList();
    for (i = 0; i < list->count; i++) {
        list->rec[i].shape.hitFlags = 0;
        list->rec[i].shape.stageDist = D_002FEAF8[0];
        list->rec[i].shape.dist = D_002FEAF8[0];
        ((__typeof__(*(prepare[list->rec[i].shape.type])) *)(prepare[list->rec[i].shape.type]))(&list->rec[i].shape);
    }
}


void EftDet_Update(void) {
    if (Battle_GetWork()->flags & 0x100) {
        return;
    }
    EftDet_PrepareAll();
    EftDet_ClashPass();
    EftDet_StagePass();
    EftDet_FighterPass();
}



s32 EftDet_SpheresVsFighter(EftDetObj *obj, EftDetShape *shape) {
    f32 t;
    EftDetPart * __ptr32 __uptr * __ptr32 __uptr body = &obj->parts;
    s32 hits = 0;
    f32 best = 0x800000p-23f;
    EftDetSphere * __ptr32 __uptr b = shape->b;
    EftDetPart * __ptr32 __uptr part;

    if (!ColBox_Overlaps(&shape->bounds, &obj->hitBox)) {
        return 0;
    }
    for (part = *body;; part++) {
        if (ColSphere_SweepSphere(b, part->box, &shape->delta, &D_002EC2C0, &t)) {
            if (t <= 0x8637bdp-43f || 0x800000p-23f <= t) {
                if (ColSphere_TestSphere(b, part->box)) {
                    Vec4_Copy(&shape->hitPos, &b->pos);
                    Vec4_Copy(&shape->contact, &b->pos);
                    hits++;
                    break;
                }
            } else if (t < best) {
                hits++;
                shape->hitPos.x = b->pos.x + t * shape->delta.x;
                shape->hitPos.y = b->pos.y + t * shape->delta.y;
                shape->hitPos.z = b->pos.z + t * shape->delta.z;
                shape->hitPos.w = 0x800000p-23f;
                shape->contact.x = shape->hitPos.x + b->radius * shape->dir.x;
                shape->contact.y = shape->hitPos.y + b->radius * shape->dir.y;
                shape->contact.z = shape->hitPos.z + b->radius * shape->dir.z;
                best = t;
            }
        }
        if (part->flags & 1) {
            break;
        }
    }
    if (hits != 0) {
        shape->dist = Vec3_Dist(b, &shape->hitPos);
        return 1;
    }
    return 0;
}


s32 EftDet_CapsuleVsFighter(EftDetObj *obj, EftDetShape *shape) {
    EftDetSphere sphere;
    f32 t;
    EftDetPart * __ptr32 __uptr * __ptr32 __uptr body = &obj->parts;
    s32 hits = 0;
    f32 best = 0x800000p-23f;
    EftDetCapsule * __ptr32 __uptr a = shape->a;
    EftDetPart * __ptr32 __uptr part;

    if (!ColBox_Overlaps(&shape->bounds, &obj->hitBox)) {
        return 0;
    }
    ColSphere_Set(&sphere, a, a->radius);
    for (part = *body;; part++) {
        if (ColSphere_SweepSphere(&sphere, part->box, &shape->delta, &D_002EC2C0, &t)) {
            if (t <= 0x8637bdp-43f || 0x800000p-23f <= t) {
                if (ColSphere_TestSphere(&sphere, part->box)) {
                    hits++;
                    Vec4_Copy(&shape->hitPos, &sphere.pos);
                    Vec4_Copy(&shape->contact, &sphere.pos);
                    break;
                }
            } else if (t < best) {
                hits++;
                shape->hitPos.x = sphere.pos.x + t * shape->delta.x;
                shape->hitPos.y = sphere.pos.y + t * shape->delta.y;
                shape->hitPos.z = sphere.pos.z + t * shape->delta.z;
                shape->hitPos.w = 0x800000p-23f;
                shape->contact.x = shape->hitPos.x + sphere.radius * shape->dir.x;
                shape->contact.y = shape->hitPos.y + sphere.radius * shape->dir.y;
                shape->contact.z = shape->hitPos.z + sphere.radius * shape->dir.z;
                shape->contact.w = 0x800000p-23f;
                best = t;
            }
        }
        if (part->flags & 1) {
            break;
        }
    }
    if (hits != 0) {
        shape->dist = Vec3_Dist(a, &shape->hitPos);
        return 1;
    }
    return 0;
}


s32 EftDet_NoneVsFighter(EftDetObj *obj, EftDetShape *shape) {
    return 0;
}


void EftDet_HitFighter(EftDetRec *rec, s32 target, s32 idx) {
    if (BtlColl_TryGuard(target, rec)) {
        if (EftHit_RearmImpact(rec)) {
            (EftHit_SetTaskFlag(idx, 2, rec->shape.contact), 0);
        }
    } else if (BtlColl_Hit(target, rec)) {
        if (EftHit_RearmImpact(rec)) {
            (EftHit_SetTaskFlag(idx, 1, rec->shape.contact), 0);
        }
    }
}






s32 EftDet_HitFighterMulti(EftDetRec *rec, s32 target, s32 idx) {
    s32 interval;
    s32 maxHits;
    s32 frames;
    s32 hits;

    EftHit_IncCountA(rec);
    interval = EftHit_GetDefUnkB(rec);
    maxHits = EftHit_GetMaxHits(rec);
    frames = EftHit_GetCountA(rec);
    hits = EftHit_GetHitCount(rec);
    if (maxHits < hits) {
        return (EftHit_SetTaskFlag(idx, 1, rec->shape.contact), 0);
    }
    if (hits > 0 && frames < interval) {
        if (!EftHit_HasDefFlag20(rec)) {
            (EftHit_SetTaskFlag(idx, 0x8000, rec->shape.contact), 0);
        }
    } else if (BtlColl_TryGuard(target, rec)) {
        EftHit_IncHitCount(rec);
        EftHit_SetCountA(rec, 0);
        if (!EftHit_HasDefFlag20(rec)) {
            (EftHit_SetTaskFlag(idx, 0x8000, rec->shape.contact), 0);
        }
        if (EftHit_RearmImpact(rec)) {
            (EftHit_SetTaskFlag(idx, 2, rec->shape.contact), 0);
        }
    } else if (BtlColl_Hit(target, rec)) {
        EftHit_IncHitCount(rec);
        EftHit_SetCountA(rec, 0);
        if (!EftHit_HasDefFlag20(rec)) {
            (EftHit_SetTaskFlag(idx, 0x8000, rec->shape.contact), 0);
        }
        if (EftHit_RearmImpact(rec)) {
            (EftHit_SetTaskFlag(idx, 1, rec->shape.contact), 0);
        }
    }
}
# 1011 "/src/src/battle/eft_det_a.c"
static struct {
    void * __ptr32 __uptr task;
    u32 hit;
    u32 at[16];
    u32 last;
} sPortShotMemo[32];
static u32 sPortShotPass, sPortShotNext;

static s32 Port_ShotMemo(void *task) {
    s32 m;

    for (m = 0; m < 32; m++) {
        if (sPortShotMemo[m].task == task) {
            if (sPortShotPass - sPortShotMemo[m].last > 30) {
                sPortShotMemo[m].hit = 0;
            }
            sPortShotMemo[m].last = sPortShotPass;
            return m;
        }
    }
    m = (s32)(sPortShotNext++ % 32);
    memset(&sPortShotMemo[m], 0, sizeof(sPortShotMemo[m]));
    sPortShotMemo[m].task = task;
    sPortShotMemo[m].last = sPortShotPass;
    return m;
}

static int Port_ShotExtraVictims(EftDetRec *rec, s32 primary, s32 (*test)(EftDetObj *, EftDetShape *),int index) {
    extern s32 Port_FighterObjId(s32 i);
    extern s32 Port_IsEnemy(s32 a, s32 b);
    extern s32 BtlChar_GetCount(void);
    extern void Port_TargetHit(s32 attacker, s32 victim);
    s32 owner = rec->objId, k, m = Port_ShotMemo(rec->task);
    s32 multi = EftHit_IsMultiHit(rec);
    s32 interval = EftHit_GetDefUnkB(rec) > 0 ? EftHit_GetDefUnkB(rec) : 8;

    for (k = 0; k < BtlChar_GetCount() && k < 16; k++) {
        s32 obj = Port_FighterObjId(k);

        if (obj == primary || !Port_IsEnemy(owner, k) || !({ __auto_type __r2l18 = (&rec->shape); __auto_type __r2l19 = (BtlObj_Get(obj)); ((__typeof__(*(test)) *)(test))(__r2l19, __r2l18); })) {
            continue;
        }
        if ((rec->shape.hitFlags & 1) && rec->shape.dist >= rec->shape.stageDist) {
            continue;
        }
        if ((sPortShotMemo[m].hit & (1u << k)) && (!multi || sPortShotPass - sPortShotMemo[m].at[k] < (u32)interval)) {
            continue;
        }
        sPortShotMemo[m].hit |= 1u << k;
        sPortShotMemo[m].at[k] = sPortShotPass;
        {
            extern void Port_BeamLog(int owner, int victim, int primary);
            Port_BeamLog(owner, obj, primary);
        }
        Port_TargetHit(owner, obj);
        if (BtlColl_TryDodge(obj, rec)) {
            continue;
        }
        {extern int Port_BigBeamTry(void*,int,void*,const void*);
         int redirected=Port_BigBeamTry(rec->task,obj,rec,&rec->shape.contact);
         if(redirected){(EftHit_SetTaskFlag(index, redirected==1?0x40:0x80, rec->shape.contact), 0);return 1;}}
        if (!BtlColl_TryGuard(obj, rec)) {
            BtlColl_Hit(obj, rec);
        }
    }
    return 0;
}


void EftDet_FighterPass(void) {
    s32 (* __ptr32 __uptr test[7])(EftDetObj *, EftDetShape *) = {
        EftDet_SpheresVsFighter, EftDet_CapsuleVsFighter, EftDet_NoneVsFighter, EftDet_NoneVsFighter,
        EftDet_NoneVsFighter, EftDet_NoneVsFighter, EftDet_NoneVsFighter,
    };
    EftDetList * __ptr32 __uptr list;
    EftDetRec * __ptr32 __uptr rec;
    s32 i;

    list = EftHit_GetList();

    sPortShotPass++;

    for (i = 0; i < list->count; i++) {
        rec = &list->rec[i];

        {
            extern void Port_StoryShotReport(s32 owner, f32 x, f32 y, f32 z);
            Port_StoryShotReport(rec->objId, (rec->shape.bounds.min[0] + rec->shape.bounds.max[0]) * 0x800000p-24f,
                                 (rec->shape.bounds.min[1] + rec->shape.bounds.max[1]) * 0x800000p-24f,
                                 (rec->shape.bounds.min[2] + rec->shape.bounds.max[2]) * 0x800000p-24f);
            {extern int Port_StorySpiritBallPass(int);
             if(Port_StorySpiritBallPass(rec->objId))continue;}
        }

        {
 extern int DF31assist(int);extern void DF31report(int,float,float,float);
 int enemy=DF31assist(rec->objId);
 if(enemy>=0){
 EftDetShape sub=rec->shape;
 DF31report(0,sub.bounds.min[0],sub.bounds.min[1],sub.bounds.min[2]);
 if((unsigned)sub.type<2 && test[sub.type](BtlObj_Get(enemy),&sub)&&(!(sub.hitFlags&1)||sub.dist<sub.stageDist)){
  DF31report(1,sub.contact.x,sub.contact.y,sub.contact.z);
  rec->shape=sub;EftHit_SetTaskFlag(i,9,sub.contact);continue;
 }
 }
 }
 if (EftHit_CanHit(rec, 1)) {
            s32 target = list->rec[i].objId ^ 1;
            s32 ok;
            EftDetObj * __ptr32 __uptr obj;

            if (target == 0) {
                obj = BtlObj_Get(BattleSide_GetObjId(0));
            } else {
                obj = BtlObj_Get(BattleSide_GetObjId(1));
            }

            {




                extern s32 Port_FighterObjId(s32 i);
                extern s32 gPortTarget[];
                extern s32 Port_IsEnemy(s32 a, s32 b);
                extern s32 BtlChar_GetCount(void);
                if (Port_FighterObjId(2) >= 0 && (u32)list->rec[i].objId < (u32)BtlChar_GetCount()) {



                    s32 owner = list->rec[i].objId;
                    s32 who = gPortTarget[owner];
                    s32 k;

                    target = Port_FighterObjId(who);
                    obj = BtlObj_Get(target);
                    if (!((__typeof__(*(test[list->rec[i].shape.type])) *)(test[list->rec[i].shape.type]))(obj, &rec->shape)) {
                        for (k = 0; k < BtlChar_GetCount(); k++) {
                            if (k != who && Port_IsEnemy(owner, k) &&
                                ({ __auto_type __r2l20 = (&rec->shape); __auto_type __r2l21 = (BtlObj_Get(Port_FighterObjId(k))); ((__typeof__(*(test[list->rec[i].shape.type])) *)(test[list->rec[i].shape.type]))(__r2l21, __r2l20); })) {
                                target = Port_FighterObjId(k);
                                obj = BtlObj_Get(target);
                                break;
                            }
                        }
                    }


                    if (list->rec[i].type == 1) {
                        if(Port_ShotExtraVictims(rec, target, test[list->rec[i].shape.type],i))continue;
                    }
                }
            }

            /* Project the current sweep on a copy. Never mark the real shot hit. */
            if(rec->type==1 && rec->src && (unsigned)rec->shape.type<2 && obj){
                extern int UiForecast17(int,void*);
                {extern void UiRadius17(int,void*,float*,float*);
                 UiRadius17(target,rec,rec->shape.bounds.min,rec->shape.bounds.max);}
                if(UiForecast17(target,rec)){
                    EftDetShape probe=rec->shape;
                    float *v=(float*)&probe.delta;
                    float len=v[0]*v[0]+v[1]*v[1]+v[2]*v[2];
                    if(len>.01f){
                        extern float Port_sqrtf(float);
                        float extra=Port_sqrtf(len)*4;
                        if(extra>105)extra=105;
                        float f=extra/Port_sqrtf(len);
                        for(int j=0;j<3;j++){
                            float e=v[j]*f;
                            if(e<0)probe.bounds.min[j]+=e;else probe.bounds.max[j]+=e;
                            v[j]+=e;
                        }
                        if(test[probe.type](obj,&probe)&&(!(probe.hitFlags&1)||probe.dist<probe.stageDist)){
                            extern void UiAhead17(int,void*,float,float);
                            UiAhead17(target,rec,v[0],v[2]);
                        }
                    }
                }
            }
            if (((__typeof__(*(test[list->rec[i].shape.type])) *)(test[list->rec[i].shape.type]))(obj, &rec->shape)) {
                ok = 0;
                if (!(list->rec[i].shape.hitFlags & 1) ||
                    list->rec[i].shape.dist < list->rec[i].shape.stageDist) {
                    ok = 1;
                }
                if (ok) {
                    list->rec[i].shape.hitFlags |= 2;
                    EftHit_MarkLastHit(rec);

                    {
                        extern void Port_TargetHit(s32 attacker, s32 victim);
                        extern s32 Port_FighterObjId(s32 i);
                        if (Port_FighterObjId(2) >= 0) {
                            Port_TargetHit(list->rec[i].objId, target);
                        }
                    }

                    if (BtlColl_TryDodge(target, rec)) {
                        continue;
                    }

                    {extern int Port_BigBeamTry(void*,int,void*,const void*);
                     int redirected=Port_BigBeamTry(rec->task,target,rec,&rec->shape.contact);
                     if(redirected){(EftHit_SetTaskFlag(i, redirected==1?0x40:0x80, rec->shape.contact), 0);continue;}}

                    if (BtlColl_TryDeflect(target, rec)) {
                        (EftHit_SetTaskFlag(i, 0x40, rec->shape.contact), 0);
                    } else if (BtlColl_TryReflect(target, rec)) {
                        (EftHit_SetTaskFlag(i, 0x80, rec->shape.contact), 0);
                    } else if (BtlColl_TryAbsorb(target, rec)) {
                        (EftHit_SetTaskFlag(i, 0x20, rec->shape.contact), 0);
                    } else if (EftHit_IsMultiHit(rec)) {
                        EftDet_HitFighterMulti(rec, target, i);
                    } else {
                        EftDet_HitFighter(rec, target, i);
                    }
                }
            }
        }
    }
}


s32 EftDet_SpheresVsSpheres(EftDetShape *a, EftDetShape *b) {
    EftDetVec nrm;
    f32 t;
    EftDetSphere * __ptr32 __uptr sa = a->b;
    EftDetSphere * __ptr32 __uptr sb = b->b;

    if (!ColBox_Overlaps(&a->bounds, &b->bounds)) {
        return 0;
    }
    if (ColSphere_SweepSphere(sa, sb, &a->delta, &b->delta, &t)) {
        if (t <= 0x8637bdp-43f || 0x800000p-23f <= t) {
            if (ColSphere_SeparateSphere(sa, sb, &a->hitPos, &b->hitPos, &nrm)) {
                a->contact.x = a->hitPos.x + nrm.x * sa->radius;
                a->contact.y = a->hitPos.y + nrm.y * sa->radius;
                a->contact.z = a->hitPos.z + nrm.z * sa->radius;
                a->contact.w = 0x800000p-23f;
                Vec4_Copy(&b->contact, &a->contact);
                return 1;
            }
        } else {
            a->hitPos.x = sa->pos.x + t * a->delta.x;
            a->hitPos.y = sa->pos.y + t * a->delta.y;
            a->hitPos.z = sa->pos.z + t * a->delta.z;
            a->hitPos.w = 0x800000p-23f;
            a->contact.x = a->hitPos.x + sa->radius * a->dir.x;
            a->contact.y = a->hitPos.y + sa->radius * a->dir.y;
            a->contact.z = a->hitPos.z + sa->radius * a->dir.z;
            a->contact.w = 0x800000p-23f;
            b->hitPos.x = sb->pos.x + t * b->delta.x;
            b->hitPos.y = sb->pos.y + t * b->delta.y;
            b->hitPos.z = sb->pos.z + t * b->delta.z;
            b->hitPos.w = 0x800000p-23f;
            b->contact.x = b->hitPos.x + sb->radius * b->dir.x;
            b->contact.y = b->hitPos.y + sb->radius * b->dir.y;
            b->contact.z = b->hitPos.z + sb->radius * b->dir.z;
            b->contact.w = 0x800000p-23f;
            return 1;
        }
    }
    return 0;
}


s32 EftDet_CapsuleVsCapsule(EftDetShape *a, EftDetShape *b) {
    EftDetSphere sa;
    EftDetSphere sb;
    EftDetVec nrm;
    f32 t;
    EftDetCapsule * __ptr32 __uptr ca = a->a;
    EftDetCapsule * __ptr32 __uptr cb = b->a;

    ColSphere_Set(&sa, ca, ca->radius);
    ColSphere_Set(&sb, cb, cb->radius);
    if (!ColBox_Overlaps(&a->bounds, &b->bounds)) {
        return 0;
    }
    if (ColSphere_SweepSphere(&sa, &sb, &a->delta, &b->delta, &t)) {
        if (t <= 0x8637bdp-43f || 0x800000p-23f <= t) {
            if (ColSphere_SeparateSphere(&sa, &sb, &a->hitPos, &b->hitPos, &nrm)) {
                a->contact.x = a->hitPos.x + nrm.x * sa.radius;
                a->contact.y = a->hitPos.y + nrm.y * sa.radius;
                a->contact.z = a->hitPos.z + nrm.z * sa.radius;
                a->contact.w = 0x800000p-23f;
                Vec4_Copy(&b->contact, &a->contact);
                return 1;
            }
        } else {
            a->hitPos.x = sa.pos.x + t * a->delta.x;
            a->hitPos.y = sa.pos.y + t * a->delta.y;
            a->hitPos.z = sa.pos.z + t * a->delta.z;
            a->hitPos.w = 0x800000p-23f;
            a->contact.x = a->hitPos.x + sa.radius * a->dir.x;
            a->contact.y = a->hitPos.y + sa.radius * a->dir.y;
            a->contact.z = a->hitPos.z + sa.radius * a->dir.z;
            a->contact.w = 0x800000p-23f;
            b->hitPos.x = sb.pos.x + t * b->delta.x;
            b->hitPos.y = sb.pos.y + t * b->delta.y;
            b->hitPos.z = sb.pos.z + t * b->delta.z;
            b->hitPos.w = 0x800000p-23f;
            b->contact.x = b->hitPos.x + sb.radius * b->dir.x;
            b->contact.y = b->hitPos.y + sb.radius * b->dir.y;
            b->contact.z = b->hitPos.z + sb.radius * b->dir.z;
            b->contact.w = 0x800000p-23f;
            return 1;
        }
    }
    return 0;
}


s32 EftDet_CapsuleVsSpheres(EftDetShape *a, EftDetShape *b) {
    EftDetSphere sa;
    EftDetVec nrm;
    f32 t;
    EftDetCapsule * __ptr32 __uptr ca = a->a;
    EftDetSphere * __ptr32 __uptr sb = b->b;

    ColSphere_Set(&sa, ca, ca->radius);
    if (!ColBox_Overlaps(&a->bounds, &b->bounds)) {
        return 0;
    }
    if (ColSphere_SweepSphere(&sa, sb, &a->delta, &b->delta, &t)) {
        if (t <= 0x8637bdp-43f || 0x800000p-23f <= t) {
            if (ColSphere_SeparateSphere(&sa, sb, &a->hitPos, &b->hitPos, &nrm)) {
                a->contact.x = a->hitPos.x + nrm.x * sa.radius;
                a->contact.y = a->hitPos.y + nrm.y * sa.radius;
                a->contact.z = a->hitPos.z + nrm.z * sa.radius;
                a->contact.w = 0x800000p-23f;
                Vec4_Copy(&b->contact, &a->contact);
                return 1;
            }
        } else {
            a->hitPos.x = sa.pos.x + t * a->delta.x;
            a->hitPos.y = sa.pos.y + t * a->delta.y;
            a->hitPos.z = sa.pos.z + t * a->delta.z;
            a->hitPos.w = 0x800000p-23f;
            a->contact.x = a->hitPos.x + sa.radius * a->dir.x;
            a->contact.y = a->hitPos.y + sa.radius * a->dir.y;
            a->contact.z = a->hitPos.z + sa.radius * a->dir.z;
            a->contact.w = 0x800000p-23f;
            b->hitPos.x = sb->pos.x + t * b->delta.x;
            b->hitPos.y = sb->pos.y + t * b->delta.y;
            b->hitPos.z = sb->pos.z + t * b->delta.z;
            b->hitPos.w = 0x800000p-23f;
            b->contact.x = b->hitPos.x + sb->radius * b->dir.x;
            b->contact.y = b->hitPos.y + sb->radius * b->dir.y;
            b->contact.z = b->hitPos.z + sb->radius * b->dir.z;
            b->contact.w = 0x800000p-23f;
            return 1;
        }
    }
    return 0;
}
# 1339 "/src/src/battle/eft_det_a.c"
void EftDet_ClashPass(void) {extern int DFTest37(int,int,int,int);
    EftDetList * __ptr32 __uptr list;
    s32 i;
    s32 j;

    list = EftHit_GetList();
    for(i=0;i<list->count;i++)DFTest37(list->rec[i].objId,list->count,list->rec[i].type,(int)list->rec[i].pos.z);for (i = 0; i < list->count - 1; i++) {
        extern int DFTest37(int,int,int,int);if (DFTest37(list->rec[i].objId,list->count,list->rec[i].type,(int)list->rec[i].pos.z)||EftHit_CanHit(&list->rec[i], 2)) {
            for (j = i; j < list->count; j++) {
                s32 hit = 0;
                s32 result;

                if (list->rec[i].objId != list->rec[j].objId) {
                    if (DFTest37(list->rec[j].objId,list->count,list->rec[j].type,(int)list->rec[j].pos.z)||EftHit_CanHit(&list->rec[j], 2)) {

                        {



                            extern s32 Port_IsEnemy(s32 a, s32 b);
                            extern s32 BtlChar_GetCount(void);
                            if (BtlChar_GetCount() > 2 && (u32)list->rec[i].objId < (u32)BtlChar_GetCount() &&
                                (u32)list->rec[j].objId < (u32)BtlChar_GetCount() &&
                                !Port_IsEnemy(list->rec[i].objId, list->rec[j].objId)) {
                                continue;
                            }
                        }

                        if (list->rec[i].shape.type == 0 && list->rec[j].shape.type == 0) {
                            if (EftDet_SpheresVsSpheres(&list->rec[i].shape, &list->rec[j].shape)) {
                                hit = 1;
                            }
                        } else if (list->rec[i].shape.type == 1 && list->rec[j].shape.type == 1) {
                            if (EftDet_CapsuleVsCapsule(&list->rec[i].shape, &list->rec[j].shape)) {
                                hit = 1;
                            }
                        } else if ((list->rec[i].shape.type == 1 && list->rec[j].shape.type == 0) ||
                                   (list->rec[i].shape.type == 0 && list->rec[j].shape.type == 1)) {
                            if (list->rec[i].shape.type == 1) {
                                if (EftDet_CapsuleVsSpheres(&list->rec[i].shape, &list->rec[j].shape)) {
                                    hit = 1;
                                }
                            } else if (EftDet_CapsuleVsSpheres(&list->rec[j].shape, &list->rec[i].shape)) {
                                hit = 1;
                            }
                        }
                        result = EftHit_Clash(&list->rec[i], &list->rec[j]);
 extern int DFMeet37(int,int);
 if(DFMeet37(list->rec[i].objId,list->rec[j].objId)){
   __auto_type v=&list->rec[i].shape.hitPos;
   if(!hit){v->x=v->z=0;v->y=list->rec[i].shape.bounds.min[1]+10;v->w=1;list->rec[j].shape.hitPos=*v;}
   hit=1;result=4;
 }

                        if (hit) {
                            list->rec[i].shape.hitFlags |= 4;
                            if (result & 1) {
                                (EftHit_SetTaskFlag(i, 8, list->rec[i].shape.hitPos), 0);
                            }
                            if (result & 2) {
                                (EftHit_SetTaskFlag(j, 8, list->rec[j].shape.hitPos), 0);
                            }
                            if (result & 4) {
                                if (BtlCharApi_IsSightBlocked(list->rec[i].objId)) {
                                    (EftHit_SetTaskFlag(i, 8, list->rec[i].shape.hitPos), 0);
                                    (EftHit_SetTaskFlag(j, 8, list->rec[j].shape.hitPos), 0);
                                } else if (BtlSeq_GetState() >= 4) {
                                    (EftHit_SetTaskFlag(i, 8, list->rec[i].shape.hitPos), 0);
                                    (EftHit_SetTaskFlag(j, 8, list->rec[j].shape.hitPos), 0);
                                } else {





                                    extern s32 Port_ClashPair(s32 a, s32 b);
                                    extern s32 BtlChar_GetCount(void);
                                    if (BtlChar_GetCount() > 2) {
                                        if (Port_ClashPair(list->rec[i].objId, list->rec[j].objId)) {
                                            BtlCharApi_SetHeldFlagAA(list->rec[i].objId);
                                            BtlCharApi_SetHeldFlagAA(list->rec[j].objId);
                                            if (!EftStruggle_IsActive()) {
                                                (EftHit_SetTaskFlag(i, 0x100, list->rec[i].shape.hitPos), 0);
                                                (EftHit_SetTaskFlag(j, 0x100, list->rec[j].shape.hitPos), 0);
                                                EftStruggle_Start(&list->rec[i].shape.hitPos, &list->rec[i], &list->rec[j]);
                                            }
                                        }
                                    } else {

                                    BtlCharApi_SetHeldFlagAA(0);
                                    BtlCharApi_SetHeldFlagAA(1);
                                    if (!EftStruggle_IsActive()) {
                                        (EftHit_SetTaskFlag(i, 0x100, list->rec[i].shape.hitPos), 0);
                                        (EftHit_SetTaskFlag(j, 0x100, list->rec[j].shape.hitPos), 0);
                                        EftStruggle_Start(&list->rec[i].shape.hitPos, &list->rec[i], &list->rec[j]);
                                    }

                                    }

                                }
                            }
                        }
                    }
                }
            }
        }
    }
}



s32 EftDet_StageCb(EftDetNode *node, EftDetStageCtx *ctx) {
    EftDetTri tri;
    EftDetVec hit;
    f32 dist;
    EftDetPoly * __ptr32 __uptr poly;

    memset(&hit, 0, sizeof(hit));
    hit.w = 0x800000p-23f;
    poly = ColMesh_GetPoly(gStgColMesh, node->poly);
    if (poly->flags & 0x8000000) {
        return 0;
    }
    ColMesh_GetPolyVerts(gStgColMesh, poly, &tri.v[0], &tri.v[1], &tri.v[2]);
    Vec4_Copy(&tri.nrm, &poly->nrm);
    if (ColSweep_TestTri(ctx, &tri, &hit, &dist)) {
        if (dist < ctx->best) {
            ctx->best = dist;
            ctx->hit = 1;
            Vec4_Copy(&ctx->shape->hitPos, &hit);
            ctx->shape->tri = tri;
            if (ctx->best < 0xa3d70ap-30f) {
                Vec4_Copy(&ctx->shape->contact, &hit);
            } else {
                ctx->shape->contact.x = hit.x - tri.nrm.x * ctx->radius;
                ctx->shape->contact.y = hit.y - tri.nrm.y * ctx->radius;
                ctx->shape->contact.z = hit.z - tri.nrm.z * ctx->radius;
                ctx->shape->contact.w = 0x800000p-23f;
            }
            return 1;
        }
        return 0;
    }
    return 0;
}
# 1485 "/src/src/battle/eft_det_a.c"
s32 EftDet_TestStage(EftDetShape *shape, s32 isBlast, s32 objectsOnly) {
    EftDetStageCtx ctx;
    EftDetResult result;
    EftDetBox box;
    EftDetCapsule cap;
    void * __ptr32 __uptr zone;
    s32 idx;

    if (shape->zone < 0) {
        return 0;
    }
    memset(&ctx, 0, sizeof(ctx));
    ctx.shape = shape;
    switch (shape->type) {
    case 0:
        ColCapsule_Set(&cap, shape->b, shape->a, ((EftDetSphere * __ptr32 __uptr )shape->a)->radius);
        if (!objectsOnly) {
            cap.radius *= shape->scale;
        }
        if (cap.radius < 0xa3d70ap-27f) {
            cap.radius = 0xa3d70ap-27f;
        }
        ColSweep_FromCapsule(&ctx, &cap);
        ColBounds_OfCapsule(&box, &cap);
        if (ctx.length > cap.radius) {
            ctx.best = ctx.length + 0x83126ep-33f;
        } else {
            ctx.best = cap.radius + 0x83126ep-33f;
        }
        break;
    case 1:
        ColCapsule_Set(&cap, &((EftDetCapsule * __ptr32 __uptr )shape->b)->end, &((EftDetCapsule * __ptr32 __uptr )shape->a)->end,
                      ((EftDetCapsule * __ptr32 __uptr )shape->a)->radius);
        cap.radius *= shape->scale;
        if (cap.radius < 0xa3d70ap-27f) {
            cap.radius = 0xa3d70ap-27f;
        }
        ColSweep_FromCapsule(&ctx, &cap);
        ColBounds_OfCapsule(&box, &cap);
        ctx.best = ctx.length + 0x83126ep-33f;
        break;
    case 2:
        break;
    }
    zone = BtlStage_GetZone(shape->zone);
    StgCol_SetModeAll();
    if (objectsOnly) {
        StgCol_SetModeObjects();
    }
    if (!StgCol_QueryZone(&result, zone, &box, &ctx, EftDet_StageCb)) {
        return 0;
    }
    if (result.obj != 0) {
        idx = StgCol_FirstBit(result.objMask);
        if (idx >= 0) {
            if (BtlStage_DamageObj(idx, isBlast == 1 ? 1 : 999999)) {
                BtlStage_DestroyObj(-1, idx, &ctx.unk50);
                return 0;
            }
        }
    }
    shape->hitFlags |= 1;
    switch (shape->type) {
    case 0:
        shape->stageDist = Vec3_Dist(shape->b, &shape->hitPos);
        break;
    case 1:
        shape->stageDist = Vec3_Dist(shape->a, &shape->hitPos);
        break;
    case 2:
        break;
    }
    return 1;
}




void EftDet_StagePass(void) {
    EftDetList * __ptr32 __uptr list;
    EftDetRec * __ptr32 __uptr rec;
    s32 i;

    list = EftHit_GetList();
    for (i = 0; i < list->count; i++) {
        rec = &list->rec[i];

        {extern int Port_StoryTechniqueDonor(int);
         if(Port_StoryTechniqueDonor(rec->objId)>=0)continue;}

        if (EftHit_CanHit(rec, 0)) {
            s32 objectsOnly = 0;

            if (rec->src != 0) {
                EftDetDef * __ptr32 __uptr def = rec->src->def;

                if (def->cls == 0) {
                    if (def->kind == 4) {
                        objectsOnly = 1;
                    }
                } else {
                    objectsOnly = def->kind == 9;
                }
            }
            if (EftDet_TestStage(&rec->shape, rec->type == 0, objectsOnly)) {

                {extern void Port_TerrainTechniqueContact(void*,void*,int);
                 Port_TerrainTechniqueContact(rec,&rec->shape.contact,1);}

                if (EftHit_IsStoppedByHit(rec)) {
                    (EftHit_SetTaskFlag(i, 4, list->rec[i].shape.contact), 0);
                    EftHit_NotifyBlastTask(i, &rec->shape.tri);
                    BtlColl_PlayContactSound(rec);
                    if (rec->type == 1) {
                        BtlCharApi_ShakeCamsNear(&rec->pos, 0xc80000p-17f, 0xbb8000p-13f, 0xc00000p-22f, 0x800000p-24f);
                        BtlCharApi_RumbleNear(&rec->pos, 0xc80000p-17f, 0xfa0000p-14f, 0x800000p-23f, 0x999999p-25f);
                    }
                }
            }
        }
    }
}


void StgGround_ExtendBoxDown(EftDetBox *box) {
    EftDetVec center;
    EftDetVec extent;

    ColBox_GetCenter(box, &center);
    ColBox_GetHalf(box, &extent);
    extent.y = (extent.y * 0x800000p-22f + 0xfa0000p-11f) * 0x800000p-24f;
    center.y = box->min[1] + extent.y;
    ColBox_SetCenterHalf(box, &center, &extent);
}



s32 StgGround_TestTri(StgGroundOut *out, EftDetTri *tri, s32 flags, f32 minY) {
    s32 result = 0;
    s32 inside = 0;
    f32 x0 = tri->v[0].x;
    f32 z0 = tri->v[0].z;
    f32 px = out->x;
    f32 pz = out->z;
    f32 x2 = tri->v[2].x;
    f32 z2 = tri->v[2].z;
    f32 y = (tri->nrm.w - tri->nrm.x * px - tri->nrm.z * pz) / tri->nrm.y;
    f32 x1 = tri->v[1].x;
    f32 z1 = tri->v[1].z;

    f32 c;

    c = (x2 - x0) * (pz - z0) - (z2 - z0) * (px - x0);
    if (c <= 0x83126ep-33f) {
        c = (x1 - x2) * (pz - z2) - (z1 - z2) * (px - x2);
        if (c <= 0x83126ep-33f) {
            c = (x0 - x1) * (pz - z1) - (z0 - z1) * (px - x1);
            if (c <= 0x83126ep-33f) {
                inside = 1;
            }
        }
    }
    if (minY < y && y < out->y && inside) {
        out->y = y;
        out->flags = flags;
        Vec4_Copy(&out->nrm, &tri->nrm);
        result = 1;
    }
    return result;
}


s32 StgGround_Cb(EftDetNode *node, StgGroundCtx *ctx) {
    EftDetTri tri;
    EftDetPoly * __ptr32 __uptr poly = ColMesh_GetPoly(gStgColMesh, node->poly);

    if (poly->flags & 0x8000000) {
        return 0;
    }
    if (!(Vec3_Dot(&D_002EC2E0, &poly->nrm) < 0x0p0f)) {
        return 0;
    }
    ColMesh_GetPolyVerts(gStgColMesh, poly, &tri.v[0], &tri.v[1], &tri.v[2]);
    Vec4_Copy(&tri.nrm, &poly->nrm);
    return StgGround_TestTri(ctx->out, &tri, poly->flags, ctx->minY) != 0;
}






void StgGround_Probe(s32 zone, EftDetBox *box, StgGroundOut *out, f32 minY) {
    StgGroundCtx ctx;
    EftDetBox b;
    EftDetVec center;
    void * __ptr32 __uptr z;

    if (out != 0) {
        out->y = D_002FEAFC[0];
    }
    ColBox_GetCenter(box, &center);
    b = *box;
    StgGround_ExtendBoxDown(&b);
    *(u64 * __ptr32 __uptr )&ctx = 0;
    ctx.out = out;
    ctx.minY = minY;
    z = BtlStage_GetZone(BtlStage_FindZoneNear(zone, &center));
    StgCol_SetModeAll();
    StgCol_QueryZone(&gStgGroundResult, z, &b, &ctx, StgGround_Cb);
}




void StgGround_UpdateFighter(EftDetObj *obj) {
    EftDetBox box;
    EftDetVec pos;
    EftDetVec extent = { { 0xccccccp-27f, 0x800000p-23f, 0xccccccp-27f, 0x800000p-23f } };
    EftDetVec hitPos = { { 0x800000p-23f, 0x0p0f, 0x800000p-23f, 0x800000p-23f } };
    u8 * __ptr32 __uptr blk = obj->unk950;
    EftDetBodyPos * __ptr32 __uptr body = obj->bodyPos;
    EftDetObjWork * __ptr32 __uptr work = obj->work;

    if (body == 0 || work == 0) {
        return;
    }
    Vec4_Copy(&pos, &obj->pos);
    pos.y = body->y;
    ColBox_SetCenterHalf(&box, &pos, &extent);
    Vec3_Copy(&work->ground, &obj->pos);
    StgGround_Probe(*(s32 * __ptr32 __uptr )(blk + 0xD4), &box, &work->ground, body->y);
    if (gStgGroundResult.obj != 0) {
        if (work->ground.y < BtlObj_GetNode(obj, 0)->mtx[3][1]) {
            ({ __auto_type __r2l22 = (&hitPos); __auto_type __r2l23 = (StgCol_FirstBit(gStgGroundResult.objMask)); __auto_type __r2l24 = (obj); StgCol_FighterBreakObj(__r2l24, __r2l23, __r2l22); });
        }
    }
}


# 1 "port/include/mod_terrain_bridge.h" 1


# 1 "port/include/mod_terrain_dynamic.h" 1
# 17 "port/include/mod_terrain_dynamic.h"
# 1 "/usr/x86_64-w64-mingw32/include/math.h" 1 3
# 11 "/usr/x86_64-w64-mingw32/include/math.h" 3


# 1 "/usr/x86_64-w64-mingw32/include/crtdefs.h" 1 3
# 10 "/usr/x86_64-w64-mingw32/include/crtdefs.h" 3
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
# 11 "/usr/x86_64-w64-mingw32/include/crtdefs.h" 2 3
# 14 "/usr/x86_64-w64-mingw32/include/math.h" 2 3

struct _exception;

#pragma pack(push,8)
# 119 "/usr/x86_64-w64-mingw32/include/math.h" 3
  typedef union __mingw_dbl_type_t {
    double x;
    unsigned long long val;
    __extension__ struct {
      unsigned int low, high;
    } lh;
  } __mingw_dbl_type_t;

  typedef union __mingw_flt_type_t {
    float x;
    unsigned int val;
  } __mingw_flt_type_t;

  typedef union __mingw_ldbl_type_t
  {
    long double x;
    __extension__ struct {
      unsigned int low, high;
      int sign_exponent : 16;
      int res1 : 16;
      int res0 : 32;
    } lh;
  } __mingw_ldbl_type_t;




  extern double * __imp__HUGE;
# 158 "/usr/x86_64-w64-mingw32/include/math.h" 3
  struct _exception {
    int type;
    const char *name;
    double arg1;
    double arg2;
    double retval;
  };

  void __mingw_raise_matherr (int typ, const char *name, double a1, double a2,
         double rslt);
  void __mingw_setusermatherr (int (__cdecl *)(struct _exception *));
  __attribute__ ((__dllimport__)) void __setusermatherr(int (__cdecl *)(struct _exception *));



  double __cdecl sin(double _X);
  double __cdecl cos(double _X);
  double __cdecl tan(double _X);
  double __cdecl sinh(double _X);
  double __cdecl cosh(double _X);
  double __cdecl tanh(double _X);
  double __cdecl asin(double _X);
  double __cdecl acos(double _X);
  double __cdecl atan(double _X);
  double __cdecl atan2(double _Y,double _X);
  double __cdecl exp(double _X);
  double __cdecl log(double _X);
  double __cdecl log10(double _X);
  double __cdecl Port_pow(double _X,double _Y);
  double __cdecl sqrt(double _X);
  double __cdecl ceil(double _X);
  double __cdecl floor(double _X);


  extern float __cdecl Port_fabsf (float x);
  extern long double __cdecl fabsl (long double);
  extern double __cdecl fabs (double _X);
# 233 "/usr/x86_64-w64-mingw32/include/math.h" 3
  double __cdecl ldexp(double _X,int _Y);
  double __cdecl frexp(double _X,int *_Y);
  double __cdecl modf(double _X,double *_Y);
  double __cdecl fmod(double _X,double _Y);

  void __cdecl sincos (double __x, double *p_sin, double *p_cos);
  void __cdecl sincosl (long double __x, long double *p_sin, long double *p_cos);
  void __cdecl sincosf (float __x, float *p_sin, float *p_cos);



  int __cdecl abs(int _X);
  long __cdecl labs(long _X);



  double __cdecl atof(const char *_String);
  double __cdecl _atof_l(const char *_String,_locale_t _Locale);
# 260 "/usr/x86_64-w64-mingw32/include/math.h" 3
  struct _complex {
    double x;
    double y;
  };


  double __cdecl _cabs(struct _complex _ComplexA);
  double __cdecl _hypot(double _X,double _Y);
  __attribute__ ((__dllimport__)) double __cdecl _j0(double _X);
  __attribute__ ((__dllimport__)) double __cdecl _j1(double _X);
  __attribute__ ((__dllimport__)) double __cdecl _jn(int _X,double _Y);
  __attribute__ ((__dllimport__)) double __cdecl _y0(double _X);
  __attribute__ ((__dllimport__)) double __cdecl _y1(double _X);
  __attribute__ ((__dllimport__)) double __cdecl _yn(int _X,double _Y);


  __attribute__ ((__dllimport__)) int __cdecl _matherr (struct _exception *);
# 287 "/usr/x86_64-w64-mingw32/include/math.h" 3
  __attribute__ ((__dllimport__)) double __cdecl _chgsign (double _X);
  __attribute__ ((__dllimport__)) double __cdecl _copysign (double _Number,double _Sign);
  __attribute__ ((__dllimport__)) double __cdecl _logb (double);
  __attribute__ ((__dllimport__)) double __cdecl _nextafter (double, double);
  __attribute__ ((__dllimport__)) double __cdecl _scalb (double, long);
  __attribute__ ((__dllimport__)) int __cdecl _finite (double);
  __attribute__ ((__dllimport__)) int __cdecl _fpclass (double);
  __attribute__ ((__dllimport__)) int __cdecl _isnan (double);






__attribute__ ((__dllimport__)) double __cdecl j0 (double) ;
__attribute__ ((__dllimport__)) double __cdecl j1 (double) ;
__attribute__ ((__dllimport__)) double __cdecl jn (int, double) ;
__attribute__ ((__dllimport__)) double __cdecl y0 (double) ;
__attribute__ ((__dllimport__)) double __cdecl y1 (double) ;
__attribute__ ((__dllimport__)) double __cdecl yn (int, double) ;

__attribute__ ((__dllimport__)) double __cdecl chgsign (double);
# 317 "/usr/x86_64-w64-mingw32/include/math.h" 3
  __attribute__ ((__dllimport__)) int __cdecl finite (double);
  __attribute__ ((__dllimport__)) int __cdecl fpclass (double);
# 362 "/usr/x86_64-w64-mingw32/include/math.h" 3
typedef float float_t;
typedef double double_t;
# 397 "/usr/x86_64-w64-mingw32/include/math.h" 3
  extern int __cdecl __fpclassifyl (long double);
  extern int __cdecl __fpclassifyf (float);
  extern int __cdecl __fpclassify (double);
# 510 "/usr/x86_64-w64-mingw32/include/math.h" 3
  extern int __cdecl __isnan (double);
  extern int __cdecl __isnanf (float);
  extern int __cdecl __isnanl (long double);
# 597 "/usr/x86_64-w64-mingw32/include/math.h" 3
  extern int __cdecl __signbit (double);
  extern int __cdecl __signbitf (float);
  extern int __cdecl __signbitl (long double);
# 654 "/usr/x86_64-w64-mingw32/include/math.h" 3
  extern float __cdecl Port_sinf(float _X);
  extern long double __cdecl sinl(long double);

  extern float __cdecl Port_cosf(float _X);
  extern long double __cdecl cosl(long double);

  extern float __cdecl Port_tanf(float _X);
  extern long double __cdecl tanl(long double);
  extern float __cdecl Port_asinf(float _X);
  extern long double __cdecl asinl(long double);

  extern float __cdecl Port_acosf (float);
  extern long double __cdecl acosl (long double);

  extern float __cdecl Port_atanf (float);
  extern long double __cdecl atanl (long double);

  extern float __cdecl Port_atan2f (float, float);
  extern long double __cdecl atan2l (long double, long double);


  extern float __cdecl sinhf(float _X);



  extern long double __cdecl sinhl(long double);

  extern float __cdecl coshf(float _X);



  extern long double __cdecl coshl(long double);

  extern float __cdecl tanhf(float _X);



  extern long double __cdecl tanhl(long double);



  extern double __cdecl acosh (double);
  extern float __cdecl acoshf (float);
  extern long double __cdecl acoshl (long double);


  extern double __cdecl asinh (double);
  extern float __cdecl asinhf (float);
  extern long double __cdecl asinhl (long double);


  extern double __cdecl atanh (double);
  extern float __cdecl atanhf (float);
  extern long double __cdecl atanhl (long double);



  extern float __cdecl Port_expf(float _X);



  extern long double __cdecl expl(long double);


  extern double __cdecl exp2(double);
  extern float __cdecl exp2f(float);
  extern long double __cdecl exp2l(long double);



  extern double __cdecl expm1(double);
  extern float __cdecl expm1f(float);
  extern long double __cdecl expm1l(long double);


  extern float frexpf(float _X,int *_Y);



  extern long double __cdecl frexpl(long double,int *);




  extern int __cdecl ilogb (double);
  extern int __cdecl ilogbf (float);
  extern int __cdecl ilogbl (long double);


  extern float __cdecl ldexpf(float _X,int _Y);



  extern long double __cdecl ldexpl (long double, int);


  extern float __cdecl Port_logf (float);
  extern long double __cdecl logl(long double);


  extern float __cdecl log10f (float);
  extern long double __cdecl log10l(long double);


  extern double __cdecl log1p(double);
  extern float __cdecl log1pf(float);
  extern long double __cdecl log1pl(long double);


  extern double __cdecl log2 (double);
  extern float __cdecl log2f (float);
  extern long double __cdecl log2l (long double);


  extern double __cdecl logb (double);
  extern float __cdecl logbf (float);
  extern long double __cdecl logbl (long double);
# 857 "/usr/x86_64-w64-mingw32/include/math.h" 3
  extern float __cdecl modff (float, float*);
  extern long double __cdecl modfl (long double, long double*);


  extern double __cdecl scalbn (double, int);
  extern float __cdecl scalbnf (float, int);
  extern long double __cdecl scalbnl (long double, int);

  extern double __cdecl scalbln (double, long);
  extern float __cdecl scalblnf (float, long);
  extern long double __cdecl scalblnl (long double, long);



  extern double __cdecl cbrt (double);
  extern float __cdecl cbrtf (float);
  extern long double __cdecl cbrtl (long double);


  extern double __cdecl hypot (double, double) ;
  extern float __cdecl hypotf (float x, float y);



  extern long double __cdecl hypotl (long double, long double);


  extern float __cdecl Port_powf(float _X,float _Y);



  extern long double __cdecl powl (long double, long double);


  extern float __cdecl Port_sqrtf (float);
  extern long double sqrtl(long double);


  extern double __cdecl erf (double);
  extern float __cdecl erff (float);
  extern long double __cdecl erfl (long double);


  extern double __cdecl erfc (double);
  extern float __cdecl erfcf (float);
  extern long double __cdecl erfcl (long double);


  extern double __cdecl lgamma (double);
  extern float __cdecl lgammaf (float);
  extern long double __cdecl lgammal (long double);

  extern int signgam;


  extern double __cdecl tgamma (double);
  extern float __cdecl tgammaf (float);
  extern long double __cdecl tgammal (long double);


  extern float __cdecl Port_ceilf (float);
  extern long double __cdecl ceill (long double);


  extern float __cdecl Port_floorf (float);
  extern long double __cdecl floorl (long double);


  extern double __cdecl nearbyint ( double);
  extern float __cdecl nearbyintf (float);
  extern long double __cdecl nearbyintl (long double);



extern double __cdecl rint (double);
extern float __cdecl rintf (float);
extern long double __cdecl rintl (long double);


extern long __cdecl lrint (double);
extern long __cdecl lrintf (float);
extern long __cdecl lrintl (long double);

__extension__ long long __cdecl llrint (double);
__extension__ long long __cdecl llrintf (float);
__extension__ long long __cdecl llrintl (long double);
# 1024 "/usr/x86_64-w64-mingw32/include/math.h" 3
  extern double __cdecl round (double);
  extern float __cdecl roundf (float);
  extern long double __cdecl roundl (long double);


  extern long __cdecl lround (double);
  extern long __cdecl lroundf (float);
  extern long __cdecl lroundl (long double);
  __extension__ long long __cdecl llround (double);
  __extension__ long long __cdecl llroundf (float);
  __extension__ long long __cdecl llroundl (long double);



  extern double __cdecl trunc (double);
  extern float __cdecl truncf (float);
  extern long double __cdecl truncl (long double);


  extern float __cdecl Port_fmodf (float, float);
  extern long double __cdecl fmodl (long double, long double);


  extern double __cdecl remainder (double, double);
  extern float __cdecl remainderf (float, float);
  extern long double __cdecl remainderl (long double, long double);


  extern double __cdecl remquo(double, double, int *);
  extern float __cdecl remquof(float, float, int *);
  extern long double __cdecl remquol(long double, long double, int *);


  extern double __cdecl copysign (double, double);
  extern float __cdecl copysignf (float, float);
  extern long double __cdecl copysignl (long double, long double);
# 1081 "/usr/x86_64-w64-mingw32/include/math.h" 3
  extern double __cdecl nan(const char *tagp);
  extern float __cdecl nanf(const char *tagp);
  extern long double __cdecl nanl(const char *tagp);
# 1092 "/usr/x86_64-w64-mingw32/include/math.h" 3
  extern double __cdecl nextafter (double, double);
  extern float __cdecl nextafterf (float, float);
  extern long double __cdecl nextafterl (long double, long double);


  extern double __cdecl nexttoward (double, long double);
  extern float __cdecl nexttowardf (float, long double);
  extern long double __cdecl nexttowardl (long double, long double);



  extern double __cdecl fdim (double x, double y);
  extern float __cdecl fdimf (float x, float y);
  extern long double __cdecl fdiml (long double x, long double y);







  extern double __cdecl fmax (double, double);
  extern float __cdecl fmaxf (float, float);
  extern long double __cdecl fmaxl (long double, long double);


  extern double __cdecl fmin (double, double);
  extern float __cdecl fminf (float, float);
  extern long double __cdecl fminl (long double, long double);



  extern double __cdecl fma (double, double, double);
  extern float __cdecl fmaf (float, float, float);
  extern long double __cdecl fmal (long double, long double, long double);
# 1175 "/usr/x86_64-w64-mingw32/include/math.h" 3
   __attribute__ ((__dllimport__)) float __cdecl _copysignf (float _Number,float _Sign);
   __attribute__ ((__dllimport__)) float __cdecl _chgsignf (float _X);
   __attribute__ ((__dllimport__)) float __cdecl _logbf(float _X);
   __attribute__ ((__dllimport__)) float __cdecl _nextafterf(float _X,float _Y);
   __attribute__ ((__dllimport__)) int __cdecl _finitef(float _X);
   __attribute__ ((__dllimport__)) int __cdecl _isnanf(float _X);
   __attribute__ ((__dllimport__)) int __cdecl _fpclassf(float _X);



   extern long double __cdecl _chgsignl (long double);
# 1575 "/usr/x86_64-w64-mingw32/include/math.h" 3
#pragma pack(pop)
# 18 "port/include/mod_terrain_dynamic.h" 2








typedef struct {float ax,ay,az,bx,bz,r,depth,sx,sz;int kind,level,fx;} TdScar;
typedef struct {int enabled,count,serial,stage;TdScar scars[64];} TdState;
typedef struct {int kind,owner,fx,pad;float ax,ay,az,bx,bz,r,depth,sx,sz;} TdEvent;
typedef void (*TdEmit)(const float*,void*);

typedef struct {TdEmit cb;void*user;float rgb[3];} TdSoil;

static void td_copy(void*d,const void*s,int n){unsigned char*a=d;const unsigned char*b=s;while(n-->0)*a++=*b++;}
static float td_min(float a,float b){return a<b?a:b;}
static float td_max(float a,float b){return a>b?a:b;}
static float td_clamp(float a,float l,float h){return a<l?l:a>h?h:a;}
static int td_finite(float v){return ((__builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (v), double), __fpclassify(v), __builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (v), float), __fpclassifyf(v), __builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (v), long double), __fpclassifyl(v), (__builtin_trap(),0)))) & 0x0100) == 0)&&Port_fabsf(v)<0xf42400p-4f;}

static float td_dist2(const TdScar*s,float x,float z){
 float dx=s->bx-s->ax,dz=s->bz-s->az,l=dx*dx+dz*dz,t=l>0x83126ep-33f?td_clamp(((x-s->ax)*dx+(z-s->az)*dz)/l,0,1):0;
 x-=s->ax+t*dx;z-=s->az+t*dz;return x*x+z*z;
}
static void td_bounds(const TdScar*s,float*b){
 b[0]=td_min(s->ax,s->bx)-s->r;b[1]=td_min(s->az,s->bz)-s->r;b[2]=td_max(s->ax,s->bx)+s->r;b[3]=td_max(s->az,s->bz)+s->r;
}

static float td_spine_dist(const TdScar*p,const TdScar*q){
 float d=td_dist2(p,q->ax,q->az),e;
 e=td_dist2(p,q->bx,q->bz);if(e<d)d=e;e=td_dist2(q,p->ax,p->az);if(e<d)d=e;e=td_dist2(q,p->bx,p->bz);if(e<d)d=e;
 {float rx=p->bx-p->ax,rz=p->bz-p->az,sx=q->bx-q->ax,sz=q->bz-q->az,den=rx*sz-rz*sx;
  if(Port_fabsf(den)>0xd1b717p-37f){float t=((q->ax-p->ax)*sz-(q->az-p->az)*sx)/den,u=((q->ax-p->ax)*rz-(q->az-p->az)*rx)/den;if(t>=0&&t<=1&&u>=0&&u<=1)d=0;}}
 return Port_sqrtf(d);
}


static int TD_Add(TdState*t,const TdEvent*e){
 TdScar s;int i,small=0,large=0;
 if(!t->enabled||!e||!td_finite(e->ax)||!td_finite(e->ay)||!td_finite(e->az)||!td_finite(e->bx)||!td_finite(e->bz)||!((__builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (e->r), double), __fpclassify(e->r), __builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (e->r), float), __fpclassifyf(e->r), __builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (e->r), long double), __fpclassifyl(e->r), (__builtin_trap(),0)))) & 0x0100) == 0)
    ||!((__builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (e->depth), double), __fpclassify(e->depth), __builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (e->depth), float), __fpclassifyf(e->depth), __builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (e->depth), long double), __fpclassifyl(e->depth), (__builtin_trap(),0)))) & 0x0100) == 0)||e->r<3||e->r>600||e->depth<=0||e->depth>240||!((__builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (e->sx), double), __fpclassify(e->sx), __builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (e->sx), float), __fpclassifyf(e->sx), __builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (e->sx), long double), __fpclassifyl(e->sx), (__builtin_trap(),0)))) & 0x0100) == 0)||!((__builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (e->sz), double), __fpclassify(e->sz), __builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (e->sz), float), __fpclassifyf(e->sz), __builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (e->sz), long double), __fpclassifyl(e->sz), (__builtin_trap(),0)))) & 0x0100) == 0)||Port_fabsf(e->sx)>0xb33333p-24f||Port_fabsf(e->sz)>0xb33333p-24f)return 0;
 s=(TdScar){e->ax,e->ay,e->az,e->bx,e->bz,e->r,e->depth,e->sx,e->sz,e->kind,1,e->fx};
 if(e->kind==0){s.bx=s.ax;s.bz=s.az;}
 for(i=0;i<t->count;i++){
  TdScar*p=&t->scars[i];
  if(p->kind||p->r>60)large++;else small++;
  if(td_spine_dist(p,&s)<p->r+s.r+2&&Port_fabsf(p->ay-s.ay)<140){
   if(!s.kind&&!p->kind&&td_dist2(p,s.ax,s.az)<p->r*p->r*0x999999p-26f&&s.r<=p->r*0x866666p-23f&&p->level<3){
    p->depth=td_min(240,p->depth+s.depth*0xb33333p-25f);p->level++;t->serial++;return 2;
   }
   return 0;
  }
 }
 if(t->count>=64||((s.kind||s.r>60)?large>=32:small>=48))return 0;

 if(s.r>250){int big=0;for(i=0;i<t->count;i++)if(t->scars[i].r>250)big++;if(big>=2)return 0;}
 t->scars[t->count++]=s;t->serial++;return 1;
}

static float td_profile(const TdScar*s,float x,float z,float*shade,float*cover){
 float q=Port_sqrtf(td_dist2(s,x,z))/s->r,k=0xa99999p-21f/s->r,ph=s->ax*0xbd70a3p-25f+s->az*0x9c28f5p-24f,n,f,lip,scorch=0,p;
 if(shade)*shade=1;
 if(cover)*cover=0;
 if(q>=1)return 0;
 n=0x800000p-24f*Port_sinf(x*k+ph)+0x800000p-24f*Port_sinf(z*k*0xa7ae14p-23f+0xd99999p-23f*ph);
 q*=0x8f5c28p-23f+0xccccccp-27f*n;
 if(q>=1)return 0;
 if(cover)*cover=td_clamp((1-q)/0xccccccp-27f,0,1);
 if(q>0x999999p-24f)scorch=0xccccccp-26f*Port_sinf(0xc90fdap-22f*(q-0x999999p-24f)/0xccccccp-25f);
 if(q>=0xccccccp-24f){
  lip=(s->fx==6||s->fx==12)?0xa3d70ap-27f:0x8f5c28p-26f;f=-lip*Port_sinf(0xc90fdap-22f*(q-0xccccccp-24f)/0xccccccp-26f);
  if(shade)*shade=1-scorch;
  return s->depth*f;
 }
 q/=0xccccccp-24f;
 if(s->kind){float u=td_clamp((q-0x999999p-25f)/0xb33333p-24f,0,1);p=1-u*u*(3-2*u);}
 else if(s->fx==6||s->fx==12)p=Port_powf(1-q*q,0x999999p-24f);
 else p=1-q*q;
 if(shade)*shade=1-scorch-0x8cccccp-24f*p;
 return s->depth*p;
}
static float TD_Depth(const TdScar*s,float x,float z){return td_profile(s,x,z,0,0);}


static float td_weight(const TdScar*s,float x,float y,float z){
 float dy=y-(s->ay+s->sx*(x-s->ax)+s->sz*(z-s->az)),up=0xb33333p-25f*s->r+3,down=0x999999p-24f*s->r+3;
 if(dy<-up)return td_clamp(1-(-dy-up)/up,0,1);
 if(dy>down)return td_clamp(1-(dy-down)/down,0,1);
 return 1;
}
static void td_lerp(float*d,const float*a,const float*b,float t){int i;for(i=0;i<12;i++)d[i]=a[i]+(b[i]-a[i])*t;}

static int td_clip(float out[20][12],float in[20][12],int n,float ux,float uz,float cut,int keep){
 int i,m=0;
 for(i=0;i<n;i++){
  float*a=in[i],*b=in[(i+1)%n],da=(a[0]*ux+a[2]*uz-cut)*keep,db=(b[0]*ux+b[2]*uz-cut)*keep;int ia=da>=(-0xa7c5acp-40f),ib=db>=(-0xa7c5acp-40f);
  if(ia&&m<20)td_copy(out[m++],a,12*4);
  if(ia!=ib&&m<20)td_lerp(out[m++],a,b,td_clamp(da/(da-db),0,1));
 }
 return m;
}
static int td_poly_in_box(float p[20][12],int n,const float*box){
 int i;float x0=p[0][0],x1=x0,z0=p[0][2],z1=z0;
 if(!box)return 1;
 for(i=1;i<n;i++){x0=td_min(x0,p[i][0]);x1=td_max(x1,p[i][0]);z0=td_min(z0,p[i][2]);z1=td_max(z1,p[i][2]);}
 return x0<=box[2]&&x1>=box[0]&&z0<=box[3]&&z1>=box[1];
}


static void td_soil_uv(const TdScar*s,float x,float z,float*u,float*v){


 (void)s;*u=x/0xa00000p-18f;*v=z/0xa00000p-18f;
}


static void td_fan(float p[20][12],int n,const TdScar*s,const float*h,const float*shade,const float*cover,const float*box,const TdSoil*soil,TdEmit cb,void*user){
 float tri[3*12];int i,j;
 if(n<3||!td_poly_in_box(p,n,box))return;
 if(s)for(i=0;i<n;i++){
  float w=td_weight(s,p[i][0],p[i][1],p[i][2]),k=1-(1-shade[i])*w;
  p[i][1]+=h[i]*w;
  if(soil){float l=0x9eb851p-24f+0xc28f5cp-25f*k;p[i][4]=soil->rgb[0]*l;p[i][5]=soil->rgb[1]*l;p[i][6]=soil->rgb[2]*l;p[i][7]=128*cover[i]*w;td_soil_uv(s,p[i][0],p[i][2],&p[i][8],&p[i][9]);}
  else{p[i][4]*=k;p[i][5]*=k;p[i][6]*=k;}
 }
 if(s&&soil){for(i=0;i<n;i++)if(p[i][7]>0x800000p-24f)break;if(i==n)return;}
 for(i=1;i+1<n;i++){
  int ids[3]={0,i,i+1};
  float cx=(p[i][1]-p[0][1])*(p[i+1][2]-p[0][2])-(p[i][2]-p[0][2])*(p[i+1][1]-p[0][1]),cy=(p[i][2]-p[0][2])*(p[i+1][0]-p[0][0])-(p[i][0]-p[0][0])*(p[i+1][2]-p[0][2]),
        cz=(p[i][0]-p[0][0])*(p[i+1][1]-p[0][1])-(p[i][1]-p[0][1])*(p[i+1][0]-p[0][0]);
  if(cx*cx+cy*cy+cz*cz<0x8cbcccp-63f)continue;
  for(j=0;j<3;j++)td_copy(tri+j*12,p[ids[j]],12*4);
  if(s&&soil)soil->cb(tri,soil->user);else cb(tri,user);
 }
}



static void td_half(float p[20][12],int n,const TdScar*s,const float*f,const float*c,const float*box,const TdSoil*soil,TdEmit cb,void*user){
 float h[20],sh[20],cv[20];int i;

 for(i=0;i<n;i++){
  float a=td_clamp((p[i][0]*f[0]+p[i][2]*f[1]-f[4])*f[6],0,1)-c[0],b=td_clamp((p[i][0]*f[2]+p[i][2]*f[3]-f[5])*f[7],0,1)-c[1];
  h[i]=c[2]+a*c[3]+b*c[4];sh[i]=c[5]+a*c[6]+b*c[7];cv[i]=c[8]+a*c[9]+b*c[10];
 }
 td_fan(p,n,s,h,sh,cv,box,soil,cb,user);
}

static int td_remesh_one(const TdScar*s,const float*tri,const float*box,const TdSoil*soil,TdEmit cb,void*user){
 float rem[20][12],p[20][12],q[20][12],bb[4],x0,x1,z0,z1,wsum=0;
 float ux=s->bx-s->ax,uz=s->bz-s->az,len=Port_sqrtf(ux*ux+uz*uz),vx,vz,a0,c0,cuts[4],step_s,step_t,smin,smax,tmin,tmax;
 int i,j,k,n=3,ns,nt,i0,i1,j0,j1;
 x0=td_min(tri[0],td_min(tri[12],tri[24]));x1=td_max(tri[0],td_max(tri[12],tri[24]));z0=td_min(tri[2],td_min(tri[14],tri[26]));z1=td_max(tri[2],td_max(tri[14],tri[26]));
 td_bounds(s,bb);if(x0>=bb[2]||x1<=bb[0]||z0>=bb[3]||z1<=bb[1])return 0;
 for(i=0;i<3;i++){const float*v=tri+i*12;if(!td_finite(v[0])||!td_finite(v[1])||!td_finite(v[2]))return 0;wsum+=td_weight(s,v[0],v[1],v[2]);}
 if(wsum<=0){
  float d0=tri[1]-(s->ay+s->sx*(tri[0]-s->ax)+s->sz*(tri[2]-s->az)),d1=tri[13]-(s->ay+s->sx*(tri[12]-s->ax)+s->sz*(tri[14]-s->az)),d2=tri[25]-(s->ay+s->sx*(tri[24]-s->ax)+s->sz*(tri[26]-s->az));
  if((d0<0&&d1<0&&d2<0)||(d0>0&&d1>0&&d2>0))return 0;
 }
 if(len>0xf5c28fp-29f){ux/=len;uz/=len;}else{ux=1;uz=0;len=0;}
 vx=-uz;vz=ux;a0=s->ax*ux+s->az*uz;c0=s->ax*vx+s->az*vz;
 cuts[0]=a0-s->r;cuts[1]=a0+len+s->r;cuts[2]=c0-s->r;cuts[3]=c0+s->r;
 td_copy(rem,tri,3*12*4);
 for(k=0;k<4&&n>=3;k++){
  float lx=k<2?ux:vx,lz=k<2?uz:vz;int keep=(k&1)?-1:1,m=td_clip(p,rem,n,lx,lz,cuts[k],-keep);
  if(m>=3)td_fan(p,m,0,0,0,0,box,soil,cb,user);
  m=td_clip(q,rem,n,lx,lz,cuts[k],keep);td_copy(rem,q,m*12*4);n=m;
 }
 if(n<3)return 1;
 nt=(int)Port_ceilf(s->r/0x900000p-21f);if(nt<8)nt=8;if(nt>16)nt=16;
 ns=(int)Port_ceilf((len+2*s->r)/(s->r*2/nt));if(ns<nt)ns=nt;if(ns>48)ns=48;
 step_s=(len+2*s->r)/ns;step_t=2*s->r/nt;
 smin=smax=rem[0][0]*ux+rem[0][2]*uz;tmin=tmax=rem[0][0]*vx+rem[0][2]*vz;
 for(i=1;i<n;i++){float a=rem[i][0]*ux+rem[i][2]*uz,c=rem[i][0]*vx+rem[i][2]*vz;smin=td_min(smin,a);smax=td_max(smax,a);tmin=td_min(tmin,c);tmax=td_max(tmax,c);}
 i0=(int)Port_floorf((smin-cuts[0])/step_s);i1=(int)Port_floorf((smax-cuts[0])/step_s);j0=(int)Port_floorf((tmin-cuts[2])/step_t);j1=(int)Port_floorf((tmax-cuts[2])/step_t);
 if(i0<0)i0=0;
 if(j0<0)j0=0;
 if(i1>ns-1)i1=ns-1;
 if(j1>nt-1)j1=nt-1;
 if(box){
  float bs0=0xc9f2c9p76f,bs1=(-0xc9f2c9p76f),bt0=0xc9f2c9p76f,bt1=(-0xc9f2c9p76f);int e;
  for(e=0;e<4;e++){float x=box[(e&1)?2:0],z=box[(e&2)?3:1],a=x*ux+z*uz,c=x*vx+z*vz;bs0=td_min(bs0,a);bs1=td_max(bs1,a);bt0=td_min(bt0,c);bt1=td_max(bt1,c);}
  if(bs1<cuts[0]-step_s||bs0>cuts[1]+step_s||bt1<cuts[2]-step_t||bt0>cuts[3]+step_t)return 1;
  e=(int)Port_floorf((bs0-cuts[0])/step_s)-1;if(e>i0)i0=e;e=(int)Port_floorf((bs1-cuts[0])/step_s)+1;if(e<i1)i1=e;
  e=(int)Port_floorf((bt0-cuts[2])/step_t)-1;if(e>j0)j0=e;e=(int)Port_floorf((bt1-cuts[2])/step_t)+1;if(e<j1)j1=e;
  if(i0>i1||j0>j1)return 1;
 }
 for(i=i0;i<=i1;i++){
  int mi;float row[20][12],g[2][3][16 +1];
  float s0=cuts[0]+step_s*i,s1=i==ns-1?cuts[1]:cuts[0]+step_s*(i+1);
  mi=td_clip(q,rem,n,ux,uz,s0,1);mi=td_clip(row,q,mi,ux,uz,s1,-1);
  if(mi<3)continue;
  for(j=j0;j<=j1+1;j++){
   float tt=j==nt?cuts[3]:cuts[2]+step_t*j;
   g[0][0][j]=td_profile(s,ux*s0+vx*tt,uz*s0+vz*tt,&g[0][1][j],&g[0][2][j]);g[1][0][j]=td_profile(s,ux*s1+vx*tt,uz*s1+vz*tt,&g[1][1][j],&g[1][2][j]);
  }
  for(j=j0;j<=j1;j++){
   float t0=cuts[2]+step_t*j,t1=j==nt-1?cuts[3]:cuts[2]+step_t*(j+1),f[8]={ux,uz,vx,vz,s0,t0,1/(s1-s0),1/(t1-t0)},c[11];
   int m=td_clip(q,row,mi,vx,vz,t0,1),k2,e;m=td_clip(p,q,m,vx,vz,t1,-1);
   if(m<3)continue;
   if(g[0][0][j]==0&&g[1][0][j]==0&&g[0][0][j+1]==0&&g[1][0][j+1]==0&&g[0][1][j]==1&&g[1][1][j]==1&&g[0][1][j+1]==1&&g[1][1][j+1]==1){td_fan(p,m,0,0,0,0,box,soil,cb,user);continue;}

   if(Port_fabsf(g[0][0][j]-g[1][0][j+1])<=Port_fabsf(g[1][0][j]-g[0][0][j+1])){
    float nx=ux*f[6]-vx*f[7],nz=uz*f[6]-vz*f[7],cut=s0*f[6]-t0*f[7];
    k2=td_clip(q,p,m,nx,nz,cut,1);
    c[0]=0;c[1]=0;for(e=0;e<3;e++){c[2+e*3]=g[0][e][j];c[3+e*3]=g[1][e][j]-g[0][e][j];c[4+e*3]=g[1][e][j+1]-g[1][e][j];}
    if(k2>=3)td_half(q,k2,s,f,c,box,soil,cb,user);
    k2=td_clip(q,p,m,nx,nz,cut,-1);
    for(e=0;e<3;e++){c[3+e*3]=g[1][e][j+1]-g[0][e][j+1];c[4+e*3]=g[0][e][j+1]-g[0][e][j];}
    if(k2>=3)td_half(q,k2,s,f,c,box,soil,cb,user);
   }else{
    float nx=ux*f[6]+vx*f[7],nz=uz*f[6]+vz*f[7],cut=s0*f[6]+t0*f[7]+1;
    k2=td_clip(q,p,m,nx,nz,cut,-1);
    c[0]=0;c[1]=0;for(e=0;e<3;e++){c[2+e*3]=g[0][e][j];c[3+e*3]=g[1][e][j]-g[0][e][j];c[4+e*3]=g[0][e][j+1]-g[0][e][j];}
    if(k2>=3)td_half(q,k2,s,f,c,box,soil,cb,user);
    k2=td_clip(q,p,m,nx,nz,cut,1);
    c[0]=1;c[1]=1;for(e=0;e<3;e++){c[2+e*3]=g[1][e][j+1];c[3+e*3]=g[1][e][j+1]-g[0][e][j+1];c[4+e*3]=g[1][e][j+1]-g[1][e][j];}
    if(k2>=3)td_half(q,k2,s,f,c,box,soil,cb,user);
   }
  }
 }
 return 1;
}


typedef struct {const TdState*t;TdEmit cb;void*user;const float*box;int start;const TdSoil*soil;} TdNext;
static void td_next_emit(const float*,void*);
static void td_remesh_from(const TdState*t,const float*v,int start,const float*box,const TdSoil*soil,TdEmit cb,void*user){
 int i;
 for(i=start;i<t->count;i++){TdNext next={t,cb,user,box,i+1,soil};if(td_remesh_one(&t->scars[i],v,box,soil,td_next_emit,&next))return;}
 if(!soil)cb(v,user);
}
static void td_next_emit(const float*v,void*u){TdNext*n=u;td_remesh_from(n->t,v,n->start,n->box,n->soil,n->cb,n->user);}
static int td_remesh_top(const TdState*t,const float*v,const float*box,const TdSoil*soil,TdEmit cb,void*user){
 int i;float b[4],x0,x1,z0,z1;
 if(!t||!t->enabled||!t->count)return 0;
 x0=td_min(v[0],td_min(v[12],v[24]));x1=td_max(v[0],td_max(v[12],v[24]));z0=td_min(v[2],td_min(v[14],v[26]));z1=td_max(v[2],td_max(v[14],v[26]));
 for(i=0;i<t->count;i++){
  const TdScar*s=&t->scars[i];td_bounds(s,b);
  if(x0<b[2]&&x1>b[0]&&z0<b[3]&&z1>b[1]){
   float lo=td_min(v[1],td_min(v[13],v[25])),hi=td_max(v[1],td_max(v[13],v[25])),slack=(Port_fabsf(s->sx)+Port_fabsf(s->sz))*(s->r+td_max(x1-x0,z1-z0))+0x999999p-23f*s->r+8;
   if(hi>=s->ay-slack&&lo<=s->ay+slack){

    int j;for(j=0;j<t->count;j++){TdNext next={t,cb,user,box,j+1,soil};if(td_remesh_one(&t->scars[j],v,box,soil,td_next_emit,&next))return 1;}
    return 0;
   }
  }
 }
 return 0;
}



static int TD_RemeshBox(const TdState*t,const float*v,const float*box,TdEmit cb,void*user){return td_remesh_top(t,v,box,0,cb,user);}
static int TD_Remesh(const TdState*t,const float*v,TdEmit cb,void*user){return td_remesh_top(t,v,0,0,cb,user);}




static int TD_Soil(const TdState*t,const float*v,const float*rgb,TdEmit cb,void*user){
 TdSoil soil={cb,user,{rgb[0],rgb[1],rgb[2]}};return td_remesh_top(t,v,0,&soil,0,0);
}
# 4 "port/include/mod_terrain_bridge.h" 2
void Port_TerrainReset(void);
void Port_TerrainConfigure(int,int);
int Port_TerrainSnapshot(void*);
int Port_TerrainActive(void);
int Port_TerrainEnabled(void);
void Port_TerrainSetMaterial(int,int);
int Port_TerrainGetMaterial(int);
int Port_TerrainAdd(void*);
int Port_TerrainImpact(void*);
int Port_TerrainCharge(void*,int);
int Port_TerrainHasScar(void*);
int Port_TerrainRemeshBox(void*,const void*,const void*,void (*)(const float*,void*),void*);
int Port_TerrainRemesh(void*,const void*,void (*)(const float*,void*),void*);
void Port_TerrainCollectTriangle(void*,void*,const void*);
int Port_TerrainWalls(void*,const void*,void (*)(const float*,void*),void*);
# 1726 "/src/src/battle/eft_det_a.c" 2
# 1 "port/include/mod_terrain_power.h" 1




static int TP_Milli(long long power){volatile int mantissa;int decades=0;float f;if(power<=0)return 1000;while(power>10000000LL){power/=10;decades++;}mantissa=(int)power;f=0xccccccp-26f*((float)decades+Port_logf((float)mantissa)*0xde5bd8p-25f);if(f<0xccccccp-25f)f=0xccccccp-25f;if(f>0x800000p-21f)f=0x800000p-21f;return (int)(f*0xfa0000p-14f+0x800000p-24f);}


static float TP_ChargeRadius(long long power,long long ssj3){
 long long ratio;int decades=0;volatile int mantissa;float levels,r;
 if(ssj3<=0||power<ssj3)return 0;
 ratio=power/ssj3;while(ratio>10000000LL){ratio/=10;decades++;}
 mantissa=(int)ratio;levels=(float)decades+Port_logf((float)mantissa)*0xde5bd8p-25f;
 r=0xa00000p-19f+0xc80000p-19f*levels;if(r>0xf00000p-16f)r=0xf00000p-16f;return r;
}
# 1727 "/src/src/battle/eft_det_a.c" 2
static int td_actor_power_milli(int actor){extern int BtlCharApi_GetChara(int),BtlCharApi_GetCostume(int);extern long long Port_CharaPowerValue(int,int);if(actor<0||actor>=16)return 1000;return TP_Milli(({ __auto_type __r2l25 = (BtlCharApi_GetCostume(actor)); __auto_type __r2l26 = (BtlCharApi_GetChara(actor)); Port_CharaPowerValue(__r2l26, __r2l25); }));}
extern int BtlStage_GetWaterLevel(void*);

static int td_probe_event(int zone,float x,float y,float z,StgGroundOut*g){EftDetBox box;float water;memset(g,0,sizeof(*g));g->x=x;g->z=z;g->w=1;box.min[0]=x-0xccccccp-28f;box.max[0]=x+0xccccccp-28f;box.min[2]=z-0xccccccp-28f;box.max[2]=z+0xccccccp-28f;box.min[1]=y-2;box.max[1]=y+2;StgGround_Probe(zone,&box,g,y-2);return ((__builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (g->y), double), __fpclassify(g->y), __builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (g->y), float), __fpclassifyf(g->y), __builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (g->y), long double), __fpclassifyl(g->y), (__builtin_trap(),0)))) & 0x0100) == 0)&&g->y<1000000&&g->nrm.y<(-0xd1eb85p-24f)&&!(BtlStage_GetWaterLevel(&water)&&g->y>=water);}


static int td_contact_ground(EftDetRec*r,EftDetVec*p,int stageHit,StgGroundOut*g){
 float water;if(stageHit&&r->shape.tri.nrm.y<(-0xd1eb85p-24f)){EftDetVec* __ptr32 __uptr n=&r->shape.tri.nrm;
  memset(g,0,sizeof(*g));g->x=p->x;g->z=p->z;g->w=1;g->nrm=*n;g->y=(n->w-n->x*p->x-n->z*p->z)/n->y;
  return ((__builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (g->y), double), __fpclassify(g->y), __builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (g->y), float), __fpclassifyf(g->y), __builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (g->y), long double), __fpclassifyl(g->y), (__builtin_trap(),0)))) & 0x0100) == 0)&&Port_fabsf(g->y-p->y)<240&&!(BtlStage_GetWaterLevel(&water)&&g->y>=water);
 }
 return td_probe_event(r->shape.zone,p->x,p->y,p->z,g);
}
void Port_TerrainTechniqueContact(void*raw,void*point,int stageHit){EftDetRec* __ptr32 __uptr r=raw;EftDetVec* __ptr32 __uptr p=point;unsigned char* __ptr32 __uptr d;int fx,kind,cls;float scale,powerScale,base,beamEndY=0;StgGroundOut g;TdEvent e;
 if(!Port_TerrainEnabled()||!r||!p||r->type!=1||!r->src||!r->src->def||!r->shape.a)return;
 d=(unsigned char* __ptr32 __uptr )r->src->def;fx=*(s16* __ptr32 __uptr )(d+0x42);kind=*(s8* __ptr32 __uptr )(d+5);cls=*(s8* __ptr32 __uptr )(d+4);scale=*(float* __ptr32 __uptr )(d+0x54);powerScale=(float)td_actor_power_milli(r->objId)*0x83126ep-33f;
 if((cls==0&&kind==4)||(cls!=0&&kind==9))return;

 if(fx<0||!((__builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (scale), double), __fpclassify(scale), __builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (scale), float), __fpclassifyf(scale), __builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (scale), long double), __fpclassifyl(scale), (__builtin_trap(),0)))) & 0x0100) == 0)||scale<=0){fx=*(s16* __ptr32 __uptr )(d+0x40);scale=*(float* __ptr32 __uptr )(d+0x50);}
 if(fx<0||!((__builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (scale), double), __fpclassify(scale), __builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (scale), float), __fpclassifyf(scale), __builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (scale), long double), __fpclassifyl(scale), (__builtin_trap(),0)))) & 0x0100) == 0)||scale<=0)return;
 base=fx==12?180:fx==6?110:fx==8?80:fx==4?50:30;scale=td_clamp(scale,0x800000p-25f,0xc00000p-22f);memset(&e,0,sizeof(e));e.owner=r->objId;e.fx=fx;
 if(r->shape.type==1){EftDetCapsule* __ptr32 __uptr c=r->shape.a;float dx=c->end.x-c->start.x,dz=c->end.z-c->start.z,dy=c->end.y-c->start.y,length=Port_sqrtf(dx*dx+dz*dz),radius=td_clamp(c->radius*powerScale,10,240);int i,first=-1,last=-1,run=0,best=0,begin=0,steps=(int)(length/td_max(radius*0x800000p-24f,0xa00000p-20f));StgGroundOut ga={0},gb={0},runStart={0},tmp;
  if(steps<24)steps=24;if(steps>64)steps=64;
  if(length>=10)for(i=0;i<=steps;i++){float t=(float)i/(float)steps,x=c->start.x+dx*t,y=c->start.y+dy*t,z=c->start.z+dz*t;int ok=length*t>td_min(30,length*0xccccccp-26f)&&td_probe_event(r->shape.zone,x,y,z,&tmp)&&tmp.y-y>=-2&&tmp.y-y<0xc00000p-23f*radius;
   if(ok){if(!run){begin=i;runStart=tmp;}run++;if(run>best){best=run;first=begin;last=i;ga=runStart;gb=tmp;}}else run=0;
  }
  if(length>=0.f && length<10.f && !stageHit && c->radius>0.f &&
     td_probe_event(r->shape.zone,c->end.x,c->end.y,c->end.z,&g) &&
     g.y>=c->end.y-2.f && g.y-c->end.y<c->radius && g.y-c->end.y<radius){
   float h=td_max(0.f,g.y-c->end.y);
   e.ax=c->start.x;e.az=c->start.z;e.bx=c->end.x;e.bz=c->end.z;
   e.ay=beamEndY=g.y;e.kind=1;
   e.r=Port_sqrtf(radius*radius-h*h);
   e.depth=td_min(60.f,(radius-h)*.5f);
   if(e.r<3.f || e.depth<.1f)return;
  }else if(best>=2&&last>first){beamEndY=gb.y;float t=(float)first/(float)steps,u=(float)last/(float)steps;e.kind=1;e.ax=c->start.x+dx*t;e.az=c->start.z+dz*t;e.bx=c->start.x+dx*u;e.bz=c->start.z+dz*u;{float lx=e.bx-e.ax,lz=e.bz-e.az,ll=Port_sqrtf(lx*lx+lz*lz);if(ll>1500){e.bx=e.ax+lx*1500/ll;e.bz=e.az+lz*1500/ll;beamEndY=ga.y+(beamEndY-ga.y)*1500/ll;}}g=ga;e.ay=g.y;e.r=radius;e.depth=td_min(60,radius*0x800000p-24f);}
  else {if(!stageHit||!td_contact_ground(r,p,1,&g)||g.y-p->y>base*scale*powerScale)return;e.ax=e.bx=p->x;e.az=e.bz=p->z;e.ay=g.y;e.r=td_clamp(base*scale*powerScale,10,600);e.depth=e.r*0x999999p-25f;}
 }else if(r->shape.type==0){EftDetSphere* __ptr32 __uptr sphere=r->shape.a;float physical=sphere->radius,shapeScale=r->shape.scale,radius,clearance;
  if(!((__builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (physical), double), __fpclassify(physical), __builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (physical), float), __fpclassifyf(physical), __builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (physical), long double), __fpclassifyl(physical), (__builtin_trap(),0)))) & 0x0100) == 0)||physical<0)physical=0;if(!((__builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (shapeScale), double), __fpclassify(shapeScale), __builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (shapeScale), float), __fpclassifyf(shapeScale), __builtin_choose_expr ( __builtin_types_compatible_p (__typeof__ (shapeScale), long double), __fpclassifyl(shapeScale), (__builtin_trap(),0)))) & 0x0100) == 0)||shapeScale<=0)shapeScale=1;
  radius=({ __auto_type __r2l27 = (td_max(base*scale,physical*shapeScale)*powerScale); td_clamp(__r2l27, 10, 600); });
  if(!td_contact_ground(r,p,stageHit,&g))return;clearance=td_max(0,g.y-p->y);if(clearance>=radius)return;
  e.ax=e.bx=p->x;e.az=e.bz=p->z;e.ay=g.y;e.r=Port_sqrtf(radius*radius-clearance*clearance);e.depth=td_min(240,(radius-clearance)*(fx==6||fx==12?0xccccccp-25f:0x999999p-25f));if(e.r<3||e.depth<0xccccccp-27f)return;
 }else return;
 e.sx=-g.nrm.x/g.nrm.y;e.sz=-g.nrm.z/g.nrm.y;if(e.kind==1){float lx=e.bx-e.ax,lz=e.bz-e.az,ll=Port_sqrtf(lx*lx+lz*lz),m=ll>1?(beamEndY-g.y)/ll:0;if(Port_fabsf(m)>0x800000p-24f)return;if(ll>1.f){e.sx=lx/ll*m;e.sz=lz/ll*m;}}
 Port_TerrainImpact(&e);
}




void Port_TerrainStruggleContact(void*event,void*position){TdEvent* __ptr32 __uptr e=event;EftDetVec* __ptr32 __uptr p=position;StgGroundOut g;if(!Port_TerrainEnabled()||!td_probe_event(-1,p->x,p->y,p->z,&g)||g.y-p->y>e->r)return;e->ax=e->bx=p->x;e->az=e->bz=p->z;e->ay=g.y;e->sx=-g.nrm.x/g.nrm.y;e->sz=-g.nrm.z/g.nrm.y;Port_TerrainAdd(e);}

float Port_OndaContact(int objId,EftDetVec *from,EftDetVec *to,float radius){
 EftDetCapsule c={0};EftDetShape s={0};EftDetObj * __ptr32 __uptr o=BtlObj_Get(objId);
 if(!o||!o->parts)return -1;
 c.start=*from;c.end=*to;c.radius=radius;
 s.type=1;s.scale=1;s.a=&c;
 ColBounds_OfCapsule(&s.bounds,&c);
 Vec3_Sub(&s.delta,&c.end,&c.start);Vec3_Normalize(&s.dir,&s.delta);
 return EftDet_CapsuleVsFighter(o,&s)?s.dist:-1;
}

