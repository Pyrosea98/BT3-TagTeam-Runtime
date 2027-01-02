#!/usr/bin/env python3
"""Install the AI upscaler used by "Automatic HD" (F1 > Video) next to the game.

    python scripts/install_upscaler.py <game folder>

Downloads Real-ESRGAN ncnn-vulkan (by xinntao, BSD-3-Clause, ~45 MB) from its official GitHub release and keeps
only what the game uses in <game folder>/upscaler: the program, its runtime DLL and the anime model. It runs on any
Vulkan graphics card (NVIDIA, AMD, Intel).

With it, the fighters' textures that no installed pack replaces are saved while playing, upscaled 4x in the
background when the game closes, and loaded in HD from the next start (textures/AutoHD).
"""
import io
import shutil
import os
import sys
import urllib.request
import zipfile

URL = ("https://github.com/xinntao/Real-ESRGAN/releases/download/v0.2.5.0/"
       "realesrgan-ncnn-vulkan-20220424-windows.zip")
KEEP = ("realesrgan-ncnn-vulkan.exe", "vcomp140.dll", "README_windows.md",
        "models/realesrgan-x4plus-anime.bin", "models/realesrgan-x4plus-anime.param")


def main():
    if len(sys.argv) != 2 or not os.path.isdir(sys.argv[1]):
        print(__doc__)
        return 2
    dest = os.path.join(sys.argv[1], "upscaler")
    print("downloading", URL)
    data = urllib.request.urlopen(URL, timeout=120).read()
    with zipfile.ZipFile(io.BytesIO(data)) as z:
        for name in KEEP:
            out = os.path.join(dest, *name.split("/"))
            os.makedirs(os.path.dirname(out), exist_ok=True)
            with open(out, "wb") as f:
                f.write(z.read(name))
    # the HD updater the game starts when it closes (new characters, textures saved while playing)
    here = os.path.join(os.path.dirname(os.path.abspath(__file__)), "roster_hd")
    for name, to in (("actualizar_hd.ps1", dest), ("texscan.exe", dest), ("Actualizar texturas HD.bat", sys.argv[1])):
        src = os.path.join(here, name)
        if os.path.exists(src):
            shutil.copy2(src, os.path.join(to, name))
        elif name == "texscan.exe":
            print("texscan.exe not built (bash scripts/roster_hd/build.sh): new characters are made HD only after playing them")
    print("upscaler installed in", dest)
    return 0


if __name__ == "__main__":
    sys.exit(main())
