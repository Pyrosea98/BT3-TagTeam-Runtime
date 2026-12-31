"""Writes the names of BT2's 207 story chapters, from the user's disc, for the chapter list of the settings window:
gamedata/mods/pzs3us2/bt2_chapters.txt, one a line. usage: names.py <BT2 iso> <game folder>"""
import os
import struct
import sys

import bpe
from disc import Disc

STORY_MENU, TEXTS, CHAPTERS = 1363, 26, 207


def parts(d):
    n, = struct.unpack_from("<I", d)
    o = struct.unpack_from(f"<{n + 1}I", d, 4)
    return [d[o[i]:o[i + 1]] for i in range(n)]


def main():
    menu = parts(Disc(sys.argv[1]).archive("DATA/ZS2US_1.AFS")[STORY_MENU])[0]
    text = parts(bpe.unpack(menu))[TEXTS + 1]
    names = []
    for i in range(CHAPTERS):
        a = b = struct.unpack_from("<I", text, 4 + 4 * i)[0] & ~3
        while text[b:b + 2] != b"\0\0":
            b += 2
        names.append(" ".join(text[a:b].decode("utf-16").replace("\ufeff", "").split()))
    out = os.path.join(sys.argv[2], "gamedata", "mods", "pzs3us2")
    os.makedirs(out, exist_ok=True)
    with open(os.path.join(out, "bt2_chapters.txt"), "w", encoding="utf-8", newline="\n") as f:
        f.write("\n".join(names) + "\n")
    print(len(names), "chapters:", names[0], "...", names[-1])


if __name__ == "__main__":
    main()
