# 1 "/src/src/battle/eft_j.c"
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
# 1 "/src/src/battle/eft_j.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/battle/eft_j.c" 2

# 1 "include/battle/eft_owner.h" 1
# 4 "/src/src/battle/eft_j.c" 2
# 1 "include/battle/eft_j.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/eft_j.h" 2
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
# 6 "include/battle/eft_j.h" 2
# 16 "include/battle/eft_j.h"
typedef struct EftJVec {
               f32 x;
               f32 y;
               f32 z;
               f32 w;
} __attribute__((aligned(16))) EftJVec;


typedef struct EftJTask {
               u8 unk0;
               u8 state;
               u8 unk2[2];
               s32 unk4;
               u16 hit;
               u8 unkA[6];
               Vec4 pos;
               u8 unk20[0x18];
               void * __ptr32 __uptr work;
               s32 unk3C;
} EftJTask;


typedef struct EftJDef {
               s16 id;
               s16 recType;
               s8 unk4;
               s8 unk5;
               s8 unk6;
               s8 unk7;
               s8 shape;
               s8 count;
               u8 unkA[0x1E];
               s32 life;
               f32 shotLife;
               f32 scale;
               f32 speed;
               f32 homing;
               s32 flags;

               s32 unk40;
               s16 burst;
               s16 unk46;
               s16 blurOn;
               s16 blurOff;
               u8 unk4C[0xC];
               s8 subKind[8];
               f32 subAngle[8];
               s16 subArg;
} EftJDef;


typedef struct EftJSrc {
               s32 objId;
               s32 unk4;
               s32 unk8;
               u8 unkC[0x10];
               s32 * __ptr32 __uptr pack;
               s32 objId20;
               EftJDef * __ptr32 __uptr def;
} EftJSrc;


typedef struct EftJPart {
               u8 unk0[8];
               u8 type;
               u8 unk9;
               u8 kind;
               u8 unkB[0x35];
} EftJPart;

typedef struct EftJGroup {
               u8 * __ptr32 __uptr info;
               s32 unk4;
               u8 base;
               u8 unk9[7];
} EftJGroup;

typedef struct EftJSet {
               u32 * __ptr32 __uptr mask;
               s32 unk4;
               EftJPart * __ptr32 __uptr parts;
               EftJGroup grp[19];
} EftJSet;


typedef struct EftJPiece {
               s32 flags;
               void * __ptr32 __uptr h;
} EftJPiece;


typedef struct EftJPieceArg {
               EftJSrc * __ptr32 __uptr src;
               EftJSet * __ptr32 __uptr set;
               Vec4 dir __attribute__((aligned(16)));
               Vec4 pos;
               f32 scale;
               f32 speed;
               f32 life;
               f32 unk3C;
               f32 unk40;
               f32 homing;
               f32 unk48;
               f32 unk4C;
               f32 unk50;
               u8 unk54;
               u8 unk55;
               u8 objId;
               u8 unk57;
               s32 unk58;
               s32 unk5C;
} EftJPieceArg;


typedef struct EftMultiMgr {
                u8 unk0[8];
                u8 tex[0x204];
                s32 unk20C;
                EftJSet set;
                u8 unk34C[0x1E4];
} EftMultiMgr;


typedef struct EftMulti {
                s32 flags;
                f32 speed;
                f32 homing;
                f32 unkC;
                f32 scale;
                f32 unk14;
                f32 unk18;
                f32 unk1C;
                f32 timer;
                f32 life;
                u8 unk28[8];
                Vec4 dir;
                Vec4 unk40;
                Vec4 unk50;
                Vec4 unk60;
                Vec4 head;
                Vec4 unk80;
                Vec4 vel;
                EftJSrc * __ptr32 __uptr src;
                u8 emit[0x2CC];
                Vec4 node[2];
                Vec4 unk390[4];
                Vec4 unk3D0;
                u8 unk3E0[0x1E0];
                EftJSet * __ptr32 __uptr set;
                EftJPiece piece[10];
                s32 count;
                s32 unk618[2];
} EftMulti;


typedef struct EftProp {
               u8 objArg[0x30];
               EftJVec pos;
               EftJVec offset;
               f32 scale;
               f32 flyScale;
               f32 bobAmp;
               f32 bobAngle;
               f32 bobStep;
               s32 obj;
               s32 flags;
               s32 unk6C;
} EftProp;


typedef struct EftPropShotMgr {
                s32 unk0;
                EftJSet set;
                u8 unk140[0x1E4];
                s32 * __ptr32 __uptr model;
} EftPropShotMgr;


typedef struct EftPropShot {
                s32 flags;
                f32 speed;
                f32 unk8;
                f32 scale;
                f32 radius;
                f32 unk14;
                f32 timer;
                f32 life;
                f32 blur;
                u8 unk24[0xC];
                EftJVec dir;
                EftJVec origin;
                EftJVec head;
                EftJVec tail;
                EftJVec vel;
                EftJSrc * __ptr32 __uptr src;
                u8 emit[0x2CC];
                EftJVec node[2];
                EftJVec hand;
                EftJVec unk380[3];
                EftJVec muzzle;
                u8 unk3C0[0x1E0];
                EftJSet * __ptr32 __uptr set;
                u8 unk5A4[0xC];
                EftProp prop;
                u8 unk620[0x10];
} EftPropShot;


typedef struct EftJHitRec {
               s32 objId;
               s32 unk4[3];
               EftJVec origin;
               EftJVec pos;
               EftJVec prev;
               EftJVec vel;
               s32 flags;
               u8 unk54[0xC];
               EftJTask * __ptr32 __uptr task;
               EftJSrc * __ptr32 __uptr src;
               void * __ptr32 __uptr def2;
               u8 unk6C[0x124];
} EftJHitRec;


typedef struct EftBlastMgr {
                s32 unk0;
                EftJSet set;
                u8 unk140[0x1E4];
} EftBlastMgr;


typedef struct EftBlast {
                s32 flags;
                f32 speed;
                f32 scale;
                f32 drawScale;
                f32 radius;
                f32 ratio;
                f32 timer;
                f32 life;
                f32 blur;
                u8 unk24[0xC];
                EftJVec dir;
                EftJVec blurDir;
                EftJVec origin;
                EftJVec head;
                EftJVec tail;
                EftJVec vel;
                EftJSrc * __ptr32 __uptr src;
                u8 emit[0x2CC];
                EftJVec node[2];
                EftJVec hand;
                EftJVec unk390[3];
                EftJVec muzzle;
                u8 unk3D0[0x1E0];
                EftJSet * __ptr32 __uptr set;
                u8 unk5B4[0xC];
} EftBlast;




typedef struct EftJShotMgr {
                EftJSet set;
                u8 unk13C[0x1F0];
                s32 * __ptr32 __uptr modelPack;
} EftJShotMgr;

typedef struct EftJShotModel {
               s32 * __ptr32 __uptr pack;
               u8 arg[0x30];
               u8 flags;
               s8 objId;
               s8 unk36;
               u8 unk37;
} EftJShotModel;


typedef struct EftJShotSlot {
               u8 unk0[0x10];
               s32 flags;
               s32 unk14;
               f32 timer;
               s32 unk1C;
               void * __ptr32 __uptr h;
               u8 unk24[0xC];
} EftJShotSlot;

typedef struct EftJShotTech {
                EftJShotMgr * __ptr32 __uptr mgr;
                u8 emit[0x2CC];
                EftJVec nodes[37];
                EftJVec dir;
                EftJVec shotDir;
                EftJVec blurDir;
                EftJVec start;
                EftJVec muzzleDir;
                EftJVec muzzlePos;
                s32 flags;
                s32 node;
                s32 phase;
                u8 unk58C[8];
                f32 speed;
                f32 scale;
                f32 blur;
                EftJVec unk5A0;
                EftJVec pos;
                EftJVec prev;
                EftJVec vel;
                EftJSrc * __ptr32 __uptr src;
                u8 unk5E4[0xC];
                EftJShotSlot shots[14];
                s32 shotCount;
                s32 * __ptr32 __uptr camPack;
                void * __ptr32 __uptr subs[8];
                s32 subCount;
                void * __ptr32 __uptr auraFx;
                EftJShotModel model;
                u8 unk8F8[8];
} EftJShotTech;


typedef struct EftJShotArg {
               EftJSrc * __ptr32 __uptr src;
               EftJShotMgr * __ptr32 __uptr mgr;
               void * __ptr32 __uptr nodes;
               void * __ptr32 __uptr pos;
               void * __ptr32 __uptr dir;
               s32 index;
               s32 count;
               s32 kind;
               s32 evtIdx;
               s32 unk24;
               f32 scale;
               f32 speed;
} EftJShotArg;


typedef struct EftJFlashArg {
               EftJVec color;
               f32 unk10;
               s32 unk14;
               f32 unk18;
               s32 objId;
               s32 unk20;
} EftJFlashArg;
# 5 "/src/src/battle/eft_j.c" 2
# 57 "/src/src/battle/eft_j.c"
extern void *memset(void *dst, s32 c, u32 n);
extern s32 Port_Rand(void);
extern f32 Port_atan2f(f32 y, f32 x);
extern f32 Mathf_Cos(f32 angle);
extern f32 Mathf_Asin(f32 x);

extern void Vec4_Copy(void *dst, void *src);
extern void Vec4_Set(void *dst, f32 x, f32 y, f32 z, f32 w);
extern void Vec3_Add(void *dst, void *a, void *b);
extern void Vec3_Sub(void *dst, void *a, void *b);
extern void Vec3_Scale(void *dst, void *src, f32 scale);
extern void Vec3_Normalize(void *dst, void *src);
extern void Mtx_StoreIdentity(Mtx44 *m);
extern void Mtx_MulVec4(Vec4 *dst, Mtx44 *m, Vec4 *src);
extern void Mtx_RotateY(Mtx44 *dst, Mtx44 *src, f32 angle);
extern void Vec3_Copy(void *dst, void *src);
extern void Mtx_ScaleDiagUniform(Mtx44 *dst, Mtx44 *src, f32 scale);
extern void Mtx_RotateX(Mtx44 *dst, Mtx44 *src, f32 angle);
extern void Mtx_Translate(Mtx44 *dst, Mtx44 *src, void *v);
extern void Mtx_RotateZXY(Mtx44 *dst, Mtx44 *src, void *angles);
extern f32 EftMath_WrapAngle(f32 angle);

extern s32 BtlScene_IsCharStopped(s32 objId);
extern s32 BtlScene_IsEffectHidden(s32 objId, s32 kind);
extern s32 *BtlScene_GetPackEntry(s32 *base, s32 idx);
extern f32 BtlScene_RandF(void);
extern void BtlTask_CreateChildList(EftJTask *task, s32 count, s32 workSize);

extern void BtlCharApi_GetNodePos(s32 objId, s32 node, void *out);
extern void BtlCharApi_GetNodeMtx(s32 objId, s32 node, Mtx44 *out);
extern void BtlCharApi_GetRot(s32 objId, Vec4 *out);
extern s32 BtlCharApi_GetCostume(s32 objId);
extern s32 BtlCharApi_GetOpponentObjId(s32 objId);
extern s32 BtlCharApi_ObjHasFlags42(s32 objId);
extern void BtlCharApi_ObjSetFlag100(s32 objId, s32 on);

extern f32 BtlCharApi_GetUnkE44(s32 objId);
extern f32 BtlCharApi_GetUnkE5CRatio(s32 objId);
extern f32 BtlCharApi_GetUnkE60Ratio(s32 objId);
extern void EftEmit_UpdateWidth2(EftJSet *set, void *emit);
extern s32 EftShot_GetAttrKind(s32 objId, u64 evt);
extern u8 EftEmit_GetHead26(void *set);
extern s32 EftEmit_GetHead25(void *set);
extern s32 EftEmit_GetPhaseMask(void *set);
extern s32 EftEmit_IsPartDeferred(EftJSet *set, s32 group, s32 part);
extern void EftObj_Nop(s32 obj, s32 a1);
extern void *EftBlastObj_Create(EftJShotArg *arg);
extern void EftBlastObj_Stop(void *h);
extern s32 EftBlastObj_IsAlive(void *h);
extern void EftBlastObj_SetTarget(void *h, s32 a1, void *pos);
extern void EftBlastObj_SetFrozen(void *h, s32 a1);
extern void EftBlastObj_SetNoHit(void *h, s32 a1);
extern void EftFlash_Start(EftJFlashArg *arg);
extern void EftDelaySe_Start(s32 objId, s32 *tbl, s32 count);
extern void *EftStreak_Start(s32 objId, s32 kind, s32 arg, f32 angle);
extern void EftStreak_Stop(void *sub);
extern EftJTask *BtlTask_GetParent(EftJTask *task);
extern void BtlTask_SetDead(EftJTask *task);
extern void BtlTask_SetOwnerTag(EftJTask *task, s32 flags);
extern s32 EftShot_TestBits(s32 objId, s32 bits);
extern void EftShot_Nop(s32 size);
extern void EftShot_SetHeldFlagA8(s32 objId);
extern void EftShot_PlayFireSound(s32 objId, EftJSrc *src);
extern void EftEmit_LoadSet(EftJSrc *src, EftJSet *set, s32 a2, s32 *pack, s32 t0, s32 t1);
extern void EftEmit_FreeSet(EftJSet *set);
extern void EftEmit_BeginFrame(EftJSet *set);
extern s32 EftEmit_GetEndFrames(EftJSet *set);
extern void EftEmit_InitState(EftJSet *set, void *emit);
extern void EftEmit_TermState(EftJSet *set, void *emit);
extern s32 EftEmit_GetFlagsFromReq(EftJSet *set, void *emit, s32 objId, s32 group, s32 part, s32 f1, s32 f4);
extern s32 EftEmit_GetResetFlags(EftJSet *set, void *emit, s32 group, s32 part);
extern void EftEmit_SpawnOwn(EftJSet *set, void *emit, void *a2, void *a3, void *t0, s32 group, s32 part, s32 res, f32 scale);
extern void EftEmit_KillAll(EftJSet *set, void *emit);
extern void EftEmit_MarkKind6(EftJSet *set, void *emit);
extern void EftEmit_UpdateAlive(EftJSet *set, void *emit);
extern void EftEmit_UpdateNodesReq(EftJSrc *src, void *out);
extern s32 EftEmit_HasWidth2(EftJSet *set);
extern f32 EftEmit_GetWidth2(void *emit);
extern f32 EftEmit_GetTrailWidth(void *emit);
extern s32 EftObj_Create(void *arg, s32 *model);
extern void EftObj_Destroy(s32 obj);
extern void EftObj_SetMtx(s32 obj, Mtx44 *m);
extern void EftObj_SetVisible(s32 obj, s32 show);
extern EftJHitRec *EftHit_GetNew(void);
extern void EftHit_Add(EftJHitRec *rec);
extern void *EftHitArena_AllocSphere(void);
extern void *EftHitArena_AllocBox(void);
extern void EftHit_SetShapeSpheres(EftJHitRec *rec, void *a, void *b);
extern void EftHit_SetShapeBoxes(EftJHitRec *rec, void *a, void *b);
extern void ColSphere_Set(void *shape, void *pos, f32 r);
extern void ColCapsule_Set(void *shape, void *a, void *b, f32 r);
extern void EftAim_Home(void *out, void *pos, void *dir, s32 objId, f32 speed, f32 homing);
extern void StgBlur_SetCenter(s32 light, void *dir, s32 a2);
extern void StgBlur_SetColor0Rgba(s32 light, s32 r, s32 g, s32 b, s32 a);
extern void StgBlur_SetColor1Rgba(s32 light, s32 r, s32 g, s32 b, s32 a);
extern void StgBlur_SetColor2Rgba(s32 light, s32 r, s32 g, s32 b, s32 a);
extern void StgBlur_SetColor3Rgba(s32 light, s32 r, s32 g, s32 b, s32 a);
extern void EftEmit_UpdateTrailWidth(EftJSet *set, void *emit);
extern s32 EftAim_GetDir(void *dir, void *from, s32 objId);
extern void EftAim_GetDirKeep(EftJSrc *src, void *dir, void *from, s32 objId);
extern void EftTexSet_Load32(void *tex, s32 *entry);
extern void *EftDisc_Create(EftJPieceArg *arg);

extern void EftDisc_Release(void *h, Vec4 dir);




extern void EftDisc_Kill(void *h);
extern void EftDisc_SetSpin(void *h, f32 angle);
extern void EftDisc_SetScale(void *h, f32 v);
extern void EftDisc_SetModelTex(void *h, void *tex, s32 a2, s32 a3);
extern void EftDisc_SetLastHit(void *h, s32 a1);
extern void EftDisc_SetFlag200(void *h);
extern s32 EftDisc_IsAlive(void *h);



typedef struct EftJFollow {
                s32 flags;
                u8 unk4[0x80];
                u8 emit[0x51C];
                EftJSet * __ptr32 __uptr set;
} EftJFollow;

typedef struct EftJFollowGroup {
                s32 unk0;
                EftJSet set;
} EftJFollowGroup;


void EftFollow_Reset(EftJTask *task) {
    EftJFollow * __ptr32 __uptr w = task->work;

    if (!(w->flags & 0x80)) {
        w->flags |= 0x80;
        EftEmit_KillAll(w->set, w->emit);
    }
    BtlTask_SetDead(task);
}


void EftFollow_Draw(EftJTask *task) {
}


void EftFollowGroup_Init(EftJTask *task, EftJSrc *src) {
    EftJFollowGroup * __ptr32 __uptr m = task->work;

    EftShot_Nop(0x324);
    memset(m, 0, 0x324);
    EftEmit_LoadSet(src, &m->set, 0, src->pack, 0, 4);
    BtlTask_CreateChildList(task, 2, 0x5B0);
}


void EftFollowGroup_Term(EftJTask *task) {
    EftEmit_FreeSet(&((EftJFollowGroup * __ptr32 __uptr )task->work)->set);
}


void EftFollowGroup_Update(EftJTask *task) {
    EftEmit_BeginFrame(&((EftJFollowGroup * __ptr32 __uptr )task->work)->set);
}


void EftFollowGroup_Reset(EftJTask *task) {
}




EftJPiece *EftMulti_AllocPiece(EftMulti *w) {
    s32 i;

    EftJPiece * __ptr32 __uptr p = w->piece;

    for (i = 0; i < 10; i++, p++) {
        if (p->h == 0) {
            p->flags = 0;
            return p;
        }
    }
    return 0;
}


void EftMulti_FirePiece(s32 objId, EftJTask *task) {
    EftJPieceArg arg;
    EftJTask * __ptr32 __uptr parent = BtlTask_GetParent(task);
    EftMulti * __ptr32 __uptr w = task->work;
    EftMultiMgr * __ptr32 __uptr mgr = parent->work;
    EftJSrc * __ptr32 __uptr src = w->src;
    EftJPiece * __ptr32 __uptr piece = EftMulti_AllocPiece(w);
    void * __ptr32 __uptr h;

    if (piece == 0) {
        return;
    }
    arg = (EftJPieceArg){
        src, w->set, {}, {}, src->def->scale, src->def->speed, (f32)src->def->life / 0xf00000p-19f, 0xccccccp-27f, 0xe66666p-24f,
        src->def->homing, 0xe00000p-22f, 0x0p0f, 0x0p0f, 0, 0, objId, 2, 0, 0
    };
    Vec4_Copy(&arg.dir, &w->dir);
    if (w->flags & 0x200) {
        arg.unk57 = 2;
        switch (src->def->id) {
        case 0x157:
            arg.unk55 = 1;
            if (w->count == 0) {
                arg.unk3C = 0x800000p-25f;
            } else {
                arg.unk3C = 0xa3d70ap-28f;
            }
            if (w->count < 2) {
                arg.unk5C = 1;
            } else {
                arg.unk5C = w->count & 1;
            }
            w->unk18 = 0x800000p-21f;
            break;
        case 0x193:
            arg.unk55 = 2;
            arg.unk5C = w->count % 2 == 0;
            w->unk18 = 0x800000p-23f;
            break;
        case 0x194:
            if (w->count == 0) {
                arg.unk3C = 0xccccccp-26f;
            } else {
                arg.unk3C = 0xa3d70ap-28f;
            }
            arg.unk55 = 3;
            arg.unk5C = w->count % 2 == 0;
            w->unk18 = 0xa00000p-21f;
            break;
        case 0x188:
            arg.unk55 = 0;
            arg.unk3C = 0xb33333p-25f;
            arg.unk5C = w->count & 1;
            w->unk18 = 0xa00000p-21f;
            break;
        }
    } else {
        Mtx44 m;
        Vec4 rot;
        Vec4 d;

        arg.unk57 = 4;
        arg.unk3C = 0x0p0f;
        Vec4_Copy(&arg.pos, &w->unk3D0);
        Mtx_StoreIdentity(&m);
        BtlCharApi_GetRot(objId, &rot);
        Mtx_RotateY(&m, &m, -rot.y);
        Vec3_Sub(&d, &w->unk40, &w->unk50);
        Mtx_MulVec4(&d, &m, &d);
        Vec3_Normalize(&d, &d);
        arg.unk4C = Port_atan2f(d.x, -d.y) / 0xc90fdap-21f;
        switch (src->def->id) {
        case 0:
            break;
        case 0x1A3:
            arg.unk58 = 1;
            break;
        case 0x202:
            arg.unk4C = 0x0p0f;
            break;
        }
    }
    h = EftDisc_Create(&arg);
    piece->h = h;
    if (h == 0) {
        return;
    }
    if (src->def->id == 0x158) {
        EftDisc_SetModelTex(h, mgr->tex, 0, 0);
    }
    if (src->def->id == 0x202) {
        EftDisc_SetModelTex(piece->h, mgr->tex, 0, 0);
        ({ __auto_type __r2l1 = (((f32)Port_Rand() / 0xffffffp7f * 0xa3d70ap-30f + 0x851eb8p-26f) * (-0xc90fdap-22f)); __auto_type __r2l2 = (piece->h); EftDisc_SetSpin(__r2l2, __r2l1); });
    }
    piece->flags |= 1;
    w->count++;
    if (w->count >= src->def->count) {
        if (src->def->count >= 2) {
            EftDisc_SetLastHit(piece->h, 1);
        }
        w->flags |= 0x100;
    }
}


s32 EftMulti_UpdatePieces(s32 objId, EftJTask *task) {
    EftMulti * __ptr32 __uptr w = task->work;
    s32 fire = 0;
    s32 release = 0;
    s32 alive = 0;
    s32 done;
    s32 i;
    EftJPiece * __ptr32 __uptr p;

    if (EftShot_TestBits(objId, 2)) {
        fire = 1;
    } else if (EftShot_TestBits(objId, 4)) {
        release = 1;
    } else if (!EftShot_TestBits(objId, 0x10) && !EftShot_TestBits(objId, 0x20)) {
        fire = EftShot_TestBits(objId, 0x40) != 0;
    }
    if (w->flags & 0x200) {
        if (fire) {
            EftMulti_FirePiece(objId, task);
        }
        done = 0;
        if (release) {
            for (i = 0; i < 10; i++) {
                if (!done) {
                    p = &w->piece[i];
                    if (EftDisc_IsAlive(p->h) && !(p->flags & 2)) {
                        EftDisc_Release(p->h, *(Vec4 * __ptr32 __uptr )(&w->dir));
                        done = 1;
                        EftDisc_SetScale(p->h, w->unk18);
                        p->flags |= 2;
                    }
                }
            }
        }
    } else {
        if (fire) {
            BtlCharApi_GetNodePos(objId, 0x15, &w->unk40);
        }
        if (release) {
            BtlCharApi_GetNodePos(objId, 0x15, &w->unk50);
            EftMulti_FirePiece(objId, task);
        }
    }
    for (i = 0; i < 10; i++) {
        p = &w->piece[i];
        if (EftDisc_IsAlive(p->h)) {
            if (w->flags & 4) {
                EftDisc_SetFlag200(p->h);
            }
            if (w->flags & 1) {
                EftDisc_Kill(p->h);
            }
        }
    }
    for (i = 0; i < 10; i++) {
        p = &w->piece[i];
        if (EftDisc_IsAlive(p->h)) {
            alive = 1;
        } else {
            p->h = 0;
        }
    }
    return alive;
}


s32 EftMulti_IsPartKind5(EftJSet *set, s32 group, s32 part) {
    return set->parts[set->grp[group].base + part].kind == 5;
}


void EftMulti_UpdateParts(s32 objId, EftJTask *task, EftJSet *set, s32 mode) {
    EftMulti * __ptr32 __uptr w = task->work;
    s32 g;

    for (g = 0; g < 19; g++) {
        if (*set->mask & (1 << g)) {
            u8 * __ptr32 __uptr info = set->grp[g].info;
            s32 j;




            if (info == 0) {
                static u32 reported[16];
                if ((u32)objId < 16 && !(reported[objId] & (1u << g))) {
                    extern void Port_Dbg3(const char *, int, int, int, int);
                    reported[objId] |= 1u << g;
                    Port_Dbg3("effect missing emitter group (actor/group/mask)", objId, g, *set->mask, 0);
                }
                continue;
            }


            for (j = 0; j < info[1]; j++) {
                if (!EftMulti_IsPartKind5(set, info[0], j)) {
                    s32 res;

                    if (mode == 0) {
                        res = EftEmit_GetFlagsFromReq(set, w->emit, objId, g, j, w->flags & 1, w->flags & 4);
                    } else {
                        res = EftEmit_GetResetFlags(set, w->emit, g, j);
                    }
                    if (w->flags & 0x80) {
                        res = 2;
                    }
                    if (res != 0) {
                        EftEmit_SpawnOwn(set, w->emit, &w->node[0], &w->head, &w->dir, g, j, res, w->scale);
                    }
                }
            }
        }
    }
}


void EftMulti_Init(EftJTask *task, EftJSrc *src) {
    EftJTask * __ptr32 __uptr parent = BtlTask_GetParent(task);
    EftMulti * __ptr32 __uptr w = task->work;
    EftMultiMgr * __ptr32 __uptr mgr = parent->work;
    EftJDef * __ptr32 __uptr def;

    memset(w, 0, 0x620);
    w->src = src;
    def = src->def;
    w->speed = def->speed;
    w->homing = def->homing;
    w->unkC = def->scale;
    w->scale = def->scale;
    w->unk14 = w->unkC;
    w->set = &mgr->set;
    EftEmit_InitState(&mgr->set, w->emit);
    w->life = EftEmit_GetEndFrames(w->set);
    if (src->def->flags & 0x8000) {
        w->flags |= 0x200;
    } else {
        w->flags |= 0x400;
    }
    BtlTask_SetOwnerTag(task, ((src->objId)==0 ? 0x800u : ((unsigned)(src->objId)-2<14) ? ((unsigned)((src->objId)-1)<<20) : 0x1000u));
}


void EftMulti_Term(EftJTask *task) {
    EftMulti * __ptr32 __uptr w = task->work;
    EftJSrc * __ptr32 __uptr src = w->src;

    EftEmit_TermState(w->set, w->emit);
    if (src->def->unk4 != 0) {
        EftShot_SetHeldFlagA8(src->objId);
    }
}


void EftMulti_Update(EftJTask *task) {
    EftMulti * __ptr32 __uptr w = task->work;
    EftJSrc * __ptr32 __uptr src = w->src;
    s32 advance = 0;
    s32 alive;

    if (BtlScene_IsCharStopped(src->objId)) {
        return;
    }
    EftEmit_UpdateNodesReq(src, w->node);
    if (!(w->flags & 0x40)) {
        if (EftShot_TestBits(src->objId, 2)) {
            task->state = 0;
            w->flags |= 0x40;
        } else if (EftShot_TestBits(src->objId, 4)) {
            task->state = 2;
            w->flags |= 0x40;
        }
    }
    if (w->flags & 0x40) {
        switch (task->state) {
        case 0:
            if (EftShot_TestBits(src->objId, 2)) {
                EftAim_GetDir(&w->dir, w->unk390, src->objId);
                task->state = 1;
            }
            break;
        case 2:
            if (EftShot_TestBits(src->objId, 4)) {
                Vec4_Copy(&w->unk60, &w->unk3D0);
                Vec4_Copy(&w->head, &w->unk60);
                BtlCharApi_GetNodePos(src->objId, 0x11, &w->unk80);
                EftAim_GetDirKeep(src, &w->dir, &w->head, src->objId);
                Vec3_Scale(&w->vel, &w->dir, w->speed);
                task->state = 3;
            }
            break;
        case 4:
            if (EftShot_TestBits(src->objId, 8)) {
                w->flags |= 9;
                task->state = 5;
            }
            break;
        case 1:
        case 3:
        case 5:
            advance = 1;
            break;
        }
    }
    alive = EftMulti_UpdatePieces(src->objId, task);
    if (!alive && (w->flags & 0x100)) {
        w->flags |= 1;
    }
    if (EftShot_TestBits(src->objId, 0x400)) {
        if (!(w->flags & 8)) {
            w->flags |= 4;
        }
        w->flags |= 1;
    }
    EftMulti_UpdateParts(src->objId, task, w->set, 0);
    if (advance) {
        task->state++;
    }
    if (w->flags & 1) {
        w->timer += 0x800000p-23f;
    }
    if (!alive && (w->flags & 2)) {
        BtlTask_SetDead(task);
    } else if (w->flags & 1) {
        if (w->flags & 4) {
            w->flags |= 2;
        } else if (w->timer >= w->life) {
            w->flags |= 2;
        }
    } else if (src->def->flags & 1) {
        if (w->flags & 0x10) {
            EftEmit_UpdateTrailWidth(w->set, w->emit);
        }
    }
}


void EftMulti_PostUpdate(EftJTask *task) {
    Vec4 d;
    EftMulti * __ptr32 __uptr w = task->work;

    if (BtlScene_IsCharStopped(w->src->objId)) {
        return;
    }
    EftEmit_UpdateAlive(w->set, w->emit);
    if ((u16)(task->hit & 1)) {
        Vec3_Sub(&d, &task->pos, &w->head);
        Vec3_Copy(&w->head, &task->pos);
        Vec3_Add(&w->unk80, &w->unk80, &d);
        if (!(w->flags & 0x20)) {
            w->flags |= 0x20;
        }
    } else {
        w->flags &= ~0x20;
    }
    if (task->hit & 4) {
        w->flags |= 1;
    }
}


void EftMulti_Reset(EftJTask *task) {
    EftMulti * __ptr32 __uptr w = task->work;

    if (!(w->flags & 0x80)) {
        w->flags |= 0x80;
        EftEmit_KillAll(w->set, w->emit);
    }
    BtlTask_SetDead(task);
}


void EftMulti_Draw(EftJTask *task) {
}


void EftMultiMgr_Init(EftJTask *task, EftJSrc *src) {
    EftMultiMgr * __ptr32 __uptr m = task->work;

    EftShot_Nop(0x530);
    memset(m, 0, 0x530);
    if (src->def->id == 0x158 || src->def->id == 0x202) {
        ({ __auto_type __r2l3 = (BtlScene_GetPackEntry(src->pack, 1)); __auto_type __r2l4 = (m->tex); EftTexSet_Load32(__r2l4, __r2l3); });
    }
    EftEmit_LoadSet(src, &m->set, 0, src->pack, 0, 4);
    BtlTask_CreateChildList(task, 2, 0x620);
}


void EftMultiMgr_Term(EftJTask *task) {
    EftEmit_FreeSet(&((EftMultiMgr * __ptr32 __uptr )task->work)->set);
}


void EftMultiMgr_Update(EftJTask *task) {
    EftMultiMgr * __ptr32 __uptr m = task->work;

    EftEmit_BeginFrame(&m->set);
    m->unk20C = 0;
}


void EftMultiMgr_Reset(EftJTask *task) {
}




void EftPropShot_InitProp(EftJTask *task) {
    EftJTask * __ptr32 __uptr parent = BtlTask_GetParent(task);
    EftPropShot * __ptr32 __uptr w = task->work;
    EftPropShotMgr * __ptr32 __uptr mgr = parent->work;
    EftProp * __ptr32 __uptr prop = &w->prop;

    memset(prop, 0, sizeof(EftProp));
    switch (w->src->def->id) {
    case 0x165:
        prop->scale = 0xccccccp-25f;
        prop->flyScale = 0x800000p-23f;
        prop->bobStep = (BtlScene_RandF() * 0xccccccp-27f + 0xccccccp-28f) * 0xc90fdap-22f;
        prop->bobAmp = BtlScene_RandF() * 0xccccccp-25f + 0xccccccp-25f;
        prop->flags |= 0x30;
        break;
    case 0x166:
        prop->scale = 0x999999p-24f;
        prop->flyScale = 0x800000p-23f;
        prop->flags |= 0x10;
        break;
    case 0x19A:
        prop->scale = 0x800000p-23f;
        prop->flyScale = 0x800000p-23f;
        prop->flags |= 8;
        break;
    case 0x1F7:
        prop->scale = 0x800000p-23f;
        prop->flyScale = 0x800000p-23f;
        prop->flags |= 0x10;
        break;
    case 0x1F8:
        prop->scale = 0xc00000p-22f;
        prop->flyScale = 0x800000p-23f;
        prop->flags |= 8;
        break;
    case 0x1F9:
        prop->scale = 0x800000p-22f;
        prop->flyScale = 0x800000p-23f;
        prop->flags |= 8;
        break;
    case 0x2C1:
        prop->scale = 0x800000p-23f;
        prop->flyScale = 0xa00000p-21f;
        prop->flags |= 0x18;
        break;
    }
    prop->obj = mgr->model?EftObj_Create(prop, mgr->model):-1;
    if(prop->obj<0)return;
    EftObj_SetVisible(prop->obj, 0);
}


void EftPropShot_UpdateProp(EftJTask *task) {
    Mtx44 m;
    EftPropShot * __ptr32 __uptr w = task->work;
    EftJSrc * __ptr32 __uptr src = w->src;
    EftProp * __ptr32 __uptr prop;
    f32 pitch;
    f32 yaw;

    memset(&m, 0, sizeof(Mtx44));
    prop = &w->prop;
    if (EftShot_TestBits(src->objId, 2)) {
        if (prop->flags & 0x10) {
            prop->flags |= 0x40;
        }
        Vec4_Copy(&w->prop.pos, &w->hand);
        prop->flags |= 1;
    }
    if (EftShot_TestBits(src->objId, 4)) {
        if (!(prop->flags & 0x10)) {
            prop->flags |= 0x40;
        }
        prop->flags = (prop->flags & ~1) | 2;
    }
    if (w->flags & 5) {
        prop->flags &= ~0x40;
    }
    if (prop->flags & 1) {
        if (prop->flags & 0x10) {
            Vec4_Copy(&prop->pos, &w->hand);
        }
        if (prop->flags & 0x20) {
            prop->bobAngle += prop->bobStep;
            prop->offset.y += EftMath_WrapAngle(Mathf_Cos(prop->bobAngle)) * prop->bobAmp;
        }
    }
    if (prop->flags & 2) {
        Vec4_Copy(&prop->pos, &w->head);
        prop->scale = prop->flyScale;
    }
    if (prop->flags & 0x40) {
        pitch = EftMath_WrapAngle(Mathf_Asin(-w->dir.y));
        yaw = EftMath_WrapAngle(Port_atan2f(w->dir.x, w->dir.z));
        Mtx_StoreIdentity(&m);
        Mtx_ScaleDiagUniform(&m, &m, prop->scale);
        if (prop->flags & 8) {
            Mtx_RotateY(&m, &m, 0xc90fdap-22f);
        }
        Mtx_RotateX(&m, &m, pitch);
        Mtx_RotateY(&m, &m, yaw);
        Mtx_Translate(&m, &m, &prop->offset);
        Mtx_Translate(&m, &m, &prop->pos);
        if(prop->obj>=0)EftObj_SetMtx(prop->obj, &m);
    }
}


void EftPropShot_ShowProp(EftJTask *task) {
    EftPropShot * __ptr32 __uptr w = task->work;
    EftProp * __ptr32 __uptr prop = &w->prop;
    EftJSrc * __ptr32 __uptr src = w->src;

    if(prop->obj<0)return;
    if (prop->flags & 0x40) {
        if (!BtlScene_IsEffectHidden(src->objId, 1)) {
            EftObj_SetVisible(prop->obj, 1);
        } else {
            EftObj_SetVisible(prop->obj, 0);
        }
    } else {
        EftObj_SetVisible(prop->obj, 0);
    }
}


void EftPropShot_FreeProp(EftJTask *task) {
    int id=((EftPropShot * __ptr32 __uptr )task->work)->prop.obj;
    if(id>=0)EftObj_Destroy(id);
}


void EftPropShot_AddHit(EftJTask *task) {
    EftPropShot * __ptr32 __uptr w = task->work;
    EftJHitRec * __ptr32 __uptr rec = EftHit_GetNew();
    f32 r;

    rec->origin = w->origin;
    rec->pos = w->head;
    rec->prev = w->tail;
    rec->vel = w->vel;
    r = w->radius * EftEmit_GetTrailWidth(w->emit);
    rec->task = task;
    rec->src = w->src;
    switch (w->src->def->shape) {
    case 1: {
        void * __ptr32 __uptr a = EftHitArena_AllocBox();
        void * __ptr32 __uptr b = EftHitArena_AllocBox();

        ColCapsule_Set(a, &w->muzzle, &w->head, r);
        ColCapsule_Set(b, &w->muzzle, &w->tail, r);
        EftHit_SetShapeBoxes(rec, a, b);
        break;
    }
    case 0: {
        void * __ptr32 __uptr a = EftHitArena_AllocSphere();
        void * __ptr32 __uptr b = EftHitArena_AllocSphere();

        ColSphere_Set(a, &w->head, r);
        ColSphere_Set(b, &w->tail, r);
        EftHit_SetShapeSpheres(rec, a, b);
        break;
    }
    default:
        return;
    }
    EftHit_Add(rec);
}


void EftPropShot_UpdateBlur(EftJTask *task) {
    EftJVec pos;
    EftPropShot * __ptr32 __uptr w = task->work;
    EftJSrc * __ptr32 __uptr src = w->src;

    if (src->def->blurOn != 2) {
        s32 bits[6] = { 2, 4, 8, 0x10, 0x20, 0x40 };
        s32 on = bits[src->def->blurOn];
        s32 off = bits[src->def->blurOff];
        f32 t;
        s32 a;
        s32 b;
        s32 c;

        if (EftShot_TestBits(src->objId, on)) {
            w->flags |= 0x400;
            BtlCharApi_GetNodePos(src->objId, 0x11, &pos);
            EftAim_GetDir(&w->dir, &pos, src->objId);
        }
        if (EftShot_TestBits(src->objId, off)) {
            w->blur = 0x0p0f;
            w->flags &= ~0x400;
        }
        if (w->flags & 0x400) {
            w->blur += 0xccccccp-27f;
            if (w->blur > 0x800000p-23f) {
                w->blur = 0x800000p-23f;
            }
        }
        t = w->blur;
        a = t * 0x800000p-18f;
        b = t * 0x800000p-17f;
        c = t * 0x800000p-16f;
        StgBlur_SetColor0Rgba(0, 0x80, 0x80, 0x80, (u8)a);
        StgBlur_SetColor1Rgba(0, 0x80, 0x80, 0x80, (u8)b);
        StgBlur_SetColor2Rgba(0, 0x80, 0x80, 0x80, (u8)c);
        StgBlur_SetColor3Rgba(0, 0x80, 0x80, 0x80, 0x40);
        StgBlur_SetCenter(0, &w->dir, 0);
    }
}


void EftPropShot_UpdateParts(s32 objId, EftJTask *task, EftJSet *set, s32 mode) {
    EftPropShot * __ptr32 __uptr w = task->work;
    s32 g;

    for (g = 0; g < 19; g++) {
        if (*set->mask & (1 << g)) {
            u8 * __ptr32 __uptr info = set->grp[g].info;
            s32 j;




            if (info == 0) {
                static u32 reported[16];
                if ((u32)objId < 16 && !(reported[objId] & (1u << g))) {
                    extern void Port_Dbg3(const char *, int, int, int, int);
                    reported[objId] |= 1u << g;
                    Port_Dbg3("effect missing emitter group (actor/group/mask)", objId, g, *set->mask, 0);
                }
                continue;
            }


            for (j = 0; j < info[1]; j++) {
                s32 res;

                if (mode == 0) {
                    res = EftEmit_GetFlagsFromReq(set, w->emit, objId, g, j, w->flags & 1, w->flags & 4);
                } else {
                    res = EftEmit_GetResetFlags(set, w->emit, g, j);
                }
                if (w->flags & 0x80) {
                    res = 2;
                }
                if (res != 0) {
                    EftEmit_SpawnOwn(set, w->emit, &w->node[0], &w->head, &w->dir, g, j, res, w->scale);
                }
            }
        }
    }
}


void EftPropShot_Init(EftJTask *task, EftJSrc *src) {
    EftJTask * __ptr32 __uptr parent = BtlTask_GetParent(task);
    EftPropShot * __ptr32 __uptr w = task->work;
    EftPropShotMgr * __ptr32 __uptr mgr = parent->work;
    EftJDef * __ptr32 __uptr def;

    memset(w, 0, 0x630);
    w->src = src;
    def = src->def;
    w->speed = def->speed;
    w->unk8 = def->scale;
    w->scale = def->scale;
    w->radius = w->unk8;
    w->set = &mgr->set;
    EftEmit_InitState(&mgr->set, w->emit);
    if (EftEmit_HasWidth2(w->set)) {
        w->speed = EftEmit_GetWidth2(w->emit);
        w->flags |= 0x200;
    }
    w->life = EftEmit_GetEndFrames(w->set);
    EftPropShot_InitProp(task);
    if (w->src->def->id == 0x19A) {
        w->flags |= 0x800;
    }
    BtlTask_SetOwnerTag(task, ((src->objId)==0 ? 0x800u : ((unsigned)(src->objId)-2<14) ? ((unsigned)((src->objId)-1)<<20) : 0x1000u));
}


void EftPropShot_Term(EftJTask *task) {
    EftPropShot * __ptr32 __uptr w = task->work;
    EftJSrc * __ptr32 __uptr src = w->src;

    EftEmit_TermState(w->set, w->emit);
    EftPropShot_FreeProp(task);
    if (!(w->flags & 0x800) && src->def->unk4 != 0) {
        EftShot_SetHeldFlagA8(src->objId);
    }
}


void EftPropShot_Update(EftJTask *task) {
    EftJVec pos;
    EftPropShot * __ptr32 __uptr w = task->work;
    EftJSrc * __ptr32 __uptr src = w->src;
    s32 advance = 0;

    memset(&pos, 0, sizeof(pos));
    if (BtlScene_IsCharStopped(src->objId)) {
        return;
    }
    if (src->def->unk4 == 0) {
        EftShot_PlayFireSound(src->objId, src);
    }
    EftEmit_UpdateNodesReq(src, w->node);
    if (!(w->flags & 0x40)) {
        if (EftShot_TestBits(src->objId, 2)) {
            EftAim_GetDir(&w->dir, &w->hand, src->objId);
            if (w->flags & 0x100) {
                BtlCharApi_GetNodePos(src->objId, 0x30, &pos);
                Vec3_Sub(&w->dir, &w->hand, &pos);
                Vec3_Normalize(&w->dir, &w->dir);
            }
            task->state = 0;
            w->flags |= 0x40;
        } else if (EftShot_TestBits(src->objId, 4)) {
            task->state = 0;
            w->flags |= 0x40;
        }
    }
    if (w->flags & 0x40) {
        switch (task->state) {
        case 0:
            if (w->flags & 0x100) {
                BtlCharApi_GetNodePos(src->objId, 0x30, &pos);
                Vec3_Sub(&w->dir, &w->hand, &pos);
                Vec3_Normalize(&w->dir, &w->dir);
            }
            if (EftShot_TestBits(src->objId, 4)) {
                w->flags |= 0x10;
                Vec4_Copy(&w->origin, &w->muzzle);
                Vec4_Copy(&w->head, &w->origin);
                BtlCharApi_GetNodePos(src->objId, 0x11, &w->tail);
                EftAim_GetDirKeep(src, &w->dir, &w->head, src->objId);
                Vec3_Scale(&w->vel, &w->dir, w->speed);
                if (w->flags & 0x800) {
                    BtlCharApi_ObjSetFlag100(src->objId, 1);
                }
                task->state = 1;
            }
            break;
        case 2:
            if (!(w->flags & 0x20)) {
                Vec4_Copy(&w->tail, &w->head);
            }
            if (!(w->src->def->flags & 2)) {
                if (!(w->flags & 0x20)) {
                    if (src->def->homing > 0x0p0f) {
                        EftAim_Home(&w->dir, &w->head, &w->dir, src->objId, w->speed, src->def->homing);
                        Vec3_Scale(&w->vel, &w->dir, w->speed);
                    }
                    Vec3_Add(&w->head, &w->head, &w->vel);
                } else {
                    Vec3_Copy(&w->head, &task->pos);
                }
            }
            if (EftShot_TestBits(src->objId, 8)) {
                w->flags |= 9;
                task->state = 3;
            }
            break;
        case 1:
        case 3:
            advance = 1;
            break;
        }
    }
    if (EftShot_TestBits(src->objId, 0x400)) {
        if (!(w->flags & 8)) {
            w->flags |= 4;
        }
        w->flags |= 1;
    }
    EftPropShot_UpdateParts(src->objId, task, w->set, 0);
    EftPropShot_UpdateProp(task);
    if (src->def->flags & 0x200) {
        EftPropShot_UpdateBlur(task);
    }
    if (advance) {
        task->state++;
    }
    if (w->flags & 1) {
        w->timer += 0x800000p-23f;
    }
    if ((w->flags & 1) && !(w->flags & 2)) {
        if ((w->flags & 0x800) && (w->timer >= w->life || (w->flags & 4))) {
            if (!(w->flags & 0x1000)) {
                if (src->def->unk4 != 0) {
                    EftShot_SetHeldFlagA8(src->objId);
                }
                w->flags |= 0x1000;
            } else if (!BtlCharApi_ObjHasFlags42(src->objId)) {
                w->flags &= ~0x1000;
            }
        }
    }
    if (w->flags & 2) {
        if (w->flags & 0x800) {
            BtlCharApi_ObjSetFlag100(src->objId, 0);
        }
        BtlTask_SetDead(task);
    } else if (w->flags & 1) {
        if (!(w->flags & 0x1000)) {
            if (w->flags & 4) {
                w->flags |= 2;
            } else if (w->timer >= w->life) {
                w->flags |= 2;
            }
        }
    } else if (src->def->flags & 1) {
        if (w->flags & 0x10) {
            EftEmit_UpdateTrailWidth(w->set, w->emit);
            EftPropShot_AddHit(task);
        }
    }
}


void EftPropShot_PostUpdate(EftJTask *task) {
    EftJVec d;
    EftPropShot * __ptr32 __uptr w = task->work;
    EftJSrc * __ptr32 __uptr src = w->src;

    EftPropShot_ShowProp(task);
    if (BtlScene_IsCharStopped(src->objId)) {
        return;
    }
    EftEmit_UpdateAlive(w->set, w->emit);
    if (task->unk4 & 1) {
        EftEmit_MarkKind6(w->set, w->emit);
    }
    if ((u16)(task->hit & 1)) {
        Vec3_Sub(&d, &task->pos, &w->head);
        Vec3_Copy(&w->head, &task->pos);
        Vec3_Add(&w->tail, &w->tail, &d);
        if (!(w->flags & 0x20)) {
            w->flags |= 0x20;
        }
    } else {
        w->flags &= ~0x20;
    }
    if (task->hit & 4) {
        w->flags |= 1;
    }
}


void EftPropShot_Reset(EftJTask *task) {
    EftPropShot * __ptr32 __uptr w = task->work;

    if (!(w->flags & 0x80)) {
        w->flags |= 0x80;
        EftEmit_KillAll(w->set, w->emit);
    }
    BtlTask_SetDead(task);
}


void EftPropShot_Draw(EftJTask *task) {
}



// An absent model entry shares its offset with the next emitter. Do not
// interpret emitter floats as a table of model offsets.
static s32 *PropModel(s32 *pack,int costume){
    if(!pack||pack[0]<1||pack[0]>4096)return 0;
    unsigned start=pack[1]&~3u,end=pack[2]&~3u;
    if(start<4u*(pack[0]+2)||end<=start||end>0x1000000u||end-start<16)return 0;
    s32 *p=(s32*)((u8*)pack+start);
    unsigned size=end-start;
    if(costume>=0){
        if(p[0]<1||p[0]>256||4u*(p[0]+2)>size)return 0;
        int n=costume<p[0]?costume+1:1;
        unsigned a=p[n]&~3u,b=p[n+1]&~3u;
        if(a<4u*(p[0]+2)||b>size||b<=a||b-a<20)return 0;
        p=(s32*)((u8*)p+a);size=b-a;
    }
    if(size<20||p[0]<3||p[0]>4096||4u*(p[0]+2)>size)return 0;
    unsigned prev=4u*(p[0]+2);
    for(int j=1;j<=p[0]+1;j++){
        unsigned off=p[j]&~3u;
        if(off<prev||off>size)return 0;
        prev=off;
    }
    unsigned model=p[3]&~3u;
    if((p[4]&~3u)<model+0x90u||p[model/4]!=0x6c646d70)return 0;
    return p;
}
void EftPropShotMgr_Init(EftJTask *task, EftJSrc *src) {
    EftPropShotMgr * __ptr32 __uptr m = task->work;

    EftShot_Nop(0x328);
    memset(m, 0, 0x328);
    int costume=src->def->id==0x19A?BtlCharApi_GetCostume(src->objId20):-1;
    m->model=PropModel(src->pack,costume);
    if(!m->model){
        extern void Port_Dbg3(const char*,int,int,int,int);
        Port_Dbg3("prop model unavailable effect costume offsets",src->def->id,costume,src->pack[1],src->pack[2]);
    }
    EftEmit_LoadSet(src, &m->set, 0, src->pack, 0, 4);
    BtlTask_CreateChildList(task, 2, 0x630);
}


void EftPropShotMgr_Term(EftJTask *task) {
    EftEmit_FreeSet(&((EftPropShotMgr * __ptr32 __uptr )task->work)->set);
}


void EftPropShotMgr_Update(EftJTask *task) {
    EftEmit_BeginFrame(&((EftPropShotMgr * __ptr32 __uptr )task->work)->set);
}


void EftPropShotMgr_Reset(EftJTask *task) {
}




void EftBlast_AddHit(EftJTask *task) {
    EftBlast * __ptr32 __uptr w = task->work;
    EftJHitRec * __ptr32 __uptr rec = EftHit_GetNew();
    f32 r;

    r = w->radius * EftEmit_GetTrailWidth(w->emit);
    rec->origin = w->origin;
    rec->pos = w->head;
    rec->prev = w->tail;
    rec->vel = w->vel;
    rec->task = task;
    rec->src = w->src;
    switch (w->src->def->shape) {
    case 1: {
        void * __ptr32 __uptr a = EftHitArena_AllocBox();
        void * __ptr32 __uptr b = EftHitArena_AllocBox();

        ColCapsule_Set(a, &w->muzzle, &w->head, r);
        ColCapsule_Set(b, &w->muzzle, &w->tail, r);
        EftHit_SetShapeBoxes(rec, a, b);
        break;
    }
    case 0: {
        void * __ptr32 __uptr a = EftHitArena_AllocSphere();
        void * __ptr32 __uptr b = EftHitArena_AllocSphere();

        ColSphere_Set(a, &w->head, r);
        ColSphere_Set(b, &w->tail, r);
        EftHit_SetShapeSpheres(rec, a, b);
        break;
    }
    default:
        return;
    }
    EftHit_Add(rec);
}


void EftBlast_UpdateBlur(EftJTask *task) {
    EftJVec pos;
    EftBlast * __ptr32 __uptr w = task->work;
    EftJSrc * __ptr32 __uptr src = w->src;

    if (src->def->blurOn != 2) {
        s32 bits[6] = { 2, 4, 8, 0x10, 0x20, 0x40 };
        s32 on = bits[src->def->blurOn];
        s32 off = bits[src->def->blurOff];
        f32 t;
        s32 a;
        s32 b;
        s32 c;

        if (EftShot_TestBits(src->objId, on)) {
            w->flags |= 0x400;
            BtlCharApi_GetNodePos(src->objId, 0x11, &pos);
            EftAim_GetDir(&w->blurDir, &pos, src->objId);
        }
        if (EftShot_TestBits(src->objId, off)) {
            w->blur = 0x0p0f;
            w->flags &= ~0x400;
        }
        if (w->flags & 0x400) {
            w->blur += 0xccccccp-27f;
            if (w->blur > 0x800000p-23f) {
                w->blur = 0x800000p-23f;
            }
        }
        t = w->blur;
        a = t * 0x800000p-18f;
        b = t * 0x800000p-17f;
        c = t * 0x800000p-16f;
        StgBlur_SetColor0Rgba(0, 0x80, 0x80, 0x80, (u8)a);
        StgBlur_SetColor1Rgba(0, 0x80, 0x80, 0x80, (u8)b);
        StgBlur_SetColor2Rgba(0, 0x80, 0x80, 0x80, (u8)c);
        StgBlur_SetColor3Rgba(0, 0x80, 0x80, 0x80, 0x40);
        StgBlur_SetCenter(0, &w->blurDir, 0);
    }
}


void EftBlast_UpdateParts(s32 objId, EftJTask *task, EftJSet *set, s32 mode) {
    EftBlast * __ptr32 __uptr w = task->work;
    s32 g;

    for (g = 0; g < 19; g++) {
        if (*set->mask & (1 << g)) {
            u8 * __ptr32 __uptr info = set->grp[g].info;
            s32 j;




            if (info == 0) {
                static u32 reported[16];
                if ((u32)objId < 16 && !(reported[objId] & (1u << g))) {
                    extern void Port_Dbg3(const char *, int, int, int, int);
                    reported[objId] |= 1u << g;
                    Port_Dbg3("effect missing emitter group (actor/group/mask)", objId, g, *set->mask, 0);
                }
                continue;
            }


            for (j = 0; j < info[1]; j++) {
                s32 res;

                if (mode == 0) {
                    res = EftEmit_GetFlagsFromReq(set, w->emit, objId, g, j, w->flags & 1, w->flags & 4);
                } else {
                    res = EftEmit_GetResetFlags(set, w->emit, g, j);
                }
                if (w->flags & 0x80) {
                    res = 2;
                }
                if (res != 0) {
                    EftEmit_SpawnOwn(set, w->emit, &w->node[0], &w->head, &w->dir, g, j, res, w->drawScale);
                }
            }
        }
    }
}
# 1288 "/src/src/battle/eft_j.c"
# 1 "port/include/mod_big_beam.inc" 1


typedef struct PortBigBeam {
    u32 task,work,original,epoch;
    int redirected,tier,age,limit;


    u8 source[0x50] __attribute__((aligned(16)));
} PortBigBeam;
static PortBigBeam sBigBeam[64];
static u32 sBigBeamEpoch=1;
int Port_BigBeamReturned(void *src){
    extern int Port_BigShotSource(void*),Port_BigDiscSource(void*),Port_BigRushSource(void*);int i;
    for(i=0;i<64;i++)if(sBigBeam[i].task&&sBigBeam[i].epoch==sBigBeamEpoch&&sBigBeam[i].redirected&&src==sBigBeam[i].source)return 1;
    return Port_BigShotSource(src)||Port_BigDiscSource(src)||Port_BigRushSource(src);
}
void Port_BigBeamReset(void){extern void Port_BigShotReset(void),Port_BigDiscReset(void),Port_BigRushReset(void);if(++sBigBeamEpoch==0)sBigBeamEpoch=1;Port_BigShotReset();Port_BigDiscReset();Port_BigRushReset();}
static PortBigBeam *big_beam_find(EftJTask *task){
    int i;for(i=0;i<64;i++)if(sBigBeam[i].task==(u32)task)return &sBigBeam[i];return 0;
}
static void big_beam_register(EftJTask *task){
    extern int Port_BloodReviewEnabled(int);int i;PortBigBeam *b;EftBlast *w=task->work;
    if(!Port_BloodReviewEnabled(1))return;
    b=big_beam_find(task);
    if(!b){for(i=0;i<64&&sBigBeam[i].task;i++);if(i==64)return;b=&sBigBeam[i];}
    memset(b,0,sizeof(*b));b->task=(u32)task;b->work=(u32)w;b->original=(u32)w->src;b->epoch=sBigBeamEpoch;
}
int Port_BigBeamReady(void *ptr){
    PortBigBeam *b=big_beam_find(ptr);EftJTask *task=ptr;EftBlast *w;
    if(!b){extern int Port_BigShotReady(void*),Port_BigDiscReady(void*),Port_BigRushReady(void*);return Port_BigShotReady(ptr)||Port_BigDiscReady(ptr)||Port_BigRushReady(ptr);}
    if(b->redirected||b->epoch!=sBigBeamEpoch||!task||b->work!=(u32)task->work)return 0;
    w=task->work;
    return (w->flags&0x10)&&!(w->flags&3)&&w->speed>0x83126ep-33f&&w->speed<0xfa0000p-14f&&
        (u32)w->src==b->original&&w->src&&w->src->unk4>=2&&w->src->unk4<=4;
}
int Port_BigBeamTry(void *ptr,int defender,void *hit,const void *point){
    extern int Port_BigBeamAccept(int,void*,int);
    extern void BtlCharApi_GetDeflectDir(s32,EftJVec*);
    extern void BtlCharApi_GetNodePos(s32,s32,void*);
    extern void Port_TargetHit(int,int),Port_Dbg3(const char*,int,int,int,int);
    EftJTask *task=ptr;PortBigBeam *b;EftBlast *w;EftJSrc *src,*copy;EftJVec dir;float len;int tier,j,owner;
    const EftJVec *p=point;
    if(!big_beam_find(ptr)){extern int Port_BigShotTry(void*,int,void*,const void*),Port_BigDiscTry(void*,int,void*,const void*),Port_BigRushTry(void*,int,void*,const void*);
        int tier=Port_BigShotTry(ptr,defender,hit,point);if(tier)return tier;
        tier=Port_BigDiscTry(ptr,defender,hit,point);return tier?tier:Port_BigRushTry(ptr,defender,hit,point);}
    if(!Port_BigBeamReady(ptr)||!p||defender<0||defender>=16)return 0;
    if(!(p->x>=-1000000&&p->x<=1000000&&p->y>=-1000000&&p->y<=1000000&&p->z>=-1000000&&p->z<=1000000))return 0;
    b=big_beam_find(task);w=task->work;src=w->src;owner=src->objId;
    if(owner<0||owner>=16||owner==defender)return 0;
    tier=Port_BigBeamAccept(defender,hit,1)?1:Port_BigBeamAccept(defender,hit,2)?2:0;
    if(!tier)return 0;


    for(j=0;j<0x50/4;j++)((u32*)b->source)[j]=((u32*)src)[j];
    copy=(EftJSrc*)b->source;copy->objId=defender;w->src=copy;
    BtlCharApi_GetDeflectDir(defender,&dir);
    if(tier==2){
        EftJVec target;BtlCharApi_GetNodePos(owner,0x11,&target);
        dir.x=target.x-p->x;dir.y=target.y-p->y;dir.z=target.z-p->z;
    }
    len=Port_sqrtf(dir.x*dir.x+dir.y*dir.y+dir.z*dir.z);
    if(!(len>0x83126ep-33f)){dir.x=-w->dir.x;dir.y=-w->dir.y;dir.z=-w->dir.z;len=Port_sqrtf(dir.x*dir.x+dir.y*dir.y+dir.z*dir.z);}
    if(len>0x83126ep-33f){dir.x/=len;dir.y/=len;dir.z/=len;}else{dir.x=0;dir.y=0;dir.z=-1;}
    dir.w=0;w->dir=dir;w->head=*p;w->head.w=1;w->tail=w->head;w->origin=w->head;w->muzzle=w->head;
    w->vel.x=dir.x*w->speed;w->vel.y=dir.y*w->speed;w->vel.z=dir.z*w->speed;w->vel.w=0;
    w->timer=0;w->flags&=~(1|2|4|8|0x20|0x400);task->state=2;



    b->redirected=1;b->tier=tier;b->age=0;
    b->limit=src->def->life>0?src->def->life:180;if(b->limit>600)b->limit=600;
    Port_TargetHit(defender,owner);
    Port_Dbg3("big beam redirected original/new/tier/effect",owner,defender,tier,src->def->id);
    return tier;
}
static int big_beam_step(EftJTask *task){
    PortBigBeam *b=big_beam_find(task);EftBlast *w=task->work;EftJSrc *original;
    if(!b||!b->redirected)return 0;
    if(b->epoch!=sBigBeamEpoch){BtlTask_SetDead(task);return 1;}
    if(BtlScene_IsCharStopped(w->src->objId))return 1;
    original=(EftJSrc*)b->original;
    if(!(w->flags&1)){
        w->tail=w->head;
        if(b->tier==2)EftAim_Home(&w->dir,&w->head,&w->dir,w->src->objId,w->speed,
            w->src->def->homing>0xccccccp-28f?w->src->def->homing:0xccccccp-28f);
        w->vel.x=w->dir.x*w->speed;w->vel.y=w->dir.y*w->speed;w->vel.z=w->dir.z*w->speed;
        w->head.x+=w->vel.x;w->head.y+=w->vel.y;w->head.z+=w->vel.z;
        if(++b->age>=b->limit)w->flags|=1;
    }
    w->node[0]=w->head;w->node[1]=w->tail;


    EftBlast_UpdateParts(original->objId,task,w->set,0);
    if(w->flags&1){float fade=w->life>0&&w->life<=120?w->life:30;if(++w->timer>=fade)BtlTask_SetDead(task);}
    else EftBlast_AddHit(task);
    return 1;
}
static int big_beam_post(EftJTask *task){
    PortBigBeam *b=big_beam_find(task);EftBlast *w=task->work;
    if(!b||!b->redirected)return 0;
    if(!BtlScene_IsCharStopped(w->src->objId)){
        EftEmit_UpdateAlive(w->set,w->emit);
        if((task->unk4&1)||(task->hit&4))w->flags|=1;
    }
    return 1;
}
static EftJSrc *big_beam_original(EftJTask *task,EftJSrc *fallback){
    PortBigBeam *b=big_beam_find(task);return b&&b->redirected?(EftJSrc*)b->original:fallback;
}
static void big_beam_forget(EftJTask *task){PortBigBeam *b=big_beam_find(task);if(b)b->task=0;}
# 1289 "/src/src/battle/eft_j.c" 2

void EftBlast_Init(EftJTask *task, EftJSrc *arg) {
    EftJTask * __ptr32 __uptr parent = BtlTask_GetParent(task);
    EftBlast * __ptr32 __uptr w = task->work;
    EftJSrc * __ptr32 __uptr src = arg;
    EftBlastMgr * __ptr32 __uptr mgr = parent->work;
    EftJDef * __ptr32 __uptr def;

    memset(w, 0, 0x5C0);
    w->src = src;
    def = src->def;
    w->speed = def->speed;
    w->scale = def->scale;
    if (src->def->id == 0x268) {
        f32 ratio = BtlCharApi_GetUnkE5CRatio(src->objId);

        w->ratio = ratio;
        w->scale += ratio * 0x999999p-25f;
        w->flags |= 0x1800;
    }
    if (src->def->id == 0x2CD) {
        f32 ratio = BtlCharApi_GetUnkE60Ratio(src->objId);
        f32 add;

        w->ratio = ratio;
        add = ratio;
        if (add > 0xb33333p-24f) {
            add = 0xb33333p-24f;
        }
        w->flags |= 0x800;
        w->scale = w->scale * 0xccccccp-24f + add;
    }
    w->drawScale = w->scale;
    w->radius = w->scale;
    if (src->def->id == 0x14B) {
        w->flags |= 0x800;
    }
    w->set = &mgr->set;
    EftEmit_InitState(&mgr->set, w->emit);
    if (EftEmit_HasWidth2(w->set)) {
        w->speed = EftEmit_GetWidth2(w->emit) * def->scale;
        w->flags |= 0x200;
    }
    w->life = EftEmit_GetEndFrames(w->set);
    BtlTask_SetOwnerTag(task, ((src->objId)==0 ? 0x800u : ((unsigned)(src->objId)-2<14) ? ((unsigned)((src->objId)-1)<<20) : 0x1000u));

    big_beam_register(task);

}


void EftBlast_Term(EftJTask *task) {
    EftBlast * __ptr32 __uptr w = task->work;
    EftJSrc * __ptr32 __uptr src = w->src;

    src=big_beam_original(task,src);


    EftEmit_TermState(w->set, w->emit);
    if (src->def->unk4 != 0) {
        EftShot_SetHeldFlagA8(src->objId);
    }

    big_beam_forget(task);

}


void EftBlast_Update(EftJTask *task) {
    EftJVec pos;
    EftBlast * __ptr32 __uptr w = task->work;
    EftJSrc * __ptr32 __uptr src = w->src;
    s32 advance = 0;

    if(w->flags&0x20000000){
 extern int Port_OndaLink(int,EftJVec*,EftJVec*);
 if(Port_OndaLink(src->objId,&w->origin,&w->head)){
 {int n;for(n=0;n<18;n++)*(EftJVec * __ptr32 __uptr )((u8 * __ptr32 __uptr )w->node+32+32*n)=w->origin;}w->tail=w->head;
 Vec3_Sub(&w->dir,&w->head,&w->origin);Vec3_Normalize(&w->dir,&w->dir);
 w->drawScale=w->scale=.045f;
 EftBlast_UpdateParts(src->objId,task,w->set,0);return;}
 w->flags&=~0x20000000;w->flags|=5;
 }
 if(big_beam_step(task))return;


    extern int DF35age(int);int a35=DF35age(src->objId);
 if(a35>=0&&a35<14){extern void Port_Dbg3(const char*,int,int,int,int);Port_Dbg3("DF35 beam age state id flags",a35,task->state,src->def->id,w->flags);}
 if(a35<0&&BtlScene_IsCharStopped(src->objId)) {
        return;
    }
    if (src->def->unk4 == 0) {
        EftShot_PlayFireSound(src->objId, src);
    }
    EftEmit_UpdateNodesReq(src, w->node);
    if (!(w->flags & 0x40)) {
        if ((a35>=0?a35<6:EftShot_TestBits(src->objId, 2))) {
            EftAim_GetDir(&w->dir, &w->hand, src->objId);
            if (w->flags & 0x100) {
                BtlCharApi_GetNodePos(src->objId, 0x30, &pos);
                Vec3_Sub(&w->dir, &w->hand, &pos);
                Vec3_Normalize(&w->dir, &w->dir);
            }
            task->state = 0;
            w->flags |= 0x40;
        } else if ((a35>=0?a35>=6:EftShot_TestBits(src->objId, 4))) {
            task->state = 0;
            w->flags |= 0x40;
        }
    }
    if (w->flags & 0x40) {
        switch (task->state) {
        case 0:
            if (!(w->flags & 0x800)) {
                f32 ratio = BtlCharApi_GetUnkE44(src->objId);

                w->ratio = ratio;
                w->drawScale = w->scale * (ratio * 0x800000p-24f + 0x800000p-23f);
                w->radius = w->scale * (ratio * 0x0p0f + 0x800000p-23f);
            }
            if (w->flags & 0x100) {
                BtlCharApi_GetNodePos(src->objId, 0x30, &pos);
                Vec3_Sub(&w->dir, &w->hand, &pos);
                Vec3_Normalize(&w->dir, &w->dir);
            }
            if ((a35>=0?a35>=6:EftShot_TestBits(src->objId, 4))) {
                w->flags |= 0x10;
                Vec4_Copy(&w->origin, &w->muzzle);
                Vec4_Copy(&w->head, &w->origin);
                BtlCharApi_GetNodePos(src->objId, 0x11, &w->tail);
                EftAim_GetDirKeep(src, &w->dir, &w->head, src->objId);
                {
 extern int Port_OndaLaunch(int,EftJVec*,EftJVec*);
 if(src->def->id==324){
 int tag=Port_OndaLaunch(src->objId,&w->head,&w->dir);
 if(tag<0){BtlTask_SetDead(task);return;}
 if(tag==1){w->flags|=0x40000000;w->origin=w->tail=w->muzzle=w->head;}
 }}
 Vec3_Scale(&w->vel, &w->dir, w->speed);
                if (w->flags & 0x1000) {
                    if (w->ratio > 0x0p0f) {
                        w->scale = src->def->scale + w->ratio * 0x999999p-25f * 0x800000p-21f;
                    }
                }
                task->state = 1;
            }
            break;
        case 1:
            advance = 1;
            break;
        case 2:
            if ((w->flags & 0x1000) && w->ratio > 0x0p0f && w->drawScale < w->scale) {
                w->drawScale += 0xccccccp-27f;
                if (w->drawScale > w->scale) {
                    w->drawScale = w->scale;
                }
            }
            if (!(w->flags & 0x20)) {
                Vec4_Copy(&w->tail, &w->head);
            }
            if (!(w->src->def->flags & 2)) {
                if (!(w->flags & 0x20)) {
                    if (src->def->homing > 0x0p0f) {
                        EftAim_Home(&w->dir, &w->head, &w->dir, src->objId, w->speed, src->def->homing);
                        Vec3_Scale(&w->vel, &w->dir, w->speed);
                    }
                    Vec3_Add(&w->head, &w->head, &w->vel);
                } else {
                    Vec3_Copy(&w->head, &task->pos);
                }
            }
            if ((a35>=0?a35>=142:EftShot_TestBits(src->objId, 8))) {
                w->flags |= 9;
                task->state = 3;
            }
            break;
        case 3:
            if (src->def->flags & 0x20) {
                Vec3_Add(&w->head, &w->head, &w->vel);
            }
            break;
        }
    }
    if ((a35>=0?a35>=143:EftShot_TestBits(src->objId, 0x400))) {
        if (!(w->flags & 8)) {
            w->flags |= 4;
        }
        w->flags |= 1;
    }

    {extern s32 Port_StorySkyAim(s32,float*);if(Port_StorySkyAim(src->objId,(float* __ptr32 __uptr )&w->dir))Vec3_Scale(&w->vel,&w->dir,w->speed);}
    {extern void Port_StoryBeamHead(s32,const float*);Port_StoryBeamHead(src->objId,(const float* __ptr32 __uptr )&w->head);}

    if(w->flags&0x40000000)w->muzzle=w->hand=w->origin;
 if(a35>=0){
 BtlCharApi_GetNodePos(src->objId,21,&w->muzzle);
 EftJVec hand35;BtlCharApi_GetNodePos(src->objId,35,&hand35);
 w->muzzle.x=(w->muzzle.x+hand35.x)*.5f;w->muzzle.y=(w->muzzle.y+hand35.y)*.5f;
 w->muzzle.z=(w->muzzle.z+hand35.z)*.5f;
 w->muzzle.z-=.6f;w->hand=w->origin=w->tail=w->muzzle;
 w->dir.x=.048f;w->dir.y=0;w->dir.z=-1;
 float d=a35<6?0:a35<17?(a35-5)*30.f:340;
 w->head=w->muzzle;w->head.z-=d;w->head.x+=d*.048f;w->drawScale=.36f;
 if(a35%10==0){extern void Port_Dbg3(const char*,int,int,int,int);Port_Dbg3("DF35 beam age xyz",a35,(int)w->muzzle.x,(int)w->muzzle.y,(int)w->muzzle.z);}
 }
 EftBlast_UpdateParts(src->objId, task, w->set, 0);
    if (w->flags & 0x10) {
        if (w->flags & 0x200) {
            EftEmit_UpdateWidth2(w->set, w->emit);
            w->speed = EftEmit_GetWidth2(w->emit) * src->def->scale;
            Vec3_Scale(&w->vel, &w->dir, w->speed);
        }
    }
    if (src->def->flags & 0x200) {
        EftBlast_UpdateBlur(task);
    }
    if (advance) {
        task->state++;
    }
    if (w->flags & 1) {
        w->timer += 0x800000p-23f;
    }
    if (w->flags & 2) {
        BtlTask_SetDead(task);
    } else if (w->flags & 1) {
        if (w->flags & 4) {
            w->flags |= 2;
        } else if (w->timer >= w->life) {
            w->flags |= 2;
        }
    } else if (src->def->flags & 1) {
        if (w->flags & 0x10) {
            EftEmit_UpdateTrailWidth(w->set, w->emit);
            if(w->flags&0x40000000){
 extern int Port_OndaAdvance(int,EftJVec*,float);
 if(Port_OndaAdvance(src->objId,&w->head,w->radius*EftEmit_GetTrailWidth(w->emit))){extern int Port_OndaLink(int,EftJVec*,EftJVec*);if(Port_OndaLink(src->objId,&w->origin,&w->head))w->flags|=0x20000000;else w->flags|=5;}
 }else if(a35<0)EftBlast_AddHit(task);
        }
    }
}


void EftBlast_PostUpdate(EftJTask *task) {
    EftJVec d;
    EftBlast * __ptr32 __uptr w = task->work;
    EftJSrc * __ptr32 __uptr src = w->src;

    if(big_beam_post(task))return;


    if (BtlScene_IsCharStopped(src->objId)) {
        return;
    }
    EftEmit_UpdateAlive(w->set, w->emit);
    if (task->unk4 & 1) {
        EftEmit_MarkKind6(w->set, w->emit);
        if (src->def->flags & 0x10000) {
            w->flags &= ~0x10;
        }
        w->flags |= 0x2000;
    } else if (task->unk4 & 4) {
        w->flags |= 0x4000;
    }
    if ((u16)(task->hit & 1)) {
        Vec3_Sub(&d, &task->pos, &w->head);
        Vec3_Copy(&w->head, &task->pos);
        Vec3_Add(&w->tail, &w->tail, &d);
        if (!(w->flags & 0x20)) {
            w->flags |= 0x20;
        }
    } else {
        w->flags &= ~0x20;
    }
    if (task->hit & 4) {
        w->flags |= 1;
    }
}


void EftBlast_Reset(EftJTask *task) {
    EftBlast * __ptr32 __uptr w = task->work;

    if (!(w->flags & 0x80)) {
        w->flags |= 0x80;
        EftEmit_KillAll(w->set, w->emit);
    }
    BtlTask_SetDead(task);
}


void EftBlast_Draw(EftJTask *task) {
}


void EftBlastMgr_Init(EftJTask *task, EftJSrc *src) {
    EftBlastMgr * __ptr32 __uptr m = task->work;

    EftShot_Nop(0x324);
    memset(m, 0, 0x324);
    EftEmit_LoadSet(src, &m->set, 0, src->pack, 0, 4);
    BtlTask_CreateChildList(task, 2, 0x5C0);
}


void EftBlastMgr_Term(EftJTask *task) {
    EftEmit_FreeSet(&((EftBlastMgr * __ptr32 __uptr )task->work)->set);
}


void EftBlastMgr_Update(EftJTask *task) {
    EftEmit_BeginFrame(&((EftBlastMgr * __ptr32 __uptr )task->work)->set);
}


void EftBlastMgr_Reset(EftJTask *task) {
}




void EftShotTech_InitModel(EftJTask *task) {
    EftJTask * __ptr32 __uptr parent = BtlTask_GetParent(task);
    EftJShotMgr * __ptr32 __uptr mgr = parent->work;
    EftJShotTech * __ptr32 __uptr w = task->work;
    EftJShotModel * __ptr32 __uptr model = &w->model;

    model->pack = mgr->modelPack;
    model->objId = EftObj_Create(w->model.arg, model->pack);
    model->unk36 = -1;
    EftObj_SetVisible(model->objId, 0);
    EftObj_Nop(model->objId, 0);
}


void EftShotTech_SetModelPose(EftJTask *task, void *pos, void *angles) {
    Mtx44 m;
    EftJShotTech * __ptr32 __uptr w = task->work;
    EftJShotModel * __ptr32 __uptr model;

    Mtx_StoreIdentity(&m);
    Mtx_ScaleDiagUniform(&m, &m, w->scale);
    model = &w->model;
    Mtx_RotateZXY(&m, &m, angles);
    Mtx_Translate(&m, &m, pos);
    EftObj_SetMtx(model->objId, &m);
    EftObj_SetVisible(model->objId, 1);
}


void EftShotTech_FreeModel(EftJTask *task) {
    EftObj_Destroy(((EftJShotTech * __ptr32 __uptr )task->work)->model.objId);
}


void EftShotTech_CalcDir(EftJTask *task, EftJVec *dir) {
    EftJVec p;
    Mtx44 m;
    EftJShotTech * __ptr32 __uptr w = task->work;
    EftJSrc * __ptr32 __uptr src = w->src;
    s32 opp = BtlCharApi_GetOpponentObjId(src->objId);

    switch (EftEmit_GetHead25(w->mgr)) {
    case 0:
        BtlCharApi_GetNodePos(opp, 3, &p);
        Vec3_Sub(dir, &p, &w->pos);
        dir->w = 0x800000p-23f;
        Vec3_Normalize(dir, dir);
        break;
    case 1:
        BtlCharApi_GetNodePos(src->objId, 0x2E, dir);
        BtlCharApi_GetNodePos(src->objId, 3, &p);
        Vec3_Sub(dir, &p, dir);
        dir->w = 0x800000p-23f;
        Vec3_Normalize(dir, dir);
        break;
    case 2:
        EftAim_GetDir(dir, &w->pos, src->objId);
        break;
    case 3:
        BtlCharApi_GetNodePos(src->objId, 0x22, dir);
        BtlCharApi_GetNodePos(src->objId, 0x23, &p);
        Vec3_Sub(dir, &p, dir);
        dir->w = 0x800000p-23f;
        Vec3_Normalize(dir, dir);
        break;
    case 4:
        BtlCharApi_GetNodePos(src->objId, 0x14, dir);
        BtlCharApi_GetNodePos(src->objId, 0x15, &p);
        Vec3_Sub(dir, &p, dir);
        dir->w = 0x800000p-23f;
        Vec3_Normalize(dir, dir);
        break;
    case 5:
        BtlCharApi_GetNodeMtx(src->objId, 0x36, &m);
        Vec4_Set(dir, -m.m[2][0], -m.m[2][1], -m.m[2][2], 0x800000p-23f);
        Vec3_Normalize(dir, dir);
        break;
    }
    Vec3_Scale(&w->vel, dir, w->speed);
}


EftJShotSlot *EftShotTech_AllocShot(EftJShotTech *w) {
    EftJShotSlot * __ptr32 __uptr slot = w->shots;
    EftJShotSlot * __ptr32 __uptr res = 0;
    s32 i;

    i = 0;
    while (i < 14) {
        i++;
        if (slot->h == 0) {
            res = slot;
            memset(slot, 0, sizeof(EftJShotSlot));
            break;
        }
        slot++;
    }
    return res;
}


void EftShotTech_FireShots(s32 objId, EftJTask *task, s32 evt, s32 kind, s32 evtIdx, f32 scale, f32 speed) {
    EftJVec pos;
    EftJShotArg arg;
    EftJShotTech * __ptr32 __uptr w = task->work;
    EftJSrc * __ptr32 __uptr src = w->src;
    s32 n = 1;
    s32 i;

    if (kind == 1) {
        n = src->def->burst;
        if (n <= 0) {
            n = kind;
        }
    }
    for (i = 0; i < n; i++) {
        EftJShotSlot * __ptr32 __uptr slot = EftShotTech_AllocShot(w);

        if (slot != 0) {
            s32 alt = 0;
            s32 count;

            if ((u8)(EftEmit_GetHead26(w->mgr) & 1)) {
                alt = kind == 4;
            }
            ({ __auto_type __r2l7 = (&pos); __auto_type __r2l8 = (EftShot_GetAttrKind(src->objId, evt)); __auto_type __r2l9 = (src->objId); BtlCharApi_GetNodePos(__r2l9, __r2l8, __r2l7); });
            count = src->def->count;
            arg = (EftJShotArg){
                src, w->mgr, w->nodes, &pos, &w->shotDir, w->shotCount, count, kind, evtIdx, 0, scale, speed
            };
            if (alt) {
                arg.pos = &w->muzzlePos;
                arg.dir = &w->muzzleDir;
            }
            slot->h = EftBlastObj_Create(&arg);
            slot->flags |= 1;
            EftBlastObj_SetNoHit(slot->h, 1);
            if (alt) {
                EftBlastObj_SetFrozen(slot->h, 1);
            }
            w->flags |= 0x40000;
            w->shotCount++;
        }
    }
}


s32 EftShotTech_ReapShots(EftJTask *task) {
    EftJShotTech * __ptr32 __uptr w = task->work;
    s32 alive = 0;
    s32 i;

    for (i = 0; i < 14; i++) {
        EftJShotSlot * __ptr32 __uptr slot = &w->shots[i];

        if (EftBlastObj_IsAlive(slot->h)) {
            alive = 1;
        } else {
            slot->h = 0;
        }
    }
    return alive;
}


s32 EftShotTech_UpdateShots(s32 objId, EftJTask *task) {
    s32 kind = -1;
    EftJShotTech * __ptr32 __uptr w;
    s32 evt = 0;
    s32 evtIdx = 0;
    EftJDef * __ptr32 __uptr def;
    f32 scale;
    f32 speed;
    s32 i;

    w = task->work;
    def = w->src->def;
    scale = w->scale;
    speed = w->speed;
    if (EftShot_TestBits(objId, 2)) {
        kind = 0;
        evt = 2;
        EftShotTech_CalcDir(task, &w->shotDir);
    } else if (EftShot_TestBits(objId, 4)) {
        kind = 1;
        evtIdx = 1;
        evt = 4;
        if (EftShot_TestBits(objId, 0x40)) {
            scale *= 0x999999p-23f;
            speed *= 0xccccccp-24f;
        }
        EftShotTech_CalcDir(task, &w->shotDir);
    } else if (EftShot_TestBits(objId, 0x10)) {
        kind = 3;
        evtIdx = 2;
        evt = 0x10;
        EftShotTech_CalcDir(task, &w->shotDir);
    } else if (EftShot_TestBits(objId, 0x20)) {
        kind = 4;
        evtIdx = 3;
        evt = 0x20;
        EftShotTech_CalcDir(task, &w->shotDir);
    } else if (EftShot_TestBits(objId, 0x40)) {
        kind = 5;
        evtIdx = 4;
        evt = 0x40;
        EftShotTech_CalcDir(task, &w->shotDir);
    }
    if (kind >= 0) {
        if ((EftEmit_GetPhaseMask(w->mgr) >> kind) & 1) {
            EftShotTech_FireShots(objId, task, evt, kind, evtIdx, scale, speed);
        }
    }
    for (i = 0; i < 14; i++) {
        EftJShotSlot * __ptr32 __uptr slot = &w->shots[i];

        if (EftBlastObj_IsAlive(slot->h)) {
            if (!(slot->flags & 8)) {
                if (EftEmit_GetHead26(w->mgr) & 0x10) {
                    EftBlastObj_SetTarget(slot->h, 1, &w->pos);
                }
                if (slot->timer >= def->shotLife) {
                    slot->flags |= 8;
                    EftBlastObj_Stop(slot->h);
                } else {
                    slot->timer += 0x800000p-23f;
                }
            }
            if (w->flags & 1) {
                EftBlastObj_Stop(slot->h);
            }
        }
    }
    return EftShotTech_ReapShots(task);
}


void EftShotTech_UpdateParts(s32 objId, EftJTask *task, EftJSet *set) {
    EftJShotTech * __ptr32 __uptr w = task->work;
    s32 g;

    for (g = 0; g < 19; g++) {
        if (*set->mask & (1 << g)) {
            u8 * __ptr32 __uptr info = set->grp[g].info;
            s32 j;




            if (info == 0) {
                static u32 reported[16];
                if ((u32)objId < 16 && !(reported[objId] & (1u << g))) {
                    extern void Port_Dbg3(const char *, int, int, int, int);
                    reported[objId] |= 1u << g;
                    Port_Dbg3("effect missing emitter group (actor/group/mask)", objId, g, *set->mask, 0);
                }
                continue;
            }


            for (j = 0; j < info[1]; j++) {
                s32 res;
                s32 alt;

                if (w->flags & 0x20000) {
                    if (EftEmit_IsPartDeferred(set, info[0], j)) {
                        continue;
                    }
                }
                res = EftEmit_GetFlagsFromReq(set, w->emit, objId, g, j, w->flags & 1, w->flags & 4);
                if (res != 0) {
                    alt = 0;
                    if ((u8)(EftEmit_GetHead26(w->mgr) & 1)) {
                        alt = set->parts[set->grp[info[0]].base + j].type == 4;
                    }
                    if (alt) {
                        EftEmit_SpawnOwn(set, w->emit, w->nodes, &w->muzzlePos, &w->muzzleDir, g, j, res, w->scale);
                    } else {
                        EftEmit_SpawnOwn(set, w->emit, w->nodes, &w->pos, &w->dir, g, j, res, w->scale);
                    }
                }
            }
        }
    }
}


void EftShotTech_Start(EftJTask *task, s32 evt) {
    EftJShotTech * __ptr32 __uptr w = task->work;
    EftJSrc * __ptr32 __uptr src = w->src;

    if (w->flags & 0x2000) {
        if (EftShot_TestBits(src->objId, 0x10)) {
            w->flags |= 0x4000;
        }
        w->node = 0x15;
    } else {
        w->node = EftShot_GetAttrKind(src->objId, evt);
    }
    BtlCharApi_GetNodePos(src->objId, w->node, &w->start);
    Vec4_Copy(&w->unk5A0, &w->start);
    Vec4_Copy(&w->pos, &w->unk5A0);
    Vec4_Copy(&w->prev, &w->pos);
    EftShotTech_CalcDir(task, &w->dir);
}


void EftShotTech_UpdateFlash(EftJTask *task) {
    EftJFlashArg arg;
    EftJSrc * __ptr32 __uptr src = ((EftJShotTech * __ptr32 __uptr )task->work)->src;
    s32 opp = BtlCharApi_GetOpponentObjId(src->objId);

    if (!(src->def->flags & 0x400000) && EftShot_TestBits(opp, 0x40)) {
        arg = (EftJFlashArg){ { 0xff0000p-16f, 0xff0000p-16f, 0xff0000p-16f, 0xff0000p-16f }, 0x800000p-24f, 0, 0x800000p-23f, src->objId, 0 };
        if (src->def->id == 0x27C) {
            arg.unk20 = 1;
        }
        EftFlash_Start(&arg);
    }
}


void EftShotTech_UpdateNodeFx(EftJTask *task) {
    EftJSrc * __ptr32 __uptr src = ((EftJShotTech * __ptr32 __uptr )task->work)->src;
    s32 opp = BtlCharApi_GetOpponentObjId(src->objId);

    if (EftShot_TestBits(opp, 0x40)) {
        s32 init[10] = { 0x47, 0, 0x47, 3, 0x47, 0xA, 0x47, 0xE, 0x47, 0x15 };

        EftDelaySe_Start(src->objId, init, 5);
    }
}


void EftShotTech_UpdateBlur(EftJTask *task) {
    EftJVec pos;
    EftJShotTech * __ptr32 __uptr w = task->work;
    EftJSrc * __ptr32 __uptr src = w->src;
    s32 opp = BtlCharApi_GetOpponentObjId(src->objId);
    f32 t;
    s32 a;
    s32 b;
    s32 c;

    if (src->def->flags & 0x200) {
        if (EftShot_TestBits(opp, 0x10)) {
            w->flags |= 0x400;
            BtlCharApi_GetNodePos(src->objId, 0x11, &pos);
            EftAim_GetDir(&w->blurDir, &pos, src->objId);
        }
        if (EftShot_TestBits(opp, 0x20)) {
            w->blur = 0x0p0f;
            w->flags &= ~0x400;
        }
        if (w->flags & 0x400) {
            w->blur += 0xccccccp-27f;
            if (w->blur > 0x800000p-23f) {
                w->blur = 0x800000p-23f;
            }
        }
    }
    t = w->blur;
    a = t * 0x800000p-20f;
    b = t * 0x800000p-18f;
    c = t * 0x800000p-16f;
    StgBlur_SetColor0Rgba(0, 0x80, 0x80, 0x80, (u8)a);
    StgBlur_SetColor1Rgba(0, 0x80, 0x80, 0x80, (u8)b);
    StgBlur_SetColor2Rgba(0, 0x80, 0x80, 0x80, (u8)c);
    StgBlur_SetColor3Rgba(0, 0x80, 0x80, 0x80, 0x40);
    StgBlur_SetCenter(0, &w->blurDir, 0);
}


void EftShotTech_UpdateSubs(EftJTask *task) {
    EftJShotTech * __ptr32 __uptr w = task->work;
    EftJSrc * __ptr32 __uptr src = w->src;
    s32 opp = BtlCharApi_GetOpponentObjId(src->objId);

    if (EftShot_TestBits(opp, 0x80)) {
        s32 n = w->subCount;
        EftJDef * __ptr32 __uptr def = src->def;
        s32 kind = def->subKind[n];
        s32 subArg = def->subArg;
        f32 angle = EftMath_WrapAngle(def->subAngle[n] * 0xc90fdap-22f / 0xb40000p-16f);

        if (kind >= 0) {
            w->subs[n] = EftStreak_Start(src->objId, kind, subArg, angle);
            w->flags |= 0x80000;
        }
        w->subCount++;
    }
    if (EftShot_TestBits(opp, 0x100)) {
        s32 i = w->subCount - 1;

        if (i < 0) {
            i = 0;
        }
        if (w->flags & 0x80000) {
            EftStreak_Stop(w->subs[i]);
            w->subs[i] = 0;
            w->flags &= ~0x80000;
        }
    }
}
