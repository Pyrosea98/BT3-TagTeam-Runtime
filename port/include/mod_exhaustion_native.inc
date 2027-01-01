#include "ai_pure_r64.h" /* rounds 64-69: pure helpers */
#include "ai_r113.h" /* round 113: Hit / Dyspo steps, their HUD, form wear fatigue */
/* Native Form Exhaustion & Ki Fatigue System.
   Applies passive Ki drain to hyper-tension forms (SSJ3, Hyper-Divine/UI, 100% Muscular, Golden, Giant Oozarus)
   and triggers progressive/probabilistic down-transformation when reaching 0 Ki on hard knockdown.
   Supports both Beta 8 / 8.1 and Beta 2.5 (88 DLC characters). */
#ifdef PORT

extern int Port_ClashActorBusy(int); /* btl_char_flag_clash.c: actor is in / about to be in a clash (0xFA..0xFC, struggle) */
#define EXH_N 16 /* Round 29b: every fighter slot (was 12: fighters 13..16 had no form drain or special mechanics) */
static int sExhaustionCharaCooldown[EXH_N][2048], sExhLockAny[EXH_N]; /* round 170: each fighter his own (one for all in netplay and replays) */
static int sExhaustionCollapsedInThisKnockdown[EXH_N];
static int sExhaustionRollCooldown[EXH_N];
static int sExhaustionPendingSlot[EXH_N];
static int sExhaustionPendingChara[EXH_N];
static int sCollapseHold[EXH_N], sCollapseSame[EXH_N], sCollapseSameChara[EXH_N]; /* round 133e: a collapse on its way, and the ones that did not change the form */
static int sExhaustionPendingRefusals[EXH_N]; /* consecutive BtlAct_QueueTransform refusals of the pending collapse */
static int sFormStamina[EXH_N];
static int sFormStaminaChara[EXH_N];
static int sRecentShock[EXH_N];
static int sWasTechnique[EXH_N];
static int sExhaustedActor[EXH_N], sExhaustedFrom[EXH_N], sExhaustedLanded[EXH_N];
static int sCollapseSerial[EXH_N]; /* round 50: one more per executed collapse (the CPU re-arms its 10 s hold on each) */
static int sBigHitTrigger[EXH_N];
static int sZamasLastHp[EXH_N];
static int sZamasLastCid[EXH_N];
static int sZamasRegenAcc[EXH_N];
static int sZamasCorruptTried[EXH_N];
static int sMoroAuraFrame[EXH_N];
static int sMoroAbsorbed[EXH_N];
static long long sMoroAbsorbedPower[EXH_N];
static unsigned int sMoroAbsorbedMask[EXH_N];
static int sMoroLastHitBy[EXH_N];
static int sMoroLastMilestone[EXH_N];
static int sMoroBeamHpFrame[EXH_N];
static int sBrolyFury[EXH_N];
static int sBrolyLastMilestone[EXH_N];
static int sHildeAdapt[EXH_N];
static int sSpecialHitBy[EXH_N];
static int sUeEgo[EXH_N], sUeLastMilestone[EXH_N];
static int sBlackZenkai[EXH_N], sBlackLastMilestone[EXH_N];
static int sSkillRegenLeft[EXH_N], sSkillRegenPerTick[EXH_N], sSkillRegenAcc[EXH_N], sSkillRegenKiEnd[EXH_N];
static int sSkillRegenUses[EXH_N]; /* round 53: regenerations used this fight (the CPU: at most 2) */
static int sGohanRageTicks[EXH_N], sGohanRageAtkPct[EXH_N], sGohanRageSuperPct[EXH_N], sGohanRageKi[EXH_N];
#include "mech_r129.h" /* Round 129: Gohan's anger (Neon, Gemini) */
static MechR129Gohan sR129G[EXH_N]; static unsigned sR129Seen[EXH_N]; static int sR129Last[EXH_N];
static void r129_hit(int i, int taken, int other, int pct); static int r129_skill(int i, BtlActJChr *c, int cid);
static void r129_tick(int i, BtlActJChr *c, BtlActJGauge *g, int cid); static int r129_dmg_pct(int i, int cid, int tech);
static int r129_guard_pct(int i, int cid); static int r129_want(int i, int cid, int hp_pct); static void r129_hud(int i, int cid, int *o);
static int sHitCleanHits[EXH_N], sHitVanishTicks[EXH_N], sHitTimeSkipCd[EXH_N];
/* Round 93/94: Hit's time (skip: his own clock at x2 and the rival unaware; lag: the rival's clock slowed), Pure
   Progress stacks, Dyspo's light speed step. */
static int sTsLeft[EXH_N], sTsBlind[EXH_N], sTsRate[EXH_N], sTsLanded[EXH_N], sLagLeft[EXH_N], sLagRate[EXH_N];
static int sHtLv[EXH_N], sHtStrain[EXH_N], sHtEl[EXH_N], sHtStrong[EXH_N], sHtTier[EXH_N], sHtAnime[EXH_N]; /* round 113: Hit's time by steps */
static int *r170_lock(int actor); /* round 170 */
static int sWearStyle[EXH_N]; /* round 115: the wear bar's colour family (see Port_WearHud) */
static int sPpStacks[EXH_N], sR93PrevAct[EXH_N], sR93Said[EXH_N];
static int sDyTier[EXH_N], sDyTicks[EXH_N], sDyCd[EXH_N];
#include "wear_r133.h"
#include "mod_r165_wear.h"
static int sWearNoWay[EXH_N]; /* Round 133: chara + 1 of the form whose end came with nowhere to fall */
static int sFormDrainActive[EXH_N]; /* 1 if the actor's current form drained ki/stamina in the last tick */
static int sFormDrainRate[EXH_N];   /* Round 29b: form stamina the current form burns per second (0: none) */
static int sZeroStamina[EXH_N];     /* Round 48: frames spent in a draining form with no stamina left */
/* Moro stack cap: moro_def_pct() saturates at 40% at 450 stacks; nothing grows usefully past that. */
#define MORO_STACK_CAP 450
static long long r120_power(int actor, int chara, long long p); /* round 120: mod_r120_saitama_shaggy.inc (end of file) */
static int r120_adjust_damage(int defSide, int hitIdx, int amount, int maxHp);
static void r120_tick(int actor);
static void r120_reset(int i);
/* Round 124: the adaptation wheel (mech_r124_wheel.h, mod_r124_wheel.inc at the end of this file) */
#include "mech_r124_wheel.h"
static MechR124Wheel sR124W[EXH_N];
static int r124_on(void);
static void r124_reset(int i);
static void r124_tick(int i);
#include "mech_r148.h" /* round 148: Pepino's armour (mod_r148_mechs.inc) */
static MechR148Kebia sR148[EXH_N];
#include "mech_r149.h" /* round 149: the guest with the wheel (mod_r149_mechs.inc) */
static MechR149 sR149[EXH_N];
static int sR149In[EXH_N];
static int sR148In[EXH_N];
static int r124_hilde_hit(int d, int amount, int maxHp, int isAttacking);
static void r124_hilde_drain(int d, int adapt);
static void r124_hud(int i, int chara, int *o);
static void r125_tick(int i);
static int r124_sai_pct(int i, int serious);
static void r124_sai_lin(int i, int before);
static long long sCopiedPower[EXH_N];
static long long sCopiedBonus[EXH_N];
static unsigned int sCopiedMask[EXH_N];
static int sCopiedChara[EXH_N] = {-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1};
/* Round 6 mechanics. Ganos Forma Verdadera (606): continuous growth, tenths of a percent of effective power
   (+15 = +1.5% per second of fight time while he is the live, conscious fighter). Bergamo (607/608): absorption
   stacks gained on every hit received, no design cap (only arithmetic saturation). Both reset at battle start and
   whenever the actor's live character leaves the family (tag-out / detransform). */
#define R6_GANOS_STEP10   15
#define R6_SAT_STACKS     1000000          /* arithmetic saturation only, not a design cap */
#define R6_POWER_MAX      9000000000000000000LL /* < PU_MAX (mod_power_units.h) */
#define R6_DAMAGE_MAX     2000000000
static int sGanosGrowth10[EXH_N], sGanosFrame[EXH_N];
static int sBergamoStacks[EXH_N], sBergamoLastMilestone[EXH_N];
/* Round 9: Gomah (260) / Super Gomah (287) / Super Gomah gigante (289) - Daima-style adaptation. Every hit received
   adds adaptation stacks (more for heavier hits, x1.5 when giant): +1.5% effective power per stack (stronger and
   faster than Vegeta Ultra Ego, no design cap, only arithmetic saturation) and up to 55% damage reduction from
   adapting to the attacks (1 point per 4 stacks). Persists across Gomah's own transformations, resets on tag-out or
   battle start. Toggle: gomah_adaptation (default 1). */
static int sGomahAdapt[EXH_N], sGomahLastMilestone[EXH_N];
/* Round 27: Gomah as in Dragon Ball Daima.
   - Regeneration bound to the adaptation: Gomah 0.6%/s, Super Gomah 0.8%/s, giant 1.5%/s, +0.1%/s per 40 adaptation
     stacks (3.5%/s at most); halved once the Third Eye is lost.
   - The Evil Third Eye (Tertian Oculus, the giant Gomah 289): while it holds he regenerates faster (+1%/s, +300 ki/s)
     and cannot be finished: a lethal blow leaves him at 1 health and strains the Eye. The Eye (100) wears down with
     supers (-8), ultimates (-15), lethal blows (-20) and above all grabs (-25: tearing it off, as Piccolo tried and
     Majin Kuu did); it mends 1 point every 2 s. At 0 it is torn off: Gomah drops out of the giant form (Super Gomah,
     else Gomah), loses half his adaptation and cannot take the giant form again that round. */
static int sGomahEye[EXH_N], sGomahEyeLost[EXH_N], sGomahRegenAcc[EXH_N], sGomahRevert[EXH_N], sGomahFx[EXH_N], sGomahSaves[EXH_N];
/* Super Gomah (287) wears the Eye too. Super Gomah Traje 2 (the costume with no giant form): the Eye cannot be torn
   off and he has the giant's advantages (regeneration, ki); his lethal-blow saves are 2 a fight, or he could never
   fall. */
/* Round 37: Gomah adapts the way Moro absorbs: every blow he takes closes part of the gap to the attacker's power
   (Ojo Dominado 6%, 12% for a heavy blow, up to 1.2x the rival; the other Trajes 3%, up to 0.8x), and that power
   shields him too (up to 8x / 3x). Ojo Dominado also grows his health 1% a blow (up to double) and gets used to a
   technique: the same super or ultimate does 15% less each time it lands again (up to 60%); his adaptation guard
   reaches 50% (40% the others). */
static long long sGomahChase[EXH_N];
static int sGomahBaseMax[EXH_N], sGomahTechId[EXH_N][8], sGomahTechN[EXH_N][8], sGomahTechAt[EXH_N][8];
static int gomah_eye_holder(int cid) { return cid == 289 || cid == 287; }
/* Round 128 (mech_r128.h, rules by Neon; option "mech_one_attack"): one attack counts once, whatever its hits, and the
   stacks per second have a limit (Gomah, Bergamo, Ultra Ego, Black; Broly only the limit). Gomah adapts only while he
   wears the Evil Third Eye: the base form (260) has no adaptation, wheel, guard, chase nor regeneration; torn off, all
   stops and what he had fades in seconds. Logged before: base Gomah, 59 stacks from one attack in 2.6 s, 609 in all
   (+913 %). Off in netplay and replays (the old rules there). */
#include "mech_r128.h"
static int sBattleLogFrame; /* (defined below) */
static MechR128Gate sR128Gate[EXH_N];
static int sR128Fade[EXH_N];
static void r128_gomah_hit(int d, int cid, int fixed, BtlActJGauge *dg, int hitIdx, int pctLost, int maxHp); /* mod_r128_gomah.inc */
static int r128_on(void) { return !Port_NetActive() && !BattleReplay_IsActive() && Port_Setting("mech_one_attack", 1); }
static int r128_eye(int actor, int cid) { return actor >= 0 && actor < EXH_N && gomah_eye_holder(cid) && !sGomahEyeLost[actor]; }
/* His adaptation gives power: the Eye worn, or just torn off and fading. */
static int r128_gomah_live(int actor, int cid) { return !r128_on() || r128_eye(actor, cid) || (sGomahEyeLost[actor] && sGomahAdapt[actor] > 0); }
static int r128_gate(int actor, int attacker, int want, const MechR128Profile *p) {
    BtlActJChr *a = attacker >= 0 && attacker < EXH_N ? BtlChar_Get(attacker) : NULL;
    if (!r128_on() || actor < 0 || actor >= EXH_N) return want;
    return mech_r128_gate(&sR128Gate[actor], p, attacker, a ? BtlAct_GetCurrent(a) : -1, sBattleLogFrame, want);
}
static int gomah_eye_fixed(int cid, int costume) { return cid == 287 && costume == 1; }
int Port_GomahEye(int actor) { /* the Eye the rivals can tear at (0: none or unbreakable) */
    BtlActJChr *c = (actor >= 0 && actor < EXH_N) ? BtlChar_Get(actor) : NULL;
    BtlActJMember *m = c ? BtlMember_GetActive(c) : NULL;
    if (!m || sGomahEyeLost[actor] || gomah_eye_fixed(m->chara, m->costume)) return 0;
    return sGomahEye[actor];
}
static void gomah_eye_wear(int actor, void *chr, int wear, const char *by) {
    extern void BtlCharSnd_PlayCommon(void *, int); extern void BtlChar_SetFxBit(void *, int);
    if (actor < 0 || actor >= EXH_N || sGomahEyeLost[actor] || sGomahEye[actor] <= 0 || wear <= 0) return;
    sGomahEye[actor] -= wear;
    battle_log("GOMAH-EYE wear actor=%d by=%s eye=%d", actor, by, sGomahEye[actor] < 0 ? 0 : sGomahEye[actor]);
    if (sGomahEye[actor] > 0) return;
    sGomahEye[actor] = 0; sGomahEyeLost[actor] = 1; sGomahRevert[actor] = 1; sGomahAdapt[actor] /= 2;
    r170_lock(actor)[289] = 36000; sExhLockAny[r170_lock(actor) == sExhaustionCharaCooldown[0] ? 0 : actor] = 1; /* no Eye form again this fight */
    { BtlActJMember *wm = chr ? BtlMember_GetActive((BtlActJChr *)chr) : NULL; if (wm && wm->chara == 287) r170_lock(actor)[287] = 36000; }
    if (chr) { BtlChar_SetFxBit(chr, 0x38); BtlChar_SetFxBit(chr, 0x15); BtlCharSnd_PlayCommon(chr, 0x52); BtlCharSnd_PlayCommon(chr, 0x35); }
    battle_log("GOMAH-EYE torn off actor=%d by=%s", actor, by);
    fprintf(stderr, "bt3: gomah: actor%d loses the Evil Third Eye (%s)\n", actor, by);
}
static int gomah_is_chara(int c) { return c == 260 || c == 287 || c == 289; }
static int gomah_on(void) { return !Port_IsBeta25() && Port_Setting("gomah_adaptation", 1) != 0; }
static int sR6LastChara[EXH_N] = {-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1};
/* Tapion (U.3) Modo Hildegarn (496): the sealed upper half of Hildegarn breaks out of Tapion's body.
   "Sello inestable": -0.5% max HP per second (never below 10% from the drain) and berserk damage;
   "Cuerpo fantasma": 15% deterministic phase-through of non-super hits for 5000 ki. Character mechanics, not
   form exhaustion: they run with form_exhaustion_enabled off. Toggle: tapion_hildegarn_seal (default 1). */
static int sTapSealFrame[EXH_N];
extern int Port_Setting(const char *name, int defval);
extern int Port_IsBeta25(void);
static int tap_seal_on(void) { return !Port_IsBeta25() && Port_Setting("tapion_hildegarn_seal", 1) != 0; }
static int sBattleLogStarted = 0;
static int sBattleLogFrame = 0;
static int ult_who(void) { static int w = -1; extern char *getenv(const char *); extern int atoi(const char *); if (w < 0) w = getenv("BT3_ULT_WHO") ? atoi(getenv("BT3_ULT_WHO")) : 0; return w; } /* (the tests) whose ultimate BT3_ULT_* are about */
/* Round 90 (log: Gohan's MAX POWER "ki stops at 49997, under its ultimate (100000)"): eleven mechanics (Gohan's rage,
   Broly, Black, Moro, the copiers, the ki thieves, the regenerators) clamped the ki to a fixed 50000, taking away
   whatever a full bar of 100000 held. The cap is now the fighter's own ki maximum (never under 50000). */
static int exh_ki_cap(const void *g, int v) {
    int mx = g ? *(const int *)((const unsigned char *)g + 16) : 50000;
    if (mx < 50000) mx = 50000;
    if (v < 0) v = 0;
    return v > mx ? mx : v;
}
/* Round 90: TECH-DUD. A Blast 2 / Ultimate whose shot starts (SHOT-START, beam or volley type) and in 90 frames makes
   no beam, no bomb, no beam hit and no damage, with its caster untouched (Vikal (U.2) 634's 0x28E against Gohan SSJ):
   ki given back; 2 clean ones and the CPU leaves it for the fight; 3 in a row (any fights) and it goes to
   bt3_tech_fix212.txt (round 212: begun anew, as most of what it held now works), whose slots are swapped for a working
   technique of the same kind when the fighter loads. */
static int sDudAt[8], sDudSlot[8], sDudId[8], sDudSeen[8], sDudHp0[8], sDudRiv[8], sDudRivHp0[8], sDudInFight[8];
static int sDudChara[32], sDudSlotK[32], sDudIdK[32], sDudN[32], sDudCount;
static int sTfChara[96], sTfSlot[96], sTfId[96], sTfCount, sTfLoaded;
static void tech_fix_load(void) {
    FILE *f; int ch, sl, id;
    if (sTfLoaded) return;
    sTfLoaded = 1;
    /* seeds from the logs: Vikal (U.2) 634 Blast 2 0x28E (shot, no projectile), Toppo 373 Ultimate 0x298 (begun,
       never fired: the watchdog 2 fights) */
    sTfChara[0] = 634; sTfSlot[0] = 2; sTfId[0] = 0x28E;
    sTfChara[1] = 373; sTfSlot[1] = 4; sTfId[1] = 0x298;
    sTfCount = 2;
    f = fopen("bt3_tech_fix212.txt", "r");
    if (!f) return;
    while (sTfCount < 96 && fscanf(f, "%d %d %x", &ch, &sl, &id) == 3) {
        int k, dup = 0;
        for (k = 0; k < sTfCount; k++) if (sTfChara[k] == ch && sTfSlot[k] == sl && sTfId[k] == id) dup = 1;
        if (!dup && sl >= 2 && sl <= 4) { sTfChara[sTfCount] = ch; sTfSlot[sTfCount] = sl; sTfId[sTfCount] = id; sTfCount++; }
    }
    fclose(f);
}
static void tech_fix_add(int chara, int slot, int id) {
    FILE *f; int k;
    tech_fix_load();
    for (k = 0; k < sTfCount; k++) if (sTfChara[k] == chara && sTfSlot[k] == slot && (sTfId[k] == id || sTfId[k] < 0)) return;
    if (sTfCount >= 96) return;
    sTfChara[sTfCount] = chara; sTfSlot[sTfCount] = slot; sTfId[sTfCount] = id; sTfCount++;
    f = fopen("bt3_tech_fix212.txt", "a");
    if (f) { fprintf(f, "%d %d %X\n", chara, slot, id < 0 ? 0xFFFF : id); fclose(f); }
    fprintf(stderr, "bt3: technique fix: chara %d slot %d id 0x%X is broken: swapped for a working one from the next load\n", chara, slot, id);
}
/* 1: slot (2..4) of chara, holding effect id, is to be swapped. */
#include "mod_r177_beam.h"
int Port_TechFixWanted(int chara, int slot, int id) {
    int k;
    if (!Port_Setting("tech_fix_swap", 1) || r177_long_beam(chara, slot)) return 0; /* (round 177: slow, not broken) */
    tech_fix_load();
    for (k = 0; k < sTfCount; k++)
        if (sTfChara[k] == chara && sTfSlot[k] == slot && (sTfId[k] == id || sTfId[k] == 0xFFFF || sTfId[k] < 0)) return 1;
    return 0;
}
/* Round 212 (log: Trunks (U.16/18) Super Saiyajin, Trajes 6 and 7: his ultimate wound up, thrown and no beam; 2 out of 3
   times). The animation of the throw tells the beam when to leave. Some bodies were given a beam over the animation of a
   technique of another kind, which has no such mark: the beam is then told here, at the frame where the others have it.
   A volley (type 1: his other Blast 2, 0x180) is told only when its animation has no mark at all; a rush never. Setting tech_fire_mark (1). */
static int sTmAt[8], sTmSeen[8], sTmType[8], sTmCls[8], sTmGave[8];
int Port_TechMissingEvent(int actor, int frame, int ev, int kind) {
    extern int Port_TechThrowPhase(int, int *, int *);
    int f = 0, cls = 0, ph, add = 0;
    static int trace = -1;
    if (actor < 0 || actor >= 8) return 0;
    if (trace < 0) { extern char *getenv(const char *); trace = getenv("BT3_TECH_MARKS") != 0; }
    if (frame == 0) { sTmSeen[actor] = 0; sTmGave[actor] = 0; }
    ph = Port_TechThrowPhase(actor, &f, &cls);
    if (!(sTmSeen[actor] & 0x400) && !(ev & 0x400) && (sTmType[actor] == 0 || (sTmType[actor] == 1 && !((sTmSeen[actor] | ev) & ~0x200 & 0xFFFE00))) && (ph == 3 || ph == 4)) {
        if (!((sTmSeen[actor] | ev) & 0x200)) add = 0x200; /* the charge, first */
        else if (ph == 4 || f >= 10) add = sTmType[actor] == 1 ? 0x400 | 0x1000 | 0x4000 : 0x400; /* (a volley's shots have one of their own) */
        if (!Port_Setting("tech_fire_mark", 1) || Port_NetActive() || BattleReplay_IsActive()) { if (trace && add) sTmGave[actor] |= add; add = 0; }
        else if (add) { sTmGave[actor] |= add; battle_log("TECH-MARK actor=%d mark=0x%X cls=%d phase=%d frame=%d", actor, add, cls, ph, f); }
    }
    if (trace && ((ev | add) & ~sTmSeen[actor])) {
        BtlActJMember *m = BtlChar_Get(actor) ? BtlMember_GetActive(BtlChar_Get(actor)) : NULL;
        battle_log("TECH-EV actor=%d chara=%d costume=%d type=%d cls=%d phase=%d frame=%d ev=0x%X given=0x%X", actor, m ? (int)m->chara : -1, m ? (int)m->costume : -1, sTmType[actor], cls, ph, f, ev, add);
    }
    sTmSeen[actor] |= ev | add;
    return add;
}
/* Round 41: a beam technique that starts and never fires (Jaco's Blast 2 0x107: BEAM-INIT, then BEAM-END in state 0
   248 / 322 frames later, the fighter frozen in its pose all that time). Followed per actor: begun, inited, fired. */
static int sStallAt[8], sStallAct[8], sStallInit[8], sStallFired[8], sStallBan[8][4], sStallBanN[8];
/* Round 65: a technique the watchdog had to cancel in two different fights (caster free: no clash, scene or freeze)
   is broken for that character: remembered in bt3_tech_broken212.txt ("<chara> <action> <fights>"). */
static int sTbChara[64], sTbAct[64], sTbN[64], sTbFrame[64], sTbCount, sTbLoaded;
static void tech_broken_load(void) {
    FILE *f; int ch, ac, n;
    if (sTbLoaded) return;
    sTbLoaded = 1;
    f = fopen("bt3_tech_broken212.txt", "r");
    if (!f) return;
    while (sTbCount < 64 && fscanf(f, "%d %x %d", &ch, &ac, &n) == 3) {
        extern int Port_R135Moves(int, int);
        if (ac == 0x108 && r177_long_beam(Port_R135Moves(ch, 0), 4)) continue; /* round 177: it was slow, not broken */
        sTbChara[sTbCount] = ch; sTbAct[sTbCount] = ac; sTbN[sTbCount] = n; sTbFrame[sTbCount] = -1; sTbCount++; }
    fclose(f);
}
static void tech_broken_save(void) {
    FILE *f = fopen("bt3_tech_broken212.txt", "w"); int k;
    if (!f) return;
    for (k = 0; k < sTbCount; k++) fprintf(f, "%d %X %d\n", sTbChara[k], sTbAct[k], sTbN[k]);
    fclose(f);
}
static void tech_broken_note(int chara, int act) {
    int k;
    if (chara < 0 || !Port_Setting("tech_broken_memory", 1)) return;
    tech_broken_load();
    for (k = 0; k < sTbCount; k++) if (sTbChara[k] == chara && sTbAct[k] == act) break;
    if (k == sTbCount) { if (sTbCount >= 64) return; sTbChara[k] = chara; sTbAct[k] = act; sTbN[k] = 0; sTbFrame[k] = -1; sTbCount++; }
    if (sTbFrame[k] >= 0 && sBattleLogFrame >= sTbFrame[k]) return; /* once a fight */
    sTbFrame[k] = sBattleLogFrame; sTbN[k]++;
    tech_broken_save();
    if (sTbN[k] == 2) fprintf(stderr, "bt3: technique memory: chara %d's technique 0x%X stalled in 2 fights: the CPU leaves it from now on\n", chara, act);
    if (sTbN[k] >= 2 && act >= 0x106 && act <= 0x108) tech_fix_add(chara, act - 0x104, -1); /* round 90: 0x106/0x107/0x108 are slots 2/3/4 */
}
static int tech_broken(int chara, int act) {
    int k;
    if (chara < 0 || !Port_Setting("tech_broken_memory", 1) || Port_NetActive() || BattleReplay_IsActive()) return 0;
    tech_broken_load();
    for (k = 0; k < sTbCount; k++) if (sTbChara[k] == chara && sTbAct[k] == act) return sTbN[k] >= 2;
    return 0;
}
int Port_TechBanned(int actor, int act) { int k; if (actor < 0 || actor >= 8) return 0; for (k = 0; k < sStallBanN[actor]; k++) if (sStallBan[actor][k] == act) return 1;
    { BtlActJChr *tc = BtlChar_Get(actor); BtlActJMember *tm = tc ? BtlMember_GetActive(tc) : NULL; if (tm && tech_broken(tm->chara, act)) return 1; }
    return 0; }
#include "ai_r143.h"
/* Round 143 (log: Goku Black stood 5 s): a CPU technique begun on the very first frame, under the rivals' opening
   transformations, never fires. None in the first two thirds of a second. Setting cpu_opening_wait (1). */
int Port_TechOpening(int actor) {
    extern int Port_TargetHuman(int);
    if (Port_NetActive() || BattleReplay_IsActive() || BtlSeq_GetState() != 3 || !Port_Setting("cpu_opening_wait", 1)) return 0;
    return ai_r143_opening(sBattleLogFrame, Port_TargetHuman(actor));
}
static FILE *sBattleLogFp = NULL;

static void battle_log(const char *fmt, ...) {
    if (!sBattleLogStarted) {
        if (sBattleLogFp) { fclose(sBattleLogFp); sBattleLogFp = NULL; }
        FILE *rf = fopen("bt3_battle_events.log", "rb");
        if (rf) {
            static char sTrimBuf[512 * 1024];
            fseek(rf, 0, SEEK_END);
            long sz = ftell(rf);
            if (sz > 0) {
                long off = (sz >= (long)sizeof(sTrimBuf)) ? (sz - (long)sizeof(sTrimBuf) + 1) : 0;
                long toRead = sz - off;
                fseek(rf, off, SEEK_SET);
                size_t n = fread(sTrimBuf, 1, (size_t)toRead, rf);
                sTrimBuf[n] = '\0';
                fclose(rf);
                rf = NULL;
                const char *starts[64];
                int cnt = 0;
                size_t i;
                for (i = 0; i + 14 <= n; i++) {
                    if (sTrimBuf[i] == '=' && sTrimBuf[i+1] == '=' && sTrimBuf[i+2] == '=' && sTrimBuf[i+3] == ' ' &&
                        sTrimBuf[i+4] == 'B' && sTrimBuf[i+5] == 'A' && sTrimBuf[i+6] == 'T' && sTrimBuf[i+7] == 'T' &&
                        sTrimBuf[i+8] == 'L' && sTrimBuf[i+9] == 'E' && sTrimBuf[i+10] == ' ' &&
                        sTrimBuf[i+11] == '=' && sTrimBuf[i+12] == '=' && sTrimBuf[i+13] == '=') {
                        if (cnt < 64) starts[cnt++] = sTrimBuf + i;
                        else {
                            int k;
                            for (k = 0; k < 63; k++) starts[k] = starts[k + 1];
                            starts[63] = sTrimBuf + i;
                        }
                        i += 13;
                    }
                }
                if (cnt >= 20) {
                    const char *keep = starts[cnt - 19];
                    FILE *wf = fopen("bt3_battle_events.log", "wb");
                    if (wf) {
                        fwrite(keep, 1, (size_t)(sTrimBuf + n - keep), wf);
                        fclose(wf);
                    }
                } else if (off > 0 && cnt > 0) {
                    const char *keep = starts[0];
                    FILE *wf = fopen("bt3_battle_events.log", "wb");
                    if (wf) {
                        fwrite(keep, 1, (size_t)(sTrimBuf + n - keep), wf);
                        fclose(wf);
                    }
                }
            }
            if (rf) fclose(rf);
        }
        sBattleLogFp = fopen("bt3_battle_events.log", "a");
        if (sBattleLogFp) {
            setvbuf(sBattleLogFp, NULL, _IOFBF, 8192);
            fprintf(sBattleLogFp, "=== BATTLE ===\n");
        }
        sBattleLogStarted = 1;
    }
    if (!sBattleLogFp) return;
    fprintf(sBattleLogFp, "[f=%d] ", sBattleLogFrame);
    va_list ap;
    va_start(ap, fmt);
    vfprintf(sBattleLogFp, fmt, ap);
    va_end(ap);
    fputc('\n', sBattleLogFp);
    fflush(sBattleLogFp);
    if ((sBattleLogFrame % 60) == 0 || fmt[0] == 'S' || fmt[0] == 'C' || fmt[0] == 'T') {
        fflush(sBattleLogFp);
    }
}

/* Round 126: what a hit takes from the form's bar, per 1 % of life lost: 500 on a mastered or light form, 700 on an
   ordinary one, 900 on the unstable ones (SSJ3, Kaioken, muscle). Every hit counts (before,
   only those of 6 % or more, at 250): being beaten up tires the form. Techniques already had their own cost. */
static int wear_hit_cost(int actor, int amount, int maxHp) {
    int w = sFormDrainRate[actor] >= 1500 ? 900 : sFormDrainRate[actor] >= 450 ? 700 : 500;
    long long d = (long long)amount * 100 * w / maxHp;
    return d > 22000 ? 22000 : (int)d;
}

void Port_BattleAttackLog(int kind, int actor, int a, int b, int c) { /* Round 126: runs with the wear off too: the Moro drain and the watch over stuck techniques are not wear */

    /* 545/Moro passive Ki is applied only per frame in Port_FormExhaustionTick (state-guarded, capped). */
    if (Port_NetActive() || BattleReplay_IsActive() || (kind != 10 && BtlSeq_GetState() != 3)) return;
    if (actor >= 0 && actor < 8 && Port_Setting("tech_dud_watch", 1)) { /* round 90: TECH-DUD */
        if (kind == 6 && a >= 2 && a <= 4 && (b == 0 || b == 1)) {
            extern int Port_CamTarget(int);
            BtlActJChr *dc = BtlChar_Get(actor); BtlActJGauge *dg = dc ? BtlMember_GetActiveGauge(dc) : NULL;
            int t = Port_CamTarget(actor); BtlActJChr *tc = (t >= 0 && t < BtlChar_GetCount() && t != actor) ? BtlChar_Get(t) : NULL;
            BtlActJGauge *tg = tc ? BtlMember_GetActiveGauge(tc) : NULL;
            sDudAt[actor] = sBattleLogFrame ? sBattleLogFrame : 1; sDudSlot[actor] = a; sDudId[actor] = c; sDudSeen[actor] = 0;
            sDudHp0[actor] = dg ? dg->health : 0; sDudRiv[actor] = tg ? t : -1; sDudRivHp0[actor] = tg ? tg->health : 0;
        } else if (kind == 1 || kind == 4 || kind == 5) sDudSeen[actor] = 1;
    }
    if (actor >= 0 && actor < 8) { /* round 41: the technique watchdog */
        if (kind == 0) { sStallAt[actor] = sBattleLogFrame ? sBattleLogFrame : 1; sStallAct[actor] = b; sStallInit[actor] = 0; sStallFired[actor] = 0; }
        else if (kind == 1) sStallInit[actor] = 1;
        else if (kind == 2) sStallFired[actor] = 1;
        else if (kind == 3) sStallAt[actor] = 0;
    }
    if (kind == 0) {
        battle_log("TECH-START actor=%d cls=%d action=0x%X flagsB=0x%X", actor, a, b, c);
    } else if (kind == 1) {
        battle_log("BEAM-INIT actor=%d speedx100=%d flags=0x%X defFlags=0x%X", actor, a, b, c);
    } else if (kind == 2) {
        battle_log("BEAM-FIRE actor=%d speedx100=%d flags=0x%X state=%d", actor, a, b, c);
    } else if (kind == 3) {
        battle_log("BEAM-END actor=%d state=%d flags=0x%X hit=0x%X", actor, a, b, c);
    } else if (kind == 4) {
        battle_log("BEAM-HIT actor=%d target=%d hitFlags=0x%X type=%d", actor, a, b, c);
    } else if (kind == 5) {
        battle_log("BOMB-LAUNCH actor=%d speedx100=%d radiusx100=%d life=%d", actor, a, b, c);
    } else if (kind == 6) {
        if (actor >= 0 && actor < 8) { sTmType[actor] = b; sTmCls[actor] = a; }
        battle_log("SHOT-START actor=%d slot=%d type=%d id=0x%X", actor, a, b, c);
    } else if (kind == 7) {
        battle_log("CLASH-START state=%d p0=%d p1=%d count=%d", actor, a, b, c);
    } else if (kind == 8) {
        battle_log("CLASH-DECIDE kind=%d winner=%d c0=%d c1=%d", actor, a, b, c);
    } else if (kind == 9) {
        battle_log("CLASH-END was=%d p0=%d p1=%d", actor, a, b);
    } else if (kind == 10) {
        battle_log("SUPER-PATCH chara=%d slot=%d oldId=0x%X newId=0x%X", actor, a, b, c);
    } else if (kind == 11) {
        battle_log("GRAB-DASH actor=%d action=0x%X", actor, a);
    } else if (kind == 12) {
        battle_log("GRAB-HIT actor=%d opp=%d status=%d detail=%d", actor, a, b, c);
    } else if (kind == 13) { /* round 114 */
        battle_log("SUPER-DATA chara=%d ids=0x%X,0x%X,0x%X", actor, a, b, c);
    } else if (kind == 14) {
        battle_log("SUPER-KI chara=%d ki=%d,%d,%d", actor, a, b, c);
    } else if (kind == 15) {
        battle_log("SUPER-TYPE chara=%d types=%d,%d,%d", actor, a, b, c);
    } else if (kind == 16) {
        battle_log("SUPER-KI-FIX chara=%d slot=%d ki=%d -> %d", actor, a, b, c);
    } else if (kind == 17) { /* round 177, testing */
        battle_log("BEAM-PHASE actor=%d anim=0x%X frame=%d fire=%d", actor, a, b, c);
    }
}

/* p + p*num/den without overflow; result clamped to R6_POWER_MAX. */
static long long r6_sat_add_pct(long long p, long long num, long long den) {
    long long add;
    if (p <= 0 || num <= 0 || den <= 0) return p;
    if (p >= R6_POWER_MAX) return R6_POWER_MAX;
    if (p > R6_POWER_MAX / num) {
        add = (p / den);
        if (add > 0 && add > R6_POWER_MAX / num) return R6_POWER_MAX;
        add *= num;
    } else {
        add = (p * num) / den;
    }
    if (add >= R6_POWER_MAX - p) return R6_POWER_MAX;
    return p + add;
}
static int r6_clamp_damage(long long v) {
    if (v < 1) return 1;
    return v > R6_DAMAGE_MAX ? R6_DAMAGE_MAX : (int)v;
}
static int r6_is_bergamo(int cid) { cid = r135_mech(cid); /* round 135 */ return cid == 607 || cid == 608; }
static int r6_is_giant_chara(int cid) { cid = r135_twin(cid); /* round 135 */ return cid == 604 || cid == 608 || cid == 609 || cid == 496 || cid == 289; /* 496: MT Tapion Modo Hildegarn; 289: Super Gomah (giant) */ }

static float ps_off_ratio(long long effP, long long ownP, float cap);
/* Round 30f: the "Estado Kaioken", used by need (round 30 had it climb with the health lost, whoever the rival was).
   It stays off against a rival no stronger than the fighter; against a stronger one it climbs one step every ~2 s
   (x2, x3, x4, x5, x10, x20, x30, up to the fighter's cap) to the first step that puts him above the rival, one more
   under 35% health against a real rival, and comes down one step every ~4 s when the rival is no longer stronger.
   Cost per second: 60 / 90 / 150 / 210 / 450 / 900 / 1350 ki; from x10 up also 0.25 / 0.5 / 0.75% of the health
   (never under 15%). Coming down from x10 or more leaves the body sore for 4 s (slower, no climbing); leaving a
   Kaioken form (557 / 559 / 464) locks the state for 10 s. Out of ki (under half a bar) it drops until 3 bars. */
extern int Port_CamTarget(int), Port_IsEnemy(int, int);
extern long long Port_CharaPowerValue(int, int);
extern int Port_TargetHuman(int), Port_ActorHumanDriven(int);
static int sKkOff[EXH_N], sKkLook[EXH_N], sKkStage[EXH_N];
static int sKkClock[EXH_N], sKkNext[EXH_N], sKkSore[EXH_N], sKkLock[EXH_N], sKkPrev[EXH_N];
int Port_KaiokenFormPct(int actor);
static int kk_form_range(int chara, int costume, const int **steps, int *n);
/* Round 77: remove intermediate steps x11..x19 (back to x2..x5, x10, then ten by ten up to x100). */
#define KK_TOP 14
static const int kKkSteps[KK_TOP + 1] = {1, 2, 3, 4, 5, 10, 20, 30, 40, 50, 60, 70, 80, 90, 100};
static int sKkCpuCap[EXH_N], sKkCpuCapUntil[EXH_N], sKfLastMult[EXH_N], sKkBreaks[EXH_N];
static int sSmallRegenAcc[EXH_N], sSmallRegenPrev[EXH_N], sSmallRegenPause[EXH_N];
static int sKkTensHold[EXH_N]; /* round 49: seconds of breath after the body gives way */
/* Round 39: a player's Kaioken is not automatic. L2 + Circle (any player, any pad) lights the Estado Kaioken, which
   then climbs by need as the CPU's does, until L2 + Circle again puts it out (or the ki runs out); inside a Kaioken
   form L2 + Circle takes the next step (x30 only under 35% health) and from the top goes back to the first. The
   CPU keeps the automatic use. */
static int sKkManual[EXH_N];
/* Round 45: the player picks the step. L2 + Circle (the game's Blast 1 input, where the Kaioken lives) climbs one step,
   lighting it at x2; L2 + Down + Circle (d-pad or stick) drops one step, from x2 putting it out; L2 + Circle held 1 s
   puts it out from any step. (L2 + Cross is the Dragon Dash and L2 + Triangle the Blast 2: both taken.) The input is
   read on release, so a hold is not also a step. Returns -1 the CPU, 0 nothing, 1 up, 2 down, 3 off. */
static int sKkComboNow[EXH_N] = {-2,-2,-2,-2,-2,-2,-2,-2,-2,-2,-2,-2,-2,-2,-2,-2}; /* round 109: this frame's combo, for Hit and Dyspo */
static int sKkHold[EXH_N], sKkHoldDn[EXH_N], sKkWantH[EXH_N], sKkTens[EXH_N], sKkPunUntil[EXH_N], sKkPunCd[EXH_N], sKkPunSaid[EXH_N];
static int kk_human_combo(int actor, void *c) {
    extern int Port_TargetHuman(int);
    extern void *BtlChar_GetPad(void *);
    unsigned char *pd;
    unsigned held, pressed;
    { extern int Port_ActorHumanDriven(int); if (!c || !(Port_TargetHuman(actor) || Port_ActorHumanDriven(actor))) return -1; } /* the CPU (round 90: plus a fusion on two pads) */
    { extern int Port_AutoBattleRunning(void); if (Port_AutoBattleRunning()) return -1; } /* round 90: an auto battle is all CPU */
    pd = (unsigned char *)BtlChar_GetPad(c);
    if (!pd) return 0;
    held = *(unsigned *)(pd + 0x148); pressed = *(unsigned *)(pd + 0x150);
    if (actor < 0 || actor >= EXH_N) return 0;
    {
    /* Round 49: L2 + Square (0x8000). L2 + Circle is the Blast 1 again: lighting the Kaioken there fired every
       fighter's own Blast 1 too. L2 + Square is only the spectator take-over, and that one needs a fallen fighter. */
    unsigned btn = Port_Setting("kaioken_l2_square", 1) ? 0x8000u : 0x2000u;
    if ((held & 0x100) && (held & btn)) {                        /* L2 + Square down */
        if (sKkHold[actor] == 0) {
            if (!(pressed & (0x100 | btn))) return 0;              /* (held from before: not a new press) */
            sKkHold[actor] = 1; sKkHoldDn[actor] = (held & (0x40 | 0x40000)) != 0; return 0;
        }
        if (sKkHold[actor] > 0 && ++sKkHold[actor] >= 30) { sKkHold[actor] = -1; return 3; } /* held 1 s: off */
        if (held & (0x40 | 0x40000)) sKkHoldDn[actor] = 1;
        return 0;
    }
    }
    if (sKkHold[actor] > 0) { int r = sKkHoldDn[actor] ? 2 : 1; sKkHold[actor] = 0; return r; }
    sKkHold[actor] = 0;
    return 0;
}
/* Round 45: how well a body carries the Kaioken (ki and health cost, strain): Goku, who learned it from King Kai,
   and Uub pay less; the fighters who borrowed it (Krillin, Tenshinhan, Yamcha, Chaoz, Videl, Cell) pay more. */
/* Round 61: Android Yamcha (U.9) climbs his Potencia Maxima like an Estado Kaioken (x2..x20 over his 5MM: 100MM at
   the top), on the Trajes that have the Potencia Maxima form. A machine: no health cost, no strain, cheap ki, and
   no red tint (the HUD calls it POTENCIA). */
static int kk_android(int cid) { return cid == 490 && !Port_IsBeta25(); }
int Port_KaiokenNoTint(int actor) {
    BtlActJChr *c = (actor >= 0 && actor < EXH_N) ? BtlChar_Get(actor) : NULL;
    BtlActJMember *m = c ? BtlMember_GetActive(c) : NULL;
    return !m ? 0 : kk_android(m->chara) ? 1 : kak_kebia(m->chara) ? 2 : 0; /* round 148: 2 Pepino, Impulso Kebia */
}
static int kk_mastery(int cid) {
    cid = r135_twin(cid); /* round 135 */
    switch (cid) {
    case 490: return 50; /* round 61: Android Yamcha */
    case 0: case 1: case 3: case 20: case 408: case 451: case 463: return 80;
    case 489: case 491: case 821: case 822: case 823: case 824: case 809: case 512: case 811: return 125;
    default: return 100;
    }
}
/* Round 45: the HUD's "KAIOKEN xN" and its strain bar (fight_panels.c). mult 0 when out. */
void Port_KaiokenHud(int actor, int *mult, int *tension) {
    extern int Port_KaiokenFormPct(int);
    int lv = 0, pct;
    if (mult) *mult = 0;
    if (tension) *tension = 0;
    if (actor < 0 || actor >= EXH_N) return;
    lv = sKkStage[actor] > 0 && sKkStage[actor] <= KK_TOP && !sKkOff[actor] ? kKkSteps[sKkStage[actor]] : 0;
    pct = Port_KaiokenFormPct(actor);
    if (pct > 0) { BtlActJChr *c = BtlChar_Get(actor); BtlActJMember *m = c ? BtlMember_GetActive(c) : NULL; const int *st; int n, nom = m ? kk_form_range(m->chara, m->costume, &st, &n) : 0; if (nom > 0 && nom * pct / 100 > lv) lv = nom * pct / 100; }
    if (mult) *mult = lv;
    if (tension) *tension = sKkTens[actor];
}
int Port_KaiokenLit(int actor) { /* 0 off, 1 lit (x2..x5), 2 burning (x10 and up): the charge aura and the bursts */
    int pct, lv;
    if (actor < 0 || actor >= EXH_N) return 0;
    lv = sKkStage[actor] > 0 && !sKkOff[actor] ? kKkSteps[sKkStage[actor]] : 0;
    pct = Port_KaiokenFormPct(actor);
    if (pct > 0) { BtlActJChr *c = BtlChar_Get(actor); BtlActJMember *m = c ? BtlMember_GetActive(c) : NULL; const int *st; int n, nom = m ? kk_form_range(m->chara, m->costume, &st, &n) : 0; if (nom > 0 && nom * pct / 100 > lv) lv = nom * pct / 100; }
    return lv >= 10 ? 2 : lv > 0 ? 1 : 0;
}
/* The fighters (and costumes) with the Estado Kaioken, and their top multiplier. */
int Port_KaiokenCap(int chara, int costume) {
    if (!Port_Setting("r26_mechanics", 1)) return 0;
    if (!Port_IsBeta25() && r135_card(chara)) { const R135Outfit *o135 = r135_outfit(chara, costume); return o135 ? o135->kstate : 0; } /* round 135: its Traje says */
    switch (chara) {
    case 489: case 491: return 50;                                   /* Krillin, Tenshinhan (U.9): x50 on every Traje (Traje 6: + Trascendental x50..x100) */
    case 490: return (!Port_IsBeta25() && costume >= 4 && costume < 8) ? 20 : 0; /* round 61: Android Yamcha (U.9) Potencia Maxima, Trajes 5-8 */
    /* Round 38: the Gokus: the state for the low steps, the form for the dangerous ones */
    case 0:   return (!Port_IsBeta25() && costume == 0) ? 3 : 0;      /* Goku (Inicio) Traje 1: x2..x3 (form: x4) */
    case 1:   return Port_IsBeta25() ? 0 : costume == 4 ? 20 : 10;   /* Goku (Medio): Traje 5 state x20 (its form x30..x50), the rest x10 */
    case 20:  return Port_IsBeta25() ? 0 : 10;                       /* Goku (Medio Peliculas) */
    case 408: return Port_IsBeta25() ? 0 : costume == 3 ? 50 : costume == 2 ? 20 : 10; /* Goku (Medio Peliculas Z): Trajes 1-2 x10 (form x20), Traje 3 x20 (form x30..x50), Traje 4 x50 (form x60..x100) */
    case 3:   return (!Port_IsBeta25() && costume == 5) ? 10 : 0;     /* Goku (Fin) Traje 6 */
    case 451: return 50;                                             /* Round 76: Goku (U.18) state capped at x50 (form 455 covers x50..x100) */
    case 465: return 10;                                             /* Pan (U.18), base only: round 49 */
    case 821: case 822: case 823: case 824: return 5; /* Round 76: back to x5 so the Kaioken forms 581..584 (x10..x20) keep their purpose */
    case 809: return 30;                                             /* Videl (U.9): x30 */
    case 811: return Port_IsBeta25() ? 0 : 20;                       /* Trunks (U.9): learned Kaioken, x20 */
    case 344: return Port_IsBeta25() ? 0 : 20;                       /* round 137: Goku (Super) Blue: x20 without leaving the Blue */
    case 463: return 50;                                             /* Uub (U.18): round 145: x2..x50 (Maximo Kaioken 464 covers x50..x100, Trascendido 807 up to x200) */
    case 167: return Port_IsBeta25() ? 0 : 10;                       /* Piccolo What If Kaio-Ken: x10 */
    case 23:  return (!Port_IsBeta25() && costume >= 3) ? 20 : 0;    /* Piccolo (Fin) Trajes 4..6: x20 */
    case 7: case 8: case 233: return (!Port_IsBeta25() && costume == 3) ? 20 : 0; /* round 49: Goku GT Traje 4: base, SSJ and SSJ4 Full Power */
    case 159: case 561: return (!Port_IsBeta25() && costume == 5) ? 20 : 0;  /* round 49: Gohan del Futuro Traje 6: base and Definitivo */
    case 35:  return (!Port_IsBeta25() && costume == 4) ? 20 : 0;            /* round 49: Vegeta After, in his SSJ */
    case 462: return costume >= 3 ? 20 : 0;                          /* Piccolo (U.16/18) Trajes 4..6: x20 */
    case 512: return costume == 4 ? 100 : costume == 3 ? 10 : 0;    /* Cell (U.17): Traje 4 x10, Traje 5 (copy of Traje 4) x100 */
    default: return 0;
    }
}
static long long kk_rival_power(int actor) {
    int t = Port_CamTarget(actor), k, cnt = BtlChar_GetCount();
    long long best = 0;
    if (t >= 0 && t < EXH_N && t != actor && Port_IsEnemy(actor, t)) {
        BtlActJChr *e = BtlChar_Get(t);
        BtlActJMember *em = e ? BtlMember_GetActive(e) : NULL;
        BtlActJGauge *eg = e ? BtlMember_GetActiveGauge(e) : NULL;
        if (em && eg && eg->health > 0) best = Port_CharaPowerValue(em->chara, em->costume);
    }
    if (best <= 0) {
        for (k = 0; k < cnt && k < EXH_N; k++) {
            BtlActJChr *e;
            BtlActJMember *em;
            BtlActJGauge *eg;
            long long p;
            if (k == actor || !Port_IsEnemy(actor, k)) continue;
            e = BtlChar_Get(k);
            em = e ? BtlMember_GetActive(e) : NULL;
            eg = e ? BtlMember_GetActiveGauge(e) : NULL;
            if (!em || !eg || eg->health <= 0) continue;
            p = Port_CharaPowerValue(em->chara, em->costume);
            if (p > best) best = p;
        }
    }
    if (best > R6_POWER_MAX / 4) best = R6_POWER_MAX / 4;
    return best;
}
/* Round 32: the Kaioken forms are no longer one fixed multiplier: inside the form the fighter climbs and drops
   between the multipliers he can use, by need, as the Estado Kaioken does (one step a second up to the first that
   puts him 10% above the rival, one more under 35% health, one step down every 4 s). The form's own power is its
   nominal step (x3 for Goku's Kaioken x3, x20 for the Kaioken x20 forms); a lower step is weaker and drains the form
   less, a higher one (x4 in the Kaioken x3) stronger and harder. Goku Kaioken x3: x2 / x3 / x4. Kaioken x20 forms
   (Goku, Goku (Fin), Goku (U.18), Mestre Kuririn and Tenshinhan (U.9)): x10 / x20. Kaioken x10 forms (Krilin,
   Tenshinhan, Yamcha, Chaoz): x2 / x3 / x4 / x5 / x10. Goku Blue Kaioken: x10 / x20. */
static int sKfStep[EXH_N], sKfNext[EXH_N], sKfChara[EXH_N] = {-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1};
static int kk_form_range(int chara, int costume, const int **steps, int *n) {
    static const int s4[] = {4}, s20[] = {20}, s2030[] = {20, 30}, s1020[] = {10, 20}, sBlue[] = {2, 3, 4, 5, 10, 20}, sTras[] = {120, 150, 200}; /* Round 77: remove x11..x19 */
    static const int s3050[] = {30, 40, 50}, s60100[] = {60, 70, 80, 90, 100}, s50100[] = {50, 60, 70, 80, 90, 100};
    extern const char *Port_CharaName(int);
    const char *nm;
    int i, nom = 0;
    if (!Port_Setting("r26_mechanics", 1)) return 0;
    if (!Port_IsBeta25() && r135_card(chara)) { /* round 135: the step its own form is named after */
        static int s135[256]; static const int s10[] = {10, 20}, s2050[] = {20, 30, 40, 50};
        const R135Outfit *o135 = r135_outfit(chara, costume);
        int k135 = o135 ? o135->kform : 0;
        if (!k135) return 0;
        s135[k135] = k135; *steps = &s135[k135]; *n = 1;
        if (k135 == 10) { *steps = s10; *n = 2; }
        else if (k135 == 20 && r135_card(chara)->owner == R135_ID_GOKU_DEATH_BATTLE) { *steps = s2050; *n = 4; } /* round 138: Blue Kaioken x20..x50 */
        else if (k135 == 20) { *steps = s2030; *n = 2; }
        else if (k135 == 30) { *steps = s3050; *n = 3; }
        else if (k135 == 60) { *steps = s60100; *n = 5; }
        else if (k135 == 50) { *steps = s50100; *n = 6; }
        return k135;
    }
    switch (chara) {
    /* Round 38: the low steps belong to the Estado Kaioken now; the forms are the dangerous ones ("al Limite"):
       Goku Kaioken x3 -> x4, the Kaioken x20 forms x20 / x30 (x30 only under 35% health, and it burns health),
       the What If Kaioken x10 forms x10. */
    case 231: case 396: *steps = s4; *n = 1; nom = 3; break;
    case 560: *steps = s2030; *n = 2; nom = 20; break; /* Round 77: x20, x30 (<35% HP) */
    /* Round 49: Maximo Kaioken (Goku Medio Traje 5 / Peliculas / U.18) and Kaioken Trascendental (Uub, Krillin and
       Tenshinhan U.9): x100 (the form's own power), x150 under 50% health, x200 under 25%. */
    /* Goku (Medio) Traje 5: Kaioken x50 (x30..x50). Goku (Medio Peliculas Z): Trajes 1-2 the film's x20, Traje 3
       Kaioken x50, Traje 4 Maximo Kaioken x60..x100. */
    case 232: if (costume == 4) { *steps = s3050; *n = 3; nom = 30; } else { *steps = s2030; *n = 2; nom = 20; } break; /* Round 77 */
    case 397: if (costume == 3) { *steps = s60100; *n = 5; nom = 60; } else if (costume == 2) { *steps = s3050; *n = 3; nom = 30; } else { *steps = s20; *n = 1; nom = 20; } break; /* Round 77 */
    case 455: *steps = s50100; *n = 6; nom = 100; break; /* Round 76: Goku (U.18) Maximo Kaioken x50..x100, capped at x100 */
    case 464: *steps = s50100; *n = 6; nom = 100; break; /* round 145: Uub (U.18) Maximo Kaioken x50..x100 */
    case 807: *steps = sTras; *n = 3; nom = 200; break; /* round 145: Uub (U.18) Kaioken Trascendido: x120, x150 (under 75% health), x200 (under 40%) */
    case 557: case 559: *steps = s50100; *n = 6; nom = 50; break; /* Krillin / Tenshinhan (U.9) Traje 6: Trascendental x50..x100 */
    /* Round 49: Goku Blue Kaioken is Blue x2 (its power) and climbs the Kaioken over the Blue up to x20. */
    case 198: case 363: *steps = sBlue; *n = 6; nom = 2; break; /* Round 77: remove x11..x19 */
    /* Round 77: What If Kaioken al Limite: x10, and x20 under 35% health. */
    case 581: case 582: case 583: case 584: *steps = s1020; *n = 2; nom = 10; break;
    default: return 0;
    }
    nm = Port_CharaName(chara); /* only where that id really is a Kaioken form in this edition */
    if (!nm) return 0;
    for (i = 0; nm[i]; i++) if (nm[i] == 'K' && nm[i + 1] == 'a' && nm[i + 2] == 'i' && nm[i + 3] == 'o') return nom;
    return 0;
}
/* Round 49: the health (%) under which a form's step opens (101: always open). */
static int kk_form_gate(int chara, int mult) {
    if (chara == 807) return mult >= 200 ? 40 : mult >= 150 ? 75 : 101; /* round 145 */
    if (mult >= 200) return 25;
    if (mult >= 150) return 50;
    if (mult == 30) return 35;
    if (chara >= 581 && chara <= 584 && mult == 20) return 35;
    if (mult == 20 && r135_card(chara) && r135_card(chara)->owner == R135_ID_GOKU_BLACK_WHAT_IF) return 101; /* round 137: his forms climb to x20 at any health */
    if (mult == 20 && r135_card(chara) && r135_card(chara)->owner == R135_ID_VEGETA_BLACK_WHAT_IF) return 101; /* round 138: and Vegeta Black's */
    if (mult == 20 && r135_card(chara)) { int t135; for (t135 = 0; t135 < 8; t135++) { const R135Outfit *o135 = r135_outfit(chara, t135); if (o135 && o135->kform == 10) return 35; } } /* round 135 */
    return 101;
}
/* 100 * current step / nominal step of the Kaioken form this fighter is in, 0 if none. */
int Port_KaiokenFormPct(int actor) {
    const int *st; int n, nom;
    BtlActJChr *c; BtlActJMember *m;
    if (actor < 0 || actor >= EXH_N) return 0;
    c = BtlChar_Get(actor); m = c ? BtlMember_GetActive(c) : NULL;
    if (!m || m->chara != sKfChara[actor]) return 0;
    nom = kk_form_range(m->chara, m->costume, &st, &n);
    if (nom <= 0 || sKfStep[actor] < 0 || sKfStep[actor] >= n) return 0;
    return st[sKfStep[actor]] * 100 / nom;
}
static void kk_form_tick(int actor, int cid, BtlActJGauge *g, BtlActJMember *m, int now, int combo) {
    const int *st; int n, nom = m ? kk_form_range(cid, m->costume, &st, &n) : 0, want = 0, hpMax;
    long long base, riv;
    if (nom <= 0) { sKfChara[actor] = -1; sKfStep[actor] = 0; sKfLastMult[actor] = 0; return; }
    if (sKfChara[actor] != cid) {
        sKfChara[actor] = cid; sKfStep[actor] = 0; sKfNext[actor] = now + 60;
        battle_log("KAIOKEN-FORM actor=%d chara=%d enters at x%d (up to x%d)", actor, cid, st[0], st[n - 1]);
    }
    base = Port_CharaPowerValue(cid, m->costume) / nom; riv = kk_rival_power(actor);
    hpMax = *(int *)((unsigned char *)g + 4);
    if (base < 1) base = 1;
    { int hpPct = hpMax > 0 ? (int)((long long)g->health * 100 / hpMax) : 100, lim = n - 1, low = hpPct < 35;
      while (lim > 0 && hpPct >= kk_form_gate(cid, st[lim])) lim--; /* round 38/49: the top steps only in desperation */
      if (sKfStep[actor] > lim) { sKfStep[actor] = lim; battle_log("KAIOKEN-FORM-DOWN actor=%d chara=%d x%d (health back over the gate)", actor, cid, st[lim]); }
      if (combo >= 0) { /* round 39: a player steps by hand */
          want = sKfStep[actor] > lim ? lim : sKfStep[actor];
          if (combo > 0) { want = sKfStep[actor] < lim ? sKfStep[actor] + 1 : 0; sKfNext[actor] = now; }
      } else {
      while (want < lim && base * st[want] - riv < riv / 10) want++;
      if (low && riv * 2 > base * st[want] && want < lim) want++; /* desperation */
      /* Round 49: the CPU keeps x200 for when it is really needed: losing badly or about to fall. */
      if (st[want] >= 200 && hpPct >= 15 && riv < base * 150) want--; } }
    sKfLastMult[actor] = st[sKfStep[actor]];
    { /* round 38/49: the steps over the form's own burn health (never under 15%): x10 0.25%/s, x20 0.5, x30 0.75,
         x150 2, x200 3; x10 and up pulse the aura, faster the higher */
      int mlt = st[sKfStep[actor]], b = mlt <= nom && cid != 807 ? 0 : mlt >= 200 ? 300 : mlt >= 150 ? 200 : mlt >= 30 ? 75 : mlt >= 20 ? 50 : mlt >= 10 ? 25 : 0;
      if (b > 0 && hpMax > 0 && BtlChar_FrameMod(30) == 0) {
          int floorHp = hpMax / 100 * 15, d = hpMax / 10000 * b;
          if (g->health - d > floorHp) g->health -= d;
      }
      if (mlt >= 10 && BtlChar_FrameMod(mlt >= 150 ? 45 : mlt >= 100 ? 90 : 180) == 0) { extern void Port_KaiokenPulse(int); Port_KaiokenPulse(actor); }
    }
    if (want > sKfStep[actor] && now >= sKfNext[actor]) {
        sKfStep[actor]++; sKfNext[actor] = now + 60;
        { extern void Port_KaiokenLook(int, int, int); Port_KaiokenLook(actor, 1, 1); } /* round 39: every step up is felt */
        battle_log("KAIOKEN-FORM-STEP actor=%d chara=%d x%d (wants x%d) by=%s", actor, cid, st[sKfStep[actor]], st[want], combo >= 0 ? "human" : "cpu");
    } else if (want < sKfStep[actor] && (now >= sKfNext[actor] || combo > 0)) {
        sKfStep[actor] = combo > 0 ? want : sKfStep[actor] - 1; sKfNext[actor] = now + 120;
        battle_log("KAIOKEN-FORM-DOWN actor=%d chara=%d x%d", actor, cid, st[sKfStep[actor]]);
    }
}
/* Round 49: ki a second at a step (x2..x5 as round 45; x10 and up 450 per x10). */
static int kk_cost_sec(int lv) {
    static const int low[6] = {0, 60, 90, 150, 210, 450};
    if (lv <= 0) return 0;
    if (lv < 6) return low[lv];
    return kKkSteps[lv > KK_TOP ? KK_TOP : lv] * 45;
}
/* Round 49: what coming down costs. From x10 4 s sore (slower, no climbing), from x50 8 s, from x100 the state goes
   out and stays locked 15 s. */
static void kk_after_drop(int actor, int cid, int was, int now) {
    if (was >= 100) {
        sKkStage[actor] = 0; sKkManual[actor] = 0; sKkWantH[actor] = 0; sKkLock[actor] = now + 450; sKkSore[actor] = 240;
        battle_log("KAIOKEN-BURNOUT actor=%d chara=%d out of x100: locked 15 s", actor, cid);
    } else if (was >= 50) sKkSore[actor] = 240;
    else if (was >= 10) sKkSore[actor] = 120;
}
/* Round 49: the rival's health (%), 100 when there is none. */
static int kk_rival_hp_pct(int actor) {
    int t = Port_CamTarget(actor);
    BtlActJChr *e; BtlActJGauge *eg; int mx;
    if (t < 0 || t >= EXH_N || t == actor || !Port_IsEnemy(actor, t)) return 100;
    e = BtlChar_Get(t); eg = e ? BtlMember_GetActiveGauge(e) : NULL;
    if (!eg) return 100;
    mx = *(int *)((unsigned char *)eg + 4);
    return mx > 0 ? (int)((long long)eg->health * 100 / mx) : 100;
}
/* Round 49: the rival is far and not attacking: no reason to burn ki on a higher step. */
static int kk_rival_far(int actor) {
    int t = Port_CamTarget(actor);
    float *a, *b, dx, dy, dz;
    BtlActJChr *e;
    if (t < 0 || t >= EXH_N || t == actor || !Port_IsEnemy(actor, t)) return 0;
    e = BtlChar_Get(t);
    if (!e || BtlAct_IsTechniqueId(BtlAct_GetCurrent(e))) return 0;
    a = (float *)BtlChar_GetPos(BtlChar_Get(actor)); b = (float *)BtlChar_GetPos(e);
    if (!a || !b) return 0;
    dx = a[0] - b[0]; dy = a[1] - b[1]; dz = a[2] - b[2];
    return dx * dx + dy * dy + dz * dz > 90.0f * 90.0f;
}
/* Round 49: the HUD's extras: sore / locked frames left and the fighter's top step. */
void Port_KaiokenHudEx(int actor, int *sore, int *lock, int *top) {
    if (sore) *sore = 0;
    if (lock) *lock = 0;
    if (top) *top = 0;
    if (actor < 0 || actor >= EXH_N) return;
    if (sore) *sore = sKkSore[actor];
    if (lock) *lock = sKkLock[actor] > sKkClock[actor] ? sKkLock[actor] - sKkClock[actor] : 0;
    if (top) { BtlActJChr *c = BtlChar_Get(actor); BtlActJMember *m = c ? BtlMember_GetActive(c) : NULL; *top = m ? Port_KaiokenCap(m->chara, m->costume) : 0; }
}
/* Round 49: the step a fighter is at (state or form), for the effects. */
int Port_KaiokenStepNow(int actor) {
    int lv = 0;
    Port_KaiokenHud(actor, &lv, NULL);
    return lv;
}
static double u9_kaioken_mult(int actor) {
    if (actor < 0 || actor >= EXH_N || sKkOff[actor] || sKkStage[actor] <= 0 || sKkStage[actor] > KK_TOP) return 1.0;
    return (double)kKkSteps[sKkStage[actor]];
}
/* Called every frame for a living fighter. */
static void u9_kaioken_tick(int actor, int cid, BtlActJGauge *g) {
    extern void Port_KaiokenLook(int, int, int);
    BtlActJChr *c = BtlChar_Get(actor);
    BtlActJMember *m = c ? BtlMember_GetActive(c) : NULL;
    int cap = m ? Port_KaiokenCap(cid, m->costume) : 0, on, top = 0, want = 0, combo, cut = 0;
    int *ki = (int *)((unsigned char *)g + 12), hpMax = *(int *)((unsigned char *)g + 4);
    int now = ++sKkClock[actor];
    /* Round 30f: Android Yamcha (U.9) runs on Dr. Gero's reactor, kept by Bulma: his ki comes back on its own. */
    if ((cid == 490 || cid == 558) && BtlChar_FrameMod(30) == 0) {
        int kMax = *(int *)((unsigned char *)g + 16);
        if (kMax > 0 && *ki < kMax) *ki = (*ki + 400 > kMax) ? kMax : *ki + 400;
    }
    if (cid != sKkPrev[actor] && sKkPrev[actor] >= 0 && (sKkPrev[actor] == 464 || kk_form_range(sKkPrev[actor], m ? m->costume : 0, &(const int *){0}, &(int){0}) > 0)) { /* round 38: any Kaioken form */
        sKkLock[actor] = now + (sKfLastMult[actor] >= 200 ? 600 : 300); /* round 49: out of x200, 20 s */
        battle_log("KAIOKEN-SPENT actor=%d chara=%d (out of the Kaioken form at x%d: %d s without the state)", actor, cid, sKfLastMult[actor], sKfLastMult[actor] >= 200 ? 20 : 10);
    }
    sKkPrev[actor] = cid;
    if (sKkSore[actor] > 0) sKkSore[actor]--;
    combo = kk_human_combo(actor, c); sKkComboNow[actor] = combo; /* round 45 (read once per frame: it keeps the hold) */ /* round 45: -1 the CPU, 0 nothing, 1 up, 2 down, 3 off */
    kk_form_tick(actor, cid, g, m, now, kk_form_range(cid, m ? m->costume : 0, &(const int *){0}, &(int){0}) > 0 ? (combo < 0 ? -1 : combo == 1) : -1); /* round 32: inside a form, L2 + Square takes the next step */
    if (cap <= 0) {
        sKkOff[actor] = 0; sKkStage[actor] = 0;
        if (sKkLook[actor]) { Port_KaiokenLook(actor, 0, 0); sKkLook[actor] = 0; }
        return;
    }
    while (top < KK_TOP && kKkSteps[top + 1] <= cap) top++;
    if (combo > 0) { /* round 45: the player picks the step */
        /* round 49: one press = one step above the current one (presses made while the body is locked no longer pile up) */
        if (combo == 1) { if (!sKkManual[actor]) { sKkManual[actor] = 1; sKkWantH[actor] = 1; } else if (sKkWantH[actor] < top && sKkWantH[actor] <= sKkStage[actor]) sKkWantH[actor] = sKkStage[actor] + 1; }
        else if (combo == 2) { if (sKkWantH[actor] > 0) sKkWantH[actor]--; if (sKkWantH[actor] <= 0) { sKkManual[actor] = 0; cut = 1; } }
        else { sKkManual[actor] = 0; sKkWantH[actor] = 0; cut = 1; }
        battle_log("KAIOKEN-MANUAL actor=%d chara=%d %s -> %s x%d", actor, cid, combo == 1 ? "up (L2 + Square)" : combo == 2 ? "down (L2 + Down + Square)" : "off (L2 + Square held)",
                   sKkManual[actor] ? "on" : "out", kKkSteps[sKkWantH[actor] < top ? sKkWantH[actor] : top]);
    }
    if (combo >= 0) { /* a player's Kaioken is the step he picked (none until he lights it) */
        if (sKkManual[actor] && !sKkOff[actor] && now >= sKkLock[actor]) {
            want = sKkWantH[actor] < top ? sKkWantH[actor] : top;
            if (sKkSore[actor] > 0 && want > sKkStage[actor]) want = sKkStage[actor];
        }
    }
    else if (!sKkOff[actor] && now >= sKkLock[actor]) {
        long long own = Port_CharaPowerValue(cid, m->costume), riv = kk_rival_power(actor);
        int hpPct = hpMax > 0 ? (int)((long long)g->health * 100 / hpMax) : 100, rivPct = kk_rival_hp_pct(actor), ctop = top;
        int losing = hpPct + 15 < rivPct, desperate = hpPct < 25, far = kk_rival_far(actor);
        if (own < 1) own = 1;
        /* Round 49: the CPU knows what each step costs. A body that broke under the strain keeps under that step for
           30 s; x60 and up only when losing or desperate; x100 only under 35% health or against a monster. */
        if (sKkCpuCap[actor] > 0 && now < sKkCpuCapUntil[actor] && ctop > sKkCpuCap[actor]) ctop = sKkCpuCap[actor];
        if (!losing && !desperate) while (ctop > 0 && kKkSteps[ctop] > 50) ctop--;
        if (hpPct >= 35 && riv < own * 60) while (ctop > 0 && kKkSteps[ctop] >= 100) ctop--;
        if (riv > own) while (want < ctop && own * kKkSteps[want] < riv + riv / 10) want++;
        if (desperate && riv * 2 > own && want < ctop) want++; /* desperation */
        if (rivPct < 15 && want < ctop && want < 6) want++;   /* round 49: the finishing push */
        { int kc = kk_cost_sec(want) * kk_mastery(cid) / 100; /* round 49: ki for at least 6 s at that step */
          while (want > 0 && !desperate && kc * 6 > *ki) { want--; kc = kk_cost_sec(want) * kk_mastery(cid) / 100; } }
        if (sKkTens[actor] >= 700 && want > sKkStage[actor]) want = sKkStage[actor];             /* strained: no higher */
        if (sKkTens[actor] >= 850 && sKkStage[actor] > 1 && want >= sKkStage[actor]) want = sKkStage[actor] - 1; /* ease off before it breaks */
        if (far && want > sKkStage[actor]) want = sKkStage[actor];                                /* far away: save the ki */
        /* Round 47: the CPU climbs one step to punish a rival caught reeling or knocked down (3 s), with ki to spare and
           the strain low, then the normal choice brings it back down step by step (every 4 s). Every 20 s at most. */
        if (combo < 0 && Port_Setting("cpu_kaioken_punish", 1)) {
            int t = Port_CamTarget(actor), kMax = *(int *)((unsigned char *)g + 16);
            if (t >= 0 && t < EXH_N && t != actor && Port_IsEnemy(actor, t) && now >= sKkPunCd[actor]) {
                BtlActJChr *e = BtlChar_Get(t);
                int ea = e ? BtlAct_GetCurrent(e) : 0;
                if (ea >= 193 && ea <= 235 && kMax > 0 && *ki > kMax / 2 && sKkTens[actor] < 600) {
                    sKkPunUntil[actor] = now + 90; sKkPunCd[actor] = now + 600;
                    if (sKkPunSaid[actor] < 6) { sKkPunSaid[actor]++; battle_log("KAIOKEN-PUNISH actor=%d chara=%d rival actor%d reels (action %d): one step up for 3 s", actor, cid, t, ea); }
                }
            }
            if (now < sKkPunUntil[actor] && want < ctop) want++;
        }
        if (sKkSore[actor] > 0 && want > sKkStage[actor]) want = sKkStage[actor];
        /* Round 49e: the CPU keeps a ki reserve (guard, vanish, a beam): the logs showed it riding x5..x40 down to 0-700 ki
           (KAIOKEN-OFF). Under 1/6 of its ki it leaves the state at once, and it lights it again only from 3/10. Not when
           desperate (last stand). */
        if (combo < 0 && !desperate) {
            int kMax = *(int *)((unsigned char *)g + 16);
            if (kMax > 0 && (*ki < kMax / 6 || (sKkStage[actor] == 0 && *ki < kMax * 3 / 10))) {
                if (sKkStage[actor] > 0) { cut = 1; battle_log("KAIOKEN-RESERVE actor=%d chara=%d ki=%d/%d: out of the state to keep ki", actor, cid, *ki, kMax); }
                want = 0;
            }
        }
        if (combo >= 0 && want < 1) want = 1; /* round 39: lit by hand, at least x2 */
    }
    if (want > sKkStage[actor] && now >= sKkNext[actor]) {
        sKkStage[actor]++;
        sKkNext[actor] = now + (combo >= 0 ? 12 : 60); /* round 45: a player's own steps come quick */
        Port_KaiokenLook(actor, 1, BtlSeq_GetState() == 3);
        sKkLook[actor] = 1;
        battle_log("KAIOKEN-STEP actor=%d chara=%d x%d (wants x%d) by=%s", actor, cid, kKkSteps[sKkStage[actor]], kKkSteps[want], combo >= 0 ? "human" : "cpu");
    } else if (want < sKkStage[actor] && (now >= sKkNext[actor] || sKkOff[actor] || now < sKkLock[actor] || cut)) {
        int was = kKkSteps[sKkStage[actor]];
        sKkStage[actor] = (sKkOff[actor] || now < sKkLock[actor] || cut) ? 0 : sKkStage[actor] - 1;
        sKkNext[actor] = now + (combo >= 0 ? 12 : 120);
        kk_after_drop(actor, cid, was, now);
        battle_log("KAIOKEN-DOWN actor=%d chara=%d x%d -> x%d", actor, cid, was, kKkSteps[sKkStage[actor]]);
    }
    on = sKkStage[actor] > 0;
    if (on != sKkLook[actor]) { Port_KaiokenLook(actor, on, 0); sKkLook[actor] = on; }
    if (BtlChar_FrameMod(30) != 0) return;
    if (on) Port_KaiokenLook(actor, 1, 0); /* a technique's end may have cleared the colour mode */
    if (sKkOff[actor]) {
        if (sKkTens[actor] > 0) sKkTens[actor] = sKkTens[actor] > 40 ? sKkTens[actor] - 40 : 0;
        if (*ki >= 30000) { sKkOff[actor] = 0; battle_log("KAIOKEN-READY actor=%d chara=%d ki=%d", actor, cid, *ki); }
        return;
    }
    if (on) {
        /* round 45: by step and by body: x5 starts to hurt, and the strain meter fills; full, the body gives a step */
        /* round 49: x10 and up, 450 ki and 0.25% health a second per x10 (x100: 4500 ki, 2.5%) */
        static const int strain[KK_TOP + 1] = {0, 0, 0, 0, 10, 25, 50, 75, 100, 125, 150, 175, 200, 225, 250},
                         tens[KK_TOP + 1] = {0, 0, 5, 10, 20, 40, 70, 100, 120, 140, 160, 180, 200, 225, 250}; /* Round 77 */
        int lv = sKkStage[actor], mp = kk_mastery(cid), kc = kk_cost_sec(lv) * mp / 100;
        *ki = *ki > kc ? *ki - kc : 0;
        if (strain[lv] > 0 && hpMax > 0 && !kk_android(cid)) {
            int floorHp = hpMax / 100 * 15, d = hpMax / 10000 * (strain[lv] * mp / 100);
            if (g->health - d > floorHp) g->health -= d;
        }
        /* Round 49: the strain is measured against the fighter's own top step: up to 40% of it the body recovers,
           40-70% it fills slowly (~40 s), above 70% fast (10-15 s at the top). Before, it only filled from x3 up, so
           after a break (left at 700) every climb past x20 broke again at once. */
        {
            int r = cap > 0 ? kKkSteps[lv] * 100 / cap : 100, dt;
            if (r <= 40) dt = -30;
            else if (r <= 70) dt = 25 * mp / 100;
            else dt = (r >= 100 ? 90 : 70) * mp / 100;
            if (sKkTensHold[actor] > 0) { sKkTensHold[actor]--; if (dt > 0) dt = 0; }
            if (dt > 0 && kak_kebia(cid)) dt = dt * 3 / 4; /* round 148: the machine carries part of it */
            if (kk_android(cid)) dt = -40; /* round 61: a machine does not tire */
            sKkTens[actor] += dt;
            (void)tens;
        }
        if (sKkTens[actor] < 0) sKkTens[actor] = 0;
        if (sKkTens[actor] >= 1000 && lv >= 2) {
            sKkTens[actor] = 500; sKkTensHold[actor] = 3; sKkStage[actor]--; sKkNext[actor] = now + 120;
            kk_after_drop(actor, cid, kKkSteps[lv], now);
            if (sKkWantH[actor] > sKkStage[actor]) sKkWantH[actor] = sKkStage[actor];
            if (combo < 0) { /* round 49: the CPU learns where its body gives way */
                sKkBreaks[actor]++; sKkCpuCap[actor] = sKkStage[actor] > 1 ? sKkStage[actor] : 1; sKkCpuCapUntil[actor] = now + 900;
                battle_log("KAIOKEN-LEARN actor=%d chara=%d keeps under x%d for 30 s (break %d)", actor, cid, kKkSteps[sKkCpuCap[actor]], sKkBreaks[actor]);
            }
            battle_log("KAIOKEN-STRAIN actor=%d chara=%d the body gives way: x%d -> x%d", actor, cid, kKkSteps[lv], kKkSteps[sKkStage[actor]]);
        }
        if (*ki < 5000) { sKkOff[actor] = 1; sKkManual[actor] = 0; sKkWantH[actor] = 0; battle_log("KAIOKEN-OFF actor=%d chara=%d ki=%d", actor, cid, *ki); }
        if (sKkStage[actor] >= 5 && BtlChar_FrameMod(kKkSteps[sKkStage[actor]] >= 80 ? 60 : kKkSteps[sKkStage[actor]] >= 40 ? 90 : 180) == 0) { extern void Port_KaiokenPulse(int); Port_KaiokenPulse(actor); } /* round 39/49: x10 and up burns visibly, faster the higher */
    } else if (sKkTens[actor] > 0) sKkTens[actor] = sKkTens[actor] > 40 ? sKkTens[actor] - 40 : 0; /* round 45: the strain eases out of it */
}
/* Round 30: per-fighter multipliers of the native stat curves (btl_char_status.c): row 4 melee damage, 6 ki blast,
   7 damage taken (lower = tougher), 8 speed, 9 Blast 2, 10 Ultimate. Offline only (online stays the stock game). */
/* Round 145: Uub (U.18): what his own Kaioken adds to him. Maximo Kaioken (464): a steady push. Kaioken Trascendido
   (807): the inflated body of the manga, harder and faster than the number says, and it breaks sooner (row 7: more is worse). */
static float uub_passive(int cid, int row) {
    if (Port_IsBeta25()) return 1.0f;
    if (cid == 464) return row == 4 ? 1.08f : row == 8 ? 1.05f : 1.0f;
    if (cid != 807) return 1.0f;
    return row == 4 ? 1.25f : row == 6 ? 1.05f : row == 7 ? 1.10f : row == 8 ? 1.12f : row == 9 || row == 10 ? 1.15f : 1.0f;
}
float Port_StatRowMul(int actor, int row) {
    extern int Port_NetActive(void), BattleReplay_IsActive(void);
    if (actor < 0 || actor >= EXH_N || Port_NetActive() || BattleReplay_IsActive()) return 1.0f;
    if (!Port_Setting("r26_mechanics", 1)) return 1.0f;
    BtlActJChr *c = BtlChar_Get(actor);
    BtlActJMember *m = c ? BtlMember_GetActive(c) : NULL;
    if (!m) return 1.0f;
    { int pct = Port_KaiokenFormPct(actor); /* round 32: the step inside a Kaioken form, both ways */
      if (pct > 0 && pct != 100 && (row == 4 || row == 6 || row == 7 || row == 9 || row == 10 || row == 8)) {
        long long own = Port_CharaPowerValue(m->chara, m->costume), eff = Port_ActorEffectivePower(actor);
        float f = eff >= own ? ps_off_ratio(eff, own, row == 7 ? 2.0f : 4.0f) : 1.0f / ps_off_ratio(own, eff, row == 7 ? 2.0f : 4.0f);
        { float ub = uub_passive(m->chara, row);
        if (row == 7) return ub / f;
        if (row == 8) return ub * (f > 1.0f ? 1.0f + (f - 1.0f) * 0.2f : 1.0f);
        return f * ub; }
      } }
    if (Port_KaiokenCap(m->chara, m->costume) > 0) { /* round 30f: the Estado Kaioken reaches his blows and his guard */
        long long own = Port_CharaPowerValue(m->chara, m->costume), eff = Port_ActorEffectivePower(actor);
        float f = ps_off_ratio(eff, own, row == 7 ? 2.0f : 4.0f); /* x4 damage, half the damage taken at most */
        float tien = (m->chara == 491 && (row == 6 || row == 9 || row == 10)) ? 1.3f : 1.0f;
        if (row == 4 || row == 6 || row == 9 || row == 10) return f * tien;
        if (row == 7) return 1.0f / f;
        if (row == 8) return (sKkSore[actor] > 0 ? 0.85f : 1.0f) * (f > 1.5f ? 1.15f : 1.0f + (f - 1.0f) * 0.3f);
        return 1.0f;
    }
    { int kp = kak_row_pct(m->chara, m->costume, row); if (kp != 100) return (float)kp / 100.0f; } /* round 145: Ego and Instinct */
    if (r135_card(m->chara)) { /* round 146: the passives of Sadala's warriors, Freezer and Beerus */
        BtlActJGauge *kg = BtlMember_GetActiveGauge(c);
        int kmx = kg ? ct_read(kg, 4) : 0, kp = kak_passive(m->chara, row, kmx > 0 ? (int)((long long)kg->health * 100 / kmx) : 100);
        if (kp != 100) return (float)kp / 100.0f;
    }
    switch (m->chara) {
    case 490: case 558: /* Android Yamcha (U.9): a cyborg body (round 30f) */
        if (row == 7) return 0.85f;
        if (row == 8) return 1.1f;
        break;
    case 491: case 559: /* Tenshinhan (U.9) and his Kaioken x20: his ki techniques hit harder */
        if (row == 6 || row == 9 || row == 10) return 1.3f;
        break;
    case 464: case 807: return uub_passive(m->chara, row); /* round 145 */
    case 813: /* Trunks (U.12) Ultra Super Saiyajin: strength and toughness, paid with speed (round 30g: sharper) */
        if (row == 4) return 1.5f;
        if (row == 9 || row == 10) return 1.25f;
        if (row == 7) return 0.7f;
        if (row == 8) return 0.7f;
        break;
    case 511: /* Trunks (U.12) Super Saiyajin: the fast half of the switch (round 30g: faster, sharper ki) */
        if (row == 8) return 1.3f;
        if (row == 6) return 1.1f;
        break;
    default: break;
    }
    return 1.0f;
}

long long Port_ActorEffectivePower(int actor) {
    if (actor < 0 || actor >= EXH_N) return 0;
    BtlActJChr *c = BtlChar_Get(actor);
    BtlActJMember *m = c ? BtlMember_GetActive(c) : NULL;
    if (!m) return 0;
    extern long long Port_CharaPowerValue(int, int);
    long long p = Port_CharaPowerValue(m->chara, m->costume);
    if (p <= 0) p = 1;
    if (copy_grab_chara(m->chara)) {
        if (sCopiedPower[actor] > p) {
            p = sCopiedPower[actor];
        }
        if (sCopiedBonus[actor] > 0) {
            p += sCopiedBonus[actor];
        }
    }
    if (moro_is_chara(m->chara) && (sMoroAbsorbed[actor] > 0 || sMoroAbsorbedPower[actor] > p)) {
        int s = sMoroAbsorbed[actor];
        long long boosted = (s <= 200)
            ? r6_sat_add_pct(p, s, 150)
            : r6_sat_add_pct(p, 1600 + 3 * (s - 200), 1200);
        if (sMoroAbsorbedPower[actor] > boosted) {
            boosted = sMoroAbsorbedPower[actor];
        }
        p = boosted;
    }
    if (broly_tier(m->chara) > 0 && sBrolyFury[actor] > 0) {
        int f = sBrolyFury[actor];
        p = r6_sat_add_pct(p, f, broly_tier(m->chara) == 2 ? 100 : 200);
    }
    if (sKkStage[actor] > 0) { /* round 30f: whoever has the Estado Kaioken lit */
        /* Round 30d: integer math only. The port links no __floatdidf (long long -> double): the stub quits the game. */
        long long m1000 = (long long)(int)(u9_kaioken_mult(actor) * 1000.0);
        if (m1000 > 1000) p = r6_sat_add_pct(p, m1000 - 1000, 1000); /* round 138: from 4,500B up any step jumped to the 9T limit */
    }
    { int pct = Port_KaiokenFormPct(actor); /* round 32: the step inside a Kaioken form (integer math, see above) */
      if (pct > 100) p = r6_sat_add_pct(p, pct - 100, 100); /* round 138: the same */
      else if (pct > 0 && pct < 100) p = p / 100 * pct + p % 100 * pct / 100; }
    if (ue_is_chara(m->chara) && sUeEgo[actor] > 0) {
        p = r6_sat_add_pct(p, sUeEgo[actor] * 3, 400); /* hasta +150% con tope 200 */
    }
    if (m->chara == 606 && sGanosGrowth10[actor] > 0) {
        p = r6_sat_add_pct(p, sGanosGrowth10[actor], 1000); /* +1.5%/s, saturating */
    }
    if (gomah_is_chara(m->chara) && sGomahAdapt[actor] > 0 && gomah_on() && r128_gomah_live(actor, m->chara)) {
        if (r128_on()) p = r6_sat_add_pct(p, mech_r128_gomah_power_pct(m->chara, gomah_eye_fixed(m->chara, m->costume), sGomahAdapt[actor]), 100);
        else p = r6_sat_add_pct(p, sGomahAdapt[actor] * 3, 200);  /* +1.5% per adaptation stack */
    }
    if (gomah_is_chara(m->chara) && sGomahChase[actor] > p && gomah_on() && r128_gomah_live(actor, m->chara)) p = sGomahChase[actor]; /* round 37 */
    if (r6_is_bergamo(m->chara) && sBergamoStacks[actor] > 0) {
        p = r6_sat_add_pct(p, sBergamoStacks[actor], 100);  /* +1% per absorption stack, no design cap */
    }
    if ((r135_mech(m->chara) == 426 || r135_mech(m->chara) == 355 || r135_mech(m->chara) == 357) && sBlackZenkai[actor] > 0) {
        int z = sBlackZenkai[actor];
        if (r135_mech_costume(m->chara, m->costume) == 5) {
            p = r135_mech(m->chara) == 357 ? r6_sat_add_pct(p, z, 100) : r6_sat_add_pct(p, z * 3LL, 400); /* T6 Potenciado sin tope */
        } else {
            p = r135_mech(m->chara) == 357 ? r6_sat_add_pct(p, z * 11LL, 1800) : r6_sat_add_pct(p, z, 200);
        }
    }
    if (m->chara == 544 && sDyTier[actor] > 0) p += (p / 100) * ai_r113_dy_power_pct(sDyTier[actor]); /* round 94 */
    p = r120_power(actor, m->chara, p); /* round 120: Saitama's adaptation, Shaggy's phase */
    return p;
}

/* Round 50: the great apes and the giants keep their authored health (their bar is part of the size). */
int Port_CharaKeepsHealth(int cid) {
    cid = r135_twin(cid); /* round 135 */
    int norm = (!Port_IsBeta25() && cid >= 330 && cid <= 417) ? (cid - 330 + 165) : cid;
    return norm == 30 || norm == 124 || norm == 169 || norm == 174 || norm == 175 || norm == 176 || norm == 180 || norm == 188 ||
           norm == 196 || norm == 228 || cid == 318 || cid == 326 || cid == 327 || cid == 328 || cid == 509 || cid == 592 ||
           cid == 594 || r6_is_giant_chara(cid);
}
void Port_RosterHealthLog(int chara, int costume, int from, int to) { fprintf(stderr, "bt3: roster health: chara %d costume %d %d -> %d (power curve)\n", chara, costume, from, to); }
int Port_ActorCollapseSerial(int actor) { return (actor >= 0 && actor < EXH_N) ? sCollapseSerial[actor] : 0; }
int Port_WasActorExhausted(int actor) {
    if (!Port_Setting("form_exhaustion_enabled", 1)) return 0;
    return (actor >= 0 && actor < EXH_N) ? sExhaustedActor[actor] : 0;
}
/* Round 27am: the form the actor last collapsed out of (-1 none), for the CPU's form memory. */
int Port_ActorExhaustedFrom(int actor) {
    return (actor >= 0 && actor < EXH_N) ? sExhaustedFrom[actor] : -1;
}

/* Read-only state getters for the CPU tactics module (btl_act_j.c). */
int Port_FormStaminaOf(int actor) {
    if (actor < 0 || actor >= EXH_N) return -1;
    return Port_Setting("form_exhaustion_enabled", 1) ? sFormStamina[actor] : 100000; /* off: always fresh */
}

/* Round 29b: stamina per second the actor's current form drains (100000 = a full bar), for the CPU's step-downs. */
int Port_FormDrainPerSec(int actor) {
    if (!Port_Setting("form_exhaustion_enabled", 1) || actor < 0 || actor >= EXH_N || !sFormDrainActive[actor]) return 0;
    return sFormDrainRate[actor];
}

/* Round 167: the bar the actor would climb with now, and what a form drains a second (-1: not seen yet) */
static short sR167Rate[2048];
int Port_R167FormRate(int chara, int costume) {
    const R165Wear *w;
    if (chara < 0 || chara >= 2048 || !Port_Setting("form_exhaustion_enabled", 1)) return 0;
    w = r165_wear(chara, costume);
    if (w && w->period) return w->step * 300 / w->period;
    return sR167Rate[chara] - 1;
}

#include "mech_r176.h"
#define R176_MEMBERS 6
#define R176_VOID_TIER 8
typedef struct { void *who; MechR176 s; int was, act, tech, drained, falling; } R176Mem; /* round 176: mod_r176_cape.inc */
static R176Mem sR176[EXH_N][R176_MEMBERS];
static int sR176Hold[EXH_N], sR176Open[EXH_N];
static int r176_locked(int i, int target);
#include "mod_r170_wear.inc" /* round 170 */
int Port_FormDrainActive(int actor) {
    if (!Port_Setting("form_exhaustion_enabled", 1)) return 0;
    return (actor >= 0 && actor < EXH_N) ? sFormDrainActive[actor] : 0;
}

int Port_ActorEgo(int actor) {
    return (actor >= 0 && actor < EXH_N) ? sUeEgo[actor] : 0;
}

int Port_ActorZenkai(int actor) {
    return (actor >= 0 && actor < EXH_N) ? sBlackZenkai[actor] : 0;
}

int Port_ActorBrolyFury(int actor) {
    return (actor >= 0 && actor < EXH_N) ? sBrolyFury[actor] : 0;
}
static int sBrolyPeak[EXH_N];
int Port_ActorBrolyFuryPeak(int actor) { return (actor >= 0 && actor < EXH_N) ? sBrolyPeak[actor] : 0; } /* round 90: the fight report */

/* ---------------- Round 93/94: Hit's time and Dyspo's light speed ---------------- */
static int r93_rival(int actor) {
    extern int Port_CamTarget(int); extern int Port_IsEnemy(int, int);
    int t = Port_CamTarget(actor);
    return (t >= 0 && t < BtlChar_GetCount() && t != actor && Port_IsEnemy(actor, t)) ? t : -1;
}
/* Hit starts his time: wantLag 1 = the Retraso del Tiempo (Manga only). 1 if it started. */
int Port_HitTimeSkipStart(int actor, int wantLag) {
    extern int Port_ClashActorBusy(int);
    extern void Port_SpeedStateLook(int, int, int);
    BtlActJChr *c; BtlActJMember *m; int riv, strong = 0, mode, tier = 0; AiR93Ts t;
    if (actor < 0 || actor >= EXH_N || Port_NetActive() || BattleReplay_IsActive() || !Port_HitTimeSkipReady(actor)) return 0;
    c = BtlChar_Get(actor); m = c ? BtlMember_GetActive(c) : NULL;
    if (!m || Port_ClashActorBusy(actor)) return 0; /* (frozen and scene checks: the callers) */
    riv = r93_rival(actor);
    if (riv >= 0) { long long a = Port_ActorEffectivePower(actor), b = Port_ActorEffectivePower(riv); strong = (a > 0 && b / 2 > a) ? 1 : 0; }
    { int anime = (m->costume == 2 || m->costume == 3); /* round 113: Traje 3 / 4 */
      mode = anime ? 2 : (wantLag ? 1 : 0); }
    if (mode == 1 && riv < 0) mode = 0;
    if (mode == 2) tier = ai_r93_pp_tier(sPpStacks[actor]);
    t = ai_r93_ts(mode, tier, strong);
    if (mode == 1) { /* round 113: the Retraso del Tiempo lasts 3 s */
        t.dur = AI_R113_LAG_TICKS; t.cd = AI_R113_LAG_CD;
        sHitTimeSkipCd[actor] = t.cd; sLagLeft[riv] = t.dur; sLagRate[riv] = t.rivalRatePct;
    } else { /* round 113: the Salto Temporal is a mode with steps (L2 + Square up, L2 + Down + Square down, held 1 s off) */
        int fill = ai_r113_ht_fill(1, tier, strong);
        sHtLv[actor] = 1; sHtStrain[actor] = 0; sHtEl[actor] = 0; sHtStrong[actor] = strong; sHtTier[actor] = tier; sHtAnime[actor] = mode == 2;
        sTsBlind[actor] = ai_r113_ht_blind(1, strong); sTsRate[actor] = ai_r113_ht_rate_pct(1); sTsLanded[actor] = 0;
        sTsLeft[actor] = ai_r113_ht_left(0, fill);
        t.dur = sTsLeft[actor]; t.blind = sTsBlind[actor]; t.cd = 0; sHitTimeSkipCd[actor] = 0;
    }
    Port_SpeedStateLook(actor, 1, mode == 2 ? 2 + tier : 1);
    battle_log("HIT-TIME actor=%d mode=%s tier=%d ticks=%d unaware=%d strong=%d rival=%d", actor, mode == 1 ? "lag" : mode == 2 ? "anime-skip" : "skip", tier, t.dur, t.blind, strong, riv);
    if (sR93Said[actor]++ < 12)
        fprintf(stderr, "bt3: hit: actor%d %s: %d ticks, the rival unaware %d, cooldown %d%s\n", actor,
                mode == 1 ? "Retraso del Tiempo (the rival's clock slows)" : "Salto Temporal (his own clock at x2)", t.dur, t.blind, t.cd, strong ? " (a rival over twice his power: halved)" : "");
    return 1;
}
/* The rival does not see Hit inside the unaware part: no guard, no vanish, no Z-Counter against his blows. */
int Port_TimeBlind(int att, int def) {
    extern int Port_IsEnemy(int, int);
    if (att < 0 || att >= EXH_N || def < 0 || def >= EXH_N || Port_NetActive() || BattleReplay_IsActive()) return 0;
    { extern int Port_ActorWheelTurns(int); if (Port_ActorWheelTurns(def) >= 2) return 0; } /* round 149: two turns in, nothing is hidden from him */
    return (sTsBlind[att] > 0 && Port_IsEnemy(att, def)) ? 1 : 0;
}
/* The fighter's own clock: animations (btl_char_mgr.c) and the movement speed row (btl_char_status.c). */
float Port_ActorTimeRate(int actor) {
    float r = 1.0f;
    if (actor < 0 || actor >= EXH_N || Port_NetActive() || BattleReplay_IsActive()) return 1.0f;
    if (sTsLeft[actor] > 0) r *= (float)sTsRate[actor] / 100.0f;
    if (sDyTier[actor] > 0) r *= (float)ai_r113_dy_speed_pct(sDyTier[actor]) / 100.0f;
    if (sLagLeft[actor] > 0) r *= (float)sLagRate[actor] / 100.0f;
    return r;
}
/* Round 177: Goku (Super) Blue's ultimate is wound up for 166 frames (5.5 s) where a beam ultimate takes 50 to 65 and
   his other Kamehameha 40, and with it that of every Blue who fights with his moves (Sagas Super, Kakumei, DEATH
   BATTLE!, Goku and Shin). The wind-up runs faster; the shot itself, its damage and its cost are untouched. */
int Port_BeamLong(void) { return R177_BEAM_LONG; }
static int r177_beam(int actor, int cls) {
    extern int Port_R135Moves(int, int);
    BtlActJChr *c = (actor >= 0 && actor < EXH_N) ? BtlChar_Get(actor) : NULL;
    BtlActJMember *m = c ? BtlMember_GetActive(c) : NULL;
    return m && !Port_NetActive() && !BattleReplay_IsActive() && r177_long_beam(Port_R135Moves(m->chara, m->costume), cls);
}
float Port_BeamChargeRate(int actor, int cls) { return r177_beam(actor, cls) ? (float)R177_BEAM_RATE_PCT / 100.0f : 1.0f; }
int Port_BeamChargeCap(int actor, int cls) { return r177_beam(actor, cls) ? R177_BEAM_HOLD : 0; }
/* Round 113: Hit's time mode ends: cooldown by the strain used. */
static void r113_ht_end(int i) {
    sHitTimeSkipCd[i] = ai_r113_ht_cooldown(sHtStrain[i]);
    battle_log("HIT-TIME-END actor=%d step=%d strain=%d secs=%d cooldown=%d", i, sHtLv[i], sHtStrain[i] / 100, sHtEl[i] / 30, sHitTimeSkipCd[i]);
    sHtLv[i] = 0; sTsLeft[i] = 0; sTsBlind[i] = 0; sTsRate[i] = 100;
}
static void r113_ht_step(int i, int dir) { /* +1 up, -1 down (out from step 1), 0 off */
    extern void Port_SpeedStateLook(int, int, int);
    int mx = ai_r113_ht_maxlv(sHtAnime[i]);
    if (sHtLv[i] <= 0) return;
    if (dir > 0) { if (sHtLv[i] < mx) { sHtLv[i]++; Port_SpeedStateLook(i, 1, 1 + sHtLv[i]); battle_log("HIT-TIME-STEP actor=%d step=%d strain=%d", i, sHtLv[i], sHtStrain[i] / 100); } }
    else if (dir < 0 && sHtLv[i] > 1) { sHtLv[i]--; battle_log("HIT-TIME-STEP actor=%d step=%d strain=%d", i, sHtLv[i], sHtStrain[i] / 100); }
    else r113_ht_end(i);
}
static void r93_tick(int i, int cid, BtlActJMember *m, BtlActJGauge *g, BtlActJChr *chr) {
    extern void Port_SpeedStateLook(int, int, int);
    int act = BtlAct_GetCurrent(chr), prev = sR93PrevAct[i], combo;
    sR93PrevAct[i] = act;
    if (sHtLv[i] > 0) { /* round 113: the strain fills; a short blind window opens every 2-3 s */
        int lv = sHtLv[i], fill, per = ai_r113_ht_period(lv);
        if (sTsBlind[i] > 0) sTsBlind[i]--;
        sHtEl[i]++;
        if (sHtAnime[i]) sHtTier[i] = ai_r93_pp_tier(sPpStacks[i]);
        fill = ai_r113_ht_fill(lv, sHtTier[i], sHtStrong[i]);
        if (!BtlChar_IsFrozen(chr) && !ChrCam_IsCutActive(chr)) sHtStrain[i] += fill;
        if (per > 0 && sHtEl[i] % per == 0) { sTsBlind[i] = ai_r113_ht_blind(lv, sHtStrong[i]); sTsLanded[i] = 0; if (sTsBlind[i]) Port_SpeedStateLook(i, 0, 1 + lv); }
        sTsRate[i] = ai_r113_ht_rate_pct(lv);
        sTsLeft[i] = ai_r113_ht_left(sHtStrain[i], fill);
        if (sHtEl[i] % 30 == 0 && g && !BtlChar_IsFrozen(chr) && !ChrCam_IsCutActive(chr)) { /* round 116: the skip costs ki; without it, a step down */
            int ki = ct_read(g, 12), nk = ki - ai_r113_ht_ki_per_s(lv);
            *(int *)((unsigned char *)g + 12) = nk > 0 ? nk : 0;
            if (nk <= 0) { battle_log("HIT-TIME actor=%d out of ki at step %d", i, lv); r113_ht_step(i, -1); }
        }
        if (sHtLv[i] > 0 && (sHtStrain[i] >= AI_R113_HT_FULL || sTsLeft[i] <= 0)) r113_ht_end(i);
    }
    if (sLagLeft[i] > 0) sLagLeft[i]--;
    if (sDyCd[i] > 0) sDyCd[i]--;
    if (cid != 428) { sTsLeft[i] = sTsBlind[i] = 0; sHtLv[i] = 0; }
    if (cid == 428 && Port_Setting("hit_time_skip", 1)) {
        combo = sKkComboNow[i] != -2 ? sKkComboNow[i] : kk_human_combo(i, chr); /* round 109: the Kaioken read it first this frame */ /* a person: L2 + Square = Salto Temporal, L2 + Square + Down = Retraso del Tiempo */
        if (sHtLv[i] > 0 && combo >= 1) r113_ht_step(i, combo == 1 ? 1 : combo == 2 ? -1 : 0); /* round 113: up / down / held 1 s off */
        else if (combo == 1 || combo == 2) Port_HitTimeSkipStart(i, combo == 2);
        else if (sHtLv[i] == 0 && act >= 0x20 && act <= 0x24 && !(prev >= 0x20 && prev <= 0x24)) Port_HitTimeSkipStart(i, 0); /* a vanish opens his time (CPU and person) */
        else if (combo < 0 && sHtLv[i] > 0 && sHtLv[i] < ai_r113_ht_maxlv(sHtAnime[i]) && sHtStrain[i] < 4500 && sHtEl[i] % 45 == 0 && ct_read(g, 12) >= 20000) { /* round 116: and ki for the next step */
            /* the CPU climbs a step every 1.5 s while the strain is under 45 %: always with Pure Progress, the Manga when hurt */
            int mx = ct_read(g, 4);
            if (sHtAnime[i] || (mx > 0 && (long long)g->health * 2 < mx)) r113_ht_step(i, 1);
        }
    }
    if (m && m->chara == 544 && m->costume == 2 && Port_Setting("dyspo_light_speed", 1)) {
        int want = sDyTier[i], ki = ct_read(g, 12), mx = ct_read(g, 4);
        combo = sKkComboNow[i] != -2 ? sKkComboNow[i] : kk_human_combo(i, chr); /* round 109 */ /* a person: L2 + Square up, L2 + Square + Down down, held 1 s off */
        if (combo >= 0) {
            if (combo == 1) want = want < AI_R113_DY_TOP ? want + 1 : AI_R113_DY_TOP; /* round 113: three steps */
            else if (combo == 2) want = want > 0 ? want - 1 : 0;
            else if (combo == 3) want = 0;
        } else if (BtlChar_FrameMod(15) == 0) { /* the CPU: by need, never automatic for a person */
            int riv = r93_rival(i), hpLow = (mx > 0 && (long long)g->health * 100 / mx < 50);
            if (want == 0 && riv >= 0 && ki >= 30000) want = (hpLow && ki >= 50000) ? 2 : 1;
            else if (want == 1 && hpLow && ki >= 50000) want = 2;
            else if (want == 2 && mx > 0 && (long long)g->health * 4 < mx && ki >= 60000) want = 3; /* round 113 */
            if (want > 0 && ki < 8000) want = 0;
        }
        if (want > 0 && sDyTier[i] == 0 && sDyCd[i] > 0) want = 0; /* still cooling */
        if (want != sDyTier[i]) {
            if (want > sDyTier[i]) Port_SpeedStateLook(i, 1, want + 1);
            if (want == 0) { sDyCd[i] = AI_R94_DY_COOLDOWN; sDyTicks[i] = 0; }
            battle_log("DYSPO-LIGHT actor=%d step %d -> %d by=%s", i, sDyTier[i], want, combo >= 0 ? "human" : "cpu");
            if (sR93Said[i]++ < 12) fprintf(stderr, "bt3: dyspo: actor%d light speed step %d -> %d (speed x%d.%d, ki %d/s)\n", i, sDyTier[i], want, ai_r113_dy_speed_pct(want) / 100, (ai_r113_dy_speed_pct(want) % 100) / 10, ai_r113_dy_ki_per_s(want));
            sDyTier[i] = want;
        }
        if (sDyTier[i] > 0) {
            if (++sDyTicks[i] % 30 == 0) {
                int nk = ki - ai_r113_dy_ki_per_s(sDyTier[i]);
                *(int *)((unsigned char *)g + 12) = nk > 0 ? nk : 0;
                Port_SpeedStateLook(i, 0, sDyTier[i] + 1);
                if (nk <= 0) sDyTicks[i] = AI_R113_DY_MAX_TICKS;
            }
            if (sDyTicks[i] >= AI_R113_DY_MAX_TICKS) {
                battle_log("DYSPO-LIGHT actor=%d spent (%d ticks)", i, sDyTicks[i]);
                sDyTier[i] = 0; sDyTicks[i] = 0; sDyCd[i] = AI_R94_DY_COOLDOWN;
            }
        }
    } else if (sDyTier[i]) { sDyTier[i] = 0; sDyTicks[i] = 0; }
    sKkComboNow[i] = -2;
}

int Port_ActorMoroStacks(int actor) {
    return (actor >= 0 && actor < EXH_N) ? sMoroAbsorbed[actor] : 0;
}

/* Round 6 getters for the CPU tactics module. */
int Port_ActorBergamoStacks(int actor) {
    return (actor >= 0 && actor < EXH_N) ? sBergamoStacks[actor] : 0;
}
int Port_ActorGomahAdapt(int actor) {
    return (actor >= 0 && actor < EXH_N) ? sGomahAdapt[actor] : 0;
}
int Port_ActorGanosGrowth(int actor) { /* percent bonus to effective power */
    return (actor >= 0 && actor < EXH_N) ? sGanosGrowth10[actor] / 10 : 0;
}
int Port_ActorIsGiant(int actor) {
    extern int Port_Beta8SizeClass(int, int);
    if (actor < 0 || actor >= EXH_N) return 0;
    BtlActJChr *c = BtlChar_Get(actor);
    BtlActJMember *m = c ? BtlMember_GetActive(c) : NULL;
    if (!m) return 0;
    if (r6_is_giant_chara(m->chara)) return 1;
    return Port_Beta8SizeClass(m->chara, m->costume) == 4;
}
/* Static mechanic flags per character id: 1 sniper (Granolah), 2 giant, 4 grows during battle (Ganos FV),
   8 absorption stacks (Bergamo), 16 angel auto-evade (Vados), 32 God of Destruction (Champa). */
int Port_CharaMechanicFlags(int chara) {
    int f = 0;
    if (chara == 599) f |= 1;
    if (r6_is_giant_chara(chara)) f |= 2;
    if (chara == 606) f |= 4;
    if (r6_is_bergamo(chara)) f |= 8;
    if (chara == 601) f |= 16;
    if (chara == 600) f |= 32;
    return f;
}

/* Round 113: Hit / Dyspo / the slowed rival on the HUD (o[0..6]: kind step top bar cooldown-s blind pure-progress). */
void Port_SpeedHud(int actor, int *o) {
    AiR113Look l; int k; BtlActJChr *c; BtlActJMember *m;
    for (k = 0; k < 7; k++) o[k] = 0;
    if (actor < 0 || actor >= EXH_N || Port_NetActive() || BattleReplay_IsActive()) return;
    c = BtlChar_Get(actor); m = c ? BtlMember_GetActive(c) : NULL;
    if (!m) return;
    if (sLagLeft[actor] > 0) l = ai_r113_look_lag(sLagLeft[actor]);
    else if (m->chara == 428) { int an = (m->costume == 2 || m->costume == 3);
        l = ai_r113_look_hit(sHtLv[actor], ai_r113_ht_maxlv(an), sHtStrain[actor], sTsBlind[actor], an ? ai_r93_pp_tier(sPpStacks[actor]) : 0, sHitTimeSkipCd[actor]); }
    else if (m->chara == 544 && m->costume == 2) { BtlActJGauge *g = BtlMember_GetActiveGauge(c); int ki = g ? ct_read(g, 12) : 0, per = ai_r113_dy_ki_per_s(sDyTier[actor]);
        l = ai_r113_look_dyspo(sDyTier[actor], sDyTicks[actor], per > 0 ? (int)((long long)ki * 30 / per) : 0, sDyCd[actor]); }
    else return;
    o[0] = l.kind; o[1] = l.lv; o[2] = l.lvMax; o[3] = l.bar; o[4] = l.cdSec; o[5] = l.blind; o[6] = l.pp;
}
/* Round 113: the aura stays lit while Hit's time or Dyspo's light speed is on (btl_char_fx.c), as the Kaioken's does. */
int Port_SpeedAuraOn(int actor) {
    if (actor < 0 || actor >= EXH_N || Port_NetActive() || BattleReplay_IsActive()) return 0;
    return (sHtLv[actor] > 0 || sDyTier[actor] > 0) ? 1 : 0;
}
/* Round 113: the form wear bar (0..1000, -1 none) and its warning (1 at 25 %, 2 at 10 %). */
void Port_WearHud(int actor, int *bar, int *warn, int *style) {
    *bar = -1; *warn = 0; *style = 0;
    if (actor < 0 || actor >= EXH_N || Port_NetActive() || BattleReplay_IsActive()) return;
    if (!Port_Setting("form_exhaustion_enabled", 1) || !Port_Setting("hud_form_wear_bar", 1) || !sFormDrainActive[actor] || sFormDrainRate[actor] <= 0) return;
    *bar = ai_r113_clamp(sFormStamina[actor] / 100, 0, 1000); *warn = ai_r113_wear_warn(*bar);
    *style = Port_Setting("hud_form_wear_colors", 1) ? sWearStyle[actor] : 0; /* round 115 */
}
/* Round 119: the bar of a mechanic that grows over the fight, over the head (mod_battle_hud.inc mh_mech_bar).
   o: kind (0 none, 1 Moro absorptions, 2 Gomah adaptation, 3 Broly fury, 4 Ultra Ego, 5 Saitama, 6 Shaggy),
   value, its top (0: no top, the bar counts laps of 100), the power bonus in percent, the look (form), extra. */
extern void Port_R120MechHud(int actor, int chara, int *o); /* mod_r120_saitama_shaggy.inc */
void Port_MechHud(int actor, int *o) {
    int j; BtlActJChr *c; BtlActJMember *m;
    for (j = 0; j < 8; j++) o[j] = 0; /* round 124: o[6], o[7] the wheel (mech_r124_pack_o6 / o7), kind 7 Hildegarn */
    if (actor < 0 || actor >= EXH_N || Port_NetActive() || BattleReplay_IsActive() || !Port_Setting("hud_mech_bars", 1)) return;
    c = BtlChar_Get(actor); m = c ? BtlMember_GetActive(c) : NULL;
    if (!m) return;
    if (moro_is_chara(m->chara)) {
        int s = sMoroAbsorbed[actor];
        o[0] = 1; o[1] = s; o[2] = MORO_STACK_CAP; o[3] = s <= 200 ? s * 100 / 150 : 133 + (s - 200) / 4;
        o[4] = m->chara == 391 ? 2 : m->chara == 390 ? 1 : 0; o[5] = s >= 200;
    } else if (gomah_is_chara(m->chara) && gomah_on() && r128_on()) { /* round 128: no Eye, no bar */
        int s = sGomahAdapt[actor];
        if (r128_gomah_live(actor, m->chara)) {
            o[0] = 2; o[1] = s; o[3] = mech_r128_gomah_power_pct(m->chara, gomah_eye_fixed(m->chara, m->costume), s);
            o[4] = m->chara == 289 ? 2 : m->chara == 287 ? 1 : 0; o[5] = sGomahEye[actor] > 0;
        }
    } else if (gomah_is_chara(m->chara) && gomah_on()) {
        int s = sGomahAdapt[actor];
        o[0] = 2; o[1] = s; o[2] = 0; o[3] = s > 100000 ? 150000 : s * 3 / 2; o[4] = m->chara == 289 ? 2 : m->chara == 287 ? 1 : 0; o[5] = sGomahEye[actor] > 0;
    } else if (broly_tier(m->chara) > 0) {
        int f = sBrolyFury[actor], t = broly_tier(m->chara);
        o[0] = 3; o[1] = f; o[2] = 0; o[3] = t == 2 ? f : f / 2; o[4] = t == 2 ? 1 : 0; o[5] = t;
    } else if (ue_is_chara(m->chara)) {
        int e = sUeEgo[actor];
        o[0] = 4; o[1] = e; o[2] = 200; o[3] = e * 3 / 4; o[4] = 0; o[5] = e >= 50;
    } else if (black_is_chara(m->chara)) { /* round 129 */
        int z = sBlackZenkai[actor], p = r135_mech_costume(m->chara, m->costume) == 5 ? z / 2 : z * 2 / 5;
        o[0] = 9; o[1] = z; o[2] = r135_mech_costume(m->chara, m->costume) == 5 ? 0 : r135_mech(m->chara) == 357 ? 180 : 120; o[3] = p > 90 && r135_mech_costume(m->chara, m->costume) != 5 ? 90 : p; o[4] = 0;
    } else if (mech_r129_tier(m->chara)) r129_hud(actor, m->chara, o); /* round 129 */
    else Port_R120MechHud(actor, m->chara, o);
    r124_hud(actor, m->chara, o);
    if (o[0] && !Port_Setting("hud_form_wear_colors", 1)) o[4] = -1; /* one colour for everyone */
}
int Port_HitTimeSkipReady(int actor) {
    if (actor < 0 || actor >= EXH_N) return 0;
    BtlActJChr *c = BtlChar_Get(actor);
    BtlActJMember *m = c ? BtlMember_GetActive(c) : NULL;
    return (m && m->chara == 428 && sHitTimeSkipCd[actor] == 0 && sTsLeft[actor] == 0 && Port_Setting("hit_time_skip", 1)) ? 1 : 0;
}

int Port_IsFormExhausted(int targetChara) {
    if (!Port_Setting("form_exhaustion_enabled", 1)) return 0;
    if (targetChara >= 0 && targetChara < 2048) {
        int a;
        for (a = 0; a < EXH_N; a++) if (sExhLockAny[a] && sExhaustionCharaCooldown[a][targetChara] > 0) return 1; /* round 170: of anybody; whoever asks for one fighter uses Port_FormLocked */
    }
    return 0;
}

/* Round 27: Body Change. What a body has built up (Gomah's adaptation and Eye, Moro's absorptions, Broly's fury, Ultra
   Ego, Zenkai, copied power, regeneration, form stamina...) goes with the body to whoever takes it. */
void Port_BodyChangeSwapState(int a, int b) {
    if (a < 0 || b < 0 || a >= EXH_N || b >= EXH_N || a == b) return;
#define BC_SW(v) do { __typeof__(v[0]) t_ = v[a]; v[a] = v[b]; v[b] = t_; } while (0)
    BC_SW(sBergamoLastMilestone);
    BC_SW(sBergamoStacks);
    BC_SW(sBlackLastMilestone);
    BC_SW(sBlackZenkai);
    BC_SW(sBrolyFury);
    BC_SW(sBrolyLastMilestone);
    BC_SW(sCopiedBonus);
    BC_SW(sCopiedChara);
    BC_SW(sCopiedMask);
    BC_SW(sCopiedPower);
    BC_SW(sFormDrainActive);
    BC_SW(sFormStaminaChara);
    BC_SW(sFormStamina); BC_SW(sR170); /* round 170 */
    BC_SW(sGanosFrame);
    BC_SW(sGanosGrowth10);
    BC_SW(sGohanRageAtkPct);
    BC_SW(sR129G); BC_SW(sR129Seen); BC_SW(sR129Last); /* round 129 */
    BC_SW(sGohanRageKi);
    BC_SW(sGohanRageSuperPct);
    BC_SW(sGohanRageTicks);
    BC_SW(sGomahAdapt);
    BC_SW(sGomahChase);
    BC_SW(sGomahBaseMax);
    BC_SW(sGomahEyeLost);
    BC_SW(sGomahEye);
    BC_SW(sGomahFx);
    BC_SW(sGomahLastMilestone);
    BC_SW(sGomahRegenAcc);
    BC_SW(sGomahRevert);
    BC_SW(sGomahSaves);
    BC_SW(sHildeAdapt);
    BC_SW(sMoroAbsorbedMask);
    BC_SW(sMoroAbsorbedPower);
    BC_SW(sMoroAbsorbed);
    BC_SW(sMoroAuraFrame);
    BC_SW(sMoroLastMilestone);
    BC_SW(sR6LastChara);
    BC_SW(sSkillRegenAcc);
    BC_SW(sSkillRegenKiEnd);
    BC_SW(sSkillRegenLeft);
    BC_SW(sSkillRegenPerTick);
    BC_SW(sTapSealFrame);
    BC_SW(sUeEgo);
    BC_SW(sUeLastMilestone);
    BC_SW(sZamasCorruptTried);
    BC_SW(sZamasLastCid);
    BC_SW(sZamasLastHp);
    BC_SW(sZamasRegenAcc);
#undef BC_SW
    battle_log("BODY-STATE actor=%d <-> actor=%d", a, b);
}

static void exh_reset_one(int i) {
    {
        sExhaustionCollapsedInThisKnockdown[i] = 0;
        sExhaustionRollCooldown[i] = 0;
        sExhaustionPendingSlot[i] = 0;
        sExhaustionPendingChara[i] = -1;
        sExhaustionPendingRefusals[i] = 0;
        sFormStamina[i] = 100000;
        sFormStaminaChara[i] = -1;
        sRecentShock[i] = 0;
        sWasTechnique[i] = 0;
        sExhaustedActor[i] = 0;
        sCollapseSerial[i] = 0;
        sCollapseHold[i] = sCollapseSame[i] = sCollapseSameChara[i] = 0;
        sExhaustedFrom[i] = -1;
        sExhaustedLanded[i] = -1;
        sBigHitTrigger[i] = 0;
        sZamasLastHp[i] = 0;
        sZamasLastCid[i] = -1;
        sZamasRegenAcc[i] = 0;
        sZamasCorruptTried[i] = 0;
        sMoroAuraFrame[i] = 0;
        sMoroAbsorbed[i] = 0;
        r120_reset(i); /* round 120 */
        r124_reset(i); /* round 124 */
        sMoroAbsorbedPower[i] = 0;
        sMoroAbsorbedMask[i] = 0;
        sMoroLastHitBy[i] = -1;
        sMoroLastMilestone[i] = 0;
        sMoroBeamHpFrame[i] = -1000;
        sBrolyFury[i] = 0;
        sBrolyLastMilestone[i] = 0;
        sBrolyPeak[i] = 0;
        if (i < 8) { sDudInFight[i] = 0; sDudAt[i] = 0; }
        sHildeAdapt[i] = 0;
        sSpecialHitBy[i] = -1;
        sKfChara[i] = -1; sKfStep[i] = 0; sKfNext[i] = 0; /* round 32 */
        sKkOff[i] = 0; sKkLook[i] = 0; sKkStage[i] = 0; sKkManual[i] = 0; sKkHold[i] = sKkHoldDn[i] = sKkWantH[i] = sKkTens[i] = sKkPunUntil[i] = sKkPunCd[i] = sKkPunSaid[i] = 0; sKkCpuCap[i] = sKkCpuCapUntil[i] = sKfLastMult[i] = sKkBreaks[i] = 0; sSmallRegenAcc[i] = sSmallRegenPrev[i] = sSmallRegenPause[i] = 0; sKkTensHold[i] = 0; sKkClock[i] = sKkNext[i] = sKkSore[i] = sKkLock[i] = 0; sKkPrev[i] = -1;
        sUeEgo[i] = 0;
        sUeLastMilestone[i] = 0;
        sBlackZenkai[i] = 0;
        sBlackLastMilestone[i] = 0;
        sSkillRegenLeft[i] = 0;
        sSkillRegenPerTick[i] = 0;
        sSkillRegenAcc[i] = 0;
        sSkillRegenKiEnd[i] = 0;
        sSkillRegenUses[i] = 0;
        sGohanRageTicks[i] = 0;
        sGohanRageAtkPct[i] = 0;
        mech_r129_reset(&sR129G[i]); sR129Seen[i] = 0; sR129Last[i] = 0; /* round 129 */
        sGohanRageSuperPct[i] = 0;
        sGohanRageKi[i] = 0;
        sHitCleanHits[i] = 0;
        sHitVanishTicks[i] = 0;
        sHitTimeSkipCd[i] = 0;
        sTsLeft[i] = sTsBlind[i] = sTsLanded[i] = sLagLeft[i] = 0; sTsRate[i] = sLagRate[i] = 100; /* round 93 */
        sPpStacks[i] = 0; sR93PrevAct[i] = -1; sR93Said[i] = 0;
        sDyTier[i] = sDyTicks[i] = sDyCd[i] = 0;
        sHtLv[i] = sHtStrain[i] = sHtEl[i] = 0;
        sFormDrainActive[i] = 0; sWearNoWay[i] = 0;
        sZeroStamina[i] = 0;
        sCopiedPower[i] = 0;
        sCopiedBonus[i] = 0;
        sCopiedMask[i] = 0;
        sCopiedChara[i] = -1;
        sGanosGrowth10[i] = 0;
        sGanosFrame[i] = 0;
        sBergamoStacks[i] = 0;
        sBergamoLastMilestone[i] = 0;
        sGomahAdapt[i] = 0;
        mech_r128_gate_reset(&sR128Gate[i]); sR128Fade[i] = 0;
        sGomahLastMilestone[i] = 0;
        sGomahChase[i] = 0; sGomahBaseMax[i] = 0; memset(sGomahTechN[i], 0, sizeof(sGomahTechN[i])); memset(sGomahTechId[i], 0, sizeof(sGomahTechId[i]));
        sGomahEye[i] = 0; sGomahEyeLost[i] = 0; sGomahRegenAcc[i] = 0; sGomahRevert[i] = 0; sGomahFx[i] = 0; sGomahSaves[i] = 0; /* the torn-off Third Eye lock is per fight */
        sR6LastChara[i] = -1;
        sTapSealFrame[i] = 0;
    }
}
/* Round 209: another fighter stands where a fallen one stood (the Royal Rumble's next entrant): nothing of the one before
   is his: neither his wear and locked forms, nor what he had adapted to, copied or taken. */
static void exh_fresh(int i) {
    extern void Port_CpuFighterReplaced(int) __attribute__((weak));
    if (r170_lock(1) != sExhaustionCharaCooldown[0]) { memset(sExhaustionCharaCooldown[i], 0, sizeof(sExhaustionCharaCooldown[i])); sExhLockAny[i] = 0; }
    memset(&sR170[i], 0, sizeof(sR170[i]));
    exh_reset_one(i);
    if (Port_CpuFighterReplaced) Port_CpuFighterReplaced(i);
    fprintf(stderr, "bt3: fresh fighter: actor%d starts with nothing of the one before\n", i);
}
void Port_FormExhaustionReset(void) {
    int i;
    memset(sExhaustionCharaCooldown, 0, sizeof(sExhaustionCharaCooldown)); memset(sExhLockAny, 0, sizeof(sExhLockAny)); memset(sR170, 0, sizeof(sR170)); /* round 170 */
    for (i = 0; i < EXH_N; i++) exh_reset_one(i);
    sBattleLogStarted = 0;
    sBattleLogFrame = 0;
    memset(sStallAt, 0, sizeof(sStallAt)); memset(sStallInit, 0, sizeof(sStallInit)); memset(sStallFired, 0, sizeof(sStallFired)); memset(sStallBanN, 0, sizeof(sStallBanN));
}

static int moro_is_chara(int cid) {
    /* 224..226 are Moro only in Beta 2.5 (raw ids); in Beta 8 they are Gogetto forms. */
    return Port_IsBeta25() ? (cid == 224 || cid == 225 || cid == 226) : (r135_mech(cid) == 389 || cid == 390 || cid == 391); /* round 135 */
}

static int moro_target_immune(int cid) {
    if (kak_hakai(cid)) return 1; /* round 146: Freezer, destroyer */
    cid = r135_twin(cid); /* round 135 */
    /* Angeles, Dioses de la Destruccion, Majins y Androides/Artificiales son inmunes a Moro */
    if (cid == 343 || cid == 413 || cid == 414 || (Port_IsBeta25() && (cid == 178 || cid == 248 || cid == 249))) return 1; /* Angeles */
    if (cid == 60 || cid == 429 || cid == 374 || (Port_IsBeta25() && cid == 209)) return 1; /* Dioses de la Destruccion (429 = Bills) */
    if (!Port_IsBeta25() && (cid == 600 || cid == 601)) return 1; /* Champa (Dios de la Destruccion U.6) y Vados (Angel U.6) */
    if ((cid >= 112 && cid <= 117) || (cid >= 291 && cid <= 294) || cid == 256 || cid == 259) return 1; /* Majins */
    /* 16..20 are Gohan forms and 134..138 Zangya/Bojack/Janemba; the androids are 100..104, 129/130 and 144. */
    if ((cid >= 100 && cid <= 104) || cid == 129 || cid == 130 || cid == 144 || cid == 523 || cid == 527 ||
        cid == 128 || cid == 588 || cid == 545 || cid == 547 || cid == 548 || cid == 490 || cid == 558) return 1; /* Androides / Artificiales (490 / 558: Android Yamcha U.9) */
    return 0;
}

static int copy_grab_chara(int cid) {
    return cid == 545 || (Port_IsBeta25() ? cid == 225 : cid == 390);
}

int Port_ActorNeedsGrabCopy(int actor) {
    if (actor < 0 || actor >= EXH_N) return 0;
    BtlActJChr *c = BtlChar_Get(actor);
    BtlActJMember *m = c ? BtlMember_GetActive(c) : NULL;
    BtlActJGauge *ag = c ? BtlMember_GetActiveGauge(c) : NULL;
    if (!m) return 0;
    extern long long Port_CharaPowerValue(int, int);
    if (copy_grab_chara(m->chara)) {
        long long myP = Port_CharaPowerValue(m->chara, m->costume);
        if (sCopiedPower[actor] > myP) myP = sCopiedPower[actor];
        int tgt = Port_CamTarget(actor);
        BtlActJChr *en = (tgt >= 0 && tgt < EXH_N && tgt != actor) ? BtlChar_Get(tgt) : NULL;
        BtlActJMember *em = en ? BtlMember_GetActive(en) : NULL;
        if (em) {
            long long enP = Port_CharaPowerValue(em->chara, em->costume);
            int notCopiedYet = (tgt >= 0 && tgt < EXH_N) ? !(sCopiedMask[actor] & (1u << tgt)) : 0;
            if (sCopiedPower[actor] == 0 || enP > myP || notCopiedYet) return 1;
        }
        {
            int k, cnt = BtlChar_GetCount();
            for (k = 0; k < cnt && k < EXH_N; k++) {
                if (k == actor || !Port_IsEnemy(actor, k)) continue;
                BtlActJChr *ec = BtlChar_Get(k);
                BtlActJMember *em2 = ec ? BtlMember_GetActive(ec) : NULL;
                BtlActJGauge *eg2 = ec ? BtlMember_GetActiveGauge(ec) : NULL;
                if (em2 && eg2 && eg2->health > 0) {
                    long long enP2 = Port_CharaPowerValue(em2->chara, em2->costume);
                    if (sCopiedPower[actor] == 0 || enP2 > myP || !(sCopiedMask[actor] & (1u << k))) return 1;
                }
            }
        }
        if (!moro_is_chara(m->chara)) return 0;
    }
    if (moro_is_chara(m->chara)) {
        long long effP = Port_ActorEffectivePower(actor);
        int lowHp = 0;
        if (ag && ct_read(ag, 4) > 0) {
            lowHp = ((long long)ag->health * 100 / ct_read(ag, 4)) < 65;
        }
        int tgt = Port_CamTarget(actor);
        BtlActJChr *en = (tgt >= 0 && tgt < EXH_N && tgt != actor) ? BtlChar_Get(tgt) : NULL;
        BtlActJMember *em = en ? BtlMember_GetActive(en) : NULL;
        if (em && !moro_target_immune(em->chara)) {
            long long enP = Port_CharaPowerValue(em->chara, em->costume);
            int notAbsorbedYet = (tgt >= 0 && tgt < EXH_N) ? !(sMoroAbsorbedMask[actor] & (1u << tgt)) : 0;
            if (notAbsorbedYet || enP > effP || sMoroAbsorbed[actor] < 200 || lowHp) return 1;
        }
        {
            int k, cnt = BtlChar_GetCount();
            for (k = 0; k < cnt && k < EXH_N; k++) {
                if (k == actor || !Port_IsEnemy(actor, k)) continue;
                BtlActJChr *ec = BtlChar_Get(k);
                BtlActJMember *em2 = ec ? BtlMember_GetActive(ec) : NULL;
                BtlActJGauge *eg2 = ec ? BtlMember_GetActiveGauge(ec) : NULL;
                if (em2 && eg2 && eg2->health > 0 && !moro_target_immune(em2->chara)) {
                    long long enP2 = Port_CharaPowerValue(em2->chara, em2->costume);
                    if (!(sMoroAbsorbedMask[actor] & (1u << k)) || enP2 > effP) return 1;
                }
            }
        }
    }
    return 0;
}

int Port_GrabCopierTarget(int actor) {
    if (actor < 0 || actor >= EXH_N) return -1;
    BtlActJChr *c = BtlChar_Get(actor);
    BtlActJMember *m = c ? BtlMember_GetActive(c) : NULL;
    if (!m) return -1;
    extern long long Port_CharaPowerValue(int, int);
    int cnt = BtlChar_GetCount();
    int best = -1;
    long long bestP = -1;
    if (copy_grab_chara(m->chara)) {
        long long myP = Port_CharaPowerValue(m->chara, m->costume);
        if (sCopiedPower[actor] > myP) myP = sCopiedPower[actor];
        int k;
        for (k = 0; k < cnt && k < EXH_N; k++) {
            if (k == actor || !Port_IsEnemy(actor, k)) continue;
            BtlActJChr *ec = BtlChar_Get(k);
            BtlActJMember *em = ec ? BtlMember_GetActive(ec) : NULL;
            BtlActJGauge *eg = ec ? BtlMember_GetActiveGauge(ec) : NULL;
            if (!em || !eg || eg->health <= 0 || BtlChar_IsDead(ec)) continue;
            long long enP = Port_CharaPowerValue(em->chara, em->costume);
            int notCopiedYet = !(sCopiedMask[actor] & (1u << k));
            if ((sCopiedPower[actor] == 0 || enP > myP || notCopiedYet) && enP > bestP) {
                bestP = enP;
                best = k;
            }
        }
        if (best >= 0) return best;
    }
    if (moro_is_chara(m->chara)) {
        long long effP = Port_ActorEffectivePower(actor);
        int k;
        for (k = 0; k < cnt && k < EXH_N; k++) {
            if (k == actor || !Port_IsEnemy(actor, k)) continue;
            BtlActJChr *ec = BtlChar_Get(k);
            BtlActJMember *em = ec ? BtlMember_GetActive(ec) : NULL;
            BtlActJGauge *eg = ec ? BtlMember_GetActiveGauge(ec) : NULL;
            if (!em || !eg || eg->health <= 0 || BtlChar_IsDead(ec)) continue;
            if (moro_target_immune(em->chara)) continue;
            long long enP = Port_CharaPowerValue(em->chara, em->costume);
            int notAbsorbedYet = !(sMoroAbsorbedMask[actor] & (1u << k));
            if ((notAbsorbedYet || enP > effP) && enP > bestP) {
                bestP = enP;
                best = k;
            }
        }
    }
    return best;
}

int Port_IsMoroChr(void *chrPtr) {
    BtlActJChr *chr = (BtlActJChr *)chrPtr;
    BtlActJMember *m = chr ? BtlMember_GetActive(chr) : NULL;
    return (m && moro_is_chara(m->chara)) ? 1 : 0;
}

static void moro_add_absorbed(int actor, int add);

void Port_MoroOnBeamAbsorb(void *defChrPtr, void *atkChrPtr, int kiAmount, int isBlast) {
    BtlActJChr *def = (BtlActJChr *)defChrPtr;
    BtlActJChr *atk = (BtlActJChr *)atkChrPtr;
    if (!def) return;
    BtlActJMember *dm = BtlMember_GetActive(def);
    BtlActJGauge *dg = BtlMember_GetActiveGauge(def);
    if (!dm || !dg || !moro_is_chara(dm->chara)) return;
    int ap = def->player;
    if (ap < 0 || ap >= EXH_N) return;

    int dp = atk ? atk->player : -1;
    BtlActJMember *am = atk ? BtlMember_GetActive(atk) : NULL;
    BtlActJGauge *ag = atk ? BtlMember_GetActiveGauge(atk) : NULL;
    if (am && moro_target_immune(am->chara)) return;
    if (!atk) {
        int tgt = Port_CamTarget(ap);
        BtlActJChr *en = (tgt >= 0 && tgt < EXH_N && tgt != ap) ? BtlChar_Get(tgt) : NULL;
        BtlActJMember *em = en ? BtlMember_GetActive(en) : NULL;
        if (em && moro_target_immune(em->chara)) return;
    }

    int addStacks = isBlast ? 1 : 3;
    moro_add_absorbed(ap, addStacks);

    int dMax = *(int *)((unsigned char *)dg + 4);
    if (dMax > 0 && dg->health < dMax) {
        int healPct = isBlast ? 5 : 15; /* 0.5% blast, 1.5% beam hit */
        int heal = (dMax * healPct) / 1000;
        if (heal < (isBlast ? 400 : 1200)) heal = isBlast ? 400 : 1200;
        int nh = dg->health + heal;
        dg->health = (nh > dMax) ? dMax : nh;
    }

    if (atk && dp >= 0 && dp < EXH_N && dp != ap && am) {
        {
            extern long long Port_CharaPowerValue(int, int);
            long long ownP = Port_CharaPowerValue(dm->chara, dm->costume);
            long long atkP = Port_CharaPowerValue(am->chara, am->costume);
            int isNewVictim = !(sMoroAbsorbedMask[ap] & (1u << dp));
            sMoroAbsorbedMask[ap] |= (1u << dp);
            if (atkP > ownP) {
                if (atkP > sMoroAbsorbedPower[ap]) {
                    sMoroAbsorbedPower[ap] = atkP;
                } else if (isNewVictim) {
                    sMoroAbsorbedPower[ap] += atkP / 4;
                }
            } else if (isNewVictim && atkP > 0) {
                if (sMoroAbsorbedPower[ap] < ownP) sMoroAbsorbedPower[ap] = ownP;
                sMoroAbsorbedPower[ap] += atkP / 4;
            }
            if (ag && (sBattleLogFrame - sMoroBeamHpFrame[ap]) >= 60) {
                int aMax = *(int *)((unsigned char *)ag + 4);
                if (aMax > dMax) {
                    int newMax = dMax + ((aMax - dMax) * 50) / 100;
                    int hpGain = newMax - dMax;
                    *(int *)((unsigned char *)dg + 4) = newMax;
                    dg->health += hpGain;
                    dMax = newMax;
                    sMoroBeamHpFrame[ap] = sBattleLogFrame;
                }
            }
        }
    }
    battle_log("MORO-BEAM-ABSORB actor=%d from=%d blast=%d ki=%d stacks=%d effPower=%lld hpMax=%d",
               ap, dp, isBlast, kiAmount, sMoroAbsorbed[ap], Port_ActorEffectivePower(ap), dMax);
}

/* Garlic Jr. immortality: base 118, Super 119 (movie) and 173 (Beta 8 / saga Super), every costume except
   costume 5 (UI 6) "Saga Garlick Jr" (the mortal saga version). */
static int garlic_immortal(int cid, int costume) {
    cid = r135_twin(cid); /* round 135 */
    return (cid == 118 || cid == 119 || cid == 173) && costume != 5;
}

static int roster_regen_rate10(int cid, int costume) {
    if (r135_card(cid) && r135_card(cid)->regen) return r135_card(cid)->regen;
    cid = r135_twin(cid); /* round 135 */
    if ((cid == 359 && (costume == 0 || costume == 2)) || garlic_immortal(cid, costume)) return 35; /* Zamas Inmortal & Garlic Jr.: 3.5%/s */
    if (cid == 360) return (costume == 1 || costume == 3) ? 20 : 25; /* Zamas Fusion: 2.5%/s Manga, 2.0%/s Anime */
    if (cid == 114 || cid == 115 || cid == 116 || cid == 117 ||
        (cid >= 291 && cid <= 294)) return 15; /* Super/Kid/Zen Buu: 1.5%/s */
    if (cid == 112 || cid == 113) return 10; /* Buu Gordo / Evil Buu: 1.0%/s */
    if (Port_IsBeta25()) return 0;
    /* Round 14: the added Buus regenerate too (they were missing): Skinny/Fit Buu 1.2%/s, Majin Buu U.20 (and its
       Piccolo absorption) 1.0%/s, Zen Buu U.20 1.5%/s. */
    if (cid == 555) return 12;
    if (cid == 519 || cid == 520) return 10;
    if (cid == 521) return 15;
    if (cid == 256 || cid == 259) return 7; /* Majin Kuu / Majin Duu: 0.7%/s */
    /* Round 27: Namekians made of many Namekians regenerate all the time, on top of their Habilidad 2 burst. */
    if (cid == 542 || cid == 543) return 8; /* Saonel / Pirina: 0.8%/s */
    if (cid == 522) return 10;              /* Gast Carcolh: 1.0%/s */
    return 0;
}

static int moro_atk_pct(int s) {
    if (s <= 0) return 0;
    return (s <= 200) ? (s / 2) : (100 + (s - 200) / 10);
}

static int moro_def_pct(int s) {
    if (s <= 0) return 0;
    if (s <= 200) return (s * 30) / 200;
    int pct = 30 + (s - 200) / 25;
    return (pct > 40) ? 40 : pct;
}

static void moro_add_absorbed(int actor, int add) {
    if (actor < 0 || actor >= EXH_N || add <= 0) return;
    sMoroAbsorbed[actor] += add;
    if (sMoroAbsorbed[actor] > MORO_STACK_CAP) sMoroAbsorbed[actor] = MORO_STACK_CAP;
    int ms = sMoroAbsorbed[actor] / 28;
    if (ms > sMoroLastMilestone[actor]) {
        sMoroLastMilestone[actor] = ms;
        battle_log("MORO-ABSORB actor=%d stacks=%d atkBonus=+%d%% defBonus=-%d%%",
                   actor, sMoroAbsorbed[actor],
                   moro_atk_pct(sMoroAbsorbed[actor]),
                   moro_def_pct(sMoroAbsorbed[actor]));
    }
}

static int broly_tier(int cid) {
    if (r135_fury(cid)) return r135_fury(cid);
    cid = r135_twin(cid); /* round 135 */
    if (Port_IsBeta25()) { /* 2.5 raw: Broly (Super) 214..217; 248 is Merus there */
        if (cid == 217) return 2;
        return (cid == 214 || cid == 215 || cid == 216) ? 1 : 0;
    }
    if (cid == 133 || cid == 518 || cid == 573 || cid == 574 || cid == 575 || cid == 382) return 2; /* LSSJ clasico, U20 y variantes, Super SSJ F.P.: progresivo rapido sin limite */
    if (cid == 131 || cid == 132 || cid == 516 || cid == 517 || cid == 248 || cid == 379 || cid == 380 || cid == 381) return 1; /* Base/SSJ clasico/U20 + Super Base/Ikari/SSJ: progresivo moderado sin limite */
    return 0;
}

static void broly_add_fury(int actor, int add) {
    if (actor < 0 || actor >= EXH_N || add <= 0) return;
    sBrolyFury[actor] += add;
    if (sBrolyFury[actor] > sBrolyPeak[actor]) sBrolyPeak[actor] = sBrolyFury[actor];
    int ms = sBrolyFury[actor] / 25;
    if (ms > sBrolyLastMilestone[actor]) {
        sBrolyLastMilestone[actor] = ms;
        battle_log("BROLY-FURY actor=%d fury=%d", actor, sBrolyFury[actor]);
    }
}

static int hilde_is_chara(int cid) {
    cid = r135_twin(cid); /* round 135 */
    return cid == 139 || cid == 317 || cid == 576 || cid == 577 || cid == 496;
}

static int vegeta_pfe_active(int cid, int costume) {
    costume = r135_mech_costume(cid, costume); cid = r135_mech(cid); /* round 135 */
    if (costume != 5 && costume != 6) return 0;
    return cid == 423 || cid == 346 || cid == 424 || cid == 348 || cid == 349 || cid == 366 || cid == 425;
}

static int ue_is_chara(int cid) { return r135_mech(cid) == 425; } /* round 135 */
static int black_is_chara(int cid) { cid = r135_mech(cid); /* round 135 */ return cid == 426 || cid == 355 || cid == 357; }

static void ue_add_ego(int actor, int add) {
    if (actor < 0 || actor >= EXH_N || add <= 0) return;
    sUeEgo[actor] += add;
    if (sUeEgo[actor] > 200) sUeEgo[actor] = 200;
    int ms = sUeEgo[actor] / 25;
    if (ms > sUeLastMilestone[actor]) {
        sUeLastMilestone[actor] = ms;
        battle_log("UE-EGO actor=%d ego=%d", actor, sUeEgo[actor]);
    }
}

static void black_add_zenkai(int actor, int cid, int costume, int add) {
    costume = r135_mech_costume(cid, costume); cid = r135_mech(cid); /* round 135 */
    if (actor < 0 || actor >= EXH_N || add <= 0) return;
    sBlackZenkai[actor] += add;
    if (costume != 5) {
        int cap = (cid == 357) ? 180 : 120;
        if (sBlackZenkai[actor] > cap) sBlackZenkai[actor] = cap;
    }
    int ms = sBlackZenkai[actor] / 25;
    if (ms > sBlackLastMilestone[actor]) {
        sBlackLastMilestone[actor] = ms;
        battle_log("BLACK-ZENKAI actor=%d zenkai=%d potenciado=%d", actor, sBlackZenkai[actor], costume == 5 ? 1 : 0);
    }
}

static int namek_cell_regen_spec(int cid, int costume, int *cost, int *pct, int *kiEnd) {
    int c = 0, p = 0, k = 0;
    cid = (r135_mech(cid) == 22 || r135_mech(cid) == 23) ? r135_mech(cid) : r135_twin(cid); /* round 135 */
    switch (cid) {
        /* Round 49: the cost was 3-4 Blast bars: in every log the CPU wanted it ~80 times and never had them, and no
           player ever used it. 2 bars now (Cell (U.17) 3). */
        case 22: case 24: case 155: case 497: c = 2; p = 12; break;
        case 152: case 105: case 106: c = 2; p = 14; break;
        case 23: case 462: c = 2; p = 15; break;
        case 444: case 406: case 498: c = 2; p = 16; break;
        case 542: case 543: c = 3; p = 22; break; /* round 27: Saonel / Pirina, dozens of Namekians assimilated */
        case 522: c = 3; p = 25; break;           /* round 27: Gast Carcolh, "the people": a whole nation in one */
        case 153: c = 2; p = 18; break;
        case 407: c = 2; p = 20; break;
        case 107: case 108: c = 2; p = 20; k = 5000; break;
        case 512: c = 3; p = 20; k = 5000; break;
        /* Round 59: Slug (a Namekian: he regrows his arm in the film) and the Metal Coolers (the Big Gete Star rebuilds
           them, again and again) regenerate through their Habilidad 2 like the Piccolos and Cell: 2 bars, twice a
           fight for the CPU, which keeps the bars back for it under 80% health. */
        case 123: c = 2; p = 15; break;                    /* Slug */
        case 124: c = 2; p = 18; break;                    /* Slug Gigante */
        case 128: c = 2; p = 16; break;                    /* Metal Cooler */
        case 588: if (Port_IsBeta25()) return 0; c = 2; p = 18; break; /* Metal Cooler (5ta Forma) */
        case 747: if (Port_IsBeta25()) return 0; c = 2; p = 16; break; /* Clan de Slug */
        case 359:
            if (costume != 0 && costume != 2) return 0;
            c = 4; p = 18; break;
        case 360: c = 4; p = 16; break;
        case 118: case 119: case 173:
            if (!garlic_immortal(cid, costume)) return 0;
            c = 4; p = 18; break;
        default: return 0;
    }
    if (cost) *cost = c;
    if (pct) *pct = p;
    if (kiEnd) *kiEnd = k;
    return 1;
}

static int gohan_rage_spec(int cid, int *atkPct, int *superPct, int *kiPerTick, int *ticks) {
    int a = 0, s = 0, k = 0, t = 720;
    cid = r135_mech(cid) == 159 ? 159 : r135_twin(cid); /* round 135 */
    switch (cid) {
        case 13: a = 30; k = 60; t = 600; break;
        case 14: case 15: a = 25; k = 45; t = 720; break;
        case 16: a = 30; s = 10; k = 45; t = 720; break;
        case 17: case 18: case 19: case 564: case 72: a = 20; k = 35; t = 720; break;
        case 20: a = 15; k = 30; t = 720; break;
        case 21: case 477: case 532: case 443: a = 25; k = 40; t = 840; break;
        case 474: case 475: case 476: case 529: case 530: case 531: case 440: case 441: case 442:
            a = 22; k = 35; t = 840; break;
        case 159: case 160: case 163: case 281: case 561: a = 25; k = 45; t = 840; break;
        case 411: a = 28; s = 10; k = 60; t = 900; break;
        default: return 0;
    }
    if (atkPct) *atkPct = a;
    if (superPct) *superPct = s;
    if (kiPerTick) *kiPerTick = k;
    if (ticks) *ticks = t;
    return 1;
}

int Port_SkillCostOverride(void *chrPtr, int slot, int origCost) {
    BtlActJChr *c = (BtlActJChr *)chrPtr;
    if (!c || slot != 1 || Port_NetActive() || BattleReplay_IsActive() || BtlSeq_GetState() != 3) return origCost;
    BtlActJMember *m = BtlMember_GetActive(c);
    int cost = 0;
    if (m && namek_cell_regen_spec(m->chara, m->costume, &cost, NULL, NULL)) {
        return cost > origCost ? cost : origCost;
    }
    return origCost;
}

void Port_OnSkillApply(void *chrPtr, int slot) {
    BtlActJChr *c = (BtlActJChr *)chrPtr;
    if (!c || slot != 1 || Port_NetActive() || BattleReplay_IsActive() || BtlSeq_GetState() != 3) return;
    int p = c->player;
    BtlActJMember *m = BtlMember_GetActive(c);
    BtlActJGauge *g = BtlMember_GetActiveGauge(c);
    if (!m || !g || p < 0 || p >= EXH_N) return;
    int cost = 0, pct = 0, kiEnd = 0;
    if (namek_cell_regen_spec(m->chara, m->costume, &cost, &pct, &kiEnd)) {
        int maxHp = *(int *)((unsigned char *)g + 4);
        if (maxHp > 0) {
            sSkillRegenLeft[p] = 240;
            sSkillRegenPerTick[p] = (int)(((long long)maxHp * pct) / 100);
            sSkillRegenAcc[p] = 0;
            sSkillRegenKiEnd[p] = kiEnd;
            sSkillRegenUses[p]++;
            /* round 53: rebuilding the body eases the Kaioken's strain by 30% (never all of it) */
            if (sKkTens[p] > 0) sKkTens[p] -= sKkTens[p] * 30 / 100;
            battle_log("SKILL-REGEN actor=%d chara=%d pct=%d cost=%d use=%d", p, m->chara, pct, cost, sSkillRegenUses[p]);
        }
        return;
    }
    int atk = 0, sup = 0, kiTick = 0, ticks = 0;
    if (r129_skill(p, c, m->chara)) return; /* round 129 */
    if (gohan_rage_spec(m->chara, &atk, &sup, &kiTick, &ticks)) {
        sGohanRageTicks[p] = ticks;
        sGohanRageAtkPct[p] = atk;
        sGohanRageSuperPct[p] = sup;
        sGohanRageKi[p] = kiTick;
        battle_log("GOHAN-RAGE actor=%d chara=%d atk=+%d%% sup=+%d%%", p, m->chara, atk, sup);
    }
}

/* Round 65 (log: Cell (U.17) Traje 4 "wants Habilidad 2 but cannot use it" 5 times, no regeneration: that costume's
   Habilidad 2 is an evasion, id 12, which the game only takes against an attack). A costume whose Habilidad 2 is an
   evasion (ids 0xC, 0x32, 0x33, 0x37) does not try the regeneration nor keep bars for it. */
static int regen_slot_is_evasion(BtlActJChr *c, int actor, int chara, int costume) {
    extern s32 BtlSkill_GetId(BtlActJChr *, s32);
    static int said[EXH_N];
    extern s32 BtlAct_GetSkillAction(BtlActJChr *, s32);
    int id = c ? BtlSkill_GetId(c, 1) : 0, act = c ? BtlAct_GetSkillAction(c, 1) : 0;
    /* Round 72/75 (log: chara 498 logged "skill action 254"): skip both id 254 and action 254 (no Habilidad 2). */
    if (!(id == 0xC || id == 0x32 || id == 0x33 || id == 0x37 || id == 254 || act == 254)) return 0;
    if (actor >= 0 && actor < EXH_N && !said[actor]) { said[actor] = 1; fprintf(stderr, "bt3: REGEN-SKIP chara %d costume %d: its Habilidad 2 is %s (id %d, act %d), no regeneration\n", chara, costume, (id == 254 || act == 254) ? "absent" : "an evasion", id, act); }
    return 1;
}
int Port_CpuSkillRegenWant(int actor) {
    if (actor < 0 || actor >= EXH_N || sSkillRegenLeft[actor] > 0) return 0;
    BtlActJChr *c = BtlChar_Get(actor);
    BtlActJMember *m = c ? BtlMember_GetActive(c) : NULL;
    BtlActJGauge *g = c ? BtlMember_GetActiveGauge(c) : NULL;
    if (!m || !g || g->health <= 0) return 0;
    if (!namek_cell_regen_spec(m->chara, m->costume, NULL, NULL, NULL)) return 0;
    if (regen_slot_is_evasion(c, actor, m->chara, m->costume)) return 0; /* round 65 */
    int maxHp = *(int *)((unsigned char *)g + 4);
    if (sSkillRegenUses[actor] >= 2) return 0; /* round 53: no endless run-and-heal: twice a fight */
    /* round 53: 62% (55 before); with the Kaioken lit (it wears the body down) 72% */
    return maxHp > 0 && g->health < (maxHp * (Port_KaiokenLit(actor) > 0 ? 72 : 62)) / 100;
}
/* Round 53 (r51 logs: Piccolo U.18 34 times, Cell U.17 7 times "wants Habilidad 2 but cannot use it": the bars had
   gone on Blast 1s first). Bars a CPU regenerator keeps back for its regeneration: its cost while under 80% health
   with a use left and none running. BtlAct_CanUseSkill then refuses the other Blast 1 if it would eat into them. */
int Port_CpuRegenReserve(int actor) {
    if (actor < 0 || actor >= EXH_N || sSkillRegenLeft[actor] > 0 || sSkillRegenUses[actor] >= 2) return 0;
    if (!Port_Setting("cpu_regen_reserve", 1) || Port_NetActive() || BattleReplay_IsActive()) return 0;
    BtlActJChr *c = BtlChar_Get(actor);
    BtlActJMember *m = c ? BtlMember_GetActive(c) : NULL;
    BtlActJGauge *g = c ? BtlMember_GetActiveGauge(c) : NULL;
    int cost = 0;
    if (!m || !g || g->health <= 0 || !namek_cell_regen_spec(m->chara, m->costume, &cost, NULL, NULL)) return 0;
    if (regen_slot_is_evasion(c, actor, m->chara, m->costume)) return 0; /* round 65: no bars kept for a regeneration it cannot do */
    int maxHp = *(int *)((unsigned char *)g + 4);
    return (maxHp > 0 && g->health < (maxHp * 80) / 100) ? cost : 0;
}
/* Round 49: a small, always-on regeneration for the Namekians and Cell (0.01%/s units): Piccolos and Namekians
   0.15%/s, Cell 0.3%/s. Three seconds after a hit it pauses. */
/* (sSmallRegen* declared with the Kaioken state, round 49) */
static int small_regen_rate100(int cid) {
    cid = r135_twin(cid); /* round 135 */
    switch (cid) {
    case 22: case 23: case 24: case 105: case 106: case 152: case 153: case 155:
    case 406: case 407: case 444: case 462: case 497: case 498: return 15;
    case 107: case 108: case 512: return 30;
    case 463: case 464: return Port_IsBeta25() ? 0 : 15; /* round 145: Uub (U.18), Majin Buu's reincarnation: his body mends itself (not while the Trascendido tears it) */
    default: return 0;
    }
}
static void small_regen_tick(int i, int cid, BtlActJGauge *g, int maxHp) {
    int r = Port_Setting("namek_cell_passive_regen", 1) ? small_regen_rate100(cid) : 0;
    if (r <= 0 || maxHp <= 0 || g->health <= 0) { sSmallRegenPrev[i] = g->health; sSmallRegenAcc[i] = 0; return; }
    if (g->health < sSmallRegenPrev[i]) sSmallRegenPause[i] = 180;
    if (sSmallRegenPause[i] > 0) sSmallRegenPause[i]--;
    else if (g->health < maxHp) {
        sSmallRegenAcc[i] += maxHp / 100 * r;
        if (sSmallRegenAcc[i] >= 6000) { int add = sSmallRegenAcc[i] / 6000; sSmallRegenAcc[i] -= add * 6000; g->health = g->health + add > maxHp ? maxHp : g->health + add; }
    }
    sSmallRegenPrev[i] = g->health;
}

int Port_CpuGohanRageWant(int actor) {
    int w129;
    if (actor < 0 || actor >= EXH_N || sGohanRageTicks[actor] > 0) return 0;
    BtlActJChr *c = BtlChar_Get(actor);
    BtlActJMember *m = c ? BtlMember_GetActive(c) : NULL;
    BtlActJGauge *g = c ? BtlMember_GetActiveGauge(c) : NULL;
    if (!m || !g || g->health <= 0) return 0;
    w129 = r129_want(actor, m->chara, ct_read(g, 4) > 0 ? (int)((long long)g->health * 100 / ct_read(g, 4)) : 100);
    if (w129 >= 0) return w129; /* round 129 */
    if (!gohan_rage_spec(m->chara, NULL, NULL, NULL, NULL)) return 0;
    int maxHp = *(int *)((unsigned char *)g + 4);
    return maxHp > 0 && g->health < (maxHp * 85) / 100;
}

int Port_CpuAggressiveBoost(int actor) {
    if (actor < 0 || actor >= EXH_N) return 0;
    BtlActJChr *c = BtlChar_Get(actor);
    BtlActJMember *m = c ? BtlMember_GetActive(c) : NULL;
    BtlActJGauge *g = c ? BtlMember_GetActiveGauge(c) : NULL;
    if (!m || !g || g->health <= 0) return 0;
    int maxHp = *(int *)((unsigned char *)g + 4);
    if (ue_is_chara(m->chara) && (sUeEgo[actor] >= 50 || (maxHp > 0 && g->health * 2 < maxHp))) return 1;
    if (black_is_chara(m->chara) && (sBlackZenkai[actor] >= 50 || (maxHp > 0 && g->health * 2 < maxHp))) return 1;
    if (sGohanRageTicks[actor] > 0) return 1;
    if (mech_r129_tier(m->chara) && sR129G[actor].phase == MECH_R129_BURST) return 1; /* round 129 */
    if (m->chara == 428 && (sHitCleanHits[actor] >= 6 || sHitVanishTicks[actor] > 0) && sHitTimeSkipCd[actor] == 0) return 1;
    return 0;
}

#include "mod_battle_scale.h"

static float ps_off_ratio(long long effP, long long ownP, float cap) {
    float fOwn, fEff, mult;
    if (effP <= ownP || effP <= 0) return 1.0f;
    fOwn = PS_Strength(ownP > 0 ? ownP : 1, 2);
    fEff = PS_Strength(effP, 2);
    if (fOwn <= 0.0f) return 1.0f;
    mult = fEff / fOwn;
    if (mult > cap) mult = cap;
    return (mult < 1.0f) ? 1.0f : mult;
}

static float ps_def_ratio(long long effP, long long ownP, float cap) {
    float fOwn, fEff, eqOwn, eqEff, dOwn, dEff, mult;
    if (effP <= ownP || effP <= 0) return 1.0f;
    fOwn = PS_Strength(ownP > 0 ? ownP : 1, 2);
    fEff = PS_Strength(effP, 2);
    if (fOwn <= 0.0f || fEff <= 0.0f) return 1.0f;
    eqOwn = 1.2f + 1.1f * logf(1.0f + fOwn);
    eqEff = 1.2f + 1.1f * logf(1.0f + fEff);
    dOwn = eqOwn / (2.4f * fOwn);
    dEff = eqEff / (2.4f * fEff);
    if (dOwn > 12.0f) dOwn = 12.0f;
    if (dEff < 1e-6f) dEff = 1e-6f;
    mult = dOwn / dEff;
    if (mult > cap) mult = cap;
    return (mult < 1.0f) ? 1.0f : mult;
}

int Port_SpecialAdjustDamage(int defSide, int amount, int maxHp) {
    if (defSide < 0 || defSide >= EXH_N || amount <= 0) return amount;
    if (Port_NetActive() || BattleReplay_IsActive() || BtlSeq_GetState() != 3) return amount;
    int atkIdx = sMoroLastHitBy[defSide];
    int hitIdx = sSpecialHitBy[defSide];
    sMoroLastHitBy[defSide] = -1;
    sSpecialHitBy[defSide] = -1;

    BtlActJChr *dc = BtlChar_Get(defSide);
    BtlActJMember *dm = dc ? BtlMember_GetActive(dc) : NULL;
    /* Round 27: attacker side. Raichi does not fight (15% of his damage, his ghosts fight for him); a Ginyu body's
       grab that lands swaps the bodies (Port_SpecialCopyOnAttack) (plat_body_change.c, the native Ginyu keeps his own cinematic). */
    if (hitIdx >= 0 && hitIdx < EXH_N && hitIdx != defSide && amount > 0) {
        BtlActJChr *rc = BtlChar_Get(hitIdx);
        BtlActJMember *rm = rc ? BtlMember_GetActive(rc) : NULL;
        if (rm && rm->chara == 277) amount = amount * 15 / 100;
        if (rm && rm->chara == 736) amount = amount * 115 / 100; /* round 49: Principe de la Destruccion, the power of Babidi */
    }
    /* Vados (601): passive angel auto-evade. ~20% of non-super hits are negated while Ki >= 1 bar, costing 1 bar.
       Deterministic: xorshift32 of the battle frame, defender and raw amount (never rand()). */
    amount = r120_adjust_damage(defSide, hitIdx, amount, maxHp); /* round 120: Saitama / Shaggy */
    if (amount <= 0) return 0;
    if (dm && dm->chara == 601 && !Port_IsBeta25() && hitIdx >= 0 && hitIdx < EXH_N && hitIdx != defSide) {
        BtlActJChr *ac = BtlChar_Get(hitIdx);
        BtlActJGauge *dg = dc ? BtlMember_GetActiveGauge(dc) : NULL;
        if (ac && dg && BtlAct_GetCurrentClass(ac) < 2) {
            int dKi = *(int *)((unsigned char *)dg + 12);
            if (dKi >= 10000) {
                unsigned int x = (unsigned int)sBattleLogFrame * 2654435761u ^ (unsigned int)(defSide + 1) * 0x9E3779B9u ^ (unsigned int)amount;
                if (x == 0) x = 0x6D2B79F5u;
                x ^= x << 13; x ^= x >> 17; x ^= x << 5;
                /* Round 41: a fight of 9:24 (Vados vs Cucatail): after ~3 minutes the angel tires of dodging (20% ->
                   10%), after ~5 minutes 5%, so long fights come to an end. */
                if ((x % 100u) < (sBattleLogFrame > 9000 ? 5u : sBattleLogFrame > 5400 ? 10u : 20u)) {
                    if (!BtlChar_TestFlag(dc, 6)) *(int *)((unsigned char *)dg + 12) = dKi - 10000; /* (round 207) */
                    battle_log("ANGEL-EVADE actor=%d by=%d amount=%d ki=%d", defSide, hitIdx, amount, dKi - 10000);
                    return 0;
                }
            }
        }
    }
    /* Tapion Modo Hildegarn (496) "Cuerpo fantasma": 15% of non-super, non-heavy hits phase through for 5000 ki. */
    if (dm && dm->chara == 496 && tap_seal_on() && hitIdx >= 0 && hitIdx < EXH_N && hitIdx != defSide &&
        (maxHp <= 0 || amount < maxHp / 5)) {
        BtlActJChr *ac = BtlChar_Get(hitIdx);
        BtlActJGauge *dg = dc ? BtlMember_GetActiveGauge(dc) : NULL;
        if (ac && dg && BtlAct_GetCurrentClass(ac) < 2) {
            int dKi = *(int *)((unsigned char *)dg + 12);
            if (dKi >= 5000) {
                unsigned int x = (unsigned int)sBattleLogFrame * 2246822519u ^ (unsigned int)(defSide + 1) * 0x85EBCA6Bu ^ (unsigned int)amount ^ 0x496u;
                if (x == 0) x = 0x6D2B79F5u;
                x ^= x << 13; x ^= x >> 17; x ^= x << 5;
                if ((x % 100u) < 15u) {
                    if (!BtlChar_TestFlag(dc, 6)) *(int *)((unsigned char *)dg + 12) = dKi - 5000; /* (round 207) */
                    battle_log("HILDE-PHASE actor=%d by=%d amount=%d ki=%d", defSide, hitIdx, amount, dKi - 5000);
                    return 0;
                }
            }
        }
    }
    if (atkIdx >= 0 && atkIdx < EXH_N && atkIdx != defSide && sMoroAbsorbed[atkIdx] > 0) {
        BtlActJChr *ac = BtlChar_Get(atkIdx);
        BtlActJMember *am = ac ? BtlMember_GetActive(ac) : NULL;
        if (am && moro_is_chara(am->chara)) {
            amount = (int)((long long)amount * (100 + moro_atk_pct(sMoroAbsorbed[atkIdx])) / 100);
        }
    }
    if (hitIdx >= 0 && hitIdx < EXH_N && hitIdx != defSide) {
        BtlActJChr *ac = BtlChar_Get(hitIdx);
        BtlActJMember *am = ac ? BtlMember_GetActive(ac) : NULL;
        if (am) {
            if (copy_grab_chara(am->chara) && (sCopiedPower[hitIdx] > 0 || sCopiedBonus[hitIdx] > 0)) {
                extern long long Port_CharaPowerValue(int, int);
                long long ownP = Port_CharaPowerValue(am->chara, am->costume);
                long long effP = Port_ActorEffectivePower(hitIdx);
                float mult = ps_off_ratio(effP, ownP, 64.0f);
                if (mult < 1.35f) mult = 1.35f;
                amount = (int)((float)amount * mult);
            } else if (moro_is_chara(am->chara) && (sMoroAbsorbed[hitIdx] > 0 || sMoroAbsorbedPower[hitIdx] > 0)) {
                extern long long Port_CharaPowerValue(int, int);
                long long ownP = Port_CharaPowerValue(am->chara, am->costume);
                long long effP = Port_ActorEffectivePower(hitIdx);
                float mult = ps_off_ratio(effP, ownP, 64.0f);
                if (mult > 1.0f) {
                    amount = (int)((float)amount * mult);
                }
            }
            if (broly_tier(am->chara) > 0 && sBrolyFury[hitIdx] > 0) {
                extern long long Port_CharaPowerValue(int, int);
                long long ownP = Port_CharaPowerValue(am->chara, am->costume);
                long long effP = Port_ActorEffectivePower(hitIdx);
                float mult = ps_off_ratio(effP, ownP, 8.0f);
                if (mult > 1.0f) {
                    amount = (int)((float)amount * mult);
                }
                int f = sBrolyFury[hitIdx];
                int pct = (broly_tier(am->chara) == 2)
                    ? ((f <= 100) ? (f * 60 / 100) : (60 + (f - 100) / 5))
                    : ((f <= 60) ? (f / 2) : (30 + (f - 60) / 10));
                amount = (int)((long long)amount * (100 + pct) / 100);
            }
            if (vegeta_pfe_active(am->chara, am->costume) && dm) {
                extern int Port_FusionClockActive(int);
                if (sMoroAbsorbed[defSide] > 0 || Port_FusionClockActive(defSide) || sBrolyFury[defSide] > 0 || sHildeAdapt[defSide] > 0) {
                    amount = (int)((long long)amount * 115 / 100);
                }
            }
            if (ue_is_chara(am->chara) && sUeEgo[hitIdx] > 0) {
                extern long long Port_CharaPowerValue(int, int);
                long long ownP = Port_CharaPowerValue(am->chara, am->costume);
                long long effP = Port_ActorEffectivePower(hitIdx);
                float mult = ps_off_ratio(effP, ownP, 8.0f);
                if (mult > 1.0f) amount = (int)((float)amount * mult);
                int pct = (sUeEgo[hitIdx] * 50) / 100;
                BtlActJGauge *ag = BtlMember_GetActiveGauge(ac);
                int aMax = ag ? *(int *)((unsigned char *)ag + 4) : 0;
                if (ag && aMax > 0 && ag->health * 2 < aMax) pct += 15;
                amount = (int)((long long)amount * (100 + pct) / 100);
            }
            if (am->chara == 606 && sGanosGrowth10[hitIdx] > 0) {
                /* Ganos Forma Verdadera: grows stronger the longer the fight lasts */
                extern long long Port_CharaPowerValue(int, int);
                long long ownP = Port_CharaPowerValue(am->chara, am->costume);
                long long effP = Port_ActorEffectivePower(hitIdx);
                float mult = ps_off_ratio(effP, ownP, 16.0f);
                if (mult > 1.0f) amount = r6_clamp_damage((long long)((double)amount * (double)mult));
            }
            if (r6_is_bergamo(am->chara) && sBergamoStacks[hitIdx] > 0) {
                /* Bergamo: every absorbed hit is returned with interest. Like Ego (425) but steeper and uncapped. */
                extern long long Port_CharaPowerValue(int, int);
                long long ownP = Port_CharaPowerValue(am->chara, am->costume);
                long long effP = Port_ActorEffectivePower(hitIdx);
                float mult = ps_off_ratio(effP, ownP, 64.0f);
                long long v = amount;
                if (mult > 1.0f) v = (long long)((double)v * (double)mult);
                if (v > R6_DAMAGE_MAX) v = R6_DAMAGE_MAX;
                v = v * (100LL + (long long)sBergamoStacks[hitIdx] * 60 / 100) / 100; /* +0.6% damage per stack */
                amount = r6_clamp_damage(v);
            }
            if (black_is_chara(am->chara) && sBlackZenkai[hitIdx] > 0) {
                extern long long Port_CharaPowerValue(int, int);
                long long ownP = Port_CharaPowerValue(am->chara, am->costume);
                long long effP = Port_ActorEffectivePower(hitIdx);
                float mult = ps_off_ratio(effP, ownP, 8.0f);
                if (mult > 1.0f) amount = (int)((float)amount * mult);
                int z = sBlackZenkai[hitIdx];
                int pct = (r135_mech_costume(am->chara, am->costume) == 5) ? (z / 2) : ((z * 2) / 5);
                if (pct > 90 && r135_mech_costume(am->chara, am->costume) != 5) pct = 90;
                amount = (int)((long long)amount * (100 + pct) / 100);
            }
            if (am->chara == 496 && tap_seal_on()) {
                /* Sello inestable: berserk Hildegarn, +20% damage, +1% per 5% HP missing, capped at +35% */
                BtlActJGauge *ag = BtlMember_GetActiveGauge(ac);
                int aMax = ag ? *(int *)((unsigned char *)ag + 4) : 0;
                int pct = 20;
                if (ag && aMax > 0) pct += (int)((100 - (long long)ag->health * 100 / aMax) / 5);
                if (pct > 35) pct = 35;
                amount = (int)((long long)amount * (100 + pct) / 100);
            }
            {
                int g129 = r129_dmg_pct(hitIdx, am->chara, BtlAct_GetCurrentClass(ac) >= 2); /* round 129 */
                if (g129 > 0) amount = (int)((long long)amount * (100 + g129) / 100);
            }
            if (sGohanRageTicks[hitIdx] > 0) {
                int gPct = sGohanRageAtkPct[hitIdx];
                int gm = r135_mech(am->chara); /* round 135: the new Gohans of the future too */ if (gm == 159 || gm == 160 || gm == 163 || gm == 281 || gm == 561) {
                    BtlActJGauge *ag = BtlMember_GetActiveGauge(ac);
                    int aMax = ag ? *(int *)((unsigned char *)ag + 4) : 0;
                    if (ag && aMax > 0 && ((long long)ag->health * 100 / aMax) < 40) gPct += 5;
                }
                if (sGohanRageSuperPct[hitIdx] > 0 && BtlAct_GetCurrentClass(ac) >= 2) {
                    gPct += sGohanRageSuperPct[hitIdx];
                }
                amount = (int)((long long)amount * (100 + gPct) / 100);
            }
        }
    }
    int hitTimeSkip = 0;
    if (hitIdx >= 0 && hitIdx < EXH_N && hitIdx != defSide) {
        BtlActJChr *ac = BtlChar_Get(hitIdx);
        BtlActJMember *am = ac ? BtlMember_GetActive(ac) : NULL;
        /* Round 93: the blows struck inside Hit's skipped time (was: one blow after 6 clean hits or a vanish) */
        if (am && am->chara == 428 && sTsLeft[hitIdx] > 0 && sTsBlind[hitIdx] > 0) { /* round 113: the blind windows */
            hitTimeSkip = 1;
            amount = (int)((long long)amount * 115 / 100);
            if (!sTsLanded[hitIdx]) {
                sTsLanded[hitIdx] = 1;
                if ((am->costume == 2 || am->costume == 3) && sPpStacks[hitIdx] < 99) {
                    int t0 = ai_r93_pp_tier(sPpStacks[hitIdx]);
                    sPpStacks[hitIdx]++;
                    if (ai_r93_pp_tier(sPpStacks[hitIdx]) != t0) {
                        extern void Port_SpeedStateLook(int, int, int);
                        Port_SpeedStateLook(hitIdx, 1, 2 + ai_r93_pp_tier(sPpStacks[hitIdx]));
                        battle_log("HIT-PURE-PROGRESS actor=%d stacks=%d tier=%d", hitIdx, sPpStacks[hitIdx], ai_r93_pp_tier(sPpStacks[hitIdx]));
                        fprintf(stderr, "bt3: hit: actor%d Pure Progress tier %d (%d stacks): +%d%% damage, longer time skip\n", hitIdx, ai_r93_pp_tier(sPpStacks[hitIdx]), sPpStacks[hitIdx], ai_r93_pp_dmg_pct(ai_r93_pp_tier(sPpStacks[hitIdx])));
                    }
                }
            }
        }
        if (am && am->chara == 428 && (am->costume == 2 || am->costume == 3)) { /* Pure Progress: he keeps adapting */
            int pp = ai_r93_pp_dmg_pct(ai_r93_pp_tier(sPpStacks[hitIdx]));
            if (pp > 0) amount = (int)((long long)amount * (100 + pp) / 100);
        }
    }
    if (defSide >= 0 && defSide < EXH_N && sDyTier[defSide] > 0) /* round 94: light speed burns his body */
        amount = (int)((long long)amount * (100 + ai_r113_dy_taken_pct(sDyTier[defSide])) / 100);
    int preDefAmount = amount;
    if (dm && r129_guard_pct(defSide, dm->chara) > 0) amount = (int)((long long)amount * (100 - r129_guard_pct(defSide, dm->chara)) / 100); /* round 129 */
    if (dm && copy_grab_chara(dm->chara) && (sCopiedPower[defSide] > 0 || sCopiedBonus[defSide] > 0)) {
        extern long long Port_CharaPowerValue(int, int);
        long long ownP = Port_CharaPowerValue(dm->chara, dm->costume);
        long long effP = Port_ActorEffectivePower(defSide);
        float mult = ps_def_ratio(effP, ownP, 64.0f);
        if (mult < 1.35f) mult = 1.35f;
        amount = (int)((float)amount / mult);
    } else if (dm && moro_is_chara(dm->chara) && (sMoroAbsorbed[defSide] > 0 || sMoroAbsorbedPower[defSide] > 0)) {
        extern long long Port_CharaPowerValue(int, int);
        long long ownP = Port_CharaPowerValue(dm->chara, dm->costume);
        long long effP = Port_ActorEffectivePower(defSide);
        float mult = ps_def_ratio(effP, ownP, 64.0f);
        if (mult > 1.0f) {
            amount = (int)((float)amount / mult);
        }
    }
    if (dm && broly_tier(dm->chara) > 0 && sBrolyFury[defSide] > 0) {
        extern long long Port_CharaPowerValue(int, int);
        long long ownP = Port_CharaPowerValue(dm->chara, dm->costume);
        long long effP = Port_ActorEffectivePower(defSide);
        int brolyPre = amount; /* round 90: the floor below */
        float mult = ps_def_ratio(effP, ownP, 8.0f);
        if (mult > 1.0f) {
            amount = (int)((float)amount / mult);
        }
        int f = sBrolyFury[defSide];
        int red = (broly_tier(dm->chara) == 2)
            ? ((f <= 100) ? (f * 30 / 100) : (30 + (f - 100) / 15))
            : ((f <= 60) ? (f * 15 / 60) : (15 + (f - 60) / 20));
        int cap = (broly_tier(dm->chara) == 2) ? 45 : 25;
        if (red > cap) red = cap;
        amount = (int)((long long)amount * (100 - red) / 100);
        /* Round 90: his power and his blows keep growing without a ceiling, but he is never (almost) immune: the fury's
           defences (power ratio up to /8, then up to -45%) left ~7% of a blow; he always takes 30% (LSSJ) / 40%. */
        { int fl = ai_r90_broly_floor(brolyPre, broly_tier(dm->chara)); if (amount < fl) amount = fl; }
    }
    if (dm && moro_is_chara(dm->chara) && sMoroAbsorbed[defSide] > 0) {
        amount = (int)((long long)amount * (100 - moro_def_pct(sMoroAbsorbed[defSide])) / 100);
    }
    if (dm && ((dm->chara == 606 && sGanosGrowth10[defSide] > 0) || (r6_is_bergamo(dm->chara) && sBergamoStacks[defSide] > 0))) {
        extern long long Port_CharaPowerValue(int, int);
        long long ownP = Port_CharaPowerValue(dm->chara, dm->costume);
        long long effP = Port_ActorEffectivePower(defSide);
        float mult = ps_def_ratio(effP, ownP, r6_is_bergamo(dm->chara) ? 16.0f : 8.0f);
        if (mult > 1.0f) amount = (int)((float)amount / mult);
        if (r6_is_bergamo(dm->chara)) {
            int red = sBergamoStacks[defSide] / 5; /* absorption: up to 40% of the impact is soaked */
            if (red > 40) red = 40;
            amount = (int)((long long)amount * (100 - red) / 100);
        }
    }
    if (dm && gomah_eye_holder(dm->chara) && gomah_on() && defSide >= 0 && defSide < EXH_N && !sGomahEyeLost[defSide] && sGomahEye[defSide] > 0 && amount > 0) {
        BtlActJChr *eac = (hitIdx >= 0 && hitIdx < EXH_N && hitIdx != defSide) ? BtlChar_Get(hitIdx) : NULL;
        BtlActJGauge *edg = BtlMember_GetActiveGauge(dc);
        int fixed = gomah_eye_fixed(dm->chara, dm->costume);
        int cls = eac ? BtlAct_GetCurrentClass(eac) : 0, wear = cls >= 4 ? 15 : cls >= 2 ? 8 : 0;
        if (edg && amount >= edg->health && (!fixed || sGomahSaves[defSide] < 2)) {
            amount = edg->health > 1 ? edg->health - 1 : 0; wear += 20;
            if (fixed) sGomahSaves[defSide]++;
            battle_log("GOMAH-EYE holds actor=%d eye=%d saves=%d", defSide, fixed ? sGomahEye[defSide] : sGomahEye[defSide] - wear, sGomahSaves[defSide]);
        }
        if (wear && !fixed) gomah_eye_wear(defSide, dc, wear, cls >= 4 ? "ultimate" : cls >= 2 ? "super" : "lethal blow");
    }
    if (dm && gomah_is_chara(dm->chara) && sGomahAdapt[defSide] > 0 && gomah_on() && r128_on()) {
        if (r128_eye(defSide, dm->chara))
            amount = (int)((long long)amount * (100 - mech_r128_gomah_guard_pct(gomah_eye_fixed(dm->chara, dm->costume), sGomahAdapt[defSide])) / 100);
    } else if (dm && gomah_is_chara(dm->chara) && sGomahAdapt[defSide] > 0 && gomah_on()) {
        long long ga = sGomahAdapt[defSide];
        int red = (int)(95 * ga / (ga + 300)); /* round 27: grows with the adaptation up to 40% (reached at ~220 stacks), never immortal */
        int capR = gomah_eye_fixed(dm->chara, dm->costume) ? 50 : 40; /* round 37: Ojo Dominado 50% */
        if (red > capR) red = capR;
        amount = (int)((long long)amount * (100 - red) / 100);
    }
    if (dm && gomah_is_chara(dm->chara) && gomah_on() && defSide >= 0 && defSide < EXH_N && amount > 0 && (!r128_on() || r128_eye(defSide, dm->chara))) {
        extern long long Port_CharaPowerValue(int, int);
        int fixed = gomah_eye_fixed(dm->chara, dm->costume);
        long long ownP = Port_CharaPowerValue(dm->chara, dm->costume), effP = Port_ActorEffectivePower(defSide);
        float mult = sGomahChase[defSide] > 0 ? ps_def_ratio(effP, ownP, fixed ? 8.0f : 3.0f) : 1.0f;
        if (mult > 1.0f) amount = (int)((float)amount / mult);
        if (fixed && hitIdx >= 0 && hitIdx < EXH_N && hitIdx != defSide) { /* the habit: the same technique again */
            BtlActJChr *tac = BtlChar_Get(hitIdx);
            int tcls = tac ? BtlAct_GetCurrentClass(tac) : 0, tid, q, slot = -1, old = 0;
            if (tcls >= 2) {
                tid = BtlAct_GetCurrent(tac) + 1;
                for (q = 0; q < 8; q++) if (sGomahTechId[defSide][q] == tid) { slot = q; break; }
                if (slot < 0) { for (q = 1; q < 8; q++) if (sGomahTechAt[defSide][q] < sGomahTechAt[defSide][old]) old = q; slot = old;
                                sGomahTechId[defSide][slot] = tid; sGomahTechN[defSide][slot] = 0; sGomahTechAt[defSide][slot] = -100000; }
                if (sBattleLogFrame - sGomahTechAt[defSide][slot] > 90) { /* a new use (not the next hit of the same beam) */
                    sGomahTechN[defSide][slot]++;
                    if (sGomahTechN[defSide][slot] >= 2)
                        battle_log("GOMAH-HABIT actor=%d technique=%d seen=%d cut=%d%%", defSide, tid - 1, sGomahTechN[defSide][slot],
                                   (sGomahTechN[defSide][slot] - 1) * 15 > 60 ? 60 : (sGomahTechN[defSide][slot] - 1) * 15);
                }
                sGomahTechAt[defSide][slot] = sBattleLogFrame;
                { int cut = (sGomahTechN[defSide][slot] - 1) * 15; if (cut > 60) cut = 60; if (cut > 0) amount = (int)((long long)amount * (100 - cut) / 100); }
            }
        }
    }
    /* Round 26: Ultra Instinct dodge. Goku Instinto Dominado (B25 212) and Goku UI Definitivo (236): every 5th hit;
       the angels Wiss (178), Merus (248) and Daishinkan (249), a little stronger: every 4th hit. The angels of the
       round 26 roster will join this list. A dodged hit does no damage and the fighter vanishes behind the attacker.
       Counted per side, not random, so online play and replays stay in step. Setting ui_dodge (default on). */
    if (dm && amount > 0 && Port_Setting("ui_dodge", 1)) {
        int uc = r135_twin(dm->chara); /* round 143: the new fighters too, by their twin (none of their Ultra Instincts ever dodged) */
        int un = Port_IsBeta25() ? dm->chara : ((uc >= 330 && uc <= 417) ? uc - 165 : -1);
        int every = (un == 212 || un == 236) ? 5 : (un == 178 || un == 248 || un == 249) ? 4 : kak_dodge_every(dm->chara); /* round 146: Beerus, Ego and Instinct */
        extern int Port_UiPoseCounts(int);
        if (every && Port_UiPoseCounts(defSide) && hitIdx >= 0 && hitIdx < EXH_N && BtlChar_Get(hitIdx) && BtlAct_GetCurrentClass(BtlChar_Get(hitIdx)) < 2) every = 0; /* round 197: dodged with the body, at the contact (mod_ui_evade.inc) */
        if (every) {
            static int sUiHits[EXH_N];
            if (++sUiHits[defSide] % every == 0) {
                amount = 0;
                { extern int Port_MayVanish(void *, int); if (Port_MayVanish(dc, defSide)) BtlAct_Request(dc, 36); } /* 0x24: vanish behind the attacker */
                fprintf(stderr, "bt3: ui dodge: chara%d side%d\n", dm->chara, defSide);
            }
        }
    }
#include "r26_mechanics.inc"
    /* Round 66: despair. After 5 minutes of a fight, +1% damage every 10 s (at most +60%), offline: no fight drags on. */
    if (amount > 0 && !Port_NetActive() && !BattleReplay_IsActive() && Port_Setting("fight_despair", 1)) {
        int dq = ai_despair_q8(sBattleLogFrame / 2);
        if (dq > 256) { static int saidD; amount = (int)((long long)amount * dq / 256); if (!saidD || sBattleLogFrame - saidD > 1800) { saidD = sBattleLogFrame; fprintf(stderr, "bt3: fight despair: %d s in, damage x%d.%02d\n", sBattleLogFrame / 60, dq / 256, (dq % 256) * 100 / 256); } }
    }
    if (dm && hilde_is_chara(dm->chara) && maxHp > 0) {
        int act = BtlAct_GetCurrent(dc);
        int isAttacking = (act >= 0x30 && act <= 0xB0);
        if (r124_on()) amount = r124_hilde_hit(defSide, amount, maxHp, isAttacking); /* round 124: the wheel */
        else if (amount >= (maxHp / 5)) {
            /* Super / Ultimate potente (p.ej. Puno del Dragon): rompe la intangibilidad de Hildegarn */
            if (sHildeAdapt[defSide] > 0) amount = (int)((long long)amount * 115 / 100);
            sHildeAdapt[defSide] = 0;
        } else if (!isAttacking) {
            if (sHildeAdapt[defSide] > 0) {
                amount = (int)((long long)amount * (100 - sHildeAdapt[defSide]) / 100);
            }
            sHildeAdapt[defSide] += 9;
            if (sHildeAdapt[defSide] > 45) sHildeAdapt[defSide] = 45;
        }
    }
    if (dm && (r135_twin(dm->chara) == 60 || r135_twin(dm->chara) == 374 || r135_twin(dm->chara) == 429 || (r135_twin(dm->chara) == 600 && !Port_IsBeta25()) || kak_hakai(dm->chara)) && hitIdx >= 0 && hitIdx < EXH_N && maxHp > 0 && amount < (maxHp / 15)) {
        BtlActJChr *ac = BtlChar_Get(hitIdx);
        if (ac && BtlAct_GetCurrentClass(ac) < 2) {
            int hakaiPct = (r135_twin(dm->chara) == 60 || r135_twin(dm->chara) == 429 || r135_twin(dm->chara) == 600) ? 15 : 12; /* Bills (stock 60 / DBS 429), Champa 600, Toppo 374 */
            amount = (int)((long long)amount * (100 - hakaiPct) / 100);
        }
    }
    if (hitTimeSkip && amount < preDefAmount) {
        amount += (preDefAmount - amount) / 4; /* Salto Temporal ignora 25% de mitigacion rival */
    }
    if (dm && maxHp > 0 && amount > 0) {
        BtlActJGauge *dg = BtlMember_GetActiveGauge(dc);
        if (dg && dg->health > amount) {
            int pctLost = (int)((long long)amount * 100 / maxHp);
            r129_hit(defSide, 1, hitIdx, pctLost); /* round 129: Gohan, the one hit and the one who hits */
            if (hitIdx != defSide) r129_hit(hitIdx, 0, defSide, pctLost);
            if (ue_is_chara(dm->chara)) {
                int add = 6 + pctLost;
                if (add > 25) add = 25;
                ue_add_ego(defSide, r128_gate(defSide, hitIdx, add, &MECH_R128_EGO));
            } else if (dm->chara == 606 && !Port_IsBeta25() && pctLost >= 5) {
                /* Round 15: every heavy hit (>=5% max HP) pushes Ganos to evolve: +3% at once, no design cap. */
                int before = sGanosGrowth10[defSide];
                sGanosGrowth10[defSide] = (sGanosGrowth10[defSide] > R6_SAT_STACKS - 30) ? R6_SAT_STACKS : sGanosGrowth10[defSide] + 30;
                if (sGanosGrowth10[defSide] / 150 > before / 150) battle_log("GANOS-GROWTH actor=%d bonus=%d%% (hit)", defSide, sGanosGrowth10[defSide] / 10);
            } else if (gomah_is_chara(dm->chara) && gomah_on() && r128_on()) {
                r128_gomah_hit(defSide, dm->chara, gomah_eye_fixed(dm->chara, dm->costume), dg, hitIdx, pctLost, maxHp);
            } else if (gomah_is_chara(dm->chara) && gomah_on()) {
                int add = 8 + pctLost * 3; /* 8..60 stacks per hit, total uncapped */
                if (add > 60) add = 60;
                if (dm->chara == 289) add += add / 2;
                sGomahAdapt[defSide] = (sGomahAdapt[defSide] > R6_SAT_STACKS - add) ? R6_SAT_STACKS : sGomahAdapt[defSide] + add;
                { /* round 37: the chase (integer only) */
                    int fixed = gomah_eye_fixed(dm->chara, dm->costume), step = fixed ? (pctLost >= 4 ? 12 : 6) : 3;
                    long long atk = (hitIdx >= 0 && hitIdx < EXH_N && hitIdx != defSide) ? Port_ActorEffectivePower(hitIdx) : 0, cur = Port_ActorEffectivePower(defSide), goal;
                    if (atk > R6_POWER_MAX / 6 * 5) goal = R6_POWER_MAX;
                    else goal = fixed ? atk + atk / 5 : atk / 5 * 4;
                    if (goal > cur) {
                        long long before = sGomahChase[defSide];
                        cur += (goal - cur) / 100 * step;
                        if (cur > sGomahChase[defSide]) sGomahChase[defSide] = cur;
                        if (before == 0 || sGomahChase[defSide] / 2 > before) battle_log("GOMAH-CHASE actor=%d power=%lld rival=%lld", defSide, sGomahChase[defSide], atk);
                    }
                    if (fixed && maxHp > 0) {
                        int gain;
                        if (sGomahBaseMax[defSide] <= 0 || sGomahBaseMax[defSide] > maxHp) sGomahBaseMax[defSide] = maxHp;
                        gain = sGomahBaseMax[defSide] / 100;
                        if (maxHp + gain > sGomahBaseMax[defSide] * 2) gain = sGomahBaseMax[defSide] * 2 - maxHp;
                        if (gain > 0) { *(int *)((unsigned char *)dg + 4) = maxHp + gain; dg->health += gain; }
                    }
                }
                if (sGomahAdapt[defSide] / 50 > sGomahLastMilestone[defSide]) {
                    sGomahLastMilestone[defSide] = sGomahAdapt[defSide] / 50;
                    if (!r124_on()) { extern void BtlCharSnd_PlayCommon(void *, int); extern void BtlChar_SetFxBit(void *, int);
                      BtlChar_SetFxBit(dc, 0x15); BtlCharSnd_PlayCommon(dc, 0x35); } /* he visibly adapts (round 124: the wheel's turn does it) */
                    battle_log("GOMAH-ADAPT actor=%d stacks=%d power=+%d%% guard=%d%%", defSide, sGomahAdapt[defSide],
                               sGomahAdapt[defSide] * 3 / 2, (int)(95LL * sGomahAdapt[defSide] / (sGomahAdapt[defSide] + 300LL)) > 40 ? 40 : (int)(95LL * sGomahAdapt[defSide] / (sGomahAdapt[defSide] + 300LL)));
                }
            } else if (r6_is_bergamo(dm->chara) && !Port_IsBeta25()) {
                int add = 10 + pctLost * 2; /* steeper than Ego: 10..40 stacks per hit, total uncapped */
                if (add > 40) add = 40;
                add = r128_gate(defSide, hitIdx, add, &MECH_R128_BERGAMO);
                sBergamoStacks[defSide] = (sBergamoStacks[defSide] > R6_SAT_STACKS - add) ? R6_SAT_STACKS : sBergamoStacks[defSide] + add;
                if (sBergamoStacks[defSide] / 50 > sBergamoLastMilestone[defSide]) {
                    sBergamoLastMilestone[defSide] = sBergamoStacks[defSide] / 50;
                    battle_log("BERGAMO-ABSORB actor=%d stacks=%d", defSide, sBergamoStacks[defSide]);
                }
            } else if (black_is_chara(dm->chara)) {
                int add = (r135_mech_costume(dm->chara, dm->costume) == 5 ? 6 : 4) + pctLost / 2;
                int cap = (r135_mech_costume(dm->chara, dm->costume) == 5) ? 16 : 12;
                if (add > cap) add = cap;
                black_add_zenkai(defSide, dm->chara, dm->costume, r128_gate(defSide, hitIdx, add, &MECH_R128_BLACK));
            }
        }
    }
    if (amount < 1) amount = 1;
    return amount;
}

#include "mod_r128_gomah.inc" /* Round 128: r128_gomah_tick */
#include "mod_r129_gohan.inc" /* Round 129 */

/* Seven-Three (545) y Moro 73 (390): al agarrar o conectar tecnica/super de agarre copian el nivel de poder del rival mas fuerte */
void Port_SpecialCopyOnAttack(void *atkPtr, void *defPtr) {
    BtlActJChr *atk = (BtlActJChr *)atkPtr;
    BtlActJChr *def = (BtlActJChr *)defPtr;
    if (!atk || !def) return;
    { BtlActJMember *gdm = BtlMember_GetActive(def); /* Round 27: a grab tries to tear Gomah's Third Eye off */
      if (gdm && gomah_eye_holder(gdm->chara) && !gomah_eye_fixed(gdm->chara, gdm->costume) && gomah_on() && def->player >= 0 && def->player < EXH_N) gomah_eye_wear(def->player, def, 25, "grab"); }
    /* Round 27: a Ginyu body's grab that lands arms the Body Change (plat_body_change.c decides if it fires). */
    { extern void Port_BodyChangeArm(int, int); Port_BodyChangeArm(atk->player, def->player); }
    /* (copy-grab is a character mechanic, not form exhaustion: it works with the exhaustion toggle off) */

    /* 545/Moro passive Ki is applied only per frame in Port_FormExhaustionTick (state-guarded, capped). */
    if (Port_NetActive() || BattleReplay_IsActive() || BtlSeq_GetState() != 3) return;
    BtlActJMember *am = BtlMember_GetActive(atk);
    BtlActJMember *dm = BtlMember_GetActive(def);
    BtlActJGauge *ag = BtlMember_GetActiveGauge(atk);
    if (!am || !dm || !ag || !copy_grab_chara(am->chara)) return;
    int ap = atk->player;
    int dp = def->player;
    if (ap < 0 || ap >= EXH_N) return;
    extern long long Port_CharaPowerValue(int, int);
    long long ownP = Port_CharaPowerValue(am->chara, am->costume);
    long long defP = Port_CharaPowerValue(dm->chara, dm->costume);
    int isNewTarget = (dp >= 0 && dp < EXH_N) ? !(sCopiedMask[ap] & (1u << dp)) : 0;
    int isStronger = (defP > ownP && defP > sCopiedPower[ap]);
    if (isStronger || isNewTarget) {
        extern void BtlCharSnd_PlayCommon(void *, int);
        extern void BtlChar_SetFxBit(void *, int);
        BtlActJGauge *dg = BtlMember_GetActiveGauge(def);
        if (dp >= 0 && dp < EXH_N) sCopiedMask[ap] |= (1u << dp);
        if (isStronger) {
            sCopiedPower[ap] = defP;
            sCopiedChara[ap] = dm->chara;
        } else {
            long long add = (defP > 0 ? defP : ownP) / 4;
            if (add < ownP / 4) add = ownP / 4;
            sCopiedBonus[ap] += add;
        }
        int kiGain = isStronger ? 30000 : 15000;
        int aKi = *(int *)((unsigned char *)ag + 12) + kiGain;
        *(int *)((unsigned char *)ag + 12) = exh_ki_cap(ag, aKi);
        int aMax = *(int *)((unsigned char *)ag + 4);
        if (dg && isStronger) {
            int dMax = *(int *)((unsigned char *)dg + 4);
            if (dMax > aMax) {
                int newMax = aMax + ((dMax - aMax) * 75) / 100;
                int hpGain = newMax - aMax;
                *(int *)((unsigned char *)ag + 4) = newMax;
                ag->health += hpGain;
                aMax = newMax;
            }
        }
        if (aMax > 0 && ag->health < aMax) {
            int healDiv = isStronger ? 4 : 6;
            int nh = ag->health + (aMax / healDiv);
            ag->health = (nh > aMax) ? aMax : nh;
        }
        BtlCharSnd_PlayCommon(atk, 0x35);
        BtlCharSnd_PlayCommon(atk, 0x52);
        BtlChar_SetFxBit(atk, 0x15);
        BtlChar_SetFxBit(atk, 0x38);
        battle_log("COPY-GRAB actor=%d chara=%d copiedChara=%d copiedPower=%lld bonus=%lld hpMax=%d",
                   ap, am->chara, dm->chara, sCopiedPower[ap], sCopiedBonus[ap], aMax);
    } else {
        BtlActJGauge *dg = BtlMember_GetActiveGauge(def);
        int aKi = *(int *)((unsigned char *)ag + 12);
        if (dg) {
            int dKi = *(int *)((unsigned char *)dg + 12);
            int steal = (dKi >= 10000) ? 10000 : dKi;
            if (steal > 0) *(int *)((unsigned char *)dg + 12) = dKi - steal;
        }
        aKi += 10000;
        *(int *)((unsigned char *)ag + 12) = exh_ki_cap(ag, aKi);
        int aMax = *(int *)((unsigned char *)ag + 4);
        if (aMax > 0 && ag->health < aMax) {
            int nh = ag->health + (aMax / 20);
            ag->health = (nh > aMax) ? aMax : nh;
        }
    }
}

int Port_SpecialCopiedChara(int actor) {
    if (actor < 0 || actor >= EXH_N || sCopiedChara[actor] < 0) return -1;
    BtlActJChr *c = BtlChar_Get(actor);
    BtlActJMember *m = c ? BtlMember_GetActive(c) : NULL;
    return (m && copy_grab_chara(m->chara)) ? sCopiedChara[actor] : -1;
}

/* Round 111: who hit whom and when (the CPU ladder tells its own hits from an ally's). */
static int sR111HitBy[EXH_N] = {-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1}, sR111HitAt[EXH_N];
int Port_R111LastHitBy(int victim, int now) {
    if (victim < 0 || victim >= EXH_N || sR111HitBy[victim] < 0) return -2;
    return (now - sR111HitAt[victim] >= 0 && now - sR111HitAt[victim] <= 2) ? sR111HitBy[victim] : -2;
}
/* Round 209: a change of form that was asked for and refused (btl_act_j.c): says which check did it. */
int Port_TransformRefused(int actor, int slot, int why) {
    static int said[EXH_N], last[EXH_N];
    if (actor < 0 || actor >= EXH_N) return 0;
    if (last[actor] != why * 8 + slot) { last[actor] = why * 8 + slot; said[actor] = 0; }
    if (said[actor]++ < 3) fprintf(stderr, "bt3: transform refused: actor%d slot%d check%d\n", actor, slot, why);
    return 0;
}
/* (the tests, BT3_DMG_LOG=1): every blow, who takes it and what both are at */
void Port_DamageLog(int actor, int owner, int asked, int before, int after, int flags) {
    static int on = -1; extern char *getenv(const char *); BtlActJChr *c;
    if (on < 0) on = getenv("BT3_DMG_LOG") != NULL;
    if (!on) return;
    c = owner >= 0 ? BtlChar_Get(owner) : NULL;
    fprintf(stderr, "bt3: damage: actor%d %d -> %d (asked %d, flags 0x%X) by %d in 0x%X\n", actor, before, after, asked, flags, owner, c ? (int)BtlAct_GetCurrent(c) : -1);
}
/* Round 208: the stick that walks towards (x, z) on the ground with the camera turned by `yaw`. */
void Port_StickTowards(float x, float z, float yaw, float *sx, float *sy) {
    extern float atan2f(float, float), sinf(float), cosf(float);
    float a = atan2f(x, z) - yaw;
    *sx = sinf(a); *sy = -cosf(a);
}
/* Round 211: whoever hit this one last, however long ago */
int Port_LastHitter(int victim) { return victim < 0 || victim >= EXH_N ? -1 : sR111HitBy[victim]; }
int Port_RumbleWho(int actor, int *costume) { /* who stands there now, as he came in */
    BtlActJChr *c = BtlChar_Get(actor); BtlActJMember *m = c ? BtlMember_GetActive(c) : NULL;
    if (!m) return -1;
    *costume = m->costume; return m->chara;
}
/* Round 209: the tower's survival: the health a fighter brings from the floor below, in thousandths (-1: all of it). */
static int sCarryIn[EXH_N], sCarryNow[EXH_N], sCarryOn;
void Port_CarrySet(int actor, int thousandths) { if (actor >= 0 && actor < EXH_N) { sCarryIn[actor] = thousandths; sCarryNow[actor] = -1; sCarryOn = 1; } }
int Port_CarryGet(int actor) { return actor >= 0 && actor < EXH_N ? sCarryNow[actor] : -1; }
static void carry_tick(void) {
    extern int Port_TowerFloor(void) __attribute__((weak)), Port_FusionConsumedActor(int);
    int i, n = BtlChar_GetCount();
    if (!sCarryOn) return;
    if (!Port_TowerFloor || !Port_TowerFloor()) { sCarryOn = 0; return; }
    for (i = 0; i < n && i < EXH_N; i++) {
        BtlActJChr *c = BtlChar_Get(i); BtlActJGauge *g = c ? BtlMember_GetActiveGauge(c) : NULL; int mx;
        if (!g || (mx = *(int *)((unsigned char *)g + 4)) <= 0) continue;
        if (sCarryIn[i] >= 0) { int was = g->health; g->health = (int)((long long)mx * sCarryIn[i] / 1000); if (g->health < 1) g->health = 1;
            fprintf(stderr, "bt3: tower: actor%d goes up with %d of %d (%d thousandths, was %d)\n", i, g->health, mx, sCarryIn[i], was); sCarryIn[i] = -1; }
        if (Port_FusionConsumedActor(i)) continue; /* inside a fusion: as he went in */
        sCarryNow[i] = g->health <= 0 ? 0 : (int)((long long)g->health * 1000 / mx);
    }
}
void Port_SpecialCombatOnHit(void *atkPtr, void *defPtr, int kind) {
    BtlActJChr *atk = (BtlActJChr *)atkPtr;
    BtlActJChr *def = (BtlActJChr *)defPtr;
    if (!atk || !def || atk == def || atk->player == def->player) return;
    if (Port_NetActive() || BattleReplay_IsActive() || BtlSeq_GetState() != 3) return;
    BtlActJMember *am = BtlMember_GetActive(atk);
    BtlActJGauge *ag = BtlMember_GetActiveGauge(atk);
    BtlActJGauge *dg = BtlMember_GetActiveGauge(def);
    if (!am || !ag || !dg || ag->health <= 0) return;

    int ap = atk->player, dp = def->player;
    if (dp >= 0 && dp < EXH_N) sSpecialHitBy[dp] = ap;
    if (dp >= 0 && dp < EXH_N) { sR111HitBy[dp] = ap; sR111HitAt[dp] = BtlChar_FrameMod(0x7fffffff); } /* Round 111 */
    int heavy = (kind != 0);

    /* Broly adaptabilidad/furia progresiva sin limite al golpear o recibir golpe */
    if (broly_tier(am->chara) > 0 && ap >= 0 && ap < EXH_N) {
        broly_add_fury(ap, (broly_tier(am->chara) == 2) ? 2 : 1);
    }
    if (ue_is_chara(am->chara) && ap >= 0 && ap < EXH_N) {
        ue_add_ego(ap, heavy ? 3 : 2);
    }
    if (black_is_chara(am->chara) && ap >= 0 && ap < EXH_N) {
        int bAdd = (r135_mech_costume(am->chara, am->costume) == 5) ? (heavy ? 5 : 3) : ((r135_mech(am->chara) == 357) ? 3 : 2);
        black_add_zenkai(ap, am->chara, am->costume, bAdd);
        if (r135_mech(am->chara) == 357) {
            int kiAdd = (r135_mech_costume(am->chara, am->costume) == 5) ? 900 : 600;
            int aKi = *(int *)((unsigned char *)ag + 12) + kiAdd;
            *(int *)((unsigned char *)ag + 12) = exh_ki_cap(ag, aKi);
        }
    }
    if (am->chara == 428 && ap >= 0 && ap < EXH_N && sHitTimeSkipCd[ap] == 0 && sHitCleanHits[ap] < 6) {
        sHitCleanHits[ap]++;
    }
    {
        BtlActJMember *dm = BtlMember_GetActive(def);
        if (dm && broly_tier(dm->chara) > 0 && dp >= 0 && dp < EXH_N) {
            broly_add_fury(dp, r128_gate(dp, ap, (broly_tier(dm->chara) == 2) ? 2 : 1, &MECH_R128_BROLY));
        }
    }

    /* Vegeta Super (Traje 6/7): Particion Forzada del Espiritu (PFE) */
    if (vegeta_pfe_active(am->chara, am->costume)) {
        extern int Port_FusionClockActive(int);
        extern void Port_FusionDrainSeconds(int, int);
        if (dp >= 0 && dp < EXH_N && sMoroAbsorbed[dp] > 0) {
            int strip = heavy ? 22 : 8;
            sMoroAbsorbed[dp] -= strip;
            if (sMoroAbsorbed[dp] < 0) sMoroAbsorbed[dp] = 0;
            sMoroLastMilestone[dp] = sMoroAbsorbed[dp] / 25;
            int dKi = *(int *)((unsigned char *)dg + 12);
            int kiBack = heavy ? 5000 : 2500;
            int taken = (dKi >= kiBack) ? kiBack : dKi;
            if (taken > 0) {
                *(int *)((unsigned char *)dg + 12) = dKi - taken;
                int aKi = *(int *)((unsigned char *)ag + 12) + taken;
                *(int *)((unsigned char *)ag + 12) = exh_ki_cap(ag, aKi);
            }
            int aMax = *(int *)((unsigned char *)ag + 4);
            if (aMax > 0 && ag->health < aMax) {
                int nh = ag->health + (aMax / 100);
                ag->health = (nh > aMax) ? aMax : nh;
            }
        }
        if (dp >= 0 && dp < EXH_N && Port_FusionClockActive(dp)) {
            Port_FusionDrainSeconds(dp, heavy ? 12 : 4);
        }
        if (dp >= 0 && dp < EXH_N) {
            if (sBrolyFury[dp] > 0) { sBrolyFury[dp] -= 10; if (sBrolyFury[dp] < 0) sBrolyFury[dp] = 0; }
            if (sHildeAdapt[dp] > 0) { sHildeAdapt[dp] -= 15; if (sHildeAdapt[dp] < 0) sHildeAdapt[dp] = 0; }
            r124_hilde_drain(dp, 15); /* round 124 */
            sFormStamina[dp] -= heavy ? 3000 : 1500;
            if (sFormStamina[dp] < 0) sFormStamina[dp] = 0;
        }
    }

    int actAtk = BtlAct_GetCurrent(atk);
    int isGrabOnly = (kind == 0x55 || kind == 0x56 || (actAtk >= 0xB4 && actAtk <= 0xBC));
    int isSlot3Tech = (actAtk == BtlAct_GetTechniqueAction(atk, 3));

    if (isGrabOnly || (am->chara == 545 && isSlot3Tech)) {
        BtlActJMember *dmCopy = BtlMember_GetActive(def);
        /* Moro 73 copies through Moro's grab: Moro-immune targets (angels, GoDs, majins, androids) stay immune. */
        if (!(moro_is_chara(am->chara) && dmCopy && moro_target_immune(dmCopy->chara)))
            Port_SpecialCopyOnAttack(atk, def);
    }

    if (!moro_is_chara(am->chara)) return;
    {
        BtlActJMember *dmMoro = BtlMember_GetActive(def);
        if (dmMoro && moro_target_immune(dmMoro->chara)) return;
    }
    if (dp >= 0 && dp < EXH_N) sMoroLastHitBy[dp] = ap;

    int isGrab = isGrabOnly;
    int isMoroDrain = (isGrab || (am->chara != 390 && am->chara != 225 && isSlot3Tech));
    int kiSteal = isGrab ? 20000 : (isSlot3Tech ? 10000 : (heavy ? 3500 : 1200));
    int dKi = *(int *)((unsigned char *)dg + 12);
    int aKi = *(int *)((unsigned char *)ag + 12);
    int taken = (dKi >= kiSteal) ? kiSteal : dKi;
    if (taken > 0) {
        *(int *)((unsigned char *)dg + 12) = dKi - taken;
        int nKi = aKi + taken;
        *(int *)((unsigned char *)ag + 12) = exh_ki_cap(ag, nKi);
    }
    int aMax = *(int *)((unsigned char *)ag + 4);
    int dMax = *(int *)((unsigned char *)dg + 4);
    if (isMoroDrain && dp >= 0 && dp < EXH_N) {
        extern void BtlCharSnd_PlayCommon(void *, int);
        extern void BtlChar_SetFxBit(void *, int);
        extern long long Port_CharaPowerValue(int, int);
        BtlActJMember *dmMoro = BtlMember_GetActive(def);
        long long defP = dmMoro ? Port_CharaPowerValue(dmMoro->chara, dmMoro->costume) : 0;
        long long ownP = Port_CharaPowerValue(am->chara, am->costume);
        int isNewVictim = !(sMoroAbsorbedMask[ap] & (1u << dp));
        sMoroAbsorbedMask[ap] |= (1u << dp);
        if (defP > ownP) {
            if (defP > sMoroAbsorbedPower[ap]) {
                sMoroAbsorbedPower[ap] = defP;
            } else if (isNewVictim) {
                sMoroAbsorbedPower[ap] += defP / 4;
            }
        } else if (isNewVictim && defP > 0) {
            if (sMoroAbsorbedPower[ap] < ownP) sMoroAbsorbedPower[ap] = ownP;
            sMoroAbsorbedPower[ap] += defP / 4;
        }
        if (dMax > aMax) {
            int newMax = aMax + ((dMax - aMax) * 50) / 100;
            int hpGain = newMax - aMax;
            *(int *)((unsigned char *)ag + 4) = newMax;
            ag->health += hpGain;
            aMax = newMax;
        }
        if (dMax > 0 && dg->health > 1) {
            int lifePct = isGrab ? 7 : 3;
            int lifeDrain = (dMax * lifePct) / 100;
            if (lifeDrain >= dg->health) lifeDrain = dg->health - 1;
            if (lifeDrain > 0) {
                dg->health -= lifeDrain;
                if (aMax > 0 && ag->health < aMax) {
                    int healExtra = (aMax * (isGrab ? 6 : 3)) / 100;
                    int nh = ag->health + lifeDrain + healExtra;
                    ag->health = (nh > aMax) ? aMax : nh;
                }
            }
        }
        sFormStamina[dp] -= isGrab ? 9000 : 6000;
        if (sFormStamina[dp] < 0) sFormStamina[dp] = 0;
        BtlCharSnd_PlayCommon(atk, 0x35);
        BtlCharSnd_PlayCommon(atk, 0x52);
        BtlChar_SetFxBit(atk, 0x15);
        BtlChar_SetFxBit(atk, 0x38);
        moro_add_absorbed(ap, isGrab ? (isNewVictim ? 18 : 10) : (isNewVictim ? 10 : 6));
        battle_log(isGrab ? "MORO-GRAB-DRAIN actor=%d victim=%d hpMax=%d effPower=%lld stacks=%d"
                          : "MORO-TECH-DRAIN actor=%d victim=%d hpMax=%d effPower=%lld stacks=%d",
                   ap, dp, aMax, Port_ActorEffectivePower(ap), sMoroAbsorbed[ap]);
    } else if (aMax > 0 && ag->health < aMax) {
        int heal = (aMax * (heavy ? 18 : 4)) / 1000;
        if (heal < (heavy ? 700 : 400)) heal = (heavy ? 700 : 400);
        int nh = ag->health + heal;
        ag->health = (nh > aMax) ? aMax : nh;
        if (dp >= 0 && dp < EXH_N) {
            sFormStamina[dp] -= heavy ? 2500 : 800;
            if (sFormStamina[dp] < 0) sFormStamina[dp] = 0;
        }
        moro_add_absorbed(ap, heavy ? 5 : 1);
    } else {
        if (dp >= 0 && dp < EXH_N) {
            sFormStamina[dp] -= heavy ? 2500 : 800;
            if (sFormStamina[dp] < 0) sFormStamina[dp] = 0;
        }
        moro_add_absorbed(ap, heavy ? 5 : 1);
    }
    if (dp >= 0 && dp < EXH_N) {
        extern int Port_FusionClockActive(int);
        extern void Port_FusionDrainSeconds(int, int);
        if (Port_FusionClockActive(dp)) {
            int fDrain = isGrab ? 6 : (isSlot3Tech ? 3 : (heavy ? 2 : 0));
            if (fDrain > 0) Port_FusionDrainSeconds(dp, fDrain);
        }
        sFormStamina[dp] -= isGrab ? 8000 : (heavy ? 2800 : 1200);
        if (sFormStamina[dp] < 0) sFormStamina[dp] = 0;
    }
}

void Port_ExhaustionOnDamage(int actor, int amount, int maxHp) {
    if (actor < 0 || actor >= EXH_N || amount <= 0 || maxHp <= 0) return;
    if (!Port_Setting("form_exhaustion_enabled", 1)) return;

    /* 545/Moro passive Ki is applied only per frame in Port_FormExhaustionTick (state-guarded, capped). */
    if (Port_NetActive() || BattleReplay_IsActive() || BtlSeq_GetState() != 3) return;
    sBattleLogFrame++;
    if (sBattleLogFrame == 1) {
        int a, cnt = BtlChar_GetCount();
        extern long long Port_CharaPowerValue(int, int);
        for (a = 0; a < cnt && a < EXH_N; a++) {
            BtlActJChr *bc = BtlChar_Get(a);
            BtlActJMember *bm = bc ? BtlMember_GetActive(bc) : NULL;
            BtlActJGauge *bg = bc ? BtlMember_GetActiveGauge(bc) : NULL;
            if (bm && bg) {
                battle_log("START actor=%d chara=%d costume=%d hpMax=%d power=%lld",
                           a, (int)bm->chara, (int)bm->costume, ct_read(bg, 4),
                           Port_CharaPowerValue(bm->chara, bm->costume));
            }
        }
    }
    int pct = (int)((long long)amount * 100 / maxHp);
    int wearHits = sFormDrainActive[actor] && sFormDrainRate[actor] > 0 && Port_Setting("form_wear_hits", 1); /* Round 126 */
    if (wearHits) {
        BtlActJChr *wc = BtlChar_Get(actor);
        BtlActJMember *wm = wc ? BtlMember_GetActive(wc) : NULL;
        int cost = wear_hit_cost(actor, amount, maxHp);
        if (wm && broly_tier(wm->chara) == 2) cost = (cost * 70) / 100;
        sFormStamina[actor] -= cost;
        if (sFormStamina[actor] < 0) sFormStamina[actor] = 0;
    }
    if (pct < 5) return;
    sRecentShock[actor] += pct;
    if (sRecentShock[actor] > 100) sRecentShock[actor] = 100;
    if (pct >= 28) {
        if (pct > sBigHitTrigger[actor]) sBigHitTrigger[actor] = pct;
    }
    if (pct >= 6) {
        BtlActJChr *chr = BtlChar_Get(actor);
        BtlActJGauge *g = chr ? BtlMember_GetActiveGauge(chr) : NULL;
        BtlActJMember *m = chr ? BtlMember_GetActive(chr) : NULL;
        int drain = pct * 250;
        if (drain > 22000) drain = 22000;
        if (m && broly_tier(m->chara) == 2) drain = (drain * 70) / 100;
        if (wearHits) drain = 0; /* already counted above */
        sFormStamina[actor] -= drain;
        if (sFormStamina[actor] < 0) sFormStamina[actor] = 0;
        if (g && !BtlChar_TestFlag(chr, 6)) { /* round 207: in MAX POWER nothing but a technique spends ki (the game's own rule): one blow of these left the ultimate, which asks for the whole bar, out of reach */
            int ki = ct_read(g, 12) - pct * 45;
            if (ki < 0) ki = 0;
            *(int*)((unsigned char*)g + 12) = ki;
        }
        battle_log("HIT actor=%d chara=%d dmg=%d (%d%%) stamina=%d shock=%d",
                   actor, m ? (int)m->chara : -1, amount, pct, sFormStamina[actor], sRecentShock[actor]);
    }
}

void Port_FormExhaustionTick(void) {
    if (Port_NetActive() || BattleReplay_IsActive() || BtlSeq_GetState() != 3) return;
    sBattleLogFrame++;
    carry_tick(); /* round 209 */
    { extern void Port_LycheeGhostTick(void); Port_LycheeGhostTick(); } /* round 27: Raichi summons his ghosts */
    if (sBattleLogFrame == 1) {
        int a, cnt = BtlChar_GetCount();
        extern long long Port_CharaPowerValue(int, int);
        for (a = 0; a < cnt && a < EXH_N; a++) {
            BtlActJChr *bc = BtlChar_Get(a);
            BtlActJMember *bm = bc ? BtlMember_GetActive(bc) : NULL;
            BtlActJGauge *bg = bc ? BtlMember_GetActiveGauge(bc) : NULL;
            if (bm && bg) {
                battle_log("START actor=%d chara=%d costume=%d hpMax=%d power=%lld",
                           a, (int)bm->chara, (int)bm->costume, ct_read(bg, 4),
                           Port_CharaPowerValue(bm->chara, bm->costume));
            }
        }
    }
    /* Round 41: technique watchdog. A beam begun (TECH-START, BEAM-INIT) that has not fired after 4 s, outside a clash:
       the fighter is sent back to neutral, its ki given back, and the CPU leaves that technique for the rest of the
       fight (Port_TechBanned). Setting tech_stall_cancel (1). */
    if (Port_Setting("tech_stall_cancel", 1)) {
        int a, cnt = BtlChar_GetCount();
        for (a = 0; a < cnt && a < 8; a++) {
            BtlActJChr *bc;
            if (sStallAt[a] && sStallInit[a] && !sStallFired[a]) { /* round 139 (log: Goku Black 872, a beam begun on frame 0 under two rivals' transformations): the time held by a scene is not the technique's */
                bc = BtlChar_Get(a);
                if (bc != NULL && (BtlChar_IsFrozen(bc) || ChrCam_IsCutActive(bc))) { sStallAt[a]++; continue; }
            }
            if (!sStallAt[a] || !sStallInit[a] || sBattleLogFrame - sStallAt[a] < 120) continue;
            bc = BtlChar_Get(a);
            if (sStallFired[a]) { /* round 130 (log: fights frozen right after an ultimate): fired, and still in it 15 s later */
                if (bc == NULL || sBattleLogFrame - sStallAt[a] < 450 || Port_ClashActorBusy(a) || ChrCam_IsCutActive(bc) || BtlChar_IsFrozen(bc)) continue;
                if (BtlAct_IsTechniqueId(BtlAct_GetCurrent(bc))) {
                    BtlAct_Request(bc, 0);
                    battle_log("TECH-ENDLESS actor=%d action=0x%X frames=%d", a, sStallAct[a], sBattleLogFrame - sStallAt[a]);
                    fprintf(stderr, "bt3: technique watchdog: actor%d still in technique 0x%X 15 s after it began: let go\n", a, sStallAct[a]);
                }
                sStallAt[a] = 0; continue;
            }
            if (bc == NULL || Port_ClashActorBusy(a) || ChrCam_IsCutActive(bc) || BtlChar_IsFrozen(bc)) continue;
            if (!BtlAct_IsTechniqueId(BtlAct_GetCurrent(bc))) { sStallAt[a] = 0; continue; }
            {
                BtlActJGauge *bg = BtlMember_GetActiveGauge(bc);
                int slot, refund = 0;
                for (slot = 2; slot <= 4; slot++) if (BtlAct_GetTechniqueAction(bc, slot) == sStallAct[a]) refund = BtlSuper_GetKiCost(bc, slot);
                if (bg && refund > 0) { int k = ct_read(bg, 12) + refund; *(int *)((unsigned char *)bg + 12) = k > 100000 ? 100000 : k; }
                if (sStallBanN[a] < 4) sStallBan[a][sStallBanN[a]++] = sStallAct[a];
                { BtlActJMember *sm = BtlMember_GetActive(bc); if (sm && ai_tech_fail_counts(0, 0, 1)) tech_broken_note(sm->chara, sStallAct[a]); } /* round 65 (the loop already skips clashes, scenes and freezes) */
                BtlAct_Request(bc, 0);
                battle_log("TECH-STALL actor=%d action=0x%X frames=%d refund=%d", a, sStallAct[a], sBattleLogFrame - sStallAt[a], refund);
                fprintf(stderr, "bt3: technique watchdog: actor%d's technique 0x%X never fired in 4 s: cancelled (ki %d back), not used again by the CPU this fight\n", a, sStallAct[a], refund);
                sStallAt[a] = 0;
            }
        }
    }
    /* Round 90: TECH-DUD evaluation, 90 frames after the shot. */
    if (Port_Setting("tech_dud_watch", 1)) {
        int a, cnt = BtlChar_GetCount();
        for (a = 0; a < cnt && a < 8; a++) {
            BtlActJChr *bc; BtlActJGauge *bg; BtlActJMember *bm; int interrupted, k, nk;
            if (!sDudAt[a] || sBattleLogFrame - sDudAt[a] < 90) continue;
            bc = BtlChar_Get(a); bg = bc ? BtlMember_GetActiveGauge(bc) : NULL; bm = bc ? BtlMember_GetActive(bc) : NULL;
            /* round 139 (log: Gotenks Blue 1031's ultimate landed on the very frame it was called a dud): not while he is still casting it, up to 8 s */
            if (!sDudSeen[a] && sBattleLogFrame - sDudAt[a] < 240 && bc && BtlAct_IsTechniqueId(BtlAct_GetCurrent(bc))) continue;
            sDudAt[a] = 0;
            if (!bc || !bg || !bm || sDudSeen[a]) continue;
            if (sDudRiv[a] >= 0) { BtlActJChr *rc = BtlChar_Get(sDudRiv[a]); BtlActJGauge *rg = rc ? BtlMember_GetActiveGauge(rc) : NULL; if (rg && rg->health < sDudRivHp0[a]) continue; }
            interrupted = bg->health < sDudHp0[a] || bg->health <= 0 || Port_ClashActorBusy(a) || ChrCam_IsCutActive(bc) || BtlChar_IsFrozen(bc);
            if (interrupted) continue; /* hit, scene, clash or freeze: not counted, not reset */
            for (k = 0; k < sDudCount; k++) if (sDudChara[k] == bm->chara && sDudSlotK[k] == sDudSlot[a] && sDudIdK[k] == sDudId[a]) break;
            if (k == sDudCount) { if (sDudCount >= 32) continue; sDudChara[k] = bm->chara; sDudSlotK[k] = sDudSlot[a]; sDudIdK[k] = sDudId[a]; sDudN[k] = 0; sDudCount++; }
            nk = ai_r90_dud_step(sDudN[k], 0, 0); sDudN[k] = nk;
            { int refund = BtlSuper_GetKiCost(bc, sDudSlot[a]); if (refund > 0) *(int *)((unsigned char *)bg + 12) = exh_ki_cap(bg, ct_read(bg, 12) + refund);
              battle_log("TECH-DUD actor=%d chara=%d slot=%d id=0x%X count=%d refund=%d", a, bm->chara, sDudSlot[a], sDudId[a], nk, refund);
              fprintf(stderr, "bt3: technique dud: actor%d chara%d slot%d (id 0x%X) made no projectile and no damage (%d in a row): ki %d back\n", a, bm->chara, sDudSlot[a], sDudId[a], nk, refund); }
            if (++sDudInFight[a] >= 2) { int act = BtlAct_GetTechniqueAction(bc, sDudSlot[a]); if (act > 0 && sStallBanN[a] < 4) sStallBan[a][sStallBanN[a]++] = act; }
            if (ai_r90_dud_broken(nk)) tech_fix_add(bm->chara, sDudSlot[a], sDudId[a]);
        }
    }
    /* Only the exhaustion part (drain, stamina, collapse) is gated by the toggle; Moro, regen, Broly, Ego/Zenkai,
       Gohan rage and Hit keep running with it off. */
    int exOn = Port_Setting("form_exhaustion_enabled", 1) != 0;

    /* Android 73 (545): carga pasiva continua de energia (reforzada al copiar poder). */
    {
        int a, cnt = BtlChar_GetCount();
        for (a = 0; a < cnt && a < EXH_N; a++) {
            BtlActJChr *bc = BtlChar_Get(a);
            BtlActJMember *bm = bc ? BtlMember_GetActive(bc) : NULL;
            BtlActJGauge *bg = bc ? BtlMember_GetActiveGauge(bc) : NULL;
            if (bm && bg && bm->chara == 545 && bg->health > 0 && !BtlChar_IsFrozen(bc)) {
                int curKi = *(int *)((unsigned char *)bg + 12);
                if (curKi < 50000) {
                    int gain = (sCopiedPower[a] > 0 || sCopiedBonus[a] > 0) ? 95 : 45;
                    if (sCopiedBonus[a] > 0) gain += 20;
                    int nk = curKi + gain;
                    *(int *)((unsigned char *)bg + 12) = exh_ki_cap(bg, nk);
                }
            }
            if (bm && bg && moro_is_chara(bm->chara) && sMoroAbsorbed[a] > 0 && bg->health > 0 && !BtlChar_IsFrozen(bc)) {
                int curKi = *(int *)((unsigned char *)bg + 12);
                if (curKi < 50000) {
                    int mGain = 10 + (sMoroAbsorbed[a] / 4);
                    if (mGain > 60) mGain = 60;
                    int nk = curKi + mGain;
                    *(int *)((unsigned char *)bg + 12) = exh_ki_cap(bg, nk);
                }
            }
        }
    }

    int c, lk;
    for (lk = 0; lk < EXH_N; lk++) if (sExhLockAny[lk]) for (c = 0, sExhLockAny[lk] = 0; c < 2048; c++) {
        if (sExhaustionCharaCooldown[lk][c] > 0) {
            sExhLockAny[lk] = 1;
            sExhaustionCharaCooldown[lk][c]--;
            if (sExhaustionCharaCooldown[lk][c] == 0) {
                r170_unlocked(lk, c);
                fprintf(stderr, "bt3: form exhaustion: cooldown expired for chara %d (actor%d)\n", c, lk);
                battle_log("COOLDOWN-END chara=%d", c);
            }
        }
    }

    int i, count = BtlChar_GetCount();
    int wasWearing[EXH_N]; /* round 170: before it is cleared: the round 113 tiredness read it after, so it never came */
    for (i = 0; i < EXH_N; i++) wasWearing[i] = sFormDrainActive[i], sFormDrainActive[i] = 0, sFormDrainRate[i] = 0; /* skipped/dead/absent actors report no drain */
    for (i = 0; i < count && i < EXH_N; i++) {
        BtlActJChr *chr = BtlChar_Get(i);
        if (!chr) continue;
        BtlActJGauge *g = BtlMember_GetActiveGauge(chr);
        if (!g) continue;
        BtlActJMember *m = BtlMember_GetActive(chr);
        if (!m) continue;

        int cid = m->chara;
        int maxHp = ct_read(g, 4);
        /* Round 6: Ganos (606) growth / Bergamo (607/608) stacks only live while that character is the actor's
           live fighter; a tag-out or detransform out of the family resets them. */
        if (sR6LastChara[i] != cid) {
            if (cid != 606) { sGanosGrowth10[i] = 0; sGanosFrame[i] = 0; }
            if (!r6_is_bergamo(cid)) { sBergamoStacks[i] = 0; sBergamoLastMilestone[i] = 0; }
            if (!gomah_is_chara(cid)) { sGomahAdapt[i] = 0; sGomahLastMilestone[i] = 0; sGomahEye[i] = 0; sGomahEyeLost[i] = 0; sGomahRevert[i] = 0; sGomahChase[i] = 0; sGomahBaseMax[i] = 0; memset(sGomahTechN[i], 0, sizeof(sGomahTechN[i])); }
            if (gomah_eye_holder(cid) && !sGomahEyeLost[i] && gomah_on() && sGomahEye[i] <= 0) { sGomahEye[i] = 100; battle_log("GOMAH-EYE on actor=%d", i); fprintf(stderr, "bt3: gomah: actor%d puts the Evil Third Eye on\n", i); }
            if (cid != 496) sTapSealFrame[i] = 0;
            sR6LastChara[i] = cid;
        }
        if (cid == 606 && !Port_IsBeta25() && g->health > 0 && !BtlChar_IsFrozen(chr) && !ChrCam_IsCutActive(chr)) {
            if (++sGanosFrame[i] >= 30) { /* 30 Hz tick: one step per second of fight time */
                sGanosFrame[i] = 0;
                /* Round 15: Ganos evolves faster when cornered: +3%/s under half health (+1.5%/s otherwise). */
                int before = sGanosGrowth10[i];
                int step = (maxHp > 0 && (long long)g->health * 2 < (long long)maxHp) ? 2 * R6_GANOS_STEP10 : R6_GANOS_STEP10;
                sGanosGrowth10[i] = (sGanosGrowth10[i] > R6_SAT_STACKS - step) ? R6_SAT_STACKS : sGanosGrowth10[i] + step;
                if (sGanosGrowth10[i] / 150 > before / 150) battle_log("GANOS-GROWTH actor=%d bonus=%d%%", i, sGanosGrowth10[i] / 10);
            }
        }
        if (cid == 496 && tap_seal_on() && maxHp > 0 && g->health > 0 && !BtlChar_IsFrozen(chr) && !ChrCam_IsCutActive(chr)) {
            if (++sTapSealFrame[i] >= 30) { /* 30 Hz tick: once per second of fight time */
                int floorHp = maxHp / 10, drain = maxHp / 200; /* 0.5% of max HP */
                sTapSealFrame[i] = 0;
                if (drain < 1) drain = 1;
                if (g->health > floorHp) {
                    int nh = g->health - drain;
                    g->health = (nh < floorHp) ? floorHp : nh;
                }
            }
        }
        if (sZamasLastCid[i] != cid) {
            sZamasLastCid[i] = cid;
            sZamasLastHp[i] = g->health;
            sZamasRegenAcc[i] = 0;
        }
        /* Zamas Inmortal (359 T1/T3=35%), Garlic Jr. (garlic_immortal: 118/119/173 except costume 5 = 35%) & Zamas Fusion (360 T1/T3=30%, T2/T4=25%): reduccion en golpes normales (<20% maxHp) */
        if (((cid == 359 && (m->costume == 0 || m->costume == 2)) || garlic_immortal(cid, m->costume) || cid == 360) && maxHp > 0 && sZamasLastHp[i] > 0 && g->health < sZamasLastHp[i]) {
            int dmg = sZamasLastHp[i] - g->health;
            if (dmg > 0 && dmg < (maxHp / 5)) {
                int pctBack = (cid == 359 || garlic_immortal(cid, m->costume)) ? 35 : ((cid == 360 && (m->costume == 1 || m->costume == 3)) ? 25 : 30);
                int newHp = g->health + (dmg * pctBack) / 100;
                if (newHp > maxHp) newHp = maxHp;
                if (newHp > 0) g->health = newHp;
            }
        }
        /* Round 27: Gomah's regeneration (bound to the adaptation) and the Third Eye */
        if (gomah_is_chara(cid) && gomah_on() && r128_on()) r128_gomah_tick(i, chr, g, cid, m->costume, maxHp);
        else if (gomah_is_chara(cid) && gomah_on() && g->health > 0 && maxHp > 0 && !BtlChar_IsFrozen(chr) && !ChrCam_IsCutActive(chr)) {
            int eyeOn = gomah_eye_holder(cid) && !sGomahEyeLost[i] && sGomahEye[i] > 0;
            long long rate10 = (cid == 260 ? 6 : cid == 287 && !gomah_eye_fixed(cid, m->costume) ? 8 : 15) + sGomahAdapt[i] / 40 + (eyeOn ? 10 : 0); /* Traje 2: the giant's rate */
            if (rate10 > 1000) rate10 = 1000; /* arithmetic only: 100%/s */
            if (sGomahEyeLost[i]) rate10 /= 2;
            /* Round 27: the adaptation never stops: +1 stack every 3 s, +2 every 2 s with the Third Eye */
            if (eyeOn ? sBattleLogFrame % 120 == 0 : sBattleLogFrame % 180 == 0) {
                int add2 = eyeOn ? 2 : 1;
                sGomahAdapt[i] = sGomahAdapt[i] > R6_SAT_STACKS - add2 ? R6_SAT_STACKS : sGomahAdapt[i] + add2;
            }
            if (g->health < maxHp) {
                sGomahRegenAcc[i] += (int)((long long)maxHp * rate10 > 2000000000LL ? 2000000000LL : (long long)maxHp * rate10);
                if (sGomahRegenAcc[i] >= 60000) { int add = sGomahRegenAcc[i] / 60000; sGomahRegenAcc[i] -= add * 60000; g->health = g->health + add > maxHp ? maxHp : g->health + add; }
                if (++sGomahFx[i] >= 360) { extern void BtlChar_SetFxBit(void *, int); sGomahFx[i] = 0; BtlChar_SetFxBit(chr, 0x15); } /* the flesh knits back */
            }
            if (eyeOn) {
                if (sBattleLogFrame % 60 == 0) { int k2 = ct_read(g, 12) + 300; *(int *)((unsigned char *)g + 12) = k2 > 100000 ? 100000 : k2; }
                if (sBattleLogFrame % 120 == 0 && sGomahEye[i] < 100) sGomahEye[i]++;
            }
        }
        if (sGomahRevert[i] && gomah_eye_holder(cid) && BtlChar_IsFree(chr) && !BtlChar_IsFrozen(chr) && !ChrCam_IsCutActive(chr) && !Port_ClashActorBusy(i)) {
            int k2, done = 0;
            for (int want = 0; want < 2 && !done; want++)
                for (k2 = 0; k2 < 4 && !done; k2++) {
                    extern int Port_Beta8FormSlotTargetForCostume(int, int, int, int);
                    int dest = Port_Beta8FormSlotTargetForCostume(cid, m->costume, k2, BtlParam_GetSlotId(chr, k2));
                    if (dest == (want || cid == 287 ? 260 : 287) && BtlAct_QueueTransform(chr, k2)) { BtlAct_Request(chr, BtlAct_GetQueued(chr)); done = 1; }
                }
            if (done || ++sGomahRevert[i] > 600) { sGomahRevert[i] = 0; battle_log("GOMAH-EYE revert actor=%d done=%d", i, done); }
        } else if (sGomahRevert[i] && !gomah_eye_holder(cid)) sGomahRevert[i] = 0;
        /* Regeneracion continua por personaje (unidades 0.1%/s = 60000 frames) */
        if (g->health > 0 && maxHp > 0 && !BtlChar_IsFrozen(chr) && !ChrCam_IsCutActive(chr)) {
            int rate10 = roster_regen_rate10(cid, m->costume);
            small_regen_tick(i, cid, g, maxHp); /* round 49 */
            { int burn = kak_burn10(cid), low = maxHp / 10; /* round 147: Doola's Sacrifice */
              if (burn > 0 && g->health > low) {
                static int sBurnAcc[EXH_N];
                sBurnAcc[i] += maxHp / 100 * burn; /* 1/600 of 1% a frame */
                if (sBurnAcc[i] >= 600) { g->health -= sBurnAcc[i] / 600; sBurnAcc[i] %= 600; if (g->health < low) g->health = low; }
              } }
            if (rate10 > 0 && g->health < maxHp) {
                sZamasRegenAcc[i] += maxHp * rate10;
                int add = sZamasRegenAcc[i] / 60000;
                if (add > 0) {
                    if ((cid == 522 || cid == 542 || cid == 543) && g->health * 100 / maxHp >= 99) /* round 27: first sip after full health */
                        battle_log("NAMEK-REGEN passive actor=%d chara=%d rate=%d.%d%%/s", i, cid, rate10 / 10, rate10 % 10);
                    sZamasRegenAcc[i] -= add * 60000;
                    int nh = g->health + add;
                    g->health = (nh > maxHp) ? maxHp : nh;
                }
            }
            /* Aura de drenaje magico de Moro (389..391): drena Ki, stamina y vida de enemigos no inmunes */
            if (moro_is_chara(cid)) {
                sMoroAuraFrame[i]++;
                if ((sMoroAuraFrame[i] % 60) == 0) {
                    int oppIdx, tot = BtlChar_GetCount();
                    for (oppIdx = 0; oppIdx < tot && oppIdx < EXH_N; oppIdx++) {
                        if (oppIdx == i || !Port_IsEnemy(i, oppIdx)) continue;
                        BtlActJChr *opp = BtlChar_Get(oppIdx);
                        BtlActJMember *om = opp ? BtlMember_GetActive(opp) : NULL;
                        BtlActJGauge *og = opp ? BtlMember_GetActiveGauge(opp) : NULL;
                        if (og && og->health > 0 && (!om || !moro_target_immune(om->chara))) {
                            float *mp = (float *)BtlChar_GetPos(chr);
                            float *op = (float *)BtlChar_GetPos(opp);
                            float d2 = 999999.0f;
                            if (mp && op) {
                                float dx = mp[0] - op[0], dy = mp[1] - op[1], dz = mp[2] - op[2];
                                d2 = dx * dx + dy * dy + dz * dz;
                            }
                            int oKi = ct_read(og, 12);
                            int wantKi = (d2 <= 60.0f * 60.0f) ? 1000 : 500;
                            int availKi = (oKi > 1500) ? (oKi - 1500) : 0;
                            int drainKi = (availKi >= wantKi) ? wantKi : availKi;
                            if (drainKi > 0) {
                                *(int *)((unsigned char *)og + 12) = oKi - drainKi;
                                int mKi = ct_read(g, 12) + drainKi;
                                *(int *)((unsigned char *)g + 12) = exh_ki_cap(g, mKi);
                                if ((sMoroAuraFrame[i] % 120) == 0) {
                                    moro_add_absorbed(i, 1);
                                }
                            }
                            if (sMoroAbsorbed[i] >= 80 && d2 <= 45.0f * 45.0f && og->health > 1) {
                                int oMax = ct_read(og, 4);
                                int mMax = ct_read(g, 4);
                                int hDrain = (oMax > 0) ? (oMax / 500) : 150;
                                if (hDrain >= og->health) hDrain = og->health - 1;
                                if (hDrain > 0) {
                                    og->health -= hDrain;
                                    if (mMax > 0 && g->health < mMax) {
                                        int nh = g->health + hDrain;
                                        g->health = (nh > mMax) ? mMax : nh;
                                    }
                                }
                            }
                            if ((sMoroAuraFrame[i] % 120) == 0 && d2 <= 45.0f * 45.0f) {
                                extern int Port_FusionClockActive(int);
                                extern void Port_FusionDrainSeconds(int, int);
                                if (Port_FusionClockActive(oppIdx)) Port_FusionDrainSeconds(oppIdx, 1);
                            }
                            sFormStamina[oppIdx] -= 900;
                            if (sFormStamina[oppIdx] < 0) sFormStamina[oppIdx] = 0;
                        }
                    }
                    if (sMoroAuraFrame[i] >= 120) sMoroAuraFrame[i] = 0;
                }
            }
            /* Desbordamiento progresivo sin limite de Broly (furia + stamina + Ki en combate) */
            if (broly_tier(cid) > 0) {
                sMoroAuraFrame[i]++;
                if ((sMoroAuraFrame[i] % 60) == 0) {
                    int bt = broly_tier(cid);
                    if (bt == 2 || (sMoroAuraFrame[i] % 120) == 0) {
                        broly_add_fury(i, 1);
                    }
                    int stamRec = (bt == 2) ? 400 : 150;
                    sFormStamina[i] += stamRec;
                    if (sFormStamina[i] > 100000) sFormStamina[i] = 100000;
                    int kiAdd = (bt == 2) ? (1200 + sBrolyFury[i] * 8) : (600 + sBrolyFury[i] * 4);
                    int kiCap = (bt == 2) ? 3000 : 1500;
                    if (kiAdd > kiCap) kiAdd = kiCap;
                    int cKi = ct_read(g, 12) + kiAdd;
                    *(int *)((unsigned char *)g + 12) = exh_ki_cap(g, cKi);
                    if (sMoroAuraFrame[i] >= 120) sMoroAuraFrame[i] = 0;
                }
            }
            /* Regeneracion gradual por Habilidad 2 (Namekianos y Cell) */
            if (sSkillRegenLeft[i] > 0 && g->health > 0 && maxHp > 0 && !BtlChar_IsFrozen(chr) && !ChrCam_IsCutActive(chr)) {
                int actNow = BtlAct_GetCurrent(chr);
                if (actNow >= 0xBD && actNow <= 0xD7) {
                    sSkillRegenLeft[i] = 0; /* Interrumpida por hitstun/knockdown fuerte */
                } else {
                    sSkillRegenAcc[i] += sSkillRegenPerTick[i];
                    int heal = sSkillRegenAcc[i] / 240;
                    if (heal > 0) {
                        sSkillRegenAcc[i] %= 240;
                        int nh = g->health + heal;
                        g->health = (nh > maxHp) ? maxHp : nh;
                    }
                    sSkillRegenLeft[i]--;
                    if (sSkillRegenLeft[i] == 0 && sSkillRegenKiEnd[i] > 0) {
                        int nKi = ct_read(g, 12) + sSkillRegenKiEnd[i];
                        *(int *)((unsigned char *)g + 12) = exh_ki_cap(g, nKi);
                    }
                }
            }
            r129_tick(i, chr, g, cid); /* round 129 */
            /* Estallido de Ira de Gohan */
            if (sGohanRageTicks[i] > 0 && g->health > 0 && !BtlChar_IsFrozen(chr) && !ChrCam_IsCutActive(chr)) {
                if (sGohanRageKi[i] > 0) {
                    int nKi = ct_read(g, 12) + sGohanRageKi[i];
                    *(int *)((unsigned char *)g + 12) = exh_ki_cap(g, nKi);
                }
                sGohanRageTicks[i]--;
            }
            /* Hit (428) Salto Temporal: ventana tras vanish + cooldown */
            if (cid == 428 && g->health > 0) {
                int actNow = BtlAct_GetCurrent(chr);
                if (actNow >= 0x20 && actNow <= 0x24 && sHitTimeSkipCd[i] == 0) {
                    sHitVanishTicks[i] = 120;
                }
                if (sHitVanishTicks[i] > 0) sHitVanishTicks[i]--;
            }
            if (sHitTimeSkipCd[i] > 0) sHitTimeSkipCd[i]--; /* keeps counting while Hit is tagged out */
        }
        sZamasLastHp[i] = g->health;
        /* Zamas Fusion (360) Traje 2/4 (Anime): corrupcion automatica a 417 solo a muy poca vida (<= 18%) */
        if (cid == 360 && (m->costume == 1 || m->costume == 3) && g->health > 0 && maxHp > 0 && !sZamasCorruptTried[i] &&
            !(Port_TargetHuman(i) || Port_ActorHumanDriven(i)) && /* round 90: a person transforms by hand */
            ((long long)g->health * 100 / maxHp) <= 18 &&
            !BtlChar_IsFrozen(chr) && !ChrCam_IsCutActive(chr) && BtlChar_IsFree(chr) && !Port_ClashActorBusy(i)) {
            extern int Port_FormPresentationOwner(void);
            if (Port_FormPresentationOwner() < 0 && BtlAct_QueueTransform(chr, 0)) {
                BtlAct_Request(chr, BtlAct_GetQueued(chr));
                sZamasCorruptTried[i] = 1;
            }
        }
        if (g->health <= 0) continue;
        { extern int Port_RumbleFresh(int, int) __attribute__((weak)); if (Port_RumbleFresh && Port_RumbleFresh(i, m->chara)) exh_fresh(i); } /* round 209 */
        {   /* Round 177 (the tests, BT3_ULT_EVERY=<frames>): fighter 0 uses its ultimate that often, for the beams' times */
            static int every = -1; extern char *getenv(const char *); extern int atoi(const char *);
            if (every < 0) every = getenv("BT3_ULT_EVERY") ? atoi(getenv("BT3_ULT_EVERY")) : 0;
            if (every > 0 && i == ult_who() && sBattleLogFrame > 60 && sBattleLogFrame % every == 0 && !BtlChar_IsFrozen(chr)) { extern s32 BtlAct_GetTechniqueAction(BtlActJChr *, s32); int a = BtlAct_GetTechniqueAction(chr, getenv("BT3_ULT_SLOT") ? atoi(getenv("BT3_ULT_SLOT")) : 4), k, n = BtlChar_GetCount(); /* (BT3_ULT_SLOT: 2 and 3, his Blast 2) */
                for (k = 0; k < n; k++) fprintf(stderr, "bt3: ult every: actor%d chara %d health %d action 0x%X\n", k, BtlMember_GetActive(BtlChar_Get(k))->chara, BtlMember_GetActiveGauge(BtlChar_Get(k))->health, a);
                BtlAct_Request(chr, a > 0 ? a : 0x108); }
            { /* (the same test) a rush, every sixth frame: where both are, how fast, and what flags it got */
                static int last; extern char *getenv(const char *); extern f32 BtlOpp_GetGapXZ(BtlActJChr *), BtlSuper_GetRushSpeed(BtlActJChr *, s32), BtlSuper_GetShotTime(BtlActJChr *, s32); extern s32 BtlAnim_GetId(BtlActJChr *); extern f32 BtlCharApi_GetRadius(s32), BtlCharApi_GetHeight(s32), BtlOpp_GetRadius(BtlActJChr *), BtlOpp_GetHeight(BtlActJChr *);
                int cur = (int)BtlAct_GetCurrent(chr);
                if (every > 0 && i == ult_who() && getenv("BT3_DMG_LOG") && ((cur == 0x120 && sBattleLogFrame % 2 == 0) || (cur != last && last == 0x120))) {
                    BtlActJChr *o = BtlChar_Get(1 - i); float *p = (float *)BtlChar_GetPos(chr), *q = (float *)BtlChar_GetPos(o);
                    fprintf(stderr, "bt3: rush: act 0x%X anim 0x%X rival act 0x%X gap %d dy %d speed %d time100 %d f5 %d f49 %d f63 %d f64 %d f72 %d f3F %d fAE %d f1A %d f5E %d f5F %d radius %d/%d height %d/%d\n", cur, (int)BtlAnim_GetId(chr), (int)BtlAct_GetCurrent(o),
                        (int)BtlOpp_GetGapXZ(chr), (int)(q[1] - p[1]), (int)BtlSuper_GetRushSpeed(chr, 4), (int)(BtlSuper_GetShotTime(chr, 4) * 100.0f), !!BtlChar_TestFlag(chr, 5), !!BtlChar_TestFlag(chr, 0x49), !!BtlChar_TestFlag(chr, 0x63), !!BtlChar_TestFlag(chr, 0x64), !!BtlChar_TestFlag(chr, 0x72), !!BtlChar_TestFlag(chr, 0x3F), !!BtlChar_TestFlag(chr, 0xAE), !!BtlChar_TestFlag(chr, 0x1A), !!BtlChar_TestFlag(chr, 0x5E), !!BtlChar_TestFlag(chr, 0x5F),
                        (int)(BtlCharApi_GetRadius(chr->objId) * 10), (int)(BtlOpp_GetRadius(chr) * 10), (int)(BtlCharApi_GetHeight(chr->objId) * 10), (int)(BtlOpp_GetHeight(chr) * 10));
                }
                if (i == ult_who()) last = cur;
            }
        }
        {   /* Round 193 (the tests, BT3_RUSH_BY=<fighter>,<frames>): he uses his rush technique that often */
            static int by = -2, gap = 300; extern char *getenv(const char *); extern int atoi(const char *); extern s32 BtlAct_GetTechniqueAction(BtlActJChr *, s32);
            if (by == -2) { const char *e = getenv("BT3_RUSH_BY"); by = -1; if (e) { by = atoi(e); while (*e && *e != ',') e++; if (*e) gap = atoi(e + 1); if (gap < 30) gap = 30; } }
            if (i == by && sBattleLogFrame > 60 && sBattleLogFrame % gap == 0 && !BtlChar_IsFrozen(chr)) {
                int k; for (k = 2; k < 5; k++) { int a = BtlAct_GetTechniqueAction(chr, k); if (a >= 0x11B && a <= 0x120) { BtlAct_Request(chr, a); break; } }
            }
        }
        {   /* Round 189 (the tests, BT3_ULT_GATE=1): fighter 0 in MAX POWER from frame 120 on: may it use its ultimate? */
            static int gate = -1; extern char *getenv(const char *); extern s32 BtlAct_CanUseTechnique(BtlActJChr *, s32); extern void BtlChar_SetHeldFlag(BtlActJChr *, s32);
            if (gate < 0) gate = getenv("BT3_ULT_GATE") != NULL;
            if (gate && i == ult_who() && sBattleLogFrame >= 120) {
                if (sBattleLogFrame == 120) { *(int *)((unsigned char *)g + 12) = ct_read(g, 16); BtlChar_SetHeldFlag(chr, 6); }
                static int seen = -1, back = 0;
                if (sBattleLogFrame == 120) { const char *e = getenv("BT3_ULT_FORM"); back = e ? atoi(e) : 0; seen = -1; } /* BT3_ULT_FORM=<slot + 1>: he changes form first */
                if (back > 0 && !BtlChar_IsFrozen(chr) && Port_FormPresentationOwner() < 0 && BtlAct_QueueTransform(chr, back - 1)) { BtlAct_Request(chr, BtlAct_GetQueued(chr)); back = 0; }
                if (seen != cid) {
                    extern s32 BtlSuper_GetBaseDamage(BtlActJChr *, s32, s32), BtlSuper_GetBaseGuardDamage(BtlActJChr *, s32, s32), BtlSuper_GetId(BtlActJChr *, s32), BtlSuper_GetHitCount(BtlActJChr *, s32), BtlSuper_GetType(BtlActJChr *, s32);
                    int k; seen = cid;
                    extern s32 BtlSuper_GetShots(BtlActJChr *, s32), BtlSuper_GetHitsB(BtlActJChr *, s32), BtlSuper_GetHitsC(BtlActJChr *, s32), BtlSuper_GetReact(BtlActJChr *, s32), BtlSuper_GetReactAlt(BtlActJChr *, s32), BtlSuper_GetHitDirKind(BtlActJChr *, s32), BtlSuper_GetFlags(BtlActJChr *, s32);
                    extern float BtlSuper_GetPush(BtlActJChr *, s32), BtlSuper_GetShotSpeed(BtlActJChr *, s32), BtlSuper_GetShotTime(BtlActJChr *, s32);
                    for (k = 2; k < 5; k++) fprintf(stderr, "bt3: ult hits: chara %d costume %d slot %d shots %d x %d x %d react %d alt %d dir %d flags 0x%X push %d speed %d time %d\n", cid, m->costume, k, BtlSuper_GetShots(chr, k), BtlSuper_GetHitsB(chr, k), BtlSuper_GetHitsC(chr, k),
                        BtlSuper_GetReact(chr, k), BtlSuper_GetReactAlt(chr, k), BtlSuper_GetHitDirKind(chr, k), BtlSuper_GetFlags(chr, k), (int)(BtlSuper_GetPush(chr, k) * 100), (int)(BtlSuper_GetShotSpeed(chr, k) * 100), (int)(BtlSuper_GetShotTime(chr, k) * 100));
                    for (k = 2; k < 5; k++)
                        fprintf(stderr, "bt3: ult data: chara %d costume %d slot %d id 0x%X type %d damage %d guard %d hits %d ki %d\n", cid, m->costume, k, BtlSuper_GetId(chr, k), BtlSuper_GetType(chr, k),
                                BtlSuper_GetBaseDamage(chr, k, 1), BtlSuper_GetBaseGuardDamage(chr, k, 1), BtlSuper_GetHitCount(chr, k), BtlSuper_GetKiCost(chr, k));
                }
                *(int *)((unsigned char *)g + 28) = 30000;
                if (sBattleLogFrame % 30 == 15 && sBattleLogFrame < 600)
                    fprintf(stderr, "bt3: ult gate: chara %d max power %d locked %d ki %d cost %d usable %d\n", cid, BtlChar_TestFlag(chr, 6),
                            BtlChar_TestFlag(chr, 5), ct_read(g, 12), BtlSuper_GetKiCost(chr, 4), BtlAct_CanUseTechnique(chr, 4));
            }
        }
        r120_tick(i); /* round 120: Saitama / Shaggy, every frame (before the wear part, which skips when it is off) */
        r124_tick(i); /* round 124: the adaptation wheel */
        r125_tick(i); /* round 125: their life follows their power (as a transformation's does) */
        if (!Port_NetActive() && !BattleReplay_IsActive()) u9_kaioken_tick(i, cid, g); /* round 30f: the Estado Kaioken by need, Android Yamcha's reactor */
        if (!Port_NetActive() && !BattleReplay_IsActive()) r93_tick(i, cid, m, g, chr); /* round 93/94: Hit's time, Dyspo's light speed */
        /* "Was exhausted" lasts from the collapse until the fighter changes form again (re-transform or tag). */
        if (sExhaustedActor[i]) {
            if (sExhaustedLanded[i] < 0) { if (cid != sExhaustedFrom[i]) sExhaustedLanded[i] = cid; }
            else if (cid != sExhaustedLanded[i]) sExhaustedActor[i] = 0;
        }
        if (sFormStaminaChara[i] != cid || r170_member_changed(i, chr, m)) {
            if (sFormStaminaChara[i] >= 0) {
                int f0 = 0, t0 = -1, f1 = 0, t1 = -1;
                ct_tier(sFormStaminaChara[i], &f0, &t0);
                ct_tier(cid, &f1, &t1);
                if (f0 == 0 || f0 != f1) { /* another fighter (tag): per-character timers do not carry over */
                    sGohanRageTicks[i] = 0;
                    sSkillRegenLeft[i] = 0;
                    sHitVanishTicks[i] = 0;
                    sHitCleanHits[i] = 0;
                }
            }
            int kakKeep = kak_ego_pair(sFormStaminaChara[i], cid, m->costume) ? sFormStamina[i] : -1; /* round 145: the change does not rest him */
            sFormStaminaChara[i] = cid;
            sFormStamina[i] = r170_change(i, chr, m, wasWearing[i], sFormStamina[i]); /* round 170 */
            if (kakKeep >= 0) sFormStamina[i] = kakKeep;
            sRecentShock[i] = 0;
        }
        if (!exOn) {
            /* Exhaustion off: no drain, no collapse roll, no pending collapse and no "was exhausted" state left
               over from a battle part played with it on. */
            sFormStamina[i] = 100000;
            sRecentShock[i] = 0;
            sBigHitTrigger[i] = 0;
            sWasTechnique[i] = 0;
            sExhaustedActor[i] = 0;
            sExhaustionPendingSlot[i] = 0;
            sExhaustionPendingChara[i] = -1;
            sExhaustionCollapsedInThisKnockdown[i] = 0;
            sExhaustionRollCooldown[i] = 0;
            continue;
        }
        if (sRecentShock[i] > 0 && (BtlChar_FrameMod(2) == 0)) sRecentShock[i]--;
        int norm = (!Port_IsBeta25() && cid >= 330 && cid <= 417) ? (cid - 330 + 165) : cid;
        const int own135 = cid; /* round 135: which kind of form it is comes from its twin; its family and where it falls, from its card */
        cid = r135_twin(cid);
        if (cid != own135) norm = (!Port_IsBeta25() && cid >= 330 && cid <= 417) ? (cid - 330 + 165) : cid;
        /* The norm lists below hold Beta 2.5 raw IDs. In Beta 8 these native fighters share those
           numbers but are different, untransformed characters: never let them match a form flag. */
        if (!Port_IsBeta25()) switch (cid) {
        case 170: case 177: case 178: case 179: case 181: case 182: case 183: case 184: case 185: case 186:
        case 187: case 189: case 190: case 192: case 194: case 195: case 197: case 198: case 203: case 204:
        case 205: case 206: case 207: case 208: case 209: case 242: case 251: case 252:
        /* Stock Beta 8: Piccolo (Fin) 23, Nail 24, Yamcha 26, Tenshinhan 27, Kaioshin 58 (2.5: Trunks / Gogeta SSJ3). */
        case 23: case 24: case 26: case 27: case 58:
        /* Beta 8 Gogetto (dance 224/225/226/229/230, Potara 234/235/238/239/241): explicit flags below.
           Through norm they would hit 2.5 raw entries (226/234 Blue, 238 100%, 239 UI/Ue, 229 exp. SSJ3). */
        case 224: case 225: case 226: case 229: case 230:
        case 234: case 235: case 238: case 239: case 241:
        /* 217 Broly SSJ4, 233 Goku GT SSJ4 alt, 236 Vegeta GT SSJ2, 246 Gohan GT alt: 2.5 raw collisions
           (Broly FP / Vegetto UE / UI Definitivo / Gohan Bestia). Their real flags are set explicitly below. */
        case 201: case 212: case 213: case 217: case 233: case 236: case 246: norm = -1; break;
        default: break;
        }
        int fam = 0, tier = -1;
        ct_tier(own135, &fam, &tier);
        /* Mega (2.5-in-Beta 8) forms with no CPU tier family stand alone in Beta 8 (no base to fall back to):
           never flag them, or they would drain forever without a collapse target. */
        if (!Port_IsBeta25() && cid >= 330 && cid <= 417 && fam == 0) norm = -1;
        int ki = ct_read(g, 12);
        int act = BtlAct_GetCurrent(chr);
        int wornNoWay = 0; /* Round 133 */

        /* Classification of Hyper-Tension and Exhaustible Forms (Super C-13 is an android with infinite reactor, excluded) */
        int is_ssj3 = (norm == 6 || norm == 9 || norm == 50 || norm == 58 || norm == 149 || norm == 237 ||
                       (!Port_IsBeta25() && (cid == 222 || cid == 229 || cid == 239)) || /* Beta 8 natives (239 Gogetto Potara SSJ3); not 2.5 Hearts/Gas (387/394) */
                       cid == 304 || cid == 308 || cid == 623 || cid == 733 ||
                       cid == 281 || cid == 310 || cid == 313 || cid == 315 || cid == 421 || cid == 432 || cid == 598 ||
                       cid == 454 || cid == 460 || cid == 473 || cid == 488 || cid == 502 || cid == 564);
        int is_ssj_god = (cid == 332 || cid == 347 || cid == 348 || cid == 342 || cid == 433); /* 342/433 Vegetto/Gogeta SSJ Dios */
        int is_dbs_branch_ui_ue = (((cid == 422 || cid == 377 || cid == 401 || cid == 425) && (m->costume == 5 || m->costume == 6)) || norm == 239);
        int is_blue_divine = (!is_dbs_branch_ui_ue && cid != 422 && cid != 377 && cid != 401 && cid != 425 &&
                              (norm == 83 || norm == 212 || norm == 226 || norm == 233 || norm == 234 || norm == 236 ||
                               norm == 246 || cid == 329 || cid == 344 || cid == 349 || cid == 358 ||
                               cid == 365 || cid == 366 || cid == 384 || cid == 407 ||
                               cid == 411 || cid == 430 || cid == 534));
        int is_unique_control = (cid == 805 /* round 209 */ || cid == 443 || cid == 406 || cid == 354 || cid == 456 || cid == 461 || cid == 477 || cid == 505 ||
                                 cid == 518 || norm == 205 || norm == 213 || norm == 217 || cid == 378 || cid == 380 ||
                                 cid == 381 || cid == 382 || norm == 242 || cid == 532 || cid == 550 || cid == 556 ||
                                 cid == 558 || cid == 561 || cid == 573 || cid == 574 || cid == 575 || cid == 597 ||
                                 cid == 609 || cid == 611); /* Round 6: Orange Gigante, Gas DB */
        int is_muscle_100 = (norm == 67 || norm == 95 || norm == 24 || norm == 27 || norm == 119 ||
                             norm == 173 || norm == 191 || norm == 201 || norm == 209 ||
                             norm == 238 || norm == 252 || cid == 439 || cid == 515 || cid == 539);
        int is_dai_ni_dankai = (norm == 33 || (!Port_IsBeta25() && cid == 42)); /* Round 126: Trunks too (83 s) */
        int is_golden = (norm == 185);
        int is_oozaru = (norm == 30 || norm == 124 || norm == 169 || norm == 174 || norm == 175 || norm == 176 ||
                         norm == 180 || norm == 188 || norm == 196 || norm == 228 || cid == 318 || cid == 326 || cid == 327 || cid == 328 || cid == 509 ||
                         cid == 592 || cid == 594);
        int is_cell_sp = (norm == 108 || norm == 251); /* 107 Perfect Cell is a biological form, not Super Perfect */
        int is_ssj2 = (norm == 5 || norm == 16 || norm == 19 || norm == 36 || norm == 163 || norm == 166 || norm == 182 || norm == 189 ||
                       norm == 221 || cid == 312 || cid == 420 || cid == 424 || cid == 442 || cid == 417 ||
                       cid == 331 || cid == 431 || /* Vegetto / Gogeta SSJ2 (Mega) */
                       cid == 453 || cid == 459 || cid == 472 || cid == 476 || cid == 480 || cid == 494 || cid == 501 || cid == 508 ||
                       cid == 531 || cid == 549 || cid == 551 || cid == 552 || cid == 553 || cid == 554 ||
                       cid == 562 || cid == 563 || cid == 565 || cid == 566 || cid == 567 || cid == 759 || cid == 303 || cid == 307 || cid == 622 || cid == 615 ||
                       (!Port_IsBeta25() && (cid == 226 || cid == 238 || cid == 236))); /* Beta 8 Gogetto / Gogetto Potara SSJ2, Vegeta GT SSJ2 */
        int is_ssj1 = (norm == 2 || norm == 4 || norm == 8 || norm == 15 || norm == 18 || norm == 23 || norm == 26 ||
                       norm == 32 || norm == 35 || norm == 45 || norm == 47 || norm == 49 || norm == 160 || norm == 181 ||
                       norm == 187 || norm == 203 || norm == 216 || cid == 302 || cid == 306 || cid == 621 || cid == 309 || cid == 311 || cid == 316 || cid == 314 || cid == 330 || cid == 346 ||
                       cid == 419 || cid == 441 || cid == 446 || cid == 448 || cid == 450 ||
                       cid == 452 || cid == 458 || cid == 466 || cid == 468 || cid == 471 || cid == 475 || cid == 479 || cid == 483 || cid == 485 ||
                       cid == 487 || cid == 493 || cid == 500 || cid == 507 || cid == 511 || cid == 517 || cid == 530 || cid == 372 ||
                       cid == 568 || cid == 569 || cid == 570 || cid == 572 || cid == 585 || cid == 587 ||
                       cid == 590 || cid == 591 || cid == 593 || cid == 595 || cid == 617 || cid == 619 ||
                       (!Port_IsBeta25() && (cid == 225 || cid == 235 || cid == 40 || cid == 193 || cid == 243 || cid == 246))); /* Beta 8 Gogetto / Gogetto Potara SSJ; Round 126: Trunks, and Trunks / Goten / Gohan GT */
        int is_dai_san_dankai = (norm == 24 || norm == 27 || cid == 589 || (!Port_IsBeta25() && cid == 43)); /* Round 126: Trunks (33 s) */
        int is_kaioken_heavy = (cid == 397 || cid == 363 || cid == 364 || norm == 198 || cid == 455 || cid == 464 || cid == 807 || cid == 496 ||
                                cid == 557 || cid == 559 || cid == 560 || /* 558 Android Yamcha: no Kaioken (round 30f) */
                                cid == 581 || cid == 582 || cid == 583 || cid == 584 ||
                                (Port_IsBeta25() && cid == 232) ||
                                (!Port_IsBeta25() && cid == 232) || /* round 39: Goku Kaioken x20 al Limite (Beta 8) drains too */
                                cid == 165 || norm == 165 || cid == 330 || /* round 39: SSJ Falso: rage without control, a short burst that fades */
                                (!Port_IsBeta25() && cid >= 330 && norm == 232));
        int is_kaioken = (is_kaioken_heavy || cid == 396 || norm == 231);
        int is_hyper_divine = is_blue_divine;
        /* Round 13: stock Goku (5), Vegeta (36) and adult Gohan (19) SSJ2 count as mastered on every costume. */
        int is_experienced_ssj2 = (norm == 5 || norm == 19 || norm == 36 ||
                                   cid == 531 || cid == 501 || cid == 508 || cid == 549 || /* Gohan FnF, U.13 Vegeta / Kakarotto, Trunks DBS */
                                   cid == 420 || cid == 424 || cid == 453 || cid == 459 || cid == 476 ||
                                   ((cid == 562 || cid == 563) && m->costume >= 5) || (cid == 759 && m->costume == 2) || /* round 157 */
                                   (cid >= 3 && cid <= 6 && m->costume == 2));
        int is_experienced_ssj1 = (cid == 511 /* round 30g */ || (!Port_IsBeta25() && cid == 246) /* round 126: Gohan GT */ || cid == 4 || cid == 18 || cid == 35 || norm == 52 || norm == 53 ||
                                   cid == 419 || cid == 346 || cid == 441 || cid == 446 || cid == 448 || cid == 450 ||
                                   cid == 452 || cid == 458 || cid == 475 || cid == 530 || cid == 500 || cid == 507 || /* U.13 Vegeta / Kakarotto */
                                   ((cid == 483 || cid == 485) && m->costume >= 5) ||
                                   (cid == 487 && m->costume == 2));
        int is_experienced_ssj3 = (cid == 421 || cid == 432 || cid == 454 || cid == 460 || cid == 473 ||
                                   (cid == 488 && m->costume == 2) ||
                                   norm == 149 || norm == 222 || norm == 229 || cid == 598 || (!Port_IsBeta25() && cid == 42));
        int is_experienced_kaioken = (cid == 455 || cid == 363 || cid == 364 ||
                                      cid == 557 || cid == 559);
        int is_full_control = (norm == 21 || cid == 813 /* round 30g: Trunks (U.12) masters his Ultra SSJ */ || cid == 405 || cid == 406 || cid == 443 || cid == 456 || cid == 461 || cid == 805 ||
                               cid == 477 || cid == 532 || cid == 561 || cid == 354 || cid == 332 || cid == 347 ||
                               cid == 348 || cid == 433 || cid == 127 || cid == 588 ||
                               (cid >= 3 && cid <= 5 && m->costume == 2));
        int is_biological_form = (wear_r133_own_body(cid, Port_IsBeta25()) || /* Round 133 */ (cid >= 92 && cid <= 94) || cid == 596 || cid == 597 || /* round 50: Freezer (Z) 4a Forma / 50% de Poder are his final form */ (cid >= 436 && cid <= 438) ||
                                  (cid >= 536 && cid <= 538) || (cid >= 296 && cid <= 298) ||
                                  cid == 127 || cid == 588 || cid == 106 || cid == 107 ||
                                  cid == 576 || cid == 577 || cid == 139 || cid == 317 || cid == 136 || cid == 555 ||
                                  cid == 603 || cid == 604 || cid == 606 || cid == 608 || /* Round 6: Ribrianne, Ganos FV, Bergamo giant */
                                  cid == 794 || cid == 793 || cid == 803 || /* Round 29c: Freezer (U.8) 2a / 3a / Forma Final, like the stock ones (its 5a forma and Majin drain) */
                                  cid == 796 || cid == 737 || cid == 797 || /* Round 29f: Cooler (U.8) 2a / 3a / Forma Final the same (stock Cooler is biological too) */
                                  cid == 798 || cid == 804 || cid == 764 || cid == 820); /* Round 30: + Majin Cooler. Round 29g: the 5a formas (Cooler, Freezer, Freezer Majin) too: no drain, no step-down, no collapse */
        int is_extreme_tier = (!is_biological_form && cid != 422 && cid != 377 && cid != 401 && cid != 425 && cid != 404 && fam > 0 && tier >= 3 && cid != 111 && cid != 164 && cid != 406 && cid != 438 && cid != 94 && cid != 443 && norm != 241 && norm != 21);
        sFormDrainActive[i] = (is_kaioken_heavy || is_dai_san_dankai || is_kaioken || is_muscle_100 || is_golden ||
                               is_oozaru || is_ssj3 || is_dai_ni_dankai || is_cell_sp || is_blue_divine) ? 1 :
                              is_biological_form ? 0 :
                              (is_full_control || is_ssj_god || is_dbs_branch_ui_ue || is_ssj2 || is_experienced_ssj2 ||
                               is_unique_control || is_extreme_tier || is_ssj1) ? 1 : 0;
        cid = own135;
        if (r135_wear(cid)) sFormDrainActive[i] = r135_wear(cid) == 1; /* round 135: its card says */
        const R165Wear *const w165 = r165_wear(own135, m->costume); /* round 165: the player's own table */
        if (w165) { sFormDrainActive[i] = 1; is_biological_form = 0; }
        { /* Round 133: no lower form to fall to, no wear (wear_r133.h) */
            extern int Port_Beta8FormSlotTargetForCostume(int, int, int, int);
            int wd[4], wf[4], wt[4], ws4;
            for (ws4 = 0; ws4 < 4; ws4++) {
                wd[ws4] = Port_Beta8FormSlotTargetForCostume(cid, m->costume, ws4, BtlParam_GetSlotId(chr, ws4));
                wf[ws4] = 0; wt[ws4] = -1;
                if (wd[ws4] >= 0 && wd[ws4] != 255 && wear_undoes(cid, m->costume, wd[ws4])) wd[ws4] = 255; /* round 202 */
                if (wd[ws4] >= 0 && wd[ws4] != 255) ct_tier(wd[ws4], &wf[ws4], &wt[ws4]);
            }
            if (sFormDrainActive[i] && (sWearNoWay[i] == cid + 1 || !wear_r133_way_down(cid, fam, tier, wd, wf, wt, 4))) {
                static short said[2048];
                if (cid >= 0 && cid < 2048 && !said[cid]) { said[cid] = 1; fprintf(stderr, "bt3: form wear: chara %d has no lower form to fall to: it does not wear out\n", cid); }
                sFormDrainActive[i] = 0;
                wornNoWay = 1;
            }
        }
        /* Round 115: the wear bar's look, from the same form classes: 1 SSJ gold, 2 SSJ2 gold + sparks, 3 SSJ3 deep gold
           + sparks, 4 God crimson + embers, 5 Blue cyan + shimmer, 6 Ultra Instinct silver + shimmer, 7 Ultra Ego /
           Black purple, 8 Kaioken red + heat, 9 Golden metal + shimmer, 10 Oozaru brown + pulse, 11 100 % / muscle
           magenta + pulse, 12 Cell / Dai Ni green, 13 Blue Kaioken blue-red, 0 amber (the rest). */
        cid = r135_twin(cid); /* round 135: the look too */
        sWearStyle[i] = (cid == 363 || cid == 364) ? 13 : (is_kaioken_heavy || is_kaioken) ? 8 :
                        is_dbs_branch_ui_ue ? ((cid == 425 || norm == 239) ? 7 : 6) : is_blue_divine ? 5 : is_ssj_god ? 4 :
                        is_ssj3 ? 3 : is_golden ? 9 : is_oozaru ? 10 : (is_muscle_100 || is_dai_san_dankai) ? 11 :
                        (is_cell_sp || is_dai_ni_dankai) ? 12 : (is_ssj2 || is_experienced_ssj2) ? 2 : is_ssj1 ? 1 : 0;
        { /* Round 119 (roster pass): forms that fell to amber or to a look that is not theirs: 14 SSJ4 crimson fur,
             15 Legendary green, 16 Rose pink, 17 Ultimate / Mystic white-violet, 18 Orange, 19 Beast silver-red,
             20 Jiren / Hakai full power orange-red; Black Freezer and Toppo Hakaishin purple (7), golden Oozaru gold (9),
             Rage and Ultra SSJ (Trunks) on the Blue / muscle looks. */
            int ws = 0;
            if (!Port_IsBeta25()) {
                if (cid == 10 || cid == 38 || cid == 749 || cid == 54 || cid == 233 || cid == 402 || cid == 613 || cid == 614 || cid == 795 ||
                    cid == 305 || cid == 59 || cid == 199 || cid == 200 || cid == 202 || cid == 217 || cid == 223 || cid == 230 || cid == 241 || cid == 244 || cid == 250) ws = 14; /* second line: round 126 */
                else if (cid == 133 || cid == 518 || cid == 573 || cid == 574 || cid == 575 || cid == 382 || cid == 370 || cid == 380 || cid == 381) ws = 15;
                else if (cid == 357) ws = 16;
                else if (cid == 21 || cid == 443 || cid == 477 || cid == 561 || cid == 406) ws = 17;
                else if (cid == 407 || cid == 609) ws = 18;
                else if (cid == 411) ws = 19;
                else if (cid == 378) ws = 20;
                else if (cid == 404 || cid == 374) ws = 7;
                else if (cid == 509 || norm == 169) ws = 9;
                else if (cid == 358 || cid == 550) ws = 5;
                else if (cid == 813) ws = 11;
                /* Round 126: forms still on amber. 21 absorbed Buu, 22 full control, 23 unlocked potential, 24 Gas,
                   25 Babidi's power, 26 fifth form (Freezer / Cooler). */
                else if (cid == 172 || cid == 732 || cid == 733 || cid == 219 || cid == 248) ws = 3;
                else if (cid == 556) ws = 2;
                else if (cid == 143) ws = 9; /* Baby's golden Great Ape */
                else if (cid == 115 || cid == 116 || cid == 294) ws = 21;
                else if (cid == 456 || cid == 461 || cid == 805 || cid == 532 || cid == 405) ws = 22;
                else if (cid == 505 || cid == 558) ws = 23;
                else if (cid == 611) ws = 24;
                else if (cid == 736) ws = 25;
                else if (cid == 801 || cid == 802 || cid == 295) ws = 26;
            }
            if (kak_wear_look(own135)) ws = kak_wear_look(own135); /* round 146 */
            if (ws > 0 && sWearStyle[i] != 8 && sWearStyle[i] != 13) sWearStyle[i] = ws;
            if (w165 && w165->look && sWearStyle[i] == 0) sWearStyle[i] = w165->look; /* round 165: no form of the table on plain amber */
        }
        cid = own135;

        if (!BtlChar_IsFrozen(chr) && !ChrCam_IsCutActive(chr)) r170_tick(i, chr, m, BtlAct_GetCurrent(chr), sFormDrainActive[i]); /* round 170: the others rest */
        /* 1. Graduated passive Ki drain at 30Hz (1 bar = 10,000 Ki), scaled by warrior mastery:
              Kaioken heavy & Dai San Dankai (300/s, experienced 240/s) > Kaioken base, 100%, Golden, Oozaru (210/s) >
              SSJ3, Dai Ni Dankai, Cell SP (150/s, experienced 120/s) > Blue/UI/Divine (120/s) > SSJ God & SSJ2 (90/s) >
              Control Total/LSSJ/Unique/Experienced SSJ2 (60/s) > SSJ1 (45/s) > Mastered SSJ1 (30/s) > Full Control (15/s). */
        if (!BtlChar_IsFrozen(chr) && !ChrCam_IsCutActive(chr)) {
            static int sDrainFrame[EXH_N];
            int step = 0, period = 1;
            if (is_kaioken_heavy || is_dai_san_dankai) { step = is_experienced_kaioken ? 8 : cid == 807 ? 12 : 10; period = 1; } /* round 145: the Trascendido wears the body out sooner */
            else if (is_kaioken || is_muscle_100 || is_golden || is_oozaru) { step = 7; period = 1; }
            else if (own135 == 108 || own135 == 860 || own135 == 1045) { step = own135 == 108 ? 2 : 1; period = own135 == 108 ? 3 : 2; } /* round 191: Super Perfect Cell: his own body reborn, a counterpart of a mastered SSJ2, and worn like one (667 s); the stock one a little less (500 s) */
            else if (is_ssj3 || is_dai_ni_dankai || is_cell_sp) { step = is_experienced_ssj3 ? 4 : 5; period = 1; }
            else if (is_blue_divine) { step = ((cid == 344 || cid == 349) && m->costume == 2) ? 5 : 4; period = 1; } /* round 113: Goku / Vegeta Super Traje 3 (Resurreccion de F): Blue not mastered */
            else if (is_biological_form) { step = 0; period = 1; }
            else if (is_full_control) { step = 1; period = 4; }
            else if (is_ssj_god || is_dbs_branch_ui_ue) { step = 2; period = 1; }
            else if (is_ssj2 && !is_experienced_ssj2) { step = 2; period = 1; } /* round 191: 167 s (111 before): between an SSJ1 (222) and an SSJ3 (67-83) */
            else if (is_experienced_ssj2) { step = 1; period = 2; }
            else if (is_unique_control || is_extreme_tier) { step = 2; period = 1; }
            else if (is_ssj1) {
                if (is_experienced_ssj1) { step = 1; period = 3; }
                else { step = 3; period = 2; }
            }

            if (cid == 736 && step < 5) { step = 5; period = 1; } /* round 49: Babidi's power burns stamina like an SSJ3 */
            if (step > 0 && (is_kaioken_heavy || is_kaioken)) { /* round 32: a lower Kaioken step drains less */
                int pct = Port_KaiokenFormPct(i);
                if (pct > 0) { step = step * pct / 100; if (step < 3) step = 3; }
            }
            if (step == 0 && r135_wear(own135) == 1) { step = 2; period = 1; } /* round 146: its card says it wears; its twin (a base form) has no rate of its own */
            if (step > 1 && kak_mastered(own135)) { step = 1; period = 1; } /* round 145: Broly's mastered forms: half the wear */
            if (w165) { step = w165->step; period = w165->period; } /* round 165 */
            if (wornNoWay) { step = 0; sFormStamina[i] = 100000; } /* Round 133 */
            sFormDrainRate[i] = step > 0 ? step * 300 / period : 0; /* Round 29b: step * 10 stamina every `period` frames at 30 Hz */
            if (!wornNoWay && own135 >= 0 && own135 < 2048) sR167Rate[own135] = (short)(sFormDrainRate[i] + 1); /* round 167 */
            if (step > 0) {
                sDrainFrame[i]++;
                if ((sDrainFrame[i] % period) == 0) {
                    if (ki > 0) {
                        /* Round 189: MAX POWER spends no ki (BtlMember_SpendKi), and an ultimate that costs the full bar
                           (Goku SSJ3's Dragon Fist) was refused for the five points the form had just taken. It is
                           entered with a full bar: what the form took since is given back. The stamina wears as ever. */
                        int full = ct_read(g, 16);
                        if (!BtlChar_TestFlag(chr, 6)) ki -= step;
                        else if (ki < full && full - ki <= full / 50) ki = full;
                        if (ki < 0) ki = 0;
                        *(int*)((unsigned char*)g + 12) = ki;
                    }
                    if (sFormStamina[i] > 0) {
                        sFormStamina[i] -= step * 10;
                        if (sFormStamina[i] < 0) sFormStamina[i] = 0;
                    }
                }
            }
        }

        /* Round 48 (logs: Vegeta Majin SSJ3 held 14 s at 0 stamina with 38000-67000 ki, the collapse only rolled on a
           knockdown or a technique's end): 3 s with the bar empty and the form gives way, whatever the fighter does. */
        if (sFormDrainActive[i] && !is_biological_form && sFormStamina[i] <= 0) { if (sZeroStamina[i] < 100000) sZeroStamina[i]++; }
        else sZeroStamina[i] = 0;

        /* Execute pending exhaustion collapse as soon as the fighter is free / recovered so knockdown get-up never drops it. */
        /* Round 133e (the exam's logs: 611 "collapsed" 7229 times in one run): executing it again on every frame starts its
           action over before the model is asked for, so the form never changed. One at a time, and not over a change. */
        if (sCollapseHold[i] > 0) sCollapseHold[i]--;
        { extern s32 Port_ChangePending(s32); extern int Port_QuickTransformRunning(int);
          if ((act >= 0xEC && act <= 0xF8) || Port_QuickTransformRunning(i) || Port_ChangePending(i)) { if (sCollapseHold[i] < 15) sCollapseHold[i] = 15; } }
        if (sExhaustionPendingSlot[i] > 0) {
            if (cid != sExhaustionPendingChara[i]) {
                sExhaustionPendingSlot[i] = 0;
                sExhaustionPendingChara[i] = -1;
            } else if (!BtlChar_IsFrozen(chr) && !ChrCam_IsCutActive(chr) && BtlChar_IsFree(chr) && !Port_ClashActorBusy(i) && sCollapseHold[i] == 0) {
                extern int Port_FormPresentationOwner(void);
                extern s32 Port_ChangeSceneBusy(s32);
                if (Port_FormPresentationOwner() < 0 && !Port_ChangeSceneBusy(i)) {
                    int pSlot = sExhaustionPendingSlot[i] - 1;
                    if (BtlAct_QueueTransform(chr, pSlot)) {
                        BtlAct_Request(chr, BtlAct_GetQueued(chr));
                        sExhaustionPendingRefusals[i] = 0;
                        /* round 58 (log: Goku Blue Kaioken 363 collapsed to Blue at 23 s and was locked 60 s in a 90 s fight, never
                           back): a Kaioken form is a strain the body recovers from, like the Estado Kaioken of Krilin / Tenshinhan
                           (U.9) that lights again after its breath. Its lock is kaioken_form_cooldown_s (20 s), not the 60 s
                           (1800 frames at 30) of a worn transformation. */
                        int cdLock = 1800;
                        { const int *kst = NULL; int kn = 0; BtlActJMember *km = BtlMember_GetActive(chr);
                          if (km && kk_form_range(cid, km->costume, &kst, &kn) > 0) {
                              cdLock = Port_Setting("kaioken_form_cooldown_s", 20) * 30;
                              if (cdLock < 150) cdLock = 150;
                              if (cdLock > 1800) cdLock = 1800;
                              battle_log("KAIOKEN-FORM-LOCK actor=%d chara=%d frames=%d", i, cid, cdLock);
                          } }
                        sExhLockAny[r170_lock(i) == sExhaustionCharaCooldown[0] ? 0 : i] = 1; r170_lock(i)[cid] = cdLock; /* antes de poder volver a la forma desgastada */
                        { /* round 50 (log: Freezer collapsed 597 -> 91 and climbed 91 -> 94 -> 95 in 1.2 s): the forms above the
                             worn one in its family cool down too, so the collapse is not undone through another branch */
                          int cf = 0, ctr = -1, k; ct_tier(cid, &cf, &ctr);
                          /* Round 127: Goku (U.18)'s Kaioken is only his body's strain: the Super Saiyan forms stay open. */
                          if (cf > 0 && ctr >= 0 && (cid != 455 || Port_IsBeta25())) for (k = 0; k < 2048; k++) { int kf = 0, kt = -1; ct_tier(k, &kf, &kt);
                              if (kf == cf && kt >= ctr && r170_lock(i)[k] < cdLock) r170_lock(i)[k] = cdLock; } }
                        sCollapseSerial[i]++;
                        if (sCollapseSameChara[i] == cid + 1) sCollapseSame[i]++; else { sCollapseSame[i] = 1; sCollapseSameChara[i] = cid + 1; }
                        sCollapseHold[i] = sCollapseSame[i] >= 3 ? 1800 : 90; /* three that led nowhere: a minute without trying */
                        sExhaustedActor[i] = 1;
                        sExhaustedFrom[i] = cid;
                        sExhaustedLanded[i] = -1;
                        sExhaustionPendingSlot[i] = 0;
                        sExhaustionPendingChara[i] = -1;
                        fprintf(stderr, "bt3: form exhaustion: actor%d (chara %d) executed collapse to slot %d\n", i, cid, pSlot);
                        battle_log("COLLAPSE actor=%d from=%d toSlot=%d", i, cid, pSlot);
                        { extern void Port_R167CollapseNote(int, int, int) __attribute__((weak)); if (Port_R167CollapseNote) Port_R167CollapseNote(i, cid, sFormStamina[i]); }
                    } else if (++sExhaustionPendingRefusals[i] >= 90) {
                        /* The slot keeps being refused (form not allowed / unavailable): drop the pending collapse so
                           the fighter is not stuck with it forever (and can roll again later). */
                        battle_log("COLLAPSE-DROP actor=%d from=%d toSlot=%d refused", i, cid, pSlot);
                        sExhaustionPendingSlot[i] = 0;
                        sExhaustionPendingChara[i] = -1;
                        sExhaustionPendingRefusals[i] = 0;
                        sExhaustionRollCooldown[i] = 600; /* round 130 (log: 23 refused collapses in one fight) */
                    }
                }
            }
        }

        /* Technique/Ultimate execution drain: firing big attacks burns form stamina & fusion clock. */
        int isTech = BtlAct_IsTechniqueId(act) ? 1 : 0;
        int justFinishedTech = (sWasTechnique[i] && !isTech) ? 1 : 0;
        if (isTech && !sWasTechnique[i]) {
            int techCost = 0, fusionCut = 0;
            if (is_kaioken_heavy || is_dai_san_dankai) { techCost = 24000; fusionCut = 20; }
            else if (is_kaioken || is_muscle_100 || is_golden || is_oozaru) { techCost = 18000; fusionCut = 18; }
            else if (own135 == 108 || own135 == 860 || own135 == 1045) { techCost = 8000; fusionCut = 10; } /* round 191 */
            else if (is_ssj3 || is_dai_ni_dankai || is_cell_sp) { techCost = 15000; fusionCut = 18; }
            else if (is_blue_divine) { techCost = 12000; fusionCut = 15; }
            else if (is_full_control) { techCost = 3000; fusionCut = 4; }
            else if (is_ssj_god || is_ssj2 || is_dbs_branch_ui_ue) { techCost = 8000; fusionCut = 10; }
            else if (is_unique_control || is_ssj1 || is_extreme_tier) { techCost = 5000; fusionCut = 5; }
            if (techCost > 0) {
                sFormStamina[i] -= techCost;
                if (sFormStamina[i] < 0) sFormStamina[i] = 0;
            }
            if (fusionCut > 0) {
                extern int Port_FusionClockActive(int);
                extern void Port_FusionDrainSeconds(int, int);
                if (Port_FusionClockActive(i)) Port_FusionDrainSeconds(i, fusionCut);
            }
        }
        sWasTechnique[i] = isTech;

        if (wornNoWay) { sFormStamina[i] = 100000; sBigHitTrigger[i] = 0; continue; } /* Round 133 */
        /* 2. Down/Knockdown, post-Ultimate, or heavy-hit/Ultimate RNG instability check */
        int is_knockdown = (act >= 205 && act <= 222);
        int bigHit = sBigHitTrigger[i];
        if (!is_knockdown) {
            sExhaustionCollapsedInThisKnockdown[i] = 0;
        sExhaustionRollCooldown[i] = 0;
        }
        int bigHitThreshold = (is_full_control) ? 45 : (is_experienced_ssj1 || is_experienced_ssj2) ? 42 : 38;
        if (!is_knockdown && bigHit < bigHitThreshold && !(justFinishedTech && sFormStamina[i] < 20000) && sZeroStamina[i] < 90) {
            continue;
        }

        /* Weighted RNG collapse driven by form stamina, Ki, and sustained punishment (never on a fresh form) */
        int hpPct = (maxHp > 0) ? (int)((long long)g->health * 100 / maxHp) : 100;
        if (sFormStamina[i] >= 65000 && hpPct >= 25) {
            sBigHitTrigger[i] = 0;
            continue;
        }
        int staminaThreshold = (is_experienced_ssj1 || is_experienced_ssj2) ? 35000 : (is_full_control) ? 30000 : 50000;
        int kiThreshold = (is_experienced_ssj1 || is_experienced_ssj2 || is_full_control) ? 1000 : 1500;
        int catastrophic = (bigHit >= bigHitThreshold || sRecentShock[i] >= 60);
        if (sExhaustionRollCooldown[i] > 0) sExhaustionRollCooldown[i]--;
        int unstable = (!is_biological_form && (ki < kiThreshold || sFormStamina[i] < staminaThreshold || catastrophic));
        if (unstable && sExhaustionRollCooldown[i] == 0 && sCollapseHold[i] == 0 && !sExhaustionCollapsedInThisKnockdown[i] && sExhaustionPendingSlot[i] == 0 && !BtlChar_IsFrozen(chr) && !ChrCam_IsCutActive(chr) && !Port_ClashActorBusy(i)) {
            if (is_full_control && hpPct >= 55 && sFormStamina[i] > 15000 && bigHit < 45) {
                sBigHitTrigger[i] = 0;
                continue;
            }
            int guaranteed = (sFormStamina[i] <= 0 && (ki < 500 || sZeroStamina[i] >= 90)); /* round 48 */
            int rollPass = guaranteed;
            int prob = 100;
            int rollVal = 0;
            if (!rollPass) {
                prob = (sFormStamina[i] < 50000) ? ((50000 - sFormStamina[i]) / 900) : 0;
                if (ki < 500) prob += 20;
                else if (ki < 1500) prob += 10;
                if (is_kaioken_heavy || is_dai_san_dankai) prob += 10;
                else if (is_kaioken || is_muscle_100 || is_golden || is_ssj3 || is_dai_ni_dankai) prob += 6;
                else if (is_blue_divine) prob += 3;
                else if (is_full_control) prob -= 18;
                else if (is_experienced_ssj1 || is_experienced_ssj2 || is_unique_control) prob -= 12;
                prob += sRecentShock[i] / 5;
                if (bigHit >= 30) prob += ((bigHit - 25) / 2);
                if (hpPct >= 60 || Port_CpuPrideActive(i)) prob -= 15;
                if (prob <= 0) {
                    sBigHitTrigger[i] = 0;
                    if (is_knockdown) sExhaustionCollapsedInThisKnockdown[i] = 1;
                    continue;
                }
                if (prob < 5) prob = 5;
                if (prob > 85) prob = 85;
                rollVal = rand() % 100;
                rollPass = (rollVal < prob);
            }
            battle_log("ROLL actor=%d chara=%d bigHit=%d stamina=%d ki=%d shock=%d prob=%d%% roll=%d -> %s",
                       i, cid, bigHit, sFormStamina[i], ki, sRecentShock[i], prob, rollVal, rollPass ? "COLLAPSE" : "RESISTED");
            sBigHitTrigger[i] = 0;
            if (!rollPass) {
                sExhaustionRollCooldown[i] = 180;
                if (is_knockdown) sExhaustionCollapsedInThisKnockdown[i] = 1;
                continue;
            }
            if (sRecentShock[i] >= 65) hpPct = 15; /* massive sustained shock forces full collapse */
            else if (sRecentShock[i] >= 40 && hpPct >= 55) hpPct = 40; /* heavy shock forces 2-step drop */
            int targetDest = -1;

            if (is_ssj3) {
                if (cid == 50) {
                    int cost = BtlMember_GetActive(chr)->costume;
                    if (cost == 0 || cost == 2) {
                        targetDest = (hpPct >= 50) ? 567 : (hpPct >= 25) ? 49 : 48;
                    } else {
                        targetDest = (hpPct >= 35) ? 49 : 48;
                    }
                } else if (cid == 6) {
                    /* Goku (Fin) SSJ3: Combined formula */
                    if (hpPct >= 50) targetDest = 5; /* SSJ2 (100%) */
                    else if (hpPct >= 20) targetDest = (rand() % 100 < 75) ? 5 : 4; /* 75% SSJ2, 25% SSJ1 */
                    else targetDest = (rand() % 100 < 40) ? 4 : 3; /* 40% SSJ1, 60% Base */
                } else if (cid == 623 || cid == 308 || cid == 733) {
                    /* Round 48: Vegeta Majin / Vegeta (Beta 8 chain) SSJ3 fall as Goku (Fin) SSJ3 does */
                    int s2 = cid == 733 ? 236 : cid == 623 ? 622 : 307, s1 = cid == 733 ? 240 : cid == 623 ? 621 : 306, b0 = cid == 733 ? 122 : cid == 623 ? 620 : 170;
                    if (hpPct >= 50) targetDest = s2;
                    else if (hpPct >= 20) targetDest = (rand() % 100 < 75) ? s2 : s1;
                    else targetDest = (rand() % 100 < 40) ? s1 : b0;
                } else if (cid == 9) {
                    /* Goku GT SSJ3 -> SSJ1 or Base */
                    targetDest = (hpPct >= 40) ? 8 : 7;
                } else if (cid == 237) {
                    extern int Port_IsBeta25(void);
                    if (Port_IsBeta25()) {
                        /* Vegetto SSJ4 in Beta 2.5 -> SSJ3 or SSJ2 */
                        targetDest = (hpPct >= 50) ? 149 : 166;
                    } else {
                        /* Vegeta SSJ3 in Beta 8 -> SSJ2 or Base */
                        targetDest = (hpPct >= 50) ? 36 : 34;
                    }
                } else if (cid == 598) {
                    /* Vegetto (Super) SSJ3 -> SSJ2 or SSJ1 */
                    targetDest = (hpPct >= 50) ? 331 : 448;
                } else if (cid == 149 || cid == 222) {
                    /* Vegetto SSJ3 -> SSJ2 or SSJ1 */
                    targetDest = (hpPct >= 50) ? 166 : 52;
                } else if (cid == 58 || cid == 229) {
                    /* Gogeta SSJ3 -> SSJ2 or SSJ1 */
                    targetDest = (hpPct >= 50) ? 59 : 53;
                } else if (cid == 454) { targetDest = (hpPct >= 40) ? 453 : 451;
                } else if (cid == 460) { targetDest = (hpPct >= 40) ? 459 : 457;
                } else if (cid == 473) { targetDest = (hpPct >= 40) ? 472 : 471;
                } else if (cid == 488) { targetDest = (hpPct >= 60) ? 759 : (hpPct >= 30) ? 487 : 486; /* round 157: one step at a time */
                } else if (cid == 502) { targetDest = (hpPct >= 40) ? 501 : 499;
                } else if (cid == 281) { targetDest = (hpPct >= 40) ? 163 : 159;
                } else if (cid == 310) { targetDest = (hpPct >= 40) ? 309 : 29;
                } else if (cid == 313) { targetDest = (hpPct >= 40) ? 312 : 39;
                } else if (cid == 315) { targetDest = (hpPct >= 40) ? 314 : 73;
                } else if (cid == 564) { targetDest = (hpPct >= 40) ? 19 : 17;
                }
            }
            else if (is_dbs_branch_ui_ue) {
                if (cid == 401) targetDest = (hpPct >= 40) ? 377 : 418;
                else if (cid == 377) targetDest = (hpPct >= 40) ? 422 : 418;
                else if (cid == 422) targetDest = (hpPct >= 40) ? ((m->costume == 5) ? 363 : 344) : 418;
                else if (cid == 425) targetDest = (hpPct >= 40) ? ((m->costume == 5) ? 366 : 349) : 423;
            }
            else if (is_hyper_divine) {
                if (cid == 212 || cid == 236) {
                    /* Goku UI Dominado / Definitivo: colapsa a UI Senal (83) o Base (3) */
                    targetDest = (hpPct >= 40) ? 83 : 3;
                } else if (cid == 83) {
                    /* Goku UI Senal -> Base (3) */
                    targetDest = 3;
                } else if (cid == 198) {
                    /* Goku Blue Kaioken -> Goku Blue (179) o Base (3) */
                    targetDest = (hpPct >= 40) ? 179 : 3;
                } else if (cid == 226) {
                    /* Moro Ultra Instinto -> Moro 73 (225) o Moro Base (224) */
                    targetDest = (hpPct >= 40) ? 225 : 224;
                } else if (cid == 233) {
                    /* Vegetto Ultra Ego Instint -> Vegetto Dios (177) o Base (51) */
                    targetDest = (hpPct >= 40) ? 177 : 51;
                } else if (cid == 234) {
                    /* Gogeta Ultra Ego Instint -> Gogeta Blue (219) o Base (110) */
                    targetDest = (hpPct >= 40) ? 219 : 110;
                } else if (cid == 456) { targetDest = (hpPct >= 40) ? 454 : 451;
                } else if (cid == 805) { targetDest = (hpPct >= 40) ? 172 : 110; /* round 209 */
                } else if (cid == 461) { targetDest = (hpPct >= 40) ? 460 : 457;
                } else if (cid == 329) { targetDest = (hpPct >= 40) ? 315 : 73;
                } else if (cid == 496) { targetDest = 495;
                } else if (cid == 534) { targetDest = 533; /* Copy Vegeta SSB -> Base */
                }
            }
            else if (is_muscle_100) {
                if (cid == 67 || cid == 191) targetDest = 66;        /* Roshi Max Power -> Roshi Base */
                else if (cid == 95) targetDest = (BtlMember_GetActive(chr)->costume == 0) ? 597 : 94; /* Freezer 100% -> 50% o Forma Final */
                else if (cid == 24) targetDest = 23;                 /* Trunks Dai San Dankai -> SSJ1 */
                else if (cid == 27) targetDest = 26;                 /* Trunks Fighting Dai San Dankai -> SSJ1 */
                else if (cid == 33) targetDest = 32;                 /* Super Vegeta -> Vegeta SSJ1 */
                else if (cid == 136) targetDest = 135;               /* Bojack 100% -> Bojack Base */
                else if (cid == 515) targetDest = 257;               /* Kogu FP -> Kogu (257) */
                else if (cid == 119 || cid == 173) targetDest = 118; /* Garlic Jr -> Garlic Jr Base */
                else if (cid == 213) targetDest = 158;               /* Jiren Full Power -> Jiren Base */
                else if (cid == 209) targetDest = 208;               /* Toppo Hakaishin -> Toppo Base */
                else if (norm == 217) targetDest = (hpPct >= 40) ? 216 : 214; /* Broly Super FP -> SSJ o Base */
                else if (norm == 205) targetDest = (hpPct >= 40) ? 235 : 204; /* Kale LSSJ -> Controlada o Base */
                else if (norm == 201) targetDest = (hpPct >= 40) ? 184 : 34;  /* Vegeta Blue Evolution -> Blue o Base */
                else if (norm == 238) targetDest = 229;               /* Gas Heata Berserk -> Gas Heata */
                else if (norm == 239) targetDest = (cid == 404 && m->costume == 1) ? ((hpPct >= 50) ? 350 : (hpPct >= 25) ? 439 : 438) : 94; /* Black Freezer -> Golden, 100% o Forma Final */
                else if (norm == 252) targetDest = (hpPct >= 20) ? 195 : 194; /* Zamasu Fusion Corrupta -> Zamasu Fusion o Black */
                else if (cid == 439) targetDest = 438;               /* Freezer DBS 100% -> Forma Final */
                else if (cid == 539) targetDest = 538;               /* Frost U.6 100% -> Forma Final */
                else if (cid == 505) targetDest = 504;               /* Raditz Potencial Liberado -> Base */
                else if (cid == 518) targetDest = (hpPct >= 40) ? 517 : 516; /* Broly LSSJ -> SSJ o Base */
            }
            else if (is_golden) {
                if (cid == 350) targetDest = (hpPct >= 45) ? 439 : 438; /* Golden Freezer -> 100% or Forma Final */
                else targetDest = 94; /* Golden Freezer -> Forma Final */
            }
            else if (is_cell_sp) {
                /* Cell Super Perfecto / Cell Max Perfecto */
                if (norm == 251) targetDest = 245; /* Cell Max Perfecto -> Cell Max (Beta 8 Mega: remapped 245 -> 410 below) */
                else targetDest = (hpPct >= 40) ? 106 : 105;
            }
            else if (is_oozaru) {
                /* Great Apes and Giant Slug: collapse to humanoid Saiyan / Namekian */
                if (cid == 30) targetDest = 29;        /* Vegeta */
                else if (cid == 176) targetDest = 73;  /* Bardock */
                else if (cid == 188) targetDest = 77;  /* Raditz */
                else if (cid == 175) targetDest = 80;  /* Nappa */
                else if (cid == 228) targetDest = 71;  /* Rey Vegeta */
                else if (cid == 180) targetDest = 11;  /* Goku Niño */
                else if (cid == 124) targetDest = 123; /* Slug Gigante -> Slug */
                else if (cid == 169) targetDest = 7;   /* Ozaru Dorado -> Goku GT Base */
                else if (cid == 174) targetDest = 75;  /* Fasha Ozaru -> Fasha */
                else if (cid == 196) targetDest = 79;  /* Turles Ozaru -> Turles */
                else if (cid == 326) targetDest = 323; /* Shorty Great Ape -> Shorty */
                else if (cid == 592) targetDest = 195; /* Pumbukin Ozaru -> Pumbukin */
                else if (cid == 327) targetDest = 324; /* Scarface Great Ape -> Scarface */
                else if (cid == 594) targetDest = 197; /* Tottepo Ozaru -> Tottepo */
                else if (cid == 328) targetDest = 190; /* Toma Ozaru -> Toma */
                else if (cid == 318) targetDest = 29;  /* Vegeta Explorador Ozaru/SSJ4 -> Vegeta */
                else if (cid == 509) targetDest = 506; /* Kakarotto Ozaru Dorado -> Base */
            }
            else if (is_kaioken) {
                if (cid == 397) targetDest = (hpPct >= 35) ? 396 : 408; /* Kaioken x20 -> Kaioken x3 o Base */
                else if (cid == 396) targetDest = 408;                  /* Kaioken x3 -> Base */
                else if (cid == 231) targetDest = 0;                    /* Goku Inicio Kaioken -> Base */
                else if (cid == 455) targetDest = 451;                  /* Goku U18 KKx20 -> Base */
                else if (cid == 464 || cid == 807) targetDest = 463;    /* Uub (U.18) Maximo Kaioken / Kaioken Trascendido -> Base */
                else if (cid == 496) targetDest = 495;                  /* Tapion Modo Hildegarn -> Base */
                else if (cid == 557) targetDest = 489;                  /* Krilin U9 KKx20 -> Base */
                else if (cid == 558) targetDest = 490;                  /* Yamcha U9 KKx20 -> Base */
                else if (cid == 559) targetDest = 491;                  /* Ten U9 KKx20 -> Base */
                else if (cid == 560) targetDest = 3;                    /* Goku Fin KKx20 -> Base */
                else if (cid == 581) targetDest = 821;                  /* Krilin New Hope KKx10 -> Base */
                else if (cid == 582) targetDest = 822;                  /* Ten New Hope KKx10 -> Base */
                else if (cid == 583) targetDest = 823;                  /* Yamcha New Hope KKx10 -> Base */
                else if (cid == 584) targetDest = 824;                  /* Chaoz New Hope KKx10 -> Base */
            }
            else if (is_unique_control) {
                if (cid == 518) targetDest = (hpPct >= 40) ? 517 : 516; /* Broly U.20 LSSJ -> SSJ o Base */
                else if (cid == 505) targetDest = 504;                  /* Raditz Potencial Liberado -> Base */
                else if (cid == 456) targetDest = (hpPct >= 40) ? 454 : 451; /* Goku U.18 Control Total -> SSJ3 o Base */
                else if (cid == 805) targetDest = (hpPct >= 40) ? 172 : 110; /* round 209: Gogeta (U.18) Control Total -> SSJ3 o Base */
                else if (cid == 461) targetDest = (hpPct >= 40) ? 460 : 457; /* Vegeta U.18 Control Total -> SSJ3 o Base */
                else if (cid == 443) targetDest = (hpPct >= 40) ? 442 : 440; /* Gohan Super Definitivo -> SSJ2 o Base */
                else if (cid == 477) targetDest = (hpPct >= 40) ? 476 : 474; /* Gohan U.20 Definitivo -> SSJ2 o Base */
                else if (cid == 406) targetDest = 444;                  /* Piccolo (Super) Definitivo -> Base (405 is Gas) */
                else if (cid == 354) targetDest = 446;                  /* Trunks (2.5) SSJ2 -> Trunks DBS SSJ (351 is Cabba) */
                else if (cid == 532) targetDest = (hpPct >= 40) ? 531 : 529; /* Gohan FnF PU -> SSJ2 o Base */
                else if (cid == 550) targetDest = (hpPct >= 40) ? 556 : 445; /* Trunks DBS Rage -> SSJ2 FP o Base */
                else if (cid == 556) targetDest = (hpPct >= 40) ? 549 : 445; /* Trunks DBS SSJ2 FP -> SSJ2 o Base */
                else if (cid == 555) targetDest = 112; /* Skinny Majin Buu -> Majin Buu */
                else if (cid == 561) targetDest = (hpPct >= 40) ? 281 : 159; /* Future Gohan Definitivo -> SSJ3 o Base */
                else if (cid == 573) targetDest = (hpPct >= 40) ? 133 : 131; /* Broly LSSJ2 -> LSSJ o Base */
                else if (cid == 574) targetDest = (hpPct >= 40) ? 573 : 131; /* Broly LSSJ3 -> LSSJ2 o Base */
                else if (cid == 575) targetDest = (hpPct >= 40) ? 574 : 131; /* Broly LSSJ4 -> LSSJ3 o Base */
                else if (cid == 577) targetDest = 576; /* Hildegarn Forma Final -> Primera Forma */
                else if (cid == 597) targetDest = (hpPct >= 40) ? 596 : 91; /* Freezer 50% -> 4a Forma o 1a Forma */
                else if (cid == 609) targetDest = 407;                  /* Piccolo Orange Gigante -> Orange */
                else if (cid == 611) targetDest = 610;                  /* Gas DB -> Gas */
            }
            else if (is_ssj2 && (hpPct < 45 || guaranteed || bigHit >= 18)) {
                /* Standard SSJ2 collapses when battered (< 40% HP) */
                int toSsj1 = -1, toBase = -1;
                if (cid == 5) { toSsj1 = 4; toBase = 3; }
                else if (cid == 19) { toSsj1 = 18; toBase = 17; }
                else if (cid == 36) { toSsj1 = 35; toBase = 34; }
                else if (cid == 16) { toSsj1 = 15; toBase = 14; }
                else if (cid == 163) { toSsj1 = 160; toBase = 159; }
                else if (cid == 182) { toSsj1 = 181; toBase = 34; }
                else if (cid == 312) { toSsj1 = 40; toBase = 39; }
                else if (cid == 453) { toSsj1 = 452; toBase = 451; }
                else if (cid == 459) { toSsj1 = 458; toBase = 457; }
                else if (cid == 472) { toSsj1 = 471; toBase = 470; }
                else if (cid == 476) { toSsj1 = 475; toBase = 474; }
                else if (cid == 562) { toSsj1 = 483; toBase = 482; }
                else if (cid == 563) { toSsj1 = 485; toBase = 484; }
                else if (cid == 565) { toSsj1 = 47;  toBase = 46;  }
                else if (cid == 566) { toSsj1 = 45;  toBase = 44;  }
                else if (cid == 567) { toSsj1 = 49;  toBase = 48;  }
                else if (cid == 759) { toSsj1 = 487; toBase = 486; } /* round 157 */
                else if (cid == 480) { toSsj1 = 479; toBase = 478; }
                else if (cid == 494) { toSsj1 = 493; toBase = 492; }
                else if (cid == 501) { toSsj1 = 500; toBase = 499; }
                else if (cid == 508) { toSsj1 = 507; toBase = 506; }
                else if (cid == 531) { toSsj1 = 530; toBase = 529; }
                else if (cid == 549) { toSsj1 = 446; toBase = 445; }
                else if (cid == 551) { toSsj1 = 352; toBase = 351; }
                else if (cid == 552) { toSsj1 = 368; toBase = 367; }
                else if (cid == 553) { toSsj1 = 400; toBase = 369; } /* Kale SSJ2 -> Controlada (370 = Legendaria, stronger) */
                else if (cid == 554) { toSsj1 = 372; toBase = 371; }
                else if (cid == 615) { toSsj1 = 8;   toBase = 7;   } /* Goku GT SSJ2 */
                else if (cid == 622) { toSsj1 = 621; toBase = 620; } /* Vegeta Majin SSJ2 */
                else if (!Port_IsBeta25() && cid == 307) { toSsj1 = 306; toBase = 170; } /* Round 133: Vegeta (Daima) SSJ2 */
                else if (!Port_IsBeta25() && cid == 236) { toSsj1 = 240; toBase = 122; } /* Vegeta GT SSJ2 */
                if (toSsj1 >= 0) targetDest = (rand() % 100 < 75) ? toSsj1 : toBase;
            }
            else if (is_ssj1 && (hpPct < 35 || guaranteed || bigHit >= 18)) {
                /* Standard SSJ1 collapses to Base when battered (< 25% HP) */
                if (cid == 4) targetDest = 3;
                else if (cid == 18) targetDest = 17;
                else if (cid == 35) targetDest = 34;
                else if (cid == 2) targetDest = 1;
                else if (cid == 8) targetDest = 7;
                else if (cid == 15) targetDest = 14;
                else if (cid == 23) targetDest = 22;
                else if (cid == 26) targetDest = 25;
                else if (norm == 181) targetDest = 34;
                else if (norm == 187) targetDest = 186;
                else if (norm == 203) targetDest = 202;
                else if (norm == 216) targetDest = 214;
                else if (cid == 309) targetDest = 29;
                else if (cid == 316) targetDest = 12;  /* Vegeta (Inicio) SSJ -> Vegeta (Inicio) */
                else if (cid == 314) targetDest = 73;
                else if (cid == 419) targetDest = 418;
                else if (cid == 441) targetDest = 440;
                else if (cid == 446) targetDest = 445;
                else if (cid == 448) targetDest = 447;
                else if (cid == 450) targetDest = 449;
                else if (cid == 302) targetDest = 161;
                else if (cid == 306) targetDest = 170;
                else if (cid == 621) targetDest = 620;
                else if (cid == 452) targetDest = 451;
                else if (cid == 458) targetDest = 457;
                else if (cid == 466) targetDest = 465;
                else if (cid == 468) targetDest = 467;
                else if (cid == 471) targetDest = 470;
                else if (cid == 475) targetDest = 474;
                else if (cid == 479) targetDest = 478;
                else if (cid == 483) targetDest = 482;
                else if (cid == 485) targetDest = 484;
                else if (cid == 487) targetDest = 486;
                else if (cid == 493) targetDest = 492;
                else if (cid == 500) targetDest = 499;
                else if (cid == 507) targetDest = 506;
                else if (cid == 511) targetDest = 510;
                else if (cid == 517) targetDest = 516;
                else if (cid == 530) targetDest = 529;
                else if (cid == 372) targetDest = 371;
                else if (cid == 568) targetDest = 77;
                else if (cid == 569) targetDest = 80;
                else if (cid == 570) targetDest = 121;
                else if (cid == 572) targetDest = 571;
                else if (cid == 585) targetDest = 71;
                else if (cid == 587) targetDest = 586;
                else if (cid == 588) targetDest = 128;
                else if (cid == 589) targetDest = (hpPct >= 40) ? 33 : 31;
                else if (cid == 590) targetDest = 75;
                else if (cid == 591) targetDest = 190;
                else if (cid == 593) targetDest = 195;
                else if (cid == 595) targetDest = 197;
                /* Round 6 */
                else if (cid == 603) targetDest = 602;
                else if (cid == 604) targetDest = (hpPct >= 40) ? 603 : 602;
                else if (cid == 606) targetDest = 605;
                else if (cid == 608) targetDest = 607;
                else if (cid == 617) targetDest = 616;
                else if (cid == 619) targetDest = 618;
            }
            if (r135_card(cid)) targetDest = r135_down(cid, m->costume, hpPct); /* round 135 */
            /* Forms with no category branch above (extreme / Dai San Dankai only): explicit targets. */
            if (targetDest < 0) {
                if (cid == 613) targetDest = (hpPct >= 40) ? 564 : 17;          /* Gohan AF SSJ4 -> SSJ3 o Base */
                else if (cid == 614) targetDest = 306;                           /* Vegeta Daima SSJ4 -> SSJ */
                else if (cid == 589) targetDest = (hpPct >= 40) ? 33 : 31;      /* Vegeta Dai San Dankai -> Super Vegeta o Base */
            }

            if (guaranteed || /* Round 133: Vegeta (Daima) SSJ2 stayed at the end of the bar above 40% health */ targetDest >= 0 || is_extreme_tier || is_unique_control || is_dai_ni_dankai || is_dbs_branch_ui_ue || ((is_ssj_god || is_ssj2) && hpPct < 40) || (fam > 0 && tier >= 1 && hpPct < 30)) {
                extern int Port_Beta8FormSlotTargetForCostume(int, int, int, int);
                int s, foundSlot = -1;
                int mappedNeed = 1;
                int curFam = fam, curTier = tier;
                int isFreezerUpper = (cid == 95 || cid == 596 || cid == 597 || cid == 439 || cid == 350 || cid == 404);
                /* Multi-tier stepped collapse for all fighters with 3+ forms (Beta 8 & Beta 2.5):
                   HP >= 55% -> 1 form down (tier - 1);
                   HP 20..54% -> 2+ forms down to an intermediate form (0 < dt < tier - 1) without hitting base;
                   HP < 20%  -> straight to base (dt == 0). */
                if (!isFreezerUpper && hpPct < 55 && curFam > 0 && curTier >= 2) {
                    int midSlot = -1, midTier = -1, baseSlot = -1, baseDest = -1;
                    for (s = 0; s < 4; s++) {
                        int dest = BtlParam_GetSlotId(chr, s);
                        if (mappedNeed) dest = Port_Beta8FormSlotTargetForCostume(cid, m->costume, s, dest);
                        if (dest >= 0 && dest != 255 && dest != cid) {
                            int df, dt;
                            ct_tier(dest, &df, &dt);
                            if (df == curFam && dt == 0) { baseSlot = s; baseDest = dest; }
                            else if (df == curFam && dt > 0 && dt < curTier - 1) {
                                if (midSlot < 0 || dt < midTier) { midSlot = s; midTier = dt; targetDest = dest; }
                            }
                        }
                    }
                    if (hpPct >= 20 && midSlot >= 0) foundSlot = midSlot;
                    else if (hpPct < 20 && baseSlot >= 0) { foundSlot = baseSlot; targetDest = baseDest; }
                }
                if (!Port_IsBeta25() && cid >= 330 && cid <= 417 && targetDest >= 165 && targetDest <= 252) {
                    targetDest = targetDest - 165 + 330;
                }
                if (foundSlot < 0 && targetDest >= 0) {
                    for (s = 0; s < 4; s++) {
                        int dest = BtlParam_GetSlotId(chr, s);
                        if (mappedNeed) dest = Port_Beta8FormSlotTargetForCostume(cid, m->costume, s, dest);
                        if (dest == targetDest) {
                            foundSlot = s;
                            break;
                        }
                    }
                }
                /* Fallback 1: if no direct slot to targetDest, choose 1 form down (HP >= 55%), mid form (HP 20..54%), or base (HP < 20%) */
                if (foundSlot < 0) {
                    int bestTier = -1;
                    int preferBase = (hpPct < 20);
                    int preferMid = (hpPct >= 20 && hpPct < 55);
                    for (s = 0; s < 4; s++) {
                        int dest = BtlParam_GetSlotId(chr, s);
                        if (mappedNeed) dest = Port_Beta8FormSlotTargetForCostume(cid, m->costume, s, dest);
                        if (dest >= 0 && dest != 255 && dest != cid) {
                            if (isFreezerUpper && ((dest >= 91 && dest <= 93) || (dest >= 435 && dest <= 437))) continue;
                            int df, dt;
                            ct_tier(dest, &df, &dt);
                            if (df == curFam && dt >= 0 && dt < curTier) {
                                if (preferBase) {
                                    if (bestTier < 0 || dt < bestTier) { bestTier = dt; foundSlot = s; targetDest = dest; }
                                } else if (preferMid && dt > 0 && dt < curTier - 1) {
                                    if (bestTier < 0 || dt < bestTier) { bestTier = dt; foundSlot = s; targetDest = dest; }
                                } else if (dt > bestTier) {
                                    bestTier = dt; foundSlot = s; targetDest = dest;
                                }
                            }
                        }
                    }
                    /* Round 48: HP 20..54% on a form with no intermediate two tiers below (SSJ1/SSJ2, or a ladder whose
                       middle is missing) used to find nothing and stay in form at zero stamina until HP fell under
                       20%. Fall back to the nearest lower tier of the same family, like the HP >= 55% roll. */
                    if (foundSlot < 0 && preferMid) {
                        for (s = 0; s < 4; s++) {
                            int dest = BtlParam_GetSlotId(chr, s);
                            if (mappedNeed) dest = Port_Beta8FormSlotTargetForCostume(cid, m->costume, s, dest);
                            if (dest >= 0 && dest != 255 && dest != cid) {
                                if (isFreezerUpper && ((dest >= 91 && dest <= 93) || (dest >= 435 && dest <= 437))) continue;
                                int df, dt;
                                ct_tier(dest, &df, &dt);
                                if (df == curFam && dt >= 0 && dt < curTier && dt > bestTier) { bestTier = dt; foundSlot = s; targetDest = dest; }
                            }
                        }
                    }
                }
                /* Fallback 2: default de-transform slot if available */
                if (foundSlot < 0) {
                    int def = BtlParam_GetUnkAC(chr);
                    if (def >= 0 && def < 4) {
                        int dest = BtlParam_GetSlotId(chr, def);
                        if (mappedNeed) dest = Port_Beta8FormSlotTargetForCostume(cid, m->costume, def, dest);
                        int df2 = 0, dt2 = -1;
                        if (dest >= 0 && dest != 255) ct_tier(dest, &df2, &dt2);
                        /* Never "collapse" upward or into another character: with a tier family the default slot
                           must be a lower tier of the same family; without one, only an untiered/base form. */
                        if (dest >= 0 && dest != 255 && dest != cid &&
                            (curFam > 0 ? (df2 == curFam && dt2 >= 0 && dt2 < curTier) : (dt2 <= 0)) &&
                            !(isFreezerUpper && ((dest >= 91 && dest <= 93) || (dest >= 435 && dest <= 437)))) {
                            foundSlot = def;
                            targetDest = dest;
                        }
                    }
                }

                /* Round 202: the fall chosen above stands, unless it would undo a body that evolved (Cell to Imperfect): then the
                   nearest form below within that body, or none. */
                if (foundSlot >= 0 && wear_undoes(cid, m->costume, Port_Beta8FormSlotTargetForCostume(cid, m->costume, foundSlot, BtlParam_GetSlotId(chr, foundSlot)))) {
                    int best = -1;
                    foundSlot = -1;
                    for (s = 0; s < 4; s++) {
                        int dest = Port_Beta8FormSlotTargetForCostume(cid, m->costume, s, BtlParam_GetSlotId(chr, s)), df, dt;
                        if (dest < 0 || dest == 255 || dest == cid || wear_undoes(cid, m->costume, dest)) continue;
                        ct_tier(dest, &df, &dt);
                        if (df == curFam && dt >= 0 && dt < curTier && dt > best) { best = dt; foundSlot = s; targetDest = dest; }
                    }
                }

                { extern int Port_LycheeGhostFixedForm(int) __attribute__((weak)); if (foundSlot >= 0 && Port_LycheeGhostFixedForm && Port_LycheeGhostFixedForm(i)) foundSlot = -1; } /* round 27ar */
                if (foundSlot >= 0) {
                    sExhaustionCollapsedInThisKnockdown[i] = 1;
                    sExhaustionPendingSlot[i] = foundSlot + 1;
                    sExhaustionPendingChara[i] = cid;
                    sExhaustionPendingRefusals[i] = 0;
                    fprintf(stderr, "bt3: form exhaustion: actor%d (chara %d) queued collapse to slot %d (chara %d) [HP: %d%%]\n",
                            i, cid, foundSlot, targetDest, hpPct);
                } else {
                    sExhaustionRollCooldown[i] = 180;
                    if (guaranteed) sWearNoWay[i] = cid + 1; /* Round 133 */
                }
            } else {
                sExhaustionRollCooldown[i] = 180;
            }
        }
    }
}

#include "mod_r120_saitama_shaggy.inc"
#include "mod_r148_mechs.inc"
#include "mod_r124_wheel.inc"
#include "mod_r149_mechs.inc"
#include "mod_r176_cape.inc" /* round 176 */
/* Round 128: what the mechanic of a fighter is worth when drawing even fights (ai_r128.h). */
int Port_R128MechTier(int c, int costume) {
    if (Port_IsBeta25()) return 0;
    if (gomah_eye_fixed(c, costume) || r120_is_saitama(c) || r120_is_shaggy(c) || kak_wheel(c)) return 3;
    if (kak_cape(c)) return 1; /* round 176 */
    if (gomah_eye_holder(c) || r6_is_bergamo(c) || ue_is_chara(c) || moro_is_chara(c) || hilde_is_chara(c)) return 2;
    return black_is_chara(c) || broly_tier(c) > 0 || c == 606 ? 1 : 0;
}

#endif /* PORT */
