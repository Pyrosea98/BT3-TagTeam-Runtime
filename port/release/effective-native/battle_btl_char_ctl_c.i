# 1 "/src/src/battle/btl_char_ctl_c.c"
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
# 1 "/src/src/battle/btl_char_ctl_c.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/battle/btl_char_ctl_c.c" 2
# 1 "include/battle/btl_char_ctl.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/btl_char_ctl.h" 2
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
# 6 "include/battle/btl_char_ctl.h" 2
# 1 "include/battle/btl_input.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/btl_input.h" 2
# 1 "include/battle/battle.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/battle.h" 2
# 76 "include/battle/battle.h"
enum {
    BTL_MODE_VERSUS = 0,
    BTL_MODE_SCRIPT = 1,
    BTL_MODE_2 = 2,
    BTL_MODE_POOL = 3,
    BTL_MODE_4 = 4,
    BTL_MODE_5 = 5,
    BTL_MODE_TRAINING = 6,
    BTL_MODE_DEMO = 7,
    BTL_MODE_8 = 8,
    BTL_MODE_9 = 9
};
# 116 "include/battle/battle.h"
typedef struct BtlClock {
               u32 ticks;
               s16 hours;
               s16 minutes;
               s16 seconds;
               s16 ms;
               s16 timeLeft;
               s16 unkE;
} BtlClock;


typedef struct BattleItemSet {
               u16 id[8];
} BattleItemSet;


typedef struct BattleMember {
               s32 chara;
               s32 costume;
               s32 variant;
               s32 cpuLevel;
               f32 health;
               BattleItemSet items;
               s32 bonus[8];

               s32 aiType;

               s32 ability[4];
               void * __ptr32 __uptr data;

               void * __ptr32 __uptr buf[2];
} BattleMember;


typedef struct BattleForm {
               s32 chara;
               s32 costume;
               s32 variant;
} BattleForm;


typedef struct BattleCharaBits {
               u64 bits[8];
} BattleCharaBits;


typedef struct BattleSide {
                s32 memberCount;
                BattleMember members[5];
                s32 lead;
                s32 unk1FC;
                s32 unk200;
                s32 pad;
                s32 control;
                s32 unk20C;
                BattleCharaBits charaBits;
                BattleForm startForm;
                BattleForm form;
                s32 objId;
                s32 modelSlot;
} BattleSide;


typedef struct BattleRule {
               s32 mode;
               s32 bgm;
               s32 timeLimit;
               s32 announcer;
               s32 unk10;
               s32 stage;
               s32 unk18;
               s32 screenMode;
               s32 curStage;
} BattleRule;


typedef struct BattleOption {
               s32 isSet;
               s32 optA[2];
               s32 optB[2];
               s32 unk14;
               u8 unk18[0x78];
} BattleOption;


typedef struct BattleSetup {
                u8 magic[4];
                s32 version;
                BattleRule rule;
                BattleOption option;
                s32 script;
                BattleSide sides[2];
                s32 unk5A0;
                s32 unk5A4;
} BattleSetup;


typedef struct BattleMemberPool {
               s32 cur;
               s32 count;
               BattleMember members[50];
} BattleMemberPool;



typedef struct BattleResult {
               s32 winner;
               s32 reason;
               s32 unk8;
               s32 unkC;
               u64 eventSummary;
               s32 frames;
               s32 unk1C[2];
               s32 unk24[2];
               f32 health[2];
               BtlClock clock;
               s32 unk44;
} BattleResult;


typedef struct BattleEventSet {
               u64 now[2];
               u64 prev[2];
               u64 held[2];
} BattleEventSet;


typedef struct BattleEvents {
               s32 script;
               s32 unk4;
               BattleEventSet set[2];
               s32 interrupt;
               s32 waitFlag;
} BattleEvents;


typedef struct BattleWork {
                 BattleSetup setup;
                 BattleMemberPool pool;
                 BattleResult result;
                 BattleEvents events;
                 u64 flags;
                 s32 running;
                 s32 unk19FC;
} BattleWork;


BattleWork *Battle_GetWork(void);
BattleSetup *Battle_GetSetup(void);
BattleResult *Battle_GetResult(void);
BattleEvents *Battle_GetEventWork(void);
BattleMemberPool *Battle_GetWork5A8(void);

s32 Battle_IsSplitScreen(void);
s32 Battle_GetMode(void);

s32 Battle_Restart(void);
s32 Battle_Init(void);
s32 Battle_Term(void);
s32 Battle_Update(void);
s32 Battle_Draw(void);
s32 Battle_DrawSplit(void);
void Battle_Loop(void);
s32 Battle_Main(void);
# 6 "include/battle/btl_input.h" 2
# 129 "include/battle/btl_input.h"
typedef struct BtlInputRecord {
               u8 tag[4];
               u8 player;
               u8 unk5;
               u8 stickX;
               u8 stickY;
               u32 buttons;
               u32 commands;
} BtlInputRecord;


typedef struct BtlInputCountRow {
    s8 n[32];
} BtlInputCountRow;

typedef struct BtlInputCounters {
               BtlInputCountRow held;
               BtlInputCountRow notHeld;
               BtlInputCountRow sincePress;
               BtlInputCountRow sinceRelease;
               BtlInputCountRow prevSincePress;

} BtlInputCounters;


typedef struct BtlCharInput {
                        u32 rawHeld;
                        u8 rawStickX;
                        u8 rawStickY;
                        u32 mask[31];
                        s32 padStatus;
                        s32 padLastStatus;
                        BtlInputCounters recCount;
                        BtlInputCounters recCmdCount;
                        u32 held;
                        u32 prev;
                        u32 pressed;
                        u32 released;
                        u32 cmdHeld;
                        u32 cmdPrev;
                        u32 cmdPressed;
                        u32 cmdReleased;
                        f32 stick[2];
                        f32 stickPrev[2];
                        f32 stickRaw[2];
                        f32 stickRawPrev[2];
                        f32 stickTurn;
                        BtlInputCounters count;
                        BtlInputCounters cmdCount;
                        u32 ringButtons[8];
                        u32 ringCommands[8];
                        u8 ringStick[8][2];
                        s32 ringWrite;
                        s32 ringRead;
                        u8 frameBits[30];

                        u8 unk3C6[2];
                        BtlInputRecord rec;
} BtlCharInput;


typedef struct BtlInputChr {
                 s32 player;
                 s32 pad;
                 u8 unk8[0x570 - 0x8];
                 BtlCharInput input;
                 u8 unk948[0x1278 - 0x948];
                 s32 injectOn;
                 u32 injectButtons;
                 f32 injectStickX;
                 f32 injectStickY;
                 u8 unk1288[0x1594 - 0x1288];
                 s32 unk1594;
                 u8 unk1598[0x1600 - 0x1598];
} BtlInputChr;


typedef struct BtlInputSwitchEntry {
               u8 unk0[2];
               s8 dir;
} BtlInputSwitchEntry;

u8 BtlInput_StickToByte(f32 v);
f32 BtlInput_ByteToStick(u8 b);
BtlCharInput *BtlInput_Get(BtlInputChr *chr);
u32 BtlInput_RemapButtons(u32 rawHeld, u32 *mask);
void BtlInput_TickCounter(s32 cond, s8 *count);
void BtlInput_TickCounters(BtlInputCounters *c, u32 held, u32 pressed, u32 released);
void BtlInput_RingPush(BtlInputChr *chr, u32 buttons, u32 commands, u8 *stick);
void BtlInput_RingPop(BtlInputChr *chr, u32 *buttons, u32 *commands, u8 *stick);
u32 BtlInput_AddDoubleTaps(BtlInputChr *chr, u32 buttons, u32 prev, s32 padStatus);
s32 BtlInput_TestSwitch(BtlInputChr *chr, s32 arg, u32 held, u32 pressed);
u32 BtlInput_MergeStick(BtlInputChr *chr, u32 buttons, u8 *stick);
u32 BtlInput_BuildCommands(BtlInputChr *chr, u32 held, u32 prev);
void BtlInput_BuildRecord(BtlInputChr *chr);
void BtlInput_Fetch(BtlInputChr *chr, u32 *buttons, u32 *commands, u8 *stick);
u32 BtlInput_GetKeyMask(BtlInputChr *chr, s32 action);
void BtlInput_BuildMaskTable(BtlInputChr *chr);
void BtlInput_Init(BtlInputChr *chr);
void BtlInput_Sample(BtlInputChr *chr);
void BtlInput_Update(BtlInputChr *chr);
void BtlInput_Stub(void);
void BtlInput_Push(BtlInputChr *chr, u32 buttons, u32 commands, u8 *stick);
void BtlInput_Pop(BtlInputChr *chr, u32 *buttons, u32 *commands, u8 *stick);
s32 BtlInput_GetQueued(BtlInputChr *chr);
s32 BtlInput_IsPressed(BtlInputChr *chr, u32 mask);
s32 BtlInput_IsHeldNotPrev(BtlInputChr *chr, u32 mask);
s32 BtlInput_IsHeld(BtlInputChr *chr, u32 mask);
s32 BtlInput_IsReleased(BtlInputChr *chr, u32 mask);
s32 BtlInput_GetHeldFrames(BtlInputChr *chr, s32 bit);
s32 BtlInput_GetNotHeldFrames(BtlInputChr *chr, s32 bit);
s32 BtlInput_GetFramesSincePress(BtlInputChr *chr, s32 bit);
s32 BtlInput_GetFramesSinceRelease(BtlInputChr *chr, s32 bit);
s32 BtlInput_GetPrevFramesSincePress(BtlInputChr *chr, s32 bit);
s32 BtlInput_IsCmdPressed(BtlInputChr *chr, u32 mask);
s32 BtlInput_IsCmdHeld(BtlInputChr *chr, u32 mask);
s32 BtlInput_IsCmdReleased(BtlInputChr *chr, u32 mask);
s32 BtlInput_GetCmdHeldFrames(BtlInputChr *chr, s32 bit);
s32 BtlInput_GetCmdNotHeldFrames(BtlInputChr *chr, s32 bit);
s32 BtlInput_GetCmdPrevFramesSincePress(BtlInputChr *chr, s32 bit);
void BtlInput_SetFrameBit(BtlInputChr *chr, s32 bit, s32 set);
s32 BtlInput_TestFrameBit(BtlInputChr *chr, s32 bit, s32 set);
void BtlInput_ClearFrameBits(BtlInputChr *chr);
# 7 "include/battle/btl_char_ctl.h" 2
# 24 "include/battle/btl_char_ctl.h"
enum {
    BTL_CHANGE_IDLE = 0,
    BTL_CHANGE_STARTED = 1,
    BTL_CHANGE_TAKEN = 2,
    BTL_CHANGE_LOADED = 3,
    BTL_CHANGE_READY = 4,
    BTL_CHANGE_DONE = 5
};

enum {
    BTL_CHANGE_KIND_CHARA = 0,
    BTL_CHANGE_KIND_OBJECT = 1
};

typedef struct BtlChangeReq {
               s32 player;
               s32 kind;
               union {
        s32 chara;
        s32 id;
    };
               s32 costume;
               s32 variant;
               s32 animChara;
               s32 unk18;
               s32 voiceChara;
               s32 slot;
} BtlChangeReq;

typedef struct BtlChangeQueue {
                        BtlChangeReq req[8];
                        BtlChangeReq * __ptr32 __uptr cur;
                        s32 write;
                        s32 read;
                        s32 state;
                        s32 loaded;
                        s32 unk134;
                        s32 unk138;
                        s32 timeStop;
} BtlChangeQueue;


typedef struct BtlCtlRoster {
                u8 unk0[0x7C];
                s32 unk7C[4];
                u8 unk8C[0x138 - 0x8C];
                BtlChangeQueue change;
                u8 unk278[8];
} BtlCtlRoster;

BtlChangeReq *BtlChange_Alloc(void);
BtlChangeReq *BtlChange_Pop(void);
void BtlChange_Reset(void);
void BtlChange_Update(void);
void BtlChange_RequestChara(s32 player, s32 chara, s32 costume, s32 variant, s32 animChara, s32 unk18, s32 voiceChara);
void BtlChange_RequestObject(s32 player, s32 id, s32 costume, s32 variant, s32 slot);
void BtlChange_SetTaken(void);
void BtlChange_SetLoaded(void);
s32 BtlChange_IsLoadedFor(s32 player);
s32 BtlChange_IsLoaded(void);
s32 BtlChars_IsTimeStopped(void);
s32 BtlChange_GetPlayer(void);
void BtlChange_SetReady(s32 player);
void BtlChange_SetDone(s32 player);




typedef struct BtlCtlPose {
                      Vec4 pos;
                      Vec4 rot;
                      Vec4 move;
                      Vec4 unk30;
                      Vec4 unk40;
                      Vec4 rootPos;
                      Vec4 rootRot;
                      Vec4 unk70;
                      Vec4 dir;
                      f32 speed;
                      f32 heading;
                      f32 unk98;
                      f32 unk9C;
                      f32 leanX;
                      f32 leanZ;
                      u8 unkA8[0xF0 - 0xA8];
} BtlCtlPose;


typedef struct BtlCtlNode {
               s32 unk0;
               u32 flags;
               u8 unk8[0x40 - 0x8];
               Vec4 unk40;
               Mtx44 mtx;
               Vec4 pos;
               Quat rot;
} BtlCtlNode;


typedef struct BtlCtlParam {
                u8 unk0[0x350];
                u8 headYawMax;
                u8 headUpMax;
                u8 headDownMax;
                s8 neckPitch;
                s8 headPitch;
} BtlCtlParam;


typedef struct BtlCtlObj {
                u8 unk0[0x940];
                BtlCtlParam * __ptr32 __uptr param;
                u8 unk944[0x950 - 0x944];
                Vec4 pos;
                Vec4 rot;
                Vec4 outPos;
                u8 unk980[0xA20 - 0x980];
                f32 scale;
                s32 area;
                u8 unkA28[0xC84 - 0xA28];
                f32 unkC84;
                u8 unkC88[0xCB4 - 0xC88];
                s32 holdNode;
                u8 unkCB8[0xD20 - 0xCB8];
                Quat lean;
                Quat headRot;
                Quat neckRot;
                f32 headBlend;
                f32 neckBlend;
                u8 unkD58[0xFA0 - 0xD58];
                Vec4 * __ptr32 __uptr unkFA0;
} BtlCtlObj;





typedef struct BtlCtlLook {
                        Vec4 offset;
                        Vec4 dir;
                        f32 height;
                        s32 enabled;
                        s32 tracking;
                        s32 snap;
} BtlCtlLook;


typedef struct BtlCtlChr {
                 s32 player;
                 s32 pad;
                 s32 side;
                 s32 objId;
                 BtlCtlPose pose;
                 u8 unk100[0x2E0 - 0x100];
                 Vec4 snapPos[6 + 1];
                 Vec4 snapRot[6 + 1];
                 u32 snapMask;
                 u8 unk3C4[0x420 - 0x3C4];
                 f32 camEye[3];
                 u8 unk42C[0x4A0 - 0x42C];
                 f32 camYaw;
                 u8 unk4A4[0x988 - 0x4A4];
                 f32 scale;
                 u8 unk98C[0xE70 - 0x98C];
                 Vec4 relPos;
                 Vec4 relRot;
                 u8 unkE90[0x12A0 - 0xE90];
                 Vec4 savedPos;
                 Vec4 savedRot;
                 s32 savedArea;
                 s32 savedFlagF;
                 s32 savedFlagE;
                 u8 unk12CC[0x1310 - 0x12CC];
                 Vec4 unk1310;
                 u8 unk1320[0x1560 - 0x1320];
                 Vec4 warpPos;
                 Vec4 warpRot;
                 u8 unk1580[0x15A0 - 0x1580];
                 BtlCtlLook look;
                 u8 unk15D0[0x1600 - 0x15D0];
} BtlCtlChr;


typedef struct BtlCtlPathPoint {
               f32 x, y, z;
               u8 unkC[0x30 - 0xC];
} BtlCtlPathPoint;

typedef struct BtlCtlPath {
              s32 count;
              BtlCtlPathPoint * __ptr32 __uptr points;
              s32 first;
} BtlCtlPath;

void BtlChar_ResetLook(BtlCtlChr *chr);
void BtlChar_UpdateLookOffset(BtlCtlChr *chr);
void BtlChar_SetLookEnabled(BtlCtlChr *chr, s32 enabled);
void BtlChar_UpdateLook(BtlCtlChr *chr);
void BtlChar_UpdateLookAlt(BtlCtlChr *chr);
s32 BtlChar_UpdateHead(BtlCtlChr *chr);

void BtlChar_ObjToPose(BtlCtlChr *chr);
void BtlChar_PoseToObj(BtlCtlChr *chr, s32 keepRoot);
void BtlChar_ApplyRootYaw(BtlCtlChr *chr);
void BtlChar_UpdateLean(BtlCtlChr *chr);
void BtlChar_Place(BtlCtlChr *chr, Vec4 *pos, Vec4 *rot, s32 area);
void BtlChar_PlaceAtStart(BtlCtlChr *chr);
void BtlChar_PlaceRestart(BtlCtlChr *chr);
void BtlChar_PlaceCenter(BtlCtlChr *chr);
void BtlChar_PlaceRelative(BtlCtlChr *chr);
void BtlChar_PlaceOnPath(BtlCtlChr *chr);
void BtlChar_PlaceCenterHigh(BtlCtlChr *chr);
s32 BtlChar_PlaceSaved(BtlCtlChr *chr);
void BtlChar_PlaceWarp(BtlCtlChr *chr);
f32 BtlChar_GetSpacing(BtlCtlChr *chr, s32 mode);
void BtlChars_UpdateHold(void);
void BtlChar_SavePlacement(BtlCtlChr *chr);
void BtlChar_SetSavedPlacement(BtlCtlChr *chr, Vec4 *pos, Vec4 *rot, Vec4 *unk1310, s32 flagF, s32 flagE);
void BtlChar_SetUnk1310(BtlCtlChr *chr, Vec4 *v);
void BtlChar_ResetUnk1310(BtlCtlChr *chr);
void BtlChar_RequestPlaceRelative(BtlCtlChr *chr, s32 arg1, s32 arg2, s32 self);
void BtlChar_RequestPlaceOnPath(BtlCtlChr *chr);
void BtlChar_ClearSnapshots(BtlCtlChr *chr);
void BtlChar_Snapshot(BtlCtlChr *chr, Vec4 *pos, Vec4 *rot, s32 n);
void BtlChars_Snapshot(s32 n);
void BtlChar_GetSnapPos(BtlCtlChr *chr, Vec4 *out, s32 n);
void BtlChar_GetSnapRot(BtlCtlChr *chr, Vec4 *out, s32 n);
void BtlChar_GetSnapDelta(BtlCtlChr *chr, Vec4 *out, s32 from, s32 to);
void BtlChar_GetMoveSince(BtlCtlChr *chr, Vec4 *out, s32 n);
# 318 "include/battle/btl_char_ctl.h"
s32 BtlInput_TestAction(BtlInputChr *chr, s32 id, s32 want);
f32 BtlInput_GetStickX(BtlInputChr *chr);
f32 BtlInput_GetStickY(BtlInputChr *chr);
f32 BtlInput_GetStickLength(BtlInputChr *chr);
f32 BtlInput_GetStickAngle(BtlInputChr *chr);
f32 BtlInput_GetStickTurnFromFacing(BtlInputChr *chr);
# 3 "/src/src/battle/btl_char_ctl_c.c" 2
# 27 "/src/src/battle/btl_char_ctl_c.c"
extern f32 Port_atan2f(f32 y, f32 x);
extern f32 Port_asinf(f32 x);
extern f32 Port_fabsf(f32 x);

extern void Vec4_Set(Vec4 *out, f32 x, f32 y, f32 z, f32 w);
extern void Vec4_Copy(Vec4 *dst, Vec4 *src);
extern void Vec4_Add(Vec4 *out, Vec4 *a, Vec4 *b);
extern void Vec4_Sub(Vec4 *out, Vec4 *a, Vec4 *b);
extern void Vec4_Scale(Vec4 *out, Vec4 *v, f32 scale);
extern void Vec3_Normalize(Vec4 *out, Vec4 *v);
extern void Vec3_Cross(Vec4 *out, Vec4 *a, Vec4 *b);
extern void Mtx_StoreIdentity(Mtx44 *m);
extern void Mtx_MulVec4(Vec4 *out, Mtx44 *m, Vec4 *v);
extern void Mtx_Mul(Mtx44 *out, Mtx44 *a, Mtx44 *b);
extern void Mtx_Copy(Mtx44 *out, Mtx44 *in);
extern void Mtx_InverseRT(Mtx44 *out, Mtx44 *in);
extern void Mtx_RotateX(Mtx44 *out, Mtx44 *in, f32 angle);
extern void Vec4_Lerp(Vec4 *out, Vec4 *a, Vec4 *b, f32 t);
extern void Vec3_RotateAxis(Vec4 *out, Vec4 *v, Vec4 *axis, f32 angle);

extern BtlCtlObj *BtlChar_GetObj(BtlCtlChr *chr);
extern BtlCtlPose *BtlChar_GetPos(BtlCtlChr *chr);
extern s32 BtlChar_TestFlag(BtlCtlChr *chr, s32 bit);
extern f32 BtlUtil_WrapAngle(f32 angle);
extern s32 *BtlMember_GetActive(BtlCtlChr *chr);
extern void BtlOpp_GetDelta(BtlCtlChr *chr, Vec4 *out);
extern void BtlOpp_GetUnk15A0(BtlCtlChr *chr, Vec4 *out);
extern f32 BtlCharApi_GetHeight(s32 objId);
extern s32 BtlParam_GetFlags(BtlCtlChr *chr);
extern BtlCtlNode *BtlObj_GetNode(BtlCtlObj *obj, s32 node);


void BtlChar_ResetLook(BtlCtlChr *chr) {
    BtlCtlLook * __ptr32 __uptr look = &chr->look;
    BtlCtlObj * __ptr32 __uptr obj = BtlChar_GetObj(chr);

    Quat_SetIdentity(&obj->headRot);
    Quat_SetIdentity(&obj->neckRot);
    obj->headBlend = 0x0p0f;
    obj->neckBlend = 0x0p0f;
    look->height = BtlCharApi_GetHeight(chr->objId) * 0xb33333p-24f;
}


void BtlChar_UpdateLookOffset(BtlCtlChr *chr) {
    Vec4 delta;
    Vec4 offset;
    BtlCtlLook * __ptr32 __uptr look = &chr->look;
    BtlCtlObj * __ptr32 __uptr obj = BtlChar_GetObj(chr);

    if (BtlChars_IsTimeStopped()) {
        BtlChar_ResetLook(chr);
    } else {
        BtlCtlNode * __ptr32 __uptr node = BtlObj_GetNode(obj, 0x2F);

        look->height += (obj->outPos.y - node->unk40.y - look->height) * 0xccccccp-26f;
        Vec4_Sub(&offset, &obj->outPos, &node->unk40);
        Vec4_Sub(&delta, &offset, &look->offset);
        Vec4_Scale(&delta, &delta, 0xccccccp-26f);
        Vec4_Add(&look->offset, &look->offset, &delta);
    }
}


void BtlChar_SetLookEnabled(BtlCtlChr *chr, s32 enabled) {
    chr->look.enabled = enabled;
}


void BtlChar_UpdateLook(BtlCtlChr *chr) {
    Vec4 q0;
    Vec4 q1;
    Mtx44 m;
    Mtx44 inv;
    Vec4 other;
    Mtx44 rotm;
    Vec4 target;
    Vec4 local;
    Vec4 fwd;
    Vec4 axis;
    Vec4 up;
    Vec4 axes[2];
    BtlCtlNode * __ptr32 __uptr head;
    BtlCtlNode * __ptr32 __uptr neck;
    s32 full;
    BtlCtlObj * __ptr32 __uptr obj;
    BtlCtlLook * __ptr32 __uptr look = &chr->look;
    s32 active;
    f32 headPitch;
    f32 neckPitch;
    f32 blend;
    f32 angle;
    f32 limA;
    f32 limB;
    f32 limC;
    f32 down;
    s32 i;

    obj = BtlChar_GetObj(chr);
    neckPitch = obj->param->neckPitch * 0xc90fdap-22f / 0xb40000p-16f;
    headPitch = obj->param->headPitch * 0xc90fdap-22f / 0xb40000p-16f;
    full = 1;
    active = 1;
    if (!BtlChar_TestFlag(chr, 5)) {
        full = 0;
        active = 0;
    }
    if (look->enabled == 0) {
        full = 0;
        active = 1;
    }
    if (BtlChar_TestFlag(chr, 0xAC)) {
        full = 0;
        active = 0;
    }
    head = BtlObj_GetNode(obj, 0x2E);
    neck = BtlObj_GetNode(obj, 0x2F);
    blend = 0x0p0f;
    Vec4_Copy(&q0, (Vec4 * __ptr32 __uptr )&head->rot);
    Vec4_Copy(&q1, (Vec4 * __ptr32 __uptr )&neck->rot);
    Mtx_Copy(&m, &head->mtx);
    Mtx_StoreIdentity(&rotm);
    Mtx_RotateX(&rotm, &rotm, neckPitch);
    Mtx_Mul(&m, &m, &rotm);
    Mtx_InverseRT(&inv, &m);
    BtlOpp_GetDelta(chr, &target);
    Vec4_Add(&target, &target, &look->offset);
    BtlOpp_GetUnk15A0(chr, &other);
    Vec4_Sub(&target, &target, &other);
    Vec3_Normalize(&target, &target);
    target.w = blend;
    if (look->snap) {
        Vec4_Copy(&look->dir, &target);
    } else {
        Vec4_Lerp(&look->dir, &target, &look->dir, 0x999999p-25f);
    }
    look->dir.w = 0x0p0f;
    if (active) {
        f32 pitch;

        Vec4_Set(&fwd, look->dir.w, look->dir.w, (-0x800000p-23f), look->dir.w);
        Mtx_MulVec4(&local, &inv, &look->dir);
        Vec3_Normalize(&local, &local);
        if (look->tracking) {
            limB = (-0x800000p-23f);
            limA = 0x800000p-23f;
            limC = 0xe66666p-23f;
        } else {
            limA = 0x999999p-24f;
            limB = (-0x999999p-24f);
            limC = 0xc00000p-23f;
        }
        angle = Port_atan2f(-local.x, -local.z);
        pitch = -Port_asinf(local.y);
        pitch += Port_fabsf(angle) * 0xccccccp-26f;
        if (-limC < angle && angle < limC && limB < pitch && pitch < limA) {
            if (!look->tracking) {
                BtlOpp_GetDelta(chr, &axis);
                angle = Port_atan2f(axis.x, axis.z);
                if (Port_fabsf(BtlUtil_WrapAngle(angle - BtlChar_GetPos(chr)->heading)) < 0xc90fdap-23f) {
                    look->tracking = 1;
                }
            }
        } else {
            look->tracking = 0;
        }
        if (look->tracking) {
            down = -(obj->param->headDownMax * 0xc90fdap-22f / 0xb40000p-16f);
            limC = obj->param->headUpMax * 0xc90fdap-22f / 0xb40000p-16f;
            limB = obj->param->headYawMax * 0xc90fdap-22f / 0xb40000p-16f;
            Vec4_Set(&up, 0x0p0f, 0x800000p-23f, 0x0p0f, 0x0p0f);
            Vec3_Cross(&axis, &local, &up);
            Vec3_Normalize(&axis, &axis);
            angle = -Port_asinf(local.y);
            angle -= Port_fabsf(Port_atan2f(-local.x, -local.z)) * local.y * 0xccccccp-26f;
            if (limC < angle) {
                Vec3_RotateAxis(&local, &local, &axis, angle - limC);
            }
            if (angle < down) {
                Vec3_RotateAxis(&local, &local, &axis, angle - down);
            }
            Vec4_Copy(&axes[0], (Vec4 * __ptr32 __uptr )inv.m[1]);
            Vec4_Set(&axes[1], 0x0p0f, 0x800000p-23f, 0x0p0f, 0x0p0f);
            for (i = 0; i < 2; i++) {
                angle = Port_atan2f(-local.x, -local.z);
                if (angle < -limB) {
                    Vec3_RotateAxis(&local, &local, &axes[i], -limB - angle);
                }
                if (limB < angle) {
                    Vec3_RotateAxis(&local, &local, &axes[i], limB - angle);
                }
            }
            Quat_FromVectors((Quat * __ptr32 __uptr )&axis, &fwd, &local, 0x800000p-24f);
            Quat_FromAxisAngle((Quat * __ptr32 __uptr )&up, 0x800000p-23f, 0x0p0f, 0x0p0f, headPitch * 0x800000p-24f);
            Quat_Mul((Quat * __ptr32 __uptr )&axis, (Quat * __ptr32 __uptr )&axis, (Quat * __ptr32 __uptr )&up);
            Quat_FromAxisAngle((Quat * __ptr32 __uptr )&up, 0x800000p-23f, 0x0p0f, 0x0p0f, neckPitch * 0x800000p-24f);
            Quat_Mul((Quat * __ptr32 __uptr )&axis, (Quat * __ptr32 __uptr )&up, (Quat * __ptr32 __uptr )&axis);
            Vec4_Copy((Vec4 * __ptr32 __uptr )&obj->headRot, &axis);
            Vec4_Copy((Vec4 * __ptr32 __uptr )&obj->neckRot, &axis);
            head->flags &= ~1;
            neck->flags &= ~1;
            blend = 0x800000p-23f;
            if (!full) {
                blend = 0x0p0f;
            }
        }
    } else {
        look->tracking = 0;
    }
    if (look->snap) {
        obj->headBlend = blend;
        obj->neckBlend = blend;
    } else {
        obj->headBlend += (blend - obj->headBlend) * 0x999999p-25f;
        obj->neckBlend += (blend - obj->neckBlend) * 0x999999p-25f;
    }
}


void BtlChar_UpdateLookAlt(BtlCtlChr *chr) {
    Vec4 q0;
    Vec4 q1;
    Mtx44 m;
    Mtx44 inv;
    Vec4 other;
    Vec4 target;
    Vec4 local;
    Vec4 tmp;
    s32 full;
    BtlCtlObj * __ptr32 __uptr obj;
    BtlCtlLook * __ptr32 __uptr look = &chr->look;
    s32 active;
    BtlCtlNode * __ptr32 __uptr head;
    BtlCtlNode * __ptr32 __uptr neck;
    f32 headPitch;
    f32 blend;
    f32 yaw;
    f32 pitch;
    f32 yawMax;
    f32 upMax;
    f32 downMax;

    obj = BtlChar_GetObj(chr);
    headPitch = obj->param->headPitch * 0xc90fdap-22f / 0xb40000p-16f;
    full = 1;
    active = 1;
    if (!BtlChar_TestFlag(chr, 5)) {
        full = 0;
        active = 0;
    }
    if (look->enabled == 0) {
        full = 0;
        active = 1;
    }
    if (BtlChar_TestFlag(chr, 0xAC)) {
        full = 0;
        active = 0;
    }
    head = BtlObj_GetNode(obj, 0x2E);
    neck = BtlObj_GetNode(obj, 0x2F);
    Vec4_Copy(&q0, (Vec4 * __ptr32 __uptr )&head->rot);
    blend = 0x0p0f;
    Vec4_Copy(&q1, (Vec4 * __ptr32 __uptr )&neck->rot);
    Mtx_Copy(&m, &head->mtx);
    Mtx_InverseRT(&inv, &m);
    BtlOpp_GetDelta(chr, &target);
    Vec4_Add(&target, &target, &look->offset);
    BtlOpp_GetUnk15A0(chr, &other);
    Vec4_Sub(&target, &target, &other);
    Vec3_Normalize(&target, &target);
    target.w = blend;
    if (look->snap) {
        Vec4_Copy(&look->dir, &target);
    } else {
        Vec4_Lerp(&look->dir, &target, &look->dir, 0x999999p-25f);
    }
    look->dir.w = 0x0p0f;
    if (active) {
        Mtx_MulVec4(&local, &inv, &look->dir);
        Vec3_Normalize(&local, &local);
        if (look->tracking) {
            upMax = 0xa66666p-23f;
            downMax = (-0xa66666p-23f);
            yawMax = 0xa00000p-22f;
        } else {
            upMax = 0xccccccp-24f;
            downMax = (-0xccccccp-24f);
            yawMax = 0xe66666p-23f;
        }
        yaw = Port_atan2f(-local.x, -local.z);
        pitch = -Port_asinf(local.y);
        pitch += Port_fabsf(yaw) * 0xccccccp-26f;
        if (-yawMax < yaw && yaw < yawMax && downMax < pitch && pitch < upMax) {
            if (!look->tracking) {
                f32 dir;

                BtlOpp_GetDelta(chr, &tmp);
                dir = Port_atan2f(tmp.x, tmp.z);
                if (Port_fabsf(BtlUtil_WrapAngle(dir - BtlChar_GetPos(chr)->heading)) < 0xc90fdap-23f) {
                    look->tracking = 1;
                }
            }
        } else {
            look->tracking = 0;
        }
        if (look->tracking) {
            f32 up = obj->param->headUpMax * 0xc90fdap-22f / 0xb40000p-16f;
            f32 down = -(obj->param->headDownMax * 0xc90fdap-22f / 0xb40000p-16f);
            f32 side = obj->param->headYawMax * 0xc90fdap-22f / 0xb40000p-16f;

            if (up < pitch) {
                pitch = up;
            }
            if (pitch < down) {
                pitch = down;
            }
            if (yaw < -side) {
                yaw = -side;
            }
            if (side < yaw) {
                yaw = side;
            }
            Quat_FromAxisAngle(&obj->headRot, 0x0p0f, 0x800000p-23f, 0x0p0f, yaw);
            Quat_FromAxisAngle(&obj->neckRot, 0x800000p-23f, 0x0p0f, 0x0p0f, headPitch - pitch);
            head->flags &= ~1;
            neck->flags &= ~1;
            blend = 0x800000p-23f;
            if (!full) {
                blend = 0x0p0f;
            }
        }
    } else {
        look->tracking = 0;
    }
    if (look->snap) {
        obj->headBlend = blend;
        obj->neckBlend = blend;
    } else {
        obj->headBlend += (blend - obj->headBlend) * 0x999999p-25f;
        obj->neckBlend += (blend - obj->neckBlend) * 0x999999p-25f;
    }
}


s32 BtlChar_UpdateHead(BtlCtlChr *chr) {
    if (!(BtlParam_GetFlags(chr) & 0x20)) {
        if (*BtlMember_GetActive(chr) == 0x99) {
            BtlChar_UpdateLookAlt(chr);
        } else {
            BtlChar_UpdateLook(chr);
        }
    }
}
