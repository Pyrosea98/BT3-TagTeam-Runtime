/* Round 128: the game's own Gomah files (mod_r128_gomah.inc, mod_r124_wheel.inc) on the stub fight of round 127. */
#define R128_REAL 1
#define main saitama_main
#include "../r127/test_saitama_inc.c"
#undef main
static void gtick(int n) { while (n--) { sBattleLogFrame++; if (M[0].chara == 260 || M[0].chara == 287 || M[0].chara == 289) r128_gomah_tick(0, &A[0], &G[0], M[0].chara, M[0].costume, G[0].max); r124_tick(0); } }
static void ghit(int n, int pct) { while (n--) { r128_gomah_hit(0, M[0].chara, gomah_eye_fixed(M[0].chara, M[0].costume), &G[0], 1, pct, G[0].max); gtick(3); } }
static void fresh(int chara, int costume) { cnt = 2; start(); put(0, chara, 144000, 0, 1); put(1, 26, 48000, 1, 0); M[0].costume = costume; base[260] = 320; base[287] = 5000; base[289] = 8000; base[26] = 100000; act[1] = 0x106;
    sGomahAdapt[0] = sGomahEyeLost[0] = sGomahLastMilestone[0] = sGomahBaseMax[0] = sGomahRegenAcc[0] = sR128Fade[0] = 0; sGomahChase[0] = 0; sGomahEye[0] = 100; mech_r128_gate_reset(&sR128Gate[0]); }
int main(void) {
    int i, turns, o[8];
    fresh(260, 1); G[0].health = 50000;
    for (i = 0; i < 40; i++) { act[1] = 0x40 + i % 8; ghit(5, 6); }
    for (i = 0; i < 8; i++) o[i] = 0; r124_hud(0, 260, o);
    assert(sGomahAdapt[0] == 0 && sR124W[0].turns == 0 && G[0].health == 50000 && sGomahChase[0] == 0 && !o[6]); puts("PASS 128A: base Gomah: 200 hits, no stacks, no turn, no healing");
    fresh(287, 0); act[1] = 0x106; ghit(20, 2); assert(sGomahAdapt[0] <= 7 && sR124W[0].turns == 0); puts("PASS 128B: a technique of 20 hits is one attack");
    for (i = 0; sR124W[0].turns == 0 && i < 400; i++) { act[1] = 0x40 + i % 8; ghit(1, 3); gtick(24); }
    assert(sR124W[0].turns == 1 && sBattleLogFrame >= 300 && sBattleLogFrame <= 1000); printf("PASS 128C: first turn at %d.%d s of fight\n", sBattleLogFrame / 30, sBattleLogFrame % 30 / 3);
    /* the Eye put away and on again: the turns stay, nothing heals */
    turns = sR124W[0].turns; i = sGomahAdapt[0]; M[0].chara = 260; gtick(150); assert(sGomahAdapt[0] == i - 5 && sR124W[0].turns == turns); G[0].health = 70000; gtick(30); assert(G[0].health == 70000);
    M[0].chara = 287; gtick(1); assert(sR124W[0].turns == turns && sR124W[0].kind == MECH_R124_KIND_GOMAH); puts("PASS 128D: changing form gives no new heals");
    gtick(300); assert(G[0].health > 70000 && G[0].health < 90000);
    /* torn off */
    sGomahEyeLost[0] = 1; sGomahAdapt[0] = 40; sGomahChase[0] = 80000; i = G[0].health; assert(r128_gomah_live(0, 287)); gtick(30); assert(sGomahAdapt[0] == 20 && sGomahChase[0] < 45000 && sGomahChase[0] > 35000);
    act[1] = 0x52; ghit(3, 20); gtick(40); assert(sGomahAdapt[0] == 0 && sGomahChase[0] == 0 && G[0].health == i && !r128_gomah_live(0, 287)); puts("PASS 128E: the Eye torn off: it fades and stops");
    /* the fixed Eye: health up to double, no more */
    fresh(287, 1); for (i = 0; i < 400; i++) { act[1] = 0x40 + i % 8; ghit(1, 6); gtick(27); }
    assert(G[0].max > 144000 && G[0].max <= 288000 && sGomahAdapt[0] <= 600 && sGomahChase[0] <= 115000); printf("PASS 128F: the fixed Eye: health %d, chase %lld of 100000\n", G[0].max, sGomahChase[0]);
    return 0;
}
