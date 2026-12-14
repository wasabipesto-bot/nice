#!/usr/bin/env python3
"""check2: digits just outside the exceptional set of Theorem B: primes M in [1777778, MHI] dividing
q0^2 nu^3 - r^3 tau^2 with N_r <= |nu| < N_r + W; for each, the class digits whose smallest |nu_M(r)|/N_r (r <= 12)
is in [1, 1 + W/N_r).  Output lines "M list x1 x2 ..." (for myends) to stdout, details to stderr."""
import sys
sys.path.insert(0, '.')
import mylists as L, random
NV = L.NV; MHI = int(sys.argv[1]); W = int(sys.argv[2])
rnd = random.Random(5)
def smallfac(n):
    out = []; d = 2
    while d * d <= n:
        while n % d == 0: out.append(d); n //= d
        d += 1 if d == 2 else 2
    if n > 1: out.append(n)
    return out
cand = {}
for ln in open(sys.argv[3]):
    f = ln.split()
    if f[0] != 'F': continue
    p = int(f[5])
    if 1777778 <= p <= MHI: cand.setdefault(p, set()).add(tuple(map(int, f[1:5])))
print('candidate primes', len(cand), file=sys.stderr)
nd = 0
for M in sorted(cand):
    xs = []
    for x, q0, t in L.classB_digits(M, rnd):
        s = x * x % M; worst = 9e9
        for r in range(1, 13):
            v = r * s % M
            if v > M // 2: v -= M
            worst = min(worst, abs(v) / NV[r - 1])
        if 1 <= worst < 1 + W / 46: xs.append(x); print('near', M, x, q0, t, round(worst, 4), file=sys.stderr)
    if xs: print(M, 'list', ' '.join(map(str, sorted(set(xs))))); nd += len(set(xs))
print('near digits', nd, file=sys.stderr)
