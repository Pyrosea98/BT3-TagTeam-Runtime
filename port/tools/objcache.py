"""Objects already made, kept by what they were made from (BT3_OBJCACHE=<folder>; without it nothing is kept).

The key is everything that decides an object: the command, the whole preprocessed source (every header included in it),
the build tools' own text and the compilers' files. A file whose key is known is copied; any other is compiled. No dates
are looked at, so a changed header can never leave an old object behind."""
import functools, hashlib, os, pathlib, shutil, subprocess

HERE = pathlib.Path(__file__).resolve().parent
DIR = os.environ.get("BT3_OBJCACHE", "")

@functools.lru_cache(None)
def tools():
    h = hashlib.sha256()
    for n in ("ptr32.py", "irfix.py", "eeconst.py", "toolchain.py", "undefined.py", "objcache.py"):
        h.update((HERE / n).read_bytes())
    for c in ("clang", "llc", "x86_64-w64-mingw32-gcc", "x86_64-w64-mingw32-g++", "x86_64-w64-mingw32-as", "gcc", "g++"):
        p = shutil.which(c)
        if p:
            s = os.stat(os.path.realpath(p))
            h.update(f"{os.path.realpath(p)} {s.st_size} {s.st_mtime_ns}\n".encode())
    return h.hexdigest()

def key(cmd, text):
    h = hashlib.sha256(tools().encode())
    h.update("\0".join(str(a) for a in cmd).encode() + b"\0\0")
    h.update(text if isinstance(text, bytes) else text.encode("utf-8", "surrogateescape"))
    return h.hexdigest()

def get(k, o):
    """True when the object of this key was known: it is now at o."""
    p = pathlib.Path(DIR) / k[:2] / k
    try:
        shutil.copyfile(p, o)
        os.utime(p)
    except OSError:
        return False
    return True

def put(k, o):
    p = pathlib.Path(DIR) / k[:2] / k
    p.parent.mkdir(parents=True, exist_ok=True)
    t = p.with_name(f"{k}.{os.getpid()}.tmp")
    shutil.copyfile(o, t)
    os.replace(t, p)

def run(cmd, **kw):
    """subprocess.run of one `compiler ... -c ... src -o obj`, through the store."""
    if not DIR:
        return subprocess.run(cmd, **kw)
    i = cmd.index("-o")
    o = cmd[i + 1]
    pre = [a for a in cmd[:i] + cmd[i + 2:] if a != "-c"] + ["-E"]
    r = subprocess.run(pre, cwd=kw.get("cwd"), capture_output=True)
    if r.returncode:
        return subprocess.run(cmd, **kw)  # let the real command say what is wrong
    k = key(cmd, r.stdout)
    if get(k, o):
        return subprocess.CompletedProcess(cmd, 0, "", "")
    r = subprocess.run(cmd, **kw)
    if r.returncode == 0:
        put(k, o)
    return r
