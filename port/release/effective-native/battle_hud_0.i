# 1 "/tmp/bt3-duelo-narrador-pc-20261209/src/battle/hud_0.c"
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
# 1 "/tmp/bt3-duelo-narrador-pc-20261209/src/battle/hud_0.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/tmp/bt3-duelo-narrador-pc-20261209/src/battle/hud_0.c" 2
# 1 "include/battle/hud_0.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/hud_0.h" 2
# 21 "include/battle/hud_0.h"
typedef struct BtlMenu BtlMenu;


typedef struct BtlMenuEvent {
               BtlMenu * __ptr32 __uptr menu;
               s32 id;
               s32 arg;
               s32 first;
               s32 selected;
} BtlMenuEvent;

typedef s32 (* __ptr32 __uptr BtlMenuFunc)(BtlMenuEvent *ev);


enum {
    BTL_MENU_ITEM_VALUE = 0,
    BTL_MENU_ITEM_RESULT = 1,
    BTL_MENU_ITEM_BACK = 2,
    BTL_MENU_ITEM_SKILLS = 3,
    BTL_MENU_ITEM_CONTROLS = 4
};


enum {
    BTL_MENU_MODE_TOGGLE = 0,
    BTL_MENU_MODE_RADIO = 1,
    BTL_MENU_MODE_SINGLE = 2
};


enum {
    BTL_MENU_STATE_OPEN = 0,
    BTL_MENU_STATE_OPENING = 1,
    BTL_MENU_STATE_CLOSE = 2,
    BTL_MENU_STATE_CLOSING = 3,
    BTL_MENU_STATE_ACTIVE = 4
};

typedef struct BtlMenuItem {
               s16 text[2];
               s32 id;
               BtlMenu * __ptr32 __uptr sub;
               BtlMenuFunc func;
               s32 arg;
               s32 type;
               s32 value;
               s32 disabled;
               s32 active;
               s32 called;
               s32 selected;
               s32 picked;
} BtlMenuItem;

struct BtlMenu {
               BtlMenuItem * __ptr32 __uptr items;
               s32 count;
               f32 scale;
               s16 padX;
               s16 padY;
               s32 mode;
               s32 open;
               s32 cursor;
               s32 state;
               f32 w;
               f32 h;
               f32 dw;
               f32 dh;
               s32 frame;
};


typedef struct BtlMenuTex {
               u8 unk0[0x20];
               s32 tbpOfs;
               s32 cbpOfs;
               u8 unk28[8];
               u64 tex0;
               u8 unk38[8];
} BtlMenuTex;


typedef struct BtlMenuTexFile {
               u8 unk0[0x10];
               BtlMenuTex * __ptr32 __uptr ent;
} BtlMenuTexFile;


typedef struct BtlMenuList {
               s32 pages;
               s32 count[10];
               s32 page;
               s32 scroll[10];
               s32 cursor[10];
} BtlMenuList;


typedef struct BtlMenuWork {
               BtlMenuTexFile * __ptr32 __uptr tex;
               s32 skillList;
               s32 active;
               s32 pad;
               s32 padType;
               BtlMenu * __ptr32 __uptr top;
               u16 * __ptr32 __uptr text;
               u16 * __ptr32 __uptr text2;
               BtlMenuList list[2];
} BtlMenuWork;


void BtlGame_Draw(void);
s32 BtlGame_IsFighting(void);
s32 BtlGame_IsReplay(void);
BtlMenu *PauseMenu_GetMenu(s32 which);
s32 PauseMenu_ConfirmFunc(BtlMenuEvent *ev);
s32 PauseMenu_SkillListFunc(BtlMenuEvent *ev);
s32 PauseMenu_CpuLevelFunc(BtlMenuEvent *ev);
void PauseMenu_Reset(void);
void PauseMenu_Init(void);
void PauseMenu_Term(void);
s32 PauseMenu_Update(s32 pad, s32 which);
void PauseMenu_Draw(void);


void BtlMenu_BeginDraw(u64 * __ptr32 __uptr *pkt);
void BtlMenu_EndDraw(u64 * __ptr32 __uptr *pkt);
void BtlMenu_PutSprite(u64 * __ptr32 __uptr *pkt, s32 x0, s32 y0, s32 x1, s32 y1, s32 u0, s32 v0, s32 u1, s32 v1, u32 color,
                       s32 tex, s32 clut);
void BtlMenu_PutMirrored(u64 * __ptr32 __uptr *pkt, s32 x0, s32 x1, s32 y0, s32 y1, u32 color, s32 tex, s32 clut, s32 halves);
u64 BtlMenu_GetTex0(s32 tex, s32 clut);
void BtlMenu_UploadTex(void);
s32 BtlMenu_GetDefaultPadType(void);
s32 BtlMenu_IsSkillList(BtlMenu *menu);
s32 BtlMenu_IsControls(BtlMenu *menu);
u16 *BtlMenu_GetText(s32 n);
u16 *BtlMenu_GetItemText(s32 n);
u16 *BtlMenu_GetControlsText(s32 padType, s32 config);
BtlMenuItem *BtlMenu_FindItem(BtlMenu *menu, s32 id);
BtlMenu *BtlMenu_FindOwner(BtlMenu *menu, s32 id);
s32 BtlMenu_GetWidth(BtlMenu *menu);
s32 BtlMenu_GetHeight(BtlMenu *menu);
s32 BtlMenu_HasOpenSub(BtlMenu *menu);
void BtlMenu_DrawPart(u64 * __ptr32 __uptr *pkt, s32 x, s32 y, s32 w, s32 h, s32 tex, s32 part, s32 centered);
void BtlMenu_DrawFrame(u64 * __ptr32 __uptr *pkt, s32 x0, s32 x1, s32 y0, s32 y1, s32 kind);
void BtlMenu_DrawPageBar(u64 * __ptr32 __uptr *pkt, s32 x0, s32 x1, s32 y0, s32 y1, s32 page);
void BtlMenu_DrawPageTab(u64 * __ptr32 __uptr *pkt, s32 x, s32 y, s32 page);
void BtlMenu_Draw(u64 * __ptr32 __uptr *pkt, BtlMenu *menu);
void BtlMenu_CallItem(BtlMenu *menu, s32 idx, s32 leaf);
void BtlMenu_FixCursor(BtlMenu *menu);
void BtlMenu_SetActive(void);
void BtlMenu_ClearActive(void);
void BtlMenu_Init(void);
void BtlMenu_Term(void);
void BtlMenu_DrawAll(void);
BtlMenuWork *BtlMenu_GetWork(void);
void BtlMenu_SetTop(BtlMenu *menu);
s32 BtlMenu_Update(s32 which, BtlMenu *parent, BtlMenu *menu, s32 pad);
s32 BtlMenu_GetValue(BtlMenu *menu, s32 id);
void BtlMenu_SetValue(BtlMenu *menu, s32 id, s32 value);
s32 BtlMenu_GetPicked(BtlMenu *menu, s32 id);
void BtlMenu_SetPicked(BtlMenu *menu, s32 id, s32 picked);
void BtlMenu_SetDisabled(BtlMenu *menu, s32 id, s32 disabled);
void BtlMenu_Reset(BtlMenu *menu);
BtlMenuItem *BtlMenu_FindResult(BtlMenu *top, BtlMenu *menu);
s32 BtlMenu_IsSubOpen(BtlMenu *menu, s32 id);
void BtlMenu_SetScript(u16 *text);
void BtlMenu_SetScript2(u16 *text);
u16 *BtlMenu_GetScript(void);
u16 *BtlMenu_GetScript2(void);
s32 BtlMenu_IsActive(void);


void BtlText_DrawControls(u64 * __ptr32 __uptr *pkt, s32 x0, s32 x1, s32 y0, s32 y1);
s32 BtlText_IsOnScreen(s32 x0, s32 y0, s32 x1, s32 y1);
void BtlText_PutSprite(u64 * __ptr32 __uptr *pkt, s32 x0, s32 y0, s32 x1, s32 y1, s32 u0, s32 v0, s32 u1, s32 v1, u32 color,
                       s32 part);
u64 BtlText_GetTex0(s32 part);
void BtlText_PutScissor(u64 * __ptr32 __uptr *pkt, s32 x0, s32 y0, s32 x1, s32 y1);
s32 BtlText_IsNewline(u16 c);
u16 *BtlText_NextLine(u16 *p);
# 3 "/tmp/bt3-duelo-narrador-pc-20261209/src/battle/hud_0.c" 2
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
# 4 "/tmp/bt3-duelo-narrador-pc-20261209/src/battle/hud_0.c" 2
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
# 5 "/tmp/bt3-duelo-narrador-pc-20261209/src/battle/hud_0.c" 2
# 26 "/tmp/bt3-duelo-narrador-pc-20261209/src/battle/hud_0.c"
extern s32 gBtlGameReplayActive;
extern s32 gPauseMenuWhich;

extern BtlMenu gPauseMenuVersus;
extern BtlMenu gPauseMenuResultVersus;
extern BtlMenu gPauseMenuReplayRec;
extern BtlMenu gPauseMenuResultReplayRec;
extern BtlMenu gPauseMenuReplayPlay;
extern BtlMenu gPauseMenuResultReplayPlay;
extern BtlMenu gPauseMenuMode1;
extern BtlMenu gPauseMenuResultMode1;
extern BtlMenu gPauseMenuMode2;
extern BtlMenu gPauseMenuMode3;
extern BtlMenu gPauseMenuMode4;
extern BtlMenu gPauseMenuMode5;
extern BtlMenu gPauseMenuMode6;
extern BtlMenu gPauseMenuMode7;

extern s32 gPauseMenuConfirmCursor[8];
extern s32 gPauseMenuCpuLevelCursor[8];


typedef struct PauseMenuObj {
               u8 unk0[0xBC];
               u16 * __ptr32 __uptr skillText;
} PauseMenuObj;

extern void Hud_Draw(void);
extern void BtlScript_UpdateView(void);
extern s32 BtlSeq_IsFighting(void);
extern s32 Battle_GetMode(void);
extern s32 BattleReplay_IsActive(void);
extern s32 BattleReplay_IsLoaded(void);
extern s32 BattleSide_GetObjId(s32 side);
extern PauseMenuObj *BtlObj_Get(s32 id);
extern void BattleResult_Set(s32 flags, s32 reason);
extern s32 Snd_PlaySe(u32 mask, s32 id);
extern void Adx_ResumeSeVoice(void);
extern void FontIcon_ResetAnim(void);
extern s32 BtlAiMgr_GetLevel(s32 side);
extern void BtlAiMgr_SetLevel(s32 side, s32 level);
extern s32 CpuLevel_ToSetting(s32 level);
extern s32 CpuLevel_FromSetting(s32 setting);


void BtlGame_Draw(void) {
    Hud_Draw();

    {
        extern void Port_GsMarker(s32 effect);
        Port_GsMarker(0x13);
    }

    BtlScript_UpdateView();
    PauseMenu_Draw();
}


s32 BtlGame_IsFighting(void) {
    return BtlSeq_IsFighting();
}


s32 BtlGame_IsReplay(void) {
    return gBtlGameReplayActive;
}


BtlMenu *PauseMenu_GetMenu(s32 which) {
    BtlMenu * __ptr32 __uptr menu = 0;


    {extern int Port_StoryActive(void);
     extern int Port_TagTourActive(void);
     const int tournament=Port_TagTourActive() || Battle_GetMode()==4;
     if(tournament && which==1)return 0;
     if((Port_StoryActive() || tournament) && which==0){
      static BtlMenu tree;static BtlMenuItem items[3];int n=0,i;
      if(tree.items==0){tree=gPauseMenuMode1;
       for(i=0;i<gPauseMenuMode1.count&&n<3;i++){BtlMenuItem it=gPauseMenuMode1.items[i];
        if(!it.disabled&&(it.type==BTL_MENU_ITEM_BACK||it.func==PauseMenu_SkillListFunc||it.id==0x14))items[n++]=it;}
       if(n==3){tree.items=items;tree.count=3;tree.open=-1;}}
      if(tree.count==3&&tree.items==items)return &tree;
     }}

    switch (which) {
    case 0:
        switch (Battle_GetMode()) {
        case 0:
            if (!BattleReplay_IsActive()) {
                menu = &gPauseMenuVersus;
            } else if (!BattleReplay_IsLoaded()) {
                menu = &gPauseMenuReplayRec;
            } else {
                menu = &gPauseMenuReplayPlay;
            }
            break;
        case 1:
            menu = &gPauseMenuMode1;
            break;
        case 2:
            menu = &gPauseMenuMode2;
            break;
        case 3:
            menu = &gPauseMenuMode3;
            break;
        case 4:
            menu = &gPauseMenuMode4;
            break;
        case 5:
            menu = &gPauseMenuMode5;
            break;
        case 6:
            menu = &gPauseMenuMode6;
            break;
        case 7:
            menu = &gPauseMenuMode7;
            break;
        }
        break;
    case 1:
        switch (Battle_GetMode()) {
        case 0:
            if (!BattleReplay_IsActive()) {
                menu = &gPauseMenuResultVersus;
            } else if (!BattleReplay_IsLoaded()) {
                menu = &gPauseMenuResultReplayRec;
            } else {
                menu = &gPauseMenuResultReplayPlay;
            }
            break;
        case 1:
            menu = &gPauseMenuResultMode1;
            break;
        }
        break;
    }
    return menu;
}



s32 PauseMenu_ConfirmFunc(BtlMenuEvent *ev) {
    if (ev->selected) {
        BtlMenu * __ptr32 __uptr menu = PauseMenu_GetMenu(gPauseMenuWhich);

        BtlMenu_SetValue(menu, 1, 0);
        BtlMenu_SetValue(menu, 0, 0);
        gPauseMenuConfirmCursor[0] = 2;
    }
    return 0;
}



s32 PauseMenu_SkillListFunc(BtlMenuEvent *ev) {
    BtlMenuWork * __ptr32 __uptr work = BtlMenu_GetWork();

    if (ev->menu->state == BTL_MENU_STATE_ACTIVE) {
        BtlMenuList * __ptr32 __uptr list = &work->list[work->pad];
        u32 pad = gPad[work->pad].gameRepeat;

        if (list->pages <= 0) {
            return 0;
        }

        s32 last = list->pages - 1;
        s32 page = list->page;
        s32 move;
        s32 max;
        s32 scroll;
        s32 cursor;
        s32 old;
        s32 lim;

        if (pad & 0x00000002) {
            page++;
            Snd_PlaySe(1, 0);
        }
        if (pad & 0x00000001) {
            page--;
            Snd_PlaySe(1, 0);
        }
        if (page > last) {
            page = 0;
        }
        if (page < 0) {
            page = last;
        }
        move = 0;
        if (pad & 0x00000008) {
            move = -1;
        }
        if (pad & 0x00000004) {
            move++;
        }
        scroll = list->scroll[page];
        cursor = list->cursor[page];
        max = list->count[page] - 1;
        lim = scroll + 6;
        old = cursor;
        if (move != 0) {
            if (move < 0) {
                if (cursor != 0) {
                    Snd_PlaySe(1, 0);
                }
            } else {
                if (cursor != max) {
                    Snd_PlaySe(1, 0);
                }
            }
            cursor += move;
        }
        if (cursor > max) {
            cursor = max;
        }
        if (cursor < 0) {
            cursor = 0;
        }
        if (cursor < scroll) {
            scroll = cursor;
        }
        if (cursor > lim) {
            scroll = cursor - 6;
        }
        list->scroll[page] = scroll;
        list->cursor[page] = cursor;
        list->page = page;
        if (cursor != old) {
            FontIcon_ResetAnim();
        }
    }
    return 0;
}



s32 PauseMenu_CpuLevelFunc(BtlMenuEvent *ev) {
    s32 level;

    if (ev->selected) {
        BtlMenu * __ptr32 __uptr menu = PauseMenu_GetMenu(gPauseMenuWhich);

        BtlMenu_SetValue(menu, 2, 0);
        BtlMenu_SetValue(menu, 3, 0);
        BtlMenu_SetValue(menu, 4, 0);
        BtlMenu_SetValue(menu, 5, 0);
        BtlMenu_SetValue(menu, 6, 0);
        BtlMenu_SetValue(menu, 7, 0);
        BtlMenu_SetPicked(menu, 2, 0);
        BtlMenu_SetPicked(menu, 3, 0);
        BtlMenu_SetPicked(menu, 4, 0);
        BtlMenu_SetPicked(menu, 5, 0);
        BtlMenu_SetPicked(menu, 6, 0);
        BtlMenu_SetPicked(menu, 7, 0);
        level = CpuLevel_ToSetting(BtlAiMgr_GetLevel(1));
        if (level == -1) {
            gPauseMenuCpuLevelCursor[0] = 1;
        } else {
            gPauseMenuCpuLevelCursor[0] = level + 2;
        }
    }
    if (ev->menu->state == BTL_MENU_STATE_ACTIVE) {
        BtlMenu * __ptr32 __uptr menu = PauseMenu_GetMenu(gPauseMenuWhich);
        s32 cursor;

        BtlMenu_GetPicked(menu, 2);
        BtlMenu_GetPicked(menu, 3);
        BtlMenu_GetPicked(menu, 4);
        BtlMenu_GetPicked(menu, 5);
        BtlMenu_GetPicked(menu, 6);
        BtlMenu_GetPicked(menu, 7);
        cursor = gPauseMenuCpuLevelCursor[0];
        if (cursor == 1) {
            level = -1;
        } else {
            level = CpuLevel_FromSetting(cursor - 2);
        }
        BtlAiMgr_SetLevel(1, level);
    }
    return 0;
}


void PauseMenu_Reset(void) {
    BtlMenu_Reset(PauseMenu_GetMenu(0));
    BtlMenu_Reset(PauseMenu_GetMenu(1));
    gPauseMenuWhich = 0;

    BtlMenu_SetScript(0);

}




static void PauseMenu_PortRemove(BtlMenu *menu, s32 id) {
    s32 i;
    s32 k;

    for (i = 0; i < menu->count; i++) {
        if (menu->items[i].id == id) {
            for (k = i; k + 1 < menu->count; k++) {
                menu->items[k] = menu->items[k + 1];
            }
            menu->count--;
            return;
        }
    }
}



void PauseMenu_Init(void) {

    {




        extern int Port_NetActive(void);
        extern char *getenv(const char *);
        const char * __ptr32 __uptr skin = getenv("BT3_ESENCIA_INTERFACE");
        int online = Port_NetActive();
        if (online || (skin && skin[0] == '1' && !skin[1])) {
            PauseMenu_PortRemove(&gPauseMenuResultVersus, 0xE);
        }
        if (online) {
            PauseMenu_PortRemove(&gPauseMenuResultVersus, 0x18);
            PauseMenu_PortRemove(&gPauseMenuResultVersus, 0x17);
        }
    }
    {



        static BtlMenuItem sItems[5];

        if (gPauseMenuMode1.count == 4 && gPauseMenuMode6.count > 4 && gPauseMenuMode6.items[4].id == 0xC) {
            sItems[0] = gPauseMenuMode1.items[0];
            sItems[1] = gPauseMenuMode1.items[1];
            sItems[2] = gPauseMenuMode1.items[2];
            sItems[3] = gPauseMenuMode6.items[4];
            sItems[3].text[0] = sItems[3].text[1] = 3;
            sItems[4] = gPauseMenuMode1.items[3];
            gPauseMenuMode1.items = sItems;
            gPauseMenuMode1.count = 5;
        }
    }

    BtlMenu_Init();
}


void PauseMenu_Term(void) {
    BtlMenu_Term();
}



s32 PauseMenu_Update(s32 pad, s32 which) {
    void (* __ptr32 __uptr set)(s32, s32);
    BtlMenu * __ptr32 __uptr menu;
    BtlMenuItem * __ptr32 __uptr item;

    gPauseMenuWhich = which;
    menu = PauseMenu_GetMenu(which);

    if(menu==0){
        Battle_GetWork()->flags &= ~0x100;
        BtlMenu_ClearActive();
        BtlMenu_SetScript(0);
        Adx_ResumeSeVoice();
        return 0;
    }
    {
        extern s32 Port_PauseFighterObjId(s32 pad);
        s32 id = which == 0 && !BattleReplay_IsActive()
            ? Port_PauseFighterObjId(pad) : BattleSide_GetObjId(pad);
        extern int Port_TagTourObserving(void),Port_Spectated(int),Port_FighterObjId(int);
        if(which==0 && Port_TagTourObserving()){
            id=Port_FighterObjId(Port_Spectated(0));
            if(id<0) id=BattleSide_GetObjId(0);
        }
        PauseMenuObj * __ptr32 __uptr obj = id >= 0 ? BtlObj_Get(id) : 0;
        BtlMenu_SetScript(obj ? obj->skillText : 0);
    }



    set = BattleResult_Set;
    if (BtlMenu_Update(which, 0, menu, pad)) {
        Battle_GetWork()->flags &= ~0x100;
        BtlMenu_ClearActive();

        BtlMenu_SetScript(0);

        Adx_ResumeSeVoice();
        return 0;
    }
    BtlMenu_SetTop(menu);
    item = BtlMenu_FindResult(0, menu);
    if (item != 0) {
        Snd_PlaySe(1, 1);
        switch (item->id) {
        case 0xC:
            ((__typeof__(*(set)) *)(set))(0x08, 0x8000);
            break;
        case 0x13:
            ((__typeof__(*(set)) *)(set))(0x08, 0x8000);
            break;
        case 0xD:
            ((__typeof__(*(set)) *)(set))(0x08, 0x10);
            break;
        case 0xE:
            ((__typeof__(*(set)) *)(set))(0x08, 0x80);
            break;
        case 0xF:
            ((__typeof__(*(set)) *)(set))(0x08, 8);
            break;
        case 0x10:
            ((__typeof__(*(set)) *)(set))(0x08, 0x100);
            break;
        case 0x12:
            ((__typeof__(*(set)) *)(set))(0x08, 0x200);
            break;
        case 0x11:
            ((__typeof__(*(set)) *)(set))(0x08, 0x400);
            break;
        case 0x14:

            {extern void Port_TagTourSurrender(void);Port_TagTourSurrender();}

            if (pad == 0) {
                ((__typeof__(*(set)) *)(set))(0x08, 0x20);
            } else {
                ((__typeof__(*(set)) *)(set))(0x08, 0x40);
            }
            break;
        case 0x17:
            ((__typeof__(*(set)) *)(set))(0x08, 0x1000);
            break;
        case 0x18:
            ((__typeof__(*(set)) *)(set))(0x08, 0x10000);
            break;
        case 0x19:
            ((__typeof__(*(set)) *)(set))(0x08, 0x10000);
            break;
        case 0x1A:
            ((__typeof__(*(set)) *)(set))(0x08, 0x20);
            break;
        case 0x15:
            ((__typeof__(*(set)) *)(set))(0x08, 0x20);
            break;
        case 0x16:
            break;
        }
    }
    return 1;
}


void PauseMenu_Draw(void) {

    {


        extern int Port_NetActive(void);
        extern int Port_NetMe(void);
        extern s32 BtlPause_GetMenuPad(void);
        if (Port_NetActive() && gPauseMenuWhich == 0 && (Battle_GetWork()->flags & 0x4000) &&
            BtlPause_GetMenuPad() != Port_NetMe()) {
            return;
        }
    }

    BtlMenu_DrawAll();
}
