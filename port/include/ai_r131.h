/*
 * ai_r131.h -- Round 131: who has been hurting a fighter lately. The CPU's choice of rival only counted an enemy that struck
 * it up close; one that fired from afar was left alone. (The idea is tehmufti's tag_cpu.c; the numbers are ours.)
 * Pure C99, integers.
 */
#ifndef AI_R131_H
#define AI_R131_H
typedef struct { int at, n; } AiR131Grudge;
/* What is left of it: halves every 2 s, gone after 8. */
static inline int ai_r131_grudge(const AiR131Grudge *g, int now) {
    int age = g ? now - g->at : -1;
    return age < 0 || age >= 240 ? 0 : g->n >> (age / 60);
}
/* One more hit (a beam lands dozens: 16 is the most). */
static inline void ai_r131_hit(AiR131Grudge *g, int now) {
    int n;
    if (!g) return;
    n = ai_r131_grudge(g, now) + 1;
    g->n = n > 16 ? 16 : n; g->at = now;
}
/* Points for the choice, at most 28: less than an enemy striking right now (45), more than a little nearer. */
static inline int ai_r131_points(int grudge) { return grudge <= 1 ? 0 : grudge >= 14 ? 28 : grudge * 2; }
/* The rival it is committed to is left when another hurts it far more. */
static inline int ai_r131_break(int other, int mine) { return other >= 10 && other >= mine * 2 + 4; }
#endif
