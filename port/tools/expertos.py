"""Round 169: the numbers of the CPU's expert play, tuned by the trainer (entrenar.py uses this; port/include/mod_r169_neutral.inc plays them).

What the experts' replays say is the start. From there, in every fight of the training:
  probar   every number a step up on one side and down on the other, each by its own toss. A single fight says something of
           all of them at once, so hundreds of fights do what would take thousands one number at a time.
  examen   the numbers that seemed to help, moved together, against the ones kept, in fresh fights. Only what wins stays.
The fights of two and those of more have their own numbers: what helps against one can harm with a second rival at one's back.
At the start, in those same fights, repaso: what the CPU had learnt before against nothing learnt, because it was learnt with
another way of playing. It is one more toss, so it costs no fights of its own.
"""
import math

# name, start, step, lowest, highest: the same table as kXn in mod_r169_neutral.inc (tests/r169 compares them)
NUMBERS = [
    ('cpu_x_n_string', 100, 15, 0, 106), ('cpu_x_n_loops', 5, 2, 1, 8), ('cpu_x_dashstr', 42, 18, 0, 100), ('cpu_x_n_hunt', 100, 30, 0, 106),
    ('cpu_x_n_blocked', 100, 30, 0, 106), ('cpu_x_n_hold', 100, 40, 0, 170), ('cpu_x_n_b1', 100, 30, 0, 130), ('cpu_x_b1_pct', 5, 2, 1, 20),
    ('cpu_x_l1', 25, 20, 0, 80), ('cpu_x_n_tap', 100, 35, 0, 120), ('cpu_x_n_patience', 100, 30, 0, 115), ('cpu_x_n_tech', 100, 25, 0, 130),
    ('cpu_x_n_optech', 100, 35, 0, 165), ('cpu_x_shot', 42, 15, 15, 200), ('cpu_x_n_reelshot', 4, 2, 0, 6), ('cpu_x_dash', 35, 20, 0, 90),
    ('cpu_x_rest', 20, 15, 0, 90), ('cpu_x_n_charge', 50, 15, 30, 200), ('cpu_x_guard', 15, 10, 0, 40), ('cpu_x_reel', 12, 3, 6, 30),
    ('cpu_x_n_run', 100, 40, 0, 160), ('cpu_x_n_back', 100, 35, 30, 200), ('cpu_x_n_orbs', 100, 60, 0, 250), ('cpu_x_n_jump', 34, 18, 0, 70)]
PROBE, EXAM = 1, 2
PROBE_N, EXAM_MIN, EXAM_MAX, REVIEW_N = 800, 400, 2400, 1200


class Mean:
    """Mean of differences from 500 per mille of the damage."""
    def __init__(self, n=0, s=0, q=0):
        self.n, self.s, self.q = n, s, q

    def add(self, d):
        self.n, self.s, self.q = self.n + 1, self.s + d, self.q + d * d

    def mean(self):
        return self.s / self.n if self.n else 0.0

    def se(self):
        return math.sqrt(max(1.0, self.q / self.n - self.mean() ** 2) / self.n) if self.n > 1 else 999.0

    def z(self):
        return self.mean() / self.se()

    def row(self):
        return [self.n, self.s, self.q]


class Set:
    """The numbers of one kind of fight, with their own fights, exams and orders."""
    def __init__(self, label, prefix, state, base):
        s = state or {}
        self.label, self.prefix, self.base = label, prefix, dict(base)
        self.base.update({k: v for k, v in s.get('base', {}).items() if k in self.base})
        self.mode, self.seq = s.get('mode', PROBE), s.get('seq', 1)
        self.probe = [Mean(*r) for r in s.get('probe', [])] or [Mean() for _ in NUMBERS]
        self.exam, self.trial, self.kept = Mean(*s.get('exam', [])), s.get('trial', {}), s.get('kept', 0)

    def state(self):
        return dict(base=self.base, mode=self.mode, seq=self.seq, probe=[p.row() for p in self.probe], exam=self.exam.row(),
                    trial=self.trial, kept=self.kept)

    def to(self, mode):
        self.mode, self.seq = mode, self.seq + 1

    def take(self, v):
        """Fights of older orders do not count."""
        if v[0] != self.seq or v[1] != self.mode:
            return False
        d = v[4] - 500
        if self.mode == PROBE:
            for k, p in enumerate(self.probe):
                p.add(d if v[2] >> k & 1 else -d)
        else:
            self.exam.add(d if v[3] else -d)
        return True

    def decide(self):
        """None: nothing yet. A text: what was decided."""
        if self.mode == PROBE and self.probe[0].n >= PROBE_N:
            self.trial = {}
            for (name, _, step, lo, hi), p in zip(NUMBERS, self.probe):
                if abs(p.z()) >= 1.3:  # one alone could be luck; the exam is for the whole of them
                    v = max(lo, min(hi, self.base[name] + (step if p.z() > 0 else -step)))
                    if v != self.base[name]:
                        self.trial[name] = v
            self.probe = [Mean() for _ in NUMBERS]
            if not self.trial:
                self.to(PROBE)
                return f'Numeros expertos ({self.label}): ninguno pide cambio, otra vuelta.'
            self.exam = Mean()
            self.to(EXAM)
            return f'Numeros expertos ({self.label}) a examen: ' + ', '.join(f'{k[6:]} {self.base[k]}->{v}' for k, v in self.trial.items())
        if self.mode == EXAM and self.exam.n >= EXAM_MIN:
            e = self.exam
            # looked at after every fight, so it asks for more early on than at the end
            if e.z() > 3.1 or e.n >= EXAM_MAX and e.z() > 2.0:
                self.base.update(self.trial)
                self.kept += 1
                how = 'SE QUEDAN'
            elif e.z() < -1.0 or e.n >= EXAM_MAX:
                how = 'descartados'
            else:
                return None
            self.trial = {}
            self.to(PROBE)
            return f'Numeros expertos ({self.label}) {how}: {e.mean():+.0f} por mil (+-{1.96 * e.se():.0f}) en {e.n} peleas.'
        return None

    def line(self):
        if self.mode == PROBE:
            return f'{self.label}: probando, {self.probe[0].n} de {PROBE_N} peleas, {self.kept} mejoras.'
        return f'{self.label}: examen, {self.exam.mean():+.0f} por mil (+-{1.96 * self.exam.se():.0f}) en {self.exam.n} peleas, {self.kept} mejoras.'


class Experts:
    """Two sets: fights of two, and fights of more (its lines in the files begin with m_)."""
    def __init__(self, state=None, text=''):
        s = state or {}
        start = {n[0]: n[1] for n in NUMBERS}
        one = {**start, **read(text)}
        more = {**one, **read(text, 'm_')}
        self.sets = [Set('1 contra 1', '', s.get('uno'), one), Set('varios', 'm_', s.get('varios'), more)]
        self.reviewing, self.review, self.said = s.get('reviewing', True), Mean(*s.get('review', [])), []

    def state(self):
        return dict(uno=self.sets[0].state(), varios=self.sets[1].state(), review=self.review.row(), reviewing=self.reviewing)

    def text(self):
        return ''.join(f'{t.prefix}{k} {v}\n' for t in self.sets for k, v in t.base.items())

    def orders(self):
        out = f'cpu_x_review {int(self.reviewing)}\n'
        for t in self.sets:
            # the whole set in an exam: the game starts from the numbers kept, so only the changed ones matter
            out += f'{t.prefix}cpu_x_mode {t.mode}\n{t.prefix}cpu_x_seq {t.seq}\n' + ''.join(f'{t.prefix}{k} {v}\n' for k, v in t.trial.items())
        return out

    def take(self, v):
        """x: orders, mode, tosses, side tried, side 1's share of the damage, fighters, review."""
        if len(v) != 7 or not 0 <= v[4] <= 1000 or v[5] < 2:
            return
        t = self.sets[v[5] > 2]
        if t.take(v) and v[6] and self.reviewing and v[1] == PROBE:  # (in an exam that side is the one with the new numbers)
            self.review.add(v[4] - 500 if v[3] else 500 - v[4])

    def decide(self):
        """What to do now. True: new orders. 'olvidar': what was learnt before does harm with this way of playing."""
        new = False
        for t in self.sets:
            text = t.decide()
            if text:
                self.said.append(text)
                new = True
        if self.reviewing and self.review.n >= REVIEW_N:
            r = self.review
            self.reviewing = False
            self.said.append(f'Repaso de lo aprendido: {r.mean():+.0f} por mil (+-{1.96 * r.se():.0f}) en {r.n} peleas: '
                             + ('ya no ayuda, se retira.' if r.z() < -1.64 else 'ayuda.' if r.z() > 1.64 else 'ni ayuda ni estorba de forma clara, se queda.'))
            return 'olvidar' if r.z() < -1.64 else True
        return new

    def line(self):
        r = f' Repaso de lo aprendido: {self.review.mean():+.0f} por mil (+-{1.96 * self.review.se():.0f}).' if self.reviewing else ''
        return 'Numeros expertos: ' + ' '.join(t.line() for t in self.sets) + r


def read(text, prefix=''):
    known, out = {prefix + n[0]: n for n in NUMBERS}, {}
    for l in text.splitlines():
        f = l.split()
        if len(f) == 2 and f[0] in known and f[1].lstrip('-').isdigit():
            out[f[0][len(prefix):]] = max(known[f[0]][3], min(known[f[0]][4], int(f[1])))
    return out
