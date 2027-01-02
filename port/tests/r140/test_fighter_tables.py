"""Round 140: every effect table indexed by a fighter's object id is as long as the object ids go (BTL_OBJ_MAX), and
the block the disc manager's lists live in is as long as the lists. They were 12 long in fights of up to 16: fighter 13
and on wrote over other effects (crashes in EftWaterDrop_Update and EftDiscMgr_PushHeld, Dr. Lychee and his ghosts)."""
import re
from pathlib import Path
R = Path(__file__).resolve().parents[3]
def port(f):
    """The file's text without the #else parts of its #ifdef PORT blocks."""
    out, stack = [], []
    for l in (R / f).read_text('utf-8', 'replace').splitlines():
        s = l.strip()
        if re.match(r'#\s*if', s):
            stack.append([bool(re.match(r'#\s*ifdef PORT\b', s)), True])
        elif re.match(r'#\s*else', s):
            stack[-1][1] = not stack[-1][0]
        elif re.match(r'#\s*endif', s):
            stack.pop()
        if all(on for _, on in stack):
            out.append(l)
    return '\n'.join(out)
one = lambda pat, f: int(re.search(pat, port(f)).group(1))
objs = one(r'#define BTL_OBJ_MAX (\d+)', 'include/battle/btl_obj.h')
fighters = one(r'#define PORT_FIGHTER_MAX (\d+)', 'port/include/port_fighters.h')
assert objs >= fighters
T = {'wake': one(r'#define EFT_WAKE_CHRS (\d+)', 'src/battle/eft_e.c'), 'bubble': one(r'#define EFT_BUBBLE_CHRS (\d+)', 'src/battle/eft_b.c'),
     'body': one(r'EftOTask \*task\[(\d+)\];', 'include/battle/eft_o.h')}
for n in ('head', 'tail'):
    T['disc ' + n] = one(r'EftDiscNode \*%s\[(\d+)\]' % n, 'include/battle/eft_p.h')
for n in ('kind0', 'kind1', 'kind2', 'kind3', 'absorb'):
    T[n] = one(r'EftCharSlot %s\[(\d+)\]' % n, 'include/battle/eft_aa.h')
for n in ('slide', 'dash'):
    T[n] = one(r'EftZTask \*%s\[(\d+)\]' % n, 'include/battle/eft_z.h')
short = {k: v for k, v in T.items() if v < objs}
assert not short, f'shorter than the {objs} object ids: {short}'
for n in ('sR26Hits', 'sR26Dodge', 'sR26DodgeN'):
    assert one(r'\b%s\[(\d+)\]' % n, 'port/include/r26_mechanics.inc') >= fighters, n
m = re.search(r'#define EFT_DISC_RES_SIZE \(0x660 \+ 2 \* (\d+) \* 4\)', port('src/battle/eft_o_c.c'))
assert int(m[1]) + 2 >= max(T['disc head'], T['disc tail']), 'the disc manager is longer than its block'
print('PASS 140:', len(T), 'effect tables take', objs, 'object ids; the disc block holds its lists')
