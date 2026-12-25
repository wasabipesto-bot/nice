#!/usr/bin/env python3
"""INT11: split the build into two lanes and estimate the run, from the imports and the recorded compiles.

Lane B (outside the Lean lock): modules that do not import Mathlib, directly or through the package: a module is
Mathlib-free iff every import is a package module that is itself Mathlib-free (any other import, `Mathlib.*`, Dan's
package, `Std`, ..., counts as Mathlib). Of those, only the ones whose recorded peak is at most CAP_MB go to lane B
(they run under a systemd memory limit of LANEB_MAX); the others, and every module without a recorded peak, go to
lane A (inside the lock, one at a time, as in INT10).
Recorded compiles: the INT10 package log (build-all.log, wrap.py lines) and the auditors' logs of rounds 6, 7, 8
copied into int-tools/int11-evidence/ (r6a-run2a.log, r6a-driver2b.log, r7a-driver.log, r8a-driver.log, and the
round-9 auditor's final log, r9a-driver.log, copied 02:05 UTC; the partial copy of 01:08 kept).
Usage: python3 -I int-tools/lanes11.py <package dir> [MODS from build-all.sh]  -> prints LANEB and the estimate."""
import re, sys, pathlib
pkg = pathlib.Path(sys.argv[1]).resolve()
CAP_MB = 2500
# the module table exactly as int-tools/toposort.py builds it
files = sorted(pkg.glob("F12S/**/*.lean")) + sorted(pkg.glob("Lumen/*.lean")) + sorted(pkg.glob("*.lean")) \
    + sorted(pkg.glob("probe-tools/*.lean")) + sorted(pkg.glob("WeylTop/**/*.lean")) + sorted(pkg.glob("F12/**/*.lean")) \
    + sorted(pkg.glob("Generated/*.lean")) + sorted(pkg.glob("R6/*.lean")) + sorted(pkg.glob("R7/*.lean")) \
    + sorted(pkg.glob("R8S/*.lean")) + sorted(pkg.glob("R8N/*.lean")) + sorted(pkg.glob("R9/*.lean")) + sorted(pkg.glob("R10/*.lean")) + sorted(pkg.glob("R11/*.lean")) + sorted(pkg.glob("R12/*.lean")) + sorted(pkg.glob("R13/*.lean")) + sorted(pkg.glob("R14/*.lean")) + sorted(pkg.glob("R15/*.lean"))
mod = {}
for f in files:
    r = f.relative_to(pkg)
    name = r.stem if (r.parts[0] in ("Lumen", "probe-tools", "Generated", "R6", "R7", "R8S", "R8N", "R9", "R10", "R11", "R12", "R13", "R14", "R15") or len(r.parts) == 1) \
        else ".".join(r.with_suffix("").parts)
    mod[name] = f
imps = {n: re.findall(r"^import\s+(\S+)", f.read_text(), re.M) for n, f in mod.items()}
free = {}
def isfree(n):
    if n in free: return free[n]
    free[n] = all(i in mod and isfree(i) for i in imps[n])
    return free[n]
for n in mod: isfree(n)

cost = {}   # module -> (wall s, peak MB, source)
ev = pkg / "int-tools/int11-evidence"
for line in (pkg / "build-all.log").read_text().split("\n"):
    m = re.match(r"=== (\S+) \(.*exit 0 .*\[wall ([\d.]+) s, peak RSS ([\d.]+) GiB", line)
    if m: cost[m.group(1)] = (float(m.group(2)), float(m.group(3)) * 1024, "INT10")
for line in (ev / "r6a-run2a.log").read_text().split("\n"):
    m = re.match(r"(\S+) exit 0 wall_s ([\d.]+) peak_MB (\d+)", line)
    if m: cost[m.group(1)] = (float(m.group(2)), float(m.group(3)), "R6 audit 2a")
for fn, tag in (("r6a-driver2b.log", "R6 audit 2b"), ("r7a-driver.log", "R7 audit"), ("r8a-driver.log", "R8 audit"),
                ("r9a-driver.log", "R9 audit")):
    for line in (ev / fn).read_text().split("\n"):
        m = re.match(r"(\S+) exit 0 \S+ wall ([\d.]+) s peak (\d+) MB", line)
        if m and m.group(1) in mod and (m.group(1) not in cost or cost[m.group(1)][2] != "INT10"):
            cost[m.group(1)] = (float(m.group(2)), float(m.group(3)), tag)

for fn in ("r13a-krun.log", "r14a-krun.log"):   # INT13: the round 13/14 auditors' runner logs (Mathlib-free runs)
    for line in (ev / fn).read_text().split("\n"):
        m = re.match(r"END (\S+) exit 0 wall_s ([\d.]+) (?:user_s [\d.]+ )?peak_rss_MB (\d+)", line)
        if m and m.group(1) in mod and m.group(1) not in cost:
            cost[m.group(1)] = (float(m.group(2)), float(m.group(3)), fn)
for fn in ("r10a-run.log", "r11a-run.log", "r12a-run.log", "r13a-A.run.log", "r13a-B.run.log", "r14a-A.run.log",
           "r14a-B.run.log"):   # INT12/INT13: the round 10-14 auditors' logs
    for line in (ev / fn).read_text().split("\n"):
        m = re.match(r"(\S+) exit 0 start \S+ wall ([\d.]+) s peak (\d+) MB", line)
        if m and m.group(1) in mod and m.group(1) not in cost:
            cost[m.group(1)] = (float(m.group(2)), float(m.group(3)), fn)
mods = sys.argv[2].split() if len(sys.argv) > 2 else list(mod)
laneB = [n for n in mods if free[n] and n in cost and cost[n][1] <= CAP_MB]
laneA = [n for n in mods if n not in laneB]
freeA = [n for n in laneA if free[n]]
miss = [n for n in mods if n not in cost]
wa = sum(cost[n][0] for n in laneA if n in cost); wb = sum(cost[n][0] for n in laneB)
print("LANEB=\" " + " ".join(laneB) + " \"")
excl = [n for n in laneA if n in cost and cost[n][1] > 8000]
print("EXCL=\" " + " ".join(excl) + " \"")
print(f"# modules {len(mods)}: lane A {len(laneA)} (recorded wall {wa/3600:.2f} h, {len([n for n in laneA if n not in cost])} "
      f"without a record), lane B {len(laneB)} (recorded wall {wb/3600:.2f} h, peak max "
      f"{max(cost[n][1] for n in laneB):.0f} MB)")
print("# Mathlib-free but in lane A (peak above cap or not recorded):",
      ", ".join(f"{n} ({cost[n][1]:.0f} MB)" if n in cost else f"{n} (no record)" for n in freeA))
print("# no record:", " ".join(miss))
heavy = sorted(((cost[n][1], n) for n in laneA if n in cost), reverse=True)[:8]
print("# heaviest lane-A peaks (MB):", ", ".join(f"{n} {p:.0f}" for p, n in heavy))
