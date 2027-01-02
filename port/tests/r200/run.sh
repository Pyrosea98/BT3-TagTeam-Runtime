#!/bin/sh
# Round 200: the framing of the dramatic finishes (dramatic_finish.h).
cd "$(dirname "$0")/../../.." || exit 1
t=$(mktemp -d)
cc -std=gnu11 -O2 -Wall -Wextra -Werror port/tests/r200/test_finish.c -o "$t/m" && "$t/m" "$@"
r=$?
rm -f "$t/m"; rmdir "$t"
exit $r
