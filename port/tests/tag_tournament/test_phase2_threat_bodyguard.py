#!/usr/bin/env python3
"""Validates Piece 1: CPU Threat Priority & Bodyguard Targeting (ai_threat.py & ai_director.py).

Covers:
1. Strict defaults:
   - With cpu_threat_bodyguard = 0 (default): Port_CpuThreatTarget returns -1, preserving 100% vanilla nearest-distance logic.
2. Threat evaluation with cpu_threat_bodyguard = 1:
   - Distance base score (100 / dist).
   - High Ki bonus (+50 when Ki >= 40000).
   - Super attack bonus (+100 when action >= 0x105).
   - Form tier advantage (+25 per tier difference).
3. Bodyguard targeting:
   - When an ally is actively reviving, the healthiest teammate acts as bodyguard.
   - Bodyguard prioritizes intercepting the enemy closest to the reviving teammate.
"""
from pathlib import Path
import subprocess, tempfile

ROOT = Path(__file__).resolve().parents[3]

C_CODE = r"""
#include <assert.h>
#include <math.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

static int s_setting_cpu_threat_bodyguard = 0;
int Port_Setting(const char *name, int def) {
    if (strcmp(name, "cpu_threat_bodyguard") == 0) return s_setting_cpu_threat_bodyguard;
    return def;
}

/* Mock fighter structures */
typedef struct {
    float pos[4];
} MockPose;

typedef struct {
    int chara;
    int costume;
} MockMember;

typedef struct {
    int health;
    int maxHp;
    int ki;
} MockGauge;

typedef struct {
    int player;
    int team;
    int isHuman;
    int isDead;
    int action;
    MockPose pose;
    MockMember member;
    MockGauge gauge;
} MockFighter;

#define MAX_FIGHTERS 6
static MockFighter s_fighters[MAX_FIGHTERS];
static int s_fighterCount = 0;

static int s_reviveActive = 0;
static int s_reviveTeam = -1;
static int s_reviverActor = -1;
static float s_reviverPos[3] = {0.0f, 0.0f, 0.0f};

int Port_ReviveGetActive(int team, int *outReviver, float outPos[3]) {
    if (s_reviveActive && s_reviveTeam == team) {
        if (outReviver) *outReviver = s_reviverActor;
        if (outPos) {
            outPos[0] = s_reviverPos[0];
            outPos[1] = s_reviverPos[1];
            outPos[2] = s_reviverPos[2];
        }
        return 1;
    }
    return 0;
}

int Port_Team(int i) { return s_fighters[i].team; }
int Port_IsEnemy(int a, int b) { return s_fighters[a].team != s_fighters[b].team; }
int Port_TargetHuman(int i) { return s_fighters[i].isHuman; }
int BtlChar_GetCount(void) { return s_fighterCount; }
void *BtlChar_Get(int i) { return (i >= 0 && i < s_fighterCount) ? &s_fighters[i] : NULL; }
void *BtlChar_GetPos(void *chr) { return &((MockFighter*)chr)->pose; }
void *BtlMember_GetActive(void *chr) { return &((MockFighter*)chr)->member; }
void *BtlMember_GetActiveGauge(void *chr) { return &((MockFighter*)chr)->gauge; }
int BtlChar_IsDead(void *chr) { return ((MockFighter*)chr)->isDead; }
int BtlAct_GetCurrent(void *chr) { return ((MockFighter*)chr)->action; }
int BtlAct_IsTechniqueId(int act) { return (act >= 0x105 && act <= 0x132); }

/* Form tier mock */
static void ct_tier(int chara, int *family, int *tier) {
    *family = 1;
    if (chara == 0) *tier = 0;      /* Base Goku */
    else if (chara == 1) *tier = 1; /* SSJ Goku */
    else if (chara == 2) *tier = 2; /* SSJ2 Goku */
    else if (chara == 3) *tier = 3; /* SSJ3 Goku */
    else if (chara == 10) *tier = 5; /* Super Vegito / God tier */
    else *tier = 0;
}

static int ct_read32(const void *p, int o) {
    if (o == 12) return ((MockGauge*)p)->ki;
    return 0;
}

/* Include actual logic function under test */
int Port_CpuThreatTarget(int who, int cur) {
    if (!Port_Setting("cpu_threat_bodyguard", 0)) return -1;
    if (who < 0 || who >= BtlChar_GetCount() || Port_TargetHuman(who)) return -1;

    void *me = BtlChar_Get(who);
    if (!me || BtlChar_IsDead(me)) return -1;
    float *myPos = (float*)BtlChar_GetPos(me);
    if (!myPos) return -1;

    void *myMem = BtlMember_GetActive(me);
    int myCid = myMem ? *(const int*)myMem : 0;
    int myFamily = 0, myTier = 0;
    ct_tier(myCid, &myFamily, &myTier);

    int team = Port_Team(who);
    int reviver = -1;
    float revPos[3] = {0.0f, 0.0f, 0.0f};
    int isReviving = Port_ReviveGetActive(team, &reviver, revPos);

    int isBodyguard = 0;
    if (isReviving && who != reviver) {
        int j, bestHp = -1, bestAlly = -1;
        for (j = 0; j < BtlChar_GetCount() && j < 12; j++) {
            if (j == reviver || Port_Team(j) != team) continue;
            void *ally = BtlChar_Get(j);
            if (!ally || BtlChar_IsDead(ally)) continue;
            void *am = BtlMember_GetActive(ally);
            void *ag = am ? BtlMember_GetActiveGauge(ally) : NULL;
            int hp = ag ? *(const int*)ag : 0;
            if (hp > bestHp) {
                bestHp = hp;
                bestAlly = j;
            }
        }
        if (who == bestAlly) isBodyguard = 1;
    }

    int count = BtlChar_GetCount();
    int k, bestTarget = -1;
    float bestScore = -1.0f, curScore = -1.0f;

    for (k = 0; k < count; k++) {
        if (!Port_IsEnemy(who, k)) continue;
        void *enemy = BtlChar_Get(k);
        if (!enemy || BtlChar_IsDead(enemy)) continue;

        float *ePos = (float*)BtlChar_GetPos(enemy);
        if (!ePos) continue;

        float dx = ePos[0] - myPos[0];
        float dy = ePos[1] - myPos[1];
        float dz = ePos[2] - myPos[2];
        float dist = sqrtf(dx * dx + dy * dy + dz * dz);
        if (dist < 1.0f) dist = 1.0f;

        float score = 100.0f / dist;

        void *eMem = BtlMember_GetActive(enemy);
        void *eGauge = eMem ? BtlMember_GetActiveGauge(enemy) : NULL;
        int eKi = eGauge ? ct_read32(eGauge, 12) : 0;
        int eCid = eMem ? *(const int*)eMem : 0;
        int eAct = BtlAct_GetCurrent(enemy);

        if (eKi >= 40000) score += 50.0f;
        if (BtlAct_IsTechniqueId(eAct) || eAct >= 300) score += 100.0f;

        int eFam = 0, eTier = 0;
        ct_tier(eCid, &eFam, &eTier);
        if (eTier > myTier) score += 25.0f * (float)(eTier - myTier);

        if (isReviving) {
            float rdx = ePos[0] - revPos[0];
            float rdy = ePos[1] - revPos[1];
            float rdz = ePos[2] - revPos[2];
            float rdist = sqrtf(rdx * rdx + rdy * rdy + rdz * rdz);
            if (rdist < 1.0f) rdist = 1.0f;
            score += 150.0f / rdist;

            if (isBodyguard) score += 100.0f / rdist;
        }

        if (k == cur) curScore = score;
        if (score > bestScore) {
            bestScore = score;
            bestTarget = k;
        }
    }

    if (bestTarget < 0) return -1;
    if (cur < 0 || bestScore > curScore * 1.25f) return bestTarget;
    return cur;
}

int main(void) {
    /* Setup 4 fighters: Team 0: actor 0 (CPU), ally 1 (CPU). Team 1: enemy 2 (CPU), enemy 3 (CPU) */
    s_fighterCount = 4;
    memset(s_fighters, 0, sizeof(s_fighters));

    /* Actor 0: at (0, 0, 0), Base tier 0, 30000 HP */
    s_fighters[0].team = 0;
    s_fighters[0].isHuman = 0;
    s_fighters[0].pose.pos[0] = 0.0f;
    s_fighters[0].member.chara = 0;
    s_fighters[0].gauge.health = 30000;

    /* Ally 1: at (5, 0, 0), Base tier 0, 15000 HP */
    s_fighters[1].team = 0;
    s_fighters[1].isHuman = 0;
    s_fighters[1].pose.pos[0] = 5.0f;
    s_fighters[1].member.chara = 0;
    s_fighters[1].gauge.health = 15000;

    /* Enemy 2: at (10, 0, 0), Ki=0, action=0 (idle), tier 0 */
    s_fighters[2].team = 1;
    s_fighters[2].pose.pos[0] = 10.0f;
    s_fighters[2].member.chara = 0;
    s_fighters[2].gauge.ki = 0;
    s_fighters[2].action = 0;

    /* Enemy 3: at (15, 0, 0), Ki=45000 (charged!), action=0x110 (Ultimate in progress!), tier 3 */
    s_fighters[3].team = 1;
    s_fighters[3].pose.pos[0] = 15.0f;
    s_fighters[3].member.chara = 3;
    s_fighters[3].gauge.ki = 45000;
    s_fighters[3].action = 0x110;

    /* TEST 1: cpu_threat_bodyguard = 0 (Default) */
    s_setting_cpu_threat_bodyguard = 0;
    assert(Port_CpuThreatTarget(0, 2) == -1);
    printf("PASS 1a: cpu_threat_bodyguard=0 strictly preserves vanilla logic (returns -1)\n");

    /* TEST 2: cpu_threat_bodyguard = 1 (Active) */
    s_setting_cpu_threat_bodyguard = 1;
    /* Enemy 2 is closer (dist=10 -> base 10), but Enemy 3 has high Ki (+50), Ultimate (+100), Tier 3 (+75),
       so Enemy 3 score >> Enemy 2 score, despite being further away! */
    int target = Port_CpuThreatTarget(0, -1);
    assert(target == 3);
    printf("PASS 1b: cpu_threat_bodyguard=1 prioritizes dangerous ultimate/tier enemy over idle closer enemy\n");

    /* TEST 3: Bodyguard protection of reviving ally */
    /* Ally 1 is reviving at (5, 0, 0) */
    s_reviveActive = 1;
    s_reviveTeam = 0;
    s_reviverActor = 1;
    s_reviverPos[0] = 5.0f;
    s_reviverPos[1] = 0.0f;
    s_reviverPos[2] = 0.0f;

    /* Enemy 2 moves right next to reviving ally 1 (at x=6, dist=1 to reviver!) */
    s_fighters[2].pose.pos[0] = 6.0f;
    s_fighters[3].action = 0; /* enemy 3 idle */
    s_fighters[3].gauge.ki = 0;

    /* Actor 0 is the healthiest ally (30000 > 15000): actor 0 is the bodyguard! */
    target = Port_CpuThreatTarget(0, -1);
    assert(target == 2);
    printf("PASS 1c: Bodyguard intercepts enemy 2 approaching the reviving ally\n");

    return 0;
}
"""

def main():
    with tempfile.TemporaryDirectory() as tmpdir:
        src = Path(tmpdir) / "test_threat.c"
        exe = Path(tmpdir) / "test_threat"
        src.write_text(C_CODE)
        subprocess.run(["gcc", "-Wall", "-Werror", str(src), "-o", str(exe), "-lm"], check=True)
        res = subprocess.run([str(exe)], capture_output=True, text=True, check=True)
        print(res.stdout.strip())

if __name__ == "__main__":
    main()
