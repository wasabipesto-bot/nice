#!/usr/bin/env python3
# compare my b = 26 class sizes with the author's W3/pt2/tree_26.txt (lines "T i r0 m N sumch", m = -1 units)
from collections import defaultdict
from fractions import Fraction
a = defaultdict(int); ach = defaultdict(int)
for line in open("../pt2/tree_26.txt"):
    w = line.split()
    if len(w) == 6 and w[0] == "T":
        i, r0, m, N, sc = map(int, w[1:])
        a[(i, m)] += N; ach[i] += sc
mine = {}; T = {}
for line in open("tree_26_K13.txt"):
    w = line.split()
    if w[0] == "U": mine[(int(w[1]), -1)] = int(w[2])
    if w[0] == "X": mine[(int(w[1]), int(w[2]))] = int(w[3])
    if w[0] == "T": T[int(w[1])] = int(w[2])
n = d = 0
for key, v in a.items():
    n += 1
    if mine.get(key) != v: d += 1; print("DIFF", key, v, mine.get(key))
print("class sizes compared (depth <= 12):", n, "differences:", d)
print("author's sum of children at depth 12 =", ach[12], "my T_13 =", T[13])
b = 26; P = 1
for k in range(1, 14):
    if k > 1: P *= b - 2 * (k - 1)
    r = Fraction(T[k], 22 * P)
    lq = Fraction(T[k + 1], (b - 2 * k) * T[k]) if k < 13 else None
    print(k, T[k], "T_k/(T1Pk)=%.4g" % float(r), "" if lq is None else "T_{k+1}/((b-2k)T_k)=%.4g" % float(lq))
