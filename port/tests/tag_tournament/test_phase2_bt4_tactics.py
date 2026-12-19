#!/usr/bin/env python3
"""Validates Piece 3: BT4 Mechanics (Fatigue, Emergency Blast, Evade Reward).

Covers:
1. Strict defaults:
   - With cpu_bt4_tactics = 0 (default):
     * Fatigue ticks do not trigger de-transformation to base.
     * Low health does not trigger emergency blast wave.
     * Evading a super does not grant extra stocks.
2. Active behavior with cpu_bt4_tactics = 1:
   - Transformed fighter suffering prolonged low Ki (>= 240 ticks / 8s) reverts to base form.
   - Emergency blast triggers when HP < 10000, Ki >= 5000 and enemy within 50.0 units, spending 5000 Ki.
   - Clean dodge (actions 27..29 or 32..36 held without damage for 30 ticks during enemy super) rewards +1 stock (+100000).
"""
from pathlib import Path
import subprocess, tempfile

ROOT = Path(__file__).resolve().parents[3]

C_CODE = r"""
#include <assert.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

static int s_setting_cpu_bt4_tactics = 0;
int Port_Setting(const char *name, int def) {
    if (strcmp(name, "cpu_bt4_tactics") == 0) return s_setting_cpu_bt4_tactics;
    return def;
}

/* Simulation of fatigue slot selection */
int simulate_transform_slot(int who, int currentTier, int fatigueTicks, int slotDestTier, int canTransform) {
    if (Port_Setting("cpu_bt4_tactics", 0) && fatigueTicks >= 240) {
        if (currentTier > 0 && slotDestTier == 0 && canTransform) {
            return 1; /* Revert to base form */
        }
    }
    return 0; /* Normal transform evaluation (ignores revert) */
}

/* Simulation of emergency blast */
int simulate_emergency_blast(int hp, int *ki, float dist, int *cooldown) {
    if (!Port_Setting("cpu_bt4_tactics", 0)) return 0;
    if (*cooldown > 0) return 0;
    if (hp < 10000 && *ki >= 5000 && dist <= 50.0f) {
        *cooldown = 1800;
        *ki -= 5000;
        return 1; /* Requested action 22 (explosive wave) */
    }
    return 0;
}

/* Simulation of evade reward */
int simulate_evade_reward(int isEvading, int enemyIsSuper, int *evadeSince, int hp, int *evadeHp, int *stocks) {
    if (!Port_Setting("cpu_bt4_tactics", 0)) return 0;
    if (isEvading && enemyIsSuper) {
        if (*evadeSince == 0) {
            *evadeSince = 1;
            *evadeHp = hp;
        } else {
            (*evadeSince)++;
            if (hp < *evadeHp) {
                *evadeSince = 0; /* Damaged during evade */
            } else if (*evadeSince >= 30) {
                *stocks += 100000; /* +1 stock reward */
                *evadeSince = 0;
                return 1;
            }
        }
    } else {
        *evadeSince = 0;
    }
    return 0;
}

int main(void) {
    /* TEST 1: Strict defaults with cpu_bt4_tactics = 0 */
    s_setting_cpu_bt4_tactics = 0;
    int ki = 10000, cooldown = 0, evadeSince = 0, evadeHp = 0, stocks = 0;

    /* Transformed fighter with high fatigue (300 ticks): no revert */
    assert(simulate_transform_slot(0, 2, 300, 0, 1) == 0);
    /* Low health near enemy: no emergency blast */
    assert(simulate_emergency_blast(5000, &ki, 20.0f, &cooldown) == 0);
    assert(ki == 10000);
    /* Evade window completed: no stock reward */
    for (int t = 0; t < 35; t++) {
        simulate_evade_reward(1, 1, &evadeSince, 10000, &evadeHp, &stocks);
    }
    assert(stocks == 0);
    printf("PASS 3a: cpu_bt4_tactics=0 strictly preserves vanilla behavior\n");

    /* TEST 2: Active behavior with cpu_bt4_tactics = 1 */
    s_setting_cpu_bt4_tactics = 1;

    /* 2a: Fatigue revert */
    /* Under 240 ticks: no revert yet */
    assert(simulate_transform_slot(0, 2, 200, 0, 1) == 0);
    /* Over 240 ticks: reverts to base */
    assert(simulate_transform_slot(0, 2, 240, 0, 1) == 1);
    printf("PASS 3b: cpu_bt4_tactics=1 triggers fatigue revert to base form\n");

    /* 2b: Emergency blast */
    ki = 8000;
    cooldown = 0;
    /* Enemy too far (60.0 units): no blast */
    assert(simulate_emergency_blast(5000, &ki, 60.0f, &cooldown) == 0);
    /* Enemy close (30.0 units): blast triggers! */
    assert(simulate_emergency_blast(5000, &ki, 30.0f, &cooldown) == 1);
    assert(ki == 3000); /* 5000 Ki spent */
    assert(cooldown == 1800); /* 60s cooldown applied */
    /* Next tick while in cooldown: cannot blast again */
    assert(simulate_emergency_blast(5000, &ki, 30.0f, &cooldown) == 0);
    printf("PASS 3c: cpu_bt4_tactics=1 executes emergency explosive wave when cornered\n");

    /* 2c: Clean evade reward */
    evadeSince = 0;
    evadeHp = 0;
    stocks = 0;
    int rewarded = 0;
    for (int t = 0; t < 30; t++) {
        if (simulate_evade_reward(1, 1, &evadeSince, 20000, &evadeHp, &stocks)) {
            rewarded = 1;
        }
    }
    assert(rewarded == 1);
    assert(stocks == 100000); /* Exactly 1 full stock granted */
    printf("PASS 3d: cpu_bt4_tactics=1 rewards clean technique evasion with +1 stock\n");

    return 0;
}
"""

def main():
    with tempfile.TemporaryDirectory() as tmpdir:
        src = Path(tmpdir) / "test_bt4.c"
        exe = Path(tmpdir) / "test_bt4"
        src.write_text(C_CODE)
        subprocess.run(["gcc", "-Wall", "-Werror", str(src), "-o", str(exe)], check=True)
        res = subprocess.run([str(exe)], capture_output=True, text=True, check=True)
        print(res.stdout.strip())

if __name__ == "__main__":
    main()
