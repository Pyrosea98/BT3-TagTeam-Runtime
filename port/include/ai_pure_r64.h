/* Rounds 64-69: pure helpers of the CPU brain and the stability guards. Integer or 32-bit float only (no 64-bit
   integer to floating point: the port has no __floatdidf), no allocation, no game state: the game code and
   port/tests/r64/test_ai_pure.c both include this file. */
#ifndef AI_PURE_R64_H
#define AI_PURE_R64_H
#include <stdint.h>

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
static inline int ai_act_class(int a, int attack, int hitstun, int down, int flying, int evasive, int technique) {
    if (a < 0) return AC_OTHER;
    if (down) return AC_DOWN;
    if (hitstun) return AC_HIT;
    if (a == 0x44) return AC_RUSH;
    if (a >= 0xF0 && a <= 0xF3) return AC_GUARD;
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

/* Round 73: subtle humanized reaction jitter under heavy pressure (keeps Very Hard floor 6..8 ticks intact). */
static inline int ai_reaction_pressure_add(int hpPct, int swarmed) {
    if (hpPct < 30 && swarmed) return 2;
    if (swarmed) return 1;
    return 0;
}
#endif
