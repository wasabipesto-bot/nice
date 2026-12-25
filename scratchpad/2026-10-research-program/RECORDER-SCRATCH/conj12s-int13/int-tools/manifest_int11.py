#!/usr/bin/env python3
"""INT11: the manifest of the built tree from build-all.log (and, if given, logs of later incremental compiles in the
same line format): module, source path, full sha256 of the source (from the package file on ivory), exit, UTC
start-end, wall s, peak RSS GiB, lane. Writes int-tools/MANIFEST-INT11.tsv: one row per module of build-all.sh's MODS, in that order, from its last compile line.
Usage: python3 -I int-tools/manifest_int11.py <package dir> [--out NAME] [extra log ...]  (INT12: --out MANIFEST-INT12.tsv build-incr.log build-incr12.log)"""
import hashlib, re, sys, pathlib
pkg = pathlib.Path(sys.argv[1]).resolve()
args = sys.argv[2:]
OUTNAME = "MANIFEST-INT11.tsv"
if args[:1] == ["--out"]:
    OUTNAME, args = args[1], args[2:]
logs = [pkg / "build-all.log"] + [pathlib.Path(a) for a in args]
rows, seen = [], {}
for lg in logs:
    for l in lg.read_text().split("\n"):
        m = re.match(r"=== (\S+) \((\S+), sha256 ([0-9a-f]{16})\) exit (\d+) (\S+) \[wall ([\d.]+) s, peak RSS ([\d.]+) GiB.*\] lane (\S+)", l)
        if not m: continue
        mod, src, h16, e, t, w, pk, lane = m.groups()
        seen[mod] = [mod, src, h16, e, t, w, pk, lane, lg.name]     # the last compile of a module counts
mods = re.search(r'^MODS="([^"]*)"', (pkg / "build-all.sh").read_text(), re.M).group(1).split()
missing = [m for m in mods if m not in seen]
assert not missing, ("modules of build-all.sh without a compile line", missing)
rows = [seen[m] for m in mods]          # the final tree, in the build order of build-all.sh
for r in rows:                          # the source on ivory must be the one last compiled
    h = hashlib.sha256((pkg / r[1]).read_bytes()).hexdigest()
    assert h.startswith(r[2]), (r[0], "source on ivory differs from the compiled one")
    r[2] = h
out = ["# module\tsource\tsha256\texit\tUTC start-end\twall_s\tpeak_GiB\tlane\tlog"] + ["\t".join(r) for r in rows]
(pkg / "int-tools" / OUTNAME).write_text("\n".join(out) + "\n")
print(len(rows), "rows;", sum(r[3] == "0" for r in rows), "exit 0; distinct modules", len(seen))
