#include "common.h"
#ifdef PORT
#include "plat_songs.h"
#endif
#include "battle/battle_work.h"
#include "battle/battle_setup.h"
#include "sys/adx.h"
#include "sys/loading.h"

/* Battle work: the static BattleWork block and its accessors, reset, per-frame update, load / unload entry points.
 * 0x126EC8..0x127120. The loader itself is src/battle/battle_load.c (0x127120 onward).
 *
 * The two files are separate translation units: when Battle_GetWork (0x126EC8) or Battle_GetEventWork (0x127028)
 * is defined in the same file as the loader job step functions, ee-gcc 2.96 fills their branch delay slots
 * differently (e.g. `beq; nop; b end; li v0,1` instead of the original `beq; li v0,1; b end+4; ld s0`, and
 * `beqzl` instead of `beqz` in front of the Battle_GetEventWork call) and four of them cannot match. Where
 * exactly the boundary lies between 0x127048 and 0x1272B0 is not provable from the code (every function in
 * between matches on either side); 0x127120, the first function that is not a Battle_* entry point, was chosen. */

extern void *memset(void *dst, s32 c, u32 n);

extern BattleWork gBattleWork;
extern s32 gBtlScriptCommands[]; /* table handed to Gsc_InitDefault */

extern s32 BtlObj_CreateChara(s32 id);
extern void BtlObj_Init(s32 arg);
extern void BtlObj_Term(void);
extern void Gsc_InitDefault(s32 *tbl);
extern void Gsc_Exit(void);
extern s32 Gsc_StartMain(s32 script);
extern void BtlScript_Init(void);
extern void BtlScript_Restart(void);
extern void BtlScript_Free(void);

/* Returns the battle's shared state. */
BattleWork *Battle_GetWork(void) {
    return &gBattleWork;
}

/* Zeroes the whole work, then puts the setup, result and event blocks in their empty state. */
void Battle_ClearWork(void) {
    memset(Battle_GetWork(), 0, sizeof(BattleWork));
    BattleSetup_Clear();
    BattleResult_Clear();
    BtlEvent_ClearAll();
}

/* Start-of-match reset: stops audio, clears flags/result/events, reloads what changed and starts the BGM. */
void Battle_ResetWork(void) {
    BattleEvents *ev;

    Adx_StopAll();
    Battle_GetWork()->flags = 0;
    BtlLoad_Reload();
    BattleReplay_ClearDataFlag();
    BattleResult_Clear();
    BtlEvent_Reset();
#ifdef PORT
    Bgm_Play(PORT_BGM_FILE(Battle_GetBgm())); /* (a song added from outside the disc has a file id of its own) */
#else
    Bgm_Play(Battle_GetBgm() + 0x10B16);
#endif
    if (Battle_GetMode() == 1) {
        ev = Battle_GetEventWork();
        BtlScript_Restart();
#ifdef PORT
        {
            extern void Bt2Story_Reset(void);
            Bt2Story_Reset();
        }
#endif
#ifdef PORT
        extern s32 Bt2Story_SceneShown(void); /* (its scene has been played, in its own place) */
        ev->unk4 = Bt2Story_SceneShown() ? -1 : Gsc_StartMain(ev->script);
#else
        ev->unk4 = Gsc_StartMain(ev->script);
#endif
    }
}

/* Per-frame work update (play time, event bit sets); does nothing while paused. */
void Battle_UpdateWork(void) {
    if (Battle_GetWork()->flags & BATTLE_FLAG_PAUSE) {
        return;
    }
    BattleResult_CountFrame();
    BtlEvent_Update();
}

/* Returns the same block as Battle_GetWork (the setup lives at its start). */
BattleSetup *Battle_GetSetup(void) {
    return &Battle_GetWork()->setup;
}

/* Returns the result block. */
BattleResult *Battle_GetResult(void) {
    return &Battle_GetWork()->result;
}

/* Returns the script handle + event bit sets block. */
BattleEvents *Battle_GetEventWork(void) {
    return &Battle_GetWork()->events;
}

/* Returns the opponent pool of mode 3 (work + 0x5A8). */
BattleMemberPool *Battle_GetWork5A8(void) {
    return &Battle_GetWork()->pool;
}

/* Loads everything a battle needs (blocking, behind the loading screen) and creates the two sides' objects. */
s32 Battle_Load(void) {
#ifdef PORT
    extern unsigned Port_StoryPresentationClock(void);
    extern char *getenv(const char *);
    extern int printf(const char *,...);
    unsigned loadStart=Port_StoryPresentationClock();
#endif
    BtlObj_Init(1);
#ifdef PORT
    {
        extern s32 Bt2Story_Begin(s32 script); /* bt2_story.c: a scene of BT2's story has commands of its own */
        if (!Bt2Story_Begin(Battle_GetScript())) {
            Gsc_InitDefault(gBtlScriptCommands);
        }
    }
#else
    Gsc_InitDefault(gBtlScriptCommands);
#endif
    BtlScript_Init();
    BtlLoad_PushInitialJob();
#ifdef PORT
    extern void Load_RunBattleBlocking(void);
    Load_RunBattleBlocking();
#else
    Load_RunBlocking();
#endif
#ifdef PORT
    if(getenv("BT3_STORY_LOAD_TRACE"))printf("story load resources complete %u ms\n",Port_StoryPresentationClock()-loadStart);
#endif
    BattleSide_SetObjId(0, BtlObj_CreateChara(BattleSide_GetModelSlot(0)));
    BattleSide_SetObjId(1, BtlObj_CreateChara(BattleSide_GetModelSlot(1)));
#ifdef PORT
    {
        /* The extra fighters' objects (the experiment of more than two fighters), in their order: extra fighter k
           is roster index 2 + k, and everything that is kept by fighter takes its object's id for that same
           number. An extra fighter whose object could not be made, or was given another number, ends the row:
           the fight has the ones before it. */
        extern int gPortExtraSlot[], gPortExtraObj[], gPortExtraObjs;
        extern int Port_FightExtras(void);
        s32 k;

        for (k = 0; k < Port_FightExtras() && gPortExtraSlot[k] >= 0; k++) {
            gPortExtraObj[k] = BtlObj_CreateChara(gPortExtraSlot[k]);
            if (gPortExtraObj[k] != 2 + k) {
                break;
            }
            gPortExtraObjs = k + 1;
        }
    }
#endif
    return 1;
}

/* Frees everything Battle_Load made. */
s32 Battle_Unload(void) {
    BtlObj_Term();
    BtlLoad_FreeAll();
    BtlScript_Free();
#ifdef PORT
    {
        extern void Bt2Story_Free(void);
        Bt2Story_Free();
    }
#endif
    Gsc_Exit();
    return 1;
}

#ifdef PORT
#include "ultimate_deck.h"

/* The course queue keeps its original roster even after the active fighter changes. */
int Port_UltimatePoolRoster(int *ids, int *costumes, int foughtOnly) {
    const BattleMemberPool *pool = Battle_GetWork5A8();
    int count = pool->count;
    int i;
    if (foughtOnly && pool->cur < count - 1)
        count = pool->cur + 1;
    if (count > ULTIMATE_ROSTER_MAX)
        count = ULTIMATE_ROSTER_MAX;
    for (i = 0; i < count; ++i) {
        ids[i] = pool->members[i].chara;
        costumes[i] = pool->members[i].costume;
    }
    return i;
}
#endif
