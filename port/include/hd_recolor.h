/* Round 95: HD for a texture's other palettes. AutoHD upscales one palette of an image (r84: the others are not
   dumped again, so a costume of another colour stayed SD). With the SD pixels of the new palette (B) and the HD file
   of another palette (A) of the same image, each SD colour of B is a group of palette indices; the HD pixels over
   that group, averaged, are A's colour there. The HD of B is A's HD moved by (B - meanA): the shading and the edges
   of the upscale stay, the colour is B's. Pure (no SDL, no allocation besides the caller's), for the unit test. */
#ifndef HD_RECOLOR_H
#define HD_RECOLOR_H
#include <stdint.h>

#define HD_RECOLOR_MAX_COLOURS 256

static inline int hd_rc_clamp(int v) { return v < 0 ? 0 : v > 255 ? 255 : v; }

/* sd: sw x sh RGBA (B's own pixels), hd: (sw*k) x (sh*k) RGBA (A's HD), out: the same size as hd, grp: sw*sh bytes.
   Returns the number of colour groups, or -1 (sizes, more than 256 colours: not a palette image). */
static inline int hd_recolor(const uint32_t *sd, int sw, int sh, const uint32_t *hd, int k, uint32_t *out, uint8_t *grp) {
    uint32_t key[HD_RECOLOR_MAX_COLOURS];
    int64_t sum[HD_RECOLOR_MAX_COLOURS][4];
    int64_t cnt[HD_RECOLOR_MAX_COLOURS];
    int n = 0, x, y, g, c, hw;
    if (!sd || !hd || !out || !grp || sw < 1 || sh < 1 || k < 1 || k > 16) return -1;
    hw = sw * k;
    for (y = 0; y < sh; y++) for (x = 0; x < sw; x++) {
        uint32_t v = sd[y * sw + x];
        for (g = 0; g < n; g++) if (key[g] == v) break;
        if (g == n) {
            if (n >= HD_RECOLOR_MAX_COLOURS) return -1;
            key[n] = v; sum[n][0] = sum[n][1] = sum[n][2] = sum[n][3] = 0; cnt[n] = 0; n++;
        }
        grp[y * sw + x] = (uint8_t)g;
        { int yy, xx;
          for (yy = 0; yy < k; yy++) for (xx = 0; xx < k; xx++) {
              uint32_t h = hd[(y * k + yy) * hw + x * k + xx];
              for (c = 0; c < 4; c++) sum[g][c] += (h >> (8 * c)) & 0xFF;
              cnt[g]++;
          } }
    }
    for (y = 0; y < sh * k; y++) for (x = 0; x < hw; x++) {
        uint32_t v = sd[(y / k) * sw + x / k], h = hd[y * hw + x], o = 0;
        g = grp[(y / k) * sw + x / k];
        for (c = 0; c < 4; c++) {
            int mean = cnt[g] ? (int)(sum[g][c] / cnt[g]) : 0;
            int b = (int)((v >> (8 * c)) & 0xFF), hv = (int)((h >> (8 * c)) & 0xFF);
            o |= (uint32_t)hd_rc_clamp(b + (hv - mean)) << (8 * c);
        }
        out[y * hw + x] = o;
    }
    return n;
}
#endif
