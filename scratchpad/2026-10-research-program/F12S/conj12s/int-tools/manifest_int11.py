#!/usr/bin/env python3
"""INT11: the manifest of the built tree from build-all.log (and, if given, logs of later incremental compiles in the
same line format): module, source path, full sha256 of the source (from the package file on ivory), exit, UTC
start-end, wall s, peak RSS GiB, lane. Writes int-tools/MANIFEST-INT11.tsv in the build order.
Usage: python3 -I int-tools/manifest_int11.py <package dir> [extra log ...]"""
import hashlib, re, sys, pathlib
pkg = pathlib.Path(sys.argv[1]).resolve()
logs = [pkg / "build-all.log"] + [pathlib.Path(a) for a in sys.argv[2:]]
rows, seen = [], {}
for lg in logs:
    for l in lg.read_text().split("\n"):
        m = re.match(r"=== (\S+) \((\S+), sha256 ([0-9a-f]{16})\) exit (\d+) (\S+) \[wall ([\d.]+) s, peak RSS ([\d.]+) GiB.*\] lane (\S+)", l)
        if not m: continue
        mod, src, h16, e, t, w, pk, lane = m.groups()
        h = hashlib.sha256((pkg / src).read_bytes()).hexdigest()
        assert h.startswith(h16), (mod, "source on ivory differs from the compiled one")
        seen[mod] = len(rows); rows.append([mod, src, h, e, t, w, pk, lane, lg.name])
out = ["# module\tsource\tsha256\texit\tUTC start-end\twall_s\tpeak_GiB\tlane\tlog"] + ["\t".join(r) for r in rows]
(pkg / "int-tools/MANIFEST-INT11.tsv").write_text("\n".join(out) + "\n")
print(len(rows), "rows;", sum(r[3] == "0" for r in rows), "exit 0; distinct modules", len(seen))
