/* Round 181: a stage in phases (the Tournament of Power): every ultimate that lands breaks the arena a step further:
   whole, all its slabs broken, half of it, floating islands. The maps, and the rules of this (read from the notes of
   his patch, written again here), are mazafesia's (github.com/mazafesia/mapas-bt3, AGPL-3.0). A phase is the next map
   of stages/maps.txt whose name begins with "-": those are not offered in the selects.
   PH_GAP: the later hits of one ultimate do not count again. PH_REST: the scene must have been over for that long.
   PH_LIFE: a change nobody could make is forgotten. In ticks of the fight (30 a second). */
#define PH_GAP 240
#define PH_REST 20
#define PH_LIFE 600
static int sPhClock = 1000, sPhLast, sPhWant = -1, sPhCalm, sPhFrom = -1;
extern int Port_StageWholeObjs(void);  /* stg_a_b.c */
extern void Port_StageBreakAll(void);
extern int Port_StageHidden(int id), Port_NetActive(void);
extern int gPortStageNow;
extern void Port_Dbg3(const char *what, int a, int b, int c, int d);
static int ph_next(int stage) {
    return Port_IsAddedStage(stage) && Port_IsAddedStage(stage + 1) && Port_StageHidden(stage + 1) ? stage + 1 : -1;
}
void Port_StagePhaseHit(int flags) {
    int stage = Battle_GetStage(), next = ph_next(stage), left;

    if (!(flags & 0x02000000) || Port_NetActive() || (next < 0 && !Port_StageHidden(stage))) {
        return;
    }
    if (sPhClock - sPhLast < PH_GAP) {
        sPhLast = sPhClock; /* (the same ultimate, still hitting) */
        return;
    }
    sPhLast = sPhClock;
    left = Port_StageWholeObjs();
    if (left == 0 || Port_StageHidden(stage)) {
        if (next >= 0) {
            sPhWant = next;
            sPhFrom = stage;
            sPhCalm = 0;
            Port_Dbg3("stage phase asked: from / to", stage, next, 0, 0);
        }
        return;
    }
    Port_StageBreakAll();
    Port_Dbg3("stage phase: slabs broken", stage, left, 0, 0);
}
static void Port_StagePhaseTick(void) {
    extern s32 DemoCam_IsActive(void), BtlCam_GetPriorityView(void);
    u32 flags = Battle_GetWork()->flags;

    gPortStageNow = Battle_GetStage(); /* round 186: the light of the place (gs_draw.c look_place) */
    {   /* BT3_STAGE_LIGHT_LOG (testing): the stage's light, where its sun is and which way it shines */
        static int log = -1, seen = -1;
        if (log < 0) { log = getenv("BT3_STAGE_LIGHT_LOG") != NULL; }
        if (log && seen != gPortStageNow && !(flags & 0x600)) {
            extern void Port_GroundTrace(const char *, int, int, int, int);
            extern void BtlStage_GetLightVecA(void *), BtlStage_GetLightVecB(void *);
            float a[4], b[4];
            BtlStage_GetLightVecA(a);
            BtlStage_GetLightVecB(b);
            seen = gPortStageNow;
            Port_GroundTrace("stage sun x y z, stage", (int)a[0], (int)a[1], (int)a[2], seen);
            Port_GroundTrace("stage light x y z", (int)(b[0] * 1000), (int)(b[1] * 1000), (int)(b[2] * 1000), seen);
        }
    }
    if (flags & 0x600) { /* the introduction: another fight */
        sPhWant = -1;
        sPhLast = sPhClock - PH_GAP;
    }
    sPhClock++;
    if (sPhWant < 0) {
        return;
    }
    if (Battle_GetStage() != sPhFrom || sPhClock - sPhLast > PH_LIFE) {
        sPhWant = -1;
        return;
    }
    if ((flags & 0xBF00) || DemoCam_IsActive() || BtlCam_GetPriorityView() >= 0) {
        sPhCalm = 0;
        return;
    }
    if (++sPhCalm >= PH_REST && BtlLoad_RequestStageChange(sPhWant)) {
        Port_Dbg3("stage phase begins", sPhFrom, sPhWant, 0, 0);
        sPhWant = -1;
    }
}
