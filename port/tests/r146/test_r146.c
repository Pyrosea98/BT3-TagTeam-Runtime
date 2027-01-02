/* Round 146: Dragon Ball Kakumei (2): Rey Sadala, Cabba, Caulifla, Kale, Kefla, Freezer and Beerus. The way down, the way up
   and the wear of each form are checked for every new fighter by tests/r145 (145E). */
#include <stdio.h>
#include <string.h>
#include "mod_r135_fusion.h"
#include "mod_kakumei.h"
static int bad;
static void check(const char *n, int ok) { printf("%s %s\n", ok ? "PASS" : "FAIL", n); bad += !ok; }
static const char *pw(int own, int tier, int t) { const R135Outfit *o = r135_outfit(r135_at(own, tier), t); return o ? o->power : "-"; }
int main(void) {
    static const struct { int id, trajes, forms; } w[] = {{R135_ID_REY_SADALA_KAKUMEI, 3, 2}, {R135_ID_CABBA_KAKUMEI, 3, 3}, {R135_ID_CAULIFLA_KAKUMEI, 4, 4},
        {R135_ID_KALE_KAKUMEI, 5, 4}, {R135_ID_KEFLA_KAKUMEI, 2, 4}, {R135_ID_FREEZER_KAKUMEI, 2, 4}, {R135_ID_BEERUS_KAKUMEI, 2, 4}};
    int i, t, u, c, row, ok = 1, S = R135_ID_REY_SADALA_KAKUMEI, F = R135_ID_FREEZER_KAKUMEI, B = R135_ID_BEERUS_KAKUMEI, K = R135_ID_KALE_KAKUMEI, C = R135_ID_CAULIFLA_KAKUMEI, Q = R135_ID_KEFLA_KAKUMEI;
    for (i = 0; i < 7; i++) {
        if (r135_card(w[i].id)->costumes != w[i].trajes || r135_at(w[i].id, w[i].forms - 1) < 0 || r135_at(w[i].id, w[i].forms) >= 0) { ok = 0; printf("%d\n", w[i].id); }
        for (t = 0; t < w[i].trajes; t++) if (!r135_outfit(w[i].id, t) || !kak_label(w[i].id, t, 1) || !kak_label(w[i].id, t, 0)) ok = 0;
        if (kak_label(w[i].id, w[i].trajes, 1)) ok = 0;
    }
    check("146A each fighter has the Trajes and forms of the plan, each Traje with its label", ok);
    check("146A the numbers of round 145 stay", R135_ID_GOTENKS_KAKUMEI == 1202 && S == 1208);
    check("146A the powers asked for", !strcmp(pw(S, 1, 0), "-") && !strcmp(pw(S, 1, 1), "600MM") && !strcmp(pw(S, 1, 2), "750MM") && !strcmp(pw(R135_ID_CABBA_KAKUMEI, 2, 2), "35MM") &&
        !strcmp(pw(C, 3, 0), "-") && !strcmp(pw(C, 3, 3), "160MM") && !strcmp(pw(K, 2, 0), "500B") && !strcmp(pw(K, 3, 0), "-") && !strcmp(pw(K, 3, 2), "1.000B") &&
        !strcmp(pw(Q, 0, 0), "120B") && !strcmp(pw(Q, 3, 0), "48.000B") && !strcmp(pw(F, 2, 0), "20.000B") && !strcmp(pw(F, 3, 0), "-") && !strcmp(pw(F, 3, 1), "3,5T") &&
        !strcmp(pw(B, 1, 0), "4,5T") && !strcmp(pw(B, 2, 1), "4,8T") && !strcmp(pw(B, 3, 1), "5T"));
    for (ok = 1, i = 0; i < 4; i++) for (t = 0; t < 5; t++) {
        int out = -1, r = r135_fu_pair(C, i, K, t, 2, &out);
        if ((r == Q && out == 0) != ((i == 3 && t == 3) || ((i == 0 || i == 2) && (t == 0 || t == 3))) || r135_fu_pair(C, i, K, t, 1, &out) >= 0) ok = 0;
        if (r135_fu_pair(K, t, C, i, 2, &out) != r) ok = 0;
    }
    check("146B Kefla: the two of Traje 4, and (round 174) Caulifla 1 / 3 with Kale 1 / 4, with the Potara", ok && r135_fu_has(C, 0) == 2 && r135_fu_has(C, 2) == 2 && r135_fu_has(C, 3) == 2 && r135_fu_has(K, 0) == 2 && r135_fu_has(K, 3) == 2 && !r135_fu_has(C, 1) && !r135_fu_has(K, 1) && !r135_fu_has(K, 2) && !r135_fu_has(K, 4));
    for (ok = 1, c = R135_FIRST_ID; c <= R135_LAST_ID; c++) {
        int o = r135_card(c)->owner, r = r135_card(c)->tier;
        if ((kak_hakai(c) > 0) != ((o == F && r == 3) || c == R135_ID_AMARON_KAKUMEI + 1) || (kak_dodge_every(c) > 0) != (o == B && r == 3)) ok = 0;
        if (kak_mastered(c) != (kak_calm(c) || (o == K && r > 0))) ok = 0;
    }
    check("146C the Hakai of Freezer, the dodge of Beerus and the control of Kale: only theirs", ok);
    check("146C Beerus: the Ego grows in the Ultra Ego and in Ego and Instinct", r135_mech(r135_at(B, 1)) == 425 && r135_mech(r135_at(B, 2)) == 429 && r135_mech(r135_at(B, 3)) == 425 && r135_mech(B) == 429);
    for (ok = 1, c = R135_FIRST_ID; c <= R135_LAST_ID; c++) for (row = 0; row < 16; row++) for (u = 0; u <= 100; u += 20) {
        int p = kak_passive(c, row, u);
        if (p < 80 || p > 125 || (c < S && p != 100)) { ok = 0; printf("%d row %d: %d\n", c, row, p); }
    }
    check("146D passives inside bounds, and nobody of before has one", ok && kak_passive(5, 4, 50) == 100);
    for (ok = 1, i = 0; i < 7; i++) for (u = 0, t = 0; t < w[i].forms; t++) { for (row = 0; row < 16; row++) if (kak_passive(r135_at(w[i].id, t), row, 30) != 100) u = 1; if (t == w[i].forms - 1 && !u) ok = 0; }
    check("146D each fighter has a passive", ok);
    check("146D the king holds and Cabba rises when losing", kak_passive(S, 7, 30) < kak_passive(S, 7, 90) && kak_passive(R135_ID_CABBA_KAKUMEI, 4, 30) > kak_passive(R135_ID_CABBA_KAKUMEI, 4, 90));
    return bad != 0;
}
