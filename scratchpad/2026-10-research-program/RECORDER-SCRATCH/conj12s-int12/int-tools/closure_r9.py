#!/usr/bin/env python3
"""INT11 (round 9): the import closure of R9M3, R9CheckM3, R9CheckFrozen, R9CheckAllA, R9CheckL11 over
the round sources of record (F12S/r9-work/src, F12S/r8-work/src, F12S/r6-work/src and r6-work/gen/lean*), compared
with F12S/r9-work/pkg/MANIFEST-R9.txt (sha256 per module). Modules outside these sources (package, Lumen, Mathlib)
end the traversal. Prints a TSV: module, origin (relative to F12S/), sha256, manifest agrees (yes/no/absent).
Usage: python3 -I int-tools/closure_r9.py <package dir> > out.tsv"""
import hashlib, re, sys, pathlib
pkg = pathlib.Path(sys.argv[1]).resolve(); F = pkg.parent
roots = ["R9M3", "R9CheckM3", "R9CheckFrozen", "R9CheckAllA", "R9CheckL11"]
where = {}
for d in ["r6-work/gen/lean", "r6-work/gen/lean2", "r6-work/gen/lean3", "r6-work/gen/lean4", "r6-work/src",
          "r8-work/src", "r9-work/src"]:
    for f in sorted((F / d).glob("*.lean")):
        where[f.stem] = f        # later directories win (r9 over r8 over r6)
pkgmods = {f.stem for d in ("Lumen", "Generated", "probe-tools") for f in (pkg / d).glob("*.lean")} | \
          {f.stem for f in pkg.glob("*.lean")}
man = dict(re.findall(r"^(\S+)\s+([0-9a-f]{64})\s+\d+ lines \|", (F / "r9-work/pkg/MANIFEST-R9.txt").read_text(), re.M))
seen, order = set(), []
def visit(m):
    if m in seen: return
    seen.add(m)
    if m not in where or m in pkgmods or m.startswith(("F12S.", "Mathlib", "WeylTop", "F12.")): return
    for l in where[m].read_text().split("\n"):
        if l.startswith("import "): visit(l.split()[1])
    order.append(m)
for r in roots: visit(r)
for m in order:
    h = hashlib.sha256(where[m].read_bytes()).hexdigest()
    print(f"{m}\t{where[m].relative_to(F)}\t{h}\t" + ("yes" if man.get(m) == h else ("absent" if m not in man else "NO")))
