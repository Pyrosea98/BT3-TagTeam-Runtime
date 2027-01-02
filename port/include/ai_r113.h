/* Round 113: Hit's time and Dyspo's light speed as modes with steps (like the Kaioken), the look of those states
   on the HUD, form wear fatigue, and the CPU audit file with its summary per step. Pure C99, integers only, no
   <string.h> (btl_act_j.c declares its own memset), 30 ticks = 1 s. Neon's r113 ideas, adapted to the engine. */
#ifndef AI_R113_H
#define AI_R113_H

static inline int ai_r113_clamp(int v, int lo, int hi) { return v < lo ? lo : v > hi ? hi : v; }
static inline void ai_r113_zero(void *p, int n) { unsigned char *b = (unsigned char *)p; int i; for (i = 0; i < n; i++) b[i] = 0; }
static inline int ai_r113_permille(int num, int den) {
    if (den <= 0 || num <= 0) return 0;
    if (num >= den) return 1000;
    return (int)(((long long)num * 1000 + den / 2) / den);
}

/* ---------------- Hit: Salto Temporal by steps ----------------
   Step 1..3: his clock x1.3 / x1.6 / x2, a short "the rival does not see him" window every 3 / 2.5 / 2 s (0.5 / 0.6 /
   0.8 s), and a time strain (0..10000) that fills in 6 / 5 / 4 s; full, the mode ends and cools 10 s. Pure Progress
   (Anime) fills it slower (-15 % a tier). A rival over twice his power: no blind windows, the strain fills twice as
   fast. Manga: steps 1-2; Anime (Pure Progress): 1-3. */
#define AI_R113_HT_FULL 10000
#define AI_R113_HT_CD_FULL 300
/* Round 116: Hit is time, not speed: his clock x1.1 / x1.15 / x1.2 (was x1.3 / x1.6 / x2), the blind windows longer
   (0.73 / 0.9 / 1 s, every 2.8 / 2.5 / 2.5 s, never over 40 % of the time) and the skip costs ki each second. */
static inline int ai_r113_ht_rate_pct(int lv) { static const int r[4] = {100, 110, 115, 120}; return r[ai_r113_clamp(lv, 0, 3)]; }
static inline int ai_r113_ht_period(int lv) { static const int p[4] = {0, 85, 75, 75}; return p[ai_r113_clamp(lv, 0, 3)]; }
static inline int ai_r113_ht_blind(int lv, int strong) { static const int b[4] = {0, 22, 27, 30}; return strong ? 0 : b[ai_r113_clamp(lv, 0, 3)]; }
static inline int ai_r113_ht_ki_per_s(int lv) { static const int v[4] = {0, 150, 300, 500}; return v[ai_r113_clamp(lv, 0, 3)]; }
static inline int ai_r113_ht_maxlv(int anime) { return anime ? 3 : 2; }
/* strain per tick (x10 of permille): 10000 / (seconds * 30), Pure Progress tiers -15 % each, strong rival x2 */
static inline int ai_r113_ht_fill(int lv, int ppTier, int strong) {
    static const int f[4] = {0, 56, 67, 84};
    int v = f[ai_r113_clamp(lv, 0, 3)];
    v = v * (100 - 15 * ai_r113_clamp(ppTier, 0, 2)) / 100;
    if (strong) v *= 2;
    return v < 1 && lv > 0 ? 1 : v;
}
/* ticks left at this step */
static inline int ai_r113_ht_left(int strain, int fill) {
    int r;
    if (fill <= 0) return 0;
    r = (AI_R113_HT_FULL - strain + fill - 1) / fill;
    return r < 0 ? 0 : r;
}
/* cooldown after the mode: full strain 10 s; turned off early, by the strain used (2..10 s) */
static inline int ai_r113_ht_cooldown(int strain) {
    int c;
    if (strain >= AI_R113_HT_FULL) return AI_R113_HT_CD_FULL;
    c = (int)((long long)ai_r113_clamp(strain, 0, AI_R113_HT_FULL) * AI_R113_HT_CD_FULL / AI_R113_HT_FULL);
    return c < 60 ? 60 : c;
}
/* Retraso del Tiempo (Manga): 3 s with the rival at 50 % (75 % if he is over twice Hit's power), 10 s cooldown */
#define AI_R113_LAG_TICKS 90
#define AI_R113_LAG_CD 300

/* ---------------- Dyspo: Velocidad de la Luz, steps 1..3 ----------------
   Steps 1-2 as in round 94 (x1.4 / x1.8, +5 / +10 % power, +10 / +20 % damage taken, 300 / 600 ki a second); step 3
   x2.1, +15 %, +30 %, 1000 ki a second. Up to 30 s (was 15 s), the ki is the real limit. */
static inline int ai_r113_dy_speed_pct(int t) { static const int v[4] = {100, 140, 180, 200}; /* round 116: step 3 x2 */ return v[ai_r113_clamp(t, 0, 3)]; }
static inline int ai_r113_dy_power_pct(int t) { static const int v[4] = {0, 5, 10, 15}; return v[ai_r113_clamp(t, 0, 3)]; }
static inline int ai_r113_dy_taken_pct(int t) { static const int v[4] = {0, 10, 20, 30}; return v[ai_r113_clamp(t, 0, 3)]; }
static inline int ai_r113_dy_ki_per_s(int t) { static const int v[4] = {0, 300, 600, 1000}; return v[ai_r113_clamp(t, 0, 3)]; }
#define AI_R113_DY_MAX_TICKS 900
#define AI_R113_DY_TOP 3

/* ---------------- The look on the HUD ----------------
   kind 1 Hit's Salto Temporal, 2 the rival slowed by the Retraso del Tiempo, 3 Dyspo, 4 Hit cooling, 5 Dyspo cooling.
   bar 0..1000: what is left (Hit: 1000 - strain; Dyspo: the time or the ki left, whichever ends first). */
typedef struct { int kind, lv, lvMax, bar, cdSec, blind, pp; } AiR113Look;
static inline AiR113Look ai_r113_look_hit(int lv, int lvMax, int strain, int blind, int ppTier, int cd) {
    AiR113Look l; ai_r113_zero(&l, (int)sizeof(l));
    if (lv > 0) { l.kind = 1; l.lv = lv; l.lvMax = lvMax; l.bar = 1000 - ai_r113_permille(strain, AI_R113_HT_FULL); l.blind = blind > 0; l.pp = ppTier; }
    else if (cd > 0) { l.kind = 4; l.cdSec = (cd + 29) / 30; l.pp = ppTier; }
    return l;
}
static inline AiR113Look ai_r113_look_lag(int left) {
    AiR113Look l; ai_r113_zero(&l, (int)sizeof(l));
    if (left > 0) { l.kind = 2; l.lv = 1; l.lvMax = 1; l.bar = ai_r113_permille(left, AI_R113_LAG_TICKS); }
    return l;
}
/* kiLeftTicks: ticks the ki still pays at this step */
static inline AiR113Look ai_r113_look_dyspo(int t, int ticks, int kiLeftTicks, int cd) {
    AiR113Look l; ai_r113_zero(&l, (int)sizeof(l));
    if (t > 0) {
        int a = ai_r113_permille(AI_R113_DY_MAX_TICKS - ticks, AI_R113_DY_MAX_TICKS), b = ai_r113_permille(kiLeftTicks, AI_R113_DY_MAX_TICKS);
        l.kind = 3; l.lv = t; l.lvMax = AI_R113_DY_TOP; l.bar = a < b ? a : b;
    } else if (cd > 0) { l.kind = 5; l.cdSec = (cd + 29) / 30; }
    return l;
}

/* ---------------- Form wear ----------------
   Fatigue (Q8, 256 = fresh): stepping down out of a wearing form costs x0.75 (floor 37.5 %); going up again starts
   the new form's bar at that much. It comes back +1 every 15 ticks out of wearing forms (~32 s from 192 to 256). */
#define AI_R113_FAT_ONE 256
static inline int ai_r113_fat_after_exit(int fat) { int f = fat <= 0 ? AI_R113_FAT_ONE : fat; f = (f * 192 + 128) >> 8; return f < 96 ? 96 : f; }
static inline int ai_r113_fat_start(int fat, int full) { if (fat <= 0) fat = AI_R113_FAT_ONE; return (int)((long long)full * ai_r113_clamp(fat, 96, AI_R113_FAT_ONE) / AI_R113_FAT_ONE); }
/* the wear bar's warning: 0 none, 1 at the limit (<= 25 %), 2 critical (<= 10 %) */
static inline int ai_r113_wear_warn(int permille) { return permille <= 100 ? 2 : permille <= 250 ? 1 : 0; }

/* ---------------- CPU audit summary ----------------
   Targets for the player's wins per step (1..5); under 10 fights there is not enough to say. */
enum { AI_R113_REC_FEW = 0, AI_R113_REC_OK = 1, AI_R113_REC_HARDER = 2, AI_R113_REC_EASIER = 3, AI_R113_REC_CHECK = 4 };
typedef struct { int fights, pwins, defTries, defOk, reads, punTry, punOk, zero; } AiR113StepAcc;
static inline void ai_r113_acc_add(AiR113StepAcc *a, int pwon, int defTries, int defOk, int reads, int punTry, int punOk, int zero) {
    if (pwon < 0) return; /* CPU against CPU: no verdict */
    a->fights++; a->pwins += pwon ? 1 : 0; a->defTries += defTries; a->defOk += defOk; a->reads += reads;
    a->punTry += punTry; a->punOk += punOk; a->zero += zero;
}
static inline int ai_r113_rec(const AiR113StepAcc *a, int step) {
    static const int lo[5] = {65, 55, 45, 30, 15}, hi[5] = {85, 75, 60, 50, 40};
    int s = ai_r113_clamp(step, 1, 5) - 1, w;
    if (a->fights < 10) return AI_R113_REC_FEW;
    if (a->zero > 0) return AI_R113_REC_CHECK; /* 0-tick reactions with the human floor on: a bug */
    w = a->pwins * 100 / a->fights;
    return w > hi[s] ? AI_R113_REC_HARDER : w < lo[s] ? AI_R113_REC_EASIER : AI_R113_REC_OK;
}
#endif
