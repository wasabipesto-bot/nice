#!/usr/bin/env python3
"""check2: Theorem D tested directly.  For primes M in a range: the digits of C4 = (4;+-1) and K9 = (2;+-1) (own cube
roots), every ordered pair (a, c), a != c, not both in K9: the least d_j(X7) over 1 <= j <= 17 (generic pairs), the
exact resonant sum 2 sum_j F(jM/b) D_T1(jX/(9m)) at the worst admissible T1 (scan over T1 in [ceil(0.4M-3.9), 0.45M]
on a grid + the two ends) and the bound of Theorem D; for a + c = m the same with X5 and X3.
   python3 -I thD.py MLO MHI STEP   (every STEP-th prime)"""
import sys, math
sys.path.insert(0, '.')
import mylists as L, random
rnd = random.Random(3)
def F(t):
    t = abs(t); return (2 - t + math.sin(math.pi * t) / math.pi) / 4 if t <= 2 else 0.0
def DT(T, z):
    z = z - round(z)
    if z == 0: return 1.0
    return (math.sin(math.pi * T * z) / (T * math.sin(math.pi * z))) ** 2
def digs(M, q):
    out = []
    for t in (1, -1):
        for r in L.cube_roots(t * pow(q, -1, M), M, rnd):
            for xp in (r, r + M, r + 2 * M):
                if (q * pow(xp, 3, 3 * M) - t) % (3 * M) == 0 and xp % M: out.append((3 * xp, q, t)); break
    return out
lo, hi, step = map(int, sys.argv[1:4])
ps = L.sieve(lo, hi)[::step]
mind = 10 ** 18; worstgen = 0; worstfam = 0; npairs = nfam = 0; below = []
for M in ps:
    m = 9 * M; b = m + 1; G = 9 * m
    ds = digs(M, 4) + digs(M, 2)
    Ts = sorted(set([math.ceil(0.4 * M - 3.9), int(0.45 * M)] + [int(0.4 * M + k * 0.05 * M / 40) for k in range(41)]))
    for a, qa, ta in ds:
        for c, qc, tc in ds:
            if a == c or (qa == 2 and qc == 2): continue
            npairs += 1
            if a + c != m:
                X = 3 * a * a * c - 2 * a ** 3
                assert X % M
                dj = min(min(j * X % G, G - j * X % G) for j in range(1, 18))
                mind = min(mind, dj)
                if dj < 486: below.append((M, a, c, dj))
                for T in Ts:
                    res = sum(2 * F(j * M / b) * DT(T, (j * X % G) / G) for j in range(1, 18))
                    worstgen = max(worstgen, res)
            else:
                nfam += 1
                for X in (a ** 3 + 3 * a * c * c - 6 * a * a * c, c ** 3 - 6 * a * c * c + 3 * a * a * c):
                    assert (X - (10 if X == a ** 3 + 3 * a * c * c - 6 * a * a * c else -10) * a ** 3) % G == 0
                    for T in Ts:
                        res = sum(2 * F(j * M / b) * DT(T, (j * X % G) / G) for j in range(1, 18))
                        worstfam = max(worstfam, res)
print('primes %d [%d, %d) step %d; ordered pairs %d (family %d); least d_j(X7) %d; pairs with d_j < 486: %d %s; '
      'largest resonant sum generic %.5f, family %.5f' % (len(ps), lo, hi, step, npairs, nfam, mind, len(below), below[:3], worstgen, worstfam))
