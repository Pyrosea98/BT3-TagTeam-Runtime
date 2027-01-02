#!/usr/bin/env python3
"""Round 133 inside the real brain (stub state of test_brain_r129.py): each block, the switches, what is learnt, the trainer's sums."""
from pathlib import Path
import sys, tempfile
sys.path.insert(0, str(Path(__file__).resolve().parents[1] / 'r129'))
import test_brain_r129 as B
M = B.M[:B.M.index('int main(void)')] + r"""
static void put(int a, int st, int d) { int k; frame += 200; open_fight(st, d); sCtB[0].reactKind = 0; sCtB[0].tagCd = sCtB[0].maxPowerCd = sCtB[0].holdUntil = 0; sR126Run[0] = 0; acts[0] = 0; acts[1] = a; sCtB[0].eAct = a;
    for (k = 0; k < 4; k++) sCtB[0].histAct[k] = 0; ai_r133_tac_reset(&sR133T[0]); sR133Prev[0] = sR133Due[0] = 0; sR133Next[0] = frame + 9999; sR133Down[0] = 0; for (k = 0; k < 47; k++) sR133Streak[0][k] = 0; }
static int run(int a, int d, int n) { int r = 0; put(a, a, d); while (n-- > 0) { frame++; r += ct_r133_tick(0, &actors[0], &gauges[0], BtlMember_GetActive(&actors[0])); } return r; }
static long long used(int lo, int hi) { long long s = 0; int k; for (k = lo; k <= hi; k++) s += sR133T[0].stats[k].tries; return s; }
int main(void) {
    int i, n; long long s; { extern char *getenv(const char *); extern int chdir(const char *); assert(!chdir(getenv("R133_DIR"))); } setup(2); state = 3; frame += 1000; open_fight(0, 8); gauges[0].ki = gauges[1].ki = 90000; gauges[0].kiMax = gauges[1].kiMax = 100000;
    remove("bt3_cpu_tactics_r133.txt"); sCtB[0].r28At = 0; ct_r133_assign(0); assert(sR133Mask[0] == 14); r133_all = 1; /* the exam left punish and tag off */ ct_r133_assign(0); assert(sR133Mask[0] == 31);
    /* a far beam: it is answered (P5), after a human delay */
    for (i = 0, s = 0, n = 0; i < 300; i++) { run(0x107, 40, 5); assert(!used(0, 46)); n += run(0x107, 40, 24) > 0; s += used(11, 14) + used(15, 16); } assert(s > 60); printf("PASS 133A: a far technique answered %lld of 300 times, never within 5 ticks\n", s);
    /* a charged smash from mid range (D3) */
    for (i = 0, s = 0; i < 300; i++) { run(0x4D, 14, 20); s += used(17, 20); } assert(s > 60); printf("PASS 133B: a charged smash avoided %lld of 300\n", s);
    /* tricks in neutral: some, not always, and they end */
    for (i = 0, s = 0; i < 600; i++) { put(0, 0, 11); sR133Next[0] = 0; for (n = 0; n < 90; n++) { frame++; ct_r133_tick(0, &actors[0], &gauges[0], BtlMember_GetActive(&actors[0])); } assert(!sR133T[0].seq_active || sR133T[0].seq_total_ticks < 71); s += used(23, 33) + used(44, 46); } assert(s > 20 && s < 900); printf("PASS 133C: %lld tricks in 600 neutral stretches of 3 s\n", s);
    /* on the floor: several plans, not one */
    { int k, kinds2 = 0, top = 0, tot = 0; for (k = 0; k < 9; k++) sR133Tal[48 + k][0] = 0; for (i = 0; i < 300; i++) { gauges[0].ki = 25000 + i % 4 * 22000; run(0xD8, 12 + i % 5 * 7, 30); for (k = 0; k < 4; k++) if (sR133Try[0][k].at) ct_r133_end(0, &sR133Try[0][k]); } for (k = 0; k < 9; k++) { int c = sR133Tal[48 + k][0]; tot += c; kinds2 += c > 0; if (c > top) top = c; } assert(tot > 100 && kinds2 >= 3 && top * 100 < tot * 80); printf("PASS 133D: rival down: %d plans of %d kinds, the most used %d%%\n", tot, kinds2, top * 100 / tot); }
    /* the switches */
    sR133Mask[0] = 0; assert(!run(0x107, 40, 60) && !run(0, 11, 200) && !run(0xD8, 25, 40)); sR133Mask[0] = 31; assert(ct_r133_b1_ok(0, &actors[0], 5) >= 0); puts("PASS 133E: switched off it does nothing");
    /* the control group: a tactic that gives more than not using it rises, one that costs falls, and it is saved */
    { AiR133CtxKey k = { 1, 0, 0, 2, 2, 0, 5 }; int j; for (j = 0; j < 200; j++) { int dn; for (dn = 0; dn < 2; dn++) { CtR133Try *t = &sR133Try[0][0]; ct_r133_begin(0, 27, dn, &k); for (n = 0; n < 4; n++) if (sR133Try[0][n].at) t = &sR133Try[0][n]; sCtB[0].stDealt += dn ? 120 : 10; ct_r133_end(0, t); ct_r133_begin(0, 28, dn, &k); for (n = 0; n < 4; n++) if (sR133Try[0][n].at) t = &sR133Try[0][n]; sCtTakenK[0][0] += dn ? 120 : 10; ct_r133_end(0, t); } }
      assert(ai_r133_ctx_predict(&sR133M, 27, &k) >= 7 && ai_r133_ctx_predict(&sR133M, 28, &k) <= -7); ct_r133_save(); sR133Loaded = 0; ai_r133_ctx_model_reset(&sR133M); ct_r133_load(); assert(ai_r133_ctx_predict(&sR133M, 27, &k) >= 7 && ai_r133_ctx_predict(&sR133M, 28, &k) <= -7); printf("PASS 133F: learnt against its control group (+%d, %d), saved and read back\n", ai_r133_ctx_predict(&sR133M, 27, &k), ai_r133_ctx_predict(&sR133M, 28, &k)); }
    /* the trainer does the same sums */
    { FILE *f = fopen("diary.txt", "w"); unsigned x = 7; remove("bt3_cpu_tactics_r133.txt"); sR133Loaded = 1; ai_r133_ctx_model_reset(&sR133M); ai_r133_ctx_zero(sR133Ctl, sizeof sR133Ctl); ai_r133_ctx_zero(sR133Tal, sizeof sR133Tal);
      for (i = 0; i < 6000; i++) { AiR133CtxKey k; int rl, dn, r; CtR133Try t; x = x * 1103515245u + 12345u; rl = (x >> 8) % 47; dn = (x >> 16) & 1; k.arch = (x >> 5) % 4; k.rstate = (x >> 9) % 6; k.dist_band = (x >> 11) % 3; k.ki_band = (x >> 13) % 3; k.hp_band = (x >> 15) % 3; k.habit = (x >> 17) % 4; k.chara_id = (x >> 19) % 9; x = x * 1103515245u + 12345u; r = (int)((x >> 7) % 401) - 200;
        t.at = 1; t.rule = rl; t.done = dn; t.key = k; t.dealt = sCtB[0].stDealt; t.taken = sCtTakenK[0][0] + sCtTakenK[0][1] + sCtTakenK[0][2]; if (r > 0) sCtB[0].stDealt += r; else sCtTakenK[0][0] -= r; ct_r133_end(0, &t); fprintf(f, "%d %d %d %d %d %d %d %d %d %d\n", rl, dn, k.arch, k.rstate, k.dist_band, k.ki_band, k.hp_band, k.habit, k.chara_id, r); }
      fclose(f); sR133Dirty = 1; ct_r133_save(); }
    /* pairs: one side with the block, the other without, then the other way round */
    { int a0, a1; kAuto = 1; setv("cpu_r133_exam", 3); for (n = 1; n < 3; n++) { kPhase = n; ct_r133_assign(0); ct_r133_assign(1); if (n == 1) { a0 = sR133Mask[0]; a1 = sR133Mask[1]; assert((a0 == 4 && a1 == 0) || (a0 == 0 && a1 == 4)); } else assert(sR133Mask[0] == a1 && sR133Mask[1] == a0); } setv("cpu_r133_exam", 0); kPhase = 0; puts("PASS 133G: the exam changes sides in the repeat"); }
    { FILE *f = fopen("rep.txt", "w"); ct_r133_report(f); fclose(f); }
    return 0;
}
"""
H = B.H
B.M = M.replace('setv(', 'r133_set(')
i = H.index('int Port_Setting(')
j = H.index('{', i) + 1
B.H = H[:i] + 'static const char *r133_k; static int r133_v, r133_all; static void r133_set(const char *k, int v) { r133_k = k; r133_v = v; }\n' + H[i:j] + ' if (r133_k && r133_v && !strcmp(k, r133_k)) return r133_v; if (r133_all && (!strcmp(k, "cpu_r133_punish") || !strcmp(k, "cpu_r133_tag"))) return 1; ' + H[j:]
if __name__ == '__main__':
    import os
    d = tempfile.mkdtemp(); os.environ['R133_DIR'] = d
    r = B.main()
    if not r:
        sys.path.insert(0, str(Path(__file__).resolve().parents[2] / 'tools'))
        import entrenar as E
        t = E.Tactics()
        for line in open(d + '/diary.txt'):
            t.learn([int(x) for x in line.split()])
        c = E.Tactics(d + '/bt3_cpu_tactics_r133.txt')
        ok = t.r == c.r and t.k == c.k and t.g == c.g and t.t == c.t and len(t.r) > 900
        t.write(d + '/x.txt')
        u = E.Tactics(d + '/x.txt')
        ok = ok and (u.r, u.k, u.g, u.t) == (t.r, t.k, t.g, t.t)
        print('PASS 133H: the trainer gets the same table as the game (%d cells)' % len(t.r) if ok else 'FAIL 133H')
        r = 0 if ok else 1
    sys.exit(r)
