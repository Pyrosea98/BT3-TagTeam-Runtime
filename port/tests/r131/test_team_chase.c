/* Round 131: the game's own mod_team_chase.inc (with the real assists and revival files) on a stub fight. */
#include <assert.h>
#include <math.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#define N 16
static unsigned char C[N][0x1600], M[N][0x100], W[0x2000];
static int cnt, net, replay, story, paired, grand, human[N], team[N], flag5b[N], actAge[N], frozen[N], giant[N], seqState = 3, blocked, requests[N];
static int KV; static char KN[8][40]; static int KW[8];
static void set(const char *k, int v) { snprintf(KN[KV], 40, "%s", k); KW[KV++] = v; }
int Port_Setting(const char *k, int d) { int i; for (i = KV - 1; i >= 0; i--) if (!strcmp(KN[i], k)) return KW[i]; return d; }
#define R(p, o) (*(int *)((unsigned char *)(p) + (o)))
#define P(i) ((float *)(C[i] + 0x10))
void *BtlChar_Get(int i) { return i >= 0 && i < cnt ? C[i] : 0; }
void *BtlMember_GetActive(void *c) { return M[R(c, 0)]; }
void *BtlChar_GetPos(void *c) { return (unsigned char *)c + 0x10; }
int BtlChar_GetCount(void) { return cnt; }
int BtlAct_GetCurrent(void *c) { return R(c, 0x948); }
int BtlChar_IsFrozen(void *c) { return frozen[R(c, 0)]; }
int ChrCam_IsCutActive(void *c) { (void)c; return 0; }
int Port_TargetHuman(int i) { return human[i]; }
const char *Port_CharaName(int c) { (void)c; return ""; } /* round 182: the pairs of the combined attacks */
int BtlAct_GetTechniqueAction(void *m, int k) { (void)m; (void)k; return -1; }
int Port_Team(int i) { return team[i]; }
int Port_IsEnemy(int a, int b) { return a != b && team[a] != team[b]; }
int BattleReplay_IsActive(void) { return replay; }
int BtlSeq_GetState(void) { return seqState; }
void *Battle_GetWork(void) { return W; }
void BtlAct_SetQueue(void *m, int k, int a) { (void)m; (void)k; (void)a; }
int Port_ComboGuest(int c) { (void)c; return 0; }
int EftShot_TestBits(int s, int b) { (void)s; (void)b; return 0; }
void Port_UiNotice(const char *t) { (void)t; }
int Port_NetActive(void) { return net; }
int Grand_Count(void) { return grand; }
int Port_StoryActive(void) { return story; }
int Port_AutoBattlePairPhase(void) { return paired; }
int Port_FightConsumed(int k) { (void)k; return 0; }
int Port_FusionConsumedActor(int k) { (void)k; return 0; }
void Port_ReviveSpectator(int i) { (void)i; }
void BtlAct_Request(void *c, int a) { R(c, 0x948) = a; actAge[R(c, 0)] = 0; flag5b[R(c, 0)] = 0; requests[R(c, 0)]++; }
int Port_TagTourActive(void) { return 0; } int BtlCtrl_TestFlag7(int i) { (void)i; return 0; }
int Port_StoryNoRevive(int i) { (void)i; return 0; }
void BtlChar_SetHeldFlag(void *c, int f) { (void)c; (void)f; }
int Port_ClashBusy(void) { return 0; } int gPortClash[2] = { 0, 1 }; void *gBtlSeq = W;
int Port_ClashActorBusy(int i) { (void)i; return 0; } int Port_ClashPartner(int i) { (void)i; return -1; } int Port_SequencePartner(int i) { (void)i; return -1; }
int Port_CpuBand(int i) { (void)i; return 4; } int Port_Beta8SizeClass(int c, int k) { (void)k; return giant[c] ? 4 : 1; }
int Port_StoryAssistBlocked(void) { return 0; } int Port_CamTarget(int i);
int gPortTarget[16]; int Port_CamTarget(int i) { return gPortTarget[i]; }
void Port_AssistRushVictim(int a, int b, int c) { (void)a; (void)b; (void)c; }
int Port_AssistSafePoint(int i, float *p) { (void)i; (void)p; return 1; }
int Port_AssistCommitPosition(int i, const float *p, float y) { memcpy(P(i), p, 16); P(i)[5] = y; return 1; }
int Port_AssistPathBlocked(const float *a, const float *b) { (void)a; (void)b; return blocked; }
float BtlCharApi_GetRadius(int i) { (void)i; return 3; }
int BtlChar_TestFlag(void *c, int f) { return f == 0x5B && flag5b[R(c, 0)]; }
int BtlChar_IsDead(void *c) { return R(M[R(c, 0)], 0x40) <= 0; } int BtlSeq_IsFighting(void) { return 1; }
float BtlAct_GetHeight(void *c) { return -((float *)((char *)c + 0x10))[1]; }
void BtlAnim_Play(void *c, int a, float b) { (void)c; (void)a; (void)b; }
void BtlCharSnd_PlayCommon(void *c, int a) { (void)c; (void)a; }
void BtlCharApi_GetNodePos(int o, int n, void *p) { (void)n; memcpy(p, P(o), 16); }
static int blasts, dust; int EftImpact_SpawnBlast(void *a, float b, float c) { (void)a; (void)b; (void)c; blasts++; return 0; }
void EftGndDust_SpawnBurst(int a, float b, float c) { (void)a; (void)b; (void)c; dust++; } void EftGndDust_SpawnLandingScaled(int a, void *b, void *c, float d, float e) { (void)a; (void)b; (void)c; (void)d; (void)e; dust++; }
#define GAME_PTR *
void *BtlChar_GetObj(void *c) { return c; } int BtlObjFlash_Start(void *o, int n) { (void)o; return n; }
int BtlChar_FrameMod(int n) { static int f; return f++ % n; }
int BtlAct_CanUseTechnique(void *c, int n) { (void)c; (void)n; return 0; } void BtlAct_ClearQueue(void *c) { (void)c; }
int BtlAct_IsAttackId(int a) { (void)a; return 0; } int BtlSuper_GetKiCost(void *c, int n) { (void)c; (void)n; return 0; }
#include "../../src/mod_revive_native.inc"
#include "../../src/mod_assists_native.inc"
#include "../../src/mod_team_chase.inc"
static void put(int i, int t, float x, float z, int act) { memset(C[i], 0, 0x1600); memset(M[i], 0, 0x100); R(C[i], 0) = i; R(C[i], 12) = i; R(C[i], 0x948) = act; team[i] = t; P(i)[0] = x; P(i)[1] = -200; P(i)[2] = z;
    R(C[i], 0x94c) = R(C[i], 0x954) = R(C[i], 0x958) = R(C[i], 0x95c) = R(C[i], 0x960) = -1; R(C[i], 0x1278) = 1;
    R(M[i], 0) = i; R(M[i], 8) = 1; R(M[i], 0x40) = R(M[i], 0x44) = 40000; R(M[i], 0x4c) = R(M[i], 0x50) = 100000; R(M[i], 0x54) = 300000; human[i] = frozen[i] = giant[i] = flag5b[i] = actAge[i] = requests[i] = 0; }
static void fresh(void) { cnt = 4; KV = net = replay = story = paired = grand = blocked = blasts = dust = 0; seqState = 3; memset(W, 0, sizeof W);
    put(0, 0, 0, 0, 0x70); put(1, 1, 80, 0, 11); put(2, 0, -300, 40, 11); put(3, 1, 4000, 4000, 11); gPortTarget[0] = 1; gPortTarget[1] = 0; gPortTarget[2] = 1; gPortTarget[3] = 0; Port_TeamChaseReset(); Port_CpuReviveReset(); Port_ReviveReset(); Port_AssistReset(); Port_TeamChaseTick(); }
/* The game: a strike connects on its third tick, the enemy flies, the spike drops it. */
static void world(void) { int i; for (i = 0; i < cnt; i++) { int a = R(C[i], 0x948); actAge[i]++;
        if (((a >= 0x6B && a <= 0x6F) || (a >= 0x5A && a <= 0x5D)) && actAge[i] == 3) { float *p = P(i), *q = P(gPortTarget[i]); if (hypotf(p[0] - q[0], p[2] - q[2]) < 70 || a < 0x60) { flag5b[i] = 1; q[0] += 250; R(M[gPortTarget[i]], 0x40) -= 500; if (a == 0x6E || a == 0x5D) R(C[gPortTarget[i]], 0x948) = 0xDB; } } } }
static int step(int n) { int i = 0; while (n--) { world(); Port_ReviveTick(); Port_TeamChaseTick(); Port_CpuReviveTick(); i++; } return i; }
int main(void) {
    int i, k, l, b[3], hits, seen, open;
    /* CPU pair */
    for (open = i = 0; i < 40; i++) { sTcRng = 77u + 7919u * (unsigned)i; fresh(); R(C[1], 0x948) = 0xD5; step(1); if (!sTc.state) continue; open++;
        assert(sTc.partner == 2 && sTc.turn == 2 && R(M[0], 0x4c) == 90000); assert(Port_TeamChaseTarget(2) == 2 && Port_TeamChaseTarget(3) == 0 && Port_TeamPlayBusy(2));
        for (hits = seen = l = 0; l < 400 && sTc.state; l++) { if (sTc.links != seen) { assert(sTc.links == seen + 1); assert(sTc.turn == (sTc.links & 1 ? 0 : 2) || sTc.fin); seen = sTc.links; } step(1); }
        assert(!sTc.state && seen == 3 && blasts == 1 && dust == 2 && sTc.cooldown > 100); assert(40000 - R(M[1], 0x40) == 5 * 500); (void)hits; }
    assert(open >= 20 && open < 40); printf("PASS 131A: %d of 40 launches: three chases in turns, one knocks up, the other spikes down\n", open);
    /* a player */
    fresh(); human[2] = 1; R(C[1], 0x948) = 0xD5; step(1); assert(sTc.state == TC_TURN); Port_TeamChaseHud(2, &k, &l); assert(k == 1 && l > 900); step(40); assert(!sTc.state); puts("PASS 131B: the player lets it go: the chase ends");
    fresh(); human[2] = 1; R(C[1], 0x948) = 0xD5; step(2); b[0] = (int)Port_TeamChaseInput(2, 0x10000002u | 0x10u); assert(b[0] == 0x10); step(1); assert(sTc.state != TC_TURN); Port_TeamChaseHud(2, &k, &l); assert(!k);
    for (i = 0; i < 300 && !(sTc.state == TC_TURN && sTc.links == 2); i++) step(1); /* the CPU's turn goes by itself; then the player's */
    assert(sTc.links == 2 && sTc.turn == 2); Port_TeamChaseInput(2, 0); Port_TeamChaseInput(2, 2); step(1); for (i = 0; i < 100 && sTc.links < 3; i++) step(1);
    Port_TeamChaseInput(2, 0); Port_TeamChaseHud(2, &k, &l); assert(sTc.turn == 0 || k == 2); for (i = 0; i < 300 && sTc.state; i++) step(1); assert(blasts == 1); assert(Port_TeamChaseInput(2, 2) == 2); puts("PASS 131C: Dash on his turn, his buttons are his again afterwards");
    /* ends */
    fresh(); human[2] = 1; R(C[1], 0x948) = 0xD5; step(2); R(C[1], 0x948) = 11; step(8); assert(!sTc.state); puts("PASS 131D: the enemy recovers");
    /* gates */
    for (i = 0; i < 9; i++) { fresh(); human[2] = 1; if (i == 0) net = 1; if (i == 1) replay = 1; if (i == 2) story = 1; if (i == 3) paired = 1; if (i == 4) grand = 1; if (i == 5) cnt = 2; if (i == 6) giant[2] = 1; if (i == 7) R(M[0], 0x4c) = 5000; if (i == 8) set("team_chase", 0); R(C[1], 0x948) = 0xD5; step(3); assert(!sTc.state && R(M[0], 0x4c) >= 5000 && !requests[2]); }
    puts("PASS 131E: never online, in replays, Story, paired or grand fights, two fighters, giants, without Ki or switched off");
    /* revival */
    for (open = i = 0; i < 20; i++) { sTcRng = 99u + 104729u * (unsigned)i; fresh(); R(C[0], 0x948) = 11; P(1)[0] = 3000; P(2)[0] = -900; R(M[0], 0x40) = 0; R(C[0], 0x948) = 216;
        for (l = 0; l < 900 && R(M[0], 0x40) <= 0; l++) { unsigned key = 0; float x = 0, y = 0; step(1);
            if (Port_CpuReviveInput(2, &key, &x, &y)) { float *p = P(2), *t = P(gPortTarget[2]), f = atan2f(t[0] - p[0], t[2] - p[2]), sp = key & 2 ? 12 : 4, dx = sinf(f) * -y + cosf(f) * x, dz = cosf(f) * -y - sinf(f) * x; if (!Port_ReviveCpuHold(2)) { p[0] += dx * sp; p[2] += dz * sp; } } }
        if (R(M[0], 0x40) > 0) open++; }
    assert(open == 20 && R(M[2], 0x54) == 200000); puts("PASS 131F: a CPU 900 away goes to the fallen player and revives him, twenty of twenty");
    fresh(); P(1)[0] = 60; R(M[0], 0x40) = 0; R(C[0], 0x948) = 216; step(600); assert(!sCr[2].body); puts("PASS 131G: not while an enemy stands over the body");
    fresh(); P(1)[0] = 3000; R(M[0], 0x40) = 0; R(C[0], 0x948) = 216; P(2)[0] = -1200; for (i = 0; i < 600 && !sCr[2].body; i++) step(1); assert(sCr[2].body == 1 && Port_TeamPlayBusy(2)); R(M[2], 0x40) -= 100; step(1); assert(!sCr[2].body && sCr[2].rest > 0); puts("PASS 131H: hit on the way, it fights back");
    fresh(); set("cpu_revive_seek", 0); P(1)[0] = 3000; R(M[0], 0x40) = 0; R(C[0], 0x948) = 216; step(600); assert(!sCr[2].body); R(M[2], 0x40) = 5000; KV = 0; step(600); assert(!sCr[2].body); puts("PASS 131I: switched off, or nearly down itself: it stays");
    return 0;
}
