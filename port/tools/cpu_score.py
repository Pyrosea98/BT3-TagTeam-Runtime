#!/usr/bin/env python3
"""Puntuacion de la CPU por pelea (ronda 56).

Lee data/game.log de la instalacion (o el archivo que se pase) y, para cada pelea automatica, calcula:
  - reparto del dano por fuente (cuerpo a cuerpo / ki / supers), media de los luchadores
  - combos: empezados, completados, cortados
  - Blast 2 y ultimates: acertados / fallados
  - MAX POWER: activaciones y cuantas se apagaron sin usarse
  - veces quieto, esquivas de angel, crashes de vigilantes
y una puntuacion 0..1 (la del plan, PLAN-RONDA52-IA.md seccion 9), mas el total de la tanda.

Uso:  python -I cpu_score.py [game.log] [--last N]
"""
import os
import re
import sys
import pathlib

DEF = pathlib.Path(os.environ.get("LOCALAPPDATA", str(pathlib.Path.home()))) / "Programs" / "BT3TagTeam-v05" / "data" / "game.log"

RX_BEGIN = re.compile(r"bt3: auto battle (\d+): (.*\|.*)")
RX_END = re.compile(r"bt3: auto battle (\d+): (gana .*|empate.*|sin resultado.*|SIN RESULTADO.*)")
RX_SRC = re.compile(r"damage by source: melee (\d+)\.(\d)% ki (\d+)\.(\d)% supers (\d+)\.(\d)%")


def new_fight(num, lineup):
    return {"num": num, "lineup": lineup, "end": "", "src": [], "cb_start": 0, "cb_land": 0, "cb_drop": 0,
            "b2_ok": 0, "b2_miss": 0, "ult_ok": 0, "ult_miss": 0, "mp_in": 0, "mp_fade": 0, "idle": 0,
            "dodge": 0, "watchdog": 0, "regen": 0, "regen_want": 0, "good_def": 0, "hits_taken": 0}


def feed(f, ln):
    m = RX_SRC.search(ln)
    if m:
        v = [int(m.group(i)) * 10 + int(m.group(i + 1)) for i in (1, 3, 5)]
        if sum(v) > 0:
            f["src"].append(v)
        return
    if "cpu combo:" in ln:
        if " starts " in ln:
            f["cb_start"] += 1
        elif " lands " in ln:
            f["cb_land"] += 1
        elif " drops " in ln:
            f["cb_drop"] += 1
    elif "cpu super:" in ln:
        ult = "Ultimate" in ln
        if " landed " in ln:
            f["ult_ok" if ult else "b2_ok"] += 1
        elif " missed " in ln:
            f["ult_miss" if ult else "b2_miss"] += 1
    elif "enters MAX POWER" in ln:
        f["mp_in"] += 1
    elif "MAX POWER faded unused" in ln:
        f["mp_fade"] += 1
    elif "cpu idle:" in ln:
        f["idle"] += 1
    elif "r26 dodge" in ln:
        f["dodge"] += 1
    elif "freeze watchdog" in ln or "technique watchdog" in ln:
        f["watchdog"] += 1
    elif "SKILL-REGEN" in ln:
        f["regen"] += 1
    elif "wants Habilidad 2 but cannot" in ln:
        f["regen_want"] += 1
    elif "vanish escape" in ln or "cpu read:" in ln or "z-counter" in ln.lower():
        f["good_def"] += 1


def pct(a, b):
    return a / b if b else None


def score(f):
    """0..1. Pesos del plan: 0.30 cuerpo a cuerpo (objetivo 25%), 0.20 combos, 0.15 supers, 0.10 MAX POWER,
    0.10 sin quietos, 0.15 defensa. Las partes sin datos se reparten entre las demas."""
    parts = []
    if f["src"]:
        melee = sum(v[0] for v in f["src"]) / len(f["src"]) / 10.0  # % del dano
        parts.append((0.30, min(1.0, melee / 25.0)))
    c = pct(f["cb_land"], f["cb_start"])
    if c is not None:
        parts.append((0.20, min(1.0, c / 0.7)))
    s = pct(f["b2_ok"] + f["ult_ok"], f["b2_ok"] + f["ult_ok"] + f["b2_miss"] + f["ult_miss"])
    if s is not None:
        parts.append((0.15, min(1.0, s / 0.7)))
    if f["mp_in"]:
        parts.append((0.10, 1.0 - min(1.0, f["mp_fade"] / f["mp_in"])))
    parts.append((0.10, max(0.0, 1.0 - f["idle"] / 4.0)))
    parts.append((0.15, min(1.0, f["good_def"] / 6.0)))
    w = sum(p[0] for p in parts)
    return sum(p[0] * p[1] for p in parts) / w if w else 0.0


def main(argv):
    path = DEF
    last = 0
    i = 0
    while i < len(argv):
        if argv[i] == "--last" and i + 1 < len(argv):
            last = int(argv[i + 1])
            i += 2
            continue
        path = pathlib.Path(argv[i])
        i += 1
    if not path.exists():
        print("No existe", path)
        return 1
    fights = []
    cur = None
    with open(path, "r", encoding="utf-8", errors="ignore") as fh:
        for ln in fh:
            ln = ln.rstrip("\n")
            m = RX_END.search(ln)
            if m and cur is not None:
                cur["end"] = m.group(2)
                fights.append(cur)
                cur = None
                continue
            m = RX_BEGIN.search(ln)
            if m:
                if cur is not None:
                    cur["end"] = "(cortada)"
                    fights.append(cur)
                cur = new_fight(int(m.group(1)), m.group(2))
                continue
            if cur is not None:
                feed(cur, ln)
    if cur is not None:
        cur["end"] = "(en curso o cortada)"
        fights.append(cur)
    if last:
        fights = fights[-last:]
    if not fights:
        print("No hay peleas automaticas en", path)
        return 0
    tot = new_fight(0, "")
    keys = [k for k in tot if isinstance(tot[k], int) and k != "num"]
    print(f"{'#':>3} {'nota':>5} {'cac%':>5} {'combos':>8} {'supers':>8} {'MAXP':>6} {'quieto':>6} {'esq':>4}  pelea")
    scores = []
    for f in fights:
        sc = score(f)
        scores.append(sc)
        for k in keys:
            tot[k] += f[k]
        tot["src"] += f["src"]
        melee = (sum(v[0] for v in f["src"]) / len(f["src"]) / 10.0) if f["src"] else 0.0
        sup = f"{f['b2_ok'] + f['ult_ok']}/{f['b2_ok'] + f['ult_ok'] + f['b2_miss'] + f['ult_miss']}"
        print(f"{f['num']:>3} {sc:5.2f} {melee:5.1f} {f['cb_land']:>3}/{f['cb_start']:<4} {sup:>8} "
              f"{f['mp_in'] - f['mp_fade']:>2}/{f['mp_in']:<3} {f['idle']:>6} {f['dodge']:>4}  {f['lineup'][:70]} -> {f['end'][:40]}")
    print()
    print(f"Peleas: {len(fights)}   NOTA MEDIA: {sum(scores) / len(scores):.2f}   (linea base: tanda del 18-dic antes de r52 = 0.46)")
    if tot["src"]:
        n = len(tot["src"])
        print("Dano por fuente (media): cuerpo a cuerpo {:.1f}%  ki {:.1f}%  supers {:.1f}%".format(
            *[sum(v[k] for v in tot["src"]) / n / 10.0 for k in range(3)]))
    print(f"Combos {tot['cb_land']}/{tot['cb_start']} (cortados {tot['cb_drop']})  "
          f"Blast 2 {tot['b2_ok']}/{tot['b2_ok'] + tot['b2_miss']}  ultis {tot['ult_ok']}/{tot['ult_ok'] + tot['ult_miss']}  "
          f"MAX POWER sin usar {tot['mp_fade']}/{tot['mp_in']}")
    print(f"Quieto {tot['idle']}  esquivas angel {tot['dodge']}  vigilantes {tot['watchdog']}  "
          f"regeneraciones {tot['regen']} (sin barras {tot['regen_want']})")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
