#!/usr/bin/env python3
"""INT11, round 10 (stage 16): copy the 36 modules of section A of F12S/r10-work/MANIFEST-R10.txt (the closure of
`c12_32_R10`, R10* only) from F12S/r10-work/src byte-identical into R10/, each sha256 checked against the manifest
before and after; the 17 check files of section B are not part of the package. Name-clash check first.
Writes R10/SHA256SUMS. Usage: python3 -I int-tools/copy11_r10.py <package dir>"""
import hashlib, re, shutil, sys, pathlib
pkg = pathlib.Path(sys.argv[1]).resolve(); F = pkg.parent
sha = lambda p: hashlib.sha256(p.read_bytes()).hexdigest()
man = (F / "r10-work/MANIFEST-R10.txt").read_text()
secA = man[man.index("## A."):man.index("## A'.")]
rows = re.findall(r"^(R10\w+) \| (F12S/r10-work/src/\S+) \| (\d+) \| ([0-9a-f]{64})$", secA, re.M)
assert len(rows) == 36, len(rows)
existing = {f.stem for d in ("Lumen", "Generated", "probe-tools", "R6", "R7", "R8S", "R8N", "R9") for f in (pkg / d).glob("*.lean")}
existing |= {f.stem for f in pkg.glob("*.lean")} | {d.name for d in pkg.iterdir() if d.is_dir() and d.name != "R10"}
clash = sorted({m for m, *_ in rows} & existing)
print("modules", len(rows), "clashes:", clash or "none")
if clash: sys.exit("STOP")
(pkg / "R10").mkdir(exist_ok=True)
out = ["# R10/: round 10 (field c12_32), byte-identical copies (INT11, stage 16): the 36 modules of section A of\n"
       "# F12S/r10-work/MANIFEST-R10.txt (sha256 there); audited as a stand-alone theorem (AUDIT-R10.md, phase 2).\n"
       "# Check with: sha256sum -c SHA256SUMS (in this directory).\n"]
for m, src, n, h in rows:
    s = F / src[len("F12S/"):]
    assert sha(s) == h, ("HASH MISMATCH", m)
    d = pkg / "R10" / f"{m}.lean"
    if d.exists(): assert d.read_bytes() == s.read_bytes()
    else: shutil.copyfile(s, d)
    assert d.read_bytes() == s.read_bytes() and sha(d) == h
    out.append(f"# <- {src[len('F12S/'):]}\n{h}  {m}.lean\n")
shutil.copyfile(F / "r10-work/MANIFEST-R10.txt", pkg / "R10/MANIFEST-R10.txt")
out.append(f"# <- r10-work/MANIFEST-R10.txt\n{sha(F / 'r10-work/MANIFEST-R10.txt')}  MANIFEST-R10.txt\n")
(pkg / "R10/SHA256SUMS").write_text("".join(out))
print("copied and compared 36 of 36")
