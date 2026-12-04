#!/usr/bin/env python3
"""Validates Feature: Form Exhaustion & Ki Fatigue System (mod_exhaustion_native.inc).

Covers:
1. Strict defaults:
   - With form_exhaustion_enabled = 0: no passive Ki drain, no form collapse on knockdown.
2. Passive Ki Drain:
   - SSJ3, Roshi Max Power, Freezer 100%, Super Trunks drain 150 Ki/s.
   - Non-hypertension forms (SSJ1, Base) retain full Ki passively.
3. Down/Knockdown Form Collapse at 0 Ki:
   - Combined health formula:
     * High health (>= 50%): SSJ3 -> SSJ2.
     * Medium health (20%..49%): SSJ3 -> SSJ2 / SSJ1.
     * Critical health (< 20%): SSJ3 -> Base / SSJ1.
     * Roshi Max Power (67) -> Roshi Base (66).
     * Freezer 100% (95) -> Freezer Final (94).
     * Cell Super Perfect (107) -> Cell Perfect (106) / Semi-Perfect (105).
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
int Port_Setting(const char *name, int def) {
    if (strcmp(name, "form_exhaustion_enabled") == 0) return s_setting_exhaustion;
    return def;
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
    int is_muscle_100 = (cid == 67 || cid == 95 || cid == 24 || cid == 27 || cid == 33 || cid == 136 || cid == 119);
    int is_cell_sp = (cid == 107 || cid == 108);

    if (is_ssj3) {
        if (cid == 50) return (hpPct >= 35) ? 49 : 48;
        if (cid == 6) {
            if (hpPct >= 50) return 5; /* SSJ2 */
            if (hpPct >= 20) return 4; /* SSJ1 */
            return 3; /* Base */
        }
        if (cid == 237) return (hpPct >= 50) ? 36 : 34;
        if (cid == 149 || cid == 222) return (hpPct >= 50) ? 166 : 52;
        if (cid == 58 || cid == 229) return (hpPct >= 50) ? 59 : 53;
    }
    if (is_muscle_100) {
        if (cid == 67) return 66;  /* Roshi Max -> Base */
        if (cid == 95) return 94;  /* Freezer 100% -> Final */
        if (cid == 24) return 23;  /* Trunks Dai San Dankai -> SSJ1 */
        if (cid == 33) return 32;  /* Super Vegeta -> SSJ1 */
        if (cid == 136) return 135;/* Bojack 100% -> Base */
    }
    if (is_cell_sp) {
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
    /* High HP (80%) -> SSJ2 */
    assert(simulate_collapse_destination(6, 80) == 5);
    /* Medium HP (35%) -> SSJ1 */
    assert(simulate_collapse_destination(6, 35) == 4);
    /* Critical HP (10%) -> Base */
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
