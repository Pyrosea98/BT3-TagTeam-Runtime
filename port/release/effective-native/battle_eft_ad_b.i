# 1 "/src/src/battle/eft_ad_b.c"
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
# 1 "/src/src/battle/eft_ad_b.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/battle/eft_ad_b.c" 2
# 1 "include/battle/eft_ad.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/eft_ad.h" 2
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
# 6 "include/battle/eft_ad.h" 2
# 18 "include/battle/eft_ad.h"
typedef struct EftAdVec {
    f32 x, y, z, w;
} __attribute__((aligned(16))) EftAdVec;


typedef struct EftAdTask {
               u8 flags;
               u8 unk1[0x27];
               void * __ptr32 __uptr * __ptr32 __uptr cls;
               u8 unk2C[0xC];
               void * __ptr32 __uptr work;
} EftAdTask;


typedef struct EftAdTex {
               u64 tex0;
               u64 unk8;
} EftAdTex;


typedef struct EftAdScr {
    s32 x, y, z, w;
} __attribute__((aligned(16))) EftAdScr;


typedef struct EftAdTexSet {
                EftAdTex entry[32];
                s32 count;
                s32 unk204;
} EftAdTexSet;
# 56 "include/battle/eft_ad.h"
typedef struct EftZapNode {
               Vec4 pos;
               u8 unk10[0x10];
               s32 flags;
               struct EftZapNode * __ptr32 __uptr next;
               struct EftZapNode * __ptr32 __uptr prev;
               s32 pad2C;
} EftZapNode;




typedef struct EftZapLine {
                u8 unk0[0x30];
                Vec4 pos;
                u8 unk40[0xD8];
                EftZapNode * __ptr32 __uptr head;
                EftZapNode * __ptr32 __uptr tail;
} EftZapLine;


typedef struct EftZapMgr {
                 void * __ptr32 __uptr tasks;
                 u8 unk4[0x17CC];
                 EftZapNode nodes[35];
                 u8 unk1E60[0x41];
                 u8 nodeCur;
} EftZapMgr;


typedef struct EftZapTexObj {
                EftAdTex entry[16];
                s32 unk100;
                u32 loaded;
} EftZapTexObj;


typedef struct EftZapPrm {
               u8 unk0[0xB4];
               s32 flags;
} EftZapPrm;


typedef struct EftZapKeys {
                Vec4 a[3];
                Vec4 b[3];
                Vec4 c[3];
                Vec4 d[3];
                f32 e[3][2];
                f32 f[3][2];
                f32 g[3][2];
                f32 h[3];
                f32 i[3];
                f32 j[3];
} EftZapKeys;


typedef struct EftZapArg {
               EftZapPrm * __ptr32 __uptr prm;
               EftZapKeys * __ptr32 __uptr keys;
               EftZapTexObj * __ptr32 __uptr tex;
               s32 padC;
               Vec4 dir;
               Vec4 pos;
               f32 size;
               f32 rate;
               s32 unk38;
               s32 objId;
               u8 unk40;
               u8 pad41[0xF];
} EftZapArg;


typedef struct EftZap {
                u8 unk0[8];
                EftAdTex texPair[2];
                u8 unk28[8];
                EftZapArg arg;
                u8 unk80[0x10];
                Vec4 curA;
                Vec4 unkA0;
                Vec4 curB;
                Vec4 unkC0;
                Vec4 curC;
                Vec4 unkE0;
                Vec4 curD;
                Vec4 unk100;
                f32 curE[2];
                f32 unk118[2];
                f32 curF[2];
                f32 unk128[2];
                f32 curG[2];
                f32 unk138[2];
                f32 curH;
                f32 unk144;
                f32 curI;
                f32 unk14C;
                f32 curJ;
                u8 unk154[0xC];
                f32 delay;
                f32 fadeDelay;
                f32 fadeTime;
                f32 fade;
                f32 unk170;
                f32 rateFrames;
                u8 texIdx;
                u8 pad179[3];
                s32 flags;
} EftZap;
# 174 "include/battle/eft_ad.h"
void EftZap_LoadKey(EftZap *w, s32 idx);
s32 EftZap_AddNode(EftZapLine *chain);
void EftZap_SetTexPair(EftZap *w, EftAdTex *tbl, s32 a, s32 b);
void EftZap_LoadTex(EftZap *w);
void *EftZap_Create(EftZapArg *arg);
void EftZap_Kill(EftAdTask *task);
void EftZap_Stop(EftAdTask *task);
void EftZap_SetPos(EftAdTask *task, EftAdVec pos);
void EftZap_WarpPos(EftAdTask *task, EftAdVec pos);
void EftZap_SetDir(EftAdTask *task, EftAdVec dir);
void EftZap_SetSize(EftAdTask *task, f32 size);
void EftZap_SetRate(EftAdTask *task, f32 rate);
s32 EftZap_SetTex(EftAdTask *task, EftZapTexObj *tex, s32 a, s32 b);
void EftZap_SetDelay(EftAdTask *task, s32 frames);
void EftZap_SetFadeDelay(EftAdTask *task, s32 frames);
void EftZap_SetFadeTime(EftAdTask *task, s32 frames);
s32 EftZap_SetFlag20000(EftAdTask *task);
s32 EftZap_SetUnk40(EftAdTask *task, s32 value);
s32 EftZap_IsAlive(EftAdTask *task);




typedef struct EftShockRes {
                void * __ptr32 __uptr pack;
                void * __ptr32 __uptr anim;
                void * __ptr32 __uptr texData;
                s32 padC;
                EftAdTexSet tex;
} EftShockRes;


typedef struct EftShockMgr {
               EftShockRes * __ptr32 __uptr res;
} EftShockMgr;


typedef struct EftShock {
               Vec4 pos;
               s32 objId;
               void * __ptr32 __uptr part[2];
               s32 flags;
               s16 count;
               s16 timer;
               u8 pad24[0xC];
} EftShock;





void *EftShock_Start(s32 *arg);




typedef struct EftMeshGroup {
               s32 numTris;
               s32 unk4;
               s32 firstTri;
               s32 unkC;
} EftMeshGroup;

typedef struct EftMeshTri {
               s32 v[3];
               s32 tex;
} EftMeshTri;

typedef struct EftMeshVtx {
               Vec4 pos;
               Vec4 color;
               Vec4 uv;
} EftMeshVtx;

typedef struct EftMeshData {
               s32 unk0;
               s32 numGroups;
               s32 trisOfs;
               s32 vtxOfs;
               EftMeshGroup groups[1];
} EftMeshData;


typedef struct EftMesh {
               Mtx44 mtx;
               u8 r, g, b, a;
               s32 blend;
               EftAdTex * __ptr32 __uptr tex;
               s32 pad4C;
               Vec4 uvOfs;
               f32 uvScale;
               s32 texBase;
               s32 flags;
               s32 zOfs;
               s32 type;
               s32 objId;
               EftMeshData * __ptr32 __uptr data;
               EftMeshGroup * __ptr32 __uptr groups;
               EftMeshTri * __ptr32 __uptr tris;
               EftMeshVtx * __ptr32 __uptr verts;
               u8 pad88[8];
} __attribute__((aligned(16))) EftMesh;






void EftMesh_Init(EftMesh *mesh, EftMeshData *data);
void EftMesh_SetTex(EftMesh *mesh, EftAdTex *tex);
void EftMesh_SetMtx(EftMesh *mesh, Mtx44 *m);
void EftMesh_Copy(EftMesh *dst, EftMesh *src);
void EftMesh_SetLayer(EftMesh *mesh, s32 blend);
void EftMesh_SetTexBase(EftMesh *mesh, s32 base);
void EftMesh_SetClip(EftMesh *mesh, s32 on);
void EftMesh_SetRepeat(EftMesh *mesh, s32 on);
void EftMesh_SetFlag2(EftMesh *mesh, s32 on);
void EftMesh_SetZFlip(EftMesh *mesh, s32 on);
void EftMesh_SetZOfs(EftMesh *mesh, s32 ofs);
void EftMesh_SetUvOfs(EftMesh *mesh, f32 u, f32 v);
void EftMesh_SetUvScale(EftMesh *mesh, f32 scale);
void EftMesh_SetColor(EftMesh *mesh, u8 r, u8 g, u8 b, u8 a);
void EftMesh_SetOwner(EftMesh *mesh, s32 objId, s32 type);
void EftMesh_Draw(EftMesh *mesh);
void EftMesh_DrawNow(EftMesh *mesh, s32 abe);





typedef struct EftObjRes {
               void * __ptr32 __uptr model;
               s32 size;
               u8 unk8[0x28];
} EftObjRes;

s32 EftObj_Create(EftObjRes *res, void *model);
s32 EftObj_Destroy(s32 id);
void EftObj_SetPos(s32 id, Vec4 *pos);
void EftObj_UpdateMtx(s32 id);
void EftObj_PlayAnim(s32 id, s32 anim, s32 mode);
s32 EftObj_IsAnimPlaying(s32 id);
void EftObj_SetRot(s32 id, Vec4 *rot);
void EftObj_SetMtx(s32 id, Mtx44 *m);
void EftObj_SetVisible(s32 id, s32 on);
void EftObj_Nop(void);
# 3 "/src/src/battle/eft_ad_b.c" 2
# 14 "/src/src/battle/eft_ad_b.c"
typedef struct EftAdView {
                u8 unk0[0x140];
                Mtx44 world2screen;
} EftAdView;


typedef struct EftAdObj {
                u8 unk0[0x950];
                Vec4 pos;
                Vec4 rot;
                u8 unk970[0xD0];
                u32 flags;
} EftAdObj;


typedef struct EftAdOtPrim {
    u32 tag;
    void * __ptr32 __uptr next;
} EftAdOtPrim;

typedef struct EftAdOtEntry {
    EftAdOtPrim * __ptr32 __uptr head;
    EftAdOtPrim * __ptr32 __uptr tail;
} EftAdOtEntry;

typedef struct EftAdOtSlot {
    EftAdOtEntry layer[2];
} EftAdOtSlot;

typedef struct EftAdXyzf {
    u64 x : 16;
    u64 y : 16;
    u64 z : 24;
    u64 f : 8;
} EftAdXyzf;

typedef struct EftAdRgbaq {
    u8 r, g, b, a;
    f32 q;
} EftAdRgbaq;

typedef struct EftAdSt {
    f32 s, t;
} EftAdSt;


typedef struct EftMeshClampPkt {
               u32 dmaTag;
               void * __ptr32 __uptr next;
               u32 vif0;
               u32 vif1;
               u64 gifTag;
               u64 regs;
               u64 data0;
               u64 addr0;
               u64 data1;
               u64 addr1;
} EftMeshClampPkt;


typedef struct EftMeshTexTriPkt {
               u32 dmaTag;
               void * __ptr32 __uptr next;
               u32 vif0;
               u32 vif1;
               u64 gifTag;
               u64 regs;
               u64 prim;
               u64 tex0;
               struct {
        EftAdRgbaq rgbaq;
        EftAdSt st;
        EftAdXyzf xyz;
    } v[3];
               u64 nop;
} EftMeshTexTriPkt;


typedef struct EftMeshTriPkt {
               u32 dmaTag;
               void * __ptr32 __uptr next;
               u32 vif0;
               u32 vif1;
               u64 gifTag;
               u64 regs;
               u64 prim;
               struct {
        EftAdRgbaq rgbaq;
        EftAdXyzf xyz;
    } v[3];
               u64 nop;
} EftMeshTriPkt;

extern u8 * __ptr32 __uptr gOtCur;
extern EftAdOtSlot * __ptr32 __uptr gOtZ;
extern void *memcpy(void *dst, const void *src, u32 n);
extern u8 *Dma_BeginDirect(void);
extern void Dma_EndDirect(u8 *end);

extern EftAdView * __ptr32 __uptr gBtlCamView;

extern void *memset(void *dst, s32 c, u32 n);
extern void Vec4_Copy(Vec4 *dst, Vec4 *src);
extern void Vec4_Add(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec4_Scale(Vec4 *dst, Vec4 *src, f32 s);
extern void Mtx_StoreIdentity(Mtx44 *m);
extern void Mtx_MulVec4(Vec4 *dst, Mtx44 *m, Vec4 *v);
extern void Mtx_Copy(Mtx44 *dst, Mtx44 *src);
extern void Vu0Cur_Push(void);
extern void Vu0Cur_LoadMtx(Mtx44 *m);
extern void Vu0Cur_Pop(void);
extern void Vec4_Mul(Vec4 *dst, Vec4 *a, Vec4 *b);
extern s32 Vu0Cur_ProjectPointsStq(EftAdScr *xyz, Vec4 *stq, Vec4 *pos, Vec4 *uv, s32 n);
extern EftAdVec *EftGfx_GetClipPlanes(void);
extern s32 ClipPoly_ClipPlane(void *poly, EftAdVec *plane, s32 count);
extern void ClipPoly_ProjectCur(EftAdScr *scr, EftAdVec *stq, void *poly, s32 count);
extern s32 BtlScene_IsEffectHidden(s32 objId, s32 type);
extern s32 BtlObj_Create(s32 type, void *res, s32 active);
extern s32 BtlObj_Destroy(s32 id);
extern EftAdObj *BtlObj_Get(s32 id);
extern void BtlObjXf_Update(EftAdObj *obj);
extern void BtlObjAnim_PlayModel(EftAdObj *obj, s32 anim, s32 mode);
extern s32 BtlObjAnim_GetMode(EftAdObj *obj);
extern void BtlObjXf_SetMtx(EftAdObj *obj, Mtx44 *m);


typedef struct EftMeshOut {
               Vec4 pos;
               Vec4 uv;
               Vec4 color;
} EftMeshOut;

s32 EftMesh_IsOffScreen(EftAdScr p);
void EftMesh_DrawTriClip(EftMeshOut *v, s32 hasTex, s32 blend, s32 flag1, s32 flag2, s32 zflip, u64 tex0, s32 zOfs);
void EftMesh_DrawNowTriClip(EftMeshOut *v, u64 tex0, s32 abe);
void EftMesh_QueueTri(EftAdScr *p0, EftAdScr *p1, EftAdScr *p2, EftAdVec *c0, EftAdVec *c1, EftAdVec *c2,
                      EftAdVec *t0, EftAdVec *t1, EftAdVec *t2, s32 flag1, s32 flag2, s32 hasTex, s32 blend, s32 z,
                      u64 tex0);
void EftMesh_SendTri(EftAdScr *p0, EftAdScr *p1, EftAdScr *p2, EftAdVec *c0, EftAdVec *c1, EftAdVec *c2,
                     EftAdVec *t0, EftAdVec *t1, EftAdVec *t2, u64 tex0, s32 abe);
void EftMesh_DrawClip(EftMesh *mesh);
void EftMesh_DrawNowClip(EftMesh *mesh, s32 abe);
void EftMesh_DrawPlain(EftMesh *mesh);
void EftMesh_DrawNowPlain(EftMesh *mesh, s32 abe);


void EftMesh_Init(EftMesh *mesh, EftMeshData *data) {
    memset(mesh, 0, sizeof(EftMesh));
    mesh->data = data;
    mesh->groups = data->groups;
    mesh->tris = (EftMeshTri * __ptr32 __uptr )((u8 * __ptr32 __uptr )data + data->trisOfs);
    mesh->verts = (EftMeshVtx * __ptr32 __uptr )((u8 * __ptr32 __uptr )data + data->vtxOfs);
    mesh->r = 0x80;
    mesh->g = 0x80;
    mesh->b = 0x80;
    mesh->a = 0x80;
    mesh->uvScale = 0x800000p-23f;
    mesh->type = -1;
    mesh->objId = -1;
    Mtx_StoreIdentity(&mesh->mtx);
}


void EftMesh_SetTex(EftMesh *mesh, EftAdTex *tex) {
    mesh->tex = tex;
}


void EftMesh_SetMtx(EftMesh *mesh, Mtx44 *m) {
    Mtx_Copy(&mesh->mtx, m);
}


void EftMesh_Copy(EftMesh *dst, EftMesh *src) {
    *dst = *src;
}



void EftMesh_SetLayer(EftMesh *mesh, s32 blend) {
    mesh->blend = blend;
}


void EftMesh_SetTexBase(EftMesh *mesh, s32 base) {
    mesh->texBase = base;
}


void EftMesh_SetClip(EftMesh *mesh, s32 on) {
    mesh->flags &= ~8;
    if (on) {
        mesh->flags |= 8;
    }
}


void EftMesh_SetRepeat(EftMesh *mesh, s32 on) {
    mesh->flags &= ~1;
    if (on) {
        mesh->flags |= 1;
    }
}


void EftMesh_SetFlag2(EftMesh *mesh, s32 on) {
    mesh->flags &= ~2;
    if (on) {
        mesh->flags |= 2;
    }
}


void EftMesh_SetZFlip(EftMesh *mesh, s32 on) {
    mesh->flags &= ~4;
    if (on) {
        mesh->flags |= 4;
    }
}


void EftMesh_SetZOfs(EftMesh *mesh, s32 ofs) {
    mesh->zOfs = ofs;
}


void EftMesh_SetUvOfs(EftMesh *mesh, f32 u, f32 v) {
    mesh->uvOfs.x = u;
    mesh->uvOfs.y = v;
    mesh->uvOfs.z = 0x800000p-23f;
    mesh->uvOfs.w = 0x0p0f;
}


void EftMesh_SetUvScale(EftMesh *mesh, f32 scale) {
    mesh->uvScale = scale;
}


void EftMesh_SetColor(EftMesh *mesh, u8 r, u8 g, u8 b, u8 a) {
    mesh->r = r;
    mesh->g = g;
    mesh->b = b;
    mesh->a = a;
}


void EftMesh_SetOwner(EftMesh *mesh, s32 objId, s32 type) {
    mesh->objId = objId;
    mesh->type = type;
}


void EftMesh_Draw(EftMesh *mesh) {
    if (mesh->type >= 0 && BtlScene_IsEffectHidden(mesh->objId, mesh->type)) {
        return;
    }
    if (mesh->flags & 8) {
        EftMesh_DrawClip(mesh);
    } else {
        EftMesh_DrawPlain(mesh);
    }
}


void EftMesh_DrawNow(EftMesh *mesh, s32 abe) {
    if (mesh->type >= 0 && BtlScene_IsEffectHidden(mesh->objId, mesh->type)) {
        return;
    }
    if (mesh->flags & 8) {
        EftMesh_DrawNowClip(mesh, abe);
    } else {
        EftMesh_DrawNowPlain(mesh, abe);
    }
}


void EftMesh_DrawClip(EftMesh *mesh) {
    EftMeshOut v[9];
    EftAdVec color;
    EftAdVec ofs;
    EftMeshTri * __ptr32 __uptr tris;
    EftAdTex * __ptr32 __uptr tex;
    s32 blend;
    s32 zOfs;
    s32 flag1;
    s32 flag2;
    s32 zflip;
    u64 tex0 = 0;
    s32 n;
    s32 g;
    s32 i;
    EftMeshGroup * __ptr32 __uptr group;
    EftMeshVtx * __ptr32 __uptr verts;
    EftMeshTri * __ptr32 __uptr tri;
    EftMeshVtx * __ptr32 __uptr a;
    EftMeshVtx * __ptr32 __uptr b;
    EftMeshVtx * __ptr32 __uptr c;
    s32 hasTex;
    f32 scale;

    color.x = mesh->r * 0x800000p-30f;
    color.y = mesh->g * 0x800000p-30f;
    color.z = mesh->b * 0x800000p-30f;
    color.w = mesh->a * 0x800000p-30f;
    ofs.x = mesh->uvOfs.x;
    ofs.y = mesh->uvOfs.y;
    ofs.z = 0x0p0f;
    ofs.w = 0x0p0f;
    flag1 = 0;
    if (mesh->flags & 1) {
        flag1 = 1;
    }
    flag2 = (mesh->flags >> 1) & 1;
    zflip = (mesh->flags >> 2) & 1;
    n = mesh->data->numGroups;
    group = mesh->groups;
    tris = mesh->tris;
    verts = mesh->verts;
    tex = mesh->tex;
    blend = mesh->blend;
    zOfs = mesh->zOfs;
    scale = mesh->uvScale;
    Vu0Cur_Push();
    Vu0Cur_LoadMtx(&gBtlCamView->world2screen);
    for (g = 0; g < n; g++) {
        tri = &tris[group->firstTri];
        for (i = 0; i < group->numTris; i++) {
            a = &verts[tri->v[0]];
            b = &verts[tri->v[1]];
            c = &verts[tri->v[2]];
            Mtx_MulVec4(&v[0].pos, &mesh->mtx, &a->pos);
            Mtx_MulVec4(&v[1].pos, &mesh->mtx, &b->pos);
            Mtx_MulVec4(&v[2].pos, &mesh->mtx, &c->pos);
            Vec4_Scale(&v[0].uv, &a->uv, scale);
            Vec4_Scale(&v[1].uv, &b->uv, scale);
            Vec4_Scale(&v[2].uv, &c->uv, scale);
            Vec4_Add(&v[0].uv, &v[0].uv, (Vec4 * __ptr32 __uptr )&ofs);
            Vec4_Add(&v[1].uv, &v[1].uv, (Vec4 * __ptr32 __uptr )&ofs);
            Vec4_Add(&v[2].uv, &v[2].uv, (Vec4 * __ptr32 __uptr )&ofs);
            Vec4_Mul(&v[0].color, &a->color, (Vec4 * __ptr32 __uptr )&color);
            Vec4_Mul(&v[1].color, &b->color, (Vec4 * __ptr32 __uptr )&color);
            Vec4_Mul(&v[2].color, &c->color, (Vec4 * __ptr32 __uptr )&color);
            hasTex = 0;
            if (tri->tex >= 0 && tex != 0) {
                tex0 = *(u64 * __ptr32 __uptr )((u8 * __ptr32 __uptr )tex + ((tri->tex + mesh->texBase) << 4));
                hasTex = 1;
            }
            tri++;
            v[0].uv.z = 0x800000p-23f;
            v[0].uv.w = 0x0p0f;
            v[1].uv.z = 0x800000p-23f;
            v[1].uv.w = 0x0p0f;
            v[2].uv.z = 0x800000p-23f;
            v[2].uv.w = 0x0p0f;
            EftMesh_DrawTriClip(v, hasTex, blend, flag1, flag2, zflip, tex0, zOfs);
        }
        group++;
    }
    Vu0Cur_Pop();
}


void EftMesh_DrawNowClip(EftMesh *mesh, s32 abe) {
    EftMeshOut v[9];
    EftAdVec color;
    EftAdVec ofs;
    EftMeshTri * __ptr32 __uptr tris;
    EftAdTex * __ptr32 __uptr tex;
    s32 n;
    s32 g;
    s32 i;
    EftMeshGroup * __ptr32 __uptr group;
    EftMeshVtx * __ptr32 __uptr verts;
    EftMeshTri * __ptr32 __uptr tri;
    EftMeshVtx * __ptr32 __uptr a;
    EftMeshVtx * __ptr32 __uptr b;
    EftMeshVtx * __ptr32 __uptr c;
    u64 tex0;
    f32 scale;

    color.x = mesh->r * 0x800000p-30f;
    color.y = mesh->g * 0x800000p-30f;
    color.z = mesh->b * 0x800000p-30f;
    color.w = mesh->a * 0x800000p-30f;
    ofs.x = mesh->uvOfs.x;
    ofs.y = mesh->uvOfs.y;
    ofs.z = 0x0p0f;
    ofs.w = 0x0p0f;
    n = mesh->data->numGroups;
    group = mesh->groups;
    tris = mesh->tris;
    verts = mesh->verts;
    tex = mesh->tex;
    scale = mesh->uvScale;
    Vu0Cur_Push();
    Vu0Cur_LoadMtx(&gBtlCamView->world2screen);
    for (g = 0; g < n; g++) {
        tri = &tris[group->firstTri];
        for (i = 0; i < group->numTris; i++) {
            a = &verts[tri->v[0]];
            b = &verts[tri->v[1]];
            c = &verts[tri->v[2]];
            Mtx_MulVec4(&v[0].pos, &mesh->mtx, &a->pos);
            Mtx_MulVec4(&v[1].pos, &mesh->mtx, &b->pos);
            Mtx_MulVec4(&v[2].pos, &mesh->mtx, &c->pos);
            Vec4_Scale(&v[0].uv, &a->uv, scale);
            Vec4_Scale(&v[1].uv, &b->uv, scale);
            Vec4_Scale(&v[2].uv, &c->uv, scale);
            Vec4_Add(&v[0].uv, &v[0].uv, (Vec4 * __ptr32 __uptr )&ofs);
            Vec4_Add(&v[1].uv, &v[1].uv, (Vec4 * __ptr32 __uptr )&ofs);
            Vec4_Add(&v[2].uv, &v[2].uv, (Vec4 * __ptr32 __uptr )&ofs);
            Vec4_Mul(&v[0].color, &a->color, (Vec4 * __ptr32 __uptr )&color);
            Vec4_Mul(&v[1].color, &b->color, (Vec4 * __ptr32 __uptr )&color);
            Vec4_Mul(&v[2].color, &c->color, (Vec4 * __ptr32 __uptr )&color);
            tex0 = *(u64 * __ptr32 __uptr )((u8 * __ptr32 __uptr )tex + ((tri->tex + mesh->texBase) << 4));
            tri++;
            v[0].uv.z = 0x800000p-23f;
            v[0].uv.w = 0x0p0f;
            v[1].uv.z = 0x800000p-23f;
            v[1].uv.w = 0x0p0f;
            v[2].uv.z = 0x800000p-23f;
            v[2].uv.w = 0x0p0f;
            EftMesh_DrawNowTriClip(v, tex0, abe);
        }
        group++;
    }
    Vu0Cur_Pop();
}



void EftMesh_DrawPlain(EftMesh *mesh) {
    EftAdScr scr[3];
    EftAdVec col[3];
    EftAdVec color;
    EftAdVec pos[3];
    EftAdVec uv[3];
    EftAdVec stq[3];
    EftAdVec ofs;
    EftMeshTri * __ptr32 __uptr tris;
    EftAdTex * __ptr32 __uptr tex;
    s32 blend;
    s32 zOfs;
    s32 flag1;
    s32 flag2;
    s32 zflip;
    u64 tex0 = 0;
    s32 n;
    s32 g;
    s32 i;
    EftMeshGroup * __ptr32 __uptr group;
    EftMeshVtx * __ptr32 __uptr verts;
    EftMeshTri * __ptr32 __uptr tri;
    EftMeshVtx * __ptr32 __uptr a;
    EftMeshVtx * __ptr32 __uptr b;
    EftMeshVtx * __ptr32 __uptr c;
    s32 hasTex;
    s32 z;
    f32 scale;

    color.x = mesh->r * 0x800000p-30f;
    color.y = mesh->g * 0x800000p-30f;
    color.z = mesh->b * 0x800000p-30f;
    color.w = mesh->a * 0x800000p-30f;
    ofs.x = mesh->uvOfs.x;
    ofs.y = mesh->uvOfs.y;
    ofs.z = 0x0p0f;
    ofs.w = 0x0p0f;
    flag1 = 0;
    if (mesh->flags & 1) {
        flag1 = 1;
    }
    flag2 = (mesh->flags >> 1) & 1;
    zflip = (mesh->flags >> 2) & 1;
    n = mesh->data->numGroups;
    group = mesh->groups;
    tris = mesh->tris;
    verts = mesh->verts;
    tex = mesh->tex;
    blend = mesh->blend;
    zOfs = mesh->zOfs;
    scale = mesh->uvScale;
    Vu0Cur_Push();
    Vu0Cur_LoadMtx(&gBtlCamView->world2screen);
    for (g = 0; g < n; g++) {
        tri = &tris[group->firstTri];
        for (i = 0; i < group->numTris; i++) {
            a = &verts[tri->v[0]];
            b = &verts[tri->v[1]];
            c = &verts[tri->v[2]];
            Mtx_MulVec4((Vec4 * __ptr32 __uptr )&pos[0], &mesh->mtx, &a->pos);
            Mtx_MulVec4((Vec4 * __ptr32 __uptr )&pos[1], &mesh->mtx, &b->pos);
            Mtx_MulVec4((Vec4 * __ptr32 __uptr )&pos[2], &mesh->mtx, &c->pos);
            Vec4_Scale((Vec4 * __ptr32 __uptr )&uv[0], &a->uv, scale);
            Vec4_Scale((Vec4 * __ptr32 __uptr )&uv[1], &b->uv, scale);
            Vec4_Scale((Vec4 * __ptr32 __uptr )&uv[2], &c->uv, scale);
            Vec4_Add((Vec4 * __ptr32 __uptr )&uv[0], (Vec4 * __ptr32 __uptr )&uv[0], (Vec4 * __ptr32 __uptr )&ofs);
            Vec4_Add((Vec4 * __ptr32 __uptr )&uv[1], (Vec4 * __ptr32 __uptr )&uv[1], (Vec4 * __ptr32 __uptr )&ofs);
            Vec4_Add((Vec4 * __ptr32 __uptr )&uv[2], (Vec4 * __ptr32 __uptr )&uv[2], (Vec4 * __ptr32 __uptr )&ofs);
            Vec4_Mul((Vec4 * __ptr32 __uptr )&col[0], &a->color, (Vec4 * __ptr32 __uptr )&color);
            Vec4_Mul((Vec4 * __ptr32 __uptr )&col[1], &b->color, (Vec4 * __ptr32 __uptr )&color);
            Vec4_Mul((Vec4 * __ptr32 __uptr )&col[2], &c->color, (Vec4 * __ptr32 __uptr )&color);
            uv[0].z = 0x800000p-23f;
            uv[0].w = 0x0p0f;
            uv[1].z = 0x800000p-23f;
            uv[1].w = 0x0p0f;
            uv[2].z = 0x800000p-23f;
            uv[2].w = 0x0p0f;
            Vu0Cur_ProjectPointsStq(scr, (Vec4 * __ptr32 __uptr )stq, (Vec4 * __ptr32 __uptr )pos, (Vec4 * __ptr32 __uptr )uv, 3);
            z = scr[0].z >> 8;
            if (zflip) {
                z = 0x1000 - z;
            }
            if ((u32)z < 0x1000 && !EftMesh_IsOffScreen(scr[0]) && !EftMesh_IsOffScreen(scr[1]) &&
                !EftMesh_IsOffScreen(scr[2])) {
                hasTex = 0;
                if (tri->tex >= 0 && tex != 0) {
                    tex0 = *(u64 * __ptr32 __uptr )((u8 * __ptr32 __uptr )tex + ((tri->tex + mesh->texBase) << 4));
                    hasTex = 1;
                }
                EftMesh_QueueTri(&scr[0], &scr[1], &scr[2], &col[0], &col[1], &col[2], &stq[0], &stq[1], &stq[2],
                                 flag1, flag2, hasTex, blend, z + zOfs, tex0);
            }
            tri++;
        }
        group++;
    }
    Vu0Cur_Pop();
}


void EftMesh_DrawNowPlain(EftMesh *mesh, s32 abe) {
    EftAdScr scr[3];
    EftAdVec col[3];
    EftAdVec color;
    EftAdVec pos[3];
    EftAdVec uv[3];
    EftAdVec stq[3];
    EftAdVec ofs;
    EftMeshTri * __ptr32 __uptr tris;
    EftAdTex * __ptr32 __uptr tex;
    s32 n;
    s32 g;
    s32 i;
    EftMeshGroup * __ptr32 __uptr group;
    EftMeshVtx * __ptr32 __uptr verts;
    EftMeshTri * __ptr32 __uptr tri;
    EftMeshVtx * __ptr32 __uptr a;
    EftMeshVtx * __ptr32 __uptr b;
    EftMeshVtx * __ptr32 __uptr c;
    u64 tex0;
    f32 scale;

    color.x = mesh->r * 0x800000p-30f;
    color.y = mesh->g * 0x800000p-30f;
    color.z = mesh->b * 0x800000p-30f;
    color.w = mesh->a * 0x800000p-30f;
    ofs.x = mesh->uvOfs.x;
    ofs.y = mesh->uvOfs.y;
    ofs.z = 0x0p0f;
    ofs.w = 0x0p0f;
    n = mesh->data->numGroups;
    group = mesh->groups;
    tris = mesh->tris;
    verts = mesh->verts;
    tex = mesh->tex;
    scale = mesh->uvScale;
    Vu0Cur_Push();
    Vu0Cur_LoadMtx(&gBtlCamView->world2screen);
    for (g = 0; g < n; g++) {
        tri = &tris[group->firstTri];
        for (i = 0; i < group->numTris; i++) {
            a = &verts[tri->v[0]];
            b = &verts[tri->v[1]];
            c = &verts[tri->v[2]];
            Mtx_MulVec4((Vec4 * __ptr32 __uptr )&pos[0], &mesh->mtx, &a->pos);
            Mtx_MulVec4((Vec4 * __ptr32 __uptr )&pos[1], &mesh->mtx, &b->pos);
            Mtx_MulVec4((Vec4 * __ptr32 __uptr )&pos[2], &mesh->mtx, &c->pos);
            Vec4_Scale((Vec4 * __ptr32 __uptr )&uv[0], &a->uv, scale);
            Vec4_Scale((Vec4 * __ptr32 __uptr )&uv[1], &b->uv, scale);
            Vec4_Scale((Vec4 * __ptr32 __uptr )&uv[2], &c->uv, scale);
            Vec4_Add((Vec4 * __ptr32 __uptr )&uv[0], (Vec4 * __ptr32 __uptr )&uv[0], (Vec4 * __ptr32 __uptr )&ofs);
            Vec4_Add((Vec4 * __ptr32 __uptr )&uv[1], (Vec4 * __ptr32 __uptr )&uv[1], (Vec4 * __ptr32 __uptr )&ofs);
            Vec4_Add((Vec4 * __ptr32 __uptr )&uv[2], (Vec4 * __ptr32 __uptr )&uv[2], (Vec4 * __ptr32 __uptr )&ofs);
            Vec4_Mul((Vec4 * __ptr32 __uptr )&col[0], &a->color, (Vec4 * __ptr32 __uptr )&color);
            Vec4_Mul((Vec4 * __ptr32 __uptr )&col[1], &b->color, (Vec4 * __ptr32 __uptr )&color);
            Vec4_Mul((Vec4 * __ptr32 __uptr )&col[2], &c->color, (Vec4 * __ptr32 __uptr )&color);
            uv[0].z = 0x800000p-23f;
            uv[0].w = 0x0p0f;
            uv[1].z = 0x800000p-23f;
            uv[1].w = 0x0p0f;
            uv[2].z = 0x800000p-23f;
            uv[2].w = 0x0p0f;
            Vu0Cur_ProjectPointsStq(scr, (Vec4 * __ptr32 __uptr )stq, (Vec4 * __ptr32 __uptr )pos, (Vec4 * __ptr32 __uptr )uv, 3);
            if (!EftMesh_IsOffScreen(scr[0]) && !EftMesh_IsOffScreen(scr[1]) && !EftMesh_IsOffScreen(scr[2])) {
                tex0 = *(u64 * __ptr32 __uptr )((u8 * __ptr32 __uptr )tex + ((tri->tex + mesh->texBase) << 4));
                EftMesh_SendTri(&scr[0], &scr[1], &scr[2], &col[0], &col[1], &col[2], &stq[0], &stq[1], &stq[2],
                                tex0, abe);
            }
            tri++;
        }
        group++;
    }
    Vu0Cur_Pop();
}




inline s32 EftMesh_IsOffScreen(EftAdScr p) {
    if (p.z <= 0) {
        return 1;
    }
    if (p.x > 0xFFEF) {
        return 1;
    }
    if (p.x <= 0) {
        return 1;
    }
    if (p.y > 0xFFEF) {
        return 1;
    }
    if (p.y <= 0) {
        return 1;
    }
    return 0;
}






void EftMesh_DrawTriClip(EftMeshOut *v, s32 hasTex, s32 blend, s32 flag1, s32 flag2, s32 zflip, u64 tex0, s32 zOfs) {




    EftMeshOut portPoly[16];
    __builtin_memcpy(portPoly, v, 3 * sizeof(EftMeshOut));
    v = portPoly;

    EftAdScr scr[9];
    EftAdVec stq[9];
    EftAdVec * __ptr32 __uptr plane;
    s32 n;
    s32 i;
    s32 z;
    s32 * __ptr32 __uptr zp;

    plane = EftGfx_GetClipPlanes();
    n = 3;
    for (i = 0; i < 5; i++) {
        n = ClipPoly_ClipPlane(v, plane, n);
        plane++;
    }
    if (n == 0) {
        return;
    }
    ClipPoly_ProjectCur(scr, stq, v, n);
    zp = &scr[0].z;
    for (i = 2; i < n; i++) {
        z = ((scr[0].z + (*(s32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )(zp) + ((i - 1) << 4))) + (*(s32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )(zp) + ((i) << 4)))) / 3) >> 8;
        if (zflip) {
            z = 0x1000 - z;
        }
        if (scr[0].z > 0xFFFFFF) {
            scr[0].z = 0xFFFFFF;
        }
        if ((*(s32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )(zp) + ((i - 1) << 4))) > 0xFFFFFF) {
            (*(s32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )(zp) + ((i - 1) << 4))) = 0xFFFFFF;
        }
        if ((*(s32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )(zp) + ((i) << 4))) > 0xFFFFFF) {
            (*(s32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )(zp) + ((i) << 4))) = 0xFFFFFF;
        }
        if (EftMesh_IsOffScreen(scr[0]) && EftMesh_IsOffScreen(scr[i - 1]) && EftMesh_IsOffScreen(scr[i])) {
            continue;
        }
        EftMesh_QueueTri(&scr[0], &scr[i - 1], &scr[i], (EftAdVec * __ptr32 __uptr )&v[0].color, (EftAdVec * __ptr32 __uptr )&v[i - 1].color,
                         (EftAdVec * __ptr32 __uptr )&v[i].color, &stq[0], &stq[i - 1], &stq[i], flag1, flag2, hasTex, blend,
                         z + zOfs, tex0);
    }
}




void EftMesh_DrawNowTriClip(EftMeshOut *v, u64 tex0, s32 abe) {




    EftMeshOut portPoly[16];
    __builtin_memcpy(portPoly, v, 3 * sizeof(EftMeshOut));
    v = portPoly;

    EftAdScr scr[9];
    EftAdVec stq[9];
    EftAdVec * __ptr32 __uptr plane;
    s32 n;
    s32 i;
    s32 * __ptr32 __uptr zp;

    plane = EftGfx_GetClipPlanes();
    n = 3;
    for (i = 0; i < 5; i++) {
        n = ClipPoly_ClipPlane(v, plane, n);
        plane++;
    }
    if (n == 0) {
        return;
    }
    ClipPoly_ProjectCur(scr, stq, v, n);
    zp = &scr[0].z;
    for (i = 2; i < n; i++) {
        if (scr[0].z > 0xFFFFFF) {
            scr[0].z = 0xFFFFFF;
        }
        if ((&scr[i - 1].z)[0] > 0xFFFFFF) {
            (&scr[i - 1].z)[0] = 0xFFFFFF;
        }
        if ((*(s32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )(zp) + ((i) << 4))) > 0xFFFFFF) {
            (*(s32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )(zp) + ((i) << 4))) = 0xFFFFFF;
        }
        if (EftMesh_IsOffScreen(scr[0]) && EftMesh_IsOffScreen(scr[1]) && EftMesh_IsOffScreen(scr[2])) {
            continue;
        }
        EftMesh_SendTri(&scr[0], &scr[i - 1], &scr[i], (EftAdVec * __ptr32 __uptr )&v[0].color, (EftAdVec * __ptr32 __uptr )&v[i - 1].color,
                        (EftAdVec * __ptr32 __uptr )&v[i].color, &stq[0], &stq[i - 1], &stq[i], tex0, abe);
    }
}






s32 EftObj_Create(EftObjRes *res, void *model) {
    s32 id;




    if (!res || !model) return -1;

    memset(res, 0, sizeof(EftObjRes));
    res->model = model;
    res->size = 0x20;
    id = BtlObj_Create(1, res, 1);
    if (id < 0) {
        id = -1;
    }
    return id;
}


s32 EftObj_Destroy(s32 id) {
    return BtlObj_Destroy(id);
}


void EftObj_SetPos(s32 id, Vec4 *pos) {
    ({ __auto_type __r2l1 = (pos); __auto_type __r2l2 = (&BtlObj_Get(id)->pos); Vec4_Copy(__r2l2, __r2l1); });
}


void EftObj_UpdateMtx(s32 id) {
    BtlObjXf_Update(BtlObj_Get(id));
}


void EftObj_PlayAnim(s32 id, s32 anim, s32 mode) {
    ({ __auto_type __r2l3 = (mode); __auto_type __r2l4 = (anim); __auto_type __r2l5 = (BtlObj_Get(id)); BtlObjAnim_PlayModel(__r2l5, __r2l4, __r2l3); });
}


s32 EftObj_IsAnimPlaying(s32 id) {
    return BtlObjAnim_GetMode(BtlObj_Get(id)) != 0;
}


void EftObj_SetRot(s32 id, Vec4 *rot) {
    ({ __auto_type __r2l6 = (rot); __auto_type __r2l7 = (&BtlObj_Get(id)->rot); Vec4_Copy(__r2l7, __r2l6); });
}


void EftObj_SetMtx(s32 id, Mtx44 *m) {
    ({ __auto_type __r2l8 = (m); __auto_type __r2l9 = (BtlObj_Get(id)); BtlObjXf_SetMtx(__r2l9, __r2l8); });
}


void EftObj_SetVisible(s32 id, s32 on) {
    EftAdObj * __ptr32 __uptr obj = BtlObj_Get(id);

    if (on) {
        obj->flags |= 2;
    } else {
        obj->flags &= ~2;
    }
}


void EftObj_Nop(void) {
}
# 827 "/src/src/battle/eft_ad_b.c"
void EftMesh_QueueTri(EftAdScr *p0, EftAdScr *p1, EftAdScr *p2, EftAdVec *c0, EftAdVec *c1, EftAdVec *c2,
                      EftAdVec *t0, EftAdVec *t1, EftAdVec *t2, s32 repeat, s32 flag2, s32 hasTex, s32 layer, s32 z,
                      u64 tex0) {
    s64 abe = 1;

    if (c0->w < 0xccccccp-27f && c1->w < 0xccccccp-27f && c2->w < 0xccccccp-27f) {
        return;
    }
    if (layer < 0) {
        layer = 0;
        abe = 0;
    }
    if (repeat) {
        EftMeshClampPkt * __ptr32 __uptr p;
        s32 l;
        EftAdOtEntry * __ptr32 __uptr e;

        l = layer;
        if (l >= 2) {
            l -= 2;
        }
        if (z < 0) {
            e = &gOtZ[0].layer[l];
        } else if (z >= 0x1000) {
            e = &gOtZ[0xFFF].layer[l];
        } else {
            e = &gOtZ[z].layer[l];
        }
        p = (EftMeshClampPkt * __ptr32 __uptr )gOtCur;
        gOtCur = (u8 * __ptr32 __uptr )(p + 1);
        p->dmaTag = 0x20000003;
        p->vif0 = 0x10000000;
        p->vif1 = 0x50000003;
        p->gifTag = 0x1000000000008002;
        p->regs = 0xE;
        p->addr0 = 8;
        p->addr1 = 9;
        p->next = 0;
        p->data0 = 0;
        p->data1 = 0;
        e->tail->next = p;
        e->tail = (EftAdOtPrim * __ptr32 __uptr )p;
    }
    if (hasTex) {
        EftMeshTexTriPkt * __ptr32 __uptr p = (EftMeshTexTriPkt * __ptr32 __uptr )gOtCur;
        s32 ctx;
        s32 l;
        EftAdOtEntry * __ptr32 __uptr e;

        gOtCur = (u8 * __ptr32 __uptr )(p + 1);
        ctx = layer >= 2;
        p->prim = ((s64)abe << 6) | ((s64)ctx << 9) | 0x1B;
        p->dmaTag = 0x20000007;
        p->vif0 = 0x10000000;
        p->vif1 = 0x50000007;
        p->gifTag = 0xC400000000008001;
        p->regs = (s64)(ctx << 4) + 0xF42142142160;
        p->next = 0;
        p->nop = 0;
        p->v[0].rgbaq.r = c0->x;
        p->v[0].rgbaq.g = c0->y;
        p->v[0].rgbaq.b = c0->z;
        p->v[0].rgbaq.a = c0->w;
        p->v[0].rgbaq.q = t0->z;
        p->v[1].rgbaq.r = c1->x;
        p->v[1].rgbaq.g = c1->y;
        p->v[1].rgbaq.b = c1->z;
        p->v[1].rgbaq.a = c1->w;
        p->v[1].rgbaq.q = t1->z;
        p->v[2].rgbaq.r = c2->x;
        p->v[2].rgbaq.g = c2->y;
        p->v[2].rgbaq.b = c2->z;
        p->v[2].rgbaq.a = c2->w;
        p->v[2].rgbaq.q = t2->z;
        p->tex0 = tex0;
        p->v[0].st.s = t0->x;
        p->v[0].st.t = t0->y;
        p->v[1].st.s = t1->x;
        p->v[1].st.t = t1->y;
        p->v[2].st.s = t2->x;
        p->v[2].st.t = t2->y;
        p->v[0].xyz.x = p0->x;
        p->v[0].xyz.y = p0->y;
        p->v[0].xyz.z = p0->z;
        p->v[0].xyz.f = 0xFF;
        p->v[1].xyz.x = p1->x;
        p->v[1].xyz.y = p1->y;
        p->v[1].xyz.z = p1->z;
        p->v[1].xyz.f = 0xFF;
        p->v[2].xyz.x = p2->x;
        p->v[2].xyz.y = p2->y;
        p->v[2].xyz.z = p2->z;
        p->v[2].xyz.f = 0xFF;
        l = layer;
        if (l >= 2) {
            l -= 2;
        }
        if (z < 0) {
            e = &gOtZ[0].layer[l];
        } else if (z >= 0x1000) {
            e = &gOtZ[0xFFF].layer[l];
        } else {
            e = &gOtZ[z].layer[l];
        }
        e->tail->next = p;
        e->tail = (EftAdOtPrim * __ptr32 __uptr )p;
    } else {
        EftMeshTriPkt * __ptr32 __uptr p = (EftMeshTriPkt * __ptr32 __uptr )gOtCur;
        s32 l;
        EftAdOtEntry * __ptr32 __uptr e;

        gOtCur = (u8 * __ptr32 __uptr )(p + 1);
        p->prim = ((s64)abe << 6) | 0xB;
        p->dmaTag = 0x20000005;
        p->vif0 = 0x10000000;
        p->vif1 = 0x50000005;
        p->gifTag = 0x8400000000008001;
        p->regs = 0xF4141410;
        p->next = 0;
        p->v[0].rgbaq.r = c0->x;
        p->v[0].rgbaq.g = c0->y;
        p->v[0].rgbaq.b = c0->z;
        p->v[0].rgbaq.a = c0->w;
        p->v[0].rgbaq.q = 0x800000p-23f;
        p->v[1].rgbaq.r = c1->x;
        p->v[1].rgbaq.g = c1->y;
        p->v[1].rgbaq.b = c1->z;
        p->v[1].rgbaq.a = c1->w;
        p->v[1].rgbaq.q = 0x800000p-23f;
        p->v[2].rgbaq.r = c2->x;
        p->v[2].rgbaq.g = c2->y;
        p->v[2].rgbaq.b = c2->z;
        p->v[2].rgbaq.a = c2->w;
        p->v[2].rgbaq.q = 0x800000p-23f;
        p->v[0].xyz.x = p0->x;
        p->v[0].xyz.y = p0->y;
        p->v[0].xyz.z = p0->z;
        p->v[0].xyz.f = 0xFF;
        p->v[1].xyz.x = p1->x;
        p->v[1].xyz.y = p1->y;
        p->v[1].xyz.z = p1->z;
        p->v[1].xyz.f = 0xFF;
        p->v[2].xyz.x = p2->x;
        p->v[2].xyz.y = p2->y;
        p->v[2].xyz.z = p2->z;
        p->v[2].xyz.f = 0xFF;
        l = layer;
        if (l >= 2) {
            l -= 2;
        }
        if (z < 0) {
            e = &gOtZ[0].layer[l];
        } else if (z >= 0x1000) {
            e = &gOtZ[0xFFF].layer[l];
        } else {
            e = &gOtZ[z].layer[l];
        }
        e->tail->next = p;
        e->tail = (EftAdOtPrim * __ptr32 __uptr )p;
    }
}





void EftMesh_SendTri(EftAdScr *p0, EftAdScr *p1, EftAdScr *p2, EftAdVec *c0, EftAdVec *c1, EftAdVec *c2,
                     EftAdVec *t0, EftAdVec *t1, EftAdVec *t2, u64 tex0, s32 abe) {
    EftMeshTexTriPkt pkt;
    u8 * __ptr32 __uptr dst;
    s8 a;

    if (c0->w < 0xccccccp-27f && c1->w < 0xccccccp-27f && c2->w < 0xccccccp-27f) {
        return;
    }
    dst = Dma_BeginDirect();
    a = abe;
    pkt.prim = ((s64)(s8)a << 6) | 0x1B;
    pkt.dmaTag = 0x20000007;
    pkt.vif0 = 0x10000000;
    pkt.vif1 = 0x50000007;
    pkt.gifTag = 0xC400000000008001;
    pkt.regs = 0xF42142142160;
    pkt.next = 0;
    pkt.nop = 0;
    pkt.v[0].rgbaq.r = c0->x;
    pkt.v[0].rgbaq.g = c0->y;
    pkt.v[0].rgbaq.b = c0->z;
    pkt.v[0].rgbaq.a = c0->w;
    pkt.v[0].rgbaq.q = t0->z;
    pkt.v[1].rgbaq.r = c1->x;
    pkt.v[1].rgbaq.g = c1->y;
    pkt.v[1].rgbaq.b = c1->z;
    pkt.v[1].rgbaq.a = c1->w;
    pkt.v[1].rgbaq.q = t1->z;
    pkt.v[2].rgbaq.r = c2->x;
    pkt.v[2].rgbaq.g = c2->y;
    pkt.v[2].rgbaq.b = c2->z;
    pkt.v[2].rgbaq.a = c2->w;
    pkt.v[2].rgbaq.q = t2->z;
    pkt.tex0 = tex0;
    pkt.v[0].st.s = t0->x;
    pkt.v[0].st.t = t0->y;
    pkt.v[1].st.s = t1->x;
    pkt.v[1].st.t = t1->y;
    pkt.v[2].st.s = t2->x;
    pkt.v[2].st.t = t2->y;
    pkt.v[0].xyz.x = p0->x;
    pkt.v[0].xyz.y = p0->y;
    pkt.v[0].xyz.z = p0->z;
    pkt.v[0].xyz.f = 0xFF;
    pkt.v[1].xyz.x = p1->x;
    pkt.v[1].xyz.y = p1->y;
    pkt.v[1].xyz.z = p1->z;
    pkt.v[1].xyz.f = 0xFF;
    pkt.v[2].xyz.x = p2->x;
    pkt.v[2].xyz.y = p2->y;
    pkt.v[2].xyz.z = p2->z;
    pkt.v[2].xyz.f = 0xFF;
    memcpy(dst, &pkt.gifTag, (u16)pkt.dmaTag << 4);
    Dma_EndDirect(dst + ((u16)pkt.dmaTag << 4));
}




void Port_StoryFitDiscMesh(void*raw,const Vec4*pos,float radius,float angle){EftMesh* __ptr32 __uptr m=raw;float lo[3]={0xad78ebp43f,0xad78ebp43f,0xad78ebp43f},hi[3]={(-0xad78ebp43f),(-0xad78ebp43f),(-0xad78ebp43f)},c[3],base[3][3]={{1,0,0},{0,1,0},{0,0,1}},span,k,big=0;Mtx44 out;int g,t,j,n,thin=0;static int logged;
 if(!m||!m->data||!m->groups||!m->tris||!m->verts)return;
 for(g=0;g<m->data->numGroups;g++)for(t=0;t<m->groups[g].numTris;t++)for(n=0;n<3;n++){EftMeshVtx* __ptr32 __uptr v=m->verts+m->tris[m->groups[g].firstTri+t].v[n];for(j=0;j<3;j++){float q=((float* __ptr32 __uptr )&v->pos)[j];if(q<lo[j])lo[j]=q;if(q>hi[j])hi[j]=q;}}
 for(j=0;j<3;j++){span=hi[j]-lo[j];c[j]=(hi[j]+lo[j])*0x800000p-24f;if(span>big)big=span;if(span<hi[thin]-lo[thin])thin=j;}if(!(big>0x83126ep-33f&&big<0xbebc20p3f))return;k=radius*2/big;
 if(thin==2){base[1][1]=base[2][2]=0;base[1][2]=1;base[2][1]=-1;}else if(thin==0){base[0][0]=base[1][1]=0;base[0][1]=1;base[1][0]=1;base[2][2]=-1;}
 memset(&out,0,sizeof(out));for(n=0;n<3;n++){out.m[n][0]=(base[n][0]*Port_cosf(angle)+base[n][2]*Port_sinf(angle))*k;out.m[n][1]=base[n][1]*k;out.m[n][2]=(-base[n][0]*Port_sinf(angle)+base[n][2]*Port_cosf(angle))*k;}
 for(j=0;j<3;j++){out.m[3][j]=((float* __ptr32 __uptr )pos)[j];for(n=0;n<3;n++)out.m[3][j]-=c[n]*out.m[n][j];}out.m[3][3]=1;EftMesh_SetMtx(m,&out);EftMesh_SetOwner(m,-1,-1);EftMesh_SetClip(m,1);
 if(!logged++){extern void Port_Dbg3(const char*,int,int,int,int);Port_Dbg3("story native disc actual mesh bounds",(int)(hi[0]-lo[0]),(int)(hi[1]-lo[1]),(int)(hi[2]-lo[2]),thin);}
}
