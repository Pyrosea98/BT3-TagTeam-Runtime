#!/usr/bin/env bash
# Round 175: smooth motion places every layer of a model alike
set -euo pipefail
cd "$(dirname "$0")/../../.."
t="$(mktemp -d)"
trap 'rm -f "$t"/r175; rmdir "$t"' EXIT
cc -O1 -Wall -Wno-unused-function -fsanitize=address,undefined port/tests/r175/test_r175.c -o "$t/r175" -lm
"$t/r175"
