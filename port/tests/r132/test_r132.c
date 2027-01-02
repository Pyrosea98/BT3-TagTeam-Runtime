/* Round 132: the styles, who plays what in a pair, the rival's draw, and the formulas the trainer (Python) must repeat. */
#include <stdio.h>
#include <limits.h>
#include <stdlib.h>
#include <string.h>
#include "ai_r132.h"
#include "ai_r126.h"
static int bad, checks;
#define C(x, m) do { checks++; if (!(x)) { bad++; printf("FAIL %s\n", m); } } while (0)
static AiL129Table T;
static int tv(const uint8_t *a, const uint8_t *b) { int i, x = 0, y = 0, s = 0; for (i = 0; i < 8; i++) { x += a[i]; y += b[i]; } for (i = 0; i < 8; i++) s += abs(a[i] * y - b[i] * x); return s * 500 / (x * y); }
int main(int argc, char **argv) {
    int i, j, k, w[8]; AiR129In in; AiR132Rivals r;
    if (argc > 1) { /* cells after a list of tries from stdin, for test_trainer.py */
        int a, c, s, d, o, v; AiR126Sprt sp;
        if (argv[1][0] == 's') { ai_r126_sprt_init(&sp, 30, 40, 80, 600, 768, -768); while (scanf("%d", &v) == 1) { ai_r126_sprt_add(&sp, v); printf("%d\n", (int)ai_r126_sprt_verdict(&sp)); } return 0; }
        while (scanf("%d %d %d %d %d %d", &a, &c, &s, &d, &o, &v) == 6) ai_l129_learn(&T, a, c, s, d, o, v);
        for (a = 0; a < 4; a++) for (s = 0; s < 6; s++) for (d = 0; d < 3; d++) for (o = 0; o < 8; o++) if (T.arch[a][s][d][o].n) { int q[8]; ai_l129_pack(q, 0, a, s, d, o, T.arch[a][s][d][o]); printf("c %d %d %d %d %d %d %d %d\n", q[0], q[1], q[2], q[3], q[4], q[5], q[6], q[7]); }
        for (a = 0; a < AI_L129_CHARAS; a++) for (d = 0; d < 3; d++) for (o = 0; o < 8; o++) if (T.chara[a][d][o].n) { int q[8]; ai_l129_pack(q, 1, a, 0, d, o, T.chara[a][d][o]); printf("c %d %d %d %d %d %d %d %d\n", q[0], q[1], q[2], q[3], q[4], q[5], q[6], q[7]); }
        return 0;
    }
    memset(&in, 0, sizeof in); in.super_ready = in.ki_ok = 1;
    for (i = 0; i < AI_R132_STYLES; i++) for (j = -1; j < 7; j++) {
        in.state = j; ai_r132_style(i, &in, 1, 0, 0, w); C(!w[0] && !w[1] && !w[2] && !w[3] && !w[4] && w[5] + w[6] + w[7] > 0, "mid range: only what exists");
        ai_r132_style(i, &in, 0, 0, 0, w); for (k = 0; k < 8; k++) C(w[k] >= 0 && w[k] <= 100, "weights"); C(ai_r129_draw(w, 12345) >= 0, "something to do");
    }
    in.super_ready = in.ki_ok = 0; in.giant_rival = 1; in.state = 1;
    for (i = 0; i < 6; i++) { ai_r132_style(i, &in, 0, 1, 1, w); C(!w[2] && !w[3] && !w[4] && !w[5] && !w[6] && !w[7], "never what cannot be done"); }
    for (i = 0; i < 6; i++) for (j = 0; j < i; j++) { int s = 0; for (k = 0; k < 12; k++) s += tv(AI_R132_STYLE_WEIGHTS[i][k / 6][k % 6], AI_R132_STYLE_WEIGHTS[j][k / 6][k % 6]); C(s / 12 >= 150, "six different styles"); }
    ai_r132_style(99, &in, 0, 0, 0, w); ai_r132_style(0, 0, 0, 0, 0, w);
    /* pairs */
    for (i = 0; i < 2; i++) { int c = i ? 2 : 0;
        C(ai_r132_side_mode(1, 1, 0, c, c) == 3 && ai_r132_side_mode(1, 0, 0, c, c) == c && ai_r132_side_mode(2, 1, 0, c, c) == c && ai_r132_side_mode(2, 0, 0, c, c) == 3, "against the champion the sides switch");
        C(ai_r132_side_mode(1, 1, 0, 13, c) == 3 && ai_r132_side_mode(2, 1, 0, 13, c) == c && ai_r132_side_mode(1, 0, 0, 13, c) == 13 && ai_r132_side_mode(2, 0, 0, 13, c) == 13, "against a style only the measured one changes");
        C(ai_r132_side_mode(1, 1, 1, 13, c) == 1 && ai_r132_side_mode(1, 0, 1, 13, c) == 13 && ai_r132_side_mode(2, 1, 1, 13, c) == 13 && ai_r132_side_mode(2, 0, 1, 13, c) == 1, "training");
    }
    for (i = 0; i < 2; i++) for (j = 0; j < 2; j++) for (k = 0; k < 4; k++) C(ai_r132_side_mode(1 + i, j, 0, k * 10, 0) != 1, "what is still learning is never measured");
    /* the draw */
    r.n = 0; for (i = -5; i < 40; i++) ai_r132_rival_add(&r, i, 1); C(r.n == 2 + 6 + 8, "only rivals that exist");
    r.n = 0; ai_r132_rival_add(&r, 10, 30); ai_r132_rival_add(&r, 0, 70); ai_r132_rival_add(&r, 11, 0); ai_r132_rival_add(&r, 12, -4);
    for (i = j = 0; i < 1000; i++) { k = ai_r132_rival_pick(&r, i, 2); C(k == 10 || k == 0, "one of them"); j += k == 10; } C(j == 300, "by weight");
    C(ai_r132_rival_pick(0, 5, 2) == 2 && ai_r132_rival_pick(&r, INT_MIN, 2) == 2, "nobody: the champion"); r.n = 0; C(ai_r132_rival_pick(&r, 5, 0) == 0, "empty"); ai_r132_rival_add(0, 1, 1);
    r.n = 0; for (i = 0; i < 60; i++) ai_r132_rival_add(&r, 10, INT_MAX); C(r.n == AI_R132_RIVALS && ai_r132_rival_pick(&r, INT_MAX, 0) == 10, "bounds");
    printf("%s r132: %d checks, %d failed\n", bad ? "FAIL" : "PASS", checks, bad); return bad != 0;
}
