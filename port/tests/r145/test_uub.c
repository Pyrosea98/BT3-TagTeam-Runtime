/* Round 145: Uub (U.18) from DB Multiverse: base x2..x50, Maximo Kaioken x50..x100, Kaioken Trascendido up to x200. The Kaioken
   functions are cut out of mod_exhaustion_native.inc by run_uub.sh (uub_cut.inc), so the test reads the code the game runs. */
#include <stdio.h>
#include <string.h>
#include "mod_super_exp.h"
static int bad;
static void check(const char *n, int ok) { printf("%s %s\n", ok ? "PASS" : "FAIL", n); bad += !ok; }
int Port_IsBeta25(void) { return 0; }
int Port_Setting(const char *n, int d) { (void)n; return d; }
const char *Port_CharaName(int c) { const SuperExpCharInfo *s = sx_find(c); return s ? s->name : "Uub (U.18) Maximo Kaioken"; }
#include "uub_cut.inc"
int main(void) {
    const SuperExpCharInfo *u = sx_find(807);
    const int *st; int n, nom, r;
    check("145E the form exists, with its owner, its power and four Trajes", u && !strcmp(u->name, "Uub (U.18) Kaioken Trascendido") && !strcmp(u->power, "200MM") && u->owner == 463 && u->costumes == 4);
    check("145E reached from the base and from the Maximo Kaioken, and back", r26_resolve(463, 226) == 807 && r26_resolve(464, 226) == 807 && r26_resolve(807, 226) == 464 && r26_resolve(807, 227) == 463);
    nom = kk_form_range(464, 0, &st, &n);
    check("145E Maximo Kaioken: x50..x100", nom == 100 && st[0] == 50 && st[n - 1] == 100);
    nom = kk_form_range(807, 3, &st, &n);
    check("145E Kaioken Trascendido: x120, x150, x200", nom == 200 && n == 3 && st[0] == 120 && st[2] == 200);
    check("145E its top steps open as he falls", kk_form_gate(807, 120) > 100 && kk_form_gate(807, 150) == 75 && kk_form_gate(807, 200) == 40 && kk_form_gate(455, 100) > 100);
    check("145E harder, faster and frailer", uub_passive(807, 4) > 1.2f && uub_passive(807, 8) > 1.f && uub_passive(807, 7) > 1.f && uub_passive(464, 7) == 1.f && uub_passive(455, 4) == 1.f);
    check("145E his body mends itself, not in the Trascendido", small_regen_rate100(463) == 15 && small_regen_rate100(464) == 15 && small_regen_rate100(807) == 0);
    for (r = 0; r < 14; r++) if (kKkSteps[r] == 50) break;
    check("145E the base stops at x50", Port_KaiokenCap(463, 0) == 50 && r < 14);
    return bad != 0;
}
