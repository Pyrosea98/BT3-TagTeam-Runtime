#!/usr/bin/env python3
"""Round 127: Goku (U.18)'s forms inside the real CPU brain (stub state of test_phase3_cpu_brain.py)."""
from pathlib import Path
import subprocess, sys, tempfile
sys.path.insert(0, str(Path(__file__).resolve().parents[1] / 'tag_tournament'))
import test_phase3_cpu_brain as T
H = T.HEAD
def sub(a, b):
    global H
    assert H.count(a) == 1, a
    H = H.replace(a, b)
D = 'static int kPct, kStam = 100000, kDrain = 1, kCan = 1, kLock[1024], kFam;\n'
sub('s32 BtlAct_CanTransform(BtlActJChr *c, s32 k, s32 a, s32 b) { (void)c; (void)k; (void)a; (void)b; return 0; }',
    D + 'static int kSlot(int ch, int k) { if (k > 3) return ch == 451 && k == 4 ? 456 : 255; /* round 211: the one of R3 */ static const int b[4] = {455,452,453,454}, f[4] = {452,453,454,451}, s[4] = {453,454,456,451}; return ch == 451 ? b[k] : ch == 455 ? f[k] : ch == 452 ? s[k] : 255; }\n'
    's32 BtlAct_CanTransform(BtlActJChr *c, s32 k, s32 a, s32 b) { (void)b; return kCan && kSlot(members[c->player].chara, k) != 255 && (!a || gauges[c->player].blast >= 100000); }')
sub('s32 BtlParam_GetSlotId(BtlActJChr *c, s32 k) { (void)c; (void)k; return 255; }', 's32 BtlParam_GetSlotId(BtlActJChr *c, s32 k) { return kSlot(members[c->player].chara, k); }')
sub('s32 BtlParam_GetSlotCost(BtlActJChr *c, s32 k) { (void)c; (void)k; return 0; }', 's32 BtlParam_GetSlotCost(BtlActJChr *c, s32 k) { int d = kSlot(members[c->player].chara, k); return d == 451 ? 0 : 100000; }')
sub('int Port_IsFormExhausted(int c) { (void)c; return 0; }', 'int Port_IsFormExhausted(int c) { return c >= 0 && c < 1024 && kLock[c]; }')
sub('long long Port_CharaPowerValue(int c, int k) { (void)k; return 1000 + c; }',
    'static long long kRiv = 6000000000LL;\nlong long Port_CharaPowerValue(int c, int k) { (void)k; return c == 451 ? 150000000LL : c == 455 ? 15000000000LL : c == 452 ? 7500000000LL : c == 453 ? 15000000000LL : c == 454 ? 60000000000LL : c == 456 ? 250000000000LL : kRiv; }\nint Port_Beta8TransformCostume(int a, int b, int c) { (void)a; (void)c; return b; }\nint Port_ModelBroken(int a, int b) { (void)a; (void)b; return 0; }\nint Port_KaiokenFormPct(int a) { return members[a].chara == 455 ? kPct : 0; }')
sub('int Port_FormStaminaOf(int a) { (void)a; return -1; }', 'int Port_FormStaminaOf(int a) { return a == 0 ? kStam : 100000; }')
sub('int Port_FormDrainActive(int a) { (void)a; return 0; }', 'int Port_FormDrainActive(int a) { return a == 0 && members[0].chara != 451; }')
S = T.FOOT[:T.FOOT.index('static unsigned word(')]
M = r"""
static int ask(int chara, int stam, int secs) { int t, r = -1; setup(2); state = 3; frame += 1000; members[0].chara = chara; members[1].chara = 9; kStam = stam; pos[1][0] = 60; gauges[1].health = 100000; gauges[0].health = 80000;
    for (t = 0; t < secs * 30 && r < 0; t++) { frame++; sCpuTactics[0].age++; r = Port_CpuTransformSlot(&actors[0]); } return r; }
int main(void) {
    int r;
    kPct = 50; assert(ct_battle_power(0, 451, 0) == 150000000LL); setup(2); members[0].chara = 455;
    assert(ct_battle_power(0, 455, 0) == 7500000000LL); kPct = 100; assert(ct_battle_power(0, 455, 0) == 15000000000LL); kPct = 50;
    /* at 6B the rival is 80 % of the Kaioken's x50 ... and at 7B he is a match: on to SSJ or above */
    kRiv = 7000000000LL; r = ask(455, 90000, 20); assert(r >= 0 && r <= 2); { kRiv = 1000000000000LL; r = ask(451, 90000, 20); assert(r == 4); kRiv = 7000000000LL; r = ask(455, 90000, 20); } printf("PASS 127g: from the Kaioken at x50 he goes on (slot %d) against his equal\n", r);
    /* tired, the SSJ before the collapse, whatever the rival */
    kRiv = 1000000000LL; r = ask(455, 50000, 3); assert(r == 0); r = ask(455, 90000, 3); assert(r != 0);
    kLock[452] = 1; r = ask(455, 50000, 1); assert(r != 0); kLock[452] = 0; printf("PASS 127h: at 50%% stamina he takes the SSJ\n");
    /* the stock: kept while the rival is a match, free when he is not */
    setup(2); members[0].chara = 451; members[1].chara = 9; kRiv = 180000000LL; assert(ct_r127_save_stock(0, 451, 0, 100000) == 1 && ct_r127_save_stock(0, 451, 0, 300000) == 0 && ct_r127_save_stock(0, 452, 0, 0) == 0);
    kRiv = 1000000LL; assert(ct_r127_save_stock(0, 451, 0, 100000) == 0);
    /* a rival who never stops hitting up close: in base he does not wait for ever; the others keep waiting */
    { int t, k, got[2]; kRiv = 7000000000LL; for (k = 0; k < 2; k++) { setup(2); state = 3; frame += 1000; members[0].chara = k ? 452 : 451; members[1].chara = 9; kStam = 100000; pos[1][0] = 5; gauges[0].health = 80000; got[k] = -1;
        for (t = 0; t < 600 && got[k] < 0; t++) { frame++; sCpuTactics[0].age++; sCtB[0].sensed = 1; sCtB[0].d = 5; sCtB[0].eAct = 0x106; if (Port_CpuTransformSlot(&actors[0]) >= 0) got[k] = t; } }
      assert(got[0] > 15 && got[0] < 100 && got[1] < 0); /* round 211: a second, not five, against one 46 times stronger */ printf("PASS 127i: under pressure he transforms after %d ticks; SSJ keeps the old rule\n", got[0]); }
    return 0;
}
"""
def main():
    with tempfile.TemporaryDirectory() as td:
        p = Path(td)
        (p / 't.c').write_text(H + T.SRC + S + M, encoding='utf-8')
        r = subprocess.run(['gcc', '-fsanitize=address,undefined', '-fno-omit-frame-pointer', '-std=gnu11', '-w', '-O1', '-I' + str(T.INC), str(p / 't.c'), '-lm', '-o', str(p / 't')], capture_output=True, text=True)
        if r.returncode:
            print('FAIL'); print(r.stderr[-3000:]); return 1
        r = subprocess.run([str(p / 't')], capture_output=True, text=True, cwd=td, timeout=60)
        print(r.stdout.strip())
        if r.returncode or 'runtime error' in r.stderr:
            print('FAIL'); print(r.stderr[-2500:]); return 1
    return 0

if __name__ == '__main__':
    sys.exit(main())
