#!/usr/bin/env python3
"""Explore cube-template pairs: for each label t, the simplest pair (R, R') of polynomials with coefficients in
0..cmax, same coefficient multiset and same multiset of nonzero square coefficients, whose cube-multiset difference
has largest label t with coefficient +-1.  Usage: explore.py D cmax tmax"""
import itertools
import sys
from collections import defaultdict, Counter


def conv(a, b):
    out = [0] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        if x:
            for j, y in enumerate(b):
                if y:
                    out[i + j] += x * y
    return out


def main():
    D, cmax, tmax = int(sys.argv[1]), int(sys.argv[2]), int(sys.argv[3])
    groups = defaultdict(list)
    for tail in itertools.product(range(cmax + 1), repeat=D):
        R = [1] + list(tail)
        while R[-1] == 0:
            R.pop()
        if R[::-1] < R:  # one of each reversal pair
            continue
        R2 = conv(R, R)
        R3 = conv(R2, R)
        key = (tuple(sorted(x for x in R if x)), tuple(sorted(x for x in R2 if x)))
        groups[key].append((tuple(R), Counter(x for x in R3 if x)))
    best = {}
    for key, lst in groups.items():
        for (Ra, ha), (Rb, hb) in itertools.combinations(lst, 2):
            v = Counter(ha)
            v.subtract(hb)
            v = {c: x for c, x in v.items() if x}
            if not v:
                continue
            t = max(v)
            if abs(v[t]) != 1:
                continue
            if v[t] < 0:
                Ra, Rb = Rb, Ra
                v = {c: -x for c, x in v.items()}
            score = (len(v), len(Ra))
            if t not in best or score < best[t][0]:
                best[t] = (score, Ra, Rb, v)
    for t in range(int(sys.argv[4]) if len(sys.argv) > 4 else 9, tmax + 1):
        if t in best:
            s, Ra, Rb, v = best[t]
            print(t, "R=", "".join(map(str, Ra)), "R'=", "".join(map(str, Rb)), "v=", sorted(v.items()))
        else:
            print(t, "none")


if __name__ == "__main__":
    main()
