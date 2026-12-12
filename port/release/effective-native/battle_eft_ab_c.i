# 1 "/src/port/build/gen/src/src/battle/eft_ab_c.c"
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
# 1 "/src/port/build/gen/src/src/battle/eft_ab_c.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/port/build/gen/src/src/battle/eft_ab_c.c" 2
# 1 "include/battle/eft_ab.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/eft_ab.h" 2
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
# 6 "include/battle/eft_ab.h" 2
# 22 "include/battle/eft_ab.h"
typedef struct EftAbVec {
    f32 x, y, z, w;
} __attribute__((aligned(16))) EftAbVec;


typedef struct EftAbTask {
               u8 flags;
               u8 step;
               u8 unk2[0x26];
               void * __ptr32 __uptr * __ptr32 __uptr cls;
               u8 unk2C[0xC];
               void * __ptr32 __uptr work;
} EftAbTask;


typedef struct EftAbTexEntry {
               u64 tex0;
               u64 unk8;
} EftAbTexEntry;


typedef struct EftAbTex {
                EftAbTexEntry entry[16];
                s32 count;
                u32 ready;
} EftAbTex;





typedef struct EftOrbTailParam {
               f32 speedBase[3];
               f32 speedRange[3];
               f32 sizeBase[3];
               f32 sizeRange[3];
               f32 turn;
               f32 lifeBase;
               f32 lifeRange;
               f32 headOffset;
               f32 fadeInBase;
               f32 fadeInRange;
               f32 fadeOutBase;
               f32 fadeOutRange;
               f32 tailFade;
               f32 nodeLen;
               f32 stiffness;
               f32 burstSize[3];
               f32 burstRate[3];
               u8 nodesBase;
               u8 nodesRange;
               u8 streakPeriod;
               u8 streakCount;
               u8 texCols;
               u8 texRows;
               u8 unk7A;
               u8 otZ;
} EftOrbTailParam;


typedef struct EftOrbTailColor {
               EftAbVec color[7];
               f32 alphaA;
               f32 alphaC;
               f32 alphaTurn;
} EftOrbTailColor;


typedef struct EftOrbTailArg {
               EftOrbTailParam * __ptr32 __uptr param;
               EftOrbTailColor * __ptr32 __uptr color;
               EftAbVec unk10;
               u8 kind;
               u8 objId;
} EftOrbTailArg;


typedef struct EftOrbTailNode {
               Mtx44 mtx;
               EftAbVec pos;
               f32 len;
               f32 pitch;
               f32 yaw;
               s32 used;
               struct EftOrbTailNode * __ptr32 __uptr next;
               struct EftOrbTailNode * __ptr32 __uptr prev;
               s32 unk68[2];
} EftOrbTailNode;
# 118 "include/battle/eft_ab.h"
typedef struct EftOrbTailStreak {
               EftAbVec color;
               EftAbVec pos;
               EftAbVec local;
               EftAbVec dir;
               f32 speed;
               f32 speedStepA;
               f32 speedStepB;
               f32 roll;
               f32 size;
               f32 sizeStepA;
               f32 sizeStepB;
               f32 alpha;
               f32 alphaStepA;
               f32 alphaStepB;
               f32 age;
               f32 life;
               f32 dist;
               f32 fadeIn;
               f32 fadeOut;
               f32 fadeInLen;
               f32 fadeOutLen;
               f32 frame;
               s32 flags;
               struct EftOrbTailStreak * __ptr32 __uptr next;
               struct EftOrbTailStreak * __ptr32 __uptr prev;
               EftOrbTailNode * __ptr32 __uptr node;
               s32 unk98[2];
} EftOrbTailStreak;
# 161 "include/battle/eft_ab.h"
typedef struct EftOrbTail {
                EftAbTex * __ptr32 __uptr tex;
                s32 unk4;
                EftAbTexEntry image;
                EftAbTexEntry palette;
                s32 unk28[2];
                EftOrbTailArg arg;
                EftAbVec pos;
                EftAbVec prevPos;
                EftAbVec dir;
                f32 growLen;
                f32 grown;
                f32 growStep;
                f32 grow;
                f32 scale;
                f32 chainLen;
                f32 frame;
                f32 texFrames;
                f32 uv[16][4];

                u8 nodeCount;
                u8 nodeMax;
                u8 texIdx;
                u8 unk1B3;
                s32 flags;
                EftOrbTailNode * __ptr32 __uptr nodeHead;
                EftOrbTailNode * __ptr32 __uptr nodeTail;
                EftOrbTailStreak * __ptr32 __uptr streakHead;
                EftOrbTailStreak * __ptr32 __uptr streakTail;
                void * __ptr32 __uptr burst[3];
                s32 unk1D4[3];
} EftOrbTail;





typedef struct EftOrbTailMgr {
                 EftOrbTailParam * __ptr32 __uptr param;
                 EftOrbTailColor * __ptr32 __uptr color;
                 EftAbTex tex;
                 EftAbTex burstTex[3];
                 s32 * __ptr32 __uptr burstImage[3];
                 s32 * __ptr32 __uptr burstPalette[7];
                 EftOrbTailNode node[128];
                 EftOrbTailStreak streak[200];
                 u32 nodeNext;
                 u32 streakNext;
                 void * __ptr32 __uptr list;
                 s32 unkB95C;
} EftOrbTailMgr;

typedef struct EftOrbTailRef {
    EftOrbTailMgr * __ptr32 __uptr mgr;
} EftOrbTailRef;

extern EftOrbTailRef * __ptr32 __uptr gEftOrbTail;
extern void * __ptr32 __uptr gEftOrbTailClass[6];

void EftOrbTailMgr_Update(void);
void EftOrbTailMgr_Reset(void);
void EftOrbTailMgr_Term(void);
void EftOrbTail_Init(EftAbTask *task, EftOrbTailArg *arg);
void EftOrbTail_Update(EftAbTask *task);
void EftOrbTail_PostUpdate(void);
void EftOrbTail_Draw(EftAbTask *task);
void EftOrbTail_Reset(EftAbTask *task);
void EftOrbTail_Term(EftAbTask *task);
void EftOrbTail_AddNode(EftOrbTail *w);
void EftOrbTail_SetNodePos(EftOrbTailNode *node, EftOrbTail *w, EftAbVec pos);
void EftOrbTail_UpdateNodes(EftOrbTail *w);
EftOrbTailNode *EftOrbTail_AllocNode(void);
void EftOrbTail_AddStreak(EftOrbTail *w);
void EftOrbTail_InitStreak(EftOrbTailStreak *p, EftOrbTail *w);
void EftOrbTail_UpdateStreaks(EftOrbTail *w);
void EftOrbTail_DrawStreaks(EftOrbTail *w);
EftOrbTailStreak *EftOrbTail_AllocStreak(void);
void EftOrbTail_StartBurst(EftOrbTail *w);
void EftOrbTail_PollBurst(EftOrbTail *w);
void EftOrbTail_StopBurst(EftOrbTail *w);
void EftOrbTail_InitFrames(EftOrbTail *w);
void EftOrbTail_SetTex(EftOrbTail *w, EftAbTex *tex, s32 image, s32 palette);
void EftOrbTail_UpdateTex(EftOrbTail *w);
EftAbTask *EftOrbTail_Create(s32 objId, s32 kind);
s32 EftOrbTail_Burst(EftAbTask *task);
s32 EftOrbTail_End(EftAbTask *task);
s32 EftOrbTail_Kill(EftAbTask *task);
void EftOrbTail_SetPos(EftAbTask *task, EftAbVec pos);
s32 EftOrbTail_IsActive(EftAbTask *task);
s32 EftOrbTail_Stub0(void);
s32 EftOrbTail_Stub1(void);
s32 EftOrbTail_Stub2(void);
void EftOrbTail_Stub3(void);
void EftOrbTail_Stub4(void);




typedef struct EftAbPartDef {
              u8 unk0;
              u8 count;
} EftAbPartDef;

typedef struct EftAbPart {
              EftAbPartDef * __ptr32 __uptr def;
              s32 unk4[3];
} EftAbPart;

typedef struct EftAbSet {
                u32 * __ptr32 __uptr mask;
                s32 unk4[2];
                EftAbPart part[0x13];
                u8 unk13C[0x320 - 0x13C];
} EftAbSet;


typedef struct EftTransformArg {
              s32 objId;
              s32 kind;
} EftTransformArg;
# 297 "include/battle/eft_ab.h"
typedef struct EftTransform {
                EftAbVec pos;
                EftAbVec dir;
                EftTransformArg arg;
                EftAbSet * __ptr32 __uptr set;
                u8 state[0x2D4];
                u8 nodes[0x250];
                s32 flags;
                f32 scale;
                s32 groups;
                f32 endTimer;
                f32 endFrames;
                f32 timer;
                f32 delay;
                s32 unk56C;
} EftTransform;




typedef struct EftTransformMgr {
                 EftAbSet set[8];
                 EftAbTask * __ptr32 __uptr task;
                 s32 busy;
} EftTransformMgr;

extern EftTransformMgr * __ptr32 __uptr gEftTransform;
extern void * __ptr32 __uptr gEftTransformList;
extern void * __ptr32 __uptr gEftTransformClass[6];

void EftTransform_SpawnParts(s32 objId, EftAbTask *task, EftAbSet *set);
EftAbSet *EftTransform_GetSet(s32 kind);
s32 EftTransform_HasStartGroup(s32 kind);
void EftTransform_UpdateNodes(EftAbTask *task, s32 kind);
void EftTransform_OnFlash(EftAbTask *task, s32 kind);
void EftTransform_Init(EftAbTask *task, EftTransformArg *req);
void EftTransform_Term(EftAbTask *task);
void EftTransform_Update(EftAbTask *task);
void EftTransform_Reset(EftAbTask *task);
void EftTransform_PostUpdate(EftAbTask *task);
void EftTransform_Draw(EftAbTask *task);
void EftTransformMgr_Init(EftAbTask *task);
void EftTransformMgr_Term(void);
void EftTransformMgr_Update(void);
s32 EftTransform_Start(EftTransformArg *req);
s32 EftTransform_Flash(void);
s32 EftTransform_End(void);




typedef union EftRbnVec {
    struct {
        f32 x, y, z, w;
    };
    f32 v[4];
} __attribute__((aligned(16))) EftRbnVec;


typedef struct EftRbnPrm {
               s32 flags;
               u8 blend;
               u8 kind;
               u8 unk6[2];
               f32 fadeIn;
               f32 fadeOut;
               f32 animTime;
               f32 unk14;
               f32 width[3];
               f32 widthLo[3];
               f32 widthHi[3];
               f32 widthTime[3];
               f32 alpha[3];
               f32 scroll[3];
} EftRbnPrm;


typedef struct EftRbnAnim {
               EftRbnVec color[3];
               EftRbnVec unk30[3];
               f32 pulseR[3][2];
               f32 pulseG[3][2];
               f32 pulseB[3][2];
               f32 pulseTime[3];
} EftRbnAnim;


typedef struct EftRbnArg {
               EftRbnVec pos;
               EftRbnVec dir;
               s32 type;
               s32 chr;
               s32 texBase;
               f32 life;
               f32 size;
               EftAbTex * __ptr32 __uptr tex;
               EftRbnPrm * __ptr32 __uptr prm;
               EftRbnAnim * __ptr32 __uptr anim;
} EftRbnArg;


typedef struct EftRbnCur {
               EftRbnVec color;
               f32 pulse[3];
               f32 pulseAmp[3];
               f32 pulseTime;
               f32 width;
               f32 widthBase;
               f32 widthAmp;
               f32 widthTime;
               f32 alpha;
               f32 scroll;
               s32 unk44[3];
} EftRbnCur;


typedef struct EftRbnNode {
               s32 flags;
               u8 tex;
               u8 unk5[0xB];
               EftRbnVec pos;
               EftRbnVec color;
               EftRbnVec color2;
               struct EftRbnNode * __ptr32 __uptr next;
               struct EftRbnNode * __ptr32 __uptr prev;
               s32 unk48[2];
} EftRbnNode;




typedef struct EftRbn {
                EftRbnNode * __ptr32 __uptr head;
                EftRbnNode * __ptr32 __uptr tail;
                s32 unk8[2];
                EftRbnArg arg;
                EftRbnCur cur;
                EftRbnVec end;
                EftRbnVec color;
                EftRbnVec color2;
                s32 flags;
                s32 unkD4[2];
                s32 maxNodes;
                s32 unkE0;
                s32 numNodes;
                f32 unkE8[4];
                f32 animFrame;
                f32 animTime;
                f32 animSplit;
                f32 width;
                f32 unk108[3];
                f32 fadeOutFrame;
                f32 fadeInTime;
                f32 fadeOutTime;
                f32 alpha;
                f32 scroll;
                f32 scrollPos;
                s32 numTex;
                EftAbTexEntry frame[4][2];
                u64 tex0[6];
} EftRbn;


typedef struct EftRbnMgr {
              EftRbnNode * __ptr32 __uptr nodes;
              s32 next;
} EftRbnMgr;

extern EftRbnMgr * __ptr32 __uptr gEftRibbonMgr;

EftRbnNode *EftRibbon_AllocNode(EftRbn *w);
void EftRibbon_FreeNodes(EftRbn *w);
void EftRibbon_SetTexPair(EftRbn *w, s32 slot, EftAbTexEntry *tex, s32 image, s32 palette);
void EftRibbon_UpdateTex(EftRbnPrm *prm, EftRbn *w, EftRbnArg *arg);
void EftRibbon_LoadKey(EftRbnCur *cur, EftRbnArg *arg, s32 key);
void EftRibbon_UpdateKeys(EftRbn *w);
s32 EftRibbon_AddNode(EftRbn *w, EftRbnVec *pos);
void EftRibbon_InitNodes(EftRbn *w, EftRbnArg *arg);
void EftRibbon_PlaceStrip(EftRbnPrm *prm, EftRbn *w, EftRbnVec *start);
void EftRibbon_PlaceTrail1(EftRbnPrm *prm, EftRbn *w, EftRbnArg *arg);
void EftRibbon_PlaceTrail2(EftRbnPrm *prm, EftRbn *w, EftRbnArg *arg);
void EftRibbon_DrawStrip(EftRbn *w, EftRbnArg *arg, EftRbnPrm *prm);
# 3 "/src/port/build/gen/src/src/battle/eft_ab_c.c" 2
# 19 "/src/port/build/gen/src/src/battle/eft_ab_c.c"
extern void *memset(void *dst, s32 c, u32 n);
extern s32 Port_Rand(void);

extern void Vec4_Copy(EftRbnVec *dst, EftRbnVec *src);
extern void Vec4_Sub(EftRbnVec *dst, EftRbnVec *a, EftRbnVec *b);
extern void Vec3_Add(EftRbnVec *dst, EftRbnVec *a, EftRbnVec *b);
extern void Vec3_Sub(EftRbnVec *dst, EftRbnVec *a, EftRbnVec *b);
extern void Vec3_Scale(EftRbnVec *dst, EftRbnVec *src, f32 s);
extern void Vec3_Cross(EftRbnVec *dst, EftRbnVec *a, EftRbnVec *b);
extern void Vec3_Normalize(EftRbnVec *dst, EftRbnVec *src);
extern void Vec3_Div(EftRbnVec *dst, EftRbnVec *src, f32 d);
extern void Vec3_Copy(EftRbnVec *dst, EftRbnVec *src);

extern u64 EftVram_AddImage(EftAbTexEntry *tex, s32 a, s32 b);
extern u64 EftVram_AddClut(EftAbTexEntry *tex);


EftRbnNode *EftRibbon_AllocNode(EftRbn *w) {
    EftRbnNode * __ptr32 __uptr node = 0;
    s32 i = gEftRibbonMgr->next;
    s32 n;

    for (n = 0; n < 500; n++) {
        if (gEftRibbonMgr->nodes[i].flags == 0) {
            node = &gEftRibbonMgr->nodes[i];
            memset(node, 0, sizeof(EftRbnNode));
            gEftRibbonMgr->next = i + 1;
            if (gEftRibbonMgr->next >= 500) {
                gEftRibbonMgr->next = 0;
            }
            break;
        }
        i++;
        if (i >= 500) {
            i = 0;
        }
    }
    if (node != 0) {
        if (w->head == 0) {
            w->head = node;
        }
        if (w->tail == 0) {
            w->tail = node;
        } else {
            node->prev = w->tail;
            w->tail->next = node;
            w->tail = node;
        }
    }
    return node;
}


void EftRibbon_FreeNodes(EftRbn *w) {
    EftRbnNode * __ptr32 __uptr n;
    EftRbnNode * __ptr32 __uptr next;

    if (w->head != 0) {
        n = w->head;
        do {
            next = n->next;
            n->flags = 0;
            n = next;
        } while (next != 0);
    }
    w->head = 0;
    w->tail = 0;
}


void EftRibbon_SetTexPair(EftRbn *w, s32 slot, EftAbTexEntry *tex, s32 image, s32 palette) {
    (*(w->frame + slot))[0] = tex[image];
    (*(w->frame + slot))[1] = tex[palette];
    w->arg.texBase = palette;
}


void EftRibbon_UpdateTex(EftRbnPrm *prm, EftRbn *w, EftRbnArg *arg) {
    s32 i;

    if (!(arg->tex->ready & (1 << arg->texBase))) {
        for (i = 0; i < w->numTex; i++) {
            w->tex0[i] = EftVram_AddImage(&w->frame[i][0], 1, 0);
            w->tex0[i] |= (u64)EftVram_AddClut(&w->frame[i][1]) << 37;
            arg->tex->entry[arg->texBase + i].tex0 = w->tex0[i];
        }
        arg->tex->ready |= 1 << arg->texBase;
    } else {
        for (i = 0; i < w->numTex; i++) {
            w->tex0[i] = arg->tex->entry[arg->texBase + i].tex0;
        }
    }
}


void EftRibbon_LoadKey(EftRbnCur *cur, EftRbnArg *arg, s32 key) {
    EftRbnVec r;
    EftRbnVec g;
    EftRbnVec b;
    EftRbnPrm * __ptr32 __uptr prm = arg->prm;
    EftRbnAnim * __ptr32 __uptr anim = arg->anim;
    s32 i;

    Vec4_Copy(&cur->color, &anim->color[key]);
    for (i = 0; i < 2; i++) {
        r.v[i] = anim->pulseR[key][i];
        g.v[i] = anim->pulseG[key][i];
        b.v[i] = anim->pulseB[key][i];
    }
    cur->pulse[0] = r.v[0];
    cur->pulse[1] = g.v[0];
    cur->pulse[2] = b.v[0];
    cur->pulseAmp[0] = r.v[1] - r.v[0];
    cur->pulseAmp[1] = g.v[1] - g.v[0];
    cur->pulseAmp[2] = b.v[1] - b.v[0];
    cur->pulseTime = anim->pulseTime[key] * 0xf00000p-19f;
    cur->width = prm->width[key];
    r.v[0] = prm->widthLo[key];
    r.v[1] = prm->widthHi[key];
    cur->widthBase = r.v[0];
    cur->widthAmp = r.v[1] - r.v[0];
    cur->widthTime = prm->widthTime[key] * 0xf00000p-19f;
    if (prm->flags & 4) {
        cur->alpha = prm->alpha[key];
        cur->scroll = prm->scroll[key];
    }
}





void EftRibbon_UpdateKeys(EftRbn *w) {
    EftRbnVec d;
    EftRbnVec r;
    EftRbnVec g;
    EftRbnVec b;
    EftRbnArg * __ptr32 __uptr arg = &w->arg;
    EftRbnCur * __ptr32 __uptr cur = &w->cur;
    EftRbnAnim * __ptr32 __uptr anim = arg->anim;
    EftRbnPrm * __ptr32 __uptr prm = arg->prm;
    f32 t;
    s32 k0;
    s32 k1;
    s32 i;

    if (w->animFrame < w->animSplit) {
        t = w->animFrame / w->animSplit;
        k0 = 0;
        k1 = 1;
    } else {
        t = (w->animFrame - w->animSplit) / (w->animTime - w->animSplit);
        k0 = 1;
        k1 = 2;
    }
    Vec4_Sub(&d, &anim->color[k1], &anim->color[k0]);
    cur->color.x = anim->color[k0].x + d.x * t;
    cur->color.y = anim->color[k0].y + d.y * t;
    cur->color.z = anim->color[k0].z + d.z * t;
    cur->color.w = anim->color[k0].w + d.w * t;
    for (i = 0; i < 2; i++) {
        d.v[0] = anim->pulseR[k1][i] - anim->pulseR[k0][i];
        d.v[1] = anim->pulseG[k1][i] - anim->pulseG[k0][i];
        d.v[2] = anim->pulseB[k1][i] - anim->pulseB[k0][i];
        r.v[i] = anim->pulseR[k0][i] + d.v[0] * t;
        g.v[i] = anim->pulseG[k0][i] + d.v[1] * t;
        b.v[i] = anim->pulseB[k0][i] + d.v[2] * t;
    }
    cur->pulse[0] = r.v[0];
    cur->pulse[1] = g.v[0];
    cur->pulse[2] = b.v[0];
    cur->pulseAmp[0] = r.v[1] - r.v[0];
    cur->pulseAmp[1] = g.v[1] - g.v[0];
    cur->pulseAmp[2] = b.v[1] - b.v[0];
    d.v[0] = anim->pulseTime[k1] - anim->pulseTime[k0];
    cur->pulseTime = (anim->pulseTime[k0] + d.v[0] * t) * 0xf00000p-19f;
    d.v[0] = prm->width[k1] - prm->width[k0];
    cur->width = prm->width[k0] + d.v[0] * t;
    d.v[0] = prm->widthLo[k1] - prm->widthLo[k0];
    d.v[1] = prm->widthHi[k1] - prm->widthHi[k0];
    d.v[2] = prm->widthTime[k1] - prm->widthTime[k0];
    r.v[0] = prm->widthLo[k0] + d.v[0] * t;
    r.v[1] = prm->widthHi[k0] + d.v[1] * t;
    cur->widthBase = r.v[0];
    cur->widthAmp = r.v[1] - r.v[0];
    cur->widthTime = (prm->widthTime[k0] + d.v[2] * t) * 0xf00000p-19f;
    if (prm->flags & 4) {
        d.v[0] = prm->alpha[k1] - prm->alpha[k0];
        cur->alpha = prm->alpha[k0] + d.v[0] * t;
        d.v[0] = prm->scroll[k1] - prm->scroll[k0];
        cur->scroll = prm->scroll[k0] + d.v[0] * t;
    }
}

                                                                     ;



s32 EftRibbon_AddNode(EftRbn *w, EftRbnVec *pos) {
    EftRbnNode * __ptr32 __uptr n = EftRibbon_AllocNode(w);

    if (n != 0) {
        n->flags |= 1;
        if (w->tail != 0) {
            Vec4_Copy(&n->pos, &w->tail->pos);
        } else {
            Vec4_Copy(&n->pos, pos);
        }
        return 1;
    }
    return 0;
}


void EftRibbon_InitNodes(EftRbn *w, EftRbnArg *arg) {
    EftRbnPrm * __ptr32 __uptr prm = arg->prm;
    EftRbnCur * __ptr32 __uptr cur = &w->cur;
    s32 i;

    if (prm->flags & 4) {
        w->flags |= 0x20;
    }
    if (prm->flags & 2) {
        if (!(Port_Rand() & 1)) {
            w->flags |= 0x40;
        }
    }
    Vec4_Copy(&w->end, &arg->pos);
    w->width = cur->width;
    Vec3_Copy(&w->color, &cur->color);
    w->color.w = 0x0p0f;
    w->fadeInTime = prm->fadeIn * 0xf00000p-19f;
    if (w->fadeInTime <= w->color.w) {
        w->flags |= 0x80;
    }
    w->fadeOutTime = prm->fadeOut * 0xf00000p-19f;
    if (w->fadeOutTime <= w->color.w) {
        w->flags |= 0x100;
    } else {
        w->fadeOutFrame = w->fadeOutTime;
    }
    if (w->flags & 0x20) {
        w->alpha = cur->alpha;
        w->scroll = cur->scroll;
    }
    if (prm->kind == 0) {
        if (w->flags & 0x20) {
            w->numTex = 4;
        } else {
            w->numTex = 3;
        }
        w->maxNodes = 0x20;
    } else if (prm->kind == 1) {
        w->numTex = 1;
        w->maxNodes = 0x10;
    } else {
        w->numTex = 4;
        w->maxNodes = 0x14;
    }
    for (i = 0; i < w->numTex; i++) {
        EftRibbon_SetTexPair(w, i, arg->tex->entry, arg->texBase + i, arg->texBase + i);
    }
}
# 294 "/src/port/build/gen/src/src/battle/eft_ab_c.c"
void EftRibbon_PlaceStrip(EftRbnPrm *prm, EftRbn *w, EftRbnVec *start) {
    EftRbnVec pos;
    EftRbnVec step;
    EftRbn * __ptr32 __uptr r;
    EftRbnNode * __ptr32 __uptr n;
    EftRbnNode * __ptr32 __uptr next;
    s32 i = 0;

    Vec4_Copy(&pos, start);
    Vec3_Sub(&step, &w->end, &pos);
    Vec3_Div(&step, &step, w->numNodes);
    r = w;
    step.w = 0x0p0f;
    n = r->head;
    if (n != 0) {
        do {
            Vec3_Copy(&n->pos, &pos);
            if (i == 0) {
                n->tex = 0;
            } else if (i < w->numNodes - 2) {
                n->tex = 1;
            } else {
                n->tex = 2;
            }
            Vec4_Copy(&n->color, &r->color);
            if (w->flags & 0x20) {
                Vec4_Copy(&n->color2, &w->color2);
                if (i == 0 || n->next == 0) {
                    n->color2.w = 0x0p0f;
                }
            }
            r = w;
            if (i < r->numNodes - 2) {
                Vec3_Add(&pos, &pos, &step);
            } else {
                Vec3_Copy(&pos, &r->end);
            }
            next = n->next;
            i++;
            n = next;
        } while (next != 0);
    }
}


void EftRibbon_PlaceTrail1(EftRbnPrm *prm, EftRbn *w, EftRbnArg *arg) {
    EftRbnVec cur;
    EftRbnVec old;
    EftRbnNode * __ptr32 __uptr n;
    EftRbnNode * __ptr32 __uptr next;

    Vec4_Copy(&cur, &w->end);
    n = w->head;
    if (n != 0) {
        do {
            Vec4_Copy(&old, &n->pos);
            Vec4_Copy(&n->pos, &cur);
            Vec4_Copy(&cur, &old);
            n->tex = 0;
            next = n->next;
            n = next;
        } while (next != 0);
    }
}
# 368 "/src/port/build/gen/src/src/battle/eft_ab_c.c"
void EftRibbon_PlaceTrail2(EftRbnPrm *prm, EftRbn *w, EftRbnArg *arg) {
    EftRbnVec cur;
    EftRbnVec old;
    EftRbn * __ptr32 __uptr r;
    EftRbnNode * __ptr32 __uptr n;
    EftRbnNode * __ptr32 __uptr next;
    s32 i = 0;

    Vec4_Copy(&cur, &w->end);
    r = w;
    n = r->head;
    if (n != 0) {
        do {
            Vec3_Copy(&old, &n->pos);
            Vec3_Copy(&n->pos, &cur);
            if (i == 0) {
                n->tex = 2;
            } else {
                r = w;
                if (i < r->numNodes - 2) {
                    n->tex = 1;
                } else {
                    n->tex = 0;
                }
            }
            Vec4_Copy(&n->color, &r->color);
            i++;
            Vec3_Copy(&cur, &old);
            next = n->next;
            n = next;
        } while (next != 0);
    }
}


typedef struct EftRbnVert {
               EftRbnVec pos;
               EftRbnVec color;
               EftRbnVec uv;
} EftRbnVert;

typedef struct EftRbnView {
                u8 unk0[0x220];
                EftRbnVec pos;
} EftRbnView;
extern EftRbnView * __ptr32 __uptr gBtlCamView;

extern void ClipVtx_Set(EftRbnVert *out, EftRbnVec *pos, EftRbnVec *uv, EftRbnVec *color);
extern void EftGfx_DrawPolyScaledZ(EftRbnVert *verts, s32 blend, s32 arg2, s32 arg3, s32 front, s32 flip, u64 tex0,
                                   f32 zScale);






extern int asm_stub_begin_;

void EftRibbon_DrawStrip(EftRbn *w, EftRbnArg *arg, EftRbnPrm *prm) {
    EftRbnVec uvA[4] = {
        { { 0xa3d70ap-29f, 0x0p0f, 0x800000p-23f, 0x0p0f } }, { { 0xa3d70ap-29f, 0xfae147p-24f, 0x800000p-23f, 0x0p0f } }, { { 0xfae147p-24f, 0x0p0f, 0x800000p-23f, 0x0p0f } }, { { 0xfae147p-24f, 0xfae147p-24f, 0x800000p-23f, 0x0p0f } },
    };
    EftRbnVec uvB[4] = {
        { { 0xa3d70ap-29f, 0xfae147p-24f, 0x800000p-23f, 0x0p0f } }, { { 0xa3d70ap-29f, 0x0p0f, 0x800000p-23f, 0x0p0f } }, { { 0xfae147p-24f, 0xfae147p-24f, 0x800000p-23f, 0x0p0f } }, { { 0xfae147p-24f, 0x0p0f, 0x800000p-23f, 0x0p0f } },
    };
    EftRbnVec quad[4];
    EftRbnVec prev[2];
    EftRbnVec quad2[4];
    EftRbnVec prev2[2];
    EftRbnVec cam;
    EftRbnVec side;
    EftRbnVec toCam;
    EftRbnVec uv[4];
    EftRbnVec uv2[4];
    EftRbnVec col[4];
    EftRbnVec half = { { 0x0p0f, 0x0p0f, 0x0p0f, 0x0p0f } };
    EftRbnVert verts[3];
    s32 first = 1;
    EftRbnNode * __ptr32 __uptr n;
    EftRbnNode * __ptr32 __uptr next;
    s32 i;

    Vec4_Copy(&cam, &gBtlCamView->pos);
    if (!(w->flags & 0x40)) {
        for (i = 0; i < 4; i++) {
            Vec4_Copy(&uv[i], &uvA[i]);
        }
        if (w->flags & 0x20) {
            for (i = 0; i < 4; i++) {
                Vec4_Copy(&uv2[i], &uvA[i]);
                uv2[i].x += w->scrollPos;
            }
        }
    } else {
        for (i = 0; i < 4; i++) {
            Vec4_Copy(&uv[i], &uvB[i]);
        }
        if (w->flags & 0x20) {
            for (i = 0; i < 4; i++) {
                Vec4_Copy(&uv2[i], &uvB[i]);
                uv2[i].x += w->scrollPos;
            }
        }
    }
    for (n = w->head; n != 0; n = n->next) {
        next = n->next;
        if (next != 0) {
            Vec4_Sub(&side, &next->pos, &n->pos);
            Vec4_Sub(&toCam, &n->pos, &cam);
            Vec3_Cross(&side, &side, &toCam);
            Vec3_Normalize(&side, &side);
            Vec3_Scale(&half, &side, w->width);
            if (first) {
                Vec3_Sub(&quad[0], &n->pos, &half);
                Vec3_Add(&quad[1], &n->pos, &half);
                quad[0].w = 0x800000p-23f;
                quad[1].w = 0x800000p-23f;
            } else {
                Vec4_Copy(&quad[0], &prev[0]);
                Vec4_Copy(&quad[1], &prev[1]);
            }
            Vec3_Sub(&quad[2], &next->pos, &half);
            Vec3_Add(&quad[3], &next->pos, &half);
            quad[2].w = 0x800000p-23f;
            quad[3].w = 0x800000p-23f;
            Vec4_Copy(&prev[0], &quad[2]);
            Vec4_Copy(&prev[1], &quad[3]);
            if (w->flags & 0x20) {
                if (first) {
                    Vec3_Scale(&half, &side, w->alpha);
                    Vec3_Sub(&quad2[0], &n->pos, &half);
                    Vec3_Add(&quad2[1], &n->pos, &half);
                    quad2[0].w = 0x800000p-23f;
                    quad2[1].w = 0x800000p-23f;
                } else {
                    Vec4_Copy(&quad2[0], &prev2[0]);
                    Vec4_Copy(&quad2[1], &prev2[1]);
                }
                Vec3_Scale(&half, &side, w->alpha);
                Vec3_Sub(&quad2[2], &next->pos, &half);
                Vec3_Add(&quad2[3], &next->pos, &half);
                quad2[2].w = 0x800000p-23f;
                quad2[3].w = 0x800000p-23f;
                Vec4_Copy(&prev2[0], &quad2[2]);
                Vec4_Copy(&prev2[1], &quad2[3]);
            }
            Vec4_Copy(&col[0], &n->color);
            Vec4_Copy(&col[1], &n->color);
            first = 0;
            Vec4_Copy(&col[2], &next->color);
            Vec4_Copy(&col[3], &next->color);
            for (i = 0; i < 2; i++) {
                ClipVtx_Set(&verts[0], &quad[i], &uv[i], &col[i]);
                ClipVtx_Set(&verts[1], &quad[i + 1], &uv[i + 1], &col[i + 1]);
                ClipVtx_Set(&verts[2], &quad[i + 2], &uv[i + 2], &col[i + 2]);
                EftGfx_DrawPolyScaledZ(verts, prm->blend, 0, 0, 0, 0, w->tex0[n->tex], 0x800000p-23f);
            }
            if (w->flags & 0x20) {
                Vec4_Copy(&col[0], &n->color2);
                Vec4_Copy(&col[1], &n->color2);
                Vec4_Copy(&col[2], &next->color2);
                Vec4_Copy(&col[3], &next->color2);
                for (i = 0; i < 2; i++) {
                    ClipVtx_Set(&verts[0], &quad[i], &uv2[i], &col[i]);
                    ClipVtx_Set(&verts[1], &quad[i + 1], &uv2[i + 1], &col[i + 1]);
                    ClipVtx_Set(&verts[2], &quad[i + 2], &uv2[i + 2], &col[i + 2]);
                    EftGfx_DrawPolyScaledZ(verts, prm->blend, 1, 0, 0, 0, w->tex0[3], 0x800000p-23f);
                }
            }
        }
    }
}
extern int asm_stub_end_;
                                                              ;
                                                              ;
                                                                    ;





# 1 "include/battle/eft_ac.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/eft_ac.h" 2
# 26 "include/battle/eft_ac.h"
typedef struct EftAcVec {
    f32 x, y, z, w;
} __attribute__((aligned(16))) EftAcVec;


typedef struct EftAcTask {
               u8 flags;
               u8 unk1[0x27];
               void * __ptr32 __uptr * __ptr32 __uptr cls;
               u8 unk2C[0xC];
               void * __ptr32 __uptr work;
} EftAcTask;


typedef struct EftAcVert {
               EftAcVec pos;
               EftAcVec color;
               EftAcVec uv;
} EftAcVert;


typedef struct EftAcTex {
               u64 tex0;
               u64 unk8;
} EftAcTex;


typedef struct EftAcScr {
    s32 x, y, z, w;
} __attribute__((aligned(16))) EftAcScr;


typedef struct EftAcXyzf {
    u64 x : 16;
    u64 y : 16;
    u64 z : 24;
    u64 f : 8;
} EftAcXyzf;

typedef struct EftAcRgbaq {
    u8 r, g, b, a;
    f32 q;
} EftAcRgbaq;

typedef struct EftAcSt {
    f32 s, t;
} EftAcSt;

typedef struct EftAcQuadPkt {
               u32 dmaTag;
               void * __ptr32 __uptr next;
               u32 vif0;
               u32 vif1;
               u64 gifTag;
               u64 regs;
               u64 prim;
               u64 tex0;
               struct {
        EftAcRgbaq rgbaq;
        EftAcSt st;
        EftAcXyzf xyz;
    } v[4];
} EftAcQuadPkt;


typedef struct EftAcOtPrim {
    u32 tag;
    void * __ptr32 __uptr next;
} EftAcOtPrim;

typedef struct EftAcOtEntry {
    EftAcOtPrim * __ptr32 __uptr head;
    EftAcOtPrim * __ptr32 __uptr tail;
} EftAcOtEntry;

typedef struct EftAcOtSlot {
    EftAcOtEntry layer[2];
} EftAcOtSlot;




typedef struct EftRibbonPrm {
               s32 flags;
               u8 blend;
               u8 kind;
               u8 unk6[2];
               f32 fadeIn;
               f32 fadeOut;
               f32 animTime;
               f32 unk14;
} EftRibbonPrm;


typedef struct EftRibbonArg {
               EftAcVec pos;
               EftAcVec dir;
               s32 type;
               s32 chr;
               s32 unk28;
               f32 life;
               f32 size;
               u8 * __ptr32 __uptr res;
               EftRibbonPrm * __ptr32 __uptr prm;
               s32 * __ptr32 __uptr texB;
} EftRibbonArg;


typedef struct EftRibbonCur {
               Vec4 scale;
               f32 pulse[3];
               f32 pulseAmp[3];
               f32 pulseTime;
               f32 width;
               f32 widthBase;
               f32 widthAmp;
               f32 widthTime;
               f32 alpha;
               f32 scroll;
               u8 unk44[0xC];
} EftRibbonCur;


typedef struct EftRibbonNode {
               s32 flags;
               u8 tex;
               u8 unk5[0xB];
               Vec4 pos;
               Vec4 color;
               u8 unk30[0x10];
               struct EftRibbonNode * __ptr32 __uptr next;
} EftRibbonNode;


typedef struct EftRibbon {
                EftRibbonNode * __ptr32 __uptr head;
                EftRibbonNode * __ptr32 __uptr tail;
                s32 unk8[2];
                EftRibbonArg arg;
                EftRibbonCur cur;
                Vec4 end;
                Vec4 scaleA;
                Vec4 scaleB;
                s32 flags;
                s32 kind;
                s32 unkD8;
                s32 maxNodes;
                s32 wantNodes;
                s32 numNodes;
                f32 life;
                f32 delay;
                f32 fadeDelay;
                f32 fadeTime;
                f32 animFrame;
                f32 animTime;
                f32 unk100;
                f32 width;
                f32 widthFrame;
                f32 pulseFrame;
                f32 fadeInFrame;
                f32 fadeOutFrame;
                f32 fadeInTime;
                f32 fadeOutTime;
                f32 alpha;
                f32 scroll;
                f32 scrollPos;
                s32 numTex;
                EftAcVec frame[4][2];
                u64 tex[6];
} EftRibbon;
# 211 "include/battle/eft_ac.h"
typedef struct EftRibbonMgr {
                void * __ptr32 __uptr nodes;
                u8 unk4[0x124];
} EftRibbonMgr;







typedef struct EftZapDef {
               f32 lifeMin;
               f32 lifeRange;
               f32 delayMin;
               f32 delayRange;
               f32 fadeIn;
               f32 fadeOut;
               f32 split;
               f32 widthKey[3];
               f32 widthKeyRange[3];
               f32 radiusKey[3];
               f32 radiusKeyRange[3];
               f32 riseKey[3];
               f32 riseKeyRange[3];
               f32 spinKey[3];
               f32 spinKeyRange[3];
               f32 angle;
               f32 angleRange;
               f32 dirOfs[2];
               f32 offset;
               f32 tiltMin;
               f32 tiltMax;
               f32 keyTime;
               f32 keySplit;
               s32 ptsMin;
               s32 ptsRange;
               u8 blend;
               u8 facing;

               u8 modeColor;
               u8 modeRise;
               u8 modeWidth;
               u8 modeRadius;
               u8 modeSpin;
               u8 modeReverse;
               u8 interval;
               u8 count;
               u8 unkB2[2];
               s32 flags;


} EftZapDef;


typedef struct EftZapKeyTbl {
                EftAcVec a[3];
                EftAcVec b[3];
                EftAcVec c[3];
                EftAcVec d[3];
                f32 e[3][2];
                f32 f[3][2];
                f32 g[3][2];
                f32 h[3];
                f32 i[3];
                f32 j[3];
} EftZapKeyTbl;


typedef struct EftZapInit {
               EftZapDef * __ptr32 __uptr def;
               EftZapKeyTbl * __ptr32 __uptr keys;
               EftAcTex * __ptr32 __uptr tex;
               s32 padC;
               EftAcVec dir;
               EftAcVec pos;
               f32 size;
               f32 life;
               s32 unk38;
               s32 objId;
               u8 type;
               u8 pad41[15];
} EftZapInit;


typedef struct EftZapPt {
               EftAcVec pos;
               u8 unk10[0x10];
               s32 flags;
               struct EftZapPt * __ptr32 __uptr next;
               struct EftZapPt * __ptr32 __uptr prev;
} EftZapPt;


typedef struct EftZapStrand {
                EftAcVec color0;
                EftAcVec colorStep;
                EftAcVec color;
                EftAcVec axis;
                EftAcVec axisN;
                Mtx44 mtx;
                f32 width;
                f32 spin;
                f32 radius;
                f32 angle;
                f32 rise;
                f32 widthStep[2];
                f32 spinStep[2];
                f32 radiusStep[2];
                f32 riseStep[2];
                f32 tint[3];
                f32 tintStep[3];
                f32 tintFrame;
                f32 tintTime;
                f32 colorFrame;
                f32 colorTime;
                f32 colorStart;
                f32 colorEnd;
                f32 tilt;
                f32 fadeInTime;
                f32 fadeOutTime;
                f32 fadeLeft;
                f32 delay;
                f32 life;
                f32 age;
                s32 numPts;
                s32 flags;


                EftZapPt * __ptr32 __uptr head;
                EftZapPt * __ptr32 __uptr tail;
                struct EftZapStrand * __ptr32 __uptr next;
                struct EftZapStrand * __ptr32 __uptr prev;
                s32 unk128[2];
} EftZapStrand;


typedef struct EftZapAnim2 {
    f32 cur[2];
    f32 delta[2];
} EftZapAnim2;

typedef struct EftZapAnim1 {
    f32 cur;
    f32 delta;
} EftZapAnim1;


typedef struct EftZapWork {
                u8 unk0[0x30];
                EftZapInit arg;
                EftAcVec origin;
                EftAcVec curA;

                EftAcVec dA;
                EftAcVec curB;
                EftAcVec dB;
                EftAcVec curC;
                EftAcVec dC;
                EftAcVec curD;
                EftAcVec dD;
                EftZapAnim2 tintR;
                EftZapAnim2 tintG;
                EftZapAnim2 tintB;
                EftZapAnim1 tintTime;
                EftZapAnim1 colorStart;
                EftZapAnim1 colorEnd;
                f32 keyTime;
                f32 keySplit;
                f32 unk160;
                f32 holdTime;
                f32 fadeFrame;
                f32 fadeTime;
                f32 frame;
                f32 life;
                u8 texIdx;
                u8 unk179[3];
                s32 flags;
                EftZapStrand * __ptr32 __uptr head;
                EftZapStrand * __ptr32 __uptr tail;
                s32 unk188[2];
} EftZapWork;
# 409 "include/battle/eft_ac.h"
typedef struct EftZapPool {
                 void * __ptr32 __uptr tasks;
                 s32 unk4[3];
                 EftZapStrand line[20];
                 u8 pts[0x690];
                 Mtx44 identity;
                 u8 nextLine;
                 u8 unk1EA1[0xF];
} EftZapPool;
# 550 "/src/port/build/gen/src/src/battle/eft_ab_c.c" 2






typedef struct EftAcView {
                Mtx44 world2view;
                Mtx44 world2view2;
                u8 unk80[0xC0];
                Mtx44 world2screen;
                u8 unk180[0xA0];
                Vec4 eye;
} EftAcView;
# 576 "/src/port/build/gen/src/src/battle/eft_ab_c.c"
extern void * __ptr32 __uptr gEftRibbonTasks;
extern void * __ptr32 __uptr gEftRibbonClass[6];
extern EftZapPool * __ptr32 __uptr gEftZapMgr;

extern void *memset(void *dst, s32 c, u32 n);
extern f32 Port_sqrtf(f32 x);


extern f32 Vec3_Dot(Vec4 *a, Vec4 *b);


extern void Vec4_Scale(Vec4 *dst, Vec4 *src, f32 s);



extern f32 Vec3_Dist(Vec4 *a, Vec4 *b);
extern s32 Vu0Cur_ProjectPoints(EftAcScr *out, Vec4 *pos, s32 count);


extern void Vu0Cur_Push(void);
extern void Vu0Cur_LoadMtx(Mtx44 *m);
extern void Vu0Cur_Pop(void);
extern void EftGfx_DrawSprite(Vec4 *pos, Vec4 *color, f32 w, f32 h, f32 u0, f32 v0, f32 u1, f32 v1, f32 roll,
                              s32 layer, s32 front, u64 tex0);
extern void EftPrim_DrawQuadDepth(Vec4 *pos, Vec4 *color, s32 layer, s32 front, u64 tex0, f32 w, f32 h, f32 u0, f32 v0,
                                  f32 u1, f32 v1, f32 roll);
extern void Mtx_MulVec4(Vec4 *dst, Mtx44 *m, Vec4 *v);
extern void Vec4_Set(Vec4 *dst, f32 x, f32 y, f32 z, f32 w);
extern s32 Vu0Cur_ProjectPointsStq(EftAcScr *xyz, Vec4 *stq, Vec4 *pos, Vec4 *uv, s32 n);
extern void Vec4_ToInt(EftAcScr *dst, Vec4 *src);
extern u8 * __ptr32 __uptr gOtCur;
extern EftAcOtSlot * __ptr32 __uptr gOtZ;
extern s32 BtlPool_GetCurrent(void);
extern void *BtlPool_Alloc(s32 slot, s32 size);
extern void BtlPool_Free(s32 slot, void *ptr);
extern s32 BtlScene_IsEffectStopped(s32 chr, s32 type);
extern s32 BtlScene_IsEffectHidden(s32 chr, s32 type);
extern void *BtlTask_CreateChildList(EftAcTask *task, s32 count, s32 workSize);
extern void *BtlTaskList_AddTail(void *list, void * __ptr32 __uptr *cls, void *arg);
extern void BtlTask_SetDead(EftAcTask *task);
extern void Mtx_StoreIdentity(Mtx44 *m);
extern void Vec4_Add(Vec4 *dst, Vec4 *a, Vec4 *b);
extern s32 Port_Rand(void);
extern f32 Port_sinf(f32 x);
extern f32 Port_cosf(f32 x);
extern f32 EftMath_WrapAngle(f32 angle);
extern f32 Port_atan2f(f32 y, f32 x);
extern f32 Mathf_Asin(f32 x);
extern void Mtx_RotateX(Mtx44 *dst, Mtx44 *src, f32 angle);
extern void Mtx_RotateY(Mtx44 *dst, Mtx44 *src, f32 angle);
extern void Mtx_Translate(Mtx44 *dst, Mtx44 *src, Vec4 *v);
extern void Mtx_Copy(Mtx44 *dst, Mtx44 *src);
extern void Vec4_Clamp(Vec4 *dst, Vec4 *src, f32 lo, f32 hi);
extern f32 Rand_FloatRange(f32 lo, f32 hi);
extern s32 Rand_IntRange(s32 lo, s32 hi);


extern void EftZap_LoadKey(EftZapWork *w, s32 n);
extern s32 EftZap_AddNode(EftZapStrand *line);
extern void EftZap_SetTexPair(EftZapWork *w, EftAcTex *tex, s32 a, s32 b);
extern void EftZap_LoadTex(EftZapWork *w);
# 660 "/src/port/build/gen/src/src/battle/eft_ab_c.c"
extern int asm_stub_begin_;
# 670 "/src/port/build/gen/src/src/battle/eft_ab_c.c"
void EftRibbon_DrawKind1(EftRibbon *w, EftRibbonArg *arg, EftRibbonPrm *prm) {
    EftAcVec uvA[4] = { { 0x800000p-23f, 0x0p0f, 0x800000p-23f, 0x0p0f }, { 0x800000p-23f, 0x800000p-23f, 0x800000p-23f, 0x0p0f }, { 0x0p0f, 0x0p0f, 0x800000p-23f, 0x0p0f }, { 0x0p0f, 0x800000p-23f, 0x800000p-23f, 0x0p0f } };
    EftAcVec uvB[4] = { { 0x800000p-23f, 0x800000p-23f, 0x800000p-23f, 0x0p0f }, { 0x800000p-23f, 0x0p0f, 0x800000p-23f, 0x0p0f }, { 0x0p0f, 0x800000p-23f, 0x800000p-23f, 0x0p0f }, { 0x0p0f, 0x0p0f, 0x800000p-23f, 0x0p0f } };
    EftAcVec pos[4];
    EftAcVec prev[2];
    EftAcVec cam;
    EftAcVec side;
    EftAcVec prevSide;
    EftAcVec toCam;
    EftAcVec uv[4];
    EftAcVec col;
    EftAcVec unk170;
    EftAcVec half;
    EftAcVec unk190;
    EftAcScr scr[4];
    EftAcVert verts[9];
    EftRibbonNode * __ptr32 __uptr * __ptr32 __uptr link;
    EftRibbonNode * __ptr32 __uptr node;
    s32 first = 1;
    s32 idx = 0;
    s32 i;
    f32 u = 0x800000p-23f;
    f32 u2;
    f32 du;

    ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec4_Copy))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec4_Copy)))(((Vec4 * __ptr32 __uptr )(&cam)), &((EftAcView * __ptr32 __uptr )gBtlCamView)->eye);
    du = -0x800000p-23f / (f32)w->numNodes;
    u2 = du + u;
    if (!(w->flags & 0x0040)) {
        for (i = 0; i < 4; i++) {
            ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec4_Copy))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec4_Copy)))(((Vec4 * __ptr32 __uptr )(&uv[i])), ((Vec4 * __ptr32 __uptr )(&uvA[i])));
        }
    } else {
        for (i = 0; i < 4; i++) {
            ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec4_Copy))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec4_Copy)))(((Vec4 * __ptr32 __uptr )(&uv[i])), ((Vec4 * __ptr32 __uptr )(&uvB[i])));
        }
    }
    ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec4_Copy))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec4_Copy)))(((Vec4 * __ptr32 __uptr )(&col)), &w->scaleA);
    link = &w->head;
    while (*link != 0) {
        node = *link;
        if (node->next != 0) {
            Vec4 * __ptr32 __uptr np = &node->next->pos;

            ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *a, Vec4 *b))Vec4_Sub))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *a, Vec4 *b))Vec4_Sub)))(((Vec4 * __ptr32 __uptr )(&side)), np, &node->pos);
            ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *a, Vec4 *b))Vec4_Sub))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *a, Vec4 *b))Vec4_Sub)))(((Vec4 * __ptr32 __uptr )(&toCam)), &node->pos, ((Vec4 * __ptr32 __uptr )(&cam)));
            ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *a, Vec4 *b))Vec3_Cross))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *a, Vec4 *b))Vec3_Cross)))(((Vec4 * __ptr32 __uptr )(&side)), ((Vec4 * __ptr32 __uptr )(&side)), ((Vec4 * __ptr32 __uptr )(&toCam)));
            ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec3_Normalize))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec3_Normalize)))(((Vec4 * __ptr32 __uptr )(&side)), ((Vec4 * __ptr32 __uptr )(&side)));
            Vec4_Scale(((Vec4 * __ptr32 __uptr )(&half)), ((Vec4 * __ptr32 __uptr )(&side)), w->width);
            if (first) {
                ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *a, Vec4 *b))Vec3_Add))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *a, Vec4 *b))Vec3_Add)))(((Vec4 * __ptr32 __uptr )(&pos[0])), &node->pos, ((Vec4 * __ptr32 __uptr )(&half)));
                first = 0;
                pos[0].w = 0x800000p-23f;
                ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *a, Vec4 *b))Vec3_Sub))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *a, Vec4 *b))Vec3_Sub)))(((Vec4 * __ptr32 __uptr )(&pos[1])), &node->pos, ((Vec4 * __ptr32 __uptr )(&half)));
                pos[1].w = 0x800000p-23f;
            } else {
                if (Vec3_Dot(((Vec4 * __ptr32 __uptr )(&side)), ((Vec4 * __ptr32 __uptr )(&prevSide))) < 0x0p0f) {
                    ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src, f32 s))Vec3_Scale))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src, f32 s))Vec3_Scale)))(((Vec4 * __ptr32 __uptr )(&half)), ((Vec4 * __ptr32 __uptr )(&half)), (-0x800000p-23f));
                    ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src, f32 s))Vec3_Scale))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src, f32 s))Vec3_Scale)))(((Vec4 * __ptr32 __uptr )(&side)), ((Vec4 * __ptr32 __uptr )(&side)), (-0x800000p-23f));
                }
                if (Vec3_Dot(((Vec4 * __ptr32 __uptr )(&side)), ((Vec4 * __ptr32 __uptr )(&prevSide))) < 0xd1eb85p-24f) {
                    Vec3_Dist(&node->pos, np);
                }
                ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec4_Copy))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec4_Copy)))(((Vec4 * __ptr32 __uptr )(&pos[0])), ((Vec4 * __ptr32 __uptr )(&prev[0])));
                ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec4_Copy))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec4_Copy)))(((Vec4 * __ptr32 __uptr )(&pos[1])), ((Vec4 * __ptr32 __uptr )(&prev[1])));
            }
            ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *a, Vec4 *b))Vec3_Add))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *a, Vec4 *b))Vec3_Add)))(((Vec4 * __ptr32 __uptr )(&pos[2])), np, ((Vec4 * __ptr32 __uptr )(&half)));
            pos[2].w = 0x800000p-23f;
            ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *a, Vec4 *b))Vec3_Sub))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *a, Vec4 *b))Vec3_Sub)))(((Vec4 * __ptr32 __uptr )(&pos[3])), np, ((Vec4 * __ptr32 __uptr )(&half)));
            pos[3].w = 0x800000p-23f;
            ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec4_Copy))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec4_Copy)))(((Vec4 * __ptr32 __uptr )(&prev[0])), ((Vec4 * __ptr32 __uptr )(&pos[2])));
            ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec4_Copy))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec4_Copy)))(((Vec4 * __ptr32 __uptr )(&prev[1])), ((Vec4 * __ptr32 __uptr )(&pos[3])));
            ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec4_Copy))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec4_Copy)))(((Vec4 * __ptr32 __uptr )(&prevSide)), ((Vec4 * __ptr32 __uptr )(&side)));
            Vu0Cur_ProjectPoints(scr, ((Vec4 * __ptr32 __uptr )(pos)), 4);
            uv[0].x = u;
            uv[1].x = u;
            uv[2].x = u2;
            uv[3].x = u2;
            for (i = 0; i < 2; i++) {
                ((__typeof__(*(((void (* __ptr32 __uptr )(EftAcVert *vtx, Vec4 *pos, Vec4 *uv, Vec4 *col))ClipVtx_Set))) *)(((void (* __ptr32 __uptr )(EftAcVert *vtx, Vec4 *pos, Vec4 *uv, Vec4 *col))ClipVtx_Set)))(&verts[0], ((Vec4 * __ptr32 __uptr )(&pos[i])), ((Vec4 * __ptr32 __uptr )(&uv[i])), ((Vec4 * __ptr32 __uptr )(&col)));
                ((__typeof__(*(((void (* __ptr32 __uptr )(EftAcVert *vtx, Vec4 *pos, Vec4 *uv, Vec4 *col))ClipVtx_Set))) *)(((void (* __ptr32 __uptr )(EftAcVert *vtx, Vec4 *pos, Vec4 *uv, Vec4 *col))ClipVtx_Set)))(&verts[1], ((Vec4 * __ptr32 __uptr )(&pos[i + 1])), ((Vec4 * __ptr32 __uptr )(&uv[i + 1])), ((Vec4 * __ptr32 __uptr )(&col)));
                ((__typeof__(*(((void (* __ptr32 __uptr )(EftAcVert *vtx, Vec4 *pos, Vec4 *uv, Vec4 *col))ClipVtx_Set))) *)(((void (* __ptr32 __uptr )(EftAcVert *vtx, Vec4 *pos, Vec4 *uv, Vec4 *col))ClipVtx_Set)))(&verts[2], ((Vec4 * __ptr32 __uptr )(&pos[i + 2])), ((Vec4 * __ptr32 __uptr )(&uv[i + 2])), ((Vec4 * __ptr32 __uptr )(&col)));
                ((__typeof__(*(((void (* __ptr32 __uptr )(EftAcVert *verts, s32 arg1, s32 arg2, s32 arg3, s32 front, s32 flip, u64 tex, f32 zScale))EftGfx_DrawPolyScaledZ))) *)(((void (* __ptr32 __uptr )(EftAcVert *verts, s32 arg1, s32 arg2, s32 arg3, s32 front, s32 flip, u64 tex, f32 zScale))EftGfx_DrawPolyScaledZ)))(verts, prm->blend, 0, 0, 0, 0, w->tex[node->tex], 0x800000p-23f);
            }
        }
        u = du + u;
        u2 += du;
        if (!(idx < w->numNodes - 2)) {
            u2 = 0x0p0f;
        }
        idx++;
        link = &node->next;
    }
}
extern int asm_stub_end_;
                                 ;
                                                              ;
                                                              ;
                                                                    ;




void EftRibbon_DrawKind2(EftRibbon *w, EftRibbonArg *arg, EftRibbonPrm *prm) {
    EftAcVec uvA[4] = { { 0xfae147p-24f, 0x0p0f, 0x800000p-23f, 0x0p0f }, { 0xfae147p-24f, 0xfae147p-24f, 0x800000p-23f, 0x0p0f }, { 0xa3d70ap-29f, 0x0p0f, 0x800000p-23f, 0x0p0f }, { 0xa3d70ap-29f, 0xfae147p-24f, 0x800000p-23f, 0x0p0f } };
    EftAcVec uvB[4] = { { 0xfae147p-24f, 0xfae147p-24f, 0x800000p-23f, 0x0p0f }, { 0xfae147p-24f, 0x0p0f, 0x800000p-23f, 0x0p0f }, { 0xa3d70ap-29f, 0xfae147p-24f, 0x800000p-23f, 0x0p0f }, { 0xa3d70ap-29f, 0x0p0f, 0x800000p-23f, 0x0p0f } };
    EftAcVec pos[4];
    EftAcVec prevA;
    EftAcVec prevB;
    EftAcVec cam;
    EftAcVec side;
    EftAcVec prevSide;
    EftAcVec toCam;
    EftAcVec uv[4];
    EftAcVec col[4];
    EftAcVec sprCol;
    EftAcVec mid;
    EftAcVec half = { 0x0p0f, 0x0p0f, 0x0p0f, 0x0p0f };
    EftAcVert verts[9];
    EftRibbonNode * __ptr32 __uptr * __ptr32 __uptr link;
    EftRibbonNode * __ptr32 __uptr node;
    EftRibbonNode * __ptr32 __uptr next;
    s32 first = 1;
    s32 sprite;
    s32 idx = 0;
    s32 i;
    f32 size;
    f32 size2;
    f32 a;

    ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec4_Copy))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec4_Copy)))(((Vec4 * __ptr32 __uptr )(&cam)), &((EftAcView * __ptr32 __uptr )gBtlCamView)->eye);
    if (!(w->flags & 0x0040)) {
        for (i = 0; i < 4; i++) {
            ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec4_Copy))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec4_Copy)))(((Vec4 * __ptr32 __uptr )(&uv[i])), ((Vec4 * __ptr32 __uptr )(&uvA[i])));
        }
    } else {
        for (i = 0; i < 4; i++) {
            ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec4_Copy))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec4_Copy)))(((Vec4 * __ptr32 __uptr )(&uv[i])), ((Vec4 * __ptr32 __uptr )(&uvB[i])));
        }
    }
    size = w->width * 0x980000p-20f;
    link = &w->head;
    while (*link != 0) {
        node = *link;
        next = node->next;
        if (next != 0) {
            sprite = 0;
            ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *a, Vec4 *b))Vec4_Sub))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *a, Vec4 *b))Vec4_Sub)))(((Vec4 * __ptr32 __uptr )(&side)), &next->pos, &node->pos);
            ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *a, Vec4 *b))Vec4_Sub))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *a, Vec4 *b))Vec4_Sub)))(((Vec4 * __ptr32 __uptr )(&toCam)), &node->pos, ((Vec4 * __ptr32 __uptr )(&cam)));
            ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *a, Vec4 *b))Vec3_Cross))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *a, Vec4 *b))Vec3_Cross)))(((Vec4 * __ptr32 __uptr )(&side)), ((Vec4 * __ptr32 __uptr )(&side)), ((Vec4 * __ptr32 __uptr )(&toCam)));
            ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec3_Normalize))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec3_Normalize)))(((Vec4 * __ptr32 __uptr )(&side)), ((Vec4 * __ptr32 __uptr )(&side)));
            ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src, f32 s))Vec3_Scale))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src, f32 s))Vec3_Scale)))(((Vec4 * __ptr32 __uptr )(&half)), ((Vec4 * __ptr32 __uptr )(&side)), w->width);
            if (first) {
                ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *a, Vec4 *b))Vec3_Sub))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *a, Vec4 *b))Vec3_Sub)))(((Vec4 * __ptr32 __uptr )(&pos[0])), &node->pos, ((Vec4 * __ptr32 __uptr )(&half)));
                pos[0].w = 0x800000p-23f;
                ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *a, Vec4 *b))Vec3_Add))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *a, Vec4 *b))Vec3_Add)))(((Vec4 * __ptr32 __uptr )(&pos[1])), &node->pos, ((Vec4 * __ptr32 __uptr )(&half)));
                pos[1].w = 0x800000p-23f;
            } else {
                if (Vec3_Dot(((Vec4 * __ptr32 __uptr )(&side)), ((Vec4 * __ptr32 __uptr )(&prevSide))) < 0x0p0f) {
                    ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src, f32 s))Vec3_Scale))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src, f32 s))Vec3_Scale)))(((Vec4 * __ptr32 __uptr )(&half)), ((Vec4 * __ptr32 __uptr )(&half)), (-0x800000p-23f));
                    ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src, f32 s))Vec3_Scale))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src, f32 s))Vec3_Scale)))(((Vec4 * __ptr32 __uptr )(&side)), ((Vec4 * __ptr32 __uptr )(&side)), (-0x800000p-23f));
                }
                if (Vec3_Dot(((Vec4 * __ptr32 __uptr )(&side)), ((Vec4 * __ptr32 __uptr )(&prevSide))) < 0xd1eb85p-24f && Vec3_Dist(&node->pos, &next->pos) > 0xccccccp-24f) {
                    sprite = 1;
                    mid.x = (node->pos.x + next->pos.x) * 0x800000p-24f;
                    mid.y = (node->pos.y + next->pos.y) * 0x800000p-24f;
                    mid.z = (node->pos.z + next->pos.z) * 0x800000p-24f;
                    mid.w = 0x800000p-23f;
                    a = idx / w->numNodes;
                    ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec4_Copy))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec4_Copy)))(((Vec4 * __ptr32 __uptr )(&sprCol)), &node->color);
                    a = 0x800000p-23f - a;
                    size2 = size * a;
                    sprCol.w *= a;
                    EftGfx_DrawSprite(&node->pos, ((Vec4 * __ptr32 __uptr )(&sprCol)), size2, size2, 0x0p0f, 0x0p0f, 0x800000p-23f, 0x800000p-23f, 0x0p0f, prm->blend, 0,
                                      w->tex[3]);
                    EftGfx_DrawSprite(((Vec4 * __ptr32 __uptr )(&mid)), ((Vec4 * __ptr32 __uptr )(&sprCol)), size2, size2, 0x0p0f, 0x0p0f, 0x800000p-23f, 0x800000p-23f, 0x0p0f, prm->blend, 0,
                                      w->tex[3]);
                    EftGfx_DrawSprite(&next->pos, ((Vec4 * __ptr32 __uptr )(&sprCol)), size2, size2, 0x0p0f, 0x0p0f, 0x800000p-23f, 0x800000p-23f, 0x0p0f, prm->blend, 0,
                                      w->tex[3]);
                }
                ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec4_Copy))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec4_Copy)))(((Vec4 * __ptr32 __uptr )(&pos[0])), ((Vec4 * __ptr32 __uptr )(&prevA)));
                ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec4_Copy))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec4_Copy)))(((Vec4 * __ptr32 __uptr )(&pos[1])), ((Vec4 * __ptr32 __uptr )(&prevB)));
            }
            ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *a, Vec4 *b))Vec3_Sub))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *a, Vec4 *b))Vec3_Sub)))(((Vec4 * __ptr32 __uptr )(&pos[2])), &next->pos, ((Vec4 * __ptr32 __uptr )(&half)));
            first = 0;
            pos[2].w = 0x800000p-23f;
            ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *a, Vec4 *b))Vec3_Add))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *a, Vec4 *b))Vec3_Add)))(((Vec4 * __ptr32 __uptr )(&pos[3])), &next->pos, ((Vec4 * __ptr32 __uptr )(&half)));
            pos[3].w = 0x800000p-23f;
            ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec4_Copy))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec4_Copy)))(((Vec4 * __ptr32 __uptr )(&prevA)), ((Vec4 * __ptr32 __uptr )(&pos[2])));
            ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec4_Copy))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec4_Copy)))(((Vec4 * __ptr32 __uptr )(&prevB)), ((Vec4 * __ptr32 __uptr )(&pos[3])));
            ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec4_Copy))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec4_Copy)))(((Vec4 * __ptr32 __uptr )(&prevSide)), ((Vec4 * __ptr32 __uptr )(&side)));
            if (!sprite) {
                ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec4_Copy))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec4_Copy)))(((Vec4 * __ptr32 __uptr )(&col[0])), &node->color);
                ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec4_Copy))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec4_Copy)))(((Vec4 * __ptr32 __uptr )(&col[1])), &node->color);
                ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec4_Copy))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec4_Copy)))(((Vec4 * __ptr32 __uptr )(&col[2])), &next->color);
                ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec4_Copy))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec4_Copy)))(((Vec4 * __ptr32 __uptr )(&col[3])), &next->color);
                for (i = 0; i < 2; i++) {
                    ((__typeof__(*(((void (* __ptr32 __uptr )(EftAcVert *vtx, Vec4 *pos, Vec4 *uv, Vec4 *col))ClipVtx_Set))) *)(((void (* __ptr32 __uptr )(EftAcVert *vtx, Vec4 *pos, Vec4 *uv, Vec4 *col))ClipVtx_Set)))(&verts[0], ((Vec4 * __ptr32 __uptr )(&pos[i])), ((Vec4 * __ptr32 __uptr )(&uv[i])), ((Vec4 * __ptr32 __uptr )(&col[i])));
                    ((__typeof__(*(((void (* __ptr32 __uptr )(EftAcVert *vtx, Vec4 *pos, Vec4 *uv, Vec4 *col))ClipVtx_Set))) *)(((void (* __ptr32 __uptr )(EftAcVert *vtx, Vec4 *pos, Vec4 *uv, Vec4 *col))ClipVtx_Set)))(&verts[1], ((Vec4 * __ptr32 __uptr )(&pos[i + 1])), ((Vec4 * __ptr32 __uptr )(&uv[i + 1])), ((Vec4 * __ptr32 __uptr )(&col[i + 1])));
                    ((__typeof__(*(((void (* __ptr32 __uptr )(EftAcVert *vtx, Vec4 *pos, Vec4 *uv, Vec4 *col))ClipVtx_Set))) *)(((void (* __ptr32 __uptr )(EftAcVert *vtx, Vec4 *pos, Vec4 *uv, Vec4 *col))ClipVtx_Set)))(&verts[2], ((Vec4 * __ptr32 __uptr )(&pos[i + 2])), ((Vec4 * __ptr32 __uptr )(&uv[i + 2])), ((Vec4 * __ptr32 __uptr )(&col[i + 2])));
                    ((__typeof__(*(((void (* __ptr32 __uptr )(EftAcVert *verts, s32 arg1, s32 arg2, s32 arg3, s32 front, s32 flip, u64 tex, f32 zScale))EftGfx_DrawPolyScaledZ))) *)(((void (* __ptr32 __uptr )(EftAcVert *verts, s32 arg1, s32 arg2, s32 arg3, s32 front, s32 flip, u64 tex, f32 zScale))EftGfx_DrawPolyScaledZ)))(verts, prm->blend, 0, 0, 0, 0, w->tex[node->tex], 0x800000p-23f);
                }
            }
        }
        idx++;
        link = &node->next;
    }
}


void EftRibbon_Init(EftAcTask *task, EftRibbonArg *arg) {
    EftRibbon * __ptr32 __uptr w = task->work;
    EftRibbonPrm * __ptr32 __uptr prm = arg->prm;
    EftRibbonCur * __ptr32 __uptr cur;

    memset(w, 0, sizeof(EftRibbon));
    cur = &w->cur;
    w->arg = *arg;
    w->flags |= 0x0001;
    w->kind = prm->kind;
    w->unkD8 = arg->unk28;
    if (arg->life <= 0x0p0f) {
        w->flags |= 0x0010;
    } else {
        w->life = arg->life * 0xf00000p-19f;
    }
    if (prm->flags & 1) {
        w->animTime = prm->animTime * 0xf00000p-19f;
        w->unk100 = w->animTime * prm->unk14;
        ((__typeof__(*(((void (* __ptr32 __uptr )(EftRibbonCur *cur, EftRibbonArg *arg, s32 mode))EftRibbon_LoadKey))) *)(((void (* __ptr32 __uptr )(EftRibbonCur *cur, EftRibbonArg *arg, s32 mode))EftRibbon_LoadKey)))(cur, &w->arg, 0);
    } else {
        ((__typeof__(*(((void (* __ptr32 __uptr )(EftRibbonCur *cur, EftRibbonArg *arg, s32 mode))EftRibbon_LoadKey))) *)(((void (* __ptr32 __uptr )(EftRibbonCur *cur, EftRibbonArg *arg, s32 mode))EftRibbon_LoadKey)))(cur, &w->arg, 2);
    }
    ((__typeof__(*(((void (* __ptr32 __uptr )(EftRibbon *w, EftRibbonArg *arg))EftRibbon_InitNodes))) *)(((void (* __ptr32 __uptr )(EftRibbon *w, EftRibbonArg *arg))EftRibbon_InitNodes)))(w, arg);
}


void EftRibbon_Term(EftAcTask *task) {
    EftRibbon * __ptr32 __uptr w = task->work;

    w->flags = 0;
    ((__typeof__(*(((void (* __ptr32 __uptr )(EftRibbon *w))EftRibbon_FreeNodes))) *)(((void (* __ptr32 __uptr )(EftRibbon *w))EftRibbon_FreeNodes)))(w);
}






void EftRibbon_Update(EftAcTask *task) {
    EftRibbon * __ptr32 __uptr w = task->work;
    EftRibbonArg * __ptr32 __uptr arg = &w->arg;
    EftRibbonPrm * __ptr32 __uptr prm = arg->prm;
    EftRibbonCur * __ptr32 __uptr cur;
    Vec4 d;
    s32 n;
    f32 t;
    f32 k;

    if (!BtlScene_IsEffectStopped(arg->chr, arg->type)) {
        if (w->delay <= 0x0p0f) {
            cur = &w->cur;
            w->width = cur->width;
            w->alpha = cur->alpha;
            w->scroll = cur->scroll;
            if ((prm->flags & 8) && cur->widthTime > 0x0p0f) {
                t = w->widthFrame / cur->widthTime;
                k = cur->widthBase + cur->widthAmp * t;

                w->width *= k;
                w->alpha *= k;
                if (!(w->flags & 0x0200)) {
                    w->widthFrame += 0x800000p-23f;
                    if (cur->widthTime <= w->widthFrame) {
                        w->widthFrame = cur->widthTime;
                        w->flags |= 0x0200;
                    }
                } else {
                    w->widthFrame -= 0x800000p-23f;
                    if (w->widthFrame <= 0x0p0f) {
                        w->widthFrame = 0x0p0f;
                        w->flags &= ~0x0200;
                    }
                }
            }
            w->width *= arg->size;
            w->alpha *= arg->size;
            if (!(w->flags & 0x0080)) {
                t = w->fadeInFrame / w->fadeInTime;

                w->fadeInFrame += 0x800000p-23f;
                if (w->fadeInTime <= w->fadeInFrame) {
                    w->flags |= 0x0080;
                } else {
                    w->width *= t;
                    w->alpha *= t;
                }
            }
            if (w->flags & 0x0002) {
                if (w->fadeDelay <= 0x0p0f) {
                    if (!(w->flags & 0x0100)) {
                        t = w->fadeOutFrame / w->fadeOutTime;

                        w->fadeOutFrame -= 0x800000p-23f;
                        w->width *= t;
                        w->alpha *= t;
                        if (w->fadeOutFrame <= 0x0p0f) {
                            w->flags |= 0x0100;
                            w->width = 0x0p0f;
                            w->alpha = 0x0p0f;
                        }
                    } else {
                        w->width = 0x0p0f;
                        w->alpha = 0x0p0f;
                    }
                }
            }
            ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec4_Copy))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec4_Copy)))(&w->scaleA, &cur->scale);
            ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec4_Copy))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec4_Copy)))(&w->scaleB, &cur->scale);
            if ((prm->flags & 0x10) && cur->pulseTime > 0x0p0f) {
                t = w->pulseFrame / cur->pulseTime;
                k = cur->pulse[0] + cur->pulseAmp[0] * t;

                w->scaleA.x *= k;
                w->scaleB.x *= k;
                k = cur->pulse[1] + cur->pulseAmp[1] * t;
                w->scaleA.y *= k;
                w->scaleB.y *= k;
                k = cur->pulse[2] + cur->pulseAmp[2] * t;
                w->scaleA.z *= k;
                w->scaleB.z *= k;
                if (!(w->flags & 0x0400)) {
                    w->pulseFrame += 0x800000p-23f;
                    if (cur->pulseTime <= w->pulseFrame) {
                        w->pulseFrame = cur->pulseTime;
                        w->flags |= 0x0400;
                    }
                } else {
                    w->pulseFrame -= 0x800000p-23f;
                    if (w->pulseFrame <= 0x0p0f) {
                        w->pulseFrame = 0x0p0f;
                        w->flags &= ~0x0400;
                    }
                }
            }
            if (w->flags & 0x0020) {
                w->scrollPos += w->scroll;
                if (0x800000p-23f <= w->scrollPos) {
                    w->scrollPos -= 0x800000p-23f;
                } else if (w->scrollPos <= (-0x800000p-23f)) {
                    w->scrollPos += 0x800000p-23f;
                }
            }
            if (w->scaleA.w <= 0x0p0f || w->width <= 0x0p0f) {
                w->flags &= ~0x0008;
            } else {
                w->flags |= 0x0008;
            }
            if (prm->kind == 0) {
                ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *a, Vec4 *b))Vec4_Sub))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *a, Vec4 *b))Vec4_Sub)))(&d, &w->end, (Vec4 * __ptr32 __uptr )&arg->pos);
                w->wantNodes = Port_sqrtf(Vec3_Dot(&d, &d)) / 0xf00000p-18f + 0x800000p-21f;
            } else {
                w->wantNodes++;
            }
            if (w->wantNodes > w->maxNodes) {
                w->wantNodes = w->maxNodes;
            }
            if (w->numNodes < w->wantNodes) {
                for (n = w->wantNodes - w->numNodes; n != 0; n--) {
                    if (((__typeof__(*(((s32 (* __ptr32 __uptr )(EftRibbon *w, EftRibbonArg *arg))EftRibbon_AddNode))) *)(((s32 (* __ptr32 __uptr )(EftRibbon *w, EftRibbonArg *arg))EftRibbon_AddNode)))(w, arg)) {
                        w->numNodes++;
                    } else {
                        break;
                    }
                }
            }
            if (prm->kind == 0) {
                ((__typeof__(*(((void (* __ptr32 __uptr )(EftRibbonPrm *prm, EftRibbon *w, EftRibbonArg *arg))EftRibbon_PlaceStrip))) *)(((void (* __ptr32 __uptr )(EftRibbonPrm *prm, EftRibbon *w, EftRibbonArg *arg))EftRibbon_PlaceStrip)))(prm, w, arg);
            } else if (prm->kind == 1) {
                ((__typeof__(*(((void (* __ptr32 __uptr )(EftRibbonPrm *prm, EftRibbon *w, EftRibbonArg *arg))EftRibbon_PlaceTrail1))) *)(((void (* __ptr32 __uptr )(EftRibbonPrm *prm, EftRibbon *w, EftRibbonArg *arg))EftRibbon_PlaceTrail1)))(prm, w, arg);
            } else {
                ((__typeof__(*(((void (* __ptr32 __uptr )(EftRibbonPrm *prm, EftRibbon *w, EftRibbonArg *arg))EftRibbon_PlaceTrail2))) *)(((void (* __ptr32 __uptr )(EftRibbonPrm *prm, EftRibbon *w, EftRibbonArg *arg))EftRibbon_PlaceTrail2)))(prm, w, arg);
            }
            if ((prm->flags & 1) && w->animFrame <= w->animTime) {
                ((__typeof__(*(((void (* __ptr32 __uptr )(EftRibbon *w))EftRibbon_UpdateKeys))) *)(((void (* __ptr32 __uptr )(EftRibbon *w))EftRibbon_UpdateKeys)))(w);
                w->animFrame += 0x800000p-23f;
                if (w->animTime <= w->animFrame) {
                    ((__typeof__(*(((void (* __ptr32 __uptr )(EftRibbonCur *cur, EftRibbonArg *arg, s32 mode))EftRibbon_LoadKey))) *)(((void (* __ptr32 __uptr )(EftRibbonCur *cur, EftRibbonArg *arg, s32 mode))EftRibbon_LoadKey)))(cur, arg, 2);
                }
            }
            if (!(w->flags & 0x0010)) {
                w->life -= 0x800000p-23f;
                if (w->life <= 0x0p0f) {
                    w->flags |= 0x0002;
                    if (w->fadeTime > 0x0p0f) {
                        w->flags |= 0x1000;
                    }
                }
            }
        } else {
            w->delay -= 0x800000p-23f;
        }
        if (w->flags & 0x0002) {
            if (w->fadeDelay > 0x0p0f) {
                w->fadeDelay -= 0x800000p-23f;
            }
            if (w->fadeDelay <= 0x0p0f && w->width <= 0x0p0f) {
                w->flags |= 0x0004;
            }
        }
    }
    if (w->flags & 0x0004) {
        BtlTask_SetDead(task);
    } else {
        ((__typeof__(*(((void (* __ptr32 __uptr )(EftRibbonPrm *prm, EftRibbon *w, EftRibbonArg *arg))EftRibbon_UpdateTex))) *)(((void (* __ptr32 __uptr )(EftRibbonPrm *prm, EftRibbon *w, EftRibbonArg *arg))EftRibbon_UpdateTex)))(prm, w, arg);
    }
}


void EftRibbon_PostUpdate(EftAcTask *task) {
}


void EftRibbon_Reset(EftAcTask *task) {
    BtlTask_SetDead(task);
}


void EftRibbon_Draw(EftAcTask *task) {
    EftRibbon * __ptr32 __uptr w = task->work;
    EftRibbonArg * __ptr32 __uptr arg = &w->arg;
    EftRibbonPrm * __ptr32 __uptr prm = arg->prm;

    if (BtlScene_IsEffectHidden(arg->chr, arg->type)) {
        return;
    }
    Vu0Cur_Push();
    Vu0Cur_LoadMtx(&((EftAcView * __ptr32 __uptr )gBtlCamView)->world2screen);
    if (w->kind == 0) {
        ((__typeof__(*(((void (* __ptr32 __uptr )(EftRibbon *w, EftRibbonArg *arg, EftRibbonPrm *prm))EftRibbon_DrawStrip))) *)(((void (* __ptr32 __uptr )(EftRibbon *w, EftRibbonArg *arg, EftRibbonPrm *prm))EftRibbon_DrawStrip)))(w, arg, prm);
    } else if (w->kind == 1) {
        EftRibbon_DrawKind1(w, arg, prm);
    } else if (w->kind == 2) {
        EftRibbon_DrawKind2(w, arg, prm);
    }
    Vu0Cur_Pop();
}


void EftRibbonMgr_Init(EftAcTask *task) {
    (*(EftRibbonMgr * __ptr32 __uptr * __ptr32 __uptr )&gEftRibbonMgr) = ({ __auto_type __r2l1 = (sizeof(EftRibbonMgr)); __auto_type __r2l2 = (BtlPool_GetCurrent()); BtlPool_Alloc(__r2l2, __r2l1); });
    memset((*(EftRibbonMgr * __ptr32 __uptr * __ptr32 __uptr )&gEftRibbonMgr), 0, sizeof(EftRibbonMgr));
    (*(EftRibbonMgr * __ptr32 __uptr * __ptr32 __uptr )&gEftRibbonMgr)->nodes = ({ __auto_type __r2l3 = (BtlPool_GetCurrent()); BtlPool_Alloc(__r2l3, 40000); });
    memset((*(EftRibbonMgr * __ptr32 __uptr * __ptr32 __uptr )&gEftRibbonMgr)->nodes, 0, 40000);
    gEftRibbonTasks = BtlTask_CreateChildList(task, 40, sizeof(EftRibbon));
}


void EftRibbonMgr_Term(EftAcTask *task) {
    ({ __auto_type __r2l4 = ((*(EftRibbonMgr * __ptr32 __uptr * __ptr32 __uptr )&gEftRibbonMgr)->nodes); __auto_type __r2l5 = (BtlPool_GetCurrent()); BtlPool_Free(__r2l5, __r2l4); });
    ({ __auto_type __r2l6 = ((*(EftRibbonMgr * __ptr32 __uptr * __ptr32 __uptr )&gEftRibbonMgr)); __auto_type __r2l7 = (BtlPool_GetCurrent()); BtlPool_Free(__r2l7, __r2l6); });
    (*(EftRibbonMgr * __ptr32 __uptr * __ptr32 __uptr )&gEftRibbonMgr) = 0;
}


void EftRibbonMgr_Update(EftAcTask *task) {
}


void EftRibbonMgr_Reset(EftAcTask *task) {
}


void *EftRibbon_Create(EftRibbonArg *arg) {
    EftRibbonArg a = *arg;

    return BtlTaskList_AddTail(gEftRibbonTasks, gEftRibbonClass, &a);
}


s32 EftRibbon_Stop(EftAcTask *task) {
    EftRibbon * __ptr32 __uptr w;

    if (task == 0) {
        return 0;
    }
    w = task->work;
    if (!(w->flags & 0x0001)) {
        return 0;
    }
    w->flags |= 0x0002;
    return 1;
}


s32 EftRibbon_Kill(EftAcTask *task) {
    EftRibbon * __ptr32 __uptr w;

    if (task == 0) {
        return 0;
    }
    w = task->work;
    if (!(w->flags & 0x0001)) {
        return 0;
    }
    w->flags |= 0x0004;
    return 1;
}


s32 EftRibbon_StopAndKill(EftAcTask *task) {
    EftRibbon * __ptr32 __uptr w;

    if (task == 0) {
        return 0;
    }
    w = task->work;
    if (!(w->flags & 0x0001)) {
        return 0;
    }
    w->flags |= 0x0002 | 0x0004;
    return 1;
}




s32 EftRibbon_IsAlive(EftAcTask *task) {
    if (task == 0) {
        return 0;
    }
    if (!((task)->cls[0] == (void * __ptr32 __uptr )EftRibbon_Update)) {
        return 0;
    }
    if (((EftRibbon * __ptr32 __uptr )task->work)->flags & 0x0001) {
        return 1;
    }
    return 0;
}


s32 EftRibbon_SetPos(EftAcTask *task, Vec4 *pos) {
    EftRibbon * __ptr32 __uptr w;

    if (task == 0) {
        return 0;
    }
    if (!((task)->cls[0] == (void * __ptr32 __uptr )EftRibbon_Update)) {
        return 0;
    }
    w = task->work;
    if (!(w->flags & 0x0001)) {
        return 0;
    }
    ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec4_Copy))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec4_Copy)))((Vec4 * __ptr32 __uptr )&w->arg.pos, pos);
    return 1;
}


s32 EftRibbon_SetEnd(EftAcTask *task, Vec4 *pos, s32 place) {
    EftRibbon * __ptr32 __uptr w;

    if (task == 0) {
        return 0;
    }
    if (!((task)->cls[0] == (void * __ptr32 __uptr )EftRibbon_Update)) {
        return 0;
    }
    w = task->work;
    if (!(w->flags & 0x0001)) {
        return 0;
    }
    ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec4_Copy))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec4_Copy)))(&w->end, pos);
    if (place) {
        EftRibbonArg * __ptr32 __uptr arg = &w->arg;
        EftRibbonPrm * __ptr32 __uptr prm = arg->prm;

        if (prm->kind == 0) {
            ((__typeof__(*(((void (* __ptr32 __uptr )(EftRibbonPrm *prm, EftRibbon *w, EftRibbonArg *arg))EftRibbon_PlaceStrip))) *)(((void (* __ptr32 __uptr )(EftRibbonPrm *prm, EftRibbon *w, EftRibbonArg *arg))EftRibbon_PlaceStrip)))(prm, w, arg);
        }
    }
    return 1;
}


s32 EftRibbon_SetSize(EftAcTask *task, f32 size) {
    EftRibbon * __ptr32 __uptr w;

    if (task == 0) {
        return 0;
    }
    if (!((task)->cls[0] == (void * __ptr32 __uptr )EftRibbon_Update)) {
        return 0;
    }
    w = task->work;
    if (!(w->flags & 0x0001)) {
        return 0;
    }
    w->arg.size = size;
    return 1;
}


s32 EftRibbon_SetMaxNodes(EftAcTask *task, s32 count) {
    EftRibbon * __ptr32 __uptr w;

    if (task == 0) {
        return 0;
    }
    if (!((task)->cls[0] == (void * __ptr32 __uptr )EftRibbon_Update)) {
        return 0;
    }
    if (count < 3) {
        return 0;
    }
    w = task->work;
    if (!(w->flags & 0x0001)) {
        return 0;
    }
    w->maxNodes = count;
    return 1;
}


s32 EftRibbon_SetDelay(EftAcTask *task, f32 frames) {
    EftRibbon * __ptr32 __uptr w;

    if (task == 0) {
        return 0;
    }
    if (!((task)->cls[0] == (void * __ptr32 __uptr )EftRibbon_Update)) {
        return 0;
    }
    w = task->work;
    if (!(w->flags & 0x0001)) {
        return 0;
    }
    w->delay = frames;
    return 1;
}


s32 EftRibbon_SetFadeDelay(EftAcTask *task, f32 frames) {
    EftRibbon * __ptr32 __uptr w;

    if (task == 0) {
        return 0;
    }
    if (!((task)->cls[0] == (void * __ptr32 __uptr )EftRibbon_Update)) {
        return 0;
    }
    w = task->work;
    if (!(w->flags & 0x0001)) {
        return 0;
    }
    w->fadeDelay = frames;
    return 1;
}


s32 EftRibbon_SetFadeTime(EftAcTask *task, f32 frames) {
    EftRibbon * __ptr32 __uptr w;

    if (task == 0) {
        return 0;
    }
    if (!((task)->cls[0] == (void * __ptr32 __uptr )EftRibbon_Update)) {
        return 0;
    }
    w = task->work;
    if (!(w->flags & 0x0001)) {
        return 0;
    }
    w->fadeTime = frames;
    if (frames > 0x0p0f) {
        w->fadeOutTime = frames;
        if (frames <= 0x0p0f) {
            w->flags |= 0x0100;
        } else {
            w->fadeOutFrame = frames;
        }
    }
    return 1;
}


s32 EftRibbon_SetTexFrame(EftAcTask *task, s32 slot, void *uv, s32 a, s32 b) {
    EftRibbon * __ptr32 __uptr w;

    if (task == 0) {
        return 0;
    }
    if (!((task)->cls[0] == (void * __ptr32 __uptr )EftRibbon_Update)) {
        return 0;
    }
    w = task->work;
    if (!(w->flags & 0x0001)) {
        return 0;
    }
    ((__typeof__(*(((void (* __ptr32 __uptr )(EftRibbon *w, s32 slot, void *uv, s32 a, s32 b))EftRibbon_SetTexPair))) *)(((void (* __ptr32 __uptr )(EftRibbon *w, s32 slot, void *uv, s32 a, s32 b))EftRibbon_SetTexPair)))(w, slot, uv, a, b);
    return 1;
}


s32 EftRibbon_SetUnkD8(EftAcTask *task, s32 value) {
    EftRibbon * __ptr32 __uptr w;

    if (task == 0) {
        return 0;
    }
    if (!((task)->cls[0] == (void * __ptr32 __uptr )EftRibbon_Update)) {
        return 0;
    }
    w = task->work;
    if (!(w->flags & 0x0001)) {
        return 0;
    }
    w->unkD8 = value;
    return 1;
}


s32 EftRibbon_SetType(EftAcTask *task, s32 type) {
    EftRibbon * __ptr32 __uptr w;

    if (task == 0) {
        return 0;
    }
    if (!((task)->cls[0] == (void * __ptr32 __uptr )EftRibbon_Update)) {
        return 0;
    }
    w = task->work;
    if (!(w->flags & 0x0001)) {
        return 0;
    }
    w->arg.type = type;
    return 1;
}




void EftZapMgr_Init(EftAcTask *task) {
    gEftZapMgr = ({ __auto_type __r2l8 = (sizeof(EftZapPool)); __auto_type __r2l9 = (BtlPool_GetCurrent()); BtlPool_Alloc(__r2l9, __r2l8); });
    memset(gEftZapMgr, 0, sizeof(EftZapPool));
    gEftZapMgr->tasks = BtlTask_CreateChildList(task, 5, sizeof(EftZapWork));
    Mtx_StoreIdentity(&gEftZapMgr->identity);
}


void EftZapMgr_Update(EftAcTask *task) {
}


void EftZapMgr_Draw(EftAcTask *task) {
}


void EftZapMgr_Reset(EftAcTask *task) {
}


void EftZapMgr_Term(EftAcTask *task) {
    ({ __auto_type __r2l10 = (gEftZapMgr); __auto_type __r2l11 = (BtlPool_GetCurrent()); BtlPool_Free(__r2l11, __r2l10); });
    gEftZapMgr = 0;
}

void EftZap_InitKeys(EftAcTask *task);
void EftZap_StepKeys(EftAcTask *task);
void EftZap_DrawQuad(EftAcVec *pos, EftAcVec color, f32 u0, f32 v0, f32 u1, f32 v1, f32 u2, f32 v2, f32 u3, f32 v3,
                     s32 layer, s32 texIdx, s32 front, EftAcTex *tex);
void EftZap_SpawnLine(EftZapWork *w);
void EftZap_UpdateLines(EftZapWork *w);


void EftZap_Init(EftAcTask *task, EftZapInit *arg) {
    EftZapWork * __ptr32 __uptr w = task->work;

    memset(w, 0, sizeof(EftZapWork));
    w->arg = *arg;
    if (w->arg.def->flags & 0x10) {
        EftZap_InitKeys(task);
        w->flags |= 0x04000;
    } else {
        EftZap_LoadKey(w, 2);
    }
    if (w->arg.life > 0x0p0f) {
        w->life = w->arg.life * 0xf00000p-19f;
    } else {
        w->flags |= 0x40000;
    }
    w->flags |= 0x00001;
    EftZap_SetTexPair(w, w->arg.tex, w->arg.unk38, w->arg.unk38);
}


void EftZap_Update(EftAcTask *task) {
    f32 one = 0x800000p-23f;
    EftZapWork * __ptr32 __uptr w = task->work;
    EftZapInit * __ptr32 __uptr arg = &w->arg;
    EftZapDef * __ptr32 __uptr def = arg->def;
    s32 i;

    if (!BtlScene_IsEffectStopped(arg->objId, w->arg.type)) {
        if (w->unk160 > 0x0p0f) {
            w->unk160 -= one;
        }
        if ((w->flags & 0x00010) && !(w->flags & 0x00004)) {
            f32 t = w->fadeFrame / w->fadeTime;


            if (t < 0x0p0f) {
                t = 0x0p0f;
            } else if (t > 0x800000p-23f) {
                t = 0x800000p-23f;
            }
            w->fadeFrame -= 0x800000p-23f;
            if (w->fadeFrame < 0x0p0f) {
                w->flags &= ~0x00001;
                w->flags |= 0x00002;
            }
        }
        {
            EftAcVec ofs = { 0x0p0f, 0x0p0f, 0x0p0f, 0x0p0f };

            ofs.w = 0x800000p-23f;
            ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src, f32 s))Vec3_Scale))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src, f32 s))Vec3_Scale)))(((Vec4 * __ptr32 __uptr )(&ofs)), ((Vec4 * __ptr32 __uptr )(&arg->dir)), def->offset);
            ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *a, Vec4 *b))Vec3_Add))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *a, Vec4 *b))Vec3_Add)))(((Vec4 * __ptr32 __uptr )(&w->origin)), ((Vec4 * __ptr32 __uptr )(&arg->pos)), ((Vec4 * __ptr32 __uptr )(&ofs)));
        }
        if (w->flags & 0x04000) {
            EftZap_StepKeys(task);
        }
        if (!(w->flags & 0x00008)) {
            if ((s32)w->frame % arg->def->interval == 0) {
                for (i = 0; i < arg->def->count; i++) {
                    EftZap_SpawnLine(w);
                }
            }
        }
        EftZap_UpdateLines(w);
        if (!(w->flags & 0x40000)) {
            w->life -= 0x800000p-23f;
            if (w->life < 0x0p0f) {
                if (w->fadeFrame > 0x0p0f) {
                    w->flags |= 0x00010;
                } else {
                    if (def->flags & 0x100) {
                        w->flags |= 0x00020;
                    }
                    w->flags |= 0x00008;
                }
            }
        }
        if (w->flags & 0x00004) {
            w->holdTime -= 0x800000p-23f;
            if (w->holdTime < 0x0p0f) {
                w->flags &= ~0x00004;
                if (!(w->flags & 0x00010)) {
                    w->flags |= 0x00008;
                }
            }
        }
        if (w->head == 0) {
            if (w->flags & 0x00008) {
                w->flags &= ~0x00001;
                w->flags |= 0x00002;
            }
        }
        if ((w->flags & 0x00040) || (w->flags & 0x00002)) {
            BtlTask_SetDead(task);
        }
        w->frame += 0x800000p-23f;
    }
    if (w->flags & 0x04000) {
        EftZap_InitKeys(task);
        if (w->frame >= w->keyTime) {
            EftZap_LoadKey(w, 2);
            w->flags &= ~0x04000;
        }
    }
    if (!(w->flags & 0x00040)) {
        if (!(w->flags & 0x00002)) {
            EftZap_LoadTex(w);
        }
    }
}


void EftZap_PostUpdate(EftAcTask *task) {
}
# 1576 "/src/port/build/gen/src/src/battle/eft_ab_c.c"
void EftZap_Draw(EftAcTask *task) {
    EftZapWork * __ptr32 __uptr w = task->work;
    EftZapDef * __ptr32 __uptr def = w->arg.def;

    Vu0Cur_Push();
    Vu0Cur_LoadMtx(&((EftAcView * __ptr32 __uptr )gBtlCamView)->world2screen);
    {
    void (* __ptr32 __uptr set)(EftAcVert *vtx, Vec4 *pos, Vec4 *uv, Vec4 *col) = ((void (* __ptr32 __uptr )(EftAcVert *vtx, Vec4 *pos, Vec4 *uv, Vec4 *col))ClipVtx_Set);
    EftAcScr scr[4];
    EftAcVec seg;
    EftAcVec view;
    EftAcVec side;
    EftAcVec prevSide;
    EftAcVec pos[4];
    EftAcVec prevA;
    EftAcVec prevB;
    EftAcVec p0;
    EftAcVec p1 = { 0x0p0f, 0x0p0f, 0x0p0f, 0x0p0f };
    EftAcVec cam = { 0x0p0f, 0x0p0f, 0x0p0f, 0x0p0f };
    EftAcVec half = { 0x0p0f, 0x0p0f, 0x0p0f, 0x0p0f };
    EftAcVec uv[4] = { { 0x800000p-23f, 0x0p0f, 0x800000p-23f, 0x0p0f }, { 0x800000p-23f, 0x800000p-23f, 0x800000p-23f, 0x0p0f }, { 0x0p0f, 0x0p0f, 0x800000p-23f, 0x0p0f }, { 0x0p0f, 0x800000p-23f, 0x800000p-23f, 0x0p0f } };
    EftAcVert verts[9] = { { { 0x0p0f } } };
    f32 u[2] = { 0x800000p-23f, 0x0p0f };
    EftZapStrand * __ptr32 __uptr line;
    EftZapPt * __ptr32 __uptr pt;
    s32 idx;
    s32 first;
    s32 i;
    f32 width;
    f32 du;

    ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec4_Copy))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec4_Copy)))(((Vec4 * __ptr32 __uptr )(&cam)), &((EftAcView * __ptr32 __uptr )gBtlCamView)->eye);
    for (line = w->head; line != 0; line = line->next) {
        if (line->flags & 0x80) {
            width = line->width * 0x800000p-24f * w->arg.size;
            pt = line->head;
            if (def->flags & 0x40) {
                for (; pt != 0; pt = pt->next) {
                    Mtx_MulVec4(((Vec4 * __ptr32 __uptr )(&p0)), &line->mtx, ((Vec4 * __ptr32 __uptr )(&pt->pos)));
                    if (def->flags & 0x80) {
                        EftPrim_DrawQuadDepth(((Vec4 * __ptr32 __uptr )(&p0)), ((Vec4 * __ptr32 __uptr )(&line->color)), def->blend, (w->flags >> 17) & 1, (*(u64 * __ptr32 __uptr )((u8 * __ptr32 __uptr )(w->arg.tex) + ((w->texIdx) << 4))), width, width, 0x0p0f, 0x0p0f,
                                              0x800000p-23f, 0x800000p-23f, 0x0p0f);
                    } else {
                        EftGfx_DrawSprite(((Vec4 * __ptr32 __uptr )(&p0)), ((Vec4 * __ptr32 __uptr )(&line->color)), width * 0x800000p-19f, width * 0x800000p-19f, 0x0p0f, 0x0p0f, 0x800000p-23f, 0x800000p-23f,
                                          0x0p0f, def->blend, (w->flags >> 17) & 1, (*(u64 * __ptr32 __uptr )((u8 * __ptr32 __uptr )(w->arg.tex) + ((w->texIdx) << 4))));
                    }
                }
            } else {
                first = 1;
                du = 0x0p0f;
                u[1] = du;
                u[0] = du;
                idx = 0;
                du = -0x800000p-23f / (f32)line->numPts;
                u[1] = du + u[1];
                for (; pt != 0; pt = pt->next) {
                    if (pt->next != 0) {
                        Mtx_MulVec4(((Vec4 * __ptr32 __uptr )(&p0)), &line->mtx, ((Vec4 * __ptr32 __uptr )(&pt->pos)));
                        Mtx_MulVec4(((Vec4 * __ptr32 __uptr )(&p1)), &line->mtx, ((Vec4 * __ptr32 __uptr )(&pt->next->pos)));
                        ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *a, Vec4 *b))Vec4_Sub))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *a, Vec4 *b))Vec4_Sub)))(((Vec4 * __ptr32 __uptr )(&seg)), ((Vec4 * __ptr32 __uptr )(&p1)), ((Vec4 * __ptr32 __uptr )(&p0)));
                        switch (def->facing) {
                        case 0:
                            ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *a, Vec4 *b))Vec4_Sub))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *a, Vec4 *b))Vec4_Sub)))(((Vec4 * __ptr32 __uptr )(&view)), ((Vec4 * __ptr32 __uptr )(&p0)), ((Vec4 * __ptr32 __uptr )(&cam)));
                            break;
                        case 1:
                            ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *a, Vec4 *b))Vec3_Sub))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *a, Vec4 *b))Vec3_Sub)))(((Vec4 * __ptr32 __uptr )(&view)), ((Vec4 * __ptr32 __uptr )(&p0)), ((Vec4 * __ptr32 __uptr )(&w->origin)));
                            break;
                        }
                        ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *a, Vec4 *b))Vec3_Cross))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *a, Vec4 *b))Vec3_Cross)))(((Vec4 * __ptr32 __uptr )(&side)), ((Vec4 * __ptr32 __uptr )(&view)), ((Vec4 * __ptr32 __uptr )(&seg)));
                        ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec3_Normalize))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec3_Normalize)))(((Vec4 * __ptr32 __uptr )(&side)), ((Vec4 * __ptr32 __uptr )(&side)));
                        ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src, f32 s))Vec3_Scale))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src, f32 s))Vec3_Scale)))(((Vec4 * __ptr32 __uptr )(&half)), ((Vec4 * __ptr32 __uptr )(&side)), width);
                        if (first) {
                            ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *a, Vec4 *b))Vec3_Add))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *a, Vec4 *b))Vec3_Add)))(((Vec4 * __ptr32 __uptr )(&pos[0])), ((Vec4 * __ptr32 __uptr )(&p0)), ((Vec4 * __ptr32 __uptr )(&half)));
                            ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *a, Vec4 *b))Vec3_Sub))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *a, Vec4 *b))Vec3_Sub)))(((Vec4 * __ptr32 __uptr )(&pos[1])), ((Vec4 * __ptr32 __uptr )(&p0)), ((Vec4 * __ptr32 __uptr )(&half)));
                            first = 0;
                            pos[1].w = 0x800000p-23f;
                            pos[0].w = 0x800000p-23f;
                        } else {
                            if (Vec3_Dot(((Vec4 * __ptr32 __uptr )(&side)), ((Vec4 * __ptr32 __uptr )(&prevSide))) < 0x0p0f) {
                                ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src, f32 s))Vec3_Scale))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src, f32 s))Vec3_Scale)))(((Vec4 * __ptr32 __uptr )(&side)), ((Vec4 * __ptr32 __uptr )(&side)), (-0x800000p-23f));
                                ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src, f32 s))Vec3_Scale))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src, f32 s))Vec3_Scale)))(((Vec4 * __ptr32 __uptr )(&half)), ((Vec4 * __ptr32 __uptr )(&half)), (-0x800000p-23f));
                            }
                            ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec4_Copy))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec4_Copy)))(((Vec4 * __ptr32 __uptr )(&pos[0])), ((Vec4 * __ptr32 __uptr )(&prevA)));
                            ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec4_Copy))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec4_Copy)))(((Vec4 * __ptr32 __uptr )(&pos[1])), ((Vec4 * __ptr32 __uptr )(&prevB)));
                        }
                        ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *a, Vec4 *b))Vec3_Add))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *a, Vec4 *b))Vec3_Add)))(((Vec4 * __ptr32 __uptr )(&pos[2])), ((Vec4 * __ptr32 __uptr )(&p1)), ((Vec4 * __ptr32 __uptr )(&half)));
                        ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *a, Vec4 *b))Vec3_Sub))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *a, Vec4 *b))Vec3_Sub)))(((Vec4 * __ptr32 __uptr )(&pos[3])), ((Vec4 * __ptr32 __uptr )(&p1)), ((Vec4 * __ptr32 __uptr )(&half)));
                        pos[3].w = 0x800000p-23f;
                        pos[2].w = 0x800000p-23f;
                        ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec4_Copy))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec4_Copy)))(((Vec4 * __ptr32 __uptr )(&prevA)), ((Vec4 * __ptr32 __uptr )(&pos[2])));
                        ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec4_Copy))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec4_Copy)))(((Vec4 * __ptr32 __uptr )(&prevB)), ((Vec4 * __ptr32 __uptr )(&pos[3])));
                        ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec4_Copy))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec4_Copy)))(((Vec4 * __ptr32 __uptr )(&prevSide)), ((Vec4 * __ptr32 __uptr )(&side)));
                        uv[0].x = u[0];
                        uv[1].x = u[0];
                        uv[2].x = u[1];
                        uv[3].x = u[1];
                        if (def->flags & 0x80) {
                            Vu0Cur_ProjectPoints(scr, ((Vec4 * __ptr32 __uptr )(pos)), 4);
                            for (i = 0; i < 2; i++) {
                                ((__typeof__(*(set)) *)(set))(&verts[0], ((Vec4 * __ptr32 __uptr )(&pos[i])), ((Vec4 * __ptr32 __uptr )(&uv[i])), ((Vec4 * __ptr32 __uptr )(&line->color)));
                                ((__typeof__(*(set)) *)(set))(&verts[1], ((Vec4 * __ptr32 __uptr )(&pos[i + 1])), ((Vec4 * __ptr32 __uptr )(&uv[i + 1])), ((Vec4 * __ptr32 __uptr )(&line->color)));
                                ((__typeof__(*(set)) *)(set))(&verts[2], ((Vec4 * __ptr32 __uptr )(&pos[i + 2])), ((Vec4 * __ptr32 __uptr )(&uv[i + 2])), ((Vec4 * __ptr32 __uptr )(&line->color)));
                                ((__typeof__(*(((void (* __ptr32 __uptr )(EftAcVert *verts, s32 arg1, s32 arg2, s32 arg3, s32 front, s32 flip, u64 tex, f32 zScale))EftGfx_DrawPolyScaledZ))) *)(((void (* __ptr32 __uptr )(EftAcVert *verts, s32 arg1, s32 arg2, s32 arg3, s32 front, s32 flip, u64 tex, f32 zScale))EftGfx_DrawPolyScaledZ)))(verts, def->blend, 0, 0, (w->flags >> 17) & 1, 0,
                                                       (*(u64 * __ptr32 __uptr )((u8 * __ptr32 __uptr )(w->arg.tex) + ((w->texIdx) << 4))), 0x800000p-22f);
                            }
                        } else {
                            EftZap_DrawQuad(pos, line->color, uv[0].x, uv[0].y, uv[1].x, uv[1].y, uv[2].x, uv[2].y,
                                            uv[3].x, uv[3].y, def->blend, w->texIdx, (w->flags >> 17) & 1, w->arg.tex);
                        }
                    }
                    u[0] += du;
                    u[1] += du;
                    if (!(idx < line->numPts - 2)) {
                        u[1] = 0x0p0f;
                    }
                    idx++;
                }
            }
        }
    }
    }
    Vu0Cur_Pop();
}


void EftZap_Reset(EftAcTask *task) {
    BtlTask_SetDead(task);
}
# 1734 "/src/port/build/gen/src/src/battle/eft_ab_c.c"
void EftZap_Term(EftAcTask *task) {
    EftZapWork * __ptr32 __uptr w = task->work;
    EftZapStrand * __ptr32 __uptr line;
    EftZapPt * __ptr32 __uptr pt;

    for (line = w->head; line != 0; line = line->next) {
        for (pt = line->head; pt != 0; pt = pt->next) {
            pt->flags = 0;
            if ((line)->head != 0) { EftZapPt * __ptr32 __uptr prev_ = (pt)->prev; if (prev_ == 0) { EftZapPt * __ptr32 __uptr next_ = (pt)->next; if (next_ == 0) { (line)->head = 0; (line)->tail = 0; } else { (line)->head = next_; next_->prev = 0; } } else { EftZapPt * __ptr32 __uptr next_ = (pt)->next; if (next_ == 0) { (line)->tail = prev_; prev_->next = 0; } else { next_->prev = prev_; (pt)->prev->next = (pt)->next; } } };
        }
        line->flags = 0;
        if ((w)->head != 0) { EftZapStrand * __ptr32 __uptr prev_ = (line)->prev; if (prev_ == 0) { EftZapStrand * __ptr32 __uptr next_ = (line)->next; if (next_ == 0) { (w)->head = 0; (w)->tail = 0; } else { (w)->head = next_; next_->prev = 0; } } else { EftZapStrand * __ptr32 __uptr next_ = (line)->next; if (next_ == 0) { (w)->tail = prev_; prev_->next = 0; } else { next_->prev = prev_; (line)->prev->next = (line)->next; } } };
    }
    w->flags = 0;
}


void EftZap_InitKeys(EftAcTask *task) {
    EftZapWork * __ptr32 __uptr w = task->work;
    EftZapKeyTbl * __ptr32 __uptr k = w->arg.keys;
    EftZapDef * __ptr32 __uptr def = w->arg.def;
    s32 n = 0;

    if (w->frame <= 0x0p0f) {
        n = 1;
        w->keyTime = def->keyTime * 0xf00000p-19f;
        w->keySplit = w->keyTime * def->keySplit;
    }
    if (w->keySplit <= w->frame) {
        if (!(w->flags & 0x08000)) {
            w->flags |= 0x08000;
            n = 2;
        }
    }
    if (n != 0) {
        ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *a, Vec4 *b))Vec4_Sub))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *a, Vec4 *b))Vec4_Sub)))(((Vec4 * __ptr32 __uptr )(&w->dA)), ((Vec4 * __ptr32 __uptr )(&k->a[n])), ((Vec4 * __ptr32 __uptr )(&k->a[n - 1])));
        ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *a, Vec4 *b))Vec4_Sub))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *a, Vec4 *b))Vec4_Sub)))(((Vec4 * __ptr32 __uptr )(&w->dB)), ((Vec4 * __ptr32 __uptr )(&k->b[n])), ((Vec4 * __ptr32 __uptr )(&k->b[n - 1])));
        ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *a, Vec4 *b))Vec4_Sub))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *a, Vec4 *b))Vec4_Sub)))(((Vec4 * __ptr32 __uptr )(&w->dC)), ((Vec4 * __ptr32 __uptr )(&k->c[n])), ((Vec4 * __ptr32 __uptr )(&k->c[n - 1])));
        ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *a, Vec4 *b))Vec4_Sub))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *a, Vec4 *b))Vec4_Sub)))(((Vec4 * __ptr32 __uptr )(&w->dD)), ((Vec4 * __ptr32 __uptr )(&k->d[n])), ((Vec4 * __ptr32 __uptr )(&k->d[n - 1])));
        w->tintR.delta[0] = k->e[n][0] - k->e[n - 1][0];
        w->tintR.delta[1] = k->e[n][1] - k->e[n - 1][1];
        w->tintG.delta[0] = k->f[n][0] - k->f[n - 1][0];
        w->tintG.delta[1] = k->f[n][1] - k->f[n - 1][1];
        w->tintB.delta[0] = k->g[n][0] - k->g[n - 1][0];
        w->tintB.delta[1] = k->g[n][1] - k->g[n - 1][1];
        w->tintTime.delta = k->h[n] - k->h[n - 1];
        w->colorStart.delta = k->i[n] - k->i[n - 1];
        w->colorEnd.delta = k->j[n] - k->j[n - 1];
    }
}


void EftZap_StepKeys(EftAcTask *task) {
    EftZapWork * __ptr32 __uptr w = task->work;
    EftZapKeyTbl * __ptr32 __uptr k = w->arg.keys;
    s32 n = 0;
    f32 t = 0x0p0f;
    EftAcVec v = { 0x0p0f, 0x0p0f, 0x0p0f, 0x0p0f };

    if (!(w->flags & 0x08000)) {
        if (w->keySplit > 0x0p0f) {
            t = w->frame / w->keySplit;
        }
    } else {
        n = 1;
        t = (w->frame - w->keySplit) / (w->keyTime - w->keySplit);
    }
    Vec4_Scale(((Vec4 * __ptr32 __uptr )(&v)), ((Vec4 * __ptr32 __uptr )(&w->dA)), t);
    Vec4_Add(((Vec4 * __ptr32 __uptr )(&w->curA)), ((Vec4 * __ptr32 __uptr )(&k->a[n])), ((Vec4 * __ptr32 __uptr )(&v)));
    Vec4_Scale(((Vec4 * __ptr32 __uptr )(&v)), ((Vec4 * __ptr32 __uptr )(&w->dC)), t);
    Vec4_Add(((Vec4 * __ptr32 __uptr )(&w->curC)), ((Vec4 * __ptr32 __uptr )(&k->c[n])), ((Vec4 * __ptr32 __uptr )(&v)));
    Vec4_Scale(((Vec4 * __ptr32 __uptr )(&v)), ((Vec4 * __ptr32 __uptr )(&w->dB)), t);
    Vec4_Add(((Vec4 * __ptr32 __uptr )(&w->curB)), ((Vec4 * __ptr32 __uptr )(&k->b[n])), ((Vec4 * __ptr32 __uptr )(&v)));
    Vec4_Scale(((Vec4 * __ptr32 __uptr )(&v)), ((Vec4 * __ptr32 __uptr )(&w->dD)), t);
    Vec4_Add(((Vec4 * __ptr32 __uptr )(&w->curD)), ((Vec4 * __ptr32 __uptr )(&k->d[n])), ((Vec4 * __ptr32 __uptr )(&v)));
    w->tintR.cur[0] = k->e[n][0] + w->tintR.delta[0] * t;
    w->tintR.cur[1] = k->e[n][1] + w->tintR.delta[1] * t;
    w->tintG.cur[0] = k->f[n][0] + w->tintG.delta[0] * t;
    w->tintG.cur[1] = k->f[n][1] + w->tintG.delta[1] * t;
    w->tintB.cur[0] = k->g[n][0] + w->tintB.delta[0] * t;
    w->tintB.cur[1] = k->g[n][1] + w->tintB.delta[1] * t;
    w->tintTime.cur = k->h[n] + w->tintTime.delta * t;
    w->colorStart.cur = k->i[n] + w->colorStart.delta * t;
    w->colorEnd.cur = k->j[n] + w->colorEnd.delta * t;
}

s32 EftZap_InitLine(EftZapStrand *line, EftZapWork *w);
# 1831 "/src/port/build/gen/src/src/battle/eft_ab_c.c"
void EftZap_SpawnLine(EftZapWork *w) {
    EftZapStrand * __ptr32 __uptr line;
    u8 i;

    if (gEftZapMgr->nextLine >= 20) {
        gEftZapMgr->nextLine = 0;
    }
    i = gEftZapMgr->nextLine;
    do {
        line = &gEftZapMgr->line[i];
        i++;
        if (i >= 20) {
            i = 0;
        }
        if (line->flags == 0) {
            if (EftZap_InitLine(line, w)) {
                line->flags |= 1;
                if (w->head == 0) {
                    w->head = line;
                    w->tail = line;
                } else {
                    line->prev = w->tail;
                    w->tail->next = line;
                    w->tail = line;
                }
                gEftZapMgr->nextLine = i;
            }
            return;
        }
    } while (i != gEftZapMgr->nextLine);
}
# 1876 "/src/port/build/gen/src/src/battle/eft_ab_c.c"
s32 EftZap_InitLine(EftZapStrand *line, EftZapWork *w) {
    EftZapDef * __ptr32 __uptr def = w->arg.def;
    f32 fps = 0xf00000p-19f;
    f32 key[3] = { 0x0p0f, 0x0p0f, 0x0p0f };
    s32 i;

    line->life = Rand_FloatRange(def->lifeMin, def->lifeMin + def->lifeRange) * fps;
    line->age = 0x0p0f;
    if (line->life <= line->age) {
        return 0;
    }
    line->head = 0;
    line->tail = 0;
    line->next = 0;
    line->prev = 0;
    line->numPts = Rand_IntRange(def->ptsMin, def->ptsMin + def->ptsRange);
    if (line->numPts <= 0) {
        return 0;
    }
    line->fadeInTime = line->life * def->fadeIn;
    line->fadeLeft = line->fadeOutTime = line->life * (0x800000p-23f - def->fadeOut);
    line->colorStart = w->colorStart.cur;
    line->colorEnd = w->colorEnd.cur;
    line->colorFrame = 0x0p0f;
    line->colorTime = line->life * (line->colorEnd - line->colorStart);
    line->delay = Rand_FloatRange(def->delayMin, def->delayMin + def->delayRange) * fps;
    Mtx_Copy(&line->mtx, &gEftZapMgr->identity);
    if ((def->modeRise) == 0 || ((def->modeRise) == 2 && !(Port_Rand() & 1))) { line->flags |= (0x200); };
    key[0] = Rand_FloatRange(def->riseKey[0], def->riseKey[0] + def->riseKeyRange[0]);
    key[1] = Rand_FloatRange(def->riseKey[1], def->riseKey[1] + def->riseKeyRange[1]);
    key[2] = Rand_FloatRange(def->riseKey[2], def->riseKey[2] + def->riseKeyRange[2]);
    if (def->flags & 1) {
        key[1] = (key[0] + key[2]) * 0x800000p-24f;
    }
    line->riseStep[0] = (key[1] - key[0]) / (line->life * def->split);
    line->riseStep[1] = (key[2] - key[1]) / (line->life * (0x800000p-23f - def->split));
    line->rise = key[0];
    if ((def->modeRadius) == 0 || ((def->modeRadius) == 2 && !(Port_Rand() & 1))) { line->flags |= (0x800); };
    key[0] = Rand_FloatRange(def->radiusKey[0], def->radiusKey[0] + def->radiusKeyRange[0]);
    key[1] = Rand_FloatRange(def->radiusKey[1], def->radiusKey[1] + def->radiusKeyRange[1]);
    key[2] = Rand_FloatRange(def->radiusKey[2], def->radiusKey[2] + def->radiusKeyRange[2]);
    if (def->flags & 4) {
        key[1] = (key[0] + key[2]) * 0x800000p-24f;
    }
    line->radiusStep[0] = (key[1] - key[0]) / (line->life * def->split);
    line->radiusStep[1] = (key[2] - key[1]) / (line->life * (0x800000p-23f - def->split));
    line->radius = key[0];
    if ((def->modeSpin) == 0 || ((def->modeSpin) == 2 && !(Port_Rand() & 1))) { line->flags |= (0x1000); };
    if (def->modeReverse == 1 || (def->modeReverse == 2 && !(Port_Rand() & 1))) {
        line->flags |= 0x2000;
    }
    line->angle = EftMath_WrapAngle(Rand_FloatRange(def->angle, def->angle + def->angleRange) * 0xc90fdap-21f);
    key[0] = Rand_FloatRange(def->spinKey[0], def->spinKey[0] + def->spinKeyRange[0]) * 0xc90fdap-22f;
    key[1] = Rand_FloatRange(def->spinKey[1], def->spinKey[1] + def->spinKeyRange[1]) * 0xc90fdap-22f;
    key[2] = Rand_FloatRange(def->spinKey[2], def->spinKey[2] + def->spinKeyRange[2]) * 0xc90fdap-22f;
    if (def->flags & 8) {
        key[1] = (key[0] + key[2]) * 0x800000p-24f;
    }
    line->spinStep[0] = EftMath_WrapAngle((key[1] - key[0]) / (line->life * def->split));
    line->spinStep[1] = EftMath_WrapAngle((key[2] - key[1]) / (line->life * (0x800000p-23f - def->split)));
    line->spin = EftMath_WrapAngle(key[0]);
    if ((def->modeWidth) == 0 || ((def->modeWidth) == 2 && !(Port_Rand() & 1))) { line->flags |= (0x400); };
    key[0] = Rand_FloatRange(def->widthKey[0], def->widthKey[0] + def->widthKeyRange[0]);
    key[1] = Rand_FloatRange(def->widthKey[1], def->widthKey[1] + def->widthKeyRange[1]);
    key[2] = Rand_FloatRange(def->widthKey[2], def->widthKey[2] + def->widthKeyRange[2]);
    if (def->flags & 2) {
        key[1] = (key[0] + key[2]) * 0x800000p-24f;
    }
    {
        f32 life = line->life;

        line->widthStep[0] = (key[1] - key[0]) / (life * def->split);
        line->widthStep[1] = (key[2] - key[1]) / (life * (0x800000p-23f - def->split));
        line->width = key[0];
    }
    {
        EftAcVec colEnd = { 0x0p0f, 0x0p0f, 0x0p0f, 0x0p0f };

        if ((def->modeColor) == 0 || ((def->modeColor) == 2 && !(Port_Rand() & 1))) { line->flags |= (0x100); };
        line->color0.x = Rand_FloatRange(w->curA.x, w->curA.x + w->curB.x);
        line->color0.y = Rand_FloatRange(w->curA.y, w->curA.y + w->curB.y);
        line->color0.z = Rand_FloatRange(w->curA.z, w->curA.z + w->curB.z);
        line->color0.w = Rand_FloatRange(w->curA.w, w->curA.w + w->curB.w);
        colEnd.x = Rand_FloatRange(w->curC.x, w->curC.x + w->curD.x);
        colEnd.y = Rand_FloatRange(w->curC.y, w->curC.y + w->curD.y);
        colEnd.z = Rand_FloatRange(w->curC.z, w->curC.z + w->curD.z);
        colEnd.w = 0x0p0f;
        Vec4_Clamp(((Vec4 * __ptr32 __uptr )(&line->color0)), ((Vec4 * __ptr32 __uptr )(&line->color0)), 0x0p0f, 0xff0000p-16f);
        Vec4_Clamp(((Vec4 * __ptr32 __uptr )(&colEnd)), ((Vec4 * __ptr32 __uptr )(&colEnd)), 0x0p0f, 0xff0000p-16f);
        ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec4_Copy))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec4_Copy)))(((Vec4 * __ptr32 __uptr )(&line->color)), ((Vec4 * __ptr32 __uptr )(&line->color0)));
        line->color.w = 0x0p0f;
        ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *a, Vec4 *b))Vec3_Sub))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *a, Vec4 *b))Vec3_Sub)))(((Vec4 * __ptr32 __uptr )(&line->colorStep)), ((Vec4 * __ptr32 __uptr )(&colEnd)), ((Vec4 * __ptr32 __uptr )(&line->color)));
    }
    if (def->flags & 0x20) {
        line->tintTime = w->tintTime.cur * 0xf00000p-19f;
        line->tintFrame = 0x0p0f;
        if (line->tintTime <= 0x0p0f) {
            return 0;
        }
        line->tintStep[0] = w->tintR.cur[1] - w->tintR.cur[0];
        line->tintStep[1] = w->tintG.cur[1] - w->tintG.cur[0];
        line->tintStep[2] = w->tintB.cur[1] - w->tintB.cur[0];
        line->tint[0] = w->tintR.cur[0];
        line->tint[1] = w->tintG.cur[0];
        line->tint[2] = w->tintB.cur[0];
    }
    switch (def->facing) {
    case 0:
        line->axis.x = Port_cosf(line->angle) * line->radius * w->arg.size;
        line->axis.y = Port_sinf(line->angle) * line->radius * w->arg.size;
        line->axis.z = 0x0p0f;
        line->axis.w = 0x800000p-23f;
        break;
    case 1:
        line->tilt = EftMath_WrapAngle(Rand_FloatRange(def->tiltMin, def->tiltMax) * 0xc90fdap-22f);
        line->axis.x = Port_cosf(line->angle) * (line->radius * Port_cosf(line->tilt)) * w->arg.size;
        line->axis.y = Port_sinf(line->angle) * (line->radius * Port_cosf(line->tilt)) * w->arg.size;
        line->axis.z = Port_sinf(line->tilt) * line->radius * w->arg.size;
        line->axis.w = 0x800000p-23f;
        break;
    }
    ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec3_Normalize))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec3_Normalize)))(((Vec4 * __ptr32 __uptr )(&line->axisN)), ((Vec4 * __ptr32 __uptr )(&line->axis)));
    for (i = 0; i < line->numPts; i++) {
        if (!EftZap_AddNode(line)) {
            EftZapPt * __ptr32 __uptr pt;

            for (pt = line->head; pt != 0; pt = pt->next) {
                pt->flags = 0;
                if ((line)->head != 0) { EftZapPt * __ptr32 __uptr prev_ = (pt)->prev; if (prev_ == 0) { EftZapPt * __ptr32 __uptr next_ = (pt)->next; if (next_ == 0) { (line)->head = 0; (line)->tail = 0; } else { (line)->head = next_; next_->prev = 0; } } else { EftZapPt * __ptr32 __uptr next_ = (pt)->next; if (next_ == 0) { (line)->tail = prev_; prev_->next = 0; } else { next_->prev = prev_; (pt)->prev->next = (pt)->next; } } };
            }
            return 0;
        }
    }
    return 1;
}
# 2023 "/src/port/build/gen/src/src/battle/eft_ab_c.c"
void EftZap_UpdateLines(EftZapWork *w) {
    EftZapInit * __ptr32 __uptr arg = &w->arg;
    EftZapDef * __ptr32 __uptr def = arg->def;
    f32 t = 0x0p0f;
    EftAcVec tmp = { 0x0p0f, 0x0p0f, 0x0p0f, 0x0p0f };
    EftAcVec head = { 0x0p0f, 0x0p0f, 0x0p0f, 0x0p0f };
    f32 wk[3] = { 0x800000p-23f, 0x800000p-23f, 0x800000p-23f };
    f32 pitch = 0x0p0f;
    f32 fade = 0x800000p-23f;
    f32 yaw = 0x0p0f;
    EftZapStrand * __ptr32 __uptr line;
    EftZapPt * __ptr32 __uptr pt;
    f32 a;
    f32 b;
    f32 c;
    f32 k;

    switch (def->facing) {
    case 0:
        pitch = EftMath_WrapAngle(Mathf_Asin(-arg->dir.y));
        yaw = EftMath_WrapAngle(Port_atan2f(arg->dir.x, arg->dir.z));
        break;
    case 1:
        pitch = EftMath_WrapAngle(Mathf_Asin(-arg->dir.y) + def->dirOfs[0] * 0xc90fdap-22f);
        yaw = EftMath_WrapAngle(Port_atan2f(arg->dir.x, arg->dir.z) + def->dirOfs[1] * 0xc90fdap-22f);
        break;
    }
    for (line = w->head; line != 0; line = line->next) {
        if (line->delay > 0x0p0f) {
            line->delay -= 0x800000p-23f;
            continue;
        }
        t = ((line->age / line->life) < 0x0p0f ? 0x0p0f : (0x800000p-23f < (line->age / line->life) ? 0x800000p-23f : (line->age / line->life)));
        if (t < arg->def->split) {
            if (line->flags & 0x1000) {
                line->spin += line->spinStep[0];
            }
            if (line->flags & 0x800) {
                line->radius += line->radiusStep[0];
            }
            if (line->flags & 0x200) {
                line->rise += line->riseStep[0];
            }
            if (line->flags & 0x400) {
                line->width += line->widthStep[0];
            }
        } else {
            if (line->flags & 0x1000) {
                line->spin += line->spinStep[1];
            }
            if (line->flags & 0x800) {
                line->radius += line->radiusStep[1];
            }
            if (line->flags & 0x200) {
                line->rise += line->riseStep[1];
            }
            if (line->flags & 0x400) {
                line->width += line->widthStep[1];
            }
        }
        if (line->flags & 0x2000) {
            f32 d = -line->spin;

            line->angle += d;
        } else {
            line->angle += line->spin;
        }
        line->angle = EftMath_WrapAngle(line->angle);
        switch (def->facing) {
        case 0:
            line->axis.x = Port_cosf(line->angle) * line->radius * arg->size;
            line->axis.y = Port_sinf(line->angle) * line->radius * arg->size;
            line->axis.z += line->rise;
            line->axis.w = 0x800000p-23f;
            break;
        case 1:
            line->axis.x = Port_cosf(line->angle) * (line->radius * Port_cosf(line->tilt)) * arg->size;
            line->axis.y = Port_sinf(line->angle) * (line->radius * Port_cosf(line->tilt)) * arg->size;
            line->axis.z = Port_sinf(line->tilt) * line->radius * arg->size;
            line->axis.w = 0x800000p-23f;
            break;
        }
        ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec4_Copy))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec4_Copy)))(((Vec4 * __ptr32 __uptr )(&head)), ((Vec4 * __ptr32 __uptr )(&line->axis)));
        Mtx_RotateX(&line->mtx, &gEftZapMgr->identity, pitch);
        Mtx_RotateY(&line->mtx, &line->mtx, yaw);
        Mtx_Translate(&line->mtx, &line->mtx, ((Vec4 * __ptr32 __uptr )(&w->origin)));
        k = 0x0p0f;
        if (def->flags & 0x20) {
            k = ((line->tintFrame / line->tintTime) < 0x0p0f ? 0x0p0f : (0x800000p-23f < (line->tintFrame / line->tintTime) ? 0x800000p-23f : (line->tintFrame / line->tintTime)));
            wk[0] = line->tint[0] + line->tintStep[0] * k;
            wk[1] = line->tint[1] + line->tintStep[1] * k;
            wk[2] = line->tint[2] + line->tintStep[2] * k;
            if (!(line->flags & 0x10000)) {
                line->tintFrame += 0x800000p-23f;
            } else {
                line->tintFrame += (-0x800000p-23f);
            }
            if (line->tintFrame < 0x0p0f || line->tintFrame >= line->tintTime) {
                line->flags ^= 0x10000;
                line->tintFrame =
                    line->tintFrame < 0x0p0f ? 0x0p0f : (line->tintTime < line->tintFrame ? line->tintTime : line->tintFrame);
            }
        } else {
            wk[0] = 0x800000p-23f;
            wk[1] = 0x800000p-23f;
            wk[2] = 0x800000p-23f;
        }
        b = 0x800000p-23f;
        a = 0x0p0f;
        if (t < arg->def->fadeIn) {
            if (line->fadeInTime > 0x0p0f) {
                a = line->age / line->fadeInTime;
            } else {
                a = b;
            }
        } else {
            a = b;
        }
        if (arg->def->fadeOut <= t) {
            if (line->fadeOutTime > 0x0p0f) {
                a = 0x800000p-23f - (line->age - (line->life - line->fadeOutTime)) / line->fadeOutTime;
            } else {
                a = 0x0p0f;
            }
        }
        if (w->flags & 0x00020) {
            b = ((line->fadeLeft / line->fadeOutTime) < 0x0p0f ? 0x0p0f : (0x800000p-23f < (line->fadeLeft / line->fadeOutTime) ? 0x800000p-23f : (line->fadeLeft / line->fadeOutTime)));
            line->fadeLeft -= 0x800000p-23f;
            if (line->fadeLeft <= 0x0p0f) {
                line->flags |= 8;
            }
        }
        if (line->colorTime > 0x0p0f) {
            c = ((line->colorFrame / line->colorTime) < 0x0p0f ? 0x0p0f : (0x800000p-23f < (line->colorFrame / line->colorTime) ? 0x800000p-23f : (line->colorFrame / line->colorTime)));
        } else {
            c = 0x800000p-23f;
        }
        if (line->flags & 0x100) {
            line->color.x = (line->color0.x + line->colorStep.x * c) * wk[0];
            line->color.y = (line->color0.y + line->colorStep.y * c) * wk[1];
            line->color.z = (line->color0.z + line->colorStep.z * c) * wk[2];
        } else {
            line->color.x = line->color0.x * c * wk[0];
            line->color.y = line->color0.y * c * wk[1];
            line->color.z = line->color0.z * c * wk[2];
        }
        if (line->colorStart <= t && t < line->colorEnd) {
            line->colorFrame += 0x800000p-23f;
        }
        line->color.w = line->color0.w * a * b * fade;
        if (line->color.w <= 0x0p0f && (w->flags & 0x00020)) {
            line->flags |= 8;
        }
        if (line->color.w > 0x0p0f && line->width > 0x0p0f) {
            line->flags |= 0x80;
        } else {
            line->flags &= ~0x80;
        }
        for (pt = line->head; pt != 0; pt = pt->next) {
            ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec4_Copy))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec4_Copy)))(((Vec4 * __ptr32 __uptr )(&tmp)), ((Vec4 * __ptr32 __uptr )(&pt->pos)));
            ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec4_Copy))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec4_Copy)))(((Vec4 * __ptr32 __uptr )(&pt->pos)), ((Vec4 * __ptr32 __uptr )(&head)));
            ((__typeof__(*(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec4_Copy))) *)(((void (* __ptr32 __uptr )(Vec4 *dst, Vec4 *src))Vec4_Copy)))(((Vec4 * __ptr32 __uptr )(&head)), ((Vec4 * __ptr32 __uptr )(&tmp)));
        }
        line->age += 0x800000p-23f;
        if (line->life <= line->age || (line->flags & 8)) {
            for (pt = line->head; pt != 0; pt = pt->next) {
                pt->flags = 0;
                if ((line)->head != 0) { EftZapPt * __ptr32 __uptr prev_ = (pt)->prev; if (prev_ == 0) { EftZapPt * __ptr32 __uptr next_ = (pt)->next; if (next_ == 0) { (line)->head = 0; (line)->tail = 0; } else { (line)->head = next_; next_->prev = 0; } } else { EftZapPt * __ptr32 __uptr next_ = (pt)->next; if (next_ == 0) { (line)->tail = prev_; prev_->next = 0; } else { next_->prev = prev_; (pt)->prev->next = (pt)->next; } } };
            }
            line->flags = 0;
            if ((w)->head != 0) { EftZapStrand * __ptr32 __uptr prev_ = (line)->prev; if (prev_ == 0) { EftZapStrand * __ptr32 __uptr next_ = (line)->next; if (next_ == 0) { (w)->head = 0; (w)->tail = 0; } else { (w)->head = next_; next_->prev = 0; } } else { EftZapStrand * __ptr32 __uptr next_ = (line)->next; if (next_ == 0) { (w)->tail = prev_; prev_->next = 0; } else { next_->prev = prev_; (line)->prev->next = (line)->next; } } };
        }
    }
}
# 2211 "/src/port/build/gen/src/src/battle/eft_ab_c.c"
void EftZap_DrawQuad(EftAcVec *pos, EftAcVec color, f32 u0, f32 v0, f32 u1, f32 v1, f32 u2, f32 v2, f32 u3, f32 v3,
                     s32 layer, s32 texIdx, s32 front, EftAcTex *tex) {
    EftAcVec uv[4];
    EftAcVec stq[4];
    EftAcScr scr[4];
    EftAcScr icol;
    EftAcQuadPkt * __ptr32 __uptr p;
    EftAcOtEntry * __ptr32 __uptr e;
    s32 abe = 1;
    s32 ctx;
    s32 l;
    s32 z;
    u64 * __ptr32 __uptr t;

    Vec4_Set(((Vec4 * __ptr32 __uptr )(&uv[0])), u0, v0, 0x800000p-23f, 0x800000p-23f);
    Vec4_Set(((Vec4 * __ptr32 __uptr )(&uv[1])), u1, v1, 0x800000p-23f, 0x800000p-23f);
    Vec4_Set(((Vec4 * __ptr32 __uptr )(&uv[2])), u2, v2, 0x800000p-23f, 0x800000p-23f);
    Vec4_Set(((Vec4 * __ptr32 __uptr )(&uv[3])), u3, v3, 0x800000p-23f, 0x800000p-23f);
    if (!Vu0Cur_ProjectPointsStq(scr, ((Vec4 * __ptr32 __uptr )(stq)), ((Vec4 * __ptr32 __uptr )(pos)), ((Vec4 * __ptr32 __uptr )(uv)), 4)) {
        return;
    }
    p = (EftAcQuadPkt * __ptr32 __uptr )gOtCur;
    gOtCur = (u8 * __ptr32 __uptr )(p + 1);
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
    if (front) {
        scr[0].z = 0xFFFFFF;
        scr[1].z = 0xFFFFFF;
        scr[2].z = 0xFFFFFF;
        scr[3].z = 0xFFFFFF;
    }
    Vec4_ToInt(&icol, ((Vec4 * __ptr32 __uptr )(&color)));
    t = (u64 * __ptr32 __uptr )((u8 * __ptr32 __uptr )tex + (texIdx << 4));
    l = layer;
    if (l >= 2) {
        l -= 2;
    }
    p->v[0].rgbaq.r = icol.x;
    p->v[0].rgbaq.g = icol.y;
    p->v[0].rgbaq.b = icol.z;
    p->v[0].rgbaq.a = icol.w;
    p->v[0].rgbaq.q = stq[0].z;
    p->v[1].rgbaq.r = icol.x;
    p->v[1].rgbaq.g = icol.y;
    p->v[1].rgbaq.b = icol.z;
    p->v[1].rgbaq.a = icol.w;
    p->v[1].rgbaq.q = stq[1].z;
    p->v[2].rgbaq.r = icol.x;
    p->v[2].rgbaq.g = icol.y;
    p->v[2].rgbaq.b = icol.z;
    p->v[2].rgbaq.a = icol.w;
    p->v[2].rgbaq.q = stq[2].z;
    p->v[3].rgbaq.r = icol.x;
    p->v[3].rgbaq.g = icol.y;
    p->v[3].rgbaq.b = icol.z;
    p->v[3].rgbaq.a = icol.w;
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
    p->tex0 = *t;
    if (z < 0) {
        e = &gOtZ[0].layer[l];
    } else if (z >= 0x1000) {
        e = &gOtZ[0xFFF].layer[l];
    } else {
        e = &gOtZ[z].layer[l];
    }
    e->tail->next = p;
    e->tail = (EftAcOtPrim * __ptr32 __uptr )p;
}
