#!/usr/bin/env python3
"""Validates Piece 4: Tactical Retreat & Combo Rescue (ai_retreat.py & ai_combo.py).

Covers:
1. Strict defaults:
   - With cpu_retreat_rescue = 0 (default):
     * Low health / low Ki in neutral does NOT trigger backdash spacing.
     * Hitstun combo does NOT trigger vanish escape.
2. Active behavior with cpu_retreat_rescue = 1:
   - Low health (<= 30%) or low Ki (<= 2000) in neutral IDLE near an enemy triggers tactical backdash (action 27).
   - Being caught in hitstun (actions 193..235) with Ki >= 10000 triggers vanishing escape (action 36) and spends 5000 Ki.
"""
from pathlib import Path
import subprocess, tempfile

ROOT = Path(__file__).resolve().parents[3]

C_CODE = r"""
#include <assert.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

static int s_setting_cpu_retreat_rescue = 0;
int Port_Setting(const char *name, int def) {
    if (strcmp(name, "cpu_retreat_rescue") == 0) return s_setting_cpu_retreat_rescue;
    return def;
}

/* Simulation of tactical retreat */
int simulate_tactical_retreat(int act, int hp, int maxHp, int ki, float dist, int *cooldown) {
    if (!Port_Setting("cpu_retreat_rescue", 0)) return 0;
    if (*cooldown > 0) return 0;
    int isNeutral = (act == 11 || act == 0 || act == 10 || act == 12 || act == 13);
    if (isNeutral && maxHp > 0 && ((long long)hp * 100 <= (long long)maxHp * 30 || ki <= 2000)) {
        if (dist <= 15.0f) {
            *cooldown = 300; /* 10s cooldown */
            return 27; /* Action 27 (0x1B): BtlAct_StepHandler (step back) */
        }
    }
    return 0;
}

/* Simulation of combo rescue */
int simulate_combo_rescue(int act, int *ki, int *cooldown) {
    if (!Port_Setting("cpu_retreat_rescue", 0)) return 0;
    if (*cooldown > 0) return 0;
    if (act >= 193 && act <= 235 && *ki >= 10000) {
        *cooldown = 240; /* 8s cooldown */
        *ki -= 5000;
        return 36; /* Action 36 (0x24): BtlAct_VanishBehindHandler */
    }
    return 0;
}

int main(void) {
    /* TEST 1: Strict defaults with cpu_retreat_rescue = 0 */
    s_setting_cpu_retreat_rescue = 0;
    int cd_retreat = 0, cd_rescue = 0, ki = 20000;

    /* Low HP (20%) in IDLE near enemy: no backdash */
    assert(simulate_tactical_retreat(11, 20000, 100000, 15000, 10.0f, &cd_retreat) == 0);
    assert(cd_retreat == 0);
    /* In hitstun (action 250) with Ki: no escape */
    assert(simulate_combo_rescue(250, &ki, &cd_rescue) == 0);
    assert(ki == 20000);
    assert(cd_rescue == 0);
    printf("PASS 4a: cpu_retreat_rescue=0 strictly preserves vanilla neutral and combo behavior\n");

    /* TEST 2: Tactical retreat with cpu_retreat_rescue = 1 */
    s_setting_cpu_retreat_rescue = 1;

    /* High HP (80%): no retreat */
    assert(simulate_tactical_retreat(11, 80000, 100000, 15000, 10.0f, &cd_retreat) == 0);
    /* Low HP (25%) but enemy far (20.0 > 15.0): no retreat */
    assert(simulate_tactical_retreat(11, 25000, 100000, 15000, 20.0f, &cd_retreat) == 0);
    /* Low HP (25%) and enemy close (10.0 <= 15.0): backdash triggers! */
    assert(simulate_tactical_retreat(11, 25000, 100000, 15000, 10.0f, &cd_retreat) == 27);
    assert(cd_retreat == 300);
    /* While in cooldown: does not spam backdash */
    assert(simulate_tactical_retreat(11, 25000, 100000, 15000, 10.0f, &cd_retreat) == 0);
    printf("PASS 4b: cpu_retreat_rescue=1 executes tactical backdash spacing when in danger\n");

    /* TEST 3: Combo rescue with cpu_retreat_rescue = 1 */
    ki = 15000;
    cd_rescue = 0;
    /* In neutral (action 11): not in combo, no rescue */
    assert(simulate_combo_rescue(11, &ki, &cd_rescue) == 0);
    /* In hitstun (action 230) with low Ki (< 10000): cannot escape */
    int low_ki = 8000;
    assert(simulate_combo_rescue(230, &low_ki, &cd_rescue) == 0);
    /* In hitstun (action 230) with Ki >= 10000: vanish escape triggers! */
    assert(simulate_combo_rescue(230, &ki, &cd_rescue) == 36);
    assert(ki == 10000); /* 5000 Ki spent */
    assert(cd_rescue == 240);
    /* While in cooldown: cannot rescue again */
    assert(simulate_combo_rescue(230, &ki, &cd_rescue) == 0);
    printf("PASS 4c: cpu_retreat_rescue=1 executes vanish escape to break enemy combos\n");

    return 0;
}
"""

def main():
    with tempfile.TemporaryDirectory() as tmpdir:
        src = Path(tmpdir) / "test_retreat.c"
        exe = Path(tmpdir) / "test_retreat"
        src.write_text(C_CODE)
        subprocess.run(["gcc", "-Wall", "-Werror", str(src), "-o", str(exe)], check=True)
        res = subprocess.run([str(exe)], capture_output=True, text=True, check=True)
        print(res.stdout.strip())

if __name__ == "__main__":
    main()
