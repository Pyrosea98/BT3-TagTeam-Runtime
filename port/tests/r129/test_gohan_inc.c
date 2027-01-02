/* Round 129: the game's own Gohan file (mod_r129_gohan.inc) on the stub fight of round 127. */
#define R128_REAL 1
#define main saitama_main
#include "../r127/test_saitama_inc.c"
#undef main
#include "mech_r129.h"
static MechR129Gohan sR129G[EXH_N]; static unsigned sR129Seen[EXH_N]; static int sR129Last[EXH_N];
static int black_is_chara(int c) { return c == 355; }
static int exh_ki_cap(BtlActJGauge *g, int v) { (void)g; return v > 100000 ? 100000 : v; }
static int BtlSeq_GetState(void) { return 3; }
static int BtlChar_IsDead(BtlActJChr *c) { return G[c->player].health <= 0; }
const char *Port_CharaName(int c) { return c == 22 ? "Piccolo" : c == 355 ? "Goku Black" : c == 9 ? "Panzy" : c == 8 ? "Pan" : "Yamcha"; }
#include "mod_r129_gohan.inc"
static void tick(int n) { while (n--) { sBattleLogFrame++; r129_tick(0, &A[0], &G[0], M[0].chara); } }
static void fresh(int chara) { cnt = 4; start(); put(0, chara, 100000, 0, 2); put(1, 22, 100000, 0, 2); put(2, 26, 100000, 1, 0); put(3, 25, 100000, 0, 2); mech_r129_reset(&sR129G[0]); sR129Seen[0] = 0; sR129Last[0] = 0; tick(1); }
int main(void) {
    int i, o[8] = { 0 }, a;
    fresh(13); act[2] = 0x106; for (i = 0; i < 30; i++) { r129_hit(0, 1, 2, 1); tick(1); } a = sR129G[0].bar; assert(a > 0 && a < 80); printf("PASS 129K: a beam of 30 hits fills %d per mille\n", a);
    G[1].health = 0; tick(1); assert(sR129G[0].bar == a + 750); G[3].health = 0; tick(1); assert(sR129G[0].phase == MECH_R129_BURST && sR129Last[0]); assert(r129_dmg_pct(0, 13, 0) == 36 && r129_guard_pct(0, 13) == 5); puts("PASS 129L: Piccolo falls, then the other: he bursts, and is the last one");
    G[0].z[1] = 0; { int k = ct_read(&G[0], 12); tick(10); assert(ct_read(&G[0], 12) == k + 450); }
    r129_hud(0, 13, o); assert(o[0] == 8 && o[3] == 36 && (o[5] & 15) == 1 && o[5] >> 4 == 2); tick(320); r129_hud(0, 13, o); assert((o[5] & 15) == 2 && r129_dmg_pct(0, 13, 0) == 0); tick(320); assert(sR129G[0].phase == MECH_R129_CHARGE); puts("PASS 129M: ten seconds, a rest, and the bar again");
    fresh(21); assert(r129_want(0, 21, 100) == 0); sR129G[0].bar = 700; assert(r129_want(0, 21, 100) == 1); r129_skill(0, &A[0], 21); assert(sR129G[0].phase == MECH_R129_BURST && r129_want(0, 21, 50) == 0 && r129_dmg_pct(0, 21, 1) == 24); puts("PASS 129N: the Ultimate's Skill 2, and when the CPU wants it");
    M[0].chara = 26; assert(!r129_dmg_pct(0, 26, 0) && !r129_skill(0, &A[0], 26)); for (i = 0; i < 8; i++) o[i] = 0; r129_hud(0, 26, o); assert(!o[0]); M[0].chara = 21; net = 1; assert(!r129_dmg_pct(0, 21, 0)); net = 0; puts("PASS 129O: nobody else, and nothing online");
    assert(r129_close(22) && r129_close(8) && !r129_close(9) && !r129_close(355) && !r129_close(25)); puts("PASS 129P: his close ones");
    return 0;
}
