# 1 "/src/src/battle/btl_replay.c"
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
# 1 "/src/src/battle/btl_replay.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/src/src/battle/btl_replay.c" 2
# 1 "include/battle/btl_replay.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/btl_replay.h" 2
# 26 "include/battle/btl_replay.h"
typedef struct BtlReplayTrack {
                 u8 stick[9000][2];
                 u32 buttons[9000];
                 s32 count;
                 s32 pos;
} BtlReplayTrack;


typedef struct BtlReplayTracks {
                  BtlReplayTrack track[2];
                  s32 flags;
} BtlReplayTracks;


typedef struct BtlReplayViewer {
              s32 row;
              s32 side;
} BtlReplayViewer;


typedef struct BtlReplayRoster {
                u8 unk0[0x130];
                BtlReplayViewer viewer;
} BtlReplayRoster;


typedef struct BtlReplayChr {
                 s32 player;
} BtlReplayChr;

void BtlReplay_Rewind(BtlReplayChr *chr);
void BtlReplay_Record(BtlReplayChr *chr, u32 buttons, u32 commands, u8 *stick);
void BtlReplay_Play(BtlReplayChr *chr, u32 *buttons, u8 *stick);
void BtlReplay_ResetViewer(void);
void BtlReplay_UpdateViewer(void);
s32 BtlReplay_GetViewSide(void);
# 3 "/src/src/battle/btl_replay.c" 2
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
# 4 "/src/src/battle/btl_replay.c" 2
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
# 5 "/src/src/battle/btl_replay.c" 2
# 19 "/src/src/battle/btl_replay.c"
extern BtlReplayTracks *BattleReplay_GetData(void);
extern s32 BattleReplay_IsActive(void);
extern s32 BtlMenu_IsActive(void);
extern void Hud_SetReplayMode(s32 mode);

extern BtlReplayRoster * __ptr32 __uptr gBtlChars;
extern s32 gBtlReplayHudMode;


void BtlReplay_Rewind(BtlReplayChr *chr) {
    BtlReplayTrack * __ptr32 __uptr trk = &BattleReplay_GetData()->track[chr->player];


    if (chr->player >= 2) {
        return;
    }

    trk->pos = 0;
    if (!BattleReplay_IsActive()) {
        trk->count = 0;
    }
}


void BtlReplay_Record(BtlReplayChr *chr, u32 buttons, u32 commands, u8 *stick) {
    BtlReplayTracks * __ptr32 __uptr data = BattleReplay_GetData();
    BtlReplayTrack * __ptr32 __uptr trk = &data->track[chr->player];


    if (chr->player >= 2) {
        return;
    }

    if (trk->count >= 9000) {
        data->flags |= 1;
        return;
    }
    trk->stick[trk->count][0] = stick[0];
    trk->stick[trk->count][1] = stick[1];
    trk->buttons[trk->count] = buttons;
    trk->count++;
}


void BtlReplay_Play(BtlReplayChr *chr, u32 *buttons, u8 *stick) {
    BtlReplayTracks * __ptr32 __uptr data = BattleReplay_GetData();
    BtlReplayTrack * __ptr32 __uptr trk = &data->track[chr->player];


    if (chr->player >= 2) {
        *buttons = 0;
        stick[1] = stick[0] = 0x7F;
        return;
    }

    if (trk->pos >= trk->count) {
        data->flags |= 1;
        *buttons = 0;
        stick[1] = stick[0] = 0x7F;
        return;
    }
    stick[0] = trk->stick[trk->pos][0];
    stick[1] = trk->stick[trk->pos][1];
    *buttons = trk->buttons[trk->pos];
    trk->pos++;
}


void BtlReplay_ResetViewer(void) {
    if (gBtlChars != 0) {
        *(u64 * __ptr32 __uptr )&gBtlChars->viewer = 0;
    }
}


void BtlReplay_UpdateViewer(void) {
    Pad * __ptr32 __uptr pad = &gPad[0];
    BtlReplayViewer * __ptr32 __uptr v;

    if (gBtlChars == 0) {
        return;
    }
    v = &gBtlChars->viewer;
    if (!BattleReplay_IsActive()) {
        return;
    }
    if (BattleReplay_GetData()->flags & 1) {
        return;
    }
    if (pad->gamePressed & 8) {
        v->row--;
    }
    if (pad->gamePressed & 4) {
        v->row++;
    }
    if (v->row < 0) {
        v->row = 1;
    }
    if (v->row >= 2) {
        v->row = 0;
    }
    if (!(Battle_GetWork()->flags & 0x100) && !BtlMenu_IsActive()) {
        if (pad->gamePressed & 8) {
            gBtlReplayHudMode--;
        }
        if (pad->gamePressed & 4) {
            gBtlReplayHudMode++;
        }
        if (gBtlReplayHudMode >= 3) {
            gBtlReplayHudMode = 0;
        }
        if (gBtlReplayHudMode < 0) {
            gBtlReplayHudMode = 2;
        }
        Hud_SetReplayMode(gBtlReplayHudMode);
        v->row = 0;
    } else {
        v->row = 0;
    }
    if (pad->gamePressed & 1) {
        v->side--;
    }
    if (pad->gamePressed & 2) {
        v->side++;
    }
    if (v->row == 0) {
        if (v->side < 0) {
            v->side = 1;
        }
        if (v->side >= 2) {
            v->side = 0;
        }
    }
}


s32 BtlReplay_GetViewSide(void) {
    BtlReplayViewer * __ptr32 __uptr v;

    if (gBtlChars == 0) {
        return 0;
    }
    v = &gBtlChars->viewer;
    if (v->row == 0) {
        return v->side;
    }
    return 0;
}
