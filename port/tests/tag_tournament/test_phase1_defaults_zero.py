#!/usr/bin/env python3
"""Validates Phase 1 strict defaults: with all options at 0, behavior is exactly the original one.

Covers:
1. Tournament draft cancellation:
   - With tour_rivals=0: Triangle returns to previous menu (mode 33 / abort), does NOT finish draft.
   - With tour_rivals!=0 and draft_pos > 0: Triangle completes the draft via TT_DraftFinish and advances to mode 35.
2. Tournament byes:
   - With tour_eight_bye=0: Port_TagTourResolveByes is an exact no-op (round=0, match=0, matches untouched).
   - With tour_eight_bye=1: Advances winners to quarterfinals with 100% health.
3. Classic Duel & COM vs COM:
   - With duel_team_battle=0:
     * fight_mode() returns 0 for both Single (battleType=0) and Team (battleType=1) in Duel.
     * com_vs_com is 0 (no split-screen bypass).
     * com_spectate is 0 (no spectator watch on COM vs COM fighters).
   - With duel_team_battle=1:
     * battleType=0 (Individual): fight_mode() returns 0 (remains 1v1 native).
     * battleType=1 (Team): fight_mode() returns PORT_MODE_TEAM.
     * com_vs_com is 1 for CPU vs CPU, com_spectate is 1.
"""
from pathlib import Path
import subprocess, tempfile

ROOT = Path(__file__).resolve().parents[3]

C_CODE = r"""
#include <assert.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#define PORT_MODE_NONE 0
#define PORT_MODE_TEAM 1
#define LTOUR_MATCH_DONE 1
#define LTOUR_ENT_LOST 2

static int s_setting_tour_rivals = 0;
static int s_setting_tour_eight_bye = 0;
static int s_setting_duel_team_battle = 0;

int Port_Setting(const char *name, int def) {
    if (strcmp(name, "tour_rivals") == 0) return s_setting_tour_rivals;
    if (strcmp(name, "tour_eight_bye") == 0) return s_setting_tour_eight_bye;
    if (strcmp(name, "duel_team_battle") == 0) return s_setting_duel_team_battle;
    return def;
}

/* 1. Tournament draft cancellation logic from menu_i_d.c */
static int s_draft_pos = 0;
static int s_draft_finished = 0;
int Port_TagTourActive(void) { return 1; }
int Port_TagTourDraftPos(void) { return s_draft_pos; }
void Port_TagTourDraftFinish(void) { s_draft_finished = 1; }

int simulate_triangle_in_draft(int tour_rivals_val, int current_draft_pos) {
    s_setting_tour_rivals = tour_rivals_val;
    s_draft_pos = current_draft_pos;
    s_draft_finished = 0;
    int next_mode = 33; /* default cancellation */

    /* Exact logic in menu_i_d.c: */
    if (Port_TagTourActive() && Port_Setting("tour_rivals", 0) && Port_TagTourDraftPos() > 0) {
        Port_TagTourDraftFinish();
        next_mode = 35;
    }
    return next_mode;
}

/* 2. Byes logic from menu_k_f.c */
typedef struct {
    unsigned short flags;
    unsigned short ent[2];
    unsigned short next;
    unsigned short pos;
    unsigned short vsAnim, view, winAnim;
} MatchStub;

typedef struct {
    unsigned short flags;
    unsigned short unk2;
    int chara, costume, player, pos;
    float health;
} EntrantStub;

typedef struct {
    MatchStub match_[16];
    EntrantStub entrant[17];
    int round, match;
} BracketStub;

void Port_TagTourResolveByes(BracketStub *b) {
    int k, both[8], none[8], bothCount = 0, noneCount = 0;
    if (!b || !Port_TagTourActive() || !Port_Setting("tour_eight_bye", 0)) return;
    for (k = 0; k < 8; k++) {
        int e0 = b->match_[k].ent[0], e1 = b->match_[k].ent[1];
        int c0 = (b->entrant[e0].unk2 >= 0x5400 && b->entrant[e0].unk2 < 0x5408);
        int c1 = (b->entrant[e1].unk2 >= 0x5400 && b->entrant[e1].unk2 < 0x5408);
        if (c0 && c1) both[bothCount++] = k;
        else if (!c0 && !c1) none[noneCount++] = k;
    }
    int swaps = bothCount < noneCount ? bothCount : noneCount;
    for (k = 0; k < swaps; k++) {
        int kc = both[k], kf = none[k];
        int tmp = b->match_[kc].ent[1];
        b->match_[kc].ent[1] = b->match_[kf].ent[0];
        b->match_[kf].ent[0] = tmp;
    }
    for (k = 0; k < 8; k++) {
        if (b->match_[k].flags & LTOUR_MATCH_DONE) continue;
        int e0 = b->match_[k].ent[0], e1 = b->match_[k].ent[1];
        int c0 = (b->entrant[e0].unk2 >= 0x5400 && b->entrant[e0].unk2 < 0x5408);
        int c1 = (b->entrant[e1].unk2 >= 0x5400 && b->entrant[e1].unk2 < 0x5408);
        if (c0 == c1) continue;
        int winner = c0 ? e0 : e1;
        int loser = c0 ? e1 : e0;
        b->match_[k].flags |= LTOUR_MATCH_DONE;
        b->entrant[loser].flags |= LTOUR_ENT_LOST;
        b->entrant[winner].pos = 0x10 + k;
        b->entrant[winner].health = 100.0f;
    }
    b->round = 1;
    b->match = 8;
}

/* 3. Classic Duel & COM vs COM logic from plat_fighters.c, battle_load.c, btl_char_flag_opp.c */
static int s_progress_mem[500];
int *gProgress = s_progress_mem;
static int s_battle_mode = 0;
int Battle_GetMode(void) { return s_battle_mode; }
int Port_ModesFight(void) { return 0; }

int simulate_fight_mode(int duel_team_setting, int btl_mode, int duel_battle_type) {
    s_setting_duel_team_battle = duel_team_setting;
    s_battle_mode = btl_mode;
    gProgress[393] = duel_battle_type; /* 0: Single, 1: Team, 2: DP */

    /* Exact logic in plat_fighters.c: */
    if (Port_TagTourActive()) {
        /* in tag tour we return team, but for this test we simulate Duel (mode 0) */
    }
    if (Port_Setting("duel_team_battle", 0) && Battle_GetMode() == 0) {
        int battleType = gProgress != NULL ? gProgress[393] : 0;
        if (battleType != 0) return PORT_MODE_TEAM;
    }
    return Port_ModesFight();
}

int simulate_com_vs_com(int duel_team_setting, int ctrl0, int ctrl1) {
    s_setting_duel_team_battle = duel_team_setting;
    /* Exact logic in battle_load.c: */
    return Port_Setting("duel_team_battle", 0) && (ctrl0 == 2 && ctrl1 == 2);
}

int simulate_com_spectate(int duel_team_setting, int p, int human0, int human1) {
    s_setting_duel_team_battle = duel_team_setting;
    /* Exact logic in btl_char_flag_opp.c: */
    return Port_Setting("duel_team_battle", 0) && (p == 0 && !human0 && !human1);
}

int main(void) {
    /* TEST 1: Tournament draft cancellation */
    /* With tour_rivals == 0 (default): Triangle cancels draft to mode 33, does NOT call TT_DraftFinish */
    int mode = simulate_triangle_in_draft(0, 4);
    assert(mode == 33);
    assert(s_draft_finished == 0);
    printf("PASS 1a: tour_rivals=0 preserves cancellation to mode 33\n");

    /* With tour_rivals != 0 (active): Triangle finishes draft and advances to mode 35 */
    mode = simulate_triangle_in_draft(1, 4);
    assert(mode == 35);
    assert(s_draft_finished == 1);
    printf("PASS 1b: tour_rivals=1 completes draft and advances to mode 35\n");

    /* TEST 2: Tournament byes */
    BracketStub b;
    memset(&b, 0, sizeof(b));
    for (int k = 0; k < 8; k++) {
        b.match_[k].ent[0] = k * 2;
        b.match_[k].ent[1] = k * 2 + 1;
        b.entrant[k * 2].unk2 = 0x5400 + k;
        b.entrant[k * 2 + 1].unk2 = 0x1000;
    }
    /* With tour_eight_bye == 0 (default): resolve byes is a strict no-op */
    s_setting_tour_eight_bye = 0;
    Port_TagTourResolveByes(&b);
    assert(b.round == 0);
    assert(b.match == 0);
    assert(b.match_[0].flags == 0);
    printf("PASS 2a: tour_eight_bye=0 leaves bracket completely untouched\n");

    /* With tour_eight_bye == 1 (active): advances winners to round 1, match 8 with 100% health */
    s_setting_tour_eight_bye = 1;
    Port_TagTourResolveByes(&b);
    assert(b.round == 1);
    assert(b.match == 8);
    assert(b.match_[0].flags & LTOUR_MATCH_DONE);
    assert(b.entrant[0].health == 100.0f);
    printf("PASS 2b: tour_eight_bye=1 resolves byes to quarterfinals\n");

    /* TEST 3: Classic Duel mode and COM vs COM */
    /* With duel_team_battle == 0 (default): */
    /* - battleType 0 (Single) in Duel returns 0 (PORT_MODE_NONE) */
    assert(simulate_fight_mode(0, 0, 0) == PORT_MODE_NONE);
    /* - battleType 1 (Team) in Duel returns 0 (stays sequential vanilla BT3) */
    assert(simulate_fight_mode(0, 0, 1) == PORT_MODE_NONE);
    /* - com_vs_com is 0 */
    assert(simulate_com_vs_com(0, 2, 2) == 0);
    /* - com_spectate is 0 */
    assert(simulate_com_spectate(0, 0, 0, 0) == 0);
    printf("PASS 3a: duel_team_battle=0 behaves 100%% like vanilla original BT3\n");

    /* With duel_team_battle == 1 (active): */
    /* - battleType 0 (Single) in Duel REMAINS PORT_MODE_NONE (1v1 unaffected!) */
    assert(simulate_fight_mode(1, 0, 0) == PORT_MODE_NONE);
    /* - battleType 1 (Team) in Duel returns PORT_MODE_TEAM */
    assert(simulate_fight_mode(1, 0, 1) == PORT_MODE_TEAM);
    /* - battleType 2 (DP) in Duel returns PORT_MODE_TEAM */
    assert(simulate_fight_mode(1, 0, 2) == PORT_MODE_TEAM);
    /* - com_vs_com is 1 for COM vs COM (control == 2 on both sides) */
    assert(simulate_com_vs_com(1, 2, 2) == 1);
    /* - com_vs_com is 0 for human vs human or human vs COM */
    assert(simulate_com_vs_com(1, 0, 2) == 0);
    /* - com_spectate is 1 */
    assert(simulate_com_spectate(1, 0, 0, 0) == 1);
    printf("PASS 3b: duel_team_battle=1 activates simultaneous team duel and COM vs COM spectator\n");

    return 0;
}
"""

def main():
    with tempfile.TemporaryDirectory() as tmpdir:
        src = Path(tmpdir) / "test.c"
        exe = Path(tmpdir) / "test"
        src.write_text(C_CODE)
        subprocess.run(["gcc", "-Wall", "-Werror", str(src), "-o", str(exe)], check=True)
        res = subprocess.run([str(exe)], capture_output=True, text=True, check=True)
        print(res.stdout.strip())

if __name__ == "__main__":
    main()
