#!/usr/bin/env python3
"""Round 128: a Blast 2 asked for in MAX POWER, inside the real CPU brain (stub state of test_phase3_cpu_brain.py)."""
from pathlib import Path
import subprocess, sys, tempfile
sys.path.insert(0, str(Path(__file__).resolve().parents[1] / 'tag_tournament'))
import test_phase3_cpu_brain as T
H = T.HEAD
def sub(a, b):
    global H
    assert H.count(a) == 1, a
    H = H.replace(a, b)
sub('s32 BtlAct_CanUseTechnique(BtlActJChr *c, s32 s) { (void)c; return s == 2 || s == 3; }', 'static int kUlt = 1;\ns32 BtlAct_CanUseTechnique(BtlActJChr *c, s32 s) { (void)c; return s == 2 || s == 3 || (s == 4 && kUlt); }')
sub('void BtlAct_SetQueue(BtlActJChr *c, u32 slot, s32 id) { (void)c; (void)slot; note(id); }', 'static int kQ;\nvoid BtlAct_SetQueue(BtlActJChr *c, u32 slot, s32 id) { (void)c; (void)slot; kQ = id; note(id); }')
S = T.FOOT[:T.FOOT.index('static unsigned word(')]
M = r"""
static int ask(int ult) { int r; kQ = 0; r = ct_super(&actors[0], 0, ult); fprintf(stderr, "ask %d: r%d q0x%X band%d\n", ult, r, kQ, ct_band(0)); return kQ; }
int main(void) {
    int i; setup(2); state = 3; frame += 1000;
    sCtB[0].sensed = 1; sCtB[0].tgt = 1; sCtB[0].d = 20; sCtB[0].hpPct = 80; sCtB[0].eHpPct = 60; sCtB[0].eAct = 0; gauges[0].ki = 100000; gauges[0].maxPower = 30000;
    flag6[0] = 0; i = ask(0); assert(i == 0x106 || i == 0x107);
    flag6[0] = 1; for (i = 0; i < 6; i++) { frame += 200; assert(ask(0) == 0); } printf("PASS 128v: in MAX POWER no Blast 2 with the ultimate at hand\n");
    frame += 200; sCtB[0].eAct = 0x37; assert(ask(0) == 0x108); printf("PASS 128w: into an opening, the ultimate instead\n");
    sCtB[0].eAct = 0; sCtB[0].eHpPct = 3; frame += 400; sCtUltAt[0] = 0; i = ask(0); assert(i == 0x106 || i == 0x107); sCtB[0].eHpPct = 60; printf("PASS 128x: a Blast 2 that finishes is allowed\n");
    kUlt = 0; frame += 400; i = ask(0); assert(i == 0x106 || i == 0x107); kUlt = 1; frame += 400; gauges[0].maxPower = 1000; i = ask(0); assert(i == 0x106 || i == 0x107); printf("PASS 128y: no ultimate, or no time for it: the Blast 2 goes\n");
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
