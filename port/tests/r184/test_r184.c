#include <assert.h>
#include <stdio.h>
#include "mod_battle_scale.h"
static long long power[8]; /* by character */
static int lead[4], fight;
static long long Port_CharaPowerValue(int c, int k) { (void)k; return power[c]; }
static int Port_Bt2FightLeads(int *w) { int i; if (!fight) return 0; for (i = 0; i < 4; i++) w[i] = lead[i]; return 1; }
#include "fn.inc"
/* who hits harder, and takes less: the two strengths' ratio counts twice */
static float edge(long long a, long long b) {
    float x, y;
    power[0] = a; power[1] = b; lead[0] = 0; lead[2] = 1;
    x = bt_story_strength(PS_Strength(a, 2)); y = bt_story_strength(PS_Strength(b, 2));
    return x / y * (x / y);
}
int main(void) {
    float e, was;
    fight = 0;
    assert(bt_story_strength(3.0f) == 3.0f); /* any other fight: untouched */
    fight = 1;
    assert(fabsf(edge(9000, 9000) - 1.0f) < 0.001f);
    e = edge(90000, 9000); assert(e > 1.15f && e < 1.5f);          /* ten times the power */
    assert(fabsf(e * edge(9000, 90000) - 1.0f) < 0.001f);          /* the same seen from either side */
    e = edge(150000000LL, 3000000LL); assert(e > 1.3f && e < 1.8f); /* a Super Saiyan's fifty times */
    e = edge(1200, 900000000000LL); assert(1.0f / e <= 5.1f);      /* the widest gap there is: hard, not impossible */
    /* a transformation in the fight: the middle stays with the leaders, so it pays, and never the other way */
    power[0] = 3000000; power[1] = 60000000; was = bt_story_strength(PS_Strength(3000000, 2));
    assert(bt_story_strength(PS_Strength(150000000, 2)) > was);
    puts("PASS r184: the powers of a BT2 story fight");
    return 0;
}
