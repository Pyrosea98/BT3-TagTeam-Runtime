/* Round 133: judges the exam of the blocks (cpu_r133_exam) from the "bt3: cpu r133 pair: B DIFF VARIETY" lines of any
   number of copies of the game, with the paired sequential test of ai_r133_trial.h. Usage: cat out*.txt | judge */
#include <stdio.h>
#include <string.h>
#include "ai_r133_trial.h"
int main(void) {
    static const char *const nm[7] = { "", "punish", "defense", "feints", "finish", "tag", "all" };
    static AiR133Trial tr;
    static long long s[7], q[7], w[7];
    static int n[7];
    AiR133TrCfg cfg = ai_r133_tr_cfg_default();
    char ln[1024], *p;
    int b, d, v;
    ai_r133_tr_reset(&tr);
    while (fgets(ln, sizeof ln, stdin))
        if ((p = strstr(ln, "cpu r133 pair: ")) && sscanf(p + 15, "%d %d %d", &b, &d, &v) == 3 && b >= 1 && b <= 6) {
            n[b]++; s[b] += d; q[b] += (long long)d * d; w[b] += v;
            if (b <= 5 && tr.blocks[b - 1].verdict == AI_R133_TR_CONTINUE) ai_r133_tr_add_block_pair(&tr, &cfg, b - 1, d, v);
        }
    for (b = 1; b < 7; b++) {
        long long m = n[b] ? s[b] / n[b] : 0, var = n[b] > 1 ? (q[b] - s[b] * s[b] / n[b]) / (n[b] - 1) : 0;
        static const char *const vd[4] = { "still measuring", "ACCEPTED", "rejected", "doubtful" };
        printf("%-8s %5d pairs  mean %+4lld  +-%-3d  variety %+4lld  %s\n", nm[b], n[b], m, n[b] ? ai_r133_tr_isqrt_ll(var / n[b]) : 0, n[b] ? w[b] / n[b] : 0,
               b <= 5 ? vd[tr.blocks[b - 1].verdict] : "");
    }
    return 0;
}
