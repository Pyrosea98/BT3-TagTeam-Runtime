/* Round 132: the game's own mod_follow.inc on the stub fight of round 131. */
#define main r131_main
#include "../r131/test_team_chase.c"
#undef main
void ChrCam_EndCut(void *c) { (void)c; }
#include "../../src/mod_follow.inc"
static int band = 4; int Band(int i) { (void)i; return band; }
static void tick(int n) { while (n--) { world(); Port_FollowTick(); } }
/* actor 0 throws actor 1: the victim flies from the thrown action. */
static void thrown(int clash) { fresh(); cnt = 2; put(0, 0, 0, 0, clash ? 0xFA : 0xB7); put(1, 1, 30, 0, clash ? 0xFA : 0xB8); gPortTarget[0] = 1; gPortTarget[1] = 0; Port_FollowReset(); tick(2);
    R(C[1], 0x948) = 0xD5; P(1)[0] = 90; R(C[0], 0x948) = 11; }
int main(void) {
    int i, k, l, n, way, clash, hp;
    for (clash = 0; clash < 2; clash++) for (way = 0; way < 2; way++) {
        thrown(clash); human[0] = human[1] = 1; tick(1); k = l = 0; Port_FollowHud(0, &k, &l); assert(k == 3 && l > 800);
        assert((Port_FollowInput(0, (way ? 4u : 2u) | 0x10u)) == 0x10u); hp = R(M[1], 0x40);
        for (i = 0; i < 80 && !sFwTally[3]; i++) tick(1);
        assert(sFwTally[0] == 1 && sFwTally[1 + way] == 1 && sFwTally[3] == 1 && R(M[1], 0x40) < hp); assert(R(M[0], 0x4c) == 100000 - (way ? 20000 : 12000));
        assert(!Port_FollowBusy(0)); Port_FollowInput(0, 0); assert(Port_FollowInput(0, 2) == 2 || sFw[0].phase == FOLLOW_R132_ST_WINDOW); k = 0; Port_FollowHud(0, &k, &l); assert(!k); }
    puts("PASS 132J: after a throw and after a won clash: runs after it, or vanishes; the Ki is paid once; the buttons go back");
    thrown(0); human[0] = human[1] = 1; tick(40); assert(!sFwTally[1] && !sFwTally[2] && R(M[0], 0x4c) == 100000 && sFx[0].victim < 0); Port_FollowInput(0, 2); tick(20); assert(!sFwTally[1]); puts("PASS 132K: no button, nothing happens; too late does not count");
    thrown(0); human[0] = human[1] = 1; tick(1); Port_FollowInput(0, 2); tick(2); assert(Port_FollowDamage(0, 1000) == 800 && Port_FollowDamage(1, 1000) == 1000); P(0)[0] = -300;
    for (i = 0; i < 30 && !sFwTally[4]; i++) { Port_FollowInput(1, 0); Port_FollowInput(1, 1); P(0)[0] = -300; tick(1); } assert(sFwTally[4] == 1 && R(C[1], 0x948) == 0xD7 && R(M[1], 0x4c) == 90000 && Port_FollowDamage(0, 1000) == 1000); puts("PASS 132L: four fifths of the damage; the one in the air recovers with Guard and pays for it");
    for (i = 0; i < 9; i++) { thrown(0); human[0] = human[1] = 1; if (i == 0) net = 1; if (i == 1) replay = 1; if (i == 2) story = 1; if (i == 3) grand = 1; if (i == 4) set("combo_follow", 0); if (i == 5) giant[0] = 1; if (i == 6) R(M[0], 0x4c) = 5000; if (i == 7) P(1)[0] = 900; if (i == 8) R(M[1], 0x40) = 0; k = R(M[0], 0x4c);
        for (l = 0; l < 25; l++) { Port_FollowInput(0, 0); Port_FollowInput(0, 6); tick(1); } assert(!sFwTally[1] && !sFwTally[2] && R(M[0], 0x4c) == k && !requests[0]); }
    puts("PASS 132M: never online, in replays, Story, Grand, switched off, giants, without Ki, too far or on a fallen one");
    for (n = i = 0; i < 300; i++) { sTcRng = 13u + 7919u * (unsigned)i; thrown(i & 1); tick(80); n += sFwTally[1] + sFwTally[2]; assert(R(M[0], 0x4c) >= 0 && !Port_FollowBusy(0)); }
    assert(n > 180 && n < 290); printf("PASS 132N: the best CPU goes on %d of 300 times\n", n);
    thrown(0); set("combo_follow_cpu", 0); tick(80); assert(!sFwTally[1] && !sFwTally[2]); puts("PASS 132O: the CPU can be told not to");
    return 0;
}
