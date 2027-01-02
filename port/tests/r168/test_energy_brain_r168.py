#!/usr/bin/env python3
"""Round 168: the answer to an energy technique inside the real CPU brain (stub state of test_phase3_cpu_brain.py,
under ASan/UBSan). The scene of the super holds its target still; the decision must outlive it and the guard must be
pressed on the first tick the game reads his buttons again. Switched off, or for a person, or online, nothing of it."""
from pathlib import Path
import subprocess, sys, tempfile
sys.path.insert(0, str(Path(__file__).resolve().parents[1] / 'tag_tournament'))
import test_phase3_cpu_brain as B

HEAD = B.HEAD
def sub(a, b):
    global HEAD
    assert HEAD.count(a) == 1, a
    HEAD = HEAD.replace(a, b)
sub('int BtlChar_IsFrozen(BtlActJChr *c) { (void)c; return 0; }', 'static int froze[64]; int BtlChar_IsFrozen(BtlActJChr *c) { return froze[c->player]; }')
sub('    return d;\n}\nstatic void rd', '    if (!strcmp(k, "cpu_energy_def")) return set168;\n    return d;\n}\nstatic void rd')
sub('static int set_cpu_input_hold = 1,', 'static int set168 = 1;\nstatic int set_cpu_input_hold = 1,')
SETUP = B.FOOT[:B.FOOT.index('int main(void)')]
MAIN = r"""
static int answered; /* the guard, or its own technique against the beam */
static unsigned char list_[0x6410];
void *Port_R168List(void) { return list_; }
/* one super: 12 ticks free, 38 of pose with the target held. the pose goes on 6 ticks after he is let go. 1: the guard was pressed on the second free tick */
static int super(int hold) {
    int t, got = 0;
    acts[1] = 11; froze[0] = 0;
    for (t = 0; t < 56; t++, frame++) {
        unsigned w = word(0, 0);
        if (t == 12) { acts[1] = 0x106; froze[0] = hold; }
        if (t == 50) froze[0] = 0;
        if (t == 51) { got = w == CT_BTN_GUARD; answered += sR168[0][1][1].dec == AI_R168_D_DONE; }
        gauges[0].ki = 30000; Port_CpuTacticsTick();
    }
    froze[0] = 0; acts[1] = 11;
    for (t = 0; t < 200; t++, frame++) { word(0, 0); Port_CpuTacticsTick(); }
    assert(sCtB[0].reactKind != 2 && !(ct_hold_active(0) && (sCtB[0].holdButtons & CT_BTN_GUARD)));
    return got;
}
static int many(int level) { int i, k = 0; setup(2); levels[0] = level; state = 3; frame += 500; camt[0] = 1; camt[1] = 0; pos[1][0] = 60; for (i = 0; i < 60; i++) k += super(1); return k; }
int main(void) {
    int a, b;
    a = many(29); assert(answered == 60); b = many(4); printf("guard ready: top level %d of 60, low level %d\n", a, b); fflush(stdout);
    assert(a >= 40 && b > 0 && b < 45); /* the low levels still doubt and are still fooled */
    set168 = 0; b = many(29); assert(b == 0); set168 = 1;
    human[0] = 1; setup(2); human[0] = 1; for (b = a = 0; a < 20; a++) b += super(1); assert(b == 0); human[0] = 0;
    net = 1; setup(2); for (b = a = 0; a < 20; a++) b += super(1); assert(b == 0); net = 0;
    printf("PASS r168: the guard is pressed as soon as the scene lets go; off, a person, online: nothing\n");
    return 0;
}
"""
def main():
    with tempfile.TemporaryDirectory() as td:
        p = Path(td)
        (p / 't.c').write_text(HEAD + B.SRC + SETUP + MAIN, encoding='utf-8')
        r = subprocess.run(['gcc', '-fsanitize=address,undefined', '-fno-omit-frame-pointer', '-std=gnu11', '-w', '-O1', '-I' + str(B.INC), str(p / 't.c'), '-o', str(p / 't')], capture_output=True, text=True)
        if r.returncode:
            print('FAIL', r.stderr[-3000:]); return 1
        r = subprocess.run([str(p / 't')], capture_output=True, text=True, cwd=td)
        print(r.stdout.strip())
        if r.returncode or 'runtime error' in r.stderr:
            print('FAIL', r.stderr[-2500:]); return 1
    return 0

if __name__ == '__main__':
    sys.exit(main())
