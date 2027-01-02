/* Round 127: the game's own Saitama / Shaggy files (mod_r120_saitama_shaggy.inc, mod_r124_wheel.inc) on a stub fight. */
#include <assert.h>
#include <math.h>
#include <stdarg.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#define EXH_N 16
#define MORO_STACK_CAP 450
#define B 1000000000LL
typedef struct { int player; } BtlActJChr;
typedef struct { int chara, costume; } BtlActJMember;
typedef struct { int health, max, z[12]; } BtlActJGauge;
static BtlActJChr A[EXH_N]; static BtlActJMember M[EXH_N]; static BtlActJGauge G[EXH_N];
static int team[EXH_N], cam[EXH_N], act[EXH_N], cnt, frozen, prog = 1, net;
static long long base[2048]; static int logs[8];
static int sBattleLogFrame;
static int sMoroAbsorbed[EXH_N], sBrolyFury[EXH_N], sHildeAdapt[EXH_N], sUeEgo[EXH_N], sGomahAdapt[EXH_N];
static void battle_log(const char *f, ...) { char b[300]; va_list v; va_start(v, f); vsnprintf(b, sizeof b, f, v); va_end(v);
    if (strstr(b, "WAKE")) logs[0]++; if (strstr(b, "RESET")) logs[1]++; if (strstr(b, "SAITAMA-STEP")) logs[2]++; if (strstr(b, "SHAGGY-PHASE")) logs[3]++;
    if (getenv("V")) printf("[%d] %s\n", sBattleLogFrame, b); }
static int Port_IsBeta25(void) { return 0; }
static int Port_NetActive(void) { return net; }
static int BattleReplay_IsActive(void) { return 0; }
static int Port_Setting(const char *k, int d) { if (!strcmp(k, "mech_sai_progressive")) return prog; return d; }
static int BtlChar_GetCount(void) { return cnt; }
static BtlActJChr *BtlChar_Get(int i) { return i >= 0 && i < cnt ? &A[i] : NULL; }
static BtlActJMember *BtlMember_GetActive(BtlActJChr *c) { return &M[c->player]; }
static BtlActJGauge *BtlMember_GetActiveGauge(BtlActJChr *c) { return &G[c->player]; }
static int BtlChar_IsFrozen(BtlActJChr *c) { (void)c; return frozen; }
static int ChrCam_IsCutActive(BtlActJChr *c) { (void)c; return 0; }
static int BtlAct_GetCurrent(BtlActJChr *c) { return act[c->player]; }
static int BtlAct_IsTechniqueId(int a) { return a >= 0x105 && a < 0x133; }
static int BtlAct_GetTechniqueAction(BtlActJChr *c, int s) { (void)c; return 0x104 + s; }
static int Port_CamTarget(int i) { return cam[i]; }
static int Port_IsEnemy(int a, int b) { return a != b && team[a] != team[b]; }
long long Port_CharaPowerValue(int c, int k) { (void)k; return base[c]; }
long long Port_R214Pow(const void *m) { return m ? Port_CharaPowerValue(((const int *)m)[0], ((const int *)m)[1]) : 0; }

static long long r120_power(int actor, int chara, long long p);
static long long Port_ActorEffectivePower(int i) { return i >= 0 && i < cnt ? r120_power(i, M[i].chara, base[M[i].chara]) : 0; }
static long long kk_rival_power(int a) { (void)a; return 0; }
static int ct_melee_act(int a) { return a >= 0x40 && a < 0x70; }
int Port_DmgSrcGet(void) __attribute__((weak)); int Port_DmgSrcGet(void) { return -1; }
static int ai_r84_dmg_kind(int s, int g) { (void)s; return g; }
static int r6_clamp_damage(long long v) { return v > 2000000000LL ? 2000000000 : v < 1 ? 1 : (int)v; }
static float rt(long long e, long long o) { return e <= o ? 1.0f : powf((float)e / (float)o, 0.25f); }
static float ps_off_ratio(long long e, long long o, float c) { (void)c; return rt(e, o); }
static float ps_def_ratio(long long e, long long o, float c) { (void)c; return rt(e, o); }
static int gomah_is_chara(int c) { return c == 260 || c == 287 || c == 289; } static int gomah_on(void) { return 1; }
static int hilde_is_chara(int c) { return c == 576; } static int moro_is_chara(int c) { return c == 389; }
static int broly_tier(int c) { return c == 133 ? 2 : 0; } static int ue_is_chara(int c) { return c == 700; }
void BtlCharSnd_PlayCommon(void *c, int s) { (void)c; (void)s; } void BtlChar_SetFxBit(void *c, int s) { (void)c; (void)s; }
#include "mech_r124_wheel.h"
static MechR124Wheel sR124W[EXH_N];
static int r124_on(void); static void r124_reset(int i); static void r124_tick(int i); static int r124_hilde_hit(int, int, int, int);
static void r124_hilde_drain(int, int); static void r124_hud(int, int, int *); static void r125_tick(int); static int r124_sai_pct(int, int); static void r124_sai_lin(int, int);
/* round 128: Gomah (tests/r128/test_gomah_inc.c runs his real file) */
#ifdef R128_REAL
#include "mech_r128.h"
static int sGomahEyeLost[EXH_N], sGomahEye[EXH_N], sGomahLastMilestone[EXH_N], sGomahBaseMax[EXH_N], sGomahRegenAcc[EXH_N], sGomahFx[EXH_N], sR128Fade[EXH_N];
static long long sGomahChase[EXH_N]; static MechR128Gate sR128Gate[EXH_N];
static int gomah_eye_fixed(int c, int k) { return c == 287 && k == 1; }
static int r128_on(void) { return !net; } static int r128_eye(int a, int c) { return (c == 287 || c == 289) && !sGomahEyeLost[a]; }
static int r128_gomah_live(int a, int c) { return r128_eye(a, c) || (sGomahEyeLost[a] && sGomahAdapt[a] > 0); }
static int r128_gate(int d, int h, int w, const MechR128Profile *p) { return mech_r128_gate(&sR128Gate[d], p, h, act[h], sBattleLogFrame, w); }
static int ct_read(void *p, int o) { return *(int *)((unsigned char *)p + o); }
#else
static int r128_on(void) { return 0; } static int r128_eye(int a, int c) { (void)a; (void)c; return 1; }
#endif
#include "mod_kakumei.h" /* round 148 */
#include "mech_r148.h"
static MechR148Kebia sR148[EXH_N]; static int sR148In[EXH_N], sFormStamina[EXH_N];
static int Port_WasActorExhausted(int i) { (void)i; return 0; } int Port_FusionClockActive(int i) { (void)i; return 0; } /* round 159 */
#include "mod_r120_saitama_shaggy.inc"
#include "mod_r148_mechs.inc"
/* round 149: the guest with the wheel has its own test (tests/r149) */
static int r149_is(int c) { (void)c; return 0; }
static void r149_reset(int i) { (void)i; }
static long long r149_power(int i, int c, long long p) { (void)i; (void)c; return p; }
static int r149_kind(BtlActJChr *a, int t, int h) { (void)a; (void)t; (void)h; return 0; }
static void r149_tick(int i, BtlActJChr *c, BtlActJMember *m) { (void)i; (void)c; (void)m; }
static int r149_give(int i, int o, BtlActJMember *m, BtlActJChr *dc, BtlActJMember *dm, int a, int t, int k) { (void)i; (void)o; (void)m; (void)dc; (void)dm; (void)t; (void)k; return a; }
static int r149_take(int i, int o, BtlActJChr *c, BtlActJMember *m, int a, int k) { (void)i; (void)o; (void)c; (void)m; (void)k; return a; }
static void r149_hud(int i, int c, int *o) { (void)i; (void)c; (void)o; }
static int r176_is(int c) { (void)c; return 0; }
static void r214_reset(int i) { (void)i; }
static void r214_tick(int i, BtlActJChr *c, BtlActJMember *m) { (void)i; (void)c; (void)m; }
static int r214_give(int i, BtlActJMember *m, int a) { (void)i; (void)m; return a; }
static int r214_take(int i, int by, BtlActJChr *c, BtlActJMember *m, int a) { (void)i; (void)by; (void)c; (void)m; return a; }
static void r214_hud(int i, BtlActJMember *m, int *o) { (void)i; (void)m; (void)o; }
static void r176_reset(int i) { (void)i; }
static long long r176_power(int i, int c, long long p) { (void)i; (void)c; return p; }
static void r176_tick(int i, BtlActJChr *c, BtlActJMember *m) { (void)i; (void)c; (void)m; }
static int r176_give(int i, BtlActJMember *m, BtlActJChr *dc, int a, int t) { (void)i; (void)m; (void)dc; (void)t; return a; }
static int r176_take(int i, BtlActJChr *c, BtlActJMember *m, int a) { (void)i; (void)c; (void)m; return a; }
static void r176_hud(int i, int c, int *o) { (void)i; (void)c; (void)o; }
static int r149_hud_wheel(int i, int c, int *o) { (void)i; (void)c; (void)o; return 0; }
#include "mod_r124_wheel.inc"
#ifdef R128_REAL
#include "mod_r128_gomah.inc"
#endif

static void put(int i, int chara, int hp, int t, int c) { A[i].player = i; M[i].chara = chara; M[i].costume = 0; G[i].health = G[i].max = hp; team[i] = t; cam[i] = c; act[i] = 0; }
static void start(void) { int i; for (i = 0; i < EXH_N; i++) { r120_reset(i); r124_reset(i); } memset(logs, 0, sizeof logs); sBattleLogFrame = 0; }
static long long last[EXH_N]; static int jumped;
static void run(int n) { int i; while (n-- > 0) { sBattleLogFrame++; for (i = 0; i < cnt; i++) { r120_tick(i); r124_tick(i); r125_tick(i); }
    for (i = 0; i < cnt; i++) if (M[i].chara >= 825 && M[i].chara <= 827) { long long p = Port_ActorEffectivePower(i); if (last[i] && (p > last[i] + last[i] / 5 || p < last[i] - last[i] / 10)) jumped++; last[i] = p; } } }
static int hit(int by, int at) { act[by] = 0x50; int a = r120_adjust_damage(at, by, 1000, G[at].max); act[by] = 0; return a; }
static int pct(int i) { int o[8] = {0}; Port_R120MechHud(i, M[i].chara, o); return o[3]; }
static int bar(int i) { int o[8] = {0}; Port_R120MechHud(i, M[i].chara, o); return o[5]; }
static void trade(int a, int b, int secs) { int s; for (s = 0; s < secs; s++) { hit(a, b); hit(b, a); run(30); } }

int main(void) {
    int i, p, mx, q; long long a, b;
    base[825] = 180000000LL; base[826] = 360000000LL; base[827] = 180000000LL; base[451] = 150000000LL; base[452] = 75 * B / 10; base[453] = 15 * B; base[456] = 250 * B; base[90] = 100 * B; base[91] = 2 * B; base[92] = B;
    /* asleep until the first hit; then 15 %, without a jump */
    cnt = 2; put(0, 825, 150000, 0, 1); put(1, 452, 270000, 1, 0); start(); memset(last, 0, sizeof last); jumped = 0;
    run(600); assert(pct(0) == 2 && bar(0) == 0 && logs[0] == 0);
    hit(1, 0); assert(logs[0] == 1 && pct(0) <= 3); run(300); assert(pct(0) >= 14 && pct(0) < 25);
    trade(0, 1, 30); assert(sR124W[0].turns >= 1); p = pct(0); assert(p >= 33 && p < 60);
    /* he transforms: the power stays, the bar at 0 until the next hit, the life does not go up */
    a = Port_ActorEffectivePower(0); mx = G[0].max; M[1].chara = 453; G[1].max = G[1].health = 290000; run(1);
    assert(logs[1] == 1 && bar(0) == 0); run(300); b = Port_ActorEffectivePower(0); assert(b >= a && b <= a + a / 8 && bar(0) == 0 && G[0].max <= mx + mx / 20);
    q = sR124W[0].turns; hit(0, 1); run(60); assert(bar(0) > 0 && sR124W[0].turns >= q && logs[0] == 2);
    /* down and up again: no reset */
    i = bar(0); M[1].chara = 452; run(2); M[1].chara = 453; run(2); assert(logs[1] == 1 && bar(0) >= i);
    trade(0, 1, 100); assert(pct(0) >= 100 && pct(0) <= 150 && Port_R120SeriousAllowed() == 1); printf("PASS 127a: 2%% asleep, 15%% on the first hit, no jump on the new form, %d%% after 100 s of it\n", pct(0));
    /* Serious: no jump */
    M[0].chara = 826; a = Port_ActorEffectivePower(0); run(2); assert(Port_ActorEffectivePower(0) < a + a / 10); trade(0, 1, 90); assert(pct(0) > 150 && pct(0) <= 190); assert(!jumped);
    printf("PASS 127b: Serious smooth, up to %d%%\n", pct(0));
    /* a beam of 30 hits teaches once */
    put(0, 825, 150000, 0, 1); put(1, 452, 270000, 1, 0); start(); hit(1, 0); run(60); i = sR127[0].r[1].fill_pm; act[1] = 0x106; for (q = 0; q < 30; q++) r120_adjust_damage(0, 1, 9000, 150000); act[1] = 0;
    assert(sR127[0].r[1].fill_pm - i <= 100 && sR127[0].r[1].fill_pm > i); printf("PASS 127c: a 30-hit beam fills %d per mille\n", sR127[0].r[1].fill_pm - i);
    /* 1 vs 3 of different power: no jumps on changing target; each bar kept; three at once do not triple it */
    cnt = 4; put(0, 825, 150000, 0, 1); put(1, 90, 300000, 1, 0); put(2, 91, 200000, 1, 0); put(3, 92, 200000, 1, 0); start(); memset(last, 0, sizeof last); jumped = 0;
    hit(1, 0); for (i = 0; i < 40; i++) { cam[0] = 1 + i % 3; hit(1, 0); hit(2, 0); hit(3, 0); hit(0, cam[0]); run(30); }
    assert(!jumped && sR127[0].r[1].awake && sR127[0].r[2].awake && sR127[0].r[3].awake); assert(Port_ActorEffectivePower(0) <= 100 * B); assert(sR124W[0].turns <= 5);
    a = Port_ActorEffectivePower(0); cam[0] = 1; p = hit(1, 0); cam[0] = 3; q = hit(1, 0); assert(q >= p * 95 / 100); /* looking at the weak one is no shield against the strong one */
    G[1].health = 0; run(400); assert(Port_ActorEffectivePower(0) <= 31 * B / 10); printf("PASS 127d: 1 vs 3 without jumps, %d turns in 40 s\n", sR124W[0].turns);
    /* Shaggy: the rival's form and a change of target do not move him at once */
    cnt = 3; put(0, 827, 150000, 0, 1); put(1, 452, 270000, 1, 0); put(2, 90, 270000, 1, 0); start(); memset(last, 0, sizeof last); run(30); G[0].health = 60000; run(400); assert(logs[3] >= 1); jumped = 0;
    a = Port_ActorEffectivePower(0); cam[0] = 2; run(1); b = Port_ActorEffectivePower(0); assert(b <= a + a / 5); run(1500); assert(Port_ActorEffectivePower(0) > 5 * b); printf("PASS 127e: Shaggy goes from %lld M to %lld M smoothly\n", a / 1000000, Port_ActorEffectivePower(0) / 1000000);
    /* two Saitamas: no endless question; network: his own power; option off: round 125 */
    cnt = 2; put(0, 825, 150000, 0, 1); put(1, 825, 150000, 1, 0); start(); trade(0, 1, 60); assert(Port_ActorEffectivePower(0) > 0 && Port_ActorEffectivePower(0) < 100 * base[825]);
    net = 1; assert(Port_ActorEffectivePower(0) == base[825] && r120_adjust_damage(0, 1, 1000, 150000) == 1000); net = 0;
    prog = 0; put(1, 452, 270000, 1, 0); start(); run(5); assert(pct(0) == 70); prog = 1; frozen = 1; start(); hit(1, 0); i = sR127[0].r[1].fill_pm; run(200); assert(sR127[0].r[1].fill_pm == i); frozen = 0;
    printf("PASS 127f: mirror, network, option off, cutscenes\n");
    return 0;
}
