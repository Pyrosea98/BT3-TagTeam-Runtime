"""Round 26: each new fighter's own voice bank from its ISO (header 03 00 00 00 40 00 00 00).
Slot <= 160: US1.AFS 0xBDA + slot (language 0) and 0xC7B + slot (language 1); Super ISO slot >= 165: PAKUS3
(slot - 165) * 26 + 22 (one bank, used for both languages). What-If slots >= 165 keep no bank (the voice donor stays).
Language 0 -> file 12000 + (id - 557) * 12 + 11, language 1 -> file 16000 + (id - 624). Writes r26_voice_manifest.json
(id -> 1|2 language mask) for gen_r26_tables.py and copies new files only into the game."""
import csv, json, re, struct, sys
from pathlib import Path
sys.path.insert(0, r"C:\BT3-Native")
from inspect_iso import find_iso_files
from extract_super_assets import read_entry, sync_staging
from extract_r26_assets import ISO, TARGET, read_afs_any

ROOT = Path(r"C:\BT3-Native")
STAGING = ROOT / "r26_voice_staging"
SIG = bytes.fromhex("0300000040000000")


def main():
    STAGING.mkdir(exist_ok=True)
    for old in STAGING.glob("*.bin"):
        old.unlink()
    assets = json.load(open(ROOT / "r26_assets_manifest.json"))
    rows = csv.DictReader(open(ROOT / "r26_roster_plan.csv", encoding="utf-8"), delimiter=";")
    vols, out = {}, {}
    for r in rows:
        cid, iso = int(r["id"]), r["iso"]
        m = re.match(r"^(\d+)", r["slot_traje"])
        if str(cid) not in assets or iso not in ISO or not m:
            continue
        slot = int(m.group(1))
        if iso not in vols:
            f = open(ISO[iso], "rb")
            fl = find_iso_files(f)
            v = {k[-7:-4]: o[0] for k, o in fl.items() if k.endswith(".AFS")}
            vols[iso] = (f, v["US1"], read_afs_any(f, v["US1"]), v.get("US3"), read_afs_any(f, v["US3"]) if "US3" in v else [])
        f, p1o, p1, p3o, p3 = vols[iso]
        if slot <= 160:
            banks = [read_entry(f, p1o, p1, 0xBDA + slot), read_entry(f, p1o, p1, 0xC7B + slot)]
        elif iso == "Super":
            b = read_entry(f, p3o, p3, (slot - 165) * 26 + 22)
            banks = [b, b]
        else:
            continue
        mask = 0
        for lang, b in enumerate(banks):
            if b[:8] == SIG and len(b) > 4096:
                n = 12000 + (cid - 557) * 12 + 11 if lang == 0 else 16000 + (cid - 624)
                (STAGING / f"{n:05d}.bin").write_bytes(b)
                mask |= 1 << lang
        if mask:
            out[cid] = mask
    (ROOT / "r26_voice_manifest.json").write_text(json.dumps(out), encoding="utf-8")
    print(f"{len(out)} fighters with their own voice bank ({sum(1 for m in out.values() if m == 3)} in both languages)")
    sync_staging(STAGING, TARGET)


if __name__ == "__main__":
    main()
