"""The low-end PC mode: on and off puts back what the player had; stutter only brings a line, once; a fight that runs well brings nothing."""
import subprocess
import tempfile
from pathlib import Path
R = Path(__file__).resolve().parents[3]
s = (R / 'port/src/gs/gs_draw.c').read_text('utf-8', 'replace')
body = s[s.index('#define MODEST_FX'):s.index('void GsGpu_FrameEnd(void) {')]
C = r'''
#include <assert.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
static struct { char k[32]; int v; } S[64]; static int nS;
int Port_Setting(const char *k, int d) { for (int i = 0; i < nS; i++) if (!strcmp(S[i].k, k)) return S[i].v; return d; }
void Port_SettingSave(const char *k, int v) { for (int i = 0; i < nS; i++) if (!strcmp(S[i].k, k)) { S[i].v = v; return; } strcpy(S[nS].k, k); S[nS++].v = v; }
void Port_SettingsWrite(void) {}
static int gsPendingScale, gsScale = 6, gsInterp = 2, state = 2, fighters = 2, notices; static unsigned gsFxOff = 1u;
int gPortOverlayOpen; static uint64_t clk = 1;
uint64_t SDL_GetTicksNS(void) { return clk; }
uint64_t Port_BlankNs(void) { return 16683333; }
int Port_BtlSeqLive(void) { return state >= 0; } int BtlSeq_GetState(void) { return state; } int BtlChar_GetCount(void) { return fighters; } int Port_NetActive(void) { return 0; }
void Port_UiNotice(const char *t) { (void)t; notices++; }
''' + body + r'''
static void fight(int seconds, uint64_t frame) { uint64_t end = clk + seconds * 1000000000ull; while (clk < end) { clk += frame; modest_watch(); } }
int main(void) {
    GsDraw_ModestSet(1); assert(GsDraw_Modest() && gsPendingScale == 1 && gsInterp == 0 && gsFxOff == (1u | 48u));
    GsDraw_ModestSet(0); assert(!GsDraw_Modest() && gsPendingScale == 6 && gsInterp == 2 && gsFxOff == 1u);
    GsDraw_ModestSet(1); gsPendingScale = 3; GsDraw_ModestSet(0); assert(gsPendingScale == 3 && gsInterp == 2); /* changed meanwhile: his */
    puts("PASS 169 low-end mode: leaving it puts back what the player had");
    nS = 0; sModest = -1; gsPendingScale = 6; gsInterp = 2;
    fight(300, 33366666ull); assert(!notices && !GsDraw_Modest());
    fighters = 6; fight(60, 60000000ull); assert(!notices); fighters = 2;
    fight(90, 50000000ull); assert(notices == 1 && !GsDraw_Modest() && gsPendingScale == 6 && gsInterp == 2);
    fight(300, 50000000ull); assert(notices == 1);
    puts("PASS 169 low-end mode: stutter brings one line and changes nothing");
    nS = 0; sModest = -1; Port_SettingSave("modest_auto", 1); fight(90, 50000000ull); assert(GsDraw_Modest() && notices == 2);
    puts("PASS 169 low-end mode: by itself only for who asks for it");
    return 0;
}
'''
with tempfile.TemporaryDirectory() as d:
    (Path(d) / 'm.c').write_text(C, 'utf-8')
    subprocess.run(['cc', '-w', '-fsanitize=address,undefined', str(Path(d) / 'm.c'), '-o', str(Path(d) / 'm')], check=True)
    r = subprocess.run([str(Path(d) / 'm')], capture_output=True, text=True)
    print(r.stdout, end='')
    assert r.returncode == 0, r.stderr[-600:]
