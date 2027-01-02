/* Rounds 64-69: pure helpers of the CPU brain and the stability guards. Integer or 32-bit float only (no 64-bit
   integer to floating point: the port has no __floatdidf), no allocation, no game state: the game code and
   port/tests/r64/test_ai_pure.c both include this file. */
#ifndef AI_PURE_R64_H
#define AI_PURE_R64_H
#include <stdint.h>
#include <stdio.h>

/* ---- Round 64: aura flames. The count comes from the distance to a bone; a garbage bone position (a model just
   swapped, a node the new model lacks) made it millions (log: 15 s hang in EftAura_SpawnFlames, Majin Bra). */
static inline int32_t ai_flame_count(float len, float step) {
    if (!(len == len) || !(step == step) || step <= 0.0f) return 1; /* NaN */
    if (len > 4096.0f || len < 0.0f) return 1;
    if (step >= len) return 1;
    {
        float c = len / step + 1.0f;
        if (!(c == c) || c > 32.0f) return 32;
        return (int32_t)c;
    }
}

/* ---- Round 64: Round 26 passive dodge. At most one every 4 s (240 log frames at 60 a second) and 20 a fight per
   side (log: Kus 57 dodges in an 11:33 fight). */
static inline int ai_r26_dodge_allowed(int32_t frame, int32_t lastDodgeFrame, int32_t dodgesThisFight) {
    if (dodgesThisFight >= 20) return 0;
    if (lastDodgeFrame > 0 && frame - lastDodgeFrame < 240) return 0;
    return 1;
}

/* ---- Round 64: model entry inside its file; float-like offsets (0x3F800000..0x4FFFFFFF) are reported apart. */
static inline int ai_entry_ok(uint32_t off, uint32_t size, uint32_t fileSize) {
    if (off > fileSize) return 0;
    if (size > fileSize - off) return 0;
    return 1;
}
static inline int ai_entry_floatlike(uint32_t off) { return off >= 0x3F800000u && off <= 0x4FFFFFFFu; }

/* ---- Round 65: MAX POWER. Enter only when a window is expected within 4 s (120 ticks) and the ki then still pays
   the ultimate (spend = ki the state is expected to lose per tick, measured; 0 when it does not drain). */
static inline int ai_maxpower_ok(int32_t kiMax, int32_t ultCost, int32_t spendPerTick, int32_t ticksToWindow) {
    if (ultCost <= 0 || ticksToWindow < 0 || ticksToWindow > 120) return 0;
    if (spendPerTick < 0) spendPerTick = 0;
    if (spendPerTick > 100000 / 121) spendPerTick = 100000 / 121;
    return kiMax >= ultCost + spendPerTick * ticksToWindow;
}
/* Fire now: the ki is about to fall under the cost; never into a closed guard or out of reach (Neon's review). */
static inline int ai_maxpower_fire_now(int32_t ki, int32_t ultCost, int32_t spendPerTick, int rivalGuard,
                                       int32_t dist, int32_t reach) {
    int32_t left;
    if (ultCost <= 0 || ki < ultCost || spendPerTick <= 0) return 0;
    left = (ki - ultCost) / spendPerTick;
    if (left > 45) return 0;
    return !rivalGuard && dist <= reach;
}
/* An ultimate fired early is a fair shot only into an opening (charging, turned away, reeling, recovering from its
   own miss) or, for a beam, at a still rival in mid range. */
static inline int ai_ult_early_ok(int opening, int rivalFree, int beam, int32_t dist) {
    if (opening) return 1;
    if (!rivalFree) return 0;
    return beam && dist >= 12 && dist <= 40;
}

/* ---- Round 65: a watchdog cancel counts against a technique only when the caster was free (no hitstun, no scene):
   two such cancels in two different fights mark it broken for that fighter. */
static inline int ai_tech_fail_counts(int casterHitstun, int sceneActive, int timedOut) {
    return timedOut && !casterHitstun && !sceneActive;
}

/* ---- Round 66: health ceiling. Absolute only (2.5 x the roster median), so a god against Pilaf keeps the gap; the
   1.6 x weakest bound only between two high fighters (weakest >= 400 000). */
static inline int32_t ai_hp_cap(int32_t hp, int32_t median, int32_t weakest) {
    int32_t out = hp, cap;
    if (median <= 0) return hp;
    cap = median > 800000000 ? 2000000000 : median * 5 / 2;
    if (out > cap) out = cap;
    if (weakest >= 400000 && weakest <= 1000000000) {
        int32_t rel = weakest / 5 * 8;
        if (out > rel) out = rel;
    }
    return out;
}
/* Despair: after 5 min (9000 ticks) +1% damage every 10 s (300 ticks), at most +60%. Returns a Q8 multiplier. */
static inline int32_t ai_despair_q8(int32_t ticks) {
    int32_t extra;
    if (ticks <= 9000) return 256;
    extra = (ticks - 9000) / 300;
    if (extra > 60) extra = 60;
    return 256 + extra * 256 / 100;
}

/* ---- Round 67: action classes for the rival model (16 classes; action & 15 would mix 0x04, 0x44 and 0x134). */
enum { AC_FREE, AC_GUARD, AC_RUSH, AC_SMASH, AC_DASH, AC_KIBLAST, AC_SUPER, AC_CHARGE, AC_VANISH, AC_SWAY, AC_GRAB,
       AC_STEP, AC_FLY, AC_DOWN, AC_HIT, AC_OTHER };
/* The caller passes what the game's own helpers say about the action (attack, hitstun, down, flying, evasive,
   technique) and the few ids the brain knows: 0x44 rush step, 0x34 dragon dash, 0x37 charging, 0xB5 grab,
   0xF0..0xF3 guard. */
/* Round 80b (verified in src/battle/btl_act_c.c:795): guard stance is 0x38; guarded hit recoils are 0xF0/0xF2/0xF4. */
static inline int ct_is_guard_act(uint16_t act) {
    return (act == 0x38u || act == 0xF0u || act == 0xF2u || act == 0xF4u);
}

static inline int ai_act_class(int a, int attack, int hitstun, int down, int flying, int evasive, int technique) {
    if (a < 0) return AC_OTHER;
    if (down) return AC_DOWN;
    if (hitstun) return AC_HIT;
    if (a == 0x44) return AC_RUSH;
    if (ct_is_guard_act((uint16_t)a)) return AC_GUARD;
    if (a == 0x37) return AC_CHARGE;
    if (a == 0xB5) return AC_GRAB;
    if (a == 0x34) return AC_DASH;
    if (technique) return AC_SUPER;
    if (a == 0x33) return AC_VANISH;
    if (evasive) return AC_SWAY;
    if (attack) return AC_SMASH;
    if (flying) return AC_FLY;
    if (a == 0 || (a >= 10 && a <= 13)) return AC_FREE;
    return AC_OTHER;
}

/* Bigram table of the rival's action classes, u8 counts; a full cell halves its row (forgetting, no overflow). */
static inline void ai_bigram_record(uint8_t tbl[16][16], int prevCls, int curCls) {
    int p = prevCls & 15, c = curCls & 15, i;
    if (tbl[p][c] >= 250) for (i = 0; i < 16; i++) tbl[p][i] = (uint8_t)(tbl[p][i] >> 1);
    tbl[p][c]++;
}
/* The likeliest next class after prevCls; *confPct its share (0 under 4 samples). */
static inline int ai_bigram_predict(const uint8_t tbl[16][16], int prevCls, int *confPct) {
    int p = prevCls & 15, i, best = 0;
    uint32_t sum = 0, bv = 0;
    for (i = 0; i < 16; i++) { sum += tbl[p][i]; if (tbl[p][i] > bv) { bv = tbl[p][i]; best = i; } }
    *confPct = sum >= 4 ? (int)(bv * 100u / sum) : 0;
    return best;
}

/* Event stance (after Sparking! Zero's strategy switch): pressing after a hit, covering after a whiff, defending
   after taking one; a Q8 factor on the route / ki / defence weights for 35-50 ticks. */
enum { ST_NEUTRAL, ST_PRESS, ST_COVER, ST_DEFEND };
static inline int32_t ai_stance_mult_q8(int stance, int ticksLeft, int intent /*0 melee 1 ki 2 defence*/) {
    if (ticksLeft <= 0) return 256;
    if (stance == ST_PRESS) return intent == 0 ? 360 : 210;
    if (stance == ST_COVER) return intent == 1 ? 340 : 180;
    if (stance == ST_DEFEND) return intent == 2 ? 360 : 200;
    return 256;
}

/* Combo ender against the rival's ki (BT3: rush, grabs, ki blasts and Flying Kicks / Kiai Cannon / Blaster Wave /
   Rush Ki Wave cannot be vanished). 0 safe ender, 1 Heavy Finish, 2 guard breaker (charged / low), 3 grab. */
static inline int ai_pick_ender(int rivalKiBars, int rivalBack, int rivalGuardTicks, int hasSafe, int band, uint32_t r100) {
    if (rivalGuardTicks >= 15) return (r100 & 1u) ? 3 : 2;
    if (rivalBack || rivalKiBars < 2) return 1;
    if (band >= 3 && hasSafe) return r100 < 80u ? 0 : 1;
    return 1;
}

/* Neutral approach: 1 short volley + side step-in, 2 rise/sink + diagonal dash, 3 Dragon Dash, 4 straight step-in. */
static inline int ai_neutral_move(int32_t dist, int rivalCharging, int rivalSwayOrGuard, int rivalBeam, int kiBars, uint32_t r100) {
    if (rivalBeam && dist > 12) return 2;
    if (rivalCharging && kiBars >= 1) return 3;
    if (rivalSwayOrGuard && dist <= 25) return 1;
    if (dist <= 12) return 4;
    return r100 < 60u ? 2 : 3;
}

/* Defence against specials: 0 guard, 1 vanish, 2 sink (a command grab), 3 emergency blast (a combo from behind). */
static inline int ai_special_defense(int spType /*0 normal 1 multi 2 grab*/, int lastHit, int backCombo, int kiBars, int hpPct, int canBlast) {
    if (backCombo && canBlast && hpPct < 65) return 3;
    if (spType == 2) return 2;
    if (spType == 1) return (lastHit && kiBars >= 1) ? 1 : 0;
    return kiBars >= 2 ? 1 : 0;
}

/* Vanish chain: keep it only with the ki to win it and a combo worth it (BT3: the one with more ki wins the chain). */
static inline int ai_vanish_chain_ok(int32_t ownKi, int32_t rivalKi, int32_t comboDmgPct) {
    if (ownKi + 10000 < rivalKi) return 0;
    return comboDmgPct >= 6;
}

/* Human reaction floor by difficulty band 0..4 (ticks at 30 a second); Very Hard never under 6 (Phillip: 6-10). */
static inline int32_t ai_reaction_floor(int band) {
    static const int32_t lo[5] = {20, 16, 11, 7, 6};
    if (band < 0) band = 0;
    if (band > 4) band = 4;
    return lo[band];
}

/* Tool layers by difficulty band: 1 if band may use the tool. */
enum { TOOL_STEPIN_MIX, TOOL_KIBLAST_CANCEL, TOOL_HEAVY_FINISH, TOOL_SAFE_ENDER, TOOL_BIGRAM, TOOL_STANCE, TOOL_3D_APPROACH };
static inline int ai_tool_ok(int band, int tool) {
    static const int minBand[7] = {3, 3, 2, 3, 4, 2, 2};
    if (tool < 0 || tool > 6) return 0;
    return band >= minBand[tool];
}

/* ---- Round 69: UCB1 in integers. ln in Q8 from a 64-entry table of ln(1+i/64) (max error ~4 LSB). */
static inline uint32_t ai_isqrt(uint32_t n) {
    uint32_t x, y;
    if (n == 0) return 0;
    x = n; y = (x + 1u) >> 1;
    while (y < x) { x = y; y = (x + n / x) >> 1; }
    return x;
}
static inline uint32_t ai_ln_q8(uint32_t n) {
    static const uint8_t t[65] = {0,4,8,12,16,19,23,27,30,34,37,41,44,47,51,54,57,60,63,67,70,73,76,79,82,84,87,90,93,96,98,101,104,106,109,112,114,117,119,122,124,127,129,132,134,136,139,141,143,146,148,150,152,154,157,159,161,163,165,167,169,171,173,175,177};
    uint32_t b = 0, tt = n, idx, rem, lo, hi, frac;
    if (n <= 1u) return 0;
    while (tt >>= 1) b++;
    if (b >= 26u) { idx = (n >> (b - 6u)) & 63u; rem = 0; }
    else { uint32_t m = (n - (1u << b)) << 6; idx = m >> b; rem = ((m - (idx << b)) << 8) >> b; }
    lo = t[idx]; hi = t[idx + 1u];
    frac = lo + (((hi - lo) * rem) >> 8);
    return ((b * 45427u) >> 8) + frac; /* b x ln2 in Q8 */
}
static inline int32_t ai_ucb1_q8(int32_t meanQ8, uint32_t n, uint32_t total, uint32_t cQ8) {
    uint32_t ln, ratio;
    if (n == 0u) return 0x7FFFFFFF;
    ln = ai_ln_q8(total > 1u ? total : 2u);
    ratio = (ln << 8) / n;
    return meanQ8 + (int32_t)((cQ8 * ai_isqrt(ratio)) >> 8);
}
/* A tactic weight kept inside its archetype band, nudged by a reward and forgotten a little each fight. */
static inline int32_t ai_weight_update(int32_t w, int32_t reward, int32_t minW, int32_t maxW) {
    w = w * 251 / 256 + reward;          /* forgetting x0.98 */
    if (w < minW) w = minW;
    if (w > maxW) w = maxW;
    return w;
}
/* Archetype melee target in percent, for the score: 0 rusher 45, 1 hybrid 30, 2 zoner 15, 3 giant 25. */
static inline int ai_melee_target(int arch) {
    static const int t[4] = {45, 30, 15, 25};
    return (arch >= 0 && arch < 4) ? t[arch] : 30;
}

/* Round 71 (log: Goku 231 dropped to base 8000 at stamina 43490 against Vegeta 18000):
   mixed stamina rule for tier-1 draining forms when the base is weaker than the rival.
   Return 1 to HOLD the form, 0 to allow stepping down (only when stamina < 20%, far away, and HP >= 35%). */
static inline int ai_tier1_hold_stamina(int32_t stamina, int hpPct, int32_t rivalDist, int destWeaker) {
    if (!destWeaker) return 0;
    if (stamina < 20000 && rivalDist > 25 && hpPct >= 35) return 0;
    return 1;
}

/* Round 72 (log: ki 26.6-30.2% vs melee 4.8-5.2%): cap consecutive ki volleys before forcing a close-in dash. */
static inline int ai_volley_cap_ok(int streak, int band, int isZoner) {
    int cap = isZoner ? 3 : (band >= 3 ? 2 : 4);
    return streak < cap;
}

/* Round 72 (log: 10/12 post-r71 MAX POWER faded unused, 173/474 overall): after 3 s without enough ki for the
   ultimate, spend the rest of MAX POWER on a Blast 2 / close-in rush rather than letting it expire. */
static inline int ai_maxpower_fallback_b2(int heldTicks, int32_t ki, int32_t ultCost) {
    return (heldTicks >= 90 && ultCost > 0 && ki < ultCost) ? 1 : 0;
}

/* Round 84: the damage kind of a hit: its own source when known (0 melee, 1 ki, 2 supers), else the old guess. */
static inline int ai_r84_dmg_kind(int src, int guess) {
    if (src >= 0 && src <= 2) return src;
    return (guess >= 0 && guess <= 2) ? guess : 1;
}
/* Round 84 (log: MAX POWER Blast 2 at d=145, 271, 600, 1310): the fallback Blast 2 only within its reach. */
static inline int ai_r84_b2_reach_ok(int32_t dist) {
    return (dist >= 0 && dist <= 45) ? 1 : 0;
}

/* Round 86: chase a landed route: 6..45 ticks after it, rival knocked to 16..70 and still reeling. */
static inline int ai_r86_chase_ok(int elapsed, int32_t dist, int rivalStun) {
    return (elapsed >= 6 && elapsed <= 45 && dist > 15 && dist <= 70 && rivalStun) ? 1 : 0;
}

/* Round 87: weight of a fusion result already picked n times this session (100, 50, 33, 25 ... never under 10). */
static inline int ai_r87_fuse_weight(int timesPicked) {
    if (timesPicked < 0) timesPicked = 0;
    if (timesPicked > 9) timesPicked = 9;
    return 100 / (1 + timesPicked);
}

/* Round 89: a landed route that took 8% (80 per mille) of the rival's health or more counts double. */
static inline int ai_r89_route_bonus(int dmgPerMille) { return (dmgPerMille >= 80 && dmgPerMille <= 1000) ? 1 : 0; }
/* Round 89: a dropped route punished: 3% (30 per mille) or more lost within 60 ticks of the drop. */
static inline int ai_r89_punished(int elapsed, int lossPerMille) { return (elapsed >= 0 && elapsed <= 60 && lossPerMille >= 30) ? 1 : 0; }

/* ---- Round 97: the CPU tunes itself (amiibo-like): per archetype (0 rushdown, 1 balanced, 2 zoner, 3 giant) six
   Q8 multipliers (256 = as written): 0 route start odds, 1 guard-grab wait, 2 chase window, 3 re-close odds,
   4 charged ki volley odds, 5 approach dash odds. A (1+1)-ES: a mutated candidate plays against the champion in
   the auto battles; each fight is scored on the net damage (continuous: far less noisy than win/loss) and the
   candidate takes over only when it is better beyond two standard errors. Integers only. */
#define AI_R97_P 10 /* Round 103: + 6 punish odds, 7 punish dash reach, 8 rush read odds, 9 Blast 2 finish odds */
#define AI_R97_ARCH 4
#define AI_R97_STEP 16
static const int16_t kR97Min[AI_R97_P] = { 128, 128, 128, 0, 64, 64, 128, 160, 128, 64 };
static const int16_t kR97Max[AI_R97_P] = { 384, 512, 448, 256, 512, 448, 304, 352, 384, 448 };
static inline int16_t ai_r97_clamp(int p, int32_t v) {
    if (p < 0 || p >= AI_R97_P) return 256;
    if (v < kR97Min[p]) v = kR97Min[p];
    if (v > kR97Max[p]) v = kR97Max[p];
    v = ((v + AI_R97_STEP / 2) / AI_R97_STEP) * AI_R97_STEP;
    if (v > kR97Max[p]) v -= AI_R97_STEP;
    return (int16_t)v;
}
static inline uint32_t ai_r97_rng(uint32_t *st) {
    uint32_t x = *st ? *st : 0x6D2B79F5u;
    x ^= x << 13; x ^= x >> 17; x ^= x << 5;
    *st = x;
    return x;
}
/* A child of the champion: each parameter moves with odds 1/2 by a triangular -3..+3 steps scaled by sigma (Q8);
   at least one moves. */
static inline void ai_r97_mutate(const int16_t *par, int16_t *out, int32_t sigmaQ8, uint32_t *rng) {
    int p, q, moved = 0, n3 = 0; /* Round 126: at most 3 numbers move at a time (10 at once: 0 of 14 taken, and no way to tell which one helped) */
    for (p = 0; p < AI_R97_P; p++) out[p] = par[p];
    q = (int)(ai_r97_rng(rng) % AI_R97_P);
    while (n3 < 3 && moved < AI_R97_P) {
        uint32_t r = ai_r97_rng(rng);
        p = (q + moved++) % AI_R97_P;
        if ((r % 100u) < 40u) {
            int32_t tri = (int32_t)((r >> 8) & 3u) - (int32_t)((r >> 10) & 3u), mag = tri < 0 ? -tri : tri;
            int32_t n = (mag * sigmaQ8 + 128) >> 8;
            if (n == 0 && tri != 0) n = 1;
            out[p] = ai_r97_clamp(p, par[p] + (tri < 0 ? -n : n) * AI_R97_STEP);
        }
        if (out[p] != par[p]) n3++;
    }
    if (!n3) {
        uint32_t r = ai_r97_rng(rng);
        p = (int)(r % AI_R97_P);
        out[p] = ai_r97_clamp(p, par[p] + ((r >> 8) & 1u ? AI_R97_STEP : -AI_R97_STEP));
        if (out[p] == par[p]) out[p] = ai_r97_clamp(p, par[p] - ((r >> 8) & 1u ? AI_R97_STEP : -AI_R97_STEP));
    }
}
/* A fight's score 0..1000 from the damage dealt and taken (per mille of a health bar) and whether it stood. */
static inline int32_t ai_r97_score(int32_t dealtPm, int32_t takenPm, int alive) {
    int32_t s = 500 + (dealtPm - takenPm) / 2 + (alive ? 50 : -50);
    return s < 0 ? 0 : s > 1000 ? 1000 : s;
}
/* ---- Round 101: three new tactics. A punishes a rival's whiffed Blast 2 / Ultimate (short rush, Dragon Dash into a
   rush, or a Blast 2 of its own from range), B reads a rush Blast 2 before it starts (side step out of its line),
   C extends a route that knocked the rival away (Dragon Homing, or a Blast 2 to finish him). Distances in Q8 game
   units (256 = 1). */
static inline int32_t ai_r101_scale_q8(int32_t v, int32_t mult_q8) { return (int32_t)(((int64_t)v * (int64_t)mult_q8) >> 8); }
static inline uint32_t ai_r101_diff_delay_60(uint8_t diff) {
    static const uint8_t k_delay[5] = { 36u, 26u, 18u, 13u, 10u };
    return (diff < 5u) ? k_delay[diff] : k_delay[4];
}
enum { AI_R101_PUNISH_NONE = 0, AI_R101_PUNISH_WHIFF_B2 = 1, AI_R101_PUNISH_COMBO_END = 2, AI_R101_PUNISH_WHIFF_GRAB = 3 };
enum { AI_R101_PACT_NONE = 0, AI_R101_PACT_SHORT_RUSH = 1, AI_R101_PACT_DASH_RUSH = 2, AI_R101_PACT_FAST_B2 = 3 };
typedef struct {
    int32_t dist_q8; uint16_t ticks_in_recov, est_recov_total; int32_t my_ki, b2_cost;
    uint8_t kind, my_hitstun, opp_guard, diff;
    int32_t p_dash_max_dist_q8, p_win_margin_q8, p_commit_prob_q8; uint32_t rng;
} AiR101PunishIn;
static inline int ai_r101_punish_decide(const AiR101PunishIn *in) {
    uint32_t react; int32_t rem, prob_q8;
    static const uint16_t k_diff_q8[5] = { 0u, 90u, 154u, 218u, 256u };
    if (in->my_hitstun || in->opp_guard || in->kind == AI_R101_PUNISH_NONE || in->diff == 0u) return AI_R101_PACT_NONE;
    react = ai_r101_diff_delay_60(in->diff);
    if (in->ticks_in_recov < react) return AI_R101_PACT_NONE; /* no frame-0 read */
    rem = ai_r101_scale_q8((int32_t)in->est_recov_total - (int32_t)in->ticks_in_recov, in->p_win_margin_q8);
    if (rem < 10) return AI_R101_PACT_NONE;
    prob_q8 = ai_r101_scale_q8(in->p_commit_prob_q8, k_diff_q8[in->diff < 5u ? in->diff : 4u]);
    if ((int32_t)(in->rng & 255u) >= prob_q8) return AI_R101_PACT_NONE;
    if (in->dist_q8 <= 2560) return AI_R101_PACT_SHORT_RUSH;
    if (in->dist_q8 <= in->p_dash_max_dist_q8 && in->my_ki >= 12000) {
        int32_t travel = (in->dist_q8 - 2560) / 358 + 8; /* Dragon Dash ~1.4 units a tick, 8 ticks to start */
        if (travel + 8 <= rem) return AI_R101_PACT_DASH_RUSH;
    }
    if (in->kind == AI_R101_PUNISH_WHIFF_B2 && in->b2_cost > 0 && in->my_ki >= in->b2_cost && in->dist_q8 <= 14080 && rem >= 22)
        return AI_R101_PACT_FAST_B2;
    return AI_R101_PACT_NONE;
}
enum { AI_R101_RUSH_NONE = 0, AI_R101_RUSH_SIDESTEP = 1, AI_R101_RUSH_JUMP = 2, AI_R101_RUSH_VANISH = 3 };
typedef struct {
    int32_t dist_q8, opp_ki, opp_rush_b2_cost, my_ki, prof_b2_dist_q8; uint16_t prof_b2_freq_q8, ticks_in_band;
    uint8_t opp_has_rush_b2, opp_facing_me, opp_rush_started, my_hitstun, diff;
    int32_t p_band_tol_q8, p_anticip_prob_q8, p_vanish_ki_q8; uint32_t rng;
} AiR101RushIn;
static inline int ai_r101_rush_b2_read(const AiR101RushIn *in) {
    int32_t center_q8, delta_q8, prob_q8;
    if (in->my_hitstun || !in->opp_has_rush_b2 || !in->opp_facing_me) return AI_R101_RUSH_NONE;
    if (in->opp_ki < in->opp_rush_b2_cost || in->diff < 2u) return AI_R101_RUSH_NONE;
    center_q8 = in->prof_b2_dist_q8 > 0 ? in->prof_b2_dist_q8 : 5632; /* 22 units unless the player's habit says */
    delta_q8 = in->dist_q8 - center_q8;
    if (delta_q8 < 0) delta_q8 = -delta_q8;
    if (delta_q8 > in->p_band_tol_q8) return AI_R101_RUSH_NONE;
    if (in->opp_rush_started) {
        if (in->my_ki >= in->p_vanish_ki_q8 * 390 && (in->rng % 100u) < (in->diff == 4u ? 75u : 50u)) return AI_R101_RUSH_VANISH;
        return (in->rng & 1u) == 0u ? AI_R101_RUSH_SIDESTEP : AI_R101_RUSH_JUMP;
    }
    if (in->ticks_in_band < 12u) return AI_R101_RUSH_NONE;
    prob_q8 = in->p_anticip_prob_q8 + (in->prof_b2_freq_q8 >> 2);
    if (in->diff == 2u) prob_q8 = (prob_q8 * 115) >> 8;
    if (in->diff == 3u) prob_q8 = (prob_q8 * 192) >> 8;
    if (prob_q8 > 205) prob_q8 = 205; /* never above 80%: never fully predictable */
    if ((int32_t)(in->rng & 255u) >= prob_q8) return AI_R101_RUSH_NONE;
    return ((in->rng >> 8) % 10u) < 6u ? AI_R101_RUSH_SIDESTEP : AI_R101_RUSH_JUMP; /* never a vanish before it starts */
}
enum { AI_R101_STAGE2_NONE = 0, AI_R101_STAGE2_HOMING = 1, AI_R101_STAGE2_FINISH_B2 = 2 };
typedef struct {
    int32_t dist_q8; uint16_t ticks_since_knockback; int32_t my_ki, b2_cost, opp_hp_pct;
    uint8_t opp_in_knockback, opp_recovered, b2_is_fast, stage_count, diff;
    int32_t p_min_ki_homing_q8, p_chase_max_ticks_q8, p_b2_finish_bias_q8; uint32_t rng;
} AiR101StageIn;
static inline int ai_r101_multistage_decide(const AiR101StageIn *in) {
    int can_b2, can_homing; int32_t max_win;
    if (!in->opp_in_knockback || in->opp_recovered || in->diff < 1u || in->stage_count >= 2u) return AI_R101_STAGE2_NONE;
    max_win = in->p_chase_max_ticks_q8 >> 8;
    if (in->ticks_since_knockback < 8u || (int32_t)in->ticks_since_knockback > max_win) return AI_R101_STAGE2_NONE;
    can_b2 = in->b2_is_fast && in->b2_cost > 0 && in->my_ki >= in->b2_cost && in->dist_q8 >= 2304 && in->dist_q8 <= 12800;
    can_homing = in->my_ki >= in->p_min_ki_homing_q8 * 390 && in->dist_q8 <= 16640 && in->stage_count == 0u;
    if (can_b2 && (in->opp_hp_pct <= 28 || !can_homing)) return AI_R101_STAGE2_FINISH_B2;
    if (!can_homing) return AI_R101_STAGE2_NONE;
    if (can_b2) return (int32_t)(in->rng & 255u) < in->p_b2_finish_bias_q8 ? AI_R101_STAGE2_FINISH_B2 : AI_R101_STAGE2_HOMING;
    return AI_R101_STAGE2_HOMING;
}
/* A tactic's try, judged 90 ticks later: B (an evasion) did its job if nothing landed on the fighter, A and C if they
   dealt 2% or more and more than they cost. */
static inline int ai_r101_try_hit(int kind, int32_t dealtPm, int32_t takenPm) {
    if (kind == 1) return takenPm <= 0;
    return dealtPm >= 20 && dealtPm > takenPm;
}

/* ---- Round 102: (E) the CPU's own rush Blast 2 is fired where the rival will be once it starts, not where he is:
   the distance after the start-up, from the closing speed (Q8 units a tick, + = closing). A rival who is reeling or
   down stays put; one who is side-stepping or vanishing is not rushed. */
static inline int ai_r102_rush_connects(int32_t dist_q8, int32_t closing_q8, int32_t startup, int32_t reach_q8, int evading, int stunned) {
    int32_t pred;
    if (evading) return 0;
    if (dist_q8 > reach_q8 * 2) return 0; /* never from twice its reach */
    pred = stunned ? dist_q8 : dist_q8 - closing_q8 * startup;
    if (pred < 0) pred = 0;
    return pred <= reach_q8;
}
/* (D) 1 v 1: a rival guarding up close is circled for his back. Ticks of guard before trying, and odds, by band. */
static inline int ai_r102_guard_wait(int band) { static const int w[5] = { 0, 0, 30, 24, 18 }; return w[band < 0 ? 0 : band > 4 ? 4 : band]; }
static inline int ai_r102_back_pct(int band) { static const int p[5] = { 0, 0, 30, 40, 50 }; return p[band < 0 ? 0 : band > 4 ? 4 : band]; }
/* Per fighter and tactic: switched off when, over 20+ tries, it lands under 15% and costs over twice what it deals. */
static inline int ai_r102_char_off(int32_t tries, int32_t hits, int32_t dealt, int32_t taken) {
    return tries >= 20 && hits * 100 < tries * 15 && taken > 2 * dealt;
}

/* ---- Round 103: the paired A/B. The same fight (fighters, costumes, teams) is run twice, every fighter's tactics
   switched the other way the second time; each fighter gives one difference (score on - score off), from which the
   fighters drawn cancel out. +1 on better beyond 2 standard errors, -1 worse, 0 not yet (minN pairs). */
static inline int ai_r103_paired(int32_t n, int64_t sum, int64_t sq, int32_t minN) {
    int64_t m, v;
    if (n < minN || n <= 0) return 0;
    m = sum * 10 / n; v = sq * 100 / n - m * m;
    if (v < 1) v = 1;
    if (m * m * n <= 4 * v) return 0;
    return m > 0 ? 1 : -1;
}

/* ---- Round 106: the learning files (r97 tune, r98 player, r101 tactics, r102 per fighter) carry a "# ..." line
   under their header, and every loader stopped at it: what was learnt was dropped at each start of the game. Skips
   blank space and whole lines that begin with '#', up to the next data. */
static inline void ai_skip_hash_lines(FILE *f) {
    int ch;
    for (;;) {
        do ch = fgetc(f); while (ch == ' ' || ch == '\n' || ch == '\r' || ch == '\t');
        if (ch != '#') { if (ch != EOF) ungetc(ch, f); return; }
        do ch = fgetc(f); while (ch != '\n' && ch != EOF);
    }
}

/* Round 100: the draw of fighters weighs far more than 6 small multipliers (r99 logs: 623 vs 265 after 24 fights).
   The part of the score a power gap explains is taken out: each doubling of power over the rivals' mean is worth
   +150 (at most +-300). */
static inline int32_t ai_r92_ilog2_q8(uint64_t x);
static inline int32_t ai_r100_power_adj(int64_t own, int64_t rivals) {
    int32_t d, a;
    if (own <= 0 || rivals <= 0) return 0;
    d = ai_r92_ilog2_q8((uint64_t)own) - ai_r92_ilog2_q8((uint64_t)rivals);
    a = d * 150 / 256;
    return a < -300 ? -300 : a > 300 ? 300 : a;
}
/* +1 the candidate takes over (better by over 2 standard errors), -1 dropped (worse by over 1, or maxN fights
   without a verdict), 0 more fights. */
static inline int ai_r97_decide(int32_t cn, int64_t csum, int64_t csq, int32_t bn, int64_t bsum, int64_t bsq, int32_t minN, int32_t maxN) {
    int64_t mc, mb, vc, vb, d, lhs, rhs;
    if (cn < minN || bn < minN || cn <= 0 || bn <= 0) return 0;
    mc = csum * 10 / cn; mb = bsum * 10 / bn;                  /* means x10 */
    vc = csq * 100 / cn - mc * mc; vb = bsq * 100 / bn - mb * mb; /* variances x100 */
    if (vc < 1) vc = 1;
    if (vb < 1) vb = 1;
    d = mc - mb;
    lhs = d * d * (int64_t)cn * bn;
    rhs = vc * bn + vb * cn;
    if (d > 0 && lhs > 4 * rhs) return 1;
    if (d < 0 && lhs > rhs) return -1;
    if (cn >= maxN) return -1;
    return 0;
}
/* Rechenberg's 1/5 rule over a window of 5 verdicts: wider steps when it often finds better, narrower when not. */
static inline int32_t ai_r97_sigma(int32_t sigmaQ8, int32_t trials, int32_t accepts) {
    if (trials < 5) return sigmaQ8;
    sigmaQ8 = (accepts * 5 >= trials) ? (sigmaQ8 * 294) >> 8 : (sigmaQ8 * 218) >> 8;
    return sigmaQ8 < 256 ? 256 : sigmaQ8 > 1024 ? 1024 : sigmaQ8; /* (never under 1 step: with this much noise smaller steps cannot be told apart) */
}

/* ---- Round 98: the player's habits (amiibo-like), only what shows on screen (actions, distance), never the pad.
   Histograms with integer exponential decay (x 248/256 per event: half-life ~22 events). */
#define AI_R98_PB 5 /* after a guard: 0 strikes back, 1 grabs, 2 keeps guarding (1.5 s), 3 dashes / steps away, 4 technique */
static inline void ai_r98_bump(uint16_t *arr, int n, int idx) {
    int i;
    for (i = 0; i < n; i++) arr[i] = (uint16_t)(((uint32_t)arr[i] * 248u) >> 8);
    if (idx >= 0 && idx < n) { uint32_t v = (uint32_t)arr[idx] + 256u; arr[idx] = (uint16_t)(v > 65000u ? 65000u : v); }
}
/* the share of idx in Q8 (256 = all), -1 under ~4 events */
static inline int ai_r98_share_q8(const uint16_t *arr, int n, int idx) {
    uint32_t sum = 0; int i;
    for (i = 0; i < n; i++) sum += arr[i];
    if (sum < 1024u || idx < 0 || idx >= n) return -1;
    return (int)((uint32_t)arr[idx] * 256u / sum);
}
static inline void ai_r98_ratio(uint16_t *used, uint16_t *opp, int did) {
    *used = (uint16_t)(((uint32_t)*used * 248u) >> 8);
    *opp = (uint16_t)(((uint32_t)*opp * 248u) >> 8);
    if (*opp < 65000u) { *opp = (uint16_t)(*opp + 256u); if (did) *used = (uint16_t)(*used + 256u); }
}
/* smoothed odds in Q8 with a prior worth priorW/256 events */
static inline int ai_r98_ratio_q8(uint16_t used, uint16_t opp, uint32_t priorQ8, uint32_t priorW) {
    uint32_t num = (uint32_t)used * 256u + priorQ8 * priorW, den = (uint32_t)opp + priorW;
    return den ? (int)(num / den) : (int)priorQ8;
}

/* Round 93: Hit's time, in game ticks (30 = 1 s). The anime's 0.1..0.5 s cannot be played in a fighting game: a
   punish here lands 27..44 ticks after its opening (r89 log) and a chase 6..45, so the times are those of a fight.
   mode 0 Salto Temporal (Manga): 1.0 s, the rival unaware the whole time, Hit at x2.
   mode 1 Retraso del Tiempo (Manga): 1.5 s, the rival at 50% (75% if he has over twice Hit's power).
   mode 2 Salto Temporal (Anime) by Pure Progress tier: 1.0 / 1.5 / 2.5 s, unaware 0.6 / 0.8 / 1.2 s.
   Cooldown 12 / 10 / 9 / 9 s, never under twice the time plus 4 s. A rival over twice Hit's power: half the time
   and he notices (no unaware part). */
typedef struct { int32_t dur, blind, cd, rivalRatePct, selfRatePct; } AiR93Ts;
static inline AiR93Ts ai_r93_ts(int mode, int tier, int strong) {
    AiR93Ts t;
    t.dur = 30; t.blind = 30; t.cd = 360; t.rivalRatePct = 100; t.selfRatePct = 200;
    if (mode == 1) { t.dur = 45; t.blind = 0; t.rivalRatePct = strong ? 75 : 50; t.selfRatePct = 100; return t; }
    if (mode == 2) {
        if (tier >= 2) { t.dur = 75; t.blind = 36; t.cd = 270; }
        else if (tier == 1) { t.dur = 45; t.blind = 24; t.cd = 270; }
        else { t.dur = 30; t.blind = 18; t.cd = 300; }
    }
    if (strong) { t.dur /= 2; t.blind = 0; }
    if (t.cd < t.dur * 2 + 120) t.cd = t.dur * 2 + 120;
    return t;
}
/* Pure Progress: every Time Skip that lands is a stack; 3 stacks tier 1 (+10% damage), 6 tier 2 (+30%). */
static inline int ai_r93_pp_tier(int stacks) { return stacks >= 6 ? 2 : stacks >= 3 ? 1 : 0; }
static inline int ai_r93_pp_dmg_pct(int tier) { return tier >= 2 ? 30 : tier == 1 ? 10 : 0; }
/* Round 94: Dyspo's Velocidad de la Luz Maxima by step (1, 2): speed, power, damage taken, ki per second. */
static inline int ai_r94_dy_speed_pct(int tier) { return tier >= 2 ? 180 : tier == 1 ? 140 : 100; }
static inline int ai_r94_dy_power_pct(int tier) { return tier >= 2 ? 10 : tier == 1 ? 5 : 0; }
static inline int ai_r94_dy_taken_pct(int tier) { return tier >= 2 ? 20 : tier == 1 ? 10 : 0; }
static inline int ai_r94_dy_ki_per_s(int tier) { return tier >= 2 ? 600 : tier == 1 ? 300 : 0; }
#define AI_R94_DY_MAX_TICKS 450
#define AI_R94_DY_COOLDOWN 600

/* Round 92: power level in clashes. log2 in Q8 (integers only; x >= 1 so __builtin_clzll never sees 0). */
static inline int32_t ai_r92_ilog2_q8(uint64_t x) {
    int msb; uint64_t frac;
    if (x < 1) x = 1;
    msb = 63 - __builtin_clzll(x);
    frac = msb >= 8 ? (x >> (msb - 8)) & 0xFF : (x << (8 - msb)) & 0xFF;
    return (int32_t)(msb * 256 + (int)frac);
}
/* The mash count's Q8 factor from the two fighters' power: +weight/256 per doubling (64: +25%), 0.5x..1.75x. */
static inline int32_t ai_r92_clash_factor_q8(int64_t own, int64_t other, int32_t weight) {
    int32_t d, f;
    if (own < 1) own = 1;
    if (other < 1) other = 1;
    if (weight <= 0) return 256;
    if (weight > 256) weight = 256;
    d = ai_r92_ilog2_q8((uint64_t)own) - ai_r92_ilog2_q8((uint64_t)other);
    f = 256 + (int32_t)((int64_t)d * weight / 256);
    return f < 128 ? 128 : f > 448 ? 448 : f;
}

/* Round 91 (r89 log: 144 routes landed, 1 chase): the route lands when its last step is pressed, while the rushing
   technique still plays; the 6..45 tick window was over before the rival flew. The window now counts from the
   fighter's own recovery: 4..60 ticks, the rival 12..80 away and reeling / blown away; 180 ticks at most in all. */
static inline int ai_r91_chase_ok(int sinceFree, int sinceLand, int32_t dist, int rivalStun) {
    return (sinceLand <= 180 && sinceFree >= 4 && sinceFree <= 60 && dist >= 12 && dist <= 80 && rivalStun) ? 1 : 0;
}
/* Round 91: a step 1 that found nothing at 12..60 (the rival stepped away, 22 of 58 drops) closes in with a dash. */
static inline int ai_r91_reclose_ok(int32_t dist, int rivalAttacking, int band) { return (band >= 2 && dist >= 12 && dist <= 60 && !rivalAttacking) ? 1 : 0; }

/* Round 90: TECH-DUD counter: a clean dud adds one, anything that made a projectile or damage resets, an interrupted
   cast changes nothing; 3 in a row is broken. */
static inline int ai_r90_dud_step(int count, int seen, int interrupted) { if (interrupted) return count; if (seen) return 0; return count < 100 ? count + 1 : count; }
static inline int ai_r90_dud_broken(int count) { return count >= 3; }
/* Round 90: MAX POWER pays its ultimate only if the ki MAX POWER can really reach does (learned cap, 0 = unknown). */
static inline int ai_r90_mp_ok(int32_t kiMax, int32_t ult, int32_t learnedCap) { int32_t cap = learnedCap > 0 ? learnedCap : kiMax; return (ult > 0 && cap >= ult) ? 1 : 0; }
/* Round 90: Broly's damage floor: 30% of the blow before his fury's defences (LSSJ, tier 2), 40% for the others. */
static inline int ai_r90_broly_floor(int pre, int tier) { if (pre <= 0) return 0; return (int)((long long)pre * (tier == 2 ? 30 : 40) / 100); }

/* Round 72: extend beam clash answer reach to 150 on Hard/Very Hard when ki >= 60000 for more beam struggles. */
static inline int ai_beam_clash_reach(int band, int32_t ki) {
    return (band >= 3 && ki >= 60000) ? 150 : 90;
}

/* Round 73: competitive mixup when step 1 is stopped by a frontal guard.
   Returns: 0 none, 1 grab (0xB5), 2 side-step around guard, 3 low Ground Slash follow-up. */
static inline int ai_blocked_step1_mix(int band, int32_t dist, int backSeen, uint32_t r100) {
    if (band < 2 || backSeen) return 0;
    if (dist <= 8) {
        if (band >= 3) return r100 < 45u ? 1 : (r100 < 75u ? 3 : 2);
        return r100 < 60u ? 1 : 0;
    }
    if (band >= 3 && dist <= 16) return r100 < 55u ? 2 : 0;
    return 0;
}

/* Round 73: subtle humanized reaction jitter under heavy pressure (applied only on band <= 2 since r78). */
static inline int ai_reaction_pressure_add(int hpPct, int swarmed) {
    if (hpPct < 30 && swarmed) return 2;
    if (swarmed) return 1;
    return 0;
}

/* Round 78 (log: 15 vanishes blocked by "would lose the chain" in 13 fights, e.g. ki 47603 vs 65900):
   allow defensive vanish when low HP (<35% with >=30000 ki) or high ki (>=50000) to avoid eating a full combo. */
static inline int ai_vanish_chain_ok_ex(int32_t ownKi, int32_t rivalKi, int hpPct, int32_t comboDmgPct) {
    if (ai_vanish_chain_ok(ownKi, rivalKi, comboDmgPct)) return 1;
    if (hpPct < 35 && ownKi >= 30000) return 1;
    if (ownKi >= 50000 && comboDmgPct >= 6) return 1;
    return 0;
}

/* Round 79 (log: 15 s hang in EftAura_SpawnSparks after bone 1.84467e+19):
   guard NaN, non-positive/huge len, tiny step, and cap sparks at 32. */
static inline int ai_aura_spark_count(float len, float step) {
    int c;
    if (!(len == len) || len <= 0.0f || len > 2000.0f || !(step == step) || step < 0.05f) return 1;
    if (step >= len) return 1;
    c = (int)(len / step + 1.0f);
    if (c < 1) c = 1;
    if (c > 32) c = 32;
    return c;
}

/* Round 79 (log: 0xC0000005 in EftEmit_LoadSet): unsigned bounds check catches negative indices too. */
static inline int ai_emit_idx_valid(int kind, int cat, int maxKind, int maxCat) {
    if (maxKind <= 0 || maxCat <= 0) return 0;
    return ((uint32_t)kind < (uint32_t)maxKind && (uint32_t)cat < (uint32_t)maxCat) ? 1 : 0;
}

/* Round 80 (log: drops step1 35/41 = 85.4%, melee 5.2%): Q8 range + closing velocity gate for combo step 1.
   Returns 0 if rival is evading, already out of reach, or projected distance in 3 ticks (100 ms) exceeds reach. */
static inline int ai_combo_step1_range_ok(int32_t dist_q8, int32_t prev_dist_q8, int32_t route_max_dist_q8, int opp_evading) {
    int32_t v_close_q8, proj_dist_q8;
    if (opp_evading || route_max_dist_q8 <= 0) return 0;
    v_close_q8 = prev_dist_q8 - dist_q8;
    proj_dist_q8 = dist_q8 - (v_close_q8 * 3);
    return (dist_q8 <= route_max_dist_q8 && proj_dist_q8 <= route_max_dist_q8) ? 1 : 0;
}

/* Round 80 (log: reads rival habit = 0 with sparse 16x16 matrix): 8x8 compressed bigram + unigram fallback in Q8.
   Macro states: 0:RUSH/ATK, 1:GUARD, 2:KI, 3:CHARGE, 4:MOVE/DASH, 5:SUPER, 6:EVADE/VANISH, 7:OTHER. */
typedef struct {
    uint8_t bi[8][8];
    uint8_t uni[8];
    uint8_t last_macro;
    uint8_t has_last;
} AiHabitQ8;

static inline uint8_t ai_act16_to_macro8(uint8_t act16) {
    static const uint8_t map[16] = {
        /* AC_FREE */    7u,
        /* AC_GUARD */   1u,
        /* AC_RUSH */    0u,
        /* AC_SMASH */   0u,
        /* AC_DASH */    4u,
        /* AC_KIBLAST */ 2u,
        /* AC_SUPER */   5u,
        /* AC_CHARGE */  3u,
        /* AC_VANISH */  6u,
        /* AC_SWAY */    6u,
        /* AC_GRAB */    0u,
        /* AC_STEP */    4u,
        /* AC_FLY */     4u,
        /* AC_DOWN */    7u,
        /* AC_HIT */     7u,
        /* AC_OTHER */   7u
    };
    return map[act16 & 15u];
}

/* Round 80c: record only macro-state transitions (c != last_macro) so bi[x][x] never saturates. */
static inline int ai_habit_record(AiHabitQ8 *h, uint8_t cur_act16) {
    uint8_t c = ai_act16_to_macro8(cur_act16);
    int i;
    if (h->has_last && c == h->last_macro) return 0;
    if (h->has_last) {
        uint8_t p = h->last_macro & 7u;
        if (h->bi[p][c] >= 240u) {
            for (i = 0; i < 8; i++) h->bi[p][i] >>= 1;
        }
        h->bi[p][c]++;
    }
    if (h->uni[c] >= 240u) {
        for (i = 0; i < 8; i++) h->uni[i] >>= 1;
    }
    h->uni[c]++;
    h->last_macro = c;
    h->has_last = 1u;
    return 1;
}

static inline int ai_habit_predict(const AiHabitQ8 *h, uint8_t cur_act16, int32_t threshold_q8, uint8_t *out_macro, int *out_conf_pct) {
    uint8_t p = ai_act16_to_macro8(cur_act16);
    uint32_t sum = 0u, bv = 0u;
    uint8_t best = 7u;
    int i;
    if (out_conf_pct) *out_conf_pct = 0;
    for (i = 0; i < 8; i++) {
        uint32_t v = h->bi[p][i];
        sum += v;
        if (v > bv) { bv = v; best = (uint8_t)i; }
    }
    if (sum < 3u) {
        sum = 0u; bv = 0u; best = 7u;
        for (i = 0; i < 8; i++) {
            uint32_t v = h->uni[i];
            sum += v;
            if (v > bv) { bv = v; best = (uint8_t)i; }
        }
        if (sum < 5u) return 0;
    }
    if (best == 7u) return 0;
    {
        int32_t q8 = (int32_t)((bv * 256u) / sum);
        if (q8 >= threshold_q8) {
            if (out_macro) *out_macro = best;
            if (out_conf_pct) *out_conf_pct = (int)((bv * 100u) / sum);
            return 1;
        }
    }
    return 0;
}

/* Round 81: trailing Blast 2 inside combo routes (1: rush>HF>B2, 6: GS>tornado>B2, 0/10 in r80c)
   fires only when the rival is reeling, down, or turned away within reach. */
static inline int ai_r81_cond_b2_ok(int rivalHitstun, int rivalDown, int rivalBack, int32_t dist) {
    return ((rivalHitstun || rivalDown || rivalBack) && dist <= 32) ? 1 : 0;
}

/* Round 81: archetype Q8 route multipliers (0 Rusher, 1 Hybrid, 2 Zoner, 3 Giant) clamped per band. */
static inline int32_t ai_r81_clamp_arch_q8(int32_t w, int arch) {
    static const int32_t lo[4] = {220, 180, 140, 160};
    static const int32_t hi[4] = {380, 330, 280, 340};
    int a = (arch >= 0 && arch < 4) ? arch : 1;
    if (w < lo[a]) return lo[a];
    if (w > hi[a]) return hi[a];
    return w;
}

static inline int32_t ai_r81_arch_route_q8(int arch, int route) {
    int32_t w = 256;
    int r = route & 7;
    if (arch == 0) { if (r == 0 || r == 4 || r == 5) w = 320; else if (r == 1 || r == 6) w = 220; }
    else if (arch == 2) { if (r == 1 || r == 6) w = 280; else if (r == 4) w = 180; }
    else if (arch == 3) { if (r == 4 || r == 7) w = 340; else if (r == 2 || r == 3 || r == 6) w = 160; }
    else { if (r == 0 || r == 4) w = 290; }
    return ai_r81_clamp_arch_q8(w, arch);
}

/* Round 81 (log: MAX POWER faded 29.4% because entries required d>50): allow entry only at d<=40
   or when the rival is reeling/knocked down. */
static inline int ai_r81_mp_entry_ok(int32_t dist, int rivalHitstun, int rivalDown) {
    return (dist <= 40 || rivalHitstun || rivalDown) ? 1 : 0;
}

/* Round 81b: refined MAX POWER entry window (r81 faded 46.7% by entering at d<=40 vs free standing rival). */
static inline int ai_r81b_mp_window_ok(int32_t dist, int rivalStun, int rivalDown, int rivalCharging, int rivalRecovering,
                                       int32_t ki, int32_t ultCost, int32_t decayPerTick) {
    int32_t dec = decayPerTick > 0 ? decayPerTick : 0;
    if (dec > 1000) dec = 1000;
    if (ultCost <= 0) return 0;
    if (dist <= 40) {
        return ((rivalStun || rivalDown) && ki >= ultCost + dec * 45) ? 1 : 0;
    }
    if (dist <= 75) {
        return ((rivalDown || rivalCharging || rivalRecovering) && ki >= ultCost + dec * 60) ? 1 : 0;
    }
    return 0;
}

/* Round 81b: NULL guard check matching EftShot_BuildParam after MODEL-FALLBACK. */
static inline int ai_r81b_shot_src_ok(const void *param, const void *srcDef) {
    return (param != 0 && srcDef != 0) ? 1 : 0;
}

/* Round 82: texture chain offset guard (rejects out-of-range, unaligned, zero/self-loop offsets). */
static inline int ai_r82_tex_next_ok(uint32_t curOff, uint32_t nextOff, uint32_t maxSize) {
    if (nextOff == 0u || (nextOff & 3u) != 0u || nextOff >= maxSize) return 0;
    if (curOff >= maxSize || nextOff > maxSize - curOff) return 0;
    return 1;
}

/* Round 82: Blast 2 in neutral requires real opening; beams stay outside step-in barrier (d > 8). */
static inline int ai_r82_b2_neutral_ok(int rivalStun, int rivalDown, int rivalCharging, int rivalBack, int rush, int32_t dist) {
    if (!rush && dist <= 8) return 0;
    return (rivalStun || rivalDown || rivalCharging || rivalBack) ? 1 : 0;
}

/* Round 82: push aggressively inside MAX POWER when <= 60 ticks of ki remain above ultimate cost. */
static inline int ai_r82_mp_push_window(int32_t ki, int32_t ultCost, int32_t decayPerTick) {
    int32_t dec = decayPerTick > 0 ? decayPerTick : 150;
    return (ultCost > 0 && ki >= ultCost && (ki - ultCost) <= dec * 60) ? 1 : 0;
}

/* Round 82: Beam Clash acceptance (my_ki >= 90% opp_ki, HP > 30%, d=25..150). */
static inline int ai_r82_beam_clash_ok(int32_t myKi, int32_t oppKi, int myHpPct, int32_t dist) {
    if (myHpPct <= 30 || dist < 25 || dist > 150) return 0;
    if (oppKi > 0 && myKi * 10 < oppKi * 9) return 0;
    return 1;
}

/* Round 82: vanish chain cap by difficulty band (Normal 2, Hard 4, Very Hard 6). */
static inline int ai_r82_vanish_cap(int band) {
    if (band >= 4) return 6;
    if (band == 3) return 4;
    if (band == 2) return 2;
    return 1;
}
#endif
