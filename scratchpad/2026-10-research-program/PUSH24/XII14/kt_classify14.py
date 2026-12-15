#!/usr/bin/env python3
"""XII-14 kill test KT-0: classify the digits listed by `ends ends NUM DEN b` (lines "E b x J|K end", "B b C=.. ..").

  python3 -I kt_classify14.py META OUT1 [OUT2 ...]            summary per cofactor d
  python3 -I kt_classify14.py META OUT1 [OUT2 ...] -v d       every digit-end of cofactor d

Label of a digit x of the base b = d*P + 1 (m = d*P):
  P | x                      'P|x'
  otherwise  g = gcd(x^2, m) (a divisor of d), and (q, tau): the least q in 1..QMAX with |q*x^3 mod g*m| <= TMAX*g
             (centred residue tau), written  g=<g> q=<q> tau=<tau>;  '-' if there is none.
"""
import sys
from math import gcd
from collections import defaultdict
QMAX = 12; TMAX = 40

def cres(a, n):
    a %= n
    return a - n if a > n // 2 else a

def classify(b, d, x):
    m = b - 1; P = m // d
    if x % P == 0: return ('P|x',)
    g = gcd(x * x, m)
    X = pow(x, 3, g * m)
    for q in range(1, QMAX + 1):
        t = cres(q * X, g * m)
        if abs(t) <= TMAX * g:
            return (g, q, abs(t))
    return (g, '-')

def main():
    args = sys.argv[1:]
    verbose = None
    if '-v' in args:
        i = args.index('-v'); verbose = int(args[i + 1]); args = args[:i]
    meta = {}
    for ln in open(args[0]):
        b, d, P = map(int, ln.split()); meta[b] = (d, P)
    ends = []; bases = {}
    for fn in args[1:]:
        for ln in open(fn):
            w = ln.split()
            if not w: continue
            if w[0] == 'E': ends.append((int(w[1]), int(w[2]), w[3], int(w[4])))
            elif w[0] == 'B': bases[int(w[1])] = ln.strip()
    ends = sorted(set(ends))      # 7 bases occur in two lists (A and C): count each digit-end once
    byd = defaultdict(list)
    for (b, x, side, e) in ends: byd[meta[b][0]].append((b, x, side, e))
    nb = defaultdict(int)
    for b in bases: nb[meta[b][0]] += 1
    for d in sorted(nb):
        rows = byd[d]
        print('== d = %d: %d bases, %d digit-ends >= m/25' % (d, nb[d], len(rows)))
        cls = defaultdict(lambda: [0, 0.0, None, 0.0, set()])
        for (b, x, side, e) in rows:
            m = b - 1
            c = classify(b, d, x)
            r = cls[c]; r[0] += 1; r[4].add(b)
            if e / m > r[1]: r[1] = e / m; r[2] = (b, x, side, e)
            if m >= 10**6 and e / m > r[3]: r[3] = e / m
            if verbose == d:
                print('   b=%d P=%d x=%d %s end=%d (%.5f m) x/m=%.6f gcd(x,d)=%d class %s' % (b, meta[b][1], x, side, e, e / m, x / m, gcd(x, d), c))
        for c in sorted(cls, key=lambda c: -cls[c][1]):
            r = cls[c]
            print('   class %-22s digit-ends %4d in %3d bases  largest end/m %.5f (m>=1e6: %.5f) at %s' % (str(c), r[0], len(r[4]), r[1], r[3], r[2]))
        # end-passing pairs: K(a) + J(c) >= L, both ends listed (>= m/25)
        npair = 0; pc = defaultdict(int)
        perb = defaultdict(lambda: ([], []))
        for (b, x, side, e) in rows: perb[b][0 if side == 'K' else 1].append((x, e))
        for b, (Ks, Js) in perb.items():
            L = (b + 4) // 5
            for (a, ka) in Ks:
                for (c, jc) in Js:
                    if a != c and ka + jc >= L:
                        npair += 1; pc[(classify(b, d, a), classify(b, d, c))] += 1
        print('   end-passing pairs (both ends >= m/25): %d' % npair)
        for k in sorted(pc, key=lambda k: -pc[k]): print('      %s x %s : %d' % (k[0], k[1], pc[k]))

main()
