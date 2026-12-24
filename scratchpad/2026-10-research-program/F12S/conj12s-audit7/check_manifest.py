# Check every row of MANIFEST-INT11.tsv against the file on ivory; compare with ship11.list / ivory-src11.sha256;
# list package .lean files not in the manifest. Usage: python3 -I check_manifest.py <pkgdir>
import hashlib, pathlib, sys
pkg = pathlib.Path(sys.argv[1])
rows = [l.split("\t") for l in (pkg/"int-tools/MANIFEST-INT11.tsv").read_text().split("\n")[1:] if l.strip()]
ok = bad = 0; mods = []; srcs = set()
for r in rows:
    m, s, h, ex = r[0], r[1], r[2], r[3]
    mods.append(m); srcs.add(s)
    hh = hashlib.sha256((pkg/s).read_bytes()).hexdigest()
    if hh == h and ex == "0": ok += 1
    else: bad += 1; print("MISMATCH", m, s, h, hh, ex)
print(f"manifest rows {len(rows)}, distinct modules {len(set(mods))}, OK {ok}, bad {bad}")
logs = {}
for r in rows: logs[r[8]] = logs.get(r[8], 0) + 1
print("rows by log:", logs)
ship = set((pkg/"int-tools/ship11.list").read_text().split())
print("manifest sources not in ship11.list:", sorted(srcs - ship))
iv = {}
for l in (pkg/"int-tools/ivory-src11.sha256").read_text().split("\n"):
    if l.strip() and not l.startswith("#"):
        h, f = l.split(None, 1); iv[f.lstrip("*")] = h
diff = [f for f in iv if (pkg/f).exists() and hashlib.sha256((pkg/f).read_bytes()).hexdigest() != iv[f]]
miss = [f for f in iv if not (pkg/f).exists()]
print(f"ivory-src11.sha256 entries {len(iv)}: now differing {len(diff)}, missing {len(miss)}")
for f in diff: print("  CHANGED since ship11:", f)
allLean = {str(p.relative_to(pkg)) for p in pkg.rglob("*.lean")}
print("package .lean files", len(allLean), "; not in manifest:")
for f in sorted(allLean - srcs): print("  ", f)
mods_sh = None
for l in (pkg/"build-all.sh").read_text().split("\n"):
    if l.startswith('MODS="'): mods_sh = l[6:-1].split()
print("build-all.sh MODS", len(mods_sh), "== manifest order:", mods_sh == mods)
