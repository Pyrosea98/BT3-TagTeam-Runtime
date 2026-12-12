# 1 "/tmp/bt3/port/build/gen/src/src/battle/hud_e_b.c"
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
# 1 "/tmp/bt3/port/build/gen/src/src/battle/hud_e_b.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/tmp/bt3/port/build/gen/src/src/battle/hud_e_b.c" 2
# 1 "include/battle/hud_e.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/hud_e.h" 2
# 1 "include/sys/ramp.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/ramp.h" 2
# 30 "include/sys/ramp.h"
typedef struct Ramp {
               s32 unk0;
               s32 state;
               f32 frames;
               f32 step;
               f32 value;
               f32 target;
} Ramp;

void Ramp_Stop(Ramp *ramp);
void Ramp_Start(Ramp *ramp, f32 seconds, f32 from, f32 to);
s32 Ramp_Step(Ramp *ramp);
# 6 "include/battle/hud_e.h" 2
# 19 "include/battle/hud_e.h"
typedef struct HudESprite {
               u32 flags;
               s16 tex;
               s16 texSub;
               s16 pos[4];
               s16 uv[4];
               u8 r, g, b, a;
} HudESprite;


typedef struct HudENode {
               union {
        u32 flags;
        struct {
            u32 hidden : 1;
            u32 mirror : 1;
        };
    };
               f32 rot;
               f32 unk8;
               f32 unkC;
               s32 x;
               s32 y;
               s32 ofsX;
               s32 ofsY;
               u32 sprCount;
               HudESprite * __ptr32 __uptr * __ptr32 __uptr sprList;
               u32 childCount;
               struct HudENode * __ptr32 __uptr * __ptr32 __uptr childList;
               void (* __ptr32 __uptr update)();
               void (* __ptr32 __uptr draw)();
} HudENode;


typedef struct HudETex {
               u8 unk0[0x28];
               s32 mark;
               u8 unk2C[0x14];
} HudETex;


typedef struct HudERes {
               s32 texCount;
               s32 unk4[3];
               HudETex * __ptr32 __uptr tex;
} HudERes;


typedef struct HudENotice {
               HudERes * __ptr32 __uptr res;
               HudESprite * __ptr32 __uptr spr;
               HudENode * __ptr32 __uptr node;

               s32 state;
               s32 unk10;
               Ramp rampA;
               Ramp rampB;
               f32 trail[12];
} HudENotice;
# 89 "include/battle/hud_e.h"
typedef struct HudPromptIconDef {
               u8 tex;

               u8 cell;
               u8 width;
               u8 pressed;
               u16 frames;
               s8 time[6];
} HudPromptIconDef;


typedef struct HudPromptIcon {
               s32 icon;

               s32 frame;
               s32 timer;
               s32 mode;
               s32 last;
               s32 restart;
} HudPromptIcon;


typedef struct HudPromptPos {
    s32 x;
    s32 y;
} HudPromptPos;

typedef struct HudPrompt {
                HudERes * __ptr32 __uptr res;
                HudESprite * __ptr32 __uptr spr;
                HudENode * __ptr32 __uptr node;
                HudERes * __ptr32 __uptr iconRes;
                HudPromptIconDef * __ptr32 __uptr iconDefs;
                s32 side;
                s32 btnState[2];
                Ramp btnPulse[2];
                Ramp btnRamp[2];
                struct {
        s32 value[2];
        HudPromptIcon icon[2];
        s32 flip[2];
        s32 kind[2];
    } btn;
                Ramp slide;
                struct {
        s32 on[2];
        s32 state[2];
    } cmd;
                Ramp cmdRamp[2];
                struct {
        s32 count[2];
        HudPromptIcon icon[2][4];
    } row;
                HudPromptPos namePos[2];
                s32 nameIdx[2];
                Ramp btnBlink[2];
                Ramp cmdBlink[2];
                Ramp nameFade[2];
                s32 cueState;
                Ramp cueRamp;
                Ramp cuePulse;
                s32 cueDim;
                s32 btnGroup[2];
} HudPrompt;
# 162 "include/battle/hud_e.h"
typedef struct HudTimer {
               HudERes * __ptr32 __uptr res;
               HudESprite * __ptr32 __uptr spr;

               HudENode * __ptr32 __uptr node;
               s32 value;
               s32 prev;
               Ramp pulse;
               Ramp slide;
               s32 isClock;
               s32 mark;
} HudTimer;


typedef struct BtlPause {
               s32 padCount;
               s32 pad;
} BtlPause;

extern HudPrompt * __ptr32 __uptr gHudPrompt;
extern HudTimer * __ptr32 __uptr gHudTimer;


s32 HudNotice_GetVoiceBase(void);
void HudNotice_Show(s32 id);
void HudNotice_ShowReplayMark(s32 on);
void HudNotice_Init(HudENode * __ptr32 __uptr *out, HudERes *res);
void HudNotice_Term(void);
void HudNotice_Reset(void);


void HudPrompt_SelectSide(s32 side);
void HudPrompt_ShowCue(void);
void HudPrompt_HideCue(void);
void HudPrompt_SetCueDim(s32 canAct);
void HudPrompt_SetButton(s32 side, s32 button, s32 group);
void HudPrompt_SetCommand(s32 side, s32 count, s32 *icons, s32 *modes, s32 nameIdx);
void HudPrompt_ClearCommand(s32 side);
void HudPrompt_AcceptCommand(s32 side);
void HudPrompt_SlideOut(f32 seconds);
void HudPrompt_SlideIn(f32 seconds);
void HudPrompt_ClearButton(s32 side);
void HudPrompt_DrawNames(void);
void HudPrompt_Init(HudENode * __ptr32 __uptr *out, HudERes *res);
void HudPrompt_Term(void);
void HudPrompt_Reset(void);


void HudTimer_SlideOut(f32 seconds);
void HudTimer_SlideIn(f32 seconds);
void HudTimer_Init(HudENode * __ptr32 __uptr *out, HudERes *res);
void HudTimer_Term(void);
void HudTimer_SetTime(s32 seconds);
void HudTimer_SetCount(s32 count);
void HudTimer_ShowMark(void);
void HudTimer_ShowMark2(void);
void HudTimer_Reset(void);


BtlPause *BtlPause_GetWork(void);
void BtlPause_Reset(void);
void BtlPause_Init(s32 padCount);
void BtlPause_Term(void);
s32 BtlPause_CheckOpen(void);
s32 BtlPause_CheckStart(void);
s32 BtlPause_GetPadCount(void);
void BtlPause_SetPad(s32 pad);
s32 BtlPause_GetMenuPad(void);
s32 BtlPause_GetPad(void);
# 3 "/tmp/bt3/port/build/gen/src/src/battle/hud_e_b.c" 2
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
# 4 "/tmp/bt3/port/build/gen/src/src/battle/hud_e_b.c" 2
# 1 "include/battle/btl_seq.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/btl_seq.h" 2
# 44 "include/battle/btl_seq.h"
enum {
    BTL_SEQ_STAGE_INTRO = 0,
    BTL_SEQ_INTRO_TALK = 1,
    BTL_SEQ_READY = 2,
    BTL_SEQ_FIGHT = 3,
    BTL_SEQ_FINISH = 4,
    BTL_SEQ_WIN_TALK = 5,
    BTL_SEQ_END = 6,
    BTL_SEQ_STATE_COUNT = 7,
    BTL_SEQ_EXIT = 99
};


typedef s32 (* __ptr32 __uptr BtlSeqFunc)(void *ctx);

typedef s32 (* __ptr32 __uptr BtlSeqPollFunc)(void);


typedef struct BtlSeqState {
               BtlSeqFunc enter;
               BtlSeqFunc preUpdate;
               BtlSeqFunc update;
               BtlSeqFunc exit;
               BtlSeqFunc extra;
               BtlSeqPollFunc poll;
} BtlSeqState;


typedef Ramp BtlSeqTimer;


typedef struct BtlSeqWaitCtx {
               BtlSeqPollFunc poll;
               s32 step;
               BtlSeqTimer timer;
} BtlSeqWaitCtx;


typedef struct BtlSeqTalkCtx {
               BtlSeqPollFunc poll;
               s32 step;
               s32 side[2];
               s32 line[2];
               s32 chara[2];
               BtlSeqTimer timer;
               s32 skip;
} BtlSeqTalkCtx;

typedef struct BtlSeq {
                s32 state;
                union {
        BtlSeqPollFunc poll;
        BtlSeqWaitCtx wait;
        BtlSeqTalkCtx talk;
        u8 raw[0x100];
    } ctx;
                BtlSeqState * __ptr32 __uptr table;
                BtlClock clock;
                BtlClock subClock;
                s32 endCheckOff;
} BtlSeq;

extern BtlSeq * __ptr32 __uptr gBtlSeq;
extern BtlSeqState gBtlSeqTblDefault[BTL_SEQ_STATE_COUNT];
extern BtlSeqState gBtlSeqTblMode1[BTL_SEQ_STATE_COUNT];
extern BtlSeqState gBtlSeqTblMode5to7[BTL_SEQ_STATE_COUNT];

s32 BtlSeq_FirstState(BtlSeqState *table);
s32 BtlSeq_Call(BtlSeqFunc func, s32 state);
s32 BtlSeq_Reset(void);
s32 BtlSeq_Init(void);
void BtlSeq_Term(void);
s32 BtlSeq_PreUpdate(void);
s32 BtlSeq_Update(void);
BtlClock *BtlSeq_GetClock(void);
BtlClock *BtlSeq_GetSubClock(void);
s32 BtlSeq_GetState(void);
s32 BtlSeq_IsFighting(void);
s32 BtlSeq_IsFinish(void);
s32 BtlSeq_CallExtra(void);
void BtlSeq_SetEndCheckOff(s32 off);
s32 BtlSeq_GetEndCheckOff(void);
void BtlClock_Clear(BtlClock *clock);
s32 BtlClock_Tick(BtlClock *clock);
void BtlSeq_ResetClocks(void);
s32 BtlSeq_TickClocks(void);
void BtlSeq_ResetSubClock(void);
s32 BtlSeq_GetTimeLeft(void);
void BtlSeq_StopTalk(void);
s32 BtlSeq_CheckBattleEnd(void);







typedef struct BtlTextList {
               s32 pages;
               s32 count[10];
               s32 page;
               s32 scroll[10];
               s32 cursor[10];
} BtlTextList;


typedef struct BtlTextWork {
               u8 unk0[0xC];
               s32 side;
               s32 unk10;
               s32 unk14;
               u16 * __ptr32 __uptr text;
               u16 * __ptr32 __uptr text2;
               BtlTextList list[2];
} BtlTextWork;

void BtlText_DrawPart(void *pkt, s32 x, s32 y, s32 w, s32 h, s32 part);
void BtlText_DrawPageIcon(void *pkt, s32 x, s32 y, u16 digit);
s32 BtlText_CheckLineMask(u16 * __ptr32 __uptr *cursor, s32 side);
s32 BtlText_CheckUnlock(u16 * __ptr32 __uptr *cursor);
void BtlText_DrawList(void *pkt, s32 x0, s32 x1, s32 y0, s32 y1, s32 mode);
void BtlText_DrawScrollBar(void *pkt, s32 unused, s32 x, s32 y0, s32 y1);
void BtlText_CountEntries(void);
u16 *BtlText_FindEntry(s32 n);
void BtlText_DrawEntryName(s32 x, s32 y, s32 n, s32 align, f32 alpha);
# 5 "/tmp/bt3/port/build/gen/src/src/battle/hud_e_b.c" 2
# 1 "include/sys/heap.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/heap.h" 2






typedef struct HeapBlock {
               u32 magic;
               s32 used;
               s32 fromTail;
               u32 align;
               s32 size;
               u32 data;
               s32 dataSize;
               s32 unk1C;
} HeapBlock;

void Heap_Init(void);
void *Heap_Alloc(s32 size, u32 align, s32 fromTail, s32 heap);
void Heap_Free(void *ptr);
# 6 "/tmp/bt3/port/build/gen/src/src/battle/hud_e_b.c" 2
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
# 7 "/tmp/bt3/port/build/gen/src/src/battle/hud_e_b.c" 2
# 31 "/tmp/bt3/port/build/gen/src/src/battle/hud_e_b.c"
HudPrompt * __ptr32 __uptr gHudPrompt = 0;

extern HudPromptIconDef gHudPromptIconDefs[16];
extern HudPromptIconDef gHudPromptIconDefs16[17];
extern HudPromptIconDef gHudPromptCueDefs[4];


typedef struct HudPromptObj {
               u8 unk0[0xBC];

               u16 * __ptr32 __uptr skillScript;



} HudPromptObj;


extern void HudSprite_Show(HudESprite *spr, s32 show);




extern int Port_HudSwap(void);
static s32 sHudPromptActionHint[2];

void HudPrompt_SetActionHint(s32 side, s32 active) {
    sHudPromptActionHint[side] = active;
}




extern void HudSprite_SetMirror(HudESprite *spr, s32 mirror);
extern void HudSprite_SetRect(HudESprite *spr, s32 x0, s32 x1, s32 y0, s32 y1);
extern void HudSprite_SetUv(HudESprite *spr, s32 u0, s32 u1, s32 v0, s32 v1);
extern void HudSprite_SetTex(HudESprite *spr, s32 tex, s32 sub);
extern void HudSprite_SetColor(HudESprite *spr, s32 r, s32 g, s32 b, s32 a);
extern void HudSprite_Move(HudESprite *spr, s32 dx, s32 dy);
extern void HudSprite_Scale(HudESprite *spr, f32 sx, f32 sy);
extern void HudSprite_Center(HudESprite *spr);
extern void HudSprite_InitTex(HudESprite *spr, HudERes *res, s32 tex, s32 sub);
extern void HudSprite_DrawAt(HudESprite *spr, HudERes *res, s32 additive, s32 a, s32 b);
extern void HudSprite_Draw(HudESprite *spr, HudERes *res, s32 additive);
extern void HudNode_Show(HudENode *node, s32 show);
extern void HudNode_SetPos(HudENode *node, s32 x, s32 y);
extern void BtlMenu_SetScript2(s32 arg);


static u16 sHudPromptName[2][160];
extern void BtlText_CopyName(u16 *, s32, const u16 *, s32);
extern void BtlText_DrawName(s32, s32, u16 *, s32, f32);

extern HudPromptObj *BtlCtrl_GetObj(s32 side);
extern HudERes *FontIcon_GetRes(void);
extern HudPromptIconDef *FontIcon_GetDefs(void);
extern void *memset(void *dst, s32 c, u32 n);


void HudPrompt_UpdateRoot(HudENode *node) {
    if (!(Battle_GetWork()->flags & 0x100) && gHudPrompt->side == 0) {
        Ramp_Step(&gHudPrompt->slide);
    }
    HudNode_SetPos(node, gHudPrompt->slide.value * (-0x800000p-15f), gHudPrompt->slide.value * 0xe00000p-16f);
}


void HudPrompt_ClearIconMark(s32 tex) {
    HudETex * __ptr32 __uptr t = &gHudPrompt->iconRes->tex[tex];

    t->mark = 0;
}


void HudPrompt_ClearIconMarks(void) {
    s32 n = gHudPrompt->iconRes->texCount;
    s32 i;

    for (i = 0; i < n; i++) {
        HudETex * __ptr32 __uptr t = &gHudPrompt->iconRes->tex[i];

        t->mark = 0;
    }
}
# 138 "/tmp/bt3/port/build/gen/src/src/battle/hud_e_b.c"
void HudPrompt_ApplyIconDef(HudESprite *spr, HudPromptIconDef *def, HudPromptIcon *icon) {
    s32 pos[4];
    s32 uv[4];
    f32 scale = 0x800000p-23f;
    s32 lo;
    s32 hi;
    s32 frame;

    switch (icon->mode) {
        case 0:
            lo = 0;
            hi = ((def->pressed) < (def->frames) ? (def->pressed) : (def->frames));
            break;
        case 4:
            lo = ((def->pressed) < (def->frames) ? (def->pressed) : (def->frames));
            hi = ((def->pressed) < (def->frames) ? (def->pressed) : (def->frames));
            break;
        case 1:
            lo = ((def->pressed) < (def->frames) ? (def->pressed) : (def->frames));
            hi = def->frames + 1;
            break;
        case 3:
            lo = 0;
            hi = 0;
            break;
        case 2:
        default:
            lo = 0;
            hi = def->frames + 1;
            break;
    }
    frame = icon->frame;
    if (frame >= 0 && frame < lo) {
        icon->frame = lo;
        frame = lo;
        icon->timer = 0;
    }
    if (icon->restart) {
        if (frame < 0) {
            icon->frame = lo;
            frame = lo;
            icon->timer = 0;
        }
    }
    if (frame < 0) {
        if (icon->timer >= 20) {
            icon->frame = lo;
            frame = lo;
            icon->timer = 0;
        }
    } else {
        s8 * __ptr32 __uptr time = def->time;

        if (icon->timer >= time[frame]) {
            s32 next = frame + 1;

            icon->last = frame;
            icon->frame = next;
            icon->timer = 0;
            if (next >= 6 || next >= hi || time[next] == 0) {
                icon->frame = -1;
                frame = -1;
            } else {
                frame = next;
            }
        } }
    if (frame < 0) {
        { s32 w = def->width + 1; if (w >= def->cell) { w = def->cell; } pos[0] = ((icon->last) % 2) * def->cell; pos[1] = ((icon->last) % 2) * def->cell + (s32)(w * scale); pos[2] = ((icon->last) / 2) * def->cell; pos[3] = ((icon->last) / 2) * def->cell + def->cell; uv[0] = ((icon->last) % 2) * def->cell; uv[1] = ((icon->last) % 2) * def->cell + w; uv[2] = ((icon->last) / 2) * def->cell; uv[3] = ((icon->last) / 2) * def->cell + def->cell; };
    } else {
        { s32 w = def->width + 1; if (w >= def->cell) { w = def->cell; } pos[0] = ((frame) % 2) * def->cell; pos[1] = ((frame) % 2) * def->cell + (s32)(w * scale); pos[2] = ((frame) / 2) * def->cell; pos[3] = ((frame) / 2) * def->cell + def->cell; uv[0] = ((frame) % 2) * def->cell; uv[1] = ((frame) % 2) * def->cell + w; uv[2] = ((frame) / 2) * def->cell; uv[3] = ((frame) / 2) * def->cell + def->cell; };
    }
    HudSprite_SetTex(spr, def->tex, 0);
    HudSprite_SetRect(spr, pos[0], pos[1], pos[2], pos[3]);
    HudSprite_Center(spr);
    HudSprite_SetUv(spr, uv[0], uv[1], uv[2], uv[3]);
}



void HudPrompt_ApplyIcon(HudESprite *spr, HudPromptIcon *icon) {
    if (icon->icon < 16) {
        HudPrompt_ApplyIconDef(spr, &gHudPromptIconDefs[icon->icon], icon);
    } else if (icon->icon < 33) {
        HudPrompt_ApplyIconDef(spr, &gHudPromptIconDefs16[icon->icon - 16], icon);
    } else {
        HudPrompt_ApplyIconDef(spr, &gHudPrompt->iconDefs[icon->icon], icon);
    }
}


static inline s32 HudPrompt_StepRamp(Ramp *ramp) {
    s32 r;

    if (!(Battle_GetWork()->flags & 0x100)) {
        r = Ramp_Step(ramp);
    } else {
        r = 0;
    }
    return r;
}
# 252 "/tmp/bt3/port/build/gen/src/src/battle/hud_e_b.c"
void HudPrompt_UpdateButton(HudENode *node) {
    f32 alpha = 0x800000p-23f;
    s32 side = gHudPrompt->side;
    HudESprite * __ptr32 __uptr base = &gHudPrompt->spr[0];
    s32 tbl[16] = { 22, 21, 20, 23, 54, 55, 69, 70, 37, 43, 41, 39, 40, 44, 38, 42 };
    HudESprite * __ptr32 __uptr icon2;
    Ramp * __ptr32 __uptr pulse;
    Ramp * __ptr32 __uptr blink;
    s32 * __ptr32 __uptr state;
    Ramp * __ptr32 __uptr ramp;
    s32 group;
    HudESprite * __ptr32 __uptr glow;
    HudESprite * __ptr32 __uptr icon;
    f32 t;

    state = &gHudPrompt->btnState[side];
    pulse = &gHudPrompt->btnPulse[side];
    ramp = &gHudPrompt->btnRamp[side];
    blink = &gHudPrompt->btnBlink[side];
    group = gHudPrompt->btnGroup[side];

    HudSprite_InitTex(base, gHudPrompt->res, 0, 0);
    HudSprite_Center(base);
    glow = &base[3];
    icon = &base[1];
    icon2 = &base[2];
    HudSprite_InitTex(glow, gHudPrompt->res, 7, 0);
    HudSprite_Center(glow);
    HudSprite_Move(glow, 0, -24);
    HudNode_Show(node, 1);
    HudSprite_Show(icon, 1);
    HudSprite_Show(icon2, 0);
    HudSprite_Show(base, 1);
    HudSprite_Show(glow, 1);
    switch (*state) {
        case 1:
            HudSprite_Show(glow, 0);
            Ramp_Start(ramp, 0x8f5c28p-25f, 0x0p0f, 0x800000p-23f);
            Ramp_Start(pulse, 0xccccccp-27f, 0x800000p-23f, 0x0p0f);
            Ramp_Start(blink, 0xc00000p-23f, 0x800000p-23f, 0x0p0f);
            *state = 2;
            gHudPrompt->btn.icon[side].icon = gHudPrompt->iconDefs[tbl[group * 4 + gHudPrompt->btn.value[side]]].tex;
            gHudPrompt->btn.icon[side].timer = 0;
            gHudPrompt->btn.icon[side].restart = 1;
            gHudPrompt->btn.icon[side].mode = 2;

        case 2:
            gHudPrompt->btn.icon[side].icon = gHudPrompt->iconDefs[tbl[group * 4 + gHudPrompt->btn.value[side]]].tex;
            HudSprite_Show(glow, 0);
            if (HudPrompt_StepRamp(ramp)) {
                *state = 3;
            }
            alpha = ramp->value;
            break;
        case 3:
            gHudPrompt->btn.icon[side].icon = gHudPrompt->iconDefs[tbl[group * 4 + gHudPrompt->btn.value[side]]].tex;
            HudSprite_Show(glow, 0);
            if (!(Battle_GetWork()->flags & 0x100)) {
                gHudPrompt->btn.icon[side].timer++;
            }
            break;
        case 4:
            Ramp_Start(ramp, 0x8f5c28p-25f, 0x0p0f, 0x800000p-23f);
            Ramp_Start(pulse, 0xccccccp-27f, 0x800000p-23f, 0x0p0f);
            Ramp_Start(blink, 0xc00000p-23f, 0x800000p-23f, 0x0p0f);
            *state = 5;
            gHudPrompt->btn.icon[side].icon = gHudPrompt->iconDefs[tbl[group * 4 + gHudPrompt->btn.value[side]]].tex;
            gHudPrompt->btn.icon[side].timer = 0;
            gHudPrompt->btn.icon[side].frame = 1;
            gHudPrompt->btn.icon[side].restart = 1;

        case 5:
            gHudPrompt->btn.icon[side].icon = gHudPrompt->iconDefs[tbl[group * 4 + gHudPrompt->btn.value[side]]].tex;
            if (HudPrompt_StepRamp(ramp)) {
                *state = 6;
            }
            alpha = ramp->value;
            break;
        case 6:
            gHudPrompt->btn.icon[side].icon = gHudPrompt->iconDefs[tbl[group * 4 + gHudPrompt->btn.value[side]]].tex;
            break;
        case 7:
            Ramp_Start(ramp, 0x8f5c28p-25f, 0x0p0f, 0x800000p-23f);
            Ramp_Start(pulse, 0xccccccp-27f, 0x800000p-23f, 0x0p0f);
            Ramp_Start(blink, 0xc00000p-23f, 0x800000p-23f, 0x0p0f);
            *state = 8;
            gHudPrompt->btn.icon[side].icon = gHudPrompt->iconDefs[tbl[group * 4 + gHudPrompt->btn.value[side]]].tex;
            gHudPrompt->btn.icon[side].timer = 0;
            gHudPrompt->btn.icon[side].frame = 0;
            gHudPrompt->btn.icon[side].restart = 1;

        case 8:
            gHudPrompt->btn.icon[side].icon = gHudPrompt->iconDefs[tbl[group * 4 + gHudPrompt->btn.value[side]]].tex;
            if (HudPrompt_StepRamp(ramp)) {
                *state = 9;
            }
            alpha = ramp->value;
            break;
        case 9:
            gHudPrompt->btn.icon[side].icon = gHudPrompt->iconDefs[tbl[group * 4 + gHudPrompt->btn.value[side]]].tex;
            if (!(Battle_GetWork()->flags & 0x100)) {
                if (Ramp_Step(blink)) {
                    Ramp_Start(blink, 0xc00000p-23f, 0x800000p-23f, 0x0p0f);
                }
            }
            {
                f32 drop = blink->value * 0xa66666p-22f - 0xccccccp-24f;
                f32 d;

                if (0xe66666p-24f < drop) {
                    gHudPrompt->btn.icon[side].frame = 1;
                } else {
                    gHudPrompt->btn.icon[side].frame = 0;
                }
                drop = ((drop) < 0x800000p-23f ? (drop) : 0x800000p-23f);
                d = (0x0p0f < drop) ? drop : 0x0p0f;
                HudSprite_Move(glow, 0, (0x800000p-23f - d) * (-0x800000p-19f));
            }
            break;
        case 10:
            HudSprite_Show(glow, 0);
            Ramp_Start(ramp, 0x8f5c28p-25f, 0x0p0f, 0x800000p-23f);
            Ramp_Start(pulse, 0xccccccp-27f, 0x800000p-23f, 0x0p0f);
            icon->tex = gHudPrompt->btn.value[side];
            *state = 11;

        case 11:
            HudSprite_Show(glow, 0);
            if (HudPrompt_StepRamp(ramp)) {
                gHudPrompt->btn.value[side]++;
                icon->tex = gHudPrompt->btn.value[side];
                *state = 12;
            }
            alpha = ramp->value;
            break;
        case 12:
        case 14:
        case 16:
        case 18:
            Ramp_Start(ramp, 0xf5c28fp-29f, 0x0p0f, 0x800000p-23f);
            (*state)++;

        case 13:
        case 15:
        case 17:
        case 19:
            HudSprite_Show(glow, 0);
            if (HudPrompt_StepRamp(ramp)) {
                gHudPrompt->btn.value[side]++;
                icon->tex = gHudPrompt->btn.value[side];
                (*state)++;
                if (*state == 20) {
                    gHudPrompt->btn.flip[side] = 1;
                }
            }
            break;
        case 20:
        case 22:
        case 24:
        case 26:
            Ramp_Start(ramp, 0xf5c28fp-29f, 0x0p0f, 0x800000p-23f);
            (*state)++;

        case 21:
        case 23:
        case 25:
        case 27:
            HudSprite_Show(glow, 0);
            if (HudPrompt_StepRamp(ramp)) {
                gHudPrompt->btn.value[side]--;
                icon->tex = gHudPrompt->btn.value[side];
                (*state)++;
                if (*state == 28) {
                    *state = 12;
                    gHudPrompt->btn.flip[side] = 0;
                }
            }
            break;
        case 40:
            Ramp_Start(ramp, 0x8f5c28p-25f, 0x800000p-23f, 0x0p0f);
            (*state)++;

        case 41:
            HudSprite_Show(glow, 0);
            if (HudPrompt_StepRamp(ramp)) {
                *state = 42;
            }
            alpha = ramp->value;
            break;
        case 42:
            HudNode_Show(node, 0);
            HudSprite_Show(icon, 0);
            HudSprite_Show(icon2, 0);
            HudSprite_Show(base, 0);
            HudSprite_Show(glow, 0);
            gHudPrompt->btn.kind[side] = 13;
            *state = 0;
            break;
        default:


            HudNode_Show(node, 0);
            HudSprite_Show(icon, 0);
            HudSprite_Show(icon2, 0);
            HudSprite_Show(base, 0);
            HudSprite_Show(glow, 0);
            gHudPrompt->btn.kind[side] = 13;
            *state = 0;
            break;
    }
    if (gHudPrompt->btn.kind[side] != 12) {
        HudPrompt_ApplyIconDef(icon, &gHudPrompt->iconDefs[gHudPrompt->btn.icon[side].icon], &gHudPrompt->btn.icon[side]);
    } else if (group != 1) {
        HudSprite_InitTex(icon, gHudPrompt->res, gHudPrompt->btn.value[side], 0);
        HudSprite_Center(icon);
    } else {
        HudSprite_InitTex(icon, gHudPrompt->res, gHudPrompt->btn.value[side] >> 8, 0);
        HudSprite_Center(icon);
        ({ __auto_type __r2l1 = (((gHudPrompt->side) ^ Port_HudSwap()) == 0 ? -14 : 14); __auto_type __r2l2 = (icon); HudSprite_Move(__r2l2, __r2l1, 0); });
        HudSprite_Show(icon, 1);
        HudSprite_InitTex(icon2, gHudPrompt->res, (u8)gHudPrompt->btn.value[side], 0);
        HudSprite_Center(icon2);
        ({ __auto_type __r2l3 = (((gHudPrompt->side) ^ Port_HudSwap()) ? -12 : 12); __auto_type __r2l4 = (icon2); HudSprite_Move(__r2l4, __r2l3, 0); });
        HudSprite_Show(icon2, 1);
    }
    if (HudPrompt_StepRamp(pulse)) {
        if (pulse->value == 0x800000p-23f) {
            Ramp_Start(pulse, 0xccccccp-27f, 0x800000p-23f, 0x0p0f);
        } else if (pulse->value == 0x0p0f) {
            Ramp_Start(pulse, 0xccccccp-27f, 0x0p0f, 0x800000p-23f);
        }
    }
    t = pulse->value * 0xccccccp-25f + 0x999999p-23f;
    if (gHudPrompt->btn.kind[side] == 12) {
        t *= 0x999999p-23f;
    }
    HudSprite_Scale(base, t, t);
    t = (gHudPrompt->btn.kind[side] != 12) ? 0xb851ebp-23f : 0x800000p-23f;
    HudSprite_Scale(icon, t, t);
    HudSprite_SetColor(icon, 0x80, 0x80, 0x80, (u8)(alpha * 0x800000p-16f));
    HudSprite_SetColor(icon2, 0x80, 0x80, 0x80, (u8)(alpha * 0x800000p-16f));
    HudSprite_SetColor(base, 0x80, 0x80, 0x80, (u8)(alpha * 0x800000p-16f));
    {
        f32 drop = blink->value * 0xa66666p-22f - 0xccccccp-24f;
        f32 a;

        if (drop < 0x800000p-23f) {
            alpha *= drop;
        }
        a = alpha * (0x0p0f < (alpha) ? (alpha) : 0x0p0f);
        HudSprite_SetColor(glow, 0x80, 0x80, 0x80, (u8)(a * 0x800000p-16f));
    }
    ({ __auto_type __r2l5 = (gHudPrompt->btn.flip[side] ^ ((side) ^ Port_HudSwap())); __auto_type __r2l6 = (icon); HudSprite_SetMirror(__r2l6, __r2l5); });
    ({ __auto_type __r2l7 = (gHudPrompt->btn.flip[side] ^ ((side) ^ Port_HudSwap())); __auto_type __r2l8 = (icon2); HudSprite_SetMirror(__r2l8, __r2l7); });
    HudSprite_Move(base, 1, -2);
}
# 519 "/tmp/bt3/port/build/gen/src/src/battle/hud_e_b.c"
void HudPrompt_UpdateCue(void) {
    Ramp * __ptr32 __uptr ramp = &gHudPrompt->cueRamp;
    s32 * __ptr32 __uptr state = &gHudPrompt->cueState;
    f32 alpha = 0x800000p-23f;
    s32 side = gHudPrompt->side;
    HudESprite * __ptr32 __uptr icon = &gHudPrompt->spr[5];
    HudESprite * __ptr32 __uptr base = &gHudPrompt->spr[4];
    s32 * __ptr32 __uptr status = &gPad[side].status;
    s32 type = status[0];
    Ramp * __ptr32 __uptr pulse = &gHudPrompt->cuePulse;
    HudPromptIconDef * __ptr32 __uptr def;
    f32 s;

    if (type >= 4) {
        type = status[1];
    }
    if (side != 0) {
        return;
    }
    def = &gHudPromptCueDefs[type];
    HudSprite_InitTex(icon, gHudPrompt->iconRes, def->tex, 0);
    HudSprite_SetRect(icon, 0, ((def->width + 1) < (def->cell) ? (def->width + 1) : (def->cell)), 0, def->cell);
    HudSprite_SetUv(icon, 0, ((def->width + 1) < (def->cell) ? (def->width + 1) : (def->cell)), 0, def->cell);
    HudSprite_Center(icon);
    HudSprite_InitTex(base, gHudPrompt->res, 8, 0);
    HudSprite_Center(base);
    HudSprite_Show(icon, 1);
    HudSprite_Show(base, 1);
    switch (*state) {
        case 0:
            Ramp_Start(ramp, 0x8f5c28p-25f, 0x0p0f, 0x800000p-23f);
            Ramp_Start(pulse, 0xccccccp-27f, 0x800000p-23f, 0x0p0f);
            *state = 1;

        case 1:
            if (HudPrompt_StepRamp(ramp)) {
                *state = 2;
            }
            alpha = ramp->value;
            break;
        case 2:
            break;
        case 3:
            if (HudPrompt_StepRamp(ramp)) {
                *state = 4;
            }
            alpha = ramp->value;
            break;
        case 4:
        default:
            HudSprite_Show(icon, 0);
            HudSprite_Show(base, 0);
            *state = 4;
            break;
    }
    if (HudPrompt_StepRamp(pulse)) {
        if (pulse->value == 0x800000p-23f) {
            Ramp_Start(pulse, 0xccccccp-27f, 0x800000p-23f, 0x0p0f);
        } else if (pulse->value == 0x0p0f) {
            Ramp_Start(pulse, 0xccccccp-27f, 0x0p0f, 0x800000p-23f);
        }
    }
    if (gHudPrompt->cueDim) {
        s = 0x999999p-23f;
    } else {
        s = (pulse->value * 0xccccccp-25f + 0x999999p-23f) * 0x999999p-23f;
    }
    HudSprite_Scale(base, s, s);
    HudSprite_Scale(icon, 0x999999p-23f, 0x999999p-23f);
    HudSprite_Move(icon, 2, 0);
    if (gHudPrompt->cueDim) {
        alpha *= 0x800000p-24f;
    }
    HudSprite_SetColor(icon, 0x80, 0x80, 0x80, (u8)(alpha * 0x800000p-16f));
    HudSprite_SetColor(base, 0x80, 0x80, 0x80, (u8)(alpha * 0x800000p-16f));
    HudSprite_Move(base, 1, -2);
}

                                 ;
                                 ;
                                 ;
                                 ;
                                 ;
                                 ;
                                 ;
                                 ;
void HudPrompt_UpdateCue(void);
                ;
                                                                   ;


void HudPrompt_DrawButton(void) {
    HudESprite * __ptr32 __uptr icon;


    {
        extern int Port_EsenciaCombatPrompt(s32,s32,s32,s32,s32);
        extern s32 Battle_IsSplitScreen(void);
        s32 side=gHudPrompt->side, kind=gHudPrompt->btn.kind[side];
        HudESprite * __ptr32 __uptr active=&gHudPrompt->spr[1];
        if (!Battle_IsSplitScreen() && !gHudPrompt->btnGroup[side] && kind>=0 && kind<=12 &&
            ({ __auto_type __r2l9 = (sHudPromptActionHint[side]); __auto_type __r2l10 = ((s32)(gHudPrompt->btnPulse[side].value*0xff0000p-16f)); __auto_type __r2l11 = ((active->flags&1)?0:active->a*2); __auto_type __r2l12 = (kind); __auto_type __r2l13 = (((side) ^ Port_HudSwap())); Port_EsenciaCombatPrompt(__r2l13, __r2l12, __r2l11, __r2l10, __r2l9); })) return;
    }

    HudPrompt_ClearIconMarks();
    HudSprite_Draw(&gHudPrompt->spr[0], gHudPrompt->res, 0);
    icon = &gHudPrompt->spr[1];
    if (gHudPrompt->btn.kind[gHudPrompt->side] != 12) {
        HudSprite_DrawAt(icon, gHudPrompt->iconRes, 0, 0x2A80, 0x2C90);
    } else {
        HudSprite_Draw(icon, gHudPrompt->res, 0);
    }
    HudSprite_Draw(&gHudPrompt->spr[2], gHudPrompt->res, 0);
    HudSprite_Draw(&gHudPrompt->spr[3], gHudPrompt->res, 0);
}


void HudPrompt_DrawCue(void) {

    {extern int Port_StoryPromptView(void);if(Port_StoryPromptView())return;}

    if (gHudPrompt->side == 0) {
        HudPrompt_ClearIconMarks();
        HudSprite_Draw(&gHudPrompt->spr[4], gHudPrompt->res, 0);
        HudSprite_DrawAt(&gHudPrompt->spr[5], gHudPrompt->iconRes, 0, 0x2A80, 0x2C90);
    }
}
# 656 "/tmp/bt3/port/build/gen/src/src/battle/hud_e_b.c"
void HudPrompt_UpdateCommand(HudENode *node) {
    s32 side = gHudPrompt->side;
    HudESprite * __ptr32 __uptr spr = gHudPrompt->spr;
    HudPromptIcon * __ptr32 __uptr icons;
    Ramp * __ptr32 __uptr ramp;
    Ramp * __ptr32 __uptr name;
    Ramp * __ptr32 __uptr blink;
    HudESprite * __ptr32 __uptr ghostGlow;
    HudESprite * __ptr32 __uptr ghost;
    s32 x = 0;
    s32 * __ptr32 __uptr state;
    s32 count;
    HudESprite * __ptr32 __uptr glow;
    HudESprite * __ptr32 __uptr icon;
    f32 drop;
    s32 i;

    icons = gHudPrompt->row.icon[side];
    ramp = &gHudPrompt->cmdRamp[side];
    name = &gHudPrompt->nameFade[side];
    blink = &gHudPrompt->cmdBlink[side];
    state = &gHudPrompt->cmd.state[side];
    glow = &spr[10];
    count = gHudPrompt->row.count[side];
    ghostGlow = &spr[18];
    icon = &spr[6];
    ghost = &spr[14];

    for (i = 0; i < 4; i++) {
        HudSprite_InitTex(&glow[i], gHudPrompt->res, 7, 0);
        HudSprite_Center(&glow[i]);
        HudSprite_Move(&glow[i], 0, -22);
    }
    for (i = 0; i < 4; i++) {
        if (i < count) {
            HudSprite_Show(&icon[i], 1);
            if (icons[i].icon < 16) {
                if ((u32)icons[i].mode < 2) {
                    HudSprite_Show(&glow[i], 1);
                } else {
                    HudSprite_Show(&glow[i], 0);
                }
            } else {
                HudSprite_Show(&glow[i], 0);
            }
        } else {
            HudSprite_Show(&icon[i], 0);
            HudSprite_Show(&glow[i], 0);
            HudSprite_Show(&ghost[i], 0);
            HudSprite_Show(&ghostGlow[i], 0);
        }
    }
    switch (*state) {
        case 0:
            for (i = 0; i < 4; i++) {
                if (i < count) {
                    icons[i].timer = 0;
                    icons[i].frame = 0;
                    HudSprite_Show(&icon[i], 1);
                    if (icons[i].icon < 16) {
                        if ((u32)icons[i].mode < 2) {
                            HudSprite_Show(&glow[i], 1);
                        } else {
                            HudSprite_Show(&glow[i], 0);
                        }
                    }
                } else {
                    HudSprite_Show(&icon[i], 0);
                    HudSprite_Show(&glow[i], 0);
                }
            }
            Ramp_Start(ramp, 0xccccccp-27f, 0x0p0f, 0x800000p-23f);
            Ramp_Start(name, 0xccccccp-27f, 0x0p0f, 0x800000p-23f);
            Ramp_Start(blink, 0xc00000p-23f, 0x800000p-23f, 0x0p0f);
            (*state)++;

        case 1:
            if (!(Battle_GetWork()->flags & 0x100)) {
                if (Ramp_Step(ramp)) {
                    (*state)++;
                }
            }
            break;
        case 2:
            if (!(Battle_GetWork()->flags & 0x100)) {
                if (Ramp_Step(blink)) {
                    Ramp_Start(blink, 0xc00000p-23f, 0x800000p-23f, 0x0p0f);
                }
            }
            if (!(Battle_GetWork()->flags & 0x100)) {
                for (i = 0; i < count; i++) {
                    if (icons[i].icon < 16) {
                        if (icons[i].mode == 1) {
                            continue;
                        }
                        if (icons[i].mode == 0) {
                            continue;
                        }
                    }
                    icons[i].timer++;
                }
            }
            break;
        case 3:
            Ramp_Start(ramp, 0x999999p-25f, 0x800000p-23f, 0x0p0f);
            (*state)++;

            if (!(Battle_GetWork()->flags & 0x100)) {
                if (Ramp_Step(ramp)) {
                    *state = 9;
                }
            }
            break;
        case 5:
            Ramp_Start(blink, 0xccccccp-24f, 0x800000p-23f, 0x0p0f);
            (*state)++;

        case 6:
            if (!(Battle_GetWork()->flags & 0x100)) {
                if (Ramp_Step(blink)) {
                    Ramp_Start(ramp, 0x800000p-24f, 0x800000p-23f, 0x0p0f);
                    (*state)++;
                }
            }
            break;
        case 4:
        case 7:
            if (!(Battle_GetWork()->flags & 0x100)) {
                if (Ramp_Step(ramp)) {
                    *state = 9;
                }
            }
            break;
        case 9:
            *state = -1;

        case 8:
        default:
            for (i = 0; i < count; i++) {
                HudSprite_Show(&icon[i], 0);
            }
            for (i = 0; i < 4; i++) {
                HudSprite_Show(&glow[i], 0);
            }
            break;
    }
    drop = blink->value * 0xa66666p-22f - 0xccccccp-24f;
    drop = (0x0p0f < (drop) ? (drop) : 0x0p0f);
    drop = ((drop) < 0x800000p-23f ? (drop) : 0x800000p-23f);
    for (i = 0; i < count; i++) {
        if (icons[i].icon < 16) {
            if (icons[i].mode == 1) {
                HudSprite_SetColor(&glow[i], 0x80, 0x80, 0x80, (u8)(ramp->value * 0x800000p-16f));
            } else if (icons[i].mode == 0) {
                if (0xe66666p-24f < drop) {
                    icons[i].frame = 1;
                } else {
                    icons[i].frame = 0;
                }
                HudSprite_Move(&glow[i], 0, (0x800000p-23f - drop) * (-0x800000p-19f));
                HudSprite_SetColor(&glow[i], 0x80, 0x80, 0x80, (u8)(drop * ramp->value * 0x800000p-16f));
            }
        }
    }
    if (!(Battle_GetWork()->flags & 0x100)) {
        Ramp_Step(name);
    }
    for (i = 0; i < count; i++) {
        HudPrompt_ApplyIcon(&icon[i], &icons[i]);
        if ((u32)(*state - 5) < 2) {
            f32 s = (0x800000p-23f - blink->value) * 0xc00000p-23f + 0x800000p-23f;

            ghost[i] = icon[i];
            ghostGlow[i] = glow[i];
            HudSprite_Scale(&ghost[i], s, s);
            HudSprite_SetColor(&ghost[i], 0x80, 0x80, 0x80, (u8)(blink->value * 0x800000p-16f));
            HudSprite_Scale(&ghostGlow[i], s, s);
            HudSprite_SetColor(&ghostGlow[i], 0x80, 0x80, 0x80, (u8)(blink->value * 0x800000p-16f));
        } else {
            HudSprite_Show(&ghost[i], 0);
            HudSprite_Show(&ghostGlow[i], 0);
        }
        HudSprite_Move(&icon[i], x, 0);
        HudSprite_Move(&glow[i], x, 0);
        HudSprite_Move(&ghost[i], x, 0);
        HudSprite_Move(&ghostGlow[i], x, 0);
        if (i < count - 1) {
            x += icon[i].pos[1] - icon[i].pos[0];
        }
        HudSprite_SetColor(&icon[i], 0x80, 0x80, 0x80, (u8)(ramp->value * 0x800000p-16f));
    }
    for (i = 0; i < count; i++) {
        if (((gHudPrompt->side) ^ Port_HudSwap()) != 0) {
            HudSprite_Move(&icon[i], -(node->x * 2) - x + 512, 0);
            HudSprite_Move(&glow[i], -(node->x * 2) - x + 512, 0);
            HudSprite_Move(&ghost[i], -(node->x * 2) - x + 512, 0);
            HudSprite_Move(&ghostGlow[i], -(node->x * 2) - x + 512, 0);
        }
    }
    if (icons[0].mode != 3) {
        if (((gHudPrompt->side) ^ Port_HudSwap()) != 0) {
            (&gHudPrompt->namePos[gHudPrompt->side])->x = icon[0].pos[1];
        } else {
            (&gHudPrompt->namePos[gHudPrompt->side])->x = icon[0].pos[0];
        }
        (&gHudPrompt->namePos[gHudPrompt->side])->y = icon[0].pos[2] - 32;
        *&(&gHudPrompt->namePos[gHudPrompt->side])->x += node->x;
        *&(&gHudPrompt->namePos[gHudPrompt->side])->y += node->y;
    }
}


void HudPrompt_DrawCommand(void) {
    s32 i;


    {
        const s32 side = gHudPrompt->side;
        const HudPromptIcon * __ptr32 __uptr icon = &gHudPrompt->row.icon[side][0];
        const HudESprite * __ptr32 __uptr sprite = &gHudPrompt->spr[6];
        extern s32 Battle_IsSplitScreen(void);
        extern int Port_EsenciaTechniqueBoost(int, int, int, int);

        if (!Battle_IsSplitScreen() && gHudPrompt->row.count[side] == 1 &&
            (u32)icon->icon < 4 && (icon->mode == 1 || icon->mode == 2) &&
            ({ __auto_type __r2l14 = (gHudPrompt->cmd.state[side] == 6); __auto_type __r2l15 = ((sprite->flags&1) ? 0 : sprite->a*2); __auto_type __r2l16 = (icon->icon); __auto_type __r2l17 = (((side) ^ Port_HudSwap())); Port_EsenciaTechniqueBoost(__r2l17, __r2l16, __r2l15, __r2l14); }))
            return;
    }


    for (i = 0; i < 4; i++) {
        HudESprite * __ptr32 __uptr spr = &gHudPrompt->spr[6 + i];

        HudPrompt_ClearIconMark(spr->tex);
        HudSprite_DrawAt(spr, gHudPrompt->iconRes, 0, 0x2A80, 0x2C90);
        HudSprite_Draw(&gHudPrompt->spr[10 + i], gHudPrompt->res, 0);
        spr = &gHudPrompt->spr[14 + i];
        HudPrompt_ClearIconMark(spr->tex);
        HudSprite_DrawAt(spr, gHudPrompt->iconRes, 0, 0x2A80, 0x2C90);
        HudSprite_Draw(&gHudPrompt->spr[18 + i], gHudPrompt->res, 0);
    }
}
# 908 "/tmp/bt3/port/build/gen/src/src/battle/hud_e_b.c"
extern void Port_GsMarker(s32 effect);


void HudPrompt_SelectSide(s32 side) {
    HudENode * __ptr32 __uptr node;

    gHudPrompt->side = side;

    Port_GsMarker(((side) ^ Port_HudSwap()) ? 0x11 : 0x10);

    node = &gHudPrompt->node[24];
    node->mirror = ((side) ^ Port_HudSwap()) != 0;
}


void HudPrompt_ShowCue(void) {
    if ((u32)gHudPrompt->cueState >= 3) {
        gHudPrompt->cueState = 0;
    }
}


void HudPrompt_HideCue(void) {
    Ramp * __ptr32 __uptr ramp = &gHudPrompt->cueRamp;

    if ((u32)gHudPrompt->cueState < 3) {
        Ramp_Start(ramp, 0x8f5c28p-25f, 0x800000p-23f, 0x0p0f);
        gHudPrompt->cueState = 3;
    }
}


void HudPrompt_SetCueDim(s32 canAct) {
    gHudPrompt->cueDim = canAct == 0;
}





void HudPrompt_SetButton(s32 side, s32 button, s32 group) {
    HudESprite * __ptr32 __uptr icon = &gHudPrompt->spr[1];

    gHudPrompt->btnGroup[side] = group;
    if ((u32)(gHudPrompt->btnState[side] - 1) < 38 && gHudPrompt->btn.kind[side] == button) {
        return;
    }
    if (gHudPrompt->cmd.state[side] >= 0) {
        return;
    }
    gHudPrompt->btn.kind[side] = button;
    switch (button) {
        case 2:
            gHudPrompt->btnState[side] = 1;
            gHudPrompt->btn.value[side] = 2;
            gHudPrompt->btn.flip[side] = 0;
            break;
        case 3:
            gHudPrompt->btnState[side] = 1;
            gHudPrompt->btn.value[side] = 3;
            gHudPrompt->btn.flip[side] = 0;
            break;
        case 1:
            gHudPrompt->btnState[side] = 1;
            gHudPrompt->btn.value[side] = 1;
            gHudPrompt->btn.flip[side] = 0;
            break;
        case 0:
            gHudPrompt->btnState[side] = 1;
            gHudPrompt->btn.value[side] = 0;
            gHudPrompt->btn.flip[side] = 0;
            break;
        case 6:
            gHudPrompt->btnState[side] = 4;
            gHudPrompt->btn.value[side] = 2;
            gHudPrompt->btn.flip[side] = 0;
            break;
        case 7:
            gHudPrompt->btnState[side] = 4;
            gHudPrompt->btn.value[side] = 3;
            gHudPrompt->btn.flip[side] = 0;
            break;
        case 5:
            gHudPrompt->btnState[side] = 4;
            gHudPrompt->btn.value[side] = 1;
            gHudPrompt->btn.flip[side] = 0;
            break;
        case 4:
            gHudPrompt->btnState[side] = 4;
            gHudPrompt->btn.value[side] = 0;
            gHudPrompt->btn.flip[side] = 0;
            break;
        case 10:
            gHudPrompt->btnState[side] = 7;
            gHudPrompt->btn.value[side] = 2;
            gHudPrompt->btn.flip[side] = 0;
            break;
        case 11:
            gHudPrompt->btnState[side] = 7;
            gHudPrompt->btn.value[side] = 3;
            gHudPrompt->btn.flip[side] = 0;
            break;
        case 9:
            gHudPrompt->btnState[side] = 7;
            gHudPrompt->btn.value[side] = 1;
            gHudPrompt->btn.flip[side] = 0;
            break;
        case 8:
            gHudPrompt->btnState[side] = 7;
            gHudPrompt->btn.value[side] = 0;
            gHudPrompt->btn.flip[side] = 0;
            break;
        case 12:
            if (group != 1) {
                HudSprite_InitTex(icon, gHudPrompt->res, 1, 0);
                gHudPrompt->btn.value[side] = 1;
                HudSprite_Center(icon);
                gHudPrompt->btnState[side] = 10;
            }
            gHudPrompt->btn.flip[side] = 0;
            break;
    }
}





void Port_HudPromptSetCommand(s32 side, s32 actor, s32 count, s32 *icons, s32 *modes, s32 nameIdx) {
    u16 name[160] = { 0 };



    s32 i;

    if (count <= 0) {
        return;
    }
    if (gHudPrompt->btnState[side] > 0) {
        return;
    }

    if (nameIdx >= 0) {
        HudPromptObj * __ptr32 __uptr obj = BtlCtrl_GetObj(actor);
        BtlText_CopyName(name, 160,
                         obj ? obj->skillScript : 0, nameIdx);
        if (!name[0]) nameIdx = -1;
    }

    if (gHudPrompt->cmd.on[side] == 1) {
        s32 same = 1;

        if (nameIdx >= 0 && memcmp(sHudPromptName[side], name, sizeof(name)) != 0) {
            same = 0;
        }


        for (i = 0; i < count; i++) {
            if (icons[i] != gHudPrompt->row.icon[side][i].icon) {
                same = 0;
            }
            if (modes[i] != gHudPrompt->row.icon[side][i].mode) {
                same = 0;
            }
        }
        if (nameIdx != gHudPrompt->nameIdx[side]) {
            same = 0;
        }
        if (same) {
            return;
        }
    }
    if (nameIdx < 0) {
        Ramp * __ptr32 __uptr name = &gHudPrompt->nameFade[side];

        if (0x0p0f < name->value) {
            Ramp_Start(name, 0x999999p-25f, 0x800000p-23f, 0x0p0f);
        } else {
            gHudPrompt->nameIdx[side] = nameIdx;
        }
    } else {

        memcpy(sHudPromptName[side], name, sizeof(name));

        gHudPrompt->nameIdx[side] = nameIdx;
    }
    if (gHudPrompt->cmd.on[side] != 1) {
        gHudPrompt->cmd.state[side] = 0;
    }
    gHudPrompt->cmd.on[side] = 1;
    gHudPrompt->row.count[side] = count;
    for (i = 0; i < 4; i++) {
        if (i < count) {
            gHudPrompt->row.icon[side][i].icon = icons[i];
            gHudPrompt->row.icon[side][i].frame = 0;
            gHudPrompt->row.icon[side][i].timer = 0;
            gHudPrompt->row.icon[side][i].mode = modes[i];
            gHudPrompt->row.icon[side][i].restart = 0;
            if ((u32)icons[i] < 16 && modes[i] == 2) {
                gHudPrompt->row.icon[side][i].restart = 1;
            }
        } else {
            memset(&gHudPrompt->row.icon[side][i], 0, sizeof(HudPromptIcon));
        }
    }
}



void HudPrompt_ClearCommand(s32 side) {
    Ramp * __ptr32 __uptr name = &gHudPrompt->nameFade[side];

    if (gHudPrompt->cmd.on[side]) {
        gHudPrompt->cmd.on[side] = 0;
        if ((Battle_GetWork()->flags & 0x100)) {
            gHudPrompt->cmd.state[side] = 9;
            Ramp_Stop(name);
        } else {
            gHudPrompt->cmd.state[side] = 3;
            if (0x0p0f < name->value) {
                Ramp_Start(name, 0x999999p-25f, 0x800000p-23f, 0x0p0f);
                return;
            }
        }
        gHudPrompt->nameIdx[side] = -1;
    }
}


void HudPrompt_AcceptCommand(s32 side) {
    s32 on = gHudPrompt->cmd.on[side];
    Ramp * __ptr32 __uptr name = &gHudPrompt->nameFade[side];

    if (on) {
        gHudPrompt->cmd.on[side] = 0;
        gHudPrompt->cmd.state[side] = 5;
        if (0x0p0f < name->value) {
            Ramp_Start(name, 0x999999p-25f, 0x800000p-23f, 0x0p0f);
            return;
        }
        gHudPrompt->nameIdx[side] = -1;
    }
}


void HudPrompt_SlideOut(f32 seconds) {
    Ramp_Start(&gHudPrompt->slide, seconds, 0x0p0f, 0x800000p-23f);
}


void HudPrompt_SlideIn(f32 seconds) {
    Ramp_Start(&gHudPrompt->slide, seconds, 0x800000p-23f, 0x0p0f);
}


void HudPrompt_ClearButton(s32 side) {
    if ((u32)(gHudPrompt->btnState[side] - 1) < 38) {
        gHudPrompt->btnState[side] = 40;
    }
}




void HudPrompt_DrawNames(void) {
    s32 i;

    for (i = 0; i < 2; i++) {
        Ramp * __ptr32 __uptr fade = &gHudPrompt->nameFade[i];
        f32 alpha = fade->value;
        HudPromptPos * __ptr32 __uptr pos = &gHudPrompt->namePos[i];
        s32 idx = gHudPrompt->nameIdx[i];

        if (alpha <= 0x0p0f) {
            gHudPrompt->nameIdx[i] = -1;
            idx = -1;
        }
        if (idx >= 0) {

            Port_GsMarker(((i) ^ Port_HudSwap()) ? 0x11 : 0x10);


            if (sHudPromptName[i][0]) {
                ({ __auto_type __r2l18 = (alpha); __auto_type __r2l19 = (((i) ^ Port_HudSwap())); __auto_type __r2l20 = (sHudPromptName[i]); __auto_type __r2l21 = (pos->y); __auto_type __r2l22 = (pos->x); BtlText_DrawName(__r2l22, __r2l21, __r2l20, __r2l19, __r2l18); });
            }




        }
    }
}
# 1210 "/tmp/bt3/port/build/gen/src/src/battle/hud_e_b.c"
void HudPrompt_Init(HudENode * __ptr32 __uptr *out, HudERes *res) {
    HudESprite * __ptr32 __uptr spr;
    HudENode * __ptr32 __uptr node;
    s32 i;
    s32 y;
    s32 rowCount;

    gHudPrompt = Heap_Alloc(sizeof(HudPrompt), 0x20, 0, 2);
    memset(gHudPrompt, 0, sizeof(HudPrompt));
    gHudPrompt->spr = Heap_Alloc(22 * sizeof(HudESprite), 0x20, 0, 2);
    memset(gHudPrompt->spr, 0, 22 * sizeof(HudESprite));
    gHudPrompt->node = Heap_Alloc(27 * sizeof(HudENode), 0x20, 0, 2);
    memset(gHudPrompt->node, 0, 27 * sizeof(HudENode));
    for (i = 0; i < 2; i++) {
        gHudPrompt->btnState[i] = -1;
        gHudPrompt->cmd.state[i] = -1;
    }
    y = 384;
    rowCount = 8;
    gHudPrompt->cueState = -1;
    gHudPrompt->res = res;
    gHudPrompt->iconRes = FontIcon_GetRes();
    gHudPrompt->iconDefs = FontIcon_GetDefs();

    spr = &gHudPrompt->spr[0];
    HudSprite_InitTex(spr, res, 0, 0);
    HudSprite_Center(spr);
    HudSprite_Show(spr, 0);

    spr = &gHudPrompt->spr[4];
    HudSprite_InitTex(spr, res, 8, 0);
    HudSprite_Center(spr);
    HudSprite_Show(spr, 0);

    spr = &gHudPrompt->spr[1];
    HudSprite_InitTex(spr, res, 1, 0);
    HudSprite_Center(spr);
    HudSprite_Show(spr, 0);

    spr = &gHudPrompt->spr[5];
    HudSprite_InitTex(spr, res, 1, 0);
    HudSprite_Center(spr);
    HudSprite_Show(spr, 0);

    spr = &gHudPrompt->spr[2];
    HudSprite_InitTex(spr, res, 1, 0);
    HudSprite_Center(spr);
    HudSprite_Show(spr, 0);

    spr = &gHudPrompt->spr[3];
    HudSprite_InitTex(spr, res, 7, 0);
    HudSprite_Center(spr);
    HudSprite_Show(spr, 0);

    spr = &gHudPrompt->spr[6]; HudSprite_SetColor(spr, 0xFF, 0xFF, 0xFF, 0x80); HudSprite_SetRect(spr, 0, 32, 0, 32); HudSprite_Show(spr, 0);
    spr = &gHudPrompt->spr[7]; HudSprite_SetColor(spr, 0xFF, 0xFF, 0xFF, 0x80); HudSprite_SetRect(spr, 0, 32, 0, 32); HudSprite_Show(spr, 0);
    spr = &gHudPrompt->spr[8]; HudSprite_SetColor(spr, 0xFF, 0xFF, 0xFF, 0x80); HudSprite_SetRect(spr, 0, 32, 0, 32); HudSprite_Show(spr, 0);
    spr = &gHudPrompt->spr[9]; HudSprite_SetColor(spr, 0xFF, 0xFF, 0xFF, 0x80); HudSprite_SetRect(spr, 0, 32, 0, 32); HudSprite_Show(spr, 0);
    spr = &gHudPrompt->spr[10]; HudSprite_SetColor(spr, 0xFF, 0xFF, 0xFF, 0x80); HudSprite_SetRect(spr, 0, 32, 0, 32); HudSprite_Show(spr, 0);
    spr = &gHudPrompt->spr[11]; HudSprite_SetColor(spr, 0xFF, 0xFF, 0xFF, 0x80); HudSprite_SetRect(spr, 0, 32, 0, 32); HudSprite_Show(spr, 0);
    spr = &gHudPrompt->spr[12]; HudSprite_SetColor(spr, 0xFF, 0xFF, 0xFF, 0x80); HudSprite_SetRect(spr, 0, 32, 0, 32); HudSprite_Show(spr, 0);
    spr = &gHudPrompt->spr[13]; HudSprite_SetColor(spr, 0xFF, 0xFF, 0xFF, 0x80); HudSprite_SetRect(spr, 0, 32, 0, 32); HudSprite_Show(spr, 0);

    node = &gHudPrompt->node[24];
    node->x = 64;
    node->y = y;
    node->sprCount = 4;
    node->sprList = Heap_Alloc(4 * sizeof(HudESprite * __ptr32 __uptr ), 0x20, 0, 2);
    memset(node->sprList, 0, node->sprCount * sizeof(HudESprite * __ptr32 __uptr ));
    node->sprList[0] = &gHudPrompt->spr[0];
    node->sprList[1] = &gHudPrompt->spr[1];
    node->sprList[2] = &gHudPrompt->spr[2];
    node->sprList[3] = &gHudPrompt->spr[3];
    node->update = HudPrompt_UpdateButton;
    node->draw = HudPrompt_DrawButton;

    node = &gHudPrompt->node[25];
    node->x = 256;
    node->y = y;
    node->sprCount = 2;
    node->sprList = Heap_Alloc(2 * sizeof(HudESprite * __ptr32 __uptr ), 0x20, 0, 2);
    memset(node->sprList, 0, node->sprCount * sizeof(HudESprite * __ptr32 __uptr ));
    node->sprList[0] = &gHudPrompt->spr[4];
    node->sprList[1] = &gHudPrompt->spr[5];
    node->update = HudPrompt_UpdateCue;
    node->draw = HudPrompt_DrawCue;

    node = &gHudPrompt->node[26];
    node->x = 60;
    node->y = 400;
    node->sprCount = rowCount;
    node->sprList = Heap_Alloc(8 * sizeof(HudESprite * __ptr32 __uptr ), 0x20, 0, 2);
    memset(node->sprList, 0, node->sprCount * sizeof(HudESprite * __ptr32 __uptr ));
    node->sprList[0] = &gHudPrompt->spr[6];
    node->sprList[1] = &gHudPrompt->spr[7];
    node->sprList[2] = &gHudPrompt->spr[8];
    node->sprList[3] = &gHudPrompt->spr[9];
    node->sprList[4] = &gHudPrompt->spr[10];
    node->sprList[5] = &gHudPrompt->spr[11];
    node->sprList[6] = &gHudPrompt->spr[12];
    node->sprList[7] = &gHudPrompt->spr[13];
    node->update = HudPrompt_UpdateCommand;
    node->draw = HudPrompt_DrawCommand;

    node = &gHudPrompt->node[23];
    node->x = 0;
    node->y = 0;
    node->childCount = 3;
    node->childList = Heap_Alloc(3 * sizeof(HudENode * __ptr32 __uptr ), 0x20, 0, 2);
    memset(node->childList, 0, node->childCount * sizeof(HudENode * __ptr32 __uptr ));
    node->childList[0] = &gHudPrompt->node[24];
    node->childList[1] = &gHudPrompt->node[25];
    node->childList[2] = &gHudPrompt->node[26];
    node->draw = 0;
    node->update = HudPrompt_UpdateRoot;

    *out = &gHudPrompt->node[23];
}


void HudPrompt_Term(void) {
    s32 i;

    if (gHudPrompt->spr != 0) {
        Heap_Free(gHudPrompt->spr);
    }
    for (i = 0; i < 27; i++) {
        if (gHudPrompt->node[i].sprList != 0) {
            Heap_Free(gHudPrompt->node[i].sprList);
        }
        if (gHudPrompt->node[i].childList != 0) {
            Heap_Free(gHudPrompt->node[i].childList);
        }
    }
    if (gHudPrompt->node != 0) {
        Heap_Free(gHudPrompt->node);
    }
    if (gHudPrompt != 0) {
        Heap_Free(gHudPrompt);
    }
}


void HudPrompt_Reset(void) {
    s32 i;

    for (i = 0; i < 2; i++) {
        gHudPrompt->btnState[i] = -1;
        Ramp_Stop(&gHudPrompt->btnPulse[i]);
        Ramp_Stop(&gHudPrompt->btnRamp[i]);
        Ramp_Stop(&gHudPrompt->cmdRamp[i]);
        Ramp_Stop(&gHudPrompt->btnBlink[i]);
        Ramp_Stop(&gHudPrompt->cmdBlink[i]);
        gHudPrompt->btn.value[i] = 0;
        gHudPrompt->btn.flip[i] = 0;
        gHudPrompt->btn.kind[i] = 0;
        gHudPrompt->cmd.state[i] = -1;
        gHudPrompt->row.count[i] = 0;
        gHudPrompt->cmd.on[i] = 0;
        gHudPrompt->nameIdx[i] = -1;
        (&gHudPrompt->namePos[i])->x = -1;
        (&gHudPrompt->namePos[i])->y = -1;
        gHudPrompt->cueState = -1;
        Ramp_Stop(&gHudPrompt->cuePulse);
        Ramp_Stop(&gHudPrompt->cueRamp);
        memset(&gHudPrompt->btn.icon[i], 0, sizeof(HudPromptIcon));
        memset(gHudPrompt->row.icon[i], 0, 4 * sizeof(HudPromptIcon));
    }
    Ramp_Stop(&gHudPrompt->slide);
}
