# Unit test for Phase 1: Classic Duel Team Battle & COM vs COM Spectator
from pathlib import Path
import subprocess, tempfile

r = Path(__file__).resolve().parents[3]

test_src = r"""
#include <cassert>
#include <cstring>
#include <cstdint>
#include <map>
#include <string>

#define PORT 1
#define PORT_MODE_NONE 0
#define PORT_MODE_TEAM 1
#define PORT_MODE_FFA 2
#define PORT_MODE_TRAINING 3
#define PORT_MODE_COUNT 4

static std::map<std::string, int> sSettings;
extern "C" int Port_Setting(const char *name, int def) {
    auto it = sSettings.find(name);
    return it != sSettings.end() ? it->second : def;
}
extern "C" void Port_SettingSave(const char *name, int value) {
    sSettings[name] = value;
}
extern "C" void Port_SettingsWrite(void) {}
extern "C" int Port_TagTourActive(void) { return 0; }
extern "C" int Port_NetActive(void) { return 0; }
extern "C" long MenuLabels_Unpack(const unsigned char *, size_t, unsigned char *, size_t) { return -1; }
extern "C" int PortA11y_Utf8(char *out, int cap, const uint16_t *str) { (void)str; if (out && cap > 0) out[0] = 0; return 0; }
extern "C" int Port_ModesFight(void) { return 0; }
extern "C" int Port_ModesCount(void) { return 0; }
extern "C" int Port_CpuFormTier(int,int*f,int*t){*f=0;*t=-1;return 0;}
extern "C" const char *Port_ModesName(int) { return "Team Battle"; }
extern "C" int Port_FilePath(int,int,const char*,char *out,int size){snprintf(out,size,"fixture.bin");return 1;}
extern "C" void *Port_LowAlloc(size_t n){return calloc(1,n);}
extern "C" void Port_LowFree(void *p){free(p);}
extern "C" int Port_TagTourMemberPad(int, int) { return -1; }
extern "C" int Port_TagTourConfig(int) { return 0; }
// Nightly 20261211: Port_ExtraSetup reads the Grand Individual draw (tag_tournament.cpp, not linked here).
struct TTFighter;
extern "C" int Grand_Count(void) { return 0; }
extern "C" int Grand_Fighter(int, struct TTFighter *) { return 0; }

static int sMockMode = 0;
extern "C" int Battle_GetMode(void) { return sMockMode; }
extern "C" void Battle_SetBgm(int) {}
extern "C" void Battle_SetStartStage(int) {}
extern "C" int Port_ScenarioBgm(void) { return -1; }
extern "C" int Port_ScenarioStage(void) { return -1; }
extern "C" int Port_ScenarioActive(void) { return 0; }
extern "C" void Port_ModSelectPublish(void*) {}
static int sProgressBuf[500];
extern "C" void *gProgress = sProgressBuf;

extern "C" {
int Port_ExtraSetup(int mode, int members0, int members1, int split, int replay, int script);
int Port_ExtraAdd(int side, int index, int chara, int costume, int level);
void Port_ExtraDone(void);
int Port_FightExtras(void);
int Port_FightPad(int k);
int Port_LocalQuadFight(int mode, int members0, int members1, int replay, int script);
}

int main() {
    FILE *file = fopen("fixture.bin", "wb"); if (file) { fputc(1, file); fclose(file); }
    // -------------------------------------------------------------
    // Test 1: duel_team_battle is OFF by default (value = 0)
    // In Duel (mode 0) with 3v3 members, returns 0 (vanilla behavior preserved)
    // -------------------------------------------------------------
    sMockMode = 0;
    assert(Port_Setting("duel_team_battle", 0) == 0);
    int res_off = Port_ExtraSetup(0, 3, 3, 0, 0, 0);
    assert(res_off == 0);
    assert(Port_FightExtras() == 0);

    // -------------------------------------------------------------
    // Test 2: duel_team_battle is ON (value = 1)
    // 1v1 Single battle (battleType = 0) stays 1v1 (returns 0)
    // -------------------------------------------------------------
    Port_SettingSave("duel_team_battle", 1);
    sProgressBuf[393] = 0; // battleType 0: Single
    int res_single = Port_ExtraSetup(0, 1, 1, 0, 0, 0);
    assert(res_single == 0);
    assert(Port_FightExtras() == 0);

    // -------------------------------------------------------------
    // Test 3: duel_team_battle is ON (value = 1)
    // Team battle (battleType = 1, 3 vs 3) activates PORT_MODE_TEAM and registers extra fighters
    // -------------------------------------------------------------
    sProgressBuf[393] = 1; // battleType 1: Team
    int res_team = Port_ExtraSetup(0, 3, 3, 0, 0, 0);
    assert(res_team == PORT_MODE_TEAM);

    // Hand over side 0 members (leader is 0, members 1 and 2 are extra)
    assert(Port_ExtraAdd(0, 1, 10, 0, 15));
    assert(Port_ExtraAdd(0, 2, 11, 0, 15));
    // Hand over side 1 members (leader is 0, members 1 and 2 are extra)
    assert(Port_ExtraAdd(1, 1, 20, 0, 15));
    assert(Port_ExtraAdd(1, 2, 21, 0, 15));
    Port_ExtraDone();

    assert(Port_FightExtras() == 4);

    // In COM vs COM (non-split screen), all extra fighters have pad = -1 (CPU)
    for (int k = 0; k < 4; k++) {
        assert(Port_FightPad(k) == -1);
    }

    // Quad split screen is NOT forced for COM vs COM
    int quad = Port_LocalQuadFight(0, 3, 3, 0, 0);
    assert(quad == 0); // local players = 2, so not quad

    return 0;
}
"""

with tempfile.TemporaryDirectory() as d:
    p = Path(d)
    src_file = p / 'test_duel.cpp'
    src_file.write_text(test_src)
    bin_file = p / 'test_duel'
    fighters_obj = p / 'fighters.o'
    beta8_obj = p / 'beta8.o'
    subprocess.run([
        'gcc', '-std=gnu99', '-w', '-ffunction-sections', '-fdata-sections',
        '-I' + str(r / 'port/include'), '-I' + str(r / 'port/src'),
        '-c', str(r / 'port/src/plat_fighters.c'), '-o', str(fighters_obj)
    ], check=True)
    subprocess.run([
        'gcc', '-std=gnu99', '-w', '-ffunction-sections', '-fdata-sections',
        '-I' + str(r / 'port/include'),
        '-c', str(r / 'port/src/plat_beta8.c'), '-o', str(beta8_obj)
    ], check=True)
    subprocess.run([
        'c++', '-std=c++17', '-ffunction-sections', '-fdata-sections',
        '-I' + str(r / 'port/include'),
        '-I' + str(r / 'port/src'),
        str(src_file),
        str(fighters_obj),
        str(beta8_obj),
        '-Wl,--gc-sections',
        '-o', str(bin_file)
    ], check=True)
    subprocess.run([str(bin_file)], cwd=p, check=True)

print("PASS test_phase1_duel_team_battle: classic duel team battle and COM vs COM spectator verified!")
