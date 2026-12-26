/* Round 144: the new What-If Trajes: how many each fighter has, their models, their power and Goku Black's Zenkai. */
#include <stdio.h>
#include <string.h>
#include "mod_r135_roster.h"
static int bad;
static void check(const char *n, int ok) { printf("%s %s\n", ok ? "PASS" : "FAIL", n); bad += !ok; }
int main(void) {
    static const struct { int id, n; } w[] = {{R135_ID_TURLES_WHAT_IF, 6}, {R135_ID_NAPPA_WHAT_IF, 6}, {R135_ID_GOHAN_DEL_FUTURO_WHAT_IF, 7},
        {R135_ID_BARDOCK_WHAT_IF, 8}, {R135_ID_RADITZ_WHAT_IF, 8}, {R135_ID_GOKU_BLACK_WHAT_IF, 8}, {R135_ID_SAIBAI, 7}};
    int i, c, t, ok = 1, own = 1;
    for (i = 0; i < 7; i++) if (r135_card(w[i].id)->costumes != w[i].n) { ok = 0; printf("%d: %d\n", w[i].id, r135_card(w[i].id)->costumes); }
    check("144A each fighter has the Trajes of the plan", ok);
    for (ok = 1, i = 0; i < 7; i++) for (c = w[i].id; r135_card(c) && r135_card(c)->owner == w[i].id; c++)
        for (t = 0; t < r135_card(c)->costumes; t++) {
            const R135Outfit *o = r135_outfit(c, t);
            if (o && (!o->power || !o->power[0] || o->hp <= 0 || o->file <= 0)) ok = 0;
        }
    check("144A every Traje of every form has power, health and a model", ok);
    for (t = 0; t < 8; t++) if (r135_mech_costume(R135_ID_GOKU_BLACK_WHAT_IF, t) != ((t == 1 || t == 3) ? r135_card(R135_ID_GOKU_BLACK_WHAT_IF)->mechCostume : 0)) own = 0;
    check("144B Goku Black: Zenkai Potenciado only in Trajes 2 and 4", own);
    for (ok = 1, i = 0; i < 7; i++) for (t = 0; t < w[i].n; t++) if (!r135_outfit(w[i].id, t)) ok = 0;
    check("144B the base form has every Traje", ok);
    return bad != 0;
}
