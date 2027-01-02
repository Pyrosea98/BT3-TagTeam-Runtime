#!/bin/sh
# Round 193: the moves of the combined attacks (combo_moves.h).
cd "$(dirname "$0")/../../.." || exit 1
t=$(mktemp -d)
cc -std=gnu11 -O2 -Wall -Wextra -Werror port/tests/r193/test_moves.c -o "$t/m" && "$t/m" "$@"
r=$?
rm -f "$t/m"; rmdir "$t"
exit $r
