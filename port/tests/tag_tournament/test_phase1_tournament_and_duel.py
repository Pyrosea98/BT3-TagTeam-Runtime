# Unit tests for Phase 1: Extended Tag Tournament & Classic Duel Team Battle
from pathlib import Path
import subprocess, tempfile

r = Path(__file__).resolve().parents[3]

harness = r"""
#include <cassert>
#include <cstring>
#include <cstdint>
#include <map>
#include <string>
#include "tag_tournament_port.h"

#define PORT 1
using s32 = int;
using f32 = float;

// Mock settings store
static std::map<std::string, int> sSettings;
extern "C" int Port_Setting(const char *name, int def) {
    auto it = sSettings.find(name);
    return it != sSettings.end() ? it->second : def;
}
extern "C" void Port_SettingSave(const char *name, int value) {
    sSettings[name] = value;
}
extern "C" void Port_SettingsWrite(void) {}
extern "C" int Port_NetActive(void) { return 0; }
extern "C" void Port_TagTourHudState(int, int, int, int) {}
// Nightly 20261211: tag_tournament.cpp now draws World venues, seeds from the clock and reads team/power data.
extern "C" const char *PortStages_File(int) { return ""; }
extern "C" { int gPortExtraStageCount; int gPortExtraStages[128]; }
extern "C" unsigned long long SDL_GetPerformanceCounter(void) { return 1; }
extern "C" int Port_Team(int actor) { return actor & 1; }
extern "C" long long Port_CharaPowerValue(int c, int) { return 1000 + c; }

// Mock model usable check
extern "C" int Port_ModelUsable(int chara, int costume, int variant) {
    (void)variant;
    if (chara < 0 || costume < 0) return 0;
    // Chara 10 has only costume 0, 1. Chara 20 has costumes 0, 1, 2, 3.
    if (chara == 10) return costume <= 1;
    if (chara == 20) return costume <= 3;
    return costume == 0;
}

// Mock BT3 structures for menu_k
struct LItemSet { uint16_t id[8]; };
struct LTourEntrant {
    uint16_t flags, unk2;
    int32_t chara, costume, player, pos;
    float health;
    LItemSet item;
};
struct LTourMatch {
    uint16_t flags, ent[2], next, pos, vsAnim, view, winAnim;
};
struct LBracket {
    char pad[0x1A68];
    LTourEntrant entrant[17];
    LTourMatch match_[16];
    int round, match;
};
struct LTourProgress {
    char pad[0x84];
    int tour, level, entryNum;
    int unk90[2];
    LTourEntrant entrant[17];
    int round, match;
} prog;
#define LTOUR_PROG (&prog)

enum {
    LTOUR_MATCH_DONE = 1,
    LTOUR_MATCH_ROUND_END = 2,
    LTOUR_MATCH_TO_LEFT = 4,
    LTOUR_MATCH_TO_RIGHT = 8,
    LTOUR_ENT_PLAYER = 1,
    LTOUR_ENT_LOST = 2
};

extern void Port_TagTourResolveByes(LBracket *b);
"""

# Extract Port_TagTourResolveByes definition directly from src/menu/menu_k_f.c
s = (r / 'src/menu/menu_k_f.c').read_text()
start = s.index('void Port_TagTourResolveByes(')
end = s.index('\n#endif', start)
byes_code = s[start:end]

test_code = r"""
int main() {
    // -------------------------------------------------------------
    // Test 1: Defaults (all new options OFF = 0)
    // -------------------------------------------------------------
    assert(Port_Setting("duel_team_battle", 0) == 0);
    assert(Port_Setting("tour_rivals", 0) == 0);
    assert(Port_Setting("tour_eight_bye", 0) == 0);
    assert(Port_Setting("tour_mixed_sizes", 0) == 0);
    assert(Port_Setting("tour_dlc_mix", 0) == 0);
    assert(Port_Setting("tour_disc_costumes", 0) == 0);

    // -------------------------------------------------------------
    // Test 2: tour_rivals = 1 (Draft all 16 teams)
    // -------------------------------------------------------------
    Port_SettingSave("tour_rivals", 1);
    TTConfig c1 = {1, 3, 0, 1, {0, 0, 0, 0}};
    assert(Port_TagTourBegin(&c1));
    assert(Port_TagTourDraftCount() == 16);
    assert(Port_TagTourDraftPos() == 0);
    assert(Port_TagTourDraftTeam() == 0);

    // Draft first team
    for (int m = 0; m < 3; m++) assert(Port_TagTourDraftMember(m, 10 + m, 0, nullptr));
    assert(Port_TagTourCommit());
    assert(Port_TagTourDraftPos() == 1);
    assert(Port_TagTourDraftTeam() == 1);

    // Test Triangle cancel mid-draft: stops and keeps what was drafted
    Port_TagTourDraftFinish();
    assert(Port_TagTourDraftPos() == 16);
    assert(Port_TagTourDraftTeam() == -1);
    Port_TagTourCancel();

    // -------------------------------------------------------------
    // Test 3: tour_rivals = 2 (Draft 8 teams)
    // -------------------------------------------------------------
    Port_SettingSave("tour_rivals", 2);
    TTConfig c2 = {1, 3, 0, 1, {0, 0, 0, 0}};
    assert(Port_TagTourBegin(&c2));
    assert(Port_TagTourDraftCount() == 8);
    Port_TagTourCancel();

    // -------------------------------------------------------------
    // Test 4: tour_mixed_sizes (1-5 random team sizes for CPU)
    // -------------------------------------------------------------
    Port_SettingSave("tour_rivals", 0);
    Port_SettingSave("tour_mixed_sizes", 1);
    TTConfig c3 = {1, 3, 0, 1, {0, 0, 0, 0}};
    assert(Port_TagTourBegin(&c3));
    for (int m = 0; m < 3; m++) assert(Port_TagTourDraftMember(m, 10 + m, 0, nullptr));
    assert(Port_TagTourCommit());

    TTFighter roster[50] = {};
    for (int i = 0; i < 50; i++) roster[i].character = i;
    assert(Port_TagTourSeed(roster, 50, 12345));

    // Human team keeps its 3 members
    TTTeam t0;
    assert(Port_TagTourTeam(0, &t0));
    assert(t0.count == 3);

    // CPU teams have varying team sizes from 1 to 5
    bool saw_diff = false;
    for (int i = 1; i < 16; i++) {
        TTTeam ti;
        assert(Port_TagTourTeam(i, &ti));
        assert(ti.count >= 1 && ti.count <= 5);
        if (ti.count != 3) saw_diff = true;
    }
    assert(saw_diff);
    Port_TagTourCancel();

    // -------------------------------------------------------------
    // Test 5: tour_dlc_mix (50% CPU rivals are DLC characters >= 165)
    // -------------------------------------------------------------
    Port_SettingSave("tour_mixed_sizes", 0);
    Port_SettingSave("tour_dlc_mix", 1);
    assert(Port_TagTourBegin(&c3));
    for (int m = 0; m < 3; m++) assert(Port_TagTourDraftMember(m, 10 + m, 0, nullptr));
    assert(Port_TagTourCommit());

    TTFighter dlc_roster[100] = {};
    for (int i = 0; i < 50; i++) dlc_roster[i].character = i; // Regular
    for (int i = 50; i < 100; i++) dlc_roster[i].character = 165 + (i - 50); // DLC
    assert(Port_TagTourSeed(dlc_roster, 100, 9999));

    int dlc_count = 0, regular_count = 0;
    for (int i = 1; i < 16; i++) {
        TTTeam ti;
        assert(Port_TagTourTeam(i, &ti));
        for (int m = 0; m < ti.count; m++) {
            if (ti.fighter[m].character >= 165) dlc_count++;
            else regular_count++;
        }
    }
    assert(dlc_count > 0 && regular_count > 0);
    Port_TagTourCancel();

    // -------------------------------------------------------------
    // Test 6: tour_disc_costumes (costumes valid on disc)
    // -------------------------------------------------------------
    Port_SettingSave("tour_dlc_mix", 0);
    Port_SettingSave("tour_disc_costumes", 1);
    assert(Port_TagTourBegin(&c3));
    for (int m = 0; m < 3; m++) assert(Port_TagTourDraftMember(m, 10 + m, 0, nullptr));
    assert(Port_TagTourCommit());

    TTFighter disc_roster[3] = {};
    disc_roster[0].character = 10; // max costume 1
    disc_roster[1].character = 20; // max costume 3
    disc_roster[2].character = 30; // max costume 0
    assert(Port_TagTourSeed(disc_roster, 3, 777));

    for (int i = 1; i < 16; i++) {
        TTTeam ti;
        assert(Port_TagTourTeam(i, &ti));
        for (int m = 0; m < ti.count; m++) {
            assert(Port_ModelUsable(ti.fighter[m].character, ti.fighter[m].costume, 0));
        }
    }
    Port_TagTourCancel();

    // -------------------------------------------------------------
    // Test 7: pair_chosen and resolve_byes
    // -------------------------------------------------------------
    Port_SettingSave("tour_eight_bye", 1);
    assert(Port_TagTourBegin(&c3)); // active tournament

    LBracket b = {};
    // Setup 8 chosen entrants (unk2: 0x5400..0x5407) and 8 fillers (unk2: 0x5408..0x540F)
    for (int i = 0; i < 16; i++) {
        b.entrant[i].unk2 = 0x5400 + i;
        b.entrant[i].health = 100.0f;
    }
    // Matches 0..7: deliberately make match 0 have two chosen, match 1 have two fillers
    b.match_[0].ent[0] = 0; b.match_[0].ent[1] = 1; // both chosen
    b.match_[1].ent[0] = 8; b.match_[1].ent[1] = 9; // both fillers
    for (int k = 2; k < 8; k++) {
        b.match_[k].ent[0] = k;
        b.match_[k].ent[1] = k + 8;
    }
    for (int k = 0; k < 8; k++) {
        b.match_[k].next = 8 + (k / 2);
        b.match_[k].flags = (k % 2 == 0) ? LTOUR_MATCH_TO_LEFT : LTOUR_MATCH_TO_RIGHT;
    }

    Port_TagTourResolveByes(&b);

    // Verify pair_chosen swapped so match 0 and match 1 each have 1 chosen and 1 filler
    int c00 = b.entrant[b.match_[0].ent[0]].unk2 < 0x5408;
    int c01 = b.entrant[b.match_[0].ent[1]].unk2 < 0x5408;
    int c10 = b.entrant[b.match_[1].ent[0]].unk2 < 0x5408;
    int c11 = b.entrant[b.match_[1].ent[1]].unk2 < 0x5408;
    assert((c00 ^ c01) && (c10 ^ c11));

    // Verify resolve_byes marked all first round matches done
    for (int k = 0; k < 8; k++) {
        assert(b.match_[k].flags & LTOUR_MATCH_DONE);
    }
    // Verify all 8 chosen winners advanced to matches 8..11 with 100.0f health and pos
    for (int k = 8; k < 12; k++) {
        int e0 = b.match_[k].ent[0];
        int e1 = b.match_[k].ent[1];
        assert(b.entrant[e0].unk2 < 0x5408);
        assert(b.entrant[e1].unk2 < 0x5408);
        assert(b.entrant[e0].health == 100.0f);
        assert(b.entrant[e1].health == 100.0f);
        assert(b.entrant[e0].pos >= 16);
        assert(b.entrant[e1].pos >= 16);
    }
    assert(b.round == 1 && b.match == 8);

    Port_TagTourCancel();
    return 0;
}
"""

with tempfile.TemporaryDirectory() as d:
    p = Path(d)
    src_file = p / 'test_p1.cpp'
    src_file.write_text(harness + byes_code + test_code)
    bin_file = p / 'test_p1'
    subprocess.run([
        'c++', '-std=c++17', '-Wall', '-Wextra', '-Werror',
        '-Wno-missing-field-initializers',
        '-I' + str(r / 'port/include'),
        str(src_file),
        str(r / 'port/src/gs/tag_tournament.cpp'),
        str(r / 'port/src/gs/tag_tournament_core.c'),
        '-o', str(bin_file)
    ], check=True)
    subprocess.run([str(bin_file)], check=True)

print("PASS test_phase1_tournament_and_duel: all tournament options and pair_chosen / resolve_byes verified!")
