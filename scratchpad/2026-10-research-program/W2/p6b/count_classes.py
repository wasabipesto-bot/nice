#!/usr/bin/env python3
"""Count admissible bases and root classes in ranges [lo, hi] (for the cost estimate).
Usage: count_classes.py lo1 hi1 [lo2 hi2 ...]"""
import sys

args = list(map(int, sys.argv[1:]))
for lo, hi in zip(args[::2], args[1::2]):
    nb = nc = 0
    for b in range(lo, hi + 1):
        if b % 5 == 1 or b % 4 == 3:
            continue
        m = b - 1
        t = b * (b - 1) // 2 % m
        k = sum(1 for r in range(m) if (r * r * (r + 1) - t) % m == 0)
        nb += 1
        nc += k
    print(f"range {lo}-{hi}: admissible bases {nb}, root classes {nc}", flush=True)
