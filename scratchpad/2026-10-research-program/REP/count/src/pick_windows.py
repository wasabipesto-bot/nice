#!/usr/bin/env python3
"""Pick the 10^7-n cross-check windows at bases 24, 28, 32, 36 (both classes) from a recorded seed.
Whole class when N <= 10^7. Prints: b T lo hi offset."""
import csv, random, sys
seed = int(sys.argv[2]); rng = random.Random(seed); W = 10**7
for r in csv.DictReader(open(sys.argv[1])):
    b, T, lo, hi, N = (int(r[k]) for k in ("base", "T", "n_lo", "n_hi_exclusive", "N"))
    if b in (24, 28, 32, 36) and T in (b - 1, b + 1) and N > 0:
        off = 0 if N <= W else rng.randrange(0, N - W + 1)
        print(b, T, lo + off, min(hi, lo + off + W), off)
