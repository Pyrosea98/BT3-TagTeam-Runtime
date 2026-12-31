"""Re-orders the model files of BT2's scene-only characters the way this game reads them, from the user's own disc.

Both games keep the same meshes and textures; the file header and the order of the sections differ. What BT2's file has
no counterpart for (body volumes, colour and movement parameters) is taken from a fighter file of this game.
"""
import struct

import eyes

# BT2 section -> this game's section: panel face, mesh, textures, eyes, three mouth shapes
SECTIONS = {1: 1, 3: 11, 5: 12, 6: 3, 7: 4, 8: 5}
# aura of an event's model (level bits, type), as the same fighter has it in this game, the red one for Kaioken; the others keep plain Goku's
AURAS = {15416: (16, 10), 15418: (16, 10), 15422: (16, 10), 15426: (4, 8), 15446: (2, 8), 15466: (4, 8), 15474: (2, 8), 15468: (0, 2), 15434: (1, 3), 15454: (1, 3)}
SHARED = (0, 17, 18, 19, 20, 21, 22, 23, 24, 26, 27)


def sections(data):
    count = struct.unpack_from("<I", data)[0]
    at = struct.unpack_from(f"<{count + 1}I", data, 4)
    return [data[at[i] : at[i + 1]] for i in range(count)]


def mesh(old):
    head = bytearray(0x90)
    nodes, face, fade, first, count, clut, cluts, ffirst, fcount, _, _, no_alpha = struct.unpack_from("<H11B", old, 0x20)[:12]
    struct.pack_into("<4s2I", head, 0, b"pmdl", 1, nodes)
    head[0x0C:0x10] = old[0:4]  # bit 0: parts that shine (Cell's shoulders and chest)
    head[0x18:0x28] = old[0x10:0x20]
    struct.pack_into("<9B", head, 0x4C, face, fade, first, count, clut, cluts, ffirst, fcount, no_alpha)
    struct.pack_into("<I", head, 0x6C, 0x90)
    return bytes(head) + old[0x50:], first, count


def textures(old, first, count):
    """Gives each texture its own row of the alpha table, which BT2 does not have."""
    new = bytearray(old)
    entries = struct.unpack_from("<I", old, 4)[0] * 4
    for i in range(first, first + count):
        new[entries + i * 64 + 0x2C] = min(i - first, 14)
    return bytes(new)


def convert(old, fighter, number=0):
    old, new = sections(old), sections(fighter)
    out = [b""] * len(new)
    for i in SHARED:
        out[i] = new[i]
    for i, to in SECTIONS.items():
        if i < len(old):
            out[to] = old[i]
    out[2], first, count = mesh(old[2])
    out[11] = textures(out[11], first, count)
    if number in AURAS:
        out[17] = bytearray(out[17])
        struct.pack_into("<H", out[17], 0, AURAS[number][0])
        out[17][3] = AURAS[number][1]
    if number in eyes.GLANCES:
        out[12] = eyes.soften(number, out[11], out[2][0x4C], out[12])
    at = (4 + 4 * (len(out) + 1) + 63) & ~63
    table, body = [], b""
    for part in out:
        table.append(at + len(body))
        body += part + bytes(-len(part) % 64)
    table.append(at + len(body))
    return (struct.pack(f"<{len(table) + 1}I", len(out), *table)).ljust(at, b"\0") + body
