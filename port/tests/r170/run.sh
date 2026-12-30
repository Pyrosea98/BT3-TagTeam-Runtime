#!/usr/bin/env bash
# Rounds 170 and 171: forms that remember their wear, and the CPU's rules for them
set -euo pipefail
cd "$(dirname "$0")/../../.."
t="$(mktemp -d)"
trap 'rm -f "$t"/r170; rmdir "$t"' EXIT
cc -O1 -Wall -Wno-unused-function -fsanitize=address,undefined port/tests/r170/test_r170.c -o "$t/r170"
"$t/r170"
