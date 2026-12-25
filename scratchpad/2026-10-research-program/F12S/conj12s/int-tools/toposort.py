#!/usr/bin/env python3
"""List every .lean file of the package (F12S/**, Lumen/*, root *.lean, probe-tools/*.lean) as a module, with its
in-package imports; print a dependency order (Kahn, ties broken by first appearance in a preferred order).
With --check FILE: verify that the MODS list in build-all.sh covers every file once and respects every import."""
import re, sys, pathlib
pkg = pathlib.Path(sys.argv[1])
files = sorted(pkg.glob("F12S/**/*.lean")) + sorted(pkg.glob("Lumen/*.lean")) + sorted(pkg.glob("*.lean")) \
    + sorted(pkg.glob("probe-tools/*.lean")) + sorted(pkg.glob("WeylTop/**/*.lean")) + sorted(pkg.glob("F12/**/*.lean")) \
    + sorted(pkg.glob("Generated/*.lean")) + sorted(pkg.glob("R6/*.lean")) + sorted(pkg.glob("R7/*.lean")) \
    + sorted(pkg.glob("R8S/*.lean")) + sorted(pkg.glob("R8N/*.lean")) + sorted(pkg.glob("R9/*.lean")) + sorted(pkg.glob("R10/*.lean")) + sorted(pkg.glob("R11/*.lean")) + sorted(pkg.glob("R12/*.lean")) + sorted(pkg.glob("R13/*.lean")) + sorted(pkg.glob("R14/*.lean")) + sorted(pkg.glob("R15/*.lean"))
# (INT11: R6/*.lean, R7/*.lean, R8S/*.lean, R8N/*.lean, R9/*.lean are the rounds' copies, top-level modules like Lumen/*)
# (INT10: Generated/*.lean are our generated files, top-level modules like Lumen/*)
# (INT7: WeylTop/** and F12/** are our own sources copied in, module names WeylTop.X and F12.X)
mod = {}
for f in files:
    r = f.relative_to(pkg)
    if r.parts[0] in ("Lumen", "probe-tools", "Generated", "R6", "R7", "R8S", "R8N", "R9", "R10", "R11", "R12", "R13", "R14", "R15") or len(r.parts) == 1:
        name = r.stem
    else:
        name = ".".join(r.with_suffix("").parts)
    assert name not in mod, name
    mod[name] = f
deps = {}
for n, f in mod.items():
    imps = re.findall(r"^import\s+(\S+)", f.read_text(), re.M)
    deps[n] = [i for i in imps if i in mod]
if len(sys.argv) > 3 and sys.argv[2] == "--check":
    txt = pathlib.Path(sys.argv[3]).read_text()
    m = re.search(r'^MODS="([^"]*)"', txt, re.M)
    order = m.group(1).split()
    assert len(order) == len(set(order)), "duplicate"
    missing = set(mod) - set(order); extra = set(order) - set(mod)
    pos = {n: i for i, n in enumerate(order)}
    bad = [(n, d) for n in order if n in deps for d in deps[n] if pos.get(d, 10**9) > pos[n]]
    print(f"files {len(mod)}, listed {len(order)}, missing {sorted(missing)}, extra {sorted(extra)}, order violations {bad}")
    sys.exit(1 if (missing or extra or bad) else 0)
done, out = set(), []
names = list(mod)
while len(out) < len(names):
    for n in names:
        if n not in done and all(d in done for d in deps[n]):
            done.add(n); out.append(n); break
    else:
        raise SystemExit("cycle")
print(" ".join(out))
