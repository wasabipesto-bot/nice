import hashlib, pathlib, sys
S = pathlib.Path(sys.argv[1]); L = pathlib.Path(sys.argv[2])
def h(p): return hashlib.sha256(p.read_bytes()).hexdigest()
files = [p for p in S.rglob("*") if p.is_file()]
print("files", len(files), "bytes", sum(p.stat().st_size for p in files))
big = max(files, key=lambda p: p.stat().st_size); print("largest", big.relative_to(S), big.stat().st_size)
print("compiled", [str(p.relative_to(S)) for p in files if p.suffix in (".olean", ".ilean", ".o", ".so", ".c") or "build/" in str(p.relative_to(S)) or ".lake" in str(p)][:5])
ok = bad = 0
for line in (S/"int-tools/MANIFEST-INT13.tsv").read_text().splitlines():
    if line.startswith("#") or not line.strip(): continue
    f = line.split("\t"); src, sh = f[1], f[2]
    p = S/src
    if p.is_file() and h(p) == sh: ok += 1
    else: bad += 1; print("MANIFEST MISMATCH", src)
print("manifest ok", ok, "bad", bad)
ok = bad = 0
for line in L.read_text().splitlines():
    sh, name = line.split(None, 1); name = name.strip().lstrip("*")
    p = S/name
    if p.is_file() and h(p) == sh: ok += 1
    else: bad += 1; print("PIN MISMATCH", name)
print("pinned ok", ok, "bad", bad)
live = pathlib.Path("F12S/conj12s"); diff = 0
for p in files:
    q = live/p.relative_to(S)
    if not q.is_file() or q.read_bytes() != p.read_bytes(): diff += 1
print("differs from live", diff, "live files", sum(1 for p in live.rglob('*') if p.is_file()))
