#!/usr/bin/env python3
"""INT13: copy rounds 13 and 14 byte-identical into R13/ and R14/ (round 15 later, on the director's word).
Reference lists (the stand-alone auditors' own):
  round 13: F12S/audit19-work/p2/ivory-src.sha256 (92 = r13-work/src/), gen.sha256 (211 generated, in
            audit19-work/p2/gen/), runs-sources.sha256 (169 run modules, sources of record in audit19-work/p2/gen/),
            extra-src.sha256 (R13Defs.lean, from the sketch F12S/sketch/round13/);
  round 14: F12S/audit20-work/p2/integration-src.sha256 (114 = r14-work/src/, incl. runs.txt, order.txt).
Every source is checked against its list before copying and each copy after; a file on two lists (round 13's 37 glue
modules and R13Fin are in src/ and gen/) must agree. Generated text files (exc.lean.txt, order.txt, runs.txt) go to
R13/gen-text/, R14's two text files to R14/gen-text/. Name-clash check first. Writes R13/SHA256SUMS, R14/SHA256SUMS.
Usage: python3 -I -B int-tools/copy13.py <package dir>"""
import hashlib, shutil, sys, pathlib
pkg = pathlib.Path(sys.argv[1]).resolve(); F = pkg.parent
sha = lambda p: hashlib.sha256(p.read_bytes()).hexdigest()
def lst(p):
    return {l.split()[1]: l.split()[0] for l in (F / p).read_text().split("\n") if l.strip()}
existing = {f.stem for f in pkg.rglob("*.lean") if f.parts[len(pkg.parts)] not in ("R13", "R14")}
existing |= {d.name for d in pkg.iterdir() if d.is_dir() and d.name not in ("R13", "R14")}
plan = []   # (round dir, target relative path, source path relative to F12S/, expected sha256, family)
# round 13
src13, gen13 = lst("audit19-work/p2/ivory-src.sha256"), lst("audit19-work/p2/gen.sha256")
runs13, extra13 = lst("audit19-work/p2/runs-sources.sha256"), lst("audit19-work/p2/extra-src.sha256")
assert (len(src13), len(gen13), len(runs13), len(extra13)) == (92, 211, 169, 1)
assert set(src13) == {f.name for f in (F / "r13-work/src").iterdir() if f.is_file()}
for n in set(src13) & set(gen13):
    assert src13[n] == gen13[n], ("src and gen disagree", n)
for n in runs13:
    assert gen13.get(n) == runs13[n], ("runs list and gen list disagree", n)
for n, h in src13.items():
    fam = "glue" if n.startswith("R13Glue_") else ("R13Fin" if n == "R13Fin.lean" else "hand-written or check")
    plan.append(("R13", n, f"r13-work/src/{n}", h, fam))
for n, h in gen13.items():
    if n in src13: continue
    if n.endswith(".lean"):
        plan.append(("R13", n, f"audit19-work/p2/gen/{n}", h, "run" if n.startswith("R13Run") else n[:-5]))
    else:
        plan.append(("R13", f"gen-text/{n}", f"audit19-work/p2/gen/{n}", h, "text"))
for n, h in extra13.items():
    plan.append(("R13", n, f"sketch/round13/{n}", h, "frozen definitions (sketch)"))
# round 14
src14 = lst("audit20-work/p2/integration-src.sha256")
assert len(src14) == 114 and set(src14) == {f.name for f in (F / "r14-work/src").iterdir() if f.is_file()}
for n, h in src14.items():
    if n.endswith(".lean"):
        fam = ("run" if n.startswith("R14Run") else "glue" if n.startswith("R14Glue_") else "other")
        plan.append(("R14", n, f"r14-work/src/{n}", h, fam))
    else:
        plan.append(("R14", f"gen-text/{n}", f"r14-work/src/{n}", h, "text"))
mods = [t[1][:-5] for t in plan if t[1].endswith(".lean")]
assert len(mods) == len(set(mods)), "duplicate module"
clash = sorted(set(mods) & existing)
print("planned", len(plan), "files;", len(mods), "Lean modules; clashes:", clash or "none")
if clash: sys.exit("STOP: clash")
bad = [(d, n) for d, n, s, h, _ in plan if sha(F / s) != h]
if bad: sys.exit(("STOP: HASH MISMATCH", bad))
from collections import Counter
for d in ("R13", "R14"):
    out = [f"# {d}/: round {d[1:]} byte-identical copies (INT13); sha256 = the stand-alone auditor's lists (see int-tools/copy13.py);\n"
           f"# origin (relative to F12S/) and family in the comment above each hash. Check with: sha256sum -c SHA256SUMS (in this directory).\n"]
    for dd, n, s, h, fam in plan:
        if dd != d: continue
        dst = pkg / d / n; dst.parent.mkdir(parents=True, exist_ok=True)
        if dst.exists(): assert dst.read_bytes() == (F / s).read_bytes(), dst
        else: shutil.copyfile(F / s, dst)
        assert dst.read_bytes() == (F / s).read_bytes() and sha(dst) == h
        out.append(f"# <- {s} [{fam}]\n{h}  {n}\n")
    (pkg / d / "SHA256SUMS").write_text("".join(out))
    c = Counter(fam for dd, n, s, h, fam in plan if dd == d)
    print(d, sum(c.values()), "files, byte-identical:", dict(c))
