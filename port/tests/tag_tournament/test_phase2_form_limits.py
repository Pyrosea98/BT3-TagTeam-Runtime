#!/usr/bin/env python3
"""Unit tests for Goku/Vegeta (End) transformation limits by starting costume.

Verifies:
1. Strict defaults with goku_vegeta_form_limits = 0 (unmodified vanilla behavior).
2. Active form limits with goku_vegeta_form_limits = 1:
   - Goku (End) Color 1 (costume 0): only up to SSJ1 (SSJ2, SSJ3, SSJ4 denied).
   - Goku (End) Color 3 (costume 2): up to SSJ3 (SSJ4 denied).
   - Goku (End) other colors (e.g. costume 1): unrestricted (SSJ4 allowed).
   - Vegeta (End) Color 1 (costume 0): up to SSJ2 (SSJ3, SSJ4 denied).
   - Vegeta (End) Color 4 (costume 3): up to SSJ3 (SSJ4 denied).
   - Vegeta (End) other colors (e.g. costume 1): unrestricted (SSJ4 allowed).
   - Other characters: completely unaffected.
3. Proper handling in Beta 2.5 mode.
"""
import os
import subprocess, tempfile, os
from pathlib import Path

HERE = Path(__file__).resolve().parent
RUNTIME_ROOT = HERE.parents[2]

TEST_C = r'''
#include <stdio.h>
#include <string.h>
#include <assert.h>
#include "mod_r135_roster.h"

static int s_setting_form_limits = 0;
static int s_mock_beta25 = 0;

int Port_Setting(const char *key, int def) {
    if (!strcmp(key, "goku_vegeta_form_limits")) return s_setting_form_limits;
    return def;
}

int Port_IsBeta25(void) {
    return s_mock_beta25;
}
static int b25_vegeta_ultra_ego(int chara) { return chara == 299; }
int Port_Beta25Tier(int chara, int *family, int *tier) {
    if (chara == 201) { *family = 1001; *tier = 5; return 1; }
    if (chara == 299) { *family = 1001; *tier = 6; return 1; }
    return 0;
}
int Port_Beta25HasCostume(int chara, int costume) {
    return !(chara == 185 && costume >= 2) && !(chara == 239 && costume >= 1);
}
int Port_IsFormExhausted(int targetChara) {
    (void)targetChara;
    return 0;
}

static int s_r120_serious = 1;
int Port_R120SeriousAllowed(void) { /* round 120: Saitama's Modo Serio gate (mod_r120_saitama_shaggy.inc) */
    return s_r120_serious;
}
/* The real Port_IsFormAllowed, taken from port/src/plat_fighters.c by main(). */
@FORM_ALLOWED@

int main(void) {
    /* -------------------------------------------------------------
     * TEST 1: Default setting (0) preserves vanilla parity 100%
     * ------------------------------------------------------------- */
    s_setting_form_limits = 0;
    s_mock_beta25 = 0;

    /* Goku costume 0 */
    assert(Port_IsFormAllowed(3, 0, 4) == 1);
    assert(Port_IsFormAllowed(3, 0, 5) == 1);
    assert(Port_IsFormAllowed(3, 0, 6) == 1);
    assert(Port_IsFormAllowed(3, 0, 200) == 1);

    /* Vegeta costume 0 */
    assert(Port_IsFormAllowed(34, 0, 35) == 1);
    assert(Port_IsFormAllowed(34, 0, 36) == 1);
    assert(Port_IsFormAllowed(34, 0, 237) == 1);
    assert(Port_IsFormAllowed(34, 0, 202) == 1);
    /* Gohan Adult with limits 0 allows SSJ4 */
    assert(Port_IsFormAllowed(17, 0, 250) == 1);
    assert(Port_IsFormAllowed(21, 0, 250) == 1);
    /* Vegetto and Gogeta with limits 0 allow SSJ4 */
    assert(Port_IsFormAllowed(51, 0, 59) == 1);
    assert(Port_IsFormAllowed(51, 0, 223) == 1);
    assert(Port_IsFormAllowed(53, 0, 54) == 1);
    /* Broly with limits 0 allows SSJ3 and SSJ4 */
    assert(Port_IsFormAllowed(133, 0, 248) == 1);
    assert(Port_IsFormAllowed(248, 0, 217) == 1);
    printf("PASS 7a: goku_vegeta_form_limits=0 strictly preserves all transformations for all costumes\n");

    /* -------------------------------------------------------------
     * TEST 2: Active form limits (1) in Power Scale (BETA 8 / 8.1)
     * ------------------------------------------------------------- */
    s_setting_form_limits = 1;
    s_mock_beta25 = 0;

    /* Goku (End) Color 1 (costume 0): up to SSJ3 (SSJ4 and SSJ God denied) */
    assert(Port_IsFormAllowed(3, 0, 4) == 1);   /* SSJ1 allowed */
    assert(Port_IsFormAllowed(3, 0, 5) == 1);   /* SSJ2 allowed */
    assert(Port_IsFormAllowed(3, 0, 6) == 1);   /* SSJ3 allowed */
    assert(Port_IsFormAllowed(3, 0, 200) == 0); /* SSJ4 denied */
    assert(Port_IsFormAllowed(3, 0, 57) == 0);  /* SSJ God denied */
    assert(Port_IsFormAllowed(3, 0, 3) == 1);   /* Reverting to Base allowed */

    /* Advancing from SSJ1 to SSJ2/SSJ3 allowed, SSJ4/God denied */
    assert(Port_IsFormAllowed(4, 0, 5) == 1);   /* SSJ2 allowed */
    assert(Port_IsFormAllowed(4, 0, 6) == 1);   /* SSJ3 allowed */
    assert(Port_IsFormAllowed(4, 0, 200) == 0); /* SSJ4 denied */
    assert(Port_IsFormAllowed(4, 0, 57) == 0);  /* SSJ God denied */
    /* round 120: Saitama (825) -> Modo Serio (826) only when the gate opens; never back */
    s_r120_serious = 0; assert(Port_IsFormAllowed(825, 0, 826) == 0);
    s_r120_serious = 1; assert(Port_IsFormAllowed(825, 0, 826) == 1);
    assert(Port_IsFormAllowed(826, 0, 825) == 0);
    assert(Port_IsFormAllowed(5, 0, 6) == 1);   /* From SSJ2 to SSJ3 allowed */
    assert(Port_IsFormAllowed(5, 0, 200) == 0); /* From SSJ2 to SSJ4 denied */
    assert(Port_IsFormAllowed(5, 0, 57) == 0);  /* From SSJ2 to SSJ God denied */
    assert(Port_IsFormAllowed(6, 0, 200) == 0); /* From SSJ3 to SSJ4 denied */
    assert(Port_IsFormAllowed(6, 0, 57) == 0);  /* From SSJ3 to SSJ God denied */

    /* Goku (End) Color 3 (costume 2): up to SSJ3 (SSJ4 and SSJ God denied) */
    assert(Port_IsFormAllowed(3, 2, 4) == 1);   /* SSJ1 allowed */
    assert(Port_IsFormAllowed(3, 2, 5) == 1);   /* SSJ2 allowed */
    assert(Port_IsFormAllowed(3, 2, 6) == 1);   /* SSJ3 allowed */
    assert(Port_IsFormAllowed(3, 2, 200) == 0); /* SSJ4 denied */
    assert(Port_IsFormAllowed(3, 2, 57) == 0);  /* SSJ God denied */
    assert(Port_IsFormAllowed(5, 2, 57) == 0);  /* From SSJ2 to SSJ God denied */
    assert(Port_IsFormAllowed(6, 2, 200) == 0); /* From SSJ3 to SSJ4 denied */
    assert(Port_IsFormAllowed(6, 2, 57) == 0);  /* From SSJ3 to SSJ God denied */

    /* Goku (End) Color 2 (costume 1): unrestricted */
    assert(Port_IsFormAllowed(3, 1, 4) == 1);
    assert(Port_IsFormAllowed(3, 1, 5) == 1);
    assert(Port_IsFormAllowed(3, 1, 6) == 1);
    assert(Port_IsFormAllowed(3, 1, 200) == 1); /* SSJ4 allowed */
    assert(Port_IsFormAllowed(5, 1, 57) == 1);  /* SSJ God allowed */
    assert(Port_IsFormAllowed(6, 1, 57) == 1);  /* SSJ God allowed */
    printf("PASS 7b: Goku (End) form limits validated (C1 & C3 -> SSJ3 max, no SSJ4/God, others unrestricted)\n");

    /* Vegeta (End) Color 1 (costume 0): up to SSJ2 */
    assert(Port_IsFormAllowed(34, 0, 35) == 1);  /* SSJ1 allowed */
    assert(Port_IsFormAllowed(34, 0, 36) == 1);  /* SSJ2 allowed */
    assert(Port_IsFormAllowed(34, 0, 237) == 0); /* SSJ3 denied */
    assert(Port_IsFormAllowed(34, 0, 202) == 0); /* SSJ4 denied */
    assert(Port_IsFormAllowed(36, 0, 237) == 0); /* From SSJ2 to SSJ3 denied */
    assert(Port_IsFormAllowed(36, 0, 202) == 0); /* From SSJ2 to SSJ4 denied */

    /* Vegeta (End) Color 4 (costume 3): up to SSJ3 */
    assert(Port_IsFormAllowed(34, 3, 35) == 1);  /* SSJ1 allowed */
    assert(Port_IsFormAllowed(34, 3, 36) == 1);  /* SSJ2 allowed */
    assert(Port_IsFormAllowed(34, 3, 237) == 1); /* SSJ3 allowed */
    assert(Port_IsFormAllowed(34, 3, 202) == 0); /* SSJ4 denied */
    assert(Port_IsFormAllowed(237, 3, 202) == 0);/* From SSJ3 to SSJ4 denied */

    /* Vegeta (End) Color 2 (costume 1): unrestricted */
    assert(Port_IsFormAllowed(34, 1, 35) == 1);
    assert(Port_IsFormAllowed(34, 1, 36) == 1);
    assert(Port_IsFormAllowed(34, 1, 237) == 1);
    assert(Port_IsFormAllowed(34, 1, 202) == 1); /* SSJ4 allowed */
    printf("PASS 7c: Vegeta (End) form limits validated (C1 -> SSJ2 max, C4 -> SSJ3 max, others unrestricted)\n");

    /* Gohan (Adult): Definitivo (21) is top form; SSJ4 (250) denied */
    assert(Port_IsFormAllowed(17, 0, 18) == 1);   /* SSJ1 allowed */
    assert(Port_IsFormAllowed(17, 0, 19) == 1);   /* SSJ2 allowed */
    assert(Port_IsFormAllowed(17, 0, 21) == 1);   /* Definitivo allowed */
    assert(Port_IsFormAllowed(17, 0, 250) == 0);  /* SSJ4 denied */
    assert(Port_IsFormAllowed(18, 0, 250) == 0);  /* SSJ4 denied */
    assert(Port_IsFormAllowed(19, 0, 250) == 0);  /* SSJ4 denied */
    assert(Port_IsFormAllowed(21, 0, 250) == 0);  /* From Definitivo to SSJ4 denied */
    assert(Port_IsFormAllowed(21, 0, 246) == 0);  /* Any form > 21 denied */
    assert(Port_IsFormAllowed(21, 0, 17) == 1);   /* Reverting to Base allowed */
    printf("PASS 7g: Gohan (Adult) form limits validated (Definitivo max, SSJ4 denied)\n");

    /* Vegetto Color 1 (costume 0): Base -> SSJ1 allowed, SSJ4 denied (59 en Beta 8) */
    assert(Port_IsFormAllowed(51, 0, 52) == 1);   /* Super Vegetto allowed */
    assert(Port_IsFormAllowed(51, 0, 59) == 0);   /* SSJ4 (59) denied in Color 1 */
    assert(Port_IsFormAllowed(52, 0, 59) == 0);   /* From SSJ1 to SSJ4 denied in Color 1 */
    assert(Port_IsFormAllowed(166, 0, 59) == 0);  /* From SSJ2 to SSJ4 denied in Color 1 */
    assert(Port_IsFormAllowed(149, 0, 59) == 0);  /* From SSJ3 to SSJ4 denied in Color 1 */
    assert(Port_IsFormAllowed(51, 0, 223) == 0);
    /* Vegetto Color 2 (costume 1): SSJ4 allowed */
    assert(Port_IsFormAllowed(51, 1, 59) == 1);
    assert(Port_IsFormAllowed(149, 1, 59) == 1);
    assert(Port_IsFormAllowed(51, 1, 223) == 1);
    assert(Port_IsFormAllowed(52, 1, 223) == 1);
    printf("PASS 7h: Vegetto form limits validated (Color 1 no SSJ4, Color 2 allowed)\n");

    /* Gogeta Color 1 (costume 0): Super Gogeta -> Gogeta SSJ4 denied */
    assert(Port_IsFormAllowed(53, 0, 54) == 0);   /* SSJ4 denied in Color 1 */
    assert(Port_IsFormAllowed(172, 0, 54) == 0);  /* From SSJ3 to SSJ4 denied in Color 1 */
    assert(Port_IsFormAllowed(249, 0, 54) == 0);  /* From SSJ2 to SSJ4 denied in Color 1 */
    assert(Port_IsFormAllowed(53, 0, 230) == 0);  /* SSJ4 denied in Color 1 */
    /* Gogeta Color 2 (costume 1): SSJ4 allowed */
    assert(Port_IsFormAllowed(53, 1, 54) == 1);
    assert(Port_IsFormAllowed(172, 1, 54) == 1);
    assert(Port_IsFormAllowed(53, 1, 230) == 1);
    printf("PASS 7i: Gogeta form limits validated (Color 1 no SSJ4, Color 2 allowed)\n");

    /* Broly: up to LSSJ (133), no SSJ3 (248) nor SSJ4 (217). SSJ3 cannot rank up to SSJ4 */
    assert(Port_IsFormAllowed(131, 0, 132) == 1); /* Broly Base -> SSJ allowed */
    assert(Port_IsFormAllowed(131, 0, 133) == 1); /* Broly Base -> LSSJ allowed */
    assert(Port_IsFormAllowed(132, 0, 133) == 1); /* Broly SSJ -> LSSJ allowed */
    assert(Port_IsFormAllowed(131, 0, 248) == 0); /* Broly Base -> SSJ3 denied */
    assert(Port_IsFormAllowed(133, 0, 248) == 0); /* Broly LSSJ -> SSJ3 denied */
    assert(Port_IsFormAllowed(133, 0, 217) == 0); /* Broly LSSJ -> SSJ4 denied */
    assert(Port_IsFormAllowed(248, 0, 217) == 0); /* Broly SSJ3 -> SSJ4 denied */
    assert(Port_IsFormAllowed(133, 1, 248) == 0); /* Denied in all costumes */
    assert(Port_IsFormAllowed(248, 1, 217) == 0); /* Denied in all costumes */
    printf("PASS 7j: Broly form limits validated (LSSJ max, SSJ3 & SSJ4 denied/no rank up)\n");

    /* Unrelated characters (e.g. Goku GT 7, Teen Gohan 14, Trunks 92) */
    assert(Port_IsFormAllowed(7, 0, 8) == 1);
    assert(Port_IsFormAllowed(7, 0, 10) == 1);
    assert(Port_IsFormAllowed(14, 0, 15) == 1);
    assert(Port_IsFormAllowed(14, 0, 16) == 1);
    printf("PASS 7d: Unrelated characters completely unrestricted\n");
    for (int b = 112; b <= 117; b++)
        for (int f = 112; f <= 117; f++)
            if (b != f) assert(Port_IsFormAllowed(b, 0, f) == 0);
    printf("PASS 7f: no Majin Buu transforms\n");

    /* -------------------------------------------------------------
     * TEST 3: Beta 2.5 Mode
     * ------------------------------------------------------------- */
    s_mock_beta25 = 1;
    /* The 2.5 keeps every form, even with the setting on. */
    assert(Port_IsFormAllowed(3, 0, 5) == 1);
    assert(Port_IsFormAllowed(3, 0, 6) == 1);
    assert(Port_IsFormAllowed(34, 0, 36) == 1);
    assert(Port_IsFormAllowed(34, 3, 36) == 1);
    assert(Port_IsFormAllowed(165, 0, 166) == 1);
    assert(Port_IsFormAllowed(114, 0, 115) == 0); /* no Buu transforms in the 2.5, always */
    assert(Port_IsFormAllowed(201, 0, 299) == 0); /* nothing past Blue Evolution */
    assert(Port_IsFormAllowed(94, 0, 95) == 1);
    assert(Port_IsFormAllowed(95, 0, 185) == 0);
    assert(Port_IsFormAllowed(95, 1, 185) == 0);
    assert(Port_IsFormAllowed(95, 2, 185) == 1); /* color 3 -> Golden color 1 */
    assert(Port_IsFormAllowed(94, 2, 185) == 1);
    assert(Port_IsFormAllowed(93, 2, 185) == 0);
    assert(Port_IsFormAllowed(185, 2, 239) == 0);
    assert(Port_IsFormAllowed(185, 3, 239) == 0); /* Black has only color 1 */
    /* Vegetto and Gogeta limits in 2.5 when setting is 1 */
    assert(Port_IsFormAllowed(51, 0, 237) == 0); /* Vegetto C1 no SSJ4 in 2.5 */
    assert(Port_IsFormAllowed(53, 0, 54) == 0);  /* Gogeta C1 no SSJ4 in 2.5 */
    assert(Port_IsFormAllowed(51, 1, 237) == 1); /* Vegetto C2 allowed */
    assert(Port_IsFormAllowed(53, 1, 54) == 1);  /* Gogeta C2 allowed */

    /* Gohan (Adulto) in Beta 2.5: Definitivo (21) is max, Beast (246) denied in all costumes and settings */
    assert(Port_IsFormAllowed(17, 0, 18) == 1);   /* SSJ1 allowed */
    assert(Port_IsFormAllowed(17, 0, 19) == 1);   /* SSJ2 allowed */
    assert(Port_IsFormAllowed(17, 0, 21) == 1);   /* Definitivo allowed */
    assert(Port_IsFormAllowed(17, 0, 246) == 0);  /* Beast denied */
    assert(Port_IsFormAllowed(18, 0, 246) == 0);  /* Beast denied */
    assert(Port_IsFormAllowed(19, 0, 246) == 0);  /* Beast denied */
    assert(Port_IsFormAllowed(21, 0, 246) == 0);  /* Beast denied from Definitivo */
    assert(Port_IsFormAllowed(21, 1, 246) == 0);  /* Beast denied in other costumes */
    assert(Port_IsFormAllowed(246, 0, 246) == 1); /* Standalone Beast Gohan in roster is allowed */
    s_setting_form_limits = 0;
    assert(Port_IsFormAllowed(112, 0, 113) == 0);
    assert(Port_IsFormAllowed(51, 0, 237) == 1); /* Allowed when setting is 0 */
    assert(Port_IsFormAllowed(53, 0, 54) == 1);  /* Allowed when setting is 0 */
    assert(Port_IsFormAllowed(3, 0, 6) == 1);
    printf("PASS 7e: Beta 2.5 keeps every form\n");

    return 0;
}
'''

def main():
    with tempfile.NamedTemporaryFile(suffix='.c', delete=False) as f:
        src_path = f.name
        real = (RUNTIME_ROOT / 'port/src/plat_fighters.c').read_text(encoding='utf-8').replace('\r\n', '\n')
        start = real.index('int Port_IsFormAllowed(int currentChara, int costume, int targetChara) {')
        body = real[start:real.index('\n}\n', start) + 3]
        f.write(TEST_C.replace('@FORM_ALLOWED@', body).encode('utf-8'))

    exe_path = src_path + '.bin'
    try:
        subprocess.check_call(['gcc', '-O2', '-Wall', '-Wextra', '-Wno-unused-function', '-I', os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..', 'include'), src_path, '-o', exe_path])
        subprocess.check_call([exe_path])
    finally:
        if os.path.exists(src_path): os.unlink(src_path)
        if os.path.exists(exe_path): os.unlink(exe_path)

if __name__ == '__main__':
    main()
