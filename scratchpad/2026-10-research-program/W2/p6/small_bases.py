#!/usr/bin/env python3
"""Side check for b < 12: rank and index of the difference lattice on each root class and on A_b as a whole
(exhaustive: every element of the class is used). Uses gen_cert's HNF."""
import sys
sys.path.insert(0, '.')
from gen_cert import interval, hist, HNF
for b in range(3, 12):
    iv = interval(b)
    if iv is None:
        print(b, 'I_b empty'); continue
    lo, hi = iv; m = b - 1; c = (b*(b-1)//2) % m
    A = [n for n in range(lo, hi+1) if (n*n*(n+1) - c) % m == 0]
    if not A:
        print(b, 'A_b empty'); continue
    def lat(S):
        H = HNF(b-1); h0 = hist(S[0], b)
        for n in S[1:]:
            h = hist(n, b); H.add([h[d]-h0[d] for d in range(1, b)])
        dg = H.diag(); rank = sum(1 for x in dg if x); idx = 1
        for x in dg:
            if x: idx *= x
        return rank, idx
    out = [f"b={b} |A_b|={len(A)} A_b: rank,hnf-diag-prod={lat(A)}"]
    for r in sorted({n % m for n in A}):
        S = [n for n in A if n % m == r]
        out.append(f"r={r}:|C|={len(S)} {lat(S)}")
    print(' ; '.join(out))
