/*
 * mech_r124_wheel.h -- Round 124: the adaptation wheel (a dharma wheel of 8 spokes), 60 ticks/s.
 * Design and first code: Neon (reviewed and fitted to the port). When an adapting fighter completes his adaptation
 * the wheel turns 1/8, the bar starts again and he heals a little (10 / 8 / 6 / 5 % of max life, then nothing).
 *   - Saitama (825/826): his fill is his adaptation; each turn raises the staircase of his power against the rival
 *     (never lower after a turn). Serious keeps the turns and climbs the upper staircase.
 *   - Gomah: 50 stacks fill one turn.
 *   - Hildegarn: small hits taken while not attacking fill it (resistance up to 45 %); each turn leaves a permanent
 *     6 % (cap 24 %, total cap 55 %); a hit of 20 % of his life or more cracks it (fill lost, turns kept).
 *   - Shaggy: a percentage dial (an event per phase, no heal). Moro / Broly / Ego: a pulse per quarter (no heal).
 * Pure C99, static inline only, integer arithmetic, deterministic, no heap, no <string.h>, no <time.h>, no float,
 * no rand(), one loop variable per function. Tested in port/tests/r118/test_mech_r124.c.
 */
#ifndef MECH_R124_WHEEL_H
#define MECH_R124_WHEEL_H

#define MECH_R124_HZ                60
#define MECH_R124_FILL_MAX          1000
#define MECH_R124_TURN_CD_TICKS     480  /* 8 s at least between turns (round 125: was 2.5 s) */
#define MECH_R124_SND_CD_TICKS      30   /* 0.5 s at least between wheel sounds */
#define MECH_R124_BREAK_VIS_TICKS   90   /* 1.5 s of cracks / shake */
#define MECH_R124_MAX_SCALE_TURNS   5    /* V: the top of the staircase and the steady aura */

#define MECH_R124_POW_MAX           9000000000000000000LL

/* The mechanic bar kinds (Port_MechHud o[0]); 7 is new for Hildegarn */
#define MECH_R124_KIND_NONE         0
#define MECH_R124_KIND_MORO         1
#define MECH_R124_KIND_GOMAH        2
#define MECH_R124_KIND_BROLY        3
#define MECH_R124_KIND_EGO          4
#define MECH_R124_KIND_SAITAMA      5
#define MECH_R124_KIND_SHAGGY       6
#define MECH_R124_KIND_HILDEGARN    7

#define MECH_R124_EVT_NONE          0
#define MECH_R124_EVT_TURN          1
#define MECH_R124_EVT_BREAK         2
#define MECH_R124_EVT_AWAKEN        3    /* reached turn V */
#define MECH_R124_EVT_PHASE_UP      4    /* Shaggy's dial */
#define MECH_R124_EVT_THRESHOLD     5    /* Moro / Broly / Ego pulse */

#define MECH_R124_SND_NONE          0
#define MECH_R124_SND_TURN          1
#define MECH_R124_SND_BREAK         2
#define MECH_R124_SND_AWAKEN        3
#define MECH_R124_SND_PHASE         4
#define MECH_R124_SND_PULSE         5

#define MECH_R124_FX_NONE           0
#define MECH_R124_FX_TURN           1
#define MECH_R124_FX_BREAK          2
#define MECH_R124_FX_AWAKEN         3
#define MECH_R124_FX_PULSE          4

#define MECH_R124_SAITAMA_ESC_PCT   20
#define MECH_R124_SAITAMA_ESC_PM    150
#define MECH_R124_SAITAMA_HARDER_PM 300  /* each turn makes the next fill 30 % slower (r124_sai_lin) */
#define MECH_R124_SAITAMA_PACE_PM   650  /* round 125: a step counts 65 % (the first fight turned every 13 s; now about 34, 62, 95, 135 s) */
#define MECH_R124_GOMAH_STEP_STACKS 50
#define MECH_R124_HILD_ADAPT_MAX    45
#define MECH_R124_HILD_HIT_PM       200  /* +9 adapt of 45 */
#define MECH_R124_HILD_BREAK_PCT    20
#define MECH_R124_HILD_RES_PER_TURN 6
#define MECH_R124_HILD_RES_CAP      24
#define MECH_R124_HILD_TOTAL_CAP    55

/* Heal per turn in per mille of max life (turns 1..4: 29 % in all) */
static const int MECH_R124_HEAL_TBL[5] = { 0, 100, 80, 60, 50 };

/* Saitama's staircase (% of the rival) over turns 0..5, and the top */
static const int MECH_R124_SAITAMA_NORM_PCT[7] = { 70,  90, 105, 118, 130, 140, 150 };
static const int MECH_R124_SAITAMA_SER_PCT[7]  = { 100, 120, 135, 150, 165, 180, 190 };

static inline void mech_r124_zero(void *ptr, int bytes) {
    unsigned char *b;
    int i;
    b = (unsigned char *)ptr;
    if (!b || bytes <= 0) return;
    for (i = 0; i < bytes; i++) b[i] = 0u;
}

static inline int mech_r124_clamp(int v, int lo, int hi) {
    if (v < lo) return lo;
    if (v > hi) return hi;
    return v;
}

static inline long long mech_r124_mul_pct_ll(long long val, int pct) {
    long long q, r, r_part;
    if (val <= 0LL || pct <= 0) return 0LL;
    q = val / 100LL;
    r = val % 100LL;
    r_part = (r * (long long)pct + 50LL) / 100LL;
    if (q > (MECH_R124_POW_MAX - r_part) / (long long)pct) return MECH_R124_POW_MAX;
    return q * (long long)pct + r_part;
}

static inline long long mech_r124_mul_q8_ll(long long val, int q8) {
    long long hi, lo, lo_part;
    if (val <= 0LL || q8 <= 0) return 0LL;
    hi = val >> 8;
    lo = val & 255LL;
    lo_part = (lo * (long long)q8 + 128LL) >> 8;
    if (hi > (MECH_R124_POW_MAX - lo_part) / (long long)q8) return MECH_R124_POW_MAX;
    return hi * (long long)q8 + lo_part;
}

typedef struct {
    int kind;             /* MECH_R124_KIND_* */
    int fill_pm;          /* 0..1000 */
    int turns;            /* completed turns (0..255); Shaggy: phase; pulses: quarter */
    int pending_heal_pm;  /* heal waiting, per mille of max life */
    int last_heal_pm;     /* heal of the latest turn (HUD) */
    int broken;           /* 1 while cracked (Hildegarn) */
    int broken_ticks;     /* cracks / shake timer */
    int turn_cd_ticks;
    int snd_cd_ticks;
    int can_heal;         /* Saitama / Gomah / Hildegarn */
    int has_wheel;        /* 1: the wheel; 0: dial / pulse */
    int residue_pct;      /* the permanent part (HUD) */
    int prev_src;         /* the glue's last seen source value (Gomah stacks) */
    unsigned char event_seq;   /* one more per event, wraps */
    unsigned char event_type;  /* MECH_R124_EVT_* */
    unsigned char snd_req;     /* MECH_R124_SND_* for the glue */
    unsigned char fx_req;      /* MECH_R124_FX_* for the glue */
} MechR124Wheel;

static inline int mech_r124_wheel_heal_pm(int turn) {
    if (turn < 1 || turn > 4) return 0;
    return MECH_R124_HEAL_TBL[turn];
}

static inline void mech_r124_wheel_reset(MechR124Wheel *w, int kind) {
    if (!w) return;
    mech_r124_zero(w, (int)sizeof(*w));
    w->kind = kind;
    if (kind == MECH_R124_KIND_SAITAMA || kind == MECH_R124_KIND_GOMAH || kind == MECH_R124_KIND_HILDEGARN) {
        w->can_heal = 1;
        w->has_wheel = 1;
    }
}

static inline void mech_r124_emit_sound(MechR124Wheel *w, unsigned char snd) {
    if (!w || snd == MECH_R124_SND_NONE) return;
    if (w->snd_cd_ticks <= 0) {
        w->snd_req = snd;
        w->snd_cd_ticks = MECH_R124_SND_CD_TICKS;
    }
}

/* A 1/8 turn: the fill starts again, one more turn, the heal and the HUD event. */
static inline void mech_r124_wheel_turn(MechR124Wheel *w) {
    int heal, t;
    if (!w) return;
    w->fill_pm = 0;
    if (w->turns < 255) w->turns++;
    w->broken = 0;
    w->broken_ticks = 0;
    w->turn_cd_ticks = MECH_R124_TURN_CD_TICKS;
    heal = w->can_heal ? mech_r124_wheel_heal_pm(w->turns) : 0;
    w->last_heal_pm = heal;
    if (heal > 0) w->pending_heal_pm = mech_r124_clamp(w->pending_heal_pm + heal, 0, 1000);
    w->event_seq = (unsigned char)((w->event_seq + 1u) & 0xFFu);
    if (w->turns == MECH_R124_MAX_SCALE_TURNS) {
        w->event_type = MECH_R124_EVT_AWAKEN;
        w->fx_req = MECH_R124_FX_AWAKEN;
        mech_r124_emit_sound(w, MECH_R124_SND_AWAKEN);
    } else {
        w->event_type = MECH_R124_EVT_TURN;
        w->fx_req = MECH_R124_FX_TURN;
        mech_r124_emit_sound(w, MECH_R124_SND_TURN);
    }
    if (w->kind == MECH_R124_KIND_HILDEGARN) {
        w->residue_pct = mech_r124_clamp(w->turns * MECH_R124_HILD_RES_PER_TURN, 0, MECH_R124_HILD_RES_CAP);
    } else if (w->kind == MECH_R124_KIND_SAITAMA) {
        t = mech_r124_clamp(w->turns, 0, MECH_R124_MAX_SCALE_TURNS);
        w->residue_pct = MECH_R124_SAITAMA_NORM_PCT[t] - MECH_R124_SAITAMA_NORM_PCT[0];
    }
}

/* Adaptation progress in per mille. Returns 1 if the wheel turned now. */
static inline int mech_r124_wheel_feed(MechR124Wheel *w, int enabled, int amount_pm, int kind, int alive) {
    if (!w || !enabled || !alive || amount_pm <= 0) return 0;
    if (w->kind == MECH_R124_KIND_NONE && kind != MECH_R124_KIND_NONE) mech_r124_wheel_reset(w, kind);
    if (!w->has_wheel) return 0;
    w->fill_pm = mech_r124_clamp(w->fill_pm + amount_pm, 0, MECH_R124_FILL_MAX);
    if (w->fill_pm > 0 && w->broken) w->broken = 0; /* filling again mends the cracks */
    if (w->fill_pm >= MECH_R124_FILL_MAX && w->turn_cd_ticks <= 0) {
        mech_r124_wheel_turn(w);
        return 1;
    }
    return 0;
}

/* One tick. Returns 1 if a full wheel held by the cooldown turns now. */
static inline int mech_r124_wheel_tick(MechR124Wheel *w, int enabled, int alive) {
    if (!w || !enabled) return 0;
    if (w->snd_cd_ticks > 0) w->snd_cd_ticks--;
    if (w->broken_ticks > 0) w->broken_ticks--;
    if (w->turn_cd_ticks > 0) w->turn_cd_ticks--;
    if (alive && w->has_wheel && !w->broken && w->fill_pm >= MECH_R124_FILL_MAX && w->turn_cd_ticks <= 0) {
        mech_r124_wheel_turn(w);
        return 1;
    }
    return 0;
}

/* Cracks the wheel (Hildegarn, a heavy hit): the fill is lost, the turns stay. */
static inline int mech_r124_wheel_break(MechR124Wheel *w, int enabled) {
    if (!w || !enabled || !w->has_wheel) return 0;
    w->fill_pm = 0;
    w->pending_heal_pm = 0;
    w->last_heal_pm = 0;
    w->broken = 1;
    w->broken_ticks = MECH_R124_BREAK_VIS_TICKS;
    w->event_seq = (unsigned char)((w->event_seq + 1u) & 0xFFu);
    w->event_type = MECH_R124_EVT_BREAK;
    w->fx_req = MECH_R124_FX_BREAK;
    mech_r124_emit_sound(w, MECH_R124_SND_BREAK);
    return 1;
}

/* The heal waiting: never at 0 life, never past the max. Returns the new life. */
static inline int mech_r124_wheel_apply_heal(MechR124Wheel *w, int cur_hp, int max_hp) {
    long long add, next;
    if (!w || w->pending_heal_pm <= 0) return cur_hp;
    if (cur_hp <= 0 || max_hp <= 0) {
        w->pending_heal_pm = 0;
        return cur_hp;
    }
    add = ((long long)max_hp * (long long)w->pending_heal_pm + 500LL) / 1000LL;
    next = (long long)cur_hp + add;
    if (next > (long long)max_hp) next = (long long)max_hp;
    w->pending_heal_pm = 0;
    return (int)next;
}

static inline int mech_r124_wheel_pop_snd(MechR124Wheel *w) {
    int s;
    if (!w) return MECH_R124_SND_NONE;
    s = (int)w->snd_req;
    w->snd_req = MECH_R124_SND_NONE;
    return s;
}

static inline int mech_r124_wheel_pop_fx(MechR124Wheel *w) {
    int f;
    if (!w) return MECH_R124_FX_NONE;
    f = (int)w->fx_req;
    w->fx_req = MECH_R124_FX_NONE;
    return f;
}

/* Saitama: his power against the rival in %, on the staircase of his turns (never lower after a turn). */
static inline int mech_r124_saitama_ratio_pct(const MechR124Wheel *w, int is_serious) {
    int t, lo, hi, fill;
    t = w ? mech_r124_clamp(w->turns, 0, MECH_R124_MAX_SCALE_TURNS) : 0;
    fill = w ? mech_r124_clamp(w->fill_pm, 0, MECH_R124_FILL_MAX) : 0;
    if (is_serious) {
        lo = MECH_R124_SAITAMA_SER_PCT[t];
        hi = MECH_R124_SAITAMA_SER_PCT[t + 1];
    } else {
        lo = MECH_R124_SAITAMA_NORM_PCT[t];
        hi = MECH_R124_SAITAMA_NORM_PCT[t + 1];
    }
    return lo + ((hi - lo) * fill + 500) / 1000;
}

static inline long long mech_r124_saitama_power_ll(const MechR124Wheel *w, long long rival_power_ll, int is_serious) {
    return mech_r124_mul_pct_ll(rival_power_ll, mech_r124_saitama_ratio_pct(w, is_serious));
}

/* Saitama: a linear fill step from a step given in per mille, slower by 25 % per turn already made. */
static inline int mech_r124_saitama_lin_step(const MechR124Wheel *w, int step_pm) {
    int t;
    if (step_pm <= 0) return 0;
    t = w ? mech_r124_clamp(w->turns, 0, 8) : 0;
    return (int)((long long)step_pm * MECH_R124_SAITAMA_PACE_PM / (1000LL + (long long)MECH_R124_SAITAMA_HARDER_PM * t));
}

static inline int mech_r124_saitama_on_rival_scale(MechR124Wheel *w, int enabled, long long prev_rival_ll,
                                                   long long new_rival_ll, int alive) {
    long long thr;
    if (!w || !enabled || !alive || prev_rival_ll <= 0LL) return 0;
    thr = mech_r124_mul_pct_ll(prev_rival_ll, 100 + MECH_R124_SAITAMA_ESC_PCT);
    if (new_rival_ll < thr) return 0;
    return mech_r124_wheel_feed(w, enabled, MECH_R124_SAITAMA_ESC_PM, MECH_R124_KIND_SAITAMA, alive);
}

/* Gomah: 50 stacks fill the first turn, 100 the second, 150 the third... (he takes many small hits: the heal must
   not all come in a few seconds). */
static inline int mech_r124_gomah_on_stacks(MechR124Wheel *w, int enabled, int prev_stacks, int new_stacks, int alive) {
    int delta;
    if (!w || !enabled || !alive || new_stacks <= prev_stacks) return 0;
    delta = new_stacks - prev_stacks;
    if (delta > 1000) delta = 1000;
    delta = delta * (MECH_R124_FILL_MAX / MECH_R124_GOMAH_STEP_STACKS) / (1 + mech_r124_clamp(w->turns, 0, 8));
    if (delta < 1) delta = 1;
    return mech_r124_wheel_feed(w, enabled, delta, MECH_R124_KIND_GOMAH, alive);
}

static inline int mech_r124_hildegarn_residue_pct(const MechR124Wheel *w) {
    if (!w) return 0;
    return mech_r124_clamp(w->turns * MECH_R124_HILD_RES_PER_TURN, 0, MECH_R124_HILD_RES_CAP);
}

/* Hildegarn: what he shrugs off in % (the permanent part + the fill 0..45, at most 55). */
static inline int mech_r124_hildegarn_resist_pct(const MechR124Wheel *w) {
    int res, act;
    if (!w) return 0;
    res = mech_r124_hildegarn_residue_pct(w);
    act = w->broken ? 0 : ((w->fill_pm * MECH_R124_HILD_ADAPT_MAX + 500) / 1000);
    return mech_r124_clamp(res + act, 0, MECH_R124_HILD_TOTAL_CAP);
}

/* Hildegarn hit: -1 cracked (that hit +15 %), 1 turned, 0 else. */
static inline int mech_r124_hildegarn_on_hit(MechR124Wheel *w, int enabled, int dmg_hp, int max_hp, int is_attacking, int alive) {
    if (!w || !enabled || max_hp <= 0 || dmg_hp <= 0) return 0;
    if ((long long)dmg_hp * 100LL >= (long long)max_hp * (long long)MECH_R124_HILD_BREAK_PCT) {
        mech_r124_wheel_break(w, enabled);
        return -1;
    }
    if (is_attacking || !alive) return 0;
    return mech_r124_wheel_feed(w, enabled, MECH_R124_HILD_HIT_PM, MECH_R124_KIND_HILDEGARN, alive);
}

/* Shaggy's dial: an event when the phase goes up (no heal). */
static inline int mech_r124_shaggy_on_phase(MechR124Wheel *w, int enabled, int phase_idx, int fill_pm) {
    int p;
    if (!w || !enabled) return 0;
    p = mech_r124_clamp(phase_idx, 0, 4);
    w->fill_pm = mech_r124_clamp(fill_pm, 0, MECH_R124_FILL_MAX);
    if (p > w->turns) {
        w->turns = p;
        w->event_seq = (unsigned char)((w->event_seq + 1u) & 0xFFu);
        w->event_type = MECH_R124_EVT_PHASE_UP;
        w->fx_req = MECH_R124_FX_PULSE;
        mech_r124_emit_sound(w, MECH_R124_SND_PHASE);
        return 1;
    }
    if (p < w->turns) w->turns = p;
    return 0;
}

/* Moro / Broly / Ego: a pulse when a threshold is crossed upwards (no heal, no rule changes). */
static inline int mech_r124_pulse_update(MechR124Wheel *w, int enabled, int val, int max_val, int threshold_count) {
    int pm, tc, tier;
    if (!w || !enabled || max_val <= 0) return 0;
    pm = (val <= 0) ? 0 : (val >= max_val ? 1000 : (int)(((long long)val * 1000LL) / (long long)max_val));
    w->fill_pm = mech_r124_clamp(pm, 0, 1000);
    tc = mech_r124_clamp(threshold_count, 1, 8);
    tier = (w->fill_pm * tc) / 1000;
    if (tier > w->turns) {
        w->turns = tier;
        w->event_seq = (unsigned char)((w->event_seq + 1u) & 0xFFu);
        w->event_type = MECH_R124_EVT_THRESHOLD;
        w->fx_req = MECH_R124_FX_PULSE;
        mech_r124_emit_sound(w, MECH_R124_SND_PULSE);
        return 1;
    }
    w->turns = tier;
    return 0;
}

/* The HUD words (always >= 0): o[6] turns | seq<<8 | type<<16 | broken<<19 | heal%<<20 | wheel<<27;
   o[7] fill | residue<<10 | crack anim<<17. */
static inline int mech_r124_pack_o6(const MechR124Wheel *w) {
    unsigned int u, heal_pct;
    if (!w) return 0;
    heal_pct = (unsigned int)mech_r124_clamp(w->last_heal_pm / 10, 0, 100);
    u = ((unsigned int)mech_r124_clamp(w->turns, 0, 255)) & 0xFFu;
    u |= ((unsigned int)w->event_seq & 0xFFu) << 8;
    u |= ((unsigned int)w->event_type & 0x07u) << 16;
    u |= (w->broken ? 1u : 0u) << 19;
    u |= (heal_pct & 0x7Fu) << 20;
    u |= (w->has_wheel ? 1u : 0u) << 27;
    return (int)u;
}

static inline int mech_r124_pack_o7(const MechR124Wheel *w) {
    unsigned int u, brk;
    if (!w) return 0;
    brk = (unsigned int)mech_r124_clamp((w->broken_ticks * 255) / MECH_R124_BREAK_VIS_TICKS, 0, 255);
    u = ((unsigned int)mech_r124_clamp(w->fill_pm, 0, 1000)) & 0x3FFu;
    u |= ((unsigned int)mech_r124_clamp(w->residue_pct, 0, 100) & 0x7Fu) << 10;
    u |= (brk & 0xFFu) << 17;
    return (int)u;
}

static inline int mech_r124_unpack_turns(int o6)     { return (int)((unsigned int)o6 & 0xFFu); }
static inline int mech_r124_unpack_seq(int o6)       { return (int)(((unsigned int)o6 >> 8) & 0xFFu); }
static inline int mech_r124_unpack_evt(int o6)       { return (int)(((unsigned int)o6 >> 16) & 0x07u); }
static inline int mech_r124_unpack_broken(int o6)    { return (int)(((unsigned int)o6 >> 19) & 0x01u); }
static inline int mech_r124_unpack_heal_pct(int o6)  { return (int)(((unsigned int)o6 >> 20) & 0x7Fu); }
static inline int mech_r124_unpack_has_wheel(int o6) { return (int)(((unsigned int)o6 >> 27) & 0x01u); }
static inline int mech_r124_unpack_fill_pm(int o7)   { return (int)((unsigned int)o7 & 0x3FFu); }
static inline int mech_r124_unpack_residue(int o7)   { return (int)(((unsigned int)o7 >> 10) & 0x7Fu); }
static inline int mech_r124_unpack_brk_anim(int o7)  { return (int)(((unsigned int)o7 >> 17) & 0xFFu); }

#endif /* MECH_R124_WHEEL_H */
