#!/usr/bin/env python3
# sum the per-residue rref outputs (b = 26, K = 13) into one file of the same format
import sys, glob
from collections import defaultdict
acc = defaultdict(int); order = []
for fn in sorted(glob.glob(sys.argv[1] + "/out26_*.txt")):
    lines = open(fn).read().split("\n")
    assert "END" in lines, fn
    for line in lines:
        w = line.split()
        if not w or w[0] in ("#", "END"): continue
        key = tuple(w[:-1])
        if key not in acc: order.append(key)
        acc[key] += int(w[-1])
print("# rref b=26 q=13 K=13 r0=all (sum of 26 per-residue runs)")
for key in order: print(" ".join(key), acc[key])
print("END")
