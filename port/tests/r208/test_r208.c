#include <assert.h>
#include <stdio.h>
#include <string.h>
#include "../../include/ai_r208_shelter.h"
static AiShIn base(void) { AiShIn f; memset(&f, 0, sizeof(f)); f.lock = 50; f.band = 4; f.ratio = 300; f.hp = 53; f.ehp = 60; f.d = 40; f.d2 = 9999; f.near1 = 40; f.onMe = 1; return f; }
static int settle(AiShSt *s, const AiShIn *f, int *t, int n) { int r = 0; while (n-- > 0) r = ai_sh_step(s, f, (*t)++); return r; }
int main(void) {
    AiShSt s; AiShIn f; int t, k;
    /* the fight this comes from: Cabba in his base form, 53 % against 5 %, two more rivals about */
    memset(&s, 0, sizeof(s)); t = 100; f = base(); f.ehp = 5; f.d = f.near1 = 7; f.d2 = 60; f.near14 = f.near25 = 1;
    assert(settle(&s, &f, &t, 10) == SH_FINISH);          /* alone with him: a second and a half */
    assert(settle(&s, &f, &t, 50) == SH_BREAK);          /* not done: away */
    memset(&s, 0, sizeof(s)); f.d2 = 12; f.near14 = f.near25 = 2;
    assert(settle(&s, &f, &t, 12) == SH_CORNER);         /* with another one on him he does not go for it */
    f = base(); f.hp = 36; f.ehp = 63; f.d = f.near1 = 22; f.near25 = 1; assert(settle(&s, &f, &t, 20) == SH_FLEE);
    f.near1 = f.d = 31; f.ffa = 1; f.onMe = 0; assert(settle(&s, &f, &t, 20) == SH_HIDE);
    f.near1 = f.d = 60; assert(settle(&s, &f, &t, 20) == SH_RECOVER);
    f.lock = 5; assert(settle(&s, &f, &t, 20) == SH_RETURN);
    f.lock = 0; assert(settle(&s, &f, &t, 1) == SH_OFF);
    /* who does not: as strong in base, the easy steps, both at once, cornered with nothing left */
    f = base(); f.ratio = 100; assert(settle(&s, &f, &t, 90) == SH_OFF);
    f = base(); f.ratio = 130; assert(settle(&s, &f, &t, 90) == SH_OFF); f.kind = 1; assert(settle(&s, &f, &t, 90) != SH_OFF);
    f = base(); f.band = 1; assert(settle(&s, &f, &t, 90) == SH_OFF);
    f = base(); f.rival = 1; assert(settle(&s, &f, &t, 90) == SH_OFF);
    f = base(); f.hp = 12; f.near14 = f.near25 = 2; f.wall = 1; f.near1 = 8; assert(settle(&s, &f, &t, 90) == SH_OFF);
    f.wall = 0; assert(settle(&s, &f, &t, 90) == SH_CORNER); /* with somewhere to go he still goes */
    /* how long it takes to see it */
    for (k = 2; k < 5; k++) { int n = 0; memset(&s, 0, sizeof(s)); f = base(); f.band = k; while (ai_sh_step(&s, &f, t++) == SH_OFF) n++; assert(n == (k == 2 ? 60 : k == 3 ? 15 : 9)); }
    /* twelve quiet seconds: four of fighting, then back to it */
    f = base(); f.quiet = 360; assert(settle(&s, &f, &t, 1) == SH_OFF); f.quiet = 0; assert(settle(&s, &f, &t, 100) == SH_OFF); assert(settle(&s, &f, &t, 40) != SH_OFF);
    /* a new fight starts the clock again */
    t = 5; assert(ai_sh_step(&s, &f, t) == SH_OFF); assert(s.seen == 6);
    /* away from the rival, and never into the wall */
    { long long x = 0, z = 0; ai_sh_push(&x, &z, 20, 0, 20, 1); assert(x < 0 && z == 0); }
    { long long x = 0, z = 0; ai_sh_push(&x, &z, -20, 0, 20, 1); ai_sh_edge(&x, &z, 480, 0, 500, 1); assert(z > 0 && x < 0); ai_sh_edge(&x, &z, 10, 0, 500, 1); }
    { long long x = 7, z = 9; ai_sh_edge(&x, &z, 100, 100, 500, 1); assert(x == 7 && z == 9); }
    puts("PASS round 208 shelter rules"); return 0;
}
