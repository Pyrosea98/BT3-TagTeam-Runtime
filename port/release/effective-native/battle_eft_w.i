# 1 "/src/src/battle/eft_w.c"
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
# 1 "/src/src/battle/eft_w.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/battle/eft_w.c" 2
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
# 3 "/src/src/battle/eft_w.c" 2
# 1 "include/battle/eft_w.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/eft_w.h" 2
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
# 6 "include/battle/eft_w.h" 2
# 33 "include/battle/eft_w.h"
typedef union EftWVec {
    struct {
        f32 x, y, z, w;
    };
    f32 v[4];
} __attribute__((aligned(16))) EftWVec;

typedef struct EftWIVec {
    s32 x, y, z, w;
} __attribute__((aligned(16))) EftWIVec;


typedef struct EftWTask {
               u8 flags;
               u8 unk1[0x27];
               void * __ptr32 __uptr * __ptr32 __uptr cls;
               u8 unk2C[0xC];
               void * __ptr32 __uptr work;
} EftWTask;

typedef struct EftWTexEntry {
               u64 tex0;
               u64 unk8;
} EftWTexEntry;

typedef struct EftWTexSet {
                EftWTexEntry e[16];
                s32 count;
                u32 built;
} EftWTexSet;


typedef struct EftWLinkDef {
                f32 rotX[3];
                f32 rotXRange[3];
                f32 rotZ[3];
                f32 rotZRange[3];
                f32 dirAng[3];
                f32 dirAngRange[3];
                f32 spin[3];
                f32 spinRange[3];
                f32 twist[3];
                f32 ofsX[3];
                f32 ofsY[3];
                f32 unk84[3];
                f32 unk90[3];
                f32 dist[3];
                f32 distRange[3];
                f32 distBase[3];
                f32 size[3][3];
                f32 sizeRange[3][3];
                f32 life[3];
                f32 lifeRange[3];
                f32 wait[3];
                f32 waitRange[3];
                f32 pulse[3][2];
                f32 pulseTime[3];
                u8 unk15C[8];
                f32 fadeIn;
                f32 fadeOut;
                f32 sizeSplit;
                u8 unk170[0x2E];
                u8 texStep;
                u8 unk19F;
                s32 flags;
} EftWLinkDef;


typedef struct EftWLinkKey {
                Vec4 col0[3];
                Vec4 col0Range[3];
                Vec4 col1[3];
                Vec4 col1Range[3];
                f32 mulR[3][2];
                f32 mulG[3][2];
                f32 mulB[3][2];
                f32 mulTime[3];
                f32 fade0[3];
                f32 fade1[3];
} EftWLinkKey;


typedef struct EftWLinkNode {
                Vec4 corner[4];
                Vec4 ofs;
                Vec4 dir;
                Vec4 origin;
                Vec4 unk70;
                Vec4 col;
                Vec4 col0;
                Vec4 colDelta;
                Vec4 uv0;
                Vec4 uv1;
                f32 rotX;
                f32 rotZ;
                f32 twist;
                f32 spin;
                f32 size;
                f32 sizeVel0;
                f32 sizeVel1;
                f32 fadeIn;
                f32 fadeOut;
                f32 age;
                f32 life;
                f32 scale;
                f32 pulseT;
                f32 pulseTime;
                f32 pulse0;
                f32 pulseD;
                f32 mulTime;
                f32 mulT;
                f32 mulD[3];
                f32 mul0[3];
                f32 fadeT;
                f32 fadeTime;
                f32 texFrame;
                f32 delay;
                s32 flags;
                struct EftWLinkNode * __ptr32 __uptr next;
                struct EftWLinkNode * __ptr32 __uptr prev;
                s32 pad14C;
} EftWLinkNode;

typedef struct EftWLinkArg {
               EftWLinkDef * __ptr32 __uptr def;
               EftWLinkKey * __ptr32 __uptr key;
               EftWTexSet * __ptr32 __uptr tex;
               s32 padC;
               Vec4 pos;
               Vec4 pos2;
               f32 size;
               f32 rate;
               s32 unk38;
               s32 unk3C;
               s32 objId;
               s32 pad44[3];
} EftWLinkArg;

typedef struct EftWLink {
                u8 unk0[8];
                EftWTexEntry tex;
                EftWTexEntry clut;
                u8 unk28[8];
                EftWLinkArg arg;
                Vec4 col0;
                Vec4 unk90;
                Vec4 col0Range;
                Vec4 unkB0;
                Vec4 col1;
                Vec4 unkD0;
                Vec4 col1Range;
                Vec4 unkF0;
                f32 mulR[2];
                f32 unk108[2];
                f32 mulG[2];
                f32 unk118[2];
                f32 mulB[2];
                f32 unk128[2];
                f32 mulTime, unk134;
                f32 fade0, unk13C;
                f32 fade1, unk144;
                f32 rotX, unk14C;
                f32 rotXRange, unk154;
                f32 rotZ, unk15C;
                f32 rotZRange, unk164;
                f32 dirAng, unk16C;
                f32 dirAngRange, unk174;
                f32 spin, unk17C;
                f32 spinRange, unk184;
                f32 twist, unk18C;
                f32 ofsX, unk194;
                f32 ofsY, unk19C;
                f32 unk1A0, unk1A4;
                f32 unk1A8, unk1AC;
                f32 dist, unk1B4;
                f32 distRange, unk1BC;
                f32 distBase, unk1C4;
                f32 size[3];
                f32 unk1D4[3];
                f32 sizeRange[3];
                f32 unk1EC[3];
                f32 life, unk1FC;
                f32 lifeRange, unk204;
                f32 wait, unk20C;
                f32 waitRange, unk214;
                f32 pulse[2];
                f32 unk220[2];
                f32 pulseTime;
                u8 unk22C[0x24];
                f32 frame;
                f32 texFrames;
                f32 delay;
                f32 stopDelay;
                f32 fade;
                f32 fadeMax;
                f32 uv[16][4];
                u8 unk368[8];
                f32 scale;
                u8 unk374[0x14];
                f32 pitch;
                f32 yaw;
                s32 type;
                u8 texIdx;
                s32 flags;
                EftWLinkNode * __ptr32 __uptr head;
                EftWLinkNode * __ptr32 __uptr tail;
} EftWLink;



typedef struct EftWLinkMgr {
                  void * __ptr32 __uptr list;
                  s32 unk4[3];
                  EftWLinkNode ptcl[200];
                  s32 next;
                  s32 unk10694[3];
                  Mtx44 camMtx;
} EftWLinkMgr;



typedef struct EftPart10Def {
                u8 unk0[0x180];
                f32 twistStep;
                u8 unk184[0x48];
                f32 count;
                u8 unk1D0[0x18];
                f32 fadeIn;
                f32 fadeOut;
                f32 sizeSplit;
                s32 flags;
                u8 cols;
                u8 rows;
                u8 texStep;
                u8 blend;
                f32 ringFrom;
                f32 ringTo;
                f32 yaw;
                f32 pitch;
                u8 mode;
} EftPart10Def;

typedef struct EftPart10Arg {
               EftPart10Def * __ptr32 __uptr def;
               void * __ptr32 __uptr key;
               EftWTexSet * __ptr32 __uptr tex;
               s32 padC;
               Vec4 pos;
               Vec4 dir;
               f32 size;
               f32 life;
               s32 texSel;
               s32 unk3C;
               s32 objId;
               s32 pad44[3];
} __attribute__((aligned(8))) EftPart10Arg;

typedef struct EftPart10Ptcl {
                Vec4 pos;
                Vec4 base;
                Vec4 unk20;
                Vec4 col0;
                Vec4 colDelta;
                Vec4 col;
                Vec4 corner[4];
                Vec4 uv0;
                Vec4 uv1;
                f32 dist;
                f32 distVel;
                f32 ang[3];
                f32 angVel[3];
                f32 size;
                f32 sizeVel0;
                f32 sizeVel1;
                f32 fadeIn;
                f32 fadeOut;
                f32 scale;
                f32 pulse0;
                f32 pulseT;
                f32 pulseTime;
                f32 mulD[3];
                f32 mul0[3];
                f32 mulT;
                f32 mulTime;
                f32 fadeT;
                f32 fadeTime;
                f32 pulseD;
                f32 texFrame;
                f32 delay;
                f32 life;
                f32 age;
                s32 flags;
                struct EftPart10Ptcl * __ptr32 __uptr next;
                struct EftPart10Ptcl * __ptr32 __uptr prev;
                s32 pad14C;
} EftPart10Ptcl;

typedef struct EftPart10Grp {
               s32 flags;
               EftPart10Ptcl * __ptr32 __uptr head;
               EftPart10Ptcl * __ptr32 __uptr tail;
               struct EftPart10Grp * __ptr32 __uptr next;
               struct EftPart10Grp * __ptr32 __uptr prev;
} EftPart10Grp;

typedef struct EftPart10 {
                u8 unk0[0x30];
                EftPart10Arg arg;
                u8 unk80[0x70];
                f32 angA, unkF4;
                f32 angARange, unkFC;
                f32 angB, unk104;
                f32 angBRange, unk10C;
                u8 unk110[0x70];
                f32 unk180;
                u8 unk184[0xC4];
                f32 fade0, unk24C;
                f32 fade1, unk254;
                f32 unk258;
                f32 stopDelay;
                f32 angA0;
                f32 angB0;
                f32 scale;
                f32 count;
                u8 unk270[0x20];
                f32 twist;
                f32 yaw;
                f32 pitch;
                f32 uv[16][4];
                f32 texFrames;
                f32 frame;
                f32 delay;
                f32 timer;
                f32 fade;
                f32 fadeTime;
                u8 unk3B4[8];
                u8 texIdx;
                u8 kind;
                s32 flags;
                EftPart10Grp * __ptr32 __uptr grpHead;
                EftPart10Grp * __ptr32 __uptr grpTail;
                s32 pad3CC;
} __attribute__((aligned(8))) EftPart10;



typedef struct EftPart10Mgr {
                 void * __ptr32 __uptr list;
                 EftPart10Grp grp[150];
                 s32 padBBC;
                 EftPart10Ptcl ptcl[150];
                 s32 grpNext;
                 s32 ptclNext;
                 s32 padD0A8[2];
                 Mtx44 camMtx;
} EftPart10Mgr;


typedef struct EftWView {
                u8 unk0[0x40];
                Mtx44 unk40;
                u8 unk80[0xC0];
                Mtx44 unk140;
                u8 unk180[0xB4];
                f32 screenDist;
} EftWView;
# 4 "/src/src/battle/eft_w.c" 2


extern f32 Port_WideFactor(void);
# 24 "/src/src/battle/eft_w.c"
extern void *memset(void *dst, s32 c, u32 n);

extern void *EftW_MemsetCall(void *dst, s32 c, u32 n) __asm__("memset");
extern void Vec4_Copy(Vec4 *dst, Vec4 *src);
extern EftWTask *BtlTaskList_AddTail(void *list, void *cls, void *arg);
extern void EftLink_Update(EftWTask *task);

typedef struct EftWVert {
               Vec4 pos;
               Vec4 uv;
               Vec4 color;
} EftWVert;


typedef struct EftWXyzf {
    u64 x : 16;
    u64 y : 16;
    u64 z : 24;
    u64 f : 8;
} EftWXyzf;

typedef struct EftWRgbaq {
    u8 r, g, b, a;
    f32 q;
} EftWRgbaq;

typedef struct EftWSt {
    f32 s, t;
} EftWSt;


typedef struct EftWStripPkt {
               u32 dmaTag;
               struct EftWStripPkt * __ptr32 __uptr next;
               u32 vif0;
               u32 vif1;
               u64 gifTag;
               u64 regs;
               u64 prim;
               u64 tex0;
    struct {
                   EftWRgbaq rgbaq;
                   EftWSt st;
                   EftWXyzf xyz;
    } v[4];
} EftWStripPkt;


typedef struct EftWQuadPkt {
               u32 dmaTag;
               struct EftWQuadPkt * __ptr32 __uptr next;
               u32 vif0;
               u32 vif1;
               u64 gifTag;
               u64 regs;
               u64 prim;
               u64 tex0;
               EftWRgbaq rgbaq;
               EftWSt st0;
               EftWXyzf xyz0;
               EftWSt st1;
               EftWXyzf xyz1;
               EftWSt st2;
               EftWXyzf xyz2;
               EftWSt st3;
               EftWXyzf xyz3;
               u64 nop;
} EftWQuadPkt;






extern void Vec4_Set(Vec4 *dst, f32 x, f32 y, f32 z, f32 w);
extern void Vec3_Add(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Mtx_MulVec4(Vec4 *dst, Mtx44 *m, Vec4 *v);
extern s32 Vu0Cur_ProjectPointsStq(EftWIVec *scr, Vec4 *stq, Vec4 *pos, Vec4 *uv, s32 n);
extern void Vec4_ToInt(EftWIVec *dst, Vec4 *src);
extern void ClipVtx_Set(EftWVert *dst, Vec4 *pos, Vec4 *uv, Vec4 *color);
extern s32 Vu0Cur_ProjectPoint(EftWIVec *scr, Vec4 *pos);
extern void Vec4_Mul(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Mtx_Translate(Mtx44 *dst, Mtx44 *src, Vec4 *scale);
extern void Mtx_RotateZ(Mtx44 *dst, Mtx44 *src, f32 angle);
extern void Mtx_InverseRT(Mtx44 *dst, Mtx44 *src);
extern void Mtx_Mul(Mtx44 *dst, Mtx44 *a, Mtx44 *b);
extern void EftGfx_DrawPolyScaledZ(EftWVert *v, s32 layer, s32 a2, s32 a3, s32 noDepth, s32 a5, u64 tex0, f32 zScale);
extern void EftGfx_DrawPolyFixedZ(EftWVert *v, s32 layer, s32 a2, s32 a3, s32 noDepth, s32 a5, u64 tex0, s32 z);
s32 EftLink_IsCornerOffScreen(s32 x, s32 y, s32 z);

extern EftWLinkMgr * __ptr32 __uptr gEftLink;
extern EftWView * __ptr32 __uptr gBtlCamView;



void EftLink_DrawQuad(Vec4 *corner, EftWVec uv0, EftWVec uv1, EftWVec color, s32 layer, s32 texIdx, s32 noDepth,
                      EftWTexEntry *tex) {
    Vec4 uv[4];
    Vec4 stq[4];
    EftWIVec scr[4];
    EftWIVec col;
    EftWStripPkt * __ptr32 __uptr p;
    OtEntry * __ptr32 __uptr e;
    s32 abe = 1;
    s32 ctx;
    s32 z;
    s32 l;

    Vec4_Set(&uv[0], uv0.x, uv0.y, 0x800000p-23f, 0x800000p-23f);
    Vec4_Set(&uv[1], uv0.z, uv0.w, 0x800000p-23f, 0x800000p-23f);
    Vec4_Set(&uv[2], uv1.x, uv1.y, 0x800000p-23f, 0x800000p-23f);
    Vec4_Set(&uv[3], uv1.z, uv1.w, 0x800000p-23f, 0x800000p-23f);
    if (!Vu0Cur_ProjectPointsStq(scr, stq, corner, uv, 4)) {
        return;
    }
    p = (EftWStripPkt * __ptr32 __uptr )gOtCur;
    gOtCur = (u32 * __ptr32 __uptr )(p + 1);
    if (p == 0) {
        return;
    }
    ctx = layer >= 2;
    p->prim = ((u64)abe << 6) | ((u64)ctx << 9) | 0x1C;
    p->dmaTag = 0x20000008;
    p->vif0 = 0x10000000;
    p->vif1 = 0x50000008;
    p->gifTag = 0xE400000000008001;
    p->regs = 0x42142142142160 + (ctx << 4);
    p->next = 0;
    z = (scr[0].z + scr[1].z + scr[2].z + scr[3].z) >> 10;
    if (noDepth) {
        scr[0].z = 0xFFFFFF;
        scr[1].z = 0xFFFFFF;
        scr[2].z = 0xFFFFFF;
        scr[3].z = 0xFFFFFF;
    }
    Vec4_ToInt(&col, ((Vec4 * __ptr32 __uptr )(&color)));
    p->v[0].rgbaq.r = col.x;
    p->v[0].rgbaq.g = col.y;
    p->v[0].rgbaq.b = col.z;
    p->v[0].rgbaq.a = col.w;
    p->v[0].rgbaq.q = stq[0].z;
    p->v[1].rgbaq.r = col.x;
    p->v[1].rgbaq.g = col.y;
    p->v[1].rgbaq.b = col.z;
    p->v[1].rgbaq.a = col.w;
    p->v[1].rgbaq.q = stq[1].z;
    p->v[2].rgbaq.r = col.x;
    p->v[2].rgbaq.g = col.y;
    p->v[2].rgbaq.b = col.z;
    p->v[2].rgbaq.a = col.w;
    p->v[2].rgbaq.q = stq[2].z;
    p->v[3].rgbaq.r = col.x;
    p->v[3].rgbaq.g = col.y;
    p->v[3].rgbaq.b = col.z;
    p->v[3].rgbaq.a = col.w;
    p->v[3].rgbaq.q = stq[3].z;
    p->v[0].st.s = stq[0].x;
    p->v[0].st.t = stq[0].y;
    p->v[1].st.s = stq[1].x;
    p->v[1].st.t = stq[1].y;
    p->v[2].st.s = stq[2].x;
    p->v[2].st.t = stq[2].y;
    p->v[3].st.s = stq[3].x;
    p->v[3].st.t = stq[3].y;
    p->v[0].xyz.x = scr[0].x;
    p->v[0].xyz.y = scr[0].y;
    p->v[0].xyz.z = scr[0].z;
    p->v[0].xyz.f = 0xFF;
    p->v[1].xyz.x = scr[1].x;
    p->v[1].xyz.y = scr[1].y;
    p->v[1].xyz.z = scr[1].z;
    p->v[1].xyz.f = 0xFF;
    p->v[2].xyz.x = scr[2].x;
    p->v[2].xyz.y = scr[2].y;
    p->v[2].xyz.z = scr[2].z;
    p->v[2].xyz.f = 0xFF;
    p->v[3].xyz.x = scr[3].x;
    p->v[3].xyz.y = scr[3].y;
    p->v[3].xyz.z = scr[3].z;
    p->v[3].xyz.f = 0xFF;
    p->tex0 = (*(u64 * __ptr32 __uptr )((u32)(tex) + ((texIdx) << 4)));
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
    e->tail->next = (OtPrim * __ptr32 __uptr )p;
    e->tail = (OtPrim * __ptr32 __uptr )p;
}



void EftLink_DrawQuadClipped(Vec4 *corner, EftWVec uv0, EftWVec uv1, EftWVec color, s32 layer, s32 texIdx,
                             s32 noDepth, EftWTexEntry *tex) {
    Vec4 c[4];
    Vec4 uv[4];
    EftWVert v[9];

    Vec4_Set(&uv[0], uv0.x, uv0.y, 0x800000p-23f, 0x800000p-23f);
    Vec4_Set(&uv[1], uv0.z, uv0.w, 0x800000p-23f, 0x800000p-23f);
    Vec4_Set(&uv[2], uv1.x, uv1.y, 0x800000p-23f, 0x800000p-23f);
    Vec4_Set(&uv[3], uv1.z, uv1.w, 0x800000p-23f, 0x800000p-23f);
    Vec4_Copy(&c[0], &corner[0]);
    Vec4_Copy(&c[1], &corner[1]);
    Vec4_Copy(&c[2], &corner[2]);
    Vec4_Copy(&c[3], &corner[3]);
    ClipVtx_Set(&v[0], &c[0], &uv[0], ((Vec4 * __ptr32 __uptr )(&color)));
    ClipVtx_Set(&v[1], &c[1], &uv[1], ((Vec4 * __ptr32 __uptr )(&color)));
    ClipVtx_Set(&v[2], &c[2], &uv[2], ((Vec4 * __ptr32 __uptr )(&color)));
    EftGfx_DrawPolyScaledZ(v, layer, 1, 0, noDepth, 0, (*(u64 * __ptr32 __uptr )((u32)(tex) + ((texIdx) << 4))), 0x800000p-22f);
    ClipVtx_Set(&v[0], &c[1], &uv[1], ((Vec4 * __ptr32 __uptr )(&color)));
    ClipVtx_Set(&v[1], &c[2], &uv[2], ((Vec4 * __ptr32 __uptr )(&color)));
    ClipVtx_Set(&v[2], &c[3], &uv[3], ((Vec4 * __ptr32 __uptr )(&color)));
    EftGfx_DrawPolyScaledZ(v, layer, 1, 0, noDepth, 0, (*(u64 * __ptr32 __uptr )((u32)(tex) + ((texIdx) << 4))), 0x800000p-22f);
}


void EftLink_SetKey(EftWLink *w, s32 i) {
    EftWLinkDef * __ptr32 __uptr def = w->arg.def;
    EftWLinkKey * __ptr32 __uptr key;

    w->rotX = def->rotX[i];
    w->rotXRange = def->rotXRange[i];
    w->rotZ = def->rotZ[i];
    w->rotZRange = def->rotZRange[i];
    key = w->arg.key;
    w->dirAng = def->dirAng[i];
    w->dirAngRange = def->dirAngRange[i];
    w->spin = def->spin[i];
    w->spinRange = def->spinRange[i];
    w->twist = def->twist[i];
    w->ofsX = def->ofsX[i];
    w->ofsY = def->ofsY[i];
    w->unk1A0 = def->unk84[i];
    w->unk1A8 = def->unk90[i];
    w->dist = def->dist[i];
    w->distRange = def->distRange[i];
    w->distBase = def->distBase[i];
    w->size[0] = def->size[i][0];
    w->size[1] = def->size[i][1];
    w->size[2] = def->size[i][2];
    w->sizeRange[0] = def->sizeRange[i][0];
    w->sizeRange[1] = def->sizeRange[i][1];
    w->sizeRange[2] = def->sizeRange[i][2];
    w->life = def->life[i];
    w->lifeRange = def->lifeRange[i];
    w->wait = def->wait[i];
    w->waitRange = def->waitRange[i];
    w->pulse[0] = def->pulse[i][0];
    w->pulse[1] = def->pulse[i][1];
    w->pulseTime = def->pulseTime[i];
    w->mulR[0] = key->mulR[i][0];
    w->mulR[1] = key->mulR[i][1];
    w->mulG[0] = key->mulG[i][0];
    w->mulG[1] = key->mulG[i][1];
    w->mulB[0] = key->mulB[i][0];
    w->mulB[1] = key->mulB[i][1];
    w->mulTime = key->mulTime[i];
    w->fade0 = key->fade0[i];
    w->fade1 = key->fade1[i];
    Vec4_Copy(&w->col0, &key->col0[i]);
    Vec4_Copy(&w->col1, &key->col1[i]);
    Vec4_Copy(&w->col0Range, &key->col0Range[i]);
    Vec4_Copy(&w->col1Range, &key->col1Range[i]);
}

void EftLink_SelectTex(EftWLink *w, EftWTexEntry *tbl, s32 a, s32 b);

extern void Vec4_Set(Vec4 *dst, f32 x, f32 y, f32 z, f32 w);
extern void Vec3_Sub(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec3_Scale(Vec4 *dst, Vec4 *src, f32 s);
extern f32 Rand_FloatRange(f32 lo, f32 hi);
extern s32 Rand_IntRange(s32 lo, s32 hi);
extern s32 Port_Rand(void);
extern f32 Port_cosf(f32 x);
extern f32 Port_sinf(f32 x);
extern f32 EftMath_WrapAngle(f32 a);
extern u64 EftVram_AddImage(EftWTexEntry *e, s32 a, s32 b);
extern u64 EftVram_AddClut(EftWTexEntry *e);
extern void Vec4_Clamp(Vec4 *dst, Vec4 *src, f32 lo, f32 hi);
extern void Vu0Cur_Translate(Vec4 *v);
extern void Vu0Cur_ScaleDiagUniform(f32 s);
extern void Vu0Cur_RotateZ(f32 a);
extern void Vu0Cur_RotateX(f32 a);
extern void Vu0Cur_RotateY(f32 a);
extern void Vu0Cur_MulVec4(Vec4 *dst, Vec4 *src);

void EftLink_InitNode(EftWLinkNode *p, EftWLink *w);
void EftLink_LinkNode(EftWLinkNode * __ptr32 __uptr *head, EftWLinkNode * __ptr32 __uptr *tail, EftWLinkNode *p);
void EftLink_UnlinkNode(EftWLinkNode * __ptr32 __uptr *head, EftWLinkNode * __ptr32 __uptr *tail, EftWLinkNode *p);
void EftLink_BuildCorners(EftWLinkNode *p, EftWLink *w);
extern void Vu0Cur_Push(void);
extern void Vu0Cur_LoadIdentity(void);
extern void Vu0Cur_Pop(void);

extern EftWLinkMgr * __ptr32 __uptr gEftLink;
extern u8 gEftLinkClass[0x18];



void EftLink_SelectTex(EftWLink *w, EftWTexEntry *tbl, s32 a, s32 b) {
    if (a == b) {
        w->texIdx = b;
    } else {
        w->texIdx = a + b;
    }
    w->tex = tbl[a];
    w->clut = tbl[b];
}


void EftLink_BuildTex(EftWLink *w) {
    EftWLinkArg * __ptr32 __uptr arg = &w->arg;

    if (arg->tex != 0) {
        if (!(arg->tex->built & (1 << w->texIdx))) {
            u64 t = EftVram_AddImage(&w->tex, 1, 0);

            t |= EftVram_AddClut(&w->clut) << 37;
            arg->tex->e[w->texIdx].tex0 = t;
            arg->tex->built |= 1 << w->texIdx;
        }
    }
}




EftWLinkNode *EftLink_NewNode(EftWLink *w, EftWVec pos, f32 t) {
    EftWLinkNode * __ptr32 __uptr p;
    u8 i;

    if (gEftLink->next >= 200) {
        gEftLink->next = 0;
    }
    i = gEftLink->next;
    do {
        p = &gEftLink->ptcl[i];
        i++;
        if (i >= 200) {
            i = 0;
        }
        if (p->flags == 0) {
            EftLink_InitNode(p, w);
            Vec4_Copy(&p->origin, (Vec4 * __ptr32 __uptr )&pos);
            p->twist = EftMath_WrapAngle(w->twist * 0xc90fdap-21f * t);
            p->next = 0;
            p->prev = 0;
            p->flags |= 1;
            EftLink_LinkNode(&w->head, &w->tail, p);
            gEftLink->next = i;
            return p;
        }
    } while (i != gEftLink->next);
    return 0;
}






void EftLink_InitNode(EftWLinkNode *p, EftWLink *w) {
    EftWLinkDef * __ptr32 __uptr def = w->arg.def;
    s32 flip = 1;
    Vec4 c1;
    f32 sz[3];
    f32 a;
    f32 r = 0x0p0f;

    Vec4_Set(&p->unk70, 0x0p0f, 0x0p0f, 0x800000p-23f, 0x800000p-23f);
    Vec4_Set(&p->ofs, w->ofsX, w->ofsY, 0x0p0f, 0x800000p-23f);
    a = Rand_FloatRange(w->rotX, w->rotX + w->rotXRange);
    p->rotX = EftMath_WrapAngle(a * 0xc90fdap-21f);
    a = Rand_FloatRange(w->rotZ, w->rotZ + w->rotZRange);
    p->rotZ = EftMath_WrapAngle(a * 0xc90fdap-21f);
    p->twist = 0x0p0f;
    p->spin = EftMath_WrapAngle(Rand_FloatRange(w->spin, w->spin + w->spinRange) * 0xc90fdap-22f);
    if (def->flags & 0x100) {
        if (w->spin < 0x0p0f && 0x0p0f < w->spin + w->spinRange) {
            flip = 0;
        }
        if (0x0p0f < w->spin && w->spin + w->spinRange < 0x0p0f) {
            flip = 0;
        }
        if (!(Rand_IntRange(0, 0x400) & 1) && flip) {
            p->spin = -p->spin;
        }
    }
    a = EftMath_WrapAngle(Rand_FloatRange(w->dirAng, w->dirAng + w->dirAngRange) * 0xc90fdap-21f);
    r = w->distBase + Rand_FloatRange(w->dist, w->dist + w->distRange);
    p->dir.x = Port_cosf(a) * r;
    p->dir.y = Port_sinf(a) * r;
    p->dir.z = 0x0p0f;
    p->dir.w = 0x800000p-23f;
    if ((def->flags & 8) && p->spin < p->dir.z) {
        Vec4_Set(&p->uv0, 0xfc0000p-24f, 0x800000p-29f, 0x800000p-29f, 0x800000p-29f);
        Vec4_Set(&p->uv1, 0xfc0000p-24f, 0xfc0000p-24f, 0x800000p-29f, 0xfc0000p-24f);
        p->flags |= 0x80;
    } else {
        Vec4_Set(&p->uv0, 0x800000p-29f, 0x800000p-29f, 0x800000p-29f, 0xfc0000p-24f);
        Vec4_Set(&p->uv1, 0xfc0000p-24f, 0x800000p-29f, 0xfc0000p-24f, 0xfc0000p-24f);
    }
    if (def->flags & 0x80) {
        p->texFrame = Rand_IntRange(0, w->texFrames - 0x800000p-23f);
    }
    p->life = Rand_FloatRange(w->life, w->life + w->lifeRange) * 0xf00000p-19f;
    p->age = 0x0p0f;
    p->delay = Rand_FloatRange(w->wait, w->wait + w->waitRange) * 0xf00000p-19f;
    p->fadeIn = p->life * def->fadeIn;
    p->fadeOut = p->life * (0x800000p-23f - def->fadeOut);
    p->flags = 0;
    if (!(def->flags & 0x20)) {
        p->flags = 0x800;
    } else if (def->flags & 0x40) {
        if (!(Port_Rand() & 1)) {
            p->flags |= 0x800;
        }
    }
    p->fadeTime = p->life * (w->fade1 - w->fade0);
    p->fadeT = 0x0p0f;
    p->col0.x = Rand_FloatRange(w->col0.x, w->col0.x + w->col0Range.x);
    p->col0.y = Rand_FloatRange(w->col0.y, w->col0.y + w->col0Range.y);
    p->col0.z = Rand_FloatRange(w->col0.z, w->col0.z + w->col0Range.z);
    p->col0.w = Rand_FloatRange(w->col0.w, w->col0.w + w->col0Range.w);
    c1.x = Rand_FloatRange(w->col1.x, w->col1.x + w->col1Range.x);
    c1.y = Rand_FloatRange(w->col1.y, w->col1.y + w->col1Range.y);
    c1.z = Rand_FloatRange(w->col1.z, w->col1.z + w->col1Range.z);
    c1.w = Rand_FloatRange(w->col1.w, w->col1.w + w->col1Range.w);
    Vec4_Clamp(&p->col0, &p->col0, 0x0p0f, 0xff0000p-16f);
    Vec4_Clamp(&c1, &c1, 0x0p0f, 0xff0000p-16f);
    Vec3_Sub(&p->colDelta, &c1, &p->col0);
    Vec4_Copy(&p->col, &p->col0);
    sz[0] = Rand_FloatRange(w->size[0], w->size[0] + w->sizeRange[0]);
    sz[1] = Rand_FloatRange(w->size[1], w->size[1] + w->sizeRange[1]);
    sz[2] = Rand_FloatRange(w->size[2], w->size[2] + w->sizeRange[2]);
    p->sizeVel0 = (sz[1] - sz[0]) / (p->life * def->sizeSplit);
    p->sizeVel1 = (sz[2] - sz[1]) / (p->life * (0x800000p-23f - def->sizeSplit));
    p->size = sz[0];
    if (def->flags & 0x800) {
        p->pulseTime = w->pulseTime * 0xf00000p-19f;
        p->pulseT = 0x0p0f;
        p->pulseD = w->pulse[1] - w->pulse[0];
        p->pulse0 = w->pulse[0];
        p->scale = w->pulse[0];
    } else {
        p->scale = 0x800000p-23f;
    }
    if (def->flags & 0x1000) {
        p->mulTime = w->mulTime * 0xf00000p-19f;
        p->mulT = 0x0p0f;
        p->mulD[0] = w->mulR[1] - w->mulR[0];
        p->mulD[1] = w->mulG[1] - w->mulG[0];
        p->mulD[2] = w->mulB[1] - w->mulB[0];
        p->mul0[0] = w->mulR[0];
        p->mul0[1] = w->mulG[0];
        p->mul0[2] = w->mulB[0];
    }
}







void EftLink_StepNodes(EftWLink *w, f32 alpha) {
    EftWLinkNode * __ptr32 __uptr p = w->head;
    f32 mul[3] = { 0x800000p-23f, 0x800000p-23f, 0x800000p-23f };
    EftWLinkDef * __ptr32 __uptr def = w->arg.def;
    f32 t = 0x0p0f;
    f32 a;
    f32 u2;
    f32 u;

    for (; p != 0; p = p->next) {
        if (0x0p0f < p->delay) {
            p->delay -= 0x800000p-23f;
            continue;
        }
        t = (((p->age / p->life) < 0x0p0f) ? 0x0p0f : ((0x800000p-23f < (p->age / p->life)) ? 0x800000p-23f : (p->age / p->life)));
        u = 0x0p0f;
        if (def->flags & 0x800) {
            u = (((p->pulseT / p->pulseTime) < 0x0p0f) ? 0x0p0f : ((0x800000p-23f < (p->pulseT / p->pulseTime)) ? 0x800000p-23f : (p->pulseT / p->pulseTime)));
            p->scale = p->pulse0 + p->pulseD * u;
            if (!(p->flags & 0x10000)) {
                p->pulseT = p->pulseT + 0x800000p-23f;
            } else {
                p->pulseT = p->pulseT - 0x800000p-23f;
            }
            if (p->pulseT < 0x0p0f || p->pulseTime <= p->pulseT) {
                p->flags ^= 0x10000;
                p->pulseT = (((p->pulseT) < 0x0p0f) ? 0x0p0f : (((p->pulseTime) < (p->pulseT)) ? (p->pulseTime) : (p->pulseT)));
            }
        }
        u2 = 0x0p0f;
        if (def->flags & 0x1000) {
            u2 = (((p->mulT / p->mulTime) < 0x0p0f) ? 0x0p0f : ((0x800000p-23f < (p->mulT / p->mulTime)) ? 0x800000p-23f : (p->mulT / p->mulTime)));
            mul[0] = p->mul0[0] + p->mulD[0] * u2;
            mul[1] = p->mul0[1] + p->mulD[1] * u2;
            mul[2] = p->mul0[2] + p->mulD[2] * u2;
            if (!(p->flags & 0x20000)) {
                p->mulT = p->mulT + 0x800000p-23f;
            } else {
                p->mulT = p->mulT - 0x800000p-23f;
            }
            if (p->mulT < 0x0p0f || p->mulTime <= p->mulT) {
                p->flags ^= 0x20000;
                p->mulT = (((p->mulT) < 0x0p0f) ? 0x0p0f : (((p->mulTime) < (p->mulT)) ? (p->mulTime) : (p->mulT)));
            }
        } else {
            mul[0] = 0x800000p-23f;
            mul[1] = 0x800000p-23f;
            mul[2] = 0x800000p-23f;
        }
        if (t < def->sizeSplit) {
            p->size += p->sizeVel0;
        } else {
            p->size += p->sizeVel1;
        }
        p->rotZ += p->spin;
        p->rotZ = EftMath_WrapAngle(p->rotZ);
        if (t < def->fadeIn) {
            a = p->age / p->fadeIn;
        } else {
            a = 0x800000p-23f;
        }
        if (def->fadeOut <= t) {
            a = 0x800000p-23f - (p->age - (p->life - p->fadeOut)) / p->fadeOut;
        }
        if (p->flags & 0x800) {
            f32 u = (((p->fadeT / p->fadeTime) < 0x0p0f) ? 0x0p0f : ((0x800000p-23f < (p->fadeT / p->fadeTime)) ? 0x800000p-23f : (p->fadeT / p->fadeTime)));
            p->col.x = (p->col0.x + p->colDelta.x * u) * mul[0];
            p->col.y = (p->col0.y + p->colDelta.y * u) * mul[1];
            p->col.z = (p->col0.z + p->colDelta.z * u) * mul[2];
            if (w->fade0 <= t && t < w->fade1) {
                p->fadeT += 0x800000p-23f;
            }
        } else {
            p->col.x = p->col0.x * mul[0];
            p->col.y = p->col0.y * mul[1];
            p->col.z = p->col0.z * mul[2];
        }
        p->col.w = p->col0.w * a * alpha;
        Vec4_Clamp(&p->col, &p->col, 0x0p0f, 0xff0000p-16f);
        if (w->flags & 0x100) {
            u8 f = 0;

            if (!(p->texFrame < 0x0p0f)) {
                if (w->texFrames - 0x800000p-23f < p->texFrame) {
                    f = w->texFrames - 0x800000p-23f;
                } else {
                    f = p->texFrame;
                }
            }
            if (p->flags & 0x80) {
                Vec4_Set(&p->uv0, w->uv[f][2], w->uv[f][1], w->uv[f][0], w->uv[f][1]);
                Vec4_Set(&p->uv1, w->uv[f][2], w->uv[f][3], w->uv[f][0], w->uv[f][3]);
            } else {
                Vec4_Set(&p->uv0, w->uv[f][0], w->uv[f][1], w->uv[f][2], w->uv[f][1]);
                Vec4_Set(&p->uv1, w->uv[f][0], w->uv[f][3], w->uv[f][2], w->uv[f][3]);
            }
            if ((s32)w->frame % def->texStep == 0) {
                p->texFrame += 0x800000p-23f;
                if (w->texFrames <= p->texFrame) {
                    p->texFrame = 0x0p0f;
                }
            }
        }
        if (0x0p0f < p->col.w && 0x0p0f < p->size) {
            if (!(def->flags & 0x10)) {
                Vu0Cur_Push();
                Vu0Cur_LoadIdentity();
                EftLink_BuildCorners(p, w);
                Vu0Cur_Pop();
            }
            p->flags |= 0x40;
        } else {
            p->flags &= ~0x40;
        }
        p->age += 0x800000p-23f;
        if (p->life <= p->age) {
            s32 old = p->flags;

            p->flags &= ~1;
            if ((w->flags & 4) || !(old & 0x400)) {
                p->flags = 0;
                EftLink_UnlinkNode(&w->head, &w->tail, p);
            }
        }
        p->flags &= ~0x400;
    }
}



void EftLink_BuildCorners(EftWLinkNode *p, EftWLink *w) {
    EftWLinkDef * __ptr32 __uptr def = w->arg.def;
    Vec4 v;

    Vec4_Set(&p->corner[0], p->size * (-0x800000p-24f), p->size * (-0x800000p-24f), 0x0p0f, 0x800000p-23f);
    Vec4_Set(&p->corner[1], p->size * (-0x800000p-24f), p->size * 0x800000p-24f, 0x0p0f, 0x800000p-23f);
    Vec4_Set(&p->corner[2], p->size * 0x800000p-24f, p->size * (-0x800000p-24f), 0x0p0f, 0x800000p-23f);
    Vec4_Set(&p->corner[3], p->size * 0x800000p-24f, p->size * 0x800000p-24f, 0x0p0f, 0x800000p-23f);
    Vu0Cur_Translate(&p->ofs);
    Vu0Cur_ScaleDiagUniform(w->arg.size * w->scale * p->scale);
    Vu0Cur_RotateZ(p->rotZ);
    Vu0Cur_RotateX(p->rotX);
    Vu0Cur_RotateZ(p->twist);
    if (!(def->flags & 0x2000)) {
        Vec3_Scale(&v, &p->dir, w->scale);
        Vu0Cur_Translate(&v);
    } else {
        Vu0Cur_Translate(&p->dir);
    }
    Vu0Cur_RotateX(w->pitch);
    Vu0Cur_RotateY(w->yaw);
    Vu0Cur_Translate(&p->origin);
    Vu0Cur_MulVec4(&p->corner[0], &p->corner[0]);
    Vu0Cur_MulVec4(&p->corner[1], &p->corner[1]);
    Vu0Cur_MulVec4(&p->corner[2], &p->corner[2]);
    Vu0Cur_MulVec4(&p->corner[3], &p->corner[3]);
}


void EftLink_LinkNode(EftWLinkNode * __ptr32 __uptr *head, EftWLinkNode * __ptr32 __uptr *tail, EftWLinkNode *p) {
    if (*head == 0) {
        *head = p;
        *tail = p;
    } else {
        p->prev = *tail;
        (*tail)->next = p;
        *tail = p;
    }
}


void EftLink_UnlinkNode(EftWLinkNode * __ptr32 __uptr *head, EftWLinkNode * __ptr32 __uptr *tail, EftWLinkNode *p) {
    if (*head == 0) {
        return;
    }
    if (p->prev == 0) {
        p = p->next;
        if (p == 0) {
            *head = 0;
            *tail = 0;
        } else {
            *head = p;
            p->prev = 0;
        }
    } else if (p->next == 0) {
        EftWLinkNode * __ptr32 __uptr prev = p->prev;

        *tail = prev;
        prev->next = 0;
    } else {
        p->next->prev = p->prev;
        p->prev->next = p->next;
    }
}




void EftLink_DrawBillboardClipped(Vec4 *pos, f32 w, f32 h, Vec4 *color, Vec4 *scale, f32 u0, f32 v0, f32 u1,
                                  f32 v1, f32 rot, s32 layer, s32 noDepth, u64 tex0, f32 zScale) {
    EftWVert v[9];
    Mtx44 m;
    Mtx44 inv;
    Vec4 c[4];
    Vec4 uv[4];
    EftWIVec scr;
    s32 i;
    s32 z;

    Vec4_Set(&c[0], -w, -h, 0x0p0f, 0x800000p-23f);
    Vec4_Set(&c[1], w, -h, 0x0p0f, 0x800000p-23f);
    Vec4_Set(&c[2], -w, h, 0x0p0f, 0x800000p-23f);
    Vec4_Set(&c[3], w, h, 0x0p0f, 0x800000p-23f);
    Mtx_Translate(&m, &gEftLink->camMtx, scale);
    Mtx_RotateZ(&m, &m, rot);
    Mtx_InverseRT(&inv, &gBtlCamView->unk40);
    inv.m[3][0] = 0x0p0f;
    inv.m[3][1] = 0x0p0f;
    inv.m[3][2] = 0x0p0f;
    Mtx_Mul(&m, &inv, &m);
    for (i = 0; i < 4; i++) {
        Mtx_MulVec4(&c[i], &m, &c[i]);
        Vec3_Add(&c[i], &c[i], pos);
        c[i].w = 0x800000p-23f;
    }
    Vu0Cur_ProjectPoint(&scr, pos);
    z = scr.z >> 8;
    if (scr.z >= 0) {
        Vec4_Set(&uv[0], u0, v0, 0x800000p-23f, 0x0p0f);
        Vec4_Set(&uv[1], u1, v0, 0x800000p-23f, 0x0p0f);
        Vec4_Set(&uv[2], u0, v1, 0x800000p-23f, 0x0p0f);
        Vec4_Set(&uv[3], u1, v1, 0x800000p-23f, 0x0p0f);
        for (i = 0; i < 2; i++) {
            ClipVtx_Set(&v[0], &c[i], &uv[i], color);
            ClipVtx_Set(&v[1], &c[i + 1], &uv[i + 1], color);
            ClipVtx_Set(&v[2], &c[i + 2], &uv[i + 2], color);
            EftGfx_DrawPolyFixedZ(v, layer, 0, 0, noDepth, 0, tex0, z * zScale);
        }
    }
}







void EftLink_DrawBillboard(Vec4 *pos, f32 w, f32 h, Vec4 *color, s32 offX, s32 offY, f32 u0, f32 v0, f32 u1,
                           f32 v1, f32 rot, s32 layer, s32 noDepth, u64 tex0) {
    Mtx44 m;
    Vec4 aspect;
    Vec4 a;
    Vec4 b;
    Vec4 c;
    Vec4 d;
    EftWIVec scr;
    EftWIVec ia;
    EftWIVec ib;
    EftWIVec ic;
    EftWIVec id;
    f32 scale = gBtlCamView->screenDist;
    s32 sw;
    s32 sh;
    s32 k;
    s32 oy;
    s32 z;
    s32 zz;
    s32 x0, y0, x1, y1, x2, y2, x3, y3;
    s32 abe = 1;
    s32 ctx;
    s32 l;
    u32 alpha;
    EftWQuadPkt * __ptr32 __uptr p;
    OtEntry * __ptr32 __uptr e;


    ({ __auto_type __r2l1 = (0x800000p-23f); __auto_type __r2l2 = (0x800000p-23f); __auto_type __r2l3 = (0x955555p-23f * Port_WideFactor()); __auto_type __r2l4 = (0x800000p-23f); __auto_type __r2l5 = (&aspect); Vec4_Set(__r2l5, __r2l4, __r2l3, __r2l2, __r2l1); });



    pos->w = 0x800000p-23f;
    Vu0Cur_ProjectPoint(&scr, pos);
    sw = w;
    sh = h;
    scale *= 0x800000p-11f;
    z = scr.z >> 8;
    scale /= scr.w;
    k = scale;
    sw = (sw * k) >> 12;
    sh = (sh * k) >> 12;
    if (offX >= 0) {
        offX = (offX * k) >> 12;
    } else {
        offX = -((-offX * k) >> 12);
    }
    if (offY >= 0) {
        oy = (offY * k) >> 12;
    } else {
        oy = -((-offY * k) >> 12);
    }




    __asm__("");
    if (sw < 2) {
        return;
    }
    if (sh < 2) {
        return;
    }
    Vec4_Set(&a, offX - sw, oy - sh, 0x0p0f, 0x800000p-23f);
    Vec4_Set(&b, offX - sw, sh + oy, 0x0p0f, 0x800000p-23f);
    Vec4_Set(&c, sw + offX, oy - sh, 0x0p0f, 0x800000p-23f);
    Vec4_Set(&d, sw + offX, sh + oy, 0x0p0f, 0x800000p-23f);
    Mtx_RotateZ(&m, &gEftLink->camMtx, rot);
    Mtx_MulVec4(&a, &m, &a);
    Mtx_MulVec4(&b, &m, &b);
    Mtx_MulVec4(&c, &m, &c);
    Mtx_MulVec4(&d, &m, &d);
    Vec4_Mul(&a, &a, &aspect);
    Vec4_Mul(&b, &b, &aspect);
    Vec4_Mul(&c, &c, &aspect);
    Vec4_Mul(&d, &d, &aspect);
    Vec4_ToInt(&ia, &a);
    Vec4_ToInt(&ib, &b);
    Vec4_ToInt(&ic, &c);
    Vec4_ToInt(&id, &d);
    if (EftLink_IsCornerOffScreen(scr.x + ia.x, scr.y + ia.y, scr.z)) {
        return;
    }
    if (EftLink_IsCornerOffScreen(scr.x + ib.x, scr.y + ib.y, scr.z)) {
        return;
    }
    if (EftLink_IsCornerOffScreen(scr.x + ic.x, scr.y + ic.y, scr.z)) {
        return;
    }
    if (EftLink_IsCornerOffScreen(scr.x + id.x, scr.y + id.y, scr.z)) {
        return;
    }
    if (noDepth) {
        scr.z = 0xFFFFFF;
    }
    zz = (scr.z >> 8) << 8;
    p = (EftWQuadPkt * __ptr32 __uptr )gOtCur;
    x0 = scr.x + ia.x;
    y0 = scr.y + ia.y;
    x1 = scr.x + ib.x;
    y1 = scr.y + ib.y;
    x2 = scr.x + ic.x;
    y2 = scr.y + ic.y;
    x3 = scr.x + id.x;
    gOtCur = (u32 * __ptr32 __uptr )(p + 1);
    y3 = scr.y + id.y;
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


EftWTask *EftLink_Create(EftWLinkArg *arg) {
    if (gEftLink == 0) {
        return 0;
    }
    if (arg == 0) {
        return 0;
    }
    return BtlTaskList_AddTail(gEftLink->list, gEftLinkClass, arg);
}



void EftLink_Stop(EftWTask *task) {
    EftWLink * __ptr32 __uptr w;
    s32 now = 1;

    if (gEftLink == 0) {
        return;
    }
    if (task == 0) {
        return;
    }
    if (task->cls[0] != EftLink_Update) {
        return;
    }
    w = task->work;
    if (w == 0) {
        return;
    }
    if (w->flags & 0x1000) {
        return;
    }
    if (!(w->flags & 1)) {
        return;
    }
    if (0x0p0f < w->stopDelay) {
        w->flags |= 8;
        now = 0;
    }
    if (0x0p0f < w->fadeMax) {
        w->flags |= 0x20;
        now = 0;
    }
    if (now) {
        w->flags |= 4;
    }
    w->flags |= 0x1000;
}


void EftLink_Kill(EftWTask *task) {
    EftWLink * __ptr32 __uptr w;

    if (gEftLink == 0) {
        return;
    }
    if (task == 0) {
        return;
    }
    if (task->cls[0] != EftLink_Update) {
        return;
    }
    w = task->work;
    if (w == 0) {
        return;
    }
    if (w->flags & 1) {
        w->flags |= 0x14;
    }
}


void EftLink_SetFade(EftWTask *task, s32 frames) {
    EftWLink * __ptr32 __uptr w;

    if (gEftLink == 0) {
        return;
    }
    if (task == 0) {
        return;
    }
    if (task->cls[0] != EftLink_Update) {
        return;
    }
    w = task->work;
    if (w == 0) {
        return;
    }
    if (w->flags & 1) {
        w->fade = frames;
        w->fadeMax = frames;
    }
}


void EftLink_SetEnds(EftWTask *task, EftWVec pos, EftWVec pos2) {
    EftWLink * __ptr32 __uptr w;

    if (gEftLink == 0) {
        return;
    }
    if (task == 0) {
        return;
    }
    if (task->cls[0] != EftLink_Update) {
        return;
    }
    w = task->work;
    if (w == 0) {
        return;
    }
    if (w->flags & 1) {
        Vec4_Copy(&w->arg.pos, (Vec4 * __ptr32 __uptr )&pos);
        Vec4_Copy(&w->arg.pos2, (Vec4 * __ptr32 __uptr )&pos2);
    }
}


void EftLink_SetPos(EftWTask *task, EftWVec pos) {
    EftWLink * __ptr32 __uptr w;

    if (gEftLink == 0) {
        return;
    }
    if (task == 0) {
        return;
    }
    if (task->cls[0] != EftLink_Update) {
        return;
    }
    w = task->work;
    if (w == 0) {
        return;
    }
    if (w->flags & 1) {
        Vec4_Copy(&w->arg.pos, (Vec4 * __ptr32 __uptr )&pos);
    }
}


void EftLink_SetPos2(EftWTask *task, EftWVec pos) {
    EftWLink * __ptr32 __uptr w;

    if (gEftLink == 0) {
        return;
    }
    if (task == 0) {
        return;
    }
    if (task->cls[0] != EftLink_Update) {
        return;
    }
    w = task->work;
    if (w == 0) {
        return;
    }
    if (w->flags & 1) {
        Vec4_Copy(&w->arg.pos2, (Vec4 * __ptr32 __uptr )&pos);
    }
}
# 1076 "/src/src/battle/eft_w.c"
void EftLink_Warp(EftWTask *task, EftWVec pos) {
    f32 x = pos.x;

    if (x < 0x0p0f) {
        x = 0x0p0f;
    }
}



void EftLink_SetDir(EftWTask *task, EftWVec dir) {
    f32 x = dir.x;

    if (x < 0x0p0f) {
        x = 0x0p0f;
    }
}


void EftLink_SetSize(EftWTask *task, f32 size) {
    EftWLink * __ptr32 __uptr w;

    if (gEftLink == 0) {
        return;
    }
    if (task == 0) {
        return;
    }
    if (task->cls[0] != EftLink_Update) {
        return;
    }
    w = task->work;
    if (w == 0) {
        return;
    }
    if (w->flags & 1) {
        w->arg.size = size;
    }
}


void EftLink_SetRate(EftWTask *task, f32 rate) {
    EftWLink * __ptr32 __uptr w;

    if (gEftLink == 0) {
        return;
    }
    if (task == 0) {
        return;
    }
    if (task->cls[0] != EftLink_Update) {
        return;
    }
    w = task->work;
    if (w == 0) {
        return;
    }
    if (w->flags & 1) {
        w->arg.rate = rate;
    }
}


void EftLink_SetTex(EftWTask *task, EftWTexSet *tex, s32 a, s32 b) {
    EftWLink * __ptr32 __uptr w;

    if (gEftLink == 0) {
        return;
    }
    if (task == 0) {
        return;
    }
    if (task->cls[0] == EftLink_Update) {
        w = task->work;
        if (w != 0 && (w->flags & 1)) {
            w->arg.tex = tex;
            EftLink_SelectTex(w, tex->e, a, b);
        }
    }
}


void EftLink_SetDelay(EftWTask *task, s32 v) {
    EftWLink * __ptr32 __uptr w;

    if (gEftLink == 0) {
        return;
    }
    if (task == 0) {
        return;
    }
    if (task->cls[0] != EftLink_Update) {
        return;
    }
    w = task->work;
    if (w == 0) {
        return;
    }
    if (w->flags & 1) {
        w->delay = (f32)v / 0xf00000p-19f;
    }
}


void EftLink_SetStopDelay(EftWTask *task, s32 v) {
    EftWLink * __ptr32 __uptr w;

    if (gEftLink == 0) {
        return;
    }
    if (task == 0) {
        return;
    }
    if (task->cls[0] != EftLink_Update) {
        return;
    }
    w = task->work;
    if (w == 0) {
        return;
    }
    if (w->flags & 1) {
        w->stopDelay = v;
    }
}


s32 EftLink_SetFlag200(EftWTask *task) {
    EftWLink * __ptr32 __uptr w;

    if (gEftLink == 0) {
        return 0;
    }
    if (task == 0) {
        return 0;
    }
    if (task->cls[0] != EftLink_Update) {
        return 0;
    }
    w = task->work;
    if (w == 0) {
        return 0;
    }
    if (w->flags & 1) {
        w->flags |= 0x200;
    }
    return 1;
}


s32 EftLink_SetType(EftWTask *task, s32 v) {
    EftWLink * __ptr32 __uptr w;

    if (gEftLink == 0) {
        return 0;
    }
    if (task == 0) {
        return 0;
    }
    if (task->cls[0] != EftLink_Update) {
        return 0;
    }
    w = task->work;
    if (w == 0) {
        return 0;
    }
    if (w->flags & 1) {
        w->type = v;
    }
    return 1;
}


s32 EftLink_IsAlive(EftWTask *task) {
    EftWLink * __ptr32 __uptr w;

    if (gEftLink == 0) {
        return 0;
    }
    if (task == 0) {
        return 0;
    }
    if (task->cls[0] != EftLink_Update) {
        return 0;
    }
    w = task->work;
    if (w == 0) {
        return 0;
    }
    if (w->flags & 1) {
        return 1;
    }
    return 0;
}


s32 EftLink_IsCornerOffScreen(s32 x, s32 y, s32 z) {
    if (z <= 0) {
        return 1;
    }
    if (x > 0xFFEF) {
        return 1;
    }
    if (x <= 0) {
        return 1;
    }
    if (y > 0xFFEF) {
        return 1;
    }
    if (y <= 0) {
        return 1;
    }
    return 0;
}

extern s32 BtlPool_GetCurrent(void);
extern void *BtlPool_Alloc(s32 slot, s32 size);
extern void BtlPool_Free(s32 slot, void *ptr);
extern void *BtlTask_CreateChildList(EftWTask *task, s32 count, s32 workSize);
extern void Mtx_StoreIdentity(Mtx44 *m);
extern s32 BtlScene_IsEffectStopped(s32 objId, s32 kind);
extern void Vec3_Add(Vec4 *dst, Vec4 *a, Vec4 *b);
extern f32 Mathf_Asin(f32 x);
extern f32 Port_atan2f(f32 y, f32 x);
extern void BtlTask_SetDead(EftWTask *task);
extern void Vu0Cur_LoadMtx(Mtx44 *m);
extern void EftPart10_InitSpin(EftPart10 *w);
extern void EftPart10_StartKeys(EftPart10 *w);
extern void EftPart10_SetKey(EftPart10 *w, s32 key);
extern void EftPart10_SelectTex(EftPart10 *w, EftWTexSet *tex, s32 a, s32 b);
extern void EftPart10_UpdateKeys(EftPart10 *w);
extern void EftPart10_UpdateSpin(EftPart10 *w);
extern void EftPart10_BuildTex(EftPart10 *w, EftWTexSet *tex);
extern void EftPart10_DrawBillboardClipped(Vec4 *pos, f32 w, f32 h, Vec4 *color, Vec4 *scale, f32 u0, f32 v0, f32 u1,
                                           f32 v1, f32 rot, s32 layer, s32 noDepth, u64 tex0, f32 zScale);
extern void EftPart10_DrawBillboard(Vec4 *pos, Vec4 *color, f32 w, s32 offX, s32 offY, f32 h, f32 u0, f32 v0, s32 layer,
                                    f32 u1, f32 v1, s32 noDepth, u64 tex0, f32 rot);


extern void EftPart10_DrawQuadClipped(Vec4 *corner, Vec4 uv0, Vec4 uv1, Vec4 col, s32 layer, s32 texIdx, s32 noDepth, EftWTexSet *tex);






extern void EftPart10_DrawQuad(Vec4 *corner, Vec4 uv0, Vec4 uv1, Vec4 col, s32 layer, s32 texIdx, s32 noDepth, EftWTexSet *tex);





extern void EftPart10_UnlinkPtcl(EftPart10Ptcl * __ptr32 __uptr *head, EftPart10Ptcl * __ptr32 __uptr *tail, EftPart10Ptcl *p);
extern void EftPart10_UnlinkGroup(EftPart10Grp * __ptr32 __uptr *head, EftPart10Grp * __ptr32 __uptr *tail, EftPart10Grp *g);
extern void EftPart10_LinkGroup(EftPart10Grp * __ptr32 __uptr *head, EftPart10Grp * __ptr32 __uptr *tail, EftPart10Grp *g);
extern void EftPart10_Emit(EftPart10 *w, EftPart10Grp *g, f32 a, f32 b);
extern void EftPart10_BuildCorners(EftPart10Ptcl *p, EftPart10 *w);

void EftPart10_EmitRings(EftPart10 *w);
void EftPart10_Step(f32 alpha, EftPart10 *w);
EftPart10Grp *EftPart10_NewGroup(EftPart10 *w);

extern EftPart10Mgr * __ptr32 __uptr gEftPart10Mgr;
extern EftWView * __ptr32 __uptr gBtlCamView;


void EftPart10Mgr_Init(EftWTask *task) {
    gEftPart10Mgr = ({ __auto_type __r2l6 = (sizeof(EftPart10Mgr)); __auto_type __r2l7 = (BtlPool_GetCurrent()); BtlPool_Alloc(__r2l7, __r2l6); });
    memset(gEftPart10Mgr, 0, sizeof(EftPart10Mgr));
    gEftPart10Mgr->list = BtlTask_CreateChildList(task, 12, sizeof(EftPart10));
    Mtx_StoreIdentity(&gEftPart10Mgr->camMtx);
}


void EftPart10Mgr_Update(EftWTask *task) {
}


void EftPart10Mgr_Reset(EftWTask *task) {
}


void EftPart10Mgr_Term(EftWTask *task) {
    ({ __auto_type __r2l8 = (gEftPart10Mgr); __auto_type __r2l9 = (BtlPool_GetCurrent()); BtlPool_Free(__r2l9, __r2l8); });
    gEftPart10Mgr = 0;
}



void EftPart10_Init(EftWTask *task, EftPart10Arg *arg) {
    EftPart10 * __ptr32 __uptr w = task->work;
    EftPart10Def * __ptr32 __uptr def = arg->def;
    f32 step[2];
    s32 i;
    s32 j;
    s32 n;

    memset(w, 0, sizeof(EftPart10));
    w->arg = *arg;
    w->arg.def = arg->def;
    w->arg.key = arg->key;
    w->arg.tex = arg->tex;
    w->grpHead = 0;
    w->grpTail = 0;
    if (def->flags & 0x40) {
        EftPart10_InitSpin(w);
    } else {
        w->unk258 = 0x0p0f;
        w->scale = 0x800000p-23f;
        w->stopDelay = 0x0p0f;
        w->count = def->count;
    }
    if (def->flags & 0x200) {
        EftPart10_StartKeys(w);
        w->flags |= 0x40000;
    } else {
        EftPart10_SetKey(w, 2);
    }
    EftW_MemsetCall(step, 0, sizeof(step));
    if (def->cols >= 2 || def->rows >= 2) {
        w->texFrames = def->cols * def->rows;
        step[0] = 0x800000p-23f / def->cols;
        step[1] = 0x800000p-23f / def->rows;
        n = 0;
        for (j = 0; j < def->rows; j++) {
            for (i = 0; i < def->cols; i++) {
                w->uv[n][0] = step[0] * i;
                w->uv[n][1] = step[1] * j;
                w->uv[n][2] = step[0] * i + step[0];
                w->uv[n][3] = step[1] * j + step[1];
                n++;
            }
        }
        w->flags |= 0x100;
    }
    w->pitch = EftMath_WrapAngle(def->pitch * 0xc90fdap-22f);
    w->yaw = EftMath_WrapAngle(def->yaw * 0xc90fdap-22f);
    EftPart10_SelectTex(w, w->arg.tex, w->arg.texSel, w->arg.texSel);
    w->flags |= 0x41;
}




void EftPart10_Update(EftWTask *task) {
    EftPart10 * __ptr32 __uptr w = task->work;
    EftPart10Arg * __ptr32 __uptr arg = &w->arg;
    EftPart10Def * __ptr32 __uptr def = arg->def;
    f32 alpha = 0x800000p-23f;

    if (!BtlScene_IsEffectStopped(arg->objId, w->kind)) {
        if (0x0p0f < w->delay) {
            w->delay -= 0x800000p-23f;
        } else {
            if ((w->flags & 0x10) && !(w->flags & 8)) {
                alpha = w->fade / w->fadeTime;
                if (!(w->fade < 0x0p0f)) {
                    w->fade -= 0x800000p-23f;
                } else {
                    w->flags = (w->flags & ~1) | 2;
                }
            }
            if (w->flags & 0x40000) {
                EftPart10_UpdateKeys(w);
            }
            if (def->flags & 0x40) {
                EftPart10_UpdateSpin(w);
            }
            if (!(w->flags & 4)) {
                EftPart10_EmitRings(w);
            }
            EftPart10_Step(alpha, w);
            w->frame += 0x800000p-23f;
            if (w->flags & 0x40000) {
                EftPart10_StartKeys(w);
                if (w->frame >= w->unk180) {
                    EftPart10_SetKey(w, 2);
                    w->flags &= ~0x40000;
                }
            }
            if (arg->life * 0xf00000p-19f <= w->frame && 0x0p0f < arg->life) {
                if (0x0p0f < w->fadeTime) {
                    w->flags |= 0x80010;
                } else {
                    w->flags |= 4;
                }
            }
            if (w->flags & 8) {
                if (0x0p0f < w->timer) {
                    w->timer -= 0x800000p-23f;
                } else {
                    w->flags &= ~8;
                    if (!(w->flags & 0x10)) {
                        w->flags |= 4;
                    }
                }
            }
            if (w->grpHead == 0) {
                if (w->flags & 4) {
                    w->flags |= 2;
                }
            }
            if ((w->flags & 0x20) || (w->flags & 2)) {
                w->flags &= ~1;
                BtlTask_SetDead(task);
            }
        }
    }
    if (!(w->flags & 0x20)) {
        if (!(w->flags & 2)) {
            EftPart10_BuildTex(w, w->arg.tex);
        }
    }
}


void EftPart10_PostUpdate(EftWTask *task) {
}



void EftPart10_Draw(EftWTask *task) {
    EftPart10 * __ptr32 __uptr w = task->work;
    EftPart10Def * __ptr32 __uptr def = w->arg.def;
    Vec4 pos;
    EftPart10Grp * __ptr32 __uptr grp;
    EftPart10Ptcl * __ptr32 __uptr p;

    EftW_MemsetCall(&pos, 0, sizeof(Vec4));
    pos.w = 0x800000p-23f;
    Vu0Cur_Push();
    Vu0Cur_LoadMtx(&gBtlCamView->unk140);
    for (grp = w->grpHead; grp != 0; grp = grp->next) {
        for (p = grp->head; p != 0; p = p->next) {
            if (p->flags & 0x40) {
                if (def->mode == 1) {
                    f32 half = p->size * w->arg.size * w->scale * p->scale * 0x800000p-24f;

                    Vec3_Add(&pos, &p->pos, &w->arg.pos);
                    if (def->flags & 8) {
                        EftPart10_DrawBillboardClipped(&pos, half, half, &p->col, &p->unk20, p->uv0.x, p->uv0.y,
                                                       p->uv1.z, p->uv1.w, p->ang[2], def->blend,
                                                       (w->flags >> 10) & 1, (*(u64 * __ptr32 __uptr )((u32)(w->arg.tex) + ((w->texIdx) << 4))), 0x800000p-22f);
                    } else {
                        EftPart10_DrawBillboard(&pos, &p->col, half * 0x800000p-19f, (s32)p->unk20.x << 4, (s32)p->unk20.y << 4,
                                                half * 0x800000p-19f, p->uv0.x, p->uv0.y, def->blend, p->uv1.z,
                                                p->uv1.w, (w->flags >> 10) & 1, (*(u64 * __ptr32 __uptr )((u32)(w->arg.tex) + ((w->texIdx) << 4))),
                                                p->ang[2]);
                    }
                } else if (def->flags & 8) {
                    EftPart10_DrawQuadClipped(&p->corner[0], *(Vec4 * __ptr32 __uptr )(&p->uv0), *(Vec4 * __ptr32 __uptr )(&p->uv1), *(Vec4 * __ptr32 __uptr )(&p->col), def->blend, w->texIdx, (w->flags >> 10) & 1, w->arg.tex);

                } else {
                    EftPart10_DrawQuad(&p->corner[0], *(Vec4 * __ptr32 __uptr )(&p->uv0), *(Vec4 * __ptr32 __uptr )(&p->uv1), *(Vec4 * __ptr32 __uptr )(&p->col), def->blend, w->texIdx, (w->flags >> 10) & 1, w->arg.tex);

                }
            }
        }
    }
    Vu0Cur_Pop();
}


void EftPart10_Reset(EftWTask *task) {
    BtlTask_SetDead(task);
}


void EftPart10_Term(EftWTask *task) {
    EftPart10 * __ptr32 __uptr w = task->work;
    EftPart10Grp * __ptr32 __uptr grp;
    EftPart10Ptcl * __ptr32 __uptr p;

    for (grp = w->grpHead; grp != 0; grp = grp->next) {
        for (p = grp->head; p != 0; p = p->next) {
            p->flags = 0;
            EftPart10_UnlinkPtcl(&grp->head, &grp->tail, p);
        }
        if (grp->head == 0) {
            grp->flags = 0;
            EftPart10_UnlinkGroup(&w->grpHead, &w->grpTail, grp);
        }
    }
    w->flags = 0;
}




void EftPart10_EmitRings(EftPart10 *w) {
    EftPart10Def * __ptr32 __uptr def = w->arg.def;
    EftPart10Grp * __ptr32 __uptr grp = w->grpHead;
    s32 lim[2];
    f32 step = 0x800000p-23f / w->count * 0xc90fdap-21f;
    s32 i;
    s32 j;
    f32 a;
    f32 b;

    lim[0] = w->count * def->ringFrom;
    lim[1] = w->count * def->ringTo;
    w->twist = 0x0p0f;
    for (i = 0; i < (s32)w->count + 1; i++) {
        if (i >= lim[0] && i <= lim[1]) {
            for (j = 0; j < (s32)w->count; j++) {
                if (grp == 0) {
                    grp = EftPart10_NewGroup(w);
                    if (grp == 0) {
                        continue;
                    }
                }
                if (grp->head == 0) {
                    w->twist += def->twistStep * 0xc90fdap-22f;
                    a = EftMath_WrapAngle(step * i + Rand_FloatRange(w->angA, w->angA + w->angARange) * 0xc90fdap-22f);
                    b = EftMath_WrapAngle(step * j + Rand_FloatRange(w->angB, w->angB + w->angBRange) * 0xc90fdap-22f);
                    EftPart10_Emit(w, grp, a, b);
                }
                grp->flags |= 0x800;
                grp = grp->next;
            }
        }
    }
}





void EftPart10_Step(f32 alpha, EftPart10 *w) {
    f32 mul[3] = { 0x800000p-23f, 0x800000p-23f, 0x800000p-23f };
    EftPart10Def * __ptr32 __uptr def = w->arg.def;
    f32 yaw = 0x0p0f;
    f32 pitch = 0x0p0f;
    EftPart10Grp * __ptr32 __uptr grp;
    EftPart10Ptcl * __ptr32 __uptr p;
    f32 t;
    f32 a;
    f32 u;
    f32 u2;
    f32 v;

    if (def->flags & 1) {
        pitch = EftMath_WrapAngle(Mathf_Asin(-w->arg.dir.y));
        yaw = EftMath_WrapAngle(Port_atan2f(w->arg.dir.x, w->arg.dir.z));
    }
    for (grp = w->grpHead; grp != 0; grp = grp->next) {
        for (p = grp->head; p != 0; p = p->next) {
            if (0x0p0f < p->delay) {
                p->delay -= 0x800000p-23f;
                continue;
            }
            t = p->age / p->life;
            u = 0x0p0f;
            if (def->flags & 0x100) {
                if (0x0p0f < p->mulTime) {
                    u = (((p->mulT / p->mulTime) < 0x0p0f) ? 0x0p0f : ((0x800000p-23f < (p->mulT / p->mulTime)) ? 0x800000p-23f : (p->mulT / p->mulTime)));
                } else {
                    u = 0x800000p-23f;
                }
                if (p->flags & 0x2000) {
                    mul[0] = p->mul0[0] + p->mulD[0] * u;
                }
                if (p->flags & 0x4000) {
                    mul[1] = p->mul0[1] + p->mulD[1] * u;
                }
                if (p->flags & 0x8000) {
                    mul[2] = p->mul0[2] + p->mulD[2] * u;
                }
                if (p->flags & 0x10000) {
                    p->mulT = p->mulT - 0x800000p-23f;
                } else {
                    p->mulT = p->mulT + 0x800000p-23f;
                }
                if (p->mulT >= p->mulTime || p->mulT <= 0x0p0f) {
                    p->flags ^= 0x10000;
                    p->mulT = (((p->mulT) < 0x0p0f) ? 0x0p0f : (((p->mulTime) < (p->mulT)) ? (p->mulTime) : (p->mulT)));
                }
            } else {
                mul[0] = 0x800000p-23f;
                mul[1] = 0x800000p-23f;
                mul[2] = 0x800000p-23f;
            }
            u2 = 0x0p0f;
            if (def->flags & 0x80) {
                if (0x0p0f < p->pulseTime) {
                    u2 = (((p->pulseT / p->pulseTime) < 0x0p0f) ? 0x0p0f : ((0x800000p-23f < (p->pulseT / p->pulseTime)) ? 0x800000p-23f : (p->pulseT / p->pulseTime)));
                } else {
                    u2 = 0x800000p-23f;
                }
                p->scale = p->pulse0 + p->pulseD * u2;
                if (p->flags & 0x1000) {
                    p->pulseT = p->pulseT - 0x800000p-23f;
                } else {
                    p->pulseT = p->pulseT + 0x800000p-23f;
                }
                if (p->pulseTime <= p->pulseT || p->pulseT <= 0x0p0f) {
                    p->flags ^= 0x1000;
                    p->mulT = (((p->mulT) < 0x0p0f) ? 0x0p0f : (((p->mulTime) < (p->mulT)) ? (p->mulTime) : (p->mulT)));
                }
            }
            p->dist += p->distVel;
            p->ang[0] += p->angVel[0];
            p->ang[1] += p->angVel[1];
            p->ang[2] += p->angVel[2];
            p->ang[0] = EftMath_WrapAngle(p->ang[0]);
            p->ang[1] = EftMath_WrapAngle(p->ang[1]);
            p->ang[2] = EftMath_WrapAngle(p->ang[2]);
            Vec3_Scale(&p->pos, &p->base, p->dist * w->arg.size * w->scale);
            Vu0Cur_Push();
            Vu0Cur_LoadIdentity();
            Vu0Cur_RotateX(w->yaw);
            Vu0Cur_RotateY(w->pitch);
            Vu0Cur_RotateX(EftMath_WrapAngle(p->ang[0] + w->angA0 + pitch));
            Vu0Cur_RotateY(EftMath_WrapAngle(p->ang[1] + w->angB0 + yaw));
            Vu0Cur_MulVec4(&p->pos, &p->pos);
            Vu0Cur_Pop();
            if (t < def->sizeSplit) {
                p->size += p->sizeVel0;
            } else {
                p->size += p->sizeVel1;
            }
            v = a = 0x0p0f;
            if (p->flags & 0x80) {
                v = (((p->fadeT / p->fadeTime) < 0x0p0f) ? 0x0p0f : ((0x800000p-23f < (p->fadeT / p->fadeTime)) ? 0x800000p-23f : (p->fadeT / p->fadeTime)));

                p->col.x = (p->col0.x + p->colDelta.x * v) * mul[0];
                p->col.y = (p->col0.y + p->colDelta.y * v) * mul[1];
                p->col.z = (p->col0.z + p->colDelta.z * v) * mul[2];
                if (w->fade0 <= t && t < w->fade1) {
                    p->fadeT += 0x800000p-23f;
                }
            } else {
                p->col.x = p->col0.x * mul[0];
                p->col.y = p->col0.y * mul[1];
                p->col.z = p->col0.z * mul[2];
            }
            if (t <= def->fadeIn && 0x0p0f < p->fadeIn) {
                a = p->age / p->fadeIn;
            } else {
                a = 0x800000p-23f;
            }
            if (def->fadeOut < t && 0x0p0f < p->fadeOut) {
                a = 0x800000p-23f - (p->age - (p->life - p->fadeOut)) / p->fadeOut;
            }
            p->col.w = p->col0.w * (((a) < 0x0p0f) ? 0x0p0f : ((0x800000p-23f < (a)) ? 0x800000p-23f : (a))) * alpha;
            Vec4_Clamp(&p->col, &p->col, 0x0p0f, 0xff0000p-16f);
            if (w->flags & 0x100) {
                if (p->flags & 0x200) {
                    Vec4_Set(&p->uv0, w->uv[(s32)p->texFrame][2], w->uv[(s32)p->texFrame][1],
                             w->uv[(s32)p->texFrame][0], w->uv[(s32)p->texFrame][1]);
                    Vec4_Set(&p->uv1, w->uv[(s32)p->texFrame][2], w->uv[(s32)p->texFrame][3],
                             w->uv[(s32)p->texFrame][0], w->uv[(s32)p->texFrame][3]);
                } else {
                    Vec4_Set(&p->uv0, w->uv[(s32)p->texFrame][0], w->uv[(s32)p->texFrame][1],
                             w->uv[(s32)p->texFrame][2], w->uv[(s32)p->texFrame][1]);
                    Vec4_Set(&p->uv1, w->uv[(s32)p->texFrame][0], w->uv[(s32)p->texFrame][3],
                             w->uv[(s32)p->texFrame][2], w->uv[(s32)p->texFrame][3]);
                }
                if ((s32)p->age % def->texStep == 0) {
                    p->texFrame += 0x800000p-23f;
                    if (w->texFrames <= p->texFrame) {
                        p->texFrame = 0x0p0f;
                    }
                }
            }
            if (0x0p0f < p->col.w && 0x0p0f < p->size) {
                if (w->arg.def->mode != 1) {
                    Vu0Cur_Push();
                    Vu0Cur_LoadIdentity();
                    EftPart10_BuildCorners(p, w);
                    Vu0Cur_Pop();
                }
                p->flags |= 0x40;
            } else {
                p->flags &= ~0x40;
            }
            p->age += 0x800000p-23f;
            if (p->life <= p->age || (w->flags & 0x20)) {
                EftPart10_UnlinkPtcl(&grp->head, &grp->tail, p);
                p->flags = 0;
            }
        }
        if (grp->head == 0) {
            if (!(grp->flags & 0x800)) {
                EftPart10_UnlinkGroup(&w->grpHead, &w->grpTail, grp);
                grp->flags = 0;
            }
        }
        grp->flags &= ~0x800;
    }
}


EftPart10Grp *EftPart10_NewGroup(EftPart10 *w) {
    EftPart10Grp * __ptr32 __uptr g;
    u8 i;

    if (gEftPart10Mgr->grpNext >= 150) {
        gEftPart10Mgr->grpNext = 0;
    }
    i = gEftPart10Mgr->grpNext;
    do {
        g = &gEftPart10Mgr->grp[i];
        i++;
        if (i >= 150) {
            i = 0;
        }
        if (g->flags == 0) {
            g->flags = 1;
            g->head = 0;
            g->tail = 0;
            g->next = 0;
            g->prev = 0;
            EftPart10_LinkGroup(&w->grpHead, &w->grpTail, g);
            gEftPart10Mgr->grpNext = i;
            return g;
        }
    } while (i != gEftPart10Mgr->grpNext);
    return 0;
}
