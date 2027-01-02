/* Round 135: the fusions of a fighter, for the page "Fusiones" of the select (the user: "some way to know who can fuse
   with whom, in the game"). Nothing is written by hand: it reads the recipes each fighter has in battle (his parameters,
   for each outfit and form) and asks the same rules as BtlAct_CanFuse who of the roster answers to them.
   Included at the end of btl_act_j.c. */
#ifdef PORT
#include "mod_select.h"
extern int Port_FusionParams(int chara, int costume, unsigned char *out), Port_Beta8FormList(int, int *, int),
    Port_Beta8FormAllowed(int, int, int), Port_Beta8TransformCostume(int, int, int), Port_ModSelectCostumeOk(int, int),
    Port_Beta8FusionPartnerAlias(int), Port_Beta8SelectFormOwner(int);
static short sFbRoot[MS_CHARACTERS]; /* whose cell each fighter or form is under, -1 none */
static const int *sFbRoster; static int sFbRosterN;

static void fb_index(const int *roster, int count) {
    int i, j, n, forms[MS_FORMS];
    if (sFbRoster == roster && sFbRosterN == count) return;
    sFbRoster = roster; sFbRosterN = count;
    for (i = 0; i < MS_CHARACTERS; i++) sFbRoot[i] = -1;
    for (i = 0; i < count; i++) if (roster[i] >= 0 && roster[i] < MS_CHARACTERS) sFbRoot[roster[i]] = (short)roster[i];
    for (i = 0; i < count; i++) {
        if (roster[i] < 0) continue;
        n = Port_Beta8FormList(roster[i], forms, MS_FORMS);
        for (j = 0; j < n; j++) if (forms[j] >= 0 && forms[j] < MS_CHARACTERS && sFbRoot[forms[j]] < 0) sFbRoot[forms[j]] = (short)roster[i];
    }
}
/* the outfits a pair is limited to (the same as in BtlAct_CanFuse and BtlAct_QueueFusion) */
static int fb_costumes_ok(int s, int sk, int c, int ck) {
    return (!(s >= 451 && s <= 461) || (sk == 4 && ck == 4)) && (!(s == 81 || s == 243) || (sk == 3 && ck == 2)) &&
           (!(s == 74 || s == 193) || (sk == 2 && ck == 3)) && !((s == 122 || s == 240 || s == 236 || s == 38) && sk == 2) &&
           !((c == 122 || c == 240 || c == 236 || c == 38) && ck == 2) && !((s == 359 && sk >= 2) || (c == 359 && ck >= 2)) &&
           !(((s == 426 || s == 355 || s == 357) && sk >= 4) || ((c == 426 || c == 355 || c == 357) && ck >= 4));
}
/* (it opens the file of the model: asked once per outfit) */
static int fb_ok(int chara, int k) {
    static unsigned char known[MS_CHARACTERS], ok[MS_CHARACTERS];
    if (chara < 0 || chara >= MS_CHARACTERS || k < 0 || k > 7) return 0;
    if (!(known[chara] >> k & 1)) { known[chara] |= 1 << k; if (Port_ModSelectCostumeOk(chara, k)) ok[chara] |= 1 << k; }
    return ok[chara] >> k & 1;
}
static int fb_all(int chara) {
    int k, m = 0;
    for (k = 0; k < 8; k++) if (fb_ok(chara, k)) m |= 1 << k;
    return m;
}
/* The rows of a fighter of the roster: up to max; returns how many. A mask has bit 8 when it is every outfit he has. */
int Port_FusionBook(const int *roster, int count, int root, MsFusion *out, int max) {
    int forms[MS_FORMS + 1], nf, f, k, j, c, i, t, n = 0;
    unsigned char p[256];
    if (root < 0 || root >= MS_CHARACTERS || Port_IsBeta25()) return 0;
    fb_index(roster, count);
    forms[0] = root; nf = 1 + Port_Beta8FormList(root, forms + 1, MS_FORMS);
    for (k = 0; k < 8; k++) {
        MsFusion now[MS_FUSIONS]; int nn = 0;
        if (!fb_ok(root, k)) continue;
        for (f = 0; f < nf; f++) {
            int s = forms[f], sk = k;
            if (s < 0 || s >= MS_CHARACTERS || (f && s == root)) continue;
            if (f) { if (!Port_Beta8FormAllowed(root, k, s)) continue; sk = Port_Beta8TransformCostume(root, k, s); }
            if (sk < 0 || sk > 7 || !Port_FusionParams(s, sk, p)) continue;
            for (j = 0; j < 3; j++) {
                int res = p[0xB4 + j], seq = p[0xB1 + j], tok[8], nt = 0;
                if (res == 255 || (seq != 1 && seq != 2)) continue;
                for (t = 0; res != 254 && t < 4; t++) if (p[0xBA + 4 * j + t] != 255) {
                    int v = Port_FusionPartnerToken(s, p[0xBA + 4 * j + t]), a = v >= 0 ? Port_Beta8FusionPartnerAlias(v) : -1;
                    if (v >= 0) tok[nt++] = v;
                    if (a >= 0) tok[nt++] = a;
                }
                for (c = 0; c < MS_CHARACTERS; c++) {
                    int raw = 0, ck, pr = sFbRoot[c], many;
                    if (pr < 0 || pr == root) continue;
                    for (t = 0; t < nt; t++) if (tok[t] == c) raw = 1;
                    many = res != 254 && Port_Beta8FusionPartnerMatches(s, c);
                    for (ck = 0; ck < 8; ck++) {
                        int o = -1, r = Port_R135Fusion(s, sk, c, ck, seq, &o), rr;
                        if (r < 0) {
                            if (res == 254 || (!raw && !(many && fb_costumes_ok(s, sk, c, ck)))) continue;
                            r = Port_Beta8FusionResult(s, sk, c, ck, res); o = -1;
                        }
                        if (o < 0 && !r142_fusion_ok(s, sk, c, ck, res)) continue; /* round 142 */
                        if (r < 0 || r >= MS_CHARACTERS || !fb_ok(c, ck) || !fb_ok(r, o < 0 ? 0 : o)) continue;
                        rr = r135_card(r) ? r135_card(r)->owner : sFbRoot[r] >= 0 ? sFbRoot[r] : r;
                        for (i = 0; i < nn; i++) if (now[i].seq == seq && now[i].partner == pr && now[i].root == rr && now[i].outfit == o) break;
                        if (i == nn) {
                            if (nn == MS_FUSIONS) continue;
                            nn++; now[i].seq = seq; now[i].partner = pr; now[i].root = rr; now[i].outfit = o;
                            now[i].result = r; now[i].from = s; now[i].with = c; now[i].mine = 1 << k; now[i].his = 0;
                        }
                        if (c == pr) now[i].with = pr;
                        now[i].his |= 1 << ck;
                    }
                }
            }
        }
        for (i = 0; i < nn; i++) { /* the same with another outfit of his: one row */
            for (t = 0; t < n; t++) if (out[t].seq == now[i].seq && out[t].partner == now[i].partner && out[t].root == now[i].root &&
                                        out[t].outfit == now[i].outfit && out[t].his == now[i].his && out[t].from == now[i].from) break;
            if (t < n) out[t].mine |= 1 << k;
            else if (n < max) out[n++] = now[i];
        }
    }
    for (i = 0; i < n; i++) {
        if (out[i].mine == fb_all(root)) out[i].mine |= 256;
        if ((out[i].his & fb_all(out[i].partner)) == fb_all(out[i].partner)) out[i].his |= 256;
    }
    return n;
}
#endif
