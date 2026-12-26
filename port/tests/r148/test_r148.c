/* Round 148: Dragon Ball Kakumei (4): Amaron and Pepino with the Kebia armour (mech_r148.h). Ways up, down and wear: tests/r145. */
#include <stdio.h>
#include <string.h>
#include "mod_kakumei.h"
#include "mech_r148.h"
static int bad;
static void check(const char *n, int ok) { printf("%s %s\n", ok ? "PASS" : "FAIL", n); bad += !ok; }
static const char *pw(int own, int tier, int t) { const R135Outfit *o = r135_outfit(r135_at(own, tier), t); return o ? o->power : "-"; }
int main(void) {
    enum { A = R135_ID_AMARON_KAKUMEI, P = R135_ID_PEPINO_KAKUMEI };
    const long long own = 15000000000000000LL, god = 100000000000000000LL;
    MechR148Kebia k;
    int i, t, n, ok = 1;
    check("148A the numbers of round 147 stay", R135_ID_DROMEL_KAKUMEI == 1246 && A == 1248);
    for (t = 0; t < 2; t++) if (strcmp(pw(A, 0, t), "100.000B") || strcmp(pw(A, 1, t), "200.000B") || strcmp(pw(A, 2, t), "280.000B") || !kak_label(A, t, 1) || !kak_label(A, t, 0)) ok = 0;
    check("148A Amaron: powers and labels of both Trajes", ok && !kak_label(A, 2, 1) && r135_card(A)->costumes == 2);
    for (ok = 1, t = 0; t < 3; t++) if (strcmp(pw(P, 0, t), "450M") || r135_outfit(P, t)->kstate != 20 || !kak_label(P, t, 1) || !kak_label(P, t, 0) || !r135_outfit(r135_at(P, 1), t) != !t || !r135_outfit(r135_at(P, 2), t) != !t) ok = 0;
    check("148B Pepino: Impulso Kebia to x20 on every Traje, the armour from Traje 2", ok && !strcmp(pw(P, 2, 1), "15.000B"));
    check("148B who wears it", kak_kebia(P) == 1 && kak_kebia(P + 1) == 2 && kak_kebia(P + 2) == 3 && !kak_kebia(A) && !kak_kebia(101) && !kak_kebia(0));
    check("148C destroyer and fury", kak_hakai(A + 1) == 15 && !kak_hakai(A) && !kak_hakai(A + 2) && r135_card(A + 2)->fury == 1 && !r135_card(A + 1)->fury && kak_passive(A + 2, 4, 50) > kak_passive(A + 1, 4, 50));
    check("148C they wear and fall", r135_wear(A + 1) == 1 && r135_wear(A + 2) == 1 && r135_wear(P + 1) == 1 && r135_wear(P + 2) == 1 && r135_down(P + 2, 1, 80) == P + 1 && r135_down(P + 2, 1, 20) == P && r135_down(A + 2, 0, 80) == A + 1);
    mech_r148_reset(&k);
    for (i = 0; i < 50; i++) mech_r148_learn(&k, MECH_R148_HEAVY, own, own / 2);
    check("148D it learns nothing from someone weaker", k.pm == 0 && mech_r148_power(&k, own) == own);
    for (n = 0; k.pm < 1000 && n < 1000; n++) mech_r148_learn(&k, MECH_R148_LIGHT, own, god);
    check("148D from a god, twice its power and no more", mech_r148_power(&k, own) == own * 2 && n > 40 && n < 120 && !mech_r148_learn(&k, 900, own, god));
    mech_r148_reset(&k);
    for (i = 0; i < 500; i++) mech_r148_learn(&k, MECH_R148_LIGHT, own, own / 10 * 13);
    check("148D and it stops once it has caught up", mech_r148_power(&k, own) >= own / 10 * 13 && mech_r148_power(&k, own) < own / 10 * 14);
    mech_r148_reset(&k);
    for (i = 1, n = 0, t = 0; i <= MECH_R148_TICKS + 100; i++) if (mech_r148_tick(&k, own, god)) { n++; t = i; }
    check("148E the core lasts 75 s and runs out once", n == 1 && t == MECH_R148_TICKS && k.over && !mech_r148_left_s(&k) && !mech_r148_learn(&k, 100, own, god));
    mech_r148_reset(&k);
    check("148E the next one is whole", mech_r148_left_s(&k) == 75 && !k.pm);
    return bad != 0;
}
