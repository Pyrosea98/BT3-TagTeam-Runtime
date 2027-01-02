#!/bin/bash
# HD for every texture of the game that an installed pack lacks (the Mega Roster's fighters included), without playing.
#   scripts/roster_hd/make_roster_hd.sh <game folder>        (WSL or Linux; the upscaler step runs the Windows exe)
# 1. the names the pack has: every <hash>.png/.dds under <game>/textures (RosterHD / AutoHD left out)
# 2. texscan: each texture file of data/gamedata is uploaded into the port's GS emulation the way the game does it,
#    and the PCSX2 name is computed as gs_texpack.c does. Textures the pack has (also with the palette alpha the game
#    gives each fighter, 0..255 tried) are skipped; the others are written to <game>/textures_dump/roster as PNG,
#    named with the palette alpha cleared and TCC set (gs_texpack.c looks those up when the exact name is missing).
#    The pzs3us* volumes are copies of pak3us* and are skipped.
# 3. Real-ESRGAN (scripts/install_upscaler.py) upscales them 4x into <game>/textures/RosterHD.
set -e
G="$1"; [ -d "$G/data/gamedata" ] || { echo "usage: $0 <game folder>"; exit 2; }
H="$(cd "$(dirname "$0")" && pwd)"
[ -x "$H/texscan" ] || bash "$H/build.sh"
find "$G/textures" -type f \( -iname '*.png' -o -iname '*.dds' \) -not -path '*/RosterHD/*' -not -path '*/AutoHD/*' \
  | sed -E 's#.*/##; s/\.(png|dds|PNG|DDS)$//' | tr 'A-F' 'a-f' > /tmp/texscan_known.txt
mkdir -p "$G/textures_dump/roster"
find "$G/data/gamedata" -name '*.bin' -type f -not -path '*/pzs3us*' \
  | "$H/texscan" -k /tmp/texscan_known.txt -o "$G/textures_dump/roster" - > /tmp/texscan_list.txt
echo "textures to upscale: $(ls "$G/textures_dump/roster" | wc -l)"
mkdir -p "$G/textures/RosterHD"
"$G/upscaler/realesrgan-ncnn-vulkan.exe" -i "$(wslpath -w "$G/textures_dump/roster" 2>/dev/null || echo "$G/textures_dump/roster")" \
  -o "$(wslpath -w "$G/textures/RosterHD" 2>/dev/null || echo "$G/textures/RosterHD")" -n realesrgan-x4plus-anime -s 4 -f png \
  -m "$(wslpath -w "$G/upscaler/models" 2>/dev/null || echo "$G/upscaler/models")"
echo "done: $G/textures/RosterHD"
