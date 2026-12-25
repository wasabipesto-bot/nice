#!/usr/bin/env python3
"""INT11, round 9 (written while its audit ran; the audit's list later found equal): copy the closure of R9M3, R9CheckM3, R9CheckFrozen,
R9CheckAllA, R9CheckL11 (int-tools/closure_r9.tsv, from int-tools/closure_r9.py; every sha256 there agrees with
F12S/r9-work/pkg/MANIFEST-R9.txt) byte-identical: round-9 sources (r9-work/src) into R9/, the track-N modules that
round 9 imports (r8-work/src, not R8S*) into R8N/; the round-6 and round-8 S modules of the closure are already in
R6/, R8S/ (checked equal). Not copied: R9CheckAll (imports F12S.Remaining15n), R9Follow65o (a proposal for a later
round), the H forms and their checks outside the closure, the rest of track N. Generators of r9-work/gen into
R9/gen/. Writes R9/SHA256SUMS, R8N/SHA256SUMS. Name-clash check first. Usage: python3 -I int-tools/copy11_r9.py <pkg>"""
import hashlib, shutil, sys, pathlib
pkg = pathlib.Path(sys.argv[1]).resolve(); F = pkg.parent
sha = lambda p: hashlib.sha256(p.read_bytes()).hexdigest()
rows = [l.split("\t") for l in (pkg / "int-tools/closure_r9.tsv").read_text().split("\n") if l]
assert all(r[3] == "yes" for r in rows)
ent = []
for m, o, h, _ in rows:
    if o.startswith("r9-work/"): ent.append(("R9", m, o, h))
    elif o.startswith("r8-work/") and not m.startswith("R8S"): ent.append(("R8N", m, o, h))
    else:
        d = "R6" if m.startswith("R6") else "R8S"
        assert sha(pkg / d / f"{m}.lean") == h, m
existing = {f.stem for d in ("Lumen", "Generated", "probe-tools", "R6", "R7", "R8S") for f in (pkg / d).glob("*.lean")}
existing |= {f.stem for f in pkg.glob("*.lean")} | {d.name for d in pkg.iterdir() if d.is_dir()}
clash = sorted({m for _, m, _, _ in ent} & existing)
print("entries:", len(ent), {d: sum(e[0] == d for e in ent) for d in ("R9", "R8N")}, "clashes:", clash or "none")
if clash: sys.exit("STOP: clash")
for d, m, o, h in ent:
    assert sha(F / o) == h
    dst = pkg / d / f"{m}.lean"; dst.parent.mkdir(exist_ok=True)
    if dst.exists(): assert dst.read_bytes() == (F / o).read_bytes(), dst
    else: shutil.copyfile(F / o, dst)
    assert dst.read_bytes() == (F / o).read_bytes()
gens = sorted(p for p in (F / "r9-work/gen").iterdir() if p.is_file() and p.suffix in (".py", ".sh", ".txt"))
(pkg / "R9/gen").mkdir(exist_ok=True)
for p in gens:
    shutil.copyfile(p, pkg / "R9/gen" / p.name)
shutil.copyfile(F / "r9-work/pkg/MANIFEST-R9.txt", pkg / "R9/MANIFEST-R9.txt")
hdr = {"R9": "# R9/: round 9 (field c12_62), byte-identical copies (INT11), equal to the audited list F12S/audit14-work/AUDITED-SHA256.txt: the round-9\n"
             "# modules of the closure of R9M3, R9CheckM3, R9CheckFrozen, R9CheckAllA, R9CheckL11 (int-tools/closure_r9.tsv;\n"
             "# hashes = MANIFEST-R9.txt). gen/: the generators. Check with: sha256sum -c SHA256SUMS (in this directory).\n",
       "R8N": "# R8N/: the track-N modules of round 8 that round 9's closure imports (INT11), byte-identical copies, equal to\n"
              "# the audited list F12S/audit14-work/AUDITED-SHA256.txt; nothing else of track N. Check with: sha256sum -c SHA256SUMS (in this directory).\n"}
for d in ("R9", "R8N"):
    out = [hdr[d]] + [f"# <- {o}\n{h}  {m}.lean\n" for dd, m, o, h in ent if dd == d]
    if d == "R9":
        out += [f"# <- r9-work/gen/{p.name}\n{sha(p)}  gen/{p.name}\n" for p in gens]
        out += [f"# <- r9-work/pkg/MANIFEST-R9.txt\n{sha(F / 'r9-work/pkg/MANIFEST-R9.txt')}  MANIFEST-R9.txt\n"]
    (pkg / d / "SHA256SUMS").write_text("".join(out))
print("copied and compared:", len(ent), "Lean files;", len(gens), "generator files")
