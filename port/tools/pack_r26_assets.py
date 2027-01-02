"""Round 26: zip the new fighters' game files (models, animations, attacks, portraits, voice banks) and the HD
textures the upscaler made for them, for the PRIVATE assets repository (ISO-derived data: never public)."""
import zipfile
from pathlib import Path

ROOT = Path(r"C:\BT3-Native")
GAME = Path(r"C:\Users\Jose Luis\AppData\Local\Programs\BT3TagTeam-v05")
OUT = ROOT / "dist_r26"
OUT.mkdir(exist_ok=True)

files = {}
for d in (ROOT / "r26_pak3us3_staging", ROOT / "r26_voice_staging"):
    for p in d.glob("*.bin"):
        files[p.name] = p
with zipfile.ZipFile(OUT / "BT3-MegaRoster-R26-gamefiles.zip", "w", zipfile.ZIP_DEFLATED, compresslevel=6) as z:
    for n in sorted(files):
        z.write(files[n], f"data/gamedata/mods/pak3us3/{n}")
print("gamefiles:", len(files))

names = set()
for line in open(GAME / "textures_dump" / "roster_scan.txt", encoding="utf-8", errors="replace"):
    if line.startswith("N "):
        names.add(line.split()[1].lower())
hd = [p for p in (GAME / "textures" / "RosterHD").iterdir() if p.stem.lower() in names]
with zipfile.ZipFile(OUT / "BT3-MegaRoster-R26-HD.zip", "w", zipfile.ZIP_STORED) as z:
    for p in sorted(hd):
        z.write(p, f"textures/RosterHD/{p.name}")
print("hd:", len(hd), "of", len(names))
for p in OUT.glob("*.zip"):
    print(p.name, round(p.stat().st_size / 2**20), "MB")
