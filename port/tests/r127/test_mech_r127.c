/* Round 127: 825 / 826 learn the rival as they fight (port/include/mech_r127.h), and a duel model whose damage curve is
   the game's own (PS_Strength mode 2: the quarter root of the power). */
#include <stdio.h>
#include <math.h>
#include "mech_r127.h"

static int g_pass, g_fail;
#define CHECK(c, n) do { if (c) g_pass++; else { g_fail++; printf("FAIL %s (line %d)\n", n, __LINE__); } } while (0)
#define B 1000000000LL

static unsigned rs = 1;
static int rn(int n) { rs = rs * 1103515245u + 12345u; return (int)((rs >> 16) % (unsigned)n); }

static double str(double p) { return exp((log(p) - log(8e13)) * 0.25); }
static double taken(double p) { double s = str(p); return (1.2 + 1.1 * log(1.0 + s)) / (2.4 * s); }

typedef struct { int first, par, win, ser; double hp1, hpEnd; int turns, resets, t; } Duel;
/* forms: powers of the rival, next one every 'every' seconds (0: never) */
static Duel duel(long long own, const long long *forms, int nf, int every, unsigned seed) {
    MechR127Sai s; MechR124Wheel w; Duel d; int t, f = 0, ser = 0, cd = 0; double hs = 100, hr = 100;
    long long prev = 0;
    d.first = d.par = d.ser = -1; d.win = 0; d.hp1 = 0; d.hpEnd = 0; d.turns = d.resets = d.t = 0; rs = seed;
    mech_r127_reset(&s); mech_r124_wheel_reset(&w, MECH_R124_KIND_SAITAMA);
    for (t = 0; t < 30 * 300 && hs > 0 && hr > 0; t++) {
        long long riv, pw; double a, q;
        if (every && t && t % (every * 30) == 0 && f < nf - 1) f++;
        riv = forms[f];
        d.resets += mech_r127_see(&s, 1, 400 + f, riv);
        if (t > 150 && --cd <= 0) { /* an exchange: a string of hits, by either */
            int mine = rn(100) < 50, n = 2 + rn(4), heavy = rn(5) == 0;
            cd = 45 + rn(90);
            while (n-- > 0) mech_r127_hit(&s, 1, own, mine ? (heavy ? 45 : 15) : (heavy ? 90 : 35), ser, (int)hs);
            pw = s.shown > 0 ? s.shown : own;
            q = (double)pw / (double)riv; if (q > 3) q = 3; if (q < 1) q = 1;
            a = (1.0 + rn(200) / 100.0) * (heavy ? 1.8 : 1.0);
            if (mine) hr -= a * str((double)pw) / str((double)riv) * q; else hs -= a * taken((double)pw) / taken((double)riv) / q;
        }
        mech_r127_tick(&s, 1, own, ser, (int)hs);
        s.shown = mech_r127_smooth(s.shown, mech_r127_target(&s, own, riv, ser), MECH_R127_UP_TAU, MECH_R127_DOWN_TAU);
        if (prev && s.shown > prev + prev / 8) { CHECK(0, "R127_NO_JUMP"); break; }
        prev = s.shown;
        w.fill_pm = s.r[1].fill_pm;
        if (mech_r124_wheel_tick(&w, 1, 1)) { mech_r127_turned(&s, 1, ser); if (d.first < 0) { d.first = t / 30; d.hp1 = hs; } }
        mech_r124_wheel_tick(&w, 1, 1); /* the wheel's 60 a second */
        hs = mech_r124_wheel_apply_heal(&w, (int)(hs * 1000), 100000) / 1000.0;
        if (d.par < 0 && s.shown >= riv / 1000 * 995) d.par = t / 30;
        if (!ser && (hs <= 60 || (w.turns >= 2 && s.shown >= riv))) { ser = 1; d.ser = t / 30; }
    }
    d.win = hr <= 0; d.hpEnd = hs < 0 ? 0 : hs; d.turns = w.turns; d.t = t / 30;
    return d;
}

static int scen(const char *name, long long own, const long long *forms, int nf, int every) {
    int i, n = 400, live = 0, win = 0, par = 0, np = 0, f = 0, dur = 0; double hp = 0, he = 0; Duel d;
    for (i = 0; i < n; i++) {
        d = duel(own, forms, nf, every, 77u + (unsigned)i * 7919u);
        if (d.first >= 0) { live++; f += d.first; hp += d.hp1; }
        if (d.par >= 0) { np++; par += d.par; }
        win += d.win; he += d.hpEnd; dur += d.t;
    }
    printf("  %-34s first turn %3d%% alive at %2d s (life %2.0f%%), equals him %3d%% at %3d s, wins %3d%%, %3d s\n", name, live * 100 / n,
           live ? f / live : 0, live ? hp / live : 0, np * 100 / n, np ? par / np : 0, win * 100 / n, dur / n);
    CHECK(live * 100 / n >= 80, "R127_LIVES_TO_THE_FIRST_TURN");
    return win * 100 / n;
}

int main(void) {
    MechR127Sai s; int i, ok; long long a, b;
    /* asleep: only his own power, and time alone teaches nothing */
    mech_r127_reset(&s); mech_r127_see(&s, 1, 452, 75 * B / 10);
    for (i = 0; i < 3000; i++) mech_r127_tick(&s, 1, 180000000LL, 0, 100);
    CHECK(s.level == 180000000LL && s.r[1].fill_pm == 0 && !s.r[1].awake, "R127_ASLEEP_BEFORE_THE_FIRST_HIT");
    CHECK(mech_r127_hit(&s, 1, 180000000LL, 35, 0, 100) == 1 && s.level == 75 * B / 10 * 15 / 100 && s.r[1].goal_pm == 350, "R127_FIRST_HIT_15");
    /* a full bar is exactly the next step */
    for (i = 0; i < 5000 && s.r[1].fill_pm < 1000; i++) mech_r127_tick(&s, 1, 180000000LL, 0, 100);
    CHECK(mech_r127_ratio_pm(s.level, s.r[1].ref) >= 349 && mech_r127_ratio_pm(s.level, s.r[1].ref) <= 350, "R127_BAR_ENDS_AT_THE_STEP");
    mech_r127_turned(&s, 1, 0);
    CHECK(s.r[1].goal_pm == 550 && s.r[1].fill_pm == 0, "R127_NEXT_STEP");
    /* a new form: the level stays, the bar at 0 and asleep */
    a = s.level;
    CHECK(mech_r127_see(&s, 1, 453, 15 * B) == 1 && s.level == a && !s.r[1].awake && s.r[1].fill_pm == 0, "R127_NEW_FORM_RESETS");
    for (i = 0; i < 900; i++) { mech_r127_see(&s, 1, 453, 15 * B); mech_r127_tick(&s, 1, 180000000LL, 0, 100); }
    CHECK(s.level == a, "R127_NEW_FORM_WAITS_FOR_A_HIT");
    CHECK(mech_r127_hit(&s, 1, 180000000LL, 35, 0, 100) == 1 && s.level == a, "R127_NEW_FORM_WAKES_NO_DROP");
    for (i = 0; i < 180; i++) mech_r127_tick(&s, 1, 180000000LL, 0, 100);
    CHECK(s.r[1].fill_pm > 180 && s.level > a, "R127_LEARNS_THE_NEW_FORM");
    /* back to a known form and up again: nothing lost */
    i = s.r[1].fill_pm; a = s.level;
    CHECK(mech_r127_see(&s, 1, 452, 75 * B / 10) == 0 && mech_r127_see(&s, 1, 453, 15 * B) == 0 && s.r[1].fill_pm == i && s.level == a, "R127_KNOWN_FORM_KEEPS");
    /* a power-up inside the form: no reset, the reference follows slowly */
    CHECK(mech_r127_see(&s, 1, 453, 30 * B) == 0 && s.r[1].ref < 16 * B && s.r[1].awake, "R127_POWER_UP_NO_RESET");
    for (i = 0; i < 1200; i++) mech_r127_see(&s, 1, 453, 30 * B);
    CHECK(s.r[1].ref == 30 * B, "R127_REFERENCE_CATCHES_UP");
    /* a weaker new form does not reset */
    CHECK(mech_r127_see(&s, 1, 451, B) == 0 && s.r[1].awake, "R127_WEAKER_FORM_KEEPS");
    /* a beam of 30 hits, or three rivals at once: at most 100 per mille in a second */
    mech_r127_reset(&s); for (i = 1; i < 4; i++) { mech_r127_see(&s, i, 10 + i, 10 * B); mech_r127_hit(&s, i, B, 0, 0, 100); }
    for (i = 0; i < 90; i++) mech_r127_hit(&s, 1 + i % 3, B, 90, 0, 100);
    CHECK(s.r[1].fill_pm + s.r[2].fill_pm + s.r[3].fill_pm == 100, "R127_MANY_HITS_ONE_CAP");
    /* one level for all; a change of target does not move it, and each bar is remembered */
    a = s.level; i = s.r[1].fill_pm; mech_r127_tick(&s, 2, B, 0, 100); mech_r127_tick(&s, 1, B, 0, 100);
    CHECK(s.level >= a && s.r[1].fill_pm >= i, "R127_BARS_PER_RIVAL");
    b = mech_r127_target(&s, B, 10 * B, 0);
    CHECK(b == s.level && mech_r127_target(&s, B, B / 2, 0) == B, "R127_TOP_AND_FLOOR");
    s.level = 1000 * B; CHECK(mech_r127_target(&s, B, 10 * B, 0) == 15 * B && mech_r127_target(&s, B, 10 * B, 1) == 19 * B, "R127_TOPS_150_190");
    /* Serious: no jump, about 86 % of the way in 6 s */
    a = 110 * B; for (i = 0; i < 180; i++) { b = mech_r127_smooth(a, 220 * B, MECH_R127_UP_TAU, MECH_R127_DOWN_TAU); if (b - a > 2 * B) break; a = b; }
    CHECK(i == 180 && a > 200 * B && a < 210 * B, "R127_SERIOUS_IS_SMOOTH");
    /* huge powers, bad input */
    mech_r127_reset(&s); mech_r127_see(&s, 0, 1, MECH_R124_POW_MAX); mech_r127_hit(&s, 0, B, 90, 0, 10);
    for (i = 0, ok = 1; i < 20000; i++) { a = s.level; mech_r127_tick(&s, 0, B, 1, 10); if (s.level < a || s.level < 0) ok = 0; if (s.r[0].fill_pm >= 1000) mech_r127_turned(&s, 0, 1); }
    CHECK(ok, "R127_HUGE_POWER_NEVER_WRAPS");
    CHECK(mech_r127_see(&s, 99, 1, 5) == 0 && mech_r127_hit(&s, -1, 5, 5, 0, 5) == 0 && mech_r127_hit(0, 0, 5, 5, 0, 5) == 0, "R127_BAD_INPUT");
    /* 1. the duels */
    {
        static const long long even[] = { 110 * B }, base[] = { 150000000LL, 7500000000LL, 15 * B, 60 * B, 250 * B },
                               ssj[] = { 7500000000LL, 15 * B, 60 * B, 250 * B }, strong[] = { 5500 * B }, frz[] = { 110 * B, 220 * B, 440 * B };
        int e;
        e = scen("same power (110B vs 110B)", 110 * B, even, 1, 0); (void)e;
        scen("110B vs 110B, x2 every 40 s", 110 * B, frz, 3, 40);
        scen("180M vs 7.5B (Goku U.18 SSJ)", 180000000LL, ssj, 1, 0);
        scen("180M vs 7.5B, a form every 40 s", 180000000LL, ssj, 4, 40);
        scen("180M vs base Goku, form every 35 s", 180000000LL, base, 5, 35);
        scen("110B vs 5.5T", 110 * B, strong, 1, 0);
    }
    printf("%d passed, %d failed\n", g_pass, g_fail);
    return g_fail != 0;
}
