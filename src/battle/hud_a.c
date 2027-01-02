#include "common.h"
#include "battle/hud_a.h"
#ifdef PORT
#include <stdio.h>
#endif
#include "battle/battle.h"
#include "sys/heap.h"

/*
 * Battle HUD manager. Source range 0x2187E0-0x219EB0.
 *
 * Owns the seven HUD parts (see battle/hud_a.h), copies the fighters' state into them once per frame
 * (Hud_PreUpdate, from BtlGame_PreUpdate) and updates / draws their node trees (Hud_Draw, from BtlGame_Draw).
 */

typedef f32 HudMtx[4][4];

/* Local view of gCommonRes: the word at +0x28 is the file that holds the five HUD sprite sheets. */
typedef struct HudCommonRes {
    /* 0x00 */ u8 unk0[0x28];
    /* 0x28 */ u32 *hudFile; /* [1], [2], [3], [4], [5]: byte offsets of the sheets */
} HudCommonRes;

extern HudCommonRes *gCommonRes;

/* The manager; NULL outside a battle. Defined here: this object's .sdata (0x2FEB3C). */
Hud *gHud = NULL;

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
extern s32 BtlGame_IsReplay(void); /* returns gBtlGameReplayActive */

/* The by-side queries of btl_tech_a.c / btl_capi_b.c. */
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

/* Gauge part (0x21C0E0..0x2224C8 and on). */
extern void HudGauge_Init(HudNode **out, HudRes *res); /* init */
extern void HudGauge_Term(void);                       /* term */
extern void HudGauge_Reset(void);                       /* reset */
extern void HudGauge_SelectSide(s32 side);                   /* select the side to update / draw */
extern void HudGfx_ClearAlpha(void);
extern void HudGauge_SetHp(s32 side, s32 hp);
extern void HudGauge_SetKi(s32 side, s32 ki);
extern void HudGauge_SetKiReserve(s32 side, s32 value);
extern void HudGauge_SetStatIcons(s32 side, s32 mask, s32 up);  /* stat modifier icons: which of 4, and which are raises */
extern void HudGauge_SetBlast(s32 side, s32 blast);
extern void HudGauge_SetMaxPower(s32 side, s32 maxPower);
extern void HudGauge_SetFighter(s32 side, void *obj);
extern void HudGauge_ShakeHp(s32 side, u16 count, u16 amp);
extern void HudGauge_ShakeKi(s32 side, u16 count, u16 amp);
extern void HudGauge_SlideOut(f32 seconds);
extern void HudGauge_SlideIn(f32 seconds);
extern void HudGauge_SetSwitching(s32 side, s32 switching);
/* Timer part. */
extern void HudTimer_Init(HudNode **out, HudRes *res);
extern void HudTimer_Term(void);
extern void HudTimer_Reset(void);
extern void HudTimer_SetTime(s32 timeLeft);
extern void HudTimer_SetCount(s32 count);
extern void HudTimer_SlideOut(f32 seconds);
extern void HudTimer_SlideIn(f32 seconds);
/* Notice part. */
extern void HudNotice_Init(HudNode **out, HudRes *res);
extern void HudNotice_Term(void);
extern void HudNotice_Reset(void);
extern void HudNotice_ShowReplayMark(s32 on);
extern void HudNotice_Show(s32 id);
/* Combo part. */
extern void HudCombo_Init(HudNode **out, HudRes *res);
extern void HudCombo_Term(void);
extern void HudCombo_Reset(void);
extern void HudCombo_SelectSide(s32 side);                    /* select the side */
extern void HudCombo_SetHits(s32 side, s32 hits);
extern void HudCombo_SetDamage(s32 side, s32 damage, s32 isNew);
#ifdef PORT
extern void Port_HudComboSetTechnique(s32 side, s32 actor, s32 entry);
#else
extern void HudCombo_SetText(s32 side, s32 value);
#endif
extern void HudCombo_SetMessage(s32 side, s32 message);
extern void HudCombo_SlideOut(f32 seconds);
extern void HudCombo_SlideIn(f32 seconds);
extern void HudCombo_DrawText(void);
/* Prompt part. */
extern void HudPrompt_Init(HudNode **out, HudRes *res);
extern void HudPrompt_Term(void);
extern void HudPrompt_Reset(void);
extern void HudPrompt_SelectSide(s32 side);                    /* select the side */
extern void HudPrompt_SetButton(s32 side, s32 button, s32 arg);
#ifdef PORT
extern void HudPrompt_SetActionHint(s32 side, s32 active);
extern int Port_ClashSquare(void), Port_NetActive(void), Port_NetMe(void); /* port/src/gs */

extern void *BtlChar_FindBySide(s32);
static int Port_EsenciaButtonStruggle(s32 actor) {
    extern int Port_Setting(const char *, int);
    extern int Port_TargetHuman(s32);
    extern s32 BtlAct_GetCurrent(void *);
    void *fighter;
    s32 action;

    if (Port_NetActive() || !Port_Setting("mod_clash_buttons",0) || !Port_TargetHuman(actor)) return 0;
    fighter=BtlChar_FindBySide(actor);
    if (!fighter) return 0;
    action=BtlAct_GetCurrent(fighter);
    return action==0xFA || (action>=0x130 && action<=0x132);
}
extern int Port_DemoHud(void); /* port/src/plat_stub.c */
extern void HudGauge_DrawExtras(void), HudGauge_ResetExtras(void); /* hud_b.c */
extern int Port_FightExtras(void);
extern int Port_Setting(const char*,int);
extern s32 Port_MultiHud(void); /* hud_b.c: a split screen with more than two fighters (each part its own HUD) */
extern void HudCombo_DrawParts(HudNode *root), HudCombo_ResetParts(void); /* hud_c_b.c */
#endif
#ifdef PORT
extern void Port_HudPromptSetCommand(s32 side, s32 actor, s32 count, s32 *buttons, s32 *kinds, s32 idx);
#define HUD_SET_COMMAND(side, count, buttons, kinds, idx) \
    Port_HudPromptSetCommand(side, HUD_WHO(side), count, buttons, kinds, idx)
#else
extern void HudPrompt_SetCommand(s32 side, s32 count, s32 *buttons, s32 *kinds, s32 idx);
#define HUD_SET_COMMAND HudPrompt_SetCommand
#endif
extern void HudPrompt_ClearCommand(s32 side);
extern void HudPrompt_AcceptCommand(s32 side);
extern void HudPrompt_ClearButton(s32 side);
extern void HudPrompt_SlideOut(f32 seconds);
extern void HudPrompt_SlideIn(f32 seconds);
extern void HudPrompt_DrawNames(void);
extern void HudGfx_SetEnv(void);

#ifdef PORT
/* Round 126 (crash in the auto battles: something wrote over a sheet's header): the headers as Hud_Init left them. A
   damaged one is noted, with what it holds, and its marks are left alone (no writing over what may now be another's
   memory); the fight goes on. */
static HudRes *sHudResKeep[HUD_RES_COUNT];
static HudRes sHudHeadKeep[HUD_RES_COUNT];
static void hud_res_keep(void) {
    int i;
    for (i = 0; i < HUD_RES_COUNT; i++) { sHudResKeep[i] = gHud->res[i]; sHudHeadKeep[i] = *gHud->res[i]; }
}
static int hud_res_ok(int i) {
    static int sSaid;
    HudRes *r = sHudResKeep[i];
    if (r == NULL) return 1;
    if (gHud->res[i] == r && r->texCount == sHudHeadKeep[i].texCount && r->tex == sHudHeadKeep[i].tex) return 1;
    if (sSaid < 8) { sSaid++; fprintf(stderr, "bt3: hud: sheet %d damaged (at %p, was %p; count %d, was %d; textures %p, were %p)\n", i, (void *)gHud->res[i], (void *)r, (int)r->texCount, (int)sHudHeadKeep[i].texCount, (void *)r->tex, (void *)sHudHeadKeep[i].tex); }
    return 0;
}
#endif

/* Clears the mark of every texture entry of the five sheets. */
void Hud_ClearTexMarks(void) {
    s32 i;
    s32 j;

    for (i = 0; i < HUD_RES_COUNT; i++) {
        s32 n;

#ifdef PORT
        if (!hud_res_ok(i)) continue;
#endif
        n = gHud->res[i]->texCount;
        for (j = 0; j < n; j++) {
            HudTex *t = &gHud->res[i]->tex[j];

            t->mark = 0;
        }
    }
}

/* Calls the update callback of a node and of all nodes under it. */
void HudNode_Update(HudNode *node) {
    u32 i;

    if (node->update != NULL) {
        node->update(node);
    }
    for (i = 0; i < node->childCount; i++) {
        HudNode_Update(node->children[i]);
    }
}

/* Draws a node tree. The node's position and rotation are multiplied into the current VU0 matrix; with `mirror`
   (or HUD_NODE_MIRROR, inherited by the children) the draw callback runs under x' = 511 - x. */
#ifdef PORT
/* Widescreen on PC: tells the renderer where the 2D pieces that follow belong (port/src/gs_marker.c). */
#define PORT_2D_LEFT 0x10
#define PORT_2D_RIGHT 0x11
#define PORT_2D_CENTER 0x12
#define PORT_2D_END 0x13
#define PORT_2D_BY_POS 0x14
#define PORT_2D_NOTICE 0x18
extern void Port_GsMarker(s32 effect);
#endif

void HudNode_Draw(HudNode *node, s32 mirror) {
    f32 pos[4];
    HudMtx m;
    HudMtx flip;
    u32 i;

    if (node->flags & HUD_NODE_HIDDEN) {
        return;
    }
#ifdef PORT
    if (node == gHud->timer) {
        Port_GsMarker(PORT_2D_CENTER);
    }
    if (node == gHud->notice) {
        Port_GsMarker(PORT_2D_NOTICE); /* the announcement's word, mask, streak and fragments share one scale */
    }
    if (node == gHud->caption) {
        Port_GsMarker(PORT_2D_BY_POS); /* captions (technique names) appear on either side: the side they are on */
    }
#endif
    Vu0Cur_Push();
    pos[0] = node->x + node->ofsX;
    pos[1] = node->y + node->ofsY;
    pos[2] = 0.0f;
    pos[3] = 1.0f;
    Mtx_StoreIdentity(m);
    Mtx_Translate(m, m, pos);
    Vu0Cur_MulMtx(m);
    Mtx_StoreIdentity(m);
    Mtx_RotateZ(m, m, node->rot);
    Vu0Cur_MulMtx(m);
    if (node->draw != NULL) {
        Vu0Cur_Push();
        if (mirror || (node->flags & HUD_NODE_MIRROR)) {
            Mtx_StoreIdentity(flip);
            flip[0][0] = -1.0f;
            flip[3][0] = 511.0f;
            Vu0Cur_MulMtxRev(flip);
        }
        node->draw(node);
        Vu0Cur_Pop();
    }
    for (i = 0; i < node->childCount; i++) {
        HudNode_Draw(node->children[i], (mirror || (node->flags & HUD_NODE_MIRROR)) ? 1 : 0);
    }
    Vu0Cur_Pop();
#ifdef PORT
    if (node == gHud->notice) {
        Port_GsMarker(PORT_2D_CENTER);
    }
#endif
}

/* Sets how a replay shows the HUD (see Hud_Draw). */
void Hud_SetReplayMode(s32 mode) {
    gHud->replayMode = mode;
}

/* Shows or hides all five switchable parts. */
void Hud_ShowAll(s32 on) {
    gHud->showGauges = on;
    gHud->showTimer = on;
    gHud->showNotice = on;
    gHud->showCombo = on;
    gHud->showPrompt = on;
}

/* Shows or hides the gauges and the team panel. */
void Hud_ShowGauges(s32 on) {
    gHud->showGauges = on;
}

/* Shows or hides the timer. */
void Hud_ShowTimer(s32 on) {
    gHud->showTimer = on;
}

/* Shows or hides the notice part. */
void Hud_ShowNotice(s32 on) {
    gHud->showNotice = on;
}

/* Shows or hides the combo counter. */
void Hud_ShowCombo(s32 on) {
    gHud->showCombo = on;
}

/* Shows or hides the button prompts. */
void Hud_ShowPrompt(s32 on) {
    gHud->showPrompt = on;
}

/* Battle start: allocates the manager, relocates the five sprite sheets of the common HUD file and builds the
   seven parts. */
void Hud_Init(void) {
    u32 *file;

    gHud = Heap_Alloc(sizeof(Hud), 0x20, 0, 2);
    memset(gHud, 0, sizeof(Hud));
    file = gCommonRes->hudFile;
    gHud->res[0] = (HudRes *)((u8 *)file + ((file[1] >> 2) << 2));
    Res_RelocateOffsets(&gHud->res[0], gHud->res[0], gHud->res[0]);
    gHud->res[3] = (HudRes *)((u8 *)file + ((file[2] >> 2) << 2));
    Res_RelocateOffsets(&gHud->res[3], gHud->res[3], gHud->res[3]);
    gHud->res[1] = (HudRes *)((u8 *)file + ((file[4] >> 2) << 2));
    Res_RelocateOffsets(&gHud->res[1], gHud->res[1], gHud->res[1]);
    gHud->res[2] = (HudRes *)((u8 *)file + ((file[5] >> 2) << 2));
    Res_RelocateOffsets(&gHud->res[2], gHud->res[2], gHud->res[2]);
    gHud->res[4] = (HudRes *)((u8 *)file + ((file[3] >> 2) << 2));
    Res_RelocateOffsets(&gHud->res[4], gHud->res[4], gHud->res[4]);
#ifdef PORT
    hud_res_keep();
#endif
    HudGauge_Init(&gHud->gauge, gHud->res[0]);
    HudTimer_Init(&gHud->timer, gHud->res[0]);
    HudTeam_Init(&gHud->team, gHud->res[0]);
    HudNotice_Init(&gHud->notice, gHud->res[1]);
    HudCombo_Init(&gHud->combo, gHud->res[2]);
    HudPrompt_Init(&gHud->prompt, gHud->res[3]);
    HudCaption_Init(&gHud->caption, gHud->res[4]);
}

/* Battle end: frees the parts and the manager. */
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

/* Once per frame, before the fighters update: hands the fighters' state to the parts.
   Per side: health, ki, the +0x2C parameter (0 unless flag 0xBE), the four stat modifiers as two masks (which
   are not zero, which are positive; bit order StatMod0, 3, 1, 2), blast stock, max power, the fighter object;
   the combo counter (new hit: the clash count if there is one, else the combo hits) and combo damage, which
   also shakes the OTHER side's gauge (0x21FA38: 15 / 3 from 9999 damage, 10 / 2 from 1000, else 5 / 2);
   five event messages for the combo part; the button prompt; and the team panel's values.
   Everything that starts an animation is skipped while BATTLE_FLAG_PAUSE is set. */
#ifdef PORT
/* More than two fighters: the fighter a side's gauge shows (btl_char_flag_opp.c, Port_HudFighter): the player's (or
   the one it watches) and the player's target. The side otherwise. */
extern s32 Port_HudFighter(s32 side);
#define HUD_WHO(side) Port_HudFighter(side)
#else
#define HUD_WHO(side) (side)
#endif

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

        HudGauge_SetHp(side, BtlSide_GetHp(HUD_WHO(side)));
        HudGauge_SetKi(side, BtlSide_GetKi(HUD_WHO(side)));
        v = BtlSide_GetParamUnk2C(HUD_WHO(side));
        if (BtlSide_TestFlagBE(HUD_WHO(side))) {
            HudGauge_SetKiReserve(side, v);
        } else {
            HudGauge_SetKiReserve(side, 0);
        }
        mask = 0;
        up = 0;
        for (i = 0; i < 4; i++) {
            switch (i) {
                case 0:
                    v = BtlCtrl_GetStatMod0(HUD_WHO(side));
                    break;
                case 1:
                    v = BtlCtrl_GetStatMod3(HUD_WHO(side));
                    break;
                case 2:
                    v = BtlCtrl_GetStatMod1(HUD_WHO(side));
                    break;
                case 3:
                    v = BtlCtrl_GetStatMod2(HUD_WHO(side));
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
        HudGauge_SetBlast(side, BtlSide_GetBlast(HUD_WHO(side)));
        HudGauge_SetMaxPower(side, BtlSide_GetMaxPower(HUD_WHO(side)));
        HudGauge_SetFighter(side, BtlCtrl_GetObj(HUD_WHO(side)));
        if (!(Battle_GetWork()->flags & BATTLE_FLAG_PAUSE)) {
            isNew = BtlSide_IsComboHitNew(HUD_WHO(side));
            if (isNew == 1) {
                v = BtlCtrl_GetClashCount(HUD_WHO(side));
                if (v != 0) {
                    HudCombo_SetHits(side, v);
                } else {
                    HudCombo_SetHits(side, BtlSide_GetComboHits(HUD_WHO(side)));
                }
            }
            if (BtlCtrl_GetOppUnkD50(HUD_WHO(side))) {
                v = BtlSide_GetComboDamage(HUD_WHO(side));
                if (v >= 0) {
                    HudCombo_SetDamage(side, v, isNew);
                }
                if (v >= 9999) {
                    HudGauge_ShakeHp(side == 0, 15, 3);
                } else if (v >= 1000) {
                    HudGauge_ShakeHp(side == 0, 10, 2);
                } else {
                    HudGauge_ShakeHp(side == 0, 5, 2);
                }
            }
            if (!BtlSide_IsComboShown(HUD_WHO(side))) {
                HudCombo_SetHits(side, 0);
                HudCombo_SetDamage(side, -1, isNew);
            }
        }
        {
            s32 actor = HUD_WHO(side);
            v = BtlCtrl_GetFlagDEtoE2(actor);
            if (v >= 0) {
#ifdef PORT
                Port_HudComboSetTechnique(side, actor, v);
#else
                HudCombo_SetText(side, v);
#endif
            }
        }
        if (BtlCtrl_IsFlag6Raised(HUD_WHO(side))) {
            HudCombo_SetMessage(side, 1);
            HudGauge_ShakeKi(side, 8, 2);
        }
        if (BtlCtrl_TestFlag71(HUD_WHO(side))) {
            HudCombo_SetMessage(side, 0);
        }
        if (BtlCtrl_IsFlag5RaisedInFight(HUD_WHO(side))) {
            HudCombo_SetMessage(side, 2);
        }
        if (BtlCtrl_TestFlagE3(HUD_WHO(side))) {
            HudCombo_SetMessage(side, 3);
        }
        if (BtlCtrl_IsFlag9CRaised(HUD_WHO(side))) {
            HudCombo_SetMessage(side, 4);
        }
        /* Single button prompt (flags 0xE7..0xEC through BtlCtrl_GetChangePrompt, else flag 0xE6). The icon
           number is remapped through tbl (identity within each group of four) and moved by kindOfs[kind]
           groups; the third argument is the icon's group. */
        {
            s32 tbl[16] = { 0, 1, 2, 3, 0, 1, 2, 3, 0, 1, 2, 3, 0, 1, 2, 3 };
            s32 kindOfs[4] = { 0, 0, 1, 2 };
            s32 button;
            s32 kind;
            s32 pad;

#ifdef PORT
            HudPrompt_SetActionHint(side, 0);
#endif
            if (BtlCtrl_GetChangePrompt(HUD_WHO(side), &button, &kind, &pad)) {
                s32 n = button;

                button = tbl[button];
                button += kindOfs[kind] * 4;
                HudPrompt_SetButton(side, button, n / 4);
#ifdef PORT
                /* The exhausted recovery action also mashes its configured button. */
                if (kind==1) {
                    extern s32 BtlChar_TestFlag(void *, s32);
                    void *actor=BtlChar_FindBySide(HUD_WHO(side));
                    if (actor && BtlChar_TestFlag(actor, 0xE7) && !BtlChar_TestFlag(actor, 0xE8))
                        HudPrompt_SetActionHint(side, 1);
                } else if (kind==2) {
                    // Clash C scores the timing of a single requested face button.
                    HudPrompt_SetActionHint(side, 2);
                }
#endif
#ifdef PORT
            } else if (Port_EsenciaButtonStruggle(HUD_WHO(side)) &&
                       (BtlCtrl_TestFlagE6Pad1(HUD_WHO(side)) || BtlCtrl_TestFlagE6Pad(HUD_WHO(side), &pad))) {
                HudPrompt_SetButton(side, 1, 0);
                HudPrompt_SetActionHint(side, 1);
#endif
            } else if (BtlCtrl_TestFlagE6Pad1(HUD_WHO(side))) {
                HudPrompt_SetButton(side, 12, 1);
            } else if (BtlCtrl_TestFlagE6Pad(HUD_WHO(side), &pad)) {
                HudPrompt_SetButton(side, 12, pad);
            } else {
                HudPrompt_ClearButton(side);
            }
        }
        /* Technique prompt: a row of icons (buttons[]) with a kind per icon (kinds[]). On pad status 1 it is
           one icon: 5 for kind 3, else the row + 0x47. Otherwise the 1 or 2 button icons are spread to the
           even slots with icon 0x20 (kind 2) between them; icons 0x10..0x13 are moved by 4 * pad status, and
           icons below 0x10 get the kind map[kind]. */
        if (BtlCtrl_IsFlag9ERaised(HUD_WHO(side))) {
            HudPrompt_AcceptCommand(side);
        } else {
            s32 buttons[4];
            s32 kinds[4];
            s32 kind;
            s32 idx;
            s32 count;
            s32 pad;

            if (BtlCtrl_GetTechPromptPad1(HUD_WHO(side), buttons, &kind, &idx)) {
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
                HUD_SET_COMMAND(side, 1, buttons, kinds, idx);
            } else if (BtlCtrl_GetSwitchPrompt(HUD_WHO(side), buttons, &count, &kind, &pad, &idx)) {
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
                HUD_SET_COMMAND(side, count * 2 - 1, buttons, kinds, -1);
            } else if (!(Battle_GetWork()->flags & BATTLE_FLAG_PAUSE)) {
                HudPrompt_ClearCommand(side);
            }
        }
        if (!(Battle_GetWork()->flags & BATTLE_FLAG_PAUSE)) {
            if (BtlCtrl_TestFlagE4(side)) {
                HudTeam_StartFlipNext(side);
            }
            if (BtlCtrl_TestFlagE5(side)) {
                HudTeam_StartFlipPrev(side);
            }
            v = BtlSide_CountAlive(side);
            HudTeam_SetReserveCount(side, v - (v > 0));
            HudTeam_SetSwitchGauge(side, BtlSide_GetSwitchGauge(side));
            HudTeam_SetTargetHp(side, BtlSide_GetSwitchTargetHp(side));
            HudTeam_SetTargetHpMax(side, BtlSide_GetSwitchTargetHpMax(side));
            HudTeam_SetTarget(side, BtlSide_GetSwitchTarget(side));
            v = BtlCtrl_IsSwitching(side);
            HudGauge_SetSwitching(side, v);
            HudTeam_SetSwitching(side, v);
        }
    }
    if (BtlCtrl_TestProgressFrameBit()) {
        HudNotice_Show(8);
    }
}

/* Round reset: resets the parts and hides them all. */
#ifdef PORT
/* A split screen part's counter (hud_c_b.c, HudCombo_DrawParts): side `side` of the combo part is fed fighter
   `who`'s combo as Hud_PreUpdate feeds a side its own (hits, damage, the technique name, the messages). */
void Port_HudComboFeed(s32 side, s32 who) {
    s32 isNew, v;

    if (!(Battle_GetWork()->flags & BATTLE_FLAG_PAUSE)) {
        isNew = BtlSide_IsComboHitNew(who);
        if (isNew == 1) {
            v = BtlCtrl_GetClashCount(who);
            HudCombo_SetHits(side, v != 0 ? v : BtlSide_GetComboHits(who));
        }
        if (BtlCtrl_GetOppUnkD50(who)) {
            v = BtlSide_GetComboDamage(who);
            if (v >= 0) {
                HudCombo_SetDamage(side, v, isNew);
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
#endif

void Hud_Reset(void) {
    HudGauge_Reset();
#ifdef PORT
    HudGauge_ResetExtras();
    HudCombo_ResetParts();
#endif
    HudTeam_Reset();
    HudCombo_Reset();
    HudNotice_Reset();
    HudTimer_Reset();
    HudPrompt_Reset();
    Hud_ShowAll(0);
}

/* Moves the gauges, team panel, timer, prompts and combo counter off the screen over `seconds`. */
void Hud_SlideOut(f32 seconds) {
    HudGauge_SlideOut(seconds);
    HudTeam_SlideOut(seconds);
    HudTimer_SlideOut(seconds);
    HudPrompt_SlideOut(seconds);
    HudCombo_SlideOut(seconds);
}

/* Brings them back over `seconds`. */
void Hud_SlideIn(f32 seconds) {
    HudGauge_SlideIn(seconds);
    HudTeam_SlideIn(seconds);
    HudTimer_SlideIn(seconds);
    HudPrompt_SlideIn(seconds);
    HudCombo_SlideIn(seconds);
}

/* Updates and draws the parts that are switched on. Mode 7 shows only the caption part. While a replay is played
   gHud->replayMode picks what happens: 0 updates everything and draws only the caption part, 1 draws everything
   but the caption part, 2 only updates. */
void Hud_Draw(void) {
#ifdef PORT
    {extern void Port_EsenciaHudBegin(void); Port_EsenciaHudBegin();}
#endif
    Vu0Cur_ResetStack();
    Vu0Cur_LoadIdentity();
    HudGfx_SetEnv();
#ifdef PORT
    Port_GsMarker(PORT_2D_CENTER);
#endif
#ifdef PORT
    /* (BT3_DEMO_HUD=1, testing: the attract demo shows the fight HUD, so that a run without a pad has gauges to
       look at) */
    if (Battle_GetMode() == 7 && !Port_DemoHud()) {
#else
    if (Battle_GetMode() == 7) {
#endif
        HudNode_Update(gHud->caption);
        HudNode_Draw(gHud->caption, 0);
    } else if (BtlGame_IsReplay()) {
        switch (gHud->replayMode) {
            case 0:
                if (gHud->flags & HUD_SHOW_GAUGES) {
#ifdef PORT
                    if(Port_FightExtras()==0 && Port_Setting("mod_hud_style",1)==0) {
#endif
                    HudTeam_SelectSide(0);
                    HudNode_Update(gHud->team);
                    HudTeam_SelectSide(1);
                    HudNode_Update(gHud->team);
#ifdef PORT
                    }
#endif
                }
                if (gHud->flags & HUD_SHOW_GAUGES) {
                    HudGfx_ClearAlpha();
                    HudGauge_SelectSide(0);
                    HudNode_Update(gHud->gauge);
                    HudGfx_ClearAlpha();
                    HudGauge_SelectSide(1);
                    HudNode_Update(gHud->gauge);
                } else {
                    HudNotice_ShowReplayMark(0);
                }
                if (gHud->flags & HUD_SHOW_TIMER) {
                    HudNode_Update(gHud->timer);
                }
                if (gHud->flags & HUD_SHOW_PROMPT) {
                    HudPrompt_SelectSide(0);
                    HudNode_Update(gHud->prompt);
                    if (Battle_IsSplitScreen()) {
                        HudPrompt_SelectSide(1);
                        HudNode_Update(gHud->prompt);
                    }
                }
                if (gHud->flags & HUD_SHOW_COMBO) {
                    HudCombo_SelectSide(0);
                    HudNode_Update(gHud->combo);
                    HudCombo_SelectSide(1);
                    HudNode_Update(gHud->combo);
                }
                if (gHud->flags & HUD_SHOW_NOTICE) {
                    HudNode_Update(gHud->notice);
                }
                HudNode_Update(gHud->caption);
                HudNode_Draw(gHud->caption, 0);
                break;
            case 1:
                if (gHud->flags & HUD_SHOW_GAUGES) {
#ifdef PORT
                    if(Port_FightExtras()==0 && Port_Setting("mod_hud_style",1)==0) {
#endif
                    HudTeam_SelectSide(0);
                    HudNode_Update(gHud->team);
                    HudNode_Draw(gHud->team, 0);
                    HudTeam_SelectSide(1);
                    HudNode_Update(gHud->team);
                    HudNode_Draw(gHud->team, 0);
#ifdef PORT
                    }
#endif
                }
                if (gHud->flags & HUD_SHOW_GAUGES) {
#ifdef PORT
                  if (!Port_MultiHud() && Port_Setting("mod_hud_style",1)==0) { /* (each part of a split screen has its own: hud_b.c) */
#endif
                    HudGfx_ClearAlpha();
                    HudGauge_SelectSide(0);
                    HudNode_Update(gHud->gauge);
                    HudNode_Draw(gHud->gauge, 0);
                    HudGfx_ClearAlpha();
                    HudGauge_SelectSide(1);
                    HudNode_Update(gHud->gauge);
                    HudNode_Draw(gHud->gauge, 0);
#ifdef PORT
                  }
                    HudGauge_DrawExtras(); /* (the fighters past the two sides: hud_b.c) */
#endif
                } else {
                    HudNotice_ShowReplayMark(0);
                }
                if (gHud->flags & HUD_SHOW_TIMER) {
                    HudNode_Update(gHud->timer);
                    HudNode_Draw(gHud->timer, 0);
                }
                if (gHud->flags & HUD_SHOW_PROMPT) {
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
                if (gHud->flags & HUD_SHOW_COMBO) {
#ifdef PORT
                    if (Port_MultiHud()) { /* (each part of a split screen its own: hud_c_b.c) */
                        HudCombo_DrawParts(gHud->combo);
                    } else {
#endif
                    HudCombo_SelectSide(0);
                    HudNode_Update(gHud->combo);
                    HudNode_Draw(gHud->combo, 0);
                    HudCombo_SelectSide(1);
                    HudNode_Update(gHud->combo);
                    HudNode_Draw(gHud->combo, 0);
                    HudCombo_DrawText();
#ifdef PORT
                    }
#endif
                }
                if (gHud->flags & HUD_SHOW_NOTICE) {
                    HudNode_Update(gHud->notice);
                    HudNode_Draw(gHud->notice, 0);
                }
                HudNode_Update(gHud->caption);
                break;
            case 2:
                if (gHud->flags & HUD_SHOW_GAUGES) {
#ifdef PORT
                    if(Port_FightExtras()==0 && Port_Setting("mod_hud_style",1)==0) {
#endif
                    HudTeam_SelectSide(0);
                    HudNode_Update(gHud->team);
                    HudTeam_SelectSide(1);
                    HudNode_Update(gHud->team);
#ifdef PORT
                    }
#endif
                }
                if (gHud->flags & HUD_SHOW_GAUGES) {
                    HudGfx_ClearAlpha();
                    HudGauge_SelectSide(0);
                    HudNode_Update(gHud->gauge);
                    HudGfx_ClearAlpha();
                    HudGauge_SelectSide(1);
                    HudNode_Update(gHud->gauge);
                } else {
                    HudNotice_ShowReplayMark(0);
                }
                if (gHud->flags & HUD_SHOW_TIMER) {
                    HudNode_Update(gHud->timer);
                }
                if (gHud->flags & HUD_SHOW_PROMPT) {
                    HudPrompt_SelectSide(0);
                    HudNode_Update(gHud->prompt);
                    if (Battle_IsSplitScreen()) {
                        HudPrompt_SelectSide(1);
                        HudNode_Update(gHud->prompt);
                    }
                }
                if (gHud->flags & HUD_SHOW_COMBO) {
                    HudCombo_SelectSide(0);
                    HudNode_Update(gHud->combo);
                    HudCombo_SelectSide(1);
                    HudNode_Update(gHud->combo);
                }
                if (gHud->flags & HUD_SHOW_NOTICE) {
                    HudNode_Update(gHud->notice);
                }
                HudNode_Update(gHud->caption);
                break;
        }
    } else {
        if (Battle_GetMode() != 1) {
            if (gHud->flags & HUD_SHOW_GAUGES) {
#ifdef PORT
                    if(Port_FightExtras()==0 && Port_Setting("mod_hud_style",1)==0) {
#endif
                HudTeam_SelectSide(0);
                HudNode_Update(gHud->team);
                HudNode_Draw(gHud->team, 0);
                HudTeam_SelectSide(1);
                HudNode_Update(gHud->team);
                HudNode_Draw(gHud->team, 0);
#ifdef PORT
                    }
#endif
            }
        }
        if (gHud->flags & HUD_SHOW_GAUGES) {
#ifdef PORT
          if (!Port_MultiHud() && Port_Setting("mod_hud_style",1)==0) { /* (each part of a split screen has its own: hud_b.c) */
#endif
            HudGfx_ClearAlpha();
            HudGauge_SelectSide(0);
            HudNode_Update(gHud->gauge);
            HudNode_Draw(gHud->gauge, 0);
            HudGfx_ClearAlpha();
            HudGauge_SelectSide(1);
            HudNode_Update(gHud->gauge);
            HudNode_Draw(gHud->gauge, 0);
#ifdef PORT
          }
            HudGauge_DrawExtras(); /* (the fighters past the two sides: hud_b.c) */
#endif
        }
        if (gHud->flags & HUD_SHOW_TIMER) {
            HudNode_Update(gHud->timer);
            HudNode_Draw(gHud->timer, 0);
        }
        if (gHud->flags & HUD_SHOW_PROMPT) {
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
        if (gHud->flags & HUD_SHOW_COMBO) {
#ifdef PORT
            if (Port_MultiHud()) { /* (each part of a split screen its own: hud_c_b.c) */
                HudCombo_DrawParts(gHud->combo);
            } else {
#endif
            HudCombo_SelectSide(0);
            HudNode_Update(gHud->combo);
            HudNode_Draw(gHud->combo, 0);
            HudCombo_SelectSide(1);
            HudNode_Update(gHud->combo);
            HudNode_Draw(gHud->combo, 0);
            HudCombo_DrawText();
#ifdef PORT
            }
#endif
        }
        if (gHud->flags & HUD_SHOW_NOTICE) {
            HudNode_Update(gHud->notice);
            HudNode_Draw(gHud->notice, 0);
        }
    }
#ifdef PORT
    {
        extern void PortTbo_SparSign(void); /* menu/port_tbo.c: Train While Waiting's sign over its sparring fight */

        PortTbo_SparSign();
    }
#endif
    Hud_ClearTexMarks();
}
