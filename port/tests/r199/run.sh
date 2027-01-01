#!/bin/sh
# Round 199: the sagas of the character grid (mod_sagas.h).
cd "$(dirname "$0")/../../.." || exit 1
t=$(mktemp -d)
cc -std=gnu11 -O2 -Wall -Wextra -Werror port/tests/r199/test_sagas.c -o "$t/m" && "$t/m" "$@"
r=$?
rm -f "$t/m"; rmdir "$t"
exit $r
