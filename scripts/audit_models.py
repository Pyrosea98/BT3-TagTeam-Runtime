#!/usr/bin/env python3
"""Round 70: offline audit of the game's .bin files for the model damage the game refuses at run time.

The game (src/battle/bobj_a.c, BObjFile_GetEntry) reads a model file as a table of u32 offsets at its start and
leaves out an entry that points past the file (log: "model file N: entry K points past the file"); a fighter whose
model loses its entries is refused ("model refused") and, before round 64, crashed in BtlObjAnim_SamplePose.

This script applies the same test to every .bin under the game data, without running the game:
  - a file whose first word looks like a table length (8..4096, a multiple of 4) is read as such a table;
  - entry k is bad when it differs from the next one and (offset & ~3) >= the file size (the game's own test);
  - offsets 0x3F800000..0x4FFFFFFF are flagged "float-like" (a float written where an offset belongs, e.g.
    0x40A00000 = 5.0, seen in today's crash).
It is a heuristic: a .bin that is not a model but starts like a table can show up too. Files of 0 bytes are listed.

  python -I scripts/audit_models.py "<game>/data/gamedata" [out.tsv]
"""
import os
import struct
import sys


def audit_file(path):
    try:
        size = os.path.getsize(path)
    except OSError:
        return None
    if size == 0:
        return [('empty', -1, 0, 0)]
    with open(path, 'rb') as f:
        head = f.read(4096)
    if len(head) < 8:
        return None
    first = struct.unpack_from('<I', head, 0)[0]
    if first < 8 or first > 4096 or first % 4 or first > len(head):
        return None
    n = first // 4
    words = struct.unpack_from('<%dI' % n, head, 0)
    out = []
    for k in range(n - 1):
        off = words[k]
        if words[k + 1] != off and (off >> 2 << 2) >= size:
            out.append(('float-like' if 0x3F800000 <= off <= 0x4FFFFFFF else 'past-end', k, off, size))
    return out


def main():
    root = sys.argv[1] if len(sys.argv) > 1 else os.path.join(os.environ.get('LOCALAPPDATA', ''), 'Programs', 'BT3TagTeam-v05', 'data', 'gamedata')
    out_path = sys.argv[2] if len(sys.argv) > 2 else 'audit_models.tsv'
    files = bad = 0
    with open(out_path, 'w', encoding='utf-8', newline='\n') as out:
        out.write('file\tkind\tentry\toffset\tsize\n')
        for dirpath, _dirs, names in os.walk(root):
            for name in sorted(names):
                if not name.lower().endswith('.bin'):
                    continue
                files += 1
                path = os.path.join(dirpath, name)
                res = audit_file(path)
                if not res:
                    continue
                bad += 1
                rel = os.path.relpath(path, root)
                for kind, k, off, size in res:
                    out.write('%s\t%s\t%d\t0x%X\t0x%X\n' % (rel, kind, k, off, size))
    print('audit_models: %d .bin files read, %d with damage, list in %s' % (files, bad, out_path))


if __name__ == '__main__':
    main()
