#!/usr/bin/env bash
# Round 169: the modern camera and the tuning of the expert play
set -euo pipefail
cd "$(dirname "$0")/../../.."
t="$(mktemp -d)"
trap 'rm -f "$t"/cam; rmdir "$t"' EXIT
cc -O1 -w -fsanitize=address,undefined port/tests/r169/test_cam.c port/src/gs/cam_modern.c -lm -o "$t/cam"
"$t/cam"
python3 -B port/tests/r169/test_expertos.py
python3 -B port/tests/r169/test_modest.py
