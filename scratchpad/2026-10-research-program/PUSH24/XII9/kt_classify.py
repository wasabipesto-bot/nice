#!/usr/bin/env python3
"""XII-9 kill test: classify the digits listed by `ends ends 1 25 b` (lines "E b x J|K end", "B b C=.. ..").

  python3 -I kt_classify.py OUT1 [OUT2 ...]  > summary

Class of a digit x of the base b = 9M + 1 (m = 9M, M prime), following SKETCH.md section 2:
  M | x            label  M|x
  3 | x, x = 3x'   g = 9.  For j = 1..17 let t_j = centred residue of j*x'^3 mod 3M (the resonant phase of the
                   frequency jM is j*x'^3/(3M)).  Label (9; j, t) with the least j having |t_j| <= 30, or (9; -).
                   K9 (the class of XII-8) is exactly (9; 2, +-1).
  3 !| x           g = 1.  For p = 1..17 let tau_p = centred residue of p*x^3 mod m.  Label (1; p, tau) with the
                   least p having |tau_p| <= 460, or (1; -).
Prints: per class the number of digit-ends listed, the largest end/m and where; per size range the largest end/m of
a digit outside K9; every non-class digit-end >= 0.075 m; the bases with a non-class end >= 0.0885 m."""
import sys
from math import gcd
from collections import defaultdict

def cres(a, n):
    a %= n
    return a - n if a > n // 2 else a

def classify(b, x):
    m = b - 1; M = m // 9
    assert m == 9 * M
    if x % M == 0: return ('M|x',), False
    if x % 3 == 0:
        xp = x // 3; c = pow(xp, 3, 3 * M)
        for j in range(1, 18):
            t = cres(j * c, 3 * M)
            if abs(t) <= 30:
                return (9, j, abs(t)), (j == 2 and abs(t) == 1)
        return (9, '-'), False
    X = pow(x, 3, m)
    for p in range(1, 18):
        t = cres(p * X, m)
        if abs(t) <= 460:
            return (1, p, abs(t)), False
    return (1, '-'), False

def main():
    ends = []      # (b, x, side, end)
    bases = {}
    for fn in sys.argv[1:]:
        for ln in open(fn):
            w = ln.split()
            if not w: continue
            if w[0] == 'E': ends.append((int(w[1]), int(w[2]), w[3], int(w[4])))
            elif w[0] == 'B': bases[int(w[1])] = ln.strip()
    print('bases %d, digit-ends listed (end >= m/25) %d' % (len(bases), len(ends)))
    bycls = defaultdict(lambda: [0, 0.0, None])
    maxnon = defaultdict(float)          # per base
    big = []
    for (b, x, side, e) in ends:
        m = b - 1
        cl, inK = classify(b, x)
        f = e / m
        r = bycls[(cl, inK)]
        r[0] += 1
        if f > r[1]: r[1] = f; r[2] = (b, x, side, e)
        if not inK:
            if f > maxnon[b]: maxnon[b] = f
            if f >= 0.075: big.append((f, b, x, side, e, cl))
    print('\nclass (g; j or p, |t|)        in K9   digit-ends   largest end/m   at (b, x, side, end)')
    for (cl, inK), r in sorted(bycls.items(), key=lambda kv: -kv[1][1]):
        print('  %-26s %-5s %8d      %.5f      %s' % (str(cl), 'yes' if inK else 'no', r[0], r[1], r[2]))
    print('\nlargest end/m of a digit outside K9, by range of m (bases with no listed non-class digit count as < 0.04):')
    rng = [(0, 200000), (200000, 500000), (500000, 1000000), (1000000, 2000000), (2000000, 4000000), (4000000, 8200000), (8200000, 17000000)]
    for lo, hi in rng:
        bs = [b for b in bases if lo <= b - 1 < hi]
        if not bs: continue
        mx = max((maxnon.get(b, 0.0), b) for b in bs)
        nz = sum(1 for b in bs if maxnon.get(b, 0.0) > 0)
        print('  m in [%8d, %8d): bases %5d, with a non-class end >= m/25: %5d, largest non-class end/m %.5f (b = %d)' % (lo, hi, len(bs), nz, mx[0], mx[1]))
    print('\nnon-class digit-ends >= 0.075 m: %d' % len(big))
    for r in sorted(big, reverse=True)[:60]:
        print('  end/m %.5f  b=%d x=%d %s end=%d class %s' % r)
    kill = sorted((b, f) for b, f in maxnon.items() if f >= 0.0885)
    print('\nbases with a non-class end >= 0.0885 m: %d' % len(kill))
    for b, f in kill: print('  b=%d m=%d  %.5f' % (b, b - 1, f))
    k5 = [b for b, f in kill if b - 1 >= 500000]
    print('of these with m >= 500,000: %d   -> rule: (S) %s' % (len(k5), 'DECLARED FALSE' if k5 else 'stands (for M >= M0 above the last such base)'))

main()
