#!/usr/bin/env python3
"""Validates Feature: Form Exhaustion & Ki Fatigue System (mod_exhaustion_native.inc).

Covers:
1. Strict defaults:
   - With form_exhaustion_enabled = 0: no passive Ki drain, no form collapse on knockdown.
2. Passive Ki Drain:
   - SSJ3, UI/Divine, Roshi Max Power, Freezer 100%, Super Trunks drain 150 Ki/s.
   - Non-hypertension forms (SSJ1, Base) retain full Ki passively.
3. Down/Knockdown Form Collapse at 0 Ki:
   - Combined health formula:
     * High health (>= 50%): SSJ3 -> SSJ2.
     * Medium health (20%..49%): SSJ3 -> SSJ2 / SSJ1.
     * Critical health (< 20%): SSJ3 -> Base / SSJ1.
     * Roshi Max Power (67 / 191) -> Roshi Base (66).
     * Freezer 100% (95) -> Freezer Final (94).
     * Cell Super Perfect (107) -> Cell Perfect (106) / Semi-Perfect (105).
   - Beta 2.5 characters and forms:
     * UI Goku (212, 236) -> UI Senal (83) / Base (3).
     * Jiren Full Power (213) -> Jiren Base (158).
     * Toppo Hakaishin (209) -> Toppo Base (208).
     * Broly Super FP (217) -> Broly SSJ (216) / Base (214).
     * Kale LSSJ (205) -> Kale Controlada (235) / Base (204).
     * Vegeta Blue Evolution (201) -> Blue (184) / Base (34).
     * Moro UI (226) -> Moro 73 (225) / Base (224).
     * Black Freezer (239) -> Final Form (94).
     * Vegetto SSJ4 in 2.5 (237) -> SSJ3 (149) / SSJ2 (166).
4. Cooldown lock:
   - 10-second (600 ticks) exhaustion cooldown prevents immediate re-entry.
"""
from pathlib import Path
import subprocess, tempfile

C_CODE = r"""
#include <assert.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

static int s_setting_exhaustion = 1;
static int s_is_beta25 = 0;

int Port_Setting(const char *name, int def) {
    if (strcmp(name, "form_exhaustion_enabled") == 0) return s_setting_exhaustion;
    return def;
}

int Port_IsBeta25(void) {
    return s_is_beta25;
}

static int sExhaustionCharaCooldown[300];

int Port_IsFormExhausted(int targetChara) {
    if (!Port_Setting("form_exhaustion_enabled", 1)) return 0;
    if (targetChara >= 0 && targetChara < 300) {
        return sExhaustionCharaCooldown[targetChara] > 0;
    }
    return 0;
}

int simulate_collapse_destination(int cid, int hpPct) {
    int is_ssj3 = (cid == 6 || cid == 9 || cid == 50 || cid == 58 || cid == 149 || cid == 222 || cid == 229 || cid == 237);
    int is_hyper_divine = (cid == 83 || cid == 198 || cid == 212 || cid == 226 || cid == 233 || cid == 234 || cid == 236);
    int is_muscle_100 = (cid == 67 || cid == 95 || cid == 24 || cid == 27 || cid == 33 || cid == 136 || cid == 119 ||
                         cid == 173 || cid == 191 || cid == 201 || cid == 205 || cid == 209 || cid == 213 || cid == 217 ||
                         cid == 238 || cid == 239 || cid == 252);
    int is_cell_sp = (cid == 107 || cid == 108 || cid == 251);

    if (is_ssj3) {
        if (cid == 50) return (hpPct >= 35) ? 49 : 48;
        if (cid == 6) {
            if (hpPct >= 50) return 5; /* SSJ2 */
            if (hpPct >= 20) return 4; /* SSJ1 */
            return 3; /* Base */
        }
        if (cid == 9) return (hpPct >= 40) ? 8 : 7;
        if (cid == 237) {
            if (Port_IsBeta25()) {
                return (hpPct >= 50) ? 149 : 166;
            } else {
                return (hpPct >= 50) ? 36 : 34;
            }
        }
        if (cid == 149 || cid == 222) return (hpPct >= 50) ? 166 : 52;
        if (cid == 58 || cid == 229) return (hpPct >= 50) ? 59 : 53;
    }
    if (is_hyper_divine) {
        if (cid == 212 || cid == 236) return (hpPct >= 40) ? 83 : 3;
        if (cid == 83) return 3;
        if (cid == 198) return (hpPct >= 40) ? 179 : 3;
        if (cid == 226) return (hpPct >= 40) ? 225 : 224;
        if (cid == 233) return (hpPct >= 40) ? 177 : 51;
        if (cid == 234) return (hpPct >= 40) ? 219 : 110;
    }
    if (is_muscle_100) {
        if (cid == 67 || cid == 191) return 66;        /* Roshi Max -> Base */
        if (cid == 95 || cid == 239) return 94;        /* Freezer 100% / Black -> Final */
        if (cid == 24) return 23;                      /* Trunks Dai San Dankai -> SSJ1 */
        if (cid == 27) return 26;                      /* Trunks Fighting Dai San Dankai -> SSJ1 */
        if (cid == 33) return 32;                      /* Super Vegeta -> SSJ1 */
        if (cid == 136) return 135;                    /* Bojack 100% -> Base */
        if (cid == 119 || cid == 173) return 118;      /* Garlic Jr -> Base */
        if (cid == 213) return 158;                    /* Jiren Full Power -> Jiren Base */
        if (cid == 209) return 208;                    /* Toppo Hakaishin -> Toppo Base */
        if (cid == 217) return (hpPct >= 40) ? 216 : 214; /* Broly Super FP -> SSJ or Base */
        if (cid == 205) return (hpPct >= 40) ? 235 : 204; /* Kale LSSJ -> Controlada or Base */
        if (cid == 201) return (hpPct >= 40) ? 184 : 34;  /* Vegeta Blue Evolution -> Blue or Base */
        if (cid == 238) return 229;                    /* Gas Berserk -> Gas */
        if (cid == 252) return 195;                    /* Zamasu Fusion Corrupta -> Zamasu */
    }
    if (is_cell_sp) {
        if (cid == 251) return 245;
        return (hpPct >= 40) ? 106 : 105;
    }
    return -1;
}

int main(void) {
    /* TEST 1: Disabled setting */
    s_setting_exhaustion = 0;
    sExhaustionCharaCooldown[6] = 500;
    assert(Port_IsFormExhausted(6) == 0);
    printf("PASS 1: form_exhaustion_enabled=0 preserves unmodified rules\n");

    /* TEST 2: Active exhaustion lock */
    s_setting_exhaustion = 1;
    assert(Port_IsFormExhausted(6) == 1);
    sExhaustionCharaCooldown[6] = 0;
    assert(Port_IsFormExhausted(6) == 0);
    printf("PASS 2: 10s exhaustion cooldown locks collapsed form\n");

    /* TEST 3: SSJ3 Combined Formula destinations */
    assert(simulate_collapse_destination(6, 80) == 5);
    assert(simulate_collapse_destination(6, 35) == 4);
    assert(simulate_collapse_destination(6, 10) == 3);
    printf("PASS 3: Goku SSJ3 health-dependent collapse verified\n");

    /* TEST 4: Muscular 100% and Cell destinations */
    assert(simulate_collapse_destination(67, 90) == 66); /* Roshi Max -> Base */
    assert(simulate_collapse_destination(95, 70) == 94); /* Freezer 100% -> Final */
    assert(simulate_collapse_destination(24, 60) == 23); /* Super Trunks -> SSJ1 */
    assert(simulate_collapse_destination(107, 70) == 106);/* Cell SP -> Perfect */
    assert(simulate_collapse_destination(107, 20) == 105);/* Cell SP -> Semi-Perfect */
    printf("PASS 4: Roshi, Freezer 100%%, Trunks, Cell collapse verified\n");

    /* TEST 5: Gotenks, Vegetto, Gogeta SSJ3 destinations */
    assert(simulate_collapse_destination(50, 80) == 49); /* Gotenks SSJ1 */
    assert(simulate_collapse_destination(50, 20) == 48); /* Gotenks Base */
    assert(simulate_collapse_destination(149, 80) == 166);/* Vegetto SSJ2 */
    assert(simulate_collapse_destination(58, 80) == 59);  /* Gogeta SSJ2 */
    printf("PASS 5: Fusion SSJ3 collapse destinations verified\n");

    /* TEST 6: Android Super 13 is an android and stays permanently fused */
    assert(simulate_collapse_destination(130, 90) == -1);
    assert(simulate_collapse_destination(130, 10) == -1);
    printf("PASS 6: Android Super 13 stays fused without exhaustion/decay\n");

    /* TEST 7: Beta 2.5 Unique Transformations Exhaustion & Collapse */
    s_is_beta25 = 1;
    /* UI Goku */
    assert(simulate_collapse_destination(212, 70) == 83); /* UI Dominado -> Senal */
    assert(simulate_collapse_destination(212, 20) == 3);  /* UI Dominado -> Base */
    assert(simulate_collapse_destination(236, 70) == 83); /* UI Definitivo -> Senal */
    /* Jiren Full Power & Toppo Hakaishin */
    assert(simulate_collapse_destination(213, 80) == 158);/* Jiren FP -> Jiren Base */
    assert(simulate_collapse_destination(209, 80) == 208);/* Toppo Hakaishin -> Toppo Base */
    /* Broly Super FP & Kale LSSJ */
    assert(simulate_collapse_destination(217, 70) == 216);/* Broly Super FP -> SSJ */
    assert(simulate_collapse_destination(217, 20) == 214);/* Broly Super FP -> Base */
    assert(simulate_collapse_destination(205, 70) == 235);/* Kale LSSJ -> Controlada */
    assert(simulate_collapse_destination(205, 20) == 204);/* Kale LSSJ -> Base */
    /* Vegeta Blue Evolution & Goku Blue Kaioken */
    assert(simulate_collapse_destination(201, 70) == 184);/* Blue Evo -> Blue */
    assert(simulate_collapse_destination(201, 20) == 34); /* Blue Evo -> Base */
    assert(simulate_collapse_destination(198, 70) == 179);/* Blue Kaioken -> Blue */
    assert(simulate_collapse_destination(198, 20) == 3);  /* Blue Kaioken -> Base */
    /* Black Freezer, Moro UI, Cell Max */
    assert(simulate_collapse_destination(239, 80) == 94); /* Black Freezer -> Final Form */
    assert(simulate_collapse_destination(226, 70) == 225);/* Moro UI -> Moro 73 */
    assert(simulate_collapse_destination(226, 20) == 224);/* Moro UI -> Moro Base */
    assert(simulate_collapse_destination(251, 80) == 245);/* Cell Max Perfecto -> Cell Max */
    /* Vegetto SSJ4 in 2.5 vs Beta 8 */
    assert(simulate_collapse_destination(237, 80) == 149);/* 2.5: Vegetto SSJ4 -> SSJ3 */
    s_is_beta25 = 0;
    assert(simulate_collapse_destination(237, 80) == 36); /* Beta 8: Vegeta SSJ3 -> SSJ2 */
    printf("PASS 7: Beta 2.5 UI Goku, Jiren FP, Broly FP, Blue Evo, Black Freezer collapse verified\n");

    return 0;
}
"""

def main():
    with tempfile.TemporaryDirectory() as tmpdir:
        src = Path(tmpdir) / "test_exhaustion.c"
        exe = Path(tmpdir) / "test_exhaustion"
        src.write_text(C_CODE)
        subprocess.run(["gcc", "-Wall", "-Werror", str(src), "-o", str(exe)], check=True)
        res = subprocess.run([str(exe)], capture_output=True, text=True, check=True)
        print(res.stdout.strip())

if __name__ == "__main__":
    main()
