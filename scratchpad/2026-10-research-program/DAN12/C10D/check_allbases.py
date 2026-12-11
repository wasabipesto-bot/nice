#!/usr/bin/env python3
"""C10B checks. [§L] Lemma 6.3^b (b-smooth dichotomy) by brute force at composite bases: every reduced r with
denominator <= b^K and every J. [§C] the Corollary's chain with D_b on a grid. Exact Fractions / integers in §L."""
import math, sys, time
from fractions import Fraction as F
T0 = time.time()
def primes_of(b):
    ps, x, p = [], b, 2
    while p*p <= x:
        if x % p == 0:
            ps.append(p)
            while x % p == 0: x //= p
        p += 1
    if x > 1: ps.append(x)
    return ps
def vp(n, p):
    v = 0
    while n % p == 0: n //= p; v += 1
    return v
def smooth(den, ps):
    for p in ps:
        while den % p == 0: den //= p
    return den == 1
def dist(x):            # ||x|| for a Fraction
    f = x - math.floor(x)
    return min(f, 1 - f)
def stab_bound(b, K, ps):
    # least integer N with N * v_p(b) * ln p >= K ln b for all p | b, in exact integers: p^(N v_p(b)) >= b^K
    N = 0
    while not all(p**(N*vp(b, p)) >= b**K for p in ps): N += 1
    return N
def lemma(b, K, sample=None):
    ps = primes_of(b); N0 = stab_bound(b, K, ps); tau = F(1, b + 1); m1 = b - 1
    cnt = nsm = 0; maxstab = 0; maxrun = 0
    qs = range(1, b**K + 1)
    for q in qs:
        if sample and q % sample: continue
        for a in range(q):
            if math.gcd(a, q) != 1: continue
            r = F(a, q); smJ = []
            for J in range(m1):
                y = r - F(J, m1); cnt += 1
                assert (q*m1) % y.denominator == 0 and y.denominator < b**(K + 1)          # (a)
                if smooth(y.denominator, ps):
                    smJ.append(J); nsm += 1
                    i = 0
                    while (b**i * y).denominator != 1: i += 1
                    assert i <= N0, (b, K, r, J, i, N0)                                    # (b): stabilised by N0
                    maxstab = max(maxstab, i)
                    for i2 in (N0, N0 + 1, N0 + 3): assert (b**i2 * r - F(J, m1)).denominator == 1
                else:
                    run = 0; z = y; lo = F(1, y.denominator)
                    for i in range(0, 3*K + 12):
                        d = dist(z)
                        assert d >= lo and d > F(1, b**(K + 1)), (b, K, r, J, i)           # (c) every i >= 0
                        run = run + 1 if d < tau else 0
                        assert run <= K + 1, (b, K, r, J, i, run)                          # (c) recurrence
                        maxrun = max(maxrun, run); z = b*z
            assert len(smJ) <= 1                                                          # (d) uniqueness
            assert (len(smJ) == 1) == smooth((m1*r).denominator, ps)                      # (d) existence
    lam = max(math.log(b)/(vp(b, p)*math.log(p)) for p in ps)
    print(f"[§L] b={b} K={K}: {cnt} (r, J) pairs, {nsm} smooth; N0 = ceil(K*lambda_b) = {N0} (lambda_b = {lam:.3f}); "
          f"largest stabilisation index seen {maxstab}; longest run below tau {maxrun} (<= K+1 = {K+1})"
          + (f"  [every {sample}-th denominator]" if sample else ""), flush=True)
    assert N0 == math.ceil(K*lam - 1e-12)
for b, K, s in [(6, 1, None), (6, 2, None), (6, 3, None), (10, 1, None), (10, 2, None), (12, 1, None), (12, 2, None), (14, 1, None),
                (15, 1, None), (15, 2, 3), (18, 1, None), (20, 1, None), (21, 1, None), (24, 1, None), (30, 1, None), (36, 1, None),
                (9, 2, None), (8, 2, None), (72, 1, 5), (100, 1, 7), (210, 1, 11)]:
    lemma(b, K, s)
# [§C] the Corollary's chain with D_b, on a grid (floats; margins printed)
def params(d, a, e, c, f, A, ap, k0, L, lam):
    g = 2*e + f
    m0 = math.ceil(1.8*A + (2*ap + k0)/(2*g)) + 4; K1 = e*m0 + ap + 1; K2 = f*m0 + k0 + 1
    tau1 = (2*ap + k0 + 2)/(3*g); Y = m0/3 + 1.2*A + 2 + tau1; c1 = 17*Y
    D = K1 + K2 + ap + math.ceil(2.2*A + m0/3) + 4; Db = D + math.ceil(lam*K1) - K1
    return g, K1, Db, 2*Db + (K1 + 2)*math.ceil(c1*L), D
TAB = {2: (6, 2, 16, 6), 3: (31, 10, 74, 26), 4: (129, 42, 403, 134), 5: (518, 170, 2087, 690), 6: (2064, 682, 10338, 3422)}
worstD = worstW = worstL = -1e9
for d, (a, e, c, f) in TAB.items():
    g = 2*e + f; x0 = 10.0
    for _ in range(400): x0 = 3*g*math.log(x0 + 4)
    for lnb in (x0*1.0000001, x0*2, x0*10, 1e7):
        L = lnb/math.log(2)
        for A in (1, 1.5, 7, 100, 1e4, 1e6):
            x = A*lnb                                   # x = ln w with w = b^A
            for ap in (0, 1, 7, math.floor(L)):
                for lam in (1.0, 2.0, L/3, L):
                    g_, K1, Db, Wl, D = params(d, a, e, c, f, A, ap, 1, L, lam)
                    worstD = max(worstD, Db/((1.9*g + 6.7)*x + 1.14*g*x*1.4427*x))
                    lnlam = math.log(0.33*math.sqrt(x) + 1) + math.log(Db) - x/2
                    worstL = max(worstL, lnlam - math.log(1e-3)); worstW = max(worstW, math.log(Wl) - x)
print(f"[§C] grid d = 2..6: max D_b / ((1.9g + 6.7)x + 1.645 g x^2) = {worstD:.4f} (<= 1 claimed); "
      f"max ln(lambda/1e-3) = {worstL:.1f} (< 0 claimed); max ln(W_low/w) = {worstW:.1f} (< 0 claimed)")
assert worstD <= 1 and worstL < 0 and worstW < 0
print(f"elapsed {time.time()-T0:.1f} s; ALL OK")
