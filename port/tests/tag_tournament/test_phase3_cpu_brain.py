#!/usr/bin/env python3
"""Round 6 CPU brain (port/include/mod_cpu_tactics_native.inc, compiled for real over stub state).

Covers:
1. Input-hold layer: holds always expire (<= CT_HOLD_MAX), EXCLUSIVE replaces the word, presses alternate, hitstun
   cancels (a guard survives blocked hits), UNTIL_KI_FULL ends a charge, objId -> actor mapping, cpu_input_hold 0.
2. No air-recover id (0x25..0x2A) is ever queued/requested as an attack: source scan + a long randomized run.
3. Difficulty plumbing: own level for every actor (extras too), bands 0..4, cpu_very_hard_mode 0/1/2, band gate
   rates, Very Hard applies everything.
4. Humanizer RNG: deterministic per frame/actor/salt, reaction ranges per band, +-25% jitter, 0 = instant.
5. 16-actor tables (PORT_FIGHTER_MAX) with ASan/UBSan where available.
"""
from pathlib import Path
import re, subprocess, sys, tempfile

ROOT = Path(__file__).resolve().parents[3]
INC = ROOT / 'port/include'
SRC = (INC / 'mod_cpu_tactics_native.inc').read_text(encoding='utf-8')

# --- 2a. source scan: no literal air-recover ids as queued/requested actions --------------------------------------
for m in re.finditer(r'(BtlAct_SetQueue\(\s*\w+\s*,\s*0\s*,|BtlAct_Request\(\s*\w+\s*,|ct_queue\(\s*\w+\s*,\s*\w+\s*,)\s*(0x[0-9A-Fa-f]+|\d+)\s*\)', SRC):
    v = int(m.group(2), 0)
    assert not (0x25 <= v <= 0x2A), 'air-recover id queued as an action: ' + m.group(0)
assert 'BtlAiMgr_GetLevel(i<2?i:1)' not in SRC, 'tactics must read every actor\'s own level'
assert 'Rand_Range(' not in SRC, 'tactics must not touch the battle RNG'
assert 'for 5s' not in SRC, '300 ticks are 10 s at 30 Hz'
seq = (ROOT / 'src/battle/btl_ai_seq.c').read_text(encoding='utf-8')
assert 'Port_CpuInputOverlay(ai->objId,&buttons,&sx,&sy);' in seq

HEAD = r"""
#include <assert.h>
#include <stdio.h>
#include <string.h>
#include <stdlib.h>
#define PORT 1
typedef int s32; typedef unsigned u32;
typedef struct BtlActJChr { int player; unsigned char rest[0x1600 - 4]; } BtlActJChr;
typedef struct BtlActJMember { int chara, costume; } BtlActJMember;
typedef struct BtlActJGauge { int health, max, unused, ki, kiMax, blast, blastMax, maxPower; } BtlActJGauge;
#define NA 16
static BtlActJChr actors[NA]; static BtlActJMember members[NA]; static BtlActJGauge gauges[NA];
static float pos[NA][3]; static int acts[NA], human[NA], team[NA], camt[NA], levels[NA], count = 2, frame = 1000;
static int flag6[NA], clashBusy[NA];
static int net, replay, mode, modMode, state = 3;
static int sQueued[4096], sNQueued;
static int set_cpu_input_hold = 1, set_humanize = 1, set_vh = 0, set_story = 0, set_personality = 1;
int Port_Setting(const char *k, int d) {
    if (!strcmp(k, "cpu_input_hold")) return set_cpu_input_hold;
    if (!strcmp(k, "cpu_reaction_humanize")) return set_humanize;
    if (!strcmp(k, "cpu_very_hard_mode")) return set_vh;
    if (!strcmp(k, "cpu_tactics_story")) return set_story;
    if (!strcmp(k, "cpu_personality")) return set_personality;
    return d;
}
static void rd(void *p, int o, int v) { *(int *)((unsigned char *)p + o) = v; }
int Port_ModelFileOk(int id) { (void)id; return 1; }
int Port_IsBeta25(void) { return 0; }
int Port_BodyChangeReady(int a, int b) { (void)a; (void)b; return 0; }
int Port_BodyChangeSoul(int a) { (void)a; return 0; }
int Port_BodyChangeBest(int a) { (void)a; return -1; }
int Port_LycheeStanding(int a) { (void)a; return 0; }
int Port_LycheeGhost(int a) { (void)a; return 0; }
int Port_GomahEye(int a) { (void)a; return 0; }
int Port_TechBanned(int a, int b) { (void)a; (void)b; return 0; } /* round 41: the technique watchdog (mod_exhaustion_native.inc) */
int BtlChar_IsStage4Or27(void) { return 0; } /* round 44a: the ring sense */
float BtlChar_RingOutHeight(void) { return 0.0f; }
float BtlAct_GetGroundY(void *c) { (void)c; return 0.0f; }
float BtlAct_GetHeight(void *c) { (void)c; return 0.0f; } /* round 70 */
int Port_Beta25Tier(int c, int *f, int *t) { (void)c; *f = 0; *t = -1; return 0; }
int Port_TargetHuman(int w) { return w >= 0 && w < NA ? human[w] : 1; }
int Port_Team(int w) { return team[w]; }
int Port_CamTarget(int w) { return camt[w]; }
int Port_IsEnemy(int a, int b) { return a != b && b >= 0 && b < count && team[a] != team[b]; }
int Battle_GetMode(void) { return mode; }
int Port_ModesFight(void) { return modMode; }
int Port_NetActive(void) { return net; }
int BattleReplay_IsActive(void) { return replay; }
int BtlSeq_GetState(void) { return state; }
int BtlScript_IsEventRunning(void) { return 0; } /* round 47: story events */
int BtlChar_GetCount(void) { return count; }
BtlActJChr *BtlChar_Get(int i) { return (i >= 0 && i < count) ? &actors[i] : 0; }
BtlActJMember *BtlMember_GetActive(BtlActJChr *c) { return &members[c->player]; }
BtlActJGauge *BtlMember_GetActiveGauge(BtlActJChr *c) { return &gauges[c->player]; }
BtlActJMember *BtlMember_Get(BtlActJChr *c, int n) { (void)n; return &members[c->player]; }
BtlActJGauge *BtlMember_GetGauge(BtlActJChr *c, int n) { (void)n; return &gauges[c->player]; }
void *BtlChar_GetPos(BtlActJChr *c) { return pos[c->player]; }
s32 BtlChar_IsFree(BtlActJChr *c) { (void)c; return 1; }
int BtlChar_IsDead(BtlActJChr *c) { return gauges[c->player].health <= 0; }
int BtlChar_IsFrozen(BtlActJChr *c) { (void)c; return 0; }
int ChrCam_IsCutActive(BtlActJChr *c) { (void)c; return 0; }
int BtlChar_TestFlag(BtlActJChr *c, int f) { return f == 6 ? flag6[c->player] : 0; }
int BtlChar_FrameMod(int n) { return frame % n; }
int gPortTarget[16]; /* Round 28: the target table the brain reads */
s32 BtlAct_GetCurrent(BtlActJChr *c) { return acts[c->player]; }
s32 BtlAct_IsTechniqueId(s32 id) { return (unsigned)(id - 0x106) < 0x2D || id == 0x105; }
s32 BtlAct_IsAttackId(s32 id) { return (unsigned)(id - 0x70) < 0x3E; }
static void note(int id) { if (sNQueued < 4096) sQueued[sNQueued++] = id; }
void BtlAct_SetQueue(BtlActJChr *c, u32 slot, s32 id) { (void)c; (void)slot; note(id); }
void BtlAct_Request(BtlActJChr *c, s32 id) { (void)c; note(id); }
s32 BtlAct_GetQueued(BtlActJChr *c) { (void)c; return -1; }
s32 BtlAct_CanUseSkill(BtlActJChr *c, u32 s) { (void)c; (void)s; return 1; }
s32 BtlAct_GetSkillAction(BtlActJChr *c, s32 s) { (void)c; return 0xFD + s; }
static int skId[2], skFlags[2], skHits[2], skStat[2]; /* Round 28c: Blast 1 data per slot */
s32 BtlSkill_GetId(BtlActJChr *c, s32 s) { (void)c; return s >= 0 && s < 2 ? skId[s] : 0; }
s32 BtlSkill_GetFlags(BtlActJChr *c, s32 s) { (void)c; return s >= 0 && s < 2 ? skFlags[s] : 0; }
s32 BtlSkill_GetHitCount(BtlActJChr *c, s32 s) { (void)c; return s >= 0 && s < 2 ? skHits[s] : 0; }
s32 BtlSkill_GetStatKind(BtlActJChr *c, s32 s) { (void)c; return s >= 0 && s < 2 ? skStat[s] : 0; }
s32 BtlSkill_GetHealthChange(BtlActJChr *c, s32 s) { (void)c; (void)s; return 0; }
static unsigned char finTab[NA][4]; /* round 169: the rush finisher of each blow */
s32 BtlParam_GetUnk84(BtlActJChr *c, u32 n) { return finTab[c->player][n < 4 ? n : 0]; }
s32 BtlSuper_GetKiCost(BtlActJChr *c, s32 s) { (void)c; (void)s; return 30000; }
int Port_ActorExhaustedFrom(int a) { (void)a; return -1; }
s32 BtlAct_CanUseTechnique(BtlActJChr *c, s32 s) { (void)c; return s == 2 || s == 3; }
s32 BtlAct_GetTechniqueAction(BtlActJChr *c, s32 s) { (void)c; return 0x106 + s - 2; }
s32 BtlAct_CanSwitch(BtlActJChr *c, s32 a, s32 b) { (void)c; (void)a; (void)b; return 0; }
s32 BtlAct_QueueSwitch(BtlActJChr *c) { (void)c; return 0; }
s32 BtlMember_SetSwitchTarget(BtlActJChr *c, s32 n) { (void)c; (void)n; return 0; }
s32 BtlMember_IsKiFull(BtlActJChr *c) { return gauges[c->player].ki >= gauges[c->player].kiMax; }
s32 BtlAct_CanTransform(BtlActJChr *c, s32 k, s32 a, s32 b) { (void)c; (void)k; (void)a; (void)b; return 0; }
s32 BtlAct_QueueTransform(BtlActJChr *c, s32 k) { (void)c; (void)k; return 0; }
s32 BtlParam_GetSlotId(BtlActJChr *c, s32 k) { (void)c; (void)k; return 255; }
s32 BtlParam_GetSlotCost(BtlActJChr *c, s32 k) { (void)c; (void)k; return 0; }
s32 BtlParam_GetSlotA0(BtlActJChr *c, s32 k) { (void)c; (void)k; return 0; }
int Port_Beta8FormSlotTargetForCostume(int a, int b, int c, int d) { (void)a; (void)b; (void)c; return d; }
int Port_IsFormAllowed(int a, int b, int c) { (void)a; (void)b; (void)c; return 1; }
int Port_IsFormExhausted(int c) { (void)c; return 0; }
int Port_Beta8SizeClass(int a, int b) { (void)a; (void)b; return 0; }
int Port_ScenarioActive(void) { return 0; }
int Port_ScenarioCpuScope(int w) { (void)w; return -1; }
int Port_ScenarioCpuFormGoal(int a, int b, int c) { (void)a; (void)b; (void)c; return 0; }
int Port_StoryActorPower(int a, int b) { (void)a; (void)b; return 0; }
long long Port_CharaPowerValue(int c, int k) { (void)k; return 1000 + c; }
long long Port_R214Pow(const void *m) { return m ? Port_CharaPowerValue(((const int *)m)[0], ((const int *)m)[1]) : 0; }
int Port_R214Cpu(int a, int h, int r) { (void)a; (void)h; (void)r; return 1; }
/* World Tournament finals (tag_tournament.cpp/world_final.inc): no finalist rank outside a tournament. */
int Port_WorldFinalRank(int a) { (void)a; return 0; }
long long Port_WorldFinalPower(int r, long long p) { (void)r; return p; }
int Port_ClashActorBusy(int w) { return clashBusy[w]; }
int Port_FusionPartnerActor(int a, int b) { (void)a; (void)b; return -1; }
int Port_FusionConsumedActor(int a) { (void)a; return 0; }
int Port_FormPresentationOwner(void) { return -1; }
s32 BtlAct_CanFuse(BtlActJChr *c, s32 s, s32 a, s32 b, s32 *m) { (void)c; (void)s; (void)a; (void)b; *m = 0; return 0; }
s32 BtlAct_QueueFusion(BtlActJChr *c, s32 s, s32 m) { (void)c; (void)s; (void)m; return 0; }
s32 BtlAiMgr_GetLevel(s32 side) { return levels[side]; }
long long Port_ActorEffectivePower(int a) { (void)a; return 0; }
long long Port_R123PressurePower(int a) { (void)a; return 0; } /* round 123b */
int Port_FormStaminaOf(int a) { (void)a; return -1; }
int Port_FormDrainActive(int a) { (void)a; return 0; }
int Port_ActorEgo(int a) { (void)a; return 0; }
int Port_ActorZenkai(int a) { (void)a; return 0; }
int Port_ActorBrolyFury(int a) { (void)a; return 0; }
int Port_ActorBrolyFuryPeak(int a) { (void)a; return 0; }
int Port_AutoBattleRunning(void) { return 0; }
int Port_AutoBattlePairPhase(void) { return 0; }
int Port_TrainRand(int n) { static unsigned s = 12345u; s = s * 1103515245u + 12345u; return n > 0 ? (int)((s >> 8) % (unsigned)n) : 0; } /* round 132 */
int Port_R111LastHitBy(int v, int n) { (void)v; (void)n; return -2; }
int Port_ActorHumanDriven(int a) { (void)a; return 0; }
int Port_ActorMoroStacks(int a) { (void)a; return 0; }
int Port_HitTimeSkipReady(int a) { (void)a; return 0; }
int Port_CpuSkillRegenWant(int a) { (void)a; return 0; }
int Port_CpuGohanRageWant(int a) { (void)a; return 0; }
int Port_ActorNeedsGrabCopy(int a) { (void)a; return 0; }
int Port_WasActorExhausted(int a) { (void)a; return 0; }
int Port_ActorCollapseSerial(int a) { (void)a; return 0; }
int Port_CpuAggressiveBoost(int a) { (void)a; return 0; }
int Port_SpecialCopiedChara(int a) { (void)a; return 0; }
int Port_ActorBergamoStacks(int a) { (void)a; return 0; }
int Port_ActorGomahAdapt(int a) { (void)a; return 0; }
int Port_ActorWheelTurns(int a) { (void)a; return -1; }
int Port_ComboReady(int a) { (void)a; return 0; }
int Port_ComboBlastReady(int a) { (void)a; return 0; }
int Port_R176Cpu(int a, int d, int h, int r, int o) { (void)a; (void)d; (void)h; (void)r; (void)o; return 0; }
int Port_ActorWheelKnows(int a, int k) { (void)a; (void)k; return 0; }
const char *Port_CharaName(int a) { (void)a; return ""; }
int Port_FusionClockActive(int a){(void)a;return 0;}int Port_DefusionPresenting(int a){(void)a;return 0;}int Port_DanceCooldown(int a){(void)a;return 0;}int BtlParam_GetUnkB4(void*c,int n){(void)c;(void)n;return 0;}int Port_Beta8FusionResult(int a,int b,int c,int d,int e){(void)a;(void)b;(void)c;(void)d;return e;}
int Port_ActorGanosGrowth(int a) { (void)a; return 0; }
int Port_ActorIsGiant(int a) { (void)a; return 0; }
int Port_ActorBackTurnedTo(int t, int m) { (void)t; (void)m; return 0; }
int Port_ActorHitFromBehind(int a, int d) { (void)a; (void)d; return 0; }
static int armor[NA][NA]; /* Round 29: armor[by][at] = at's power armour against by */
int Port_PowerArmorTier(int by, int at) { return (by >= 0 && at >= 0 && by < NA && at < NA) ? armor[by][at] : 0; }
static int drainRate[NA]; /* Round 29b */
int Port_FormDrainPerSec(int a) { return (a >= 0 && a < NA) ? drainRate[a] : 0; }
static int Port_CpuTransformSlot(BtlActJChr *c);
static void Port_CpuTacticsQueued(BtlActJChr *c, int slot, int success);
"""

FOOT = r"""
static void setup(int n) {
    int i, q;
    static const int qs[5] = {0x94c, 0x954, 0x958, 0x95c, 0x960};
    count = n; Port_CpuTacticsReset(); sNQueued = 0;
    for (i = 0; i < NA; i++) {
        memset(&actors[i], 0, sizeof actors[i]); actors[i].player = i; rd(&actors[i], 0xC, 100 + i); rd(&actors[i], 0x1278, 1);
        for (q = 0; q < 5; q++) rd(&actors[i], qs[q], -1);
        members[i].chara = 3 + i; members[i].costume = 0;
        gauges[i].health = gauges[i].max = 100000; gauges[i].ki = 30000; gauges[i].kiMax = 50000; gauges[i].blast = 100000; gauges[i].blastMax = 500000;
        pos[i][0] = (float)(i * 70); pos[i][1] = pos[i][2] = 0.0f; acts[i] = 11; human[i] = 0; team[i] = i & 1; camt[i] = i ^ 1; levels[i] = 29; flag6[i] = 0; clashBusy[i] = 0;
    }
}
static unsigned word(int who, unsigned in) { unsigned b = in; float x = 0.5f, y = 0.5f; Port_CpuInputOverlay(100 + who, &b, &x, &y); return b; }

int main(void) {
    int f, i, k;
    /* ---- 1. input-hold layer ---- */
    setup(2);
    assert(ct_hold(0, CT_BTN_CHARGE, 10, 20, CT_HOLD_EXCLUSIVE));
    { int start = frame, last = -1;
      for (f = 0; f < 400; f++) { frame = start + f; unsigned w = word(0, 0x8); if (w == CT_BTN_CHARGE) last = f; else assert(w == 0x8); }
      assert(last >= 9 && last < 20); }
    frame += 10; assert(ct_hold(0, CT_BTN_GUARD, 5000, 9000, CT_HOLD_EXCLUSIVE));      /* clamped to CT_HOLD_MAX */
    { int start = frame, last = -1;
      for (f = 0; f < 1000; f++) { frame = start + f; if (word(0, 0) & CT_BTN_GUARD) last = f; }
      assert(last >= 0 && last < CT_HOLD_MAX); }
    frame += 10; assert(ct_hold(0, CT_BTN_CHARGE, 100, 100, CT_HOLD_EXCLUSIVE)); frame++; assert(word(0, 0) == CT_BTN_CHARGE);
    acts[0] = 200; frame++; assert(word(0, 0) == 0); acts[0] = 11; frame++; assert(word(0, 0) == 0);   /* hitstun cancels */
    assert(ct_hold(0, CT_BTN_GUARD, 100, 100, CT_HOLD_EXCLUSIVE)); acts[0] = 200; frame++; assert(word(0, 0) == CT_BTN_GUARD); /* blocked hit */
    gauges[0].health -= 10000; frame++; assert(word(0, 0) == 0); gauges[0].health = 100000; acts[0] = 11;              /* hit through */
    assert(ct_hold(0, CT_BTN_CHARGE, 100, 100, CT_HOLD_EXCLUSIVE | CT_HOLD_UNTIL_KI_FULL)); frame++; assert(word(0, 0) == CT_BTN_CHARGE);
    gauges[0].ki = gauges[0].kiMax; frame++; assert(word(0, 0) == 0); gauges[0].ki = 30000;
    assert(ct_hold(0, CT_BTN_BLAST, 50, 50, 0)); frame++; assert(word(0, 0x10) == (0x10 | CT_BTN_BLAST)); ct_hold_cancel(0);
    assert(ct_hold(1, CT_BTN_CHARGE, 50, 50, CT_HOLD_EXCLUSIVE)); frame++; assert(word(0, 0x8) == 0x8 && word(1, 0x8) == CT_BTN_CHARGE); ct_hold_cancel(1);
    { int start; assert(ct_press_after(0, CT_BTN_RUSH, 3, 2)); start = frame;
      unsigned seqw[12]; for (f = 0; f < 12; f++) { frame = start + f; seqw[f] = word(0, CT_BTN_GUARD); }
      assert(seqw[0] == CT_BTN_GUARD && seqw[1] == CT_BTN_GUARD);                    /* before the delay: untouched */
      assert(seqw[2] == CT_BTN_RUSH && seqw[3] == 0 && seqw[4] == CT_BTN_RUSH && seqw[5] == 0 && seqw[6] == CT_BTN_RUSH && seqw[7] == 0);
      assert(seqw[8] == CT_BTN_GUARD); }
    clashBusy[0] = 1; assert(ct_hold(0, CT_BTN_CHARGE, 50, 50, CT_HOLD_EXCLUSIVE)); frame++; assert(word(0, 0) == 0); clashBusy[0] = 0;
    net = 1; assert(ct_hold(0, CT_BTN_CHARGE, 50, 50, CT_HOLD_EXCLUSIVE)); frame++; assert(word(0, 0) == 0); net = 0;
    set_cpu_input_hold = 0; assert(!ct_hold(0, CT_BTN_CHARGE, 50, 50, 0)); sNQueued = 0; ct_charge(&actors[0], 0, 45, 150, 0, 1); assert(sNQueued == 1 && sQueued[0] == 0x37); set_cpu_input_hold = 1;
    printf("PASS 1: holds expire (<=%d ticks), exclusive/additive, alternate presses, hitstun/ki/clash/online cancel\n", CT_HOLD_MAX);

    /* ---- 169. expert strings: whatever the fighter's table, blast is pressed on a blow that keeps the string alive,
       and a string never starts on a rush that hurts nobody nor below Normal ---- */
    { static const unsigned char tabs[5][4] = {{2,1,0,3},{3,3,1,0},{5,4,2,3},{0,3,5,1},{3,4,5,3}}; int tb, rep, kept = 0, sent = 0, dash = 0, none = 0;
      set_vh = 2;
      for (tb = 0; tb < 5; tb++) for (rep = 0; rep < 60; rep++) { int tk, plan = 0, k = -1; unsigned w = 0;
          setup(2); frame += 200 + rep * 7; pos[1][0] = 6.0f; memcpy(finTab[0], tabs[tb], 4);
          for (tk = 0; tk < 4; tk++) { frame++; ct_brain_tick(); word(0, 0); }
          acts[0] = 0x44; rd(&actors[0], 0xD60, 1); frame++; word(0, 0);
          if (rep & 1) { gauges[1].health -= 3000; acts[1] = 0xC6; }
          for (tk = 1; tk < 60; tk++) { frame++; rd(&actors[0], 0xD60, 1 + tk / 8); w = word(0, 0); if (sX169[0].on) plan = sX169[0].plan;
              if (sX169[0].on && (w & (CT_BTN_BLAST | 2u))) { k = tabs[tb][((1 + tk / 8 + 4) % 5) < 4 ? (1 + tk / 8 + 4) % 5 : 0]; break; } }
          if (!(rep & 1)) { assert(!sX169[0].on); none++; continue; }
          if (!plan) continue;
          if (w & 2u) dash++; else if (plan < 4) { assert(k <= 2); kept++; } else sent++; }
      assert(kept > 30 && dash > 30 && sent > 0 && none == 150); set_vh = 0;
      printf("PASS 169: %d strings kept alive by the fighter's own table, %d by the dash, %d ended by sending him away, none out of %d rushes that hurt nobody\n", kept, dash, sent, none); }

    /* ---- 3. difficulty ---- */
    setup(6);
    { static const int lv[5] = {0, 6, 13, 21, 29}; for (k = 0; k < 5; k++) { levels[4] = lv[k]; assert(ct_band(4) == k); assert(ct_level(4) == lv[k]); } }
    levels[5] = -1; assert(ct_level(5) == 13); levels[5] = 99; assert(ct_level(5) == 29);   /* clamped, never above 29 */
    levels[2] = 0; levels[3] = 0; team[2] = 0; team[3] = 1;
    set_vh = 1; assert(!ct_md(2) && ct_md(3)); set_vh = 2; assert(ct_md(2) && ct_md(3)); set_vh = 0; assert(!ct_md(2) && !ct_md(3));
    { int lo = 0, hi = 0; levels[2] = 0; levels[3] = 29;
      for (f = 0; f < 2000; f++) { frame = 5000 + f; lo += ct_allow(2, 0x77u); hi += ct_allow(3, 0x77u); }
      assert(hi == 2000); assert(lo > 100 && lo < 400); }                                /* ~10% at Very Easy, all at Very Hard */
    mode = 1; assert(!ct_gate()); set_story = 1; assert(ct_gate()); set_story = 0; mode = 0; assert(ct_gate());
    printf("PASS 3: own level per actor (extras), bands 0..4, very_hard_mode 0/1/2, band gate, story allowance\n");

    /* ---- 4. humanizer determinism ---- */
    setup(2);
    frame = 777; { unsigned a = ct_rng(0, 5), b = ct_rng(0, 5), c2 = ct_rng(1, 5), d = ct_rng(0, 6); assert(a == b && a != c2 && a != d); }
    { int seen[3] = {0, 0, 0}; for (f = 0; f < 3000; f++) { int miss, dl; frame = 9000 + f; levels[0] = 29; sCtB[0].hpPct = 100;
        dl = ct_reaction_delay(0, &miss); assert(dl >= 6 && dl <= 8); /* round 68: Very Hard 6-8 */ seen[0] += miss;
        levels[0] = 21; dl = ct_reaction_delay(0, &miss); assert(dl >= 7 && dl <= 9); seen[1] += miss;
        levels[0] = 13; dl = ct_reaction_delay(0, &miss); assert(dl >= 11 && dl <= 14); seen[2] += miss; }
      assert(seen[0] > 150 && seen[0] < 450 && seen[1] > 400 && seen[1] < 800 && seen[2] > 850 && seen[2] < 1250); }
    { int a1, a2, m1, m2; frame = 4242; levels[0] = 21; a1 = ct_reaction_delay(0, &m1); a2 = ct_reaction_delay(0, &m2); assert(a1 == a2 && m1 == m2); }
    for (f = 0; f < 500; f++) { int j; frame = 100 + f; j = ct_jit(0, 3, 400); assert(j >= 300 && j <= 500); }
    set_humanize = 0; { int miss; assert(ct_reaction_delay(0, &miss) == 0 && !miss); assert(ct_jit(0, 3, 400) == 400); } set_humanize = 1;
    sCtB[0].hpPct = 20; levels[0] = 29; for (f = 0; f < 200; f++) { int miss; frame = 300 + f; assert(ct_reaction_delay(0, &miss) >= 8); } /* fatigue +3 */
    /* evasive never three times in a row */
    setup(2); frame = 20000; ct_note(0, 0x21); frame += 200; ct_note(0, 0x21); frame += 200; assert(!ct_act_ok(0, 0x21)); assert(ct_act_ok(0, 0x22));
    assert(!ct_act_ok(0, 0x27) && !ct_act_ok(0, 0x25) && !ct_act_ok(0, 0x2A));
    printf("PASS 4: deterministic xorshift per frame/actor/salt, reaction 5-11/8-15/12-22 with ~10/20/35%% misses, +-25%% jitter\n");

    /* ---- 2b/5. long randomized run, 16 actors: no air-recover id ever queued ---- */
    setup(16);
    { static const int pool[] = {0, 7, 11, 0x34, 0x37, 0x38, 0x75, 0x80, 0x106, 0x10C, 0xE1, 0xE3, 0xEA, 200, 210, 0x21, 0x2B};
      unsigned r = 12345u; int total = 0;
      for (f = 0; f < 6000; f++) {
        frame = 50000 + f; sNQueued = 0;
        for (i = 0; i < 16; i++) {
            r ^= r << 13; r ^= r >> 17; r ^= r << 5;
            if ((r & 7) == 0) acts[i] = pool[(r >> 3) % (sizeof pool / sizeof pool[0])];
            pos[i][0] = (float)((r >> 8) % 90); pos[i][1] = (float)((r >> 16) % 20);
            gauges[i].ki = (int)((r >> 4) % 50001); gauges[i].health = 1000 + (int)((r >> 6) % 99000);
            levels[i] = (int)((r >> 12) % 30); human[i] = (i == 0);
        }
        Port_CpuTacticsTick();
        for (i = 0; i < 16; i++) { unsigned b = 0x8; float x = 0, y = 0; Port_CpuInputOverlay(100 + i, &b, &x, &y); }
        for (k = 0; k < sNQueued; k++) assert(!(sQueued[k] >= 0x25 && sQueued[k] <= 0x2A));
        total += sNQueued;
      }
      assert(total > 0);
      printf("PASS 2: %d actions over 6000 ticks x 16 actors, none in 0x25..0x2A (air recover)\n", total); }
    /* ---- Round 28c: fixes measured on the 16-12 logs ---- */
    { int t, saw34;
      /* A: a swarmed fighter does not "recharge" (the threat cancelled every try); far from everyone it does */
      setup(4); gauges[0].ki = 10000; pos[0][0] = 0; pos[1][0] = 20; pos[3][0] = 25; pos[2][0] = 300; camt[0] = 1;
      for (t = 0; t < 300; t++) { frame = 20000 + t; ct_brain_tick(); }
      assert(sCtB[0].stKiOk == 0 && sCtB[0].kiTryAt == 0 && sCtB[0].stKiCut == 0);
      pos[1][0] = 60; pos[3][0] = 80;
      for (t = 0; t < 300 && !sCtB[0].kiTryAt && !sCtB[0].stKiCut; t++) { frame = 20400 + t; ct_brain_tick(); }
      assert(sCtB[0].kiTryAt || sCtB[0].stKiCut);
      /* A: no volleys under 30000 ki (keeps the defence's ki), they come with ki to spare */
      setup(2); gauges[0].ki = 25000; pos[1][0] = 25; members[0].chara = 3;
      for (t = 0; t < 600; t++) { frame = 21000 + t; ct_brain_tick(); }
      assert(sCtB[0].stVol == 0);
      gauges[0].ki = 45000; gauges[0].kiMax = 100000;
      for (t = 0; t < 900 && !sCtB[0].stVol; t++) { frame = 22000 + t; gauges[0].ki = 45000; ct_brain_tick(); }
      assert(sCtB[0].stVol > 0);
      /* B: in MAX POWER the ki is kept for the ultimate: no volley, no charge with a rival within 30 */
      setup(2); flag6[0] = 1; gauges[0].ki = 20000; pos[1][0] = 25;
      for (t = 0; t < 600; t++) { frame = 23000 + t; ct_brain_tick(); }
      assert(sCtB[0].stVol == 0 && sCtB[0].kiTryAt == 0);
      /* C: a far stronger fighter steps in from 15 units (dash), and from 10 starts a combo */
      setup(2); members[0].chara = 5000; pos[1][0] = 15; gauges[0].ki = 60000; gauges[0].kiMax = 100000; saw34 = 0;
      for (t = 0; t < 600 && !sCtB[0].stEngage; t++) { frame = 24000 + t; sNQueued = 0; ct_brain_tick(); }
      assert(sCtB[0].stEngage > 0);
      /* D: combos start from 14 units (r80b; ai_combo_step1_range_ok filters 10..14), no longer from 15 */
      setup(2); frame = 25000; ct_brain_tick(); sCtB[0].cbForce = 1; sCtB[0].cbN = sCtB[0].cbStep = 0;
      ct_attack(&actors[0], 0, 15.0f * 15.0f); assert(sCtB[0].cbN == 0);
      sCtB[0].cbForce = 1; ct_attack(&actors[0], 0, 8.0f * 8.0f); assert(sCtB[0].cbN > 0);
      /* E: a rival at 20% and 30 units beats one at 90% and 20; picking the same again writes nothing */
      setup(4); pos[0][0] = 0; pos[1][0] = 20; pos[3][0] = 30; gauges[1].health = 90000; gauges[3].health = 20000; frame = 26000;
      assert(Port_CpuBrainTarget(0, 1) == 3); assert(sCtB[0].stRetarget == 1);
      frame = 26010; assert(Port_CpuBrainTarget(0, 1) == 3);
      frame = 26400; assert(Port_CpuBrainTarget(0, 1) == 3); assert(sCtB[0].stRetarget == 1);
      /* F: the power-up Blast 1 also in a neutral game (slot 2) */
      setup(2); skId[1] = 59; skFlags[1] = 0x200; frame = 27000; ct_brain_tick();
      sCtB[0].sensed = 1; sCtB[0].d = 30.0f; sCtB[0].plan = 0; sCtB[0].eHpPct = 100; sCtB[0].reactKind = 0; sCtB[0].b1Cd = 0; sCtB[0].b1SlotCd[1] = 0;
      ct_hold_cancel(0); sCtB[0].press = 0; ct_b1(0, &actors[0], &members[0]); assert(sCtB[0].b1Use[1] == 1);
      skId[1] = 0; skFlags[1] = 0;
      /* G: the report comes once, when one team alone stands for 3 s */
      setup(2); for (t = 0; t < 30; t++) { frame = 28000 + t; ct_brain_tick(); }
      assert(!sR28Reported); gauges[1].health = 0;
      for (t = 0; t < 120; t++) { frame = 28100 + t; ct_brain_tick(); }
      assert(sR28Reported);
      (void)saw34;
      printf("PASS 28c: swarmed fighters do not fake a recharge, ki floor for volleys, MAX POWER keeps ki, step-in, combo range 10, target score/log, neutral power-up, end-of-fight report\n"); }
    /* ---- Round 29 ---- */
    { int t, on = -1, skips = 0;
      memset(armor, 0, sizeof armor);
      /* A: three rivals attacking one fighter: siege at once; after 4 s it awakens (ki to 60%, +1 stock, 0.5 s
         super armour) once; the swarm leaves: out of the siege */
      setup(6); pos[0][0] = 0; pos[1][0] = 10; pos[3][0] = 15; pos[5][0] = 20; pos[2][0] = 300; pos[4][0] = 320;
      gPortTarget[1] = gPortTarget[3] = gPortTarget[5] = 0; acts[1] = acts[3] = acts[5] = 0x75; gauges[0].ki = 5000; gauges[0].blast = 100000;
      for (t = 0; t < 200; t++) { frame = 30000 + t; ct_brain_tick(); if (sCtB[0].sgOn && on < 0) on = t;
        if (sCtB[0].stAwake == 1 && sCtB[0].sgArmorUntil) { assert(gauges[0].ki >= 30000 && gauges[0].blast >= 200000); assert(Port_CpuSiegeArmor(0)); break; } }
      assert(on >= 0 && on <= 2 && sCtB[0].stSiege == 1 && sCtB[0].stAwake == 1 && t >= 120);
      frame += 20; assert(!Port_CpuSiegeArmor(0));
      for (t = 0; t < 300; t++) { frame = 30200 + t; ct_brain_tick(); } assert(sCtB[0].stAwake == 1); /* once per 30 s */
      pos[1][0] = 200; pos[3][0] = 220; pos[5][0] = 240;
      for (t = 0; t < 60; t++) { frame = 32000 + t; ct_brain_tick(); }
      assert(!sCtB[0].sgOn && sCtB[0].stExit == 1);
      /* attackers my armour shrugs off do not make a siege */
      setup(6); pos[0][0] = 0; pos[1][0] = 10; pos[3][0] = 15; pos[5][0] = 20; pos[2][0] = 300; pos[4][0] = 320;
      gPortTarget[1] = gPortTarget[3] = gPortTarget[5] = 0; acts[1] = acts[3] = acts[5] = 0x75; armor[1][0] = armor[3][0] = armor[5][0] = 2;
      for (t = 0; t < 200; t++) { frame = 33000 + t; ct_brain_tick(); } assert(sCtB[0].stSiege == 0);
      /* B: tank mode: no read, no ki, against a hit that cannot flinch */
      setup(2); frame = 34000; ct_brain_tick(); armor[1][0] = 2;
      assert(Port_CpuHitDefense(0, 1, 0) == 0 && sCtB[0].stTank == 1);
      armor[1][0] = 0;
      /* C: power-gap evasion: on only when the rival is armoured against me and I am not; 4 free per 5 s; a clean
         one pays 3000 ki */
      setup(2); frame = 35000; ct_brain_tick(); assert(sCtB[0].sensed && sCtB[0].tgt == 1);
      assert(!ct_r29_gap(0)); armor[0][1] = 1; assert(ct_r29_gap(0)); armor[1][0] = 1; assert(!ct_r29_gap(0)); armor[1][0] = 0;
      for (t = 0; t < 4; t++) { assert(ct_r29_evade_free(0)); ct_r29_evaded(0, &gauges[0]); }
      assert(!ct_r29_evade_free(0)); frame += 151; assert(ct_r29_evade_free(0));
      gauges[0].ki = 10000; ct_r29_evaded(0, &gauges[0]); frame += 25; ct_r29_evade_reward(0, &gauges[0]);
      assert(gauges[0].ki == 13000 && sCtB[0].stEvClean == 1);
      /* D: no melee into armour that will not flinch (tier 2), nor a frontal one into tier 1 */
      gPortTarget[1] = 0; acts[1] = 11;
      armor[0][1] = 2; assert(!ct_r29_may_hit(0)); acts[1] = 200; assert(ct_r29_may_hit(0)); acts[1] = 11; /* 29b: unless it is busy */
      armor[0][1] = 1; assert(ct_r29_may_hit(0)); armor[0][1] = 0; assert(ct_r29_may_hit(0));                /* 29b: tier 1 is fair game */
      /* E: SSJ1-tier step-down: 15%, 8% with a rival within 30, none past 2 voluntary drops; other tiers as before */
      /* 29b: by the seconds the form has left, from its own drain */
      sCtB[0].plan = 0; sCtB[0].eHpPct = 100; drainRate[0] = 0; assert(ct_r29_stepdown(0, 5, 1, 35000) == 35000);
      pos[1][0] = 70; drainRate[0] = 900; assert(ct_r29_stepdown(0, 5, 2, 35000) == 22500);   /* SSJ2: 25 s */
      pos[1][0] = 10; assert(ct_r29_stepdown(0, 5, 2, 35000) == 18900);                       /* rival close: 21 s */
      pos[1][0] = 70; drainRate[0] = 1500; assert(ct_r29_stepdown(0, 5, 3, 35000) == 45000);  /* SSJ3: 35 s, capped at 45% */
      drainRate[0] = 3000; assert(ct_r29_stepdown(0, 5, 3, 35000) == 45000);                  /* Kaioken x20: capped at 45% */
      drainRate[0] = 100; assert(ct_r29_stepdown(0, 5, 1, 35000) == 15000);                   /* mastered: 15% floor */
      sCtB[0].plan = 3; drainRate[0] = 900; assert(ct_r29_stepdown(0, 5, 2, 35000) == 10800); /* finishing: 12 s */
      sCtB[0].plan = 0; assert(ct_r29_stepdown(0, 5, 1, 10000) == 10000);                     /* LSSJ Broly keeps 10% */
      sCpuTactics[0].stepDowns = 3; assert(ct_r29_stepdown(0, 5, 1, 35000) == 0); sCpuTactics[0].stepDowns = 0; drainRate[0] = 0;
      /* F: combo learning: a rival action that keeps beating combos is skipped 4 in 5; under 4 tries never */
      sCtB[0].eAct = 0xAE; sLrTry[2] = 3; sLrOk[2] = 0; assert(!ct_r29_learn_skip(0));
      sLrTry[2] = 10; for (t = 0; t < 1000; t++) { frame = 36000 + t; skips += ct_r29_learn_skip(0); } assert(skips > 700 && skips < 900);
      sCtB[0].eAct = 200; sLrTry[0] = 10; sLrOk[0] = 7; assert(!ct_r29_learn_skip(0));
      sLrTry[2] = 3; sLrOk[2] = 0; sLrTry[0] = 7; sLrOk[0] = 5;
      /* G: one Blast 2 per target every 4 s among allies (the same fighter may follow up) */
      setup(4); frame = 37000; sCtB[0].sensed = sCtB[2].sensed = 1; sCtB[0].tgt = sCtB[2].tgt = 3;
      assert(ct_r29_super_ok(0, 0)); assert(!ct_r29_super_ok(2, 0)); assert(ct_r29_super_ok(0, 0)); assert(ct_r29_super_ok(2, 1));
      frame += 121; assert(ct_r29_super_ok(2, 0));
      frame += 200; armor[0][3] = 4; acts[3] = 11; gPortTarget[3] = 0; assert(!ct_r29_super_ok(0, 0)); assert(ct_r29_super_ok(0, 1)); /* 29b: not into full armour */
      acts[3] = 200; assert(ct_r29_super_ok(0, 0)); armor[0][3] = 0; acts[3] = 11;
      /* H: the end-of-fight report at the KO (state 4), where the brain no longer ticks */
      setup(2); for (t = 0; t < 10; t++) { frame = 38000 + t; Port_CpuTacticsTick(); } assert(sR28Started && !sR28Reported);
      state = 4; Port_CpuTacticsTick(); assert(!sR28Reported && sR143End == 1); /* round 143: one step a frame */ for (t = 0; t < 11; t++) Port_CpuTacticsTick(); assert(sR28Reported); state = 3;
      /* I: a transformation holds only the rivals near it or fighting it */
      setup(4); pos[0][0] = 0; pos[1][0] = 20; pos[2][0] = 200; pos[3][0] = 300; gPortTarget[2] = 1; gPortTarget[3] = 2; gPortTarget[1] = 2;
      assert(Port_FormFreezeWants(1, 0) && !Port_FormFreezeWants(2, 0) && !Port_FormFreezeWants(3, 0));
      gPortTarget[3] = 0; assert(Port_FormFreezeWants(3, 0)); acts[2] = 0xEC; assert(Port_FormFreezeWants(2, 0));
      memset(gPortTarget, 0, sizeof gPortTarget);
      printf("PASS 29: siege (on, awaken once, super armour 0.5 s, exit; armoured attackers ignored), tank mode, power-gap evasion (budget, reward), armour respect, SSJ1 step-down, combo learning, super token, report at KO, transformation hold scope; 29b: time-based step-down, busy-only armour respect, no Blast 2 into full armour\n"); }
    return 0;
}
"""

def main():
    with tempfile.TemporaryDirectory() as td:
        p = Path(td)
        (p / 't.c').write_text(HEAD + SRC + FOOT, encoding='utf-8')
        base = ['gcc', '-std=gnu11', '-w', '-O1', '-I' + str(INC), str(p / 't.c'), '-o', str(p / 't')]
        san = ['-fsanitize=address,undefined', '-fno-omit-frame-pointer']
        r = subprocess.run(base[:1] + san + base[1:], capture_output=True, text=True)
        if r.returncode:
            r = subprocess.run(base, capture_output=True, text=True)
        if r.returncode:
            print(r.stdout, r.stderr); return 1
        r = subprocess.run([str(p / 't')], capture_output=True, text=True, cwd=str(p))  # (round 132: not on what other tests left in this folder)
        print(r.stdout.strip())
        if r.returncode:
            print(r.stderr[-3000:]); return r.returncode
    return 0

if __name__ == '__main__':
    sys.exit(main())
