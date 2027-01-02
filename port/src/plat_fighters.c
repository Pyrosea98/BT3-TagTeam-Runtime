#include "tag_tournament_port.h"
#include "plat_beta25.h"
#include "b8_selection_rules.h"
#include "mod_power_units.h"
#include "mod_power_display.h"
#include "mod_multiverse.h"
#include "mod_super_exp.h"
#include "mod_costume_variants.h"
#include "mod_costume_r88.h"
/*
 * Extra fighters (the experiment of more than two fighters): who they are, and whether a fight has them.
 *
 * The battle code (src/battle) asks through port/include/port_fighters.h: how many extra fighters the fight has
 * (Port_FightExtras, 0..PORT_EXTRA_MAX) and for extra k its character, costume, team and computer level. Extra k
 * is roster index 2 + k; fighters 0 and 1 are the two sides' own. The answers are decided ONCE PER FIGHT, by
 * Port_ExtraSetup, which the loader calls just before it asks for the fighters' models: a setting changed in the
 * middle of a fight changes the next one, and a fight never sees two answers. (Port_ThirdFighter, Port_ThirdTeam
 * and Port_ThirdLevel are extra 0 by its older name.)
 *
 * Where the answers come from, the first that applies:
 *   - the environment (the tests), in every kind of fight:
 *       BT3_EXTRA_FIGHTERS=<character>:<team>[:<level>],<character>:<team>,...   any number up to PORT_EXTRA_MAX;
 *                         team 0 is player 1's, 1 player 2's, 2 and up are further teams; level 0..29
 *       BT3_THIRD_FIGHTER=<character 0..160>   one, with BT3_THIRD_TEAM (1 with player 2, the default; 0 with
 *                         player 1; 2 on its own) and BT3_THIRD_LEVEL (0..29)
 *   - the sides' own team rosters, when the setting modes_fight says so: 1 Team Battle, 2 Free-for-All (written
 *     by the menu code, cleared at the main menu; BT3_MODES_FIGHT=<n> stands in for it in a test, in any kind of
 *     fight). Every member the players picked on the game's own team select fights AT ONCE: fighter 0 is side 0's
 *     first member, fighter 1 side 1's, and the other members are the extra fighters, side 0's first. In a Team
 *     Battle a fighter's team is its side; in a Free-for-All everyone is alone. The loader hands the members ove
 *     (Port_ExtraAdd) and then leaves each side ONE member, so that the game's own switching of members has
 *     nothing to switch. Only in a fight of the versus menu, with no script, one view, not a replay.
 *   - else the settings' rows (the Experiments tab of the settings window, port/src/gs/ui.cpp, and the Training
 *     entry of the page of extra modes, plat_modes.c):
 *         extra_fighters   how many extra fighters (the Experiments switch), or modes_extras with modes_fight 3
 *         extraN_chara     extra N's characte
 *         extraN_team      its team: 0 player 1's, 1 player 2's, -1 a team of its own (team 2 + N)
 *         extraN_level     its computer level, 0..29
 *     From the settings a fight gets them only when it is a plain one against one of Duel or of the training
 *     mode: no script, one member a side, one view, not a replay.
 *
 * Whatever asked, there are none in an online match (the two copies must compute the game's own fight), and a
 * character whose files are not in the data folder is left out (the loader would wait for them for ever).
 *
 * The characters' names for the window are read from the player's own data (the versus select's text in the
 * first menu archive): nothing of them is in the repository.
 */
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "gs/menu_labels.h"
#include "plat_beta8.h"
#include "v05_roster_rules.h"
#include "mod_select.h"
#include "plat_fighters.h"
#include "port_fighters.h"

#ifndef GAME_PTR
#if defined(__x86_64__) && defined(__clang__)
#undef __ptr32
#undef __uptr
#define GAME_PTR *__ptr32 __uptr
#else
#define GAME_PTR *
#endif
#endif
struct PortProgressStub { int unk0, baseFile; };
extern struct PortProgressStub GAME_PTR gProgress;
__attribute__((weak)) struct PortProgressStub GAME_PTR gProgress = NULL;
#define CHARA_COUNT 2048  /* stock roster, Beta 8 aliases, Beta 2.5 (330..450), Multiverse (451..522), Super Expansion (523+) */
#define NAME_COUNT CHARA_COUNT /* Beta8: the mod's named roster goes past the stock 161 */
#define EXTRA_MAX PORT_EXTRA_MAX /* extra fighters a fight can have so far */
#define FILE_CHARA 0x590 /* file ids of character c: c * 10 + this is its model, + 8 and + 9 its two animation files
                            (what battle_load.c asks for) */

extern int Port_Setting(const char *name, int def); /* plat_settings.c */
extern void Port_SettingSave(const char *name, int value);
extern void Port_SettingsWrite(void);
__attribute__((weak)) int Battle_GetMode(void) { return 0; }
extern int Port_FilePath(int ptid, int flid, const char *fname, char *out, int size); /* plat_file.c */
extern int Port_NetActive(void);                                    /* gs/net.c */
extern int PortA11y_Utf8(char *out, int cap, const uint16_t *str); /* gs/a11y.c: the game's text as UTF-8 */

/* The fight's answers (set by Port_ExtraSetup on the game's thread, read by it). */
typedef struct FightExtra {
    int chara, costume, team, level;
    int member; /* side * 8 + index of the member of the battle setup it was made from, -1: none */
    int pad;    /* the controller that plays it (Local players), -1: the computer */
    int consumed; /* a fusion merged it: it is out of the fight and cannot partner again */
} FightExtra;
static FightExtra sFight[PORT_EXTRA_MAX];
static int sFightCount;
static int sFightRoster; /* PORT_MODE_TEAM or PORT_MODE_FFA while the sides' members are being handed over, and after */
static const char *sFightFrom = ""; /* who asked, for the log */
static int sFightSplit; /* the fight being set up is a split-screen one (two players) */
/* What the last set-up decided, for the window (one of PORT_EXTRA_*; an int, the window is another thread's). */
enum { EXTRA_NONE, EXTRA_IN, EXTRA_MODE, EXTRA_TEAMS, EXTRA_SPLIT, EXTRA_REPLAY, EXTRA_SCRIPT, EXTRA_ONLINE, EXTRA_FILES };
static volatile int sLast = EXTRA_NONE;

/* The name of a setting of entry `index`: "extra0_chara", "extra1_team", ... (into the caller's buffer: the window's
   thread asks too). */
typedef char SettingName[24];
static const char *setting_name(SettingName out, int index, const char *what) {
    snprintf(out, sizeof(SettingName), "extra%d_%s", index, what);
    return out;
}

/* The settings, held to their ranges (the file may have been written by hand). */
int Port_ExtraCount(void) {
    int n = Port_Setting("extra_fighters", 0);
    return n < 0 ? 0 : n > EXTRA_MAX ? EXTRA_MAX : n;
}

/* Local players (the Experiments tab; setting local_players, 2..4): in a two-player Team Battle or Free-for-All of
   the modes page, controller 3 plays team 1's second member and controller 4 team 2's; the screen is then in
   quarters (src/battle/btl_cam.c). 2: the game's own two. */
/* Round 143: a diary of the game's own. Over `cap` bytes when first opened in a session, it is kept as name.old and begun again. */
FILE *Port_LogOpen(const char *name, unsigned cap) {
    static const char *seen[8]; static int n; int i; long sz; FILE *f; char old[96];
    for (i = 0; i < n; i++) if (!strcmp(seen[i], name)) return fopen(name, "a");
    if (n < 8) seen[n++] = name;
    f = fopen(name, "rb");
    if (f) { fseek(f, 0, SEEK_END); sz = ftell(f); fclose(f);
        if (sz < 0 || (unsigned)sz > cap) { snprintf(old, sizeof(old), "%s.old", name); remove(old); rename(name, old); } }
    return fopen(name, "a");
}
#include "mod_coop_native.inc"
static int sMatchPlayers;
/* Match selection is transient; never overwrite the saved local setup. */
int Port_LocalPlayersPreference(void) {
    int n=Port_Setting("local_players",2);return n<2?2:n>4?4:n;
}
void Port_LocalPlayersMatchSet(int n) {
    __atomic_store_n(&sMatchPlayers,n<=0?0:n<2?2:n>4?4:n,__ATOMIC_RELAXED);
}
int Port_LocalPlayers(void) {
    int match=__atomic_load_n(&sMatchPlayers,__ATOMIC_RELAXED);
    int n=Port_TagTourActive()?Port_TagTourConfig(0):match?match:Port_LocalPlayersPreference();
    return n<2?2:n>4?4:n;
}

/* The loader asks before anything is loaded (battle_load.c, Port_LoadExtras): is this a fight of three or fou
   local players? A Team Battle or Free-for-All of the modes page with more than two fighters, Local players 3 o
   4, chosen for one player or for two: the loader then makes it a two-player split-screen fight (side 2 played
   on controller 2) and the screen goes into quarters. */
static int fight_mode(int *forced);
int Port_LocalQuadFight(int mode, int members0, int members1, int replay, int script) {
    int forced = 0, page = fight_mode(&forced);

    if(Port_ModSelectPlanCount()&&!replay&&!script&&(mode==0||mode==6)&&Port_LocalPlayers()>=3)return 1;
    return !Port_TagTourActive() && !Port_NetActive() && Port_LocalPlayers() >= 3 && (page == PORT_MODE_TEAM || page == PORT_MODE_FFA || Port_CoopTraining()) &&
           members0 + members1 > 2 && (forced || mode == 0 || (mode == 6 && Port_CoopTraining())) && !replay && !script;
}
void Port_LocalPlayersSet(int n) {
    Port_SettingSave("local_players", n < 2 ? 2 : n > 4 ? 4 : n);
    Port_SettingsWrite();
}
int Port_ExtraChara(int index) {
    SettingName name;
    int c = index >= 0 && index < EXTRA_MAX ? Port_Setting(setting_name(name, index, "chara"), 0) : 0;
    return c < 0 || c >= CHARA_COUNT ? 0 : c;
}
int Port_ExtraTeam(int index) { /* 0, 1: a player's team; -1: its own */
    SettingName name;
    int t = index >= 0 && index < EXTRA_MAX ? Port_Setting(setting_name(name, index, "team"), 1) : 1;
    return t < -1 || t > 1 ? 1 : t;
}
int Port_ExtraLevel(int index) {
    SettingName name;
    int v = index >= 0 && index < EXTRA_MAX ? Port_Setting(setting_name(name, index, "level"), 13) : 13;
    return v < 0 ? 0 : v > 29 ? 29 : v;
}
void Port_ExtraSetFighter(int index, int chara, int team, int level) { /* (the caller writes the file) */
    SettingName name;

    if (index < 0 || index >= EXTRA_MAX) {
        return;
    }
    Port_SettingSave(setting_name(name, index, "chara"), chara);
    Port_SettingSave(setting_name(name, index, "team"), team);
    Port_SettingSave(setting_name(name, index, "level"), level);
}
void Port_ExtraSet(int count, int index, int chara, int team, int level) {
    if (index < 0 || index >= EXTRA_MAX) {
        return;
    }
    Port_SettingSave("extra_fighters", count);
    Port_ExtraSetFighter(index, chara, team, level);
    Port_SettingsWrite();
}

/* 1 when the three files a fight reads for character `chara` are in the data folder and not empty. `why`: the
   first one that is not, for the window and the log. */
static int extra_costume_ok(int chara,int costume,char *why,int size) {
    static const int kFiles[3] = {0, 8, 9};
    char path[1024];
    int i;

    if (chara < 0 || chara >= CHARA_COUNT || (chara>=161&&chara<=164&&Port_Beta8StockAlias(chara)<0)) {
        snprintf(why, (size_t)size, "there is no character %d (0..%d)", chara, CHARA_COUNT - 1);
        return 0;
    }
    for (i = 0; i < 3; i++) {
        int id = chara * 10 + FILE_CHARA + kFiles[i]; /* (ids from 1 are the second archive's files, from 0) */
        int volume=1,entry=id-1;
        {int routed=Port_Beta8FileId(chara,costume,0,i);if(routed>=0){volume=(routed>>24)&63;entry=routed&0xffffff;}else if(chara>160){snprintf(why,(size_t)size,"no verified bundle for character %d costume %d",chara,costume);return 0;}}
        FILE *fp = Port_FilePath(volume, entry, NULL, path, sizeof(path)) ? fopen(path, "rb") : NULL;
        long bytes = 0;
        if (fp != NULL) {
            fseek(fp, 0, SEEK_END);
            bytes = ftell(fp);
            fclose(fp);
        }
        if (bytes <= 0) {
            snprintf(why, (size_t)size, "its %s file (%05d.bin) is %s the game data", i == 0 ? "model" : "animation", id - 1,
                     fp != NULL ? "empty in" : "not in");
            return 0;
        }
    }
    return 1;
}

/* One more extra fighter for the fight being set up. 0: not taken (the table is full, there is no such character,
   its files are missing: the reason is logged, and kept for the window). */
int Port_ExtraCharaOk(int chara,char *why,int size){return extra_costume_ok(chara,0,why,size);}

static int fight_add(int chara, int costume, int team, int level, int member) {
    char why[160];
    FightExtra *f;

    if (sFightCount >= PORT_EXTRA_MAX) {
        fprintf(stderr, "bt3: extra fighter: character %d is left out (a fight has %d fighters at most)\n", chara, PORT_FIGHTER_MAX);
        return 0;
    }
    if (!extra_costume_ok(chara,costume,why,sizeof(why))) {
        fprintf(stderr, "bt3: extra fighter: character %d is left out (%s)\n", chara, why);
        sLast = EXTRA_FILES;
        return 0;
    }
    f = &sFight[sFightCount++];
    f->chara = chara;
    f->costume = costume < 0 ? 0 : costume;
    f->team = team < 0 ? 0 : team >= PORT_TEAM_MAX ? PORT_TEAM_MAX - 1 : team;
    f->level = level > 29 ? 29 : level;
    f->member = member;
    f->consumed = 0;
    return 1;
}

#include "mod_select_runtime.inc"
#include "mod_lychee_ghosts.inc"

/* BT3_EXTRA_FIGHTERS=<character>:<team>[:<level>],... (the tests): any number of extra fighters, in any fight. */
static void fight_from_list(const char *p) {
    while (*p != '\0') {
        char *end;
        long chara = strtol(p, &end, 10), team = 1, level = -1;

        if (end == p) {
            break;
        }
        if (*end == ':') {
            team = strtol(end + 1, &end, 10);
            if (*end == ':') {
                level = strtol(end + 1, &end, 10);
            }
        }
        fight_add((int)chara, 0, (int)team, (int)level, -1);
        p = end;
        while (*p == ',' || *p == ' ') {
            p++;
        }
    }
}

/* The mode the fights of now are of: the page's or the menu flow's setting, or BT3_MODES_FIGHT in a test (which
   then holds for every kind of fight: `forced`). */
static int fight_mode(int *forced) {
    const char *e = getenv("BT3_MODES_FIGHT");

    *forced = e != NULL;
    if (e != NULL) {
        int m = atoi(e);
        return m > PORT_MODE_NONE && m < PORT_MODE_COUNT ? m : PORT_MODE_NONE;
    }
    if (Port_TagTourActive()) return PORT_MODE_TEAM;
    if (Port_Setting("duel_team_battle", 0) && Battle_GetMode() == 0) {
        int battleType = gProgress != NULL ? ((int GAME_PTR)gProgress)[393] : 0;
        if (battleType != 0) return PORT_MODE_TEAM;
    }
    return Port_ModesFight();
}

static void fight_log(void) {
    int i;

    for (i = 0; i < sFightCount; i++) {
        fprintf(stderr, "bt3: extra fighter: character %d, team %d, level %d (%s)\n", sFight[i].chara, sFight[i].team, sFight[i].level,
                sFightFrom);
    }
    if (sFightCount > 1) {
        fprintf(stderr, "bt3: extra fighters: %d, so %d in the fight\n", sFightCount, sFightCount + 2);
    }
}

/* A fight is being loaded: does it have extra fighters? Called by the loader (BtlLoad_StepInitial) with the
   battle's mode (include/battle/battle_setup.h: 0 the versus menu's, 6 training), each side's number of members,
   and whether the picture is split, a replay is played, the fight has a script.
   Returns 0 when the fight's extra fighters are decided (none, or the table is filled), or PORT_MODE_TEAM /
   PORT_MODE_FFA when they are the sides' own members: the loader then hands those over with Port_ExtraAdd and
   ends with Port_ExtraDone. */
#include "grand_individual.h"
int Port_ExtraSetup(int mode, int members0, int members1, int split, int replay, int script) {
    static const char *const kWhy[] = {"", "", "this mode's fights are left as the game's own", "a side has more than one member",
                                       "the picture is split for two players", "a replay is being played",
                                       "the fight has a script", "an online match", ""};
    const char *list = getenv("BT3_EXTRA_FIGHTERS"), *env = getenv("BT3_THIRD_FIGHTER"), *e;
    int asked = 0, last = EXTRA_NONE, forced = 0, i;
    int page = fight_mode(&forced); /* the mode asked on the page of extra modes or by the menu flow, 0: none */
    int roster = page == PORT_MODE_TEAM || page == PORT_MODE_FFA || page == PORT_MODE_TRAINING;

    if(sMsReady)Port_ModSelectResult(-1);
    sMsFight=0;
    sFightCount = 0;
    lg_clear();
    sFightRoster = 0;
    sFightFrom = "";
    sFightSplit = split;
    sLast = EXTRA_NONE;
    if (Port_NetActive()) {
        /* (nothing of this in an online match, whoever asks) */
        if (list != NULL || env != NULL || (roster ? members0 + members1 > 2 : page != PORT_MODE_NONE ? Port_ModesCount() > 0 : Port_ExtraCount() > 0)) {
            sLast = EXTRA_ONLINE;
            fprintf(stderr, "bt3: extra fighter: not in this fight (%s)\n", kWhy[EXTRA_ONLINE]);
        }
        return 0;
    }
    if(mode==4 && Grand_Count() && !replay && !script){
        struct TTFighter fighter;
        sFightFrom="Gran Torneo One for all";
        for(int slot=2;slot<Grand_Count();slot++){
            Grand_Fighter(slot,&fighter);
            if(fight_add(fighter.character,fighter.costume,slot,-1,-1))
                sFight[sFightCount-1].pad=-1;
        }
        fight_log();return 0;
    }
    if (list == NULL && env == NULL && ms_fight_setup(mode,replay,script)) return 0;
    if (list != NULL) {
        sFightFrom = "BT3_EXTRA_FIGHTERS";
        fight_from_list(list);
        asked = 1;
    } else if (env != NULL) {
        int team = 1, level = -1;

        sFightFrom = "BT3_THIRD_FIGHTER";
        if ((e = getenv("BT3_THIRD_TEAM")) != NULL) {
            team = atoi(e) < 0 || atoi(e) > 2 ? 1 : atoi(e);
        }
        if ((e = getenv("BT3_THIRD_LEVEL")) != NULL) {
            level = atoi(e);
        }
        if (atoi(env) >= 0) {
            fight_add(atoi(env), 0, team, level, -1);
            asked = 1;
        }
    } else if (roster) {
        /* The sides' own members, all at once. (A fight of one member a side is the game's own fight of two.) */
        if (members0 + members1 > 2) {
            asked = 1;
            if (!forced && mode != 0 && !(mode==4&&Port_TagTourActive()) && !(mode==6&&page==PORT_MODE_TRAINING)) {
                last = EXTRA_MODE;
            } else if (script) {
                last = EXTRA_SCRIPT;
            } else if (replay) { /* (split screen: two players, or four in quarters; each part its own HUD) */
                last = EXTRA_REPLAY;
            } else {
                sFightRoster = page;
                sFightFrom = Port_ModesName(page);
                return page;
            }
        }
    } else if (page != PORT_MODE_NONE ? Port_ModesCount() > 0 : Port_ExtraCount() > 0) {
        int count = page != PORT_MODE_NONE ? Port_ModesCount() : Port_ExtraCount();

        asked = 1;
        if (!forced && (page != PORT_MODE_NONE ? mode != 6 : mode != 0 && mode != 6)) {
            last = EXTRA_MODE; /* (the page's choice is for the kind of fight it led into, and no other) */
        } else if (script) {
            last = EXTRA_SCRIPT;
        } else if (members0 != 1 || members1 != 1) {
            last = EXTRA_TEAMS;
        } else if (split) {
            last = EXTRA_SPLIT;
        } else if (replay) {
            last = EXTRA_REPLAY;
        } else {
            sFightFrom = page != PORT_MODE_NONE ? "the modes page: Training" : "the settings";
            for (i = 0; i < count; i++) {
                int team = Port_ExtraTeam(i);
                /* (a team of its own: the first number no player and no extra fighter before it has) */
                fight_add(Port_ExtraChara(i), 0, team < 0 ? 2 + i : team, Port_ExtraLevel(i), -1);
            }
        }
    }
    if (sFightCount > 0) {
        last = EXTRA_IN;
        fight_log();
    } else if (asked) {
        if (sLast == EXTRA_FILES) {
            last = EXTRA_FILES;
        } else {
            fprintf(stderr, "bt3: extra fighter: not in this fight (%s)\n", kWhy[last]);
        }
    }
    sLast = last;
    if (getenv("BT3_EXTRA_FLIP") != NULL) {
        /* (the experiment's tool) Testing without a person at the window: the switch is turned over after every
           set-up, as if the player had done it during the fight, so a run of several fights has them with and
           without in turn. */
        Port_SettingSave("extra_fighters", Port_ExtraCount() > 0 ? 0 : 1);
    }
    return 0;
}

/* The loader hands over a member of a side's team (Port_ExtraSetup returned a roster mode): `side` and `index`
   say which. Its team is its side in a Team Battle and its own in a Free-for-All; its level is the member's, where the member has one (a player's own team has none: -1, and the
   battle code gives it the other side's). Returns 1 if it is in the fight. */
int Port_ExtraAdd(int side, int index, int chara, int costume, int level) {
    if (sFightRoster == 0) {
        return 0;
    }
    return fight_add(chara, costume, sFightRoster == PORT_MODE_FFA ? 2 + sFightCount : side != 0, level < 0 ? -1 : level,
                     side * 8 + index);
}
void Port_ExtraDone(void) {
    int local = Port_LocalPlayers(), pad, k, pass;
    if(sMsFight)return; /* explicit draft owners: no old side*8 member remapping */

    /* Local players 3 and 4 (a split-screen fight of the sides' own members): controller 3 plays team 1's second
       member, controller 4 team 2's; a team without one leaves its player the first fighter nobody plays. */
    for (k = 0; k < sFightCount; k++) {
        sFight[k].pad = -1;
    }
    for (pad = 2; sFightSplit && sFightRoster != 0 && pad < local; pad++) {
        for (pass = 0; pass < 2; pass++) {
            for (k = 0; k < sFightCount; k++) {
                int m = sFight[k].member;
                if (sFight[k].pad < 0 && (pass == 1 || m == (pad - 2) * 8 + 1)) {
                    sFight[k].pad = pad;
                    break;
                }
            }
            if (k < sFightCount) {
                break;
            }
        }
    }
    if(Port_CoopActive())for(k=0;k<sFightCount;k++){int m=sFight[k].member;sFight[k].pad=Port_CoopMemberPad(m/8,m%8);}
    if(Port_TagTourActive())for(k=0;k<sFightCount;k++){int m=sFight[k].member;sFight[k].pad=Port_TagTourMemberPad(m/8,m%8);}
    if (sFightCount > 0) {
        sLast = EXTRA_IN;
        fight_log();
    }
}

/* What the last fight's set-up decided (EXTRA_*), for the window. */
int Port_ExtraLast(void) {
    return sLast;
}

/* The battle code's questions, answered for the fight being loaded or fought. */
int Port_FightExtras(void) {
    return sFightCount;
}
/* Round 83: who owns a battle object (recorded when a fighter's model is bound, at fight start and on every
   load / transformation), so the T-pose fallback log can name the character and costume. */
static struct { void *obj; int chara, costume; } sObjOwn[16];
void Port_ObjOwnerNote(void *obj, int chara, int costume) {
    int k, free_k = -1;
    if (!obj) return;
    for (k = 0; k < 16; k++) { if (sObjOwn[k].obj == obj) { free_k = k; break; } if (free_k < 0 && !sObjOwn[k].obj) free_k = k; }
    if (free_k < 0) free_k = 0;
    sObjOwn[free_k].obj = obj; sObjOwn[free_k].chara = chara; sObjOwn[free_k].costume = costume;
}
int Port_ObjOwner(void *obj, int *chara, int *costume) {
    int k;
    for (k = 0; k < 16; k++) if (obj && sObjOwn[k].obj == obj) { *chara = sObjOwn[k].chara; *costume = sObjOwn[k].costume; return 1; }
    return 0;
}
int Port_FightChara(int k) {
    return k >= 0 && k < sFightCount ? sFight[k].chara : -1;
}
int Port_FightCostume(int k) {
    return k >= 0 && k < sFightCount ? sFight[k].costume : 0;
}
int Port_FightTeam(int k) {
    return k >= 0 && k < sFightCount ? sFight[k].team : 1;
}
int Port_FightLevel(int k) { /* -1: its side's own */
    return k >= 0 && k < sFightCount ? sFight[k].level : -1;
}
int Port_FightMember(int k) {
    return k >= 0 && k < sFightCount ? sFight[k].member : -1;
}
int Port_FightRoster(void) {
    return sFightCount > 0 ? sFightRoster : 0;
}
/* Extra k's controller: 0..3 (a player plays it), -1 the computer. For now from BT3_HUMAN_PADS=<fighter>:<pad>,...
   (fighter numbers 2..9 as in the logs, controllers 1..4), e.g. 2:3,6:4: fighter 2 on controller 3, fighter 6 on
   controller 4. */
int Port_FightPad(int k) {
    const char *p = getenv("BT3_HUMAN_PADS");

    if (k < 0 || k >= sFightCount) {
        return -1;
    }
    if (p == NULL) {
        return sFight[k].pad; /* (the setting: Port_ExtraDone) */
    }
    while (*p != '\0') {
        int f = atoi(p), pad = -1;
        const char *c = strchr(p, ':');
        if (c != NULL) {
            pad = atoi(c + 1) - 1;
        }
        if (f == k + 2 && pad >= 0 && pad < 4) {
            return pad;
        }
        p = strchr(p, ',');
        if (p == NULL) {
            break;
        }
        p++;
    }
    return -1;
}

/* (more than two fighters) A fighter played from a controller, said once a fight when it is set up. */
void Port_PlayerLog(int fighter, int pad, int cpu) {
    if (sFightCount > 0 && !cpu) {
        fprintf(stderr, "bt3: fighter %d is played on controller %d\n", fighter, pad + 1);
    }
}

/* A fighter of this fight is on controller 3 or 4 (src/sys/pad.c reads those then). */
int Port_ExtraPadsOn(void) {
    int k;
    if (Port_LocalPlayers() >= 3 || Port_Setting("all_controllers_character_select", 0)) return 1;



    for (k = 0; k < sFightCount; k++) {
        if (Port_FightPad(k) >= 2) {
            return 1;
        }
    }
    return 0;
}

/* (extra 0 by its older name) */
int Port_ThirdFighter(void) {
    return Port_FightChara(0);
}
int Port_ThirdLevel(void) {
    return Port_FightLevel(0);
}
int Port_ThirdTeam(void) {
    return Port_FightTeam(0);
}

/* BT3_DEMO_MODE=<battle mode> (the tests): the demo fight is given that mode when it loads; -1: not set. */
int Port_TestDemoMode(void) {
    const char *e = getenv("BT3_DEMO_MODE");

    return e != NULL && atoi(e) >= 0 && atoi(e) <= 9 ? atoi(e) : -1;
}

/* BT3_TEAM_ROSTER=<character>,<character>,.../<character>,... (the tests): the members of the two sides' teams,
   as the team select would have left them, for a fight that was set up without it (the demo fight). Membe
   `index` of `side`, -1 past the last or when the variable is not set. */
int Port_TestRoster(int side, int index) {
    const char *p = getenv("BT3_TEAM_ROSTER");
    int i;

    if (p == NULL || side < 0 || side > 1 || index < 0 || index >= 5) {
        return -1;
    }
    if (side == 1) {
        p = strchr(p, '/');
        if (p == NULL) {
            return -1;
        }
        p++;
    }
    for (i = 0; i < index; i++) {
        while (*p != ',' && *p != '/' && *p != '\0') {
            p++;
        }
        if (*p != ',') {
            return -1;
        }
        p++;
    }
    if (*p < '0' || *p > '9') {
        return -1;
    }
    i = atoi(p);
    return i >= 0 && i < CHARA_COUNT ? i : -1;
}

/* ---- the characters' names -------------------------------------------------------------------------------------- */

/* The versus select shows a character's name and form from two texts of its screen (src/menu/menu_c_e.c: sections
   43 and 44 of member 2 of the first menu archive, the file gProgress->baseFile). The same file is read here, by the
   window's thread, from the data folder: every offset in it is checked against the buffer it is in. */
#if defined(__x86_64__) && defined(__clang__)
#undef __ptr32 /* the Windows headers of mingw define these two away */
#undef __upt
#define GAME_PTR *__ptr32 __uptr /* (the game's pointers are 32 bits wide in the 64-bit program) */
#else
#define GAME_PTR *
#endif
#define NAMES_FILE_DEFAULT 449 /* gProgress->baseFile on the USA disc: pzs3us1/00448.bin */
#define NAMES_MEMBER 2
#define NAMES_UNPACKED_MAX (64u * 1024 * 1024)

static char sNames[NAME_COUNT][72];
static char sPowerLabels[NAME_COUNT][96];
static int sNamesState; /* 0 not tried, 1 read, -1 could not be */

/* Power records list one or more outfits separated by hyphens. */
static long long power_field_value(const char *value, int chara, int costume) {
    const char *end;
    char field[96];
    size_t n;
    int i;

    if (!value || !*value)
        return 0;
    for (i = 0; i < costume; i++) {
        const char *next = strchr(value, '-');
        if (!next)
            break;
        value = next + 1;
    }
    end = strchr(value, '-');
    n = end ? (size_t)(end - value) : strlen(value);
    if (n >= sizeof(field))
        return 0;
    memcpy(field, value, n);
    field[n] = 0;
    return PU_Parse(field, PU_BUnit(chara, costume));
}

static int get32(const uint8_t *p, size_t n, size_t at, uint32_t *v) {
    if (at > n || n - at < 4) {
        return 0;
    }
    *v = (uint32_t)p[at] | (uint32_t)p[at + 1] << 8 | (uint32_t)p[at + 2] << 16 | (uint32_t)p[at + 3] << 24;
    return 1;
}

/* Line `line` of a text section (a table of offsets, then UTF-16 strings that start with a byte order mark). */
static int text_line(const uint8_t *p, size_t n, int line, char *out, int cap) {
    uint16_t str[96];
    uint32_t first, off;
    size_t i;

    out[0] = '\0';
    if (!get32(p, n, 4, &first) || (uint32_t)line + 1 >= first >> 2 || !get32(p, n, ((size_t)line + 1) * 4, &off)) {
        return 0;
    }
    off &= ~3u;
    for (i = 0; i < sizeof(str) / sizeof(str[0]) - 1; i++) {
        if (off + i * 2 + 2 > n) {
            return 0;
        }
        str[i] = (uint16_t)(p[off + i * 2] | p[off + i * 2 + 1] << 8);
        if (str[i] == 0) {
            break;
        }
    }
    str[i] = 0;
    if (off == 0 || str[0] != 0xFEFF) {
        return 0;
    }
    return PortA11y_Utf8(out, cap, str);
}

static void names_read(void) {
    char path[1024], form[64];
    uint8_t *file = NULL, *res = NULL;
    uint32_t member, size, packed, name, formAt;
    long bytes = 0;
    FILE *fp;
    int id = gProgress != NULL ? gProgress->baseFile : 0, c;

    if (id < 1 || id >= 0xD48) { /* (before the game has set it: the USA disc's) */
        id = NAMES_FILE_DEFAULT;
    }
    if (!Port_FilePath(1, id - 1, NULL, path, sizeof(path)) || (fp = fopen(path, "rb")) == NULL) {
        return; /* (the archives are not known yet at the very start: asked again later) */
    }
    sNamesState = -1;
    fseek(fp, 0, SEEK_END);
    bytes = ftell(fp);
    fseek(fp, 0, SEEK_SET);
    if (bytes > 0 && bytes < (long)NAMES_UNPACKED_MAX && (file = malloc((size_t)bytes)) != NULL &&
        fread(file, 1, (size_t)bytes, fp) == (size_t)bytes && get32(file, (size_t)bytes, NAMES_MEMBER * 4, &member) &&
        (member &= ~3u) < (uint32_t)bytes && get32(file, (size_t)bytes, member, &size) && get32(file, (size_t)bytes, member + 4, &packed) &&
        size > 0 && size <= NAMES_UNPACKED_MAX && (res = malloc(size)) != NULL &&
        MenuLabels_Unpack(file + member, (size_t)bytes - member, res, size) == (long)size && get32(res, size, 43 * 4, &name) &&
        get32(res, size, 44 * 4, &formAt) && (name &= ~3u) < size && (formAt &= ~3u) < size) {
        for (c = 0; c < NAME_COUNT; c++) {
            text_line(res + formAt, size - formAt, c, sPowerLabels[c], sizeof(sPowerLabels[c]));
            if (text_line(res + name, size - name, c, sNames[c], 40) > 0) {
                if (c == 94 && strcmp(sNames[94], "Freezer Forma Fina[7]") == 0) {
                    snprintf(sNames[94], sizeof(sNames[94]), "Freezer Forma Final[7]");
                }
                /* as the select shows it: the form after the name when it says something else */
                if (!power_field_value(sPowerLabels[c], c, 0) &&
                    text_line(res + formAt, size - formAt, c, form, 24) > 0 && strcmp(form, sNames[c]) != 0) {
                    size_t len = strlen(sNames[c]);
                    snprintf(sNames[c] + len, sizeof(sNames[c]) - len, ", %s", form);
                }
                sNamesState = 1;
            }
        }
    }
    fclose(fp);
    free(file);
    free(res);
    if (sNamesState < 0) {
        fprintf(stderr, "bt3: extra fighter: the characters' names could not be read from %s (numbers are shown)\n", path);
    }
}

/* The name of a character as the versus select shows it, or "" when the data did not give one. For the settings
   window (its thread only). */
const char *Port_CharaName(int chara) {
    if(chara==329)return "Bardock Super Saiyajin Dios";
    if(chara==167&&!Port_IsBeta25())return "Piccolo What If Kaio-Ken"; /* round 30f: was the duplicate "Piccoro (Medio) Saga Namek" */
    if(!Port_IsBeta25())switch(chara){ /* round 38: the Kaioken forms hold the dangerous steps now (the state has the low ones) */
    case 231:return "Goku Kaioken al Límite[4]";
    case 232:return "Goku Kaioken x20 al Límite[7]";
    case 60:if(Port_Setting("beerus_percent",1))return "Bills (Poder Contenido)";break; /* round 215: the one of the percentages (mech_r214.h) */
    case 397:return "Goku Kaioken x20[7]"; /* round 49: per costume in Port_CharaNameCostume */
    case 455:return "Goku (U.18) Máximo Kaioken";
    case 557:return "Mestre Kuririn (U.9) Kaioken Trascendental";
    case 559:return "Tenshinhan (U.9) Kaioken Trascendental";
    case 560:return "Goku (Fin) Kaioken x20 al Límite";
    case 581:return "Krilin Kaioken al Límite";
    case 582:return "Tenshinhan Kaioken al Límite";
    case 583:return "Yamcha Kaioken al Límite";
    case 584:return "Chaoz Kaioken al Límite";
    default:break;}
    static int tries;
if (Port_IsBeta25()) { const char *n25 = Port_Beta25CharaName(chara); if (n25 && n25[0]) return n25; }
if (chara >= 330 && chara <= 417) { const char *n25 = Port_Beta25NameDirect(chara - 330 + 165); if (n25 && n25[0]) return n25; }
if (chara >= 418 && chara <= 450) {
    static const char *const kB25StockNames[] = {
        "Goku (Super)[7]", "Goku Super Saiyajin[15]", "Goku Super Saiyajin 2[20]", "Goku Super Saiyajin 3[25]",
        "Goku Ultra Instinto Señal[80]", "Vegeta (Super)[7]", "Vegeta Super Saiyajin 2[20]", "Vegeta Mega Instinto[160]",
        "Black Goku[7]", "Jiren[80]", "Hit[55]", "Bills[160]",
        "Vegetto Blue[160]", "Gogeta Super Saiyajin 2[45]", "Gogeta Super Saiyajin 3[45]",
        "Gogeta Super Saiyajin Dios[80]", "Vegeta Super Saiyajin 3[25]",
        "Freezer 1ª Forma (Super)[7]", "Freezer 2ª Forma (Super)[7]", "Freezer 3ª Forma (Super)[7]",
        "Freezer Forma Final (Super)[7]", "Freezer 100% De Poder (Super)[7]",
        "Gohan (Dragon Ball Super)[7]", "Gohan (DBS) Super Saiyajin[15]", "Gohan (DBS) Super Saiyajin 2[15]", "Gohan (DBS) Definitivo[35]",
        "Piccolo (Super)[7]", "Trunks (DBS)[7]", "Trunks (DBS) Super Saiyajin[15]",
        "Vegetto (Super)[35]", "Super Vegetto (Super)[45]", "Gogeta (Super)[25]", "Super Gogeta (Super)[45]"
    };
    return kB25StockNames[chara - 418];
}
    const char *dragon=Port_Beta8DragonName(chara);if(dragon)return dragon;
    if(chara==291)return "Super Buu (Multiverse)";
    if(chara==292)return "Buu (Vegeta absorbed)";
    if(chara==293)return "Buu (Goku absorbed)";
    if(chara==294)return "Buu (Full Power)";
    if(chara==295)return "Freezer 5a Forma"; /* round 29c: was "Mecha Freezer (forma mejorada)" */
    if(chara==296)return "King Cold (Segunda forma)";
    if(chara==297)return "King Cold (Tercera forma)";
    if(chara==298)return "King Cold (Forma final)";
    if(chara==299)return "King Cold (Forma gigante)";
    if(chara==300)return "Mucchi";
    if(chara==301)return "Yajirobe";
    if(chara==317)return "Hildegarn (Primera forma)";
    if(chara==318)return "Vegeta Explorador Gran Mono Dorado";
    if(chara==319)return "Luud";
    if(chara==326)return "Shorty Great Ape";
    if(chara==327)return "Scarface Great Ape";
    if(chara==328)return "Toma Great Ape";
    if(chara==323)return "Shorty";
    if(chara==324)return "Scarface";
    if(chara==325)return "Cacao";
    if(chara==320)return "Supremo Kaio del Norte";
    if(chara==321)return "Androide 17 (GT - Tierra)";
    if(chara==322)return "Androide 17 (GT - Infierno)";
    if(chara==316)return "Vegeta (Inicio) Super Saiyajin";
    if(chara==312)return "Trunks (Espada) Super Saiyajin 2";
    if(chara==313)return "Trunks (Espada) Super Saiyajin 3";
    if(chara==314)return "Bardock Super Saiyajin";
    if(chara==315)return "Bardock Super Saiyajin 3";
    if(chara==309)return "Vegeta Explorador Super Saiyajin";
    if(chara==310)return "Vegeta Explorador Super Saiyajin 3";
    if(chara==311)return "Baby Vegeta (Explorador)";
    if(chara==302)return "Goku (Daima) Super Saiyajin";
    if(chara==303)return "Goku (Daima) Super Saiyajin 2";
    if(chara==304)return "Goku (Daima) Super Saiyajin 3";
    if(chara==305)return "Goku (Daima) Super Saiyajin 4";
    if(chara==306)return "Vegeta (Daima) Super Saiyajin";
    if(chara==307)return "Vegeta (Daima) Super Saiyajin 2";
    if(chara==308)return "Vegeta (Daima) Super Saiyajin 3";
    if(chara==736)return "Vegeta SSJ2 Príncipe de la Destrucción"; /* round 49: Vegeta After */
    if(chara==620)return "Vegeta Majin";
    if(chara==621)return "Vegeta Majin Super Saiyajin";
    if(chara==622)return "Vegeta Majin Super Saiyajin 2";
    if(chara==623)return "Vegeta Majin Super Saiyajin 3";
    if (chara == 247) return "Gokoro";
    if (chara == 210) {
        return "Spopovich"; /* the mod's Spopovich cell (costume 0 only) */
    }
    if (chara == 212) {
        return "Yamu"; /* the separated Spopovich costume 2 (Yamu) */
    }
    if (chara == 214) {
        return "Gokhan"; /* the separated Vegetto costume 3/internal 2 */
    }
    if (chara == 215) {
        return "Vegetto GT"; /* the separated Vegetto costume 2/internal 1 */
    }
    if (chara == 216) {
        return "Gokhan Super Saiyajin";
    }
    if (chara == 218) {
        return "Gokhan Super Saiyajin 2";
    }
    if (chara == 219) {
        return "Gokhan Super Saiyajin 3";
    }
    if (chara == 220) {
        return "Vegetto GT Super Saiyajin";
    }
    if (chara == 221) {
        return "Vegetto GT Super Saiyajin 2";
    }
    if (chara == 222) {
        return "Vegetto GT Super Saiyajin 3";
    }
    if (chara == 223) {
        return "Vegetto GT Super Saiyajin 4";
    }
    if (chara == 224) {
        return "Gogetto";
    }
    if (chara == 225) {
        return "Gogetto SSJ";
    }
    if (chara == 226) {
        return "Gogetto SSJ2";
    }
    if (chara == 229) {
        return "Gogetto SSJ3";
    }
    if (chara == 230) {
        return "Gogetto SSJ4";
    }
    if (chara == 234) {
        return "Gogetto Potara";
    }
    if (chara == 235) {
        return "Gogetto Potara SSJ";
    }
    if (chara == 238) {
        return "Gogetto Potara SSJ2";
    }
    if (chara == 239) {
        return "Gogetto Potara SSJ3";
    }
    if (chara == 241) {
        return "Gogetto Potara SSJ4";
    }
    if (chara == 244) {
        return "Vegeta Explorador SSJ4";
    }
    if (chara == 161) return "Daima Goku";
    if (chara == 163) return "Future Gohan Super Saiyajin 2";
    if (chara == 164) return "Zeno";
    if (chara == 170) return "Daima Vegeta";
    if (chara == 177) return "Glorio";
    if (chara == 178) return "Shallot";
    if (chara == 179) return "Minotia";
    if (chara == 181) return "Uub (end of Z)";
    if (chara == 182) return "Gohan nino";
    if (chara == 183) return "Mucchi Mocchi";
    if (chara == 184) return "Grand Kaioshin";
    if (chara == 185) return "Tamagami 2";
    if (chara == 186) return "Pan";
    if (chara == 187) return "Mr. Popo";
    if (chara == 189) return "Mutaito";
    if (chara == 190) return "Toma";
    if (chara == 192) return "Ebifurya";
    if (chara == 194) return "Xicor";
    if (chara == 195) return "Pumbukin";
    if (chara == 197) return "Tottepo";
    if (chara == 198) return "Amond";
    if (chara == 199) return "Bardock SSJ4";
    if (chara == 203) return "Angila";
    if (chara == 204) return "Dorodabo";
    if (chara == 205) return "Pui-Pui";
    if (chara == 206) return "Dore";
    if (chara == 207) return "Neiz";
    if (chara == 208) return "King Kai";
    if (chara == 209) return "Rasin";
    if (chara == 242) return "Kishime";
    if (chara == 251) return "Daiz";
    if (chara == 252) return "Android 14";
    if (chara == 253) return "Android 15";
    if (chara == 254) return "Bujin";
    if (chara == 255) return "Baby";
    if (chara == 256) return "Majin Kuu";
    if (chara == 257) return "Kogu";
    if (chara == 258) return "Super Sigma";
    if (chara == 259) return "Majin Duu";
    if (chara == 260) return "Gomah";
    if (chara == 262) return "Yakon";
    if (chara == 263) return "Cooler robot";
    if (chara == 264) return "Redict";
    if (chara == 265) return "Bido";
    if (chara == 266) return "Luud (Poder completo)";
    if (chara == 267) return "Bio Broly";
    if (chara == 268) return "Towa";
    if (chara == 269) return "General Rilld";
    if (chara == 270) return "South Kai";
    if (chara == 271) return "Tamagami 1";
    if (chara == 272) return "Baby Goku";
    if (chara == 273) return "Mira";
    if (chara == 274) return "Cellbuzer";
    if (chara == 277) return "Dr. Lychee";
    if (chara == 278) return "Tamagami 3";
    if (chara == 279) return "Drum";
    if (chara == 280) return "Kami";
    if (chara == 281) return "Future Gohan Super Saiyajin 3";
    if (chara == 282) return "Shallot (SSJ)";
    if (chara == 283) return "Shallot SSJ3";
    if (chara == 284) return "Gohan nino Super Saiyajin";
    if (chara == 285) return "Baby (1st stage)";
    if (chara == 286) return "Metal Rilld";
    if (chara == 287) return "Super Gomah";
    if (chara == 288) return "Giant Gomah";
    if (chara == 289) return "Super Gomah (giant)";
    if (chara == 290) return "Rilld (Final Form)";
    {
        const MultiverseCharInfo *mt = mt_find(chara);
        if (mt != NULL) return mt->name;
    }
    {
        const SuperExpCharInfo *sx = sx_find(chara);
        if (sx != NULL) return sx->name;
    }
    if (sNamesState == 0 && tries++ % 60 == 0) {
        names_read();
    }
    return chara >= 0 && chara < NAME_COUNT ? sNames[chara] : "";
}

/* Explicit logical identities take precedence over the costume/model donor.
   A legacy single value (or the final value in a list) also covers later costumes. */
static const char *const kB25StockPowers[] = {
    "110.000M", "5.5B", "11B", "44B",
    "50.000B", "110.000M", "11B", "200.000B",
    "100.000M", "45.000B", "450B", "5T",
    "2.5T", "110.000B", "440.000B",
    "800.000B", "34.000M",
    "12.000M", "24.000M", "48.000M", "110.000M", "150.000M",
    "75M", "3.750M", "7.500M", "80.000M",
    "8MM", "400M", "20.000M", "1.200B", "60.000B", "1.100B", "55.000B"
};

static const char *costume_power_override(int chara, int costume) {
    const CostumeVariantEntry *cv;
    if (r134_gt_power(chara, costume) != NULL) return r134_gt_power(chara, costume); /* Round 134 */
    costume = r88_stat_costume(chara, costume); /* Round 88 */
    cv = cv_find(chara, costume);
    if (cv != NULL && cv->powerOverride) return cv->powerOverride;
    if (chara == 524 && costume >= 3 && costume <= 6) { /* round 27: Tagoma (Ginyu) Trajes 4..7 */
        static const char *const p[4] = {"90.000", "150M", "1MM", "8MM"};
        return p[costume - 3];
    }
    if (chara == 23 && costume >= 3 && costume <= 5) { /* round 30f: Piccolo (Fin) Estado Kaioken Trajes = Trajes 1..3 */
        static const char *const p[3] = {"520M", "410M", "1.500M"};
        return p[costume - 3];
    }
    if (chara == 277) return "86"; /* round 27: Raichi reads (and hits) as 86 units; his defence is Port_LycheeDefensePower */
    if (chara == 652) return "90"; /* round 36: Shantsa, the same: his defence is Port_ShantsaDefensePower */
    if (chara == 754 && costume >= 3 && costume <= 6) return "20B"; /* round 27: XXI Trajes 4..6, his true power */
    if (chara == 91 && costume != 2) return "530.000"; /* round 27: Freezer 1a forma (Namek); Traje 3 keeps its own.
       27av: Freezer Super 435 keeps his table value (12.000M; 2nd form 24.000M, same x2 as Namek 530.000 -> 1M) */
    if (chara == 443 && costume == 2) return "400B";
    if (chara == 60 && costume == 1) return "60B";
    if (chara == 60 && costume == 2) return "200B";
    if (chara == 528 && costume == 1) return "12.000B";
    if (chara == 390) {
        if (costume == 2) return "24MM";
        if (costume == 3) return "104MM";
        if (costume == 4) return "2B";
        if (costume == 5) return "20B";
        if (costume == 6) return "450B";
    }
    if (chara == 445) return "110M";
    if (chara == 446) return "5.5MM";
    if (chara == 545) {
        if (costume == 1) return "20MM";
        if (costume == 2) return "50MM";
        if (costume >= 3 && costume <= 6) return "88MM";
    }
    /* Bardock (73, 314, 315, 199, 329): Traje 3 (c2), Traje 4 (c3), Traje 5 (c4) */
    if (costume == 2) {
        if (chara == 73)  return "50.000";
        if (chara == 314) return "2.5M";
        if (chara == 112) return "100MM";
        if (chara == 159) return "10M";
        if (chara == 160) return "500M";
        if (chara == 163) return "1MM";
        if (chara == 39)  return "30M";
        if (chara == 40)  return "1.5MM";
        if (chara == 312) return "3MM";
        if (chara == 74)  return "45M";
        if (chara == 193) return "2.25MM";
    } else if (costume == 3 || costume == 4) {
        if (chara == 39)  return "80M";
        if (chara == 40)  return "4MM";
        if (chara == 312) return "8MM";
        if (chara == 313) return "32MM";
    }
    if (costume == 3) {
        if (chara == 73)  return "70M";
        if (chara == 81)  return "45M";
        if (chara == 243) return "2.25MM";
        if (chara == 110) return "500MM";
        if (chara == 53)  return "25B";
        if (chara == 249) return "50B";
        if (chara == 172) return "200B";
        if (chara == 314) return "3.5MM";
        if (chara == 315) return "28MM";
        if (chara == 159) return "85M";
        if (chara == 160) return "4.25MM";
        if (chara == 163) return "8.5MM";
        if (chara == 281) return "34MM";
    } else if (costume == 4) {
        if (chara == 73)  return "70M";
        if (chara == 314) return "3.5MM";
        if (chara == 315) return "28MM";
        if (chara == 199) return "280MM";
        if (chara == 329) return "560MM";
    }
    {
        const char *cvp = cv_power_override(chara, costume);
        if (cvp != NULL) return cvp;
    }
    return NULL;
}

static int port_ref_health_max(int cid);

int Port_CostumeHealthMax(int chara, int costume, int baseHp) {
    costume = r88_stat_costume(chara, costume); /* Round 88 */
    {
        int cvhp = cv_hp_override(chara, costume);
        if (cvhp > 0) return cvhp;
    }
    if (chara == 524 && costume >= 3 && costume <= 6) { static const int h[4] = {60000, 150000, 220000, 300000}; return h[costume - 3]; }
    if (chara == 277) { extern int Port_LycheeHealth(int); return Port_LycheeHealth(costume); } /* round 27: per version */
    if (chara == 652) { extern int Port_ShantsaHealth(int); return Port_ShantsaHealth(costume); } /* round 36: per version */
    if (chara == 754 && costume >= 3 && costume <= 6) return 800000; /* round 27: XXI Trajes 4..6 (20B) */
    if (chara == 443 && costume == 2) return 650000;
    if (chara == 60 && costume == 1) return 650000;
    if (chara == 60 && costume == 2) return 750000;
    if (chara == 528 && costume == 1) return 550000;
    if (chara == 390) {
        if (costume == 2) return 310000;
        if (costume == 3) return 445000;
        if (costume == 4) return 680000;
        if (costume == 5) return 915000;
        if (costume == 6) return 1200000;
    }
    if (chara == 66  && costume == 1) return 60000;
    if (chara == 191 && costume == 1) return 80000;
    if (chara == 445) return 150000;
    if (chara == 446) return 260000;
    if (chara == 359 && (costume == 1 || costume == 3)) return 200000;
    if (chara == 545) {
        if (costume == 1) return 225000;
        if (costume == 2) return 280000;
        if (costume >= 3 && costume <= 6) return 340000;
        return 175000;
    }
    if (costume == 2) {
        if (chara == 73)  return 60000;
        if (chara == 314) return 100000;
        if (chara == 112) return 440000;
        if (chara == 159) return 115000;
        if (chara == 160) return 185000;
        if (chara == 163) return 205000;
        if (chara == 39)  return 130000;
        if (chara == 40)  return 220000;
        if (chara == 312) return 240000;
        if (chara == 74)  return 145000;
        if (chara == 193) return 230000;
    } else if (costume == 3 || costume == 4) {
        if (chara == 39)  return 150000;
        if (chara == 40)  return 255000;
        if (chara == 312) return 275000;
        if (chara == 313) return 310000;
    }
    if (costume == 1 && (chara == 74 || chara == 193)) {
        int refHp = port_ref_health_max((chara == 74) ? 81 : 243);
        if (refHp > 0) return refHp;
    }
    if (costume == 3) {
        if (chara == 73)  return 140000;
        if (chara == 81)  return 145000;
        if (chara == 243) return 230000;
        if (chara == 110) return 600000;
        if (chara == 53)  return 920000;
        if (chara == 249) return 960000;
        if (chara == 172) return 1050000;
        if (chara == 805) return 1200000; /* round 211: Full Control had no health of its own and came out under his Super Saiyan 3 */
        if (chara == 314) return 245000;
        if (chara == 315) return 320000;
        if (chara == 112) return 310000;
        if (chara == 159) return 150000;
        if (chara == 160) return 255000;
        if (chara == 163) return 275000;
        if (chara == 281) return 310000;
    } else if (costume == 4) {
        if (chara == 73)  return 140000;
        if (chara == 314) return 245000;
        if (chara == 315) return 320000;
        if (chara == 199) return 570000;
        if (chara == 329) return 710000;
    }
    return baseHp;
}

static long long chara_power_value(int chara, int costume) {
    const int asked = costume; /* Round 134: a copy may have a power of its own */
    costume = r88_stat_costume(chara, costume); /* Round 88 */
    {
        const char *ov = r134_gt_power(chara, asked) != NULL ? r134_gt_power(chara, asked) : costume_power_override(chara, costume);
        if (ov != NULL) return power_field_value(ov, chara, costume);
    }
    {
        const MultiverseCharInfo *mt = mt_find(chara);
        if (mt != NULL) return power_field_value(mt->power, chara, costume);
    }
    {
        const SuperExpCharInfo *sx = sx_find(chara);
        if (sx != NULL) return power_field_value(sx->power, chara, costume);
    }
    if (chara >= 330 && chara <= 417) {
        const char *f25 = Port_Beta25FormDirect(chara - 330 + 165);
        if (f25 && f25[0]) return power_field_value(f25, chara, costume);
    }
    if (chara >= 418 && chara <= 450) {
        return power_field_value(kB25StockPowers[chara - 418], chara, costume);
    }
    const char *value = B8PowerText(chara);
    if (chara == 301)
        return 970;
    if (!value) {
        Port_Beta8PowerIdentity(&chara, &costume);
        if (!sNamesState)
            names_read();
        value = chara >= 0 && chara < NAME_COUNT ? sPowerLabels[chara] : NULL;
    }
    return power_field_value(value, chara, costume);
}

/* Round 27: Raichi's defence power, by version (Traje 1..6: 100MM, 10MM, 2B, 20B, 200B, 500B). */
long long Port_LycheeDefensePower(int costume) {
    extern const char *Port_LycheeVersionLabel(int);
    return power_field_value(Port_LycheeVersionLabel(costume), 277, costume);
}
/* Round 36: Shantsa's defence power, by version (Traje 1..6: 10MM, 25MM, 50MM, 75MM, 100MM, 100MM). */
long long Port_ShantsaDefensePower(int costume) {
    extern const char *Port_ShantsaVersionLabel(int);
    return power_field_value(Port_ShantsaVersionLabel(costume), 652, costume);
}

long long Port_CharaPowerValue(int chara, int costume) {
    return chara_power_value(chara, costume);
}

static int chara_power_format(int chara, int costume, char *out, size_t cap) {
    if (chara == 60 && !Port_IsBeta25() && costume >= 0 && costume < 8 && Port_Setting("beerus_percent", 1)) { /* round 214: from where to where */
        static const char *const t[8] = {"5T", "50B", "500B", "2.500B", "10.000B", "100.000B", "500.000B", "1,25T"};
        snprintf(out, cap, Port_Setting("mod_language", 1) == 1 ? "se adapta al rival, hasta %s" : "follows the rival, up to %s", t[costume]);
        return 1;
    }
    const int asked = costume; /* Round 134 */
    costume = r88_stat_costume(chara, costume); /* Round 88 */
    {
        const char *ov = r134_gt_power(chara, asked) != NULL ? r134_gt_power(chara, asked) : costume_power_override(chara, costume);
        if (ov != NULL) {
            if (chara == 389 && costume >= 2 && costume <= 6)
                snprintf(out, cap, "%s (Moro Envejecido)", ov);
            else
                snprintf(out, cap, "%s", ov);
            return 1;
        }
    }
    {
        const MultiverseCharInfo *mt = mt_find(chara);
        if (mt != NULL) {
            snprintf(out, cap, "%s", mt->power);
            return 1;
        }
    }
    {
        const SuperExpCharInfo *sx = sx_find(chara);
        if (sx != NULL) {
            snprintf(out, cap, "%s", sx->power);
            return 1;
        }
    }
    if (chara >= 330 && chara <= 417) {
        const char *f25 = Port_Beta25FormDirect(chara - 330 + 165);
        if (f25 && f25[0]) {
            if (chara == 359 && costume == 0) {
                snprintf(out, cap, "%s (Inmortal)", f25);
                return 1;
            }
            if (chara == 359 && costume == 2) {
                snprintf(out, cap, "%s (Inmortal - No FS)", f25);
                return 1;
            }
            if (chara == 359 && costume == 3) {
                snprintf(out, cap, "%s (No FS)", f25);
                return 1;
            }
            /* DBS Goku/Vegeta forms (332/344/363/364, 346/348/349/366) live in this
               330..417 range, so their UI / PFE labels must be emitted here. */
            if ((chara == 332 || chara == 344 || chara == 363 || chara == 364) &&
                (costume == 5 || costume == 6)) {
                snprintf(out, cap, "%s (UI)", f25);
                return 1;
            }
            if ((chara == 346 || chara == 348 || chara == 349 || chara == 366) &&
                (costume == 5 || costume == 6)) {
                snprintf(out, cap, "%s (%s)", f25, costume == 5 ? "PFE" : "PFE + UE");
                return 1;
            }
            if ((chara == 355 || chara == 357) && costume >= 4) {
                snprintf(out, cap, "%s (%s)", f25, costume == 5 ? "Zenkai Max - No FS" : "No FS");
                return 1;
            }
            snprintf(out, cap, "%s", f25);
            return 1;
        }
    }
    if (chara >= 418 && chara <= 450) {
        if ((chara == 418 || chara == 419 || chara == 420 || chara == 421) &&
            (costume == 5 || costume == 6)) {
            snprintf(out, cap, "%s (UI)", kB25StockPowers[chara - 418]);
            return 1;
        }
        if ((chara == 423 || chara == 424) &&
            (costume == 5 || costume == 6)) {
            snprintf(out, cap, "%s (%s)", kB25StockPowers[chara - 418], costume == 5 ? "PFE" : "PFE + UE");
            return 1;
        }
        if (chara == 426 && costume >= 4) {
            snprintf(out, cap, "%s (%s)", kB25StockPowers[chara - 418], costume == 5 ? "Zenkai Max - No FS" : "No FS");
            return 1;
        }
        snprintf(out, cap, "%s", kB25StockPowers[chara - 418]);
        return 1;
    }
    long long power = Port_CharaPowerValue(chara, costume);
    if (power <= 0)
        return 0;
    /* merge: upstream dropped the per-character "MAX" label check; keep "MAX" only for a parsed PU_MAX value. */
    if (power >= PU_MAX) {
        snprintf(out, cap, "%s", "MAX");
        return 1;
    }
    PU_Format(power, out, cap, Port_Setting("mod_language", 1) == 1);
    return 1;
}

const char *Port_CharaPower(int chara, int costume) {
    static char out[48];
    return chara_power_format(chara, costume, out, sizeof(out)) ? out : NULL;
}

void Port_FormatPowerInteger(long long value, char *out, size_t cap) {
    PU_FormatInteger(value, out, cap);
}

/* Fill the game's own team-member list of the active fighter with the port's extra allies of the same side, so
   the stock fusion (BtlMember_FindPresentIndex) can find its partner. The extras are the sides' members handed
   over by Port_ExtraAdd; FightExtra.member is side * 8 + index. Layout (include/battle/btl_char_member.h):
   BtlMemberChr.side +0, memberCount +0x998, members +0x9A4, BtlMember 0xA4 bytes: chara +0, costume +4,
   present +8, gauge +0x40 (health +0, unk30 +0x30). Only the fusion uses this; the port's own extra system keeps
   controlling the live ally. */
static int sFusionMirror[16][5],sFusionOwner[16],sFusionLink[16][5]; /* sFusionMirror[side][slot]=actor+1 for rows the port mirrored in (live allies): the game's tag-switch code must never treat a mirrored row as a bench member (2026-10-26 live regression: KO'd fighter tagged a copy of the already-fighting ally in). */
int Port_IsFusionMirror(const void *chr,int slot){int side=*(const int*)chr;return side>=0&&side<16&&slot>0&&slot<5&&sFusionMirror[side][slot]!=0;}
/* Alive team members except the mirrored fusion rows: in the live mod every same-side fighter is a running
   actor already, so a mirrored row must never read as a bench member for the tag-switch code (live regression
   2026-10-26: a KO'd fighter tagged a fresh copy of the ally who was already on stage). */
int Port_TagBenchAlive(const void *chr){const unsigned char *b=(const unsigned char *)chr;int side=*(const int*)b,i,count,n=0;
 if(side<0||side>=16)return 0;
 count=*(const int*)(b+0x998);
 for(i=0;i<count&&i<5;i++){const unsigned char*m=b+0x9A4+i*0xA4;
  if(sFusionMirror[side][i])continue;
  if(*(const int*)(m+8)&&*(const int*)(m+0x40)>0)n++;}
 return n;}
#include "mod_rumble.inc" /* round 183 */
void Port_TeamFillFusion(void *chr) {
    int side = *(int *)chr;
    int *count = (int *)((unsigned char *)chr + 0x998);
    int i;

    if(Port_RumbleOn())return; /* round 183: whoever came in for a fallen fighter lives in these rows */
    {extern char *getenv(const char *);if(side<2&&sMsFight&&getenv("BT3_AB_BENCH")!=NULL)return;} /* round 171 (the tests): its bench stays */
    if(side>=0&&side<16&&(side>=2||sMsFight)){
        extern int BtlChar_GetCount(void),Port_Team(int);extern void*BtlChar_Get(int),*BtlMember_GetActive(void*);
        int k,slot=1;memset(sFusionMirror[side],0,sizeof(sFusionMirror[side]));
        for(k=1;k<5;k++)memset((unsigned char*)chr+0x9a4+k*0xa4,0,0xa4);
        for(k=0;k<BtlChar_GetCount()&&slot<5;k++)if(k!=side&&Port_Team(k)==Port_Team(side)&&!sFusionOwner[k]){
            void*c=BtlChar_Get(k);unsigned char*m=c?(unsigned char*)BtlMember_GetActive(c):NULL;
            if(m&&*(int*)(m+8)&&*(int*)(m+0x40)>0){memcpy((unsigned char*)chr+0x9a4+slot*0xa4,m,0xa4);sFusionMirror[side][slot++]=k+1;}
        }*count=slot;return;
    }
    for (i = 0; i < sFightCount; i++) {
        FightExtra *f = &sFight[i];
        int idx;
        unsigned char *m;

        if (f->member < 0 || f->member / 8 != side) {
            continue;
        }
        idx = f->member % 8;
        if (idx <= 0 || idx >= 5) {
            continue;
        }
        m = (unsigned char *)chr + 0x9A4 + idx * 0xA4;
        if (f->consumed) {
            memset(m, 0, 0xA4); /* a consumed partner must not remain eligible from an earlier mirror */
            sFusionMirror[side][idx] = 0;
            continue;
        }
        { extern void *BtlChar_Get(int);extern void *BtlMember_GetActive(void*);
          void *ally=BtlChar_Get(i+2);void *live=ally?BtlMember_GetActive(ally):NULL;
          if(!live||*(int*)((unsigned char*)live+0x40)<=0){
              memset(m,0,0xA4); /* scrub a stale dead row instead of admitting its old present/health values */
              sFusionMirror[side][idx]=0;
              continue;
          }
          memcpy(m,live,0xA4); /* actual form, costume, HP, Ki and bonuses; no invented 10000HP partner */
          sFusionMirror[side][idx]=i+3; /* mirrored row of live ally actor i+2: never a tag candidate */
        }
        if (*count <= idx) {
            *count = idx + 1;
        }
    }
}

/* ---- what the game can build from a character's model ------------------------------------------------------- */

/* 1 when model file `id` is one the battle object code can bind: the stock container's model entry 3 and texture
   entry 0xC (BObjFile_GetEntry / BtlObjMdl_BindFiles). The added characters' bundles (volumes 3 and 4) hold the
   mod's own layout (raw PlayStation 2 data) here, which the object code cannot bind; those answer 0 so that a
   change to them is refused instead of crashing on a NULL texture. */
int Port_ModelFileOk(int id) {
    static struct {
        int id, ok;
    } cache[64];
    static int cacheCount;
    unsigned char hdr[0x50];
    unsigned w[0x14];
    char path[1024];
    FILE *fp;
    size_t got;
    int pt, flid, i, ok;

    for (i = 0; i < cacheCount; i++) { /* (the AI asks this every frame it considers a change) */
        if (cache[i].id == id) {
            return cache[i].ok;
        }
    }
    if (((unsigned)id & 0xF0000000u) == 0x40000000u) {
        pt = (id >> 24) & 0x0F; /* a bundle volume (plat_beta8.c) */
        flid = id & 0xFFFFFF;
    } else if (id < 0xD48) {
        pt = 1;
        flid = id <= 0 ? 0 : id - 1;
    } else {
        pt = 2;
        flid = id - 0xD48;
    }
    ok = 0;
    if (Port_FilePath(pt, flid, NULL, path, sizeof(path)) && (fp = fopen(path, "rb")) != NULL) {
        got = fread(hdr, 1, sizeof(hdr), fp);
        fclose(fp);
        if (got >= sizeof(hdr)) {
            memcpy(w, hdr, sizeof(w));
            ok = w[3] != w[4] && w[0xC] != w[0xD]; /* model entry, then texture entry */
        }
    }
    if (cacheCount < 64) {
        cache[cacheCount].id = id;
        cache[cacheCount].ok = ok;
        cacheCount++;
    }
    return ok;
}

/* 1 when the character loader (BtlLoad_StepChara, the same rules) can load this character's model: above 160
   through the bundle map, the stock ids by their stock file id. */
int Port_ModelUsable(int chara, int costume, int variant) {
    int model;

    if (chara < 0 || costume < 0) {
        return 0;
    }
    if (Port_IsBeta25() && chara >= 165 && chara <= 252) { model = Port_Beta25FileId(chara, costume, variant != 0, 0); if (model >= 0) return Port_ModelFileOk(model); }
    model=Port_Beta8FileId(chara,costume,variant!=0,0);
    if(model>=0)return Port_ModelFileOk(model);
    if(chara>160)return 0;
    if(costume>=4)return Port_ModelUsable(chara,0,variant); /* round 133: as Port_Beta8ResolveFile */
    return Port_ModelFileOk(chara*10+costume+FILE_CHARA+(variant!=0?4:0));
}

/* Explicit live-actor identity, separate from the copied native member row. */
int Port_FusionPartnerActor(int who,int member){int k;if(who<0||who>=16||member<0||member>=5)return -1;
 if(sFusionLink[who][member])return sFusionLink[who][member]-1;
 if(who>=2||sMsFight)return sFusionMirror[who][member]-1;
 for(k=0;k<sFightCount;k++)if(sFight[k].member==who*8+member)return k+2;return -1;}
/* A Dragon History scene-only actor counts as consumed whenever no cutscene shows it (mod_scenarios_runtime.inc). */
extern int Port_StorySceneParked(int actor);
int Port_FusionConsumedActor(int who){return who>=0&&who<16&&(sFusionOwner[who]!=0||Port_StorySceneParked(who));}
int Port_FusionViewOwner(int who){int n=0;while(who>=0&&who<16&&sFusionOwner[who]&&n++<16)who=sFusionOwner[who]-1;return who;}
int Port_FusionViews(int q){extern int BtlChar_GetCount(void),Port_TargetHuman(int);extern void*BtlChar_Get(int);
 int slots[4]={-1,-1,-1,-1},out[4],i,j,n=0,merged=0;extern int Port_FusionRosterReady(void);
 for(i=0;i<16;i++)if(sFusionOwner[i])break;if(i==16||!Port_FusionRosterReady())return -1;
 for(i=0;i<BtlChar_GetCount()&&i<16;i++)if(Port_TargetHuman(i)){
  void*c=BtlChar_Get(i);int pad=c?*(int*)((unsigned char*)c+4):-1,owner=Port_FusionViewOwner(i);
  if(owner!=i)merged=1;if(pad>=0&&pad<4)slots[pad]=owner;}
 if(!merged)return -1;
 for(i=0;i<4;i++)if(slots[i]>=0){for(j=0;j<n&&out[j]!=slots[i];j++);if(j==n)out[n++]=slots[i];}
 return q<0?n:q<n?out[q]:n?out[0]:0;
}
void Port_ExtraRoundReset(void){int k;memset(sFusionMirror,0,sizeof(sFusionMirror));memset(sFusionLink,0,sizeof(sFusionLink));memset(sFusionOwner,0,sizeof(sFusionOwner));for(k=0;k<sFightCount;k++)sFight[k].consumed=0;}
/* The fusion script draws a temporary partner object, not the simultaneous fighter. */
int Port_FusionPartnerInfo(void *actor,int *source,int *object,int *member){
 extern int BtlAct_GetCurrent(void*);int k,action=BtlAct_GetCurrent(actor),side=*(int*)actor;
 unsigned char *c=(unsigned char*)actor;
 if((action!=0xF1&&action!=0xF2)||!*(int*)(c+0x1330))return 0;
 *member=*(int*)(c+0x12F8);*object=*(int*)(c+0x1338);*source=-1;
 if(*member<0||*member>=5||*object<0)return 0;
 {extern int Port_FusionPartnerActor(int,int);*source=Port_FusionPartnerActor(side,*member);}
 return 1;
}

/* A fusion merged the extra fighter that was its partner: hide its model and defeat its fighter, so the ally
   does not stand next to the fused character a second time. The stock fusion already cleared the team entry
   (present = 0); this takes the port's live extra out of the fight. */
void Port_ExtraFusionConsume(int who,int member){
 extern void*BtlChar_Get(int),*BtlMember_GetActive(void*);int target=Port_FusionPartnerActor(who,member);void*c,*m;
 if(target<0||target==who)return;sFusionOwner[target]=who+1;sFusionLink[who][member]=target+1;if(target>=2)sFight[target-2].consumed=1;
 c=BtlChar_Get(target);m=c?BtlMember_GetActive(c):NULL;if(m)*(int*)((unsigned char*)m+0x40)=0;
 fprintf(stderr,"bt3: fusion: actor%d consumed by actor%d member%d\n",target,who,member);
}

/* Absorbed participants never receive a fusion link, so no timer can restore them. */
void Port_EggConsumeActor(int source,int target){
 extern void *BtlChar_Get(int),*BtlMember_GetActive(void*);void*c,*m;if(source<0||source>=16||target<0||target>=16||source==target)return;
 sFusionOwner[target]=source+1;if(target>=2&&target-2<sFightCount)sFight[target-2].consumed=1;c=BtlChar_Get(target);m=c?BtlMember_GetActive(c):NULL;
 if(m){*(int*)((unsigned char*)m+0x40)=0;*(int*)((unsigned char*)m+0x70)=1;*(int*)((unsigned char*)m+0x08)=0;}
}
/* BT3_DEFUSE_PREVIEW (mod_defuse_cinematic.inc): makes extra `target` member `member` of fighter `who` and merges it
   the way a dance fusion does. 1 when the fusion partner lookup now finds it. */
int Port_DefusePreviewLink(int who,int member,int target){
 if(who<0||who>=2||member<0||member>=5||target<2||target-2>=sFightCount)return 0;
 sFight[target-2].member=who*8+member;Port_ExtraFusionConsume(who,member);
 return Port_FusionPartnerActor(who,member)==target;
}

/* 1 when extra k was merged away by a fusion (the HUD and the fighter update leave it out). */
int Port_FightConsumed(int k) {
    return k >= 0 && k < sFightCount ? sFight[k].consumed || Port_StorySceneParked(k + 2) : 0;
}

/* Keeps a merged extra out of the picture: a knock-out change rebounds its object's model (which comes back
   visible) and the death animation would leave it lying on the ground. Runs after the fighters' own update,
   before the objects are drawn: hide it, keep its health at zero and put its place far below the stage. */
void Port_ExtraConsumedUpdate(void){
 extern int BtlChar_GetCount(void),Port_FighterObjId(int);extern void*BtlChar_Get(int),*BtlChar_GetPos(void*),*BtlMember_GetActive(void*),*BtlObj_Get(int);
 extern void BtlObj_SetPartVisible(void*,unsigned,int);int i;
 for(i=0;i<BtlChar_GetCount()&&i<16;i++)if(Port_FusionConsumedActor(i)){
  void*c=BtlChar_Get(i),*m=c?BtlMember_GetActive(c):NULL;float*p=c?(float*)BtlChar_GetPos(c):NULL;int id=Port_FighterObjId(i);void*o=id>=0?BtlObj_Get(id):NULL;
  if(o)BtlObj_SetPartVisible(o,0,0);if(m)*(int*)((unsigned char*)m+0x40)=0;if(p){p[0]=0;p[1]=-100000;p[2]=0;}
 }
}

/* ---- the pause menu's fusion list --------------------------------------------------------------------------- */

void Port_UltimateRefused(int actor, int chara, int locked, int ki, int cost) { /* round 189 (btl_act_j.c) */
    static int said;
    if (said < 200) { said++; fprintf(stderr, "bt3: ultimate refused: actor%d chara %d, rival locked %d, ki %d, cost %d\n", actor, chara, locked, ki, cost); }
}
extern unsigned Port_GameBigAlloc(int size); /* port/src/plat_mem.c: the port's own arena */

/* UTF-8 (the names as the select shows them) into the game's UTF-16 text. */
static int skill_name_units(uint16_t *out, int cap, const char *s) {
    int n = 0;

    while (*s != '\0' && n < cap) {
        unsigned c = (unsigned char)*s++;

        if (c < 0x80) {
            out[n++] = (uint16_t)c;
        } else if ((c & 0xE0) == 0xC0 && *s != '\0') {
            out[n++] = (uint16_t)(((c & 0x1F) << 6) | ((unsigned char)*s++ & 0x3F));
        } else if ((c & 0xF0) == 0xE0 && s[0] != '\0' && s[1] != '\0') {
            out[n++] = (uint16_t)(((c & 0x0F) << 12) | (((unsigned char)s[0] & 0x3F) << 6) | ((unsigned char)s[1] & 0x3F));
            s += 2;
        } else if ((c & 0xF8) == 0xF0 && s[0] != '\0' && s[1] != '\0' && s[2] != '\0') {
            unsigned cp = ((c & 0x07) << 18) | (((unsigned char)s[0] & 0x3F) << 12) |
                          (((unsigned char)s[1] & 0x3F) << 6) | ((unsigned char)s[2] & 0x3F);

            s += 3;
            if (cp >= 0x10000 && n + 1 < cap) {
                cp -= 0x10000;
                out[n++] = (uint16_t)(0xD800 + (cp >> 10));
                out[n++] = (uint16_t)(0xDC00 + (cp & 0x3FF));
            }
        } else {
            out[n++] = '?';
        }
    }
    return n;
}

/* TextBox keeps this string until drawing the clip. Each select box owns its buffer. */
int Port_CharaPowerText(int chara, int costume, unsigned short *out, int cap) {
    char label[48];
    int n;
    if (cap < 2 || !chara_power_format(chara, costume, label, sizeof(label)))
        return 0;
    out[0] = 0xFEFF;
    n = skill_name_units(out + 1, cap - 2, label);
    out[n + 1] = 0;
    return 1;
}

/* Round 49: the name of a form whose identity changes with the costume (the fight HUD). */
extern int Port_Beta8TransformCostume(int, int, int);
const char *Port_CharaNameCostume(int chara, int costume) {
    /* Round 61: the name says the top of the form's own climb (kk_form_range): Goku (Medio) x20..x30 (Traje 5
       x30..x50), Goku (Medio Peliculas Z) Trajes 1-2 x20, Traje 3 x30..x50, Traje 4 x60..x100. */
    if (chara == 232 && costume == 4) return "Goku Kaioken x50 al Límite";
    if (chara == 232) return "Goku Kaioken x30 al Límite";
    if (chara == 397 && costume == 2) return "Goku Kaioken x50";
    if (chara == 397 && costume == 3) return "Goku Kaioken x100";
    if (chara == 397) return "Goku Kaioken x20";
    if (chara == 558) return "Android Yamcha (U.9) Potencia Máxima";
    if (chara == 428) return r93_is_hit_anime(chara, costume) ? "Hit (Anime)" : "Hit (Manga)"; /* Round 93 */
    if (chara == 544 && costume == 2) return "Dyspo (Velocidad de la Luz Máxima)"; /* Round 94 */
    if (costume == 3 && !Port_IsBeta25()) switch (chara) { /* round 209: the fusion of Goku and Vegeta (U.18) */
    case 110: return "Gogeta (U.18)";
    case 53: return "Gogeta (U.18) Super Saiyajin";
    case 249: return "Gogeta (U.18) Super Saiyajin 2";
    case 172: return "Gogeta (U.18) Super Saiyajin 3";
    }
    return Port_CharaName(chara);
}
int Port_CharaNameString(int chara, unsigned short *out, int cap) {
    const char *name = Port_CharaName(chara);
    int n;
    if (cap < 2 || name == NULL || name[0] == '\0')
        return 0;
    out[0] = 0xFEFF;
    n = skill_name_units(out + 1, cap - 2, name);
    out[n + 1] = 0;
    return 1;
}

/* Rewrites the transformation/fusion page of a character's skill-list text (the model's entry 0x2D + language,
   UTF-16) from the live BtlParam. The mod added transformation and fusion links, but the disc text still lists
   only the stock ones (and some characters had no fusion lines at all). The page is found structurally: the page
   whose entries are followed by "!F%0Pareja:" lines, else the page titled "Transform...", else the last page.
   The fusion entries take their result's name in the brackets plus the live cost and partners; live
   transformations with no line of their own are appended before the fusions, and live fusions with no line are
   appended at the end. A flat script with no page header (the older synthetic fixture) is patched entry by entry
   and nothing is appended. A new copy is made in the port's arena (the model's text is not touched). */

/* 1 when the first n units of s contain the ASCII string needle. */
static int skill_has(const uint16_t *s, int n, const char *needle) {
    int i, j;

    for (i = 0; i < n; i++) {
        for (j = 0; needle[j] != '\0' && i + j < n; j++) {
            if (s[i + j] != (uint16_t)(unsigned char)needle[j]) {
                break;
            }
        }
        if (needle[j] == '\0') {
            return 1;
        }
    }
    return 0;
}

/* The distinct partner ids of fusion recipe idx, in recipe order (repeated ids are padding). */
static int skill_partners(const unsigned char *p, int idx, int *out) {
    int n = 0, j, k;

    for (j = 0; j < 4; j++) {
        int id = p[0xBA + 4 * idx + j];

        if (id == 0xFF) {
            continue;
        }
        for (k = 0; k < n; k++) {
            if (out[k] == id) {
                break;
            }
        }
        if (k == n) {
            out[n++] = id;
        }
    }
    return n;
}

extern const char *Port_R135FusionText(int chara, int costume, int seq, int partners); /* round 135, plat_beta8.c */
/* Writes "!F*" + two icon digits + the cost digit + the name (no line break); returns the units written. */
static int skill_emit_entry(uint16_t *out, int cap, int icon, int cost, const char *name) {
    int n = 0;

    if (cap < 8) {
        return 0;
    }
    out[n++] = '!';
    out[n++] = 'F';
    out[n++] = '*';
    out[n++] = (uint16_t)('0' + (icon / 10) % 10);
    out[n++] = (uint16_t)('0' + icon % 10);
    out[n++] = (uint16_t)('0' + cost % 10);
    n += skill_name_units(out + n, cap - n - 1, name);
    return n;
}

/* Round 220, after Pyrosea98's hotfix 4: the Spanish list of General Blue lacks his fifth technique, which the other
   languages have. It goes in before the next page; the script of the disc is not touched. Four bars, what those lists
   say and what it costs here (round 208). */
static void skill_blue_ultimate(void *textSlot) {
    extern unsigned Port_BattleTextAlloc(int size);
    unsigned addr = 0;
    const uint16_t *src;
    uint16_t *out, row[160];
    int i, len, insert = -1, fourth = -1, entries = 0, extra;

    if (textSlot == NULL) return;
    memcpy(&addr, textSlot, sizeof(addr));
    if (addr == 0) return;
    src = (const uint16_t *)(uintptr_t)addr;
    for (len = 0; len < 0x8000 && src[len] != 0; len++) {}
    if (len < 12 || len == 0x8000) return;
    for (i = 0; i + 6 < len; i++) {
        if (i && src[i - 1] != '\n' && src[i - 1] != 0xFEFF) continue;
        if (src[i] != '!' || src[i + 1] != 'F') continue;
        if (src[i + 2] == '$' && src[i + 3] != '0') { if (src[i + 3] == '1') insert = i; break; }
        if (src[i + 2] == '*' && ++entries == 4) fourth = i;
    }
    if (insert < 0 || entries != 4 || fourth < 0 || !skill_has(src + fourth, insert - fourth, "Skewer!")) return;
    extra = skill_name_units(row, 160, "!F*140\302\241Chispa de motor cohete!\n"
        "!1#<PAD=\357\274\254\357\274\222\357\274\213\342\206\223\357\274\213\342\226\263>\n"
        "!2#<PAD=\342\200\240\344\270\213\357\274\213\342\205\241\345\277\205\357\274\221>\n"
        "!8#<PAD=\357\274\262\357\274\221\357\274\213\342\206\223\357\274\213\342\226\263>\n"
        "!4#<PAD=\357\274\254\357\274\221\357\274\213\342\206\223\357\274\213\342\226\263>\n");
    if (extra <= 0 || extra >= 160 || (out = (uint16_t *)(uintptr_t)Port_BattleTextAlloc((len + extra + 1) * 2)) == NULL) return;
    memcpy(out, src, (size_t)insert * 2);
    memcpy(out + insert, row, (size_t)extra * 2);
    memcpy(out + insert + extra, src + insert, (size_t)(len + 1 - insert) * 2);
    addr = (unsigned)(uintptr_t)out;
    memcpy(textSlot, &addr, sizeof(addr));
    fprintf(stderr, "bt3: skill list: character 150 gets its fifth technique\n");
}
/* (the tests) BT3_SKILL_DUMP=1: the list as it is, in the log */
static void skill_dump(int chara, int costume, const char *when, void *textSlot) {
    unsigned addr = 0; const uint16_t *s; int i;
    if (getenv("BT3_SKILL_DUMP") == NULL || textSlot == NULL) return;
    memcpy(&addr, textSlot, sizeof(addr));
    if (addr == 0) return;
    fprintf(stderr, "skill dump %s %d %d:\n", when, chara, costume);
    for (s = (const uint16_t *)(uintptr_t)addr, i = 0; i < 1400 && s[i]; i++) {
        unsigned c = s[i];
        if (c < 0x80) fputc((int)c, stderr);
        else if (c < 0x800) fprintf(stderr, "%c%c", 0xC0 | c >> 6, 0x80 | (c & 63));
        else fprintf(stderr, "%c%c%c", 0xE0 | c >> 12, 0x80 | (c >> 6 & 63), 0x80 | (c & 63));
    }
    fprintf(stderr, "\nskill dump end\n");
}

void Port_PatchSkillText(int chara, int costume, void *param, void *textSlot) {
    unsigned char *p = (unsigned char *)param;
    uint16_t *src;
    uint16_t *out;
    int eStart[64], ePage[64], eFusion[64], eSlot[64];
    int transformPage[10];
    int entryCount = 0, overflow = 0, page = -1, pages = 0, lastPage = -1;
    int endLine = -1, prevEntry = -1;
    int liveTrans = 0, liveFusion = 0, tp = -1;
    int formSlots[4], recipeSlots[3], newFormPage = 0;
    int transOnPage = 0, fusionOnPage = 0, firstFusion = -1;
    int injectTrans = -1, injectFusion = -1, prevSlot = -1, tail = -1;
    int transRenamed = 0, transIndex = 0;
    int rewriteForms=Port_Beta8HasFormPolicy(chara,costume),skipFormDetails=0;
    int len, cap, at, i, j, k, lineStart;

    for (i = 0; i < 10; i++) {
        transformPage[i] = 0;
    }
    if (chara < 0 || param == NULL) {
        return;
    }
    Port_Beta8PatchCostumeFormParam(chara,costume,p);
    if (chara == 224 || chara == 234) {
        /* Base Gogetto carries the base aura, not the SSJ1 donor's yellow one. */
        p[0] = 1;
        p[3] = 5;
        p[0xAD] = 0;
    }
    {
        FILE *lg = Port_LogOpen("bt3_fusion.log", 1u << 20);
        if (lg != NULL) {
            fprintf(lg, "form patch: chara=%d costume=%d targets=%d,%d,%d,%d default=%d\n",
                    chara, costume, p[0x98], p[0x99], p[0x9A], p[0x9B], p[0xAC]);
            fclose(lg);
        }
    }
if (chara == 29 && costume == 4) {
        /* Vegeta (Explorador) costume 5: the Oozaru target becomes the GT costume 3 SSJ4 form. */
        for (i = 0; i < 4; i++) {
            if ((p[0x98 + i] == 30 || p[0x98 + i] == 244)) {
                p[0x98 + i] = 244;
                p[0x9C + i] = 1;
                p[0xA0 + i] = 2;
                p[0xA4 + i] = 4;
                p[0xA8 + i] = 255;
                p[0xAC] = (unsigned char)i;
            }
        }
        {
            FILE *lg = Port_LogOpen("bt3_fusion.log", 1u << 20);
            if (lg != NULL) {
                fprintf(lg, "costume5: chara=29 costume=%d target0=%d target3=%d default=%d\n",
                        costume, p[0x98], p[0x9B], p[0xAC]);
                fclose(lg);
            }
        }
    }
    /* Goku/Vegeta (Fin) transformation limits on native param (param+152..155 -> p[0x98..0x9B]) */
    if (Port_Setting("goku_vegeta_form_limits", 0) || Port_IsBeta25()) { /* (the 2.5: the Buu rule, always) */
        extern int Port_Beta8FormSlotTarget(int, int, int);
        for (i = 0; i < 4; i++) {
            int t = p[0x98 + i];
            int mapped = Port_Beta8FormSlotTarget(chara, i, t);
            /* Round 122: Saitama's Modo Serio is a gate checked when he transforms (Port_IsFormAllowed in
               btl_act_j.c), not a limit: at the fight's start the gate is shut, and dropping the slot here would
               take the form away for the whole fight. */
            if (mapped != 0xFF && !((chara == 825 && mapped == 826) || (chara == 826 && mapped == 825)) &&
                !Port_IsFormAllowed(chara, costume, mapped)) {
                p[0x98 + i] = 0xFF;
            }
        }
    }
    /* Split hybrid entries must not inherit unrelated fusion recipes from a
       Vegetto/Gogeta animation donor. Only explicitly authored pairs below apply. */
    {static const int hybrid[]={214,215,216,218,219,220,221,222,223,224,225,226,229,230,234,235,238,239,241};
     int n,j;for(n=0;n<(int)(sizeof(hybrid)/sizeof(hybrid[0]));n++)if(chara==hybrid[n]){
      for(j=0;j<3;j++){p[0xB4+j]=p[0xAE + j]=p[0xB1+j]=p[0xB7+j]=255;for(i=0;i<4;i++)p[0xBA+4*j+i]=255;}break;
     }}
    /* Canonical matching Fin forms. The result is the same form, in either
       initiating direction. SSJ4 potara59 costume0 is the new normal Vegetto. */
    {
        static const int pairs[][4]={{3,34,110,51},{4,35,53,52},{5,36,249,166},{6,237,172,149},{200,202,54,59}};
        int n,j,other,fch=Port_Beta8FusionStockId(chara); /* Vegeta Majin 620..623 fuses as 34/35/36/237 */
        for(n=0;n<5;n++){
            other=fch==pairs[n][0]?pairs[n][1]:fch==pairs[n][1]?pairs[n][0]:-1;
            if(other<0)continue;
            for(j=0;j<3;j++){
                p[0xB4+j]=p[0xAE + j]=p[0xB1+j]=p[0xB7+j]=255;
                for(i=0;i<4;i++)p[0xBA+j*4+i]=255;
            }
            for(j=0;j<2;j++){
                p[0xB4+j]=(unsigned char)pairs[n][j==0?3:2];p[0xAE + j]=1;p[0xB1+j]=(unsigned char)(2-j);p[0xB7+j]=(unsigned char)other;
                for(i=0;i<4;i++)p[0xBA+j*4+i]=(unsigned char)other;
            }
            /* Preserve the authored SSJ4 cross-family partners on Vegeta Fin. */
            if(chara==202){p[0xBA+1]=10;p[0xBA+2]=233;p[0xBA+5]=10;p[0xBA+6]=233;}
            /* Retain the costume3 Gokhan route beside the two Fin pair routes. */
            if(chara==3&&costume==2){p[0xB4+2]=214;p[0xAE + 2]=1;p[0xB1+2]=2;p[0xB7+2]=21;for(i=0;i<4;i++)p[0xBA+8+i]=21;}
        }
        /* The wipe above also removed the What-If Vegehan recipe (Vegeta Fin 34 / Vegeta Majin 620 + Gohan 17 ->
           SX 616, potara, cost 3) that Port_Beta8PatchCostumeFormParam authored: re-add it in the free third slot,
           same layout, so Vegehan can be started from Vegeta's side too (Port_Beta8FusionResult resolves it). */
        if(fch==34&&p[0xB4 + 2]==255){p[0xB4 + 2]=SX_R(616);p[0xAE + 2]=3;p[0xB1 + 2]=2;p[0xB7 + 2]=17;p[0xBA + 8]=17;p[0xBA + 9]=p[0xBA + 10]=p[0xBA + 11]=255;}
        if(chara==21){
            p[0xB4]=214;p[0xAE]=1;p[0xB1]=2;p[0xB7]=3;for(i=0;i<4;i++)p[0xBA+i]=3;
        }
    }
    /* The GT base pair is not in the stock tables: Goku (GT) costume 3 + Vegeta (GT) fuses into
       Vegetto GT (215). Add the recipe to the live parameter block so the page and CanFuse both see it. */
    if ((chara == 7 || chara == 122) && !(chara == 122 && (costume == 2 || costume == 3))) {
        int wantPartner = chara == 7 ? 122 : 7;
        int have = -1, freeSlot = -1;

        for (i = 0; i < 3; i++) {
            if (p[0xB4 + i] == 215) {
                have = i;
            }
            if (p[0xB4 + i] == 0xFF && freeSlot < 0) {
                freeSlot = i;
            }
        }
        if (have >= 0) p[0xB7 + have] = (unsigned char)wantPartner;
        if (have < 0 && freeSlot >= 0) {
            p[0xB4 + freeSlot] = 215;
            p[0xAE + freeSlot] = 1;
            p[0xB1 + freeSlot] = 2; /* potara */
            p[0xB7 + freeSlot] = (unsigned char)wantPartner;
            for (i = 0; i < 4; i++) {
                p[0xBA + 4 * freeSlot + i] = (unsigned char)wantPartner;
            }
        }
    }
    V05GokoroRecipes(chara,p);
    /* GT costume-3 Goku family: both fusion styles at matching base/SSJ1/SSJ4.
       Store logical result ids so the loader retains Vegetto GT's own routes. */
    {
        static const int pairs[][4]={{7,122,110,215},{8,240,53,220},{10,38,54,223},{233,38,54,223},{9,733,172,222}}; /* round 142: + the SSJ3 */
        int k,j;
        for(k=0;k<5;k++){
            int g=pairs[k][0],v=pairs[k][1],other=-1;
            if(chara==g)other=v; /* round 142: every outfit of his (r142_fusion_ok says which pairs) */
            if((chara==v||(chara==749&&v==38))&&costume!=2&&costume!=3)other=g;
            if(other<0)continue;
            for(j=0;j<2;j++){
                p[0xB4+j]=(unsigned char)pairs[k][j+2];p[0xAE + j]=1;p[0xB1+j]=(unsigned char)(j+1);
                p[0xB7+j]=other==733?255:(unsigned char)other; /* 733: found by Port_Beta8FusionPartnerMatches */
                for(i=0;i<4;i++)p[0xBA+j*4+i]=p[0xB7+j];
                if(chara==38||chara==749){p[0xB7+j]=10;for(i=0;i<4;i++)p[0xBA+j*4+i]=10;p[0xBA+j*4+1]=233;}
            }
        }
    }
    /* Fusion of fusions, one recipe per form. The stock data only has the SSJ1 pair; the rest
       are added to the live parameter blocks. Dance -> Metamoran, potara -> Potara. */
    {
        static const struct {
            int a, b, dance, potara;
        } sGogettoPairs[] = {
            {  51, 110, 224, 234 }, /* base */
            {  52,  53, 225, 235 }, /* SSJ1 */
            { 166, 249, 226, 238 }, /* SSJ2 */
            { 149, 172, 229, 239 }, /* SSJ3 */
            {  59,  54, 230, 241 }  /* SSJ4 */
        };
        int pidx;

        for (pidx = 0; pidx < (int)(sizeof(sGogettoPairs) / sizeof(sGogettoPairs[0])); pidx++) {
            int other = -1;

            if (chara == sGogettoPairs[pidx].a) {
                other = sGogettoPairs[pidx].b;
            } else if (chara == sGogettoPairs[pidx].b) {
                other = sGogettoPairs[pidx].a;
            }
            if (other < 0 || costume != 0) {
                continue;
            }
            p[0xB4 + 0] = (unsigned char)sGogettoPairs[pidx].dance;
            p[0xAE + 0] = 1;
            p[0xB1 + 0] = 1; /* dance */
            p[0xB7 + 0] = (unsigned char)other;
            p[0xB4 + 1] = (unsigned char)sGogettoPairs[pidx].potara;
            p[0xAE + 1] = 1;
            p[0xB1 + 1] = 2; /* potara */
            p[0xB7 + 1] = (unsigned char)other;
            for (i = 0; i < 4; i++) {
                p[0xBA + 4 * 0 + i] = (unsigned char)other;
                p[0xBA + 4 * 1 + i] = (unsigned char)other;
            }
        }
    }
    { extern void Port_R135FusionParam(int, int, unsigned char *); Port_R135FusionParam(chara, costume, p); } /* round 135 */
    for (i = 0; i < 4; i++) {
        if (p[0x98 + i] != 0xFF) {
            formSlots[liveTrans++] = i;
        }
    }
    for (i = 0; i < 3; i++) {
        if (p[0xB4 + i] != 0xFF && (p[0xBA + 4 * i] != 0xFF || (p[0xB4 + i] == 254 && chara >= 828))) {
            recipeSlots[liveFusion++] = i;
        }
    }
    skill_dump(chara, costume, "before", textSlot);
    if (chara == 150) { skill_blue_ultimate(textSlot); skill_dump(chara, costume, "after", textSlot); }
    if (!rewriteForms && liveTrans == 0 && liveFusion == 0) {
        return; /* (nothing to list) */
    }
    /* The object owns a 32-bit PS2 pointer field, even in a 64-bit host. */
    uint32_t textAddress = 0;
    if (textSlot != NULL) memcpy(&textAddress, textSlot, sizeof(textAddress));
    if (textSlot == NULL || (src = (uint16_t *)(uintptr_t)textAddress) == NULL) {
        return;
    }
    for (len = 0; len < 0x8000 && src[len] != 0; len++) {
    }
    if (len <= 0 || len >= 0x8000) {
        return;
    }

    /* Pass 1: the entry lines, their page, and which ones are followed by a "Pareja:" detail line. */
    lineStart = 0;
    for (i = 0; i <= len; i++) {
        int end, tag = 0;

        if (i != len && src[i] != '\n') {
            continue;
        }
        end = i;
        if (end - lineStart >= 3 && src[lineStart] == '!' && src[lineStart + 1] == 'F') {
            tag = src[lineStart + 2];
        }
        if (tag == '$') {
            if (end - lineStart >= 4) {
                int d = src[lineStart + 3] - '0';

                if (d >= 0 && d <= 8) {
                    page = d;
                } else {
                    page++;
                }
                lastPage = page;
                if (page >= 0 && page < 10 &&
                    (skill_has(src + lineStart + 4, end - lineStart - 4, "ransform") ||
                     skill_has(src + lineStart + 4, end - lineStart - 4, "RANSFORM"))) {
                    transformPage[page] = 1;
                }
            }
            pages = 1;
            prevEntry = -1;
        } else if (tag == '@') {
            if (endLine < 0) {
                endLine = lineStart;
            }
            prevEntry = -1;
        } else if (tag == '*') {
            if (entryCount < 64) {
                eStart[entryCount] = lineStart;
                ePage[entryCount] = page;
                eFusion[entryCount] = 0;
                prevEntry = entryCount;
                entryCount++;
            } else {
                overflow = 1;
            }
        } else if (tag == '%') {
            if (prevEntry >= 0 && skill_has(src + lineStart + 3, end - lineStart - 3, "Pareja:")) {
                eFusion[prevEntry] = 1;
            }
            prevEntry = -1;
        } else {
            prevEntry = -1;
        }
        lineStart = i + 1;
    }
    if (overflow) {
        return; /* (a script this long is not one we know how to rewrite) */
    }

    /* The transformation/fusion page, and its entry counts. */
    if (pages) {
        for (i = 0; i < entryCount; i++) {
            if (eFusion[i] && ePage[i] >= 0) {
                tp = ePage[i];
                break;
            }
        }
        if (tp < 0) {
            for (i = 0; i <= lastPage && i < 10; i++) {
                if (transformPage[i]) {
                    tp = i;
                }
            }
            if (tp < 0 && (liveTrans || liveFusion || rewriteForms) && lastPage < 9) {
                tp = lastPage + 1;
                newFormPage = 1;
            }
        }
        for (i = 0; i < entryCount; i++) {
            eSlot[i] = -1;
            if (ePage[i] != tp) {
                continue;
            }
            if (eFusion[i]) {
                eSlot[i] = fusionOnPage++;
                if (firstFusion < 0) {
                    firstFusion = i;
                }
            } else {
                transOnPage++;
            }
        }
    } else {
        /* Flat script: every entry that is followed by a "Pareja:" line is a fusion entry, in order. */
        for (i = 0; i < entryCount; i++) {
            eSlot[i] = -1;
            if (eFusion[i]) {
                eSlot[i] = fusionOnPage++;
            }
        }
    }

    tail = endLine >= 0 ? endLine : (src[len - 1] == '\n' ? len : -1);
    if (tp >= 0) {
        if (liveTrans > transOnPage) {
            injectTrans = firstFusion >= 0 ? eStart[firstFusion] : tail;
        }
        if (liveFusion > fusionOnPage) {
            injectFusion = tail;
        }
        if (newFormPage && injectTrans < 0 && injectFusion >= 0) {
            injectTrans = tail;
        }
    }

    /* Flat skill scripts also need a newly added third recipe (Gokhan). */
    if(pages==0&&liveFusion>fusionOnPage)injectFusion=tail;
    if(rewriteForms&&tp>=0){
        injectTrans=firstFusion>=0?eStart[firstFusion]:tail;
        for(i=0;i<entryCount;i++)if(!eFusion[i]&&ePage[i]==tp){injectTrans=eStart[i];break;}
    }
    cap = len + 4096;
    {   /* round 195: freed with the battle (it stayed for ever, one more with every transformation) */
        extern unsigned Port_BattleTextAlloc(int size);
        out = (uint16_t *)(uintptr_t)Port_BattleTextAlloc(cap * 2);
    }
    if (out == NULL) {
        return;
    }

    /* Pass 2: copy line by line, patching the live entries and appending the ones the disc text lacks. */
    at = 0;
    lineStart = 0;
    for (i = 0; i <= len; i++) {
        int end, idx = -1, slot = -1;

        if (i != len && src[i] != '\n') {
            continue;
        }
        end = i;
        if (lineStart == injectTrans) {
            if (newFormPage) {
                at += skill_name_units(out+at, cap-at-2, "!F$");
                out[at++] = (uint16_t)('0' + tp);
                at += skill_name_units(out+at, cap-at-2,
                    Port_Setting("mod_language", 1) == 1 ? "Transformaci\xC3\xB3n y fusi\xC3\xB3n" : "Transformation and fusion");
                out[at++] = '\n';
            }
            if(rewriteForms){
                static const char*dirs[]={"←＋Ｒ３","↑＋Ｒ３","→＋Ｒ３","↓＋Ｒ３"};
                for(j=0;j<5&&at+1024<cap;j++){
                    int raw=j<4?p[0x98+j]:Port_Beta8ExtraFormField(chara,costume,j,0),cost=j<4?p[0x9c+j]:Port_Beta8ExtraFormField(chara,costume,j,1);
                    int target=Port_Beta8CostumeFormTarget(chara,costume,raw);const char*nm;const char*glyph;
                    if(raw<0||raw==255)continue;nm=Port_CharaNameCostume(target,Port_Beta8TransformCostume(chara,costume,target));glyph=j==4||p[0xac]==j?"Ｒ３":dirs[j]; /* round 61: the form's name for this costume */
                    if(!nm[0]||cost>9)continue;
                    at+=skill_emit_entry(out+at,cap-at-2,0,cost,nm);out[at++]='\n';
                    at+=skill_name_units(out+at,cap-at-2,"!F%0Transformación: ");at+=skill_name_units(out+at,cap-at-2,nm);out[at++]='\n';
                    at+=skill_name_units(out+at,cap-at-2,"!D#<PAD=");at+=skill_name_units(out+at,cap-at-2,glyph);out[at++]='>';out[at++]='\n';
                    if(j<4&&p[0xa4+j]==3){at+=skill_name_units(out+at,cap-at-2,"!D#Requiere luna llena.");out[at++]='\n';}
                }
            }else
            for (j = transOnPage; j < liveTrans && at + 1024 < cap; j++) {
                int formSlot = formSlots[j];
                int cost = p[0x9C + formSlot];
                int target = Port_Beta8CostumeFormTarget(chara,costume, p[0x98 + formSlot]);
                const char *nm = Port_CharaName(target);

                if (nm[0] != '\0' && cost <= 9) {
                    at += skill_emit_entry(out + at, cap - at - 2, 0, cost, nm);
                    {
                        static const char *hint[] = { " (R3 + \xE2\x86\x90)", " (R3 + \xE2\x86\x91)",
                                                      " (R3 + \xE2\x86\x92)", " (R3 + \xE2\x86\x93)" };
                        at += skill_name_units(out+at, cap-at-2, p[0xAC] == formSlot ? " (R3)" : hint[formSlot]);
                    }
                    out[at++] = '\n';
                }
            }
            injectTrans = -1;
        }
        if (lineStart == injectFusion) {
            int ordinal;
            for (ordinal = fusionOnPage; ordinal < liveFusion && at + 1024 < cap; ordinal++) {
                int j = recipeSlots[ordinal];
                int cost = p[0xAE + j];
                int ids[4];
                int n = skill_partners(p, j, ids);
                int first = 1;
                const char *nm = p[0xB4 + j] == 254 ? Port_R135FusionText(chara, costume, p[0xB1 + j], 0) : Port_CharaName(p[0xB4 + j]);

                if (chara == 3 && p[0xBA + 4 * j] == 21 && p[0xB4 + j] == 51) {
                    nm = "Gokhan";
                }
                if (chara == 7 && p[0xBA + 4 * j] == 122 && p[0xB4 + j] == 51) {
                    nm = "Vegetto GT";
                }
                if ((chara == 52 || chara == 53) && p[0xB4 + j] == 54) {
                    nm = "Gogetto SSJ";
                }
                if ((chara == 52 || chara == 53) && p[0xB4 + j] == 59) {
                    nm = "Gogetto Potara SSJ";
                }
                if (nm[0] == '\0' || cost > 9) {
                    continue;
                }
                out[at++] = '!';
                out[at++] = 'F';
                out[at++] = '*';
                out[at++] = '0';
                out[at++] = '0';
                out[at++] = (uint16_t)('0' + cost);
                at += skill_name_units(out + at, cap - at - 2,
                    p[0xB1 + j] == 2 ? "Potara [" :
                    Port_Setting("mod_language", 1) == 1 ? "Fusi\xC3\xB3n [" : "Fusion [");
                at += skill_name_units(out + at, cap - at - 2, nm);
                out[at++] = ']';
                out[at++] = '\n';
                if (p[0xB4 + j] == 254) { /* round 135 */
                    out[at++] = '!'; out[at++] = 'F'; out[at++] = '%'; out[at++] = '0';
                    at += skill_name_units(out + at, cap - at - 2, "Pareja: ");
                    at += skill_name_units(out + at, cap - at - 2, Port_R135FusionText(chara, costume, p[0xB1 + j], 1));
                    out[at++] = '\n';
                }
                if (n > 0) {
                    out[at++] = '!';
                    out[at++] = 'F';
                    out[at++] = '%';
                    out[at++] = '0';
                    at += skill_name_units(out + at, cap - at - 2, "Pareja: ");
                    for (k = 0; k < n; k++) {
                        const char *pn = Port_CharaName(ids[k]);

                        if (pn[0] == '\0') {
                            continue;
                        }
                        if (!first) {
                            out[at++] = ' ';
                            out[at++] = '/';
                            out[at++] = ' ';
                        }
                        at += skill_name_units(out + at, cap - at - 2, pn);
                        first = 0;
                    }
                    out[at++] = '\n';
                }
            }
            injectFusion = -1;
        }
        for (j = 0; j < entryCount; j++) {
            if (eStart[j] == lineStart) {
                idx = j;
                break;
            }
        }
        if (idx >= 0) {
            int ordinal = eSlot[idx];
            if (ordinal >= 0 && ordinal < liveFusion) slot = recipeSlots[ordinal];
        }
        if(rewriteForms&&tp>=0){
            if(idx>=0){skipFormDetails=!eFusion[idx]&&ePage[idx]==tp;}
            else if(end-lineStart>=3&&src[lineStart]=='!'&&src[lineStart+1]=='F'&&(src[lineStart+2]=='$'||src[lineStart+2]=='@'))skipFormDetails=0;
            if(skipFormDetails){lineStart=i+1;prevSlot=-1;continue;}
        }
        if (slot >= 0 && slot < 3 && p[0xB4 + slot] != 0xFF && at + 2048 < cap) {
            const char *nm = p[0xB4 + slot] == 254 ? Port_R135FusionText(chara, costume, p[0xB1 + slot], 0) : Port_CharaName(p[0xB4 + slot]);
            int outStart = at;
            int lb = -1, rb = -1;

            /* The mod's custom fusion names (the result id alone cannot name the recipe). */
            if (chara == 3 && p[0xBA + 4 * slot] == 21 && p[0xB4 + slot] == 51) {
                nm = "Gokhan";
            }
            if (chara == 7 && p[0xBA + 4 * slot] == 122 && p[0xB4 + slot] == 51) {
                nm = "Vegetto GT";
            }
            if ((chara == 52 || chara == 53) && p[0xB4 + slot] == 54) {
                nm = "Gogetto SSJ";
            }
            if ((chara == 52 || chara == 53) && p[0xB4 + slot] == 59) {
                nm = "Gogetto Potara SSJ";
            }
            for (k = lineStart + 3; k < end; k++) {
                if (src[k] == '[' && lb < 0) {
                    lb = k;
                }
                if (src[k] == ']') {
                    rb = k;
                }
            }
            if (nm[0] != '\0' && lb >= 0 && rb > lb) {
                int kind = p[0xB1 + slot];
                if (kind == 1 || kind == 2) {
                    for (k = lineStart; k < lineStart + 6; k++) out[at++] = src[k];
                    at += skill_name_units(out + at, cap - at - 2,
                        kind == 2 ? "Potara [" :
                        Port_Setting("mod_language", 1) == 1 ? "Fusi\xC3\xB3n [" : "Fusion [");
                } else {
                    for (k = lineStart; k <= lb; k++) out[at++] = src[k];
                }
                at += skill_name_units(out + at, cap - at - 2, nm);
                for (k = rb; k < end; k++) {
                    out[at++] = src[k]; /* the rest of the line, ']' included */
                }
            } else if (nm[0] != '\0' && lb < 0) {
                for (k = lineStart; k < lineStart + 6 && k < end; k++) {
                    out[at++] = src[k]; /* !F* and the three digits */
                }
                at += skill_name_units(out + at, cap - at - 2, nm);
            } else {
                for (k = lineStart; k < end; k++) {
                    out[at++] = src[k];
                }
            }
            if (i < len) {
                out[at++] = '\n';
            }
            /* The first two digits select the icon; only the third is the stock cost. Keep it in sync with
               this recipe's live BtlParam instead of the disc's stale text. */
            if (p[0xAE + slot] <= 9 && at - outStart >= 6) {
                out[outStart + 5] = (uint16_t)('0' + p[0xAE + slot]);
            }
        } else if (idx < 0 && prevSlot >= 0 && end - lineStart >= 4 && src[lineStart] == '!' &&
                   src[lineStart + 1] == 'F' && src[lineStart + 2] == '%' && at + 2048 < cap) {
            uint16_t joined[512];
            int found = -1, jn = 0, ids[4], n, first = 1;

            for (k = lineStart + 3; k + 7 < end; k++) {
                if (src[k] == 'P' && src[k + 1] == 'a' && src[k + 2] == 'r' && src[k + 3] == 'e' &&
                    src[k + 4] == 'j' && src[k + 5] == 'a' && src[k + 6] == ':' && src[k + 7] == ' ') {
                    found = k + 7;
                    break;
                }
            }
            if (found >= 0) {
                while (found < end && src[found] == ' ') {
                    found++;
                }
                n = skill_partners(p, prevSlot, ids);
                if (p[0xB4 + prevSlot] == 254) jn += skill_name_units(joined + jn, 512 - jn - 2, Port_R135FusionText(chara, costume, p[0xB1 + prevSlot], 1)); /* round 135 */
                for (j = 0; j < n; j++) {
                    const char *pn = Port_CharaName(ids[j]);

                    if (pn[0] == '\0') {
                        continue;
                    }
                    if (!first) {
                        joined[jn++] = ' ';
                        joined[jn++] = '/';
                        joined[jn++] = ' ';
                    }
                    jn += skill_name_units(joined + jn, 512 - jn - 2, pn);
                    first = 0;
                }
                if (jn != 0) {
                    for (k = lineStart; k < found; k++) {
                        out[at++] = src[k];
                    }
                    for (k = 0; k < jn; k++) {
                        out[at++] = joined[k];
                    }
                } else {
                    for (k = lineStart; k < end; k++) {
                        out[at++] = src[k];
                    }
                }
            } else {
                for (k = lineStart; k < end; k++) {
                    out[at++] = src[k];
                }
            }
            if (i < len) {
                out[at++] = '\n';
            }
        } else if (idx >= 0 && !eFusion[idx] && ePage[idx] == tp &&
                   (chara == 225 || chara == 226 || chara == 229 || chara == 230 ||
                    chara == 235 || chara == 238 || chara == 239 || chara == 241 || chara == 244) &&
                   transIndex < liveTrans) {
            int formSlot = formSlots[transIndex];
            int t = p[0x98 + formSlot];
            int icon = end - lineStart >= 5 ? (src[lineStart+3]-'0')*10+src[lineStart+4]-'0' : 0;
            at += skill_emit_entry(out+at, cap-at-2, icon, p[0x9C+formSlot], Port_CharaName(t));
            if(t == 224 || t == 234 || (chara == 244 && t == 29)) {
                static const char *hint[] = { " (R3 + \xE2\x86\x90)", " (R3 + \xE2\x86\x91)",
                                              " (R3 + \xE2\x86\x92)", " (R3 + \xE2\x86\x93)" };
                at += skill_name_units(out+at, cap-at-2, hint[formSlot]);
            }
            transIndex++;
            if(i < len)out[at++]='\n';
        } else if (chara == 29 && costume == 4 && !transRenamed && idx >= 0 && !eFusion[idx] && ePage[idx] == tp) {
            /* Costume 5's only form is the GT costume 3 model: rewrite the stock Oozaru line. */
            transRenamed = 1;
            if (end - lineStart >= 6) {
                for (k = lineStart; k < lineStart + 5; k++) {
                    out[at++] = src[k];
                }
                out[at++] = '1';
                at += skill_name_units(out + at, cap - at - 2, "Vegeta Explorador SSJ4");
            } else {
                for (k = lineStart; k < end; k++) {
                    out[at++] = src[k];
                }
            }
            if (i < len) {
                out[at++] = '\n';
            }
        } else {
            for (k = lineStart; k < end; k++) {
                out[at++] = src[k];
            }
            if (i < len) {
                out[at++] = '\n';
            }
        }
        prevSlot = (slot >= 0 && slot < 3) ? slot : -1;
        lineStart = i + 1;
    }
    if (injectTrans >= 0 || injectFusion >= 0) {
        return; /* (the insertion point was not reached; leave the stock text untouched) */
    }
    if (at >= cap) {
        return;
    }
    out[at] = 0;
    textAddress = (uint32_t)(uintptr_t)out;
    memcpy(textSlot, &textAddress, sizeof(textAddress));
}

/* Full dump of the select's master cell/form table (the mod's grouping) for the roster audit: one line pe
   cell with every form and its name. Written when the grid is built. */
typedef struct {
    int id, formCount, form[7];
} PortAuditCell;

void Port_DlcAudit(void *cellsv, int count, int mode) {
    PortAuditCell *cells = (PortAuditCell *)cellsv;
    FILE *fp;
    int i, j;

    {static unsigned said[16];static int n;unsigned key=(unsigned)mode<<16^(unsigned)count;
     for(i=0;i<n;i++)if(said[i]==key)return; /* Round 143: once a session each, not at every select (274 MB logged) */
     if(n<16)said[n++]=key;}
    if (cells == NULL) {
        return;
    }
    fp = Port_LogOpen("bt3_dlc.log", 4u << 20);
    if (fp == NULL) {
        return;
    }
    fprintf(fp, "=== select: mode %d, %d cells ===\n", mode, count);
    for (i = 0; i < count; i++) {
        fprintf(fp, "cell %3d: %3d (%-38s) forms %d:", i, cells[i].id, Port_CharaName(cells[i].id),
                cells[i].formCount);
        for (j = 0; j < cells[i].formCount && j < 7; j++) {
            fprintf(fp, " %3d (%s)", cells[i].form[j], Port_CharaName(cells[i].form[j]));
        }
        fprintf(fp, "\n");
    }
    fclose(fp);
}

/* One line per (cell base, added form) classified at the select: whether the form is a transformation (kept in
   the base's form reel) or a DLC character the grid promotes to its own cell. Written to bt3_dlc.log for the
   roster check. */
void Port_DlcLog(int base, int candidate, int isForm) {
    static int seen[512][2];
    static int count;
    FILE *fp;
    int i;

    for (i = 0; i < count; i++) {
        if (seen[i][0] == base && seen[i][1] == candidate) {
            return;
        }
    }
    if (count < 512) {
        seen[count][0] = base;
        seen[count][1] = candidate;
        count++;
    }
    fp = Port_LogOpen("bt3_dlc.log", 4u << 20);
    if (fp == NULL) {
        return;
    }
    fprintf(fp, "base %d (%s) + %d (%s): %s\n", base, Port_CharaName(base), candidate, Port_CharaName(candidate),
            isForm ? "transformation (stays in the form reel)" : "DLC character (own select cell)");
    fclose(fp);
}

/* Overwrite one line of an unpacked text section (the select's name table) with a name. The line keeps its
   BOM and offset; the new text must fit where the old one was (UTF-16 units). */
void Port_TextPatch(void *section, int line, const char *utf8) {
    unsigned char *p = (unsigned char *)section;
    unsigned int first, off, next = 0, lines, i;
    unsigned short *s;
    unsigned short tmp[128];
    int cap, n;

    if (p == NULL || line < 0) {
        return;
    }
    memcpy(&first, p + 4, 4);
    lines = first >> 2;
    if (lines > 4096) { /* round 189: no table of lines: what follows would be read past the end of the block */
        static int said;
        if (said < 8) { said++; fprintf(stderr, "bt3: text patch: line %d: no table at %p (first %u)\n", line, section, first); }
        return;
    }
    if ((unsigned)(line + 1) >= lines) {
        return;
    }
    memcpy(&off, p + (size_t)(line + 1) * 4, 4);
    off &= ~3u;
    /* The select's text lines are fixed 64-byte slots. The original function stopped at the old NUL,
       so a 3-character placeholder could not become "Yamu"; use the whole slot instead. */
    for (i = (unsigned)line + 2; i < lines; i++) {
        unsigned int o2;

        memcpy(&o2, p + (size_t)i * 4, 4);
        o2 &= ~3u;
        if (o2 > off && (next == 0 || o2 < next)) {
            next = o2;
        }
    }
    cap = next != 0 ? (int)((next - off) / 2) : 32;
    if (cap > 32) {
        cap = 32;
    }
    if (cap < 2) {
        return;
    }
    s = (unsigned short *)(p + off);
    n = skill_name_units(tmp, 127, utf8);
    if (n > cap - 1) {
        n = cap - 1;
    }
    s[0] = 0xFEFF;
    for (i = 0; i < (unsigned)n; i++) {
        s[1 + i] = tmp[i];
    }
    s[1 + n] = 0;
}

/* Restore the real simultaneous partner after the original-body reload completed. */
int Port_ExtraFusionRelease(int who,int member,const void*saved,const void*leader){
 extern void*BtlChar_Get(int),*BtlMember_GetActive(void*),*BtlChar_GetPos(void*),*BtlObj_Get(int);
 extern void Port_ReviveSpectator(int),BtlObj_SetPartVisible(void*,unsigned,int),BtlAct_Request(void*,int);extern int Port_FighterObjId(int);
 int target=Port_FusionPartnerActor(who,member),id;void*c,*m;float*p,*l;
 if(target<0||sFusionOwner[target]!=who+1)return 0;c=BtlChar_Get(target);m=c?BtlMember_GetActive(c):NULL;if(!m)return 0;
 memcpy(m,saved,0xA4);sFusionOwner[target]=0;sFusionLink[who][member]=0;if(target>=2)sFight[target-2].consumed=0;
 p=(float*)BtlChar_GetPos(c);l=(float*)BtlChar_GetPos((void*)leader);
 if(p&&l){
  extern float BtlCharApi_GetRadius(int),cosf(float),sinf(float);
  extern int Port_AssistSafePoint(int,float*),Port_AssistCommitPosition(int,const float*,float);
  extern void BtlChar_ClearFlag(void*,int);
  float point[4],distance=BtlCharApi_GetRadius(Port_FighterObjId(who))+BtlCharApi_GetRadius(Port_FighterObjId(target))+2;
  int attempt,j,placed=0;memcpy(p+4,l+4,4*sizeof(float));memset(p+8,0,12*sizeof(float));p[0x94/4]=l[5];if(distance<6)distance=6;if(distance>60)distance=60;
  for(j=0xF3;j<=0xF8;j++)BtlChar_ClearFlag(c,j);BtlChar_ClearFlag(c,0xFC);BtlChar_ClearFlag(c,0xFD);
  for(attempt=0;attempt<4&&!placed;attempt++){
   float angle=l[5]+(attempt/2)*1.57079633f,sign=(attempt&1)?-1.f:1.f;
   point[0]=l[0]+cosf(angle)*distance*sign;point[1]=l[1];point[2]=l[2]-sinf(angle)*distance*sign;point[3]=1;
   if(Port_AssistSafePoint(target,point))placed=Port_AssistCommitPosition(target,point,l[5]);
  }
  if(!placed){memcpy(point,l,4*sizeof(float));if(!Port_AssistSafePoint(target,point))memcpy(point,l,4*sizeof(float));Port_AssistCommitPosition(target,point,l[5]);}
 }
 id=Port_FighterObjId(target);if(id>=0){void*o=BtlObj_Get(id);if(o){extern void BtlObjBody_Warp(void*,void*);BtlObjBody_Warp(o,p);BtlObj_SetPartVisible(o,0,1);}}
 {extern void Port_DefusionBurst(int);Port_DefusionBurst(who);Port_DefusionBurst(target);}
 Port_ReviveSpectator(target);BtlAct_Request(c,0xB);return 1;
}
int Port_FusionPartnerPad(int who,int member){extern void*BtlChar_Get(int);extern int Port_TargetHuman(int);int target=Port_FusionPartnerActor(who,member);void*c;
 if(target<0||Port_FusionConsumedActor(target)||!Port_TargetHuman(target))return -1;c=BtlChar_Get(target);return c?*(int*)((unsigned char*)c+4):-1;}

#include "mod_revive_native.inc"
#include "mod_cpu_threat_native.inc"
#include "mod_assists_native.inc"
#include "mod_team_chase.inc" /* round 131 */
#include "mod_follow.inc" /* round 132 */
#include "mod_spectator.inc" /* round 132 */
#include "mod_training_health_native.inc"


/* Beta 2.5: 1 when character `chara` is Vegeta's Ultra Ego, by its name (asked once per id). */
static int b25_vegeta_ultra_ego(int chara) {
    static signed char known[300];
    const char *n;
    char low[96];
    int i;

    if (chara < 0 || chara >= 300) {
        return 0;
    }
    if (chara == 72 || chara == 233 || chara == 234) {
        return 1;
    }
    if (known[chara] == 0) {
        n = Port_CharaName(chara);
        for (i = 0; n != NULL && n[i] != '\0' && i < 95; i++) {
            low[i] = (char)((n[i] >= 'A' && n[i] <= 'Z') ? n[i] + 32 : n[i]);
        }
        low[i] = '\0';
        known[chara] = (strstr(low, "vegeta") && !strstr(low, "vegetto") && !strstr(low, "vegito") &&
                        strstr(low, "ego")) ? 1 : -1;
        if (known[chara] > 0) {
            fprintf(stderr, "bt3: beta25: %d (%s) is Vegeta Ultra Ego: not reached by transforming\n", chara, n);
        }
    }
    return known[chara] > 0;
}

int Port_IsFormAllowed(int currentChara, int costume, int targetChara) {
    extern int Port_Setting(const char *key, int def);
    extern int Port_IsBeta25(void);
    /* (round 170: a form that gave way or is still worn is each fighter's own: Port_FormLocked, asked by BtlAct_CanTransform) */
    if (!Port_IsBeta25() && r135_card(currentChara)) return r135_form_ok(currentChara, costume, targetChara); /* Round 135 */
    if (currentChara == 728 || currentChara == 794 || currentChara == 793 || currentChara == 803 || currentChara == 804 || currentChara == 764) {
        if (costume != 1 && targetChara == 764) return 0; /* round 29c: Freezer (U.8) Traje 1 -> 5a forma */
        if (costume == 1 && targetChara == 804) return 0; /*             Traje 2 -> Majin */
    }
    if (currentChara == 735 || currentChara == 796 || currentChara == 737 || currentChara == 797 || currentChara == 798 || currentChara == 820) {
        if (costume != 1 && targetChara == 820) return 0; /* round 30: Cooler (U.8) Traje 1 -> 5a forma */
        if (costume == 1 && targetChara == 798) return 0; /*           Traje 2 -> Majin Cooler */
    }
    if ((currentChara == 79 || currentChara == 121) && (costume == 0 || costume == 1) && targetChara == 196) {
        return 0; /* Turles Traje 1 y 2 sin Ozaru */
    }
    if (currentChara == 123 && costume == 0 && targetChara == 124) {
        return 0; /* Slug Traje 1 sin Forma Gigante */
    }
    if (currentChara == 267 || (currentChara >= 291 && currentChara <= 294) || currentChara == 60) {
        return 0; /* Bio Broly, Super Buu Multiverse (291..294) y Bills/Whis/Merus (60) son formas independientes */
    }
    if (currentChara == 444 && costume == 1 && (targetChara == 406 || targetChara == 407 || targetChara == 241 || targetChara == 242)) {
        return 0; /* Piccolo (Super) Traje 2 sin Definitivo ni Orange */
    }
    if (currentChara == 73 && costume == 1 && (targetChara == 314 || targetChara == 315 || targetChara == 199 || targetChara == 329)) {
        return 0; /* Vegeta Fin Traje 2 sin SSJ3 ni superiores (Traje 5 conserva SSJ3) */
    }
    if ((currentChara >= 506 && currentChara <= 508) && costume != 4 && targetChara == 509) {
        return 0; /* Kakarotto U.13 Trajes 1..4 sin Ozaru Dorado (solo Traje 5) */
    }
    if (currentChara >= 529 && currentChara <= 531 && costume == 0 && (targetChara == 531 || targetChara == 532)) {
        return 0; /* Gohan (FnF) Traje 1 solo hasta SSJ */
    }
    if (currentChara >= 529 && currentChara <= 531 && costume == 1 && targetChara == 532) {
        return 0; /* Gohan (FnF) Traje 2 solo hasta SSJ2 */
    }
    if (currentChara >= 535 && currentChara <= 538 && costume == 0 && targetChara == 539) {
        return 0; /* Frost Traje 1 sin 100% (solo Traje 2) */
    }
    if (currentChara == 112 && costume != 3 && targetChara == 555) {
        return 0; /* Majin Buu Trajes 1..3 sin Skinny Majin Buu */
    }
    if (currentChara == 112 && costume == 3 && targetChara != 555) {
        return 0; /* Majin Buu Traje 4 solo transforma a Skinny Majin Buu */
    }
    if ((currentChara == 445 || currentChara == 446 || currentChara == 549 || currentChara == 556) && costume >= 4 && targetChara == 550) {
        return 0; /* Trunks (DBS) Trajes 5..7 sin SSJ Rage */
    }
    if ((currentChara == 445 || currentChara == 446) && (targetChara == 354 || targetChara == 358)) {
        return 0;
    }
    /* What If v2 form restrictions by costume */
    if (currentChara == 489 && targetChara == 557 && costume < 5) return 0;
    if (currentChara == 491 && targetChara == 559 && costume < 5) return 0; /* round 49: Tien (U.9) Trascendental only on Traje 6 */
    if (currentChara == 490 && targetChara == 558 && costume < 4) return 0;
    /* round 30d: Tien (U.9) Kaioken x20 on every Traje */
    if ((currentChara >= 3 && currentChara <= 6) && targetChara == 560 && costume != 5) return 0;
    if ((currentChara == 159 || currentChara == 160 || currentChara == 163 || currentChara == 281) && targetChara == 561 && costume < 4) return 0;
    if ((currentChara == 482 || currentChara == 483) && targetChara == 562 && costume < 5) return 0;
    if ((currentChara == 484 || currentChara == 485) && targetChara == 563 && costume < 5) return 0;
    if ((currentChara == 17 || currentChara == 18 || currentChara == 19) && targetChara == 564 && costume != 3 && costume != 4) return 0;
    if (currentChara == 17 && targetChara == 21 && costume == 3) return 0;
    /* Round 6 costume-gated forms: Gohan (AF) = Gohan (Adulto) costume 4 is the only route to SSJ4 613 (and it skips
       Definitivo 21); Piccolo Orange 407 and Vegeta Daima SSJ 306 reach their giant / SSJ4 only from extra costume 1. */
    if ((currentChara == 17 || currentChara == 18 || currentChara == 19 || currentChara == 564) && targetChara == 613 && (costume < 4 || costume > 6)) return 0; /* round 119: Trajes 6 / 7 */
    if ((currentChara == 17 || currentChara == 18 || currentChara == 19) && costume >= 4 && costume <= 6 && targetChara == 21) return 0;
    if (targetChara == 615 || currentChara == 615) return 0; /* Goku GT SSJ2 removed (round 9) */
    if (currentChara == 825 && targetChara == 826) { extern int Port_R120SeriousAllowed(void); if (!Port_R120SeriousAllowed()) return 0; } /* round 120: Modo Serio at life <= 60 % or once he reaches the rival */
    if (currentChara == 826 && targetChara == 825) return 0;
    if ((currentChara == 66 || currentChara == 191) && targetChara == 67) return 0; /* Roshi: single Max Power form (191) */
    if ((currentChara == 260 || currentChara == 287) && targetChara == 289 && costume == 1) return 0; /* Gomah costume 2: no giant */
    if (currentChara == 407 && targetChara == 609 && costume != 1) return 0;
    if (currentChara == 306 && targetChara == 614 && costume != 1) return 0;
    if (currentChara >= 620 && currentChara <= 622 && targetChara == 623 && costume != 1) return 0; /* Vegeta Majin costume 1: up to SSJ2 */
    if (((currentChara == 323 && targetChara == 326) || (currentChara == 324 && targetChara == 327)) && costume != 1) return 0; /* Shorty / Scarface: Great Ape only on costume 2 */
    if ((currentChara == 118 || currentChara == 173) && targetChara == 119 && costume >= 4) return 0; /* Saga Garlick Jr: only the saga Super form 173 */
    if ((currentChara == 46 || currentChara == 47) && targetChara == 565 && costume != 2) return 0;
    if ((currentChara == 44 || currentChara == 45) && targetChara == 566 && costume != 3) return 0;
    if ((currentChara == 48 || currentChara == 49 || currentChara == 50) && targetChara == 567 && costume != 0 && costume != 2) return 0;
    if (currentChara == 77) {
        if (costume < 2) return 0;
        if (costume <= 3 && targetChara == 568) return 0;
        if (costume >= 4 && targetChara == 188) return 0;
    }
    if (currentChara == 80) {
        if (costume <= 2) return 0;
        if (costume <= 4 && targetChara == 569) return 0;
        if (costume >= 5 && targetChara == 175) return 0;
    }
    if (currentChara == 121 && targetChara == 570 && costume != 4) return 0;
    if (currentChara == 571 && targetChara == 572 && costume < 2) return 0;
    if ((currentChara == 131 || currentChara == 132 || currentChara == 133) && (targetChara == 573 || targetChara == 574) && costume < 3) return 0;
    if ((currentChara == 131 || currentChara == 132 || currentChara == 133 || currentChara == 573 || currentChara == 574) && targetChara == 575 && costume != 4) return 0;
    if ((currentChara == 25 && targetChara == 581) || (currentChara == 27 && targetChara == 582) ||
        (currentChara == 26 && targetChara == 583) || (currentChara == 28 && targetChara == 584)) return 0; /* round 49c: only the What If 821..824 */
    if (currentChara == 71) {
        if (costume == 4 && targetChara != 585) return 0;
        if (costume != 4 && targetChara == 585) return 0;
    }
    if (currentChara == 586 && targetChara == 587 && costume != 1) return 0;
    if (currentChara == 128 && targetChara == 588 && costume != 2) return 0;
    if (currentChara == 128 && costume == 2 && targetChara != 588) return 0;
    if ((currentChara == 418 || currentChara == 419 || currentChara == 420 || currentChara == 421 ||
         currentChara == 332 || currentChara == 344 || currentChara == 363 || currentChara == 364)) {
        if ((costume == 1 || costume == 2 || costume == 6 || costume == 7) && targetChara == 363) return 0;
        if (costume < 6 && targetChara == 364) return 0;
        if ((costume < 5 || costume == 7) && (targetChara == 422 || targetChara == 377 || targetChara == 401)) return 0;
    }
    if ((currentChara == 423 || currentChara == 346 || currentChara == 424 || currentChara == 348 ||
         currentChara == 349 || currentChara == 366)) {
        if (targetChara == 365 || targetChara == 347) return 0;
        if ((costume == 1 || costume == 2) && targetChara == 366) return 0;
        if (costume != 6 && targetChara == 425) return 0;
    }
    if (currentChara == 360 && (costume == 0 || costume == 2) && targetChara == 417) return 0;
    if (currentChara == 359 && costume >= 2 && (targetChara == 360 || targetChara == 417)) return 0;
    if ((currentChara == 426 || currentChara == 355 || currentChara == 357) && costume >= 4 &&
        (targetChara == 360 || targetChara == 417)) return 0;
    if ((currentChara == 122 || currentChara == 240 || currentChara == 236) && costume == 2 && targetChara == 38) return 0;
    if (currentChara == 389 && costume >= 1) return 0;
    if (currentChara == 390 && costume >= 1 && targetChara == 391) return 0;
    if ((currentChara >= 31 && currentChara <= 33) && targetChara == 589 && costume != 2) return 0;
    if (currentChara == 75) {
        if (costume == 0) return 0;
        if (costume == 1 && targetChara != 174) return 0;
        if (costume == 2 && targetChara != 590) return 0;
    }
    if (currentChara == 190) {
        if (costume == 0) return 0;
        if (costume == 1 && targetChara != 328) return 0;
        if (costume == 2 && targetChara != 591) return 0;
    }
    if (Port_IsBeta25()) {
        /* The 2.5, always (with or without the setting): no Majin Buu transforms; Frieza colors 1 and 2 stop at
           Full Power (95), color 3 at Golden Frieza (185; 239 is Black Frieza). Every other form is kept. */
        extern int Port_Beta25HasCostume(int chara, int costume);
        if (currentChara >= 112 && currentChara <= 117) {
            return 0;
        }
        /* Ultra Ego / Mega Instinto (72, 233, 234) is never reached via in-battle transformation */
        if (targetChara == 72 || targetChara == 233 || targetChara == 234) {
            return 0;
        }
        /* Gohan (Adulto): Estado Definitivo (21) es su tope; nunca pasa a Gohan Bestia (246) ni a ninguna forma superior */
        if (currentChara >= 17 && currentChara <= 21) {
            if (targetChara == 246 || (targetChara > 21 && targetChara != 255)) {
                return 0;
            }
        }
        /* Gohan Bestia (246) no se alcanza mediante transformacion en combate */
        if (targetChara == 246 && currentChara != 246) {
            return 0;
        }
        /* Vegeta Blue Evolution (201): block transformation upward */
        if (currentChara == 201) {
            if (targetChara != 201 && targetChara != 184 && targetChara != 183 && targetChara != 63 && targetChara != 181 && targetChara != 60) {
                return 0;
            }
        }
        {
            /* Nothing past Vegeta Blue Evolution (201) in its own cell of the 2.5 grid (that is Ultra Ego). */
            extern int Port_Beta25Tier(int chara, int *family, int *tier);
            int ef = 0, et = -1, tf = 0, tt = -1;
            if (Port_Beta25Tier(201, &ef, &et) && Port_Beta25Tier(targetChara, &tf, &tt) && tf == ef && tt > et) {
                return 0;
            }
        }
        if (targetChara != currentChara && b25_vegeta_ultra_ego(targetChara)) {
            return 0; /* Vegeta (Super) does not reach Ultra Ego by transforming */
        }
        if (((currentChara == 51 || currentChara == 52) && (targetChara == 53 || targetChara == 54)) ||
            ((currentChara == 53 || currentChara == 54) && (targetChara == 51 || targetChara == 52))) {
            return 0; /* Vegito and Gogeta are separate fusions */
        }
        if (Port_Setting("goku_vegeta_form_limits", 0) && costume == 0) {
            if (currentChara == 51 || currentChara == 52 || currentChara == 166 || currentChara == 149) {
                if (targetChara != 51 && targetChara != 52 && targetChara != 166 && targetChara != 149) {
                    return 0; /* Vegetto Color 1 stops at SSJ3 in 2.5 */
                }
            }
            if (currentChara == 53 || currentChara == 110 || currentChara == 59 || currentChara == 58 || currentChara == 249 || currentChara == 172) {
                if (targetChara != 110 && targetChara != 53 && targetChara != 249 && targetChara != 172 && targetChara != 58 && targetChara != 229) {
                    return 0; /* Gogeta Color 1 stops at SSJ3 in 2.5 */
                }
            }
            if (currentChara == 131 || currentChara == 132 || currentChara == 133) {
                int allow_lssj_ext = ((costume >= 3 && (targetChara == 573 || targetChara == 574)) ||
                                      (costume == 4 && targetChara == 575));
                if (targetChara != 131 && targetChara != 132 && targetChara != 133 && !allow_lssj_ext) {
                    return 0; /* Broly stops at LSSJ in 2.5 (except Traje 4 -> LSSJ2/3, Traje 5 -> LSSJ4) */
                }
            }
        }
        if (costume == 2 && (currentChara == 94 || currentChara == 95) && targetChara == 185) {
            return 1; /* Frieza color 3 -> Golden Frieza color 1 (the one exception to keeping the color) */
        }
        if (targetChara >= 0 && targetChara != 255 && !Port_Beta25HasCostume(targetChara, costume)) {
            return 0; /* the form has no variant of this color: no switching to another color */
        }
        /* Frieza rules in Beta 2.5:
           - Black Frieza (239) is never reached from any form of Frieza (91..95) or Golden Frieza (185)
           - Colors 0 and 1 stop at Full Power (95), cannot reach Golden Frieza (185)
           - Color 3 (costume == 2) can reach Golden Frieza (185), but Golden Frieza cannot transform to Black Frieza (239)
        */
        if (targetChara == 239 && ((currentChara >= 91 && currentChara <= 95) || currentChara == 185)) {
            return 0;
        }
        if ((currentChara >= 91 && currentChara <= 95) || currentChara == 185) {
            if ((costume == 0 || costume == 1) && (targetChara == 185 || targetChara == 239)) {
                return 0;
            }
            if (costume == 2 && currentChara == 185 && targetChara == 239) {
                return 0;
            }
        }
        return 1;
    }
    if (currentChara == 93 && (costume == 0 || costume == 4) && targetChara == 94) {
        return 0; /* Freezer Traje 1 y 5 pasan a 4a Forma (596) y 50% (597) en vez de Forma Final (94) */
    }
    if (((currentChara >= 91 && currentChara <= 95) || currentChara == 596 || currentChara == 597) && costume != 0 && targetChara == 95) {
        return 0; /* Freezer (Z): solo Traje 1 puede pasar a 100% de Poder (95) */
    }
    if (((currentChara >= 91 && currentChara <= 95) || currentChara == 596 || currentChara == 597) && costume != 0 && costume != 4 && (targetChara == 596 || targetChara == 597)) {
        return 0; /* 4a Forma (596) y 50% (597) solo en Traje 1 y Traje 5 */
    }
    if ((currentChara >= 105 && currentChara <= 108) && costume == 3 && targetChara == 108) {
        return 0; /* Cell Traje 4: todas sus formas menos Super Perfecto */
    }
    if (!Port_Setting("goku_vegeta_form_limits", 0)) {
        return 1;
    }
    if (targetChara < 0 || targetChara == 255) {
        return 0;
    }
    if (currentChara >= 112 && currentChara <= 117) {
        return 0; /* No Majin Buu transforms (Fat, Evil, Super, both absorptions, Kid). */
    }

    int is_b25 = Port_IsBeta25();
    int g_ssj4 = is_b25 ? -1 : 200;
    int v_ssj3 = is_b25 ? -1 : 237;
    int v_ssj4 = is_b25 ? -1 : 202;
    int gohan_ssj4 = is_b25 ? -1 : 250;
    int broly_ssj3 = is_b25 ? -1 : 248;
    int broly_ssj4 = is_b25 ? -1 : 217;

    int is_goku = (currentChara == 3 || currentChara == 4 || currentChara == 5 || currentChara == 6 || (g_ssj4 > 0 && currentChara == g_ssj4));
    int is_vegeta = (currentChara == 34 || currentChara == 35 || currentChara == 36 || (v_ssj3 > 0 && currentChara == v_ssj3) || (v_ssj4 > 0 && currentChara == v_ssj4));
    int is_gohan = (currentChara == 17 || currentChara == 18 || currentChara == 19 || currentChara == 20 || currentChara == 21);
    int is_vegetto = (currentChara == 51 || currentChara == 52 || currentChara == 166 || currentChara == 149 || currentChara == 59 ||
                      currentChara == 215 || currentChara == 220 || currentChara == 221 || currentChara == 222);
    int is_gogeta = (currentChara == 53 || currentChara == 110 || currentChara == 172 || currentChara == 249 || currentChara == 58 ||
                     currentChara == 224 || currentChara == 225 || currentChara == 226 || currentChara == 229);
    int is_broly_classic = (currentChara == 131 || currentChara == 132 || currentChara == 133);
    int is_broly_ssj3 = (broly_ssj3 > 0 && currentChara == broly_ssj3);
    int is_broly_ssj4 = (broly_ssj4 > 0 && currentChara == broly_ssj4);

    if (is_vegetto) {
        /* Vegetto Color 1 (costume 0): Lista blanca estricta (Base 51, SSJ 52, SSJ2 166, SSJ3 149).
           Cualquier forma superior (SSJ4 59/223/237 o externa) queda 100% bloqueada. */
        if (costume == 0) {
            if (targetChara != 51 && targetChara != 52 && targetChara != 166 && targetChara != 149) {
                return 0;
            }
        }
    }
    else if (is_gogeta) {
        /* Gogeta Color 1 (costume 0): Lista blanca estricta (Base 110, SSJ 53, SSJ2 249, SSJ3 172/58/229).
           Cualquier forma superior (SSJ4 54/230/241 o externa) queda 100% bloqueada. */
        if (costume == 0) {
            if (targetChara != 110 && targetChara != 53 && targetChara != 249 && targetChara != 172 && targetChara != 58 && targetChara != 229) {
                return 0;
            }
        }
    }

    if (is_broly_classic) {
        /* Broly Clásico: Trajes 1..3 solo Base (131), SSJ (132), LSSJ (133).
           Traje 4 (costume 3) desbloquea LSSJ2 (573) y LSSJ3 (574);
           Traje 5 (costume 4) desbloquea además LSSJ4 (575).
           Denegado cualquier salto a SSJ3 (248), SSJ4 (217) u otra forma. */
        int allow_lssj_ext = ((costume >= 3 && (targetChara == 573 || targetChara == 574)) ||
                              (costume == 4 && targetChara == 575));
        if (targetChara != 131 && targetChara != 132 && targetChara != 133 && !allow_lssj_ext) {
            return 0;
        }
    }
    else if (is_broly_ssj3) {
        /* Broly SSJ3 (248): no subir a SSJ4 (217) */
        if (broly_ssj4 > 0 && targetChara == broly_ssj4) {
            return 0;
        }
    }
    else if (is_broly_ssj4) {
        /* Broly SSJ4 (217): no subir de forma */
        if (targetChara != currentChara && targetChara != 133 && targetChara != 132 && targetChara != 131) {
            return 0;
        }
    }

    if (is_gohan) {
        /* Gohan (Adulto): Estado Definitivo (21) es su tope; denegado SSJ4 (250) o cualquier forma superior */
        if (gohan_ssj4 > 0 && targetChara == gohan_ssj4) {
            return 0;
        }
        /* SSJ3 564 (costumes 3/4) and SSJ4 613 (Gohan AF, costume 4) are gated per costume above; the cap is for the stock reel. */
        if (targetChara > 21 && targetChara != 255 && targetChara != 564 && targetChara != 613) {
            return 0;
        }
    }

    if (is_goku) {
        /* Goku (Fin) Color 1 (costume 0) y Color 3 (costume 2): hasta Super Saiyajin 3.
           Denegados SSJ4 (200), SSJ God / Dios (57) y cualquier otra forma superior. */
        if (costume == 0 || costume == 2) {
            if (targetChara != 3 && targetChara != 4 && targetChara != 5 && targetChara != 6) {
                return 0;
            }
        }
    }
    else if (is_vegeta) {
        /* Vegeta (Fin) Color 1 (costume 0): Lista blanca estricta hasta SSJ2 (34, 35, 36).
           Denegados SSJ3 (237), SSJ4 (202) y cualquier otra forma. */
        if (costume == 0) {
            if (targetChara != 34 && targetChara != 35 && targetChara != 36) {
                return 0;
            }
        }
        /* Vegeta (Fin) Color 4 (costume 3): Lista blanca estricta hasta SSJ3 (34, 35, 36, 237).
           Denegado SSJ4 (202) y cualquier otra forma superior. */
        else if (costume == 3) {
            if (targetChara != 34 && targetChara != 35 && targetChara != 36 && targetChara != 237) {
                return 0;
            }
        }
    }

    return 1;
}

static unsigned int sExtendedParamTbl[2048 * 4];
static int port_ref_health_max(int cid) {
    return (cid >= 0 && cid < 2048) ? (int)sExtendedParamTbl[cid * 4 + 0] : 0;
}

/* Round 128: the health a fight will load for this fighter (btl_char_member.c), outside a fight: even auto battles. */
int Port_R128Health(int chara, int costume) {
    extern int Port_BattleScaleHealth(int, int, int);
    extern void Port_InitMemberStats(void **, void *, int);
    static int filled;
    void *t = NULL;
    int hp;
    if (!filled) { filled = 1; if (port_ref_health_max(425) <= 0) Port_InitMemberStats(&t, NULL, 0); } /* the first draw of a session, before any fight filled the table */
    hp = port_ref_health_max(chara);
    if (hp <= 0) hp = 70000; /* an original row, only until the first fight */
    hp = Port_CostumeHealthMax(chara, costume, Port_BattleScaleHealth(chara, costume, hp));
    return hp > 0 ? hp : 60000;
}

static const struct {
    int hp;
    int ki;
    int unk8;
    int blast;
} sBeta25DlcStats[88] = {
    /* CID 165 (file 00024.bin) */ {   80000,  50000, 100000, 4 }, /*   8.0 barras */
    /* CID 166 (file 00050.bin) */ { 1050000, 100000, 100000, 7 }, /* 105.0 barras (Vegetto SSJ2) */
    /* CID 167 (file 00076.bin) */ {  550000, 100000, 100000, 7 }, /*  55.0 barras */
    /* CID 168 (file 00102.bin) */ {   30000,  80000, 100000, 2 }, /*   3.0 barras */
    /* CID 169 (file 00128.bin) */ {  350000,  60000, 100000, 4 }, /*  35.0 barras ([35]) */
    /* CID 170 (file 00154.bin) */ {   30000,  20000, 100000, 2 }, /*   3.0 barras */
    /* CID 171 (file 00180.bin) */ {  150000, 100000, 100000, 6 }, /*  15.0 barras */
    /* CID 172 (file 00206.bin) */ {  150000,  60000, 100000, 6 }, /*  15.0 barras */
    /* CID 173 (file 00232.bin) */ {   40000,  40000, 100000, 4 }, /*   4.0 barras */
    /* CID 174 (file 00258.bin) */ {   50000,  40000, 100000, 4 }, /*   5.0 barras */
    /* CID 175 (file 00284.bin) */ {   60000,  40000, 100000, 4 }, /*   6.0 barras */
    /* CID 176 (file 00310.bin) */ {   60000,  40000, 100000, 4 }, /*   6.0 barras */
    /* CID 177 (file 00336.bin) */ { 1150000, 100000, 100000, 7 }, /* 115.0 barras (Vegetto Dios) */
    /* CID 178 (file 00362.bin) */ { 1000000, 100000, 100000, 7 }, /* 100.0 barras */
    /* CID 179 (file 00388.bin) */ {  600000, 100000, 100000, 7 }, /*  60.0 barras */
    /* CID 180 (file 00414.bin) */ {   40000,  40000, 100000, 3 }, /*   4.0 barras */
    /* CID 181 (file 00440.bin) */ {  200000,  80000, 100000, 6 }, /*  20.0 barras */
    /* CID 182 (file 00466.bin) */ {  250000,  90000, 100000, 7 }, /*  25.0 barras */
    /* CID 183 (file 00492.bin) */ {  550000, 100000, 100000, 7 }, /*  55.0 barras */
    /* CID 184 (file 00518.bin) */ {  600000, 100000, 100000, 7 }, /*  60.0 barras */
    /* CID 185 (file 00544.bin) */ {  550000, 100000, 100000, 7 }, /*  55.0 barras */
    /* CID 186 (file 00570.bin) */ {  140000,  80000, 100000, 6 }, /*  14.0 barras */
    /* CID 187 (file 00596.bin) */ {  150000,  80000, 100000, 5 }, /*  15.0 barras */
    /* CID 188 (file 00622.bin) */ {   40000,  40000, 100000, 3 }, /*   4.0 barras */
    /* CID 189 (file 00648.bin) */ {  250000, 100000, 100000, 6 }, /*  25.0 barras */
    /* CID 190 (file 00674.bin) */ {  250000,  90000, 100000, 7 }, /*  25.0 barras */
    /* CID 191 (file 00700.bin) */ {   30000,      0, 100000, 2 }, /*   3.0 barras */
    /* CID 192 (file 00726.bin) */ {  550000, 100000, 100000, 7 }, /*  55.0 barras */
    /* CID 193 (file 00752.bin) */ {  550000, 100000, 100000, 7 }, /*  55.0 barras */
    /* CID 194 (file 00778.bin) */ {  550000, 100000, 100000, 7 }, /*  55.0 barras (Zamas Inmortal Traje 1) */
    /* CID 195 (file 00804.bin) */ { 1200000, 100000, 100000, 7 }, /* 120.0 barras (Zamas Fusion) */
    /* CID 196 (file 00830.bin) */ {   80000,  40000, 100000, 4 }, /*   8.0 barras */
    /* CID 197 (file 00856.bin) */ { 1600000, 100000, 100000, 7 }, /* 160.0 barras */
    /* CID 198 (file 00882.bin) */ {  800000, 100000, 100000, 7 }, /*  80.0 barras */
    /* CID 199 (file 00908.bin) */ {  550000, 100000, 100000, 7 }, /*  55.0 barras */
    /* CID 200 (file 00934.bin) */ {  550000, 100000, 100000, 7 }, /*  55.0 barras */
    /* CID 201 (file 00960.bin) */ {  800000, 100000, 100000, 7 }, /*  80.0 barras */
    /* CID 202 (file 00986.bin) */ {  140000,  80000, 100000, 6 }, /*  14.0 barras */
    /* CID 203 (file 01012.bin) */ {  150000,  80000, 100000, 6 }, /*  15.0 barras */
    /* CID 204 (file 01038.bin) */ {  150000, 100000, 100000, 7 }, /*  15.0 barras */
    /* CID 205 (file 01064.bin) */ {  550000, 100000, 100000, 7 }, /*  55.0 barras */
    /* CID 206 (file 01090.bin) */ {  550000, 100000, 100000, 7 }, /*  55.0 barras */
    /* CID 207 (file 01116.bin) */ {  650000, 100000, 100000, 7 }, /*  65.0 barras */
    /* CID 208 (file 01142.bin) */ {  600000, 100000, 100000, 6 }, /*  60.0 barras */
    /* CID 209 (file 01168.bin) */ {  800000, 100000, 100000, 7 }, /*  80.0 barras */
    /* CID 210 (file 01194.bin) */ {   30000,  20000, 100000, 2 }, /*   3.0 barras */
    /* CID 211 (file 01220.bin) */ {   50000,  40000, 100000, 4 }, /*   5.0 barras */
    /* CID 212 (file 01246.bin) */ { 1400000, 100000, 100000, 7 }, /* 140.0 barras */
    /* CID 213 (file 01272.bin) */ { 1000000, 100000, 100000, 7 }, /* 100.0 barras */
    /* CID 214 (file 01298.bin) */ {  300000, 100000, 100000, 6 }, /*  30.0 barras */
    /* CID 215 (file 01324.bin) */ {  600000, 100000, 100000, 6 }, /*  60.0 barras */
    /* CID 216 (file 01350.bin) */ { 1000000, 100000, 100000, 6 }, /* 100.0 barras */
    /* CID 217 (file 01376.bin) */ { 1400000, 100000, 100000, 7 }, /* 140.0 barras */
    /* CID 218 (file 01402.bin) */ {  100000,  40000, 100000, 5 }, /*  10.0 barras */
    /* CID 219 (file 01428.bin) */ { 1600000, 100000, 100000, 7 }, /* 160.0 barras */
    /* CID 220 (file 01454.bin) */ {  600000, 100000, 100000, 7 }, /*  60.0 barras */
    /* CID 221 (file 01480.bin) */ {  800000, 100000, 100000, 7 }, /*  80.0 barras */
    /* CID 222 (file 01506.bin) */ { 1400000, 100000, 100000, 7 }, /* 140.0 barras */
    /* CID 223 (file 01532.bin) */ { 1400000, 100000, 100000, 7 }, /* 140.0 barras */
    /* CID 224 (file 01558.bin) */ {  800000, 100000, 100000, 7 }, /*  80.0 barras */
    /* CID 225 (file 01584.bin) */ { 1000000, 100000, 100000, 7 }, /* 100.0 barras */
    /* CID 226 (file 01610.bin) */ { 1600000, 100000, 100000, 7 }, /* 160.0 barras */
    /* CID 227 (file 01636.bin) */ {   20000,      0, 100000, 2 }, /*   2.0 barras */
    /* CID 228 (file 01662.bin) */ {   60000,  40000, 100000, 4 }, /*   6.0 barras */
    /* CID 229 (file 01688.bin) */ { 1400000, 100000, 100000, 7 }, /* 140.0 barras */
    /* CID 230 (file 01714.bin) */ { 1400000, 100000, 100000, 7 }, /* 140.0 barras */
    /* CID 231 (file 01740.bin) */ {   50000,  40000, 100000, 4 }, /*   5.0 barras */
    /* CID 232 (file 01766.bin) */ {   80000,  60000, 100000, 5 }, /*   8.0 barras */
    /* CID 233 (file 01792.bin) */ { 1000000, 100000, 100000, 7 }, /* 100.0 barras */
    /* CID 234 (file 01818.bin) */ { 1600000, 100000, 100000, 7 }, /* 160.0 barras */
    /* CID 235 (file 01844.bin) */ {  350000, 100000, 100000, 7 }, /*  35.0 barras */
    /* CID 236 (file 01870.bin) */ { 1400000, 100000, 100000, 7 }, /* 140.0 barras */
    /* CID 237 (file 01896.bin) */ {  800000, 100000, 100000, 7 }, /*  80.0 barras */
    /* CID 238 (file 01922.bin) */ { 1600000, 100000, 100000, 7 }, /* 160.0 barras */
    /* CID 239 (file 01948.bin) */ { 1400000, 100000, 100000, 7 }, /* 140.0 barras */
    /* CID 240 (file 01974.bin) */ { 1600000, 100000, 100000, 7 }, /* 160.0 barras */
    /* CID 241 (file 02000.bin) */ {  600000, 100000, 100000, 6 }, /*  60.0 barras */
    /* CID 242 (file 02026.bin) */ {  800000, 100000, 100000, 7 }, /*  80.0 barras */
    /* CID 243 (file 02052.bin) */ {   60000,  60000, 100000, 4 }, /*   6.0 barras */
    /* CID 244 (file 02078.bin) */ {   80000,  60000, 100000, 5 }, /*   8.0 barras */
    /* CID 245 (file 02104.bin) */ {  800000, 100000, 100000, 7 }, /*  80.0 barras */
    /* CID 246 (file 02130.bin) */ {  800000, 100000, 100000, 7 }, /*  80.0 barras */
    /* CID 247 (file 02156.bin) */ {   80000,  60000, 100000, 5 }, /*   8.0 barras */
    /* CID 248 (file 02182.bin) */ {  800000, 100000, 100000, 7 }, /*  80.0 barras */
    /* CID 249 (file 02208.bin) */ { 1000000, 100000, 100000, 7 }, /* 100.0 barras */
    /* CID 250 (file 02234.bin) */ {  800000, 100000, 100000, 7 }, /*  80.0 barras */
    /* CID 251 (file 02260.bin) */ { 1400000, 100000, 100000, 7 }, /* 140.0 barras ([160] 2.5T) */
    /* CID 252 (file 02286.bin) */ { 1300000, 100000, 100000, 8 }  /* 130.0 barras (Zamas Fusion Corrupto) */
};

static int sBeta25StatsLoaded = 0;
static struct {
    int hp;
    int ki;
    int unk8;
    int blast;
} sBeta25DlcRuntimeStats[88];

static void b25_load_dlc_stats(void) {
    if (sBeta25StatsLoaded) return;
    extern const char *Port_FileRoot(void);
    int c;
    for (c = 0; c < 88; c++) {
        sBeta25DlcRuntimeStats[c].hp = sBeta25DlcStats[c].hp;
        sBeta25DlcRuntimeStats[c].ki = sBeta25DlcStats[c].ki;
        sBeta25DlcRuntimeStats[c].unk8 = sBeta25DlcStats[c].unk8;
        sBeta25DlcRuntimeStats[c].blast = sBeta25DlcStats[c].blast;
        char path[512];
        snprintf(path, sizeof(path), "%s/dlc/%05d.bin", Port_FileRoot(), c * 26 + 24);
        FILE *fp = fopen(path, "rb");
        if (fp != NULL) {
            int buf[4];
            if (fread(buf, 4, 4, fp) == 4 && buf[0] > 0) {
                sBeta25DlcRuntimeStats[c].hp = buf[0];
                sBeta25DlcRuntimeStats[c].ki = buf[1];
                sBeta25DlcRuntimeStats[c].unk8 = buf[2];
                sBeta25DlcRuntimeStats[c].blast = buf[3];
            }
            fclose(fp);
        }
    }
    /* Asegurar overrides corregidos incluso si existe dlc/*.bin en disco */
    {
        static const int kFixedCids[] = { 167, 169, 179, 181, 182, 184, 185, 186, 190, 195, 199, 202, 204, 205, 206, 207, 214, 235, 237, 242 }; /* 169: Gran Mono Ozaru Dorado (334), dlc/00128.bin kept 80000 */
        int k;
        for (k = 0; k < (int)(sizeof(kFixedCids) / sizeof(kFixedCids[0])); k++) {
            int idx = kFixedCids[k] - 165;
            sBeta25DlcRuntimeStats[idx].hp = sBeta25DlcStats[idx].hp;
            sBeta25DlcRuntimeStats[idx].ki = sBeta25DlcStats[idx].ki;
            sBeta25DlcRuntimeStats[idx].unk8 = sBeta25DlcStats[idx].unk8;
            sBeta25DlcRuntimeStats[idx].blast = sBeta25DlcStats[idx].blast;
        }
    }
    sBeta25StatsLoaded = 1;
}

void Port_InitMemberStats(void **tbl4_out, void *origTbl4, int origCount) {
    extern int Port_IsBeta25(void);
    extern void Port_Beta8ApplyMemberStats(void *rows, int count);
    int count = (origCount > 0 && origCount <= 320) ? origCount : 164;

    if (origTbl4 != NULL) {
        memcpy(sExtendedParamTbl, origTbl4, (size_t)count * 16);
    }
    /* Alinear estados base, sin transformacion y formas vanilla (0..160) con la escala de Multiverse y Super */
    if (!Port_IsBeta25()) {
        static const struct { int cid, hp, ki, blast; } kVanillaBarUpgrades[] = {
            {   0,  60000,  40000, 4 }, /* Goku (Early) */
            {   1, 100000,  70000, 5 }, /* Goku (Med) */
            {   2, 120000,  80000, 5 }, /* Goku (Med) SSJ */
            {   3, 120000,  80000, 6 }, /* Goku (End) */
            {   4, 180000,  80000, 6 }, /* Goku (End) SSJ */
            {   5, 220000,  90000, 6 }, /* Goku (End) SSJ2 */
            {   6, 300000, 100000, 7 }, /* Goku (End) SSJ3 */
            {   7, 120000,  80000, 6 }, /* Goku (GT) */
            {   8, 180000,  80000, 6 }, /* Goku (GT) SSJ */
            {   9, 300000, 100000, 7 }, /* Goku (GT) SSJ3 */
            {  10, 450000, 100000, 7 }, /* Goku (GT) SSJ4 */
            {  12, 100000,  70000, 5 }, /* Vegeta (Inicio) */
            {  13,  60000,  40000, 4 }, /* Kid Gohan */
            {  14, 100000,  70000, 5 }, /* Teen Gohan */
            {  15, 140000,  80000, 6 }, /* Teen Gohan SSJ */
            {  16, 200000,  90000, 6 }, /* Teen Gohan SSJ2 */
            {  17, 100000,  80000, 6 }, /* Gohan Adult */
            {  18, 160000,  80000, 6 }, /* Gohan Adult SSJ */
            {  19, 200000,  90000, 6 }, /* Gohan Adult SSJ2 */
            {  20, 120000,  80000, 5 }, /* Great Saiyaman */
            {  21, 350000, 100000, 7 }, /* Ultimate Gohan */
            {  22,  70000,  50000, 5 }, /* Piccolo (Early) */
            {  23, 180000,  80000, 6 }, /* Piccolo (End) */
            {  24,  80000,  60000, 5 }, /* Nail */
            {  25,  80000,  60000, 5 }, /* Krillin */
            {  26,  80000,  60000, 5 }, /* Yamcha */
            {  27,  90000,  60000, 5 }, /* Tien */
            {  28,  50000,  40000, 4 }, /* Chiaotzu */
            {  29,  70000,  50000, 4 }, /* Vegeta (Scouter) */
            {  30, 100000,  60000, 5 }, /* Vegeta (Scouter) Great Ape */
            {  31, 100000,  70000, 5 }, /* Vegeta */
            {  32, 140000,  80000, 6 }, /* Vegeta SSJ */
            {  33, 180000,  90000, 6 }, /* Super Vegeta */
            {  34, 120000,  80000, 6 }, /* Vegeta (End) */
            {  35, 180000,  80000, 6 }, /* Vegeta (End) SSJ */
            {  36, 220000,  90000, 6 }, /* Vegeta (End) SSJ2 */
            {  37, 220000, 100000, 6 }, /* Majin Vegeta */
            {  38, 450000, 100000, 7 }, /* Vegeta (GT) SSJ4 */
            {  39, 100000,  80000, 5 }, /* Trunks (Sword) */
            {  40, 140000,  80000, 6 }, /* Trunks (Sword) SSJ */
            {  41, 100000,  80000, 5 }, /* Trunks */
            {  42, 160000,  80000, 6 }, /* Trunks Dai Ni Dankai */
            {  43, 180000, 100000, 6 }, /* Super Trunks */
            {  44, 100000,  80000, 5 }, /* Kid Trunks */
            {  45, 140000,  80000, 6 }, /* Kid Trunks SSJ */
            {  46, 100000,  80000, 5 }, /* Goten */
            {  47, 140000,  80000, 6 }, /* Goten SSJ */
            {  48, 220000,  90000, 6 }, /* Gotenks */
            {  49, 280000, 100000, 6 }, /* Gotenks SSJ */
            {  50, 360000, 100000, 7 }, /* Gotenks SSJ3 */
            {  51, 350000, 100000, 7 }, /* Vegetto */
            {  52, 450000, 100000, 7 }, /* Super Vegetto */
            {  53, 320000, 100000, 7 }, /* Super Gogeta */
            {  54, 550000, 100000, 7 }, /* Gogeta SSJ4 */
            {  56,  40000,  40000, 3 }, /* Videl */
            {  57, 650000, 100000, 7 }, /* Goku SSJ Dios */
            {  58, 200000,  90000, 6 }, /* Supremo Kaiosama */
            {  59, 650000, 100000, 7 }, /* Vegetto SSJ4 */
            {  60,1000000, 100000, 7 }, /* Beerus */
            {  61, 220000,  90000, 6 }, /* Paikuhan */
            {  62, 140000,  60000, 5 }, /* Tapion */
            {  63, 100000,  60000, 5 }, /* Pan */
            {  64, 240000,  90000, 6 }, /* Uub */
            {  66,  50000,  40000, 4 }, /* Maestro Roshi */
            {  68,  50000,  40000, 4 }, /* Abuelo Gohan */
            {  71,  70000,  50000, 4 }, /* King Vegeta */
            {  72, 120000,  80000, 5 }, /* Gohan (GT) / King Vegeta GA */
            {  73,  80000,  60000, 5 }, /* Bardock */
            {  74, 120000,  80000, 5 }, /* Trunks (GT) / Bardock GA */
            {  75,  70000,  50000, 4 }, /* Celipa */
            {  76, 420000, 100000, 7 }, /* Eis Shenron */
            {  77,  70000,  50000, 4 }, /* Raditz */
            {  79,  50000,  40000, 3 }, /* Saibamen */
            {  80,  80000,  60000, 4 }, /* Nappa */
            {  81, 110000,  70000, 5 }, /* Goten (GT) */
            {  82,  80000,  60000, 5 }, /* Zarbon */
            {  84,  80000,  60000, 4 }, /* Dodoria */
            {  85,  80000,  60000, 4 }, /* Cui */
            {  86,  90000,  60000, 5 }, /* Ginyu */
            {  87,  80000,  60000, 5 }, /* Recoome */
            {  88,  80000,  60000, 5 }, /* Burter */
            {  89,  80000,  60000, 5 }, /* Jeice */
            {  90,  60000,  40000, 4 }, /* Guldo */
            {  91, 120000,  80000, 5 }, /* Frieza 1st */
            {  92, 140000,  80000, 5 }, /* Frieza 2nd */
            {  93, 160000,  80000, 5 }, /* Frieza 3rd */
            {  94, 200000,  90000, 6 }, /* Frieza Final */
            {  95, 240000, 100000, 6 }, /* Frieza 100% */
            {  96, 200000,  90000, 6 }, /* Mecha Frieza */
            {  97, 180000,  80000, 6 }, /* King Cold */
            { 100, 160000,  80000, 6 }, /* Android 16 */
            { 101, 150000,  80000, 6 }, /* Android 17 */
            { 102, 150000,  80000, 6 }, /* Android 18 */
            { 103, 100000, 100000, 5 }, /* Android 19 */
            { 104, 100000, 100000, 5 }, /* Android 20 */
            { 105, 140000,  80000, 5 }, /* Cell 1st */
            { 106, 180000,  80000, 6 }, /* Cell 2nd */
            { 107, 240000,  90000, 6 }, /* Perfect Cell */
            { 108, 320000, 100000, 7 }, /* Super Perfect Cell */
            { 109, 160000,  80000, 6 }, /* Cell Jr. */
            { 110, 280000, 100000, 6 }, /* Gogeta */
            { 111, 220000,  90000, 6 }, /* Dabura */
            { 112, 260000,  90000, 6 }, /* Majin Buu */
            { 113, 240000,  90000, 6 }, /* Majin Buu (Evil) */
            { 114, 280000, 100000, 7 }, /* Super Buu */
            { 115, 340000, 100000, 7 }, /* Buu Gotenks */
            { 116, 380000, 100000, 7 }, /* Buu Gohan */
            { 117, 320000, 100000, 7 }, /* Kid Buu */
            { 118,  80000,  60000, 5 }, /* Garlic Jr */
            { 119, 120000,  80000, 7 }, /* Super Garlic Jr */
            { 120, 100000,  60000, 5 }, /* Wheelo */
            { 121,  80000,  60000, 5 }, /* Turles */
            { 122, 120000,  80000, 6 }, /* Vegeta GT Base */
            { 123, 120000,  80000, 5 }, /* Slug */
            { 124, 160000,  80000, 6 }, /* Slug Giant */
            { 125,  90000,  60000, 5 }, /* Sauza */
            { 126, 120000,  80000, 5 }, /* Cooler */
            { 127, 180000,  80000, 6 }, /* Cooler Final */
            { 128, 200000,  90000, 6 }, /* Metal Cooler */
            { 129, 140000,  80000, 6 }, /* Android 13 */
            { 130, 200000,  90000, 6 }, /* Android 13 Fusion */
            { 131, 120000,  80000, 5 }, /* Broly */
            { 132, 180000,  80000, 6 }, /* Broly SSJ */
            { 133, 280000, 100000, 7 }, /* Broly LSSJ */
            { 134, 100000,  60000, 5 }, /* Zangya */
            { 135, 160000,  80000, 6 }, /* Bojack */
            { 136, 200000,  90000, 6 }, /* Bojack 100% */
            { 137, 260000,  90000, 6 }, /* Janemba */
            { 138, 340000, 100000, 7 }, /* Super Janemba */
            { 139, 380000, 100000, 7 }, /* Hildegarn */
            { 140, 260000,  90000, 6 }, /* Baby Vegeta */
            { 141, 300000, 100000, 6 }, /* Super Baby 1 */
            { 142, 350000, 100000, 7 }, /* Super Baby 2 */
            { 143, 420000, 100000, 7 }, /* Gran Mono Baby */
            { 144, 450000, 100000, 7 }, /* Super 17 */
            { 145, 450000, 100000, 7 }, /* Neo Shenron */
            { 146, 450000, 100000, 7 }, /* Syn Shenron */
            { 147, 550000, 100000, 7 }, /* Omega Shenron */
            { 149, 550000, 100000, 7 }, /* Vegetto SSJ3 */
            { 153, 300000, 100000, 7 }, /* Hatchiyack */
            { 155,  80000,  50000, 5 }, /* Demon King Piccolo (costume HP: c0 rejuvenated 80000, c1 old 70000 in mod_costume_variants.h) */
            { 159, 120000,  80000, 5 }, /* Future Gohan */
            { 160, 160000,  80000, 6 }, /* Future Gohan SSJ */
        };
        int v;
        for (v = 0; v < (int)(sizeof(kVanillaBarUpgrades) / sizeof(kVanillaBarUpgrades[0])); v++) {
            int cid = kVanillaBarUpgrades[v].cid;
            if ((int)sExtendedParamTbl[cid * 4 + 0] < kVanillaBarUpgrades[v].hp) {
                sExtendedParamTbl[cid * 4 + 0] = (unsigned int)kVanillaBarUpgrades[v].hp;
                sExtendedParamTbl[cid * 4 + 1] = (unsigned int)kVanillaBarUpgrades[v].ki;
                if ((int)sExtendedParamTbl[cid * 4 + 3] < kVanillaBarUpgrades[v].blast) {
                    sExtendedParamTbl[cid * 4 + 3] = (unsigned int)kVanillaBarUpgrades[v].blast;
                }
            }
        }
    }

    if (Port_IsBeta25()) {
        b25_load_dlc_stats();
        if (sExtendedParamTbl[164 * 4 + 0] == 0) {
            sExtendedParamTbl[164 * 4 + 0] = 30000;
            sExtendedParamTbl[164 * 4 + 1] = 100000;
            sExtendedParamTbl[164 * 4 + 2] = 100000;
            sExtendedParamTbl[164 * 4 + 3] = 2;
        }
        int c;
        for (c = 0; c < 88; c++) {
            int cid = 165 + c;
            sExtendedParamTbl[cid * 4 + 0] = (unsigned int)sBeta25DlcRuntimeStats[c].hp;
            sExtendedParamTbl[cid * 4 + 1] = (unsigned int)sBeta25DlcRuntimeStats[c].ki;
            sExtendedParamTbl[cid * 4 + 2] = (unsigned int)sBeta25DlcRuntimeStats[c].unk8;
            sExtendedParamTbl[cid * 4 + 3] = (unsigned int)sBeta25DlcRuntimeStats[c].blast;
        }
    } else {
        Port_Beta8ApplyMemberStats(sExtendedParamTbl, 2048); /* also alias rows above 619 (Vegeta Majin 620..623) */
        if (Port_HasBeta25DLC()) {
            int c;
            b25_load_dlc_stats();
            for (c = 0; c < 88; c++) {
                int cid = 330 + c;
                sExtendedParamTbl[cid * 4 + 0] = (unsigned int)sBeta25DlcRuntimeStats[c].hp;
                sExtendedParamTbl[cid * 4 + 1] = (unsigned int)sBeta25DlcRuntimeStats[c].ki;
                sExtendedParamTbl[cid * 4 + 2] = (unsigned int)sBeta25DlcRuntimeStats[c].unk8;
                sExtendedParamTbl[cid * 4 + 3] = (unsigned int)sBeta25DlcRuntimeStats[c].blast;
            }
            {
                static const int kB25StockStats[33][4] = {
                    {  150000,  80000, 100000, 6 }, {  200000,  80000, 100000, 6 }, {  250000,  90000, 100000, 7 }, {  300000, 100000, 100000, 7 },
                    {  900000, 100000, 100000, 7 }, {  150000,  80000, 100000, 6 }, {  250000,  90000, 100000, 7 }, { 1400000, 100000, 100000, 7 },
                    {  150000,  80000, 100000, 6 }, {  800000, 100000, 100000, 7 }, {  550000, 100000, 100000, 7 }, { 1000000, 100000, 100000, 7 },
                    { 1200000, 100000, 100000, 7 }, { 1050000, 100000, 100000, 7 }, { 1150000, 100000, 100000, 7 },
                    { 1300000, 100000, 100000, 7 }, {  250000, 100000, 100000, 6 },
                    {  240000,  90000, 100000, 6 }, {  280000, 100000, 100000, 6 }, {  320000, 100000, 100000, 6 },
                    {  380000, 100000, 100000, 7 }, {  430000, 100000, 100000, 7 },
                    {  140000,  80000, 100000, 5 }, {  160000,  80000, 100000, 6 }, {  200000,  90000, 100000, 6 }, {  350000, 100000, 100000, 6 },
                    {  180000,  80000, 100000, 6 }, {  180000,  80000, 100000, 5 }, {  220000,  90000, 100000, 6 },
                    {  750000, 100000, 100000, 7 }, {  950000, 100000, 100000, 7 }, {  700000, 100000, 100000, 7 }, {  950000, 100000, 100000, 7 }
                };
                for (c = 0; c < 33; c++) {
                    int cid = 418 + c;
                    sExtendedParamTbl[cid * 4 + 0] = (unsigned int)kB25StockStats[c][0];
                    sExtendedParamTbl[cid * 4 + 1] = (unsigned int)kB25StockStats[c][1];
                    sExtendedParamTbl[cid * 4 + 2] = (unsigned int)kB25StockStats[c][2];
                    sExtendedParamTbl[cid * 4 + 3] = (unsigned int)kB25StockStats[c][3];
                }
            }
            /* Beta 8 reviewed rows for Beta 2.5 copies (330/331/352/356/361/408) win over dlc/*.bin; ids < 330 are unchanged. */
            Port_Beta8ApplyMemberStats(sExtendedParamTbl, 2048);
        }
        {
            int m;
            for (m = 0; m < MT_COUNT; m++) {
                int cid = MT_FIRST_ID + m;
                sExtendedParamTbl[cid * 4 + 0] = (unsigned int)kMultiverseChars[m].hp;
                sExtendedParamTbl[cid * 4 + 1] = (unsigned int)kMultiverseChars[m].ki;
                sExtendedParamTbl[cid * 4 + 2] = (unsigned int)kMultiverseChars[m].unk8;
                sExtendedParamTbl[cid * 4 + 3] = (unsigned int)kMultiverseChars[m].blast;
            }
            for (m = 0; m < SX_COUNT; m++) {
                int cid = SX_FIRST_ID + m;
                sExtendedParamTbl[cid * 4 + 0] = (unsigned int)kSuperExpChars[m].hp;
                sExtendedParamTbl[cid * 4 + 1] = (unsigned int)kSuperExpChars[m].ki;
                sExtendedParamTbl[cid * 4 + 2] = (unsigned int)kSuperExpChars[m].unk8;
                sExtendedParamTbl[cid * 4 + 3] = (unsigned int)kSuperExpChars[m].blast;
            }
            /* Round 27: the round 26 roster (624..808) kept the health of the model it borrows (XXI fought with 120000
               of his 550000): its own rows, as Multiverse and Super above. */
            for (m = 0; m <= R135_LAST_ID - R135_FIRST_ID; m++) { /* Round 135 */
                int cid = R135_FIRST_ID + m;
                sExtendedParamTbl[cid * 4 + 0] = (unsigned int)kR135Chars[m].hp;
                sExtendedParamTbl[cid * 4 + 1] = (unsigned int)kR135Chars[m].ki;
                sExtendedParamTbl[cid * 4 + 2] = (unsigned int)kR135Chars[m].unk8;
                sExtendedParamTbl[cid * 4 + 3] = (unsigned int)kR135Chars[m].blast;
            }
            for (m = 0; m <= R26_LAST_ID - R26_FIRST_ID; m++) {
                int cid = R26_FIRST_ID + m;
                if (kR26Chars[m].id != cid || kR26Chars[m].hp <= 0) continue;
                sExtendedParamTbl[cid * 4 + 0] = (unsigned int)kR26Chars[m].hp;
                sExtendedParamTbl[cid * 4 + 1] = (unsigned int)kR26Chars[m].ki;
                sExtendedParamTbl[cid * 4 + 2] = (unsigned int)kR26Chars[m].unk8;
                sExtendedParamTbl[cid * 4 + 3] = (unsigned int)kR26Chars[m].blast;
            }
        }
    }

    if (tbl4_out != NULL) {
        *tbl4_out = sExtendedParamTbl;
    }
}

/* Explicit permission for every real local team, independent of CPU tactics. */
int Port_MatchTransformsAllowed(int actor){
 extern int Port_Team(int),Port_StoryActive(void),Port_ScenarioActive(void);char key[64];int team;
 if(Port_NetActive()||BattleReplay_IsActive()||Port_StoryActive()||Port_ScenarioActive())return 1;
 team=Port_Team(actor);if(team<0||team>=16)return 1;
 snprintf(key,sizeof(key),"match_team_%d_transformations",team);return Port_Setting(key,1)!=0;
}

/* ---- Round 64: refused models, aura flames and the load log ---- */
#include "ai_pure_r64.h"
static unsigned char sModelBroken[2048]; /* bit k: costume k of that character had its model refused */
static int sModelBrokenLoaded;
static void model_broken_load(void) {
    FILE *f; int ch, co;
    if (sModelBrokenLoaded) return;
    sModelBrokenLoaded = 1;
    f = fopen("bt3_model_broken.txt", "r");
    if (!f) return;
    while (fscanf(f, "%d %d", &ch, &co) == 2) if (ch >= 0 && ch < 2048 && co >= 0 && co < 8) sModelBroken[ch] |= (unsigned char)(1u << co);
    fclose(f);
}
int Port_ModelBroken(int chara, int costume) {
    if (chara < 0 || chara >= 2048 || costume < 0 || costume >= 8 || !Port_Setting("model_broken_memory", 1)) return 0;
    model_broken_load();
    return (sModelBroken[chara] >> costume) & 1;
}
void Port_ModelBrokenNote(int chara, int costume, const char *when) {
    FILE *f;
    fprintf(stderr, "bt3: MODEL-FALLBACK chara %d costume %d (%s): its model was refused; the fighter is kept without drawing it and is not drawn or taken as a form again\n", chara, costume, when ? when : "?");
    if (chara < 0 || chara >= 2048 || costume < 0 || costume >= 8) return;
    model_broken_load();
    if ((sModelBroken[chara] >> costume) & 1) return;
    sModelBroken[chara] |= (unsigned char)(1u << costume);
    f = fopen("bt3_model_broken.txt", "a");
    if (f) { fprintf(f, "%d %d\n", chara, costume); fclose(f); }
}
int Port_FlameCount(float len, float step) {
    static int said;
    int n = ai_flame_count(len, step);
    if ((!(len == len) || len > 4096.0f) && said < 5) { said++; fprintf(stderr, "bt3: aura flames: a bone %g away ignored (a model being swapped)\n", (double)len); }
    return n;
}
void Port_LoadStepLog(int side, int chara, int costume, int file) {
    fprintf(stderr, "bt3: load step: side %d chara %d costume %d file %d\n", side, chara, costume, file);
}

/* Round 196: the name of the ultimate (the fifth entry of the first page, "!F*1..name") in a fighter's list of techniques. */
void Port_RenameUltimate(void *textSlot, const char *es, const char *en) {
    extern unsigned Port_BattleTextAlloc(int size);
    unsigned *slot = (unsigned *)textSlot;
    const uint16_t *src = (const uint16_t *)(uintptr_t)*slot;
    const char *name = Port_Setting("mod_language", 1) == 1 ? es : en;
    uint16_t *out;
    int len = 0, i, k, at = -1, end, n = (int)strlen(name);

    if (src == NULL) return;
    while (len < 32768 && src[len] != 0) len++;
    for (i = k = 0; i + 6 < len && at < 0; i++) {
        if ((i == 0 || src[i - 1] == '\n') && src[i] == '!' && src[i + 1] == 'F' && src[i + 2] == '*' && ++k == 5) at = i + 6;
    }
    if (at < 0) return;
    for (end = at; end < len && src[end] != '\n'; end++) {}
    out = (uint16_t *)(uintptr_t)Port_BattleTextAlloc((len + n + 8) * 2);
    if (out == NULL) return;
    memcpy(out, src, (size_t)at * 2);
    for (i = 0; i < n; i++) out[at + i] = (unsigned char)name[i];
    memcpy(out + at + n, src + end, (size_t)(len - end) * 2);
    out[len - (end - at) + n] = 0;
    *slot = (unsigned)(uintptr_t)out;
}
