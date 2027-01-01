/* Round 170: each form of each fighter remembers the bar it was left with and rests while it is not in use. Included by
   mod_exhaustion_native.inc. Until now a form always came back full: the round 113 tiredness looked at a mark the tick had
   just cleared. The 60 s of a form that gave way are each fighter's own too (they were shared by everybody with that form).
   Not in netplay nor in replays. Settings: form_wear_fatigue (1), form_wear_min (65), hud_form_rest (1). */
#include "ai_r170_wear.h"
#include "ai_r173_team.h"
#define R170_N 20
typedef struct { struct { short chara; signed char member, up; int bar30; } r[R170_N]; short last; signed char member, wearing, fast; int hurt, ready, readyChara; } R170Mem;
static R170Mem sR170[EXH_N];
static int r170_on(void) { return Port_Setting("form_exhaustion_enabled", 1) && Port_Setting("form_wear_fatigue", 1) && !Port_NetActive() && !BattleReplay_IsActive(); }
static int r170_min(void) { int v = Port_Setting("form_wear_min", 65); return (v < 0 ? 0 : v > 90 ? 90 : v) * 1000; }
static int *r170_lock(int actor) { return sExhaustionCharaCooldown[actor > 0 && actor < EXH_N && !Port_NetActive() && !BattleReplay_IsActive() ? actor : 0]; }
static int r170_member(BtlActJChr *c, void *m) { int n, cnt = ct_read(c, 0x998); for (n = 0; n < cnt && n < 5; n++) if ((void *)BtlMember_Get(c, n) == m) return n; return 0; }
static int r170_find(int a, int member, int chara) { int k; for (k = 0; k < R170_N; k++) if (sR170[a].r[k].chara == chara + 1 && sR170[a].r[k].member == member) return k; return -1; }
static int r170_bar(int a, int member, int chara) { int k = r170_find(a, member, chara); return k < 0 ? 100000 : sR170[a].r[k].bar30 / 30; }
static void r170_keep(int a, int member, int chara, int bar) {
    int k = r170_find(a, member, chara), j;
    if (k < 0) for (k = 0, j = 0; j < R170_N; j++) { if (!sR170[a].r[j].chara) { k = j; break; } if (sR170[a].r[j].bar30 > sR170[a].r[k].bar30) k = j; }
    sR170[a].r[k].chara = (short)(chara + 1); sR170[a].r[k].member = (signed char)member; sR170[a].r[k].bar30 = bar * 30;
}
/* Is `to` a step up from `from`? Coming down is never refused, however worn the form below is. */
static int r170_up(int from, int to, int costume) {
    int f0 = 0, t0 = -1, f1 = 0, t1 = -1;
    ct_tier(from, &f0, &t0); ct_tier(to, &f1, &t1);
    if (f0 > 0 && f0 == f1 && t0 != t1) return t1 > t0;
    return Port_CharaPowerValue(to, costume) > Port_CharaPowerValue(from, costume);
}
/* 0 free, 1 it gave way and is locked, 2 still too worn to go up to it */
int Port_FormLocked(int actor, int target) {
    BtlActJChr *c; BtlActJMember *m; int n = actor >= 0 && actor < EXH_N && target >= 0 && target < 2048 ? r176_locked(actor, target) : 0; /* round 176 */
    if (n) return n > 0;
    if (actor < 0 || actor >= EXH_N || target < 0 || target >= 2048 || !Port_Setting("form_exhaustion_enabled", 1)) return 0;
    if (r170_lock(actor)[target] > 0) return 1;
    if (!r170_on() || !(c = BtlChar_Get(actor)) || !(m = BtlMember_GetActive(c))) return 0;
    n = r170_member(c, m);
    if (r170_bar(actor, n, target) >= r170_min()) return 0;
    return !kak_ego_pair(m->chara, target, m->costume) && r170_up(m->chara, target, m->costume) ? 2 : 0;
}
int Port_R170ClimbBar(int actor, int target) { /* the bar the actor would have in that form now */
    BtlActJChr *c; BtlActJMember *m;
    if (actor < 0 || actor >= EXH_N || !r170_on() || !(c = BtlChar_Get(actor)) || !(m = BtlMember_GetActive(c))) return 100000;
    return r170_bar(actor, r170_member(c, m), target);
}
int Port_R171MemberBar(int actor, int member, int chara) { return actor < 0 || actor >= EXH_N || !r170_on() ? 100000 : r170_bar(actor, member, chara); }
/* The active fighter is another form (or another fighter came in): what is left of the old one is kept; the bar of the new. */
static int r170_change(int i, BtlActJChr *c, BtlActJMember *m, int was, int bar) {
    R170Mem *s = &sR170[i]; int n = r170_member(c, m), b;
    if (!r170_on()) { s->last = 0; return 100000; }
    if (was && s->last > 0) { r170_keep(i, s->member, s->last - 1, bar); if (bar < 100000) fprintf(stderr, "bt3: form rest: actor%d leaves %d at %d%%\n", i, s->last - 1, bar / 1000); }
    b = r170_bar(i, n, m->chara);
    if (b < 100000) fprintf(stderr, "bt3: form rest: actor%d back in %d at %d%%\n", i, m->chara, b / 1000);
    s->last = (short)(m->chara + 1); s->member = (signed char)n; s->ready = 0;
    return b;
}
static int r170_member_changed(int i, BtlActJChr *c, BtlActJMember *m) { return sR170[i].last > 0 && sR170[i].member != r170_member(c, m); }
static void r170_unlocked(int actor, int chara) { /* the lock is over: the form can be taken at once */
    int k, m = r170_min();
    for (k = 0; k < R170_N; k++) if (sR170[actor].r[k].chara == chara + 1 && sR170[actor].r[k].bar30 < m * 30) sR170[actor].r[k].bar30 = m * 30;
}
/* Once a fight tick, after the form's own wear. */
static void r170_tick(int i, BtlActJChr *c, BtlActJMember *m, int act, int wearing) {
    R170Mem *s = &sR170[i]; int k, f = 0, t = -1, n;
    extern int Port_FusionClockActive(int);
    if (!r170_on()) return;
    s->wearing = (signed char)wearing; s->fast = 0;
    if (s->ready > 0) s->ready--;
    if ((act >= 193 && act <= 235)) s->hurt = 30; else if (s->hurt > 0) s->hurt--;
    if (Port_FusionClockActive(i)) return;
    n = r170_member(c, m); ct_tier(m->chara, &f, &t);
    for (k = 0; k < R170_N; k++) {
        const int ch = s->r[k].chara - 1; int was = s->r[k].bar30, b = s->r[k].member != n;
        if (ch < 0 || was >= R170_FULL || (!b && (ch == m->chara || s->hurt > 0)) || r170_lock(i)[ch] > 0) continue;
        s->r[k].bar30 = ai_r170_rest(was, ai_r172_rate(ai_r170_rate(b, wearing, t), act == 0x37, b, wearing)); /* round 172: ki charged: faster */
        if (act == 0x37 && !b && !wearing) s->fast = 1;
        if (!b && was < r170_min() * 30 && s->r[k].bar30 >= r170_min() * 30 && r170_up(m->chara, ch, m->costume)) { s->ready = 90; s->readyChara = ch; }
    }
}
/* 0 nothing, 1 a stronger form rests (its bar, 0..1000), 2 it is locked (seconds), 3 it has just rested, 4 it rests faster (ki). */
static int r170_rest_state(int actor, int *val) {
    BtlActJChr *c; BtlActJMember *m; int k, n, best = -1, bar = 0; R170Mem *s;
    *val = 0;
    if (actor < 0 || actor >= EXH_N || !r170_on() || !(c = BtlChar_Get(actor)) || !(m = BtlMember_GetActive(c))) return 0;
    s = &sR170[actor]; if (s->ready > 0 && !s->wearing) return 3;
    if (s->wearing) return 0;
    n = r170_member(c, m);
    for (k = 0; k < R170_N; k++) {
        const int ch = s->r[k].chara - 1, b = s->r[k].bar30 / 30;
        if (ch < 0 || s->r[k].member != n || ch == m->chara || !r170_up(m->chara, ch, m->costume)) continue;
        if (r170_lock(actor)[ch] <= 0 && b >= r170_min()) continue;
        if (best < 0 || b > bar) { best = ch; bar = b; }
    }
    if (best < 0) return 0;
    if (r170_lock(actor)[best] > 0) { *val = (r170_lock(actor)[best] + 29) / 30; return *val > 60 ? 0 : 2; }
    *val = bar / 100; return s->fast ? 4 : 1;
}
int Port_RestHud(int actor, int *val) { *val = 0; return Port_Setting("hud_form_rest", 1) ? r170_rest_state(actor, val) : 0; }
/* Round 208: seconds until he can have a stronger form back; 0 when none is locked, or one is there to take */
int Port_R208Lock(int actor) {
    BtlActJChr *c; BtlActJMember *m; int k, n, t = 0; R170Mem *s;
    if (actor < 0 || actor >= EXH_N || !r170_on() || !(c = BtlChar_Get(actor)) || !(m = BtlMember_GetActive(c))) return 0;
    s = &sR170[actor]; if (s->wearing) return 0;
    n = r170_member(c, m);
    for (k = 0; k < R170_N; k++) {
        const int ch = s->r[k].chara - 1; int l;
        if (ch < 0 || s->r[k].member != n || ch == m->chara || !r170_up(m->chara, ch, m->costume)) continue;
        l = r170_lock(actor)[ch];
        if (l <= 0) { if (s->r[k].bar30 / 30 >= r170_min()) return 0; continue; }
        if (!t || l < t) t = l;
    }
    t = (t + 29) / 30; return t > 60 ? 0 : t; /* (over a minute: gone for the fight) */
}
/* round 172: he came down and his stronger form cannot be taken yet: the moment to press him */
int Port_R172Resting(int actor) { int v, k = r170_rest_state(actor, &v); return k == 1 || k == 2 || k == 4; }
