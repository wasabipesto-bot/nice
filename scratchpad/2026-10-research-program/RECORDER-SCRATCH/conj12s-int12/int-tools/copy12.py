#!/usr/bin/env python3
"""INT12: copy rounds 11 and 12 byte-identical into R11/ and R12/. Reference lists (the stand-alone auditors' own):
F12S/audit16-work/p2/ivory-src.sha256 (64 R11*.lean) and F12S/audit17-work/p2/ivory-src.sha256 (89 R12*.lean).
Each source in r11-work/src, r12-work/src is checked against its list before copying, each copy after; every name
on the lists must be present and every R11*/R12* file of the src folders must be on a list. Round 12's
extra-src.sha256 names the package's LayerSin (R9/LayerSin.lean, checked equal). Name-clash check first.
Writes R11/SHA256SUMS, R12/SHA256SUMS. Usage: python3 -I int-tools/copy12.py <package dir>"""
import hashlib, shutil, sys, pathlib
pkg = pathlib.Path(sys.argv[1]).resolve(); F = pkg.parent
sha = lambda p: hashlib.sha256(p.read_bytes()).hexdigest()
existing = {f.stem for f in pkg.rglob("*.lean") if not f.parts[len(pkg.parts)] in ("R11", "R12")}
existing |= {d.name for d in pkg.iterdir() if d.is_dir() and d.name not in ("R11", "R12")}
total = 0
for rnd, lst, srcdir in (("R11", "audit16-work/p2/ivory-src.sha256", "r11-work/src"),
                         ("R12", "audit17-work/p2/ivory-src.sha256", "r12-work/src")):
    L = [l.split() for l in (F / lst).read_text().split("\n") if l.strip()]
    names = {n for _, n in L}
    on_disk = {f.name for f in (F / srcdir).glob(f"{rnd}*.lean")}
    assert names == on_disk, (rnd, sorted(names ^ on_disk))
    clash = sorted({n[:-5] for n in names} & existing)
    assert not clash, (rnd, "clash", clash)
    out = [f"# {rnd}/: round {rnd[1:]} byte-identical copies (INT12) of F12S/{srcdir}/, sha256 = the stand-alone auditor's list\n"
           f"# F12S/{lst}. Check with: sha256sum -c SHA256SUMS (in this directory).\n"]
    (pkg / rnd).mkdir(exist_ok=True)
    for h, n in L:
        s = F / srcdir / n
        assert sha(s) == h, (rnd, n, "HASH MISMATCH")
        d = pkg / rnd / n
        if d.exists(): assert d.read_bytes() == s.read_bytes(), d
        else: shutil.copyfile(s, d)
        assert d.read_bytes() == s.read_bytes() and sha(d) == h
        out.append(f"{h}  {n}\n")
    (pkg / rnd / "SHA256SUMS").write_text("".join(out))
    print(rnd, len(L), "files: hashes equal to the auditor's list, copied and compared byte for byte")
    total += len(L)
for l in (F / "audit17-work/p2/extra-src.sha256").read_text().split("\n"):
    if l.strip():
        h, n = l.split()
        assert sha(pkg / "R9" / n) == h, n
        print("extra:", n, "= R9/" + n)
print("total", total)
