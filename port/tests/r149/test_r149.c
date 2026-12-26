/* Round 149: the guest with the wheel (mech_r149.h) and his card. */
#include <stdio.h>
#include "mod_r135_roster.h"
#include "mod_kakumei.h"
#include "mech_r149.h"
static int bad;
#define CK(c, ...) do { if (!(c)) { bad++; printf("FAIL " __VA_ARGS__); printf("\n"); } } while (0)
static const long long BASE[5] = {100000000LL, 1000000000LL, 10000000000LL, 100000000000LL, 1000000000000LL};
/* s seconds of a fight: a blow of 'kind' (or -1: they alternate) every 'gap' ticks from 'n' rivals; the second of each turn in at[] */
static int fight(MechR149 *s, long long own, long long riv, int secs, int gap, int kind, int n, int *at, int max) {
    int t, k, got = 0, les;
    for (t = 0; t < secs * 30; t++) {
        if (t % gap == 0) for (k = 0; k < n; k++) mech_r149_hit(s, kind < 0 ? (t / gap + k) % 5 : kind, own, riv);
        if (mech_r149_tick(s, own, &les)) { if (got < max) at[got] = t / 30; got++; }
    }
    return got;
}
int main(void) {
    MechR149 s;
    CK(mech_r149_soft == 3, "default step"); mech_r149_soft = 0;
    int at[64], i, k, n1, n3, prev;
    long long p, q;
    /* his card */
    { const R135Card *c = r135_card(R135_ID_GUEST_WHEEL); CK(c && c->owner == R135_ID_GUEST_WHEEL && c->costumes == 5, "card"); }
    CK(kak_wheel(R135_ID_GUEST_WHEEL) && !kak_wheel(825) && !kak_wheel(827) && !kak_wheel(R135_ID_PEPINO_KAKUMEI), "only he has it");
    for (i = 0; i < 5; i++) CK(kak_label(R135_ID_GUEST_WHEEL, i, 1) && kak_label(R135_ID_GUEST_WHEEL, i, 0), "label %d", i);
    if (!bad) puts("PASS 149A card, five costumes");
    /* the pace: the first turn at 10-20 s, the eleventh not before 3 minutes, whatever they throw at him */
    mech_r149_reset(&s); n1 = fight(&s, BASE[2], 200000000000LL, 260, 15, -1, 1, at, 64);
    CK(at[0] >= 10 && at[0] <= 20, "first turn at %d s", at[0]);
    CK(n1 >= 10 && at[10] >= 180, "eleventh turn at %d s", at[10]);
    mech_r149_reset(&s); n3 = fight(&s, BASE[2], 200000000000LL, 260, 15, -1, 3, at, 64);
    CK(n3 * 10 <= n1 * 13, "three rivals: %d turns, one: %d", n3, n1);
    mech_r149_reset(&s); CK(fight(&s, BASE[2], 200000000000LL, 60, 60, 0, 1, at, 64) >= 2, "a slow fight still turns it");
    mech_r149_reset(&s); CK(fight(&s, BASE[2], 1, 60, 100000, 0, 0, at, 64) == 0 && s.fill == 0, "nobody touches him: nothing");
    if (!bad) printf("PASS 149B pace: %d turns in 260 s, three rivals %d\n", n1, n3);
    /* the power: steps, limit, never down, never over 115 % */
    mech_r149_reset(&s); s.awake = 0; q = 200000000000LL;
    mech_r149_hit(&s, 0, BASE[2], q); CK(mech_r149_power(&s, BASE[2]) == q * 30 / 100, "30 %%");
    prev = 30;
    for (i = 1; i <= 8; i++) { s.turns = i; mech_r149_measure(&s, BASE[2]); p = mech_r149_power(&s, BASE[2]); CK(p == q / 100 * mech_r149_pct(i) && mech_r149_pct(i) > prev, "turn %d", i); prev = mech_r149_pct(i); }
    CK(prev == 115, "115 %%");
    for (i = 0; i < 5; i++) {
        mech_r149_reset(&s); q = BASE[i] * 100000; if (q > 5000000000000000000LL) q = 5000000000000000000LL;
        s.turns = 8; mech_r149_hit(&s, 0, BASE[i], q); CK(mech_r149_power(&s, BASE[i]) == BASE[i] * 80, "limit x80, costume %d", i + 1);
        s.turns = 10; mech_r149_measure(&s, BASE[i]); CK(mech_r149_power(&s, BASE[i]) == BASE[i] * 320, "limit broken, costume %d", i + 1);
        for (s.turns = 11; s.turns < 60; s.turns++) mech_r149_measure(&s, BASE[i]);
        CK(mech_r149_power(&s, BASE[i]) <= q / 100 * 115 + 115 && mech_r149_power(&s, BASE[i]) > 0, "never over 115 %%, costume %d", i + 1);
    }
    mech_r149_reset(&s); mech_r149_hit(&s, 0, BASE[4], 5000); CK(mech_r149_power(&s, BASE[4]) == BASE[4], "a weak rival: his own");
    s.power = BASE[4] * 9; s.ref = 1; mech_r149_measure(&s, BASE[4]); CK(s.power == BASE[4] * 9, "never down");
    if (!bad) puts("PASS 149C power against the rival, limit x80 and its break");
    /* what he learns */
    mech_r149_reset(&s);
    for (i = 1; i <= 3; i++) { for (k = 0; k < 30 * 40 && !mech_r149_tick(&s, BASE[0], 0); k++) if (k % 20 == 0) mech_r149_hit(&s, 3, BASE[0], BASE[1]); CK(s.known[3] == i, "level %d", i); }
    CK(mech_r149_taken(&s, 3, 1000) == 150 && mech_r149_taken(&s, 0, 1000) == 1000, "85 %% of what he knows, all of what he does not");
    s.known[4] = 3; CK(mech_r149_taken(&s, 4, 1000) == 300, "ultimates 70 %%"); CK(mech_r149_taken(&s, 3, 1) == 1 && mech_r149_taken(&s, 9, 77) == 77, "edges");
    s.saved = 0; CK(!mech_r149_survives(&s, 0, 500, 400) && !mech_r149_survives(&s, 3, 300, 400) && mech_r149_survives(&s, 3, 500, 400) && !mech_r149_survives(&s, 3, 500, 400), "stands once, only what he knows");
    CK(mech_r149_heal_pct(1) == 10 && mech_r149_heal_pct(4) == 5 && mech_r149_heal_pct(12) == 3, "heals");
    if (!bad) puts("PASS 149D five kinds, three levels, the mortal blow");
    /* his spin, and the wheel over his head: forward only, 45 degrees a turn */
    mech_r149_reset(&s); CK(mech_r149_spin(&s) && !mech_r149_spin(&s) && s.fill == 200, "spin once each 25 s");
    mech_r149_reset(&s); prev = 0;
    for (i = 0; i < 30 * 120; i++) {
        if (i % 15 == 0 && i < 30 * 100) mech_r149_hit(&s, i / 15 % 5, BASE[0], BASE[1]);
        mech_r149_tick(&s, BASE[0], 0); CK(s.angle >= prev, "wheel goes back at %d", i); CK(s.angle - prev < 6 * 256, "wheel jumps at %d", i); prev = s.angle;
    }
    CK(s.turns > 4 && s.angle >= s.turns * 45 * 256 - 256 && s.angle < (s.turns + 1) * 45 * 256, "angle %d after %d turns", s.angle / 256, s.turns);
    { MechR149 z; int b; mech_r149_reset(&z); b = mech_r149_pack(&z); CK((b & 0xFFFFFF) == 0 && !(b >> 24 & 1) && (b >> 25 & 1), "panel, fresh");
      z.known[3] = 2; z.fed[4] = 5; z.taught = 3; z.angle = 90 * 256; z.saved = 1; z.techCd = 9; b = mech_r149_pack(&z);
      CK((b >> 6 & 3) == 2 && (b >> 10 & 7) == 4 && (b >> 13 & 7) == 5 && (b >> 16 & 255) == 64 && (b >> 24 & 3) == 1, "panel, packed"); }
    { int h, g, t; /* round 151: the regeneration */
      mech_r149_reset(&s); CK(mech_r149_regen(&s, 100, 30000, 100) == 0 && mech_r149_mend(&s, 100, 30000, 100) == 0, "nothing before he adapts");
      s.turns = 1; h = 10000; g = mech_r149_mend(&s, h, 30000, 100); CK(g == 2333 && g + s.owed == 7000, "35 %% of what he lost, a third at once");
      for (h += g, t = 0; t < 90; t++) { s.calm = 0; h += mech_r149_regen(&s, h, 30000, 100); }
      CK(h == 17000 && s.owed == 0, "the rest in three seconds, blows or not");
      s.turns = 9; g = mech_r149_mend(&s, 10000, 30000, 100); CK(g + s.owed == 11000, "55 %% at the most");
      g = mech_r149_mend(&s, 30000, 30000, 100); CK(g == 0 && s.owed == 0, "never past his health");
      CK(mech_r149_mend(&s, 0, 30000, 100) == 0 && mech_r149_regen(&s, 0, 30000, 100) == 0, "the fallen stay down");
      mech_r149_reset(&s); s.turns = 8; for (h = 20000, t = 0; t < 120 + 300; t++) h += mech_r149_regen(&s, h, 30000, 100);
      CK(h == 20000 + 300 * 13, "ten calm seconds at the eighth turn: 13 %%");
      mech_r149_hit(&s, 0, 100, 100); CK(s.calm == 0 && mech_r149_regen(&s, 20000, 30000, 100) == 0, "a blow stops it");
      g = mech_r149_mend(&s, 2000000000, 2100000000, 200); CK(g > 0 && s.owed > 0 && g + s.owed <= 100000000, "big bars"); }
    mech_r149_soft = 3; mech_r149_reset(&s); CK(s.wait == 480 && mech_r149_avoid(0, 3) == 45 && mech_r149_avoid(4, 3) == 40 && mech_r149_heal_pct(1) == 4 && mech_r149_heal_pct(9) == 2, "the step he comes with");
    if (!bad) puts("PASS 149E the wheel turns with what he learns");
    printf(bad ? "FAIL r149 %d\n" : "r149 ok %d\n", bad);
    return bad != 0;
}
