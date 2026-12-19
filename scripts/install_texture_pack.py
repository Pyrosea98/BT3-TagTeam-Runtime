#!/usr/bin/env python3
"""Install a PCSX2 texture pack (for example Angel06's "Tenkaichi 3 HD") into the game's "textures" folder.

The pack itself is not part of this repository: it is its authors' work (textures by Sal9im, optimization by
Angel06oficial). Download it from https://angel06a.github.io/BT4-HD/ ("Tenkaichi 3 HD v1.00" or the Lite one),
then run:

    python scripts/install_texture_pack.py <pack.zip> <game folder>

<game folder> is the folder that holds the game's program (for example
%LOCALAPPDATA%\\Programs\\BT3TagTeam-v05). Only the replacement textures (PCSX2 naming,
<hash>-<hash>-<bits>.png/.dds) are copied, into textures\\<pack name>; the pack's optional font folders and
desktop.ini files are skipped. The game reads every subfolder of "textures" when it starts; F1 > Video switches the
pack on and off.
"""
import os
import re
import sys
import zipfile

NAME = re.compile(r"^[0-9a-fA-F]{1,16}(-[0-9a-fA-F]{1,16}){1,2}\.(png|dds)$")


def main():
    if len(sys.argv) != 3:
        print(__doc__)
        return 2
    pack, game = sys.argv[1], sys.argv[2]
    if not os.path.isfile(pack) or not os.path.isdir(game):
        print("pack zip or game folder not found")
        return 2
    dest = os.path.abspath(os.path.join(game, "textures", os.path.splitext(os.path.basename(pack))[0]))
    copied = skipped = 0
    with zipfile.ZipFile(pack) as z:
        for info in z.infolist():
            name = info.filename.replace("\\", "/")
            base = name.rsplit("/", 1)[-1]
            if info.is_dir() or "/Fonts/" in name or not NAME.match(base):
                if not info.is_dir():
                    skipped += 1
                continue
            out = os.path.abspath(os.path.join(dest, *name.split("/")))
            if not out.startswith(dest + os.sep):
                skipped += 1
                continue
            os.makedirs(os.path.dirname(out), exist_ok=True)
            with z.open(info) as src, open(out, "wb") as dst:
                while True:
                    chunk = src.read(1 << 20)
                    if not chunk:
                        break
                    dst.write(chunk)
            copied += 1
    print(f"{copied} textures copied to {dest} ({skipped} other files skipped)")
    return 0


if __name__ == "__main__":
    sys.exit(main())
