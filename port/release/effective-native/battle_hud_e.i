# 1 "/tmp/bt3/src/battle/hud_e.c"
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
# 1 "/tmp/bt3/src/battle/hud_e.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/tmp/bt3/src/battle/hud_e.c" 2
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
# 3 "/tmp/bt3/src/battle/hud_e.c" 2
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
# 4 "/tmp/bt3/src/battle/hud_e.c" 2
# 1 "include/battle/battle_setup.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/battle_setup.h" 2
# 73 "include/battle/battle_setup.h"
typedef struct BtlReplayData {
                  u64 unk0[0x1A5F0 / 8];
} BtlReplayData;


typedef struct BtlReplayRec {
                  BtlReplayData data;
                  s32 flags;
} BtlReplayRec;

typedef struct BtlReplay {
                  BattleSetup setup;
                  BtlReplayData data;
                  s32 flags;
                  s32 active;
                  s32 loaded;
                  s32 unk1ABA4;
} BtlReplay;

extern BtlReplay gBattleReplay;
extern s16 gBattleTimeLimitTbl[8];

void BattleResult_CountFrame(void);
void BattleResult_Stub1291B8(void);
void BattleResult_Finish(void);
s32 BattleResult_GetFlags(void);
s32 BattleResult_GetReason(void);
u64 BattleResult_GetEventSummary(void);
BattleResult *BattleResult_GetPtr(void);
s32 BtlClock_ToSeconds(BtlClock *clock);

void BtlEvent_RaiseTimeEvents(void);
void BtlEvent_UpdateRequests(void);
void BtlEventSet_Rotate(BattleEventSet *set);
void BtlEvent_SetBit(u64 *bits, s32 n);
s32 BtlEventSet_IsNew(BattleEventSet *set, s32 n);
s32 BtlEventSet_WasRaised(BattleEventSet *set, s32 n);
void BtlEvent_ClearAll(void);
void BtlEvent_Reset(void);
void BtlEvent_Raise(s32 side, s32 ev);
s32 BtlEvent_IsNew(s32 side, s32 ev);
s32 BtlEvent_WasRaised(s32 side, s32 ev);
void BtlEvent_Update(void);
void BtlEvent_BeginInterrupt(void);
void BtlEvent_EndInterrupt(void);
void BtlEvent_SetWaitOff(s32 off);
s32 BtlEvent_IsWaitOff(void);

void BtlMember_ClampBonus(BattleMember *m, s32 wide);
void BtlMember_ApplyItems(BattleMember *m);
void BtlMember_Init(BattleMember *m, s32 chara, s32 costume, s32 variant, s32 cpuLevel, f32 health, BattleItemSet *items);

void BattleSetup_FixForMode(void);
void BattleSetup_InitCharaBits(BattleCharaBits *dst, BattleCharaBits *src);
void BattleSetup_DefaultOptions(void);
void BattleSetup_Clear(void);
void BattleReplay_ClearDataFlag(void);
void BattleSetup_SetScript(s32 script);
void BattleSetup_SetOptions(s32 optA0, s32 optA1, s32 optB0, s32 optB1);
void BattleSetup_SetOption14(s32 val);
void BattleSetup_SetRule(s32 screenMode, s32 mode, s32 bgm, s32 timeLimit, s32 announcer, s32 stage, s32 unk10);
void BattleSetup_SetSide(s32 sideNo, s32 control, s32 pad, s32 memberCount, s32 unk1FC, s32 unk200, s32 lead,
                         BattleCharaBits *bits);
void BattleSetup_SetMemberByItemIds(s32 sideNo, s32 idx, s32 chara, s32 costume, s32 variant, s32 cpuLevel,
                                    f32 health, u32 *itemIds);
void BattleSetup_SetMember(s32 sideNo, s32 idx, s32 chara, s32 costume, s32 variant, s32 cpuLevel, f32 health,
                           BattleItemSet *items);
void BattleSetup_SetPoolMember(s32 count, s32 idx, s32 chara, s32 costume, s32 variant, s32 cpuLevel, f32 health,
                               BattleItemSet *items);
void BattleSetup_Finish(void);
void BattleSetup_FinishEx(s32 wide);

BtlReplay *BattleReplay_GetBuffer(s32 *size);
s32 BattleReplay_Load(BtlReplay *buf, s32 size);
s32 BattleReplay_IsActive(void);
s32 BattleReplay_IsLoaded(void);
BtlReplayRec *BattleReplay_GetData(void);
s32 BattleReplay_TestDataFlag(void);
void BattleReplay_SetActive(s32 active);

s32 Battle_GetHumanSide(void);
s32 Battle_GetOption14(void);
s32 Battle_GetScript(void);
s32 Battle_GetTimeLimit(void);
s32 Battle_IsTimeLimitOff(void);
s32 Battle_GetAnnouncer(void);
s32 Battle_GetBgm(void);
s32 Battle_GetStartStage(void);
s32 Battle_GetStage(void);
void Battle_SetBgm(s32 bgm);
void Battle_SetStartStage(s32 stage);
void Battle_SetStage(s32 stage);
s32 Battle_IsStageChanged(void);
void Battle_ResetStage(void);
s32 Battle_GetRuleUnk10(void);

s32 BattleSide_GetOptionA(s32 side);
s32 BattleSide_GetOptionB(s32 side);
s32 BattleSide_GetPad(s32 side);
s32 BattleSide_GetControl(s32 side);
s32 BattleSide_IsCpu(s32 side);
s32 BattleSide_GetUnk200(s32 side);
s32 BattleSide_GetUnk1FC(s32 side);
s32 BattleSide_GetStartChara(s32 side);
s32 BattleSide_GetStartCostume(s32 side);
s32 BattleSide_GetStartVariant(s32 side);
s32 BattleSide_GetChara(s32 side);
void BattleSide_SetChara(s32 side, s32 chara);
s32 BattleSide_IsCharaChanged(s32 side);
void BattleSide_ResetChara(s32 side);
s32 BattleSide_GetMemberChara(s32 side, s32 idx);
s32 BattleSide_GetMemberCostume(s32 side, s32 idx);
s32 BattleSide_GetMemberVariant(s32 side, s32 idx);
s32 BattleSide_GetMemberCount(s32 side);
s32 BattleSide_GetObjId(s32 side);
s32 BattleSide_GetModelSlot(s32 side);
void BattleSide_SetObjId(s32 side, s32 objId);
void BattleSide_SetModelSlot(s32 side, s32 slot);
void BattleSide_SetForm(s32 side, s32 chara, s32 costume, s32 variant);
s32 BattleSide_IsFormChanged(s32 side);
BattleMember *BattleSide_GetMember(s32 side, s32 idx);
void BattleSide_SetMemberItems(s32 side, s32 idx, BattleItemSet *items);
s32 BattleSide_IsCharaUsable(s32 side, s32 chara);
# 5 "/tmp/bt3/src/battle/hud_e.c" 2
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
# 6 "/tmp/bt3/src/battle/hud_e.c" 2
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
# 7 "/tmp/bt3/src/battle/hud_e.c" 2
# 1 "include/sys/rand.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/rand.h" 2








void Rand_Seed(u32 seed);
void Rand_SeedByArray(u32 *key, s32 keyLen);
u32 Rand_Next(void);
void Rand_Init(void);
u32 Rand_Range(u32 n);
# 8 "/tmp/bt3/src/battle/hud_e.c" 2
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
# 81 "include/sys/save.h"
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
# 9 "/tmp/bt3/src/battle/hud_e.c" 2
# 1 "include/sys/adx.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/adx.h" 2
# 1 "include/sys/file.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/file.h" 2
# 1 "include/sys/list.h" 1



# 1 "include/types.h" 1
# 5 "include/sys/list.h" 2


typedef struct ListNode {
               struct ListNode * __ptr32 __uptr prev;
               struct ListNode * __ptr32 __uptr next;
} ListNode;





typedef struct List {
               ListNode * __ptr32 __uptr head;
               ListNode * __ptr32 __uptr tail;
               union { s32 count; ListNode * __ptr32 __uptr countAlias; };
} List;


typedef struct SListNode {
               struct SListNode * __ptr32 __uptr next;
} SListNode;


typedef struct SList {
               SListNode * __ptr32 __uptr head;
               SListNode * __ptr32 __uptr tail;
               union { s32 count; SListNode * __ptr32 __uptr countAlias; };
} SList;

void List_Copy(List *dst, List *src);
void SList_Copy(SList *dst, SList *src);

void List_Init(List *list);
ListNode *List_GetHead(List *list);
ListNode *List_GetTail(List *list);
s32 List_GetCount(List *list);
void List_PushFront(List *list, ListNode *node);
void List_PushBack(List *list, ListNode *node);
void List_PrependList(List *list, List *other);
void List_AppendList(List *list, List *other);
s32 List_InsertBefore(List *list, ListNode *pos, ListNode *node);
s32 List_InsertAfter(List *list, ListNode *pos, ListNode *node);
ListNode *List_Remove(List *list, ListNode *node);
ListNode *List_PopFront(List *list);
ListNode *List_PopBack(List *list);
ListNode *List_GetPrev(ListNode *node);
ListNode *List_GetNext(ListNode *node);
s32 List_Contains(List *list, ListNode *node);

void SList_Init(SList *list);
SListNode *SList_GetHead(SList *list);
SListNode *SList_GetTail(SList *list);
s32 SList_GetCount(SList *list);
void SList_PushFront(SList *list, SListNode *node);
void SList_PushBack(SList *list, SListNode *node);
void SList_PrependList(SList *list, SList *other);
void SList_AppendList(SList *list, SList *other);
SListNode *SList_PopFront(SList *list);
SListNode *SList_GetNext(SListNode *node);
s32 SList_Contains(SList *list, SListNode *node);
# 6 "include/sys/file.h" 2
# 23 "include/sys/file.h"
typedef void * __ptr32 __uptr ADXF;
typedef void * __ptr32 __uptr ADXT_HN;


typedef struct AfsPartition {
               char * __ptr32 __uptr name;
               s32 infoSize;
               void * __ptr32 __uptr info;
} AfsPartition;


typedef struct AdxPlayer {
               char * __ptr32 __uptr label;
               s32 workSize;
               s32 reloadSct;
               void * __ptr32 __uptr work;
               ADXT_HN adxt;
} AdxPlayer;


typedef struct AdxDvdFsParam {
               char * __ptr32 __uptr rootDir;
               s32 unk4[4];
} AdxDvdFsParam;


typedef struct AdxFcacheParam {
               char * __ptr32 __uptr dirFile;
               s32 maxFiles;
               void * __ptr32 __uptr buf;
               s32 bufSize;
} AdxFcacheParam;





typedef struct FileReq {
               ListNode node;
               s32 flags;
               s32 id;
               s32 sectors;
               void * __ptr32 __uptr buf;
} FileReq;

enum {
    FILE_QUEUE_IDLE,
    FILE_QUEUE_OPEN,
    FILE_QUEUE_READ,
    FILE_QUEUE_WAIT,
    FILE_QUEUE_NEXT
};


typedef struct FileReqQueue {
               s32 state;
               ADXF adxf;
               List free;
               List pending;
               FileReq entries[32];
} FileReqQueue;

s32 Vsync_Handler(s32 cause);
void Vsync_InstallHandler(void);
void Vsync_Wait(u32 count);

void File_Init(void);
void File_InitAdx(void);
void File_LoadPartition1(void);
s32 File_LoadPartitionNw(s32 pt);
s32 File_IsPartitionLoaded(s32 pt);
s32 File_WaitPartition(s32 pt);
void File_WaitPartitionTimeout(s32 pt);

s32 Disc_Identify(void);
s32 Disc_GetDriveState(void);

void File_InitRequests(void);
s32 File_IsBusy(void);
s32 File_GetPendingCount(void);
void File_CancelRequests(void);

void Port_FileKeepRequestBuffer(void *buffer);

void *File_Request(s32 id, void *buf);
s32 File_UpdateRequests(void);
FileReqQueue *File_GetRequestQueue(void);

void *File_LoadSyncEx(s32 id, char *name, void *buf, s32 unused);
void *File_LoadSyncByName(char *name, void *buf, s32 unused);
void *File_LoadSync(s32 id, void *buf, s32 unused);
s32 File_GetSize(s32 id);
ADXF File_OpenById(s32 id);
void File_StartAdxById(ADXT_HN adxt, s32 id);
# 6 "include/sys/adx.h" 2


enum {
    ADX_CH_BGM,
    ADX_CH_MAP,
    ADX_CH_SE0,
    ADX_CH_SE1,
    ADX_CH_VOICE0,
    ADX_CH_VOICE1
};
# 39 "include/sys/adx.h"
typedef struct AdxSaveView {
                 u8 unk0[0x1608];
                 s32 flags;
                 u8 unk160C[0x16A4 - 0x160C];
                 s32 volume[3];
} AdxSaveView;

s32 Adx_CalcOutVol(s32 ch, s32 vol);
s32 Adx_ConvPan(s32 pan);
s32 Adx_CalcVolume(s32 ch, s32 vol);
s32 Adx_Stub265720(void);
void Adx_StopAll(void);
void Adx_PauseSeVoice(void);
void Adx_ResumeSeVoice(void);
void Adx_Play(s32 ch, s32 id, s32 vol, s32 pan);
void Adx_Stop(s32 ch);
void Adx_PlayPaused(s32 ch, s32 id, s32 vol, s32 pan);
void Adx_PlayFilePaused(s32 ch, char *fname, s32 vol, s32 pan);
void Adx_Resume(s32 ch);
void Adx_SetVolume(s32 ch, s32 vol);
s32 Adx_GetStat(s32 ch);
s32 Adx_IsStopped(s32 ch);
void Adx_SetPan(s32 ch, s32 pan0, s32 pan1);
void Adx_FadeOutStep(s32 ch);
void Adx_SetMono(s32 mono);

void Bgm_PlayEx(s32 id, s32 vol, s32 pan);
void Bgm_Play(s32 id);
void Bgm_Stop(void);
void Bgm_SetVolume(s32 vol);
s32 Bgm_GetStat(void);
s32 Bgm_IsStopped(void);
void Bgm_FadeOutStep(void);

void MapBgm_PlayEx(s32 id, s32 vol, s32 pan);
void MapBgm_Play(s32 id);
void MapBgm_Stop(void);
void MapBgm_SetVolume(s32 vol);
s32 MapBgm_GetStat(void);
s32 MapBgm_IsStopped(void);
void MapBgm_FadeOutStep(void);

void Voice_PlayCharaEx(s32 voice, s32 chara, s32 line, s32 vol, s32 pan);
void Voice_PlayChara(s32 voice, s32 chara, s32 line);
void Voice_Play(s32 voice, s32 id, s32 vol, s32 pan);
void Voice_PlayDefault(s32 voice, s32 id);
void Voice_PlayPaused(s32 voice, s32 id, s32 vol, s32 pan);
void Voice_PlayPausedDefault(s32 voice, s32 id);
void Voice_Resume(s32 voice);
void Voice_Stop(s32 voice);
s32 Voice_GetStat(s32 voice);
s32 Voice_IsStopped(s32 voice);
void Voice_FadeOutStep(s32 voice);

void StreamSe_Play(s32 se, s32 id, s32 vol, s32 pan);
void StreamSe_PlayDefault(s32 se, s32 id);
void StreamSe_PlayPaused(s32 se, s32 id, s32 vol, s32 pan);
void StreamSe_PlayPausedDefault(s32 se, s32 id);
void StreamSe_Resume(s32 se);
void StreamSe_Stop(s32 se);
s32 StreamSe_GetStat(s32 se);
s32 StreamSe_IsStopped(s32 se);
void StreamSe_FadeOutStep(s32 se);
# 10 "/tmp/bt3/src/battle/hud_e.c" 2
# 27 "/tmp/bt3/src/battle/hud_e.c"
HudENotice * __ptr32 __uptr gHudNotice = 0;


extern void HudSprite_Show(HudESprite *spr, s32 show);
extern void HudSprite_SetColor(HudESprite *spr, s32 r, s32 g, s32 b, s32 a);
extern void HudSprite_InitPlain(HudESprite *spr, s32 r, s32 g, s32 b, s32 a);
extern void HudSprite_Move(HudESprite *spr, s32 dx, s32 dy);
extern void HudSprite_Scale(HudESprite *spr, f32 sx, f32 sy);
extern void HudSprite_Center(HudESprite *spr);
extern void HudSprite_InitTex(HudESprite *spr, HudERes *res, s32 tex, s32 sub);
extern void HudGfx_ClearAlpha(void);
extern void HudSprite_Draw(HudESprite *spr, HudERes *res, s32 additive);
extern void HudNode_SetPos(HudENode *node, s32 x, s32 y);
extern void HudNotice_DrawNode();
extern void HudNotice_DrawSpin();
extern void HudNotice_DrawReady();
extern void HudNotice_UpdateReady();
extern void HudNotice_DrawFight();
extern void HudNotice_UpdateFight();
extern void HudNotice_DrawKo();
extern void HudNotice_UpdateKo();
extern void HudNotice_DrawBandA();
extern void HudNotice_UpdateBandA();
extern void HudNotice_DrawBandB();
extern void HudNotice_UpdateBandB();
extern void HudNotice_UpdateSpinA();
extern void HudNotice_UpdateSpinB();
extern void HudNotice_DrawTrail();
extern void HudNotice_UpdateTrail();
extern void *memset(void *dst, s32 c, u32 n);
extern f32 Port_powf(f32 x, f32 y);


void HudNotice_DrawBanner(void) {

    extern int Port_EsenciaFinishCue(s32 cue,s32 alpha);
    if (Port_EsenciaFinishCue(7,(gHudNotice->spr[0].flags&1) ? 0 : gHudNotice->spr[0].a*2)) return;

    HudGfx_ClearAlpha();
    HudSprite_Draw(&gHudNotice->spr[0], gHudNotice->res, 0);
}




void HudNotice_UpdateBanner(void) {
    Ramp * __ptr32 __uptr ramp = &gHudNotice->rampA;
    HudESprite * __ptr32 __uptr spr = &gHudNotice->spr[0];
    HudESprite * __ptr32 __uptr streak = &spr[13];
    s32 done;
    f32 t;

    switch (gHudNotice->state) {
        case 0:
            HudSprite_Show(spr, 1);
            HudSprite_InitTex(spr, gHudNotice->res, 6, 0);
            HudSprite_Center(spr);
            HudSprite_Show(streak, 0);
            Ramp_Start(ramp, 0xccccccp-25f, 0x800000p-23f, 0x0p0f);
            gHudNotice->state++;

        case 1:
            done = Ramp_Step(ramp);
            t = Mathf_Sin(ramp->value * 0xc90fdap-23f);
            HudSprite_InitTex(spr, gHudNotice->res, 6, 0);
            HudSprite_Center(spr);
            HudSprite_Move(spr, 0, t * (-0xc80000p-17f));
            t = 0x800000p-23f - t;
            HudSprite_SetColor(spr, 0x80, 0x80, 0x80, (u8)(u32)(t * 0x800000p-16f));
            if (done) {
                Ramp_Start(&gHudNotice->rampA, 0xb851ebp-25f, 0x0p0f, 0x800000p-23f);
                gHudNotice->state++;
            }
            break;
        case 2:
            done = Ramp_Step(ramp);
            t = Mathf_Sin(ramp->value * 0xc90fdap-22f) * 0xccccccp-27f;
            HudSprite_InitTex(spr, gHudNotice->res, 6, 0);
            HudSprite_Center(spr);
            HudSprite_Move(spr, 0, t * (-0xc80000p-17f));
            t = 0x800000p-23f - t;
            HudSprite_SetColor(spr, 0x80, 0x80, 0x80, (u8)(u32)(t * 0x800000p-16f));
            if (done) {
                Ramp_Start(ramp, 0xdd70a3p-23f, 0x800000p-23f, 0x0p0f);
                gHudNotice->state++;
            }
            break;
        case 3:
            if (Ramp_Step(ramp)) {
                Ramp_Start(ramp, 0xccccccp-25f, 0x800000p-23f, 0x0p0f);
                gHudNotice->state++;
            }
            break;
        case 4:
            done = Ramp_Step(ramp);
            if (done) {
                spr->a = 0;
                gHudNotice->state++;
            } else {
                t = Port_powf(ramp->value, 0xc00000p-22f);
                spr->a = (u32)(t * 0x800000p-16f);
                t = t * 0x800000p-24f + 0x800000p-24f;
                HudSprite_Scale(spr, t, t);
            }


            if (done) {
            }
            break;
        case 5:
            HudSprite_Show(spr, 0);
            HudSprite_Show(streak, 0);
            break;
    }
}


s32 HudNotice_GetVoiceBase(void) {
    if (gSaveData->flags & 1) {
        return 0x10B6C;
    }
    return 0x10B34;
}



void HudNotice_Show(s32 id) {
    HudENode * __ptr32 __uptr node;
    s32 i;

    HudSprite_Show(&gHudNotice->spr[13], 0);
    for (i = 0; i < 12; i++) {
        HudSprite_Show(&gHudNotice->spr[i + 1], 0);
    }
    HudSprite_Show(&gHudNotice->spr[0], 0);
    node = &gHudNotice->node[1];
    node->rot = 0x0p0f;
    node->unk8 = 0x0p0f;
    node->unkC = 0x0p0f;
    gHudNotice->state = 0;
    switch (id) {
        case 0:
            HudNode_SetPos(node, 256, 224);
            node->update = HudNotice_UpdateReady;
            node->draw = HudNotice_DrawReady;
            ({ __auto_type __r2l1 = (HudNotice_GetVoiceBase() + Battle_GetAnnouncer() * 7); StreamSe_PlayDefault(0, __r2l1); });
            break;
        case 1:
            HudNode_SetPos(node, 256, 224);
            node->update = HudNotice_UpdateFight;
            node->draw = HudNotice_DrawFight;
            ({ __auto_type __r2l2 = (HudNotice_GetVoiceBase() + Battle_GetAnnouncer() * 7 + 1); StreamSe_PlayDefault(0, __r2l2); });
            break;
        case 2:
            HudNode_SetPos(node, 256, 224);
            node->update = HudNotice_UpdateKo;
            node->draw = HudNotice_DrawKo;
            ({ __auto_type __r2l3 = (HudNotice_GetVoiceBase() + Battle_GetAnnouncer() * 7 + 2); StreamSe_PlayDefault(0, __r2l3); });
            break;
        case 3:
            HudNode_SetPos(node, 256, 224);
            node->update = HudNotice_UpdateBandA;
            node->draw = HudNotice_DrawBandA;
            ({ __auto_type __r2l4 = (HudNotice_GetVoiceBase() + Battle_GetAnnouncer() * 7 + 3); StreamSe_PlayDefault(0, __r2l4); });
            break;
        case 4:
            HudNode_SetPos(node, 256, 224);
            node->update = HudNotice_UpdateSpinA;
            node->draw = HudNotice_DrawSpin;
            ({ __auto_type __r2l5 = (HudNotice_GetVoiceBase() + Battle_GetAnnouncer() * 7 + 4); StreamSe_PlayDefault(0, __r2l5); });
            break;
        case 5:
            HudNode_SetPos(node, 256, 224);
            node->update = HudNotice_UpdateSpinB;
            node->draw = HudNotice_DrawSpin;
            ({ __auto_type __r2l6 = (HudNotice_GetVoiceBase() + Battle_GetAnnouncer() * 7 + 5); StreamSe_PlayDefault(0, __r2l6); });
            break;
        case 6:
            HudNode_SetPos(node, 256, 352);
            node->update = HudNotice_UpdateTrail;
            node->draw = HudNotice_DrawTrail;
            break;
        case 7:
            HudNode_SetPos(node, 256, 352);
            node->update = HudNotice_UpdateBanner;
            node->draw = HudNotice_DrawBanner;
            break;
        case 8:
            HudNode_SetPos(node, 256, 224);
            node->update = HudNotice_UpdateBandB;
            node->draw = HudNotice_DrawBandB;
            if (Rand_Range(2)) {
                ({ __auto_type __r2l7 = (HudNotice_GetVoiceBase() + Battle_GetAnnouncer() * 7 + 2); StreamSe_PlayDefault(0, __r2l7); });
            } else {
                ({ __auto_type __r2l8 = (HudNotice_GetVoiceBase() + Battle_GetAnnouncer() * 7 + 3); StreamSe_PlayDefault(0, __r2l8); });
            }
            break;
    }
}


void HudNotice_ShowReplayMark(s32 on) {
    HudSprite_Show(&gHudNotice->spr[15], on);
}




void HudNotice_Init(HudENode * __ptr32 __uptr *out, HudERes *res) {
    HudESprite * __ptr32 __uptr spr;
    HudENode * __ptr32 __uptr node;
    s32 one = 1;
    s32 cx = 256;
    s32 cy = 224;

    gHudNotice = Heap_Alloc(sizeof(HudENotice), 0x20, 0, 2);
    memset(gHudNotice, 0, sizeof(HudENotice));
    gHudNotice->spr = Heap_Alloc(16 * sizeof(HudESprite), 0x20, 0, 2);
    memset(gHudNotice->spr, 0, 16 * sizeof(HudESprite));
    gHudNotice->node = Heap_Alloc(4 * sizeof(HudENode), 0x20, 0, 2);
    memset(gHudNotice->node, 0, 4 * sizeof(HudENode));
    gHudNotice->state = -1;
    gHudNotice->res = res;

    spr = &gHudNotice->spr[0];
    HudSprite_InitTex(spr, res, 0, 0);
    HudSprite_Center(spr);
    HudSprite_Show(spr, 0);

    spr = &gHudNotice->spr[1];
    HudSprite_InitTex(spr, res, 0, 0);
    HudSprite_Center(spr);
    HudSprite_Show(spr, 0);

    spr = &gHudNotice->spr[13];
    HudSprite_InitTex(spr, res, 7, 0);
    HudSprite_Center(spr);
    HudSprite_Show(spr, 0);

    spr = &gHudNotice->spr[14];
    HudSprite_Show(spr, 0);
    HudSprite_InitPlain(spr, 0x80, 0x80, 0x80, 0x80);
    HudSprite_Center(spr);

    spr = &gHudNotice->spr[15];
    HudSprite_Show(spr, 0);
    HudSprite_InitTex(spr, res, 8, 0);
    HudSprite_Center(spr);

    node = &gHudNotice->node[2];
    node->x = 0;
    node->y = 0;
    node->sprCount = one;
    node->sprList = Heap_Alloc(1 * sizeof(HudESprite * __ptr32 __uptr ), 0x20, 0, 2);
    memset(node->sprList, 0, node->sprCount * sizeof(HudESprite * __ptr32 __uptr ));
    node->sprList[0] = &gHudNotice->spr[14];
    node->update = 0;
    node->draw = 0;

    node = &gHudNotice->node[3];
    node->x = cx;
    node->y = 50;
    node->sprCount = one;
    node->sprList = Heap_Alloc(1 * sizeof(HudESprite * __ptr32 __uptr ), 0x20, 0, 2);
    memset(node->sprList, 0, node->sprCount * sizeof(HudESprite * __ptr32 __uptr ));
    node->sprList[0] = &gHudNotice->spr[15];
    node->update = 0;
    node->draw = HudNotice_DrawNode;

    node = &gHudNotice->node[1];
    node->x = cx;
    node->y = cy;
    node->sprCount = 3;
    node->sprList = Heap_Alloc(3 * sizeof(HudESprite * __ptr32 __uptr ), 0x20, 0, 2);
    memset(node->sprList, 0, node->sprCount * sizeof(HudESprite * __ptr32 __uptr ));
    node->sprList[0] = &gHudNotice->spr[0];
    node->sprList[1] = &gHudNotice->spr[1];
    node->sprList[2] = &gHudNotice->spr[13];
    node->update = HudNotice_UpdateReady;
    node->draw = HudNotice_DrawSpin;

    node = &gHudNotice->node[0];
    node->x = 0;
    node->y = 0;
    node->childCount = 2;
    node->childList = Heap_Alloc(2 * sizeof(HudENode * __ptr32 __uptr ), 0x20, 0, 2);
    memset(node->childList, 0, node->childCount * sizeof(HudENode * __ptr32 __uptr ));
    node->childList[0] = &gHudNotice->node[1];
    node->childList[1] = &gHudNotice->node[3];
    node->update = 0;
    node->draw = 0;

    *out = &gHudNotice->node[0];
}


void HudNotice_Term(void) {
    s32 i;

    if (gHudNotice->spr != 0) {
        Heap_Free(gHudNotice->spr);
    }
    for (i = 0; i < 4; i++) {
        if (gHudNotice->node[i].sprList != 0) {
            Heap_Free(gHudNotice->node[i].sprList);
        }
        if (gHudNotice->node[i].childList != 0) {
            Heap_Free(gHudNotice->node[i].childList);
        }
    }
    if (gHudNotice->node != 0) {
        Heap_Free(gHudNotice->node);
    }
    if (gHudNotice != 0) {
        Heap_Free(gHudNotice);
    }
}


void HudNotice_Reset(void) {
    HudENode * __ptr32 __uptr node;
    s32 i;

    gHudNotice->state = -1;
    memset(&gHudNotice->rampA, 0, sizeof(Ramp));
    memset(&gHudNotice->rampB, 0, sizeof(Ramp));
    HudSprite_Show(&gHudNotice->spr[13], 0);
    for (i = 0; i < 12; i++) {
        HudSprite_Show(&gHudNotice->spr[i + 1], 0);
    }
    HudSprite_Show(&gHudNotice->spr[0], 0);
    node = &gHudNotice->node[1];
    node->rot = 0x0p0f;
    node->unk8 = 0x0p0f;
    node->unkC = 0x0p0f;
}
