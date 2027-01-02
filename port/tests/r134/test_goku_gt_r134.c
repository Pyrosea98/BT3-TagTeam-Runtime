/* Round 134: Goku (GT) Traje 4 (mod_costume_r88.h). */
#include <stdio.h>
#include <string.h>
#include <stdlib.h>
#include "mod_costume_r88.h"
#include "mod_power_units.h"
static int bad;
static void check(const char *n, int ok) { printf("%s %s\n", ok ? "PASS" : "FAIL", n); bad += !ok; }
int main(void) {
    static const int f[] = {7, 8, 9, 10, 233};
    int i, c, ok = 1;
    for (i = 0; i < 5; i++) {
        if (r88_costume_count(f[i]) != 4 || r88_stat_costume(f[i], 3) != 2) ok = 0;
        for (c = 0; c < 3; c++) if (r88_stat_costume(f[i], c) != c || r134_gt_power(f[i], c)) ok = 0;
        if (!r88_form_allowed(7, 3, f[i])) ok = 0;
    }
    check("134A Goku (GT) has four Trajes in every form, the fourth is the third", ok);
    { /* the labels of Traje 3 on the disc */
        static const char *const t3[] = {"1.250M", "62.500M", "500.000M", "5B", "10B"};
        for (ok = 1, i = 0; i < 5; i++) {
            const char *own = r134_gt_power(f[i], 3);
            if (!own || PU_Parse(own, PU_BUnit(f[i], 3)) != 5 * PU_Parse(t3[i], PU_BUnit(f[i], 2)) || PU_Parse(own, PU_BUnit(f[i], 3)) <= 0) ok = 0;
        }
        check("134A five times Traje 3 in every form", ok);
    }
    check("134A no Golden Great Ape in the fourth, still there in the third", !r88_form_allowed(7, 3, 169) && !r88_form_allowed(9, 3, 169) && r88_form_allowed(9, 2, 169) && r88_form_allowed(9, 3, 10) && r88_form_allowed(10, 3, 233) && r88_costume_count(169) == -1);
    check("134A nobody else changes", r88_costume_count(6) == -1 && r88_costume_count(11) == -1 && r88_stat_costume(3, 3) == 3 && r88_costume_count(14) == 5 && r88_stat_costume(17, 5) == 4);
    return bad != 0;
}
