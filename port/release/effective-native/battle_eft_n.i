# 1 "/src/port/build/gen/src/src/battle/eft_n.c"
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
# 1 "/src/port/build/gen/src/src/battle/eft_n.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/port/build/gen/src/src/battle/eft_n.c" 2

# 1 "port/include/plat_beta8.h" 1






int Port_Beta8CostumeSelectable(int,int);
int Port_Beta8NextCostume(int,int,int,int);
int Port_Beta8CostumeCount(int chara,int *costume);
int Port_Beta8FileId(int chara, int costume, int damaged, int kind);

int Port_Beta8VoiceFileId(int chara,int language);
int Port_Beta8ResolveFile(int chara,int costume,int damaged,int kind,int stock_id);
int Port_Beta8CharacterForModel(int file_id);
int Port_Beta8PortraitFileId(int chara,int costume);
int Port_Beta8PortraitResolve(int chara,int costume,int legacy_id);
int Port_Beta8HasCharacter(int chara);
int Port_Beta8HasEntry(int chara);
int Port_Beta8SizeClass(int chara,int costume);
int Port_Beta8HasParam(int chara);
int Port_Beta8IsTransform(int source, int target);
int Port_Beta8IsAnyTransform(int target);
int Port_Beta8MemberFileId(int chara,int side);
void *Port_Beta8LoadSmallPortrait(int chara,int costume);
void Port_Beta8FreeSmallPortrait(void *data);
void *Port_Beta8LoadChipBundle(int chara);
void Port_Beta8FreeChipBundle(void *data);
int Port_Beta8StockAlias(int chara);
void Port_Beta8PowerIdentity(int *chara,int *costume);
int Port_Beta8FormAllowed(int base,int costume,int target);
int Port_Beta8FormList(int id, int *out, int max);
int Port_Beta8PatchFormParam(int chara, void *param);
int Port_Beta8FormTarget(int source, int target);
int Port_Beta8FormSlotTarget(int source, int slot, int target);
int Port_Beta8FusionResult(int source, int scost, int partner, int pcost, int result);
int Port_Beta8AppendSelectForms(int chara,int *forms,int count,int capacity);
void Port_Beta8PatchPowerText(void *section);
void Port_Beta8ApplyMemberStats(void *rows,int count);
int Port_Beta8UsesMemberStats(int chara);
int Port_Beta8EffectTier(int chara);
float Port_Beta8AuraMultiplier(int chara);
void Port_Beta8ChargeReset(void);
float Port_Beta8ChargeUpdate(int player,int obj,int chara,int charging);
float Port_Beta8ChargeScale(int obj);
extern long long Port_CharaPowerValue(int,int);
extern int BtlCharApi_GetCostume(int),Port_NetActive(void),BattleReplay_IsActive(void);
static int FxPowerBand(long long p){
 if(p>=1000000000000000000LL)return 5;
 if(p>=100000000000000000LL)return 4;
 if(p>=1000000000000000LL)return 3;
 if(p>=100000000000000LL)return 2;
 return p>=10000000000000LL;
}
static int FxActive(int obj,int c){
 if(obj<0||c<0||Port_NetActive()||BattleReplay_IsActive())return 0;
 return FxPowerBand(Port_CharaPowerValue(c,BtlCharApi_GetCostume(obj)));
}

static int FxShakeBand(int obj,int c){
 int t=Port_Beta8EffectTier(c),b=FxActive(obj,c);
 int floor=t==2?5:t==1?2:0;
 return b>floor?b:floor;
}
static float FxShake(int b,int burst){
 static const float sustained[6]={1.5f,1.5f,2.f,2.5f,3.f,3.5f};
 static const float instant[6]={0.f,1.f,1.5f,2.f,2.5f,3.f};
 return burst?instant[b]:sustained[b];
}
static float FxAura(int obj,int c){
 static const float scale[6]={1.f,1.10f,1.20f,1.35f,1.45f,1.50f};
 float special=Port_Beta8AuraMultiplier(c),general=scale[FxActive(obj,c)];
 return special>general?special:general;
}

int Port_Beta8Ssj4Object(int obj);
void Port_Beta8Ssj4Load(int obj,int chara,void*param);
void Port_Beta8Ssj4TraceAura(int obj,int flags);
int Port_Beta8CostumeIdentity(int,int);
int Port_Beta8SelectFormOwner(int);
int Port_Beta8HasFormPolicy(int,int);
void Port_Beta8PatchCostumeFormParam(int,int,void*);
int Port_Beta8CostumeFormTarget(int,int,int);
int Port_Beta8FormSlotTargetForCostume(int,int,int,int);
int Port_Beta8TransformCostume(int,int,int);

const char *Port_Beta8DragonName(int);
void Port_Beta8PatchDragonNames(void*);
int Port_Beta8ExtraFormField(int,int,int,int);
# 4 "/src/port/build/gen/src/src/battle/eft_n.c" 2
extern s32 BtlCharApi_GetChara(s32);

# 1 "include/battle/eft_n.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/eft_n.h" 2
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
# 6 "include/battle/eft_n.h" 2
# 1 "include/battle/eft_m.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/eft_m.h" 2
# 17 "include/battle/eft_m.h"
typedef struct EftVec {
              f32 x;
              f32 y;
              f32 z;
              f32 w;
} __attribute__((aligned(16))) EftVec;




typedef struct EftSpdTrail {
               Vec4 pos;
               Vec4 tail;
               Vec4 dir;
               s32 objId;
               f32 width;
               f32 alpha;
               f32 life;
               s32 flags;
               u8 tex;
               u8 blend;
               u8 unk46[2];
               struct EftSpdTrail * __ptr32 __uptr prev;
               struct EftSpdTrail * __ptr32 __uptr next;
} EftSpdTrail;


typedef struct EftSpdStreak {
               Vec4 pos;
               Vec4 tail;
               Vec4 dir;
               s32 objId;
               f32 speed;
               f32 width;
               f32 alpha;
               f32 fade;
               s32 flags;
               u8 tex;
               u8 blend;
               u8 unk4A[2];
               struct EftSpdStreak * __ptr32 __uptr prev;
               struct EftSpdStreak * __ptr32 __uptr next;
               u8 unk54[0xC];
} EftSpdStreak;

typedef struct EftSpdTex {
              u64 tex;
              u64 unk8;
} EftSpdTex;


typedef struct EftSpdLineWork {
                 EftSpdTrail trails[30];
                 EftSpdStreak streaks[40];
                 s32 trailCount;
                 s32 streakCount;
                 EftSpdTex tex[4];
                 u8 unk18A8[8];
                 s32 texReady;
                 EftSpdTrail * __ptr32 __uptr trailHead;
                 EftSpdTrail * __ptr32 __uptr trailTail;
                 EftSpdStreak * __ptr32 __uptr streakHead;
                 EftSpdStreak * __ptr32 __uptr streakTail;
                 u8 unk18C4[0xC];
} EftSpdLineWork;

extern EftSpdLineWork * __ptr32 __uptr gEftSpdLine;

s32 EftSpdLine_SpawnStreakRing(s32 objId, Vec4 *dir, s32 node, s32 count, f32 unused, f32 lifeMin, f32 lifeRange);
void EftSpdLine_Init(void);
void EftSpdLine_Term(void);
void EftSpdLine_Update(void);
void EftSpdLine_Stub(void);
void EftSpdLine_Draw(void);
EftSpdTrail *EftSpdLine_AllocTrail(void);
void EftSpdLine_AddTrail(s32 objId, EftVec pos, EftVec dir);
void EftSpdLine_UpdateTrails(void);
s32 EftSpdLine_StepTrail(EftSpdTrail *p);
void EftSpdLine_DrawTrails(void);
EftSpdStreak *EftSpdLine_AllocStreak(void);
void EftSpdLine_AddStreak(s32 objId, EftVec pos, EftVec tail, EftVec dir, f32 speed, f32 life, f32 width);
void EftSpdLine_UpdateStreaks(void);
s32 EftSpdLine_StepStreak(EftSpdStreak *p);
void EftSpdLine_DrawStreaks(void);
void EftSpdLine_BuildTrailQuad(Vec4 *out, EftSpdTrail *p);
void EftSpdLine_BuildStreakQuad(Vec4 *out, EftSpdStreak *p);
void EftSpdLine_DrawQuad(Vec4 *quad, Mtx44 *mtx, EftSpdTex *tex, f32 r, f32 g, f32 b, f32 a, u8 blend, s32 inView);
void EftSpdLine_UpdateTexture(s32 a, s32 b);







typedef struct EftAura {
                s32 flags;
                u32 altMask;
                s32 fadeA;
                s32 fadeB;
                s32 type;
                s32 unk14;
                s32 colorCount;
                s32 unk1C;
                s32 texCount;
                s32 partsStarted;
                s32 fade;
                s32 burst;
                s32 unk30;
                s32 flameCount;
                f32 alpha;
                f32 burstSpeed;
                f32 burstTime;
                f32 lifeScale;
                f32 level;
                f32 burstLevel;
                f32 unk50;
                f32 unk54;
                f32 unk58;
                f32 unk5C;
                f32 scale;
                u8 unk64[0xC];
                Vec4 pos;
                Vec4 prevPos;
                Vec4 part[10];
                Vec4 partPrev[10];
                Vec4 partEnd[10];
                u8 unk270[0xA0];
                Vec4 unk310;
                Vec4 axis;
                Vec4 sparkPos[12];
                Vec4 colorStart;
                Vec4 colorEnd;
                Vec4 colorAlt[4];
                Vec4 sparkColor[4];
                Vec4 sparkColorAlt[4];
} EftAura;


typedef struct EftAuraFlame {
               s32 flags;


               u8 unk4;
               u8 kind;
               u8 tex;
               u8 objId;
               u8 unk8;
               u8 part;
               u8 flip;
               u8 alt;
               f32 endTime;
               f32 time;
               f32 life;
               f32 scale;
               f32 size;
               f32 stretch;
               f32 sizeRate;
               f32 stretchRate;
               f32 end;
               f32 speed;
               f32 follow;
               f32 power;
               f32 unk3C;
               Vec4 offset;
               Vec4 pos;
               Vec4 color;
               Vec4 colorRate;
               Vec4 dir;
               Vec4 dirStart;
               Vec4 dirTurn;
               Vec4 move;
               struct EftAuraFlame * __ptr32 __uptr next;
               u8 unkC4[0xC];
} EftAuraFlame;


typedef struct EftAuraSpark {
               s32 flags;
               u8 objId;
               u8 emitter;
               u8 kind;
               u8 unk7;
               f32 age;
               f32 life;
               f32 rot;
               f32 rotSpeed;
               f32 size;
               f32 speed;
               f32 follow;
               u8 unk24[0xC];
               Vec4 pos;
               Vec4 offset;
               Vec4 move;
               Vec4 dir;
               Vec4 color;
               Vec4 colorRate;
               Vec4 uv;
               struct EftAuraSpark * __ptr32 __uptr next;
               u8 unkA4[0xC];
} EftAuraSpark;


typedef struct EftAuraPool {
                s32 unk0;
                s32 flameMax;
                s32 sparkMax;
                EftAuraFlame * __ptr32 __uptr flames;
                EftAuraFlame * __ptr32 __uptr flameFree;
                EftAuraFlame * __ptr32 __uptr flameUsed;
                EftAuraSpark * __ptr32 __uptr sparks;
                EftAuraSpark * __ptr32 __uptr sparkFree;
                EftAuraSpark * __ptr32 __uptr sparkUsed;
                s32 flameNext;
                s32 sparkNext;
                u8 unk2C[0x25C];
                s32 sparkTex;
} EftAuraPool;

typedef struct EftAuraCfgFlame {
              u8 unk0;
              s32 node;
              s32 unk8;
} EftAuraCfgFlame;

typedef struct EftAuraCfgSpark {
              s32 kind;
              s32 node;
} EftAuraCfgSpark;


typedef struct EftAuraCfg {
                u8 unk0[0x194];
                f32 fadeInTime;
                f32 fadeOutTime;
                f32 burstHold;
                f32 unk1A0;
                f32 burstSpeed;
                f32 unk1A8;
                f32 unk1AC;
                f32 unk1B0;
                f32 unk1B4;
                f32 sparkFadeIn;
                f32 sparkFadeOut;
                f32 sparkLife;
                f32 sparkLifeRange;
                f32 sparkLifeLong;
                f32 sparkLifeLongRange;
                f32 sparkStep;
                f32 sparkRotSpeed;
                f32 sparkAccel;
                f32 sparkDamp;
                f32 sparkSize[4][2];
                f32 sparkMul[2][2];
                u8 unk210[0x200];
                EftAuraCfgFlame flame[12];
                s32 unk4A0;
                EftAuraCfgSpark spark[12];
} EftAuraCfg;

typedef struct EftAuraPrmKind {
               f32 side[2];
               f32 away[2];
               f32 out[2];
               f32 turn;
               f32 accel;
} EftAuraPrmKind;


typedef struct EftAuraPrm {
                f32 endRatio;
                f32 growRatio;
                f32 startDist;
                f32 sparkRise;
                f32 flameStep;
                f32 lean;
                f32 unk18;
                f32 life[3];
                f32 unk28;
                f32 fadeIn;
                f32 fadeOut;
                f32 speed[6];
                f32 speedRand[3][2];
                f32 stretch[4];
                f32 size[4];
                f32 stretchMul[3];
                f32 sizeMul[3];
                f32 stretchKind[4];
                f32 sizeKind[3];
                f32 unkB8;
                f32 stretchRand[3][3];
                f32 end[3][3];
                EftAuraPrmKind kind[3];
                f32 alpha[2];
                f32 alphaMul[4];
                f32 sparkVel;
                f32 sparkVelAlt;
                f32 sideScale;
                f32 drag;
                f32 speedRef;
                f32 outRise;
} EftAuraPrm;

extern EftAuraPool * __ptr32 __uptr gEftAuraPool;
extern EftAuraCfg * __ptr32 __uptr gEftAuraCfg;
extern EftAuraPrm * __ptr32 __uptr gEftAuraPrm;

void EftAura_GetSparkDir(Vec4 *out, s32 objId);
void EftAura_GetSparkDirAlt(Vec4 *out, s32 objId);
void EftAura_GetFlameSideDir(EftAura *aura, Vec4 *out, s32 objId, f32 power, f32 away, f32 side);
void EftAura_GetFlameDragDir(EftAura *aura, Vec4 *pos, Vec4 *out, s32 objId, s32 part);
void EftAura_GetFlameOutDir(EftAura *aura, Vec4 *out, s32 objId, s32 part, f32 power, f32 amount);
void EftAura_TurnFlame(EftAuraFlame *f, Vec4 *pos, f32 t);
void EftAura_AccelFlame(EftAuraFlame *f, f32 t);
void EftAura_GetPartOffset(EftAura *aura, Vec4 *out, s32 objId, s32 part, f32 radial, f32 vertical);
EftAuraSpark *EftAura_AllocSpark(void);
void EftAura_FreeSparks(s32 objId);
s32 EftAura_SpawnSpark(EftAura *aura, s32 objId, s32 emitter, s32 kind, Vec4 *offset, f32 follow);
void EftAura_SpawnSparks(EftAura *aura, s32 objId, s32 emitter, s32 once);
void EftAura_StepSparks(EftAura *aura, s32 objId);
void EftAura_UpdateSparks(EftAura *aura, s32 objId, s32 *state);
void EftAura_DrawSparks(EftAura *aura, s32 objId, f32 alpha);
EftAuraFlame *EftAura_AllocFlame(void);
s32 EftAura_GetFlameFlags(EftAura *aura, s32 objId, s32 second, s32 alt);
f32 EftAura_GetFlameLife(s32 flags, f32 burst);
f32 EftAura_GetFlameSpeed(s32 flags, s32 objId, f32 level, f32 burst);
f32 EftAura_GetFlameAlpha(EftAura *aura, s32 flags, f32 alpha);
f32 EftAura_GetFlameStretch(EftAuraFlame *f, s32 objId, s32 phase);
f32 EftAura_GetFlameSize(EftAuraFlame *f, s32 objId, s32 phase);
f32 EftAura_GetFlameEnd(EftAuraFlame *f, s32 objId);
s32 EftAura_SpawnFlame(EftAura *aura, s32 objId, s32 part, Vec4 *pos, Vec4 *offset, f32 follow, s32 alt, s32 second);
s32 EftAura_SpawnFlames(EftAura *aura, s32 objId, s32 part, s32 once);
void EftAura_Start(EftAura *aura, s32 *arg, s32 reset);
void EftAura_FreeFlames(s32 objId);
void EftAura_StepFlames(EftAura *aura, s32 objId);
void EftAura_UpdateState(EftAura *aura, s32 objId);
void EftAura_BuildFlameMtx(Mtx44 *out, Vec4 *dir, Vec4 *pos);
# 7 "include/battle/eft_n.h" 2
# 25 "include/battle/eft_n.h"
typedef struct EftAuraArg {
              s32 objId;
              s32 variant;
} EftAuraArg;


typedef struct EftAuraWork {
                s32 flags;

                u32 altMask;
                s32 fadeA;
                s32 fadeB;
                s32 type;
                s32 unk14;
                s32 colorCount;
                s32 texFirst;
                s32 texCount;
                s32 partsStarted;
                s32 fade;
                s32 burst;
                s32 frame;
                s32 flameCount;
                f32 alpha;
                f32 burstSpeed;
                f32 burstTime;
                f32 lifeScale;
                f32 level;
                f32 burstLevel;
                f32 unk50;
                f32 unk54;
                f32 unk58;
                f32 unk5C;
                f32 scale;
                EftAuraArg arg;
                s32 unk6C;
                Vec4 pos;
                Vec4 prevPos;
                Vec4 part[10];
                Vec4 partPrev[10];
                Vec4 partEnd[10];
                Vec4 partRef[10];
                Vec4 unk310;
                Vec4 axis;
                Vec4 sparkPos[12];
                Vec4 colorStart;
                Vec4 colorEnd;
                Vec4 colorAlt[4];
                Vec4 sparkColor[4];
                Vec4 sparkColorAlt[4];
                u64 tex[7];
                s32 sparkState;
                s32 unk50C;
} EftAuraWork;


typedef struct EftNTexEntry {
               u64 tex0;
               u64 unk8;
} EftNTexEntry;

typedef struct EftNTexSet {
                EftNTexEntry entry[32];
                s32 count;
                s32 unk204;
} EftNTexSet;


typedef struct EftAuraTexGroup {
                s32 ready;
                u8 unk4[0x1C];
                s32 * __ptr32 __uptr data;
                s32 unk24;
                EftNTexSet set;
} EftAuraTexGroup;


typedef struct EftAuraMgr {
                s32 count;
                s32 flameMax;
                s32 sparkMax;
                EftAuraFlame * __ptr32 __uptr flames;
                EftAuraFlame * __ptr32 __uptr flameFree;
                EftAuraFlame * __ptr32 __uptr flameUsed;
                EftAuraSpark * __ptr32 __uptr sparks;
                EftAuraSpark * __ptr32 __uptr sparkFree;
                EftAuraSpark * __ptr32 __uptr sparkUsed;
                s32 flameNext;
                s32 sparkNext;
                s32 unk2C;
                EftAuraTexGroup grp[2];
                struct EftNTask * __ptr32 __uptr * __ptr32 __uptr tasks;
                s32 started;
                s32 waitStage;
                void * __ptr32 __uptr data;
} EftAuraMgr;


typedef struct EftAuraColors {
               Vec4 color;
               Vec4 alt[4];
               Vec4 spark[4];
               Vec4 sparkAlt[4];
} EftAuraColors;

typedef struct EftAuraDataPart {
              s32 node;
              s32 nodeEnd;
              s32 nodeRef;
} EftAuraDataPart;



typedef struct EftAuraDataSpark {
              s32 unk0;
              s32 node;
} EftAuraDataSpark;


typedef struct EftAuraData {
                EftAuraPrm prm;
                u8 unk194[0x7C];
                Vec4 corner[2][4];
                Vec4 cornerB[2][4];
                Vec4 uv[4][4];
                EftAuraDataPart part[10];
                s32 fadeNode[6];

                EftAuraDataSpark spark[12];
                u8 unk500[0x10];
                Vec4 color[9][13];
                Vec4 colorB[5][13];
} EftAuraData;

struct EftNTask;

f32 EftAura_GetNodeFade(s32 objId, Vec4 *pos, Vec4 *nodes, f32 scale);
void EftAura_DrawFlames(EftAuraWork *aura, s32 objId, f32 alpha);
void EftAura_UpdateTextures(EftAuraWork *aura);
void EftAura_UpdateLightning(s32 objId);
void EftAura_SetType(EftAuraWork *aura, s32 objId, s32 type, s32 paramFlags);
void EftAura_Setup(EftAuraWork *aura, s32 objId);
void EftAuraTask_Init(struct EftNTask *task, EftAuraArg *arg);
void EftAuraTask_Term(struct EftNTask *task);
void EftAuraTask_Update(struct EftNTask *task);
void EftAuraTask_PostUpdate(struct EftNTask *task);
void EftAuraTask_Reset(struct EftNTask *task);
void EftAuraTask_Draw(struct EftNTask *task);
void EftAuraMgr_Init(struct EftNTask *task);
void EftAuraMgr_Term(void);
void EftAuraMgr_Update(void);
void EftAuraMgr_Stub(void);
s32 EftAura_Request(s32 objId, s32 variant);
s32 EftAura_Stop(s32 objId, s32 variant);
s32 EftAura_Kill(s32 objId);
void EftAura_SetLevel(s32 objId, f32 level);
s32 EftAura_IsVisible(s32 objId);
s32 EftAura_IsBurstRising(s32 objId);
s32 EftAura_StartBurst(s32 objId);
s32 EftAura_EndBurst(s32 objId);
s32 EftAura_PeakBurst(s32 objId);
s32 EftAura_FadeIn(s32 objId);
s32 EftAura_FadeOut(s32 objId);
s32 EftAura_Command(s32 objId, s32 cmd);
void EftAura_Show(s32 objId);
void EftAura_Hide(s32 objId);
void EftAura_MarkModelNew(s32 objId);
s32 EftAura_ChangeType(s32 objId, s32 type, s32 paramFlags);
EftAuraColors *EftAura_GetColors(s32 type, s32 paramFlags);
s32 EftAura_Finish(s32 objId);
s32 EftAura_CommandAlt(s32 objId, s32 cmd);







typedef struct EftBoltSeg {
               s32 flags;

               f32 widthA;
               f32 widthB;
               f32 alphaMax;
               Vec4 pos;
               f32 r;
               f32 g;
               f32 b;
               f32 alpha;
               struct EftBoltSeg * __ptr32 __uptr next;
               u8 unk34[0xC];
} EftBoltSeg;


typedef struct EftBolt {
               EftBoltSeg * __ptr32 __uptr head;
               s32 shown;

               s32 count;
               s32 flags;
               s32 kind;
               s32 nodeA;
               s32 nodeB;
               f32 life;
               f32 follow;
               u8 unk24[0xC];
               Vec4 pos;
               Vec4 unk40;
               Vec4 start;
               Vec4 end;
               Vec4 dir;
               Vec4 normal;
} EftBolt;


typedef struct EftBoltFlash {
               s32 flags;
               s32 nodeA;
               s32 nodeB;
               s32 frame;
               s32 kind;
               f32 life;
               f32 size;
               f32 sizeRate;
               f32 alphaRate;
               f32 follow;
               f32 rot;
               f32 unk2C;
               Vec4 pos;
               Vec4 vel;
               f32 r;
               f32 g;
               f32 b;
               f32 a;
               Vec4 uv;
} EftBoltFlash;


typedef struct EftBoltWork {
                s32 flags;
                s32 objId;
                u8 unk8[8];
                EftBolt bolt[10];
                EftBoltFlash flash[20];
                s32 paramFlags;
                s32 side;
                s32 boltCount;
                s32 orderPos;
                s32 order[4];
                f32 angle[2];
                u64 tex0;
                f32 scale;
                u8 unkEA4[0xC];
} EftBoltWork;


typedef struct EftBoltPair {
               s32 nodeA;
               s32 nodeB;
               f32 length;
               f32 follow;
               f32 followRange;
} EftBoltPair;


typedef struct EftBoltPool {
                s32 unk0;
                s32 segMax;
                EftBoltSeg * __ptr32 __uptr segs;
                s32 segNext;
                u8 unk10[0x258];
                EftNTexSet flashTex;
                struct EftNTask * __ptr32 __uptr * __ptr32 __uptr tasks;
                EftBoltPair * __ptr32 __uptr pairs;
} EftBoltPool;

extern EftBoltPool * __ptr32 __uptr gEftBoltPool;

s32 EftBolt_AllocSegs(EftBolt *bolt, s32 count);
void EftBolt_FreeSegs(EftBolt *bolt);
void EftBolt_Shape(EftBolt *bolt, EftVec start, EftVec end, f32 scale);
s32 EftBolt_Step(EftBolt *bolt, f32 scale);
void EftBolt_Draw(EftBoltWork *work, EftBolt *bolt, f32 alpha);
s32 EftBolt_Start(EftBoltWork *work, EftBolt *bolt, s32 objId, s32 kind, s32 nodeA, s32 nodeB, EftVec dirA,
                  EftVec dirB, f32 length, f32 follow);
void EftBolt_UpdateAll(EftBoltWork *work, s32 objId);
void EftBolt_DrawAll(EftBoltWork *work, f32 alpha);
s32 EftBolt_AddFlash(EftBoltWork *work, s32 kind, s32 nodeA, s32 nodeB, EftVec vel, f32 size, f32 follow);
void EftBolt_UpdateFlashes(EftBoltWork *work, s32 objId);
void EftBolt_DrawFlashes(EftBoltWork *work, f32 alpha);
void EftBolt_Spawn(EftBoltWork *work, s32 objId);
# 7 "/src/port/build/gen/src/src/battle/eft_n.c" 2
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
# 8 "/src/port/build/gen/src/src/battle/eft_n.c" 2
# 25 "/src/port/build/gen/src/src/battle/eft_n.c"
typedef struct EftNBattleWork {
                 u8 unk0[0x19F0];
                 u64 flags;
} EftNBattleWork;


typedef struct EftNView {
                Mtx44 world2view;
                Mtx44 world2view2;
                u8 unk80[0xC0];
                Mtx44 world2screen;
                u8 unk180[0xA0];
                Vec4 pos;
} EftNView;


typedef struct EftNTask {
               u8 flags;
               u8 unk1[0x37];
               void * __ptr32 __uptr work;
} EftNTask;


typedef struct EftNScr {
              u32 x;
              u32 y;
              s32 z;
              s32 w;
} EftNScr;


typedef struct EftNVtx {
               u8 r;
               u8 g;
               u8 b;
               u8 a;
               f32 q;
               f32 s;
               f32 t;
               u64 x : 16;
               u64 y : 16;
               u64 z : 24;
               u64 f : 8;
} EftNVtx;


typedef struct EftNQuadPkt {
               u32 tag;
               OtPrim * __ptr32 __uptr next;
               u32 vif0;
               u32 vif1;
               u64 gif0;
               u64 gif1;
               u64 prim;
               u64 tex0;
               EftNVtx v[4];
} EftNQuadPkt;

extern EftNView * __ptr32 __uptr gBtlCamView;
extern u8 gBattleProf[];
extern void * __ptr32 __uptr gEftAuraTaskList;
extern void * __ptr32 __uptr gEftAuraTaskClass[];





extern s32 Port_Rand(void);
extern void *memset(void *dst, s32 c, u32 n);
extern f32 Port_sqrtf(f32 x);
extern f32 Port_asinf(f32 x);
extern f32 Port_atan2f(f32 y, f32 x);
extern void Vec4_Copy(Vec4 *dst, Vec4 *src);
extern void Vec4_Add(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec4_Sub(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec4_Scale(Vec4 *dst, Vec4 *src, f32 s);
extern void Vec3_Scale(Vec4 *dst, Vec4 *src, f32 s);
extern f32 Vec3_Dot(Vec4 *a, Vec4 *b);
extern void Vec3_Cross(Vec4 *dst, Vec4 *a, Vec4 *b);
extern void Vec3_Normalize(Vec4 *dst, Vec4 *src);
extern f32 Vec3_LengthSq(Vec4 *v);
extern void Mtx_StoreIdentity(Mtx44 *m);
extern void Mtx_MulVec4(Vec4 *dst, Mtx44 *m, Vec4 *src);
extern void Mtx_RotateZ(Mtx44 *dst, Mtx44 *src, f32 angle);
extern void Mtx_RotateX(Mtx44 *dst, Mtx44 *src, f32 angle);
extern void Mtx_RotateY(Mtx44 *dst, Mtx44 *src, f32 angle);
extern void Vu0Cur_Push(void);
extern void Vu0Cur_LoadMtx(Mtx44 *m);
extern void Vu0Cur_Pop(void);
extern s32 Vu0Cur_ProjectPoint(EftNScr *out, Vec4 *pos);
extern void IVec4_Set(s32 *out, s32 x, s32 y, s32 z, s32 w);
extern void EftSpr_DrawRot(u8 r, u8 g, u8 b, u8 a, f32 x, f32 y, f32 z, f32 u0, f32 v0, f32 u1, f32 v1, f32 rot,
                          s32 t0, s32 t1, s32 w, s32 h, s32 s0, u32 size, s32 s2, s32 s3, void *tex);
extern void BtlTask_SetDead(EftNTask *task);
extern u64 EftVram_AddTex(EftNTexEntry *tex, s32 a, s32 b);
extern u64 EftVram_AddImage(EftNTexEntry *tex, s32 a, s32 b);
extern u64 EftVram_AddClut(EftNTexEntry *tex);
extern void EftTexSet_Load32(EftNTexSet *set, s32 *data);
extern void EftBolt_Enable(s32 objId);
extern void EftBolt_Disable(s32 objId);
extern s32 EftGlow_IsActive(s32 objId);
extern void Dbg_ProfMark(void *prof);
extern void Dbg_ProfColor(void *prof, u32 color);
extern EftNBattleWork *Battle_GetWork(void);
extern s32 BtlPool_GetCurrent(void);
extern void *BtlPool_Alloc(s32 slot, s32 size);
extern void BtlPool_Free(s32 slot, void *ptr);
extern s32 *BtlScene_GetCommonEntry(s32 idx);
extern s32 BtlScene_GetCharCount(void);
extern s32 BtlScene_IsStageFlagOn(void);
extern s32 BtlStage_IsReady(void);
extern void *BtlTask_CreateChildList(EftNTask *task, s32 count, s32 workSize);
extern EftNTask *BtlTaskList_AddTail(void *list, void *cls, void *arg);
extern s32 BtlCharApi_ObjGetParamFlags0(s32 objId);
extern s32 BtlCharApi_GetAuraType(s32 objId);
extern f32 BtlCharApi_GetHeight(s32 objId);
extern void BtlCharApi_GetNodePos(s32 objId, s32 node, Vec4 *out);
extern s32 BtlCharApi_IsModelNew(s32 objId);
extern s32 BtlCharApi_IsHidden(s32 objId);
extern s32 BtlCharApi_IsCamShown(s32 objId);
extern s32 BtlCharApi_ObjTestFlagBit21(s32 objId);
extern s32 BtlCharApi_IsInTechnique(s32 objId);
extern s32 BtlCharApi_IsInRushSequence(s32 objId);



f32 EftAura_GetNodeFade(s32 objId, Vec4 *pos, Vec4 *nodes, f32 scale) {
    Vec4 d;
    f32 best[2] = { (-0x800000p-23f), (-0x800000p-23f) };
    f32 dist;
    f32 ratio;
    f32 limit;
    s32 i;

    dist = 0x0p0f;
    ratio = 0x800000p-23f;
    for (i = 0; i < 7; i++) {
        Vec4_Sub(&d, pos, &nodes[i]);
        if (i == 0) {
            dist = Vec3_LengthSq(&d);
        } else {
            f32 t = Vec3_LengthSq(&d);
            if (t < dist) {
                dist = t;
            }
        }
        if (best[0] < 0x0p0f) {
            best[0] = dist;
        } else if (best[1] < 0x0p0f) {
            if (dist < best[0]) {
                best[1] = best[0];
                best[0] = dist;
            } else {
                best[1] = dist;
            }
        } else if (dist < best[0]) {
            best[1] = best[0];
            best[0] = dist;
        } else if (dist < best[1]) {
            best[1] = dist;
        }
    }
    best[0] = Port_sqrtf(best[0]);
    best[1] = Port_sqrtf(best[1]);
    dist = best[0] * gEftAuraPrm->unk18 + best[1] * (0x800000p-23f - gEftAuraPrm->unk18);
    limit = scale * 0x900000p-21f;
    if (dist < limit) {
        ratio = dist / limit;
        limit = ratio * ratio;
        limit *= ratio;
        ratio = limit * limit;
    }
    return ratio * 0x800000p-24f + 0x800000p-24f;
}
# 215 "/src/port/build/gen/src/src/battle/eft_n.c"
static inline s32 EftAura_FlameFlagInl(EftAuraFlame *f, u32 bit) {
    if (f->flags & bit) {
        return 1;
    }
    return 0;
}

static inline s32 EftAura_WorkFlagInl(EftAuraWork *aura, u32 bit) {
    if (aura->flags & bit) {
        return 1;
    }
    return 0;
}


static inline void EftAura_OtAdd(OtPrim *p, s32 z, s32 layer) {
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

void EftAura_DrawFlames(EftAuraWork *aura, s32 objId, f32 alpha) {
    extern int UiAura52(int,int);
    int master52=aura->type==5&&UiAura52(objId,0)==5;
    Mtx44 mtx;
    Vec4 * __ptr32 __uptr corner[2];
    Vec4 * __ptr32 __uptr uv[4];
    Vec4 st[4];
    Vec4 dir;
    Vec4 ndir;
    Vec4 p;
    Vec4 c;
    Vec4 camFwd;
    Vec4 away;
    u8 rgb[3];
    EftNScr scr[4];
    f32 fade[4];
    u8 al[4];
    Vec4 node[7];
    EftNTexSet * __ptr32 __uptr sparkTex;
    s32 clipped;
    EftAuraFlame * __ptr32 __uptr f;
    EftAuraFlame * __ptr32 __uptr * __ptr32 __uptr link;
    EftNQuadPkt * __ptr32 __uptr pkt;
    s32 i;
    s32 z;
    f32 a;
    f32 w;
    f32 h;
    f32 d;

    camFwd.x = gBtlCamView->world2view2.m[0][2];
    camFwd.y = gBtlCamView->world2view2.m[1][2];
    camFwd.z = gBtlCamView->world2view2.m[2][2];
    camFwd.w = 0x800000p-23f;
    sparkTex = &((EftAuraMgr * __ptr32 __uptr )gEftAuraPool)->grp[1].set;
    if (aura->flags & 0x80) {
        corner[0] = ((EftAuraData * __ptr32 __uptr )gEftAuraCfg)->cornerB[0];
        corner[1] = ((EftAuraData * __ptr32 __uptr )gEftAuraCfg)->cornerB[1];
    } else {
        corner[0] = ((EftAuraData * __ptr32 __uptr )gEftAuraCfg)->corner[0];
        corner[1] = ((EftAuraData * __ptr32 __uptr )gEftAuraCfg)->corner[1];
    }
    uv[0] = ((EftAuraData * __ptr32 __uptr )gEftAuraCfg)->uv[0];
    uv[1] = ((EftAuraData * __ptr32 __uptr )gEftAuraCfg)->uv[1];
    uv[2] = ((EftAuraData * __ptr32 __uptr )gEftAuraCfg)->uv[2];
    uv[3] = ((EftAuraData * __ptr32 __uptr )gEftAuraCfg)->uv[3];
    for (i = 0; i < 7; i++) {
        BtlCharApi_GetNodePos(objId, ((EftAuraData * __ptr32 __uptr )gEftAuraCfg)->fadeNode[i], &node[i]);
    }
    a = aura->alpha * aura->unk50 * alpha;
    Dbg_ProfMark(gBattleProf);
    for (link = &((EftAuraMgr * __ptr32 __uptr )gEftAuraPool)->flameUsed; *link != 0; link = &f->next) {
        f = *link;
        if (f->objId != objId) {
            continue;
        }
        dir.x = f->dir.x;
        clipped = 0;
        dir.y = f->dir.y;
        dir.z = f->dir.z;
        dir.w = 0x800000p-23f;
        if (((EftAuraData * __ptr32 __uptr )gEftAuraCfg)->part[f->part].nodeRef >= 0) {
            d = __builtin_fabsf(Vec3_Dot(&camFwd, &dir));
            Vec4_Sub(&away, &aura->partRef[f->part], &aura->pos);
            away.y = 0x0p0f;
            Vec3_Normalize(&away, &away);
            dir.x += away.x * d * 0x800000p-24f;
            dir.z += away.z * d * 0x800000p-24f;
        }
        Vec3_Normalize(&ndir, &dir);
        {
     extern int rear701(int,Vec4*);
     Vec4 source=f->pos,eye;
     if(rear701(objId,&eye)){
      Vec4 head,axis,v;BtlCharApi_GetNodePos(objId,46,&head);
      Vec4_Sub(&axis,&head,&eye);Vec3_Normalize(&axis,&axis);
      Vec4_Sub(&v,&source,&head);
      float depth=Vec3_Dot(&v,&axis);
      float screen=Vec3_Dot(&v,&v)-depth*depth;
      if(depth<2.f&&screen<196.f){
       float w=screen<64.f?1.f:(196.f-screen)/132.f;
       float shift=(3.f-depth)*w*w*(3-2*w);
       source.x+=axis.x*shift;source.y+=axis.y*shift;source.z+=axis.z*shift;
      }
     }
     EftAura_BuildFlameMtx(&mtx,&ndir,&source);
   }
        w = f->stretch * f->scale * aura->unk58;
        h = f->size * f->scale * aura->unk58;
        for (i = 0; i < 4; i++) {
            c.x = corner[f->unk4][i].x * w;
            c.y = corner[f->unk4][i].y * f->scale;
            c.z = corner[f->unk4][i].z * h;
            c.w = 0x800000p-23f;
            if (i >= 2) {
                c.z *= f->end;
            }
            Mtx_MulVec4(&p, &mtx, &c);
            Vu0Cur_ProjectPoint(&scr[i], &p);
            if (scr[i].x > 0xFFF0) {
                clipped = 1;
                break;
            }
            if (scr[i].y > 0xFFF0) {
                clipped = 1;
                break;
            }
            if (scr[i].z < 0) {
                clipped = 1;
                break;
            }
            Vec4_Scale(&st[i], &uv[f->unk4 * 2 + f->flip][i], 0x800000p-23f / (f32)scr[i].w);
            fade[i] = EftAura_GetNodeFade(f->objId, &p, node, aura->scale);
            if (i < 2) {
                fade[i] *= 0xccccccp-27f;
            }
        }
        if (clipped) {
            continue;
        }
        z = (scr[0].z + scr[1].z + scr[2].z + scr[3].z) >> 10;
        rgb[0] = (u32)(f->color.x * 0xff0000p-16f);
        rgb[1] = (u32)(f->color.y * 0xff0000p-16f);
        rgb[2] = (u32)(f->color.z * 0xff0000p-16f);extern int purple6127(int);if(purple6127(objId)){rgb[0]=176;rgb[1]=28;rgb[2]=250;}
        for (i = 0; i < 4; i++) {
            al[i] = (u32)(fade[i] * (f->color.w * 0xff0000p-16f * a));
        }
        if (EftAura_FlameFlagInl(f, 0x800)) {
            continue;
        }
        pkt = (EftNQuadPkt * __ptr32 __uptr )gOtCur;
        gOtCur = (u32 * __ptr32 __uptr )(pkt + 1);
        if (pkt == 0) {
            return;
        }
        pkt->prim = 0x5C;
        pkt->tag = 0x20000008;
        pkt->vif0 = 0x10000000;
        pkt->vif1 = 0x50000008;
        pkt->gif0 = 0xE400000000008001;
        pkt->gif1 = 0x42142142142160;
        pkt->next = 0;
        /* Use the existing flame mask. Keep the tint of each strand
           for its lifetime, with a white core and a cooler edge. */
        if(master52){
            int tone=(f->part+f->flip*3+f->unk4*2)%5;
            rgb[0]=tone==0?205:tone==1?184:76;
            rgb[1]=tone==0?221:tone==1?68:114;
            rgb[2]=255;
            for(i=0;i<4;i++){int alpha52=(int)(al[i]*2.35f);al[i]=alpha52>255?255:alpha52;}
        }
        pkt->v[0].r = rgb[0];
        pkt->v[0].g = rgb[1];
        pkt->v[0].b = rgb[2];
        pkt->v[0].a = al[0];
        pkt->v[0].q = st[0].z;
        pkt->v[1].r = rgb[0];
        pkt->v[1].g = rgb[1];
        pkt->v[1].b = rgb[2];
        pkt->v[1].a = al[1];
        pkt->v[1].q = st[1].z;
        pkt->v[2].r = rgb[0];
        pkt->v[2].g = rgb[1];
        pkt->v[2].b = rgb[2];
        pkt->v[2].a = al[2];
        pkt->v[2].q = st[2].z;
        pkt->v[3].r = rgb[0];
        pkt->v[3].g = rgb[1];
        pkt->v[3].b = rgb[2];
        pkt->v[3].a = al[3];
        pkt->v[3].q = st[3].z;
        pkt->v[0].s = st[0].x;
        pkt->v[0].t = st[0].y;
        pkt->v[1].s = st[1].x;
        pkt->v[1].t = st[1].y;
        pkt->v[2].s = st[2].x;
        pkt->v[2].t = st[2].y;
        pkt->v[3].s = st[3].x;
        pkt->v[3].t = st[3].y;
        pkt->v[0].x = scr[0].x;
        pkt->v[0].y = scr[0].y;
        pkt->v[0].z = scr[0].z;
        pkt->v[0].f = 0xFF;
        pkt->v[1].x = scr[1].x;
        pkt->v[1].y = scr[1].y;
        pkt->v[1].z = scr[1].z;
        pkt->v[1].f = 0xFF;
        pkt->v[2].x = scr[2].x;
        pkt->v[2].y = scr[2].y;
        pkt->v[2].z = scr[2].z;
        pkt->v[2].f = 0xFF;
        pkt->v[3].x = scr[3].x;
        pkt->v[3].y = scr[3].y;
        pkt->v[3].z = scr[3].z;
        pkt->v[3].f = 0xFF;
        if (EftAura_FlameFlagInl(f, 0x800)) {
            pkt->tex0 = sparkTex->entry[0].tex0;
        } else if (EftAura_WorkFlagInl(aura, 0x80)) {
            pkt->tex0 = aura->tex[f->tex + 1];
        } else {
            pkt->tex0 = aura->tex[0];
        }
        if (BtlScene_IsStageFlagOn()) {
            EftAura_OtAdd((OtPrim * __ptr32 __uptr )pkt, z, 1);
        } else {
            EftAura_OtAdd((OtPrim * __ptr32 __uptr )pkt, z, f->alt);
        }
    }
    Dbg_ProfColor(gBattleProf, 0x8000FFFF);
}


void EftAura_UpdateTextures(EftAuraWork *aura) {
    EftNTexSet * __ptr32 __uptr set = &((EftAuraMgr * __ptr32 __uptr )gEftAuraPool)->grp[0].set;
    s32 * __ptr32 __uptr ready;
    u64 base;
    s32 i;

    if (aura->flags & 0x80) {
        base = EftVram_AddImage(&set->entry[8], 1, 0);
        for (i = aura->texFirst; i < aura->texFirst + aura->texCount; i++) {
            ((EftAuraWork * __ptr32 __uptr )((u8 * __ptr32 __uptr )aura + 8))->tex[i - aura->texFirst] = base | ((u64)EftVram_AddClut(&set->entry[i]) << 37);
        }
    } else {
        aura->tex[0] = EftVram_AddImage(&set->entry[0], 1, 0);
        aura->tex[0] |= (u64)EftVram_AddClut(&set->entry[aura->type]) << 37;
    }
    ready = &((EftAuraMgr * __ptr32 __uptr )gEftAuraPool)->grp[1].ready;
    if (!*ready) {
        set = &((EftAuraMgr * __ptr32 __uptr )gEftAuraPool)->grp[1].set;
        for (i = 0; i < set->count; i++) {
            set->entry[i].tex0 = EftVram_AddTex(&set->entry[i], 1, 0);
        }
        *ready = 1;
    }
}


void EftAura_UpdateLightning(s32 objId) {
    s32 flags=BtlCharApi_ObjGetParamFlags0(objId);

    {extern void Port_Beta8Ssj4TraceAura(int,int);Port_Beta8Ssj4TraceAura(objId,flags);}

    if (flags & 0xC) {
        EftBolt_Enable(objId);
    } else {
        EftBolt_Disable(objId);
    }
}


static void Port_EftAuraRefreshLightning(s32 objId,s32 started,s32 modelNew){
    extern int Port_Beta8Ssj4Object(int);


    if(!started||modelNew||Port_Beta8Ssj4Object(objId))EftAura_UpdateLightning(objId);
}
# 489 "/src/port/build/gen/src/src/battle/eft_n.c"
static inline void EftAura_LoadColors(EftAuraWork *aura, s32 alt, s32 multi) {
    s32 i;
    s32 j;

    if (multi) {
        Vec4_Scale(&aura->colorStart, &((EftAuraData * __ptr32 __uptr )gEftAuraCfg)->colorB[alt][0], 0x808080p-31f);
        Vec4_Scale(&aura->colorEnd, &((EftAuraData * __ptr32 __uptr )gEftAuraCfg)->colorB[alt][0], 0x808080p-31f);
        aura->colorEnd.w = 0x0p0f;
    } else {
        Vec4_Scale(&aura->colorStart, &((EftAuraData * __ptr32 __uptr )gEftAuraCfg)->color[aura->type][0], 0x808080p-31f);
        Vec4_Scale(&aura->colorEnd, &((EftAuraData * __ptr32 __uptr )gEftAuraCfg)->color[aura->type][0], 0x808080p-31f);
        aura->colorEnd.w = 0x0p0f;
    }
    for (i = 0; i < 4; i++) {
        if (aura->flags & 0x80) {
            Vec4_Scale(&aura->colorAlt[i], &((EftAuraData * __ptr32 __uptr )gEftAuraCfg)->colorB[alt][1 + i], 0x808080p-31f);
            Vec4_Scale(&aura->sparkColor[i], &((EftAuraData * __ptr32 __uptr )gEftAuraCfg)->colorB[alt][5 + i], 0x808080p-31f);
            Vec4_Scale(&aura->sparkColorAlt[i], &((EftAuraData * __ptr32 __uptr )gEftAuraCfg)->colorB[alt][9 + i], 0x808080p-31f);
        } else {
            if (aura->type < 8) {
                j = 0;
            } else {
                j = i;
            }
            Vec4_Scale(&aura->colorAlt[i], &((EftAuraData * __ptr32 __uptr )gEftAuraCfg)->color[aura->type][1 + j], 0x808080p-31f);
            Vec4_Scale(&aura->sparkColor[i], &((EftAuraData * __ptr32 __uptr )gEftAuraCfg)->color[aura->type][5 + j], 0x808080p-31f);
            Vec4_Scale(&aura->sparkColorAlt[i], &((EftAuraData * __ptr32 __uptr )gEftAuraCfg)->color[aura->type][9 + j], 0x808080p-31f);
        }
    }
    alt = 0;
}

void EftAura_SetType(EftAuraWork *aura, s32 objId, s32 type, s32 paramFlags) {
    s32 alt = 0;
    s32 multi;

    extern int UiAura52(int,int);type=UiAura52(objId,type);
    aura->flags &= ~0x80;
    if ((u32)(type - 8) < 3) {
        aura->flags |= 0x80;
        aura->texFirst = 8;
        aura->texCount = 2;
    }
    switch (type) {
    case 8:
        aura->texFirst = 8;
        aura->texCount = 2;
        break;
    case 9:
        aura->texFirst = 10;
        aura->texCount = 2;
        alt = 2;
        break;
    case 10:
        aura->texFirst = 12;
        aura->texCount = 2;
        alt = 3;
        break;
    }
    aura->type = type;
    aura->unk14 = type;
    aura->colorCount = 1;
    if (aura->flags & 0x80) {
        aura->colorCount = 2;
    }
    multi = aura->flags & 0x80;
    EftAura_LoadColors(aura, alt, multi);
}


void EftAura_Setup(EftAuraWork *aura, s32 objId) {
    s32 flags = BtlCharApi_ObjGetParamFlags0(objId);

    ({ __auto_type __r2l1 = (flags); __auto_type __r2l2 = (BtlCharApi_GetAuraType(objId)); __auto_type __r2l3 = (objId); __auto_type __r2l4 = (aura); EftAura_SetType(__r2l4, __r2l3, __r2l2, __r2l1); });
    aura->scale = BtlCharApi_GetHeight(objId) / 0x9accccp-19f;
    if (aura->scale < 0xb33333p-24f) {
        aura->scale = 0xb33333p-24f;
    }

    aura->scale *= FxAura(objId,BtlCharApi_GetChara(objId))*Port_Beta8ChargeScale(objId);
    {extern int Port_StoryExecutionAura(int);if(Port_StoryExecutionAura(objId))aura->scale*=0xccccccp-25f;}
    {extern int Port_StoryRescueAura(int);if(Port_StoryRescueAura(objId))aura->scale*=0x8cccccp-24f;}

}


void EftAuraTask_Init(EftNTask *task, EftAuraArg *arg) {
    EftAuraWork * __ptr32 __uptr aura = task->work;

    memset(aura, 0, sizeof(EftAuraWork));
    aura->arg = *arg;
    aura->level = 0x800000p-23f;
    aura->alpha = 0x0p0f;
    aura->flags |= 8;
    aura->partsStarted = 0;
    aura->flameCount = 0;
    EftAura_Setup(aura, arg->objId);
    EftAura_Start((EftAura * __ptr32 __uptr )aura, (s32 * __ptr32 __uptr )arg, 1);
}


void EftAuraTask_Term(EftNTask *task) {
    EftAuraWork * __ptr32 __uptr aura = task->work;
    s32 * __ptr32 __uptr objId;

    aura->flags = 0;
    objId = &aura->arg.objId;
    EftAura_FreeFlames(*objId);
    EftAura_FreeSparks(*objId);
    ((EftAuraMgr * __ptr32 __uptr )gEftAuraPool)->tasks[*objId] = 0;
}



void EftAuraTask_Update(EftNTask *task) {
    EftAuraWork * __ptr32 __uptr aura = task->work;
    s32 * __ptr32 __uptr objId = &aura->arg.objId;
    s32 i;

    if (BtlCharApi_IsModelNew(*objId)) {
        aura->flags |= 0x40;
    }
    EftAura_Setup(aura, *objId);
    aura->flags &= ~0x40;
    if (!(Battle_GetWork()->flags & 0x100)) {
        for (i = 0; i < 12; i++) {
            BtlCharApi_GetNodePos(*objId, ((EftAuraData * __ptr32 __uptr )gEftAuraCfg)->spark[i].node, &aura->sparkPos[i]);
        }
        BtlCharApi_GetNodePos(*objId, 3, &aura->pos);
        BtlCharApi_GetNodePos(*objId, 0x30, &aura->unk310);
        BtlCharApi_GetNodePos(*objId, 0x11, &aura->axis);
        for (i = 0; i < 10; i++) {
            BtlCharApi_GetNodePos(*objId, ((EftAuraData * __ptr32 __uptr )gEftAuraCfg)->part[i].node, &aura->part[i]);
        }
        for (i = 0; i < 10; i++) {
            BtlCharApi_GetNodePos(*objId, ((EftAuraData * __ptr32 __uptr )gEftAuraCfg)->part[i].nodeEnd, &aura->partEnd[i]);
        }
        for (i = 0; i < 10; i++) {
            BtlCharApi_GetNodePos(*objId, ((EftAuraData * __ptr32 __uptr )gEftAuraCfg)->part[i].nodeRef, &aura->partRef[i]);
        }
        if (aura->flags & 8) {
            Vec4_Copy(&aura->prevPos, &aura->pos);
            for (i = 0; i < 10; i++) {
                Vec4_Copy(&aura->partPrev[i], &aura->part[i]);
            }
            aura->flags &= ~8;
        }
        EftAura_UpdateState((EftAura * __ptr32 __uptr )aura, *objId);
        EftAura_UpdateSparks((EftAura * __ptr32 __uptr )aura, *objId, &aura->sparkState);
        Vec4_Copy(&aura->prevPos, &aura->pos);
        for (i = 0; i < 10; i++) {
            Vec4_Copy(&aura->partPrev[i], &aura->part[i]);
        }
        aura->frame++;
    }
    if (aura->flags & 2) {
        BtlTask_SetDead(task);
    } else {
        EftAura_UpdateTextures(aura);
    }
}


void EftAuraTask_PostUpdate(EftNTask *task) {
    if (Battle_GetWork()->flags & 0x100) {
    }
}


void EftAuraTask_Reset(EftNTask *task) {
    BtlTask_SetDead(task);
}



void EftAuraTask_Draw(EftNTask *task) {
    f32 alpha = 0x800000p-23f;
    EftAuraWork * __ptr32 __uptr aura = task->work;
    s32 * __ptr32 __uptr objId = &aura->arg.objId;

    if (BtlCharApi_IsHidden(*objId)) {
        return;
    }
    if (aura->flags & 4) {
        return;
    }
    if (BtlCharApi_IsCamShown(*objId) && BtlCharApi_ObjTestFlagBit21(*objId)) {
        alpha = 0x999999p-25f;
    }
    if (BtlCharApi_IsInTechnique(*objId)) {
        return;
    }
    if (BtlCharApi_IsInRushSequence(*objId)) {
        return;
    }
    if (EftGlow_IsActive(*objId)) {
        return;
    }
    if (aura->flags & 0x20) {
        return;
    }
    Vu0Cur_Push();
    Vu0Cur_LoadMtx(&gBtlCamView->world2screen);
    extern float chargeReadability(int);extern int purple6127(int);
    Vec4 ca=aura->colorStart,cb=aura->colorEnd;
    if(purple6127(*objId)){aura->colorStart.x=.72f;aura->colorStart.y=.10f;aura->colorStart.z=1.f;aura->colorEnd.x=.37f;aura->colorEnd.y=.02f;aura->colorEnd.z=.84f;}
    EftAura_DrawFlames(aura,*objId,alpha*chargeReadability(*objId));aura->colorStart=ca;aura->colorEnd=cb;
    Vu0Cur_Pop();
}



void EftAuraMgr_Init(EftNTask *task) {
    s32 i;

    gEftAuraPool = ({ __auto_type __r2l5 = (sizeof(EftAuraMgr)); __auto_type __r2l6 = (BtlPool_GetCurrent()); BtlPool_Alloc(__r2l6, __r2l5); });
    memset(gEftAuraPool, 0, sizeof(EftAuraMgr));
    ((EftAuraMgr * __ptr32 __uptr )gEftAuraPool)->count = BtlScene_GetCharCount();
    ((EftAuraMgr * __ptr32 __uptr )gEftAuraPool)->flameMax = ((EftAuraMgr * __ptr32 __uptr )gEftAuraPool)->count * 50;
    ((EftAuraMgr * __ptr32 __uptr )gEftAuraPool)->sparkMax = ((EftAuraMgr * __ptr32 __uptr )gEftAuraPool)->count * 18;
    ((EftAuraMgr * __ptr32 __uptr )gEftAuraPool)->flameFree = 0;
    ((EftAuraMgr * __ptr32 __uptr )gEftAuraPool)->flameUsed = 0;
    ((EftAuraMgr * __ptr32 __uptr )gEftAuraPool)->flameNext = 0;
    ((EftAuraMgr * __ptr32 __uptr )gEftAuraPool)->flames = ({ __auto_type __r2l7 = (((EftAuraMgr * __ptr32 __uptr )gEftAuraPool)->flameMax * sizeof(EftAuraFlame)); __auto_type __r2l8 = (BtlPool_GetCurrent()); BtlPool_Alloc(__r2l8, __r2l7); });
    memset(((EftAuraMgr * __ptr32 __uptr )gEftAuraPool)->flames, 0, ((EftAuraMgr * __ptr32 __uptr )gEftAuraPool)->flameMax * sizeof(EftAuraFlame));
    ((EftAuraMgr * __ptr32 __uptr )gEftAuraPool)->sparkFree = 0;
    ((EftAuraMgr * __ptr32 __uptr )gEftAuraPool)->sparkUsed = 0;
    ((EftAuraMgr * __ptr32 __uptr )gEftAuraPool)->sparkNext = 0;
    ((EftAuraMgr * __ptr32 __uptr )gEftAuraPool)->sparks = ({ __auto_type __r2l9 = (((EftAuraMgr * __ptr32 __uptr )gEftAuraPool)->sparkMax * sizeof(EftAuraSpark)); __auto_type __r2l10 = (BtlPool_GetCurrent()); BtlPool_Alloc(__r2l10, __r2l9); });
    memset(((EftAuraMgr * __ptr32 __uptr )gEftAuraPool)->sparks, 0, ((EftAuraMgr * __ptr32 __uptr )gEftAuraPool)->sparkMax * sizeof(EftAuraSpark));
    ((EftAuraMgr * __ptr32 __uptr )gEftAuraPool)->tasks = ({ __auto_type __r2l11 = (((EftAuraMgr * __ptr32 __uptr )gEftAuraPool)->count * 4); __auto_type __r2l12 = (BtlPool_GetCurrent()); BtlPool_Alloc(__r2l12, __r2l11); });
    memset(((EftAuraMgr * __ptr32 __uptr )gEftAuraPool)->tasks, 0, ((EftAuraMgr * __ptr32 __uptr )gEftAuraPool)->count * 4);
    ((EftAuraMgr * __ptr32 __uptr )gEftAuraPool)->grp[0].data = BtlScene_GetCommonEntry(3);
    ((EftAuraMgr * __ptr32 __uptr )gEftAuraPool)->grp[1].data = BtlScene_GetCommonEntry(2);
    for (i = 0; i < 2; i++) {
        EftTexSet_Load32(&((EftAuraMgr * __ptr32 __uptr )gEftAuraPool)->grp[i].set, ((EftAuraMgr * __ptr32 __uptr )gEftAuraPool)->grp[i].data);
    }
    ((EftAuraMgr * __ptr32 __uptr )gEftAuraPool)->data = BtlScene_GetCommonEntry(1);
    gEftAuraPrm = (EftAuraPrm * __ptr32 __uptr )(gEftAuraCfg = ((EftAuraMgr * __ptr32 __uptr )gEftAuraPool)->data);
    for (i = 0; i < ((EftAuraMgr * __ptr32 __uptr )gEftAuraPool)->count; i++) {
        ((EftAuraMgr * __ptr32 __uptr )gEftAuraPool)->tasks[i] = 0;
    }
    gEftAuraTaskList = BtlTask_CreateChildList(task, ((EftAuraMgr * __ptr32 __uptr )gEftAuraPool)->count, sizeof(EftAuraWork));
}


void EftAuraMgr_Term(void) {
    ({ __auto_type __r2l13 = (((EftAuraMgr * __ptr32 __uptr )gEftAuraPool)->tasks); __auto_type __r2l14 = (BtlPool_GetCurrent()); BtlPool_Free(__r2l14, __r2l13); });
    ({ __auto_type __r2l15 = (((EftAuraMgr * __ptr32 __uptr )gEftAuraPool)->flames); __auto_type __r2l16 = (BtlPool_GetCurrent()); BtlPool_Free(__r2l16, __r2l15); });
    ({ __auto_type __r2l17 = (((EftAuraMgr * __ptr32 __uptr )gEftAuraPool)->sparks); __auto_type __r2l18 = (BtlPool_GetCurrent()); BtlPool_Free(__r2l18, __r2l17); });
    ({ __auto_type __r2l19 = (gEftAuraPool); __auto_type __r2l20 = (BtlPool_GetCurrent()); BtlPool_Free(__r2l20, __r2l19); });
    gEftAuraPool = 0;
}



void EftAuraMgr_Update(void) {
    s32 i;

    for (i = 0; i < 2; i++) {
        ((EftAuraMgr * __ptr32 __uptr )gEftAuraPool)->grp[i].ready = 0;
    }
    if (!BtlStage_IsReady()) {
        ((EftAuraMgr * __ptr32 __uptr )gEftAuraPool)->waitStage = 1;
    }
    if (((EftAuraMgr * __ptr32 __uptr )gEftAuraPool)->waitStage) {
        if (BtlStage_IsReady()) {
            ((EftAuraMgr * __ptr32 __uptr )gEftAuraPool)->started = 0;
            ((EftAuraMgr * __ptr32 __uptr )gEftAuraPool)->waitStage = 0;
        }
    }
    for (i = 0; i < ((EftAuraMgr * __ptr32 __uptr )gEftAuraPool)->count; i++) {

        ({ __auto_type __r2l21 = (BtlCharApi_IsModelNew(i)); __auto_type __r2l22 = (((EftAuraMgr * __ptr32 __uptr )gEftAuraPool)->started); __auto_type __r2l23 = (i); Port_EftAuraRefreshLightning(__r2l23, __r2l22, __r2l21); });





    }
    ((EftAuraMgr * __ptr32 __uptr )gEftAuraPool)->started = 1;
}


void EftAuraMgr_Stub(void) {
}



s32 EftAura_Request(s32 objId, s32 variant) {
    EftAuraArg arg;
    EftNTask * __ptr32 __uptr task;
    EftAuraWork * __ptr32 __uptr aura;

    if (((EftAuraMgr * __ptr32 __uptr )gEftAuraPool)->tasks[objId] == 0) {
        arg.objId = objId;
        arg.variant = variant;
        task = BtlTaskList_AddTail(gEftAuraTaskList, gEftAuraTaskClass, &arg);
        if (task != 0) {
            ((EftAuraMgr * __ptr32 __uptr )gEftAuraPool)->tasks[objId] = task;
        } else {
            return 0;
        }
    } else {
        aura = ((EftAuraMgr * __ptr32 __uptr )gEftAuraPool)->tasks[objId]->work;
        aura->arg.variant = variant;
        EftAura_Start((EftAura * __ptr32 __uptr )aura, (s32 * __ptr32 __uptr )&aura->arg, 0);
    }
    return 1;
}



s32 EftAura_Stop(s32 objId, s32 variant) {
    EftNTask * __ptr32 __uptr task = ((EftAuraMgr * __ptr32 __uptr )gEftAuraPool)->tasks[objId];
    EftAuraWork * __ptr32 __uptr aura;

    if (task != 0) {
        aura = task->work;
        if (!(aura->flags & 1)) {
            return 0;
        }
        if (aura->fade == 3) {
            return 0;
        }
        if (variant == 0) {
            if (!(aura->flags & 0x20)) {
                aura->fade = 3;
                aura->burst = 0;
                aura->burstTime = 0x0p0f;
            }
        } else {
            if (aura->flags & 0x20) {
                aura->flags &= ~0x20;
            }
        }
    }
    return 1;
}


s32 EftAura_Kill(s32 objId) {
    EftNTask * __ptr32 __uptr task = ((EftAuraMgr * __ptr32 __uptr )gEftAuraPool)->tasks[objId];
    EftAuraWork * __ptr32 __uptr aura;

    if (task != 0) {
        aura = task->work;
        if (!(aura->flags & 1)) {
            return 0;
        }
        aura->flags = 2;
    }
    return 1;
}


void EftAura_SetLevel(s32 objId, f32 level) {
    EftNTask * __ptr32 __uptr task;

    if (gEftAuraPool != 0) {
        task = ((EftAuraMgr * __ptr32 __uptr )gEftAuraPool)->tasks[objId];
        if (task != 0) {
            ((EftAuraWork * __ptr32 __uptr )task->work)->level = level;
        }
    }
}


s32 EftAura_IsVisible(s32 objId) {
    s32 ret = 0;
    EftNTask * __ptr32 __uptr task;
    EftAuraWork * __ptr32 __uptr aura;

    if (gEftAuraPool == 0) {
        return 0;
    }
    task = ((EftAuraMgr * __ptr32 __uptr )gEftAuraPool)->tasks[objId];
    if (task != 0) {
        aura = task->work;
        if (aura->flags & 1) {
            if (!(aura->alpha <= 0x0p0f)) {
                ret = 1;
            }
        }
    }
    return ret;
}


s32 EftAura_IsBurstRising(s32 objId) {
    s32 ret = 0;
    EftNTask * __ptr32 __uptr task;
    EftAuraWork * __ptr32 __uptr aura;

    if (gEftAuraPool == 0) {
        return 0;
    }
    task = ((EftAuraMgr * __ptr32 __uptr )gEftAuraPool)->tasks[objId];
    if (task != 0) {
        aura = task->work;
        if (aura->flags & 1) {
            if (!(aura->alpha <= 0x0p0f)) {
                ret = aura->burst == 1;
            }
        }
    }
    return ret;
}


s32 EftAura_StartBurst(s32 objId) {
    EftNTask * __ptr32 __uptr task = ((EftAuraMgr * __ptr32 __uptr )gEftAuraPool)->tasks[objId];
    EftAuraWork * __ptr32 __uptr aura;

    if (task != 0) {
        aura = task->work;
        if (!(aura->flags & 1)) {
            return 0;
        }
        aura->burstTime = 0x0p0f;
        aura->burst = 1;
    }
    return 1;
}



void Port_EftAuraHoldCharge(s32 objId){
    EftNTask * __ptr32 __uptr task;EftAuraWork * __ptr32 __uptr aura;
    if(gEftAuraPool==0||objId<0||objId>=((EftAuraMgr * __ptr32 __uptr )gEftAuraPool)->count)return;
    task=((EftAuraMgr * __ptr32 __uptr )gEftAuraPool)->tasks[objId];if(task==0)return;aura=task->work;
    if((aura->flags&1)&&aura->burst!=1)EftAura_StartBurst(objId);
}



s32 EftAura_EndBurst(s32 objId) {
    EftNTask * __ptr32 __uptr task = ((EftAuraMgr * __ptr32 __uptr )gEftAuraPool)->tasks[objId];
    EftAuraWork * __ptr32 __uptr aura;

    if (task != 0) {
        aura = task->work;
        if (!(aura->flags & 1)) {
            return 0;
        }
        aura->burstTime = 0x0p0f;
        aura->burst = 4;
    }
    return 1;
}


s32 EftAura_PeakBurst(s32 objId) {
    EftNTask * __ptr32 __uptr task = ((EftAuraMgr * __ptr32 __uptr )gEftAuraPool)->tasks[objId];
    EftAuraWork * __ptr32 __uptr aura;

    if (task != 0) {
        aura = task->work;
        if (!(aura->flags & 1)) {
            return 0;
        }
        aura->lifeScale = 0x999999p-23f;
        aura->burstLevel = 0x800000p-23f;
        aura->burstTime = 0x0p0f;
        aura->burst = 2;
    }
    return 1;
}


s32 EftAura_FadeIn(s32 objId) {
    EftNTask * __ptr32 __uptr task = ((EftAuraMgr * __ptr32 __uptr )gEftAuraPool)->tasks[objId];
    EftAuraWork * __ptr32 __uptr aura;

    if (task != 0) {
        aura = task->work;
        if (!(aura->flags & 1)) {
            return 0;
        }
        if (aura->fade == 3) {
            return 0;
        }
        aura->fade = 1;
    }
    return 1;
}


s32 EftAura_FadeOut(s32 objId) {
    EftNTask * __ptr32 __uptr task = ((EftAuraMgr * __ptr32 __uptr )gEftAuraPool)->tasks[objId];
    EftAuraWork * __ptr32 __uptr aura;

    if (task != 0) {
        aura = task->work;
        if (!(aura->flags & 1)) {
            return 0;
        }
        if (aura->fade == 3) {
            return 0;
        }
        aura->fade = 2;
    }
    return 1;
}



s32 EftAura_Command(s32 objId, s32 cmd) {
    if (gEftAuraPool == 0) {
        return 0;
    }
    switch (cmd) {
    case 0:
        EftAura_Request(objId, 0);
        break;
    case 1:
        EftAura_Stop(objId, 0);
        break;
    case 2:
        EftAura_StartBurst(objId);
        break;
    case 3:
        EftAura_EndBurst(objId);
        break;
    case 4:
        EftAura_PeakBurst(objId);
        break;
    case 5:
        EftAura_FadeIn(objId);
        break;
    case 6:
        EftAura_FadeOut(objId);
        break;
    case 7:
        EftAura_Kill(objId);
        break;
    }
    return 1;
}


void EftAura_Show(s32 objId) {
    EftNTask * __ptr32 __uptr task;
    EftAuraWork * __ptr32 __uptr aura;

    if (gEftAuraPool != 0 && objId < 2) {
        task = ((EftAuraMgr * __ptr32 __uptr )gEftAuraPool)->tasks[objId];
        if (task != 0) {
            aura = task->work;
            if (aura->flags & 1) {
                aura->flags &= ~4;
            }
        }
    }
}


void EftAura_Hide(s32 objId) {
    EftNTask * __ptr32 __uptr task;
    EftAuraWork * __ptr32 __uptr aura;

    if (gEftAuraPool != 0 && objId < 2) {
        task = ((EftAuraMgr * __ptr32 __uptr )gEftAuraPool)->tasks[objId];
        if (task != 0) {
            aura = task->work;
            if (aura->flags & 1) {
                aura->flags |= 4;
            }
        }
    }
}


void EftAura_MarkModelNew(s32 objId) {
    EftNTask * __ptr32 __uptr task;
    EftAuraWork * __ptr32 __uptr aura;

    if (gEftAuraPool != 0 && objId < 2) {
        task = ((EftAuraMgr * __ptr32 __uptr )gEftAuraPool)->tasks[objId];
        if (task != 0) {
            aura = task->work;
            if (aura->flags & 1) {
                aura->flags |= 0x40;
            }
        }
    }
}




s32 EftAura_ChangeType(s32 objId, s32 type, s32 paramFlags) {
    EftNTask * __ptr32 __uptr task;

    if (objId < 2) {
        if (gEftAuraPool != 0 && type >= 0) {
            task = ((EftAuraMgr * __ptr32 __uptr )gEftAuraPool)->tasks[objId];
            if (task != 0) {
                EftAura_SetType(task->work, objId, type, paramFlags);
            }
        }
    }
}


EftAuraColors *EftAura_GetColors(s32 type, s32 paramFlags) {
    if (gEftAuraPool == 0) {
        return 0;
    }
    if (type < 0) {
        return 0;
    }
    if (!(paramFlags & 0x5E)) {
        if (type >= 9) {
            return 0;
        }
        return (EftAuraColors * __ptr32 __uptr )((EftAuraData * __ptr32 __uptr )gEftAuraCfg)->color[type];
    }
    if (type >= 5) {
        return 0;
    }
    return (EftAuraColors * __ptr32 __uptr )((EftAuraData * __ptr32 __uptr )gEftAuraCfg)->colorB[type];
}


s32 EftAura_Finish(s32 objId) {
    EftNTask * __ptr32 __uptr task = ((EftAuraMgr * __ptr32 __uptr )gEftAuraPool)->tasks[objId];

    if (task != 0) {
        ((EftAuraWork * __ptr32 __uptr )task->work)->flags |= 2;
    }
    return 1;
}


s32 EftAura_CommandAlt(s32 objId, s32 cmd) {
    switch (cmd) {
    case 0:
        EftAura_Request(objId, 1);
        break;
    case 1:
        EftAura_Stop(objId, cmd);
        break;
    case 2:
        EftAura_Finish(objId);
        break;
    }
    return 1;
}



s32 EftBolt_AllocSegs(EftBolt *bolt, s32 count) {
    EftBoltSeg * __ptr32 __uptr prev = 0;
    s32 first = 1;
    s32 tries;
    s32 got = 0;
    s32 idx;
    EftBoltSeg * __ptr32 __uptr seg;

    idx = gEftBoltPool->segNext;
    for (tries = 0; tries < gEftBoltPool->segMax; tries++) {
        seg = (EftBoltSeg * __ptr32 __uptr )(idx * sizeof(EftBoltSeg) + (u32)gEftBoltPool->segs);
        if (seg->flags == 0) {
            seg->next = 0;
            if (first) {
                bolt->head = seg;
                first = 0;
            } else {
                prev->next = seg;
            }
            prev = seg;
            gEftBoltPool->segNext = idx + 1;
            if (!(gEftBoltPool->segNext < gEftBoltPool->segMax)) {
                gEftBoltPool->segNext = 0;
            }
            got++;
            if (got >= count) {
                break;
            }
        }
        idx++;
        if (idx >= gEftBoltPool->segMax) {
            idx = 0;
        }
    }
    bolt->count = got;
    bolt->shown = 0;
    return 1;
}


void EftBolt_FreeSegs(EftBolt *bolt) {
    EftBoltSeg * __ptr32 __uptr seg;
    EftBoltSeg * __ptr32 __uptr next;

    if (bolt->head != 0) {
        seg = bolt->head;
        do {
            next = seg->next;
            seg->flags = 0;
            seg = next;
        } while (next != 0);
    }
    bolt->head = 0;
}
# 1199 "/src/port/build/gen/src/src/battle/eft_n.c"
void EftBolt_Shape(EftBolt *bolt, EftVec start, EftVec end, f32 scale) {
    Vec4 p0;
    Vec4 p1;
    Vec4 off;
    Vec4 step;
    Vec4 side;
    Vec4 up;
    Vec4 dir;
    f32 amp = 0x800000p-23f;
    f32 bright;
    f32 r1;
    f32 r2;
    f32 t;
    s32 count;
    s32 thick = 1;
    s32 n = 0;
    EftBoltSeg * __ptr32 __uptr seg;
    EftBoltSeg * __ptr32 __uptr * __ptr32 __uptr link;

    r1 = Port_Rand();
    r2 = Port_Rand();
    count = bolt->count;
    r1 /= 0xffffffp7f;
    Vec4_Sub(&dir, ((Vec4 * __ptr32 __uptr )(&end)), ((Vec4 * __ptr32 __uptr )(&start)));
    Vec3_Normalize(&dir, &dir);
    Vec3_Cross(&side, &dir, &bolt->normal);
    r2 /= 0xffffffp7f;
    Vec3_Cross(&up, &side, &dir);
    r1 += amp;
    Vec4_Copy(&p0, ((Vec4 * __ptr32 __uptr )(&start)));
    r1 *= scale;
    r2 += amp;
    Vec4_Copy(&p1, ((Vec4 * __ptr32 __uptr )(&end)));
    bright = 0x800000p-23f;
    amp = scale;
    r2 *= scale;
    p1.x += up.x * r1;
    p1.y += up.y * r1;
    p1.z += up.z * r1;
    off.x = up.x * r2;
    off.y = up.y * r2;
    off.z = up.z * r2;
    off.w = bright;
    link = &bolt->head;
    while (*link != 0) {
        seg = *link;
        seg->flags |= 1;
        if (n == 0) {
            t = (((f32)Port_Rand() / 0xffffffp7f) - ((f32)Port_Rand() / 0xffffffp7f)) * 0xccccccp-26f * scale;
            off.x += side.x * t;
            off.y += side.y * t;
            off.z += side.z * t;
        } else {
            count--;
            t = (((f32)Port_Rand() / 0xffffffp7f) * 0x800000p-24f + 0x999999p-25f) * amp;
            amp = -amp;
            if (count <= 0) {
                count = 1;
            }
            off.x += side.x * t;
            off.y += side.y * t;
            off.z += side.z * t;
            Vec4_Add(&step, &p0, &off);
            Vec4_Sub(&step, &p1, &step);
            step.x /= count;
            step.y /= count;
            step.z /= count;
            t = (0x800000p-23f - (f32)((count - 1) / bolt->count)) * 0x999999p-24f + 0xccccccp-25f;
            t *= ((f32)Port_Rand() / 0xffffffp7f) * 0xccccccp-26f + 0xd99999p-24f;
            off.x += step.x * t;
            off.y += step.y * t;
            off.z += step.z * t;
        }
        seg->pos.x = off.x;
        seg->pos.y = off.y;
        seg->pos.z = off.z;
        seg->pos.w = 0x800000p-23f;
        t = (f32)(count / bolt->count);
        r1 = ((f32)Port_Rand() / 0xffffffp7f);
        if (amp < 0x0p0f) {
            r1 = (r1 * 0x800000p-24f + 0x999999p-25f) * t * amp;
            off.x += side.x * r1;
            off.y += side.y * r1;
            off.z += side.z * r1;
            r1 = (((f32)Port_Rand() / 0xffffffp7f) * 0xccccccp-25f + 0xccccccp-27f) * t * amp;
            off.x += up.x * r1;
            off.y += up.y * r1;
            off.z += up.z * r1;
        } else {
            r1 = (r1 * 0x800000p-24f + 0x999999p-25f) * t * amp;
            off.x += side.x * r1;
            off.y += side.y * r1;
            off.z += side.z * r1;
            r1 = (((f32)Port_Rand() / 0xffffffp7f) * 0xccccccp-25f + 0xccccccp-27f) * t * amp;
            off.x += up.x * r1;
            off.y += up.y * r1;
            off.z += up.z * r1;
        }
        r1 = (((f32)Port_Rand() / 0xffffffp7f) * 0xccccccp-25f + 0x999999p-24f) * scale;
        off.x += up.x * r1;
        off.y += up.y * r1;
        off.z += up.z * r1;
        seg->r = bright * 0xc80000p-18f / 0xff0000p-16f;
        seg->g = bright * 0xf00000p-19f / 0xff0000p-16f;
        seg->b = bright * 0x960000p-16f / 0xff0000p-16f;
        seg->alphaMax = 0x969696p-24f;
        seg->alpha = 0x0p0f;
        if (n != 0 && seg->next != 0) {
            thick++;
            seg->flags |= 0x20;
            if (thick == 1) {
                seg->widthA = ((f32)Port_Rand() / 0xffffffp7f) * 0xf5c28fp-29f + 0xccccccp-28f;
                seg->widthB = ((f32)Port_Rand() / 0xffffffp7f) * 0xf5c28fp-29f + 0xccccccp-28f;
            } else {
                seg->widthA = ((f32)Port_Rand() / 0xffffffp7f) * 0xccccccp-28f + 0xe147aep-27f;
                seg->widthB = ((f32)Port_Rand() / 0xffffffp7f) * 0xccccccp-28f + 0xe147aep-27f;
            }
            if (thick >= 3) {
                thick = 0;
            }
        } else {
            seg->widthA = seg->widthB = 0xa3d70ap-29f;
        }
        n++;
        seg->widthA *= scale * 0xc00000p-22f;
        seg->widthB *= scale * 0xc00000p-22f;
        link = &seg->next;
    }
}
# 1351 "/src/port/build/gen/src/src/battle/eft_n.c"
s32 EftBolt_Step(EftBolt *bolt, f32 scale) {
    Vec4 d;
    EftBoltSeg * __ptr32 __uptr seg;
    EftBoltSeg * __ptr32 __uptr next;
    EftBoltSeg * __ptr32 __uptr * __ptr32 __uptr link;
    s32 n = 0;
    s32 done = 0;
    s32 flags;
    f32 t;
    f32 limit;

    memset(&d, 0, sizeof(Vec4));
    link = &bolt->head;
    while (*link != 0) {
        seg = *link;
        next = seg->next;
        if (bolt->flags & 2) {
            seg->flags |= 2;
            if (!(seg->flags & 0x10)) {
                if (!(bolt->count - bolt->shown < n)) {
                    seg->flags |= 0x10;
                }
            }
        } else {
            if (!(bolt->shown < n)) {
                seg->flags |= 2;
            }
        }
        flags = seg->flags;
        if (!(flags & 8)) {
            if (flags & 2) {
                if (!(flags & 4)) {
                    seg->alpha = seg->alphaMax * 0xb33333p-25f;
                    if (flags & 0x20) {
                        if (bolt->kind < 4) {
                            seg->widthA *= 0xb00000p-21f;
                            seg->widthB *= 0xb00000p-21f;
                        } else {
                            seg->widthA *= 0xb00000p-22f;
                            seg->widthB *= 0xb00000p-22f;
                        }
                    }
                    seg->flags = flags | 4;
                } else {
                    seg->alpha = seg->alphaMax;
                    if (flags & 0x20) {
                        if (bolt->kind < 4) {
                            seg->widthA *= 0x999999p-25f;
                            seg->widthB *= 0x999999p-25f;
                        } else {
                            seg->widthA *= 0x9c28f5p-24f;
                            seg->widthB *= 0x9c28f5p-24f;
                        }
                    }
                    seg->flags = flags | 8;
                }
            }
        } else if (flags & 0x10) {
            seg->widthA *= 0xccccccp-24f;
            seg->widthB *= 0xccccccp-24f;
            if (next != 0) {
                Vec4_Sub(&d, &next->pos, &seg->pos);
            } else {
                t = ((f32)Port_Rand() / 0xffffffp7f) * 0xe66666p-25f;
                d.x = bolt->dir.x * t;
                d.y = bolt->dir.y * t;
                d.z = bolt->dir.z * t;
                t = ((f32)Port_Rand() / 0xffffffp7f) * 0xb33333p-25f - ((f32)Port_Rand() / 0xffffffp7f) * 0xb33333p-25f - 0x999999p-25f;
                d.x += bolt->normal.x * t;
                d.y += bolt->normal.y * t;
                d.z += bolt->normal.z * t;
                Vec3_Normalize(&d, &d);
                Vec4_Scale(&d, &d, scale * 0x8cccccp-23f);
            }
            seg->pos.x += d.x;
            seg->pos.y += d.y;
            seg->pos.z += d.z;
            seg->alpha -= seg->alphaMax * 0x800000p-25f;
            limit = seg->alphaMax * 0xccccccp-27f;
            if (seg->alpha <= limit) {
                seg->alpha = limit;
                if (!(n < bolt->count - 1)) {
                    done = 1;
                }
            }
        }
        link = &seg->next;
        n++;
    }
    return done;
}
# 1460 "/src/port/build/gen/src/src/battle/eft_n.c"
void EftBolt_Draw(EftBoltWork *work, EftBolt *bolt, f32 alpha) {
    Vec4 quad[4];
    Vec4 prev[2];
    Vec4 st[4];
    Vec4 uv[4];
    Vec4 org;
    Vec4 p;
    Vec4 cam;
    Vec4 side;
    Vec4 toCam;
    Vec4 tmp;
    EftNScr scr[4];
    s32 col0[4];
    s32 col1[4];
    s32 clipped;
    s32 first;
    s32 n;
    s32 n1;
    EftBoltSeg * __ptr32 __uptr seg;
    EftBoltSeg * __ptr32 __uptr next;
    EftBoltSeg * __ptr32 __uptr * __ptr32 __uptr link;
    EftNQuadPkt * __ptr32 __uptr pkt;
    s32 i;
    s32 z;

    Vec4_Copy(&cam, &gBtlCamView->pos);
    Vec4_Add(&org, &bolt->pos, &bolt->start);
    first = 1;
    n = 0;
    for (link = &bolt->head; *link != 0; link = &seg->next) {
        seg = *link;
        next = seg->next;
        if (next == 0) {
            continue;
        }
        if (!(seg->flags & 2)) {
            continue;
        }
        Vec4_Sub(&side, &next->pos, &seg->pos);
        clipped = 0;
        Vec4_Add(&p, &org, &seg->pos);
        p.w = 0x800000p-23f;
        Vec4_Sub(&toCam, &p, &cam);
        Vec3_Cross(&side, &side, &toCam);
        Vec3_Normalize(&side, &side);
        if (first) {
            Vec3_Scale(&tmp, &side, seg->widthB);
            Vec4_Add(&quad[0], &p, &tmp);
            quad[0].w = 0x800000p-23f;
            Vec3_Scale(&tmp, &side, -seg->widthA);
            Vec4_Add(&quad[1], &p, &tmp);
            quad[1].w = 0x800000p-23f;
        } else {
            Vec4_Copy(&quad[0], &prev[0]);
            Vec4_Copy(&quad[1], &prev[1]);
        }
        n1 = n + 1;
        Vec3_Scale(&tmp, &side, next->widthB);
        Vec4_Add(&quad[2], &p, &tmp);
        quad[2].w = 0x800000p-23f;
        first = 0;
        Vec3_Scale(&tmp, &side, -next->widthA);
        Vec4_Add(&quad[3], &p, &tmp);
        quad[3].w = 0x800000p-23f;
        Vec4_Copy(&prev[0], &quad[2]);
        Vec4_Copy(&prev[1], &quad[3]);
        uv[0].x = n % 2;
        uv[0].y = n1 % 2;
        uv[0].z = 0x800000p-23f;
        uv[0].w = 0x0p0f;
        uv[1].x = n % 2;
        uv[1].y = n % 2;
        uv[1].z = 0x800000p-23f;
        uv[1].w = 0x0p0f;
        uv[2].x = n1 % 2;
        uv[2].y = n1 % 2;
        uv[2].z = 0x800000p-23f;
        uv[2].w = 0x0p0f;
        uv[3].x = n1 % 2;
        uv[3].y = n % 2;
        uv[3].z = 0x800000p-23f;
        uv[3].w = 0x0p0f;
        for (i = 0; i < 4; i++) {
            Vu0Cur_ProjectPoint(&scr[i], &quad[i]);
            Vec4_Scale(&st[i], &uv[i], 0x800000p-23f / (f32)scr[i].w);
            if (scr[i].x > 0xFFF0) {
                clipped = 1;
                break;
            }
            if (scr[i].y > 0xFFF0) {
                clipped = 1;
                break;
            }
            if (scr[i].z < 0) {
                clipped = 1;
                break;
            }
        }
        if (!clipped) {
            pkt = (EftNQuadPkt * __ptr32 __uptr )gOtCur;
            gOtCur = (u32 * __ptr32 __uptr )(pkt + 1);
            if (pkt == 0) {
                return;
            }
            pkt->tag = 0x20000008;
            pkt->vif1 = 0x50000008;
            pkt->prim = 0x5C;
            pkt->vif0 = 0x10000000;
            pkt->gif0 = 0xE400000000008001;
            pkt->gif1 = 0x42142142142160;
            pkt->next = 0;
            IVec4_Set(col0, seg->r * 0xff0000p-16f, seg->g * 0xff0000p-16f, seg->b * 0xff0000p-16f, seg->alpha * 0xff0000p-16f * alpha);
            IVec4_Set(col1, next->r * 0xff0000p-16f, next->g * 0xff0000p-16f, next->b * 0xff0000p-16f,
                          next->alpha * 0xff0000p-16f * alpha);
            pkt->v[0].r = col0[0];
            pkt->v[0].g = col0[1];
            pkt->v[0].b = col0[2];
            pkt->v[0].a = col0[3];
            pkt->v[0].q = st[0].z;
            pkt->v[1].r = col0[0];
            pkt->v[1].g = col0[1];
            pkt->v[1].b = col0[2];
            pkt->v[1].a = col0[3];
            pkt->v[1].q = st[1].z;
            pkt->v[2].r = col1[0];
            pkt->v[2].g = col1[1];
            pkt->v[2].b = col1[2];
            pkt->v[2].a = col1[3];
            pkt->v[2].q = st[2].z;
            pkt->v[3].r = col1[0];
            pkt->v[3].g = col1[1];
            pkt->v[3].b = col1[2];
            pkt->v[3].a = col1[3];
            pkt->v[3].q = st[3].z;
            pkt->v[0].s = st[0].x;
            pkt->v[0].t = st[0].y;
            pkt->v[1].s = st[1].x;
            pkt->v[1].t = st[1].y;
            pkt->v[2].s = st[2].x;
            pkt->v[2].t = st[2].y;
            pkt->v[3].s = st[3].x;
            pkt->v[3].t = st[3].y;
            pkt->v[0].x = scr[0].x;
            pkt->v[0].y = scr[0].y;
            pkt->v[0].z = scr[0].z;
            pkt->v[0].f = 0xFF;
            pkt->v[1].x = scr[1].x;
            pkt->v[1].y = scr[1].y;
            pkt->v[1].z = scr[1].z;
            pkt->v[1].f = 0xFF;
            pkt->v[2].x = scr[2].x;
            pkt->v[2].y = scr[2].y;
            pkt->v[2].z = scr[2].z;
            pkt->v[2].f = 0xFF;
            pkt->v[3].x = scr[3].x;
            pkt->v[3].y = scr[3].y;
            pkt->v[3].z = scr[3].z;
            pkt->v[3].f = 0xFF;
            pkt->tex0 = work->tex0;

            z = (scr[0].z + scr[1].z + scr[2].z + scr[2].w) >> 10;
            EftAura_OtAdd((OtPrim * __ptr32 __uptr )pkt, z, 1);
        }
        n = n1;
    }
}






s32 EftBolt_Start(EftBoltWork *work, EftBolt *bolt, s32 objId, s32 kind, s32 nodeA, s32 nodeB, EftVec dirA,
                  EftVec dirB, f32 length, f32 follow) {
    Vec4 p0;
    Vec4 p1;
    Vec4 tmp;
    Vec4 d;
    f32 one = 0x800000p-23f;
    f32 t;
    f32 x;
    f32 y;
    f32 z;
    s32 n;

    bolt->kind = kind;
    bolt->nodeB = nodeB;
    bolt->flags |= 1;
    bolt->nodeA = nodeA;
    bolt->life = 0xf00000p-19f;
    BtlCharApi_GetNodePos(objId, nodeA, &bolt->pos);
    bolt->start.x = dirA.x * length;
    bolt->start.y = dirA.y * length;
    bolt->start.z = one;
    bolt->end.x = dirB.x * length;
    bolt->end.y = dirB.y * length;
    bolt->end.z = one;
    bolt->follow = follow;
    BtlCharApi_GetNodePos(objId, bolt->nodeB, &tmp);
    Vec4_Sub(&tmp, &tmp, &bolt->pos);
    x = bolt->pos.x + tmp.x * bolt->follow;
    y = bolt->pos.y + tmp.y * bolt->follow;
    z = bolt->pos.z + tmp.z * bolt->follow;
    p0.x = x + bolt->start.x;
    p0.y = y + bolt->start.y;
    p0.z = z + bolt->start.z;
    p0.w = one;
    p1.x = x + bolt->end.x;
    p1.y = y + bolt->end.y;
    p1.z = z + bolt->end.z;
    p1.w = one;
    Vec4_Sub(&d, &p1, &p0);
    Vec3_Normalize(&bolt->dir, &d);
    bolt->normal.x = (dirA.x + dirB.x) * 0x800000p-24f;
    bolt->normal.y = (dirA.y + dirB.y) * 0x800000p-24f;
    bolt->normal.z = (dirA.z + dirB.z) * 0x800000p-24f;
    bolt->normal.w = one;
    Vec3_Normalize(&bolt->normal, &bolt->normal);
    t = work->scale * 0x999999p-24f;
    bolt->start.x -= bolt->normal.x * t;
    bolt->start.y -= bolt->normal.y * t;
    bolt->start.z -= bolt->normal.z * t;
    bolt->end.x -= bolt->normal.x * t;
    bolt->end.y -= bolt->normal.y * t;
    bolt->end.z -= bolt->normal.z * t;
    n = Port_sqrtf(Vec3_Dot(&d, &d)) / work->scale + 0xc00000p-22f;
    if (n > 10) {
        n = 10;
    }
    EftBolt_AllocSegs(bolt, n);
    if (bolt->count >= 3) {
        EftBolt_Shape(bolt, *(EftVec * __ptr32 __uptr )&p0, *(EftVec * __ptr32 __uptr )&p1, work->scale);
    } else {
        EftBolt_FreeSegs(bolt);
        return 0;
    }
    work->boltCount++;
    return 1;
}



void EftBolt_UpdateAll(EftBoltWork *work, s32 objId) {
    Vec4 tmp;
    EftBolt * __ptr32 __uptr bolt;
    s32 i;

    for (i = 0; i < 10; i++) {
        bolt = &work->bolt[i];
        if (bolt->flags & 1) {
            if (!(bolt->flags & 4)) {
                BtlCharApi_GetNodePos(objId, bolt->nodeA, &bolt->pos);
                BtlCharApi_GetNodePos(objId, bolt->nodeB, &tmp);
                Vec4_Sub(&tmp, &tmp, &bolt->pos);
                bolt->pos.x += tmp.x * bolt->follow;
                bolt->pos.y += tmp.y * bolt->follow;
                bolt->pos.z += tmp.z * bolt->follow;
                if (EftBolt_Step(bolt, work->scale)) {
                    bolt->flags |= 4;
                }
                if (!(bolt->flags & 2)) {
                    if (bolt->shown < bolt->count) {
                        bolt->shown += bolt->count;
                        if (!(bolt->shown < bolt->count)) {
                            bolt->shown = bolt->count;
                            bolt->flags |= 2;
                        }
                    }
                }
                if (bolt->flags & 2) {
                    if (bolt->shown > 0) {
                        bolt->shown = bolt->shown - Port_Rand() % 2 - 2;
                        if (bolt->shown < 0) {
                            bolt->shown = 0;
                        }
                    }
                }
                bolt->life -= 0x800000p-23f;
                if (bolt->life <= 0x0p0f) {
                    bolt->flags |= 4;
                }
            } else {
                EftBolt_FreeSegs(bolt);
                bolt->flags = 0;
                work->boltCount--;
            }
        }
    }
}


void EftBolt_DrawAll(EftBoltWork *work, f32 alpha) {
    EftBolt * __ptr32 __uptr bolt;
    s32 i;

    Vu0Cur_Push();
    Vu0Cur_LoadMtx(&gBtlCamView->world2screen);
    bolt = work->bolt;
    for (i = 0; i < 10; i++, bolt++) {
        if (bolt->flags & 1) {
            EftBolt_Draw(work, bolt, alpha);
        }
    }
    Vu0Cur_Pop();
}



s32 EftBolt_AddFlash(EftBoltWork *work, s32 kind, s32 nodeA, s32 nodeB, EftVec vel, f32 size, f32 follow) {
    EftBoltFlash * __ptr32 __uptr f = 0;
    s32 i;

    for (i = 0; i < 20; i++) {
        if (work->flash[i].flags == 0) {
            f = &work->flash[i];
            break;
        }
    }
    if (f == 0) {
        return 0;
    }
    f->flags |= 1;
    f->kind = kind;
    if (kind == 0) {
        f->life = 0xc00000p-21f;
        f->r = 0xc8c8c8p-26f;
        f->g = 0xf0f0f0p-27f;
        f->a = f->b = 0x969696p-24f;
    } else {
        f->life = 0xc00000p-22f;
        f->b = f->g = f->r = 0x808080p-24f;
        f->a = 0xc0c0c0p-25f;
    }
    f->nodeA = nodeA;
    f->nodeB = nodeB;
    Vec4_Copy(&f->vel, ((Vec4 * __ptr32 __uptr )(&vel)));
    f->follow = follow;
    f->size = size;
    f->sizeRate = -(size * 0xccccccp-26f) / f->life;
    f->alphaRate = -(f->a / (f->life + 0x800000p-23f));
    f->frame = Port_Rand() % 4;
    f->rot = ((f32)Port_Rand() / 0xffffffp7f) * 0xc90fdap-21f;
    if (f->rot >= 0xc90fdap-22f) {
        f->rot -= 0xc90fdap-21f;
    }
    return 1;
}



void EftBolt_UpdateFlashes(EftBoltWork *work, s32 objId) {
    Vec4 tmp;
    EftBoltFlash * __ptr32 __uptr f;
    s32 i;

    for (i = 0; i < 20; i++) {
        f = &work->flash[i];
        if (f->flags & 1) {
            BtlCharApi_GetNodePos(objId, f->nodeA, &f->pos);
            BtlCharApi_GetNodePos(objId, f->nodeB, &tmp);
            Vec4_Sub(&tmp, &tmp, &f->pos);
            f->pos.x += tmp.x * f->follow;
            f->pos.y += tmp.y * f->follow;
            f->pos.z += tmp.z * f->follow;
            Vec4_Add(&f->pos, &f->pos, &f->vel);
            f->a += f->alphaRate;
            f->size += f->sizeRate;
            if (f->a < 0x0p0f) {
                f->a = 0x0p0f;
            }
            f->uv.x = (f32)(f->frame % 2) * 0x800000p-24f;
            f->uv.y = (f32)(f->frame / 2) * 0x800000p-24f;
            f->uv.z = f->uv.x + 0x800000p-24f;
            f->uv.w = f->uv.y + 0x800000p-24f;
            f->frame++;
            if (f->frame >= 4) {
                f->frame = 0;
            }
            f->life -= 0x800000p-23f;
            if (f->life < 0x0p0f) {
                f->flags = 0;
            }
        }
    }
}


void EftBolt_DrawFlashes(EftBoltWork *work, f32 alpha) {
    EftNTexSet * __ptr32 __uptr tex = &gEftBoltPool->flashTex;
    EftBoltFlash * __ptr32 __uptr f;
    s32 i;

    for (i = 0; i < 20; i++) {
        f = &work->flash[i];
        if (f->flags & 1) {
            EftSpr_DrawRot((u32)(f->r * 0xff0000p-16f), (u32)(f->g * 0xff0000p-16f), (u32)(f->b * 0xff0000p-16f),
                          (u32)(f->a * 0xff0000p-16f * alpha), f->pos.x, f->pos.y, f->pos.z, f->uv.x, f->uv.y, f->uv.z,
                          f->uv.w, f->rot, 0, 0, 0x40, 0x40, 0, (u32)(f->size * 0x800000p-11f), 0, 1,
                          &tex->entry[f->kind]);
        }
    }
}
# 1870 "/src/port/build/gen/src/src/battle/eft_n.c"
typedef struct EftBoltPairTbl {
               EftBoltPair p[8];
} EftBoltPairTbl;





typedef struct EftBoltA {
               s32 unk0[3];
               s32 flags;
               u8 unk10[0x80];
} __attribute__((aligned(16))) EftBoltA;
typedef struct EftBoltWorkA {
                u8 pad[0x10];
                EftBoltA bolt[10];
} EftBoltWorkA;

void EftBolt_Spawn(EftBoltWork *work, s32 objId) {
    s32 kinds[3];
    s32 pick[4];
    Mtx44 m;
    Vec4 a;
    Vec4 b;
    Vec4 dirA;
    Vec4 dirB;
    Vec4 posA;
    Vec4 posB;
    Vec4 d;
    Vec4 rot;
    Vec4 vel;
    s32 n = 0;
    s32 count = 0;
    s32 side = 0;
    s32 spawned = 0;
    EftBolt * __ptr32 __uptr bolt;
    EftBoltPair * __ptr32 __uptr pair;
    s32 * __ptr32 __uptr node;
    f32 t;
    s32 kind;
    s32 nodeA;
    s32 nodeB;
    s32 i;
    s32 left;
    s32 * __ptr32 __uptr out;
    f32 ang;
    f32 dAng;
    f32 turn;
    f32 follow;
    f32 length;
    f32 size;

    if (EftAura_IsVisible(objId)) {
        if (EftAura_IsBurstRising(objId) || work->boltCount <= 0 || Port_Rand() % 12 == 0) {
            count = 3;
        }
    } else if (EftGlow_IsActive(objId)) {
        if (work->boltCount <= 0 || Port_Rand() % 6 == 0) {
            count = 3;
        }
    } else {
        if (work->boltCount <= 0 || Port_Rand() % 18 == 0) {
            count = 3;
        }
    }
    if (work->paramFlags & 8) {
        if (Port_Rand() % 20 == 0) {
            count = 3;
        }
    }
    if (count > 0) {
        spawned = 1;
        side = work->side;
        work->side = side ^ 1;
        if (work->orderPos == 0) {
            for (i = 0; i < 4; i++) {
                pick[i] = i;
            }
            for (left = 4, out = work->order; left != 0; left--) {
                n = Port_Rand() % left;
                *out = pick[n];
                for (i = n; i < left - 1; i++) {
                    pick[i] = pick[i + 1];
                }
                out++;
            }
        }
        kinds[0] = work->order[work->orderPos];
        if (side != 0) {
            kinds[1] = 5;
            kinds[2] = 6;
        } else {
            kinds[1] = 4;
            kinds[2] = 7;
        }
        n = 0;
    }
    while (count != 0) {
        bolt = 0;
        for (i = 0; i < 10; i++) {
            if ((((EftBoltWorkA * __ptr32 __uptr )work)->bolt)[i].flags == 0) {
                bolt = &work->bolt[i];
                break;
            }
        }
        if (bolt == 0) {
            break;
        }
        kind = kinds[n % 3];
        n++;
        if (side == 0) {
            ang = work->angle[0];
            dAng = -(((f32)Port_Rand() / 0xffffffp7f) * 0xb33333p-25f + 0xccccccp-28f) * 0xc90fdap-22f;
            turn = -(((f32)Port_Rand() / 0xffffffp7f) * 0xa0d97ap-24f + 0xc90fdap-23f);
        } else {
            ang = work->angle[1];
            dAng = (((f32)Port_Rand() / 0xffffffp7f) * 0xb33333p-25f + 0xccccccp-28f) * 0xc90fdap-22f;
            turn = ((f32)Port_Rand() / 0xffffffp7f) * 0xa0d97ap-24f + 0xc90fdap-23f;
        }
        nodeA = (((EftBoltPairTbl * __ptr32 __uptr )gEftBoltPool->pairs)->p)[kind].nodeA;
        nodeB = (((EftBoltPairTbl * __ptr32 __uptr )gEftBoltPool->pairs)->p)[kind].nodeB;
        follow = (((EftBoltPairTbl * __ptr32 __uptr )gEftBoltPool->pairs)->p)[kind].follow + (((EftBoltPairTbl * __ptr32 __uptr )gEftBoltPool->pairs)->p)[kind].followRange * ((f32)Port_Rand() / 0xffffffp7f);
        if (EftGlow_IsActive(objId)) {
            length = (((EftBoltPairTbl * __ptr32 __uptr )gEftBoltPool->pairs)->p)[kind].length * 0xb33333p-23f * work->scale;
        } else {
            length = (((EftBoltPairTbl * __ptr32 __uptr )gEftBoltPool->pairs)->p)[kind].length * work->scale;
        }
        a.x = 0x0p0f;
        a.y = 0x800000p-23f;
        if (kind < 4) {
            a.z = ((f32)Port_Rand() / 0xffffffp7f) * 0x999999p-25f + (-0xe66666p-24f);
        } else {
            a.z = ((f32)Port_Rand() / 0xffffffp7f) * 0xccccccp-27f + (-0x999999p-24f);
        }
        a.w = 0x800000p-23f;
        ang += dAng;
        Vec3_Normalize(&a, &a);
        Mtx_StoreIdentity(&m);
        if (ang >= 0xc90fdap-22f) {
            ang -= 0xc90fdap-21f;
        } else if (ang <= (-0xc90fdap-22f)) {
            ang += 0xc90fdap-21f;
        }
        Mtx_RotateZ(&m, &m, ang);
        Mtx_MulVec4(&dirA, &m, &a);
        b.x = 0x0p0f;
        b.y = 0x800000p-23f;
        if (kind < 4) {
            b.z = 0xccccccp-25f - ((f32)Port_Rand() / 0xffffffp7f) * 0x800000p-25f;
        } else {
            b.z = 0x800000p-24f - ((f32)Port_Rand() / 0xffffffp7f) * 0xccccccp-26f;
        }
        b.w = 0x800000p-23f;
        ang += turn;
        Vec3_Normalize(&b, &b);
        Mtx_StoreIdentity(&m);
        if (ang >= 0xc90fdap-22f) {
            ang -= 0xc90fdap-21f;
        } else if (ang <= (-0xc90fdap-22f)) {
            ang += 0xc90fdap-21f;
        }
        Mtx_RotateZ(&m, &m, ang);
        Mtx_MulVec4(&dirB, &m, &b);
        BtlCharApi_GetNodePos(objId, nodeA, &posA);
        BtlCharApi_GetNodePos(objId, nodeB, &posB);
        Vec4_Sub(&d, &posA, &posB);
        Vec3_Normalize(&d, &d);
        Mtx_StoreIdentity(&m);
        rot.x = Port_asinf(d.y);
        Mtx_RotateX(&m, &m, rot.x);
        rot.y = Port_atan2f(d.x, d.z) + 0xc90fdap-22f;
        if (rot.y >= 0xc90fdap-22f) {
            rot.y -= 0xc90fdap-21f;
        }
        Mtx_RotateY(&m, &m, rot.y);
        Mtx_MulVec4(&dirA, &m, &dirA);
        Vec3_Normalize(&dirA, &dirA);
        Mtx_MulVec4(&dirB, &m, &dirB);
        Vec3_Normalize(&dirB, &dirB);
        if (!EftBolt_Start(work, bolt, objId, kind, nodeA, nodeB, *(EftVec * __ptr32 __uptr )&dirA, *(EftVec * __ptr32 __uptr )&dirB, length,
                           follow)) {
            break;
        }
        Vec4_Scale(&vel, &dirA, length * 0xccccccp-24f);
        if (EftGlow_IsActive(objId)) {
            size = (((f32)Port_Rand() / 0xffffffp7f) * 0x800000p-25f + 0xb33333p-24f) * 0xd70a3dp-25f * work->scale * 0xb33333p-23f;
        } else {
            size = (((f32)Port_Rand() / 0xffffffp7f) * 0x800000p-25f + 0xb33333p-24f) * 0xd70a3dp-25f * work->scale;
        }
        EftBolt_AddFlash(work, 0, nodeA, nodeB, *(EftVec * __ptr32 __uptr )&vel, size, follow);
        if (side == 0) {
            work->angle[0] = ang;
        } else {
            work->angle[1] = ang;
        }
        count--;
        side ^= 1;
    }
    if (spawned) {
        work->orderPos++;
        if (work->orderPos >= 4) {
            work->orderPos = 0;
        }
    }
}
