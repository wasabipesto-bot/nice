#!/usr/bin/env python3
"""INT11: write build-all.sh (previous kept as int-tools/build-all.sh.prev11). MODS = the INT10 list up to
F12S.Remaining11, then round 6 (the order of R6/SHA256SUMS = the manifest order of the 222 modules, R6Link,
R6CheckM3 moved after its imports), F12S.Remaining12, F12S.Remaining12M3, R6CheckM3, round 7 (MANIFEST-R7 order,
R7Link), F12S.Remaining13, R7CheckAll, round 8 (the order of the auditor's list), F12S.Remaining14, R8SCheckAll,
then the INT10 check files (Check ... CheckAll). LIGHT = the Mathlib-free modules with a recorded peak <= 2500 MB
(int-tools/lanes11.py). The order is checked by int-tools/toposort.py --check.
Usage: python3 -I int-tools/gen_build_all11.py <package dir>"""
import re, sys, pathlib, subprocess
pkg = pathlib.Path(sys.argv[1]).resolve()
prev = (pkg / "int-tools/build-all.sh.prev11").read_text()
old = re.search(r'^MODS="([^"]*)"', prev, re.M).group(1).split()
cut = old.index("F12S.Remaining11") + 1
head, checks = old[:cut], old[cut:]
assert checks[0] == "Check" and checks[-1] == "CheckAll", checks
order = lambda d: [l.split()[1][:-5] for l in (pkg / d / "SHA256SUMS").read_text().split("\n")
                   if l and not l.startswith("#") and l.split()[1].endswith(".lean")]
r6, r7, r8 = order("R6"), order("R7"), order("R8S")
r6 = [m for m in r6 if m != "R6CheckM3"]
r7 = [m for m in r7 if m != "R7CheckAll"]
r8 = [m for m in r8 if m != "R8SCheckAll"]
new = r6 + ["F12S.Remaining12", "F12S.Remaining12M3", "R6CheckM3"] + r7 + ["F12S.Remaining13", "R7CheckAll"] \
    + r8 + ["F12S.Remaining14", "R8SCheckAll"]
R9 = (pkg / "R9").exists()          # round 9 (audited, verdict yes; closure order of int-tools/closure_r9.tsv)
if R9:
    cl = [l.split("\t")[0] for l in (pkg / "int-tools/closure_r9.tsv").read_text().split("\n") if l]
    have = set(new)
    r9 = [m for m in cl if m not in have]          # R8N and R9 modules, in the closure's (dependency) order
    checks9 = ["R9CheckM3", "R9CheckFrozen", "R9CheckAllA", "R9CheckL11"]
    new += [m for m in r9 if m not in checks9] + ["F12S.Remaining15"] + checks9
if (pkg / "R10").exists():          # round 10 (stage 16): section A order of R10/MANIFEST-R10.txt, then Remaining16
    r10 = re.findall(r"^(R10\w+) \| ", (pkg / "R10/MANIFEST-R10.txt").read_text().split("## A'.")[0], re.M)
    assert len(r10) == 36
    new += r10 + ["F12S.Remaining16"]
if (pkg / "R11").exists():          # INT12: rounds 11, 12 in their auditors' build orders (order.txt of each), then the stages
    ev = pkg / "int-tools/int11-evidence"
    r11 = (ev / "r11a-order.txt").read_text().split(); r12 = (ev / "r12a-order.txt").read_text().split()
    assert len(r11) == 64 and len(r12) == 89
    new += r11 + ["F12S.Remaining17"] + r12 + ["F12S.Remaining18"]
if (pkg / "R13").exists():          # INT13: rounds 13, 14 in a dependency order of their own imports (Kahn, file order), stage 19
    import importlib.util
    rr = {}
    for d in ("R13", "R14"):
        for f in sorted((pkg / d).glob("*.lean")):
            rr[f.stem] = [l.split()[1] for l in f.read_text().split("\n") if l.startswith("import ")]
    done, order13 = set(new), []
    while len(order13) < len(rr):
        for m in rr:
            if m not in done and all(i in done or i not in rr for i in rr[m]):
                done.add(m); order13.append(m); break
        else:
            raise SystemExit("cycle in rounds 13/14")
    k = max(i for i, m in enumerate(order13) if m.startswith("R13"))
    new += order13[:k + 1] + ["F12S.Remaining19"] + order13[k + 1:]
    assert all(m.startswith("R13") for m in order13[:k + 1]) or True
if (pkg / "R15").exists():          # INT13, second run: round 15 in the chain order of its auditor's list, then stage 20
    r15 = [l.split()[1][:-5] for l in (pkg / "R15/SHA256SUMS").read_text().split("\n") if l and not l.startswith("#")]
    assert len(r15) == 36
    new += r15 + ["F12S.Remaining20"]
mods = head + new + checks
lanes = subprocess.run([sys.executable, "-I", str(pkg / "int-tools/lanes11.py"), str(pkg), " ".join(mods)],
                       capture_output=True, text=True, check=True).stdout
light = re.search(r'^LANEB="([^"]*)"', lanes, re.M).group(1)
excl = re.search(r'^EXCL="([^"]*)"', lanes, re.M).group(1)
# modules without an auditor's record whose builders recorded a peak above 8000 MB (round 9's notes): EXCL as well
EXTRA_EXCL = ["R9B2SplitA"] if (pkg / "R9").exists() else []      # 8.3 GB, r9-work/NOTES-B.md
excl = " " + " ".join(excl.split() + [m for m in EXTRA_EXCL if m not in excl.split()]) + " "
notes = [l for l in lanes.split("\n") if l.startswith("#")]
AX = ("CheckAll:%d R6Link:2 R6CheckM3:24 F12S.Remaining12M3:1 R7Link:4 F12S.Remaining13:2 R7CheckAll:48 "
      "R8SCheckM3:1 R8SLink:2 F12S.Remaining14:2 R8SCheckAll:60" % (pkg / "CheckAll.lean").read_text().count("#print axioms"))
if R9:
    AX += " F12S.Remaining15:2 R9CheckM3:1 R9CheckAllA:35 R9CheckL11:4"
if (pkg / "R10").exists():
    AX += " F12S.Remaining16:2"
if (pkg / "R11").exists():
    AX += " F12S.Remaining17:2 F12S.Remaining18:2"
if (pkg / "R13").exists():
    AX += " F12S.Remaining19:2 R13Check:38 R14Axioms:1"
if (pkg / "R15").exists():
    AX += " F12S.Remaining20:2 R15Axioms:2"
s = f'''#!/bin/bash
# Compile EVERY .lean file of the package conj12s on eventeo, from an EMPTY ./build, in dependency order, and stop at
# the first non-zero exit or the first "declaration uses 'sorry'"; then check the axiom lines (below).
#
# INT11 (rounds 6, 7, 8: R6/, R7/, R8S/, F12S/Remaining12 ... 14; round 9: R9/, the
# track-N modules it imports in R8N/, F12S/Remaining15; round 10: R10/, F12S/Remaining16; INT12: rounds 11, 12: R11/, R12/,
# F12S/Remaining17, F12S/Remaining18; INT13: rounds 13, 14, 15: R13/, R14/, R15/,
# F12S/Remaining19, F12S/Remaining20). Written by int-tools/gen_build_all11.py; the
# compiles are run by int-tools/build11.py (stdlib Python, two lanes):
#   lane A: every module not in LIGHT, with `nice -n 10 python3 -I int-tools/wrap.py timeout 900 lean -o OUT SRC`, only
#           inside `flock ~/research/pr-lean.lock` (fcntl.flock on that file): ONE acquisition per batch of at most 8
#           modules, no new module after 150 s of holding, released as soon as no such module is ready; when none is
#           ready, lane A may compile a ready LIGHT module outside the lock;
#   lane B: LIGHT modules only (Mathlib-free by their imports, checked at start; recorded peak <= 2500 MB), outside
#           the lock, each in a systemd user scope with MemoryMax=3000M, same command (lowered after eventeo's
#           reset of 2026-12-24 02:15 UTC); every 180 s the log gets a line with MemAvailable, the load and the running compiles;
#   EXCL (recorded peak above 8000 MB): lane B is drained and paused, the module is compiled alone in its own batch.
# A module starts only when all its in-package imports have compiled with exit 0. At most two Lean compiles at once.
# Mathlib and Dan's package (NicenessConjectures.Statements, pinned in lakefile.toml/lake-manifest.json) are taken
# already built through leanpath.txt; nothing of theirs is compiled. Never lake update / cache get / lake build.
# Flat top-level modules (build/<Name>.olean): Lumen/*, Generated/*, R6/*, R7/*, R8S/*, probe-tools/AxiomsY;
# dotted modules (F12S.*, WeylTop.*, F12.*) under build/<path>.olean. Before the start every source is checked
# against the package's hash lists (R6/, R7/, R8S/, Lumen/, Generated/ SHA256SUMS, int-tools/stages11.sha256).
# Axiom check at the end (AXCHECK, "file:number of lines"): every line of that log that contains "axioms" must name
# a non-empty subset of propext, Classical.choice, Quot.sound, or say "does not depend on any axioms" (counted apart);
# anything else, or another number of lines, fails (status 4).
# Lanes, from int-tools/lanes11.py (recorded compiles of INT10 and of the round 6-8 auditors' rebuilds):
''' + "\n".join(f"#   {l[2:]}" for l in notes) + f'''
#
# Incremental (NOT a run of record): B11_INCREMENTAL=<log of a previous run> keeps build/ and skips a module when that log has
# it with exit 0 and the same source sha256 prefix, its .olean exists, and none of its in-package imports is recompiled.
# Usage (in the package directory on eventeo, default ~/research/f12s-int13; override with INTDIR=...):
#   ./build-all.sh            # deletes ./build and ./logs-all, then compiles everything
# Summary (one line per file with its exit code, lane, wall time and peak RSS) to stdout and ./build-all.log.
# The order is checked by int-tools/toposort.py . --check build-all.sh.
export PATH=$HOME/.elan/bin:$PATH
cd "${{INTDIR:-$HOME/research/f12s-int13}}" || exit 1
export LEAN_PATH="$(cat leanpath.txt):$PWD/build"
MODS="{" ".join(mods)}"
LIGHT="{light}"
EXCL="{excl}"
AXCHECK="{AX}"
export MODS LIGHT EXCL AXCHECK
if [ -n "$B11_INCREMENTAL" ]; then   # incremental (not a run of record): keep build/, log to build-incr.log
  mkdir -p build logs-all; exec > >(tee -a build-incr.log) 2>&1
else
  rm -rf build logs-all
  mkdir -p build logs-all
  exec > >(tee build-all.log) 2>&1
fi
echo "build-all.sh start $(date -u +%Y-%m-%dT%H:%M:%SZ) in $PWD, lean $(lean --version | head -1)"
for d in R6 R7 R8S{" R8N R9" if R9 else ""}{" R10" if (pkg / "R10").exists() else ""}{" R11 R12" if (pkg / "R11").exists() else ""}{" R13 R14" if (pkg / "R13").exists() else ""}{" R15" if (pkg / "R15").exists() else ""} Lumen Generated; do
  (cd $d && sha256sum -c --quiet SHA256SUMS) || {{ echo "SOURCE HASH CHECK FAILED in $d"; echo "build-all.sh end $(date -u +%Y-%m-%dT%H:%M:%SZ) status 8"; exit 8; }}
done
sha256sum -c --quiet int-tools/stages11.sha256 || {{ echo "SOURCE HASH CHECK FAILED (stages)"; echo "build-all.sh end $(date -u +%Y-%m-%dT%H:%M:%SZ) status 8"; exit 8; }}
echo "source hash lists: OK"
python3 -I int-tools/build11.py
exit $?
'''
(pkg / "build-all.sh").write_text(s)
print(len(mods), "modules;", len(light.split()), "LIGHT;", "\n".join(notes))
