/* Round 199: every key of the roster falls in one saga, the sagas ride in order, and the step never lands on an empty one. */
#include <assert.h>
#include <stdio.h>
#include "../../include/mod_sagas.h"
int main(void) {
    int key, g, n, counts[SG_COUNT] = {0}, seen;

    for (key = 0; key < 14500; key++) {
        g = SG_Group(key);
        assert(g > SG_ALL && g < SG_COUNT);
        counts[g]++;
    }
    for (g = SG_DB; g < SG_COUNT; g++) assert(counts[g] > 0);
    assert(SG_Group(0) == SG_DB && SG_Group(150) == SG_SAIYAN && SG_Group(612) == SG_GT && SG_Group(611) == SG_FILM);
    assert(SG_Group(2889) == SG_WHATIF && SG_Group(2890) == SG_HOPE && SG_Group(2910) == SG_KAKUMEI && SG_Group(2999) == SG_KAKUMEI);
    assert(SG_Group(3000) == SG_MV && SG_Group(13500) == SG_MV && SG_Group(9000) == SG_OTHER);
    counts[SG_ALL] = 1;
    for (g = SG_ALL, n = 0, seen = 0; n < SG_COUNT; n++) { g = SG_Step(counts, g, 1); seen |= 1 << g; }
    assert(g == SG_ALL && seen == (1 << SG_COUNT) - 1);
    counts[SG_DAIMA] = counts[SG_GT] = 0;
    assert(SG_Step(counts, SG_FILM, 1) == SG_SUPER && SG_Step(counts, SG_SUPER, -1) == SG_FILM);
    for (g = 1; g < SG_COUNT; g++) counts[g] = 0;
    assert(SG_Step(counts, SG_ALL, 1) == SG_ALL && SG_Step(counts, SG_ALL, -1) == SG_ALL);
    puts("r199: sagas ok");
    return 0;
}
