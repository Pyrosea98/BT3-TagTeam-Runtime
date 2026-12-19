#!/bin/bash
# Builds texscan (Linux / WSL: gcc and zlib). It includes the port's own GS emulation (port/src/gs/gs_core.c).
set -e
cd "$(dirname "$0")"
R=../../port
F="-O2 -w -I$R/src/gs -I$R/third_party/xxhash -I$R/src"
gcc $F texscan.c -o texscan -lpthread 2>&1 | grep 'undefined reference to' | grep -v 'more undefined' \
  | sed -E 's/.*undefined reference to .([A-Za-z0-9_]+).*/\1/' | sort -u > /tmp/texscan_syms.txt || true
{
  echo '/* generated: the renderer back end, not used by texscan */'
  while read -r s; do
    case "$s" in
      g*) echo "long long $s[64];" ;;
      *) echo "long long $s(void){return 0;}" ;;
    esac
  done < /tmp/texscan_syms.txt
} > stubs.c
gcc $F texscan.c stubs.c -o texscan -lpthread
echo "built $(pwd)/texscan"
# the Windows one the game folder uses (upscaler/texscan.exe), when mingw is there
if command -v x86_64-w64-mingw32-gcc-posix >/dev/null; then
  x86_64-w64-mingw32-gcc-posix $F -static texscan.c stubs.c -o texscan.exe -lpthread && echo "built $(pwd)/texscan.exe"
fi
