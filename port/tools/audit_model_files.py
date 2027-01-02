#!/usr/bin/env python3
"""Revisa los archivos de modelo del mod (data/gamedata/mods/pak3us*/NNNNN.bin) buscando tablas rotas (ronda 56).

Cada archivo empieza por una tabla de desplazamientos u32: buf[0] es el numero de entradas y buf[n]..buf[n+1] el
trozo de la entrada n. Es la misma regla que el juego usa en BObjFile_GetEntry (src/battle/bobj_a.c): una entrada
cuyo desplazamiento cae fuera del archivo se descarta, y si era la tabla de huesos el modelo podia romper el juego
(crash en BObjChainA_Build, protegido desde la ronda 52). El script solo LEE; no cambia nada.

Uso:  python -I audit_model_files.py [carpeta_de_instalacion]
Salida: lista de archivos con entradas fuera del archivo, y un resumen. Codigo de salida 1 si hay alguno.
"""
import os
import pathlib
import struct
import sys

DEF = pathlib.Path(os.environ.get("LOCALAPPDATA", str(pathlib.Path.home()))) / "Programs" / "BT3TagTeam-v05"


def check(path):
    data = path.read_bytes()
    size = len(data)
    if size < 8:
        return "vacio o demasiado corto (%d bytes)" % size, []
    count = struct.unpack_from("<I", data, 0)[0]
    if count == 0 or count > 4096 or (count + 2) * 4 > size:
        return None, []  # no es una tabla de entradas (otro formato: retrato, sonido...): no se juzga
    words = struct.unpack_from("<%dI" % (count + 2), data, 0)
    bad = []
    for n in range(count + 1):
        a, b = words[n], words[n + 1]
        if b != a and (a >> 2 << 2) >= size:
            bad.append((n, a))
    return None, bad


PLAN = pathlib.Path("C:/BT3-Native/r26_roster_plan.csv")
KIND = {0: "traje 1", 1: "traje 2", 2: "traje 3", 3: "traje 4", 4: "traje 1 danado", 5: "traje 2 danado",
        6: "traje 3 danado", 7: "traje 4 danado", 8: "animaciones", 9: "ataques", 10: "retrato"}


def names():
    out = {}
    try:
        import csv
        with open(PLAN, encoding="utf-8") as fh:
            for r in csv.DictReader(fh, delimiter=";"):
                try:
                    out[int(r["id"])] = r.get("nombre", "")
                except (KeyError, ValueError):
                    pass
    except OSError:
        pass
    return out


def who(fid, nm):
    """Archivos 12000+ del mega roster: 12000 + (luchador - 557) * 12 + parte (extract_r26_assets.py)."""
    if fid < 12000:
        return ""
    cid, part = 557 + (fid - 12000) // 12, (fid - 12000) % 12
    return f"  [luchador {cid} {nm.get(cid, '')}, {KIND.get(part, 'parte %d' % part)}]"


def main(argv):
    root = pathlib.Path(argv[0]) if argv else DEF
    nm = names()
    mods = root / "data" / "gamedata" / "mods"
    if not mods.is_dir():
        print("No existe", mods)
        return 2
    total = 0
    broken = []
    for pak in sorted(p for p in mods.iterdir() if p.is_dir() and p.name.startswith("pak")):
        for f in sorted(pak.glob("*.bin")):
            total += 1
            err, bad = check(f)
            if err or bad:
                broken.append((f, err, bad))
    for f, err, bad in broken:
        rel = f.relative_to(mods)
        if err:
            print(f"{rel}: {err}")
        else:
            first = ", ".join(f"entrada {n} -> 0x{a:X}" for n, a in bad[:4])
            more = f" (+{len(bad) - 4} mas)" if len(bad) > 4 else ""
            fid = int(f.stem) if f.stem.isdigit() else -1
            print(f"{rel}: {len(bad)} entradas fuera del archivo ({f.stat().st_size} bytes): {first}{more}{who(fid, nm)}")
    print(f"\nRevisados {total} archivos; con problemas: {len(broken)}")
    return 1 if broken else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
