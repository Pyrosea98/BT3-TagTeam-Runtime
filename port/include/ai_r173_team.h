/* Rounds 172 and 173 (integers only, 30 ticks a second): resting with ki, pressing whoever rests, keeping the first
   transformation's healing, and the parts of a team fight that were missing: a pincer of two, who charges, when to let a
   rival breathe. Rules: Neon's review, fitted to what this CPU already had. lv: 0 Normal, 1 Hard, 2 Very Hard. */
#ifndef AI_R173_TEAM_H
#define AI_R173_TEAM_H
static inline int ai_r173_lv(int lv) { return lv < 0 ? 0 : lv > 2 ? 2 : lv; }
/* 172: a form rests 40 % faster while its owner charges ki on the field */
static inline int ai_r172_rate(int rate, int charging, int bench, int wearing) { return charging && !bench && !wearing ? rate * 14 / 10 : rate; }
static inline int ai_r172_press_pct(int lv) { static const unsigned char p[3] = {40, 75, 95}; return p[ai_r173_lv(lv)]; }
/* go for him? not when it is itself about to fall, he is still twice as strong, or there are more of them */
static inline int ai_r172_press_ok(int hp, int ratio, int alone) { return hp > 25 && ratio < 200 && !alone; }
/* the first transformation heals 10 %: with hardly anything lost it waits, five seconds at most */
static inline int ai_r172_keep_heal(int hp, int band, int healLeft, int waited) { return healLeft && band <= 1 && hp > 92 && waited < 150; }
/* 173: two rivals at both sides of me: the angle between them is over about 100 degrees */
static inline int ai_r173_pincer(int ax, int az, int bx, int bz) {
    long long dot = (long long)ax * bx + (long long)az * bz, a = (long long)ax * ax + (long long)az * az, b = (long long)bx * bx + (long long)bz * bz;
    if (dot >= 0 || !a || !b) return 0;
    return dot * dot * 100 >= a * b * 3; /* cos under -0.17 */
}
static inline int ai_r173_pincer_pct(int lv) { static const unsigned char p[3] = {40, 70, 90}; return p[ai_r173_lv(lv)]; }
/* the one who charges: little ki, a mate busy with the rivals, nobody loose near, and no mate emptier or already at it */
static inline int ai_r173_charge(int kiPct, int hasStock, int mateBusy, int looseDist, int mateFirst) {
    return kiPct < (hasStock ? 45 : 35) && mateBusy && looseDist > 32 && !mateFirst;
}
static inline int ai_r173_role_pct(int lv) { static const unsigned char p[3] = {50, 80, 95}; return p[ai_r173_lv(lv)]; }
/* joining a mate's combo, and when to leave the rival alone: ticks he has been reeling without a break */
static inline int ai_r173_link_pct(int lv) { static const unsigned char p[3] = {40, 68, 85}; return p[ai_r173_lv(lv)]; }
static inline int ai_r173_let_go(int reeling, int human) { return reeling >= (human ? 60 : 90); }
/* outnumbered, with another rival upon me: steps of a combo before leaving it */
static inline int ai_r173_steps(int lv) { static const unsigned char s[3] = {4, 3, 2}; return s[ai_r173_lv(lv)]; }
#endif
