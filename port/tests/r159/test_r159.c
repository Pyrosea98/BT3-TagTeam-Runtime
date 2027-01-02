/* Round 159: the limiter and the healing on transforming (mech_r159.h). */
#include <stdio.h>
#include "mech_r159.h"
static int bad;
#define CK(c, ...) do { if (!(c)) { bad++; printf("FAIL " __VA_ARGS__); printf("\n"); } } while (0)
int main(void) {
    MechR159Lim s; MechR159Heal h; int i, n, b;
    mech_r159_lim_reset(&s); n = 0;
    for (i = 10; i <= 150; i++) n += mech_r159_lim_tick(&s, i, 0);
    CK(n == 5 && s.seals == 5 && s.mood == 0, "five seals, %d", n);
    CK(mech_r159_seals(34, 0) == 0 && mech_r159_seals(110, 0) == 4 && mech_r159_seals(110, 1) == 3 && mech_r159_seals(150, 1) == 5, "steps");
    mech_r159_lim_reset(&s); mech_r159_lim_tick(&s, 40, 0); CK(s.strike == 300 && s.mood == 1 && (mech_r159_lim_pack(&s) & 127) == (1 | 1 << 3 | 1 << 5 | 1 << 6), "broken");
    CK(mech_r159_strike(&s, 0, 0) == 100 && mech_r159_strike(&s, 1, 0) == 125 && mech_r159_strike(&s, 1, 0) == 100, "one heavy blow");
    mech_r159_lim_tick(&s, 60, 0); CK(s.strike == 0 && s.seals == 2, "eight seconds between two");
    for (i = 0; i < 240; i++) mech_r159_lim_tick(&s, 60, 0);
    CK(!mech_r159_lim_tick(&s, 20, 0) && s.seals == 0, "the rival went up"); CK(mech_r159_lim_tick(&s, 60, 1) && mech_r159_strike(&s, 1, 1) == 135 && s.mood == 2, "serious");
    for (i = 0, mech_r159_lim_tick(&s, 10, 0), mech_r159_lim_reset(&s), mech_r159_lim_tick(&s, 40, 0); i < 300; i++) mech_r159_lim_tick(&s, 40, 0);
    CK(mech_r159_strike(&s, 1, 0) == 100, "ten seconds to use it");
    if (!bad) puts("PASS 159A limiter");
#define T(f, up, hp) mech_r159_heal_tick(&h, f, up, 1, 0, hp, 100000)
#define PASS(k) for (i = 0; i < (k); i++) CK(mech_r159_heal_tick(&h, h.now, 0, 1, 0, 100, 100000) == 0, "quiet")
    mech_r159_heal_start(&h, 900); CK(T(900, 1, 100) == 0, "the first form");
    CK(T(901, 1, 50000) == 10000, "10 %%"); CK(T(902, 1, 50000) == 0, "8 s"); PASS(240); CK(T(900, 0, 50000) == 0 && T(901, 1, 50000) == 0 && T(902, 1, 50000) == 0, "no second time");
    CK(T(903, 1, 95000) == 5000, "not past the top"); PASS(240); CK(T(904, 1, 50000) == 10000, "third"); PASS(240); CK(T(905, 1, 50000) == 0, "30 %% a fight");
    mech_r159_heal_start(&h, 1); mech_r159_heal_tick(&h, 1, 0, 1, 1, 100, 1000); CK(T(2, 1, 100) == 0, "the form gave way"); PASS(160); CK(T(3, 1, 100) == 10000, "later");
    mech_r159_heal_start(&h, 1); CK(mech_r159_heal_tick(&h, 2, 1, 0, 0, 100, 1000) == 0 && T(3, 0, 100) == 0 && T(4, 1, 0) == 0, "not allowed, not stronger, fallen");
    b = 0; mech_r159_heal_start(&h, 1); for (n = 2; n < 90; n++) { b += T(n, 1, 100); PASS(300); } CK(b == 30000 && h.n == MECH_R159_FORMS, "many forms");
    if (!bad) puts("PASS 159B healing on transforming");
    printf(bad ? "FAIL r159 %d\n" : "r159 ok %d\n", bad); return bad != 0;
}
