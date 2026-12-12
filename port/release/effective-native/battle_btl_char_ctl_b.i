# 1 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_char_ctl_b.c"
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
# 1 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_char_ctl_b.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_char_ctl_b.c" 2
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
# 3 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_char_ctl_b.c" 2
# 23 "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_char_ctl_b.c"
extern void *memset(void *dst, s32 c, u32 n);

extern BtlCtlRoster * __ptr32 __uptr gBtlChars;







static BtlChangeReq sPortChangeMore[32];
static s32 sPortChangeMoreCount;

static void Port_ChangeRefill(void) {
    BtlChangeQueue * __ptr32 __uptr q = &gBtlChars->change;
    s32 i;

    while (sPortChangeMoreCount > 0 && (q->write + 1) % 8 != q->read) {
        q->req[q->write] = sPortChangeMore[0];
        q->write = (q->write + 1) % 8;
        sPortChangeMoreCount--;
        for (i = 0; i < sPortChangeMoreCount; i++) {
            sPortChangeMore[i] = sPortChangeMore[i + 1];
        }
    }
}







s32 Port_ChangeOwner(void) {
    BtlChangeQueue * __ptr32 __uptr q = &gBtlChars->change;

    return q->cur != 0 ? q->cur->player : -1;
}



BtlChangeReq *BtlChange_Alloc(void) {
    BtlChangeQueue * __ptr32 __uptr q = &gBtlChars->change;
    s32 w = q->write;


    if (sPortChangeMoreCount > 0 || (w + 1) % 8 == q->read) {
        return sPortChangeMoreCount < 32 ? &sPortChangeMore[sPortChangeMoreCount++] : 0;
    }

    if ((w + 1) % 8 == q->read) {
        return 0;
    }
    q->write = (w + 1) % 8;
    return &q->req[w];
}


BtlChangeReq *BtlChange_Pop(void) {
    BtlChangeQueue * __ptr32 __uptr q = &gBtlChars->change;
    s32 r = q->read;

    if (q->write == r) {
        return 0;
    }
    q->read = (r + 1) % 8;
    return &q->req[r];
}


void BtlChange_Reset(void) {
    memset(&gBtlChars->change, 0, sizeof(BtlChangeQueue));

    sPortChangeMoreCount = 0;
    {extern void Port_StoryNappaOutfitReset(void);Port_StoryNappaOutfitReset();}
    {extern void Port_BodyChangeReset(void);Port_BodyChangeReset();}

}


void BtlChange_Update(void) {
    BtlChangeQueue * __ptr32 __uptr q = &gBtlChars->change;

    {extern void Port_BodyChangeQueue(int,int);Port_BodyChangeQueue(q->cur?q->cur->player:-1,q->state);}



    {extern void Port_FusionChangeLog(int,int,int,int);
     static int state=-1,player=-1,kind=-1,id=-1;
     if(q->cur){if(q->state!=state||q->cur->player!=player||q->cur->kind!=kind||q->cur->id!=id){
      state=q->state;player=q->cur->player;kind=q->cur->kind;id=q->cur->id;Port_FusionChangeLog(player,state,kind,id);
     }}else state=-1;}


    {

        extern void Port_Dbg3(const char *what, int a, int b, int c, int d);
        static s32 n;
        if (++n % 150 == 0 && q->cur != 0) {
            Port_Dbg3("change request: state / player / kind / id", q->state, q->cur->player, q->cur->kind, q->cur->id);
        }
    }





    {extern s32 Port_StoryRetired(s32),Port_StorySceneParked(s32);
     if(q->cur&&q->state==BTL_CHANGE_LOADED&&(Port_StoryRetired(q->cur->player)||Port_StorySceneParked(q->cur->player)))q->state=BTL_CHANGE_READY;}

    {extern int Port_StoryAdoptWardrobeLoad(int,int,int,int);
     if(q->cur&&q->cur->kind==BTL_CHANGE_KIND_CHARA&&q->state==BTL_CHANGE_LOADED)
       Port_StoryAdoptWardrobeLoad(q->cur->player,q->cur->chara,q->cur->costume,q->cur->variant);}

    {extern int Port_StoryNappaOutfitOwns(int,int,int,int);
     if(q->cur&&q->cur->kind==BTL_CHANGE_KIND_CHARA&&q->state==BTL_CHANGE_LOADED&&
        Port_StoryNappaOutfitOwns(q->cur->player,q->cur->chara,q->cur->costume,q->cur->variant))
       q->state=BTL_CHANGE_READY;}
    Port_ChangeRefill();

    if (q->state == BTL_CHANGE_DONE) {
        q->state = BTL_CHANGE_IDLE;
        q->loaded = 0;
        q->cur = 0;
    }
    if (q->cur == 0) {
        q->cur = BtlChange_Pop();
        if (q->cur == 0) {
            q->timeStop = 0;
        } else {
            q->state = BTL_CHANGE_STARTED;
            q->loaded = 0;
            q->timeStop = 1;
        }
    } else {
        q->timeStop = 1;
    }
}




static s32 sPortChangeReq[12] = {-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1};
int Port_ChangeWaited(s32 player){extern s32 BtlChar_FrameMod(s32);return player>=0&&player<12&&sPortChangeReq[player]>=0?BtlChar_FrameMod(0x7fffffff)-sPortChangeReq[player]:-1;}



void BtlChange_RequestChara(s32 player, s32 chara, s32 costume, s32 variant, s32 animChara, s32 unk18, s32 voiceChara) {
    BtlChangeReq * __ptr32 __uptr req = BtlChange_Alloc();

    if (player >= 0 && player < 12) { extern s32 BtlChar_FrameMod(s32); sPortChangeReq[player] = BtlChar_FrameMod(0x7fffffff); }


    if (req != 0) {
        req->player = player;
        req->chara = chara;
        req->costume = costume;
        req->variant = variant;
        req->animChara = animChara;
        req->unk18 = unk18;
        req->voiceChara = voiceChara;
        req->kind = BTL_CHANGE_KIND_CHARA;
        req->slot = 0;
    }
}


static void request_object(s32 player, s32 id, s32 costume, s32 variant, s32 slot, s32 nativeObject) {
    BtlChangeReq * __ptr32 __uptr req = BtlChange_Alloc();

    if (req != 0) {
        req->player = player;
        req->kind = BTL_CHANGE_KIND_OBJECT;
        req->id = id;
        req->costume = costume;
        req->variant = variant;
        req->animChara = nativeObject;
        req->unk18 = -1;
        req->voiceChara = -1;
        req->slot = slot;
    }
}

void BtlChange_RequestObject(s32 player, s32 id, s32 costume, s32 variant, s32 slot) {
    request_object(player, id, costume, variant, slot, -1);
}




void Port_ChangeRequestTechniqueObject(s32 player, s32 id, s32 costume, s32 variant, s32 slot,
                                      s32 shortChocolate) {
    s32 nativeObject = (id >= 0x100 && id < 0x12C) ? 1 : -1;
    if (shortChocolate) {
        nativeObject = 2;
    }
    request_object(player, id, costume, variant, slot, nativeObject);
}



void BtlChange_SetTaken(void) {
    BtlChangeQueue * __ptr32 __uptr q = &gBtlChars->change;

    if (q->cur != 0) {
        q->state = BTL_CHANGE_TAKEN;
    }
}


void BtlChange_SetLoaded(void) {
    BtlChangeQueue * __ptr32 __uptr q = &gBtlChars->change;

    if (q->cur != 0) {
        q->state = BTL_CHANGE_LOADED;
        q->loaded = 1;
    }
}


s32 BtlChange_IsLoadedFor(s32 player) {
    BtlChangeQueue * __ptr32 __uptr q = &gBtlChars->change;

    if (q->cur == 0) {
        return 0;
    }
    if (q->cur->player != player) {
        return 0;
    }
    return q->loaded;
}


s32 BtlChange_IsLoaded(void) {
    BtlChangeQueue * __ptr32 __uptr q = &gBtlChars->change;

    if (q->cur != 0) {
        return q->loaded;
    }
    return 0;
}


s32 BtlChars_IsTimeStopped(void) {
    return gBtlChars->change.timeStop;
}


s32 BtlChange_GetPlayer(void) {
    BtlChangeReq * __ptr32 __uptr cur = gBtlChars->change.cur;

    if (cur != 0) {
        return cur->player;
    }
    return -1;
}


void BtlChange_SetReady(s32 player) {
    BtlChangeQueue * __ptr32 __uptr q = &gBtlChars->change;

    if (q->cur != 0 && q->cur->player == player) {
        q->state = BTL_CHANGE_READY;
    }
}


void BtlChange_SetDone(s32 player) {
    BtlChangeQueue * __ptr32 __uptr q = &gBtlChars->change;

    if (q->cur != 0 && q->cur->player == player) {
        q->state = BTL_CHANGE_DONE;
    }
}
