/* Round 133: a form wears out only if there is a lower one to fall to. Zen Buu, Buu with Gotenks or Gohan absorbed,
   the lone Great Apes and Gas reached the end of the bar hundreds of times ("FORM GIVING WAY!") and nothing could
   follow. Pure: no game types, whole numbers. */
#ifndef WEAR_R133_H
#define WEAR_R133_H
#include "mod_r135_roster.h"
/* dest / df / dt: where each slot leads (255 or less than 0: nowhere), its family and its step in it. 1: some slot may
   be a way down. Unclear ones count as a way: if the end comes and none was found, the game remembers it then. */
static inline int wear_r133_way_down(int cid, int fam, int tier, const int *dest, const int *df, const int *dt, int n) {
    int s;
    for (s = 0; s < n; s++) {
        if (dest[s] < 0 || dest[s] == 255 || dest[s] == cid) continue;
        if (fam > 0 && df[s] == fam && dt[s] >= tier) continue; /* upwards or sideways */
        return 1;
    }
    return 0;
}
/* Bodies that are what they are: absorptions, fifth forms and King Cold's giant one (their sisters never wore out). */
static inline int wear_r133_own_body(int cid, int beta25) {
    cid = r135_twin(cid);
    if (cid == 115 || cid == 116) return 1;
    return !beta25 && (cid == 294 || cid == 295 || cid == 299 || cid == 801 || cid == 802);
}
/* Round 202: the bodies that evolve (Cell, Freezer, Buu) never go back to an earlier phase, worn out or by the CPU's own
   choice: only what they add on top of the body they have comes off. Group * 8 + phase of this body with this outfit,
   -1 for everybody else. */
static inline int wear_phase(int cid, int costume) {
    if (r135_card(cid)) { const R135Outfit *o = r135_outfit(cid, costume); if (!o) return -1; cid = o->moves; }
    switch (cid) {
        case 105: return 8; case 106: return 9; case 107: case 108: case 251: return 10;
        case 91: case 435: return 16; case 92: case 436: return 17; case 93: case 437: return 18;
        case 94: case 95: case 96: case 295: case 350: case 404: case 438: case 439: case 596: case 597: case 734: case 804: return 19;
        case 112: return 24; case 113: return 25; case 114: case 115: case 116: case 117: case 274: case 291: return 26;
    }
    return -1;
}
/* 1: going from one to the other would undo the body. */
static inline int wear_undoes(int from, int costume, int to) {
    int a = wear_phase(from, costume), b = wear_phase(to, costume);
    return a >= 0 && b >= 0 && a / 8 == b / 8 && b < a;
}
#endif
