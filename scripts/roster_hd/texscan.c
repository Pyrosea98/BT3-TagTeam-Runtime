/* texscan (scripts/roster_hd): finds the texture files inside the game's archives, uploads each texture into the port's own GS
   emulation (gs_core.c) the way ObjDraw_UploadTextures does, and prints the PCSX2 name TexPack_Lookup would
   compute for it. With -o <dir> -k <known names file>, writes the textures whose names are not known as PNG.
   usage: texscan [-o dir] [-k known.txt] [-l list.txt] files... (or "-" to read file paths from stdin) */
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#define XXH_INLINE_ALL
#include "xxhash.h"
#include "gs_core.c" /* static parts: tables_init */

static const char *sOut;
static int sForceA = -1, sProbe;
static char **sKnown;
static size_t sKnownN;
static long sTotal, sWritten, sKnownHit;

static int cmp(const void *a, const void *b) { return strcmp(*(char *const *)a, *(char *const *)b); }
static int known(const char *n) {
    return sKnownN && bsearch(&n, sKnown, sKnownN, sizeof(char *), cmp) != NULL;
}


static char **sPixSet; static size_t sPixSetN;
static int cmp16(const void *a, const void *b) { return strncmp(*(char *const *)a, *(char *const *)b, 16); }
static int pix_known(const char *n) { return sPixSetN && bsearch(&n, sPixSet, sPixSetN, sizeof(char *), cmp16) != NULL; }
static char **sSeen; static size_t sSeenN, sSeenCap;
static int seen_add(const char *n) { /* linear-probe hash set of written names */
    size_t h = 1469598103u, k;
    for (k = 0; n[k]; k++) h = (h ^ (unsigned char)n[k]) * 1099511628211u;
    if (sSeenCap == 0) { sSeenCap = 1 << 20; sSeen = calloc(sSeenCap, sizeof(char *)); }
    for (k = h & (sSeenCap - 1); sSeen[k]; k = (k + 1) & (sSeenCap - 1)) if (!strcmp(sSeen[k], n)) return 0;
    sSeen[k] = strdup(n); sSeenN++;
    return 1;
}

static uint32_t crc_tab[256];
static uint32_t crc32_of(uint32_t c, const uint8_t *p, size_t n) {
    size_t i;
    if (!crc_tab[1]) for (i = 0; i < 256; i++) { uint32_t v = (uint32_t)i; int k; for (k = 0; k < 8; k++) v = v & 1 ? 0xEDB88320u ^ v >> 1 : v >> 1; crc_tab[i] = v; }
    c = ~c;
    for (i = 0; i < n; i++) c = crc_tab[(c ^ p[i]) & 255] ^ c >> 8;
    return ~c;
}
static void be32(uint8_t *p, uint32_t v) { p[0] = (uint8_t)(v >> 24); p[1] = (uint8_t)(v >> 16); p[2] = (uint8_t)(v >> 8); p[3] = (uint8_t)v; }
static void chunk(FILE *f, const char *t, const uint8_t *d, size_t n) {
    uint8_t b[4];
    uint32_t c = crc32_of(crc32_of(0, (const uint8_t *)t, 4), d, n);
    be32(b, (uint32_t)n); fwrite(b, 1, 4, f); fwrite(t, 1, 4, f); if (n) fwrite(d, 1, n, f); be32(b, c); fwrite(b, 1, 4, f);
}
static void png_write(const char *path, const uint32_t *px, uint32_t w, uint32_t h) {
    FILE *f = fopen(path, "wb");
    size_t rawn = (size_t)(w * 4 + 1) * h, blocks = (rawn + 65534) / 65535, zn = 2 + rawn + blocks * 5 + 4, i, o = 0;
    uint8_t *raw, *z, hdr[13];
    uint32_t y, a = 1, b = 0;
    if (!f) return;
    raw = malloc(rawn);
    z = malloc(zn);
    for (y = 0; y < h; y++) { raw[y * (w * 4 + 1)] = 0; memcpy(raw + y * (w * 4 + 1) + 1, px + y * w, w * 4); }
    z[o++] = 0x78; z[o++] = 0x01;
    for (i = 0; i < rawn; i += 65535) {
        size_t n = rawn - i < 65535 ? rawn - i : 65535;
        z[o++] = i + n == rawn; z[o++] = (uint8_t)n; z[o++] = (uint8_t)(n >> 8); z[o++] = (uint8_t)~n; z[o++] = (uint8_t)(~n >> 8);
        memcpy(z + o, raw + i, n); o += n;
    }
    for (i = 0; i < rawn; i++) { a = (a + raw[i]) % 65521; b = (b + a) % 65521; }
    be32(z + o, b << 16 | a); o += 4;
    fwrite("\x89PNG\r\n\x1a\n", 1, 8, f);
    be32(hdr, w); be32(hdr + 4, h); hdr[8] = 8; hdr[9] = 6; hdr[10] = hdr[11] = hdr[12] = 0;
    chunk(f, "IHDR", hdr, 13);
    chunk(f, "IDAT", z, o);
    chunk(f, "IEND", hdr, 0);
    fclose(f);
    free(raw);
    free(z);
}

/* the same as TexPack_Lookup (gs_texpack.c), the name only; tcc given */
static int tex_name(char *out, uint32_t tbp, uint32_t tbw, uint32_t psm, uint32_t tw, uint32_t th, uint32_t tcc, uint32_t cbp,
                    uint32_t cpsm) {
    uint32_t bw, bh, x, y, i, lo = 255, hi = 0, bits, wl = 0, hl = 0;
    XXH3_state_t st;
    uint64_t tex;
    if (psm == 0x13) { bw = 16; bh = 16; } else if (psm == 0x14) { bw = 32; bh = 16; } else if (psm == 0x00) { bw = 8; bh = 8; } else return 0;
    if (tw < bw || th < bh) return 0;
    XXH3_64bits_reset(&st);
    for (y = 0; y < th; y += bh) {
        for (x = 0; x < tw; x += bw) {
            const uint8_t *p = Gs_BlockPtr(tbp, tbw, psm, x, y);
            XXH3_64bits_update(&st, p, 256);
            if (psm == 0x13) {
                for (i = 0; i < 256; i++) { if (p[i] < lo) lo = p[i]; if (p[i] > hi) hi = p[i]; }
            } else if (psm == 0x14) {
                for (i = 0; i < 256; i++) {
                    uint32_t a = p[i] & 15, b = p[i] >> 4;
                    if (a < lo) lo = a; if (b < lo) lo = b; if (a > hi) hi = a; if (b > hi) hi = b;
                }
            }
        }
    }
    tex = XXH3_64bits_digest(&st);
    while ((1u << wl) < tw) wl++;
    while ((1u << hl) < th) hl++;
    bits = psm | wl << 6 | hl << 10 | (tcc & 1) << 14;
    if (psm == 0) { sprintf(out, "%016llx-%08x", (unsigned long long)tex, bits); return 1; }
    if (cpsm != 0) return 0;
    {
        uint32_t clut[256], count = psm == 0x13 ? 256 : 16;
        for (i = 0; i < count; i++) {
            uint32_t k = psm == 0x13 ? ((i & 0xE7) | ((i & 8) << 1) | ((i & 0x10) >> 1)) : i;
            clut[i] = psm == 0x13 ? Gs_VramRead(cbp, 1, cpsm, k & 15, k >> 4) : Gs_VramRead(cbp, 1, cpsm, i & 7, i >> 3);
            if (sForceA >= 0) clut[i] = (clut[i] & 0xFFFFFF) | (uint32_t)sForceA << 24;
        }
        sprintf(out, "%016llx-%016llx-%08x", (unsigned long long)tex, (unsigned long long)XXH3_64bits(&clut[lo], (hi - lo + 1) * 4), bits);
    }
    return 1;
}

static void decode(uint32_t *px, uint32_t tbp, uint32_t tbw, uint32_t psm, uint32_t tw, uint32_t th, uint32_t cbp, uint32_t cpsm) {
    uint32_t x, y;
    if (psm == 0x13 || psm == 0x14) {
        uint32_t palette[256], entries = psm == 0x13 ? 256 : 16, index;
        for (index = 0; index < entries; ++index) {
            unsigned n = psm == 0x13 ? (index & 0xe7) | ((index & 8) << 1) | ((index & 16) >> 1) : index;
            unsigned col = psm == 0x13 ? n & 15 : n & 7, row = psm == 0x13 ? n >> 4 : n >> 3;
            palette[index] = Gs_Expand(Gs_VramRead(cbp, 1, cpsm, col, row), cpsm);
        }
        for (y = 0; y < th; y++) for (x = 0; x < tw; x++) px[y * tw + x] = palette[Gs_VramRead(tbp, tbw, psm, x, y)];
    } else {
        for (y = 0; y < th; y++) for (x = 0; x < tw; x++) px[y * tw + x] = Gs_Expand(Gs_VramRead(tbp, tbw, psm, x, y), psm);
    }
}

static void upload(const uint8_t *data, uint32_t size, uint32_t bp, uint32_t blt) {
    uint32_t pos = 0, words = size / 4, code, cmd, n;
    Gs_RegWrite(0x50, ((uint64_t)bp << 32) | ((uint64_t)blt << 48));
    /* the packet is a VIF stream: NOPs and DIRECT / DIRECTHL blocks of GIF data */
    while (pos < words) {
        memcpy(&code, data + pos * 4, 4);
        cmd = code >> 24 & 0x7F;
        pos++;
        if (cmd == 0x50 || cmd == 0x51) {
            n = code & 0xFFFF;
            if (n == 0) n = 65536;
            pos = (pos + 3) & ~3u;
            if (pos + n * 4 > words) n = (words - pos) / 4;
            Gs_Gif(data + pos * 4, n);
            pos += n * 4;
        } else if (cmd == 0x20) {
            pos++; /* STMASK: one data word */
        } else if (cmd == 0x30 || cmd == 0x31) {
            pos += 4; /* STROW / STCOL */
        }
    }
}

#define TBP 0x2000
#define CBP 0x3800
static void texfile(const uint8_t *b, uint32_t n, const char *where) {
    uint32_t cnt, eo, i;
    if (n < 0x20) return;
    memcpy(&cnt, b, 4); memcpy(&eo, b + 4, 4);
    if (cnt < 1 || cnt > 256 || eo < 4 || (uint64_t)eo * 4 + cnt * 0x40 > n) return;
    for (i = 0; i < cnt; i++) { /* every entry valid, or this is not a texture file */
        const uint8_t *e = b + eo * 4 + i * 0x40;
        uint32_t po, ps; uint64_t t0; uint32_t psm, tw, th;
        memcpy(&po, e, 4); memcpy(&ps, e + 8, 4); memcpy(&t0, e + 0x30, 8);
        psm = t0 >> 20 & 63; tw = t0 >> 26 & 15; th = t0 >> 30 & 15;
        if (po == 0 || (uint64_t)po * 4 + ps > n || ps == 0 || ps % 16 || tw > 10 || th > 10) return;
        if (psm != 0 && psm != 1 && psm != 2 && psm != 0x13 && psm != 0x14) return;
    }
    for (i = 0; i < cnt; i++) {
        const uint8_t *e = b + eo * 4 + i * 0x40;
        uint32_t po, co, ps, cs, pb, cb, psm, tbw, tw, th, tcc, cpsm;
        uint64_t t0;
        char name[64];
        memcpy(&po, e, 4); memcpy(&co, e + 4, 4); memcpy(&ps, e + 8, 4); memcpy(&cs, e + 12, 4);
        memcpy(&pb, e + 0x18, 4); memcpy(&cb, e + 0x1C, 4); memcpy(&t0, e + 0x30, 8);
        psm = t0 >> 20 & 63; tbw = t0 >> 14 & 63; tw = 1u << (t0 >> 26 & 15); th = 1u << (t0 >> 30 & 15);
        tcc = t0 >> 34 & 1; cpsm = t0 >> 51 & 15;
        if (tbw == 0) tbw = (tw + 63) / 64; /* the files leave it 0: the draw packets give the width */
        if (psm != 0 && psm != 0x13 && psm != 0x14) continue;
        if ((psm == 0x13 || psm == 0x14) && (co == 0 || (uint64_t)co * 4 + cs > n || cs < 16)) continue;
        upload(b + po * 4, ps, TBP, pb);
        if (psm != 0) upload(b + co * 4, cs, CBP, cb);
        {
            /* 1: the pack has it by its exact name (either TCC) */
            int covered = 0, A, tt;
            sTotal++;
            for (tt = 0; tt < 2 && !covered; tt++) if (tex_name(name, TBP, tbw, psm, tw, th, tt, CBP, cpsm) && known(name)) covered = 1;
            if (!tex_name(name, TBP, tbw, psm, tw, th, tcc, CBP, cpsm)) continue;
            /* 2: the pack has it with the palette alpha the game gives one fighter (only worth trying when the pack
               has these pixels at all) */
            if (!covered && psm != 0 && pix_known(name)) {
                for (A = 0; A < 256 && !covered; A++) for (tt = 0; tt < 2 && !covered; tt++) {
                    char nm[64];
                    sForceA = A;
                    if (tex_name(nm, TBP, tbw, psm, tw, th, tt, CBP, cpsm) && known(nm)) covered = 1;
                }
                sForceA = -1;
            }
            if (covered) { sKnownHit++; printf("K %s %s/%u %ux%u\n", name, where, i, tw, th); continue; }
            /* 3: not in the pack: named with the palette alpha cleared and TCC set (gs_texpack.c's fallback) */
            sForceA = 0;
            tex_name(name, TBP, tbw, psm, tw, th, 1, CBP, cpsm);
            sForceA = -1;
            if (known(name)) { sKnownHit++; printf("K %s %s/%u %ux%u\n", name, where, i, tw, th); continue; } /* made before */
            printf("N %s %s/%u %ux%u\n", name, where, i, tw, th);
            if (sOut && seen_add(name)) {
                char path[512];
                uint32_t *px = malloc((size_t)tw * th * 4);
                snprintf(path, sizeof(path), "%s/%s.png", sOut, name);
                decode(px, TBP, tbw, psm, tw, th, CBP, cpsm);
                png_write(path, px, tw, th);
                free(px);
                sWritten++;
            }
        }
    }
}

static void walk(const uint8_t *b, uint32_t n, const char *where, int depth) {
    uint32_t cnt, i;
    texfile(b, n, where);
    if (n < 8 || depth > 4) return;
    memcpy(&cnt, b, 4);
    if (cnt < 1 || cnt > 4096 || 4 + (uint64_t)(cnt + 1) * 4 > n) return;
    {
        const uint32_t *o = (const uint32_t *)(b + 4);
        if (o[0] < 4 + cnt * 4) return;
        for (i = 0; i < cnt; i++) if (o[i] > o[i + 1]) return;
        if (o[cnt] > n) return;
        for (i = 0; i < cnt; i++) {
            char w[512];
            if (o[i + 1] - o[i] < 0x20) continue;
            snprintf(w, sizeof(w), "%s/%u", where, i);
            walk(b + o[i], o[i + 1] - o[i], w, depth + 1);
        }
    }
}

static void scan(const char *path) {
    FILE *f = fopen(path, "rb");
    long n;
    uint8_t *b;
    if (!f) return;
    fseek(f, 0, SEEK_END); n = ftell(f); fseek(f, 0, SEEK_SET);
    b = malloc(n + 16);
    if (fread(b, 1, n, f) == (size_t)n) walk(b, (uint32_t)n, path, 0);
    fclose(f);
    free(b);
}

int main(int argc, char **argv) {
    int i;
    tables_init();
    for (i = 1; i < argc; i++) {
        if (!strcmp(argv[i], "-p")) { sProbe = 1; continue; }
        if (!strcmp(argv[i], "-o") && i + 1 < argc) { sOut = argv[++i]; continue; }
        if (!strcmp(argv[i], "-k") && i + 1 < argc) {
            FILE *f = fopen(argv[++i], "r");
            char line[128];
            size_t cap = 0;
            while (f && fgets(line, sizeof(line), f)) {
                line[strcspn(line, "\r\n.")] = 0;
                if (!line[0]) continue;
                if (sKnownN == cap) { cap = cap ? cap * 2 : 4096; sKnown = realloc(sKnown, cap * sizeof(char *)); }
                for (char *c = line; *c; c++) if (*c >= 'A' && *c <= 'F') *c += 32;
                sKnown[sKnownN++] = strdup(line);
            }
            if (f) fclose(f);
            qsort(sKnown, sKnownN, sizeof(char *), cmp);
            sPixSet = malloc(sKnownN * sizeof(char *)); memcpy(sPixSet, sKnown, sKnownN * sizeof(char *)); sPixSetN = sKnownN;
            qsort(sPixSet, sPixSetN, sizeof(char *), cmp16);
            continue;
        }
        if (!strcmp(argv[i], "-l") && i + 1 < argc) {
            FILE *l = fopen(argv[++i], "r");
            char q[1024];
            while (l && fgets(q, sizeof(q), l)) { q[strcspn(q, "\r\n")] = 0; if (q[0]) scan(q); }
            if (l) fclose(l);
            continue;
        }
        if (!strcmp(argv[i], "-")) {
            char p[1024];
            while (fgets(p, sizeof(p), stdin)) { p[strcspn(p, "\r\n")] = 0; if (p[0]) scan(p); }
            continue;
        }
        scan(argv[i]);
    }
    fprintf(stderr, "textures %ld, known %ld, written %ld\n", sTotal, sKnownHit, sWritten);
    return 0;
}
