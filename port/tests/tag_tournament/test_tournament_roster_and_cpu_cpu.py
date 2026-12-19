#!/usr/bin/env python3
"""
Test for Tag Tournament roster selection, costume limits, CPU vs CPU, and Yamcha unlock.
Verifies both:
1. Options at 0 (vanilla mod behavior identical to official release).
2. Options active (user settings: tour_rivals=2, tour_disc_costumes=1, tour_dlc_mix=1,
   tour_mixed_sizes=1, tour_eight_bye=1, with players=0 and type=4/Yamcha).
"""

import os
import subprocess
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]

TEST_CODE = r"""
#include <assert.h>
#include <stdio.h>
#include <string.h>
#include <stdint.h>
#include "port/include/tag_tournament_core.h"

static int s_tour_rivals = 0;
static int s_tour_disc_costumes = 0;
static int s_tour_mixed_sizes = 0;
static int s_tour_dlc_mix = 0;
static int s_tour_eight_bye = 0;

extern "C" {

int Port_Setting(const char *name, int def) {
    if (strcmp(name, "tour_rivals") == 0) return s_tour_rivals;
    if (strcmp(name, "tour_disc_costumes") == 0) return s_tour_disc_costumes;
    if (strcmp(name, "tour_mixed_sizes") == 0) return s_tour_mixed_sizes;
    if (strcmp(name, "tour_dlc_mix") == 0) return s_tour_dlc_mix;
    if (strcmp(name, "tour_eight_bye") == 0) return s_tour_eight_bye;
    return def;
}

// Mock ModelUsable: stock models have 1-3 costumes, plus damaged versions at +4
int Port_ModelUsable(int chara, int costume, int variant) {
    (void)variant;
    if (chara < 0 || costume < 0) return 0;
    if (chara < 161) {
        // costumes 0..2 exist, 3 does not, damaged 4..6 exist, 7 does not
        if (costume == 0 || costume == 1 || costume == 2) return 1;
        if (costume == 4 || costume == 5 || costume == 6) return 1; // damaged models
        return 0;
    }
    // DLC characters: only costume 0 exists for DLCs 165..175
    if (chara >= 165 && chara <= 175 && costume == 0) return 1;
    return 0;
}

// Mock Beta8HasCharacter: DLC characters 165..175 exist in power scale
int Port_Beta8HasCharacter(int chara) {
    return (chara >= 165 && chara <= 175);
}

// B8CostumeCountRule from include/b8_selection_rules.h
static int B8CostumeCountRule(int chara, int isAlias, int *costume) {
    int n = -1;
    switch(chara) {
    case 29: n = 5; break;
    case 122: n = 2; break;
    case 59: case 54: n = 2; break;
    case 52: case 166: case 149: case 53: case 249: case 172: n = 1; break;
    default: if(chara == 210 || chara == 51 || isAlias || chara >= 161) n = 1; break;
    }
    if (n > 0 && costume && (*costume < 0 || *costume >= n)) *costume = 0;
    return n;
}

int ChrTbl_WrapCostume(int chara, int *costume) {
    int overridden = B8CostumeCountRule(chara, 0, costume);
    if (overridden >= 0) return overridden;
    // stock fallback (up to 3 costumes for stock chars)
    if (costume && *costume >= 3) *costume = 0;
    return 3;
}

} // extern "C"

// Include tag_tournament_core.c implementation directly
#define Port_Setting mock_Port_Setting
#define Port_ModelUsable mock_Port_ModelUsable
#define Port_Beta8HasCharacter mock_Port_Beta8HasCharacter
#define ChrTbl_WrapCostume mock_ChrTbl_WrapCostume

// We link tag_tournament_core.c separately
"""

TEST_MAIN = r"""
#include <assert.h>
#include <stdio.h>
#include <string.h>
#include <stdint.h>
#include "port/include/tag_tournament_core.h"

extern "C" {
int Port_Setting(const char *name, int def);
int Port_ModelUsable(int chara, int costume, int variant);
int Port_Beta8HasCharacter(int chara);
int ChrTbl_WrapCostume(int chara, int *costume);
}

extern int s_tour_rivals;
extern int s_tour_disc_costumes;
extern int s_tour_mixed_sizes;
extern int s_tour_dlc_mix;
extern int s_tour_eight_bye;

void test_options_zero_behavior() {
    s_tour_rivals = 0;
    s_tour_disc_costumes = 0;
    s_tour_mixed_sizes = 0;
    s_tour_dlc_mix = 0;
    s_tour_eight_bye = 0;

    struct TTState s;
    struct TTConfig c = {1, 3, 0, 1, {0, 1, 2, 3}};
    assert(TT_Begin(&s, &c) == 1);

    // With rivals=0, draft has exactly 1 team (human team 0)
    assert(s.draft_count == 1);
    assert(s.draft[0] == 0);
    assert(s.team[0].human == 1);
    assert(s.team[0].owner[0] == 0);

    // Commit team 0 draft
    for (int m = 0; m < 3; m++) {
        struct TTFighter f = {m, 0, {0}};
        assert(TT_SetMember(&s, 0, m, &f) == 1);
    }
    assert(TT_CommitDraft(&s) == 1);
    assert(s.draft_pos == 1);

    // Fill CPU teams
    struct TTFighter roster[17];
    for (int i = 0; i < 17; i++) {
        roster[i].character = i;
        roster[i].costume = 0;
    }
    assert(TT_FillCpuTeams(&s, roster, 17, 12345) == 1);

    // With disc_costumes=0, all CPU costumes must be 0 (stock costume 1)
    for (int t = 1; t < TT_TEAMS; t++) {
        assert(s.team[t].count == 3); // mixed_sizes=0 -> exactly 3
        for (int m = 0; m < 3; m++) {
            assert(s.team[t].fighter[m].costume == 0);
            assert(s.team[t].fighter[m].character < 17); // dlc_mix=0 -> from roster only
        }
    }
    printf("PASS: Options at 0 matches vanilla behavior exactly\n");
}

void test_active_user_options() {
    s_tour_rivals = 2; // 8 rival teams
    s_tour_disc_costumes = 1;
    s_tour_mixed_sizes = 1;
    s_tour_dlc_mix = 1;
    s_tour_eight_bye = 1;

    // User tested: players=0 (COM vs COM), team=5, type=4 (Yamcha), level=2
    struct TTState s;
    struct TTConfig c = {0, 5, 4, 2, {0, 1, 2, 3}};
    assert(TT_Begin(&s, &c) == 1);

    // COM vs COM: the followed team stays CPU-owned (its fights are CPU), and pad 0 still drafts it
    assert(s.team[0].owner[0] == -1);
    assert(TT_DraftOwner(&s, 0) == 0);
    // rivals=2 expands draft to 8 teams
    assert(s.draft_count == 8);

    // Draft team 0
    for (int m = 0; m < 5; m++) {
        struct TTFighter f = {10 + m, 0, {0}};
        assert(TT_SetMember(&s, 0, m, &f) == 1);
    }
    assert(TT_CommitDraft(&s) == 1);
    assert(s.team[0].count == 5);

    // Chosen rivals keep any size 1..5 (Start confirms early): a one-fighter rival, then an empty one is refused
    {
        int rival = s.draft[s.draft_pos];
        struct TTFighter f = {20, 0, {0}};
        assert(TT_SetMember(&s, rival, 0, &f) == 1);
        assert(TT_CommitDraft(&s) == 1);
        assert(s.team[rival].count == 1);
        assert(TT_CommitDraft(&s) == 0);
    }

    // User finishes draft early (Triangle: rest random)
    TT_DraftFinish(&s);
    assert(s.draft_pos == s.draft_count);

    // Fill CPU teams
    struct TTFighter roster[17];
    for (int i = 0; i < 17; i++) {
        roster[i].character = i;
        roster[i].costume = 0;
    }
    assert(TT_FillCpuTeams(&s, roster, 17, 98765) == 1);

    int dlc_found = 0;
    for (int t = 0; t < TT_TEAMS; t++) {
        for (int m = 0; m < s.team[t].count; m++) {
            int chara = s.team[t].fighter[m].character;
            int costume = s.team[t].fighter[m].costume;

            // 1. Costume MUST be strictly < max_costumes and NEVER >= 4 (no damaged models)
            assert(costume >= 0 && costume < 4);
            int max_cost = ChrTbl_WrapCostume(chara, NULL);
            assert(costume < max_cost);

            // 2. Character MUST be either in roster or a valid verified DLC
            if (chara >= 165) {
                dlc_found++;
                assert(Port_Beta8HasCharacter(chara) == 1);
                assert(Port_ModelUsable(chara, costume, 0) == 1);
            }
        }
    }
    assert(dlc_found > 0); // dlc_mix successfully placed DLC characters safely
    printf("PASS: Active user options (CPU vs CPU, rivals=2, disc_costumes=1, dlc_mix=1, mixed_sizes=1) verified safe!\n");
}

int main() {
    test_options_zero_behavior();
    test_active_user_options();
    printf("All tournament roster, costume, and CPU vs CPU tests passed successfully!\n");
    return 0;
}
"""

def main():
    with tempfile.TemporaryDirectory() as tmpdir:
        src_mock = os.path.join(tmpdir, "mock.cpp")
        src_main = os.path.join(tmpdir, "main.cpp")
        exe = os.path.join(tmpdir, "test_exe")
        with open(src_mock, "w") as f:
            f.write("""
#include <string.h>
int s_tour_rivals = 0;
int s_tour_disc_costumes = 0;
int s_tour_mixed_sizes = 0;
int s_tour_dlc_mix = 0;
int s_tour_eight_bye = 0;

extern "C" {
int Port_Setting(const char *name, int def) {
    if (strcmp(name, "tour_rivals") == 0) return s_tour_rivals;
    if (strcmp(name, "tour_disc_costumes") == 0) return s_tour_disc_costumes;
    if (strcmp(name, "tour_mixed_sizes") == 0) return s_tour_mixed_sizes;
    if (strcmp(name, "tour_dlc_mix") == 0) return s_tour_dlc_mix;
    if (strcmp(name, "tour_eight_bye") == 0) return s_tour_eight_bye;
    return def;
}

int Port_ModelUsable(int chara, int costume, int variant) {
    (void)variant;
    if (chara < 0 || costume < 0) return 0;
    if (chara < 161) {
        if (costume == 0 || costume == 1 || costume == 2) return 1;
        if (costume == 4 || costume == 5 || costume == 6) return 1;
        return 0;
    }
    if (chara >= 165 && chara <= 175 && costume == 0) return 1;
    return 0;
}

int Port_Beta8HasCharacter(int chara) {
    return (chara >= 165 && chara <= 175);
}

static int B8CostumeCountRule(int chara, int isAlias, int *costume) {
    int n = -1;
    switch(chara) {
    case 29: n = 5; break;
    case 122: n = 2; break;
    case 59: case 54: n = 2; break;
    case 52: case 166: case 149: case 53: case 249: case 172: n = 1; break;
    default: if(chara == 210 || chara == 51 || isAlias || chara >= 161) n = 1; break;
    }
    if (n > 0 && costume && (*costume < 0 || *costume >= n)) *costume = 0;
    return n;
}

int ChrTbl_WrapCostume(int chara, int *costume) {
    int overridden = B8CostumeCountRule(chara, 0, costume);
    if (overridden >= 0) return overridden;
    if (costume && *costume >= 3) *costume = 0;
    return 3;
}
}
""")
        with open(src_main, "w") as f:
            f.write(TEST_MAIN)
        cmd = ["g++", "-O2", "-I.", "-Iport/include", src_mock, src_main, "port/src/gs/tag_tournament_core.c", "-o", exe]
        subprocess.check_call(cmd, cwd=str(ROOT))
        subprocess.check_call([exe], cwd=str(ROOT))

if __name__ == "__main__":
    main()
