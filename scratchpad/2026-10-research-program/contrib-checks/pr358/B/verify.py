"""Referee B, PR 358: second, independent construction of the long cells (cells = maximal intervals of the
unit between consecutive slow crossings; long iff length >= d(slope at the cell's left end)), compared unit
by unit with count.py's reading of 356's `Long` (candidate left ends r = 0 or a crossing, floor constant on
[r, r+d), r + d <= 1). Usage: python3 verify.py b [b ...]"""
import sys
from math import floor, ceil
from fractions import Fraction as Fr
import os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from count import long_float, depth, BANDS

def cells_long(q, b, k):
    G = lambda x: b * (x / b) ** q
    Gi = lambda y: b * (y / b) ** (1 / q)
    sl = lambda x: q * (x / b) ** (q - 1)
    cr = [Gi(m) - k for m in range(floor(G(k)) + 1, floor(G(k + 1)) + 1)]
    cr = [c for c in cr if 0 < c < 1]
    ends = [0.0] + cr + [1.0]
    return sum(1 for i in range(len(ends) - 1) if ends[i + 1] - ends[i] >= depth(sl(k + ends[i])))

for s in sys.argv[1:]:
    b = int(s); dis = 0; tot = 0; multi = 0
    for q, u, v in BANDS:
        A = ceil(b * u); B = floor(b * v)
        for k in range(A, B):
            c = cells_long(q, b, k); l = long_float(q, b, k)[0]
            multi += int(c > 1); tot += int(c > 0)
            dis += int((c > 0) != l)
    print(f"b={b}: units with a long cell {tot}, units with two or more {multi}, disagreements with Long reading {dis}")
