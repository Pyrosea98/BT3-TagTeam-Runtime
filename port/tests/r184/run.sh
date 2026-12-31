#!/bin/sh
# Round 184: the roster's powers in a fight of BT2's story. The function is taken as it stands in mod_battle_scale.inc.
cd "$(dirname "$0")/../../.." || exit 1
t=$(mktemp -d)
tr -d '\r' < port/include/mod_battle_scale.inc | sed -n '/^static float bt_story_strength/,/^ k=powf/p' > "$t/fn.inc"
cc -std=gnu99 -Wall -I"$t" -Iport/include port/tests/r184/test_r184.c -o "$t/t" -lm && "$t/t"
r=$?
cc -std=gnu11 -O2 -Wall -Wextra -Werror port/tests/r184/test_pairs.c -o "$t/p" && "$t/p" || r=1
cc -std=gnu11 -O2 -Wall -Wextra -Werror port/tests/r186/test_stage_light.c -o "$t/l" && "$t/l" || r=1
rm -f "$t/fn.inc" "$t/t" "$t/p" "$t/l"; rmdir "$t"
exit $r
