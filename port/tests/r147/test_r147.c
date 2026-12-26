/* Round 147: Dragon Ball Kakumei (3): Piccolo, Krillin, Yamcha, Tenshinhan, Salaga, Doola and Dromel. Ways up, down and wear: tests/r145 (145E). */
#include <stdio.h>
#include <string.h>
#include "mod_kakumei.h"
static int bad;
static void check(const char *n, int ok) { printf("%s %s\n", ok ? "PASS" : "FAIL", n); bad += !ok; }
static const char *pw(int own, int tier, int t) { const R135Outfit *o = r135_outfit(r135_at(own, tier), t); return o ? o->power : "-"; }
int main(void) {
    static const struct { int id, trajes, forms; const char *base, *top; } w[] = {{R135_ID_PICCOLO_KAKUMEI, 3, 3, "8MM", "400B"}, {R135_ID_KRILLIN_KAKUMEI, 2, 2, "200M", "2MM"},
        {R135_ID_YAMCHA_KAKUMEI, 2, 2, "150M", "1.500M"}, {R135_ID_TENSHINHAN_KAKUMEI, 2, 2, "250M", "2.500M"}, {R135_ID_SALAGA_KAKUMEI, 2, 2, "300B", "30.000B"},
        {R135_ID_DOOLA_KAKUMEI, 2, 2, "100B", "10.000B"}, {R135_ID_DROMEL_KAKUMEI, 1, 2, "2T", "4T"}};
    int i, t, u, c, row, ok = 1, D = R135_ID_DOOLA_KAKUMEI, P = R135_ID_PICCOLO_KAKUMEI;
    for (i = 0; i < 7; i++) {
        if (r135_card(w[i].id)->costumes != w[i].trajes || r135_at(w[i].id, w[i].forms - 1) < 0 || r135_at(w[i].id, w[i].forms) >= 0) { ok = 0; printf("%d\n", w[i].id); }
        for (t = 0; t < w[i].trajes; t++) if (!kak_label(w[i].id, t, 1) || !kak_label(w[i].id, t, 0) || strcmp(pw(w[i].id, 0, t), w[i].base) || strcmp(pw(w[i].id, w[i].forms - 1, t), w[i].top)) { ok = 0; printf("%d T%d\n", w[i].id, t + 1); }
        if (kak_label(w[i].id, w[i].trajes, 1)) ok = 0;
    }
    check("147A Trajes, forms, labels and powers of the plan", ok);
    check("147A the numbers of round 146 stay", R135_ID_BEERUS_KAKUMEI == 1229 && P == 1233);
    check("147B Piccolo regenerates like a Namekian; without weights he is faster", r135_mech(P) == 22 && r135_mech(r135_at(P, 2)) == 22 && kak_passive(P, 8, 50) < 100 && kak_passive(r135_at(P, 1), 8, 50) > 100);
    for (ok = 1, c = 0; c < 2048; c++) if ((kak_burn10(c) > 0) != (c == r135_at(D, 1))) ok = 0;
    check("147C the Sacrifice burns only the life of Doola", ok && kak_burn10(r135_at(D, 1)) <= 10);
    check("147C and it hits harder, him too", kak_passive(r135_at(D, 1), 4, 50) > 110 && kak_passive(r135_at(D, 1), 7, 50) > 100 && kak_passive(D, 4, 50) == 100);
    check("147D Dromel, destroyer: the energy of destruction by his twin", r135_twin(r135_at(R135_ID_DROMEL_KAKUMEI, 1)) == 374 && r135_twin(R135_ID_DROMEL_KAKUMEI) == 373);
    for (ok = 1, i = 0; i < 7; i++) for (u = 0, t = 0; t < w[i].forms; t++) { for (row = 0; row < 16; row++) if (kak_passive(r135_at(w[i].id, t), row, 30) != 100) u = 1; if (t == w[i].forms - 1 && !u) ok = 0; }
    check("147D each fighter has a passive", ok);
    for (ok = 1, c = R135_ID_REY_SADALA_KAKUMEI; c <= R135_LAST_ID; c++) if (r135_card(c)->tier > 0 && r135_card(c)->tier == 1 && r135_card(c)->owner != P && r135_card(c)->wear == 2) { ok = 0; printf("%d no wear\n", c); }
    check("147E every form above the base of rounds 146 and 147 wears, but the one without weights", ok);
    return bad != 0;
}
