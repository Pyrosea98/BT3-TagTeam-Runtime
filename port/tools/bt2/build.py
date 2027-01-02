"""Everything the story of Budokai Tenkaichi 2 needs, in one go, from your own disc image (USA, SLUS-21441).
usage: python port/tools/bt2/build.py <bt2.iso> <gamedata folder of the game>
Writes to <gamedata>/mods/pzs3us2 (about 745 MB). Needs Python 3 only. Nothing of the disc may be published."""
import pathlib
import subprocess
import sys

if len(sys.argv) != 3:
    raise SystemExit(__doc__)
here, iso, data = pathlib.Path(__file__).resolve().parent, sys.argv[1], pathlib.Path(sys.argv[2]).resolve()
if data.name != "gamedata" or not (data / "pzs3us1").is_dir():
    raise SystemExit(f"{data} is not the game's gamedata folder (it has pzs3us1 in it)")
subprocess.run([sys.executable, str(here / "story.py"), iso, str(data)], check=True)
subprocess.run([sys.executable, str(here / "names.py"), iso, str(data.parent)], check=True)
print("done:", sum(1 for _ in (data / "mods/pzs3us2").iterdir()), "files")
