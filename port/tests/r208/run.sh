#!/usr/bin/env bash
# Round 208: the shelter of a fighter whose form is locked
set -euo pipefail
cd "$(dirname "$0")/../../.."
t="$(mktemp -d)"
trap 'rm -f "$t"/r208; rmdir "$t"' EXIT
cc -O1 -Wall -Wextra -Wno-unused-function -fsanitize=address,undefined port/tests/r208/test_r208.c -o "$t/r208"
"$t/r208"
