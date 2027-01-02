/* Round 167: the android's last form sits after every fighter without moving anybody; Blue in every outfit of the fusion. */
#include <stdio.h>
#include <string.h>
#include <assert.h>
#include "mod_r135_roster.h"
int main(void) {
    int A = R135_ID_KRILLIN_ANDROIDE_NEW_HOPE, k = r135_at(A, 2), t, j, up, x;
    assert(R135_TAIL_ID == 1156 && R135_TAIL2_ID == 1255 && r135_card(1254)->tier == 0 && r135_at(1254, 0) == 1254);
    assert(k == 1255 && r135_card(k)->owner == A && r135_card(k)->twin == 557);
    for (t = 0; t < 2; t++) {
        const R135Outfit *o = r135_outfit(k, t);
        assert(o && o->kform == 100 && !strcmp(o->power, "60MM"));
        assert(r135_form_ok(A, t, k) && r135_form_ok(k, t, A));
        for (up = 0, x = 0; x < 2; x++) for (j = 0; j < 4; j++) if (r135_outfit(A + x, t)->to[j] == 226 + 2 && !r135_outfit(A + x, t)->down[j]) up++;
        assert(up == 2);                                              /* from the base and from full power */
    }
    x = r135_at(R135_ID_GOTENKS_KAKUMEI, 5);
    for (t = 0; t < 5; t++) assert(x > 0 && r135_outfit(x, t) && r135_form_ok(R135_ID_GOTENKS_KAKUMEI, t, x));
    printf("PASS r167\n");
    return 0;
}
