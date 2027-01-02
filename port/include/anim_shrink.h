/*
 * anim_shrink.h -- Round 143: a decoded motion larger than the game's 48 KiB layer, made to fit by leaving out keys in
 * between (the sampler interpolates; the first and the last key of every track stay). Little endian, integers only.
 * Layout: u8, u8 events, u16 length, u16, u16 track[71] (offset / 4), then 16 bytes an event (u16 shape at +10, offset
 * / 4); a track: u16 flags (bit 0 rotation only), u16 count, then count * 8 rotations and count * 2 frames, or count *
 * 24 keys. Returns the new size, 0 if it cannot be done. Tested in port/tests/r143/test_r143.c.
 */
#ifndef ANIM_SHRINK_H
#define ANIM_SHRINK_H

#define ANIM_SHRINK_MAX    0x20000
#define ANIM_SHRINK_TRACKS 71

static inline unsigned as_u16(const unsigned char *p) { return (unsigned)p[0] | (unsigned)p[1] << 8; }
static inline void as_w16(unsigned char *p, unsigned v) { p[0] = (unsigned char)v; p[1] = (unsigned char)(v >> 8); }
static inline void as_copy(unsigned char *d, const unsigned char *s, unsigned n) { while (n--) *d++ = *s++; }
static inline int as_keep(unsigned j, unsigned n, unsigned step) { return n <= 4 || j == 0 || j == n - 1 || j % step == 0; }

/* map: ANIM_SHRINK_MAX / 4 entries of work space */
static inline unsigned anim_shrink(const unsigned char *src, unsigned size, unsigned char *dst, unsigned cap, unsigned short *map) {
    unsigned step, i, p, out, n, kept, bytes, rot, j, off, ev;
    if (size < 0x94 || size > ANIM_SHRINK_MAX || (size & 3)) return 0;
    ev = src[1];
    if (0x94 + ev * 16 > size) return 0;
    for (step = 2; step <= 8; step++) {
        for (i = 0; i < size / 4; i++) map[i] = 0;
        for (i = 0; i < ANIM_SHRINK_TRACKS; i++) { /* 1: a track begins here */
            off = as_u16(src + 6 + i * 2) * 4;
            if (!off) continue;
            if (off < 0x94 + ev * 16 || off > size - 4) return 0;
            n = as_u16(src + off + 2); rot = src[off] & 1u;
            if (!n || 4 + n * (rot ? 10u : 24u) > size - off) return 0;
            map[off / 4] = 1;
        }
        for (p = out = 0; p < size; ) {
            if (!map[p / 4]) {
                if (out + 4 > cap) break;
                map[p / 4] = (unsigned short)(out / 4);
                as_copy(dst + out, src + p, 4); p += 4; out += 4;
                continue;
            }
            n = as_u16(src + p + 2); rot = src[p] & 1u;
            for (j = kept = 0; j < n; j++) kept += as_keep(j, n, step) ? 1u : 0u;
            bytes = (4 + kept * (rot ? 10u : 24u) + 3) & ~3u;
            if (out + bytes > cap) break;
            map[p / 4] = (unsigned short)(out / 4);
            as_copy(dst + out, src + p, 4); as_w16(dst + out + 2, kept);
            for (j = i = 0; j < n; j++) {
                if (!as_keep(j, n, step)) continue;
                if (rot) { as_copy(dst + out + 4 + i * 8, src + p + 4 + j * 8, 8); as_copy(dst + out + 4 + kept * 8 + i * 2, src + p + 4 + n * 8 + j * 2, 2); }
                else as_copy(dst + out + 4 + i * 24, src + p + 4 + j * 24, 24);
                i++;
            }
            bytes = 4 + n * (rot ? 10u : 24u);
            out += (4 + kept * (rot ? 10u : 24u) + 3) & ~3u;
            for (j = 4; j < ((bytes + 3) & ~3u); j += 4) if (p + j < size && map[(p + j) / 4] == 1) return 0; /* tracks over each other */
            p += (bytes + 3) & ~3u;
        }
        if (p < size) continue; /* it did not fit: fewer keys */
        for (i = 0; i < ANIM_SHRINK_TRACKS; i++) { off = as_u16(src + 6 + i * 2); if (off) as_w16(dst + 6 + i * 2, map[off]); }
        for (i = 0; i < ev; i++) { off = as_u16(src + 0x94 + i * 16 + 10); if (off && off < size / 4) as_w16(dst + 0x94 + i * 16 + 10, map[off]); }
        return out;
    }
    return 0;
}
#endif
