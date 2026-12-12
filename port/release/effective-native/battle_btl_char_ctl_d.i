# 1 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_char_ctl_d.c"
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
# 1 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_char_ctl_d.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_char_ctl_d.c" 2

# 1 "port/include/mod_grab_interrupt.h" 1




int Port_GrabThirdParty(int source, int target);
void Port_GrabRecoil(int source, int target, int reaction, float push);
int Port_GrabInterrupted(int actor);
void Port_GrabClearInterruption(int actor);
# 4 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_char_ctl_d.c" 2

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
# 6 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_char_ctl_d.c" 2
# 1 "include/sys/mathf.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/mathf.h" 2







f32 Mathf_WrapAngle(f32 angle, f32 half);
f32 Mathf_Sin(f32 angle);
f32 Mathf_SinFast(f32 angle);
f32 Mathf_Cos(f32 angle);
f32 Mathf_CosFast(f32 angle);
f32 Mathf_Tan(f32 angle);
f32 Mathf_Sqrt(f32 x);
void Mathf_SinCos(f32 *out, f32 angle);
f32 Mathf_Asin(f32 x);
f32 Mathf_Acos(f32 x);
f32 Mathf_Atan(f32 x);
# 7 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_char_ctl_d.c" 2
# 28 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_char_ctl_d.c"
extern f32 Port_atan2f(f32 y, f32 x);

extern void Vec4_Set(Vec4 *out, f32 x, f32 y, f32 z, f32 w);
extern void Vec4_Copy(Vec4 *dst, Vec4 *src);
extern void Vec4_Add(Vec4 *out, Vec4 *a, Vec4 *b);
extern void Vec4_Sub(Vec4 *out, Vec4 *a, Vec4 *b);
extern void Vec4_Scale(Vec4 *out, Vec4 *v, f32 scale);
extern f32 Vec3_Length(Vec4 *v);
extern void Mtx_StoreIdentity(Mtx44 *m);
extern void Mtx_MulVec4(Vec4 *out, Mtx44 *m, Vec4 *v);
extern void Mtx_RotateZ(Mtx44 *out, Mtx44 *in, f32 angle);
extern void Mtx_RotateX(Mtx44 *out, Mtx44 *in, f32 angle);
extern void Mtx_RotateY(Mtx44 *out, Mtx44 *in, f32 angle);
extern void Vec4_SetZeroW1(Vec4 *v);
extern void Vec4_SetZero(Vec4 *v);

extern BtlCtlRoster * __ptr32 __uptr gBtlChars;
extern Vec4 D_002EC2A0;

extern s32 BtlChar_GetCount(void);
extern BtlCtlChr *BtlChar_Get(s32 index);
extern BtlCtlObj *BtlChar_GetObj(BtlCtlChr *chr);
extern BtlCtlPose *BtlChar_GetPos(BtlCtlChr *chr);
extern s32 BtlChar_IsFrozen(BtlCtlChr *chr);
extern s32 BtlChar_TestFlag(BtlCtlChr *chr, s32 bit);
extern void BtlChar_SetFlag(BtlCtlChr *chr, s32 bit);
extern void BtlChar_SetHeldFlag(BtlCtlChr *chr, s32 bit);
extern void BtlChar_ClearFlag(BtlCtlChr *chr, s32 bit);
extern f32 BtlUtil_WrapAngle(f32 angle);
extern void BtlUtil_WrapAngles(Vec4 *dst, Vec4 *src);
extern s32 BtlOpp_GetPlayer(BtlCtlChr *chr);
extern f32 BtlOpp_GetHeight(BtlCtlChr *chr);
extern s32 BtlAct_GetCurrent(BtlCtlChr *chr);
extern f32 BtlCharApi_GetHeight(s32 objId);
extern f32 BtlCharApi_GetCenterHeight(s32 objId);
extern f32 BtlCharApi_GetRadius(s32 objId);
extern void BtlCharApi_GetNodePos(s32 objId, s32 node, Vec4 *out);
extern void BtlSuper_GetStagePlacement(BtlCtlChr *target, s32 arg1, s32 arg2, Vec4 *pos, Vec4 *rot);
extern s32 BtlStage_FindZoneNear(s32 arg0, Vec4 *pos);
extern f32 BtlStage_GetTop(void);
extern BtlCtlPath *BtlStage_GetPath(s32 arg0);
extern s32 BtlStage_GetStartPlace(s32 player, Vec4 *pos, Vec4 *rot, s32 restart);
extern s32 BtlStage_GetPlace(Vec4 *pos, Vec4 *rot);
extern void BtlObjBody_Reset(BtlCtlObj *obj);
extern void BtlObjXf_Update(BtlCtlObj *obj);
extern void BtlObjPose_CalcMatrices(BtlCtlObj *obj);
extern BtlCtlNode *BtlObj_GetNode(BtlCtlObj *obj, s32 node);


void BtlChar_ObjToPose(BtlCtlChr *chr) {
    BtlCtlObj * __ptr32 __uptr obj = BtlChar_GetObj(chr);
    BtlCtlPose * __ptr32 __uptr pose = BtlChar_GetPos(chr);
    BtlCtlNode * __ptr32 __uptr node;
    Quat q;


    {extern void Port_GiantRootPosition(const void*,Vec4*,const Vec4*);Vec4 anchor,root;
     Vec4_Add(&anchor,&pose->pos,&pose->move);Port_GiantRootPosition(obj,&root,&anchor);Vec4_Sub(&pose->pos,&root,&pose->move);}



    Vec4_Copy(&pose->rot, &obj->rot);
    node = BtlObj_GetNode(obj, 0);
    if (node != 0) {
        Vec4_Copy(&pose->rootPos, &node->pos);
        Vec4_Copy((Vec4 * __ptr32 __uptr )&q, (Vec4 * __ptr32 __uptr )&node->rot);
        Quat_ToEuler(&pose->rootRot, &q);
    } else {
        Vec4_SetZeroW1(&pose->rootPos);
        Vec4_SetZero(&pose->rootRot);
    }
}


void BtlChar_PoseToObj(BtlCtlChr *chr, s32 keepRoot) {
    Vec4 old;
    Mtx44 m;
    Vec4 v;
    BtlCtlObj * __ptr32 __uptr obj = BtlChar_GetObj(chr);
    BtlCtlPose * __ptr32 __uptr pose = BtlChar_GetPos(chr);
    s32 apply;

    Vec4_Copy(&old, &obj->pos);
    Vec4_Add(&obj->pos, &pose->pos, &pose->move);
    Vec4_Copy(&obj->rot, &pose->rot);
    obj->scale = chr->scale;

    {extern float Port_GiantScale(const void*);obj->scale*=Port_GiantScale(obj);}

    if (BtlChar_TestFlag(chr, 0x2B)) {
        apply = 0;
    } else {
        apply = 1;
    }
    if (keepRoot == 0) {
        apply = 1;
    }
    if (apply) {
        Mtx_StoreIdentity(&m);
        Mtx_RotateY(&m, &m, 0xc90fdap-22f);
        Mtx_RotateY(&m, &m, obj->rot.y);
        Mtx_RotateX(&m, &m, obj->rot.x);
        Mtx_RotateZ(&m, &m, obj->rot.z);
        Mtx_MulVec4(&v, &m, &pose->rootPos);
        Vec4_Scale(&v, &v, obj->scale);
        Vec4_Sub(&obj->pos, &obj->pos, &v);
    }
    Vec4_Sub((Vec4 * __ptr32 __uptr )&m, &obj->pos, &old);
    if (Vec3_Length((Vec4 * __ptr32 __uptr )&m) < 0x83126ep-33f) {
        Vec4_Copy(&obj->pos, &old);
    }
    BtlObjXf_Update(obj);
}




void BtlChar_ApplyRootYaw(BtlCtlChr *chr) {
    BtlCtlPose * __ptr32 __uptr pose = BtlChar_GetPos(chr);

    if (BtlChar_TestFlag(chr, 0x33) && !BtlChar_TestFlag(chr, 0x94)) {
        f32 yaw = pose->rootRot.y;

        pose->heading = pose->rot.y = BtlUtil_WrapAngle(yaw + pose->rot.y);
        pose->speed *= Mathf_Cos(yaw);
    }
}


void BtlChar_UpdateLean(BtlCtlChr *chr) {
    BtlCtlPose * __ptr32 __uptr pose = BtlChar_GetPos(chr);
    BtlCtlObj * __ptr32 __uptr obj = BtlChar_GetObj(chr);
    Vec4 angles;

    Vec4_Set(&angles, -pose->leanX, 0x0p0f, pose->leanZ, 0x0p0f);
    Quat_FromEuler(&obj->lean, &angles);
}


void BtlChar_Place(BtlCtlChr *chr, Vec4 *pos, Vec4 *rot, s32 area) {
    BtlCtlPose * __ptr32 __uptr pose = BtlChar_GetPos(chr);
    BtlCtlObj * __ptr32 __uptr obj = BtlChar_GetObj(chr);

    Vec4_Copy(&pose->pos, pos);
    Vec4_Copy(&pose->rot, rot);
    Vec4_Copy(&pose->unk30, &D_002EC2A0);
    Vec4_Copy(&pose->unk40, &D_002EC2A0);
    pose->heading = rot->y;
    pose->speed = 0x0p0f;
    pose->unk98 = 0x0p0f;
    pose->unk9C = 0x0p0f;
    Vec4_Copy(&obj->pos, pos);
    Vec4_Copy(&obj->outPos, pos);
    Vec4_Copy(&obj->rot, rot);
    obj->area = area;
    chr->camEye[0] = pos->x;
    chr->camEye[1] = pos->y - BtlCharApi_GetHeight(chr->objId);
    chr->camEye[2] = pos->z;
    chr->camYaw = rot->y;
    pose->dir.x = Mathf_Sin(rot->y);
    pose->dir.y = 0x0p0f;
    pose->dir.z = Mathf_Cos(rot->y);
    pose->dir.w = 0x0p0f;
    BtlChar_SetFlag(chr, 0xCD);
    BtlChar_SetFlag(chr, 0x24);
    BtlChar_SetFlag(chr, 0x3F);
    BtlObjBody_Reset(obj);
}


void BtlChar_PlaceAtStart(BtlCtlChr *chr) {
    Vec4 pos;
    Vec4 rot;

    ({ __auto_type __r2l1 = (BtlStage_GetStartPlace(chr->player, &pos, &rot, 0)); __auto_type __r2l2 = (&rot); __auto_type __r2l3 = (&pos); __auto_type __r2l4 = (chr); BtlChar_Place(__r2l4, __r2l3, __r2l2, __r2l1); });
}


void BtlChar_PlaceRestart(BtlCtlChr *chr) {
    Vec4 pos;
    Vec4 rot;


    extern s32 Port_TeamShotVisibility(s32 actor);
    if (Port_TeamShotVisibility(chr->player) == 1) return;

    if (BtlChar_TestFlag(chr, 0xF3)) {
        ({ __auto_type __r2l5 = (BtlStage_GetStartPlace(chr->player, &pos, &rot, 1)); __auto_type __r2l6 = (&rot); __auto_type __r2l7 = (&pos); __auto_type __r2l8 = (chr); BtlChar_Place(__r2l8, __r2l7, __r2l6, __r2l5); });
    }
}


void BtlChar_PlaceCenter(BtlCtlChr *chr) {
    Vec4 pos;
    Vec4 rot;

    if (BtlChar_TestFlag(chr, 0xF4)) {
        ({ __auto_type __r2l9 = (BtlStage_GetPlace(&pos, &rot)); __auto_type __r2l10 = (&rot); __auto_type __r2l11 = (&pos); __auto_type __r2l12 = (chr); BtlChar_Place(__r2l12, __r2l11, __r2l10, __r2l9); });
    }
}



static struct {
    Vec4 origin;
    Vec4 shift;
    int initialized;
    int anchored;
} sLocalCinematic[16];
static Vec4 sLocalPlacementShift[16];
static unsigned int sLocalPlacementFrame[16];
static unsigned char sLocalPlacementPending[16];

int Port_LocalCinematicsEnabled(void) {
    extern int Port_Setting(const char *, int);
    extern int Battle_GetMode(void), Port_NetActive(void), BattleReplay_IsActive(void);
    return Port_Setting("local_cinematics", 0) == 1 && Battle_GetMode() != 1 &&
           !Port_NetActive() && !BattleReplay_IsActive();
}

void Port_LocalCinematicBegin(BtlCtlChr *chr) {
    const int object = chr->objId;
    if ((u32)object >= 16)
        return;
    sLocalCinematic[object].initialized = Port_LocalCinematicsEnabled();
    sLocalCinematic[object].anchored = 0;
    sLocalPlacementPending[object] = 0;
    if (sLocalCinematic[object].initialized)
        sLocalCinematic[object].origin = BtlChar_GetPos(chr)->pos;
}

static void local_cinematic_queue(BtlCtlChr *chr, BtlCtlChr *caster, int level) {
    extern unsigned int gGsFrame;
    extern void Port_Dbg3(const char *, int, int, int, int);
    const int object = chr->objId;
    const int owner = caster->objId;
    Vec4 anchor, rotation;
    if ((u32)object >= 16 || (u32)owner >= 16 || (u32)level >= 5)
        return;
    if (!sLocalCinematic[owner].initialized)
        return;
    if (!sLocalCinematic[owner].anchored) {
        BtlStage_GetPlace(&anchor, &rotation);
        Vec4_Add(&anchor, &anchor, &chr->relPos);
        Vec4_Sub(&sLocalCinematic[owner].shift, &sLocalCinematic[owner].origin, &anchor);
        sLocalCinematic[owner].shift.w = 0x0p0f;
        sLocalCinematic[owner].anchored = 1;
        Port_Dbg3("local cinematic anchor frame caster step", gGsFrame, owner, level, 0);
    }
    sLocalPlacementShift[object] = sLocalCinematic[owner].shift;
    sLocalPlacementFrame[object] = gGsFrame;
    sLocalPlacementPending[object] = 1;
}


void BtlChar_PlaceRelative(BtlCtlChr *chr) {
    Vec4 pos;
    Vec4 rot;

    if (BtlChar_TestFlag(chr, 0xF6)) {
        s32 area = BtlStage_GetPlace(&pos, &rot);

        Vec4_Add(&pos, &pos, &chr->relPos);

        {
            extern unsigned int gGsFrame;
            const int object = chr->objId;
            if ((u32)object < 16 && sLocalPlacementPending[object]) {
                sLocalPlacementPending[object] = 0;
                if (gGsFrame - sLocalPlacementFrame[object] <= 1) {
                    s32 localArea;
                    Vec4_Add(&pos, &pos, &sLocalPlacementShift[object]);
                    localArea = BtlStage_FindZoneNear(-1, &pos);
                    if (localArea >= 0)
                        area = localArea;
                }
            }
        }

        Vec4_Add(&rot, &rot, &chr->relRot);
        BtlUtil_WrapAngles(&rot, &rot);

        {
            static int trace = -1;
            extern char *getenv(const char *);
            extern void Port_Dbg3(const char *, int, int, int, int);
            if (trace < 0)
                trace = getenv("BT3_CINEMATIC_POSITION_TRACE") != 0;
            if (trace) {
                const Vec4 * __ptr32 __uptr before = &BtlChar_GetPos(chr)->pos;
                Port_Dbg3("relative before", chr->side, before->x * 100, before->y * 100, before->z * 100);
                union { f32 f; s32 bits; } x = {pos.x}, y = {pos.y}, z = {pos.z};
                Port_Dbg3("relative destination xyz bits", chr->side, x.bits, y.bits, z.bits);
            }
        }

        BtlChar_Place(chr, &pos, &rot, area);
    }
}




extern s32 gPortClash[2];






void BtlChar_PlaceOnPath(BtlCtlChr *chr) {
    Vec4 side;
    Vec4 delta;
    Vec4 pos;
    Vec4 rot;
    s32 * __ptr32 __uptr work = gBtlChars->unk7C;

    if (BtlChar_TestFlag(chr, 0xF8)) {
        BtlCtlPath * __ptr32 __uptr path = BtlStage_GetPath(work[2]);

        if (path != 0) {
            s32 index = work[3] % (path->count - path->first) + path->first;
            BtlCtlPathPoint * __ptr32 __uptr first = path->points;
            BtlCtlPathPoint * __ptr32 __uptr point = &first[index];
            f32 len;
            f32 margin;

            delta.x = point->x - first->x;
            delta.y = point->y - first->y;
            delta.z = point->z - first->z;
            delta.w = 0x0p0f;
            side.x = delta.z;
            side.y = 0x0p0f;
            side.z = -delta.x;
            side.w = 0x0p0f;
            len = Vec3_Length(&side);
            if (len < 0x83126ep-33f) {
                return;
            }
            margin = 0xf00000p-19f;
            ({ __auto_type __r2l13 = ((BtlCharApi_GetRadius(chr->objId) + margin) / len); __auto_type __r2l14 = (&side); __auto_type __r2l15 = (&side); Vec4_Scale(__r2l15, __r2l14, __r2l13); });
            pos.x = point->x;
            pos.y = point->y + BtlCharApi_GetCenterHeight(chr->objId);
            pos.z = point->z;
            pos.w = 0x800000p-23f;
            rot.x = 0x0p0f;
            rot.y = 0x0p0f;
            rot.z = 0x0p0f;
            rot.w = 0x0p0f;
            if (chr->player == gPortClash[0]) {
                Vec4_Sub(&pos, &pos, &side);
                rot.y = Port_atan2f(side.x, side.z);
            } else {
                Vec4_Add(&pos, &pos, &side);
                rot.y = Port_atan2f(-side.x, -side.z);
            }
            ({ __auto_type __r2l16 = (BtlStage_FindZoneNear(-1, &pos)); __auto_type __r2l17 = (&rot); __auto_type __r2l18 = (&pos); __auto_type __r2l19 = (chr); BtlChar_Place(__r2l19, __r2l18, __r2l17, __r2l16); });
        }
    }
}


void BtlChar_PlaceCenterHigh(BtlCtlChr *chr) {
    Vec4 pos;
    Vec4 rot;

    if (BtlChar_TestFlag(chr, 0xF7)) {
        s32 area = BtlStage_GetPlace(&pos, &rot);
        f32 y = BtlStage_GetTop();

        pos.y = y + BtlCharApi_GetHeight(chr->objId) * 0x800000p-24f;
        BtlChar_Place(chr, &pos, &rot, area);
    }
}


s32 BtlChar_PlaceSaved(BtlCtlChr *chr) {
    if (BtlChar_TestFlag(chr, 0xF5)) {
        BtlChar_Place(chr, &chr->savedPos, &chr->savedRot, chr->savedArea);
        if (chr->savedFlagF) {
            BtlChar_SetHeldFlag(chr, 0xF);
        } else {
            BtlChar_ClearFlag(chr, 0xF);
        }
        if (chr->savedFlagE) {
            BtlChar_SetHeldFlag(chr, 0xE);
        } else {
            BtlChar_ClearFlag(chr, 0xE);
        }
        if (chr->savedFlagF) {
            BtlChar_SetFlag(chr, 0x10);
        }
    }
}


void BtlChar_PlaceWarp(BtlCtlChr *chr) {
    Vec4 pos;
    Vec4 rot;
    s32 changed = 0;
    s32 area;

    switch (BtlAct_GetCurrent(chr)) {
    case 4:
    case 7:
    case 8:
    case 9:
    case 10:
        ({ __auto_type __r2l20 = (&BtlChar_GetPos(chr)->pos); __auto_type __r2l21 = (&pos); Vec4_Copy(__r2l21, __r2l20); });
        ({ __auto_type __r2l22 = (&BtlChar_GetPos(chr)->rot); __auto_type __r2l23 = (&rot); Vec4_Copy(__r2l23, __r2l22); });
        area = BtlChar_GetObj(chr)->area;
        if (BtlChar_TestFlag(chr, 0xFC)) {
            BtlChar_ClearFlag(chr, 0xFC);
            changed = 1;
            Vec4_Copy(&pos, &chr->warpPos);
            area = BtlStage_FindZoneNear(-1, &pos);
        }
        if (BtlChar_TestFlag(chr, 0xFD)) {
            BtlChar_ClearFlag(chr, 0xFD);
            changed = 1;
            Vec4_Copy(&rot, &chr->warpRot);
        }
        if (changed) {
            BtlChar_Place(chr, &pos, &rot, area);
        }
        break;
    }
}


f32 BtlChar_GetSpacing(BtlCtlChr *chr, s32 mode) {
    f32 r = 0x0p0f;

    r += BtlCharApi_GetHeight(chr->objId);
    r += BtlOpp_GetHeight(chr);
    switch (mode) {
    case 0:
        if (BtlChar_TestFlag(chr, 0x13)) {
            r += 0xa00000p-18f;
        } else {
            r += 0xf00000p-19f;
        }
        break;
    case 1:
        r += 0xf00000p-19f;
        break;
    case 2:
        r += 0xf00000p-19f;
        break;
    }
    return r;
}



static unsigned char sGrabPartner[16];
static unsigned char sGrabInterrupted[16];

static int grab_victim_action(int action) {
    return action == 0xB8 || action == 0xBA || action == 0xBC;
}

static void grab_snapshot(void) {
    extern int Port_StoryHeld(int);
    int i;

    for (i = 0; i < 16; ++i)
        sGrabPartner[i] = 0;
    for (i = 0; i < BtlChar_GetCount() && i < 16; ++i) {
        BtlCtlChr * __ptr32 __uptr chr = BtlChar_Get(i);
        int action = BtlAct_GetCurrent(chr);
        int victim;

        if (action != 0xB7 && action != 0xB9 && action != 0xBB)
            continue;
        victim = BtlOpp_GetPlayer(chr);
        if (victim < 0 || victim >= BtlChar_GetCount() || victim >= 16 ||
            Port_StoryHeld(i) || Port_StoryHeld(victim))
            continue;
        if (BtlAct_GetCurrent(BtlChar_Get(victim)) != action + 1 ||
            BtlOpp_GetPlayer(BtlChar_Get(victim)) != i)
            continue;
        if (!BtlChar_TestFlag(chr, 0x8B) ||
            !({ __auto_type __r2l24 = (BtlChar_Get(victim)); BtlChar_TestFlag(__r2l24, 0x97); }))
            continue;
        sGrabPartner[i] = victim + 1;
        sGrabPartner[victim] = i + 1;
    }
}

int Port_GrabThirdParty(int source, int target) {
    return source >= 0 && source < BtlChar_GetCount() &&
           target >= 0 && target < 16 && source != target &&
           sGrabPartner[target] && sGrabPartner[target] != source + 1;
}

int Port_GrabInterrupted(int actor) {
    return (unsigned)actor < 16 && sGrabInterrupted[actor];
}

void Port_GrabClearInterruption(int actor) {
    if ((unsigned)actor < 16)
        sGrabInterrupted[actor] = 0;
}

void Port_GrabRecoil(int source, int target, int reaction, float push) {
    extern void Port_GrabDiscardDamage(int);
    int other, thrower;

    if (!Port_GrabThirdParty(source, target) || Port_GrabInterrupted(target) ||
        reaction <= 2)
        return;

    if (push == 0x0p0f &&
        !(reaction == 7 || (reaction >= 10 && reaction <= 19) || (reaction >= 31 && reaction <= 33) ||
          reaction == 37 || reaction == 38 || reaction == 39 || reaction == 40))
        return;
    other = sGrabPartner[target] - 1;
    thrower = grab_victim_action(BtlAct_GetCurrent(BtlChar_Get(target))) ? other : target;
    Port_GrabDiscardDamage(thrower);
    sGrabInterrupted[target] = 1;
    sGrabInterrupted[other] = 1;
}



void BtlChars_UpdateHold(void) {
    Vec4 holderPos;
    Vec4 heldPos;
    Vec4 delta;
    BtlCtlChr * __ptr32 __uptr held = 0;
    BtlCtlChr * __ptr32 __uptr holder = 0;
    s32 i;


    grab_snapshot();

    for (i = 0; i < BtlChar_GetCount(); i++) {
        BtlCtlChr * __ptr32 __uptr chr = BtlChar_Get(i);

        if (!BtlChar_IsFrozen(chr)) {
            if (BtlChar_TestFlag(chr, 0x8B)) {
                holder = chr;
            }
            if (BtlChar_TestFlag(chr, 0x97)) {
                held = chr;
            }
        }
    }
    if (holder != 0 && held != 0 && holder != held) {
        BtlCtlObj * __ptr32 __uptr holderObj = BtlChar_GetObj(holder);
        BtlCtlObj * __ptr32 __uptr heldObj = BtlChar_GetObj(held);
        s32 node = heldObj->holdNode;

        BtlCharApi_GetNodePos(holder->objId, 0x34, &holderPos);
        BtlCharApi_GetNodePos(held->objId, node, &heldPos);
        if (BtlChar_TestFlag(holder, 0x9B)) {
            Vec4_Sub(&delta, &heldPos, &holderPos);
            if (BtlChar_TestFlag(held, 0x34)) {
                Vec4_Scale(&delta, &delta, 0x800000p-23f - heldObj->unkC84);
            }
            ({ __auto_type __r2l25 = (&delta); __auto_type __r2l26 = (&BtlChar_GetPos(holder)->pos); __auto_type __r2l27 = (&BtlChar_GetPos(holder)->pos); Vec4_Add(__r2l27, __r2l26, __r2l25); });
            BtlChar_PoseToObj(holder, 0);
            BtlObjPose_CalcMatrices(holderObj);
            BtlChar_ObjToPose(holder);
        } else {
            Vec4_Sub(&delta, &holderPos, &heldPos);
            if (BtlChar_TestFlag(held, 0x34)) {
                Vec4_Scale(&delta, &delta, 0x800000p-23f - heldObj->unkC84);
            }
            ({ __auto_type __r2l28 = (&delta); __auto_type __r2l29 = (&BtlChar_GetPos(held)->pos); __auto_type __r2l30 = (&BtlChar_GetPos(held)->pos); Vec4_Add(__r2l30, __r2l29, __r2l28); });
            BtlChar_PoseToObj(held, 0);
            BtlObjPose_CalcMatrices(heldObj);
            BtlChar_ObjToPose(held);
            BtlChar_SetFlag(held, 0x23);
        }
    }
}


void BtlChar_SavePlacement(BtlCtlChr *chr) {
    BtlCtlObj * __ptr32 __uptr obj = BtlChar_GetObj(chr);

    ({ __auto_type __r2l31 = (&BtlChar_GetPos(chr)->pos); __auto_type __r2l32 = (&chr->savedPos); Vec4_Copy(__r2l32, __r2l31); });
    ({ __auto_type __r2l33 = (&BtlChar_GetPos(chr)->rot); __auto_type __r2l34 = (&chr->savedRot); Vec4_Copy(__r2l34, __r2l33); });
    Vec4_Copy(&chr->unk1310, obj->unkFA0);
    chr->savedArea = BtlChar_GetObj(chr)->area;
    chr->savedFlagF = BtlChar_TestFlag(chr, 0xF);
    chr->savedFlagE = BtlChar_TestFlag(chr, 0xE);
}


void BtlChar_SetSavedPlacement(BtlCtlChr *chr, Vec4 *pos, Vec4 *rot, Vec4 *unk1310, s32 flagF, s32 flagE) {
    Vec4_Copy(&chr->savedPos, pos);
    Vec4_Copy(&chr->savedRot, rot);
    Vec4_Copy(&chr->unk1310, unk1310);
    chr->savedArea = BtlStage_FindZoneNear(-1, pos);
    chr->savedFlagF = flagF;
    chr->savedFlagE = flagE;
}


void BtlChar_SetUnk1310(BtlCtlChr *chr, Vec4 *v) {
    Vec4_Copy(&chr->unk1310, v);
    BtlChar_SetFlag(chr, 0x55);
}


void BtlChar_ResetUnk1310(BtlCtlChr *chr) {
    BtlCtlObj * __ptr32 __uptr obj = BtlChar_GetObj(chr);

    Vec4_Copy(&chr->unk1310, obj->unkFA0);
}


void BtlChar_RequestPlaceRelative(BtlCtlChr *chr, s32 arg1, s32 arg2, s32 self) {
    BtlCtlChr * __ptr32 __uptr target = chr;

    if (!self) {
        target = BtlChar_Get(BtlOpp_GetPlayer(chr));
    }

    {
        extern s32 BtlSuper_GetId(BtlCtlChr *, s32);
        extern void Port_Dbg3(const char *, int, int, int, int);
        const int local = Port_LocalCinematicsEnabled();
        const int id = (local && target && (u32)(arg1 - 2) < 3)
                     ? BtlSuper_GetId(target, arg1) : -1;
        const int global = id >= 0 && local;
        const int profile = global && (id == 698 || id == 614 || id == 616);
        if ((u32)arg2 < 5 && profile) {
            extern void Port_Case06BlendPhase(int, unsigned int, int, int, int);
            extern unsigned int gGsFrame;
            Port_Case06BlendPhase(chr->objId, gGsFrame, id, arg2, self);
            Port_Dbg3("case06 bypass stage placement", chr->side, target->side, arg1, arg2);
            return;
        }
        BtlSuper_GetStagePlacement(target, arg1, arg2, &chr->relPos, &chr->relRot);
        {
            extern int Battle_GetStage(void), PortStages_ImportedArena(int);


            if (target && (u32)(arg1 - 2) < 3 && (arg2 == 1 || arg2 == 2) &&
                PortStages_ImportedArena(Battle_GetStage()) == 2 &&
                BtlSuper_GetId(target, arg1) == 710) {
                extern unsigned int gGsFrame;
                chr->relPos.y -= 0x820000p-17f;
                Port_Dbg3("red ribbon dragon fist placement", gGsFrame, chr->side, arg2, 65);
            }
        }
        if (global && (u32)arg2 < 5) {
            extern void Port_Case06BlendPhase(int, unsigned int, int, int, int);
            extern unsigned int gGsFrame;
            local_cinematic_queue(chr, target, arg2);
            Port_Case06BlendPhase(chr->objId, gGsFrame, id, arg2, self);
        }
    }



    BtlChar_SetFlag(chr, 0xF6);
}


void BtlChar_RequestPlaceOnPath(BtlCtlChr *chr) {
    BtlChar_SetFlag(chr, 0xF8);
}


void BtlChar_ClearSnapshots(BtlCtlChr *chr) {
    chr->snapMask = 0;
}


void BtlChar_Snapshot(BtlCtlChr *chr, Vec4 *pos, Vec4 *rot, s32 n) {
    Vec4_Copy(&chr->snapPos[n], pos);
    Vec4_Copy(&chr->snapRot[n], rot);
    chr->snapMask |= 1 << n;
    Vec4_Copy(&chr->snapPos[6], pos);
    Vec4_Copy(&chr->snapRot[6], rot);
    chr->snapMask |= 1 << 6;
}


void BtlChars_Snapshot(s32 n) {
    s32 i;

    for (i = 0; i < BtlChar_GetCount(); i++) {
        BtlCtlChr * __ptr32 __uptr chr = BtlChar_Get(i);
        BtlCtlPose * __ptr32 __uptr pose = BtlChar_GetPos(chr);

        BtlChar_Snapshot(chr, &pose->pos, &pose->rot, n);
    }
}


void BtlChar_GetSnapPos(BtlCtlChr *chr, Vec4 *out, s32 n) {
    if (chr->snapMask & (1 << n)) {
        Vec4_Copy(out, &chr->snapPos[n]);
    } else {
        ({ __auto_type __r2l35 = (&BtlChar_GetPos(chr)->pos); __auto_type __r2l36 = (out); Vec4_Copy(__r2l36, __r2l35); });
    }
}


void BtlChar_GetSnapRot(BtlCtlChr *chr, Vec4 *out, s32 n) {
    if (chr->snapMask & (1 << n)) {
        Vec4_Copy(out, &chr->snapRot[n]);
    } else {
        ({ __auto_type __r2l37 = (&BtlChar_GetPos(chr)->rot); __auto_type __r2l38 = (out); Vec4_Copy(__r2l38, __r2l37); });
    }
}


void BtlChar_GetSnapDelta(BtlCtlChr *chr, Vec4 *out, s32 from, s32 to) {
    Vec4 a;
    Vec4 b;

    BtlChar_GetSnapPos(chr, &a, from);
    BtlChar_GetSnapPos(chr, &b, to);
    Vec4_Sub(out, &b, &a);
}


void BtlChar_GetMoveSince(BtlCtlChr *chr, Vec4 *out, s32 n) {
    Vec4 a;

    BtlChar_GetSnapPos(chr, &a, n);
    ({ __auto_type __r2l39 = (&a); __auto_type __r2l40 = (&BtlChar_GetPos(chr)->pos); __auto_type __r2l41 = (out); Vec4_Sub(__r2l41, __r2l40, __r2l39); });
}
