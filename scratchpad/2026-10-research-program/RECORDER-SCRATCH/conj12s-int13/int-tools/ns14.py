#!/usr/bin/env python3
"""INT13 repair (b), director's decision: rounds 13 and 14 both declare the root-level kernel-run theorems
r6_23_0…147, r6_24_0…147 (R13Run6_{23,24}_k against R14Run6_{23,24}_k). This script wraps round 14's 16 run files
R14Run6_{23,24}_k (k = 0…7) in `namespace R14Runs6` … `end R14Runs6` and adds the one line `open R14Runs6` to
R14Glue_23 and R14Glue_24 (after their last import line). Nothing else changes: no statement, no proof text, no import.
Input: the 18 PRISTINE files, exactly as in F12S/audit20-work/p2/integration-src.sha256 (refuses any other hash),
read from int-tools/ns14-pristine/ (copied there from F12S/r14-work/src/ on first use, hash-checked). Output: the
18 files in R14/. Re-runnable: it always starts from the pristine copies. Prints, per file, the pristine sha256, the
new sha256 and the inserted lines (line number in the new file).
Usage: python3 -I -B int-tools/ns14.py <package dir>"""
import hashlib, shutil, sys, pathlib
pkg = pathlib.Path(sys.argv[1]).resolve(); F = pkg.parent
NS = "R14Runs6"
sha = lambda b: hashlib.sha256(b).hexdigest()
aud = {l.split()[1]: l.split()[0] for l in (F / "audit20-work/p2/integration-src.sha256").read_text().split("\n") if l.strip()}
runs = [f"R14Run6_{i}_{k}.lean" for i in (23, 24) for k in range(8)]
glue = ["R14Glue_23.lean", "R14Glue_24.lean"]
pr = pkg / "int-tools/ns14-pristine"; pr.mkdir(exist_ok=True)
for n in runs + glue:
    p = pr / n
    if not p.exists():
        src = F / "r14-work/src" / n
        assert sha(src.read_bytes()) == aud[n], ("source of record differs from the audited hash", n)
        shutil.copyfile(src, p)
    assert sha(p.read_bytes()) == aud[n], ("REFUSED: pristine file not the audited one", n)
(pr / "SHA256SUMS").write_text("# the 18 pristine round-14 files (= F12S/audit20-work/p2/integration-src.sha256), input of int-tools/ns14.py\n"
                               + "".join(f"{aud[n]}  {n}\n" for n in runs + glue))
# the namespace name must occur nowhere else in the package's Lean files
others = [f for f in pkg.rglob("*.lean") if "ns14-pristine" not in f.parts and f.parent.name != "R14" or
          (f.parent.name == "R14" and f.name not in runs + glue)]
assert not any(NS in f.read_text() for f in others), "namespace name already used"
for n in runs + glue:
    t = (pr / n).read_text()
    lines = t.split("\n")
    assert t.endswith("\n")
    if n in runs:
        i = next(k for k, l in enumerate(lines) if l.startswith("theorem "))
        new = lines[:i] + [f"namespace {NS}"] + lines[i:-1] + [f"end {NS}", ""]
        ins = [(i + 1, f"namespace {NS}"), (len(new) - 1, f"end {NS}")]
    else:
        i = max(k for k, l in enumerate(lines) if l.startswith("import "))
        new = lines[:i + 1] + [f"open {NS}"] + lines[i + 1:]
        ins = [(i + 2, f"open {NS}")]
    out = "\n".join(new)
    # nothing else changes: removing the inserted lines gives the pristine text back
    back = [l for k, l in enumerate(new, 1) if (k, l) not in ins]
    assert "\n".join(back) == t, n
    (pkg / "R14" / n).write_text(out)
    print(f"{n}\tpristine {aud[n]}\tnew {sha(out.encode())}\tinserted " + "; ".join(f"l.{k}: {l}" for k, l in ins))
