# 1 "/src/src/battle/eft_ad_c.c"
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
# 1 "/src/src/battle/eft_ad_c.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/battle/eft_ad_c.c" 2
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
# 3 "/src/src/battle/eft_ad_c.c" 2








typedef struct EftAdCView {
                u8 unk0[0x140];
                Mtx44 world2screen;
                u8 unk180[0xB4];
                f32 sprScale;
} EftAdCView;

typedef struct EftAdCOtPrim {
    u32 tag;
    void * __ptr32 __uptr next;
} EftAdCOtPrim;

typedef struct EftAdCOtEntry {
    EftAdCOtPrim * __ptr32 __uptr head;
    EftAdCOtPrim * __ptr32 __uptr tail;
} EftAdCOtEntry;

typedef struct EftAdCOtSlot {
    EftAdCOtEntry layer[2];
} EftAdCOtSlot;

typedef struct EftAdCXyzf {
    u64 x : 16;
    u64 y : 16;
    u64 z : 24;
    u64 f : 8;
} EftAdCXyzf;


typedef struct EftSprPkt {
               u32 dmaTag;
               void * __ptr32 __uptr next;
               u32 vif0;
               u32 vif1;
               u64 gifTag;
               u64 regs;
               u64 prim;
               u64 tex0;
               u8 r, g, b, a;
               f32 q;
               struct {
        f32 s, t;
        EftAdCXyzf xyz;
    } v[4];
               u64 nop;
} EftSprPkt;

extern EftAdCView * __ptr32 __uptr gBtlCamView;
extern u8 * __ptr32 __uptr gOtCur;
extern EftAdCOtSlot * __ptr32 __uptr gOtZ;
extern EftAdVec gEftSprUvScale;

extern void Vec4_Set(Vec4 *dst, f32 x, f32 y, f32 z, f32 w);
extern void Mtx_StoreIdentity(Mtx44 *m);
extern void Mtx_MulVec4(Vec4 *dst, Mtx44 *m, Vec4 *v);
extern void Mtx_RotateZ(Mtx44 *dst, Mtx44 *src, f32 angle);
extern void Vec4_Mul(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec4_ToInt(EftAdScr *dst, Vec4 *src);
extern s32 Mtx_ProjectPoint(EftAdScr *out, Mtx44 *m, Vec4 *pos);
extern s32 EftSpr_IsOffScreen(s32 x, s32 y, s32 z);






void EftSpr_DrawFlat(s32 r, s32 g, s32 b, s32 a, f32 u0, f32 v0, f32 u1, f32 v1, Vec4 *pos, u32 w, u32 h, s32 ctx,
                     s32 layer, u64 *tex0) {
    EftAdScr scr;
    EftSprPkt * __ptr32 __uptr p;
    EftAdCOtEntry * __ptr32 __uptr e;
    f32 scale = gBtlCamView->sprScale;
    u32 k;
    s32 z;
    s32 l;
    s8 c;
    s64 abe = 1;

    if (w == 0 || h == 0) {
        return;
    }
    Mtx_ProjectPoint(&scr, &gBtlCamView->world2screen, pos);
    k = scale * 0x800000p-11f / scr.w;
    w = (w * k) >> 12;
    h = (h * k) >> 12;
    if (w < 2 || h < 2) {
        return;
    }
    if (EftSpr_IsOffScreen(scr.x - w, scr.y - h, scr.z)) {
        return;
    }
    if (EftSpr_IsOffScreen(scr.x - w, scr.y + h, scr.z)) {
        return;
    }
    if (EftSpr_IsOffScreen(scr.x + w, scr.y + h, scr.z)) {
        return;
    }
    if (EftSpr_IsOffScreen(scr.x + w, scr.y - h, scr.z)) {
        return;
    }
    p = (EftSprPkt * __ptr32 __uptr )gOtCur;
    gOtCur = (u8 * __ptr32 __uptr )(p + 1);
    c = ctx;
    p->prim = ((s64)(s8)c << 9) | (abe << 6) | 0x14;
    p->dmaTag = 0x20000007;
    p->vif0 = 0x10000000;
    p->vif1 = 0x50000007;
    p->gifTag = 0xC400000000008001;
    p->regs = (s64)(c << 4) + 0xF42424242160;
    p->next = 0;
    l = layer;
    if (l >= 2) {
        l -= 2;
    }
    p->tex0 = *tex0;
    p->r = r;
    p->g = g;
    p->b = b;
    p->a = a;
    p->q = 0x800000p-23f;
    p->v[0].s = u0;
    p->v[0].t = v0;
    p->v[1].s = u0;
    p->v[1].t = v1;
    p->v[2].s = u1;
    p->v[2].t = v0;
    p->v[3].s = u1;
    p->v[3].t = v1;
    p->v[0].xyz.x = scr.x - w;
    p->v[0].xyz.y = scr.y - h;
    p->v[0].xyz.z = scr.z;
    p->v[0].xyz.f = 0xFF;
    p->v[1].xyz.x = scr.x + w;
    p->v[1].xyz.y = scr.y - h;
    p->v[1].xyz.z = scr.z;
    p->v[1].xyz.f = 0xFF;
    p->v[2].xyz.x = scr.x - w;
    p->v[2].xyz.y = scr.y + h;
    p->v[2].xyz.z = scr.z;
    p->v[2].xyz.f = 0xFF;
    p->v[3].xyz.x = scr.x + w;
    p->v[3].xyz.y = scr.y + h;
    p->v[3].xyz.z = scr.z;
    p->v[3].xyz.f = 0xFF;
    z = scr.z >> 8;
    if (z < 0) {
        e = &gOtZ[0].layer[l];
    } else if (z >= 0x1000) {
        e = &gOtZ[0xFFF].layer[l];
    } else {
        e = &gOtZ[z].layer[l];
    }
    e->tail->next = p;
    e->tail = (EftAdCOtPrim * __ptr32 __uptr )p;
}
# 175 "/src/src/battle/eft_ad_c.c"
void EftSpr_DrawRot(u8 r, u8 g, u8 b, u8 a, f32 x, f32 y, f32 z, f32 u0, f32 v0, f32 u1, f32 v1, f32 rot, s32 ofsX,
                    s32 ofsY, u32 w, u32 h, s32 unused, u32 size, s32 ctx, s32 layer, u64 *tex0) {
    EftAdScr scr;
    EftAdScr c[4];
    EftAdVec pos;
    EftAdVec f[4];
    Mtx44 m;
    EftSprPkt * __ptr32 __uptr p;
    EftAdCOtEntry * __ptr32 __uptr e;
    f32 scale = gBtlCamView->sprScale;
    u32 k;
    s32 ox;
    s32 oy;
    s32 i;
    s32 sz;
    s32 l;
    s8 cc;
    s64 abe = 1;

    Vec4_Set((Vec4 * __ptr32 __uptr )&pos, x, y, z, 0x800000p-23f);
    Mtx_ProjectPoint(&scr, &gBtlCamView->world2screen, (Vec4 * __ptr32 __uptr )&pos);
    k = size * scale / scr.w;
    w = (w * k) >> 12;
    h = (h * k) >> 12;
    if (w < 2 || h < 2) {
        return;
    }
    if (rot > 0xc90fdap-22f) {
        rot -= 0xc90fdap-21f;
    } else if (rot < (-0xc90fdap-22f)) {
        rot += 0xc90fdap-21f;
    }
    Mtx_StoreIdentity(&m);
    Mtx_RotateZ(&m, &m, rot);
    if (ofsX >= 0) {
        ox = (s32)(ofsX * k) >> 12;
    } else {
        ox = -((s32)(-ofsX * k) >> 12);
    }
    if (ofsY >= 0) {
        oy = (s32)(ofsY * k) >> 12;
    } else {
        oy = -((s32)(-ofsY * k) >> 12);
    }
    c[0].x = ox - w;
    c[0].y = oy - h;
    c[0].z = 0;
    c[0].w = 1;
    c[1].x = ox - w;
    c[1].y = h + oy;
    c[1].z = 0;
    c[1].w = 1;
    c[2].x = w + ox;
    c[2].y = oy - h;
    c[2].z = 0;
    c[2].w = 1;
    c[3].x = w + ox;
    c[3].y = h + oy;
    c[3].z = 0;
    c[3].w = 1;
    for (i = 0; i < 4; i++) {
        (*(f32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )(&f[0].x) + ((i) << 4))) = (*(s32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )(&c[0].x) + ((i) << 4)));
        (*(f32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )(&f[0].y) + ((i) << 4))) = (*(s32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )(&c[0].y) + ((i) << 4)));
        (*(f32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )(&f[0].z) + ((i) << 4))) = (*(s32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )(&c[0].z) + ((i) << 4)));
        (*(f32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )(&f[0].w) + ((i) << 4))) = (*(s32 * __ptr32 __uptr )((u8 * __ptr32 __uptr )(&c[0].w) + ((i) << 4)));
        Mtx_MulVec4((Vec4 * __ptr32 __uptr )&f[i], &m, (Vec4 * __ptr32 __uptr )&f[i]);
        Vec4_Mul((Vec4 * __ptr32 __uptr )&f[i], (Vec4 * __ptr32 __uptr )&f[i], (Vec4 * __ptr32 __uptr )&gEftSprUvScale);
        Vec4_ToInt(&c[i], (Vec4 * __ptr32 __uptr )&f[i]);
    }
    if (EftSpr_IsOffScreen(scr.x + c[0].x, scr.y + c[0].y, scr.z)) {
        return;
    }
    if (EftSpr_IsOffScreen(scr.x + c[1].x, scr.y + c[1].y, scr.z)) {
        return;
    }
    if (EftSpr_IsOffScreen(scr.x + c[2].x, scr.y + c[2].y, scr.z)) {
        return;
    }
    if (EftSpr_IsOffScreen(scr.x + c[3].x, scr.y + c[3].y, scr.z)) {
        return;
    }
    p = (EftSprPkt * __ptr32 __uptr )gOtCur;
    gOtCur = (u8 * __ptr32 __uptr )(p + 1);
    cc = ctx;
    p->prim = ((s64)(s8)cc << 9) | (abe << 6) | 0x14;
    p->dmaTag = 0x20000007;
    p->vif0 = 0x10000000;
    p->vif1 = 0x50000007;
    p->gifTag = 0xC400000000008001;
    p->regs = (s64)(cc << 4) + 0xF42424242160;
    p->next = 0;
    l = layer;
    if (l >= 2) {
        l -= 2;
    }
    p->tex0 = *tex0;
    p->r = r;
    p->g = g;
    p->b = b;
    p->a = a;
    p->q = 0x800000p-23f;
    p->v[0].s = u0;
    p->v[0].t = v0;
    p->v[1].s = u0;
    p->v[1].t = v1;
    p->v[2].s = u1;
    p->v[2].t = v0;
    p->v[3].s = u1;
    p->v[3].t = v1;
    p->v[0].xyz.x = scr.x + c[0].x;
    p->v[0].xyz.y = scr.y + c[0].y;
    p->v[0].xyz.z = scr.z;
    p->v[0].xyz.f = 0xFF;
    p->v[1].xyz.x = scr.x + c[1].x;
    p->v[1].xyz.y = scr.y + c[1].y;
    p->v[1].xyz.z = scr.z;
    p->v[1].xyz.f = 0xFF;
    p->v[2].xyz.x = scr.x + c[2].x;
    p->v[2].xyz.y = scr.y + c[2].y;
    p->v[2].xyz.z = scr.z;
    p->v[2].xyz.f = 0xFF;
    p->v[3].xyz.x = scr.x + c[3].x;
    p->v[3].xyz.y = scr.y + c[3].y;
    p->v[3].xyz.z = scr.z;
    p->v[3].xyz.f = 0xFF;
    sz = scr.z >> 8;
    if (sz < 0) {
        e = &gOtZ[0].layer[l];
    } else if (sz >= 0x1000) {
        e = &gOtZ[0xFFF].layer[l];
    } else {
        e = &gOtZ[sz].layer[l];
    }
    e->tail->next = p;
    e->tail = (EftAdCOtPrim * __ptr32 __uptr )p;
}
