/* Rounds 170 and 171: the rules of ai_r170_wear.h, and the memory of mod_r170_wear.inc run on a small stand-in of the game. */
#include <stdio.h>
#include <string.h>
#define EXH_N 16
typedef struct { int chara, costume; } BtlActJMember;
typedef struct { int player, active, count; BtlActJMember m[5]; } BtlActJChr;
static BtlActJChr C[2];
static int sNet, sSet65 = 65, sOn = 1, sFus;
static int sExhaustionCharaCooldown[EXH_N][2048];
static int Port_Setting(const char *n, int d) { return !strcmp(n, "form_wear_min") ? sSet65 : !strcmp(n, "form_wear_fatigue") ? sOn : d; }
static int Port_NetActive(void) { return sNet; }
static int BattleReplay_IsActive(void) { return 0; }
static BtlActJChr *BtlChar_Get(int i) { return i < 2 ? &C[i] : 0; }
static BtlActJMember *BtlMember_Get(BtlActJChr *c, int n) { return &c->m[n]; }
static BtlActJMember *BtlMember_GetActive(BtlActJChr *c) { return &c->m[c->active]; }
static int ct_read(void *c, int o) { (void)o; return ((BtlActJChr *)c)->count; }
static int kak_ego_pair(int a, int b, int c) { (void)a; (void)b; (void)c; return 0; }
/* 3 base, 4 SSJ (does not wear here), 5 SSJ2, 6 SSJ3 */
static void ct_tier(int c, int *f, int *t) { if (c >= 3 && c <= 6) { *f = 4; *t = c - 3; } }
static long long Port_CharaPowerValue(int c, int k) { (void)k; return 1LL << c; }
int Port_FusionClockActive(int i) { (void)i; return sFus; }
static int r176_locked(int i, int t) { (void)i; (void)t; return 0; }
#include "../../include/mod_r170_wear.inc"
static int bad;
#define T(n, x, e) do { long v_ = (long)(x); if (v_ != (long)(e)) bad++; printf("%s 170: %s (%ld)\n", v_ == (long)(e) ? "PASS" : "FAIL", n, v_); } while (0)
static int bar = 100000, wearing;
static void to(int i, int ch, int w) { C[i].m[C[i].active].chara = ch; bar = r170_change(i, &C[i], BtlMember_GetActive(&C[i]), wearing, bar); wearing = w; }
static void run(int i, int n, int act) { while (n--) r170_tick(i, &C[i], BtlMember_GetActive(&C[i]), act, wearing); }
int main(void) {
    int v, k;
    for (k = 0; k < 2; k++) { C[k].player = k; C[k].count = 2; C[k].m[0].chara = 3; C[k].m[1].chara = 40; }
    to(0, 6, 1); T("the first time a form is full", bar, 100000);
    bar = 32000; to(0, 4, 0); T("a form that does not wear is full", bar, 100000);
    T("too worn to go back up", Port_FormLocked(0, 6), 2);
    T("the other fighter has his own", Port_FormLocked(1, 6), 0);
    run(0, 150, 0); T("5 s later", Port_R170ClimbBar(0, 6), 41000);
    T("the picture shows it rests", Port_RestHud(0, &v), 1); T("and how much", v, 410);
    run(0, 60, 200); T("hits stop the rest", Port_R170ClimbBar(0, 6), 41000);
    run(0, 29, 0); T("and a second after them", Port_R170ClimbBar(0, 6), 41000);
    run(0, 401, 0); T("rested", Port_FormLocked(0, 6), 0); T("the picture says so", Port_RestHud(0, &v), 3);
    to(0, 6, 1); T("it comes back as it rested, not full", bar < 70000 && bar >= 65000, 1);
    bar = 20000; to(0, 5, 1); T("coming down to one that wears", bar, 100000);
    run(0, 300, 0); T("rests slowly in it", Port_R170ClimbBar(0, 6), 30000);
    bar = 30000; to(0, 3, 0); T("coming down is never refused", (C[0].m[0].chara = 6, Port_FormLocked(0, 5)), 0); C[0].m[0].chara = 3;
    run(0, 300, 0); T("base rests faster", Port_R170ClimbBar(0, 6), 55000);
    C[0].active = 1; T("another fighter came in", r170_member_changed(0, &C[0], BtlMember_GetActive(&C[0])), 1); to(0, 40, 0);
    run(0, 300, 200); T("the bench rests slower, hits or not", r170_bar(0, 0, 6), 67000);
    C[0].active = 0; to(0, 3, 0); sFus = 1; run(0, 300, 0); T("a fusion rests nobody", r170_bar(0, 0, 6), 67000); sFus = 0;
    r170_lock(0)[6] = 1800; T("a form that gave way is locked", Port_FormLocked(0, 6), 1); T("not for the rival in the same form", Port_FormLocked(1, 6), 0);
    T("the picture shows the seconds", Port_RestHud(0, &v), 2); T("sixty", v, 60);
    r170_lock(0)[6] = 0; sR170[0].r[r170_find(0, 0, 6)].bar30 = 0; r170_unlocked(0, 6); T("after the lock it can be taken at once", Port_FormLocked(0, 6), 0);
    sR170[0].r[r170_find(0, 0, 6)].bar30 = 0; sNet = 1; T("netplay: no memory", Port_FormLocked(0, 6), 0); r170_lock(1)[6] = 5; T("netplay: one lock for all", Port_FormLocked(0, 6), 1); r170_lock(1)[6] = 0; sNet = 0;
    sOn = 0; T("switched off", Port_FormLocked(0, 6), 0); sOn = 1;
    for (k = 100; k < 160; k++) r170_keep(1, 0, k, 50000);
    T("many forms do not overflow", r170_find(1, 0, 159) >= 0, 1);
    T("first step up", ai_r170_step_ok(2, -1, 0, 80, 99), 1); T("not two in a row", ai_r170_step_ok(2, 200, 80, 60, 99), 0);
    T("nor without more health gone", ai_r170_step_ok(2, 900, 80, 75, 99), 0); T("the next one, later", ai_r170_step_ok(2, 360, 80, 68, 99), 1);
    T("nearly beaten: 10 s are enough", ai_r170_step_ok(1, 300, 30, 24, 40), 1);
    T("nothing for a rival at 2 %", ai_r170_no_need(2, 32, 2, 400), 1); T("unless it is nearly gone itself", ai_r170_no_need(2, 15, 2, 100), 0); T("a stronger one at 8 %", ai_r170_no_need(2, 60, 8, 400), 0);
    T("a breath", ai_r170_breath(2, 60, 150, 80), 1); T("none against twice the power", ai_r170_breath(2, 60, 200, 80), 0); T("nor for ever", ai_r170_breath(2, 90, 150, 80), 0);
    T("no coming down with him nearly beaten", ai_r170_leave_at(25500, 10, 0, 0), 8000); T("sooner behind a mate", ai_r170_leave_at(25500, 60, 1, 0), 45000); T("later alone", ai_r170_leave_at(37000, 60, 1, 1), 22000); T("no drops left: none", ai_r170_leave_at(0, 60, 1, 0), 0);
    T("hands over", ai_r171_tag_pct(2, 29000, 1, 70), 95); T("not the first time in good health", ai_r171_tag_pct(2, 29000, 0, 70), 0); T("not with bar left", ai_r171_tag_pct(2, 40000, 2, 20), 0);
    /* rounds 172 and 173 */
    memset(sR170, 0, sizeof(sR170)); C[0].active = 0; C[0].m[0].chara = 3; wearing = 0; bar = 100000; to(0, 6, 1); bar = 20000; to(0, 3, 0);
    run(0, 300, 0x37); T("ki rests it 40 % faster", Port_R170ClimbBar(0, 6), 55000); T("the picture says so", Port_RestHud(0, &v), 4);
    T("he can be pressed", Port_R172Resting(0), 1); run(0, 150, 0); T("rested: no longer", Port_R172Resting(0), 0);
    to(0, 6, 1); bar = 20000; to(0, 5, 1); run(0, 300, 0x37); T("not in a form that wears", Port_R170ClimbBar(0, 6), 30000);
    T("nobody to press while he is in a strong form", Port_R172Resting(0), 0);
    T("press an equal", ai_r172_press_ok(80, 100, 0), 1); T("not when low", ai_r172_press_ok(20, 100, 0), 0); T("not one twice as strong", ai_r172_press_ok(80, 200, 0), 0); T("not outnumbered", ai_r172_press_ok(80, 100, 1), 0);
    T("the healing is kept", ai_r172_keep_heal(98, 1, 1, 0), 1); T("five seconds at most", ai_r172_keep_heal(98, 1, 1, 150), 0); T("not against a much stronger one", ai_r172_keep_heal(98, 2, 1, 0), 0); T("not once hurt", ai_r172_keep_heal(80, 1, 1, 0), 0);
    T("one at each side", ai_r173_pincer(160, 0, -160, 20), 1); T("both in front", ai_r173_pincer(160, 0, 150, 60), 0); T("at a right angle", ai_r173_pincer(160, 0, 0, 160), 0); T("on top of me", ai_r173_pincer(0, 0, 10, 0), 0); T("far, no overflow", ai_r173_pincer(320, 320, -320, -320), 1);
    T("charges behind a mate", ai_r173_charge(20, 0, 1, 60, 0), 1); T("not with one loose near", ai_r173_charge(20, 0, 1, 30, 0), 0); T("nor if a mate needs it more", ai_r173_charge(20, 0, 1, 60, 1), 0); T("with a stock, sooner", ai_r173_charge(40, 1, 1, 60, 0), 1);
    T("a person is let go sooner", ai_r173_let_go(60, 1), 1); T("the CPU later", ai_r173_let_go(60, 0), 0); T("short combos", ai_r173_steps(2), 2);
    return bad != 0;
}
