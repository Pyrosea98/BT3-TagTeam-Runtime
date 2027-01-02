/*
 * ai_r133_tactics.h -- Round 133: 47-rule tactics engine (P, D, F, R1, R6, T1-T5),
 *                      multi-step feint FSM, opportunity lock, capability fallback,
 *                      multi-fighter guard, and per-rule telemetry (30 ticks/s).
 * Code: Neon. Odds per difficulty, reach and F12-F14: Gemini. Ideas: the mod Ultimate AI for Sparking! ZERO.
 *
 * Pure C99, static inline only, integer/Q8 (256=1.0), no malloc, no <string.h>,
 * no <time.h>, no float/double, no rand(), single loop var per function.
 */
#ifndef AI_R133_TACTICS_H
#define AI_R133_TACTICS_H

#include <stdint.h>

#define AI_R133_HZ              30
#define AI_R133_Q8_ONE          256
#define AI_R133_RULE_COUNT      47
#define AI_R133_FEINT_COUNT     14
#define AI_R133_MAX_SEQ_STEPS   3
#define AI_R133_BLOCK_COUNT     5

/* Blocks (bitmask indices 0..4) */
#define AI_R133_BLK_P           0  /* Punishes */
#define AI_R133_BLK_D           1  /* Defense */
#define AI_R133_BLK_F           2  /* Feints & tricks */
#define AI_R133_BLK_R           3  /* Finishers & MAX POWER */
#define AI_R133_BLK_T           4  /* Tag-out */

/* Character / state capability mask */
#define AI_R133_CAP_NONE        0u
#define AI_R133_CAP_ZBD         (1u << 0) /* Z-Burst Dash available */
#define AI_R133_CAP_DEFLECT     (1u << 1) /* Energy deflect available */
#define AI_R133_CAP_BUFF_B1     (1u << 2) /* Has buff Blast 1 */
#define AI_R133_CAP_TAG_ALLY    (1u << 3) /* Healthy tag ally available */
#define AI_R133_CAP_MAX_POWER   (1u << 4) /* Can enter MAX POWER */
#define AI_R133_CAP_BLAST2      (1u << 5) /* Has usable Blast 2 */

/* Rival state bitmask */
#define AI_R133_RS_NONE         0u
#define AI_R133_RS_SPEC_END     (1u << 0)  /* Ended special/ult, open */
#define AI_R133_RS_CHARGING     (1u << 1)  /* Charging ki */
#define AI_R133_RS_BUFFING      (1u << 2)  /* Powering up / buff */
#define AI_R133_RS_WHIFF_GRAB   (1u << 3)  /* Whiffed grab */
#define AI_R133_RS_RECOVER      (1u << 4)  /* Rolling / recovering */
#define AI_R133_RS_KI_BLAST     (1u << 5)  /* Firing ki blasts */
#define AI_R133_RS_SPEC_ACTIVE  (1u << 6)  /* Firing special (far or incoming) */
#define AI_R133_RS_ENERGY_IN    (1u << 7)  /* Incoming energy special */
#define AI_R133_RS_CHARGE_HVY   (1u << 8)  /* Charging heavy strike */
#define AI_R133_RS_RAPID_MELEE  (1u << 9)  /* Rapid melee string */
#define AI_R133_RS_HITSTUN      (1u << 10) /* Taking hits */
#define AI_R133_RS_HITSTUN_BACK (1u << 11) /* Taking hits from behind */
#define AI_R133_RS_LAUNCHED     (1u << 12) /* Launched far */
#define AI_R133_RS_SCENE_LOCK   (1u << 13) /* Immobilized in scene */
#define AI_R133_RS_AIR_OR_DOWN  (1u << 14) /* Flying or grounded */
#define AI_R133_RS_ATTACKING    (1u << 15) /* Currently attacking */
#define AI_R133_RS_NO_DANGER    (1u << 16) /* Safe / passive */
#define AI_R133_RS_FREE         (1u << 17) /* Neutral / free */
#define AI_R133_RS_GUARDING     (1u << 18) /* Holding a guard */

/* Self state bitmask */
#define AI_R133_SS_NONE         0u
#define AI_R133_SS_FREE         (1u << 0)
#define AI_R133_SS_GUARD_SPEC   (1u << 1)  /* Guarding against a special */
#define AI_R133_SS_IN_MAXPOWER  (1u << 2)
#define AI_R133_SS_WALL_BLOCK   (1u << 3)  /* Obstacle between fighters */
#define AI_R133_SS_ALLY_HP10    (1u << 4)  /* Ally has >= own HP + 10% */
#define AI_R133_SS_MULTI_THREAT (1u << 5)  /* 3+ fight: another enemy near/behind */
#define AI_R133_SS_HITSTUN      (1u << 6)

/* Actions returned to BT3 engine */
typedef enum {
    AI_R133_ACT_NONE = 0,
    AI_R133_ACT_ADVANCE,
    AI_R133_ACT_DRAGON_DASH,
    AI_R133_ACT_Z_BURST_DASH,
    AI_R133_ACT_SIDESTEP,
    AI_R133_ACT_BACKSTEP,
    AI_R133_ACT_VANISH,
    AI_R133_ACT_ASCEND,
    AI_R133_ACT_DESCEND,
    AI_R133_ACT_GUARD,
    AI_R133_ACT_CHARGE_KI,
    AI_R133_ACT_KI_BLAST,
    AI_R133_ACT_CHARGED_KI,
    AI_R133_ACT_MELEE,
    AI_R133_ACT_CHARGED_MELEE,
    AI_R133_ACT_LIFT_STRIKE,
    AI_R133_ACT_LOW_STRIKE,
    AI_R133_ACT_GRAB,
    AI_R133_ACT_BLAST1_BUFF,
    AI_R133_ACT_BLAST2,
    AI_R133_ACT_MAX_POWER,
    AI_R133_ACT_ULTIMATE,
    AI_R133_ACT_CHASE,
    AI_R133_ACT_TAG,
    AI_R133_ACT_TRANSFORM,
    AI_R133_ACT_FUSION
} AiR133Act;

/* Rule flags */
#define AI_R133_RF_NONE         0u
#define AI_R133_RF_ANY_RIVAL    (1u << 0) /* Match if ANY bit in req_rival is set */
#define AI_R133_RF_NO_MULTI     (1u << 1) /* Disabled when SS_MULTI_THREAT active */
#define AI_R133_RF_FEINT_SEQ    (1u << 2) /* Launches multi-step feint sequence */

typedef struct {
    uint8_t   id;             /* 0..43 */
    uint8_t   block;          /* AI_R133_BLK_* */
    uint8_t   flags;          /* AI_R133_RF_* */
    int8_t    feint_idx;      /* 0..10 for F1..F11, -1 otherwise */
    uint32_t  req_rival;      /* Required rival bits (all, or any if RF_ANY_RIVAL) */
    uint32_t  forb_rival;     /* Forbidden rival bits */
    uint32_t  req_self;       /* Required self bits */
    uint32_t  forb_self;      /* Forbidden self bits */
    uint16_t  sz_dist_min;    /* Min distance in Sparking units (0 = none) */
    uint16_t  sz_dist_max;    /* Max distance in Sparking units (0 = no cap) */
    uint8_t   min_ki_pct;     /* 0..100 */
    uint8_t   max_ki_pct;     /* 100 = no upper limit */
    uint8_t   min_own_hp;     /* 0..100 */
    uint8_t   max_own_hp;     /* 100 = no upper limit */
    uint8_t   max_riv_hp;     /* 100 = no upper limit */
    uint8_t   min_stock;      /* Blast Stock required */
    uint32_t  req_caps;       /* Required capability bits */
    uint8_t   prob[5];        /* Probability by difficulty 1..5 */
    uint16_t  cooldown_t;     /* Cooldown in 30 Hz ticks */
    uint8_t   act;            /* AiR133Act primary */
    uint8_t   alt_act;        /* AiR133Act fallback if optional cap missing */
} AiR133Rule;

/* Static rule table: 47 rules covering P1-P5, D1-D4, F1-F14, R1, R6, T1-T5 */
static const AiR133Rule AI_R133_RULES[AI_R133_RULE_COUNT] = {
    /* --- P1: rival ended special/ult, no wall --- */
    {  0, AI_R133_BLK_P, 0, -1, AI_R133_RS_SPEC_END, 0, AI_R133_SS_FREE, AI_R133_SS_WALL_BLOCK,    0,  350,  0,100,  0,100,100, 0, 0,                  {15,30,45,65,78},  15, AI_R133_ACT_MELEE,       AI_R133_ACT_NONE },
    {  1, AI_R133_BLK_P, 0, -1, AI_R133_RS_SPEC_END, 0, AI_R133_SS_FREE, AI_R133_SS_WALL_BLOCK,  700,    2250, 35,100,  0,100,100, 0, AI_R133_CAP_ZBD,    {10,25,42,60,72},  20, AI_R133_ACT_Z_BURST_DASH,AI_R133_ACT_DRAGON_DASH },
    {  2, AI_R133_BLK_P, 0, -1, AI_R133_RS_SPEC_END, 0, AI_R133_SS_FREE, AI_R133_SS_WALL_BLOCK, 1000,    2250, 25,100,  0,100,100, 0, 0,                  {10,25,42,60,72},  20, AI_R133_ACT_DRAGON_DASH, AI_R133_ACT_NONE },
    {  3, AI_R133_BLK_P, 0, -1, AI_R133_RS_SPEC_END, 0, AI_R133_SS_FREE, AI_R133_SS_WALL_BLOCK,  350,    0,  0,100,  0,100,100, 0, 0,                  {15,30,45,65,78},  15, AI_R133_ACT_ADVANCE,     AI_R133_ACT_NONE },
    {  4, AI_R133_BLK_P, AI_R133_RF_NO_MULTI, -1, AI_R133_RS_SPEC_END, 0, AI_R133_SS_FREE, AI_R133_SS_WALL_BLOCK, 1400, 0, 0, 64, 0,100,100, 0, 0,     {15,30,45,65,78},  30, AI_R133_ACT_CHARGE_KI,   AI_R133_ACT_NONE },
    /* --- P2: rival charges ki, buffs, or whiffs grab --- */
    {  5, AI_R133_BLK_P, AI_R133_RF_ANY_RIVAL, -1, AI_R133_RS_CHARGING|AI_R133_RS_BUFFING|AI_R133_RS_WHIFF_GRAB, 0, AI_R133_SS_FREE, 0,   0,  500,  0,100, 0,100,100, 0, 0,               {15,28,42,58,70}, 20, AI_R133_ACT_GRAB,        AI_R133_ACT_NONE },
    {  6, AI_R133_BLK_P, AI_R133_RF_ANY_RIVAL, -1, AI_R133_RS_CHARGING|AI_R133_RS_BUFFING|AI_R133_RS_WHIFF_GRAB, 0, AI_R133_SS_FREE, 0,   0,  500,  0,100, 0,100,100, 0, 0,               {15,28,42,58,70}, 15, AI_R133_ACT_MELEE,       AI_R133_ACT_NONE },
    {  7, AI_R133_BLK_P, AI_R133_RF_ANY_RIVAL, -1, AI_R133_RS_CHARGING|AI_R133_RS_BUFFING|AI_R133_RS_WHIFF_GRAB, 0, AI_R133_SS_FREE, 0, 500, 2100, 35,100, 0,100,100, 0, AI_R133_CAP_ZBD, {15,28,42,58,70}, 25, AI_R133_ACT_Z_BURST_DASH,AI_R133_ACT_DRAGON_DASH },
    /* --- P3: rival rolls / recovers --- */
    {  8, AI_R133_BLK_P, 0, -1, AI_R133_RS_RECOVER, 0, AI_R133_SS_FREE, 0,  250, 2100, 35,100, 0,100,100, 0, AI_R133_CAP_ZBD, {10,22,40,58,72}, 20, AI_R133_ACT_Z_BURST_DASH, AI_R133_ACT_DRAGON_DASH },
    {  9, AI_R133_BLK_P, 0, -1, AI_R133_RS_RECOVER, 0, AI_R133_SS_FREE, 0,  300, 2100, 25,100, 0,100,100, 0, 0,               {10,22,40,58,72}, 20, AI_R133_ACT_DRAGON_DASH,  AI_R133_ACT_NONE },
    /* --- P4: rival fires ki blasts --- */
    { 10, AI_R133_BLK_P, 0, -1, AI_R133_RS_KI_BLAST, 0, AI_R133_SS_FREE, 0, 700, 2340, 35,100, 0,100,100, 0, AI_R133_CAP_ZBD, {8,18,32,46,58}, 30, AI_R133_ACT_Z_BURST_DASH, AI_R133_ACT_DRAGON_DASH },
    /* --- P5: rival fires special far (>=600) and self is free --- */
    { 11, AI_R133_BLK_P, 0, -1, AI_R133_RS_SPEC_ACTIVE, 0, AI_R133_SS_FREE, 0,  600, 2550, 35,100, 0,100,100, 0, AI_R133_CAP_ZBD,     {10,22,38,55,68}, 30, AI_R133_ACT_Z_BURST_DASH, AI_R133_ACT_DRAGON_DASH },
    { 12, AI_R133_BLK_P, 0, -1, AI_R133_RS_SPEC_ACTIVE, 0, AI_R133_SS_FREE, 0,  600, 0,  0,100, 0,100,100, 1, AI_R133_CAP_BUFF_B1, {10,22,38,55,68}, 45, AI_R133_ACT_BLAST1_BUFF,  AI_R133_ACT_NONE },
    { 13, AI_R133_BLK_P, 0, -1, AI_R133_RS_SPEC_ACTIVE, 0, AI_R133_SS_FREE, 0,  900, 2100, 40,100, 0,100,100, 0, AI_R133_CAP_BLAST2,  {10,22,38,55,68}, 35, AI_R133_ACT_BLAST2,       AI_R133_ACT_NONE },
    { 14, AI_R133_BLK_P, AI_R133_RF_NO_MULTI, -1, AI_R133_RS_SPEC_ACTIVE, 0, AI_R133_SS_FREE, 0, 1050, 0, 0, 64, 0,100,100, 0, 0,  {10,22,38,55,68}, 30, AI_R133_ACT_CHARGE_KI,    AI_R133_ACT_NONE },
    /* --- D1-D4: Defense --- */
    { 15, AI_R133_BLK_D, 0, -1, AI_R133_RS_ENERGY_IN,  0, AI_R133_SS_FREE,       0,   0,    0,  0,100, 0,100,100, 0, AI_R133_CAP_DEFLECT, {10,22,38,55,68}, 15, AI_R133_ACT_VANISH,   AI_R133_ACT_GUARD },
    { 16, AI_R133_BLK_D, 0, -1, AI_R133_RS_SPEC_ACTIVE,0, AI_R133_SS_GUARD_SPEC, 0, 900,    0,  0,100, 0,100,100, 0, 0,                   {12,25,40,55,68}, 15, AI_R133_ACT_SIDESTEP, AI_R133_ACT_NONE },
    { 17, AI_R133_BLK_D, 0, -1, AI_R133_RS_CHARGE_HVY, 0, AI_R133_SS_FREE,       0, 250,  900, 25,100, 0,100,100, 0, 0,                   {10,20,34,48,60}, 20, AI_R133_ACT_ASCEND,   AI_R133_ACT_NONE },
    { 18, AI_R133_BLK_D, 0, -1, AI_R133_RS_CHARGE_HVY, 0, AI_R133_SS_FREE,       0, 500, 1400,  0,100, 0,100,100, 0, 0,                   {10,20,34,48,60}, 20, AI_R133_ACT_BACKSTEP, AI_R133_ACT_NONE },
    { 19, AI_R133_BLK_D, 0, -1, AI_R133_RS_CHARGE_HVY, 0, AI_R133_SS_FREE,       0, 300,  750,  0, 25, 0,100,100, 0, 0,                   {10,20,34,48,60}, 20, AI_R133_ACT_SIDESTEP, AI_R133_ACT_NONE },
    { 20, AI_R133_BLK_D, 0, -1, AI_R133_RS_CHARGE_HVY, 0, AI_R133_SS_FREE,       0, 180,  420,  0,100, 0,100,100, 0, 0,                   {10,20,34,48,60}, 20, AI_R133_ACT_VANISH,   AI_R133_ACT_SIDESTEP },
    { 21, AI_R133_BLK_D, 0, -1, AI_R133_RS_RAPID_MELEE,0, AI_R133_SS_FREE,       0,   0,  500,  0, 22, 0,100,100, 0, 0,                   {20,35,50,62,72}, 10, AI_R133_ACT_GUARD,    AI_R133_ACT_NONE },
    { 22, AI_R133_BLK_D, 0, -1, AI_R133_RS_RAPID_MELEE,0, AI_R133_SS_FREE,       0,   0,  500, 23,100, 0,100,100, 0, 0,                   {20,35,50,62,72}, 15, AI_R133_ACT_VANISH,   AI_R133_ACT_GUARD },
    /* --- F1-F11: Tricks & feints (4-5 s cooldown, blocked when 3+ enemy near/behind) --- */
    { 23, AI_R133_BLK_F, AI_R133_RF_FEINT_SEQ|AI_R133_RF_NO_MULTI,  0, AI_R133_RS_FREE,        0, AI_R133_SS_FREE, 0, 220,  580, 22,100, 0,100,100, 0, 0, {0,3,6,10,15}, 135, AI_R133_ACT_SIDESTEP,      AI_R133_ACT_NONE },
    { 24, AI_R133_BLK_F, AI_R133_RF_FEINT_SEQ|AI_R133_RF_NO_MULTI,  1, AI_R133_RS_FREE,        0, AI_R133_SS_FREE, 0, 520, 1050, 28,100, 0,100,100, 0, 0, {0,2,5,9,13}, 150, AI_R133_ACT_DRAGON_DASH,   AI_R133_ACT_NONE },
    { 25, AI_R133_BLK_F, AI_R133_RF_FEINT_SEQ|AI_R133_RF_NO_MULTI,  2, AI_R133_RS_FREE,        0, AI_R133_SS_FREE, 0, 220,  550, 22,100, 0,100,100, 0, 0, {0,2,4,8,11}, 135, AI_R133_ACT_SIDESTEP,      AI_R133_ACT_NONE },
    { 26, AI_R133_BLK_F, AI_R133_RF_FEINT_SEQ|AI_R133_RF_NO_MULTI,  3, AI_R133_RS_FREE,        0, AI_R133_SS_FREE, 0, 250, 1400, 25,100, 0,100,100, 0, 0, {0,2,5,9,14}, 150, AI_R133_ACT_SIDESTEP,      AI_R133_ACT_NONE },
    { 27, AI_R133_BLK_F, AI_R133_RF_FEINT_SEQ|AI_R133_RF_NO_MULTI,  4, AI_R133_RS_FREE,        0, AI_R133_SS_FREE, 0,   0,  350,  0,100, 0,100,100, 0, 0, {0,3,6,11,16}, 135, AI_R133_ACT_ADVANCE,       AI_R133_ACT_NONE },
    { 28, AI_R133_BLK_F, AI_R133_RF_FEINT_SEQ|AI_R133_RF_NO_MULTI,  5, AI_R133_RS_FREE,        0, AI_R133_SS_FREE, 0,   0,  420, 25,100, 0,100,100, 0, 0, {0,2,4,8,12}, 135, AI_R133_ACT_VANISH,        AI_R133_ACT_SIDESTEP },
    { 29, AI_R133_BLK_F, AI_R133_RF_FEINT_SEQ|AI_R133_RF_NO_MULTI,  6, AI_R133_RS_FREE,        0, AI_R133_SS_FREE, 0,   0,  500, 20,100, 0,100,100, 0, 0, {0,2,5,9,13}, 135, AI_R133_ACT_CHARGED_MELEE, AI_R133_ACT_NONE },
    { 30, AI_R133_BLK_F, AI_R133_RF_FEINT_SEQ|AI_R133_RF_NO_MULTI,  7, AI_R133_RS_HITSTUN,     0, AI_R133_SS_FREE, 0,   0,  350, 20,100, 0,100,100, 0, 0, {0,2,5,8,12}, 120, AI_R133_ACT_KI_BLAST,      AI_R133_ACT_NONE },
    { 31, AI_R133_BLK_F, AI_R133_RF_FEINT_SEQ|AI_R133_RF_NO_MULTI,  8, AI_R133_RS_HITSTUN,     0, AI_R133_SS_FREE, 0, 250,  650, 20,100, 0,100,100, 0, 0, {0,2,5,9,13}, 120, AI_R133_ACT_CHARGED_KI,    AI_R133_ACT_NONE },
    { 32, AI_R133_BLK_F, AI_R133_RF_FEINT_SEQ|AI_R133_RF_NO_MULTI,  9, AI_R133_RS_HITSTUN_BACK,0, AI_R133_SS_FREE, 0,   0,  500, 15,100, 0,100,100, 0, 0, {0,3,7,12,16}, 120, AI_R133_ACT_MELEE,         AI_R133_ACT_NONE },
    { 33, AI_R133_BLK_F, AI_R133_RF_FEINT_SEQ|AI_R133_RF_NO_MULTI, 10, AI_R133_RS_LAUNCHED,    0, AI_R133_SS_FREE, 0, 650, 1600, 20,100, 0,100,100, 0, 0, {0,3,6,11,15}, 120, AI_R133_ACT_CHASE,         AI_R133_ACT_DRAGON_DASH },
    /* --- R1 & R6: Finishers & MAX POWER (R2-R5 in ai_r133_knockdown.h) --- */
    { 34, AI_R133_BLK_R, 0, -1, 0, 0, AI_R133_SS_FREE, 0,    0,  350,  0,100, 0,100, 20, 0, 0,                  {15,30,45,60,72}, 15, AI_R133_ACT_MELEE,       AI_R133_ACT_NONE },
    { 35, AI_R133_BLK_R, 0, -1, 0, 0, AI_R133_SS_FREE, 0,  350, 1400, 25,100, 0,100, 20, 0, 0,                  {15,30,45,60,72}, 15, AI_R133_ACT_KI_BLAST,    AI_R133_ACT_NONE },
    { 36, AI_R133_BLK_R, 0, -1, 0, 0, AI_R133_SS_FREE, 0, 1400, 2400, 45,100, 0,100, 20, 0, AI_R133_CAP_ZBD,    {15,30,45,60,72}, 25, AI_R133_ACT_Z_BURST_DASH,AI_R133_ACT_DRAGON_DASH },
    { 37, AI_R133_BLK_R, AI_R133_RF_NO_MULTI, -1, 0,                 0, AI_R133_SS_FREE, AI_R133_SS_IN_MAXPOWER, 1400, 0, 65,100, 0,100,100, 1, AI_R133_CAP_MAX_POWER, {4,10,18,26,35}, 90, AI_R133_ACT_MAX_POWER, AI_R133_ACT_NONE },
    { 38, AI_R133_BLK_R, AI_R133_RF_NO_MULTI, -1, AI_R133_RS_NO_DANGER,0, AI_R133_SS_FREE, AI_R133_SS_IN_MAXPOWER,1400,0, 65,100, 0,100,100, 1, AI_R133_CAP_MAX_POWER, {4,10,18,26,35}, 90, AI_R133_ACT_MAX_POWER, AI_R133_ACT_NONE },
    /* --- T1-T5: Tag-out (T6-T7 in ai_r133_resource.h) --- */
    { 39, AI_R133_BLK_T, 0, -1, AI_R133_RS_SCENE_LOCK,  0, AI_R133_SS_FREE, 0,    0, 0, 0,100, 0,100,100, 0, AI_R133_CAP_TAG_ALLY, {30,45,60,75,88}, 60, AI_R133_ACT_TAG, AI_R133_ACT_NONE },
    { 40, AI_R133_BLK_T, 0, -1, AI_R133_RS_AIR_OR_DOWN, 0, AI_R133_SS_FREE, 0,    0, 0, 0,100, 0, 38,100, 0, AI_R133_CAP_TAG_ALLY, {20,35,50,68,80}, 60, AI_R133_ACT_TAG, AI_R133_ACT_NONE },
    { 41, AI_R133_BLK_T, AI_R133_RF_ANY_RIVAL, -1, AI_R133_RS_SPEC_END|AI_R133_RS_CHARGING|AI_R133_RS_WHIFF_GRAB, 0, AI_R133_SS_FREE, 0, 0, 0, 0,100, 0, 32,100, 0, AI_R133_CAP_TAG_ALLY, {15,28,42,58,70}, 60, AI_R133_ACT_TAG, AI_R133_ACT_NONE },
    { 42, AI_R133_BLK_T, 0, -1, 0, AI_R133_RS_ATTACKING, AI_R133_SS_FREE, 0, 1200, 0, 0,100, 0, 30,100, 0, AI_R133_CAP_TAG_ALLY, {15,28,42,58,70}, 60, AI_R133_ACT_TAG, AI_R133_ACT_NONE },
    { 43, AI_R133_BLK_T, 0, -1, 0, 0, AI_R133_SS_FREE|AI_R133_SS_ALLY_HP10, 0, 0, 0, 0,100, 0, 35,100, 0, AI_R133_CAP_TAG_ALLY, {20,35,50,65,78}, 60, AI_R133_ACT_TAG, AI_R133_ACT_NONE },
    /* --- F12-F14 (Gemini): a swing out of reach, a false ki charge, a string cut short into a grab --- */
    { 44, AI_R133_BLK_F, AI_R133_RF_FEINT_SEQ|AI_R133_RF_NO_MULTI, 11, AI_R133_RS_FREE,     0, AI_R133_SS_FREE, 0, 420,  700, 20,100, 0,100,100, 0, 0, {0,2,5,9,13}, 150, AI_R133_ACT_KI_BLAST,  AI_R133_ACT_NONE },
    { 45, AI_R133_BLK_F, AI_R133_RF_FEINT_SEQ|AI_R133_RF_NO_MULTI, 12, AI_R133_RS_FREE,     0, AI_R133_SS_FREE, 0, 600, 1500,  0, 80, 0,100,100, 0, 0, {0,2,5,9,13}, 150, AI_R133_ACT_CHARGE_KI, AI_R133_ACT_NONE },
    { 46, AI_R133_BLK_F, AI_R133_RF_FEINT_SEQ|AI_R133_RF_NO_MULTI, 13, AI_R133_RS_GUARDING, 0, AI_R133_SS_FREE, 0,   0,  350,  0,100, 0,100,100, 0, 0, {0,5,10,16,24}, 135, AI_R133_ACT_MELEE,     AI_R133_ACT_NONE }
};

/* Multi-step feint definitions (F1..F11, 2-3 steps, max total <= 30 ticks) */
typedef struct {
    uint8_t step_count;
    uint8_t min_ki_pct;
    uint8_t act[AI_R133_MAX_SEQ_STEPS];
    uint8_t dur[AI_R133_MAX_SEQ_STEPS]; /* Ticks at 30 Hz */
} AiR133FeintDef;

static const AiR133FeintDef AI_R133_FEINTS[AI_R133_FEINT_COUNT] = {
    { 2, 22, { AI_R133_ACT_SIDESTEP,      AI_R133_ACT_MELEE,      0 },                    { 7,  8, 0 } }, /* F1 */
    { 3, 28, { AI_R133_ACT_DRAGON_DASH,   AI_R133_ACT_SIDESTEP,   AI_R133_ACT_MELEE },    { 8,  6, 8 } }, /* F2 */
    { 2, 22, { AI_R133_ACT_SIDESTEP,      AI_R133_ACT_MELEE,      0 },                    { 6,  8, 0 } }, /* F3 */
    { 3, 25, { AI_R133_ACT_SIDESTEP,      AI_R133_ACT_BACKSTEP,   AI_R133_ACT_CHARGED_KI},{ 6,  6,10 } }, /* F4 */
    { 2,  0, { AI_R133_ACT_ADVANCE,       AI_R133_ACT_GRAB,       0 },                    { 5,  8, 0 } }, /* F5 */
    { 2, 25, { AI_R133_ACT_VANISH,        AI_R133_ACT_SIDESTEP,   0 },                    { 5,  6, 0 } }, /* F6 */
    { 3, 20, { AI_R133_ACT_CHARGED_MELEE, AI_R133_ACT_SIDESTEP,   AI_R133_ACT_GRAB },     { 6,  6, 8 } }, /* F7 */
    { 2, 20, { AI_R133_ACT_KI_BLAST,      AI_R133_ACT_SIDESTEP,   0 },                    { 5,  6, 0 } }, /* F8 */
    { 2, 20, { AI_R133_ACT_CHARGED_KI,    AI_R133_ACT_CHASE,      0 },                    { 8, 10, 0 } }, /* F9 */
    { 2, 15, { AI_R133_ACT_MELEE,         AI_R133_ACT_LOW_STRIKE, 0 },                    { 6,  8, 0 } }, /* F10 */
    { 2, 20, { AI_R133_ACT_CHASE,         AI_R133_ACT_VANISH,     0 },                    {10,  8, 0 } }, /* F11 */
    { 2, 20, { AI_R133_ACT_KI_BLAST,      AI_R133_ACT_BACKSTEP,   0 },                    { 6,  8, 0 } }, /* F12 */
    { 2,  0, { AI_R133_ACT_CHARGE_KI,     AI_R133_ACT_SIDESTEP,   0 },                    {10,  7, 0 } }, /* F13 */
    { 2,  0, { AI_R133_ACT_MELEE,         AI_R133_ACT_GRAB,       0 },                    { 8,  8, 0 } }  /* F14 */
};

/* ============================================================================
 * 0. Helpers & configuration
 * ============================================================================ */
static inline void ai_r133_zero(void *p, int n) {
    unsigned char *b;
    int i;
    b = (unsigned char *)p;
    if (!b || n <= 0) return;
    for (i = 0; i < n; i++) b[i] = 0u;
}

static inline int ai_r133_clamp(int v, int lo, int hi) {
    if (v < lo) return lo;
    if (v > hi) return hi;
    return v;
}

/* Converts Sparking distance to BT3 units: (sz * mul_q8) / (30 * 256) */
static inline int ai_r133_sz_to_bt3(int sz_dist, int dist_mul_q8) {
    long long num;
    if (sz_dist <= 0) return 0;
    if (dist_mul_q8 <= 0) dist_mul_q8 = AI_R133_Q8_ONE;
    num = (long long)sz_dist * (long long)dist_mul_q8 + 3840LL;
    return (int)(num / 7680LL);
}

typedef struct {
    int      enabled;       /* Master switch (0 in netplay/replay) */
    uint8_t  block_mask;    /* Bits 0..4 enable P, D, F, R, T */
    uint64_t rule_mask;     /* Bits 0..46 enable individual rules */
    int      dist_mul_q8;   /* 256 = divide SZ distances by 30 (configurable) */
    int      max_share_pct; /* Max share when >= 3 valid rules (default 38, <=40) */
} AiR133TacCfg;

static inline AiR133TacCfg ai_r133_tac_cfg_default(void) {
    AiR133TacCfg c;
    c.enabled       = 1;
    c.block_mask    = 0x1Fu;
    c.rule_mask     = (1ULL << AI_R133_RULE_COUNT) - 1ULL;
    c.dist_mul_q8   = AI_R133_Q8_ONE;
    c.max_share_pct = 38;
    return c;
}

typedef struct {
    uint32_t tries;
    uint32_t hits;
    uint32_t fails;
    uint32_t cancels;
    int64_t  hp_diff_sum;
} AiR133RuleStats;

typedef struct {
    int             opp_owner;      /* 0 free, 1 existing window system, 2 r133 */
    uint16_t        opp_ticks_left;
    uint16_t        cd[AI_R133_RULE_COUNT];
    int             seq_active;
    int             seq_rule_id;
    int             seq_feint_idx;
    int             seq_step;
    int             seq_step_ticks;
    int             seq_rival_id;
    int             seq_total_ticks;
    AiR133RuleStats stats[AI_R133_RULE_COUNT];
} AiR133TacState;

typedef struct {
    uint32_t rival_flags;
    uint32_t self_flags;
    uint32_t caps;
    int      dist_bt3;     /* Current BT3 distance (>= 0) */
    int      ki_pct;       /* 0..100 */
    int      own_hp_pct;   /* 0..100 */
    int      rival_hp_pct; /* 0..100 */
    int      stock;        /* Blast Stock */
    int      diff;         /* 1..5 */
    int      rival_id;     /* Actor ID of target rival */
    int      rival_reacted;/* 1 if rival countered/vanished during feint */
} AiR133TacIn;

typedef struct {
    AiR133Act act;
    int       rule_id;     /* 0..46 or -1 */
    int       in_sequence; /* 1 if step comes from active feint FSM */
    int       valid_count; /* Number of valid candidate rules */
    int       skip_id;     /* Rule drawn whose own odds said no, or -1 (control group) */
} AiR133TacOut;

static inline void ai_r133_tac_reset(AiR133TacState *st) {
    if (!st) return;
    ai_r133_zero(st, (int)sizeof(*st));
    st->seq_rule_id   = -1;
    st->seq_feint_idx = -1;
    st->seq_rival_id  = -1;
}

/* Opportunity reservation: owner 1 = existing window system, 2 = r133 */
static inline int ai_r133_opp_claim(AiR133TacState *st, int owner, int duration_ticks) {
    if (!st || (owner != 1 && owner != 2)) return 0;
    if (st->opp_owner != 0 && st->opp_owner != owner && st->opp_ticks_left > 0u) {
        return 0;
    }
    st->opp_owner      = owner;
    st->opp_ticks_left = (uint16_t)ai_r133_clamp(duration_ticks, 1, 180);
    return 1;
}

static inline void ai_r133_opp_release(AiR133TacState *st, int owner) {
    if (!st) return;
    if (owner == 0 || st->opp_owner == owner) {
        st->opp_owner      = 0;
        st->opp_ticks_left = 0u;
    }
}

/* Records outcome of a rule for telemetry */
static inline void ai_r133_tac_log_result(AiR133TacState *st, int rule_id,
                                          int outcome, int hp_diff_pm) {
    /* outcome: 1 hit, 0 fail, -1 cancel */
    if (!st || rule_id < 0 || rule_id >= AI_R133_RULE_COUNT) return;
    if (outcome > 0)      st->stats[rule_id].hits++;
    else if (outcome < 0) st->stats[rule_id].cancels++;
    else                  st->stats[rule_id].fails++;
    st->stats[rule_id].hp_diff_sum += (int64_t)ai_r133_clamp(hp_diff_pm, -1000, 1000);
}

/* Resolves rule action vs capability fallback; returns AI_R133_ACT_NONE if impossible */
static inline AiR133Act ai_r133_resolve_cap_act(const AiR133Rule *r, uint32_t caps) {
    if (!r) return AI_R133_ACT_NONE;
    if ((r->req_caps & caps) == r->req_caps) return (AiR133Act)r->act;
    /* Optional capabilities (ZBD, DEFLECT) can degrade cleanly to alt_act */
    if (r->alt_act != AI_R133_ACT_NONE &&
        (r->req_caps & ~(AI_R133_CAP_ZBD | AI_R133_CAP_DEFLECT)) == 0u) {
        return (AiR133Act)r->alt_act;
    }
    return AI_R133_ACT_NONE;
}

/* Pure rule matcher (returns 1 if rule is legal in current situation) */
static inline int ai_r133_rule_matches(const AiR133Rule *r,
                                       const AiR133TacCfg *cfg,
                                       const AiR133TacIn *in,
                                       AiR133Act *out_act) {
    int dmin;
    int dmax;
    AiR133Act resolved;
    if (out_act) *out_act = AI_R133_ACT_NONE;
    if (!r || !cfg || !in || !cfg->enabled) return 0;
    if (((cfg->block_mask >> r->block) & 1u) == 0u) return 0;
    if (((cfg->rule_mask >> r->id) & 1ULL) == 0ULL) return 0;
    if ((in->self_flags & AI_R133_SS_HITSTUN) != 0u) return 0;
    if ((r->flags & AI_R133_RF_NO_MULTI) != 0u &&
        (in->self_flags & AI_R133_SS_MULTI_THREAT) != 0u) {
        return 0;
    }

    if (r->req_rival != 0u) {
        if ((r->flags & AI_R133_RF_ANY_RIVAL) != 0u) {
            if ((in->rival_flags & r->req_rival) == 0u) return 0;
        } else {
            if ((in->rival_flags & r->req_rival) != r->req_rival) return 0;
        }
    }
    if ((in->rival_flags & r->forb_rival) != 0u) return 0;
    if ((in->self_flags & r->req_self) != r->req_self) return 0;
    if ((in->self_flags & r->forb_self) != 0u) return 0;

    if (in->dist_bt3 < 0) return 0;
    dmin = ai_r133_sz_to_bt3((int)r->sz_dist_min, cfg->dist_mul_q8);
    dmax = ai_r133_sz_to_bt3((int)r->sz_dist_max, cfg->dist_mul_q8);
    if (r->sz_dist_min > 0u && in->dist_bt3 < dmin) return 0;
    if (r->sz_dist_max > 0u && in->dist_bt3 > dmax) return 0;

    if (in->ki_pct < (int)r->min_ki_pct || in->ki_pct > (int)r->max_ki_pct) return 0;
    if (in->own_hp_pct < (int)r->min_own_hp || in->own_hp_pct > (int)r->max_own_hp) return 0;
    if (in->rival_hp_pct > (int)r->max_riv_hp) return 0;
    if (in->stock < (int)r->min_stock) return 0;

    resolved = ai_r133_resolve_cap_act(r, in->caps);
    if (resolved == AI_R133_ACT_NONE) return 0;
    if (out_act) *out_act = resolved;
    return 1;
}

/* Advances cooldowns & feint sequence by 1 tick (30 Hz); returns active step if any */
static inline AiR133TacOut ai_r133_tac_tick(AiR133TacState *st,
                                            const AiR133TacIn *in) {
    AiR133TacOut out;
    int i;
    int fi;
    const AiR133FeintDef *fd;

    out.act = AI_R133_ACT_NONE;
    out.rule_id = -1;
    out.in_sequence = 0;
    out.valid_count = 0;
    out.skip_id = -1;
    if (!st) return out;

    if (st->opp_ticks_left > 0u) {
        st->opp_ticks_left--;
        if (st->opp_ticks_left == 0u) st->opp_owner = 0;
    }
    for (i = 0; i < AI_R133_RULE_COUNT; i++) {
        if (st->cd[i] > 0u) st->cd[i]--;
    }

    if (!st->seq_active || !in) return out;
    fi = st->seq_feint_idx;
    if (fi < 0 || fi >= AI_R133_FEINT_COUNT) {
        st->seq_active = 0;
        return out;
    }
    fd = &AI_R133_FEINTS[fi];

    /* Cancel immediately on damage, rival swap, low ki, rival reaction, multi-threat, or timeout */
    if ((in->self_flags & AI_R133_SS_HITSTUN) != 0u ||
        (in->self_flags & AI_R133_SS_MULTI_THREAT) != 0u ||
        in->rival_id != st->seq_rival_id ||
        in->ki_pct < (int)fd->min_ki_pct ||
        in->rival_reacted ||
        st->seq_total_ticks >= 70) {
        ai_r133_tac_log_result(st, st->seq_rule_id, -1, 0);
        st->seq_active = 0;
        return out;
    }

    st->seq_total_ticks++;
    st->seq_step_ticks++;
    if (st->seq_step_ticks >= (int)fd->dur[st->seq_step]) {
        st->seq_step++;
        st->seq_step_ticks = 0;
        if (st->seq_step >= (int)fd->step_count) {
            st->seq_active = 0;
            return out;
        }
    }

    out.act         = (AiR133Act)fd->act[st->seq_step];
    out.rule_id     = st->seq_rule_id;
    out.in_sequence = 1;
    return out;
}

/*
 * Selects at most ONE rule from all valid rules:
 * - Yields immediately if existing window system holds the opportunity (opp_owner == 1).
 * - Applies ctx_delta[rule_id] (optional +/-10 from ai_r133_context.h) and mode_mul_q8.
 * - When >= 3 rules are valid, applies exact additive lift so NO rule exceeds max_share_pct (38%).
 * - Deterministic via roll_pick (0..999999) and roll_fire (0..99).
 */
static inline AiR133TacOut ai_r133_tac_select(AiR133TacState *st,
                                              const AiR133TacCfg *cfg,
                                              const AiR133TacIn *in,
                                              const int8_t *ctx_delta,
                                              const uint16_t *block_mul_q8_5,
                                              uint32_t roll_pick,
                                              uint32_t roll_fire) {
    AiR133TacOut out;
    int cand_id[AI_R133_RULE_COUNT];
    AiR133Act cand_act[AI_R133_RULE_COUNT];
    int cand_w[AI_R133_RULE_COUNT];
    int cand_prob[AI_R133_RULE_COUNT];
    int n_cand;
    int i;
    int d_idx;
    long long sum_w;
    int max_w;
    int chosen;

    out.act = AI_R133_ACT_NONE;
    out.rule_id = -1;
    out.in_sequence = 0;
    out.valid_count = 0;
    out.skip_id = -1;

    if (!st || !cfg || !in || !cfg->enabled) return out;
    if (st->opp_owner == 1 && st->opp_ticks_left > 0u) return out; /* Existing system has priority */
    if (st->seq_active) return out;

    d_idx = ai_r133_clamp(in->diff, 1, 5) - 1;
    n_cand = 0;
    sum_w = 0LL;
    max_w = 0;

    for (i = 0; i < AI_R133_RULE_COUNT; i++) {
        AiR133Act act = AI_R133_ACT_NONE;
        const AiR133Rule *r = &AI_R133_RULES[i];
        int p;
        int w;
        if (st->cd[i] > 0u) continue;
        if (!ai_r133_rule_matches(r, cfg, in, &act)) continue;

        p = (int)r->prob[d_idx];
        if (ctx_delta) p += ai_r133_clamp((int)ctx_delta[i], -60, 10); /* round 141: a rule that does harm can go further down */
        if (block_mul_q8_5) {
            int bm = ai_r133_clamp((int)block_mul_q8_5[r->block], 64, 512);
            p = (p * bm + 128) >> 8;
        }
        p = ai_r133_clamp(p, 1, 98);
        w = p * 10;

        cand_id[n_cand]   = i;
        cand_act[n_cand]  = act;
        cand_prob[n_cand] = p;
        cand_w[n_cand]    = w;
        sum_w += (long long)w;
        if (w > max_w) max_w = w;
        n_cand++;
    }

    out.valid_count = n_cand;
    if (n_cand <= 0 || sum_w <= 0LL) return out;

    /* Variety guarantee: when >= 3 valid rules, lift weights so no rule exceeds max_share_pct */
    if (n_cand >= 3 && cfg->max_share_pct >= 34 && cfg->max_share_pct <= 40) {
        long long cap = (long long)cfg->max_share_pct;
        long long num = 100LL * (long long)max_w - cap * sum_w;
        long long den = cap * (long long)n_cand - 100LL;
        if (num > 0LL && den > 0LL) {
            long long lift = (num + den - 1LL) / den;
            if (lift > 100000LL) lift = 100000LL;
            sum_w = 0LL;
            for (i = 0; i < n_cand; i++) {
                cand_w[i] += (int)lift;
                sum_w += (long long)cand_w[i];
            }
        }
    }

    /* Weighted deterministic pick */
    chosen = n_cand - 1;
    {
        long long target = (long long)(roll_pick % (uint32_t)sum_w);
        long long acc = 0LL;
        for (i = 0; i < n_cand; i++) {
            acc += (long long)cand_w[i];
            if (target < acc) { chosen = i; break; }
        }
    }

    /* Final firing check against rule probability */
    if ((int)(roll_fire % 100u) >= cand_prob[chosen]) { out.skip_id = cand_id[chosen]; return out; }

    {
        int rid = cand_id[chosen];
        const AiR133Rule *r = &AI_R133_RULES[rid];
        st->cd[rid] = r->cooldown_t;
        st->stats[rid].tries++;
        ai_r133_opp_claim(st, 2, 12);

        if ((r->flags & AI_R133_RF_FEINT_SEQ) != 0u &&
            r->feint_idx >= 0 && r->feint_idx < AI_R133_FEINT_COUNT) {
            st->seq_active      = 1;
            st->seq_rule_id     = rid;
            st->seq_feint_idx   = (int)r->feint_idx;
            st->seq_step        = 0;
            st->seq_step_ticks  = 0;
            st->seq_total_ticks = 0;
            st->seq_rival_id    = in->rival_id;
            out.in_sequence     = 1;
        }
        out.act     = cand_act[chosen];
        out.rule_id = rid;
    }
    return out;
}

#endif /* AI_R133_TACTICS_H */
