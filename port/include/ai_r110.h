/*
 * ai_r110.h - Escalera de dificultad (ronda 110) para BT3-Native (30 ticks/s)
 * C99 puro, solo aritmetica entera (Q8 = 256, x100, x1000). Sin float/double ni malloc.
 * Valores de las curvas: medidos en la IA de Sparking! ZERO (INFORME-IA-SPARKING-ZERO.md, volcado de solo lectura
 * con UE4SS); codigo propio (Neon), integrado en mod_cpu_tactics_native.inc (ct_r110_*).
 */
#ifndef AI_R110_H
#define AI_R110_H

#include <stdint.h>
#include <stddef.h>
#include <stdio.h>
/* no <string.h>: btl_act_j.c declares its own memset */
static inline void ai_r110_zero(void *p, size_t n) { unsigned char *b = (unsigned char *)p; while (n--) *b++ = 0; }

#define AI_R110_Q8_ONE          256
#define AI_R110_TICK_HZ         30
#define AI_R110_MAX_FIGHTERS    16
#define AI_R110_ACTION_SLOTS    16
#define AI_R110_HIST_LEN        8
#define AI_R110_PLAN_TICKS      300  /* 10 s a 30 ticks/s (DefaultRepeatedInterval = 10) */

/* 0. Helpers puros de interpolacion entera */
typedef struct {
    int x;
    int y;
} AiR110Pt;

static inline int ai_r110_clamp(int v, int lo, int hi) {
    if (v < lo) return lo;
    if (v > hi) return hi;
    return v;
}

/* Interpolacion lineal entera con redondeo al mas cercano */
static inline int ai_r110_lerp_pts(const AiR110Pt *pts, int count, int x) {
    if (!pts || count <= 0) return 0;
    if (x <= pts[0].x) return pts[0].y;
    if (x >= pts[count - 1].x) return pts[count - 1].y;
    for (int i = 0; i < count - 1; i++) {
        if (x >= pts[i].x && x <= pts[i + 1].x) {
            int dx = pts[i + 1].x - pts[i].x;
            if (dx <= 0) return pts[i].y;
            long long dy = (long long)(pts[i + 1].y - pts[i].y);
            long long num = dy * (long long)(x - pts[i].x);
            if (num >= 0) num += (long long)(dx / 2);
            else          num -= (long long)(dx / 2);
            return pts[i].y + (int)(num / (long long)dx);
        }
    }
    return pts[count - 1].y;
}

static inline int ai_r110_x1000_to_q8(int v_x1000) {
    if (v_x1000 >= 0) return (int)(((long long)v_x1000 * 256LL + 500LL) / 1000LL);
    return (int)(((long long)v_x1000 * 256LL - 500LL) / 1000LL);
}

static inline int ai_r110_ms_to_ticks(int ms) {
    if (ms <= 0) return 0;
    return (ms * AI_R110_TICK_HZ + 500) / 1000;
}

/* 1 & 2. Niveles (1..5) y familias de reaccion */
typedef enum {
    AI_R110_REACT_MELEE_GUARD = 0, /* CombativesGuard   -> DefenseType */
    AI_R110_REACT_KI_GUARD    = 1, /* BulletGuard       -> DefenseType */
    AI_R110_REACT_FAST_AVOID  = 2, /* FastAvoidance     -> DefenseType */
    AI_R110_REACT_Z_COUNTER   = 3, /* ZCounter/SuperCnt -> General */
    AI_R110_REACT_THROW_ESC   = 4, /* ThrowEscape       -> General */
    AI_R110_REACT_BLOWN_AWAY  = 5, /* BlownAwayReaction -> General */
    AI_R110_REACT_RUSH_HSM    = 6, /* RushHighSpeedMove -> General */
    AI_R110_REACT_COUNT       = 7
} AiR110ReactFam;

typedef struct {
    int ladder;                             /* 1..5 */
    int ai_level;                           /* 0 (neutro), 8, 11, 16, 20 */
    int is_neutral;                         /* 1 solo en nivel 1 */
    int base_prob_q8;                       /* Curve_AiLevelLinear_Float en Q8 */
    int def_prob_mul_q8;                    /* Curve_AiLevelLinear_DefenseType en Q8 (256..512) */
    int react_ticks[AI_R110_REACT_COUNT];   /* -1 en nivel 1 (sin cambios), >=0 en niveles 2..5 */
    int guard_learn_cap_q8;                 /* 256 / 512 / 640 / 768 / 1024 (normal) */
    int charge_react_pct;                   /* 0..90 % (desde ChargeReaction 0..9.00) */
    int charge_zbd_pct;                     /* 0..100 % (desde ChargeReactionZBD 0..4.00) */
    int charge_cancel_pct;                  /* 0..50 % (desde ChargeReactionCancel 0..0.50) */
    int power_min_x1000;                    /* Curve_PowerImpactTargetMin (200..950) */
    int power_max_x1000;                    /* Curve_PowerImpactTargetMax (500..975) */
    int blast_fixed_x1000;                  /* Curve_BlastImpactFixed (100..800) */
    int blast_rand_x1000;                   /* Curve_BlastImpactRandom (400..200) */
    int blast_use_floor;                    /* 1 en niveles altos (AiLevel >= 15 -> min 750) */
    int speed_repeat_x10;                   /* Curve_SpeedImpactRepeat x10 (30..120 = 3.0..12.0/s) */
} AiR110Lv;

static inline AiR110Lv ai_r110_level(int ladder) {
    /* Tablas medidas del informe (x = AiLevel) */
    static const AiR110Pt k_base_prob_x1000[] = {
        {0,0}, {5,0}, {6,35}, {8,105}, {10,175}, {12,245},
        {15,350}, {18,455}, {20,525}, {25,700}
    };
    static const AiR110Pt k_def_mul_x1000[] = {
        {0,1000}, {5,1000}, {6,1019}, {8,1138}, {10,1281}, {12,1350},
        {15,2000}, {18,2000}, {20,2000}, {25,2000}
    };
    static const AiR110Pt k_react_gen_ms[] = {
        {0,800}, {4,800}, {5,500}, {6,450}, {8,350}, {10,250},
        {12,150}, {15,0}, {18,0}, {20,0}, {25,0}
    };
    static const AiR110Pt k_react_def_ms[] = {
        {0,500}, {4,500}, {5,250}, {6,220}, {8,160}, {10,100},
        {12,0}, {15,0}, {18,0}, {20,0}, {25,0}
    };
    static const AiR110Pt k_chg_react_x100[] = {
        {0,0}, {6,0}, {8,175}, {10,325}, {12,475}, {15,700},
        {18,820}, {20,900}, {25,900}
    };
    static const AiR110Pt k_chg_zbd_x100[] = {
        {0,0}, {6,0}, {8,88}, {10,163}, {12,267}, {15,400},
        {18,400}, {20,400}, {25,400}
    };
    static const AiR110Pt k_chg_cancel_x100[] = {
        {0,0}, {6,0}, {8,50}, {10,50}, {12,33}, {15,0},
        {18,0}, {20,0}, {25,0}
    };
    static const AiR110Pt k_pwr_min_x1000[] = {
        {0,200}, {1,200}, {5,350}, {8,450}, {10,530}, {12,600},
        {15,810}, {18,950}, {20,950}, {25,950}
    };
    static const AiR110Pt k_pwr_max_x1000[] = {
        {0,500}, {1,500}, {5,570}, {8,640}, {10,720}, {12,800},
        {15,910}, {18,975}, {20,975}, {25,975}
    };
    static const AiR110Pt k_blast_fix_x1000[] = {
        {0,100}, {1,100}, {5,260}, {8,370}, {10,450}, {12,530},
        {15,640}, {18,760}, {20,800}, {25,800}
    };
    static const AiR110Pt k_blast_rnd_x1000[] = {
        {0,400}, {1,400}, {5,360}, {8,320}, {10,300}, {12,280},
        {15,240}, {18,210}, {20,200}, {25,200}
    };
    static const AiR110Pt k_speed_rep_x10[] = {
        {0,30}, {1,30}, {5,50}, {8,66}, {10,78}, {12,90},
        {15,103}, {18,116}, {20,120}, {25,120}
    };

    static const int k_map_ai_lv[5]    = { 0, 8, 11, 16, 20 };
    static const int k_guard_cap_q8[5] = { 256, 512, 640, 768, 1024 };

    AiR110Lv out;
    ai_r110_zero(&out, sizeof(out));
    ladder = ai_r110_clamp(ladder, 1, 5);
    out.ladder = ladder;
    out.ai_level = k_map_ai_lv[ladder - 1];
    out.guard_learn_cap_q8 = k_guard_cap_q8[ladder - 1];

    if (ladder == 1) {
        out.is_neutral = 1;
        out.base_prob_q8 = AI_R110_Q8_ONE;
        out.def_prob_mul_q8 = AI_R110_Q8_ONE;
        for (int i = 0; i < AI_R110_REACT_COUNT; i++) out.react_ticks[i] = -1;
        out.power_min_x1000 = 500;
        out.power_max_x1000 = 500;
        out.blast_fixed_x1000 = 500;
        out.blast_rand_x1000 = 0;
        out.blast_use_floor = 0;
        out.speed_repeat_x10 = 60; /* Neutro: 6.0 pulsaciones/s (SlowRepeatInput) */
        return out;
    }

    int lv = out.ai_level;
    int def_t = ai_r110_ms_to_ticks(ai_r110_lerp_pts(k_react_def_ms, 11, lv));
    int gen_t = ai_r110_ms_to_ticks(ai_r110_lerp_pts(k_react_gen_ms, 11, lv));

    out.react_ticks[AI_R110_REACT_MELEE_GUARD] = def_t;
    out.react_ticks[AI_R110_REACT_KI_GUARD]    = def_t;
    out.react_ticks[AI_R110_REACT_FAST_AVOID]  = def_t;
    out.react_ticks[AI_R110_REACT_Z_COUNTER]   = gen_t;
    out.react_ticks[AI_R110_REACT_THROW_ESC]   = gen_t;
    out.react_ticks[AI_R110_REACT_BLOWN_AWAY]  = gen_t;
    out.react_ticks[AI_R110_REACT_RUSH_HSM]    = gen_t;

    out.base_prob_q8    = ai_r110_x1000_to_q8(ai_r110_lerp_pts(k_base_prob_x1000, 10, lv));
    out.def_prob_mul_q8 = ai_r110_x1000_to_q8(ai_r110_lerp_pts(k_def_mul_x1000, 10, lv));

    /* ChargeReaction 0..900 -> 0..90% (propuesto); ChargeReactionZBD 0..400 -> 0..100% */
    out.charge_react_pct  = (ai_r110_lerp_pts(k_chg_react_x100, 9, lv) + 5) / 10;
    out.charge_zbd_pct    = (ai_r110_lerp_pts(k_chg_zbd_x100, 9, lv) + 2) / 4;
    out.charge_cancel_pct = ai_r110_lerp_pts(k_chg_cancel_x100, 9, lv);

    out.power_min_x1000   = ai_r110_lerp_pts(k_pwr_min_x1000, 10, lv);
    out.power_max_x1000   = ai_r110_lerp_pts(k_pwr_max_x1000, 10, lv);
    out.blast_fixed_x1000 = ai_r110_lerp_pts(k_blast_fix_x1000, 10, lv);
    out.blast_rand_x1000  = ai_r110_lerp_pts(k_blast_rnd_x1000, 10, lv);
    out.blast_use_floor   = (lv >= 15) ? 1 : 0;
    out.speed_repeat_x10  = ai_r110_lerp_pts(k_speed_rep_x10, 10, lv);
    return out;
}

/* Resuelve el retardo final en ticks (en nivel 1 respeta base_ticks sin tocarlo) */
static inline int ai_r110_resolve_delay(int base_ticks, const AiR110Lv *lv, AiR110ReactFam fam) {
    if (!lv || lv->is_neutral || fam < 0 || fam >= AI_R110_REACT_COUNT) return base_ticks;
    return (lv->react_ticks[fam] < 0) ? base_ticks : lv->react_ticks[fam];
}

/* Aplica multiplicador de nivel + multiplicador de aprendizaje con tope (p. ej. 95%) */
static inline int ai_r110_apply_defense_prob(int base_pct, const AiR110Lv *lv,
                                             int learn_mul_q8, int cap_pct) {
    int cap = ai_r110_clamp(cap_pct, 1, 100);
    if (!lv || lv->is_neutral) return ai_r110_clamp(base_pct, 0, cap);
    if (learn_mul_q8 <= 0) learn_mul_q8 = AI_R110_Q8_ONE;
    long long scaled = (long long)base_pct * (long long)lv->def_prob_mul_q8;
    scaled = (scaled * (long long)learn_mul_q8 + 32768LL) >> 16;
    return ai_r110_clamp((int)scaled, 0, cap);
}

/* 3. Aprendizaje dentro de la pelea (por luchador CPU) */
typedef struct {
    uint8_t  defensive_profile;                      /* 1 = variante _DefenseType */
    uint8_t  recent_types[AI_R110_HIST_LEN];         /* Ultimos 8 tipos de ataque rival */
    uint8_t  recent_len;
    uint8_t  recent_pos;
    uint16_t type_reps_q8[AI_R110_ACTION_SLOTS];     /* Repeticiones acumuladas en Q8 (0..5120) */
    uint16_t since_type_ticks[AI_R110_ACTION_SLOTS]; /* Ticks desde la ultima vez que el rival lo uso */
    uint8_t  own_fail_streak[AI_R110_ACTION_SLOTS];  /* Fallos seguidos de accion propia */
    uint16_t own_idle_ticks[AI_R110_ACTION_SLOTS];   /* Ticks sin intentar esa accion (olvido lento) */
    uint8_t  obstruct_fail_streak;                   /* Fallos seguidos al interrumpir/contraatacar */
    uint16_t obstruct_idle_ticks;
} AiR110LearnState;

static inline void ai_r110_learn_reset(AiR110LearnState *st, int defensive_profile) {
    if (!st) return;
    ai_r110_zero(st, sizeof(*st));
    st->defensive_profile = defensive_profile ? 1u : 0u;
}

static inline void ai_r110_on_rival_attack(AiR110LearnState *st, int type) {
    if (!st || type < 0 || type >= AI_R110_ACTION_SLOTS) return;
    st->recent_types[st->recent_pos] = (uint8_t)type;
    st->recent_pos = (uint8_t)((st->recent_pos + 1u) % AI_R110_HIST_LEN);
    if (st->recent_len < AI_R110_HIST_LEN) st->recent_len++;

    /* Acumula +1.0 repeticion (256 Q8), tope 20 repeticiones (5120 Q8) */
    int v = (int)st->type_reps_q8[type] + AI_R110_Q8_ONE;
    st->type_reps_q8[type] = (uint16_t)(v > 5120 ? 5120 : v);
    st->since_type_ticks[type] = 0u;

    /* Propuesto: mezclar ataques acelera el olvido de los otros tipos (-0.25 rep = -64 Q8) */
    for (int i = 0; i < AI_R110_ACTION_SLOTS; i++) {
        if (i != type && st->type_reps_q8[i] > 0u) {
            st->type_reps_q8[i] = (st->type_reps_q8[i] > 64u) ? (uint16_t)(st->type_reps_q8[i] - 64u) : 0u;
        }
    }
}

static inline void ai_r110_on_own_result(AiR110LearnState *st, int action, int hit) {
    if (!st || action < 0 || action >= AI_R110_ACTION_SLOTS) return;
    st->own_idle_ticks[action] = 0u;
    if (hit) {
        /* Propuesto: un acierto reduce la racha en 2 */
        st->own_fail_streak[action] = (st->own_fail_streak[action] > 2u)
                                      ? (uint8_t)(st->own_fail_streak[action] - 2u) : 0u;
    } else if (st->own_fail_streak[action] < 20u) {
        st->own_fail_streak[action]++;
    }
}

static inline void ai_r110_on_obstruct_result(AiR110LearnState *st, int ok) {
    if (!st) return;
    st->obstruct_idle_ticks = 0u;
    if (ok) {
        st->obstruct_fail_streak = 0u;
    } else if (st->obstruct_fail_streak < 20u) {
        st->obstruct_fail_streak++;
    }
}

/* Llamar 1 vez por tick (30 Hz): decaimiento temporal para evitar bloqueos permanentes */
static inline void ai_r110_tick(AiR110LearnState *st) {
    if (!st) return;
    for (int i = 0; i < AI_R110_ACTION_SLOTS; i++) {
        if (st->type_reps_q8[i] > 0u) {
            if (st->since_type_ticks[i] < 60000u) st->since_type_ticks[i]++;
            /* Propuesto: tras 2 s sin ver ese ataque, decae 4 Q8/tick (~1 rep cada 2.13 s) */
            if (st->since_type_ticks[i] >= 60u) {
                st->type_reps_q8[i] = (st->type_reps_q8[i] > 4u)
                                      ? (uint16_t)(st->type_reps_q8[i] - 4u) : 0u;
            }
        }
        if (st->own_fail_streak[i] > 0u) {
            if (++st->own_idle_ticks[i] >= 450u) { /* 15 s sin intentarlo: perdona 1 fallo */
                st->own_fail_streak[i]--;
                st->own_idle_ticks[i] = 0u;
            }
        }
    }
    if (st->obstruct_fail_streak > 0u) {
        if (++st->obstruct_idle_ticks >= 300u) { /* 10 s de calma: baja 1 escalon */
            st->obstruct_fail_streak--;
            st->obstruct_idle_ticks = 0u;
        }
    }
}

/* Multiplicador Q8 de guardia por repeticion del rival */
static inline int ai_r110_guard_mul(const AiR110LearnState *st, int type, const AiR110Lv *lv) {
    static const AiR110Pt k_guard_up_q8[] = {
        {0,256}, {256,279}, {512,325}, {768,384}, {1024,438}, {1280,474},
        {2048,512}, {2560,512}, {3072,602}, {3840,768}, {4608,957}, {5120,1024}
    };
    static const AiR110Pt k_guard_up_def_q8[] = {
        {0,512}, {256,535}, {512,581}, {768,640}, {1024,694}, {1280,730},
        {2048,768}, {2560,768}, {3072,858}, {3840,1024}, {4608,1239}, {5120,1280}
    };
    if (!st || !lv || lv->is_neutral || type < 0 || type >= AI_R110_ACTION_SLOTS) {
        return AI_R110_Q8_ONE;
    }
    int reps_q8 = (int)st->type_reps_q8[type];
    int raw = st->defensive_profile
              ? ai_r110_lerp_pts(k_guard_up_def_q8, 12, reps_q8)
              : ai_r110_lerp_pts(k_guard_up_q8, 12, reps_q8);
    int cap = lv->guard_learn_cap_q8 + (st->defensive_profile ? AI_R110_Q8_ONE : 0);
    return (raw > cap) ? cap : raw;
}

/* Multiplicador Q8 de accion propia segun fallos seguidos (1.00 -> 0.92 -> 0.76 -> 0.50) */
static inline int ai_r110_action_mul(const AiR110LearnState *st, int action, const AiR110Lv *lv) {
    static const int k_down_q8[6] = { 256, 256, 256, 236, 195, 128 };
    if (!st || !lv || lv->is_neutral || action < 0 || action >= AI_R110_ACTION_SLOTS) {
        return AI_R110_Q8_ONE;
    }
    int f = (int)st->own_fail_streak[action];
    return k_down_q8[f > 5 ? 5 : f];
}

/* Multiplicador Q8 de interrupcion/contra segun fallos seguidos (1.00 -> 1.02 -> 1.09 -> 1.25 -> 1.50) */
static inline int ai_r110_obstruct_mul(const AiR110LearnState *st, const AiR110Lv *lv) {
    static const int k_up_q8[6] = { 256, 256, 261, 279, 320, 384 };
    if (!st || !lv || lv->is_neutral) return AI_R110_Q8_ONE;
    int f = (int)st->obstruct_fail_streak;
    return k_up_q8[f > 5 ? 5 : f];
}

/* 4. Castigo a la carga de ki del rival */
typedef enum {
    AI_R110_RANGE_SHORT  = 0,
    AI_R110_RANGE_MEDIUM = 1,
    AI_R110_RANGE_LONG   = 2
} AiR110Range;

typedef struct {
    int react_prob_pct;   /* 0..95 */
    int zbd_prob_pct;     /* 0..100 probabilidad de entrar con Dragon Dash */
    int use_dragon_dash;  /* 1 si roll < zbd_prob_pct y la distancia lo requiere */
    int cancel_prob_pct;  /* 0..50 probabilidad de cancelar a mitad */
} AiR110ChargePlan;

/* roll_0_99: entero en 0..99 para decidir use_dragon_dash */
static inline AiR110ChargePlan ai_r110_charge_punish(AiR110Range range, const AiR110Lv *lv,
                                                     int roll_0_99) {
    AiR110ChargePlan p;
    ai_r110_zero(&p, sizeof(p));
    if (!lv || lv->is_neutral || lv->ai_level <= 6) return p;

    int react = lv->charge_react_pct;
    int zbd   = lv->charge_zbd_pct;
    int roll  = ai_r110_clamp(roll_0_99, 0, 99);

    /* Propuesto: ajuste por rango sobre la curva medida */
    if (range == AI_R110_RANGE_SHORT) {
        react = ai_r110_clamp((react * 110) / 100, 0, 95);
        zbd = 0; /* En corto no hace falta Dragon Dash */
    } else if (range == AI_R110_RANGE_LONG) {
        react = (react * 80) / 100;
    }

    p.react_prob_pct  = react;
    p.zbd_prob_pct    = zbd;
    p.use_dragon_dash = (zbd > 0 && roll < zbd) ? 1 : 0;
    p.cancel_prob_pct = lv->charge_cancel_pct;
    return p;
}

/* 5. Choques (Power Impact, Blast Impact, Speed Impact) */
/* Power Impact: devuelve tasa objetivo en x1000 (200..975) dado roll 0..255 */
static inline int ai_r110_clash_power_x1000(const AiR110Lv *lv, int roll_0_255) {
    if (!lv || lv->is_neutral) return 500;
    int r = ai_r110_clamp(roll_0_255, 0, 255);
    int span = lv->power_max_x1000 - lv->power_min_x1000;
    return lv->power_min_x1000 + (span * r + 127) / 255;
}

/* Blast Impact: fixed + random * roll, techo global 900; suelo 750 solo en niveles altos (>=15) */
static inline int ai_r110_clash_blast_x1000(const AiR110Lv *lv, int roll_0_255) {
    if (!lv || lv->is_neutral) return 500;
    int r = ai_r110_clamp(roll_0_255, 0, 255);
    int raw = lv->blast_fixed_x1000 + (lv->blast_rand_x1000 * r + 127) / 255;
    if (raw > 900) raw = 900;
    if (lv->blast_use_floor && raw < 750) raw = 750;
    return raw;
}

/* Speed Impact: pulsaciones/s en x10 (30..120 = 3.0..12.0/s) y acumulador entero a 30 Hz */
static inline int ai_r110_clash_speed_pps_x10(const AiR110Lv *lv) {
    if (!lv || lv->is_neutral) return 60;
    return lv->speed_repeat_x10;
}

/* Devuelve 1 si la CPU pulsa en este tick (30 Hz). acc_q8 empieza en 0 al iniciar el forcejeo. */
static inline int ai_r110_clash_speed_tick(int *acc_q8, const AiR110Lv *lv) {
    if (!acc_q8) return 0;
    int pps_x10 = ai_r110_clash_speed_pps_x10(lv);
    /* Ronda 110: acumulador exacto en unidades de pps_x10 (el Q8 redondeado daba 11 pulsaciones en vez de 12) */
    *acc_q8 += pps_x10;
    if (*acc_q8 >= AI_R110_TICK_HZ * 10) {
        *acc_q8 -= AI_R110_TICK_HZ * 10;
        return 1;
    }
    return 0;
}

/* 6. Progresion automatica de escalera y persistencia tolerante a fallos */
typedef struct {
    int current_level;      /* 1..5 */
    int fixed_level;        /* 0 = automatico, 1..5 = fijo */
    int player_win_streak;  /* 0..1 */
    int cpu_win_streak;     /* 0..1 */
    int total_fights;
} AiR110LadderState;

static inline void ai_r110_ladder_init(AiR110LadderState *st, int start_level, int fixed_level) {
    if (!st) return;
    ai_r110_zero(st, sizeof(*st));
    st->current_level = ai_r110_clamp(start_level, 1, 5);
    st->fixed_level   = ai_r110_clamp(fixed_level, 0, 5);
    if (st->fixed_level > 0) st->current_level = st->fixed_level;
}

static inline int ai_r110_ladder_after_fight(AiR110LadderState *st, int cpu_won) {
    if (!st) return 1;
    st->total_fights++;
    if (st->fixed_level >= 1 && st->fixed_level <= 5) {
        st->current_level = st->fixed_level;
        return st->current_level;
    }
    st->current_level = ai_r110_clamp(st->current_level, 1, 5);
    if (!cpu_won) {
        st->player_win_streak++;
        st->cpu_win_streak = 0;
        if (st->player_win_streak >= 2) {
            if (st->current_level < 5) st->current_level++;
            st->player_win_streak = 0;
        }
    } else {
        st->cpu_win_streak++;
        st->player_win_streak = 0;
        if (st->cpu_win_streak >= 2) {
            if (st->current_level > 1) st->current_level--;
            st->cpu_win_streak = 0;
        }
    }
    return st->current_level;
}

/* Formato de 2 lineas: comentario '#' + una unica linea de enteros */
static inline int ai_r110_ladder_format(const AiR110LadderState *st, char *buf, size_t cap) {
    if (!st || !buf || cap == 0u) return 0;
    int n = snprintf(buf, cap,
                     "# bt3_ai_r110_ladder v1: level fixed p_streak c_streak fights\n"
                     "%d %d %d %d %d\n",
                     ai_r110_clamp(st->current_level, 1, 5),
                     ai_r110_clamp(st->fixed_level, 0, 5),
                     ai_r110_clamp(st->player_win_streak, 0, 2),
                     ai_r110_clamp(st->cpu_win_streak, 0, 2),
                     st->total_fights < 0 ? 0 : st->total_fights);
    return (n > 0 && (size_t)n < cap) ? 1 : 0;
}

/* Salta comentarios '#' y lineas vacias; si el texto esta corrupto deja valores seguros */
static inline int ai_r110_ladder_parse(AiR110LadderState *st, const char *text) {
    if (!st) return 0;
    ai_r110_ladder_init(st, 1, 0);
    if (!text) return 0;

    const char *p = text;
    while (*p) {
        while (*p == ' ' || *p == '\t' || *p == '\r' || *p == '\n') p++;
        if (*p == '\0') break;
        if (*p == '#') {
            while (*p && *p != '\n') p++;
            continue;
        }
        int lv = 1, fx = 0, ps = 0, cs = 0, tf = 0;
        int got = sscanf(p, "%d %d %d %d %d", &lv, &fx, &ps, &cs, &tf);
        if (got >= 1) {
            st->current_level     = ai_r110_clamp(lv, 1, 5);
            st->fixed_level       = (got >= 2) ? ai_r110_clamp(fx, 0, 5) : 0;
            st->player_win_streak = (got >= 3) ? ai_r110_clamp(ps, 0, 9) : 0; /* round 117: 3 CPU wins to step down */
            st->cpu_win_streak    = (got >= 4) ? ai_r110_clamp(cs, 0, 9) : 0;
            st->total_fights      = (got >= 5 && tf > 0) ? tf : 0;
            if (st->fixed_level > 0) st->current_level = st->fixed_level;
            return 1;
        }
        break;
    }
    return 0;
}

static inline int ai_r110_ladder_save(const char *path, const AiR110LadderState *st) {
    char buf[192];
    if (!path || !ai_r110_ladder_format(st, buf, sizeof(buf))) return 0;
    FILE *fp = fopen(path, "w");
    if (!fp) return 0;
    int ok = (fputs(buf, fp) >= 0) ? 1 : 0;
    return (fclose(fp) == 0 && ok) ? 1 : 0;
}

static inline int ai_r110_ladder_load(const char *path, AiR110LadderState *st) {
    if (!st) return 0;
    ai_r110_ladder_init(st, 1, 0);
    if (!path) return 0;
    FILE *fp = fopen(path, "r");
    if (!fp) return 0;
    char buf[256];
    size_t n = fread(buf, 1u, sizeof(buf) - 1u, fp);
    fclose(fp);
    buf[n] = '\0';
    return ai_r110_ladder_parse(st, buf);
}

/* 7. Extras del informe: etiquetas de Blast + plan cada 10 s (300 ticks) */
enum {
    AI_R110_BLAST_FAST        = 1 << 0, /* B2UB_FastActivation */
    AI_R110_BLAST_BREAK_GUARD = 1 << 1, /* B2UB_PossibleBreakGuard */
    AI_R110_BLAST_PENETRATE   = 1 << 2, /* B2UB_PenetrateObstacles */
    AI_R110_BLAST_COUNTERABLE = 1 << 3  /* B2UB_PossibleCounterBlast */
};

/* Multiplicador Q8 de preferencia de remate segun etiquetas del Blast (propuesto) */
static inline int ai_r110_blast_tag_mul_q8(unsigned int flags, int opp_guarding,
                                           int opp_stunned, int obstacle_between,
                                           int opp_can_counter) {
    int mul = AI_R110_Q8_ONE;
    if (opp_guarding && (flags & AI_R110_BLAST_BREAK_GUARD))      mul += 90; /* +35% */
    if (opp_stunned  && (flags & AI_R110_BLAST_FAST))             mul += 64; /* +25% */
    if (obstacle_between && (flags & AI_R110_BLAST_PENETRATE))    mul += 77; /* +30% */
    if (obstacle_between && !(flags & AI_R110_BLAST_PENETRATE))   mul -= 128;/* -50% */
    if (opp_can_counter && (flags & AI_R110_BLAST_COUNTERABLE))   mul -= 51; /* -20% */
    return ai_r110_clamp(mul, 64, 512);
}

typedef enum {
    AI_R110_PLAN_ATTACK = 0, /* GuidelinesAttack */
    AI_R110_PLAN_DEFEND = 1, /* GuidelinesDefense */
    AI_R110_PLAN_WATCH  = 2  /* GuidelinesWatch */
} AiR110Plan;

typedef struct {
    AiR110Plan current;
    uint16_t   ticks_in_window;
    uint16_t   hits_landed;
    uint16_t   hits_taken;
    uint16_t   blocks_done;
} AiR110PlanState;

static inline void ai_r110_plan_reset(AiR110PlanState *ps) {
    if (!ps) return;
    ai_r110_zero(ps, sizeof(*ps));
    ps->current = AI_R110_PLAN_ATTACK;
}

/* Reevalua cada 10 s (300 ticks) segun balance de golpes y bloqueos en la ventana */
static inline AiR110Plan ai_r110_plan_tick(AiR110PlanState *ps, int landed_now,
                                           int taken_now, int blocked_now) {
    if (!ps) return AI_R110_PLAN_ATTACK;
    if (landed_now)  ps->hits_landed++;
    if (taken_now)   ps->hits_taken++;
    if (blocked_now) ps->blocks_done++;
    ps->ticks_in_window++;

    if (ps->ticks_in_window >= AI_R110_PLAN_TICKS) {
        int diff = (int)ps->hits_landed - (int)ps->hits_taken;
        if (diff <= -3) {
            ps->current = AI_R110_PLAN_DEFEND;
        } else if (diff >= 2 || (ps->blocks_done >= 4 && diff >= -1)) {
            ps->current = AI_R110_PLAN_ATTACK;
        } else {
            ps->current = AI_R110_PLAN_WATCH;
        }
        ps->ticks_in_window = 0u;
        ps->hits_landed = 0u;
        ps->hits_taken = 0u;
        ps->blocks_done = 0u;
    }
    return ps->current;
}

/* Ronda 110 (integracion BT3): tope de la probabilidad de defensa por nivel (el 4 se queda en 85 % para que
   siempre se pueda ganar; solo el 5 llega al 95 %). */
static inline int ai_r110_def_cap(int ladder) {
    static const int k_cap[5] = { 100, 85, 85, 85, 95 };
    return k_cap[ai_r110_clamp(ladder, 1, 5) - 1];
}

/* Ronda 110 (integracion BT3): de la tasa de choque x1000 (500 = neutro) al porcentaje de pulsaciones de la CPU
   (100 = sin cambio), 75..150. */
static inline int ai_r110_clash_pct(int rate_x1000) {
    return ai_r110_clamp(100 + (rate_x1000 - 500) / 10, 75, 150);
}

#endif /* AI_R110_H */
