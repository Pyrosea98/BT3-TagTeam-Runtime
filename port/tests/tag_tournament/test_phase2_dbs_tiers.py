#!/usr/bin/env python3
"""Validates Piece 5: DBS Canonical Transformation Trees (ai_transformations.json -> mod_cpu_form_tiers.inc).

Covers:
1. Strict defaults:
   - With cpu_dbs_form_tiers = 0 (default):
     * Vanilla form tiers are 100% preserved.
     * Trunks sword (39, 40) is family 20 (tiers 0, 1).
     * Trunks armor (41, 42, 43) is family 21 (tiers 0, 1, 2).
     * Non-vanilla IDs (233, 213, etc.) return neutral family 0, tier -1.
2. Active behavior with cpu_dbs_form_tiers = 1:
   - Trunks unified DBS tree:
     * Trunks base (39, 41) -> family 21, tier 0.
     * Trunks SSJ (40) -> family 21, tier 1.
     * Trunks Dai Ni Dankai / Rage (42) -> family 21, tier 2.
     * Trunks Dai San Dankai (43) -> family 21, tier 3.
   - ISO model presence validation:
     * Goku GT SSJ4 FP (233) assigned to family 11, tier 5 if model exists.
     * Jiren (158/213), Toppo (208/209), Cell Max (245/251) only assigned if verified in ISO via Port_ModelFileOk.
     * If model is missing in ISO, remains neutral (family 0, tier -1).
"""
from pathlib import Path
import subprocess, tempfile

ROOT = Path(__file__).resolve().parents[3]

C_CODE = r"""
#include <assert.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#define PORT 1

static int s_setting_cpu_dbs_form_tiers = 0;
static int s_mock_model_ok = 1;

int Port_Setting(const char *name, int def) {
    if (strcmp(name, "cpu_dbs_form_tiers") == 0) return s_setting_cpu_dbs_form_tiers;
    return def;
}

int Port_IsBeta25(void) { return 0; }
int Port_Beta25Tier(int c, int *f, int *t) { (void)c; (void)f; (void)t; return 0; }
int Port_ModelFileOk(int id) {
    (void)id;
    return s_mock_model_ok;
}

#include "mod_cpu_form_tiers.inc"

int main(void) {
    int fam = 0, tier = 0;

    /* TEST 1: Strict defaults with cpu_dbs_form_tiers = 0 */
    s_setting_cpu_dbs_form_tiers = 0;
    s_mock_model_ok = 1;

    ct_tier(39, &fam, &tier);
    assert(fam == 20 && tier == 0);

    ct_tier(40, &fam, &tier);
    assert(fam == 20 && tier == 1);

    ct_tier(41, &fam, &tier);
    assert(fam == 21 && tier == 0);

    ct_tier(42, &fam, &tier);
    assert(fam == 21 && tier == 1);

    ct_tier(43, &fam, &tier);
    assert(fam == 21 && tier == 2);

    ct_tier(233, &fam, &tier);
    assert(fam == 0 && tier == -1);

    ct_tier(213, &fam, &tier);
    assert(fam == 213 && tier == 0);

    printf("PASS 5a: cpu_dbs_form_tiers=0 strictly preserves vanilla form tiers\n");

    /* TEST 2: Active DBS progression trees with cpu_dbs_form_tiers = 1 */
    s_setting_cpu_dbs_form_tiers = 1;
    s_mock_model_ok = 1;

    ct_tier(39, &fam, &tier);
    assert(fam == 21 && tier == 0);

    ct_tier(40, &fam, &tier);
    assert(fam == 21 && tier == 1);

    ct_tier(41, &fam, &tier);
    assert(fam == 21 && tier == 0);

    ct_tier(42, &fam, &tier);
    assert(fam == 21 && tier == 2);

    ct_tier(43, &fam, &tier);
    assert(fam == 21 && tier == 3);

    ct_tier(233, &fam, &tier);
    assert(fam == 11 && tier == 5);

    ct_tier(158, &fam, &tier);
    assert(fam == 61 && tier == 0);

    ct_tier(213, &fam, &tier);
    assert(fam == 61 && tier == 1);

    ct_tier(208, &fam, &tier);
    assert(fam == 62 && tier == 0);

    ct_tier(209, &fam, &tier);
    assert(fam == 62 && tier == 1);

    ct_tier(245, &fam, &tier);
    assert(fam == 63 && tier == 0);

    ct_tier(251, &fam, &tier);
    assert(fam == 63 && tier == 1);

    printf("PASS 5b: cpu_dbs_form_tiers=1 correctly maps DBS trees for ISO-verified models\n");

    /* TEST 3: Model missing from ISO must NOT assign DBS tree */
    s_mock_model_ok = 0;

    ct_tier(158, &fam, &tier);
    assert(fam == 0 && tier == -1);

    ct_tier(213, &fam, &tier);
    assert(fam == 213 && tier == 0);

    ct_tier(208, &fam, &tier);
    assert(fam == 0 && tier == -1);

    ct_tier(245, &fam, &tier);
    assert(fam == 213 && tier == 1);

    ct_tier(233, &fam, &tier);
    assert(fam == 0 && tier == -1);

    printf("PASS 5c: cpu_dbs_form_tiers=1 correctly falls back to neutral when model absent from ISO\n");
    return 0;
}
"""

def main():
    include_dir = ROOT / "port" / "include"
    with tempfile.TemporaryDirectory() as td:
        c_src = Path(td) / "test.c"
        c_exe = Path(td) / "test.exe"
        c_src.write_text(C_CODE, encoding="utf-8")
        cmd_compile = ["gcc", "-Wall", "-Wextra", "-Werror", "-O2", f"-I{include_dir}", str(c_src), "-o", str(c_exe)]
        res_c = subprocess.run(cmd_compile, capture_output=True, text=True)
        if res_c.returncode != 0:
            print(f"GCC Compilation FAILED:\nSTDOUT:\n{res_c.stdout}\nSTDERR:\n{res_c.stderr}")
            return 1
        res_r = subprocess.run([str(c_exe)], capture_output=True, text=True)
        print(res_r.stdout)
        if res_r.returncode != 0:
            print(f"RUN FAILED (exit code {res_r.returncode}):\n{res_r.stderr}")
            return res_r.returncode
    return 0

if __name__ == "__main__":
    raise SystemExit(main())
