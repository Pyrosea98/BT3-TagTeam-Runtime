#!/usr/bin/env python3
"""Round 129: the CPU that learns fight by fight, inside the real brain (stub state of test_phase3_cpu_brain.py)."""
from pathlib import Path
import subprocess, sys, tempfile
sys.path.insert(0, str(Path(__file__).resolve().parents[1] / 'tag_tournament'))
import test_phase3_cpu_brain as T
H = T.HEAD
def sub(a, b):
    global H
    assert H.count(a) == 1, a
    H = H.replace(a, b)
sub('s32 BtlAct_CanUseTechnique(BtlActJChr *c, s32 s) { (void)c; return s == 2 || s == 3; }', 's32 BtlAct_CanUseTechnique(BtlActJChr *c, s32 s) { (void)c; return s >= 2 && s <= 4; }')
sub('int Port_AutoBattlePairPhase(void) { return 0; }', 'static int kPhase; int Port_AutoBattlePairPhase(void) { return kPhase; }')
RUN = 'int Port_AutoBattleRunning(void)'
S = T.FOOT[:T.FOOT.index('static unsigned word(')]
M = r"""
static void open_fight(int st, int d) { int i; for (i = 0; i < 2; i++) { sCtB[i].sensed = 1; sCtB[i].tgt = 1 - i; sCtB[i].d = (float)d; sCtB[i].lastD = 0; sCtB[i].hpPct = 80; sCtB[i].eHpPct = 60; sCtB[i].eAct = st; sCtB[i].cbN = sCtB[i].cbStep = 0; sCtB[i].press = 0; sCtB[i].holdButtons = 0; sCtB[i].r28At = 1; acts[i] = 11; } gPortTarget[0] = 1; gPortTarget[1] = 0; }
static int kinds[8];
static void many(int st, int d, int n) { int k, i; for (k = 0; k < 8; k++) kinds[k] = 0;
    for (i = 0; i < n; i++) { frame += 37; open_fight(st, d); sL129T[0][0].at = sL129T[0][1].at = sL129T[0][2].at = sL129T[0][3].at = 0; sCtB[0].cbForce = 1; sCtB[0].supAt = 0;
        ct_combo_pick(&actors[0], 0, 90000); for (k = 0; k < 4; k++) if (sL129T[0][k].at) kinds[sL129T[0][k].opt]++; }
    printf("   act 0x%X d%d:", st, d); for (k = 0; k < 8; k++) printf(" %d", kinds[k]); puts(""); }
static void one_fight(int phase, int bonus) { /* the learning side takes `bonus` per mille more */
    int i; kPhase = phase; sR28Reported = 0; for (i = 0; i < 2; i++) { sCtB[i].r28At = 1; sCtB[i].stDealt = 300; ct_l129_assign(i); if (sL129Mode[i] == 3 || (sL129Mode[i] == 1 && !sL132HaveX)) sCtB[i].stDealt += bonus; sCtTakenK[i][0] = 300; sCtTakenK[i][1] = sCtTakenK[i][2] = 0; }
    ct_l129_finish(0); }
int main(void) {
    int i, k, m0, m1; setup(2); state = 3; frame += 1000; open_fight(0, 8); gauges[0].ki = gauges[1].ki = 90000; gauges[0].kiMax = gauges[1].kiMax = 100000;
    assert(ct_band(0) >= 3); sL129Loaded = 1; CT_L130_SPRT(&sL129Ab);
    ct_l129_assign(0); ct_l129_assign(1); assert(sL129Mode[0] == 1 && ct_l129_on(0));
    /* the odds as written, in the real brain */
    many(200, 6, 300); assert(kinds[1] + kinds[2] > 200 && !kinds[7]);
    many(0x44, 6, 300); assert(kinds[7] > kinds[1] / 2 && kinds[7] > 60);
    many(0x38, 6, 300); assert(kinds[3] + kinds[4] > 120); puts("PASS 129A: the arbiter inside the real CPU: reeling, attacking, guarding");
    /* what failed is left, what landed is taken */
    for (i = 0; i < 200; i++) { ai_l129_learn(&sL129A, ct_l129_arch(0), members[0].chara, 1, 0, 1, -120); ai_l129_learn(&sL129A, ct_l129_arch(0), members[0].chara, 1, 0, 3, 200); }
    many(0, 6, 300); assert(kinds[3] > kinds[1] * 2); puts("PASS 129B: it uses what it learnt");
    /* a choice is scored 75 ticks later with what it took and what it cost */
    { AiL129Table *t = &sL129A; int a = ct_l129_arch(0), n = t->arch[a][1][0][4].n; frame += 200; open_fight(0, 8); memset(sL129T, 0, sizeof sL129T); ct_l129_begin(0, 1, 0, 4); sCtB[0].stDealt += 90; sCtTakenK[0][1] += 20; frame += 74; ct_l129_track(); assert(t->arch[a][1][0][4].n == n); frame += 1; ct_l129_track(); assert(t->arch[a][1][0][4].n == n + 1); puts("PASS 129C: scored after 2.5 s"); }
    /* the file */
    { AiL129Table keep; memcpy(&keep, &sL129A, sizeof keep); sL129Solo.n[2] = 7; sL129Solo.won[2] = 2; sL129H[1].esc[2] = 900; sL129Dirty = 1; ct_l129_save(); memset(&sL129A, 0, sizeof sL129A); memset(&sL129Solo, 0, sizeof sL129Solo); memset(sL129H, 0, sizeof sL129H); sL129Loaded = 0; ct_l129_load();
      assert(!memcmp(&keep, &sL129A, sizeof keep) && sL129Solo.won[2] == 2 && sL129H[1].esc[2] == 900); puts("PASS 129D: saved and read back"); }
    /* champion and challenger, over pairs */
    kAuto = 1; sL129PairSeq = 0; for (i = 0; i < 2; i++) sCtB[i].r28At = 1;
    kPhase = 1; ct_l129_assign(0); ct_l129_assign(1); m0 = sL129Mode[0]; m1 = sL129Mode[1]; assert(m0 != m1); kPhase = 2; ct_l129_assign(0); ct_l129_assign(1); assert(sL129Mode[0] == m1 && sL129Mode[1] == m0);
    static AiL129Table x0; if (!sL132HaveX) ct_l132_challenger(); x0 = sL132X; /* Round 132: the frozen copy is what is measured and crowned */
    ai_l129_learn(&sL129A, 1, 5, 1, 0, 3, 300); for (i = 0; i < 250 && !sL129Gen; i++) { one_fight(1, 60); one_fight(2, 60); } assert(sL129Gen == 1 && !memcmp(&sL129C, &x0, sizeof x0) && memcmp(&sL129A, &x0, sizeof x0) && !memcmp(&sL132X, &sL129A, sizeof x0)); printf("PASS 129E: better, champion after %d pairs\n", i);
    ai_l129_learn(&sL129A, 1, 5, 1, 0, 3, 300); for (k = 0; k < 250 && !sL129Losses; k++) { one_fight(1, -80); one_fight(2, -80); } assert(sL129Losses == 1 && sL129Gen == 1 && !memcmp(&sL129C, &x0, sizeof x0)); printf("PASS 129F: worse, back to the champion after %d pairs\n", k);
    m0 = sL129Ab.n; one_fight(1, 0); one_fight(0, 0); assert(sL129Ab.n == m0); puts("PASS 129G: a fight without its repeat does not count");
    sL129Loaded = 0; memset(&sL129C, 0, sizeof sL129C); ct_l129_load(); assert(sL129Gen == 1 && !memcmp(&sL129C, &x0, sizeof x0)); puts("PASS 129H: the champion is kept between sessions");
    { FILE *f = tmpfile(); ct_l129_report(f); fclose(f); }
    /* MAX POWER: the native AI too */
    kAuto = 0; kPhase = 0; frame += 500; open_fight(0, 20); gauges[0].ki = 100000; gauges[0].maxPower = 30000; flag6[0] = 1; assert(Port_CpuMpTechGate(&actors[0], 3) == 1 && Port_CpuMpTechGate(&actors[0], 4) == 0); human[0] = 1; assert(!Port_CpuMpTechGate(&actors[0], 3)); human[0] = 0; flag6[0] = 0; assert(!Port_CpuMpTechGate(&actors[0], 3)); puts("PASS 129I: no Blast 2 of the native AI in MAX POWER, people are free to");
    /* no table index out of range with 16 fighters and a full fight of ticks */
    setup(16); state = 3; for (i = 0; i < 3000; i++) { frame++; for (k = 0; k < 16; k++) { acts[k] = (i / 25 + k * 3) % 5 == 0 ? 0x44 : (i / 25 + k) % 7 == 0 ? 200 : (i / 25 + k) % 6 == 0 ? 0x38 : 11; pos[k][0] = (float)((k % 4) * 9 + (i / 200) % 5); gauges[k].ki = 60000; } ct_brain_tick(); }
    puts("PASS 129J: 16 fighters, 3000 ticks");
    return 0;
}
"""
def main():
    global H
    if RUN in H:
        i = H.index(RUN); e = H.index('}', i) + 1
        H = H[:i] + 'static int kAuto; int Port_AutoBattleRunning(void) { return kAuto; }' + H[e:]
    else:
        H += '\nstatic int kAuto; int Port_AutoBattleRunning(void) { return kAuto; }\n'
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
