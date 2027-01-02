/*
 * ai_r111.h - Ronda 111: calibracion de la escalera r110 (Neon, adaptado a BT3-Native).
 * Defensa: la de siempre sin lectura (la de r110) y la lectura suma encima en espacio log-odds Q8;
 * clasificador de aperturas (una emision por combo), atribucion de aciertos en equipos, mezcla del plan
 * de 10 s con la postura de evento, suelo de reflejos y escalon maximo por dificultad.
 * C99 puro, solo enteros, sin <string.h> (btl_act_j.c declara su propio memset), sin malloc ni rand.
 */
#ifndef AI_R111_H
#define AI_R111_H

#include <stdint.h>
#include <stddef.h>

#define AI_R111_Q8_ONE            256
#define AI_R111_OPENING_GAP_TICKS 15  /* 0,5 s sin atacar = nueva apertura */
#define AI_R111_SECOND_HIT_WIN    15  /* 0,5 s para el 2.o golpe cuerpo a cuerpo */
#define AI_R111_LONG_POKE_FLUSH   18  /* 0,6 s: un golpe suelto largo se emite igual */

static inline void ai_r111_zero(void *ptr, size_t n) {
    unsigned char *p = (unsigned char *)ptr;
    size_t i;
    for (i = 0; i < n; i++) p[i] = 0u;
}

static inline int ai_r111_clamp(int v, int lo, int hi) {
    if (v < lo) return lo;
    if (v > hi) return hi;
    return v;
}

/* round(256 * ln(p / (100 - p))) para p = 50..99; simetrica para 1..49 */
static const int16_t k_ai_r111_logit_50_99[50] = {
       0,   10,   20,   31,   41,   51,   62,   72,   83,   93,
     104,  115,  125,  136,  147,  158,  170,  181,  193,  205,
     217,  229,  242,  255,  268,  281,  295,  309,  324,  339,
     355,  371,  388,  406,  425,  444,  465,  487,  510,  535,
     562,  592,  625,  662,  704,  754,  814,  890,  996, 1176
};

static inline int ai_r111_pct_to_logit_q8(int pct) {
    pct = ai_r111_clamp(pct, 1, 99);
    if (pct >= 50) return (int)k_ai_r111_logit_50_99[pct - 50];
    return -(int)k_ai_r111_logit_50_99[50 - pct];
}

static inline int ai_r111_logit_q8_to_pct(int logit_q8) {
    int neg, mag, lo = 0, hi = 49, p;
    if (logit_q8 == 0) return 50;
    neg = (logit_q8 < 0);
    mag = neg ? -logit_q8 : logit_q8;
    if (mag >= (int)k_ai_r111_logit_50_99[49]) return neg ? 1 : 99;
    while (lo < hi) {
        int mid = (lo + hi) >> 1;
        if ((int)k_ai_r111_logit_50_99[mid] < mag) lo = mid + 1;
        else hi = mid;
    }
    p = 50 + lo;
    if (lo > 0) {
        int d_prev = mag - (int)k_ai_r111_logit_50_99[lo - 1];
        int d_curr = (int)k_ai_r111_logit_50_99[lo] - mag;
        if (d_prev <= d_curr) p = 50 + lo - 1;
    }
    return neg ? (100 - p) : p;
}

/* round(256 * ln(mul_q8 / 256)), interpolado (< 1,5 LSB de error) */
static inline int ai_r111_mul_q8_to_ln_q8(int mul_q8) {
    static const int16_t k_x[20] = {
        64, 96, 128, 160, 192, 224, 256, 288, 320, 352,
        384, 448, 512, 640, 768, 896, 1024, 1280, 1536, 2048
    };
    static const int16_t k_y[20] = {
        -355, -251, -177, -120, -74, -34, 0, 30, 57, 82,
         104,  143,  177,  235, 281, 321, 355, 412, 459, 532
    };
    int i;
    if (mul_q8 <= (int)k_x[0]) return (int)k_y[0];
    if (mul_q8 >= (int)k_x[19]) return (int)k_y[19];
    for (i = 0; i < 19; i++) {
        if (mul_q8 >= (int)k_x[i] && mul_q8 <= (int)k_x[i + 1]) {
            int dx = (int)k_x[i + 1] - (int)k_x[i];
            int dy = (int)k_y[i + 1] - (int)k_y[i];
            int num = dy * (mul_q8 - (int)k_x[i]);
            num += (num >= 0) ? (dx / 2) : -(dx / 2);
            return (int)k_y[i] + (num / dx);
        }
    }
    return (int)k_y[19];
}

/* ---- A) Defensa. Sin lectura: la de siempre (la r110: base x multiplicador del escalon, tope 85/95).
   La lectura (learn_q8 > 256) y las interrupciones fallidas (obstruct, al 75 %) se suman encima en log-odds,
   con rendimientos decrecientes, hasta el tope de lectura del escalon. Nunca baja de la defensa sin lectura. */
static inline int ai_r111_read_cap(int step) {
    static const int k[5] = { 100, 90, 90, 90, 97 };
    return k[ai_r111_clamp(step, 1, 5) - 1];
}

static inline int ai_r111_defense_read(int noread_pct, int learn_q8, int obstruct_q8, int read_cap) {
    int logit, pct, top;
    noread_pct = ai_r111_clamp(noread_pct, 0, 100);
    if (learn_q8 <= 0) learn_q8 = AI_R111_Q8_ONE;
    if (obstruct_q8 <= 0) obstruct_q8 = AI_R111_Q8_ONE;
    if (learn_q8 <= AI_R111_Q8_ONE && obstruct_q8 <= AI_R111_Q8_ONE) return noread_pct;
    logit = ai_r111_pct_to_logit_q8(noread_pct);
    if (learn_q8 > AI_R111_Q8_ONE) logit += ai_r111_mul_q8_to_ln_q8(ai_r111_clamp(learn_q8, 256, 1280));
    if (obstruct_q8 > AI_R111_Q8_ONE) logit += (ai_r111_mul_q8_to_ln_q8(obstruct_q8) * 3) / 4;
    pct = ai_r111_logit_q8_to_pct(logit);
    top = read_cap > noread_pct ? read_cap : noread_pct;
    if (pct > top) pct = top;
    return pct < noread_pct ? noread_pct : pct;
}

/* ---- Escalon maximo por dificultad (banda 0..4): reflejos de elite en una CPU que casi no pega no tienen
   sentido. Muy facil -> 1, Facil -> 2, Normal -> 3, Dificil -> 4, Muy dificil -> 5. */
static inline int ai_r111_max_step(int band) {
    return ai_r111_clamp(band, 0, 4) + 1;
}

/* ---- Suelo de reflejos (ticks a 30 Hz): Sparking pone 0 s desde su nivel 12/15 y por eso parece que lee el
   mando. Escalon 4: 4 ticks en defensa y 5 en lo demas; escalon 5: 3 y 4.
   Ronda 126b: el 3 (2 ticks) y el 2 (5) defendian casi tan rapido o mas que el 4 y el 5; ahora 6 y 7, y 8 y 11. */
static inline int ai_r111_react_floor(int step, int defense_family) {
    if (step >= 5) return defense_family ? 3 : 4;
    if (step == 4) return defense_family ? 4 : 5;
    if (step == 3) return defense_family ? 6 : 7;
    if (step == 2) return defense_family ? 8 : 11;
    return 0;
}

/* ---- B) Clasificador de aperturas: devuelve 0..15 al empezar una apertura, -1 el resto.
   imm_kind: el tipo especial ya clasificado por el llamador (8..15: agarre, ki, tecnicas, dash...) o -1 si es
   un golpe cuerpo a cuerpo (entonces se espera al 2.o golpe y se emite un hash 0..7 de los dos). */
typedef enum {
    AI_R111_OP_IDLE        = 0,
    AI_R111_OP_WAIT_SECOND = 1,
    AI_R111_OP_LOCKED      = 2
} AiR111OpenPhase;

typedef struct {
    uint8_t  phase;
    uint8_t  was_attacking;
    uint16_t first_act;
    uint16_t last_act;
    uint32_t first_tick;
    uint32_t last_attack_tick;
    uint32_t last_tick;
    uint8_t  fresh;
} AiR111OpenState;

static inline void ai_r111_open_reset(AiR111OpenState *st) {
    if (!st) return;
    ai_r111_zero(st, sizeof(*st));
    st->fresh = 1u;
}

static inline uint32_t ai_r111_hash_u32(uint32_t x) {
    x ^= x >> 16;
    x *= 0x7FEB352Du;
    x ^= x >> 15;
    x *= 0x846CA68Bu;
    x ^= x >> 16;
    return x;
}

static inline int ai_r111_melee_pair_bucket(uint16_t a1, uint16_t a2) {
    uint32_t key = ((uint32_t)a1 << 16) ^ (uint32_t)a2 ^ 0x9E3779B9u;
    return (int)(ai_r111_hash_u32(key) & 7u);
}

static inline int ai_r111_on_rival_action(AiR111OpenState *st, int act_id, int imm_kind,
                                          int is_attack, uint32_t tick) {
    uint16_t aid;
    uint32_t since_prev;
    int emitted = -1, new_hit_edge;
    if (!st) return -1;
    if (tick < st->last_tick) ai_r111_open_reset(st);
    st->last_tick = tick;
    aid = (uint16_t)(act_id & 0xFFFF);

    if (!is_attack) {
        uint32_t idle_gap = tick - st->last_attack_tick;
        if (st->phase == AI_R111_OP_WAIT_SECOND && (tick - st->first_tick) >= AI_R111_SECOND_HIT_WIN) {
            emitted = ai_r111_melee_pair_bucket(st->first_act, 0u);  /* toque suelto */
            st->phase = AI_R111_OP_IDLE;
        } else if (st->phase == AI_R111_OP_LOCKED && idle_gap >= AI_R111_OPENING_GAP_TICKS) {
            st->phase = AI_R111_OP_IDLE;
        }
        st->was_attacking = 0u;
        st->last_act = aid;
        return emitted;
    }

    since_prev = st->fresh ? AI_R111_OPENING_GAP_TICKS : (tick - st->last_attack_tick);
    new_hit_edge = (!st->was_attacking || aid != st->last_act);

    if (st->phase == AI_R111_OP_LOCKED && since_prev >= AI_R111_OPENING_GAP_TICKS) st->phase = AI_R111_OP_IDLE;

    if (st->phase == AI_R111_OP_IDLE) {
        if (since_prev >= AI_R111_OPENING_GAP_TICKS) {
            if (imm_kind >= 8 && imm_kind <= 15) {
                emitted = imm_kind;
                st->phase = AI_R111_OP_LOCKED;
            } else {
                st->first_act = aid;
                st->first_tick = tick;
                st->phase = AI_R111_OP_WAIT_SECOND;
            }
        }
    } else if (st->phase == AI_R111_OP_WAIT_SECOND) {
        if (new_hit_edge) {
            emitted = ai_r111_melee_pair_bucket(st->first_act, aid);
            st->phase = AI_R111_OP_LOCKED;
        } else if ((tick - st->first_tick) >= AI_R111_LONG_POKE_FLUSH) {
            emitted = ai_r111_melee_pair_bucket(st->first_act, 0u);
            st->phase = AI_R111_OP_LOCKED;
        }
    }

    st->fresh = 0u;
    st->last_attack_tick = tick;
    st->was_attacking = 1u;
    st->last_act = aid;
    return emitted;
}

/* ---- C) Atribucion de aciertos: una ventana que separa el dano propio del de los aliados. */
typedef struct {
    uint8_t  active;
    int8_t   self_actor;
    uint8_t  action_slot;
    int32_t  prev_rival_hp;
    int32_t  own_dmg;
    int32_t  other_dmg;
    uint32_t start_tick;
    uint16_t window_ticks;
} AiR111HitWin;

static inline void ai_r111_hitwin_start(AiR111HitWin *w, int self_actor, int action_slot,
                                        int32_t rival_hp, uint32_t tick, uint16_t window_ticks) {
    if (!w) return;
    ai_r111_zero(w, sizeof(*w));
    w->active        = 1u;
    w->self_actor    = (int8_t)self_actor;
    w->action_slot   = (uint8_t)(action_slot & 15);
    w->prev_rival_hp = rival_hp;
    w->start_tick    = tick;
    w->window_ticks  = (window_ticks == 0u) ? 40u : window_ticks;
}

/* Cada tick mientras este activa. -1 sigue abierta, 1 acierto propio, 0 fallo (o solo dano de aliados). */
static inline int ai_r111_hitwin_sample(AiR111HitWin *w, int32_t rival_hp_now, int last_attacker_actor,
                                        uint32_t tick, int32_t min_own_dmg) {
    if (!w || !w->active) return -1;
    if (min_own_dmg < 1) min_own_dmg = 1;
    if (rival_hp_now < w->prev_rival_hp) {
        int32_t delta = w->prev_rival_hp - rival_hp_now;
        if (last_attacker_actor == (int)w->self_actor) w->own_dmg += delta;
        else w->other_dmg += delta;
    }
    w->prev_rival_hp = rival_hp_now;
    if (w->own_dmg >= min_own_dmg) { w->active = 0u; return 1; }
    if ((tick - w->start_tick) >= (uint32_t)w->window_ticks) { w->active = 0u; return 0; }
    return -1;
}

/* ---- D) Plan de 10 s (0 atacar, 1 defender, 2 observar) + postura de evento: el plan nunca pisa la postura.
   Con postura activa: 75 % postura + 25 % plan, acotado a 160..410 Q8; sin postura, el plan (+-15 %). */
typedef enum {
    AI_R111_INTENT_MELEE   = 0,
    AI_R111_INTENT_KI      = 1,
    AI_R111_INTENT_DEFENSE = 2
} AiR111Intent;

static inline int ai_r111_plan_bias_q8(int plan, int intent) {
    static const int16_t k_tbl[3][3] = {
        { 294, 243, 230 }, /* ATTACK */
        { 230, 243, 294 }, /* DEFEND */
        { 243, 282, 269 }  /* WATCH  */
    };
    return (int)k_tbl[ai_r111_clamp(plan, 0, 2)][ai_r111_clamp(intent, 0, 2)];
}

static inline int ai_r111_combine_stance_plan_q8(int plan, int event_stance_q8, int stance_ticks_left, int intent) {
    int plan_q8 = ai_r111_plan_bias_q8(plan, intent);
    if (stance_ticks_left <= 0 || event_stance_q8 <= 0) return plan_q8;
    return ai_r111_clamp((event_stance_q8 * 3 + plan_q8 + 2) >> 2, 160, 410);
}

#endif /* AI_R111_H */
