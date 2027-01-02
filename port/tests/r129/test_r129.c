/* Round 129: the pure rules (learning in three layers, the lone fighter, Gohan's anger, one frame). */
#include <stdio.h>
#include "ai_r129.h"
#include "mech_r129.h"
#include "hud_r129.h"
static int ok, bad;
#define C(x, n) do { if (x) { ok++; printf("PASS 129 %s\n", n); } else { bad++; printf("FAIL 129 %s (line %d)\n", n, __LINE__); } } while (0)
static AiL129Table T, F;
static unsigned rs = 12345; static int rnd(int n) { rs ^= rs << 13; rs ^= rs >> 17; rs ^= rs << 5; return (int)(rs % (unsigned)n); }

/* A made-up fight: what each option really gives against a rival kind; noise as in the logs. */
static int world(int opt, int kind) {
    static const int hit[2][8] = { { 40, 42, 38, 35, 30, 30, 25, 45 }, { 30, 30, 20, 60, 65, 20, 20, 30 } };
    int h = rnd(100) < hit[kind][opt];
    return ai_l129_reward(h ? 20 + rnd(60) : 0, rnd(100) < 45 ? rnd(60) : 0);
}
static long long play(int n, int kind, const AiL129Table *use, AiL129Table *learn) {
    int i, w[8], b[8], o, r; long long s = 0; AiL129Ask q = { 4, 1, 77, 1, 0, 0, 0, 1 }; AiR129In in = { 1, 1, 1, 0, 0, 0 };
    ai_r129_close(&in, b); for (i = 0; i < 8; i++) if (!b[i]) b[i] = 2;
    for (i = 0; i < n; i++) {
        ai_l129_weights(&q, b, 0, use, 0, w); o = ai_r129_draw(w, rnd(1 << 20)); r = world(o, kind); s += r;
        if (learn) ai_l129_learn(learn, 1, 77, 1, 0, o, r);
    }
    return s / n;
}
/* Average damage bonus of a fight in per mille, a blow taken every `every` ticks. */
static int gohan(int chara, int secs, int every, int friends, int *used) {
    MechR129Gohan g; int i, t = secs * 30; long long s = 0;
    mech_r129_reset(&g); mech_r129_form(&g, mech_r129_tier(chara));
    for (i = 0; i < t; i++) {
        int hp = 95 - i * 80 / t;
        if (friends > 0 && i == t / 4) mech_r129_fallen(&g, 2, 0);
        if (friends > 1 && i == t / 2) mech_r129_fallen(&g, 3, 0);
        if (i % every == 10) mech_r129_hit(&g, 1, 1 + i % 3, i, i, 5, hp, 0);
        if (i % 90 == 40) mech_r129_hit(&g, 0, 1, i, i, 5, hp, 0);
        if (i && i % 1950 == 0) mech_r129_skill(&g);
        mech_r129_tick(&g, 1); s += mech_r129_out(&g).dmg * 10;
    }
    *used = g.used; return (int)(s / t);
}
int main(void) {
    int i, j, w[8], b[8], r[8]; AiL129Intra l1; AiL129Human h; AiL129Ask q = { 4, 0, 10, 1, 0, 0, 0, 0 };
    /* memory */
    for (i = 0; i < 45; i++) ai_l129_learn(&T, 0, 14, 1, 0, 2, 100);
    C(T.arch[0][1][0][2].n == 45, "keeps more than 20 tries");
    { AiL129Cell c = T.chara[14][0][2]; for (i = 0; i < 500; i++) ai_l129_learn(&T, 1, 50, 1, 0, 2, -40); C(T.chara[14][0][2].n == c.n && T.chara[14][0][2].m16 == c.m16, "who does not fight forgets nothing"); }
    /* learning pays: the same rival, with and without the record */
    ai_l129_zero(&T, sizeof(T));
    { long long before = 0, after = 0; for (i = 0; i < 6; i++) { ai_l129_zero(&T, sizeof(T)); before += play(10000, 1, 0, 0); play(3000, 1, &T, &T); after += play(10000, 1, &T, 0); }
      printf("  a rival with a weakness: %lld a try before, %lld after 3000 tries (6 runs)\n", before / 6, after / 6); C(after > before + 120, "finds a weakness and uses it"); }
    { ai_l129_zero(&F, sizeof(F));
      { long long before = play(40000, 0, 0, 0), after; play(3000, 0, &F, &F); after = play(40000, 0, &F, 0); printf("  a rival without one: %lld before, %lld after\n", before, after); C(after >= before - 3, "loses nothing where there is nothing to learn"); } }
    /* the change of a style: the window forgets */
    { long long a; play(6000, 0, &T, &T); a = play(20000, 0, &T, 0); C(a >= play(20000, 0, 0, 0) - 4, "a record that went stale is replaced"); }
    /* a rare character learns its own difference from few tries */
    ai_l129_zero(&T, sizeof(T)); for (i = 0; i < 400; i++) for (j = 0; j < 4; j++) ai_l129_learn(&T, 0, 100 + i, 1, 0, j, 20);
    for (i = 0; i < 12; i++) { ai_l129_learn(&T, 0, 7, 1, 0, 3, 220); ai_l129_learn(&T, 0, 7, 1, 0, 1, -40); }
    C(ai_l129_l2_delta(&T, 0, 7, 1, 0, 3, ai_l129_level(&T, 0, 1, 0), 0) > ai_l129_l2_delta(&T, 0, 8, 1, 0, 3, ai_l129_level(&T, 0, 1, 0), 0) + 40, "a character is told from its kind in 12 tries");
    /* inside the fight */
    ai_l129_zero(&l1, sizeof(l1)); ai_l129_zero(&h, sizeof(h)); for (i = 0; i < 8; i++) b[i] = 100;
    for (i = 0; i < 4; i++) ai_l129_l1_observe(&l1, 0, 0);
    ai_l129_weights(&q, b, &l1, 0, 0, w); C(w[4] > w[1] && w[3] > w[1], "a rival who always guards: grab and smash after 4 times");
    j = w[4]; for (i = 0; i < 5; i++) ai_l129_l1_observe(&l1, 0, 1);
    ai_l129_weights(&q, b, &l1, 0, 0, w); C(w[7] > w[4] && w[4] < j, "he changes: so does the CPU, in 5");
    ai_l129_zero(&l1, sizeof(l1)); for (i = 0; i < 60; i++) { ai_l129_l1_observe(&l1, 0, i % 6); ai_l129_push(h.esc, 4, i % 4); ai_l129_push(h.post, 5, i % 5); ai_l129_l3_guard(&h, 0, i & 1); }
    for (i = 0, j = 0; i < 8; i++) j += ai_l129_l1_delta(&l1, 0, i) != 0 || ai_l129_l3_delta(&h, 0, 0, i) != 0; C(j == 0, "a rival without habits: no manias");
    for (i = 0; i < 10; i++) ai_l129_l3_guard(&h, 0, 1);
    q.band = 4; ai_l129_weights(&q, b, 0, 0, &h, w); q.band = 1; ai_l129_weights(&q, b, 0, 0, &h, r); C(w[4] > r[4] && r[4] < 1600 * 115 / 100, "an easy CPU barely uses it");
    q.band = 0; ai_l129_weights(&q, b, 0, 0, &h, r); for (i = 0, j = 0; i < 8; i++) j += r[i] != 1600; C(j == 0, "the easiest not at all");
    /* the file */
    ai_l129_pack(r, 1, 14, 0, 0, 2, T.chara[107][0][2].n ? T.chara[107][0][2] : (AiL129Cell){ 5, 3 }); C(ai_l129_unpack(&F, r) == 1, "a line goes and comes back"); r[5] ^= 4; C(!ai_l129_unpack(&F, r), "a damaged line is refused");
    /* the odds as written */
    { AiR129In in = { 0, 1, 1, 0, 0, 0 }; ai_r129_close(&in, w); C(w[7] == 0 && w[1] > 40, "reeling: straight in"); in.state = 2; ai_r129_close(&in, w); C(w[7] >= w[1], "no blind trades"); i = w[7]; in.flanked = 1; ai_r129_close(&in, w); C(w[7] > i, "flanked: out"); }
    C(ai_r129_forgive(99993, 100000) == 100000 && ai_r129_forgive(99950, 100000) == 99950 && ai_r129_forgive(100500, 100000) == 100500, "the last 10 of ki, no more");
    { AiR129Solo s = { { 0 }, { 0 } }; int a = ai_r129_solo_q8(&s, 2), c; for (i = 0; i < 8; i++) ai_r129_solo_add(&s, 2, i < 1); c = ai_r129_solo_q8(&s, 2); for (i = 0; i < 80; i++) ai_r129_solo_add(&s, 2, i < 10); C(c - a < 60 && ai_r129_solo_q8(&s, 2) > c, "one against two: moves slowly, then for real");
      for (i = 0; i < 400; i++) ai_r129_solo_add(&s, 2, 1); C(ai_r129_solo_q8(&s, 2) < a, "and back when he wins too much"); }
    /* Gohan */
    { MechR129Gohan g; int k; mech_r129_reset(&g); mech_r129_form(&g, 1); for (i = 0; i < 20; i++) { mech_r129_hit(&g, 1, 1, 0x106, i * 3, 10, 80, 0); if (!i) k = g.bar; } C(k > 0 && g.bar == k, "Gohan: a technique of 20 hits is one blow");
      mech_r129_reset(&g); mech_r129_form(&g, 2); mech_r129_fallen(&g, 2, 0); mech_r129_fallen(&g, 2, 0); C(g.bar == 500, "Gohan: a friend falls once"); mech_r129_skill(&g); C(g.bar == 850 && g.phase == MECH_R129_CHARGE, "Gohan: Skill 2 fills"); C(mech_r129_skill(&g) == 1 && g.phase == MECH_R129_BURST, "Gohan: or bursts");
      mech_r129_form(&g, 3); C(mech_r129_out(&g).tech == 8 && g.phase == MECH_R129_BURST, "Gohan: a new form keeps the burst");
      for (k = 0, i = 0; i < 20000; i++) { mech_r129_tick(&g, 1); if (g.phase == MECH_R129_CHARGE) mech_r129_add(&g, 1000); k += g.phase == MECH_R129_BURST; } C(g.used == 3 && g.phase == MECH_R129_SPENT && mech_r129_out(&g).dmg == 0, "Gohan: three bursts and no free bonus after");
      C(!mech_r129_tier(68) && !mech_r129_tier(810) && !mech_r129_tier(116) && !mech_r129_tier(616) && mech_r129_tier(284) && mech_r129_tier(246) && mech_r129_tier(250) && mech_r129_tier(613) && mech_r129_tier(723), "Gohan: who has it"); }
    { static const int id[8] = { 13, 16, 160, 18, 476, 20, 21, 411 }, was[8] = { 30, 40, 25, 20, 22, 15, 25, 38 }; int u, v, a, c, e; j = 1;
      for (i = 0; i < 8; i++) { a = gohan(id[i], 60, 75, 0, &u); c = gohan(id[i], 150, 75, 0, &u); e = gohan(id[i], 300, 60, 2, &v); printf("  Gohan %3d: +%d.%d%% in 60 s, +%d.%d%% in 150 s (%d bursts), +%d.%d%% in 300 s with two friends down (%d)\n", id[i], a / 10, a % 10, c / 10, c % 10, u, e / 10, e % 10, v); if (c > was[i] * 10 * 48 / 150 + 40 || e > was[i] * 10 / 3 || v > 3) j = 0; }
      C(j, "Gohan: on average no more than two Skill 2 gave"); }
    /* one frame */
    { HudR129 o = hud_r129(1, 3, 0, 0, 0, 700, 0); C(o.host == 1 && o.text == HUD_R129_OWN, "Broly: one frame"); o = hud_r129(1, 4, 0, 0, 0, 80, 2); C(o.text == HUD_R129_WEAR_CRIT, "a form giving way takes the text");
      o = hud_r129(1, 0, 20, 0, 950, 200, 1); C(o.host == 2 && o.text == HUD_R129_OWN, "the Kaioken at its limit goes first"); o = hud_r129(1, 0, 0, 0, 0, 500, 0); C(o.host == 0, "no mechanic: as before"); o = hud_r129(0, 3, 0, 0, 0, 500, 0); C(o.host == 0, "switched off: as before"); }
    printf("%d/%d\n", ok, ok + bad); return bad != 0;
}
