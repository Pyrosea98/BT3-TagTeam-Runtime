/* Round 130: the pure rules (misses, training fights, what a lost test keeps, the lone fighter, stuck fights). */
#include <stdio.h>
#include "ai_r130.h"
#include "ai_r126.h"
static int ok, bad;
#define C(x, n) do { if (x) { ok++; printf("PASS 130 %s\n", n); } else { bad++; printf("FAIL 130 %s (line %d)\n", n, __LINE__); } } while (0)
static AiL129Table T, F;
static unsigned rs = 977; static int rnd(int n) { rs ^= rs << 13; rs ^= rs >> 17; rs ^= rs << 5; return (int)(rs % (unsigned)n); }
/* +-207 of noise a pair, as logged; the verdict after how many pairs. */
static int verdict(int mean, int *pairs) {
    AiR126Sprt s; int v = 0, i; ai_r126_sprt_init(&s, 30, 40, 80, 600, 768, -768);
    while (!v) { int d = 0; for (i = 0; i < 12; i++) d += rnd(1000) - 500; ai_r126_sprt_add(&s, mean + d * 207 / 1000); v = (int)ai_r126_sprt_verdict(&s); }
    *pairs = s.n; return v;
}
int main(void) {
    int i, j, k, b[8], w[8]; AiR130Miss m;
    C(ai_r130_reward(1, 0, 0) == -24 && ai_r130_reward(7, 0, 0) == 0 && ai_r130_reward(1, 50, 0) == ai_l129_reward(50, 0) && ai_r130_reward(6, 0, 900) == -320, "a miss costs, a step aside does not");
    ai_l129_zero(&m, sizeof m); for (i = 0; i < 8; i++) b[i] = 50;
    ai_r130_miss_add(&m, 1, 0); ai_r130_miss_add(&m, 1, 0); ai_r130_miss_odds(&m, 1, 1, 0, b); C(b[1] == 50 && b[5] == 50, "two misses are chance");
    for (i = 0; i < 4; i++) ai_r130_miss_add(&m, 1, 0);
    ai_r130_miss_odds(&m, 1, 1, 0, b); C(b[1] == 6 && b[5] > 50 && b[6] > 50 && b[4] > 50 && b[2] == 50, "six: something else");
    for (i = 0; i < 8; i++) b[i] = i == 1 ? 3 : 0;
    ai_r130_miss_odds(&m, 0, 0, 1, b); C(b[1] == 1 && !b[4] && !b[5] && !b[6], "never without a way out, never what cannot be done");
    ai_r130_miss_add(&m, 1, 40); C(m.n[1] == 0, "one lands: trusted again");
    ai_r130_miss_add(&m, 9, 0); ai_r130_miss_add(0, 1, 0); for (i = 0; i < 900; i++) ai_r130_miss_add(&m, 2, 0); C(m.n[2] == 200, "bounds");
    { int s[4] = { 0 }; for (i = 0; i < 5; i++) C(ai_r130_other_way(i) == 0, "a route in a row"); for (i = 5; i < 11; i++) s[ai_r130_other_way(i)]++; C(s[1] == 2 && s[2] == 2 && s[3] == 2, "technique, ki and side step in turn"); }
    for (i = 0; i < 8; i++) { w[i] = i == 3 ? 0 : 10; T.arch[1][1][0][i].n = (uint16_t)(100 + i); } T.arch[1][1][0][6].n = 2; T.arch[1][1][0][3].n = 0;
    for (i = j = 0, k = 0; i < 1000; i++) { int o = ai_r130_train(&T, 1, 1, 0, w, i); k += o >= 0; j += o == 6; } C(k == 300 && j == 300, "training: 3 in 10, the least tried, never one with no odds");
    for (i = k = 0; i < 12; i++) k += ai_r130_is_training(i); C(k == 4 && !ai_r130_is_training(0), "one pair in three trains");
    { int s = 0; for (i = 0; i < 24; i++) if (!ai_r130_is_training(i)) s += (i >> 1) & 1 ? 1 : -1; C(s == 0, "the measured pairs keep both sides even"); }
    ai_l129_zero(&T, sizeof T); T.arch[0][1][0][1].m16 = 800; T.arch[0][1][0][1].n = 200; T.chara[14][0][2].m16 = -400; T.chara[14][0][2].n = 3; F.arch[0][1][0][1].m16 = 90; F.arch[0][1][0][1].n = 50;
    { AiL129Table A = T; ai_r130_back(&A, 0, 4); C(A.arch[0][1][0][1].m16 == 400 && A.arch[0][1][0][1].n == 50 && A.chara[14][0][2].n == 0 && A.chara[14][0][2].m16 == 0, "a lost test keeps a quarter"); A = T; ai_r130_back(&A, &F, 4); C(A.arch[0][1][0][1].m16 == 90, "or what the champion knows"); }
    { AiR129Solo s = { { 0 }, { 0 } }; int a = ai_r130_solo_q8(&s, 3); s.n[3] = 10; s.won[3] = 1; j = ai_r130_solo_q8(&s, 3); C(a == 820 && j > a + 250 && j <= a + 512, "1 of 10: much stronger next time"); s.n[3] = 100; s.won[3] = 45; C(ai_r130_solo_q8(&s, 3) == a, "even: as it is"); s.won[3] = 95; C(ai_r130_solo_q8(&s, 3) == a - 300, "winning too much: weaker"); }
    C(!ai_r130_unstick(599, 7200) && ai_r130_unstick(600, 7200) == 1 && ai_r130_unstick(1200, 7200) == 2 && ai_r130_unstick(1800, 7200) == 3, "stuck: 10 s, 20 s, 30 s");
    { static const int mean[3] = { -60, 0, 60 }; int win[3] = { 0 }, lose[3] = { 0 }; long n[3] = { 0 };
      for (j = 0; j < 3; j++) { for (i = 0; i < 300; i++) { int v = verdict(mean[j], &k); win[j] += v == 1; lose[j] += v < 0; n[j] += k; } printf("  true %+d: champion %d%%, dropped %d%%, %ld pairs\n", mean[j], win[j] / 3, lose[j] / 3, n[j] / 300); }
      C(win[0] == 0 && lose[2] <= 3 && win[1] <= 18 && win[2] > 270, "the test with the noise of the real fights"); }
    printf("%d/%d\n", ok, ok + bad); return bad != 0;
}
