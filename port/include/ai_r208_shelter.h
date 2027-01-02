/* Round 208: a fighter whose form has given way, and is locked, looks after himself until he can have it back: he breaks
   contact, keeps away, gets ki when nobody is on him, defends himself in a corner and comes back. Integers only, 30
   ticks a second; distances in the game's units. The states are Neon's, fitted to what this CPU already had. */
#ifndef AI_R208_SHELTER_H
#define AI_R208_SHELTER_H
enum { SH_OFF, SH_BREAK, SH_FLEE, SH_HIDE, SH_RECOVER, SH_CORNER, SH_RETURN, SH_FINISH };
typedef struct AiShIn {
    int lock;     /* seconds until a stronger form can be had; 0: none is locked, or one is there to take */
    int band;     /* the CPU's step, 0..4: nothing under 2 */
    int ratio;    /* the strongest rival about, in hundredths of me */
    int hp, ehp;  /* per cent: mine, my target's */
    int d, d2;    /* to my target; to the nearest of the others (9999: nobody) */
    int near1;    /* to the nearest of them all */
    int near14;   /* how many within 14 */
    int near25;   /* how many within 25 */
    int onMe;     /* how many within 60 have me as their target */
    int guard;    /* my target is on his guard */
    int wall;     /* less than 30 to the edge of the stage */
    int ffa;      /* others fight among themselves */
    int kind;     /* 0 usual, 1 careful, 2 proud, 3 wild */
    int rival;    /* my only rival is sheltering too, and is no healthier than me */
    int quiet;    /* ticks without a blow between the two (one against one only) */
} AiShIn;
typedef struct AiShSt { int state, since, seen, finish, rest; } AiShSt;
/* how much stronger than me the rival has to be */
static inline int ai_sh_ratio(int kind) { static const short r[4] = {135, 125, 150, 165}; return r[kind & 3]; }
/* a finish that is as good as done */
static inline int ai_sh_finish(const AiShIn *f) {
    return f->ehp > 0 && f->ehp <= (f->kind == 1 ? 6 : 8) && f->hp > f->ehp && f->d <= 14 && f->d2 > 16 && !f->guard;
}
/* the rules for being in it at all */
static inline int ai_sh_wanted(const AiShIn *f) {
    if (f->lock <= 0 || f->band < 2 || f->ratio <= 100) return 0; /* as strong as he is without it: he fights */
    if (f->hp <= (f->kind == 3 ? 22 : 15) && f->lock > 20 && f->near14 >= 2 && f->wall) return 0; /* no way out: all or nothing */
    if (f->rival) return 0;
    return f->ratio >= ai_sh_ratio(f->kind) || (f->near25 >= 2 && f->hp < 70);
}
static inline int ai_sh_step(AiShSt *s, const AiShIn *f, int now) {
    static const unsigned char late[3] = {60, 15, 9}; /* how long it takes him to see it */
    int n = SH_OFF;
    if (now < s->since || now < s->seen - 1) s->since = s->seen = s->finish = s->rest = s->state = 0;
    if (!ai_sh_wanted(f)) { s->seen = 0; return s->state = SH_OFF; }
    if (!s->seen) s->seen = now + 1;
    if (now + 1 - s->seen < late[f->band > 4 ? 2 : f->band - 2]) return s->state = SH_OFF;
    /* nobody has touched anybody for twelve seconds: four of fighting, so that it does not last for ever */
    if (now < s->rest) return s->state = SH_OFF;
    if (f->quiet >= 360 && f->lock > 8) { s->rest = now + 120; return s->state = SH_OFF; }
    /* a sure finish: a second and a half at it, then three of leaving it alone */
    if (s->state == SH_FINISH && now - s->since < 45 && ai_sh_finish(f)) return SH_FINISH;
    if (ai_sh_finish(f) && now >= s->finish) { s->finish = now + 135; s->since = now; return s->state = SH_FINISH; }
    if ((f->wall && f->near1 <= 16) || f->near14 >= 2) n = SH_CORNER;
    else if (f->near1 <= 15) n = SH_BREAK;
    else if (f->lock <= 6 && f->near1 >= 20) n = SH_RETURN;
    else if (f->near1 > (f->onMe ? 30 : 22)) n = f->ffa && !f->onMe && f->near1 < 45 ? SH_HIDE : SH_RECOVER;
    else n = SH_FLEE;
    /* some hold, so that he does not hesitate between two: what is dangerous comes in at once */
    if (n != s->state) {
        if (n != SH_CORNER && n != SH_BREAK && s->state > SH_OFF && s->state < SH_FINISH && now - s->since < 10) return s->state;
        s->since = now; s->state = n;
    }
    return s->state;
}
/* Which way: away from each of them (weight by how near he is), off the edge, and behind a third one if there is one.
   Positions from me; the result in (x,z), not normalized. */
static inline void ai_sh_push(long long *x, long long *z, int dx, int dz, int d, int onMe) {
    int w;
    if (d < 1) d = 1;
    w = d >= 140 ? 0 : 140 - d;
    if (onMe) w += w / 2;
    *x -= (long long)dx * w * 16 / d; *z -= (long long)dz * w * 16 / d;
}
static inline void ai_sh_edge(long long *x, long long *z, int px, int pz, int radius, int side) {
    int ax = px < 0 ? -px : px, az = pz < 0 ? -pz : pz, r = ax > az ? ax + az * 3 / 8 : az + ax * 3 / 8, room = radius - r;
    long long tx, tz, keep;
    if (r < 1 || room >= 90) return;
    /* along the wall, to the side already taken, and a little inwards: never straight into it */
    tx = (long long)-pz * side; tz = (long long)px * side;
    keep = *x * px + *z * pz;
    if (keep > 0) { *x -= keep / r * px / r; *z -= keep / r * pz / r; }
    *x += tx * 1200 / r - (long long)px * (90 - room) * 24 / r; *z += tz * 1200 / r - (long long)pz * (90 - room) * 24 / r;
}
#endif
