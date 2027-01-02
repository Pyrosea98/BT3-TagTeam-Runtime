/* Round 141: what 100,000 choices showed, in the rules: techniques from mid range, and less guarding without ki. */
#include <stdio.h>
#include "ai_r129.h"
#include "ai_r133_tactics.h"
static int bad;
#define C(x, n) do { if (!(x)) { printf("FAIL 141 %s\n", n); bad++; } } while (0)
static int used(int d) { /* times in 2000 that rule 21 is played on a rival's flurry with 10 % of ki */
    static AiR133TacState st; AiR133TacCfg cfg = ai_r133_tac_cfg_default(); AiR133TacIn in; AiR133TacOut o; int8_t dl[AI_R133_RULE_COUNT]; int i, n = 0;
    ai_r133_zero(dl, (int)sizeof(dl)); dl[21] = (int8_t)d; ai_r133_zero(&in, (int)sizeof(in));
    in.rival_flags = AI_R133_RS_RAPID_MELEE | AI_R133_RS_ATTACKING; in.self_flags = AI_R133_SS_FREE; in.dist_bt3 = 8; in.ki_pct = 10; in.own_hp_pct = in.rival_hp_pct = 80; in.diff = 5;
    for (i = 0; i < 2000; i++) { ai_r133_tac_reset(&st); o = ai_r133_tac_select(&st, &cfg, &in, dl, 0, (uint32_t)(i * 7919) & 0xFFFFF, (uint32_t)(i * 37) % 100u); n += o.act != AI_R133_ACT_NONE && o.rule_id == 21; }
    return n;
}
int main(void) {
    AiR129In in = { 1, 1, 1, 0, 0, 0 }; int w[AI_L129_OPTS], a, b;
    static AiL129Table t; AiL129Ask q = { 4, 1, 5, 1, 1, 2, 0, 0 }; int out[AI_L129_OPTS], o, sum = 0;
    ai_r129_mid(&in, w); C(w[6] == 12 && w[7] == 80 && w[5] == 14, "a technique from mid range has a chance");
    in.super_ready = 0; ai_r129_mid(&in, w); C(w[6] == 0, "not without one ready");
    in.super_ready = 1; ai_r129_close(&in, w); C(w[6] == 4 && w[5] == 4 && w[1] == 50, "close: ki and a technique");
    in.state = 5; ai_r129_close(&in, w); C(w[3] == 36 && w[4] == 34, "a guard is still broken with a smash or a grab");
    in.state = 1; ai_r129_mid(&in, w); /* with what was learnt on top: more than a third, not always */
    for (o = 5; o < 8; o++) { t.arch[1][1][1][o].n = 2000; t.arch[1][1][1][o].m16 = (int16_t)(o == 6 ? 1600 : 0); }
    ai_l129_weights(&q, w, 0, &t, 0, out); for (o = 0; o < AI_L129_OPTS; o++) sum += out[o];
    C(out[6] * 3 > sum && out[6] * 10 < sum * 9, "the record moves it, and it is still varied");
    C(AI_R133_RULES[21].act == AI_R133_ACT_GUARD, "rule 21 is the guard");
    a = used(0); b = used(-45); C(a > 1000 && b > 200 && b * 2 < a, "guarding a flurry without ki: less than half as often");
    C(used(-10) > b && used(-128) > 0, "and never never");
    printf("%d -> %d guards of 2000\n", a, b);
    if (!bad) printf("PASS 141 what the training showed is in the rules\n");
    return bad;
}
