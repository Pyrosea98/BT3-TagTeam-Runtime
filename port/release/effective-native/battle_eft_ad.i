# 1 "/src/src/battle/eft_ad.c"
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
# 1 "/src/src/battle/eft_ad.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/battle/eft_ad.c" 2

# 1 "include/battle/eft_owner.h" 1
# 4 "/src/src/battle/eft_ad.c" 2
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
# 5 "/src/src/battle/eft_ad.c" 2








typedef struct EftAdAnimPartArg {
               s32 chr;
               s32 mode;
               f32 life;
               s32 padC;
               EftAdVec pos;
               EftAdVec dir;
               f32 size;
               void * __ptr32 __uptr tex;
               void * __ptr32 __uptr res;
               s32 pad3C;
} EftAdAnimPartArg;

extern EftZapMgr * __ptr32 __uptr gEftZapMgr;
extern void * __ptr32 __uptr gEftZapClass[6];
extern void * __ptr32 __uptr gEftShockClass[6];

extern void *memset(void *dst, s32 c, u32 n);
extern void Vec4_Copy(Vec4 *dst, Vec4 *src);
extern void EftZap_Update(EftAdTask *task);
extern u64 EftVram_AddImage(EftAdTex *tex, s32 a1, s32 a2);
extern u64 EftVram_AddClut(EftAdTex *tex);
extern void BtlTask_SetOwnerTag(void *task, s32 flag);
extern EftAdTask *BtlTask_GetParent(EftAdTask *task);
extern void BtlTask_SetDead(EftAdTask *task);
extern void EftTexSet_Load32(EftAdTexSet *set, void *data);
extern void *BtlTaskList_AddTail(void *list, void * __ptr32 __uptr *cls, void *arg);
extern void *BtlTask_CreateChildList(EftAdTask *task, s32 count, s32 workSize);
extern s32 BtlPool_GetCurrent(void);
extern void *BtlPool_Alloc(s32 slot, s32 size);
extern void BtlPool_Free(s32 slot, void *ptr);
extern s32 BtlScene_IsEffectStopped(s32 objId, s32 type);
extern f32 BtlScene_GetCharScale(s32 objId);
extern void *BtlScene_GetCharPackEntry(s32 objId, s32 idx);
extern void *BtlScene_GetPackEntry(void *pack, s32 idx);
extern void BtlCharApi_GetNodePos(s32 objId, s32 node, Vec4 *out);
extern void BtlCharApi_GetDir(s32 objId, Vec4 *out);
extern s32 ScrWarp_Spawn(s32 objId, Vec4 *pos, f32 seconds, f32 radius, f32 width, f32 speed, f32 jitter);
extern void *EftAnimPart_Create(EftAdAnimPartArg *arg);
extern s32 EftAnimPart_Kill(void *task);
extern s32 EftAnimPart_SetType(void *task, s32 type);
extern s32 EftAnimPart_IsAlive(void *task);
extern void EftChar_SetList(s32 objId, s32 kind, void *list);
extern void *EftChar_GetList(s32 objId, s32 kind);







void EftZap_LoadKey(EftZap *w, s32 idx) {
    EftZapKeys * __ptr32 __uptr keys = w->arg.keys;

    Vec4_Copy(&w->curA, &keys->a[idx]);
    Vec4_Copy(&w->curB, &keys->b[idx]);
    Vec4_Copy(&w->curC, &keys->c[idx]);
    Vec4_Copy(&w->curD, &keys->d[idx]);
    w->curE[0] = keys->e[idx][0];
    w->curE[1] = keys->e[idx][1];
    w->curF[0] = keys->f[idx][0];
    w->curF[1] = keys->f[idx][1];
    w->curG[0] = keys->g[idx][0];
    w->curG[1] = keys->g[idx][1];
    w->curH = keys->h[idx];
    w->curI = keys->i[idx];
    w->curJ = keys->j[idx];
}



s32 EftZap_AddNode(EftZapLine *chain) {
    u8 i;
    EftZapNode * __ptr32 __uptr node;

    if (gEftZapMgr->nodeCur >= 35) {
        gEftZapMgr->nodeCur = 0;
    }
    i = gEftZapMgr->nodeCur;
    do {
        node = &gEftZapMgr->nodes[i];
        i++;
        if (i >= 35) {
            i = 0;
        }
        if (node->flags == 0) {
            Vec4_Copy(&node->pos, &chain->pos);
            node->next = 0;
            node->prev = 0;
            node->flags |= 1;
            if (chain->head == 0) {
                chain->head = node;
                chain->tail = node;
            } else {
                node->prev = chain->tail;
                chain->tail->next = node;
                chain->tail = node;
            }
            gEftZapMgr->nodeCur = i;
            return 1;
        }
    } while (i != gEftZapMgr->nodeCur);
    return 0;
}


void EftZap_SetTexPair(EftZap *w, EftAdTex *tbl, s32 a, s32 b) {
    if (a == b) {
        w->texIdx = b;
    } else {
        w->texIdx = a + b;
    }
    w->texPair[0] = tbl[a];
    w->texPair[1] = tbl[b];
}


void EftZap_LoadTex(EftZap *w) {
    EftZapTexObj * __ptr32 __uptr tex = w->arg.tex;

    if (tex != 0) {
        if (!(tex->loaded & (1U << w->texIdx))) {
            u64 tex0 = EftVram_AddImage(&w->texPair[0], 1, 0);

            tex0 |= (u64)EftVram_AddClut(&w->texPair[1]) << 37;
            tex->entry[w->texIdx].tex0 = tex0;
            tex->loaded |= 1U << w->texIdx;
        }
    }
}


void *EftZap_Create(EftZapArg *arg) {
    if (gEftZapMgr == 0 || arg == 0 || gEftZapMgr->tasks == 0) {
        return 0;
    }
    return BtlTaskList_AddTail(gEftZapMgr->tasks, gEftZapClass, arg);
}


void EftZap_Kill(EftAdTask *task) {
    EftZap * __ptr32 __uptr w;

    if (gEftZapMgr != 0 && task != 0 && ((task)->cls[0] == (void * __ptr32 __uptr )EftZap_Update)) {
        w = task->work;
        if (w != 0) {
            if (w->flags & 0x00001) {
                w->flags |= 0x00040;
            }
        }
    }
}


void EftZap_Stop(EftAdTask *task) {
    EftZap * __ptr32 __uptr w;
    s32 now = 1;

    if (gEftZapMgr != 0) {
        if (task != 0 && ((task)->cls[0] == (void * __ptr32 __uptr )EftZap_Update)) {
            w = task->work;
            if (w != 0) {
                if (w->flags & 0x00001) {
                    if (w->fade > 0x0p0f) {
                        w->flags |= 0x00010;
                        now = 0;
                    }
                    if (w->fadeDelay > 0x0p0f) {
                        w->flags |= 0x00004;
                        now = 0;
                    }
                    if (now) {
                        if (w->arg.prm->flags & 0x100) {
                            w->flags |= 0x00020;
                        }
                        w->flags |= 0x00020 | 0x00008;
                    }
                }
            }
        }
    }
}


void EftZap_SetPos(EftAdTask *task, EftAdVec pos) {
    EftZap * __ptr32 __uptr w;

    if (gEftZapMgr != 0 && task != 0 && ((task)->cls[0] == (void * __ptr32 __uptr )EftZap_Update)) {
        w = task->work;
        if (w != 0) {
            if (w->flags & 0x00001) {
                Vec4_Copy(&w->arg.pos, (Vec4 * __ptr32 __uptr )&pos);
            }
        }
    }
}


void EftZap_WarpPos(EftAdTask *task, EftAdVec pos) {
    EftZap * __ptr32 __uptr w;

    if (gEftZapMgr != 0 && task != 0 && ((task)->cls[0] == (void * __ptr32 __uptr )EftZap_Update)) {
        w = task->work;
        if (w != 0) {
            if (w->flags & 0x00001) {
                Vec4_Copy(&w->arg.pos, (Vec4 * __ptr32 __uptr )&pos);
            }
        }
    }
}


void EftZap_SetDir(EftAdTask *task, EftAdVec dir) {
    EftZap * __ptr32 __uptr w;

    if (gEftZapMgr != 0 && task != 0 && ((task)->cls[0] == (void * __ptr32 __uptr )EftZap_Update)) {
        w = task->work;
        if (w != 0) {
            if (w->flags & 0x00001) {
                Vec4_Copy(&w->arg.dir, (Vec4 * __ptr32 __uptr )&dir);
            }
        }
    }
}


void EftZap_SetSize(EftAdTask *task, f32 size) {
    EftZap * __ptr32 __uptr w;

    if (gEftZapMgr != 0 && task != 0 && ((task)->cls[0] == (void * __ptr32 __uptr )EftZap_Update)) {
        w = task->work;
        if (w != 0) {
            if (w->flags & 0x00001) {
                w->arg.size = size;
            }
        }
    }
}


void EftZap_SetRate(EftAdTask *task, f32 rate) {
    EftZap * __ptr32 __uptr w;

    if (gEftZapMgr != 0 && task != 0 && ((task)->cls[0] == (void * __ptr32 __uptr )EftZap_Update)) {
        w = task->work;
        if (w != 0) {
            if (w->flags & 0x00001) {
                w->arg.rate = rate;
                w->rateFrames = rate * 0xf00000p-19f;
            }
        }
    }
}


s32 EftZap_SetTex(EftAdTask *task, EftZapTexObj *tex, s32 a, s32 b) {
    EftZap * __ptr32 __uptr w;

    if (gEftZapMgr != 0 && task != 0 && ((task)->cls[0] == (void * __ptr32 __uptr )EftZap_Update)) {
        w = task->work;
        if (w != 0) {
            if (w->flags & 0x00001) {
                w->arg.tex = tex;
                EftZap_SetTexPair(w, tex->entry, a, b);
            }
        }
    }
}


void EftZap_SetDelay(EftAdTask *task, s32 frames) {
    EftZap * __ptr32 __uptr w;

    if (gEftZapMgr != 0 && task != 0 && ((task)->cls[0] == (void * __ptr32 __uptr )EftZap_Update)) {
        w = task->work;
        if (w != 0) {
            if (w->flags & 0x00001) {
                w->delay = frames;
            }
        }
    }
}


void EftZap_SetFadeDelay(EftAdTask *task, s32 frames) {
    EftZap * __ptr32 __uptr w;

    if (gEftZapMgr != 0 && task != 0 && ((task)->cls[0] == (void * __ptr32 __uptr )EftZap_Update)) {
        w = task->work;
        if (w != 0) {
            if (w->flags & 0x00001) {
                w->fadeDelay = frames;
            }
        }
    }
}


void EftZap_SetFadeTime(EftAdTask *task, s32 frames) {
    EftZap * __ptr32 __uptr w;

    if (gEftZapMgr != 0 && task != 0 && ((task)->cls[0] == (void * __ptr32 __uptr )EftZap_Update)) {
        w = task->work;
        if (w != 0) {
            if (w->flags & 0x00001) {
                w->fade = frames;
                w->fadeTime = frames;
            }
        }
    }
}


s32 EftZap_SetFlag20000(EftAdTask *task) {
    EftZap * __ptr32 __uptr w;

    if (gEftZapMgr == 0) {
        return 0;
    }
    if (task == 0) {
        return 0;
    }
    if (!((task)->cls[0] == (void * __ptr32 __uptr )EftZap_Update)) {
        return 0;
    }
    w = task->work;
    if (w == 0) {
        return 0;
    }
    if (w->flags & 0x00001) {
        w->flags |= 0x20000;
        return 1;
    }
    return 0;
}


s32 EftZap_SetUnk40(EftAdTask *task, s32 value) {
    EftZap * __ptr32 __uptr w;

    if (gEftZapMgr == 0) {
        return 0;
    }
    if (task == 0) {
        return 0;
    }
    if (!((task)->cls[0] == (void * __ptr32 __uptr )EftZap_Update)) {
        return 0;
    }
    w = task->work;
    if (w == 0) {
        return 0;
    }
    if (w->flags & 0x00001) {
        w->arg.unk40 = value;
        return 1;
    }
    return 0;
}


s32 EftZap_IsAlive(EftAdTask *task) {
    EftZap * __ptr32 __uptr w;

    if (gEftZapMgr == 0) {
        return 0;
    }
    if (task == 0) {
        return 0;
    }
    if (!((task)->cls[0] == (void * __ptr32 __uptr )EftZap_Update)) {
        return 0;
    }
    w = task->work;
    if (w == 0) {
        return 0;
    }
    if (w->flags & 0x00001) {
        return 1;
    }
    return 0;
}




void EftShock_Init(EftAdTask *task, s32 *arg) {
    EftShock * __ptr32 __uptr w = task->work;

    memset(w, 0, sizeof(EftShock));
    w->objId = arg[0];
    BtlTask_SetOwnerTag(task, ((arg[0])==0 ? 0x800u : ((unsigned)(arg[0])-2<14) ? ((unsigned)((arg[0])-1)<<20) : 0x1000u));
    w->timer = 2;
}


void EftShock_Term(EftAdTask *task) {
    EftShock * __ptr32 __uptr w = task->work;

    if (w->part[0] != 0) {
        EftAnimPart_Kill(w->part[0]);
        w->part[0] = 0;
    }
    if (w->part[1] != 0) {
        EftAnimPart_Kill(w->part[1]);
        w->part[1] = 0;
    }
    w->flags = 0;
}



void EftShock_Update(EftAdTask *task) {
    EftShock * __ptr32 __uptr w = task->work;
    EftShockRes * __ptr32 __uptr res = ((EftShockMgr * __ptr32 __uptr )BtlTask_GetParent(task)->work)->res;
    s32 * __ptr32 __uptr objId = &w->objId;
    s32 alive;
    s32 i;

    if (!BtlScene_IsEffectStopped(*objId, 3)) {
        BtlCharApi_GetNodePos(*objId, 3, &w->pos);
        if (!(w->flags & 4)) {
            ScrWarp_Spawn(*objId, &w->pos, 0xccccccp-24f, 0xa00000p-20f, 0xc80000p-18f, 0x800000p-20f, 0xccccccp-25f);
            w->flags |= 4;
        }
        if (!(w->flags & 8)) {
            EftAdAnimPartArg arg;
            void * __ptr32 __uptr * __ptr32 __uptr part = ((void * __ptr32 __uptr * __ptr32 __uptr )&(w)->pos.y);

            arg.chr = *objId;
            arg.mode = 4;
            arg.life = 0xccccccp-24f;
            arg.size = BtlScene_GetCharScale(*objId) * 0x800000p-22f;
            arg.tex = res->anim;
            arg.res = &res->tex;
            Vec4_Copy((Vec4 * __ptr32 __uptr )&arg.pos, &w->pos);
            BtlCharApi_GetDir(*objId, (Vec4 * __ptr32 __uptr )&arg.dir);
            part[w->count + 4] = EftAnimPart_Create(&arg);
            EftAnimPart_SetType(part[w->count + 4], 3);
            BtlTask_SetOwnerTag(part[w->count + 4], ((*objId)==0 ? 0x800u : ((unsigned)(*objId)-2<14) ? ((unsigned)((*objId)-1)<<20) : 0x1000u));
            w->count++;
            w->flags |= 8;
        }
        if (w->timer > 0) {
            if (--w->timer == 0) {
                w->flags &= ~8;
            }
        }
        if (w->count == 2) {
            alive = 0;
            for (i = 0; i < 2; i++) {
                if (w->part[i] != 0 && EftAnimPart_IsAlive(w->part[i])) {
                    alive = 1;
                }
            }
            if (!alive) {
                w->flags |= 2;
            }
        }
    }
    if (w->flags & 2) {
        BtlTask_SetDead(task);
    }
}


void EftShock_Reset(EftAdTask *task) {
    BtlTask_SetDead(task);
}


void EftShock_PostUpdate(EftAdTask *task) {
}


void EftShock_Draw(EftAdTask *task) {
}



void EftShockMgr_Init(EftAdTask *task, s32 *arg) {
    EftShockMgr * __ptr32 __uptr mgr = task->work;
    EftShockRes * __ptr32 __uptr res;
    void * __ptr32 __uptr list;

    mgr->res = ({ __auto_type __r2l1 = (sizeof(EftShockRes)); __auto_type __r2l2 = (BtlPool_GetCurrent()); BtlPool_Alloc(__r2l2, __r2l1); });
    memset(mgr->res, 0, sizeof(EftShockRes));
    res = mgr->res;
    res->pack = BtlScene_GetCharPackEntry(arg[0], 6);
    if (res->pack != 0) {
        res->anim = BtlScene_GetPackEntry(res->pack, 1);
        res->texData = BtlScene_GetPackEntry(res->pack, 2);
        EftTexSet_Load32(&res->tex, res->texData);
    }
    list = BtlTask_CreateChildList(task, 2, sizeof(EftShock));
    EftChar_SetList(arg[0], arg[1], list);
}


void EftShockMgr_Term(EftAdTask *task) {
    EftShockMgr * __ptr32 __uptr mgr = task->work;

    if (mgr->res != 0) {
        ({ __auto_type __r2l3 = (mgr->res); __auto_type __r2l4 = (BtlPool_GetCurrent()); BtlPool_Free(__r2l4, __r2l3); });
    }
}


void EftShockMgr_Update(EftAdTask *task) {
    EftShockMgr * __ptr32 __uptr mgr = task->work;

    mgr->res->tex.unk204 = 0;
}



void *EftShock_Start(s32 *arg) {
    s32 init[4];
    void * __ptr32 __uptr list;

    init[0] = arg[0];
    list = EftChar_GetList(init[0], 4);
    if (list == 0) {
        return 0;
    }
    return BtlTaskList_AddTail(list, gEftShockClass, init);
}
