"""Copies BT2's songs from the user's own disc image into a folder the BT3 port reads.

    python tools/songs.py <bt2.iso> <songs folder> [first count]"""
import sys
from pathlib import Path
from disc import Disc

FIRST, COUNT = 2669, 36                      # zs2_01_US.adx to zs2_36_US.adx in the second archive

iso, out = sys.argv[1], Path(sys.argv[2])
want = int(sys.argv[3]) if len(sys.argv) > 3 else COUNT
songs = Disc(iso).archive("DATA/ZS2US_2.AFS")
out.mkdir(parents=True, exist_ok=True)
for n in range(want):
    data = songs[FIRST + n]
    if data[:2] != b"\x80\0" or not songs.names[FIRST + n].endswith(".adx"):
        raise SystemExit(f"file {FIRST + n} is not the song expected: is this the USA disc?")
    (out / f"BT2_Song_{n + 1:02d}.adx").write_bytes(data)
print(f"{want} songs in {out}")
