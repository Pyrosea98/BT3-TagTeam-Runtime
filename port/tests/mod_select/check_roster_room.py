"""Round 153: the select grid must hold every fighter plus the random cell (512 left seven Multiverse fighters out)."""
from pathlib import Path
import re
inc = Path.cwd() / 'port/include'
size = int(re.search(r'#define MS_ROSTER (\d+)', (inc / 'mod_select.h').read_text(encoding='utf-8')).group(1))
s = (inc / 'mod_select_game.inc').read_text(encoding='utf-8')
clean = lambda t: re.sub(r'/\*.*?\*/', '', t, flags=re.S)
nums = lambda t: {int(x) for x in re.findall(r'\d+', clean(t))}
b25 = s[s.index('b25_cells[]={') + 13:]
b25 = clean(re.sub(r'#include "([^"]+)"', lambda m: (inc / m.group(1)).read_text(encoding='utf-8'), b25))
b25 = b25[:b25.index('}')]
mt = s[s.index('mt_cells[]={') + 12:]
loose = s[s.index('static const int ids[]={115') + 24:]
added = nums(b25) | nums(mt[:mt.index('}')]) | nums(loose[:loose.index('}')])
# the authored Beta 8 grid is under 256 cells: characters 0..255 and a few loose ones
need = len(added) + 256 + 1
assert {516, 519, 522} <= added
assert need <= size, 'the roster needs up to %d cells and MS_ROSTER is %d' % (need, size)
assert size <= 1000, 'the browser reads 2000+cell and 3000+form'
print('PASS roster room: up to %d cells of %d' % (need, size))
