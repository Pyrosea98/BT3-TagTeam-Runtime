/* Round 145: Dragon Ball Kakumei (1) and Broly (Super sagas): the cards, Ego and Instinct, the mastered Broly, the fusions. */
#include <stdio.h>
#include <string.h>
#include "mod_r135_fusion.h"
#include "mod_kakumei.h"
static int bad;
static void check(const char *n, int ok) { printf("%s %s\n", ok ? "PASS" : "FAIL", n); bad += !ok; }
static int form(int own, int twin, int fury) { int i, c; for (i = 0; (c = r135_at(own, i)) >= 0; i++) if (r135_card(c)->twin == twin && (fury < 0 || r135_card(c)->fury == fury)) return c; return -1; }
static const char *pw(int c, int t) { const R135Outfit *o = c >= 0 ? r135_outfit(c, t) : 0; return o ? o->power : "-"; }
int main(void) {
    static const struct { int id, n; } w[] = {{R135_ID_GOKU_KAKUMEI, 4}, {R135_ID_VEGETA_KAKUMEI, 5}, {R135_ID_GOHAN_KAKUMEI, 5}, {R135_ID_BROLY_KAKUMEI, 4},
        {R135_ID_BROLY_SAGAS_SUPER, 6}, {R135_ID_GOTEN_KAKUMEI, 5}, {R135_ID_TRUNKS_KAKUMEI, 5}, {R135_ID_GOTENKS_KAKUMEI, 5}};
    int V = R135_ID_VEGETA_KAKUMEI, B = R135_ID_BROLY_SAGAS_SUPER, K = R135_ID_BROLY_KAKUMEI, G = R135_ID_GOKU_KAKUMEI;
    int i, c, t, ok = 1, ui = form(V, 377, -1), ego = form(V, 425, -1), sd, ld, leg, fit = 0;
    for (i = 0; i < 8; i++) {
        if (r135_card(w[i].id)->costumes != w[i].n) { ok = 0; printf("%d: %d\n", w[i].id, r135_card(w[i].id)->costumes); }
        for (t = 0; t < w[i].n; t++) if (!r135_outfit(w[i].id, t) || !kak_label(w[i].id, t, 1) || !kak_label(w[i].id, t, 0)) ok = 0;
        if (kak_label(w[i].id, w[i].n, 1)) ok = 0;
    }
    check("145A each fighter has the Trajes of the plan, each with its label", ok);
    for (ok = 1, c = R135_TAIL_ID + 1; c <= R135_LAST_ID; c++) for (t = 0; t < r135_card(c)->costumes; t++) {
        const R135Outfit *o = r135_outfit(c, t);
        if (o && (!o->power[0] || o->hp <= 0 || o->file < 30000 || o->file >= 30900)) { ok = 0; printf("%d T%d\n", c, t + 1); }
    }
    check("145A power, health and model in every form", ok);
    check("145A nobody of before changes number", R135_TAIL_ID == 1156 && r135_card(1156)->owner == 930 && r135_at(930, r135_card(1156)->tier) == 1156);
    for (ok = 1, c = R135_FIRST_ID; c <= R135_LAST_ID; c++) if (r135_at(r135_card(c)->owner, r135_card(c)->tier) != c) ok = 0;
    check("145A every form is found by its place", ok);
    check("145A the powers asked for", !strcmp(pw(V, 0), "500M") && !strcmp(pw(ui, 3), "350.000B") && !strcmp(pw(ego, 2), "250.000B") && !strcmp(pw(form(G, 401, -1), 3), "4,8T") && !strcmp(pw(B, 5), "110MM") && !strcmp(pw(K, 1), "1.200M") );
    for (ok = ui > 0 && ego > 0, t = 0; t < 5; t++) if ((kak_ego_instinct(ui, t) == 1) != (t == 4) || (kak_ego_instinct(ego, t) == 2) != (t == 4)) ok = 0;
    check("145B Ego and Instinct: only in Traje 5, with the same power", ok && !strcmp(pw(ui, 4), pw(ego, 4)) && kak_ego_other(ui, 4) == ego && kak_ego_other(ego, 4) == ui && kak_ego_other(V, 4) < 0 && !kak_ego_pair(V, ui, 4));
    for (i = 0; i < 4; i++) if (r135_form_ok(ego, 4, ui) && r135_outfit(ego, 4)->to[i] == 226 + r135_card(ui)->tier && !r135_outfit(ego, 4)->down[i]) fit |= 1;
    for (i = 0; i < 4; i++) if (r135_outfit(ui, 4)->to[i] == 226 + r135_card(ego)->tier && r135_outfit(ui, 4)->down[i]) fit |= 2;
    check("145B from each one there is a way to the other", fit == 3);
    check("145B the Ego hits and holds, the Instinct is faster", kak_row_pct(ego, 4, 4) > 100 && kak_row_pct(ego, 4, 7) < 100 && kak_row_pct(ego, 4, 8) < 100 && kak_row_pct(ui, 4, 8) > 100 && kak_row_pct(ui, 4, 4) < 100 && kak_row_pct(ui, 3, 8) == 100 && kak_row_pct(4, 4, 4) == 100);
    for (ok = 1, i = 0; i < 2; i++) {
        c = i ? K : B; sd = form(c, 381, 1); ld = form(c, 382, 1); leg = form(c, 382, 0);
        if (sd < 0 || ld < 0 || leg < 0 || !kak_calm(sd) || !kak_calm(ld) || kak_calm(leg) || kak_calm(c) || kak_calm(form(c, 381, 0))) ok = 0;
    }
    check("145C Broly: calm rage only in the mastered forms", ok);
    check("145C Trajes 5 and 6 have no Fury", !strcmp(pw(form(B, 380, -1), 4), "-") && !strcmp(pw(form(B, 380, -1), 5), "-") && strcmp(pw(form(B, 380, -1), 3), "-"));
    for (ok = 1, i = 0; i < 5; i++) for (t = 0; t < 5; t++) {
        int out = -1, r = r135_fu_pair(R135_ID_GOTEN_KAKUMEI, i, R135_ID_TRUNKS_KAKUMEI, t, 1, &out);
        if ((r == R135_ID_GOTENKS_KAKUMEI && out == i) != (i == t)) ok = 0;
        if (r135_fu_pair(R135_ID_GOTEN_KAKUMEI, i, R135_ID_TRUNKS_WHAT_IF, t, 1, &out) >= 0) ok = 0;
    }
    check("145D Goten and Trunks fuse with the same Traje, only between them", ok);
    /* wear, step down and the way back up (the CPU uses the same ways): every form of every fighter from this round on */
    for (ok = 1, c = R135_TAIL_ID + 1; c <= R135_LAST_ID; c++) for (t = 0; t < r135_card(c)->costumes; t++) {
        const R135Card *k = r135_card(c); int hi, lo, seen = 1, j, x, own = k->owner;
        if (!r135_outfit(c, t)) continue;
        if (k->tier == 0) { if (k->wear != 2) { ok = 0; printf("%d: base with wear\n", c); } continue; }
        hi = r135_down(c, t, 80); lo = r135_down(c, t, 20);
        if (hi < 0 || !r135_form_ok(c, t, hi) || r135_card(hi)->tier >= k->tier || lo != own) { ok = 0; printf("%d T%d: falls to %d / %d\n", c, t + 1, hi, lo); }
        for (j = 0; j < 16; j++) for (x = 0; x < 16; x++) if (seen & 1 << x) {
            const R135Outfit *o = r135_outfit(r135_at(own, x), t);
            for (i = 0; o && i < 4; i++) if (o->to[i] != 255 && !o->down[i]) seen |= 1 << (o->to[i] - 226);
        }
        if (!(seen & 1 << k->tier)) { ok = 0; printf("%d T%d: no way up from its base\n", c, t + 1); }
        for (seen = 0, i = 0; i < 4; i++) if (r135_outfit(c, t)->to[i] != 255 && r135_outfit(c, t)->down[i]) seen = 1;
        if (!seen) { ok = 0; printf("%d T%d: no way down\n", c, t + 1); }
    }
    check("145E every form wears out to one below, and can be reached again from the base", ok);
    return bad != 0;
}
