"""Turns a stage of Budokai Tenkaichi 2 into one this game can load.

The two games share the stage model format but for the tree that decides what is in view: BT2's cells have four
children and no height, BT3's have eight. All parts go into one cell here; each is still tested by itself.
Fog, haze and the like come from the BT3 stage of the same number, which BT2's stage names.
"""
import struct

FIELDS, TREE = 0x60, 0x50
MODEL, SETTINGS, OWN = 0, 1, (5, 6, 9, 10, 12)  # OWN: sky and surface textures, the same in both games
NOT_KEPT = (2, 3, 4, 8, 16)  # the BT3 stage's camera cuts, moving objects and lamps


def sections(pack):
    count = struct.unpack_from("<I", pack)[0]
    at = struct.unpack_from(f"<{count + 1}I", pack, 4)
    return [bytearray(pack[at[i]:at[i + 1]]) for i in range(count)]


def join(parts):
    start = (4 * (len(parts) + 2) + 63) // 64 * 64
    head, body = [len(parts), start], b""
    for part in parts:
        body += bytes(part) + bytes(-len(part) % 64)
        head.append(start + len(body))
    return struct.pack(f"<{len(head)}I", *head).ljust(start, b"\0") + body


def model(data):
    word = lambda at: struct.unpack_from("<I", data, at * 4)[0]
    assert word(0) == 0x11, "not a BT2 stage model"
    parts, todo = [], [word(TREE // 4)]
    while todo:
        cell = todo.pop()  # parent, 4 children, seen, x, z, depth, count, parts
        parts += [word(word(cell + 10) + i) for i in range(word(cell + 9))]
        todo += [c for c in struct.unpack_from("<4I", data, cell * 4 + 4) if c]
    data = data + bytes(-len(data) % 16)
    root = len(data) // 4
    data += struct.pack("<10I3f3I", 0, *[0] * 8, 0, 0, 0, 0, 0, len(parts), root + 16)
    data += struct.pack(f"<{len(parts)}I", *parts)
    struct.pack_into("<I", data, 0, 0x12)
    struct.pack_into("<I", data, TREE, root)
    return data


def number(pack):
    """The BT3 stage it takes its settings from."""
    return struct.unpack_from("<H", sections(pack)[SETTINGS], 0x16)[0]


def convert(pack, like):
    ours, out = sections(pack), sections(like)
    out[MODEL] = model(ours[MODEL])
    for i in OWN:
        out[i] = ours[i]
    for i in NOT_KEPT:
        out[i] = b""
    settings = out[SETTINGS]
    struct.pack_into("<I", settings, 0x08, 0)  # no breakable objects
    light = list(struct.unpack_from("<8f", ours[SETTINGS], 0x30))
    for i in (1, 2, 5, 6):
        light[i] = -light[i]  # this game turns y and z round when it loads the file
    struct.pack_into("<8f", settings, struct.unpack_from("<I", settings, 0x1C)[0], *light)
    return join(out)
