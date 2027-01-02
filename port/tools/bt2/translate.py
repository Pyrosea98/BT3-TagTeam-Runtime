"""The story's text in another language: the game's folder gets a second set of BT2's text files, built like the disc's own.
usage: translate.py <game folder> <folder of the translation>

The translation is the player's own (es_*.txt: "#text file", then "number of the line, its text"); neither it nor the disc's
text may be committed. A line that is said again elsewhere need only be there once. What has no translation stays as it is."""
import pathlib
import re
import struct
import sys

OWN = 190000  # added to the text file's number (bt2_story.c, BT2_TEXT_ES)


def lines(data):
    count = struct.unpack_from("<I", data)[0]
    at = struct.unpack_from(f"<{count + 1}I", data, 4)
    for i in range(count):
        a = b = at[i] & ~3
        while b + 2 <= len(data) and data[b:b + 2] != b"\0\0":
            b += 2
        yield data[a:b].decode("utf-16-le").lstrip("\ufeff") if at[i + 1] > at[i] else ""


def key(text):
    return re.sub(r"\s+", " ", text.replace("\u3000", " ").replace("\ufeff", "")).strip()


def pack(texts):
    head, body, at = 4 * (len(texts) + 2), b"", []
    for text in texts:
        at.append(head + len(body))
        if text:
            raw = ("\ufeff" + text).encode("utf-16-le") + b"\0\0"
            body += raw + b"\0" * (-len(raw) % 16)
    at.append(head + len(body))
    return struct.pack(f"<{len(at) + 1}I", len(texts), *at) + body + b"\0" * 16


def main():
    folder = pathlib.Path(sys.argv[1]) / "mods/pzs3us2"
    told, n = {}, None
    for part in sorted(pathlib.Path(sys.argv[2]).glob("es_*.txt")):
        for row in part.read_text(encoding="utf-8").splitlines():
            if row.startswith("#"):
                n = int(row[1:])
            elif row.strip():
                i, text = row.split(" ", 1)
                assert (n, int(i)) not in told, f"{part.name}: {n}.{i} twice"
                told[n, int(i)] = text.strip()
    numbers = [int(x) for x in (pathlib.Path(sys.argv[2]) / "files.txt").read_text().split()]
    texts = {n: list(lines((folder / f"{100000 + n}.bin").read_bytes())) for n in numbers}
    for (n, i) in told:
        assert n in texts and i < len(texts[n]) and texts[n][i], f"there is no line {n}.{i}"
    again = {}
    for (n, i), text in told.items():
        again.setdefault(key(texts[n][i]), text)
    missing = 0
    for n, old in texts.items():
        new = [told.get((n, i)) or again.get(key(t)) or t for i, t in enumerate(old)]
        missing += sum(1 for i, t in enumerate(old) if re.search("[A-Za-z]", t) and (n, i) not in told and key(t) not in again)
        (folder / f"{OWN + n}.bin").write_bytes(pack(new))
    names = pathlib.Path(sys.argv[2]) / "chapters_es.txt"  # the chapters' titles, one a line as names.py writes them
    if names.exists():
        assert len(names.read_text(encoding="utf-8").splitlines()) == 207, "there are 207 chapters"
        (folder / "bt2_chapters_es.txt").write_bytes(names.read_bytes().replace(b"\r\n", b"\n"))
    print(f"{len(texts)} text files, {len(told)} lines translated, {missing} left as they were -> {folder}")


if __name__ == "__main__":
    main()
