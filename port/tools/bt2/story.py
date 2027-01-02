"""Copies BT2's story files (scenes, text, voices) from the user's own disc image into the game's data folder, unchanged.
usage: python tools/story.py <bt2.iso> <gamedata folder> [first scene file] [how many]   (default: every story scene)"""
import pathlib, struct, sys
from disc import Disc
import cast, scripts, stage

VOICE_EN = 5110  # the English voice of a line = the Japanese one's file number + this
SCENE_ONLY = 15490, 15492, 15502, 15504, 15506, 15508, 15510, 15837  # characters who only appear in scenes
# outfits this game's disc does not have (bt2_story.c, kOwnBody): BT2's model file -> the fighter and
# the costume it stands in for: that file also holds the techniques, which must be the ones its motions are for
OWN_BODIES = {44302: (25, 3), 44517: (39, 1), 44526: (40, 1), 44562: (102, 1)}
EVENTS = 654  # the narrated events, 654 to 663
OWN_STAGES = *range(2467, 2473), *range(2475, 2486), 2498, 2501, 2502, 2504, 2505  # the places of the scenes
OWN_STAGE = 59970  # the first of them converted (engine/src/battle/battle_load.c, BT2_OWN_STAGE)
FIRST, COUNT = 33, 621  # three scene files per story part: the map (not used here), before the fight, after it


def team(archive, n):
    """The fighters BT2 gives the player for a part (command 1009): those its map script names, then those its scene adds."""
    mates = []
    for data in (archive[n], archive[n + 1]):
        if data[:4] == b"GSCF":
            for code in scripts.load(data)[0].values():
                mates += [ops[0] for kind, command, ops, _ in code if kind == "cmd" and command == 1009 and ops[0] not in mates]
    return mates[:7]


def event(archive, n):
    """The narrated event of a part (command 1003 of its map script): kind (1 = before the after-fight scene, 2 = behind it), file."""
    if archive[n][:4] == b"GSCF":
        for code in scripts.load(archive[n])[0].values():
            for kind, command, ops, _ in code:
                if kind == "cmd" and command == 1003:
                    return ops[0], ops[1]
    return 0, -1


def spots(stage):
    """The 32 numbered spots of a BT2 stage where scenes put characters: x, z and the point looked at (x, z)."""
    at = struct.unpack_from("<I", stage, 8)[0] + 0xD0
    return b"".join(stage[at + 32 * i + k : at + 32 * i + k + 4] for i in range(32) for k in (0, 8, 16, 24))


def main():
    disc = Disc(sys.argv[1])
    archive, second = disc.archive("DATA/ZS2US_1.AFS"), disc.archive("DATA/ZS2US_2.AFS")
    file = lambda n: archive[n] if n < len(archive) else second[n - len(archive)]
    out = pathlib.Path(sys.argv[2]) / "mods/pzs3us2"
    first = int(sys.argv[3]) if len(sys.argv) > 3 else FIRST
    count = int(sys.argv[4]) if len(sys.argv) > 4 else COUNT
    files, teams, stages, models, places = set(), {}, set(), set(), set()
    events = range(EVENTS, EVENTS + 10) if len(sys.argv) < 4 else ()
    for n in (*range(first, first + count), *events):
        data = archive[n]
        if n < EVENTS and (n - FIRST) % 3 == 0:
            teams[n] = team(archive, n)
            continue
        if data[:4] != b"GSCF":
            continue
        files.add(n)
        for code in scripts.load(data)[0].values():
            for kind, command, ops, options in code:
                if kind == "cmd" and command == 4002:
                    (stages if n < EVENTS else places).add(ops[0])
                if kind == "cmd" and command in (4003, 4004):  # an event's camera moves; the text
                    files.add(ops[0])
                if kind == "cmd" and command == 4007 and n == 659:
                    files.add(ops[0])  # the light of Cell's and Gohan's beams
                if kind == "cmd" and command == 4001:
                    files.add(ops[2])  # the fighter's scene animations
                    models.update({ops[1]} if n >= EVENTS else {ops[1]} & set(SCENE_ONLY))
                if kind == "cmd" and command == 12002:  # an event's shot: its cries
                    files.update(options.get("v", [])[1::2])
                if kind == "cmd" and command == 13002:
                    lines = options.get("d", [])
                    files.update(v + k for v in lines[5::8] if v >= 0 for k in (0, VOICE_EN))
    assert max(files | models | stages | set(teams)) < OWN_STAGE, "file numbers from 160000 on belong to tools/menus.py"
    out.mkdir(parents=True, exist_ok=True)
    size = sum((out / f"{100000 + n}.bin").write_bytes(file(n)) for n in files)
    for n, mates in teams.items():
        (out / f"{100000 + n}.bin").write_bytes(struct.pack("<10i", len(mates), *mates, *[-1] * (7 - len(mates)), *event(archive, n)))
    fighter = (out.parent.parent / "pzs3us1/01424.bin").read_bytes()
    for n in models:
        (out / f"{100000 + n}.bin").write_bytes(cast.convert(file(n), fighter, n))
    for n, (chara, costume) in OWN_BODIES.items():
        like = (out.parent.parent / f"pzs3us1/{0x58F + chara * 10 + costume:05d}.bin").read_bytes()
        (out / f"{100000 + n}.bin").write_bytes(cast.convert(file(n), like, n))
    for n in places:
        old = file(n)
        like = (out.parent.parent / f"pzs3us1/{368 + stage.number(old):05d}.bin").read_bytes()
        (out / f"{100000 + n}.bin").write_bytes(stage.convert(old, like))
    for i, n in enumerate(OWN_STAGES):
        old = file(n)
        like = (out.parent.parent / f"pzs3us1/{368 + stage.number(old):05d}.bin").read_bytes()
        (out / f"{100000 + OWN_STAGE + i}.bin").write_bytes(stage.convert(old, like))
    for n in stages:
        (out / f"{100000 + n}.bin").write_bytes(spots(file(n)))
    print(f"{len(stages)} stages, {len(models)} scene-only characters, {len(teams)} team lists, {len(files)} files, {size / 1e6:.1f} MB -> {out}")


main()
