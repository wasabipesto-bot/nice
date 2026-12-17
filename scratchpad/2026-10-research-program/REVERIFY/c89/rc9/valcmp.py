#!/usr/bin/env python3
"""RC9 validation: compare M4 outputs RUNDIR/<B>/<n0>.txt with eventeo's log blocks, line for line,
ignoring only the last field of the S line (CPU seconds).  Usage: valcmp.py RUNDIR B:LOG [B:LOG ...]"""
import os
import sys
run = sys.argv[1]
n = bad = 0
for arg in sys.argv[2:]:
    b, log = arg.split(":")
    blk = []
    for line in open(log):
        p = line.split()
        blk.append(p)
        if p[0] != "S":
            continue
        exp = [x for x in blk[:-1]] + [p[:-1]]
        blk = []
        fn = os.path.join(run, b, f"{p[1]}.txt")
        if not os.path.exists(fn):
            continue
        got = [l.split() for l in open(fn).read().splitlines()]
        got = got[:-1] + [got[-1][:-1]]
        n += 1
        if got != exp:
            bad += 1
            print("DIFF", b, p[1], got, exp)
        else:
            print("same", b, p[1], " ".join(p[5:9]), "eventeo cpu", p[-1])
print(f"compared {n}, differing {bad}")
print("IDENTICAL" if n and not bad else "NOT IDENTICAL")
