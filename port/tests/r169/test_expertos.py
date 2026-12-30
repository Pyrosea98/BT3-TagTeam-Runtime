"""The tuning of the expert numbers: the same table as the game, real gains are found, luck is not kept, its state survives."""
import json
import random
import re
import sys
from pathlib import Path
R = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(R / 'port/tools'))
sys.dont_write_bytecode = True
import expertos as X

src = (R / 'port/include/mod_r169_neutral.inc').read_text('utf-8')
c = [(a, *map(int, b.split(','))) for a, b in re.findall(r'\{"(cpu_x_\w+)",(-?\d+(?:,-?\d+){3})\}', src)]
assert c == X.NUMBERS, 'the game and the trainer have different tables'
print(f'PASS 169 trainer: the same {len(c)} numbers as the game')


def train(bests, fights, seed):
    """A made-up game: each number has a best value, for each kind of fight; a fight is mostly luck (210 per mille), as measured."""
    rnd = random.Random(seed)

    def worth(best, t):
        return -sum(best[n[0]][1] * ((t[n[0]] - best[n[0]][0]) / n[2]) ** 2 for n in X.NUMBERS if n[0] in best)
    x = X.Experts()
    first = [worth(b, t.base) for b, t in zip(bests, x.sets)]
    for _ in range(fights):
        toss, side, kind = rnd.getrandbits(24), rnd.getrandbits(1), rnd.getrandbits(1)
        t = x.sets[kind]
        a, b = dict(t.base), dict(t.base)
        if t.mode == X.PROBE:
            for k, (n, _, st, lo, hi) in enumerate(X.NUMBERS):
                d = st if toss >> k & 1 else -st
                a[n], b[n] = max(lo, min(hi, a[n] + d)), max(lo, min(hi, b[n] - d))
        else:
            (a if side else b).update(t.trial)
        s = max(0, min(1000, round(500 + worth(bests[kind], a) - worth(bests[kind], b) + rnd.gauss(0, 210))))
        x.take([t.seq, t.mode, toss, side, s, 2 + kind * 2, int(x.reviewing)])
        x.take([t.seq - 1, t.mode, toss, side, 1000, 2 + kind * 2, 0])  # an old order: ignored
        if x.decide():
            x = X.Experts(json.loads(json.dumps(x.state())))  # closed and opened again
    return [worth(b, t.base) - f for b, t, f in zip(bests, x.sets, first)], sum(t.kept for t in x.sets)


# the same number, better high in one kind of fight and low in the other
A, B = {'cpu_x_dashstr': (78, 6), 'cpu_x_n_b1': (40, 6), 'cpu_x_l1': (0, 6)}, {'cpu_x_dashstr': (6, 6), 'cpu_x_n_b1': (130, 12), 'cpu_x_shot': (12, 5)}
won = [train([A, B], 30000, s)[0] for s in range(10)]
for k, name in enumerate(('one against one', 'several')):
    g = [w[k] for w in won]
    assert sum(w > 12 for w in g) >= 8 and min(g) > -10, (name, g)
    print(f'PASS 169 trainer: {name}: it gains {sum(g) / len(g):.0f} per mille on average in 30000 fights, never below {min(g):.0f}')
luck = sum(train([{}, {}], 24000, 100 + s)[1] for s in range(10))
assert luck <= 6, luck
print(f'PASS 169 trainer: with nothing to gain, {luck} changes kept in 10 trainings of 24000 fights, two sets each')
x = X.Experts()
for k in range(X.REVIEW_N):
    q = x.sets[k % 3 == 0]
    x.take([q.seq, X.PROBE, k * 7919 & 0xFFFFFF, k & 1, max(0, min(1000, round(random.Random(k).gauss(465 if k & 1 else 535, 210)))), 4 if k % 3 == 0 else 2, 1])
    if q.probe[0].n >= X.PROBE_N - 1:
        q.probe = [X.Mean() for _ in X.NUMBERS]
assert x.decide() == 'olvidar' and not x.reviewing
assert X.read('cpu_x_l1 999\nnothing 3\ncpu_x_shot x\nm_cpu_x_l1 7\n') == {'cpu_x_l1': 80} and X.read('m_cpu_x_l1 7', 'm_') == {'cpu_x_l1': 7}
y = X.Experts(None, 'cpu_x_l1 40\nm_cpu_x_shot 60\n')
assert [t.base['cpu_x_l1'] for t in y.sets] == [40, 40] and [t.base['cpu_x_shot'] for t in y.sets] == [42, 60]
assert X.Experts(None, y.text()).text() == y.text()
print('PASS 169 trainer: what does harm now is put aside; a bad file is read with care; one set does not touch the other')
