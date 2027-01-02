/*
 * Headless harness: stands in for the menu overlay. The game's own main loop is
 *     for (;;) { Overlay_Load(0); Progress_Main(0); Battle_Main(0); }
 * and Progress_Main is the menu's entry point: it returns when a battle has been set up. Here it sets one up
 * without any menu:
 *     BT3_REPLAY=<file>   a replay save file (0x1AC00 bytes: 0x38 header + the replay block)
 *     otherwise           the game's own attract-demo battle (CPU against CPU, one of nine fixed pairings)
 * and the second time it is called (the battle is over) it ends the program.
 */
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "plat_stages.h"
#include "plat_songs.h"
#include "port_addr.h"

extern void Battle_ClearWork(void);
extern int BattleReplay_Load(void *buf, int size);
extern void Demo_SetupBattle(void);

#define REPLAY_FILE_SIZE 0x1AC00
#define REPLAY_HEADER 0x38
#define REPLAY_BLOCK 0x1ABA8

static int sBattles;
static int sFromMenu;

#if (defined(__x86_64__) || defined(__aarch64__)) && defined(__clang__) /* (the 64-bit builds: game pointers are 4 bytes) */
#undef __ptr32 /* the Windows headers of mingw define these two away */
#undef __uptr
#define GAME_PTR *__ptr32 __uptr
#else
#define GAME_PTR *
#endif

/* Linked with --wrap=Progress_Main: the game's call in Game_Main comes here. BT3_REPLAY or BT3_DEMO: the battle is
   set up without menus (below); otherwise the real menus run (the overlay's Progress_Main, src/menu/menu_a_b.c). */
extern int __real_Progress_Main(int arg);
int gPortMenuMode;
/* A menu screen that is a 3D scene (the character reference's model viewer) asks, every frame, to be shown as a
   fight is while it runs: the wide projection, 2D kept in proportion. Only between the two lines of Progress_Main
   below that set and clear the menu mode. */
static int sMenuScene3D;
void Port_MenuScene3D(int on) {
    on = on != 0;
    if (on != sMenuScene3D) {
        sMenuScene3D = on;
        gPortMenuMode = !on;
    }
}
/* Round 204: the menus are running, one of their 3D scenes included (the select's viewer, which clears the mode above). */
int Port_InMenus(void) {
    return gPortMenuMode || sMenuScene3D;
}

volatile int gPortUnlockAll, gPortUnlockDone;
extern struct SaveData GAME_PTR gSaveData;
extern void Save_UnlockAll(void *opt);
extern int Port_NetSession(void); /* gs/net.c */
extern int Port_NetWarp(void);
extern void Port_NetArrived(void);
extern struct { int unk0[2]; int loadPack, loadRes, loadSprites; int flags; int mode; } GAME_PTR gProgress; /* include/menu/menu_a.h */
static int sNetEntered;
/* The vertical blank at which the session's start-up was over (0: not yet). Part of the game's state like the rest
   of this file's variables, so it goes back with a rollback: it is always what the blanks as they were last run
   say, which gs/net.c's own note of the same moment (sArrived, for the picture) is not. */
static unsigned sNetArrivedAt;
/* Extra stage ids (BT3_STAGE_REPLACE="0x1b=0x24,0x23=0x25"): the menus swap the id in a stage-list slot for a
   map added from outside the disc. Parsed here, in a port file where pointers are the host's; the game code reads
   the result from these globals. (A getenv result cannot be used inside the game code: its 64-bit pointer would
   be truncated to the game's 32-bit ones.) The grid is a fixed 6x6, so the list cannot grow: a slot is reused. */
int gPortStageReplaceCount;
int gPortReplaceOld[16];
int gPortReplaceNew[16];

static void port_stage_replace_init(void) {
    static int done;
    const char *p;
    if (done) {
        return;
    }
    done = 1;
    p = getenv("BT3_STAGE_REPLACE");
    while (p != NULL && *p != '\0' && gPortStageReplaceCount < 16) {
        char *end;
        long old = strtol(p, &end, 0);
        long nw;
        if (end == p) {
            break;
        }
        p = end;
        while (*p == ' ') {
            p++;
        }
        if (*p == '=') {
            p++;
        }
        while (*p == ' ') {
            p++;
        }
        nw = strtol(p, &end, 0);
        if (end == p) {
            break;
        }
        p = end;
        gPortReplaceOld[gPortStageReplaceCount] = (int)old;
        gPortReplaceNew[gPortStageReplaceCount] = (int)nw;
        gPortStageReplaceCount++;
        while (*p == ',' || *p == ' ') {
            p++;
        }
    }
}

extern void Port_NetRules(int *type, int *dp, int *time); /* gs/net.c */

/* Round 33: auto battles (Settings > Battle rules: auto_battles on/off, auto_battles_count: 0 endless). The game sets
   up random CPU against CPU fights one after another through the real menus: the Team Battle select draws the
   layout (1 vs 1, teams, every one for himself), the fighters, their forms and costumes (mod_select_game.inc:
   ms_auto_draft), a random stage and song (menu_e_b.c), the battle skips the result menu (btl_seq.c) and each
   result is written to bt3_autobattle.log in the game's folder. Never online. A fight that has not ended after
   15 minutes is stopped and written as stuck. */
#include <time.h>
extern int Port_Setting(const char *name, int def);
extern void Port_SettingSave(const char *name, int value);
extern void Port_SettingsWrite(void);
extern int Port_NetSession(void), Port_NetActive(void);
static int sAbPending, sAbNum, sAbFrames, sAbStuck;
static char sAbLine[480];
static time_t sAbStart;
int Port_AutoBattleOn(void) {
    return Port_Setting("auto_battles", 0) != 0 && !Port_NetSession() && !Port_NetActive();
}
int Port_AutoBattleRunning(void) { return sAbPending; }
/* Round 51: the auto battle watchdog (Peleas automaticas sin fin.bat) relaunches the game after a crash or a close
   with BT3_AUTOBATTLE_RESUME=1: the logos, the port credits and the opening movie are left out (the settings stay as
   they are), and Progress_Main goes straight to the next random fight as usual. */
int Port_AutoBattleResume(void) {
    const char *v = getenv("BT3_AUTOBATTLE_RESUME");
    return v != NULL && v[0] == '1' && Port_AutoBattleOn();
}
int Port_AutoBattleDone(void) { return sAbNum; }
/* Round 115: armed once an auto battle has begun with "auto_battles_relaunch" on, unless the .bat watchdog (which
   relaunches the game itself) started this copy. Read from the crash handler and the hang watch (plat_crash.c). */
static int sAbRelaunch;
int Port_AutoBattleRelaunchArmed(void) {
    char w[4];
    if (!sAbRelaunch || sAbNum <= 0 || Port_NetActive()) return 0;
    (void)w; return getenv("BT3_AB_WATCHDOG") == NULL;
}
/* Round 103: paired fights (mod_select_game.inc repeats a draw once): 0 alone, 1 the first, 2 its repeat. */
static int sAbPair;
void Port_AutoBattlePairSet(int phase) { sAbPair = phase; }
int Port_AutoBattlePairPhase(void) { return sAbPending ? sAbPair : 0; }
/* Round 132: the repeat is fought on the same stage (it was drawn again: noise in what the pair measures). */
static int sAbStage = -1;
int Port_AutoBattlePairStage(void) { return sAbPending && sAbPair == 2 ? sAbStage : -1; }
/* Who trains against whom: apart from the game's own generators, different in each copy. */
int Port_TrainRand(int n) {
    static unsigned x;
    if (x == 0) x = (unsigned)time(NULL) * 2654435761u ^ (unsigned)Port_Setting("auto_battles_runs", 1) * 2246822519u ^ 0x132u;
    if (x == 0) x = 0x132C0DE1u;
    x ^= x << 13; x ^= x >> 17; x ^= x << 5;
    return n > 0 ? (int)((x >> 1) % (unsigned)n) : 0;
}
static void ab_pending_flush(void); static void ab_pending_write(const char *line); /* round 40 */
void Port_AutoBattleBegin(const char *lineup) {
    sAbRelaunch = Port_Setting("auto_battles_relaunch", 1) != 0 && Port_AutoBattleOn(); /* round 115 */
    sAbPending = 1;
    sAbNum++;
    sAbFrames = 0;
    sAbStuck = 0;
    sAbStart = time(NULL);
    snprintf(sAbLine, sizeof(sAbLine), "%s", lineup);
    fprintf(stderr, "bt3: auto battle %d: %s\n", sAbNum, lineup);
    {time_t now = time(NULL); char when[32], line[520];
     if (sAbNum == 1) ab_pending_flush();
     strftime(when, sizeof(when), "%Y-%m-%d %H:%M", localtime(&now));
     snprintf(line, sizeof(line), "%s | %s", when, lineup);
     ab_pending_write(line);}
}
int Port_AutoBattleTick(void) { /* (once a frame of the fight) 1: stop it */
    if (!sAbPending || sAbStuck) return 0;
    { /* Round 99: stalled or frozen (mod_cpu_tactics_native.inc) */
        extern int Port_AutoBattleStalled(int frame);
        if (Port_AutoBattleStalled(sAbFrames + 1)) {
            sAbStuck = 2;
            return 1;
        }
    }
    if (++sAbFrames >= 60 * 60 * 15) {
        sAbStuck = 1;
        fprintf(stderr, "bt3: auto battle %d: no end after 15 minutes: stopped\n", sAbNum);
        return 1;
    }
    return 0;
}
/* Round 34: a model file whose table points past its end (src/battle/bobj_a.c leaves the entry out) */
void Port_TexTableBad(void *file, void *ent, unsigned count, unsigned entOfs, int fixed) {
    static int said;
    if (said++ < 20) {
        fprintf(stderr, "bt3: texture table %p: entries at %p, count %u, offset 0x%X: %s\n", file, ent, count, entOfs,
                fixed ? "made again" : "not drawn");
    }
}
void Port_DemoCamLost(void *anim) { /* src/battle/btl_demo_cam.c */
    static int said;
    if (said++ < 20) fprintf(stderr, "bt3: scripted camera: its animation %p is gone (a form change in the shot?): the shot ends\n", anim);
}
void Port_ModelEntryBad(int id, int entry, unsigned off, int size) {
    fprintf(stderr, "bt3: model file %d: entry %d points past the file (0x%X of 0x%X bytes): left out\n", id, entry, off, size);
}
/* Round 40: every run of the game began the same series (Magenta vs Babidi, then Zoire vs XXI): the game seeds its
   generators the same way at start-up (Rand_Init). Auto battles reseed them once per run from the clock, the run
   counter (saved) and an address, so fighters, costumes, forms, stage and song are really random each time. */
void Port_TowerSeed(void) { /* round 180: rivals that differ from one run of the game to the next */
    extern void Rand_SeedByArray(unsigned *key, int keyLen);
    unsigned key[2];
    key[0] = (unsigned)time(NULL);
    key[1] = (unsigned)clock() * 2654435761u;
    Rand_SeedByArray(key, 2);
}
static void ab_seed_once(void) {
    extern void Rand_SeedByArray(unsigned *key, int keyLen);
    static int done;
    unsigned key[4];
    int runs;
    if (done) return;
    done = 1;
    runs = Port_Setting("auto_battles_runs", 0) + 1;
    Port_SettingSave("auto_battles_runs", runs);
    key[0] = (unsigned)time(NULL);
    key[1] = (unsigned)clock() * 2654435761u ^ (unsigned)runs * 40503u;
    key[2] = (unsigned)(size_t)&key ^ (unsigned)((size_t)&key >> 32);
    key[3] = (unsigned)runs * 2246822519u ^ 0x9E3779B9u;
    Rand_SeedByArray(key, 4);
    fprintf(stderr, "bt3: auto battles: random draw reseeded (run %d)\n", runs);
}
/* Round 40: a fight that never reached its result (the game crashed or was closed) is written on the next run,
   from the marker left when it began. */
static void ab_pending_write(const char *line) {
    FILE *f = fopen("bt3_autobattle_pending.txt", "wb");
    if (f != NULL) { fputs(line, f); fclose(f); }
}
static void ab_pending_flush(void) {
    char line[520];
    size_t n;
    FILE *f = fopen("bt3_autobattle_pending.txt", "rb");
    if (f == NULL) return;
    n = fread(line, 1, sizeof(line) - 1, f);
    fclose(f);
    line[n] = 0;
    remove("bt3_autobattle_pending.txt");
    if (n == 0) return;
    f = fopen("bt3_autobattle.log", "ab");
    if (f != NULL) { fprintf(f, "#? %s | SIN RESULTADO: el juego se cerro o fallo durante esta pelea\n", line); fclose(f); }
    fprintf(stderr, "bt3: auto battle: the last run ended during: %s\n", line);
}
static void ab_finish(void) {
    extern int Port_ModSelectMulti(void), Port_ModSelectWinningTeam(void);
    extern int BattleResult_IsAborted(void), BattleResult_HasWinner(void), BattleResult_GetWinnerSide(void);
    extern int BattleResult_IsKo(void), BattleResult_IsTimeUp(void), Battle_GetStage(void);
    char when[32], result[64];
    int secs, winner, n;
    time_t now;
    FILE *f;

    if (!sAbPending) return;
    if (sAbPair == 1) sAbStage = Battle_GetStage();
    sAbPending = 0;
    remove("bt3_autobattle_pending.txt");
    now = time(NULL);
    secs = (int)(now - sAbStart);
    strftime(when, sizeof(when), "%Y-%m-%d %H:%M", localtime(&now));
    if (sAbStuck) winner = -3;
    else if (BattleResult_IsAborted()) winner = -2;
    else if (Port_ModSelectMulti()) winner = Port_ModSelectWinningTeam();
    else winner = BattleResult_HasWinner() ? BattleResult_GetWinnerSide() : -1;
    if (winner == -3) snprintf(result, sizeof(result), "%s", sAbStuck == 2 ? "PARADA (nadie hacia dano o estaban congelados)" : "ATASCADA (15 min sin acabar, parada)");
    else if (winner == -2) snprintf(result, sizeof(result), "abandonada");
    else if (winner < 0) snprintf(result, sizeof(result), secs < 45 ? "empate (saltada o sin resultado)" : "empate");
    else snprintf(result, sizeof(result), "gana el equipo %d%s", winner + 1,
                  BattleResult_IsKo() ? " por KO" : BattleResult_IsTimeUp() ? " por tiempo" : " por salida del ring"); /* round 43: neither KO nor time: the loser touched the ground out of the ring (stages 4 / 27) */
    f = fopen("bt3_autobattle.log", "ab");
    if (f != NULL) {
        fprintf(f, "#%d %s | %s | escenario %d | %s | %d:%02d\n", sAbNum, when, sAbLine, Battle_GetStage(), result,
                secs / 60, secs % 60);
        fclose(f);
    }
    fprintf(stderr, "bt3: auto battle %d: %s (%d s)\n", sAbNum, result, secs);
    n = Port_Setting("auto_battles_count", 0);
    if (n > 0 && sAbNum >= n) {
        Port_SettingSave("auto_battles", 0);
        Port_SettingsWrite();
        fprintf(stderr, "bt3: auto battles: %d fights done, switched off\n", sAbNum);
        f = fopen("bt3_autobattle.log", "ab");
        if (f != NULL) {
            fprintf(f, "-- serie de %d peleas terminada --\n", sAbNum);
            fclose(f);
        }
    }
}

extern int Port_TowerFloor(void);
int __wrap_Progress_Main(int arg) {
    const char *path;
    PortStages_Init();
    PortSongs_Init();
    {
        extern void Port_VerifyStart(void); /* plat_verify.c: is the data the original disc's (in the background) */
        Port_VerifyStart();
    }
    port_stage_replace_init();
    path = getenv("BT3_REPLAY");

    if (path == NULL && getenv("BT3_DEMO") == NULL && getenv("BT2_STORY") == NULL) {
        /* Round 33: auto battles: the last one's result, then straight to the Team Battle select again */
        {   /* Round 180: the tower: the floor's result, read before the auto battle's own (the tests run both) */
            extern int Port_TowerFloor(void), Port_TowerResult(int winner, int aborted);
            extern int Port_ModSelectMulti(void), Port_ModSelectWinningTeam(void);
            extern int BattleResult_IsAborted(void), BattleResult_HasWinner(void), BattleResult_GetWinnerSide(void);
            if (Port_TowerFloor() > 0 && gProgress != NULL) {
                int won = Port_ModSelectMulti() ? Port_ModSelectWinningTeam() : BattleResult_HasWinner() ? BattleResult_GetWinnerSide() : -1;
                Port_TowerResult(won, BattleResult_IsAborted());
            }
        }
        ab_finish();
        {   /* BT2_MENU=<n> (testing): the n-th time the menus open, straight to the chapter set in the settings, as the
               main menu does it */
            static int visits;
            const char *e = getenv("BT2_MENU");
            if (e != NULL && ++visits == atoi(e) && gProgress != NULL && gSaveData != NULL) {
                extern void Port_ModSelectClear(void);
                gProgress->flags &= ~0x40; /* MPROG_FIRST_RUN */
                Port_SettingSave("auto_battles", 0);
                gProgress->mode = 79; /* MPROG_MODE_BT2 */
            }
        }
        {   /* BT3_TOWER_CPU=1..3 (testing): straight to the tower, the waves or the rumble with nobody playing, once */
            static int gone;
            const char *e = getenv("BT3_TOWER_CPU");
            if (e != NULL && !gone && Port_TowerFloor() == 0 && gProgress != NULL && gSaveData != NULL) {
                extern int Port_ModesChoosePlayers(int, int);
                extern void Port_TowerPick(int);
                gone = 1;
                gProgress->flags &= ~0x40; /* MPROG_FIRST_RUN */
                if (atoi(e) == 9) { /* (9: the main menu) */
                    gProgress->mode = 4;
                } else {
                    Port_TowerPick(atoi(e));
                    gProgress->mode = Port_ModesChoosePlayers(atoi(e) == 3 ? 1 : 0, 0);
                }
                *(int *)((char *)gProgress + 0x620) = 0;
                *(int *)((char *)gProgress + 0x624) = 1;
            }
        }
        if (Port_AutoBattleOn() && gProgress != NULL && gSaveData != NULL) {
            extern int Port_ModesChoosePlayers(int, int);
            gProgress->mode = Port_ModesChoosePlayers(0, 1);
            *(int *)((char *)gProgress + 0x620) = 0;
            *(int *)((char *)gProgress + 0x624) = 1;
            ab_seed_once();
        }
        /* Private selector acceptance fixture, like the Story probe. The normal
         * launcher explicitly clears this variable. Keep real catalog/UI code. */
        {static int selected;
         if(getenv("BT3_SELECT_PROBE")&&!selected&&gProgress&&gSaveData){
             extern int Port_ModesChoosePlayers(int,int);
             selected=1;gProgress->flags&=~0x40; /* MPROG_FIRST_RUN */
             Save_UnlockAll(gSaveData);
             gProgress->mode=Port_ModesChoosePlayers(0,1);
             *(int *)((char *)gProgress+0x620)=0;
             *(int *)((char *)gProgress+0x624)=1;
         }}
        {
            int r;
            /* An online session (gs/net.c) goes straight to the versus mode's character select, with the game's
               default save and everything in it unlocked: the same on both sides. (The overlay's first-run part, the
               logos and the memory card check, still runs first; without picture: Port_NetWarp.) */
            if (Port_NetSession() && !sNetEntered && gProgress != NULL && gSaveData != NULL) {
                sNetEntered = 1;
                /* Mode 39 is the versus mode's character select. The versus menu in front of it (mode 38) only
                   leaves three choices behind, in this same record (DuelProgress, include/menu/menu_g.h): who
                   plays (+0x620: 1 = 1P vs 2P), the battle type (+0x624: 0 = single) and the DP limit (+0x630).
                   They are set here, so the session opens on the character select itself. Going back from it
                   leads to the versus menu, where the host can change the battle type; back from there ends the
                   session. (After a battle the game itself returns to mode 39.) */
                /* Since 0.1.15 the host chooses the battle type, the DP limit and the time limit in the lobby window
                   (gs/net.c: Port_NetRules, the same on both sides). The versus menu is not shown at all: a team
                   or DP battle opens on the team select (mode 40), and going back from either select ends the
                   session (Duel_Main). The time limit is rule 0 of the battle settings in the save (+0xC34). */
                {
                    int type, dp, time;
                    Port_NetRules(&type, &dp, &time);
                    gProgress->mode = type != 0 ? 40 : 39;
                    *(int *)((char *)gProgress + 0x620) = 1;
                    *(int *)((char *)gProgress + 0x624) = type;
                    *(int *)((char *)gProgress + 0x630) = dp;
                    Save_UnlockAll(gSaveData);
                    *(int *)((char *)gSaveData + 0xC34) = time;
                    {
                        /* the match's seed, the host's draw (gs/net.c): the same on both copies, at the same point */
                        /* Both of the game's generators, the way Rand_Init (src/sys/rand.c) seeds them at start-up:
                           the C library's, then the twister from four of its numbers. "Random" at the character
                           select, the random stage and song draw from the twister (Rand_Range). */
                        extern unsigned Port_NetSeed(void);
                        extern void Port_Srand(unsigned seed);
                        extern int Port_Rand(void);
                        extern void Rand_SeedByArray(unsigned *key, int keyLen);
                        if (Port_NetSeed() != 0) {
                            unsigned key[4];
                            int k;
                            Port_Srand(Port_NetSeed());
                            for (k = 0; k < 4; k++) {
                                key[k] = (unsigned)Port_Rand();
                            }
                            Rand_SeedByArray(key, 4);
                        }
                    }
                    fprintf(stderr, "bt3: net: rules: %s%s, time limit %s\n", type == 0 ? "single battle" : type == 1 ? "team battle" : "DP battle",
                            type == 2 ? (dp == 0 ? " (10)" : dp == 1 ? " (15)" : " (20)") : "",
                            time == 0 ? "60" : time == 1 ? "90" : time == 2 ? "180" : time == 3 ? "240" : "none");
                }
            }
            gPortMenuMode = 1; /* the renderer treats all 2D as one centred 4:3 page while the menus run */
            r = __real_Progress_Main(arg);
            gPortMenuMode = 0;
            sMenuScene3D = 0; /* (a fight follows: its own light again) */
            sFromMenu = 1; /* a battle set up by the real menus follows: the traces apply to it too */
            return r;
        }
    }
    if (sBattles > 0 && getenv("BT2_STORY") != NULL) {
        extern int Bt2Story_Next(void);
        int more;
        gPortMenuMode = 1; /* (the result screen is a menu) */
        more = Bt2Story_Next();
        gPortMenuMode = 0;
        if (more) {
            return 0;
        }
    }
    if (sBattles++ > 0) {
        printf("bt3: battle finished\n");
        exit(0);
    }
    if (getenv("BT2_STORY") != NULL) {
        /* the second archive (songs, voices, added files) is opened by the menus' first screen, which this skips */
        extern int File_LoadPartitionNw(int pt);
        File_LoadPartitionNw(2);
    }
    if (path != NULL) {
        static uint8_t buf[REPLAY_FILE_SIZE] __attribute__((aligned(16)));
        FILE *fp = fopen(path, "rb");

        if (fp == NULL || fread(buf, 1, sizeof(buf), fp) != sizeof(buf)) {
            fprintf(stderr, "bt3: cannot read replay %s (0x%X bytes expected)\n", path, REPLAY_FILE_SIZE);
            exit(2);
        }
        fclose(fp);
        Battle_ClearWork();
        if (!BattleReplay_Load(buf + REPLAY_HEADER, REPLAY_BLOCK)) {
            fprintf(stderr, "bt3: %s is not a replay this version accepts\n", path);
            exit(2);
        }
        printf("bt3: replay %s\n", path);
    } else if (getenv("BT2_STORY") != NULL) {
        /* BT2_STORY=<file> (testing): straight to a scene of BT2's story (src/battle/bt2_story.c) */
        extern void Bt2Story_StartPart(int scene);
        extern int Port_Bt2HasFile(int n);
        if (!Port_Bt2HasFile(atoi(getenv("BT2_STORY")))) {
            fprintf(stderr, "bt2 story: scene %s is not installed\n", getenv("BT2_STORY"));
            exit(2);
        }
        {
            extern void Bt2Story_SetLevel(int level); /* round 189: at the level set, as from the menu */
            extern int Port_Setting(const char *key, int fallback);
            int level = Port_Setting("bt2_level", 0);
            Bt2Story_SetLevel(level < 0 ? 0 : level > 2 ? 2 : level);
        }
        Bt2Story_StartPart(atoi(getenv("BT2_STORY")));
        printf("bt3: BT2 story scene %s\n", getenv("BT2_STORY"));
    } else {
        if(getenv("BT3_BIG_BEAM_FIXTURE")){
            extern void Port_BigBeamFixtureSetup(int,int,int);
            int defender=91,attacker=25,slot=2;
            if(sscanf(getenv("BT3_BIG_BEAM_FIXTURE"),"%d,%d,%d",&defender,&attacker,&slot)!=3||defender<0||defender>329||attacker<0||attacker>329||slot<2||slot>4){fprintf(stderr,"bt3: invalid private beam fixture\n");exit(2);}
            Port_BigBeamFixtureSetup(defender,attacker,slot);
        }else Demo_SetupBattle();
        printf("bt3: attract-demo battle\n");
        /* BT3_CHARA=<id> (and BT3_COSTUME=<n>, BT3_VARIANT=1 for the damaged model): side 0's fighter of the demo
           battle, for looking at one character's model without going through the menus */
        if (getenv("BT3_CHARA") != NULL) {
            extern struct { int chara, costume, variant; } GAME_PTR BattleSide_GetMember(int side, int index);
            BattleSide_GetMember(0, 0)->chara = atoi(getenv("BT3_CHARA"));
            BattleSide_GetMember(0, 0)->costume = getenv("BT3_COSTUME") != NULL ? atoi(getenv("BT3_COSTUME")) : 0;
            BattleSide_GetMember(0, 0)->variant = getenv("BT3_VARIANT") != NULL;
            printf("bt3: side 0 is character %d, costume %d\n", BattleSide_GetMember(0, 0)->chara, BattleSide_GetMember(0, 0)->costume);
        }
    }
    fflush(stdout);
    return 0;
}

/* Overlay_Load reads the menu overlay to its PS2 address: there is nothing to read on PC (size 0). */
int sceOpen(char *name, int flags) { (void)name; (void)flags; return 3; }
int sceLseek(int fd, int offset, int whence) { (void)fd; (void)offset; (void)whence; return 0; }
int sceRead(int fd, void *buf, int size) { (void)fd; (void)buf; return size; }
int sceClose(int fd) { (void)fd; return 0; }

/*
 * BT3_TRACE=<n>: every n vertical blanks, print the state of the fight (sequence state, battle clock words, health
 * and position of the two fighters). Read-only; called from the vertical blank (plat_stub.c).
 */
/* Round 169, reading fights from their recorded input, without a window:
     BT3_REPLAY_REC=<file>  the fight is played under a replay's rules and written as a replay save file at its end
     BT3_FIGHT_LOG=<file>   one line per tick: both fighters' state and input, in a recorded or a replayed fight */
extern int BattleReplay_IsPlaying(void);
extern void BattleReplay_KeepSetup(void);
extern void *BattleReplay_GetData(void), *BattleReplay_GetBuffer(int *size);
extern int BtlSeq_GetState(void);
int Port_ReplayPure(void) {
    static int on = -1;
    if (on < 0) on = getenv("BT3_REPLAY_REC") != NULL;
    return on;
}
int Port_FightLogOn(void) {
    static int on = -1;
    if (on < 0) on = getenv("BT3_FIGHT_LOG") != NULL || Port_ReplayPure();
    return on;
}
void Port_FightLogTick(const int *v, int n) {
    static FILE *fp;
    static int tick, saved, kept;
    const uint8_t *d = (const uint8_t *)BattleReplay_GetData();
    int s, k, state = BtlSeq_GetState();

    if (!kept) {
        kept = 1;
        if (Port_ReplayPure() && !BattleReplay_IsPlaying()) BattleReplay_KeepSetup();
    }
    if (fp == NULL && getenv("BT3_FIGHT_LOG") != NULL) fp = fopen(getenv("BT3_FIGHT_LOG"), "w");
    if (fp != NULL && state >= 2 && state <= 4) {
        fprintf(fp, "%d %d", tick++, state);
        for (k = 0; k < n; k++) fprintf(fp, " %d", v[k]);
        for (s = 0; s < 2; s++) { /* the track: 9000 stick pairs, 9000 button words, count, position */
            const uint8_t *t = d + 0xD2F8 * s;
            int at = *(const int *)(t + (BattleReplay_IsPlaying() ? 0xD2F4 : 0xD2F0)) - 1;
            if (at < 0) fprintf(fp, " -1 0 127 127");
            else fprintf(fp, " %d %x %d %d", at, *(const unsigned *)(t + 0x4650 + 4 * at), t[2 * at], t[2 * at + 1]);
        }
        fputc('\n', fp);
        if (state == 4) fflush(fp);
    }
    if (state >= 4 && !saved && Port_ReplayPure() && !BattleReplay_IsPlaying()) {
        static const uint8_t head[REPLAY_HEADER];
        int size = 0;
        void *buf = BattleReplay_GetBuffer(&size);
        FILE *out = fopen(getenv("BT3_REPLAY_REC"), "wb");
        saved = 1;
        if (out != NULL) {
            static const uint8_t tail[REPLAY_FILE_SIZE - REPLAY_HEADER - REPLAY_BLOCK];
            fwrite(head, 1, sizeof(head), out); fwrite(buf, 1, REPLAY_BLOCK, out); fwrite(tail, 1, sizeof(tail), out);
            fclose(out);
            fprintf(stderr, "bt3: replay written (%d bytes)\n", size);
        }
    }
    if (state >= 5) { /* the fight is over: nothing else to read */
        if (fp != NULL) fclose(fp);
        fflush(NULL);
        exit(0);
    }
}

/* A pointer variable of the game: 4 bytes wide in the 64-bit build too (port/tools/ptr32.py does this for the game's
   own files; a declaration written in a port file has to say it itself). */
extern struct { int state; } GAME_PTR gBtlSeq;
extern int *BtlSeq_GetClock(void);
extern int BtlCharApi_GetHp(int objId);
extern void BtlCharApi_GetPos(int objId, float *out);



/* Main-menu item 4, Dragon Net Battle, was confirmed (src/menu/menu_a.c): the settings code opens the online
   screen when it sees the request (port/src/gs/ui.cpp). Without a window nothing does. */
volatile int gPortNetMenuRequest;
void Port_NetMenuOpen(void) {
    gPortNetMenuRequest = 1;
}
/* (asked here and not in the game's file: there a pointer is 4 bytes wide in the 64-bit build, and getenv's is not) */
int Port_NetMenuListed(void) {
    const char *e = getenv("BT3_MENU_ITEM4");
    return e == NULL || atoi(e) != 0;
}

/* "Unlock everything" on the Cheats tab of the settings window (port/src/gs/ui.cpp): the game's own leftover debug
   function Save_UnlockAll (0x266088, no caller in the game): every character, stage, music track and item, the
   unlock flags, and the largest amount of Zenni. It changes the save in memory (the records list is emptied too);
   the game writes it to the card the next time it saves. The window only sets the request; it is carried out
   here, on the game's side, at a vertical blank. */


/* For gs/net.c's check that the two copies of an online match still compute the same game: a number made of what
   has to be the same on both at a vertical blank whatever each player's settings, view and system are. Where the
   game is (the start-up's end, the menu mode, whether the first-run part still runs) and, in a fight, the values
   BT3_HASH logs as the fight's own without the generator: both fighters' health and position, the sequence's
   state and the battle clock. (Not the whole state: each copy shows its own view, and two systems' programs keep
   other addresses in the game's memory.) */
unsigned long long Port_NetDigest(void) {
    struct { unsigned arrived; int mode, first, battle, seq, clock, hp[2]; unsigned pos[2][3]; } d;
    float q[4] __attribute__((aligned(16)));
    unsigned long long h = 0xCBF29CE484222325ull;
    const unsigned char *b = (const unsigned char *)&d;
    unsigned i;
    int k;

    memset(&d, 0, sizeof(d));
    d.arrived = sNetArrivedAt;
    if (gProgress != NULL) {
        d.mode = gProgress->mode;
        d.first = (gProgress->flags & 0x40) != 0;
    }
    if ((sBattles != 0 || sFromMenu) && gBtlSeq != NULL && gBtlSeq->state >= 2) {
        d.battle = 1;
        d.seq = gBtlSeq->state;
        d.clock = BtlSeq_GetClock()[0];
        for (k = 0; k < 2; k++) {
            d.hp[k] = BtlCharApi_GetHp(k);
            BtlCharApi_GetPos(k, q);
            memcpy(d.pos[k], q, 12);
        }
    }
    for (i = 0; i < sizeof(d); i++) { /* FNV-1a */
        h = (h ^ b[i]) * 0x100000001B3ull;
    }
    return h;
}

void Port_Trace(unsigned vblanks) {
    static int every = -1;
    float p[2][4] __attribute__((aligned(16)));
    unsigned u[2][3];
    int *clock;
    int i;

    {
        /* gs/state.c: BT3_HASH. With it, during a fight, the fight's own values: both fighters' health and
           position, the battle clock and the C library generator's state. Two players' machines differ in much
           (each has its own view, its own picture shape); these have to be the same on both. */
        extern void Port_StateLog(unsigned vblank, const void *fight, unsigned fightSize);
        extern unsigned long long gPortRandNext;
        struct { int hp[2]; unsigned pos[2][3]; int clock; unsigned long long rnd; } f;
        int battle = (sBattles != 0 || sFromMenu) && gBtlSeq != NULL && gBtlSeq->state >= 2;

        if (battle && getenv("BT3_HASH") != NULL) {
            float q[4] __attribute__((aligned(16)));
            int k;
            memset(&f, 0, sizeof(f));
            for (k = 0; k < 2; k++) {
                f.hp[k] = BtlCharApi_GetHp(k);
                BtlCharApi_GetPos(k, q);
                memcpy(f.pos[k], q, 12);
            }
            f.clock = BtlSeq_GetClock()[0];
            f.rnd = gPortRandNext;
            Port_StateLog(vblanks, &f, sizeof(f));
        } else {
            Port_StateLog(vblanks, NULL, 0);
        }
    }
    if (sNetEntered && sNetArrivedAt == 0 && gProgress != NULL && !(gProgress->flags & 0x40)) {
        sNetArrivedAt = vblanks;
    }
    if (Port_NetWarp() && sNetEntered && gProgress != NULL && !(gProgress->flags & 0x40)) {
        Port_NetArrived(); /* the logos and the card check are over: the character select is next, with picture and sound */
    }
    if (gPortUnlockAll) {
        gPortUnlockAll = 0;
        {extern int Port_UnlockContentAll(void);if (Port_UnlockContentAll()) {
            gPortUnlockDone = 1;
            printf("bt3: content unlocked; progress preserved\n");
            fflush(stdout);
        }}
    }
    if (every < 0) {
        every = getenv("BT3_TRACE") != NULL ? atoi(getenv("BT3_TRACE")) : 0;
    }
    /* BT3_AT=<tick>[,<tick>...]: when the battle clock first shows one of these tick counts, print the fight state
       and write the heap to port/build/heap_<tick>.bin (to compare with console save states made at those ticks). */
    if ((sBattles != 0 || sFromMenu) && gBtlSeq != NULL && gBtlSeq->state >= 2 && getenv("BT3_AT") != NULL) {
        static unsigned last = 0xFFFFFFFFu;
        unsigned now = (unsigned)BtlSeq_GetClock()[0];

        if (now != last) {
            const char *t = getenv("BT3_AT");

            last = now;
            while (*t != '\0') {
                if ((unsigned)strtoul(t, (char **)&t, 0) == now) {
                    char name[64];
                    FILE *fp;

                    snprintf(name, sizeof(name), "port/build/heap_%u.bin", now);
                    fp = fopen(name, "wb"); /* a developer's dump: skipped where port/build does not exist */
                    if (fp != NULL) {
                        fwrite(Port_Ptr(0x3BE730), 1, 0x1EFB014 - 0x3BE730, fp);
                        fclose(fp);
                    }
#if !defined(_WIN32) && !defined(__APPLE__) /* the linker symbols of an ELF program */
                    {   /* the game's global variables too: [__data_start, _end), base address first */
                        extern char __data_start[], _end[];
                        uint32_t base = (uint32_t)(uintptr_t)__data_start;

                        snprintf(name, sizeof(name), "port/build/glob_%u.bin", now);
                        fp = fopen(name, "wb");
                        if (fp != NULL) {
                            fwrite(&base, 4, 1, fp);
                            fwrite(__data_start, 1, (size_t)(_end - __data_start), fp);
                            fclose(fp);
                        }
                        snprintf(name, sizeof(name), "port/build/heap_%u.bin", now);
                    }
#endif
                    printf("bt3: tick %u (vblank %u, seq %d): hp %d %d; %s\n", now, vblanks, gBtlSeq->state,
                           BtlCharApi_GetHp(0), BtlCharApi_GetHp(1), name);
                    fflush(stdout);
                }
                if (*t == ',') {
                    t++;
                }
            }
        }
    }
    /* BT3_DUMP=<file>: 600 vertical blanks after the battle sequence reaches its last state, write the game heap
       (PS2 addresses 0x3BE730..0x1EFB014) to the file and stop: to be compared with a console memory dump. */
    if ((sBattles != 0 || sFromMenu) && gBtlSeq != NULL && gBtlSeq->state == 6 && getenv("BT3_DUMP") != NULL) {
        static unsigned since;

        if (since == 0) {
            since = vblanks;
        } else if (vblanks - since == 600) {
            FILE *fp = fopen(getenv("BT3_DUMP"), "wb");

            if (fp != NULL) {
                fwrite(Port_Ptr(0x3BE730), 1, 0x1EFB014 - 0x3BE730, fp);
                fclose(fp);
            }
            clock = BtlSeq_GetClock();
            printf("bt3: end of battle: gBtlSeq %p clock %08x %08x %08x %08x hp %d %d; heap dumped\n", (void *)gBtlSeq,
                   clock[0], clock[1], clock[2], clock[3], BtlCharApi_GetHp(0), BtlCharApi_GetHp(1));
            exit(0);
        }
    }
    if ((sBattles != 0 || sFromMenu) && gBtlSeq != NULL && getenv("BT3_TRACE_SEQ") != NULL) { /* when the battle sequence changes state */
        static int last = -1;
        if (gBtlSeq->state != last) {
            printf("seq: state %d begins at vertical blank %u\n", gBtlSeq->state, vblanks);
            fflush(stdout);
            last = gBtlSeq->state;
        }
    }
    if (every <= 0 || vblanks % (unsigned)every != 0 || sBattles == 0 || gBtlSeq == NULL || gBtlSeq->state < 2) {
        return;
    }
    clock = BtlSeq_GetClock();
    for (i = 0; i < 2; i++) {
        BtlCharApi_GetPos(i, p[i]);
        memcpy(u[i], p[i], 12);
    }
    /* BT3_CAMCHECK=<vblank>: test the pad fighter's line of sight (camera eye -> camera target) against EVERY
       triangle of the stage collision mesh, and say what the game's own sweep answers for the same segment. */
    if (getenv("BT3_CAMCHECK") != NULL && vblanks == (unsigned)atoi(getenv("BT3_CAMCHECK"))) {
        extern void *BtlChar_FindByObjId(int objId);
        extern struct { int nodeCount, unk4, unk8, nodeOfs, polyOfs, vtxOfs; } *gStgColMesh;
        extern void *ColMesh_GetPoly(void *mesh, int idx);
        extern void ColMesh_GetPolyVerts(void *mesh, void *poly, float *v0, float *v1, float *v2);
        extern int BtlCam_TraceStage(float *out, float *from, float *to, float *frac, int *hitObj);
        char *chr = BtlChar_FindByObjId(0);
        float *eye = (float *)(chr + 0x420), *tgt = (float *)(chr + 0x450);
        float v0[4] __attribute__((aligned(16))), v1[4] __attribute__((aligned(16))), v2[4] __attribute__((aligned(16)));
        float out[4] __attribute__((aligned(16))), frac = -1.0f;
        int n = gStgColMesh->unk4, hits = 0, obj = -1, k, r; /* unk4: taken as the polygon count */
        double d[3] = {tgt[0] - eye[0], tgt[1] - eye[1], tgt[2] - eye[2]};

        printf("camcheck: vblank %u, eye (%.2f %.2f %.2f) target (%.2f %.2f %.2f), %d polygons (counts in the header: %d, %d)\n", vblanks,
               (double)eye[0], (double)eye[1], (double)eye[2], (double)tgt[0], (double)tgt[1], (double)tgt[2], n, gStgColMesh->unk4,
               gStgColMesh->unk8);
        for (k = 0; k < n; k++) {
            double e1[3], e2[3], pv[3], tv[3], qv[3], det, u, v, t;
            int j;
            ColMesh_GetPolyVerts(gStgColMesh, ColMesh_GetPoly(gStgColMesh, k), v0, v1, v2);
            for (j = 0; j < 3; j++) { e1[j] = v1[j] - v0[j]; e2[j] = v2[j] - v0[j]; tv[j] = eye[j] - v0[j]; }
            pv[0] = d[1] * e2[2] - d[2] * e2[1]; pv[1] = d[2] * e2[0] - d[0] * e2[2]; pv[2] = d[0] * e2[1] - d[1] * e2[0];
            det = e1[0] * pv[0] + e1[1] * pv[1] + e1[2] * pv[2];
            if (det > -1e-9 && det < 1e-9) { continue; }
            u = (tv[0] * pv[0] + tv[1] * pv[1] + tv[2] * pv[2]) / det;
            qv[0] = tv[1] * e1[2] - tv[2] * e1[1]; qv[1] = tv[2] * e1[0] - tv[0] * e1[2]; qv[2] = tv[0] * e1[1] - tv[1] * e1[0];
            v = (d[0] * qv[0] + d[1] * qv[1] + d[2] * qv[2]) / det;
            t = (e2[0] * qv[0] + e2[1] * qv[1] + e2[2] * qv[2]) / det;
            if (u >= 0 && v >= 0 && u + v <= 1 && t >= 0 && t <= 1) {
                unsigned flags;
                memcpy(&flags, ColMesh_GetPoly(gStgColMesh, k), 4);
                if (hits++ < 6) {
                    printf("camcheck:   polygon %d crosses the line of sight at %.3f of the way (first word %08x)\n", k, t, flags);
                }
            }
        }
        r = BtlCam_TraceStage(out, eye, tgt, &frac, &obj);
        printf("camcheck: %d polygons cross the line of sight; the game's sweep (eye -> target) returns %d, fraction %.3f, zone %d\n", hits, r,
               (double)frac, obj);
        r = BtlCam_TraceStage(out, tgt, eye, &frac, &obj);
        printf("camcheck: the game's sweep the other way (target -> eye) returns %d, fraction %.3f, zone %d\n", r, (double)frac, obj);
        fflush(stdout);
    }
    {   /* the pad fighter's camera: eye position (fighter block + 0x420) against the ground height under the fighter */
        extern float BtlCharApi_GetGroundY(int objId);
        extern void *BtlChar_FindByObjId(int objId);
        float *chr = BtlChar_FindByObjId(0);
        if (chr != NULL && getenv("BT3_TRACE_CAM") != NULL) {
            float *eye = (float *)((char *)chr + 0x420), g = BtlCharApi_GetGroundY(0);
            unsigned ue[3], ug;
            memcpy(ue, eye, 12);
            memcpy(&ug, &g, 4);
            printf("cam tick %u eye %08x %08x %08x ground %08x\n", (unsigned)clock[0], ue[0], ue[1], ue[2], ug);
        }
    }
    printf("vb %7u seq %d clock %08x %08x %08x %08x | hp %6d %6d | p0 %08x %08x %08x | p1 %08x %08x %08x\n", vblanks,
           gBtlSeq->state, clock[0], clock[1], clock[2], clock[3], BtlCharApi_GetHp(0), BtlCharApi_GetHp(1),
           u[0][0], u[0][1], u[0][2], u[1][0], u[1][1], u[1][2]);
    fflush(stdout);
}

/* BT3_SONG_DEBUG=1: where the stage select asks for an added song's name to be drawn, whenever that changes
   (the menu's state, the song, the name clip's parent position and its own offset, in the game's 512 x 448). */
void Port_SongDebug(int state, int idx, int px, int py, int cx, int cy) {
    static int last[6] = {-99, -99, -99, -99, -99, -99};
    int now[6];
    now[0] = state; now[1] = idx; now[2] = px; now[3] = py; now[4] = cx; now[5] = cy;
    if (getenv("BT3_SONG_DEBUG") != NULL && memcmp(now, last, sizeof(now)) != 0) {
        memcpy(last, now, sizeof(now));
        fprintf(stderr, "song name: menu state %d, added song %d, parent at %d,%d, clip offset %d,%d -> drawn at %d,%d\n", state, idx, px, py, cx, cy,
                px + cx, py + cy);
    }
}
