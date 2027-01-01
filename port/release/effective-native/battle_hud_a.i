# 1 "/tmp/bt3/src/battle/hud_a.c"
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
# 1 "/tmp/bt3/src/battle/hud_a.c" 2
# 1 "include/common.h" 1



# 1 "include/include_asm.h" 1
# 5 "include/common.h" 2
# 1 "include/types.h" 1
# 6 "include/common.h" 2
# 2 "/tmp/bt3/src/battle/hud_a.c" 2
# 1 "include/battle/hud_a.h" 1



# 1 "include/types.h" 1
# 5 "include/battle/hud_a.h" 2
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
# 6 "include/battle/hud_a.h" 2
# 21 "include/battle/hud_a.h"
typedef struct HudRect {
               s16 x0;
               s16 x1;
               s16 y0;
               s16 y1;
} HudRect;


typedef struct HudSprite {
               u32 flags;
               s16 tex;
               s16 texSub;
               HudRect pos;

               HudRect uv;
               u8 r, g, b, a;
} HudSprite;


typedef struct HudTex {
               u8 unk0[0x28];
               s32 mark;
               u8 unk2C[0x14];
} HudTex;


typedef struct HudRes {
               s32 texCount;
               s32 unk4[3];
               HudTex * __ptr32 __uptr tex;
} HudRes;

typedef struct HudNode HudNode;
struct HudNode {
               u32 flags;
               f32 rot;
               s32 unk8[2];
               s32 x;
               s32 y;
               s32 ofsX;
               s32 ofsY;
               u32 spriteCount;
               HudSprite * __ptr32 __uptr * __ptr32 __uptr sprites;
               u32 childCount;
               HudNode * __ptr32 __uptr * __ptr32 __uptr children;
               void (* __ptr32 __uptr update)();

               void (* __ptr32 __uptr draw)(HudNode *node);
};
# 83 "include/battle/hud_a.h"
typedef struct Hud {
               HudNode * __ptr32 __uptr gauge;
               HudNode * __ptr32 __uptr timer;
               HudNode * __ptr32 __uptr team;
               HudNode * __ptr32 __uptr notice;
               HudNode * __ptr32 __uptr combo;
               HudNode * __ptr32 __uptr prompt;
               HudNode * __ptr32 __uptr caption;
               HudRes * __ptr32 __uptr res[5];
               union {
        u32 flags;
        struct {
            u32 showGauges : 1;
            u32 showTimer : 1;
            u32 showNotice : 1;
            u32 showCombo : 1;
            u32 showPrompt : 1;
        };
    };
               s32 replayMode;
} Hud;


typedef struct HudTeamHp {
               s32 cur[2];
               s32 max[2];
} HudTeamHp;




typedef struct HudTeam {
                HudRes * __ptr32 __uptr res;
                HudSprite * __ptr32 __uptr sprites;
                HudNode * __ptr32 __uptr nodes;
                s32 side;
                HudTeamHp hp;
                struct {
        s32 gauge[2];
        s32 reserve[2];
    } sw;
                HudRes * __ptr32 __uptr faceRes[2];
                Ramp flash[2];
                s32 shown[2];
                Ramp slide[2];
                s32 switching[2];
                Ramp flipA[2];
                Ramp flipB[2];
                s32 flipDone[2];
                struct {
        s32 cur[2];
        s32 prev[2];
    } target;
                HudTeamHp prevHp;
                Ramp hide;
} HudTeam;






typedef struct HudCaption {
               HudRes * __ptr32 __uptr res;
               HudSprite * __ptr32 __uptr sprites;
               HudNode * __ptr32 __uptr nodes;
               Ramp pulse;
} HudCaption;



typedef struct HudGauge {
               HudRes * __ptr32 __uptr res;
               HudSprite * __ptr32 __uptr sprites;
               u8 unk8[0x1C];
               s32 side;
               s32 hpShown[2];
               struct {
        s32 hp[2];
    } cur;
} HudGauge;



extern Hud * __ptr32 __uptr gHud;
extern HudTeam * __ptr32 __uptr gHudTeam;
extern HudCaption * __ptr32 __uptr gHudCaption;
extern HudGauge * __ptr32 __uptr gHudGauge;


void Hud_ClearTexMarks(void);
void HudNode_Update(HudNode *node);
void HudNode_Draw(HudNode *node, s32 mirror);
void Hud_SetReplayMode(s32 mode);
void Hud_ShowAll(s32 on);
void Hud_ShowGauges(s32 on);
void Hud_ShowTimer(s32 on);
void Hud_ShowNotice(s32 on);
void Hud_ShowCombo(s32 on);
void Hud_ShowPrompt(s32 on);
void Hud_Init(void);
void Hud_Term(void);
void Hud_PreUpdate(void);
void Hud_Reset(void);
void Hud_SlideOut(f32 seconds);
void Hud_SlideIn(f32 seconds);
void Hud_Draw(void);


void HudTeam_SelectSide(s32 side);
void HudTeam_SetTargetHp(s32 side, s32 hp);
void HudTeam_SetTargetHpMax(s32 side, s32 hpMax);
void HudTeam_SetSwitchGauge(s32 side, s32 gauge);
void HudTeam_SetTarget(s32 side, s32 member);
void HudTeam_SetReserveCount(s32 side, s32 count);
void HudTeam_SlideOut(f32 seconds);
void HudTeam_SlideIn(f32 seconds);
void HudTeam_SetSwitching(s32 side, s32 on);
void HudTeam_StartFlipNext(s32 side);
void HudTeam_StartFlipPrev(s32 side);
void HudTeam_Init(HudNode * __ptr32 __uptr *out, HudRes *res);
void HudTeam_Term(void);
void HudTeam_Reset(void);


void HudCaption_Init(HudNode * __ptr32 __uptr *out, HudRes *res);
void HudCaption_Term(void);
void HudCaption_Reset(void);
# 3 "/tmp/bt3/src/battle/hud_a.c" 2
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
# 4 "/tmp/bt3/src/battle/hud_a.c" 2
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
# 5 "/tmp/bt3/src/battle/hud_a.c" 2








typedef f32 HudMtx[4][4];


typedef struct HudCommonRes {
               u8 unk0[0x28];
               u32 * __ptr32 __uptr hudFile;
} HudCommonRes;

extern HudCommonRes * __ptr32 __uptr gCommonRes;


Hud * __ptr32 __uptr gHud = 0;

extern void *memset(void *dst, s32 c, u32 n);
extern void Res_RelocateOffsets(void *out, void *base, void *hdr);
extern void Mtx_StoreIdentity(HudMtx m);
extern void Mtx_Translate(HudMtx dst, HudMtx src, f32 *v);
extern void Mtx_RotateZ(HudMtx dst, HudMtx src, f32 angle);
extern void Vu0Cur_LoadIdentity(void);
extern void Vu0Cur_Push(void);
extern void Vu0Cur_Pop(void);
extern void Vu0Cur_ResetStack(void);
extern void Vu0Cur_MulMtx(HudMtx m);
extern void Vu0Cur_MulMtxRev(HudMtx m);
extern s32 BtlSeq_GetTimeLeft(void);
extern s32 BtlGame_IsReplay(void);


extern s32 BtlCtrl_GetWork5A8Count(void);
extern s32 BtlSide_GetHp(s32 side);
extern s32 BtlSide_GetKi(s32 side);
extern s32 BtlSide_GetParamUnk2C(s32 side);
extern s32 BtlSide_TestFlagBE(s32 side);
extern s32 BtlCtrl_GetStatMod0(s32 side);
extern s32 BtlCtrl_GetStatMod1(s32 side);
extern s32 BtlCtrl_GetStatMod2(s32 side);
extern s32 BtlCtrl_GetStatMod3(s32 side);
extern s32 BtlSide_GetBlast(s32 side);
extern s32 BtlSide_GetMaxPower(s32 side);
extern void *BtlCtrl_GetObj(s32 side);
extern s32 BtlSide_IsComboHitNew(s32 side);
extern s32 BtlCtrl_GetClashCount(s32 side);
extern s32 BtlSide_GetComboHits(s32 side);
extern s32 BtlCtrl_GetOppUnkD50(s32 side);
extern s32 BtlSide_GetComboDamage(s32 side);
extern s32 BtlSide_IsComboShown(s32 side);
extern s32 BtlCtrl_GetFlagDEtoE2(s32 side);
extern s32 BtlCtrl_IsFlag6Raised(s32 side);
extern s32 BtlCtrl_TestFlag71(s32 side);
extern s32 BtlCtrl_IsFlag5RaisedInFight(s32 side);
extern s32 BtlCtrl_TestFlagE3(s32 side);
extern s32 BtlCtrl_IsFlag9CRaised(s32 side);
extern s32 BtlCtrl_GetChangePrompt(s32 side, s32 *button, s32 *kind, s32 *padStatus);
extern s32 BtlCtrl_TestFlagE6Pad1(s32 side);
extern s32 BtlCtrl_TestFlagE6Pad(s32 side, s32 *padStatus);
extern s32 BtlCtrl_IsFlag9ERaised(s32 side);
extern s32 BtlCtrl_GetTechPromptPad1(s32 side, s32 *row, s32 *kind, s32 *idx);
extern s32 BtlCtrl_GetSwitchPrompt(s32 side, s32 *buttons, s32 *count, s32 *kind, s32 *padStatus, s32 *idx);
extern s32 BtlCtrl_TestFlagE4(s32 side);
extern s32 BtlCtrl_TestFlagE5(s32 side);
extern s32 BtlSide_CountAlive(s32 side);
extern s32 BtlSide_GetSwitchGauge(s32 side);
extern s32 BtlSide_GetSwitchTargetHp(s32 side);
extern s32 BtlSide_GetSwitchTargetHpMax(s32 side);
extern s32 BtlSide_GetSwitchTarget(s32 side);
extern s32 BtlCtrl_IsSwitching(s32 side);
extern s32 BtlCtrl_TestProgressFrameBit(void);


extern void HudGauge_Init(HudNode * __ptr32 __uptr *out, HudRes *res);
extern void HudGauge_Term(void);
extern void HudGauge_Reset(void);
extern void HudGauge_SelectSide(s32 side);
extern void HudGfx_ClearAlpha(void);
extern void HudGauge_SetHp(s32 side, s32 hp);
extern void HudGauge_SetKi(s32 side, s32 ki);
extern void HudGauge_SetKiReserve(s32 side, s32 value);
extern void HudGauge_SetStatIcons(s32 side, s32 mask, s32 up);
extern void HudGauge_SetBlast(s32 side, s32 blast);
extern void HudGauge_SetMaxPower(s32 side, s32 maxPower);
extern void HudGauge_SetFighter(s32 side, void *obj);
extern void HudGauge_ShakeHp(s32 side, u16 count, u16 amp);
extern void HudGauge_ShakeKi(s32 side, u16 count, u16 amp);
extern void HudGauge_SlideOut(f32 seconds);
extern void HudGauge_SlideIn(f32 seconds);
extern void HudGauge_SetSwitching(s32 side, s32 switching);

extern void HudTimer_Init(HudNode * __ptr32 __uptr *out, HudRes *res);
extern void HudTimer_Term(void);
extern void HudTimer_Reset(void);
extern void HudTimer_SetTime(s32 timeLeft);
extern void HudTimer_SetCount(s32 count);
extern void HudTimer_SlideOut(f32 seconds);
extern void HudTimer_SlideIn(f32 seconds);

extern void HudNotice_Init(HudNode * __ptr32 __uptr *out, HudRes *res);
extern void HudNotice_Term(void);
extern void HudNotice_Reset(void);
extern void HudNotice_ShowReplayMark(s32 on);
extern void HudNotice_Show(s32 id);

extern void HudCombo_Init(HudNode * __ptr32 __uptr *out, HudRes *res);
extern void HudCombo_Term(void);
extern void HudCombo_Reset(void);
extern void HudCombo_SelectSide(s32 side);
extern void HudCombo_SetHits(s32 side, s32 hits);
extern void HudCombo_SetDamage(s32 side, s32 damage, s32 isNew);

extern void Port_HudComboSetTechnique(s32 side, s32 actor, s32 entry);



extern void HudCombo_SetMessage(s32 side, s32 message);
extern void HudCombo_SlideOut(f32 seconds);
extern void HudCombo_SlideIn(f32 seconds);
extern void HudCombo_DrawText(void);

extern void HudPrompt_Init(HudNode * __ptr32 __uptr *out, HudRes *res);
extern void HudPrompt_Term(void);
extern void HudPrompt_Reset(void);
extern void HudPrompt_SelectSide(s32 side);
extern void HudPrompt_SetButton(s32 side, s32 button, s32 arg);

extern void HudPrompt_SetActionHint(s32 side, s32 active);
extern int Port_ClashSquare(void), Port_NetActive(void), Port_NetMe(void);

extern void *BtlChar_FindBySide(s32);
static int Port_EsenciaButtonStruggle(s32 actor) {
    extern int Port_Setting(const char *, int);
    extern int Port_TargetHuman(s32);
    extern s32 BtlAct_GetCurrent(void *);
    void * __ptr32 __uptr fighter;
    s32 action;

    if (Port_NetActive() || !Port_Setting("mod_clash_buttons",0) || !Port_TargetHuman(actor)) return 0;
    fighter=BtlChar_FindBySide(actor);
    if (!fighter) return 0;
    action=BtlAct_GetCurrent(fighter);
    return action==0xFA || (action>=0x130 && action<=0x132);
}
extern int Port_DemoHud(void);
extern void HudGauge_DrawExtras(void), HudGauge_ResetExtras(void);
extern int Port_FightExtras(void);
extern int Port_Setting(const char*,int);
extern s32 Port_MultiHud(void);
extern void HudCombo_DrawParts(HudNode *root), HudCombo_ResetParts(void);


extern void Port_HudPromptSetCommand(s32 side, s32 actor, s32 count, s32 *buttons, s32 *kinds, s32 idx);






extern void HudPrompt_ClearCommand(s32 side);
extern void HudPrompt_AcceptCommand(s32 side);
extern void HudPrompt_ClearButton(s32 side);
extern void HudPrompt_SlideOut(f32 seconds);
extern void HudPrompt_SlideIn(f32 seconds);
extern void HudPrompt_DrawNames(void);
extern void HudGfx_SetEnv(void);


void Hud_ClearTexMarks(void) {
    s32 i;
    s32 j;

    for (i = 0; i < 5; i++) {
        s32 n = gHud->res[i]->texCount;

        for (j = 0; j < n; j++) {
            HudTex * __ptr32 __uptr t = &gHud->res[i]->tex[j];

            t->mark = 0;
        }
    }
}


void HudNode_Update(HudNode *node) {
    u32 i;

    if (node->update != 0) {
        ((__typeof__(*(node->update)) *)(node->update))(node);
    }
    for (i = 0; i < node->childCount; i++) {
        HudNode_Update(node->children[i]);
    }
}
# 214 "/tmp/bt3/src/battle/hud_a.c"
extern void Port_GsMarker(s32 effect);


void HudNode_Draw(HudNode *node, s32 mirror) {
    f32 pos[4];
    HudMtx m;
    HudMtx flip;
    u32 i;

    if (node->flags & 1) {
        return;
    }

    if (node == gHud->timer) {
        Port_GsMarker(0x12);
    }
    if (node == gHud->notice) {
        Port_GsMarker(0x18);
    }
    if (node == gHud->caption) {
        Port_GsMarker(0x14);
    }

    Vu0Cur_Push();
    pos[0] = node->x + node->ofsX;
    pos[1] = node->y + node->ofsY;
    pos[2] = 0x0p0f;
    pos[3] = 0x800000p-23f;
    Mtx_StoreIdentity(m);
    Mtx_Translate(m, m, pos);
    Vu0Cur_MulMtx(m);
    Mtx_StoreIdentity(m);
    Mtx_RotateZ(m, m, node->rot);
    Vu0Cur_MulMtx(m);
    if (node->draw != 0) {
        Vu0Cur_Push();
        if (mirror || (node->flags & 2)) {
            Mtx_StoreIdentity(flip);
            flip[0][0] = (-0x800000p-23f);
            flip[3][0] = 0xff8000p-15f;
            Vu0Cur_MulMtxRev(flip);
        }
        ((__typeof__(*(node->draw)) *)(node->draw))(node);
        Vu0Cur_Pop();
    }
    for (i = 0; i < node->childCount; i++) {
        HudNode_Draw(node->children[i], (mirror || (node->flags & 2)) ? 1 : 0);
    }
    Vu0Cur_Pop();

    if (node == gHud->notice) {
        Port_GsMarker(0x12);
    }

}


void Hud_SetReplayMode(s32 mode) {
    gHud->replayMode = mode;
}


void Hud_ShowAll(s32 on) {
    gHud->showGauges = on;
    gHud->showTimer = on;
    gHud->showNotice = on;
    gHud->showCombo = on;
    gHud->showPrompt = on;
}


void Hud_ShowGauges(s32 on) {
    gHud->showGauges = on;
}


void Hud_ShowTimer(s32 on) {
    gHud->showTimer = on;
}


void Hud_ShowNotice(s32 on) {
    gHud->showNotice = on;
}


void Hud_ShowCombo(s32 on) {
    gHud->showCombo = on;
}


void Hud_ShowPrompt(s32 on) {
    gHud->showPrompt = on;
}



void Hud_Init(void) {
    u32 * __ptr32 __uptr file;

    gHud = Heap_Alloc(sizeof(Hud), 0x20, 0, 2);
    memset(gHud, 0, sizeof(Hud));
    file = gCommonRes->hudFile;
    gHud->res[0] = (HudRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )file + ((file[1] >> 2) << 2));
    Res_RelocateOffsets(&gHud->res[0], gHud->res[0], gHud->res[0]);
    gHud->res[3] = (HudRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )file + ((file[2] >> 2) << 2));
    Res_RelocateOffsets(&gHud->res[3], gHud->res[3], gHud->res[3]);
    gHud->res[1] = (HudRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )file + ((file[4] >> 2) << 2));
    Res_RelocateOffsets(&gHud->res[1], gHud->res[1], gHud->res[1]);
    gHud->res[2] = (HudRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )file + ((file[5] >> 2) << 2));
    Res_RelocateOffsets(&gHud->res[2], gHud->res[2], gHud->res[2]);
    gHud->res[4] = (HudRes * __ptr32 __uptr )((u8 * __ptr32 __uptr )file + ((file[3] >> 2) << 2));
    Res_RelocateOffsets(&gHud->res[4], gHud->res[4], gHud->res[4]);
    HudGauge_Init(&gHud->gauge, gHud->res[0]);
    HudTimer_Init(&gHud->timer, gHud->res[0]);
    HudTeam_Init(&gHud->team, gHud->res[0]);
    HudNotice_Init(&gHud->notice, gHud->res[1]);
    HudCombo_Init(&gHud->combo, gHud->res[2]);
    HudPrompt_Init(&gHud->prompt, gHud->res[3]);
    HudCaption_Init(&gHud->caption, gHud->res[4]);
}


void Hud_Term(void) {
    HudGauge_Term();
    HudTimer_Term();
    HudTeam_Term();
    HudNotice_Term();
    HudCombo_Term();
    HudPrompt_Term();
    HudCaption_Term();
    Heap_Free(gHud);
}
# 358 "/tmp/bt3/src/battle/hud_a.c"
extern s32 Port_HudFighter(s32 side);





void Hud_PreUpdate(void) {
    s32 side;

    if (Battle_GetMode() == 3) {
        HudTimer_SetCount(BtlCtrl_GetWork5A8Count());
    } else {
        HudTimer_SetTime(BtlSeq_GetTimeLeft());
    }
    if (BtlGame_IsReplay()) {
        if (gHud->replayMode != 1) {
            HudNotice_ShowReplayMark(0);
        } else {
            HudNotice_ShowReplayMark(1);
        }
    } else {
        HudNotice_ShowReplayMark(0);
    }
    for (side = 0; side < 2; side++) {
        s32 v;
        s32 i;
        s32 mask;
        s32 up;
        s32 isNew;

        ({ __auto_type __r2l1 = (BtlSide_GetHp(Port_HudFighter(side))); __auto_type __r2l2 = (side); HudGauge_SetHp(__r2l2, __r2l1); });
        ({ __auto_type __r2l3 = (BtlSide_GetKi(Port_HudFighter(side))); __auto_type __r2l4 = (side); HudGauge_SetKi(__r2l4, __r2l3); });
        v = BtlSide_GetParamUnk2C(Port_HudFighter(side));
        if (BtlSide_TestFlagBE(Port_HudFighter(side))) {
            HudGauge_SetKiReserve(side, v);
        } else {
            HudGauge_SetKiReserve(side, 0);
        }
        mask = 0;
        up = 0;
        for (i = 0; i < 4; i++) {
            switch (i) {
                case 0:
                    v = BtlCtrl_GetStatMod0(Port_HudFighter(side));
                    break;
                case 1:
                    v = BtlCtrl_GetStatMod3(Port_HudFighter(side));
                    break;
                case 2:
                    v = BtlCtrl_GetStatMod1(Port_HudFighter(side));
                    break;
                case 3:
                    v = BtlCtrl_GetStatMod2(Port_HudFighter(side));
                    break;
                default:
                    continue;
            }
            if (v != 0) {
                mask |= 1 << i;
                if (v > 0) {
                    up |= 1 << i;
                }
            }
        }
        HudGauge_SetStatIcons(side, mask, up);
        ({ __auto_type __r2l5 = (BtlSide_GetBlast(Port_HudFighter(side))); __auto_type __r2l6 = (side); HudGauge_SetBlast(__r2l6, __r2l5); });
        ({ __auto_type __r2l7 = (BtlSide_GetMaxPower(Port_HudFighter(side))); __auto_type __r2l8 = (side); HudGauge_SetMaxPower(__r2l8, __r2l7); });
        ({ __auto_type __r2l9 = (BtlCtrl_GetObj(Port_HudFighter(side))); __auto_type __r2l10 = (side); HudGauge_SetFighter(__r2l10, __r2l9); });
        if (!(Battle_GetWork()->flags & 0x100)) {
            isNew = BtlSide_IsComboHitNew(Port_HudFighter(side));
            if (isNew == 1) {
                v = BtlCtrl_GetClashCount(Port_HudFighter(side));
                if (v != 0) {
                    HudCombo_SetHits(side, v);
                } else {
                    ({ __auto_type __r2l11 = (BtlSide_GetComboHits(Port_HudFighter(side))); __auto_type __r2l12 = (side); HudCombo_SetHits(__r2l12, __r2l11); });
                }
            }
            if (BtlCtrl_GetOppUnkD50(Port_HudFighter(side))) {
                v = BtlSide_GetComboDamage(Port_HudFighter(side));
                if (v >= 0) {
                    {extern void SetWideLabel(int,int,int,int);SetWideLabel(side,v,isNew,Port_HudFighter(side));}
                }
                if (v >= 9999) {
                    HudGauge_ShakeHp(side == 0, 15, 3);
                } else if (v >= 1000) {
                    HudGauge_ShakeHp(side == 0, 10, 2);
                } else {
                    HudGauge_ShakeHp(side == 0, 5, 2);
                }
            }
            if (!BtlSide_IsComboShown(Port_HudFighter(side))) {
                HudCombo_SetHits(side, 0);
                HudCombo_SetDamage(side, -1, isNew);
            }
        }
        {
            s32 actor = Port_HudFighter(side);
            v = BtlCtrl_GetFlagDEtoE2(actor);
            if (v >= 0) {

                Port_HudComboSetTechnique(side, actor, v);



            }
        }
        if (BtlCtrl_IsFlag6Raised(Port_HudFighter(side))) {
            HudCombo_SetMessage(side, 1);
            HudGauge_ShakeKi(side, 8, 2);
        }
        if (BtlCtrl_TestFlag71(Port_HudFighter(side))) {
            HudCombo_SetMessage(side, 0);
        }
        if (BtlCtrl_IsFlag5RaisedInFight(Port_HudFighter(side))) {
            HudCombo_SetMessage(side, 2);
        }
        if (BtlCtrl_TestFlagE3(Port_HudFighter(side))) {
            HudCombo_SetMessage(side, 3);
        }
        if (BtlCtrl_IsFlag9CRaised(Port_HudFighter(side))) {
            HudCombo_SetMessage(side, 4);
        }



        {
            s32 tbl[16] = { 0, 1, 2, 3, 0, 1, 2, 3, 0, 1, 2, 3, 0, 1, 2, 3 };
            s32 kindOfs[4] = { 0, 0, 1, 2 };
            s32 button;
            s32 kind;
            s32 pad;


            HudPrompt_SetActionHint(side, 0);

            if (({ __auto_type __r2l13 = (&pad); __auto_type __r2l14 = (&kind); __auto_type __r2l15 = (&button); __auto_type __r2l16 = (Port_HudFighter(side)); BtlCtrl_GetChangePrompt(__r2l16, __r2l15, __r2l14, __r2l13); })) {
                s32 n = button;

                button = tbl[button];
                button += kindOfs[kind] * 4;
                HudPrompt_SetButton(side, button, n / 4);


                if (kind==1) {
                    extern s32 BtlChar_TestFlag(void *, s32);
                    void * __ptr32 __uptr actor=BtlChar_FindBySide(Port_HudFighter(side));
                    if (actor && BtlChar_TestFlag(actor, 0xE7) && !BtlChar_TestFlag(actor, 0xE8))
                        HudPrompt_SetActionHint(side, 1);
                } else if (kind==2) {

                    HudPrompt_SetActionHint(side, 2);
                }


            } else if (Port_EsenciaButtonStruggle(Port_HudFighter(side)) &&
                       (BtlCtrl_TestFlagE6Pad1(Port_HudFighter(side)) || ({ __auto_type __r2l17 = (&pad); __auto_type __r2l18 = (Port_HudFighter(side)); BtlCtrl_TestFlagE6Pad(__r2l18, __r2l17); }))) {
                HudPrompt_SetButton(side, 1, 0);
                HudPrompt_SetActionHint(side, 1);

            } else if (BtlCtrl_TestFlagE6Pad1(Port_HudFighter(side))) {
                HudPrompt_SetButton(side, 12, 1);
            } else if (({ __auto_type __r2l19 = (&pad); __auto_type __r2l20 = (Port_HudFighter(side)); BtlCtrl_TestFlagE6Pad(__r2l20, __r2l19); })) {
                HudPrompt_SetButton(side, 12, pad);
            } else {
                HudPrompt_ClearButton(side);
            }
        }




        if (BtlCtrl_IsFlag9ERaised(Port_HudFighter(side))) {
            HudPrompt_AcceptCommand(side);
        } else {
            s32 buttons[4];
            s32 kinds[4];
            s32 kind;
            s32 idx;
            s32 count;
            s32 pad;

            if (({ __auto_type __r2l21 = (&idx); __auto_type __r2l22 = (&kind); __auto_type __r2l23 = (buttons); __auto_type __r2l24 = (Port_HudFighter(side)); BtlCtrl_GetTechPromptPad1(__r2l24, __r2l23, __r2l22, __r2l21); })) {
                if (kind == 3) {
                    kinds[0] = kind;
                    buttons[0] = 5;
                } else {
                    kinds[0] = kind;
                    buttons[0] = buttons[0] + 0x47;
                }
                if (kind == 1) {
                    idx = -1;
                }
                if (kind == 3) {
                    idx = -1;
                }
                ({ __auto_type __r2l25 = (idx); __auto_type __r2l26 = (kinds); __auto_type __r2l27 = (buttons); __auto_type __r2l28 = (Port_HudFighter(side)); __auto_type __r2l29 = (side); Port_HudPromptSetCommand(__r2l29, __r2l28, 1, __r2l27, __r2l26, __r2l25); });
            } else if (({ __auto_type __r2l30 = (&idx); __auto_type __r2l31 = (&pad); __auto_type __r2l32 = (&kind); __auto_type __r2l33 = (&count); __auto_type __r2l34 = (buttons); __auto_type __r2l35 = (Port_HudFighter(side)); BtlCtrl_GetSwitchPrompt(__r2l35, __r2l34, __r2l33, __r2l32, __r2l31, __r2l30); })) {
                s32 map[4] = { 3, 2, 1, 0 };

                for (i = count - 1; i >= 0; i--) {
                    buttons[i * 2] = buttons[i];
                }
                for (i = 0; i < count * 2 - 1; i++) {
                    if (i & 1) {
                        buttons[i] = 0x20;
                        kinds[i] = 2;
                    } else if ((u32)(buttons[i] - 0x10) < 4) {
                        buttons[i] = buttons[i] + pad * 4;
                        kinds[i] = 2;
                    } else if ((u32)buttons[i] < 0x10) {
                        kinds[i] = map[kind];
                    } else {
                        kinds[i] = 2;
                    }
                }
                ({ __auto_type __r2l36 = (kinds); __auto_type __r2l37 = (buttons); __auto_type __r2l38 = (count * 2 - 1); __auto_type __r2l39 = (Port_HudFighter(side)); __auto_type __r2l40 = (side); Port_HudPromptSetCommand(__r2l40, __r2l39, __r2l38, __r2l37, __r2l36, -1); });
            } else if (!(Battle_GetWork()->flags & 0x100)) {
                HudPrompt_ClearCommand(side);
            }
        }
        if (!(Battle_GetWork()->flags & 0x100)) {
            if (BtlCtrl_TestFlagE4(side)) {
                HudTeam_StartFlipNext(side);
            }
            if (BtlCtrl_TestFlagE5(side)) {
                HudTeam_StartFlipPrev(side);
            }
            v = BtlSide_CountAlive(side);
            HudTeam_SetReserveCount(side, v - (v > 0));
            ({ __auto_type __r2l41 = (BtlSide_GetSwitchGauge(side)); __auto_type __r2l42 = (side); HudTeam_SetSwitchGauge(__r2l42, __r2l41); });
            ({ __auto_type __r2l43 = (BtlSide_GetSwitchTargetHp(side)); __auto_type __r2l44 = (side); HudTeam_SetTargetHp(__r2l44, __r2l43); });
            ({ __auto_type __r2l45 = (BtlSide_GetSwitchTargetHpMax(side)); __auto_type __r2l46 = (side); HudTeam_SetTargetHpMax(__r2l46, __r2l45); });
            ({ __auto_type __r2l47 = (BtlSide_GetSwitchTarget(side)); __auto_type __r2l48 = (side); HudTeam_SetTarget(__r2l48, __r2l47); });
            v = BtlCtrl_IsSwitching(side);
            HudGauge_SetSwitching(side, v);
            HudTeam_SetSwitching(side, v);
        }
    }
    if (BtlCtrl_TestProgressFrameBit()) {
        HudNotice_Show(8);
    }
}





void Port_HudComboFeed(s32 side, s32 who) {
    s32 isNew, v;

    if (!(Battle_GetWork()->flags & 0x100)) {
        isNew = BtlSide_IsComboHitNew(who);
        if (isNew == 1) {
            v = BtlCtrl_GetClashCount(who);
            ({ __auto_type __r2l49 = (v != 0 ? v : BtlSide_GetComboHits(who)); __auto_type __r2l50 = (side); HudCombo_SetHits(__r2l50, __r2l49); });
        }
        if (BtlCtrl_GetOppUnkD50(who)) {
            v = BtlSide_GetComboDamage(who);
            if (v >= 0) {
                {extern void SetWideLabel(int,int,int,int);SetWideLabel(side,v,isNew,who);}
            }
        }
        if (!BtlSide_IsComboShown(who)) {
            HudCombo_SetHits(side, 0);
            HudCombo_SetDamage(side, -1, isNew);
        }
    }
    v = BtlCtrl_GetFlagDEtoE2(who);
    if (v >= 0) {
        Port_HudComboSetTechnique(side, who, v);
    }
    if (BtlCtrl_IsFlag6Raised(who)) {
        HudCombo_SetMessage(side, 1);
    }
    if (BtlCtrl_TestFlag71(who)) {
        HudCombo_SetMessage(side, 0);
    }
    if (BtlCtrl_IsFlag5RaisedInFight(who)) {
        HudCombo_SetMessage(side, 2);
    }
    if (BtlCtrl_TestFlagE3(who)) {
        HudCombo_SetMessage(side, 3);
    }
    if (BtlCtrl_IsFlag9CRaised(who)) {
        HudCombo_SetMessage(side, 4);
    }
}


void Hud_Reset(void) {
    HudGauge_Reset();

    HudGauge_ResetExtras();
    HudCombo_ResetParts();

    HudTeam_Reset();
    HudCombo_Reset();
    HudNotice_Reset();
    HudTimer_Reset();
    HudPrompt_Reset();
    Hud_ShowAll(0);
}


void Hud_SlideOut(f32 seconds) {
    HudGauge_SlideOut(seconds);
    HudTeam_SlideOut(seconds);
    HudTimer_SlideOut(seconds);
    HudPrompt_SlideOut(seconds);
    HudCombo_SlideOut(seconds);
}


void Hud_SlideIn(f32 seconds) {
    HudGauge_SlideIn(seconds);
    HudTeam_SlideIn(seconds);
    HudTimer_SlideIn(seconds);
    HudPrompt_SlideIn(seconds);
    HudCombo_SlideIn(seconds);
}




void Hud_Draw(void) {extern int DFActive(void),DFStoryHUD(void);if(DFStoryHUD())return;if(DFActive()){if(gHud)gHud->flags&=~1;return;}

    {extern void Port_EsenciaHudBegin(void); Port_EsenciaHudBegin();}

    Vu0Cur_ResetStack();
    Vu0Cur_LoadIdentity();
    HudGfx_SetEnv();

    Port_GsMarker(0x12);




    if (Battle_GetMode() == 7 && !Port_DemoHud()) {



        HudNode_Update(gHud->caption);
        HudNode_Draw(gHud->caption, 0);
    } else if (BtlGame_IsReplay()) {
        switch (gHud->replayMode) {
            case 0:
                if (gHud->flags & 0x01) {

                    if(Port_FightExtras()==0 && Port_Setting("mod_hud_style",1)==0) {

                    HudTeam_SelectSide(0);
                    HudNode_Update(gHud->team);
                    HudTeam_SelectSide(1);
                    HudNode_Update(gHud->team);

                    }

                }
                if (gHud->flags & 0x01) {
                    HudGfx_ClearAlpha();
                    HudGauge_SelectSide(0);
                    HudNode_Update(gHud->gauge);
                    HudGfx_ClearAlpha();
                    HudGauge_SelectSide(1);
                    HudNode_Update(gHud->gauge);
                } else {
                    HudNotice_ShowReplayMark(0);
                }
                if (gHud->flags & 0x02) {
                    HudNode_Update(gHud->timer);
                }
                if (gHud->flags & 0x10) {
                    HudPrompt_SelectSide(0);
                    HudNode_Update(gHud->prompt);
                    if (Battle_IsSplitScreen()) {
                        HudPrompt_SelectSide(1);
                        HudNode_Update(gHud->prompt);
                    }
                }
                if (gHud->flags & 0x08) {
                    HudCombo_SelectSide(0);
                    HudNode_Update(gHud->combo);
                    HudCombo_SelectSide(1);
                    HudNode_Update(gHud->combo);
                }
                if (gHud->flags & 0x04) {
                    HudNode_Update(gHud->notice);
                }
                HudNode_Update(gHud->caption);
                HudNode_Draw(gHud->caption, 0);
                break;
            case 1:
                if (gHud->flags & 0x01) {

                    if(Port_FightExtras()==0 && Port_Setting("mod_hud_style",1)==0) {

                    HudTeam_SelectSide(0);
                    HudNode_Update(gHud->team);
                    HudNode_Draw(gHud->team, 0);
                    HudTeam_SelectSide(1);
                    HudNode_Update(gHud->team);
                    HudNode_Draw(gHud->team, 0);

                    }

                }
                if (gHud->flags & 0x01) {

                  if (!Port_MultiHud() && Port_Setting("mod_hud_style",1)==0) {

                    HudGfx_ClearAlpha();
                    HudGauge_SelectSide(0);
                    HudNode_Update(gHud->gauge);
                    HudNode_Draw(gHud->gauge, 0);
                    HudGfx_ClearAlpha();
                    HudGauge_SelectSide(1);
                    HudNode_Update(gHud->gauge);
                    HudNode_Draw(gHud->gauge, 0);

                  }
                    HudGauge_DrawExtras();

                } else {
                    HudNotice_ShowReplayMark(0);
                }
                if (gHud->flags & 0x02) {
                    HudNode_Update(gHud->timer);
                    HudNode_Draw(gHud->timer, 0);
                }
                if (gHud->flags & 0x10) {
                    HudPrompt_SelectSide(0);
                    HudNode_Update(gHud->prompt);
                    HudNode_Draw(gHud->prompt, 0);
                    if (Battle_IsSplitScreen()) {
                        HudPrompt_SelectSide(1);
                        HudNode_Update(gHud->prompt);
                        HudNode_Draw(gHud->prompt, 0);
                    }
                    HudPrompt_DrawNames();
                }
                if (gHud->flags & 0x08) {

                    if (Port_MultiHud()) {
                        HudCombo_DrawParts(gHud->combo);
                    } else {

                    HudCombo_SelectSide(0);
                    HudNode_Update(gHud->combo);
                    HudNode_Draw(gHud->combo, 0);
                    HudCombo_SelectSide(1);
                    HudNode_Update(gHud->combo);
                    HudNode_Draw(gHud->combo, 0);
                    HudCombo_DrawText();

                    }

                }
                if (gHud->flags & 0x04) {
                    HudNode_Update(gHud->notice);
                    HudNode_Draw(gHud->notice, 0);
                }
                HudNode_Update(gHud->caption);
                break;
            case 2:
                if (gHud->flags & 0x01) {

                    if(Port_FightExtras()==0 && Port_Setting("mod_hud_style",1)==0) {

                    HudTeam_SelectSide(0);
                    HudNode_Update(gHud->team);
                    HudTeam_SelectSide(1);
                    HudNode_Update(gHud->team);

                    }

                }
                if (gHud->flags & 0x01) {
                    HudGfx_ClearAlpha();
                    HudGauge_SelectSide(0);
                    HudNode_Update(gHud->gauge);
                    HudGfx_ClearAlpha();
                    HudGauge_SelectSide(1);
                    HudNode_Update(gHud->gauge);
                } else {
                    HudNotice_ShowReplayMark(0);
                }
                if (gHud->flags & 0x02) {
                    HudNode_Update(gHud->timer);
                }
                if (gHud->flags & 0x10) {
                    HudPrompt_SelectSide(0);
                    HudNode_Update(gHud->prompt);
                    if (Battle_IsSplitScreen()) {
                        HudPrompt_SelectSide(1);
                        HudNode_Update(gHud->prompt);
                    }
                }
                if (gHud->flags & 0x08) {
                    HudCombo_SelectSide(0);
                    HudNode_Update(gHud->combo);
                    HudCombo_SelectSide(1);
                    HudNode_Update(gHud->combo);
                }
                if (gHud->flags & 0x04) {
                    HudNode_Update(gHud->notice);
                }
                HudNode_Update(gHud->caption);
                break;
        }
    } else {
        if (Battle_GetMode() != 1) {
            if (gHud->flags & 0x01) {

                    if(Port_FightExtras()==0 && Port_Setting("mod_hud_style",1)==0) {

                HudTeam_SelectSide(0);
                HudNode_Update(gHud->team);
                HudNode_Draw(gHud->team, 0);
                HudTeam_SelectSide(1);
                HudNode_Update(gHud->team);
                HudNode_Draw(gHud->team, 0);

                    }

            }
        }
        if (gHud->flags & 0x01) {

          if (!Port_MultiHud() && Port_Setting("mod_hud_style",1)==0) {

            HudGfx_ClearAlpha();
            HudGauge_SelectSide(0);
            HudNode_Update(gHud->gauge);
            HudNode_Draw(gHud->gauge, 0);
            HudGfx_ClearAlpha();
            HudGauge_SelectSide(1);
            HudNode_Update(gHud->gauge);
            HudNode_Draw(gHud->gauge, 0);

          }
            HudGauge_DrawExtras();

        }
        if (gHud->flags & 0x02) {
            HudNode_Update(gHud->timer);
            HudNode_Draw(gHud->timer, 0);
        }
        if (gHud->flags & 0x10) {
            HudPrompt_SelectSide(0);
            HudNode_Update(gHud->prompt);
            HudNode_Draw(gHud->prompt, 0);
            if (Battle_IsSplitScreen()) {
                HudPrompt_SelectSide(1);
                HudNode_Update(gHud->prompt);
                HudNode_Draw(gHud->prompt, 0);
            }
            HudPrompt_DrawNames();
        }
        if (gHud->flags & 0x08) {

            if (Port_MultiHud()) {
                HudCombo_DrawParts(gHud->combo);
            } else {

            HudCombo_SelectSide(0);
            HudNode_Update(gHud->combo);
            HudNode_Draw(gHud->combo, 0);
            HudCombo_SelectSide(1);
            HudNode_Update(gHud->combo);
            HudNode_Draw(gHud->combo, 0);
            HudCombo_DrawText();

            }

        }
        if (gHud->flags & 0x04) {
            HudNode_Update(gHud->notice);
            HudNode_Draw(gHud->notice, 0);
        }
    }

    {
        extern void PortTbo_SparSign(void);

        PortTbo_SparSign();
    }

    Hud_ClearTexMarks();
}
