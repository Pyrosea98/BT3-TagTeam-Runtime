#!/usr/bin/env python3
"""Round 126: the timed punishes inside the real CPU brain (stub state of test_phase3_cpu_brain.py, under ASan/UBSan).

Paired auto battles at step 5 against a foe that keeps opening windows. Checks: they are scheduled, carried out and
judged; own hits, allies' and misses are told apart; only one fighter side has them in each fight and it switches in
the repeat; one figure is kept per pair; what was learnt survives a restart; off, nothing of it runs."""
from pathlib import Path
import re, subprocess, sys, tempfile
sys.path.insert(0, str(Path(__file__).resolve().parents[1] / 'tag_tournament'))
import test_phase3_cpu_brain as B

HEAD = B.HEAD
def sub(a, b):
    global HEAD
    assert HEAD.count(a) == 1, a
    HEAD = HEAD.replace(a, b)
sub('    return d;\n}\nstatic void rd', '    if (!strcmp(k, "cpu_punish_r126")) return set126;\n    if (!strcmp(k, "cpu_ladder_auto_battles")) return 5;\n    if (!strcmp(k, "cpu_tuner")) return 1; /* parked since round 129 */\n    return d;\n}\nstatic void rd')
sub('static int set_cpu_input_hold = 1,', 'static int set126 = 1, sPhase, sAuto = 1, sBy = -2;\nstatic int set_cpu_input_hold = 1,')
sub('int Port_AutoBattleRunning(void) { return 0; }', 'int Port_AutoBattleRunning(void) { return sAuto; }')
sub('int Port_AutoBattlePairPhase(void) { return 0; }', 'int Port_AutoBattlePairPhase(void) { return sPhase; }')
sub('int Port_R111LastHitBy(int v, int n) { (void)v; (void)n; return -2; }', 'int Port_R111LastHitBy(int v, int n) { (void)v; (void)n; return sBy; }')
SETUP = B.FOOT[:B.FOOT.index('static unsigned word(')]

MAIN = r"""
static unsigned rs = 12345; static int rn(int n) { rs = rs * 1103515245u + 12345u; return (int)((rs >> 16) % (unsigned)n); }
static int res(int r) { int w, q, t = 0; for (w = 0; w < AI_R126_WIN_SLOTS; w++) for (q = 1; q < AI_R126_LEARN_ACTS; q++) t += sR126Tal[w][q][r]; return t; }
static int sUsed[2];
/* one fight of 60 s; the foe (each in turn) opens windows; hitBy: -1 nobody lands, 0 own, 1 an ally */
static void fight(int hitBy) {
    int t, k, me, foe;
    setup(2); state = 3; frame += 500; sBy = -2; sUsed[0] = sUsed[1] = 0;
    for (k = 0; k < 2; k++) { gauges[k].ki = 60000; gauges[k].kiMax = 100000; camt[k] = 1 - k; }
    for (t = 0; t < 1800; t++, frame++) {
        me = (t / 120) & 1; foe = 1 - me;
        if (t % 120 == 0) { pos[me][0] = 0; pos[foe][0] = (float)(4 + rn(28)); acts[me] = acts[foe] = 0; }
        if (t % 120 == 20) acts[foe] = rn(3) == 0 ? 0x37 : 0x106;
        if (t % 120 == 50 && acts[foe] == 0x106) acts[foe] = 0;
        if (t % 120 == 80) acts[foe] = 0;
        sBy = -2; for (k = 0; k < 2; k++) if (sR126Run[k]) { sUsed[k] = 1; if (hitBy >= 0 && sR126El[k] == sR126Est[k]) { gauges[1 - k].health -= 1500; sBy = hitBy == 0 ? k : 5; } if (hitBy < 0) acts[k] = 0x70; } /* (since round 128 a blow has to begin to count as a miss) */
        if (gauges[0].health < 20000) gauges[0].health = 100000;
        if (gauges[1].health < 20000) gauges[1].health = 100000;
        gauges[0].ki = gauges[1].ki = 60000;
        Port_CpuTacticsTick();
    }
    state = 4; Port_CpuTacticsTick(); state = 3;
}
int main(void) {
    int i, a, h, n, w0, w1, q, k;
    remove("bt3_cpu_r126.txt");
    /* pairs: one side at a time, and it changes sides in the repeat */
    for (i = 0; i < 12; i++) {
        int u0, u1;
        sPhase = 1; fight(0); assert(sR126On[0] != sR126On[1]); u0 = sR126On[0]; assert(!sUsed[sR126On[0] ? 1 : 0]);
        sPhase = 2; fight(0); assert(sR126On[0] == !u0 && sR126On[1] == u0); assert(sR126Ab.n == i + 1); (void)u1;
    }
    a = res(0); h = res(1); fprintf(stderr, "tries %d landed %d ally %d blocked %d evaded %d far %d late %d interrupted %d\n", a, h, res(2), res(3), res(4), res(5), res(6), res(7)); assert(a > 30 && h * 10 >= a * 7); assert(sR97[0].cn + sR97[1].cn + sR97[2].cn == 0); /* the tuner waits */
    for (n = 0, q = 1; q < AI_R126_LEARN_ACTS; q++) for (k = 0; k < 12; k++) n += sR126Hist[q][k];
    assert(n == h);
    printf("PASS 126a: %d punishes in 24 fights, %d landed, %d pairs, util %d, cancelled %d\n", a, h, sR126Ab.n, sR126Util, sR126Cancel);
    for (q = 1; q < AI_R126_LEARN_ACTS; q++) { int t = 0; for (k = 0; k < AI_R126_WIN_SLOTS; k++) t += sR126Tal[k][q][0]; printf("  %s %d\n", kR126Act[q], t); }
    /* a restart keeps it all */
    { AiR126PunishLearn keep[4]; int nn = sR126Ab.n; long long sq = sR126Ab.sum_d2; memcpy(keep, sR126Ln, sizeof keep); memset(sR126Ln, 0, sizeof sR126Ln); memset(sR126Tal, 0, sizeof sR126Tal); sR126Loaded = 0; ct_r126_load();
      assert(!memcmp(keep, sR126Ln, sizeof keep) && sR126Ab.n == nn && sR126Ab.sum_d2 == sq && res(0) == a && res(1) == h); }
    printf("PASS 126b: what was learnt survives a restart\n");
    /* an ally's hits are not its own; misses lower the weights */
    sPhase = 0; sR126Verdict = 1; w0 = res(1); fight(1); fight(1); assert(res(1) == w0 && res(2) > 0);
    for (w0 = i = 0; i < 4; i++) for (k = 0; k < AI_R126_WIN_SLOTS; k++) for (q = 1; q < AI_R126_LEARN_ACTS; q++) w0 += sR126Ln[i].weight_q8[k][q];
    for (i = 0; i < 6; i++) fight(-1);
    for (w1 = i = 0; i < 4; i++) for (k = 0; k < AI_R126_WIN_SLOTS; k++) for (q = 1; q < AI_R126_LEARN_ACTS; q++) w1 += sR126Ln[i].weight_q8[k][q];
    assert(w1 < w0); printf("PASS 126c: allies' hits apart, misses learnt (%d -> %d)\n", w0, w1);
    /* the tuner, once the test is over: pairs, and no candidate moves more than 3 numbers */
    for (i = 0; i < 6; i++) { sPhase = 1; fight(0); sPhase = 2; fight(0); }
    for (n = i = 0; i < AI_R97_ARCH; i++) { int d = 0; n += sR126Tn[i].n; for (k = 0; k < AI_R97_P; k++) d += sR97[i].cand[k] != sR97[i].champ[k]; assert(d >= 1 && d <= 3); }
    assert(n >= 1 && n <= 24); printf("PASS 126d: the tuner compares in pairs (%d)\n", n);
    /* off, or online: nothing of it */
    sPhase = 0; set126 = 0; a = res(0); fight(0); assert(res(0) == a && !sR126On[0]); set126 = 1; net = 1; fight(0); assert(res(0) == a); net = 0;
    printf("PASS 126e: off and online, nothing runs\n");
    return 0;
}
"""

def main():
    with tempfile.TemporaryDirectory() as td:
        p = Path(td)
        (p / 't.c').write_text(HEAD + B.SRC + SETUP + MAIN, encoding='utf-8')
        r = subprocess.run(['gcc', '-fsanitize=address,undefined', '-fno-omit-frame-pointer', '-std=gnu11', '-w', '-O1', '-I' + str(B.INC), str(p / 't.c'), '-o', str(p / 't')], capture_output=True, text=True)
        if r.returncode:
            print(r.stderr[-3000:]); return 1
        r = subprocess.run([str(p / 't')], capture_output=True, text=True, cwd=td)
        print(r.stdout.strip())
        if r.returncode or 'runtime error' in r.stderr:
            print(r.stderr[-2500:]); return 1
    return 0

if __name__ == '__main__':
    sys.exit(main())
