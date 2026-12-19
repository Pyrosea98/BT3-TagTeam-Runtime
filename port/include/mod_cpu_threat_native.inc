/* CPU Threat and Bodyguard System (ported from ai_threat.py & ai_director.py) */
#ifndef MOD_CPU_THREAT_NATIVE_INC
#define MOD_CPU_THREAT_NATIVE_INC

#include "mod_cpu_form_tiers.inc"

extern int Port_ReviveGetActive(int team, int *outReviver, float outPos[3]);
extern int Port_Setting(const char *name, int def);
extern int Port_Team(int i);
extern int Port_IsEnemy(int a, int b);
extern int Port_TargetHuman(int i);
extern int BtlChar_GetCount(void);
extern void *BtlChar_Get(int i);
extern void *BtlChar_GetPos(void *chr);
extern void *BtlMember_GetActive(void *chr);
extern void *BtlMember_GetActiveGauge(void *chr);
extern int BtlChar_IsDead(void *chr);
extern int BtlAct_GetCurrent(void *chr);
extern int BtlAct_IsTechniqueId(int act);
extern float sqrtf(float);
extern int Port_IsBeta25(void);
/* Bergamo's stacks from hits received (607/608) and Ganos True Form's percent growth (606): mod_exhaustion_native.inc. */
extern int Port_ActorBergamoStacks(int), Port_ActorGanosGrowth(int);
#ifndef PORT_FIGHTER_MAX
#define PORT_FIGHTER_MAX 16
#endif

static int ct_read32(const void *p, int o) {
    return *(const int*)((const unsigned char*)p + o);
}

/* Returns the threat-prioritized enemy target for CPU actor `who`, or -1 to keep default behavior */
int Port_CpuThreatTarget(int who, int cur) {
    if (!Port_Setting("cpu_threat_bodyguard", 1)) return -1;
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

    /* Bodyguard: healthiest living teammate other than the reviver */
    int isBodyguard = 0;
    if (isReviving && who != reviver) {
        int j, bestHp = -1, bestAlly = -1;
        for (j = 0; j < BtlChar_GetCount() && j < PORT_FIGHTER_MAX; j++) {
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

        /* Base score: inverse distance (100.0 / dist) */
        float score = 100.0f / dist;

        void *eMem = BtlMember_GetActive(enemy);
        void *eGauge = eMem ? BtlMember_GetActiveGauge(enemy) : NULL;
        int eKi = eGauge ? ct_read32(eGauge, 12) : 0;
        int eCid = eMem ? *(const int*)eMem : 0;
        int eAct = BtlAct_GetCurrent(enemy);

        /* High Ki threat (Ki >= 40000: preparing super/rush) */
        if (eKi >= 40000) score += 50.0f;

        /* Super or ultimate underway (action 0x105..0x132 or >= 300) */
        if (BtlAct_IsTechniqueId(eAct) || eAct >= 300) score += 100.0f;

        /* Form tier advantage */
        int eFam = 0, eTier = 0;
        ct_tier(eCid, &eFam, &eTier);
        if (eTier > myTier) score += 25.0f * (float)(eTier - myTier);

        /* Round 6 (cpu_character_ai): a Bergamo grows with every hit he takes and a Ganos True Form with time, so
           both are finished first: the threat rises with his stacks / with how little Ganos has grown yet. */
        if (Port_Setting("cpu_character_ai", 1) && !Port_IsBeta25()) {
            if (eCid == 607 || eCid == 608) {
                int st = Port_ActorBergamoStacks(k);
                if (st < 0) st = 0;
                if (st > 200) st = 200;
                score += 20.0f + 0.25f * (float)st;
            } else if (eCid == 606) {
                int gr = Port_ActorGanosGrowth(k);
                if (gr < 60) score += 30.0f;
            }
        }

        /* Proximity to protected reviving ally */
        if (isReviving) {
            float rdx = ePos[0] - revPos[0];
            float rdy = ePos[1] - revPos[1];
            float rdz = ePos[2] - revPos[2];
            float rdist = sqrtf(rdx * rdx + rdy * rdy + rdz * rdz);
            if (rdist < 1.0f) rdist = 1.0f;
            score += 150.0f / rdist;

            /* If who is bodyguard, extra priority to intercept closest enemy to reviver */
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

#endif
