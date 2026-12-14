#!/usr/bin/env python3
"""XII-13 kill test KT-0: classify the digits listed by `ends ends 1 25 b` (lines "E b x J|K end", "B b C=.. ..").

  python3 -I kt_classify3.py OUT1 [OUT2 ...]  > summary

Class of a digit x of the base b = 3M + 1 (m = 3M, M prime):
  M | x            label  M|x
  3 | x, x = 3x'   y = 3x'^3 mod M.  Label (3; q, |t|) with the least q <= 5 such that the centred residue t of q*y
                   mod M has |t| <= 30, or (3; -).   K3 (the class of XII-8) is exactly (3; 1, 1).
  3 !| x           Label (1; q, |tau|) with the least q in {1, 2, 4, 5} such that the centred residue tau of q*x^3
                   mod m has |tau| <= 460, or (1; -).
Prints: per class the number of digit-ends listed, the largest end/m and where; per size range the largest end/m of
a digit outside K3; every non-class digit-end >= 0.06 m; the bases with a non-class end >= ceil(0.07 m)."""
import sys
from collections import defaultdict

def cres(a, n):
    a %= n
    return a - n if a > n // 2 else a

def classify(b, x):
    m = b - 1; M = m // 3
    assert m == 3 * M
    if x % M == 0: return ('M|x',), False
    if x % 3 == 0:
        xp = x // 3; y = 3 * pow(xp, 3, M) % M
        for q in range(1, 6):
            t = cres(q * y, M)
            if abs(t) <= 30:
                return (3, q, abs(t)), (q == 1 and abs(t) == 1)
        return (3, '-'), False
    X = pow(x, 3, m)
    for q in (1, 2, 4, 5):
        t = cres(q * X, m)
        if abs(t) <= 460:
            return (1, q, abs(t)), False
    return (1, '-'), False

def main():
    ends = []; bases = {}
    for fn in sys.argv[1:]:
        for ln in open(fn):
            w = ln.split()
            if not w: continue
            if w[0] == 'E': ends.append((int(w[1]), int(w[2]), w[3], int(w[4])))
            elif w[0] == 'B': bases[int(w[1])] = ln.strip()
    print('bases %d (m from %d to %d), digit-ends listed (end >= m/25) %d' % (len(bases), min(bases) - 1, max(bases) - 1, len(ends)))
    bycls = defaultdict(lambda: [0, 0.0, None, 0, 0.0, None])
    maxnon = defaultdict(float); maxnon1 = defaultdict(float)
    big = []; kill = []
    for (b, x, side, e) in ends:
        m = b - 1
        cl, inK = classify(b, x)
        f = e / m
        r = bycls[(cl, inK)]
        r[0] += 1
        if f > r[1]: r[1] = f; r[2] = (b, x, side, e)
        if m >= 10**6:
            r[3] += 1
            if f > r[4]: r[4] = f; r[5] = (b, x, side, e)
        if not inK:
            if f > maxnon[b]: maxnon[b] = f
            if cl[0] == 1 and f > maxnon1[b]: maxnon1[b] = f
            if f >= 0.06: big.append((f, b, x, side, e, cl))
            if e >= -(-7 * m // 100): kill.append((b, x, side, e, f, cl))
    print('\nclass (g; q, |t|)       in K3  digit-ends  largest end/m  at (b, x, side, end)        | m >= 10^6: digit-ends, largest end/m, at')
    for (cl, inK), r in sorted(bycls.items(), key=lambda kv: -kv[1][1]):
        print('  %-20s %-5s %8d    %.5f      %-34s | %6d  %.5f  %s' % (str(cl), 'yes' if inK else 'no', r[0], r[1], r[2], r[3], r[4], r[5]))
    print('\nlargest end/m of a digit outside K3, by range of m (bases with no listed non-class digit count as < 0.04):')
    rng = [(0, 300000), (300000, 1000000), (1000000, 2000000), (2000000, 4000000), (4000000, 8000000), (8000000, 16000000)]
    for lo, hi in rng:
        bs = [b for b in bases if lo <= b - 1 < hi]
        if not bs: continue
        mx = max((maxnon.get(b, 0.0), b) for b in bs)
        mx1 = max((maxnon1.get(b, 0.0), b) for b in bs)
        nz = sum(1 for b in bs if maxnon.get(b, 0.0) > 0)
        print('  m in [%8d, %8d): bases %4d, with a non-class end >= m/25: %4d, largest non-class end/m %.5f (b = %d); largest with 3 !| x: %.5f' % (lo, hi, len(bs), nz, mx[0], mx[1], mx1[0]))
    print('\nnon-class digit-ends >= 0.06 m: %d' % len(big))
    for r in sorted(big, reverse=True)[:40]:
        print('  end/m %.5f  b=%d x=%d %s end=%d class %s' % r)
    print('\nnon-class digit-ends >= ceil(0.07 m): %d' % len(kill))
    for r in sorted(kill)[:60]: print('  b=%d x=%d %s end=%d  %.5f class %s' % r)
    k6 = [r for r in kill if r[0] - 1 >= 10**6]
    print('of these with m >= 10^6: %d   -> rule: (G) %s' % (len(k6), 'DECLARED FALSE' if k6 else 'stands (for M >= M0 above the last such base)'))
    k1 = [r for r in k6 if r[5][0] == 1]
    print('of these with 3 !| x: %d   -> rule: (G\') %s' % (len(k1), 'FALSE AS WELL' if k1 else 'not contradicted'))

main()
