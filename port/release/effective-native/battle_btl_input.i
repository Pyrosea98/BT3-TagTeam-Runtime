# 1 "/src/src/battle/btl_input.c"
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
# 1 "/src/src/battle/btl_input.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/battle/btl_input.c" 2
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
# 3 "/src/src/battle/btl_input.c" 2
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
# 4 "/src/src/battle/btl_input.c" 2

# 1 "include/sys/pad.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/pad.h" 2
# 84 "include/sys/pad.h"
typedef struct Pad2SocketParam {
               u32 option;
               s32 port;
               s32 slot;
               s32 number;
               u8 name[16];
} Pad2SocketParam;


typedef struct Pad {
                u8 work[0x100];
                s32 socket;
                s32 state;
                s32 phase;
                u8 profile[4];
                s32 profileSize;
                u8 data[18];
                s32 dataSize;
                u16 vibData;
                u8 vibProfile[2];
                f32 left[2];
                f32 right[2];
                s32 unk140;
                s32 unk144;
                u32 held;
                u32 prev;
                u32 pressed;
                u32 repeat;
                s32 repeatTimer;
                u32 repeatLast;
                f32 vibPower;
                s32 vibSmall;
                u8 unk168[0x18];
                s32 status;
                s32 lastStatus;
                u32 gameHeld;
                u32 gamePressed;
                u32 gameRepeat;
                s32 gameRepeatTimer;
                u32 gameRepeatLast;
                s32 repeatDelay;
                s32 repeatInterval;
                f32 gameLeft[2];
                f32 gameRight[2];
                u8 unk1B4[0xC];
} __attribute__((aligned(16))) Pad;

extern Pad gPad[2];




extern Pad gPortPad[2];
Pad *Port_Pad(s32 pad);


void Pad_Init(void);
void Pad_Stub0(void);
void Pad_Stub1(void);
void Pad_Stub2(void);
void Pad_Stub3(void);
void Pad_Update(void);
s32 Pad_IsHeld(s32 pad, u32 mask);
s32 Pad_IsPressed(s32 pad, u32 mask);
s32 Pad_IsRepeat(s32 pad, u32 mask);
void Pad_GetSticks(s32 pad, f32 *left, f32 *right);
void Pad_AddVibration(s32 pad, s32 small, f32 power);
s32 Pad_GetVibProfile(s32 pad);
void Pad_SendActuator(s32 pad);
void Pad_Reset(s32 pad);
s32 Pad_IsDigitalOnly(s32 pad);
s32 Pad_TestMask(s32 pad, u32 bits, u32 mask);
f32 Pad_StickToFloat(u8 raw, s32 deadzone);
# 6 "/src/src/battle/btl_input.c" 2
# 1 "include/sys/save.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/save.h" 2
# 25 "include/sys/save.h"
s32 Save_GetStoryRank(s32 chapter);
void Save_RaiseStoryRank(s32 chapter, s32 rank);
# 59 "include/sys/save.h"
typedef struct SaveSlot {
               s32 flags;
               s32 val[3];
} SaveSlot;


typedef struct SaveCustom {
               u16 item[3][8];
               s32 unk30;
               u16 level;
               u16 unk36;
} SaveCustom;


typedef struct SaveRec {
               u8 unk0[0x14];
               u16 level;
               u16 unk16;
               s32 chara;
} SaveRec;

typedef struct SaveData {
                 s32 unk0;
                 s32 unk4;
                 s32 unlockFlags;
                 s32 unkC;
                 SaveSlot slot[9];
                 u8 unkA0[0x208 - 0xA0];
                 s32 unk208;
                 s32 unk20C;
                 u8 unk210[0x77C - 0x210];
                 s32 unk77C;
                 u8 unk780[0xA08 - 0x780];
                 s32 unkA08;
                 s32 unkA0C;
                 s32 unkA10;
                 u8 unkA14[0xC10 - 0xA14];
                 u64 charaBits[3];
                 u64 stageBits;
                 u32 bgmBits;
                 s32 rule[6];
                 u8 unkC4C[0x1008 - 0xC4C];
                 s32 unk1008;
                 s32 unk100C;
                 u8 unk1010[0x1208 - 0x1010];
                 s32 unk1208;
                 u8 unk120C[0x1608 - 0x120C];
                 s32 flags;
                 s32 key[2][8];
                 s32 keyEdit[2][8];
                 s32 unk168C[2];
                 s32 unk1694;
                 s32 unk1698;
                 s32 screenX;
                 s32 screenY;
                 s32 soundMode;
                 s32 bgmVolume;
                 s32 seVolume;
                 u8 unk16B0[0x1808 - 0x16B0];
                 SaveCustom custom[97];
                 SaveRec rec[14];
                 u8 item[350];
                 u8 unk3026[2];
                 s32 money;
                 u8 unk302C[0x4000 - 0x302C];
} SaveData;


typedef struct ItemFile {
               s32 unk0;
               u32 charaOffset;
               u32 itemOffset;
} ItemFile;

typedef struct ItemInfo {
               u8 unk0[0x14];
               s32 flags;
               u8 unk18[0x10];
} ItemInfo;

extern SaveData * __ptr32 __uptr gSaveData;





void Save_UnlockAll(SaveData *opt);
void Save_SetDefaults(SaveData *opt);
void Save_Stub266600(SaveData *opt);
void Save_Init(void);
void Save_AddItem(s32 idx);
void Save_AddMoney(s32 amount);
void Save_ResetRules(void);
# 7 "/src/src/battle/btl_input.c" 2
# 30 "/src/src/battle/btl_input.c"
extern void *memset(void *dst, s32 c, u32 n);
extern f32 Port_sqrtf(f32 x);
extern f32 Port_atan2f(f32 y, f32 x);
extern f32 Port_fabsf(f32 x);


extern s32 BtlChar_TestFlag(BtlInputChr *chr, s32 bit);
extern void BtlChar_ClearFlag(BtlInputChr *chr, s32 bit);
extern f32 BtlAct_GetFacingRelCam(BtlInputChr *chr);
extern s32 BattleReplay_IsActive(void);
extern BtlInputSwitchEntry *BtlSuper_GetPromptRow(BtlInputChr *chr, s32 arg);
extern s32 BtlChars_IsTimeStopped(void);
extern void BtlReplay_Play(BtlInputChr *chr, u32 *buttons, u8 *stick);
extern void BtlReplay_Record(BtlInputChr *chr, u32 buttons, u32 commands, u8 *stick);
extern s32 BtlChar_IsStage4Or27(void);
extern Pad *BtlChar_GetPad(BtlInputChr *chr);
extern f32 BtlUtil_WrapAngle(f32 angle);


u8 BtlInput_StickToByte(f32 v) {
    s32 n = (v * 0x800000p-24f + 0x800000p-24f) * 0xfe0000p-16f;

    if (n < 0) {
        n = 0;
    }
    if (n > 254) {
        n = 254;
    }
    return n;
}


f32 BtlInput_ByteToStick(u8 b) {
    return b * 0x810204p-31f * 0x800000p-22f - 0x800000p-23f;
}


BtlCharInput *BtlInput_Get(BtlInputChr *chr) {
    return &chr->input;
}


u32 BtlInput_RemapButtons(u32 rawHeld, u32 *mask) {
    u32 out = 0;
    s32 i;

    for (i = 0; i < 31; i++) {
        u32 bit = 1 << i;

        if (bit & 0x00008000) {
            if ((rawHeld & *mask) == *mask) {
                out |= bit;
            }
        } else {
            if (rawHeld & *mask) {
                out |= bit;
            }
        }
        mask++;
    }
    return out;
}


void BtlInput_TickCounter(s32 cond, s8 *count) {
    if (cond) {
        if (*count < 100) {
            (*count)++;
        }
    } else {
        *count = 0;
    }
}


void BtlInput_TickCounters(BtlInputCounters *c, u32 held, u32 pressed, u32 released) {
    s32 i;

    c->prevSincePress = c->sincePress;
    for (i = 0; i < 32; i++) {
        u32 bit = 1 << i;

        BtlInput_TickCounter(held & bit, &c->held.n[i]);
        BtlInput_TickCounter((held & bit) == 0, &c->notHeld.n[i]);
        BtlInput_TickCounter((pressed & bit) == 0, &c->sincePress.n[i]);
        BtlInput_TickCounter((released & bit) == 0, &c->sinceRelease.n[i]);
    }
}


void BtlInput_RingPush(BtlInputChr *chr, u32 buttons, u32 commands, u8 *stick) {
    BtlCharInput * __ptr32 __uptr in = &chr->input;

    if ((in->ringWrite + 1) % 8 != in->ringRead) {
        in->ringButtons[in->ringWrite] = buttons;
        in->ringCommands[in->ringWrite] = commands;
        in->ringStick[in->ringWrite][0] = stick[0];
        in->ringStick[in->ringWrite][1] = stick[1];
        in->ringWrite = (in->ringWrite + 1) % 8;
    }
}


void BtlInput_RingPop(BtlInputChr *chr, u32 *buttons, u32 *commands, u8 *stick) {
    BtlCharInput * __ptr32 __uptr in = &chr->input;
    u32 b;
    u32 c;

    if (in->ringWrite == in->ringRead) {
        if (buttons != 0) {
            *buttons = 0;
        }
        if (commands != 0) {
            *commands = 0;
        }
        stick[1] = stick[0] = 0x7F;
        return;
    }
    b = in->ringButtons[in->ringRead];
    c = in->ringCommands[in->ringRead];
    stick[0] = in->ringStick[in->ringRead][0];
    stick[1] = in->ringStick[in->ringRead][1];
    if (buttons != 0) {
        *buttons = b;
    }
    if (commands != 0) {
        *commands = c;
    }
    in->ringRead = (in->ringRead + 1) % 8;
}


u32 BtlInput_AddDoubleTaps(BtlInputChr *chr, u32 buttons, u32 prev, s32 padStatus) {
    BtlCharInput * __ptr32 __uptr in = &chr->input;
    u32 pressed = buttons & ~prev;

    switch (padStatus) {
        case 0:
        case 1:
            if ((pressed & 0x00000800) && in->recCount.prevSincePress.n[11] < 7) {
                buttons |= 0x00200000;
            }
            if ((pressed & 0x00001000) && in->recCount.prevSincePress.n[12] < 7) {
                buttons |= 0x00400000;
            }
            break;
    }
    return buttons;
}


s32 BtlInput_TestSwitch(BtlInputChr *chr, s32 arg, u32 held, u32 pressed) {
    if (BtlChar_TestFlag(chr, 0xA2)) {
        if (!(held & 0x00000004)) {
            return 1;
        }
    } else if (BtlChar_TestFlag(chr, 0xA3)) {
        if (pressed & 0x00000004) {
            return 1;
        }
    } else {
        switch (BtlSuper_GetPromptRow(chr, arg)->dir) {
            case 1:
                if ((held & 0x00000020) && (pressed & 0x00000008)) {
                    return 1;
                }
                break;
            case 0:
                if ((held & 0x00000010) && (pressed & 0x00000008)) {
                    return 1;
                }
                break;
            case 2:
                if ((held & 0x00000040) && (pressed & 0x00000008)) {
                    return 1;
                }
                break;
            case 3:
                if ((held & 0x00000080) && (pressed & 0x00000008)) {
                    return 1;
                }
                break;
        }
    }
    return 0;
}


u32 BtlInput_MergeStick(BtlInputChr *chr, u32 buttons, u8 *stick) {
    if (buttons & 0x000000F0) {
        if (buttons & 0x00000040) {
            stick[0] = 0;
        }
        if (buttons & 0x00000080) {
            stick[0] = 0xFF;
        }
        if (buttons & 0x00000010) {
            stick[1] = 0;
        }
        if (buttons & 0x00000020) {
            stick[1] = 0xFF;
        }
    } else {
        u8 x = stick[0];
        u8 y = stick[1];
        s32 dx = __builtin_abs(x - 0x7F);
        s32 dy = __builtin_abs(y - 0x7F);

        if (dx >= 2 || dy >= 2) {
            if (dy < dx) {
                buttons = x > 0x7F ? buttons | 0x00000080 : buttons | 0x00000040;
            } else {
                buttons = y > 0x7F ? buttons | 0x00000020 : buttons | 0x00000010;
            }
        }
    }
    return buttons;
}


u32 BtlInput_BuildCommands(BtlInputChr *chr, u32 held, u32 prev) {
    BtlCharInput * __ptr32 __uptr in = &chr->input;
    u32 cmd = 0;
    u32 released = ~held & prev;
    u32 pressed = held & ~prev;

    if (held & 0x00000002) {
        u32 charge = held & 0x00000200;

        cmd = 0x00000008;
        if (!charge) {
            cmd = 0x00000001;
        }
    }
    if (pressed & 0x00000002) {
        cmd |= 0x00040000 | 0x00000004;
        cmd |= 0x00800000;
        if (held & 0x00000200) {
            cmd |= 0x00000002;
        }
        if (held & 0x00000040) {
            cmd |= 0x04000000 | 0x00010000;
        }
        if (held & 0x00000080) {
            cmd |= 0x08000000 | 0x00010000;
        }
        if (held & 0x00000020) {
            cmd |= 0x20000000 | 0x00010000;
        }
        if (held & 0x00000010) {
            cmd |= 0x10000000 | 0x00010000;
        }
        if (!(held & 0x000000F0)) {
            cmd |= 0x10000000 | 0x00010000;
            if (in->recCount.prevSincePress.n[1] < 7) {
                cmd |= 0x00020000;
            }
        }
    }
    if (held & 0x00000001) {
        cmd |= 0x00100000 | 0x00000010;
        if (pressed & 0x00000040) {
            cmd |= 0x00080000;
        }
        if (pressed & 0x00000080) {
            cmd |= 0x00080000;
        }
    }
    if (held & 0x00000200) {
        if (pressed & 0x00000004) {
            if (held & 0x00000020) {
                cmd |= 0x00000800;
            } else if (held & 0x00000010) {
                cmd |= 0x00000400;
            } else {
                cmd |= 0x00000200;
            }
        }
        if (pressed & 0x00000001) {
            if (held & 0x00000010) {
                cmd |= 0x00008000;
            } else {
                cmd |= 0x00004000;
            }
        }
    }
    if (released & 0x00000008) {
        if (in->recCount.sincePress.n[3] < 7) {
            cmd |= 0x00000020;
        }
    }
    if (held & 0x00000008) {
        if (pressed & 0x00000008) {
            cmd |= 0x01000000;
        }
        if (in->recCount.sincePress.n[3] == 6) {
            cmd |= 0x00000040;
        }
        cmd |= 0x00000080;
        if (held & 0x00000010) {
            cmd |= 0x10000000;
        } else if (held & 0x00000020) {
            cmd |= 0x20000000;
        } else if (held & 0x00000040) {
            cmd |= 0x04000000;
        } else if (held & 0x00000080) {
            cmd |= 0x08000000;
        }
    } else {
        cmd |= 0x00000100;
    }
    if ((pressed & 0x00000004) && !(held & 0x00000200)) {
        if (held & 0x00000010) {
            cmd |= 0x10000000 | 0x00200000;
        } else if (held & 0x00000040) {
            cmd |= 0x04000000 | 0x00200000;
        } else if (held & 0x00000080) {
            cmd |= 0x08000000 | 0x00200000;
        } else {
            cmd |= 0x20000000 | 0x00200000;
        }
    }
    if (pressed & 0x00004000) {
        cmd |= 0x00400000;
    }
    if (pressed & 0x000000F0) {
        cmd |= 0x02000000;
    }
    if (chr->unk1594 >= 2) {
        if (BtlInput_TestSwitch(chr, chr->unk1594, held, pressed)) {
            cmd |= 0x00001000;
        }
    }
    return cmd;
}


void BtlInput_BuildRecord(BtlInputChr *chr) {
    u8 stick[2];
    f32 fstick[2];
    u32 buttons;
    BtlCharInput * __ptr32 __uptr in = &chr->input;
    u32 commands;
    u32 prevButtons;
    u32 prevCommands;
    s32 active;

    buttons = 0;
    prevButtons = chr->input.rec.buttons;
    prevCommands = chr->input.rec.commands;
    stick[1] = stick[0] = 0x7F;
    if (chr->injectOn) {
        f32 x = chr->injectStickX;
        f32 y = chr->injectStickY;

        buttons = chr->injectButtons;

        {extern int Port_ReviveCpuHold(int);if(Port_ReviveCpuHold(chr->player)){buttons=0;x=y=0;}}

        fstick[0] = x;
        fstick[1] = y;
        if (buttons & 0x00000001) {
            buttons |= 0x00100000;
        }
        if (buttons & 0x00000004) {
            buttons |= 0x01000000;
        }
        if (buttons & 0x00010000) {
            buttons |= 0x02000000;
        }
        if (buttons & 0x00020000) {
            buttons |= 0x04000000;
        }
        stick[0] = BtlInput_StickToByte(x);
        stick[1] = BtlInput_StickToByte(y);
        buttons = BtlInput_MergeStick(chr, buttons, stick);
        commands = BtlInput_BuildCommands(chr, buttons, prevButtons);
    } else {
        BtlCharInput * __ptr32 __uptr raw = BtlInput_Get(chr);

        if (raw != 0) {
            buttons = BtlInput_RemapButtons(raw->rawHeld, raw->mask);
            stick[0] = raw->rawStickX;
            stick[1] = raw->rawStickY;
        }
        buttons = BtlInput_MergeStick(chr, buttons, stick);
        buttons = BtlInput_AddDoubleTaps(chr, buttons, prevButtons, in->padStatus);
        commands = BtlInput_BuildCommands(chr, buttons, prevButtons);
    }
    active = 0;
    if (BtlChar_TestFlag(chr, 2) || BtlChar_TestFlag(chr, 3)) {
        if (!BtlChar_TestFlag(chr, 0x136)) {
            active = BtlChars_IsTimeStopped() == 0;
        }
    }
    if (active) {
        if (BattleReplay_IsActive()) {
            BtlReplay_Play(chr, &buttons, stick);
            commands = BtlInput_BuildCommands(chr, buttons, prevButtons);
        } else {
            BtlReplay_Record(chr, buttons, commands, stick);
        }
    } else {
        buttons = 0;
        stick[1] = stick[0] = 0x7F;
        commands = 0;
    }
    chr->input.rec.tag[0] = 'O';
    chr->input.rec.tag[1] = 'P';
    chr->input.rec.tag[2] = 'R';
    chr->input.rec.tag[3] = 'T';
    chr->input.rec.player = chr->player;
    chr->input.rec.buttons = buttons;
    chr->input.rec.stickX = stick[0];
    chr->input.rec.stickY = stick[1];
    chr->input.rec.commands = commands;
    chr->input.rec.unk5 = 0;
    if (!BtlChars_IsTimeStopped()) {
        BtlInput_TickCounters(&chr->input.recCount, buttons, buttons & ~prevButtons, prevButtons & ~buttons);
        BtlInput_TickCounters(&chr->input.recCmdCount, commands, commands & ~prevCommands, prevCommands & ~commands);
    }
}


extern s32 BtlChar_GetCount(void);
static s32 Port_InputFighters(void) {
    return BtlChar_GetCount();
}



void BtlInput_Fetch(BtlInputChr *chr, u32 *outButtons, u32 *outCommands, u8 *stick) {
    u32 buttons;
    u32 commands;
    s32 block = 0;
    s32 filter = 0;

    stick[1] = stick[0] = 0x7F;
    buttons = 0;
    commands = 0;

    {extern int Port_ReviveProtected(int),Port_AssistHolding(int);if(Port_ReviveProtected(chr->player)||Port_AssistHolding(chr->player)){
      BtlInput_RingPush(chr,0,0,stick);BtlInput_RingPop(chr,&buttons,&commands,stick);
      *outButtons=*outCommands=0;stick[0]=stick[1]=0x7F;return;
    }}

    BtlInput_RingPush(chr, chr->input.rec.buttons, chr->input.rec.commands, &chr->input.rec.stickX);
    BtlInput_RingPop(chr, &buttons, &commands, stick);
    if (Battle_GetWork()->flags & 0x400) {
        if (BtlChar_IsStage4Or27()) {
            block = 1;
        } else {
            filter = 1;
        }
    }






    if ((Battle_GetWork()->flags & 0x400) && chr->injectOn && Port_InputFighters() > 2) {
        block = 1;
    }


    {
        extern void Port_B1Log(int fighter);
        extern s32 BtlChar_IsDead(void *chr);
        if (BtlChar_TestFlag(chr, 0xB1) && !BtlChar_IsDead(chr)) {
            Port_B1Log(chr->player);
        }
    }

    if ((Battle_GetWork()->flags & 0x200) || BtlChar_TestFlag(chr, 0x11E) || BtlChar_TestFlag(chr, 0x11F) ||
        BtlChar_TestFlag(chr, 0xB1)) {
        block = 1;
    }
    if (filter) {
        buttons &= 0x008F18F3;
        commands &= 0x3C010011;
    }
    if (block) {
        buttons = 0;
        commands = 0;
        stick[1] = stick[0] = 0x7F;
    }
    if (outButtons != 0) {
        *outButtons = buttons;
    }
    if (outCommands != 0) {
        *outCommands = commands;
    }
}


u32 BtlInput_GetKeyMask(BtlInputChr *chr, s32 action) {
    s32 padBit[8] = { 0x00002000, 0x00004000, 0x00008000, 0x00001000, 0x00000400, 0x00000100, 0x00000800, 0x00000200 };
    s32 i;

    for (i = 0; i < 8; i++) {



        if (gSaveData->key[chr->player < 2 ? chr->player : 0][i] == action) {
            return padBit[i];
        }





    }
    return 0;
}


void BtlInput_BuildMaskTable(BtlInputChr *chr) {
    BtlCharInput * __ptr32 __uptr in = &chr->input;

    in->mask[3] = BtlInput_GetKeyMask(chr, 0);
    in->mask[2] = BtlInput_GetKeyMask(chr, 3);
    in->mask[0] = BtlInput_GetKeyMask(chr, 2);
    in->mask[1] = BtlInput_GetKeyMask(chr, 1);
    in->mask[11] = BtlInput_GetKeyMask(chr, 6);
    in->mask[12] = BtlInput_GetKeyMask(chr, 7);
    in->mask[9] = BtlInput_GetKeyMask(chr, 5);
    in->mask[14] = BtlInput_GetKeyMask(chr, 4);
    in->mask[13] = 0x00000004;
    in->mask[15] = 0x00000002 | 0x00000004;
    in->mask[4] = 0x00000010;
    in->mask[5] = 0x00000040;
    in->mask[6] = 0x00000080;
    in->mask[7] = 0x00000020;
    in->mask[20] = in->mask[3] | in->mask[2] | in->mask[0] | in->mask[1];
    in->mask[23] = 0x00000001;
    in->mask[16] = 0x00800000;
    in->mask[17] = 0x00400000;
    in->mask[18] = 0x00100000;
    in->mask[19] = 0x00200000;
    in->mask[25] = 0x00800000;
    in->mask[26] = 0x00400000;
    in->mask[8] = 0x00100000;
    in->mask[21] = 0;
    in->mask[22] = 0;
    in->mask[24] = in->mask[2];
    in->mask[10] = 0x00200000;
    in->mask[27] = 0x00002000;
    in->mask[28] = 0x00004000;
    in->mask[29] = 0x00001000;
    in->mask[30] = 0x00008000;
}


void BtlInput_Init(BtlInputChr *chr) {
    BtlInput_BuildMaskTable(chr);
}


void BtlInput_Sample(BtlInputChr *chr) {
    Pad * __ptr32 __uptr pad = BtlChar_GetPad(chr);
    BtlCharInput * __ptr32 __uptr in = &chr->input;

    in->padStatus = pad->status;
    in->padLastStatus = pad->lastStatus;
    in->rawHeld = pad->held;
    in->rawStickX = BtlInput_StickToByte(pad->left[0]);
    in->rawStickY = BtlInput_StickToByte(pad->left[1]);

    {extern int Port_FusionControlPads(int,int*,int*);extern Pad *Port_Pad(int);int move,attack;
     if(!chr->injectOn&&Port_FusionControlPads(chr->player,&move,&attack)){
      Pad * __ptr32 __uptr m=Port_Pad(move),* __ptr32 __uptr a=Port_Pad(attack);

      const u32 movement=0x00000010|0x00000040|0x00000080|0x00000020|0x00010000|0x00020000|0x00080000|0x00040000|0x00000800|0x00000200|0x00004000;
      in->rawHeld=(m->held&movement)|(a->held&~movement);in->rawStickX=BtlInput_StickToByte(m->left[0]);in->rawStickY=BtlInput_StickToByte(m->left[1]);
      in->padStatus=m->status;in->padLastStatus=m->lastStatus;
      {extern int Port_Setting(const char*,int),BtlAct_GetCurrent(void*);int act=BtlAct_GetCurrent(chr);
       if(Port_Setting("mod_clash_buttons",0)&&(act==0xFA||(act>=0x130&&act<=0x132))){in->rawStickX=BtlInput_StickToByte(a->left[0]);in->rawStickY=BtlInput_StickToByte(a->left[1]);}}
     }
    }



    {


        extern int Port_NetActive(void);
        extern s32 BtlPause_GetMenuPad(void);
        if (Port_NetActive() && (Battle_GetWork()->flags & 0x4000) && pad == &gPad[BtlPause_GetMenuPad()]) {
            in->rawHeld = 0;
            in->rawStickX = 0x7F;
            in->rawStickY = 0x7F;
        }
    }


    {extern void TimeButton(int,unsigned);TimeButton(chr->player,in->rawHeld);}
    {extern unsigned Port_FusionConsentInput(int,unsigned,unsigned),Port_AssistInput(int,unsigned,unsigned);in->rawHeld=Port_FusionConsentInput(chr->player,in->rawHeld,0x00000004);in->rawHeld=Port_AssistInput(chr->player,in->rawHeld,0x00000004);}

    BtlInput_BuildRecord(chr);
}
# 653 "/src/src/battle/btl_input.c"
void BtlInput_Update(BtlInputChr *chr) {
    u8 stick[2];
    u32 buttons;
    u32 commands;
    BtlCharInput * __ptr32 __uptr in = &chr->input;
    f32 len;
    f32 rawX;
    f32 rawY;
    f32 stickX;
    f32 stickY;
    u32 pressed;
    u32 released;
    u32 cmdPressed;
    u32 cmdReleased;

    BtlChar_GetPad(chr);
    BtlInput_Fetch(chr, &buttons, &commands, stick);
    {extern int TimeCpuStep(int);int cmd=TimeCpuStep(chr->player);if(cmd){stick[0]=stick[1]=127;buttons=BtlInput_MergeStick(chr,cmd&255,stick);commands=BtlInput_BuildCommands(chr,buttons,in->held);}}
    released = in->held & ~buttons;
    rawX = in->stickRaw[0];
    rawY = in->stickRaw[1];
    stickX = in->stick[0];
    stickY = in->stick[1];
    cmdReleased = in->cmdHeld & ~commands;
    pressed = buttons & ~in->held;
    __asm__("" : "=r"(pressed) : "0"(pressed));
    cmdPressed = commands & ~in->cmdHeld;
    in->stickPrev[0] = stickX;
    in->stickPrev[1] = stickY;
    in->stickRawPrev[0] = rawX;
    in->stickRawPrev[1] = rawY;
    in->pressed = pressed;
    in->released = released;
    in->cmdPressed = cmdPressed;
    in->cmdReleased = cmdReleased;
    in->prev = in->held;
    in->cmdPrev = in->cmdHeld;
    in->held = buttons;
    in->cmdHeld = commands;
    in->stickRaw[0] = BtlInput_ByteToStick(stick[0]);
    in->stickRaw[1] = BtlInput_ByteToStick(stick[1]);
    if (BtlChars_IsTimeStopped()) {
        in->stick[0] = in->stickRaw[0];
        in->stick[1] = in->stickRaw[1];
    } else {
        in->stick[0] += (in->stickRaw[0] - in->stick[0]) * 0x800000p-24f;
        in->stick[1] += (in->stickRaw[1] - in->stick[1]) * 0x800000p-24f;
    }
    len = Port_sqrtf(in->stick[0] * in->stick[0] + in->stick[1] * in->stick[1]);
    if (len > 0x800000p-23f) {
        f32 inv = 0x800000p-23f / len;

        in->stick[0] *= inv;
        in->stick[1] *= inv;
    }
    if ((__builtin_fabsf(in->stickRaw[0]) > 0xa3d70ap-30f || __builtin_fabsf(in->stickRaw[1]) > 0xa3d70ap-30f) &&
        (__builtin_fabsf(in->stickRawPrev[0]) > 0xa3d70ap-30f || __builtin_fabsf(in->stickRawPrev[1]) > 0xa3d70ap-30f)) {
        in->stickTurn = BtlUtil_WrapAngle(Port_atan2f(in->stickRaw[0], in->stickRaw[1]) - Port_atan2f(in->stickRawPrev[0], in->stickRawPrev[1]));
    } else {
        in->stickTurn = 0x0p0f;
    }
    if (!BtlChars_IsTimeStopped()) {
        BtlInput_TickCounters(&in->count, in->held, in->pressed, in->released);
        BtlInput_TickCounters(&in->cmdCount, in->cmdHeld, in->cmdPressed, in->cmdReleased);
    }
    BtlInput_ClearFrameBits(chr);
}


void BtlInput_Stub(void) {
}


void BtlInput_Push(BtlInputChr *chr, u32 buttons, u32 commands, u8 *stick) {
    BtlInput_RingPush(chr, buttons, commands, stick);
}


void BtlInput_Pop(BtlInputChr *chr, u32 *buttons, u32 *commands, u8 *stick) {
    u8 s[2];
    u32 b;
    u32 c;

    BtlInput_RingPop(chr, &b, &c, s);
    if (buttons != 0) {
        *buttons = b;
    }
    if (commands != 0) {
        *commands = c;
    }
    if (stick != 0) {
        stick[0] = s[0];
        stick[1] = s[1];
    }
}


s32 BtlInput_GetQueued(BtlInputChr *chr) {
    BtlCharInput * __ptr32 __uptr in = &chr->input;

    return (in->ringWrite - in->ringRead + 8) % 8;
}


s32 BtlInput_IsPressed(BtlInputChr *chr, u32 mask) {
    return (chr->input.pressed & mask) != 0;
}


s32 BtlInput_IsHeldNotPrev(BtlInputChr *chr, u32 mask) {
    if (chr->input.prev & mask) {
        return 0;
    }
    return (chr->input.held & mask) != 0;
}


s32 BtlInput_IsHeld(BtlInputChr *chr, u32 mask) {
    return (chr->input.held & mask) != 0;
}


s32 BtlInput_IsReleased(BtlInputChr *chr, u32 mask) {
    return (chr->input.released & mask) != 0;
}


s32 BtlInput_GetHeldFrames(BtlInputChr *chr, s32 bit) {
    return chr->input.count.held.n[bit];
}


s32 BtlInput_GetNotHeldFrames(BtlInputChr *chr, s32 bit) {
    return chr->input.count.notHeld.n[bit];
}


s32 BtlInput_GetFramesSincePress(BtlInputChr *chr, s32 bit) {
    return chr->input.count.sincePress.n[bit];
}


s32 BtlInput_GetFramesSinceRelease(BtlInputChr *chr, s32 bit) {
    return chr->input.count.sinceRelease.n[bit];
}


s32 BtlInput_GetPrevFramesSincePress(BtlInputChr *chr, s32 bit) {
    return chr->input.count.prevSincePress.n[bit];
}


s32 BtlInput_IsCmdPressed(BtlInputChr *chr, u32 mask) {
    return (chr->input.cmdPressed & mask) != 0;
}


s32 BtlInput_IsCmdHeld(BtlInputChr *chr, u32 mask) {
    return (chr->input.cmdHeld & mask) != 0;
}


s32 BtlInput_IsCmdReleased(BtlInputChr *chr, u32 mask) {
    return (chr->input.cmdReleased & mask) != 0;
}


s32 BtlInput_GetCmdHeldFrames(BtlInputChr *chr, s32 bit) {
    return chr->input.cmdCount.held.n[bit];
}


s32 BtlInput_GetCmdNotHeldFrames(BtlInputChr *chr, s32 bit) {
    return chr->input.cmdCount.notHeld.n[bit];
}


s32 BtlInput_GetCmdPrevFramesSincePress(BtlInputChr *chr, s32 bit) {
    return chr->input.cmdCount.prevSincePress.n[bit];
}


void BtlInput_SetFrameBit(BtlInputChr *chr, s32 bit, s32 set) {
    s32 byte = bit >> 3;
    s32 n = bit & 7;

    set = set != 0;
    chr->input.frameBits[set + byte * 2] |= 1 << n;
}


s32 BtlInput_TestFrameBit(BtlInputChr *chr, s32 bit, s32 set) {
    s32 byte = bit >> 3;
    s32 n = bit & 7;
    u8 mask;

    set = set != 0;
    mask = 1 << n;
    return (chr->input.frameBits[set + byte * 2] & mask) != 0;
}


void BtlInput_ClearFrameBits(BtlInputChr *chr) {
    memset(chr->input.frameBits, 0, sizeof(chr->input.frameBits));
}
# 874 "/src/src/battle/btl_input.c"
s32 BtlInput_TestAction(BtlInputChr *chr, s32 id, s32 want) {
    s32 invert = want == 0;
    s32 result;

    BtlInput_SetFrameBit(chr, id, want);
    result = 0;
    switch (id) {
    case 1:
        if (!BtlInput_IsHeld(chr, 0x00002000)) {
            result = BtlInput_IsHeld(chr, 0x000000F0);
        }
        break;
    case 2:
        if (BtlInput_GetNotHeldFrames(chr, 4) < 3) {
            break;
        }
        if (BtlInput_GetNotHeldFrames(chr, 5) < 3) {
            break;
        }
        if (BtlInput_GetNotHeldFrames(chr, 6) >= 3 && BtlInput_GetNotHeldFrames(chr, 7) >= 3) {
            result = 1;
        }
        break;
    case 3:
        if (!BtlInput_IsHeld(chr, 0x00002000)) {
            result = BtlInput_IsCmdHeld(chr, 0x00000001);
        }
        break;
    case 4:
        if (BtlInput_IsHeld(chr, 0x000000F0)) {
            if (Port_fabsf(BtlInput_GetStickTurnFromFacing(chr)) > 0xc90fdap-24f) {
                result = BtlInput_IsHeldNotPrev(chr, 0x000000F0);
            }
            if (Port_fabsf(chr->input.stickTurn) > 0xbc430dp-23f) {
                result = 1;
            }
        }
        break;
    case 5:
        if (BtlInput_IsHeld(chr, 0x000000F0)) {
            if (Port_fabsf(BtlInput_GetStickTurnFromFacing(chr)) > 0xc90fdap-24f) {
                result = BtlInput_IsCmdHeld(chr, 0x00000001);
            }
        }
        break;
    case 6:
        if (BtlInput_GetCmdNotHeldFrames(chr, 0) >= 6) {
            result = !BtlInput_IsHeld(chr, 0x000000F0);
        }
        if (BtlInput_IsHeld(chr, 0x00002000)) {
            result = 1;
        }
        break;
    case 7:
        if (!BtlInput_IsHeld(chr, 0x00000200)) {
            result = BtlInput_IsPressed(chr, 0x00000002);
        }
        break;
    case 8:
        result = BtlInput_IsPressed(chr, 0x00000800);
        break;
    case 9:
        result = BtlInput_IsPressed(chr, 0x00000800);
        break;
    case 10:
        if (!BtlInput_IsHeld(chr, 0x00001000)) {
            result = BtlInput_IsHeld(chr, 0x00000800);
        }
        break;
    case 12:
        if (!BtlInput_IsHeld(chr, 0x00000800)) {
            result = BtlInput_IsHeld(chr, 0x00001000);
        }
        break;
    case 14:
        if (!BtlInput_IsHeld(chr, 0x00000800)) {
            result = BtlInput_IsPressed(chr, 0x00001000);
        }
        break;
    case 11:
        result = !BtlInput_IsHeld(chr, 0x00000800) || BtlInput_IsHeld(chr, 0x00001000);
        break;
    case 13:
        result = !BtlInput_IsHeld(chr, 0x00001000) || BtlInput_IsHeld(chr, 0x00000800);
        break;
    case 15:
        result = BtlInput_IsPressed(chr, 0x00200000);
        break;
    case 16:
        result = !BtlInput_IsHeld(chr, 0x00000800);
        break;
    case 17:
        result = BtlInput_IsPressed(chr, 0x00400000);
        break;
    case 18:
        result = !BtlInput_IsHeld(chr, 0x00001000);
        break;
    case 20:
        if (!BtlInput_IsHeld(chr, 0x000000F0)) {
            result = BtlInput_IsCmdPressed(chr, 0x00000002);
        }
        break;
    case 21:
        if (BtlInput_IsHeld(chr, 0x000000F0)) {
            result = BtlInput_IsCmdPressed(chr, 0x00000002);
        }
        break;
    case 22:
        result = BtlInput_IsCmdPressed(chr, 0x00000004);
        break;
    case 23:
        if (!BtlInput_IsHeld(chr, 0x000000F0)) {
            result = BtlInput_IsCmdHeld(chr, 0x00000008);
        }
        break;
    case 24:
        if (BtlInput_IsHeld(chr, 0x000000F0)) {
            result = BtlInput_IsCmdHeld(chr, 0x00000008);
        }
        break;
    case 25:
        result = BtlInput_IsCmdPressed(chr, 0x00010000) && BtlInput_IsCmdPressed(chr, 0x20000000);
        break;
    case 26:
        result = BtlInput_IsCmdPressed(chr, 0x00010000) && BtlInput_IsCmdPressed(chr, 0x04000000);
        break;
    case 27:
        result = BtlInput_IsCmdPressed(chr, 0x00010000) && BtlInput_IsCmdPressed(chr, 0x08000000);
        break;
    case 28:
        result = BtlInput_IsCmdPressed(chr, 0x00010000) && BtlInput_IsCmdPressed(chr, 0x10000000);
        break;
    case 30:
        result = BtlInput_IsCmdPressed(chr, 0x00000010) && BtlInput_IsHeld(chr, 0x00000040);
        break;
    case 31:
        result = BtlInput_IsCmdPressed(chr, 0x00000010) && BtlInput_IsHeld(chr, 0x00000080);
        break;
    case 32:
        result = BtlInput_IsCmdPressed(chr, 0x00000010) && BtlInput_IsHeld(chr, 0x00000010);
        break;
    case 29:
        result = BtlInput_IsCmdPressed(chr, 0x00000010) && BtlInput_IsHeld(chr, 0x00000020);
        break;
    case 49:
        if (BtlInput_IsHeld(chr, 0x000000F0)) {
            if (!BtlInput_IsHeld(chr, 0x00000200)) {
                result = BtlInput_IsCmdPressed(chr, 0x00000010);
            }
        }
        break;
    case 50:
        result = !BtlInput_IsCmdHeld(chr, 0x00000010);
        break;
    case 51:
        result = BtlInput_IsCmdHeld(chr, 0x02000000);
        break;
    case 97:
        result = BtlInput_IsHeld(chr, 0x00000100);
        break;
    case 98:
        result = BtlInput_IsHeld(chr, 0x00000400);
        break;
    case 19:
        result = BtlInput_IsHeld(chr, 0x00000200);
        break;
    case 34:
        result = BtlInput_IsCmdHeld(chr, 0x00000010);
        break;
    case 35:
        result = BtlInput_IsCmdHeld(chr, 0x00000010) && !BtlInput_IsHeld(chr, 0x00000010) && !BtlInput_IsHeld(chr, 0x00000020);
        break;
    case 36:
        result = BtlInput_IsCmdHeld(chr, 0x00000010) && BtlInput_IsHeld(chr, 0x00000010);
        break;
    case 37:
        result = BtlInput_IsCmdHeld(chr, 0x00000010) && BtlInput_IsHeld(chr, 0x00000020);
        break;
    case 38:
        result = BtlInput_IsPressed(chr, 0x00000010) && BtlInput_IsPressed(chr, 0x00000008);
        break;
    case 40:
        result = BtlInput_IsHeld(chr, 0x00000020);
        break;
    case 41:
        result = BtlInput_IsHeld(chr, 0x00000010);
        break;
    case 42:
        result = BtlInput_IsCmdPressed(chr, 0x00040000);
        break;
    case 43:
        result = BtlInput_IsCmdPressed(chr, 0x00080000);
        break;
    case 44:
        result = BtlInput_IsCmdPressed(chr, 0x00100000);
        break;
    case 45:
        if (BtlInput_IsHeld(chr, 0x00000020)) {
            if (BtlInput_GetHeldFrames(chr, 11) >= 6 && BtlInput_GetHeldFrames(chr, 12) >= 6) {
                result = 1;
            }
        }
        break;
    case 46:
        if (BtlInput_IsCmdPressed(chr, 0x00400000)) {
            if (BtlInput_GetCmdPrevFramesSincePress(chr, 22) < 7) {
                result = 1;
            }
        }
        break;
    case 47:
        if (BtlInput_IsHeld(chr, 0x00000020)) {
            result = BtlInput_IsPressed(chr, 0x00100000);
        }
        break;
    case 48:
        if (BtlInput_IsHeld(chr, 0x00000010)) {
            result = BtlInput_IsPressed(chr, 0x00100000);
        }
        break;
    case 52:
        result = BtlInput_IsCmdHeld(chr, 0x00000020);
        break;
    case 53:
        result = BtlInput_IsCmdPressed(chr, 0x00000040) && BtlInput_IsCmdHeld(chr, 0x10000000);
        break;
    case 54:
        result = BtlInput_IsCmdPressed(chr, 0x00000040) && BtlInput_IsCmdHeld(chr, 0x20000000);
        break;
    case 55:
        result = BtlInput_IsCmdPressed(chr, 0x00000040) && BtlInput_IsCmdHeld(chr, 0x04000000);
        break;
    case 56:
        result = BtlInput_IsCmdPressed(chr, 0x00000040) && BtlInput_IsCmdHeld(chr, 0x08000000);
        break;
    case 57:
        result = BtlInput_IsCmdPressed(chr, 0x00000040) && !BtlInput_IsCmdHeld(chr, (0x04000000 | 0x08000000 | 0x10000000 | 0x20000000));
        break;
    case 58:
        result = BtlInput_IsCmdHeld(chr, 0x00000080) && BtlInput_IsCmdHeld(chr, 0x10000000);
        break;
    case 59:
        result = BtlInput_IsCmdHeld(chr, 0x00000080) && BtlInput_IsCmdHeld(chr, 0x20000000);
        break;
    case 60:
        result = BtlInput_IsCmdHeld(chr, 0x00000080) && BtlInput_IsCmdHeld(chr, 0x04000000);
        break;
    case 61:
        result = BtlInput_IsCmdHeld(chr, 0x00000080) && BtlInput_IsCmdHeld(chr, 0x08000000);
        break;
    case 62:
        result = BtlInput_IsCmdHeld(chr, 0x00000080) && !BtlInput_IsCmdHeld(chr, (0x04000000 | 0x08000000 | 0x10000000 | 0x20000000));
        break;
    case 63:
        result = BtlInput_IsCmdHeld(chr, 0x00000100);
        break;
    case 64:
        if (!BtlInput_IsHeld(chr, 0x00000004)) {
            result = BtlInput_IsPressed(chr, 0x00000008);
        }
        break;
    case 65:
        result = !BtlInput_IsHeld(chr, 0x00000008);
        break;
    case 66:
        if (!BtlInput_IsHeld(chr, 0x000000F0 | 0x00000008)) {
            result = BtlInput_IsPressed(chr, 0x00000004);
        }
        break;
    case 77:
        if (BtlInput_IsHeld(chr, 0x00000008)) {
            break;
        }
        result = BtlInput_IsHeld(chr, 0x00000010) && BtlInput_IsPressed(chr, 0x00000004);
        break;
    case 78:
        if (BtlInput_IsHeld(chr, 0x00000008)) {
            break;
        }
        result = BtlInput_IsHeld(chr, 0x00000020) && BtlInput_IsPressed(chr, 0x00000004);
        break;
    case 79:
        result = BtlInput_IsPressed(chr, 0x00000008);
        break;
    case 80:
        result = BtlInput_IsPressed(chr, 0x00000004);
        break;
    case 82:
        result = BtlInput_IsHeld(chr, 0x00000010) && BtlInput_IsPressed(chr, 0x00000008);
        break;
    case 83:
        result = BtlInput_IsHeld(chr, 0x00000010) && BtlInput_IsPressed(chr, 0x00000004);
        break;
    case 84:
        result = BtlInput_IsHeld(chr, 0x00000010) && BtlInput_IsCmdPressed(chr, 0x00000010);
        break;
    case 85:
        result = BtlInput_IsHeld(chr, 0x00000020) && BtlInput_IsPressed(chr, 0x00000008);
        break;
    case 86:
        result = BtlInput_IsHeld(chr, 0x00000020) && BtlInput_IsPressed(chr, 0x00000004);
        break;
    case 87:
        result = BtlInput_IsHeld(chr, 0x00000020) && BtlInput_IsCmdPressed(chr, 0x00000010);
        break;
    case 68:
        result = BtlInput_IsCmdHeld(chr, 0x00200000) && BtlInput_IsCmdHeld(chr, 0x10000000);
        break;
    case 69:
        result = BtlInput_IsCmdHeld(chr, 0x00200000) && BtlInput_IsCmdHeld(chr, 0x20000000);
        break;
    case 70:
        result = BtlInput_IsCmdHeld(chr, 0x00200000) && BtlInput_IsCmdHeld(chr, 0x04000000);
        break;
    case 71:
        result = BtlInput_IsCmdHeld(chr, 0x00200000) && BtlInput_IsCmdHeld(chr, 0x08000000);
        break;
    case 74:
        result = BtlInput_IsCmdHeld(chr, 0x01000000) && BtlInput_IsCmdHeld(chr, 0x10000000);
        break;
    case 75:
        result = BtlInput_IsCmdHeld(chr, 0x01000000) && BtlInput_IsCmdHeld(chr, 0x20000000);
        break;
    case 72:
        result = BtlInput_IsCmdHeld(chr, 0x01000000) && BtlInput_IsCmdHeld(chr, 0x04000000);
        break;
    case 73:
        result = BtlInput_IsCmdHeld(chr, 0x01000000) && BtlInput_IsCmdHeld(chr, 0x08000000);
        break;
    case 76:
        result = BtlInput_IsCmdHeld(chr, 0x01000000) && !BtlInput_IsCmdHeld(chr, (0x04000000 | 0x08000000 | 0x10000000 | 0x20000000));
        break;
    case 92:
        if (!BtlInput_IsHeld(chr, 0x00000200)) {
            result = BtlInput_IsCmdPressed(chr, 0x00020000);
        }
        break;
    case 93:
        result = BtlInput_IsCmdPressed(chr, 0x00800000);
        break;
    case 94:
        if (BtlInput_IsHeld(chr, 0x00000200)) {
            break;
        }
        if (BtlInput_IsHeld(chr, 0x00000010)) {
            result = BtlInput_IsPressed(chr, 0x00000004);
        }
        break;
    case 95:
        if (BtlInput_IsCmdHeld(chr, 0x00000010)) {
            result = BtlInput_IsPressed(chr, 0x01000000);
        }
        break;
    case 96:
        if (!BtlInput_IsHeld(chr, 0x000000F0)) {
            result = BtlInput_IsCmdPressed(chr, 0x00000010);
        }
        break;
    case 33:
    case 39:
    case 81:
        result = BtlInput_IsCmdPressed(chr, 0x00000010);
        break;
    case 88:
        if (BtlInput_IsHeld(chr, 0x00000200 | 0x00000008)) {
            break;
        }
        if (BtlInput_IsReleased(chr, 0x00000004)) {
            result = BtlInput_GetFramesSincePress(chr, 2) < 7;
        }
        if (BtlInput_IsHeld(chr, 0x00000004)) {
            result = BtlInput_GetFramesSincePress(chr, 2) == 6;
        }
        break;
    case 89:
        if (BtlInput_IsHeld(chr, 0x00000200 | 0x00000008)) {
            break;
        }
        if (BtlInput_IsReleased(chr, 0x00000004)) {
            result = BtlInput_GetFramesSincePress(chr, 2) < 7;
        }
        break;
    case 90:
        if (!BtlInput_IsHeld(chr, 0x00000200 | 0x00000008)) {
            if (BtlInput_IsHeld(chr, 0x00000004)) {
                result = BtlInput_GetFramesSincePress(chr, 2) == 6;
            }
        }
        break;
    case 67:
    case 91:
        result = !BtlInput_IsHeld(chr, 0x00000004);
        break;
    case 99:
        if (BtlInput_GetNotHeldFrames(chr, 15) < 30) {
            break;
        }
        if (!BtlInput_IsHeld(chr, 0x000000F0)) {
            if (BtlInput_IsReleased(chr, 0x00002000)) {
                result = BtlInput_GetFramesSincePress(chr, 13) < 13;
            }
        }
        break;
    case 100:
        if (BtlInput_GetNotHeldFrames(chr, 15) >= 30) {
            if (BtlInput_IsHeld(chr, 0x00000040)) {
                if (BtlInput_IsReleased(chr, 0x00002000)) {
                    result = BtlInput_GetFramesSincePress(chr, 13) < 13;
                }
            }
        }
        break;
    case 101:
        if (BtlInput_GetNotHeldFrames(chr, 15) >= 30) {
            if (BtlInput_IsHeld(chr, 0x00000010)) {
                if (BtlInput_IsReleased(chr, 0x00002000)) {
                    result = BtlInput_GetFramesSincePress(chr, 13) < 13;
                }
            }
        }
        break;
    case 102:
        if (BtlInput_GetNotHeldFrames(chr, 15) >= 30) {
            if (BtlInput_IsHeld(chr, 0x00000080)) {
                if (BtlInput_IsReleased(chr, 0x00002000)) {
                    result = BtlInput_GetFramesSincePress(chr, 13) < 13;
                }
            }
        }
        break;
    case 103:
        if (BtlInput_GetNotHeldFrames(chr, 15) >= 30) {
            if (BtlInput_IsHeld(chr, 0x00000020)) {
                if (BtlInput_IsReleased(chr, 0x00002000)) {
                    result = BtlInput_GetFramesSincePress(chr, 13) < 13;
                }
            }
        }
        break;
    case 104:
        if (BtlInput_GetNotHeldFrames(chr, 15) >= 30) {
            if (BtlInput_IsHeld(chr, 0x00000040)) {
                if (BtlInput_IsHeld(chr, 0x00002000)) {
                    result = BtlInput_GetFramesSincePress(chr, 13) == 12;
                }
            }
        }
        break;
    case 105:
        if (BtlInput_GetNotHeldFrames(chr, 15) >= 30) {
            if (BtlInput_IsHeld(chr, 0x00000010)) {
                if (BtlInput_IsHeld(chr, 0x00002000)) {
                    result = BtlInput_GetFramesSincePress(chr, 13) == 12;
                }
            }
        }
        break;
    case 106:
        if (BtlInput_GetNotHeldFrames(chr, 15) >= 30) {
            if (BtlInput_IsHeld(chr, 0x00000080)) {
                if (BtlInput_IsHeld(chr, 0x00002000)) {
                    result = BtlInput_GetFramesSincePress(chr, 13) == 12;
                }
            }
        }
        break;
    case 107:
        result = BtlInput_IsPressed(chr, 0x00008000);
        break;
    case 108:
        result = BtlInput_IsCmdHeld(chr, 0x00000200);
        if (BtlChar_TestFlag(chr, 0x122)) {
            BtlChar_ClearFlag(chr, 0x122);
            BtlChar_ClearFlag(chr, 0x11E);
            result = 1;
        }
        break;
    case 109:
        result = BtlInput_IsCmdHeld(chr, 0x00000400);
        if (BtlChar_TestFlag(chr, 0x123)) {
            BtlChar_ClearFlag(chr, 0x123);
            BtlChar_ClearFlag(chr, 0x11E);
            result = 1;
        }
        break;
    case 110:
        result = BtlInput_IsCmdHeld(chr, 0x00000800);
        if (BtlChar_TestFlag(chr, 0x124)) {
            BtlChar_ClearFlag(chr, 0x124);
            BtlChar_ClearFlag(chr, 0x11E);
            result = 1;
        }
        break;
    case 111:
        result = BtlInput_IsCmdHeld(chr, 0x00001000);
        if (BtlChar_TestFlag(chr, 0x11F)) {
            result = 1;
        }
        break;
    case 112:
        result = BtlInput_IsCmdHeld(chr, 0x00002000);
        if (BtlChar_TestFlag(chr, 0x11F)) {
            result = 1;
        }
        break;
    case 113:
        result = BtlInput_IsCmdHeld(chr, 0x00004000);
        if (BtlChar_TestFlag(chr, 0x120)) {
            BtlChar_ClearFlag(chr, 0x120);
            BtlChar_ClearFlag(chr, 0x11E);
            result = 1;
        }
        break;
    case 114:
        result = BtlInput_IsCmdHeld(chr, 0x00008000);
        if (BtlChar_TestFlag(chr, 0x121)) {
            BtlChar_ClearFlag(chr, 0x121);
            BtlChar_ClearFlag(chr, 0x11E);
            result = 1;
        }
        break;
    }
    return result ^ invert;
}


f32 BtlInput_GetStickX(BtlInputChr *chr) {
    return chr->input.stick[0];
}


f32 BtlInput_GetStickY(BtlInputChr *chr) {
    return chr->input.stick[1];
}


f32 BtlInput_GetStickLength(BtlInputChr *chr) {
    return Port_sqrtf(chr->input.stick[0] * chr->input.stick[0] + chr->input.stick[1] * chr->input.stick[1]);
}


f32 BtlInput_GetStickAngle(BtlInputChr *chr) {
    f32 x = chr->input.stickRaw[0];
    f32 y = chr->input.stickRaw[1];

    if (Port_fabsf(x) < 0xa3d70ap-30f && Port_fabsf(y) < 0xa3d70ap-30f) {
        return 0x0p0f;
    }
    return Port_atan2f(x, -y);
}


f32 BtlInput_GetStickTurnFromFacing(BtlInputChr *chr) {
    return BtlUtil_WrapAngle(BtlInput_GetStickAngle(chr) - BtlAct_GetFacingRelCam(chr));
}
