#!/usr/bin/env python3
"""Round 130 inside the real brain (stub state of test_brain_r129.py): misses, training pairs, stuck fights, old record."""
from pathlib import Path
import sys
sys.path.insert(0, str(Path(__file__).resolve().parents[1] / 'r129'))
import test_brain_r129 as B
M = B.M[:B.M.index('int main(void)')] + r"""
int main(void) {
    int i, k, a, b0, b1; setup(2); state = 3; frame += 1000; open_fight(0, 8); gauges[0].ki = gauges[1].ki = 90000; gauges[0].kiMax = gauges[1].kiMax = 100000;
    /* the record of round 129: kept at half weight, its test and its lone fights start again */
    { FILE *f = fopen("bt3_cpu_learn_r129.txt", "w"); int r[8]; AiL129Cell c = { 640, 100 }; ai_l129_pack(r, 0, 1, 1, 0, 1, c); fprintf(f, "BT3_L129 v1\nab 69 -511 2974119 0 1 0 1 111\nsolo 2 7 1\nc %d %d %d %d %d %d %d %d\n", r[0], r[1], r[2], r[3], r[4], r[5], r[6], r[7]); fclose(f); }
    sL129Loaded = 0; ct_l129_load(); assert(sL129A.arch[1][1][0][1].n == 50 && sL129A.arch[1][1][0][1].m16 == 320 && sL129Ab.n == 0 && sL129Distrust == 1 && !sL129Solo.n[2]);
    sL129Dirty = 1; ct_l129_save(); sL129Loaded = 0; ct_l129_load(); assert(sL129A.arch[1][1][0][1].n == 50); puts("PASS 130A: the old record at half weight, once");
    sL129Distrust = 0; ct_l129_assign(0); ct_l129_assign(1); assert(ct_l129_on(0));
    /* the option that keeps missing is left */
    many(0, 6, 400); b0 = kinds[1]; for (i = 0; i < 6; i++) ai_r130_miss_add(&sL130Miss[0], 1, 0); many(0, 6, 400); b1 = kinds[1]; assert(b1 * 2 < b0); puts("PASS 130B: six misses in a row: another option");
    ai_l129_zero(&sL130Miss[0], sizeof sL130Miss[0]);
    /* without arbiter: five routes dropped in a row and it does something else */
    sL129Mode[0] = 0; for (i = k = 0; i < 300; i++) { frame += 37; open_fight(0, 6); sCtB[0].supAt = 0; sR130RtTgt[0] = 2; for (a = 0; a < 9; a++) sR130Rt[0][a] = 6; ct_combo_pick(&actors[0], 0, 90000); k += sR130Rt[0][8] == 7; } assert(k > 60); printf("PASS 130C: %d of 300 try something else\n", k);
    for (i = k = 0; i < 300; i++) { frame += 37; open_fight(0, 6); sR130RtTgt[0] = 2; for (a = 0; a < 9; a++) sR130Rt[0][a] = 0; ct_combo_pick(&actors[0], 0, 90000); k += sR130Rt[0][8] != 0; } assert(!k);
    /* pairs: two measured, one to train with both sides learning */
    kAuto = 1; for (sL129PairSeq = 0; sL129PairSeq < 6; sL129PairSeq++) { kPhase = 1; ct_l129_assign(0); ct_l129_assign(1); if (sL129PairSeq % 3 == 2) assert(sL130Train && (sL129Mode[0] == 1 || sL129Mode[1] == 1) && !sL129Meas[0]); else assert(!sL130Train && sL129Mode[0] != sL129Mode[1] && sL129Meas[0]); }
    sL129PairSeq = 2; k = sL129Ab.n; one_fight(1, 90); one_fight(2, 90); assert(sL129Ab.n == k && sL129PairSeq == 3); one_fight(1, 90); one_fight(2, 90); assert(sL129Ab.n == k + 1); puts("PASS 130D: a training pair is not measured");
    /* training tries what is barely tried */
    { int u = 0, v = 0; sL129PairSeq = 2; kPhase = 1; ct_l129_assign(0); ct_l129_assign(1); sL129Mode[0] = 1; ai_l129_zero(&sL129A, sizeof sL129A); for (i = 0; i < 8; i++) sL129A.arch[ct_l129_arch(0)][1][0][i].n = 60; sL129A.arch[ct_l129_arch(0)][1][0][4].n = 1; many(0, 6, 400); u = kinds[4]; sL129PairSeq = 3; ct_l129_assign(0); ct_l129_assign(1); sL129Mode[0] = 1; many(0, 6, 400); v = kinds[4]; assert(u > v * 2 && u > 60); printf("PASS 130E: grabs in training %d, measured %d\n", u, v); }
    /* a stuck automatic fight */
    kAuto = 1; frame += 100; open_fight(0, 6); acts[0] = 0x108; acts[1] = 0x12F; noted_n = 0; assert(!Port_AutoBattleStalled(1)); for (i = 2, k = 0; i < 1799 && !k; i++) k = Port_AutoBattleStalled(i); assert(!k); for (; i < 2100 && !k; i++) k = Port_AutoBattleStalled(i); assert(k && noted_n >= 3); printf("PASS 130F: let go at 10 and 20 s (%d requests), ended at 30 s\n", noted_n);
    return 0;
}
"""
B.M = M
i = B.H.index('void BtlAct_Request(BtlActJChr *c, s32 id) {')
B.H = B.H[:i] + 'static int noted_n;\n' + B.H[i:].replace('{ (void)c; note(id); }', '{ (void)c; noted_n++; note(id); }', 1)
if __name__ == '__main__':
    sys.exit(B.main())
