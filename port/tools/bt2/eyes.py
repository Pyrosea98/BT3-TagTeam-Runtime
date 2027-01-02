"""Softens the glances of BT2's narrated events, on the user's own model files.

BT2 has one picture for a glance, with the eyes far to the side, and jumps to it. This adds a few pictures between the
straight eyes and a small glance, made from the model's own face, so the game can let the eyes glide there and back.
The eye table's spare header words say where they are: [4] their first number, [5] how many, [6] the picture they
stand for.
"""
import struct

STEPS = 4
# model file: how far a glance goes (x, y), radius (x, y) and middle of both irises, in the face picture's pixels
GLANCES = {
    15418: ((-4, 0), (5.6, 5.6), (46.5, 62.3), (82.5, 62.3)),
    15422: ((4, 0), (6.4, 6.4), (43, 60.5), (84.5, 60.5)),
    15426: ((-4, 0), (4.8, 4.8), (42.3, 59.5), (85.3, 59.5)),
    15474: ((6, 5), (9.9, 9.9), (84, 119), (172, 119)),
    15432: ((0, 4), (3.6, 4.5), (45, 61), (82.5, 61)),
    15458: ((0, 8), (3.6, 9), (45, 121), (82.5, 121)),
    15472: ((0, 4), (3.6, 4.5), (45, 60), (82.5, 60)),
}
BLOCKS32 = [0, 1, 4, 5, 16, 17, 20, 21, 2, 3, 6, 7, 18, 19, 22, 23, 8, 9, 12, 13, 24, 25, 28, 29, 10, 11, 14, 15, 26, 27, 30, 31]
BLOCKS4 = [0, 2, 8, 10, 1, 3, 9, 11, 4, 6, 12, 14, 5, 7, 13, 15, 16, 18, 24, 26, 17, 19, 25, 27, 20, 22, 28, 30, 21, 23, 29, 31]
COLUMN = [0, 1, 4, 5, 8, 9, 12, 13]


def places(width, height, size, row):
    """Where each pixel of a 16 colour picture is in its data: byte and shift. The data goes in as 32 bit pixels."""
    back = {}
    for at in range(size // 4):
        x, y = at % row, at // row
        block = (y // 32 * (row // 64) + x // 64) * 32 + BLOCKS32[y % 32 // 8 * 8 + x % 64 // 8]
        back[block * 64 + y % 8 // 2 * 16 + COLUMN[x % 8] + (y % 2) * 2] = at
    out = {}
    for y in range(height):
        for x in range(width):
            block = (y // 128 * max(1, width // 128) + x // 128) * 32 + BLOCKS4[y % 128 // 16 * 4 + x % 128 // 32]
            line, column = y % 4, y % 16 // 4
            turn = 4 if ((line + 2) // 4 ^ column) & 1 else 0
            word = column * 16 + COLUMN[(x + turn) % 8] + (line % 2) * 2
            out[x, y] = back[block * 64 + word] * 4 + x % 32 // 8, 4 if line >= 2 else 0
    return out


def soften(n, tex, face, eyes):
    """The eye table with the pictures of a small glance added; tex, face: the model's textures and its face's number."""
    move, radius, *middles = GLANCES[n]
    count, table = struct.unpack_from("<2I", tex)
    record = tex[table * 4 + face * 64 :][:64]
    pix, clut, pix_size, clut_size = struct.unpack_from("<4I", record)
    size, row = pix_size - 0x80, struct.unpack_from("<I", record, 0x18)[0] * 64
    flags = struct.unpack_from("<Q", record, 0x30)[0]
    width, height = 1 << (flags >> 26 & 15), 1 << (flags >> 30 & 15)
    assert flags >> 20 & 63 == 0x14
    data, colours = tex[pix * 4 :][:pix_size], tex[clut * 4 :][:clut_size]
    at = places(width, height, size, row)
    old = {p: data[0x60 + b] >> s & 15 for p, (b, s) in at.items()}
    bright = [min(colours[0x60 + i * 4 :][:3]) for i in range(16)]
    pictures = []
    whites, spots = set(), []
    for cx, cy in middles:
        # the white of this eye, then the lid above it as a straight line; what is below it at the iris is the iris
        reach = radius[0] * 4.5
        white = {p for p, c in old.items() if bright[c] > 200 and abs(p[0] - cx) < reach and abs(p[1] - cy) < radius[1] * 3}
        tops = {}
        for x, y in white:
            tops[x] = min(tops.get(x, 9999), y)
        side = [(x, y) for x, y in tops.items() if abs(x - cx) > radius[0] + 1 and (x < cx) == (cx < width / 2)]
        mx, my = sum(x for x, _ in side) / len(side), sum(y for _, y in side) / len(side)
        slope = sum((x - mx) * (y - my) for x, y in side) / sum((x - mx) ** 2 for x, _ in side)
        inside = lambda x, y, grow, cx, cy: ((x - cx) / (radius[0] + grow)) ** 2 + ((y - cy) / (radius[1] + grow * radius[1] / radius[0])) ** 2 <= 1
        iris = {p for p in old if p not in white and inside(*p, max(1, radius[0] / 4), cx, cy) and p[1] >= my + slope * (p[0] - mx)}
        whites |= white
        spots.append((cx, cy, white, iris))
    paper = max(range(16), key=lambda c: sum(old[p] == c for p in whites))
    for step in range(1, STEPS + 1):
        new = dict(old)
        dx, dy = (round(m * step / STEPS) for m in move)
        for cx, cy, white, iris in spots:
            # the lid hides the top of the iris, so it is drawn whole: every ring in the colour most of it has
            far = lambda p: (((p[0] - cx) / radius[0]) ** 2 + ((p[1] - cy) / radius[1]) ** 2) ** 0.5 * radius[0]
            rings = {}
            for p in iris:
                rings.setdefault(int(far(p)), []).append(old[p])
            rings = {k: max(sorted(set(v)), key=v.count) for k, v in rings.items()}
            whole = {p: rings[min(rings, key=lambda k: abs(k - int(far(p))))] for p in old if far(p) <= radius[0]}
            for x, y in white | iris:
                if (x - dx, y - dy) in whole:
                    new[x, y] = whole[x - dx, y - dy]
                elif (x, y) in iris:
                    new[x, y] = paper
        body = bytearray(data)
        for p, (b, s) in at.items():
            body[0x60 + b] = body[0x60 + b] & ~(15 << s) | new[p] << s
        pictures.append(bytes(body))
    have = struct.unpack_from("<I", eyes)[0]
    grown = 64 * STEPS
    head = bytearray(eyes[: 32 + 64 * have])
    for i in range(have):
        for k in (0, 4):
            struct.pack_into("<I", head, 32 + 64 * i + k, struct.unpack_from("<I", head, 32 + 64 * i + k)[0] + grown // 4)
    body = eyes[32 + 64 * have :]
    body += bytes(-(len(head) + grown + len(body)) % 16)
    start = (len(head) + grown + len(body)) // 4
    for i, picture in enumerate(pictures):
        entry = bytearray(head[32:96])
        struct.pack_into("<4I", entry, 0, start + i * pix_size // 4, start + STEPS * pix_size // 4, pix_size, clut_size)
        head += entry
        body += picture
    struct.pack_into("<I", head, 0, have + STEPS)
    struct.pack_into("<3I", head, 16, have + 1, STEPS, 1)
    return bytes(head) + body + colours
