#!/usr/bin/env python3
"""Print the totals of a DIAG log in slow.py's output format (same code as diagcheck.sh's extractor). usage: logtot.py LOG"""
import sys
tot = {}; vec = {}; csum = 0
for line in open(sys.argv[1]):
    p = line.split()
    if p[0] != "C": continue
    for x in p[6:]:
        k, v = x.split("=")
        if k in ("cls", "n0", "excalls"): continue
        if k in ("lev", "maxp"):
            hv = list(map(int, v.split(","))); vec[k] = hv if k not in vec else [i + j for i, j in zip(vec[k], hv)]
        elif k == "csum": csum = (csum + int(v)) & ((1 << 64) - 1)
        else: tot[k] = tot.get(k, 0) + int(v)
print(" ".join(f"{k}={tot[k]}" for k in ("cand", "s0", "s1", "pb")) + f" csum={csum} lev={','.join(map(str, vec['lev']))} maxp={','.join(map(str, vec['maxp']))}")
