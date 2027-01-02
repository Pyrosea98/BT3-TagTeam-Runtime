/* Round 142: Vegeta (GT) Trajes 4 to 6 (mod_costume_r88.h) and who fuses with whom. */
#include <stdio.h>
#include <string.h>
#include "mod_costume_r88.h"
#include "mod_power_units.h"
static int bad;
static void check(const char *n, int ok) { printf("%s %s\n", ok ? "PASS" : "FAIL", n); bad += !ok; }
int main(void) {
    static const int v[] = {122, 240, 236, 733, 38, 749}, goku[] = {7, 8, 9, 10};
    static const int twin[] = {7, 8, -1, 9, 10, 233}, dance[] = {110, 53, -1, 172, 54, 54}, ear[] = {215, 220, -1, 222, 223, 223};
    int i, j, c, g, ok = 1;
    for (i = 0; i < 6; i++) {
        if (r88_costume_count(v[i]) != 6) ok = 0;
        for (c = 0; c < 6; c++) {
            if (r88_stat_costume(v[i], c) != (c < 3 ? c : 1)) ok = 0;
            if ((r134_gt_power(v[i], c) != 0) != (c == 5)) ok = 0;
            for (j = 0; j < 6; j++) if (r88_form_allowed(v[i], c, v[j]) != ((v[j] != 733 && v[j] != 749) || c >= 3)) ok = 0;
            if (r88_form_allowed(v[i], c, 169) != (c < 3)) ok = 0;
        }
    }
    check("142A Vegeta (GT): Trajes 4 to 6 are Traje 2 with the SSJ3 and the SSJ4 Full Power; 1 to 3 do not change", ok);
    for (ok = 1, i = 0; i < 6; i++) if (twin[i] >= 0) {
        const char *a = r134_gt_power(v[i], 5), *b = r134_gt_power(twin[i], 3);
        if (!a || !b || strcmp(a, b)) ok = 0;
    }
    if (PU_Parse(r134_gt_power(236, 5), PU_BUnit(236, 5)) != 2 * PU_Parse(r134_gt_power(240, 5), PU_BUnit(240, 5))) ok = 0;
    check("142A Traje 6 has the power of Goku (GT) Traje 4 in every form", ok);
    for (ok = 1, i = 0; i < 6; i++) if (twin[i] >= 0) for (c = 0; c < 6; c++) for (g = 0; g < 4; g++) for (j = 0; j < 2; j++) {
        int res = j ? ear[i] : dance[i], a = r142_fusion_ok(v[i], c, twin[i], g, res), b = r142_fusion_ok(twin[i], g, v[i], c, res);
        int want = c == 4 ? g < 3 : c == 5 ? g == 3 : c < 2 ? -1 : 0;
        if (want >= 0 && (a != want || b != want)) ok = 0;
        if (want < 0 && g >= 2 && (!a || !b)) ok = 0;
    }
    check("142B Traje 4 with nobody, Traje 5 with Goku (GT) 1 to 3, Traje 6 with his Traje 4; whoever starts", ok);
    ok = !r142_fusion_ok(122, 0, 7, 0, 215) && !r142_fusion_ok(7, 1, 122, 1, 215) && !r142_fusion_ok(7, 0, 122, 0, 110) &&
         r142_fusion_ok(122, 0, 7, 0, 110) && r142_fusion_ok(38, 1, 10, 0, 223) && r142_fusion_ok(233, 0, 38, 0, 54);
    check("142B Trajes 1 and 2 keep their rules", ok);
    for (ok = 1, i = 0; i < 4; i++) for (c = 0; c < 4; c++) if (!r142_fusion_ok(goku[i], c, 34, 3, 51)) ok = 0;
    if (!r142_fusion_ok(3, 2, 21, 3, 214) || r142_fusion_ok(122, 5, 3, 0, 51) || r142_fusion_ok(3, 0, 122, 3, 51)) ok = 0;
    check("142B nobody else changes, and the new Trajes fuse with no other fighter", ok);
    return bad != 0;
}
