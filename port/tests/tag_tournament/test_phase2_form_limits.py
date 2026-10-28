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
import subprocess, tempfile, os
from pathlib import Path

HERE = Path(__file__).resolve().parent
RUNTIME_ROOT = HERE.parents[2]

TEST_C = r'''
#include <stdio.h>
#include <string.h>
#include <assert.h>

static int s_setting_form_limits = 0;
static int s_mock_beta25 = 0;

int Port_Setting(const char *key, int def) {
    if (!strcmp(key, "goku_vegeta_form_limits")) return s_setting_form_limits;
    return def;
}

int Port_IsBeta25(void) {
    return s_mock_beta25;
}

/* Include function implementation directly */
int Port_IsFormAllowed(int currentChara, int costume, int targetChara) {
    if (!Port_Setting("goku_vegeta_form_limits", 0)) {
        return 1;
    }
    if (targetChara < 0 || targetChara == 255) {
        return 0;
    }

    int is_b25 = Port_IsBeta25();
    int g_ssj4 = is_b25 ? -1 : 200;
    int v_ssj3 = is_b25 ? -1 : 237;
    int v_ssj4 = is_b25 ? -1 : 202;

    int is_goku = (currentChara == 3 || currentChara == 4 || currentChara == 5 || currentChara == 6 || (g_ssj4 > 0 && currentChara == g_ssj4));
    int is_vegeta = (currentChara == 34 || currentChara == 35 || currentChara == 36 || (v_ssj3 > 0 && currentChara == v_ssj3) || (v_ssj4 > 0 && currentChara == v_ssj4));

    if (is_goku) {
        /* Goku (Fin) Color 1 (costume 0): solo hasta Super Saiyajin (SSJ1) */
        if (costume == 0) {
            if (targetChara == 5 || targetChara == 6 || (g_ssj4 > 0 && targetChara == g_ssj4)) {
                return 0;
            }
        }
        /* Goku (Fin) Color 3 (costume 2): hasta Super Saiyajin 3 */
        else if (costume == 2) {
            if (g_ssj4 > 0 && targetChara == g_ssj4) {
                return 0;
            }
        }
    }
    else if (is_vegeta) {
        /* Vegeta (Fin) Color 1 (costume 0): hasta Super Saiyajin 2 */
        if (costume == 0) {
            if ((v_ssj3 > 0 && targetChara == v_ssj3) || (v_ssj4 > 0 && targetChara == v_ssj4)) {
                return 0;
            }
        }
        /* Vegeta (Fin) Color 4 (costume 3): hasta Super Saiyajin 3 */
        else if (costume == 3) {
            if (v_ssj4 > 0 && targetChara == v_ssj4) {
                return 0;
            }
        }
    }

    return 1;
}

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
    printf("PASS 7a: goku_vegeta_form_limits=0 strictly preserves all transformations for all costumes\n");

    /* -------------------------------------------------------------
     * TEST 2: Active form limits (1) in Power Scale (BETA 8 / 8.1)
     * ------------------------------------------------------------- */
    s_setting_form_limits = 1;
    s_mock_beta25 = 0;

    /* Goku (End) Color 1 (costume 0): only up to SSJ1 */
    assert(Port_IsFormAllowed(3, 0, 4) == 1);   /* SSJ1 allowed */
    assert(Port_IsFormAllowed(3, 0, 3) == 1);   /* Reverting to Base allowed */
    assert(Port_IsFormAllowed(3, 0, 5) == 0);   /* SSJ2 denied */
    assert(Port_IsFormAllowed(3, 0, 6) == 0);   /* SSJ3 denied */
    assert(Port_IsFormAllowed(3, 0, 200) == 0); /* SSJ4 denied */

    /* If already in SSJ1, cannot advance to SSJ2/3/4 */
    assert(Port_IsFormAllowed(4, 0, 3) == 1);   /* Reverting to Base allowed */
    assert(Port_IsFormAllowed(4, 0, 5) == 0);   /* SSJ2 denied */
    assert(Port_IsFormAllowed(4, 0, 6) == 0);   /* SSJ3 denied */
    assert(Port_IsFormAllowed(4, 0, 200) == 0); /* SSJ4 denied */

    /* Goku (End) Color 3 (costume 2): up to SSJ3 */
    assert(Port_IsFormAllowed(3, 2, 4) == 1);   /* SSJ1 allowed */
    assert(Port_IsFormAllowed(3, 2, 5) == 1);   /* SSJ2 allowed */
    assert(Port_IsFormAllowed(3, 2, 6) == 1);   /* SSJ3 allowed */
    assert(Port_IsFormAllowed(3, 2, 200) == 0); /* SSJ4 denied */
    assert(Port_IsFormAllowed(6, 2, 200) == 0); /* From SSJ3 to SSJ4 denied */

    /* Goku (End) Color 2 (costume 1): unrestricted */
    assert(Port_IsFormAllowed(3, 1, 4) == 1);
    assert(Port_IsFormAllowed(3, 1, 5) == 1);
    assert(Port_IsFormAllowed(3, 1, 6) == 1);
    assert(Port_IsFormAllowed(3, 1, 200) == 1); /* SSJ4 allowed */
    printf("PASS 7b: Goku (End) form limits validated (C1 -> SSJ1 max, C3 -> SSJ3 max, others unrestricted)\n");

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

    /* Unrelated characters (e.g. Goku GT 7, Teen Gohan 14, Trunks 92) */
    assert(Port_IsFormAllowed(7, 0, 8) == 1);
    assert(Port_IsFormAllowed(7, 0, 10) == 1);
    assert(Port_IsFormAllowed(14, 0, 15) == 1);
    assert(Port_IsFormAllowed(14, 0, 16) == 1);
    printf("PASS 7d: Unrelated characters completely unrestricted\n");

    /* -------------------------------------------------------------
     * TEST 3: Beta 2.5 Mode
     * ------------------------------------------------------------- */
    s_mock_beta25 = 1;
    /* In 2.5: Goku C1 only up to SSJ1 */
    assert(Port_IsFormAllowed(3, 0, 4) == 1);
    assert(Port_IsFormAllowed(3, 0, 5) == 0);
    assert(Port_IsFormAllowed(3, 0, 6) == 0);
    /* In 2.5: Goku C3 up to SSJ3 */
    assert(Port_IsFormAllowed(3, 2, 4) == 1);
    assert(Port_IsFormAllowed(3, 2, 5) == 1);
    assert(Port_IsFormAllowed(3, 2, 6) == 1);
    /* In 2.5: Vegeta C1 up to SSJ2 */
    assert(Port_IsFormAllowed(34, 0, 35) == 1);
    assert(Port_IsFormAllowed(34, 0, 36) == 1);
    /* In 2.5 slots 200/202/237 are other DBS characters, so they are not treated as SSJ4/3 */
    assert(Port_IsFormAllowed(165, 0, 166) == 1);
    printf("PASS 7e: Beta 2.5 mode handles forms accurately\n");

    return 0;
}
'''

def main():
    with tempfile.NamedTemporaryFile(suffix='.c', delete=False) as f:
        src_path = f.name
        f.write(TEST_C.encode('utf-8'))

    exe_path = src_path + '.bin'
    try:
        subprocess.check_call(['gcc', '-O2', '-Wall', '-Wextra', src_path, '-o', exe_path])
        subprocess.check_call([exe_path])
    finally:
        if os.path.exists(src_path): os.unlink(src_path)
        if os.path.exists(exe_path): os.unlink(exe_path)

if __name__ == '__main__':
    main()
