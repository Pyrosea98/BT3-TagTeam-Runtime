"""Rounds 133, 209 and 210: L3 in a fight nobody plays: spectator camera -> first team -> wide -> one fighter -> again; L1 and R1.
Compiles Port_UpdateComView as it is in btl_char_flag_opp.c against small stand-ins."""
import pathlib, re, subprocess, sys, tempfile

root = pathlib.Path(__file__).resolve().parents[3]
src = (root / "src/battle/btl_char_flag_opp.c").read_text(encoding="utf-8")
body = re.search(r"^static s32 sComMode.*?^static void Port_UpdateSpectate", src, re.S | re.M).group(0)
body = body.rsplit("static void Port_UpdateSpectate", 1)[0]
code = r"""
#include <assert.h>
#include <stdio.h>
#include <string.h>
typedef int s32; typedef unsigned u32;
#define PORT_FIGHTERS 16
static s32 sComView = -1, N = 4, dead[16], human = -1, press, spect = 1, cycle = 1;
static s32 BtlChar_GetCount(void) { return N; }
static int Port_TargetHuman(int k) { return k == human; }
static int Port_NetActive(void) { return 0; }
static int BattleReplay_IsActive(void) { return 0; }
static int BtlSeq_GetState(void) { return 3; }
static int Port_Setting(const char *k, int d) { (void)d; return !strcmp(k, "spectator_view_test") || !strcmp(k, "spectator_step_test") ? 0 : strcmp(k, "spectator_camera") ? cycle : spect; }
int Port_RumbleWho(int c, int *d) { *d = 0; return c; }
static int solo;
static int Port_Team(int c) { return solo ? c : c == 0 || c == 2 ? 0 : 1; }
void Port_UiNotice(const char *s) { (void)s; } const char *Port_CharaName(int c) { (void)c; return "x"; }
void BtlNotice_Join(char *o, s32 n, const char *a, const char *b) { snprintf(o, n, "%s%s", a, b ? b : ""); }
static int BtlChar_Get(int c) { return c; }
static int BtlChar_IsDead(int c) { return dead[c]; }
static void Port_SpectateLog(int p, int f, int w) { (void)p; (void)f; (void)w; }
u32 Port_PadPressed(s32 pad) { return pad == 0 && press ? (u32)press : 0; }
""" + body + r"""
static int key(int b) { press = b; Port_UpdateComView(); press = 0; return Port_ComViewChosen(); }
static int hit(void) { press = 2; Port_UpdateComView(); press = 0; return Port_ComViewChosen(); }
static int idle(void) { Port_UpdateComView(); return Port_ComViewChosen(); }
int main(void) {
    int i;
    assert(idle() == -1 && !Port_ComViewWide());
    assert(hit() == 0 && !Port_ComViewWide() && hit() == -1 && Port_ComViewWide() && hit() == 0 && hit() == -1 && !Port_ComViewWide());
    puts("PASS 210 L3 goes round the four views");
    assert(hit() == 0 && sComMode == 1 && key(0x800) == 1 && sComMode == 3 && key(4) == 2 && key(0x800) == 3 && key(0x800) == 0 && key(0x400) == 3); /* 209: everybody, not his team alone */
    assert(hit() == -1 && hit() == 0 && sComMode == 1);                                       /* back in the first team: 0 and 2 */
    dead[0] = 1; for (i = 0; i < 44; i++) assert(idle() == 0); assert(idle() == 2); dead[0] = 0; /* a second and a half, then his mate */
    dead[2] = 1; for (i = 0; i < 44; i++) assert(idle() == 2); assert(idle() == 0);
    dead[0] = 1; for (i = 0; i < 45; i++) idle(); assert(Port_ComViewChosen() == -1 && sComMode == 0); /* nobody left: the director */
    dead[0] = dead[2] = 0; assert(key(0x800) == 0 && sComMode == 3 && key(0x800) == 1 && key(0x400) == 0 && key(0x400) == 3);
    dead[0] = 1; assert(key(0x800) == 1); dead[1] = 1; for (i = 0; i < 20; i++) assert(idle() == 1);
    dead[1] = 0; for (i = 0; i < 60; i++) assert(idle() == 1);                                 /* (relieved in time: still him) */
    puts("PASS 210 L1 and R1, and whoever falls");
    memset(dead, 0, sizeof dead); sComView = -1; sComMode = 0; spect = 0;
    assert(hit() == 0 && sComMode == 1 && hit() == 1 && sComMode == 3 && hit() == 0);
    puts("PASS 210 L3 without the spectator camera");
    spect = 1; solo = 1; sComView = -1; sComMode = 0;
    assert(hit() == -1 && sComMode == 2 && hit() == 0 && sComMode == 3 && hit() == -1 && sComMode == 0 && key(0x400) == 3);
    solo = 0; sComView = -1; sComMode = 0;
    puts("PASS 209 no team view where everybody is alone");
    human = 0; assert(hit() == -1); human = -1; cycle = 0; assert(hit() == -1);
    puts("PASS 133 L3 stays out of a player's fight");
    return 0;
}
"""
with tempfile.TemporaryDirectory() as d:
    c = pathlib.Path(d) / "t.c"; c.write_text(code, encoding="utf-8")
    exe = pathlib.Path(d) / "t"
    subprocess.run(["gcc", "-std=gnu99", "-Wall", "-Wno-unused-function", "-fsanitize=address,undefined", str(c), "-o", str(exe)], check=True)
    sys.exit(subprocess.run([str(exe)]).returncode)
