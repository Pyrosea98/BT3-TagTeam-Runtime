#!/bin/sh
# cuts the Kaioken tables out of the game's source and tests them
cd "$(dirname "$0")/../../.." || exit 1
F=port/include/mod_exhaustion_native.inc; O=$(mktemp -d)
f() { awk -v p="$1" 'index($0,p)==1{g=1} g{print} g&&/^}/{exit}' $F; }
{ echo "#define KK_TOP 14"; grep '^static const int kKkSteps' $F; f 'int Port_KaiokenCap(int chara, int costume) {'; f 'static int kk_form_range(int chara, int costume, const int **steps, int *n) {'
  f 'static int kk_form_gate(int chara, int mult) {'; f 'static float uub_passive('; f 'static int small_regen_rate100('; } > $O/uub_cut.inc
gcc -std=gnu99 -O1 -w -I $O -I port/include port/tests/r145/test_uub.c -o $O/t && $O/t
