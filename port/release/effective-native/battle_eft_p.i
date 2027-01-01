# 1 "/src/src/battle/eft_p.c"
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
# 1 "/src/src/battle/eft_p.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/battle/eft_p.c" 2
# 1 "include/battle/eft_p.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/eft_p.h" 2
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
# 6 "include/battle/eft_p.h" 2








typedef union EftPVec {
    struct {
                  f32 x;
                  f32 y;
                  f32 z;
                  f32 w;
    };
    f32 v[4];
} __attribute__((aligned(16))) EftPVec;


typedef struct EftPTask {
               u8 unk0[4];
               s32 result;
               u16 hit;
               u8 unkA[0x1E];
               void * __ptr32 __uptr * __ptr32 __uptr cls;
               u8 unk2C[0xC];
               void * __ptr32 __uptr work;
               s32 unk3C;
} EftPTask;




typedef struct EftPDef {
               s16 id;
               u8 unk2[0x3A];
               s32 flags;
} EftPDef;

typedef struct EftPSrc {
               s32 objId;
               u8 unk4[0x20];
               EftPDef * __ptr32 __uptr def;
} EftPSrc;


typedef struct EftPPart {
               u8 unk0[8];
               u8 type;
               u8 unk9;
               u8 kind;
               u8 unkB[0x35];
} EftPPart;

typedef struct EftPGroup {
               u8 * __ptr32 __uptr info;
               s32 unk4;
               u8 base;
               u8 unk9[7];
} EftPGroup;

typedef struct EftPSet {
               u32 * __ptr32 __uptr mask;
               s32 unk4;
               EftPPart * __ptr32 __uptr parts;
               EftPGroup grp[19];
} EftPSet;


typedef struct EftPTexEntry {
               u64 tex0;
               u64 unk8;
} EftPTexEntry;

typedef struct EftPTexSet {
                EftPTexEntry entry[32];
                s32 count;
                s32 stepped;
} EftPTexSet;


typedef struct EftDiscArg {
               EftPSrc * __ptr32 __uptr src;
               EftPSet * __ptr32 __uptr set;
               EftPVec dir;
               EftPVec pos;
               f32 scale;
               f32 speed;
               f32 life;
               f32 grow;
               f32 fade;
               f32 turn;
               f32 bank;
               f32 roll;
               f32 rollTime;
               u8 texA;
               u8 texB;
               u8 objId;
               u8 kind;

               s32 lastHit;
               s32 hand;
} EftDiscArg;



typedef struct EftDiscAtk {
               EftPVec pos;
               u8 unk10[2];
               s16 objId;
               s16 node;
               s16 unk16;
               s16 unk18;
               u8 unk1A;
               u8 level;
               s16 life;
               s16 unk1E;
               f32 speed;
               f32 turn;
               f32 scale;
               u8 unk2C[0x24];
} EftDiscAtk;


typedef struct EftDiscHeldArg {
               EftPVec pos;
               s32 objId;
               s32 node;
               s32 level;
               f32 scale;
} EftDiscHeldArg;


typedef struct EftDisc {
                EftPTexSet * __ptr32 __uptr tex;
                EftPTexEntry texA;
                EftPTexEntry texB;
                EftDiscArg arg;
                EftDiscAtk atk;
                u8 emit[0x2D0];
                u8 model[0x90];
                EftPVec color;
                EftPVec dir;
                EftPVec prev;
                EftPVec prev2;
                f32 spin;
                f32 rotX;
                f32 rotY;
                f32 bankAngle;
                f32 rollAngle;
                f32 rollLeft;
                f32 rollTime;
                f32 grown;
                f32 growTime;
                f32 fadeTime;
                f32 fadeLeft;
                f32 life;
                f32 age;
                f32 size;
                f32 timer;
                s32 flags;
} EftDisc;
# 183 "include/battle/eft_p.h"
typedef struct EftDiscNode {
              EftPTask * __ptr32 __uptr task;
              s32 flags;
              struct EftDiscNode * __ptr32 __uptr next;
} EftDiscNode;


typedef struct EftDiscMgr {
                u8 unk0[0x420];
                u8 modelA[0x90];
                u8 modelB[0xA0];
                void * __ptr32 __uptr list;

                EftDiscNode * __ptr32 __uptr head[12];
                EftDiscNode * __ptr32 __uptr tail[12];




                EftDiscNode node[20];
                u8 cursor;
} EftDiscMgr;

typedef struct EftDiscRoot {
              EftDiscMgr * __ptr32 __uptr mgr;
} EftDiscRoot;

extern EftDiscRoot * __ptr32 __uptr gEftDisc;

void EftDisc_PostUpdate(EftPTask *task);
void EftDisc_Draw(EftPTask *task);
void EftDisc_Reset(EftPTask *task);
void EftDisc_Term(EftPTask *task);
void EftDisc_SpawnParts(EftPTask *task, s32 mode);
void EftDisc_AddHit(EftPTask *task);
void EftDisc_SetHeldAtk(EftPTask *task, EftDiscAtk *atk);
void EftDisc_SetTex(EftDisc *w, EftPTexSet *tex, s32 a, s32 b);
void EftDisc_Home(EftPVec *out, EftPVec *pos, EftPVec *dir, s32 objId, f32 speed, f32 maxTurn, f32 bank);
void EftDisc_RotateAboutAxis(EftPVec *out, EftPVec *v, EftPVec *axis, f32 angle);
void EftDisc_StepTex(EftDisc *w);
s32 EftDiscMgr_PushHeld(EftPTask *task, s32 objId, u8 kind);
s32 EftDiscMgr_PopHeld(s32 objId);
EftDiscNode *EftDiscMgr_AllocNode(void);
s32 EftDisc_SpawnHeld(EftDiscHeldArg *a, s32 hand);
s32 EftDisc_Throw(EftDiscAtk *a);
s32 EftDisc_SpawnThrown(EftDiscAtk *a);
s32 EftDisc_DropHeld(s32 objId);
s32 EftDisc_SpawnFromNode(EftDiscAtk *a);
EftPTask *EftDisc_Create(EftDiscArg *arg);
void EftDisc_Release(EftPTask *task, EftPVec dir);
void EftDisc_RequestEnd(EftPTask *task);
void EftDisc_Kill(EftPTask *task);
void EftDisc_SetSpin(EftPTask *task, f32 spin);
void EftDisc_SetScale(EftPTask *task, f32 scale);
s32 EftDisc_SetModelTex(EftPTask *task, void *tex, s32 a, s32 b);
void EftDisc_SetLastHit(EftPTask *task, s32 on);
void EftDisc_SetFlag200(EftPTask *task);
s32 EftDisc_IsAlive(EftPTask *task);




typedef struct EftPMtx {
               EftPVec row[4];
} EftPMtx;


typedef struct EftPScr {
              s32 x;
              s32 y;
              s32 z;
              s32 w;
} EftPScr;


typedef struct EftPGlow {
                s32 flags;

                s32 nodeMask;
                s32 unk8;
                s32 kind;
                s32 step;
                s32 node;
                s32 count;
                s32 unk1C[2];
                s32 layers;
                s32 unk28;
                s32 texCount;
                s32 live;
                s32 fade;
                f32 fadeTime;
                f32 alpha;
                f32 alphaA;
                f32 alphaB;
                f32 scale;
                s32 objId;
                Mtx44 frame[5];
                EftPVec colorA;
                EftPVec colorB;
                EftPVec nodePos[10];
                EftPVec offset;
                EftPVec color[4];
                u64 tex[8];
} EftPGlow;


typedef struct EftPGlowPart {
               s32 flags;


               u8 pair;
               u8 kind;
               u8 tex;
               u8 objId;
               u8 frame;
               u8 flipA;
               u8 flipB;
               u8 animTimer;
               u8 layer;
               u8 node;
               u8 shape;
               u8 unkF;
               f32 life;
               f32 lifeMax;
               f32 size;
               f32 width;
               f32 length;
               f32 widthScale;
               f32 taper;
               f32 dWidth;
               f32 dLength;
               f32 dist;
               f32 angle;
               f32 dirY;
               EftPVec pos;
               EftPVec color;
               EftPVec dColor;
               EftPVec offset;

               EftPVec point;
               EftPVec dir;
               EftPVec worldDir;
               struct EftPGlowPart * __ptr32 __uptr next;
               u8 unkB4[0xC];
} EftPGlowPart;


typedef struct EftPGlowMgr {
                s32 charCount;
                s32 partMax;
                EftPGlowPart * __ptr32 __uptr parts;
                EftPGlowPart * __ptr32 __uptr free;
                EftPGlowPart * __ptr32 __uptr active;
                s32 used;
                s32 unk18[2];
                EftPVec point[20];
                EftPVec dir[20];
                u8 unk2A0[0x248];
                u64 pairTex;
} EftPGlowMgr;

typedef struct EftPGlowNode {
               s32 node;
               s32 shape;
               f32 length;
               f32 width;
               f32 pairLength;
               f32 pairWidth;
} EftPGlowNode;

typedef struct EftPGlowNodeB {
              f32 length;
              f32 width;
              f32 pairLength;
              f32 pairWidth;
} EftPGlowNodeB;


typedef struct EftPGlowCfg {
                u8 unk0[0x1A4];
                f32 shapeScale;
                f32 fadeIn;
                f32 fadeOut;
                f32 offX;
                f32 offY;
                f32 offZ;
                f32 unk1BC;
                EftPVec pts[13];
                EftPVec vtx[2][4];
                EftPVec uvA0[4];
                EftPVec uvA2[4];
                EftPVec uvA1[4];
                EftPVec uvA3[4];
                EftPVec uvB[2][4];
                EftPGlowNode node[10];
                EftPGlowNodeB nodeB[10];
} EftPGlowCfg;

typedef struct EftPGlowKind {
               f32 dirY[2];
               f32 dist[2];
               f32 size[2];
               f32 widthScale[2];
               f32 taper[2];
               f32 unk28[2];
               f32 offset[3];
} EftPGlowKind;


typedef struct EftPGlowCfg2 {
               f32 stage;
               f32 animFrames;
               f32 pointY;
               f32 driftBase;
               f32 driftRand;
               f32 moveScale;
               f32 trailPush;
               f32 lifeBase;
               f32 lifeRand;
               f32 unk24[2];
               f32 width[3];
               f32 trailWidth;
               f32 length[3];
               f32 trailLength;
               f32 widthMul[2];
               f32 lengthMul[2];
               f32 widthSide[3];
               f32 lengthSide[3];
               f32 trailWidthBy[2][4];
               f32 trailLengthBy[2][4];
               EftPGlowKind kind[4];
} EftPGlowCfg2;

extern EftPGlowMgr * __ptr32 __uptr gEftGlow;
extern EftPGlowCfg * __ptr32 __uptr gEftGlowCfg;
extern EftPGlowCfg2 * __ptr32 __uptr gEftGlowCfg2;

void EftGlow_Spline3(EftPVec *out, EftPVec *p, f32 t);
void EftGlow_BuildTables(void);
void EftGlow_GetShapePoint(EftPVec *out, s32 objId, s32 idx, f32 scale);
void EftGlow_GetShapeDir(EftPVec *out, s32 objId, s32 idx, f32 y);
void EftGlow_CalcFrame(Mtx44 *m, s32 objId, s32 kind);
void EftGlow_CalcDrift(EftPVec *out, s32 objId);
s32 EftGlow_CalcPartFlags(EftPGlow *e, s32 pair, s32 odd);
f32 EftGlow_GetAlpha(EftPGlow *e, s32 flags, s32 idx);
f32 EftGlow_CalcLength(EftPGlowPart *p, s32 stage);
f32 EftGlow_CalcWidth(EftPGlowPart *p, s32 stage);
EftPGlowPart *EftGlow_AllocPart(void);
EftPGlowPart *EftGlow_SpawnPart(EftPGlow *e, s32 objId, f32 angle, EftPVec *scale, s32 odd, s32 pair);
void EftGlow_PairPart(EftPGlow *e, EftPGlowPart *p, EftPGlowPart *src);
void EftGlow_SpawnNext(EftPGlow *e, s32 objId);
void EftGlow_Begin(EftPGlow *e, s32 *arg);
void EftGlow_UpdateFrames(EftPGlow *e, s32 objId);
void EftGlow_Emit(EftPGlow *e, s32 objId);
void EftGlow_Step(EftPGlow *e, s32 objId);
void EftGlow_FreeParts(s32 objId);
void EftGlow_StepParts(EftPGlow *e, s32 objId);
void EftGlow_MakeFacingMtx(Mtx44 *m, EftPVec *dir, EftPVec *pos);
void EftGlow_DrawParts(EftPGlow *e, s32 objId, f32 alpha);
# 3 "/src/src/battle/eft_p.c" 2
# 35 "/src/src/battle/eft_p.c"
extern void *memset(void *dst, s32 c, u32 n);
extern f32 Port_sqrtf(f32 x);
extern f32 Port_acosf(f32 x);
extern f32 Port_cosf(f32 x);
extern f32 Port_sinf(f32 x);

extern void Vec4_Copy(void *dst, void *src);
extern void Vec4_Add(EftPVec *dst, EftPVec *a, EftPVec *b);
extern void Vec4_Sub(EftPVec *dst, EftPVec *a, EftPVec *b);
extern void Vec4_Scale(EftPVec *dst, EftPVec *src, f32 scale);
extern void Vec3_Add(EftPVec *dst, EftPVec *a, EftPVec *b);
extern void Vec3_Scale(EftPVec *dst, EftPVec *src, f32 scale);
extern void Vec3_Normalize(EftPVec *dst, EftPVec *src);
extern void Vec3_Cross(EftPVec *dst, EftPVec *a, EftPVec *b);
extern f32 Vec3_Dot(EftPVec *a, EftPVec *b);

extern s32 BtlScene_IsEffectStopped(s32 objId, s32 kind);
extern void *BtlTaskList_AddTail(void *list, void *cls, void *arg);
extern void BtlTask_SetDead(EftPTask *task);
extern void EftDisc_Update(EftPTask *task);

extern s32 BtlCharApi_GetOpponentObjId(s32 objId);
extern s32 BtlCharApi_IsLockedOn(s32 objId);
extern void BtlCharApi_GetNodePos(s32 objId, s32 node, void *out);
extern void BtlCharApi_GetFrameMove(s32 objId, EftPVec *out);

extern void EftEmit_UpdateAlive(EftPSet *set, void *emit);
extern void EftEmit_KillAll(EftPSet *set, void *emit);
extern void EftEmit_TermState(EftPSet *set, void *emit);
extern s32 EftEmit_GetFlagsFromReq(EftPSet *set, void *emit, s32 objId, s32 group, s32 part, s32 f1, s32 f4);
extern s32 EftEmit_GetResetFlags(EftPSet *set, void *emit, s32 group, s32 part);
extern void EftEmit_SpawnOwn(EftPSet *set, void *emit, void *a2, void *a3, void *t0, s32 group, s32 part, s32 res,
                             f32 scale);
extern f32 EftEmit_GetTrailWidth(void *emit);


typedef struct EftPHitRec {
               s32 objId;
               s32 unk4;
               s32 level;
               s32 type;
               EftPVec unk10;
               EftPVec pos;
               EftPVec prev;
               EftPVec vel;
               s32 flags;
               s32 unk54;
               s32 unk58[2];
               EftPTask * __ptr32 __uptr task;
               EftPSrc * __ptr32 __uptr src;
               EftDiscAtk * __ptr32 __uptr atk;
} EftPHitRec;

extern EftPHitRec *EftHit_GetNew(void);
extern void EftHit_Add(EftPHitRec *rec);
extern void *EftHitArena_AllocSphere(void);
extern void EftHit_SetShapeSpheres(EftPHitRec *rec, void *a, void *b);
extern void ColSphere_Set(void *sphere, void *pos, f32 radius);
extern s32 EftAim_GetDirKeep(EftPSrc *src, EftPVec *out, EftPVec *pos, s32 objId);

extern void EftMesh_SetTex(void *model, void *tex);
extern void EftMesh_SetLayer(void *model, s32 a1);
extern void EftMesh_SetTexBase(void *model, s32 a1);
extern void EftMesh_SetColor(void *model, u8 r, u8 g, u8 b, u8 a);
extern void EftMesh_Draw(void *model);
extern u64 EftVram_AddImage(EftPTexEntry *tex, s32 a, s32 b);
extern u64 EftVram_AddClut(EftPTexEntry *tex);
extern void EftTexSet_Keep32(void *set, s32 a, s32 b);
extern s32 BtlObj_GetNodeSide(s32 node);

extern void * __ptr32 __uptr D_002C3B38[];



static inline f32 EftDisc_Clamp(f32 x, f32 lo, f32 hi) {
    if (x < lo) {
        return lo;
    }
    if (hi < x) {
        return hi;
    }
    return x;
}


# 1 "port/include/mod_big_disc.inc" 1


typedef struct PortBigDisc {
    u32 task,work,epoch;
    u8 source[0x50] __attribute__((aligned(16)));
} PortBigDisc;
static PortBigDisc sBigDisc[128];
static u32 sBigDiscEpoch=1;
int Port_BigDiscSource(void *src){int i;for(i=0;i<128;i++)if(sBigDisc[i].task&&sBigDisc[i].epoch==sBigDiscEpoch&&src==sBigDisc[i].source)return 1;return 0;}
void Port_BigDiscReset(void){if(++sBigDiscEpoch==0)sBigDiscEpoch=1;}
static PortBigDisc *big_disc_find(void *ptr){int i;for(i=0;i<128;i++)if(sBigDisc[i].task==(u32)ptr)return &sBigDisc[i];return 0;}
void Port_BigDiscForget(void *ptr){PortBigDisc *b=big_disc_find(ptr);if(b)b->task=0;}
int Port_BigDiscReady(void *ptr){
    extern int Port_BloodReviewEnabled(int);EftPTask *task=ptr;EftDisc *w;int slot;
    if(!Port_BloodReviewEnabled(2)||!task||!task->cls||*task->cls!=(void*)EftDisc_Update||!task->work)return 0;
    if(big_disc_find(ptr))return 0;
    w=task->work;
    if((w->flags&(0x0001|0x0020|0x0080))!=(0x0001|0x0020|0x0080)||
       (w->flags&(0x0002|0x0004|0x0008))||!w->arg.src||w->arg.kind<2)return 0;
    slot=((s32*)w->arg.src)[1];
    return slot>=2&&slot<=4&&w->arg.speed>0x83126ep-33f&&w->arg.speed<0xfa0000p-14f;
}
int Port_BigDiscTry(void *ptr,int defender,void *hit,const void *point){
    extern int Port_BigBeamAccept(int,void*,int);
    extern void BtlCharApi_GetDeflectDir(s32,void*),Port_TargetHit(int,int),Port_Dbg3(const char*,int,int,int,int);
    EftPTask *task=ptr;EftDisc *w;EftPSrc *src;PortBigDisc *b;EftPVec dir,target;float len;int i,j,owner,tier;
    const EftPVec *p=point;
    if(!Port_BigDiscReady(ptr)||!p||defender<0||defender>=16)return 0;
    if(!(p->x>=-1000000&&p->x<=1000000&&p->y>=-1000000&&p->y<=1000000&&p->z>=-1000000&&p->z<=1000000))return 0;
    for(i=0;i<128&&sBigDisc[i].task;i++);if(i==128)return 0;b=&sBigDisc[i];
    w=task->work;src=w->arg.src;owner=src->objId;
    if(owner<0||owner>=16||owner==defender||w->arg.objId!=owner)return 0;
    tier=Port_BigBeamAccept(defender,hit,1)?1:Port_BigBeamAccept(defender,hit,2)?2:0;
    if(!tier)return 0;
    b->task=(u32)task;b->work=(u32)w;b->epoch=sBigDiscEpoch;
    for(j=0;j<0x50/4;j++)((u32*)b->source)[j]=((u32*)src)[j];
    w->arg.src=(EftPSrc*)b->source;w->arg.src->objId=defender;w->arg.objId=defender;
    BtlCharApi_GetDeflectDir(defender,&dir);
    if(tier==2){BtlCharApi_GetNodePos(owner,0x11,&target);dir.x=target.x-p->x;dir.y=target.y-p->y;dir.z=target.z-p->z;}
    len=Port_sqrtf(dir.x*dir.x+dir.y*dir.y+dir.z*dir.z);
    if(!(len>0x83126ep-33f)){dir.x=-w->arg.dir.x;dir.y=-w->arg.dir.y;dir.z=-w->arg.dir.z;len=Port_sqrtf(dir.x*dir.x+dir.y*dir.y+dir.z*dir.z);}
    if(len>0x83126ep-33f){dir.x/=len;dir.y/=len;dir.z/=len;}else{dir.x=dir.y=0;dir.z=-1;}
    dir.w=0;w->arg.dir=dir;w->dir=dir;w->arg.pos=*p;w->prev=*p;w->prev2=*p;
    w->arg.turn=tier==1?0:(w->arg.turn>0xccccccp-28f?w->arg.turn:0xccccccp-28f);
    w->age=0;w->life=w->life>0?w->life:180;if(w->life>600)w->life=600;
    if(!(w->fadeTime>0))w->fadeTime=30;w->fadeLeft=w->fadeTime;
    w->flags|=0x2000;
    Port_TargetHit(defender,owner);
    Port_Dbg3("big disc redirected original/new/tier/effect",owner,defender,tier,src->def->id);
    return tier;
}
# 121 "/src/src/battle/eft_p.c" 2


void EftDisc_PostUpdate(EftPTask *task) {
    EftDisc * __ptr32 __uptr w = task->work;
    EftDiscArg * __ptr32 __uptr arg = &w->arg;
    s32 stopped;

    if (!(w->flags & 0x0080)) {
        stopped = BtlScene_IsEffectStopped(arg->objId, 0);
    } else {
        stopped = BtlScene_IsEffectStopped(arg->objId, 1);
    }
    if (!stopped) {
        if (task->result & 0x3F) {
            w->flags |= 0x0004;
        }
        if (w->flags & 0x0080) {
            EftEmit_UpdateAlive(arg->set, w->emit);
            if (task->hit & 1) {
                EftDisc_SpawnParts(task, 1);
            }
        }
    }
}


void EftDisc_Draw(EftPTask *task) {
    EftDisc * __ptr32 __uptr w = task->work;

    if (w->flags & 0x0004) {
        return;
    }
    EftMesh_SetLayer(w->model, 1);
    EftMesh_SetColor(w->model, w->color.x, w->color.y, w->color.z, w->color.w);
    if (w->flags & 0x0040) {
        EftMesh_Draw(w->model);
    }
}


void EftDisc_Reset(EftPTask *task) {
    EftDisc * __ptr32 __uptr w = task->work;
    EftDiscArg * __ptr32 __uptr arg = &w->arg;

    if (w->flags & 0x0080) {
        EftEmit_KillAll(arg->set, w->emit);
    }
    w->flags |= 0x0004;
    BtlTask_SetDead(task);
}


void EftDisc_Term(EftPTask *task) {

    Port_BigDiscForget(task);
    extern void Port_StoryNativeDiscTerm(void*);Port_StoryNativeDiscTerm(task);

    EftDisc * __ptr32 __uptr w = task->work;
    EftDiscArg * __ptr32 __uptr arg = &w->arg;

    if (w->flags & 0x0080) {
        EftEmit_TermState(arg->set, w->emit);
    } else if (arg->kind < 2) {
        EftDiscMgr_PopHeld(arg->objId);
    }
    memset(w, 0, sizeof(EftDisc));
}



void EftDisc_SpawnParts(EftPTask *task, s32 mode) {
    u8 nodes[0x250];
    EftDisc * __ptr32 __uptr w = task->work;
    EftDiscArg * __ptr32 __uptr arg = &w->arg;
    s32 g;

    memset(nodes, 0, sizeof(nodes));
    for (g = 0; g < 19; g++) {
        if (*arg->set->mask & (1 << g)) {
            u8 * __ptr32 __uptr info = arg->set->grp[g].info;
            s32 j;

            /* Optional emitter groups can be absent even when the effect mask includes them. */
            if (!info) continue;
            for (j = 0; j < info[1]; j++) {
                s32 part = arg->set->grp[g].base + j;
                s32 ok = 0;
                s32 res;

                if (w->flags & 0x0008) {
                    if (arg->set->parts[part].type != 1) {
                        ok = arg->set->parts[part].kind == 5;
                    }
                }
                if (w->flags & 0x0020) {
                    if (arg->set->parts[part].type != 0) {
                        if (arg->set->parts[part].kind == 5) {
                            ok = 1;
                        }
                    }
                }
                if (ok) {
                    if (mode == 0) {
                        res = EftEmit_GetFlagsFromReq(arg->set, w->emit, arg->objId, g, j, w->flags & 6,
                                                      w->flags & 0x200);
                    } else {
                        res = EftEmit_GetResetFlags(arg->set, w->emit, g, j);
                    }
                    if (res != 0) {
                        EftEmit_SpawnOwn(arg->set, w->emit, nodes, &arg->pos, &arg->dir, g, j, res, arg->scale);
                    }
                }
            }
        }
    }
}


void EftDisc_AddHit(EftPTask *task) {
    EftPHitRec * __ptr32 __uptr rec = EftHit_GetNew();
    EftDisc * __ptr32 __uptr w = task->work;
    f32 r;
    void * __ptr32 __uptr a;
    void * __ptr32 __uptr b;

    Vec4_Copy(&w->atk, &w->arg.dir);
    Vec4_Copy(&rec->unk10, &w->arg.pos);
    Vec4_Copy(&rec->vel, &w->arg.dir);
    Vec4_Copy(&rec->pos, &w->arg.pos);
    Vec4_Copy(&rec->prev, &w->prev);
    rec->task = task;
    rec->unk54 = 0;
    rec->objId = w->arg.objId;
    switch (w->arg.texB) {
    case 0:
        rec->unk4 = 1;
        break;
    case 1:
        rec->unk4 = 2;
        break;
    case 2:
        rec->unk4 = 4;
        break;
    case 3:
        rec->unk4 = 6;
        break;
    default:
        rec->unk4 = 1;
        break;
    }
    if (!(w->flags & 0x0080)) {
        rec->atk = &w->atk;
        rec->type = 0;
        r = w->arg.scale * 0x900000p-21f;
    } else {
        EftPSrc * __ptr32 __uptr src = w->arg.src;

        if (!(src->def->flags & 1)) {
            return;
        }
        rec->src = src;
        rec->type = 1;
        r = EftEmit_GetTrailWidth(w->emit) * 0xc00000p-22f;
        if (w->arg.lastHit != 0) {
            rec->flags |= 0x10;
        }
    }
    a = EftHitArena_AllocSphere();
    b = EftHitArena_AllocSphere();
    ColSphere_Set(a, &w->arg.pos, r);
    ColSphere_Set(b, &w->prev, r);
    EftHit_SetShapeSpheres(rec, a, b);
    EftHit_Add(rec);
}


void EftDisc_SetHeldAtk(EftPTask *task, EftDiscAtk *atk) {
    EftDiscNode * __ptr32 __uptr n;
    EftPTask * __ptr32 __uptr t;
    EftDisc * __ptr32 __uptr w;

    if (gEftDisc == 0) {
        return;
    }
    n = gEftDisc->mgr->head[atk->objId];
    if (n == 0) {
        return;
    }
    t = n->task;
    if (t == 0) {
        return;
    }
    w = t->work;
    if (w == 0) {
        return;
    }
    if (w->flags & 0x0001) {
        w->atk = *atk;
    }
}


void EftDisc_SetTex(EftDisc *w, EftPTexSet *tex, s32 a, s32 b) {
    w->arg.texA = a;
    w->tex = tex;
    w->texA = *(a + tex->entry);
    w->texB = *(b + tex->entry);
}







void EftDisc_Home(EftPVec *out, EftPVec *pos, EftPVec *dir, s32 objId, f32 speed, f32 maxTurn, f32 bank) {
    EftPVec target;
    EftPVec move;
    EftPVec lead;
    EftPVec newDir;
    EftPVec cur;
    EftPVec to;
    EftPVec axis;
    s32 opp = BtlCharApi_GetOpponentObjId(objId);
    f32 frames;
    f32 t;
    f32 d;
    f32 angle;
    f32 k;
    f32 c;

    Vec3_Normalize(dir, dir);
    if (!BtlCharApi_IsLockedOn(objId)) {
        Vec4_Copy(out, dir);
        return;
    }
    BtlCharApi_GetNodePos(opp, 0x11, &target);
    Vec4_Sub(&to, &target, pos);
    frames = Port_sqrtf(Vec3_Dot(&to, &to)) / speed;
    speed = frames;
    if (speed > 0xf00000p-20f) {
        speed = 0xf00000p-20f;
    }
    BtlCharApi_GetFrameMove(opp, &move);
    Vec4_Scale(&lead, &move, speed * 0x800000p-24f);
    Vec4_Add(&target, &target, &lead);
    Vec4_Sub(&to, &target, pos);
    Vec3_Normalize(&to, &to);
    Vec3_Normalize(&cur, dir);
    d = Vec3_Dot(&to, &cur);
    c = 0x0p0f;
    if (d > 0x0p0f) {
        if (d > 0x800000p-23f) {
            d = 0x800000p-23f;
        }
        angle = Port_acosf(d);
        if (frames > 0x800000p-22f) {
            angle /= frames * 0x800000p-24f;
        }
        t = maxTurn < angle ? maxTurn : angle;
        Vec3_Cross(&axis, &cur, &to);
        Vec3_Normalize(&axis, &axis);
        k = (cur.y * to.z - cur.z * to.y) * bank;
        c = (k < (-0x800000p-23f)) ? (-0x800000p-23f) : ((0x800000p-23f < k) ? 0x800000p-23f : k);
        k = __builtin_fabsf(c);
        c = 0x800000p-23f - k;
        EftDisc_RotateAboutAxis(&newDir, &cur, &axis, t * c);
        Vec3_Normalize(&newDir, &newDir);
    } else {
        Vec4_Copy(&newDir, &cur);
    }
    Vec4_Copy(out, &newDir);
}


void EftDisc_RotateAboutAxis(EftPVec *out, EftPVec *v, EftPVec *axis, f32 angle) {
    EftPVec a;
    EftPVec b;
    EftPVec c;
    f32 cs = Port_cosf(angle);
    f32 sn = Port_sinf(angle);

    Vec3_Scale(&a, v, cs);
    Vec3_Cross(&b, axis, v);
    Vec3_Scale(&b, &b, sn);
    ({ __auto_type __r2l1 = (Vec3_Dot(axis, v) * (0x800000p-23f - cs)); __auto_type __r2l2 = (axis); __auto_type __r2l3 = (&c); Vec3_Scale(__r2l3, __r2l2, __r2l1); });
    Vec3_Add(out, &a, &b);
    Vec3_Add(out, out, &c);
    out->w = v->w;
}


void EftDisc_StepTex(EftDisc *w) {
    EftPTexSet * __ptr32 __uptr tex = w->tex;
    EftDiscArg * __ptr32 __uptr arg = &w->arg;

    if (tex != 0) {
        if (arg->kind < 3) {
            s32 bit = 1 << w->arg.texA;

            if (!(tex->stepped & bit)) {
                u64 lo = EftVram_AddImage(&w->texA, 1, 0);
                u64 hi = EftVram_AddClut(&w->texB);

                tex->entry[w->arg.texA].tex0 = lo | (hi << 37);
                tex->stepped |= 1 << w->arg.texA;
            }
        } else {
            if (!(tex->stepped & 1)) {
                EftTexSet_Keep32(tex, 1, 0);
                tex->stepped |= 1;
            }
        }
    }
}


s32 EftDiscMgr_PushHeld(EftPTask *task, s32 objId, u8 kind) {
    EftDiscMgr * __ptr32 __uptr mgr;
    EftDiscNode * __ptr32 __uptr n;

    if (task == 0) {
        return 0;
    }
    if (gEftDisc == 0) {
        return 0;
    }
    mgr = gEftDisc->mgr;
    if (mgr == 0) {
        return 0;
    }
    n = EftDiscMgr_AllocNode();
    if (n == 0) {
        return 0;
    }
    n->task = task;
    n->next = 0;
    n->flags |= 1;
    if (kind == 1) {
        n->flags |= 0x10;
    }
    if (mgr->head[objId] == 0) {
        mgr->head[objId] = n;
        mgr->tail[objId] = n;
    } else {
        mgr->tail[objId]->next = n;
        mgr->tail[objId] = n;
    }
    return 1;
}


s32 EftDiscMgr_PopHeld(s32 objId) {
    EftDiscMgr * __ptr32 __uptr mgr;
    EftDiscNode * __ptr32 __uptr n;

    if (gEftDisc == 0) {
        return 0;
    }
    mgr = gEftDisc->mgr;
    if (mgr == 0) {
        return 0;
    }
    n = mgr->head[objId];
    if (n != 0) {
        mgr->head[objId] = n->next;
        n->flags = 0;
        n->next = 0;
        n->task = 0;
    }
    return 1;
}


EftDiscNode *EftDiscMgr_AllocNode(void) {
    EftDiscMgr * __ptr32 __uptr mgr = gEftDisc->mgr;
    u8 i;
    EftDiscNode * __ptr32 __uptr n;

    if (mgr->cursor >= 20) {
        mgr->cursor = 0;
    }
    i = mgr->cursor;
    do {
        n = &mgr->node[i];
        i++;
        if (i >= 20) {
            i = 0;
        }
        if (n->flags == 0) {
            mgr->cursor = i;
            return n;
        }
    } while (i != mgr->cursor);
    return 0;
}


s32 EftDisc_SpawnHeld(EftDiscHeldArg *a, s32 hand) {
    EftDiscArg arg;

    if (gEftDisc == 0 || a == 0) {
        return 0;
    }
    if (gEftDisc->mgr == 0) {
        return 0;
    }
    if (gEftDisc->mgr->list == 0) {
        return 0;
    }
    arg = (EftDiscArg){ 0, 0, a->pos, {}, a->scale, 0x0p0f, 0x800000p-23f, 0x999999p-25f, 0xb33333p-24f, 0x800000p-23f, 0xc00000p-23f, 0x0p0f, 0x0p0f, 0, 0,
                        a->objId, 0, 0, hand };
    switch (a->level) {
    case 1:
        arg.texB = 0;
        break;
    case 2:
        arg.texB = 1;
        break;
    case 4:
        arg.texB = 2;
        break;
    case 6:
        arg.texB = 3;
        break;
    default:
        arg.texB = 0;
        break;
    }
    if (BtlObj_GetNodeSide(a->node) == 0) {
        arg.hand = 0;
    } else {
        arg.hand = 1;
    }
    return BtlTaskList_AddTail(gEftDisc->mgr->list, D_002C3B38, &arg) != 0;
}



s32 EftDisc_Throw(EftDiscAtk *a) {
    EftDiscNode * __ptr32 __uptr n;
    EftPTask * __ptr32 __uptr task;
    EftDisc * __ptr32 __uptr w;

    if (gEftDisc == 0) {
        return 0;
    }
    n = gEftDisc->mgr->head[a->objId];
    while (n != 0 && (n->flags & 0x30)) {
        n = n->next;
    }
    if (n == 0) {
        return EftDisc_SpawnThrown(a);
    }
    task = n->task;
    if (task == 0) {
        return EftDisc_SpawnThrown(a);
    }
    w = task->work;
    if (w == 0) {
        return EftDisc_SpawnThrown(a);
    }
    if (w->flags & 0x0400) {
        return EftDisc_SpawnThrown(a);
    }
    if (w->flags & 0x0001) {
        EftDisc_SetHeldAtk(task, a);
        Vec4_Copy(&w->arg.dir, a);
        Vec4_Copy(&w->dir, a);
        w->arg.life = (f32)a->life / 0xf00000p-19f;
        w->life = a->life;
        w->age = 0x0p0f;
        w->arg.speed = a->speed;
        w->arg.turn = a->turn;
        w->fadeLeft = w->fadeTime = (f32)a->life * (0x800000p-23f - w->arg.fade);
        w->flags |= 0x0020;
        n->flags |= 0x20;
        w->flags &= ~0x0008;
        return 1;
    }
    return 0;
}


s32 EftDisc_SpawnThrown(EftDiscAtk *a) {
    EftDiscArg arg;
    EftPTask * __ptr32 __uptr task;

    if (gEftDisc == 0 || a == 0) {
        return 0;
    }
    if (gEftDisc->mgr == 0) {
        return 0;
    }
    if (gEftDisc->mgr->list == 0) {
        return 0;
    }
    arg = (EftDiscArg){ 0, 0, a->pos, {}, a->scale, a->speed, (f32)a->life / 0xf00000p-19f, 0x0p0f, 0xb33333p-24f, a->turn, 0xc00000p-23f,
                        0x0p0f, 0x0p0f, 0, 0, a->objId, 1, 0, 0 };
    if (BtlObj_GetNodeSide(a->node) == 0) {
        arg.hand = 0;
    } else {
        arg.hand = 1;
    }
    switch (a->level) {
    case 1:
        arg.texB = 0;
        break;
    case 2:
        arg.texB = 1;
        break;
    case 4:
        arg.texB = 2;
        break;
    case 6:
        arg.texB = 3;
        break;
    default:
        arg.texB = 0;
        break;
    }
    task = BtlTaskList_AddTail(gEftDisc->mgr->list, D_002C3B38, &arg);
    if (task == 0) {
        return 0;
    }
    EftDisc_SetHeldAtk(task, a);
    return 1;
}


s32 EftDisc_DropHeld(s32 objId) {
    EftDiscMgr * __ptr32 __uptr mgr;
    EftDiscNode * __ptr32 __uptr n;
    EftPTask * __ptr32 __uptr t;
    EftDisc * __ptr32 __uptr w;

    if (gEftDisc == 0) {
        return 0;
    }
    mgr = gEftDisc->mgr;
    n = mgr->head[objId];
    if (n == 0) {
        return 0;
    }
    t = n->task;
    if (t == 0) {
        return 0;
    }
    w = t->work;
    if (w == 0) {
        return 0;
    }
    if (w->flags & 0x0001) {
        w->flags |= 0x0004;
        mgr->head[objId] = n->next;
        n->flags = 0;
        n->next = 0;
        n->task = 0;
        return 1;
    }
    return 0;
}


s32 EftDisc_SpawnFromNode(EftDiscAtk *a) {
    EftDiscArg arg;
    EftPTask * __ptr32 __uptr task;

    if (gEftDisc == 0 || a == 0) {
        return 0;
    }
    if (gEftDisc->mgr == 0) {
        return 0;
    }
    if (gEftDisc->mgr->list == 0) {
        return 0;
    }
    arg = (EftDiscArg){ 0, 0, {}, {}, a->scale, a->speed, a->life, 0xccccccp-28f, 0xb33333p-24f, a->turn, 0x0p0f, (-0xd70a3dp-25f), 0x0p0f,
                        0, 0, a->objId, 3, 0, 0 };
    Vec4_Copy(&arg.dir, a);
    BtlCharApi_GetNodePos(a->objId, a->node, &arg.pos);
    task = BtlTaskList_AddTail(gEftDisc->mgr->list, D_002C3B38, &arg);
    if (task == 0) {
        return 0;
    }
    ((EftDisc * __ptr32 __uptr )task->work)->atk = *a;
    return 1;
}


EftPTask *EftDisc_Create(EftDiscArg *arg) {
    if (gEftDisc == 0 || arg == 0) {
        return 0;
    }
    if (gEftDisc->mgr == 0) {
        return 0;
    }
    if (gEftDisc->mgr->list == 0) {
        return 0;
    }
    return BtlTaskList_AddTail(gEftDisc->mgr->list, D_002C3B38, arg);
}


void EftDisc_Release(EftPTask *task, EftPVec dir) {
    EftDisc * __ptr32 __uptr w;

    if (gEftDisc == 0 || task == 0) {
        return;
    }
    if (*task->cls != (void * __ptr32 __uptr )EftDisc_Update) {
        return;
    }
    w = task->work;
    if (w == 0) {
        return;
    }
    if (!(w->flags & 0x0001)) {
        return;
    }
    if (!(w->flags & 0x0080)) {
        Vec4_Copy(&w->arg.dir, &dir);
    } else {
        if (w->grown <= 0x0p0f || w->color.w <= 0x0p0f) {
            w->grown = 0x800000p-23f;
            w->color.w = 0xfe0000p-17f;
            w->flags |= 0x0040;
        }
        EftAim_GetDirKeep(w->arg.src, &w->arg.dir, &w->arg.pos, w->arg.objId);
    }
    w->flags |= 0x0020;
    w->flags &= ~0x0008;
}


void EftDisc_RequestEnd(EftPTask *task) {
    EftDisc * __ptr32 __uptr w;

    if (gEftDisc != 0 && task != 0) {
        if (*task->cls == (void * __ptr32 __uptr )EftDisc_Update) {
            w = task->work;
            if (w != 0) {
                if (w->flags & 0x0001) {
                    w->flags |= 0x0002;
                }
            }
        }
    }
}


void EftDisc_Kill(EftPTask *task) {
    EftDisc * __ptr32 __uptr w;

    if (gEftDisc != 0 && task != 0) {
        if (*task->cls == (void * __ptr32 __uptr )EftDisc_Update) {
            w = task->work;
            if (w != 0) {
                if (w->flags & 0x0001) {
                    w->flags |= 0x0004;
                }
            }
        }
    }
}


void EftDisc_SetSpin(EftPTask *task, f32 spin) {
    EftDisc * __ptr32 __uptr w;

    if (gEftDisc != 0 && task != 0) {
        if (*task->cls == (void * __ptr32 __uptr )EftDisc_Update) {
            w = task->work;
            if (w != 0) {
                if (w->flags & 0x0001) {
                    w->spin = spin;
                }
            }
        }
    }
}


void EftDisc_SetScale(EftPTask *task, f32 scale) {
    EftDisc * __ptr32 __uptr w;

    if (gEftDisc != 0 && task != 0) {
        if (*task->cls == (void * __ptr32 __uptr )EftDisc_Update) {
            w = task->work;
            if (w != 0) {
                if (w->flags & 0x0001) {
                    w->arg.scale = scale;
                }
            }
        }
    }
}


s32 EftDisc_SetModelTex(EftPTask *task, void *tex, s32 a, s32 b) {
    EftDisc * __ptr32 __uptr w;

    if (gEftDisc != 0 && task != 0) {
        if (*task->cls == (void * __ptr32 __uptr )EftDisc_Update) {
            w = task->work;
            if (w != 0) {
                if (w->flags & 0x0001) {
                    EftMesh_SetTex(w->model, tex);
                    EftMesh_SetTexBase(w->model, 0);
                    EftDisc_SetTex(w, *(EftPTexSet * __ptr32 __uptr * __ptr32 __uptr )(w->model + 0x48), a, b);
                }
            }
        }
    }
}


void EftDisc_SetLastHit(EftPTask *task, s32 on) {
    EftDisc * __ptr32 __uptr w;

    if (gEftDisc != 0 && task != 0) {
        if (*task->cls == (void * __ptr32 __uptr )EftDisc_Update) {
            w = task->work;
            if (w != 0) {
                if (w->flags & 0x0001) {
                    w->arg.lastHit = on;
                }
            }
        }
    }
}


void EftDisc_SetFlag200(EftPTask *task) {
    EftDisc * __ptr32 __uptr w;

    if (gEftDisc != 0 && task != 0) {
        if (*task->cls == (void * __ptr32 __uptr )EftDisc_Update) {
            w = task->work;
            if (w != 0) {
                if (w->flags & 0x0001) {
                    w->flags |= 0x0200;
                }
            }
        }
    }
}


s32 EftDisc_IsAlive(EftPTask *task) {
    EftDisc * __ptr32 __uptr w;

    if (gEftDisc == 0) {
        return 0;
    }
    if (task == 0) {
        return 0;
    }
    if (*task->cls != (void * __ptr32 __uptr )EftDisc_Update) {
        return 0;
    }
    w = task->work;
    if (w == 0) {
        return 0;
    }
    if (w->flags & 0x0001) {
        return 1;
    }
    return 0;
}


static EftPTask * __ptr32 __uptr sStoryDisc;static EftPVec sStoryDiscPos;static float sStoryDiscScale;
extern void EftMesh_SetMtx(void*,void*);
void Port_StoryNativeDiscTerm(void*t){if(t==sStoryDisc)sStoryDisc=0;}
void Port_StoryNativeDiscEnd(void){if(sStoryDisc){EftDisc_Kill(sStoryDisc);sStoryDisc=0;}}
int Port_StoryNativeDiscUpdate(void*t){EftDisc* __ptr32 __uptr w;float k,a;Mtx44 m;
 if(!sStoryDisc||t!=sStoryDisc)return 0;w=sStoryDisc->work;if(!w)return 1;
 k=sStoryDiscScale*w->size;a=w->timer*0xd70a3dp-26f;memset(&m,0,sizeof(m));
 m.m[0][0]=Port_cosf(a)*k;m.m[0][2]=-Port_sinf(a)*k;m.m[1][1]=k;m.m[2][0]=Port_sinf(a)*k;m.m[2][2]=Port_cosf(a)*k;
 m.m[3][0]=sStoryDiscPos.x;m.m[3][1]=sStoryDiscPos.y;m.m[3][2]=sStoryDiscPos.z;m.m[3][3]=1;
 w->arg.pos=sStoryDiscPos;w->flags=0x0001|0x0008|0x0040|0x0800;w->color=(EftPVec){127,118,28,127};w->timer++;EftDisc_StepTex(w);
 {extern void Port_StoryFitDiscMesh(void*,const EftPVec*,float,float);extern float BtlCharApi_GetHeight(int);Port_StoryFitDiscMesh(w->model,&sStoryDiscPos,sStoryDiscScale*0x800000p-22f*w->size*0xa00000p-21f,a);}return 1;
}
int Port_StoryNativeDiscPlace(int obj,const EftPVec*p,float scale,int palette){EftDiscArg a;
 if(!gEftDisc||!gEftDisc->mgr||!gEftDisc->mgr->list||!p)return 0;
 sStoryDiscPos=*p;sStoryDiscScale=scale;
 if(!sStoryDisc){memset(&a,0,sizeof(a));a.objId=obj;a.kind=0;a.hand=1;a.texB=palette;a.scale=1;a.life=10;a.grow=0x999999p-25f;a.fade=0xb33333p-24f;
  sStoryDisc=BtlTaskList_AddTail(gEftDisc->mgr->list,D_002C3B38,&a);}
 return sStoryDisc!=0;
}



void Port_StoryNativeDiscReset(void){sStoryDisc=0;}
