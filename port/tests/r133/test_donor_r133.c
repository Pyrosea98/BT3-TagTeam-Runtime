/* Round 133f: the borrowed motions (plat_motion_donor.c) with a made-up file. */
#include "../../src/plat_motion_donor.c"
static int bad;
static void check(const char *n, int ok) { printf("%s %s\n", ok ? "PASS" : "FAIL", n); bad += !ok; }
int Port_FilePath(int v, int e, const char *n, char *out, int size) { (void)n; snprintf(out, (size_t)size, "/tmp/r133_donor_%d_%d.bin", v, e); return 1; }
int Port_Beta8ResolveFile(int a, int b, int c, int d, int e) { (void)a; (void)b; (void)c; (void)d; return e; }
int main(void) {
    uint32_t h[441], w[8] = {0x100, 24, 1, 2, 3, 4, 5, 6}, file = 0;
    int i, k, there = 0, ok = 1, n = 0;
    FILE *f = fopen("/tmp/r133_donor_3_7.bin", "wb");
    if (!f) return 1;
    memset(h, 0, sizeof h); h[0] = 440;
    for (i = 1; i < 441; i++) h[i] = i <= 6 ? 1764 : 1764 + 32;
    h[8] = 0x7FFFFFF0; h[9] = 0x7FFFFFFF;
    fwrite(h, 4, 441, f); fwrite(w, 4, 8, f); fclose(f);
    check("133W the motion of a file, whole", Port_MotionFromFile(0x43000007u, 5) != NULL && ((const uint32_t *)Port_MotionFromFile(0x43000007u, 5))[7] == 6);
    check("133W an empty, a wild or an unknown one is refused", !Port_MotionFromFile(0x43000007u, 0) && !Port_MotionFromFile(0x43000007u, 7) && !Port_MotionFromFile(0x43000007u, 414) && !Port_MotionFromFile(0x43000007u, -1) && !Port_MotionFromFile(0x43000009u, 5));
    for (i = 0; i < (int)(sizeof kMotionTech / sizeof *kMotionTech); i++) {
        n++;
        if (kMotionTech[i].slot < 2 || kMotionTech[i].slot > 4 || !(kMotionTech[i].file & 0x40000000u) || !(kMotionTech[i].has[0] & 1u)) { if (kMotionTech[i].has[0] == 0) ok = 0; if (kMotionTech[i].slot < 2 || kMotionTech[i].slot > 4) ok = 0; }
    }
    check("133W the table is sound", ok && n > 300);
    ok = 1;
    for (i = 0x105; i < 0x16B; i++) for (k = 0; Port_MotionDonor(0u, 421, i, k, &file, &there); k++) if (there < 0x105 || there >= 0x16B || (there - i) % 0x22) ok = 0;
    check("133W the same part of the same technique, in whatever slot", ok && Port_MotionDonor(0u, 421, 0x13F, 0, &file, &there) && !Port_MotionDonor(0u, -1, 0x13F, 0, &file, &there));
    check("133W the throws' own motions", Port_MotionDonor(0u, -1, 0x99, 0, &file, &there) && there == 0x99);
    check("133W a fighter's own donor comes first", sizeof kMotionOwn / sizeof *kMotionOwn > 60 && Port_MotionDonor(kMotionOwn[0].mine, kMotionOwn[0].tech, 0x105 + (kMotionOwn[0].slot - 2) * 0x22 + 0x18, 0, &file, &there) && file == kMotionOwn[0].file && there == 0x105 + (kMotionOwn[0].theirs - 2) * 0x22 + 0x18);
    return bad != 0;
}
