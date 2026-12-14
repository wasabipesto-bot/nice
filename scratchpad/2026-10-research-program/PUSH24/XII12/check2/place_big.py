"""place_big.py -- check2: Lemma 4's construction (the author's check.py placement()) at M above M_an, every class
digit of a few primes (roots by my roots.py), both ends; (3) tested at the corners of S, at u in a grid and random,
with v at both extremes and random.  Exact rationals."""
import sys, random, importlib.util, os
here = os.path.dirname(os.path.abspath(__file__))
def load(name, path):
    spec = importlib.util.spec_from_file_location(name, path); mod = importlib.util.module_from_spec(spec)
    sys.argv = ['x']; spec.loader.exec_module(mod); return mod
ck = load('ck', os.path.join(here, '..', 'check.py'))
rt = load('rt', os.path.join(here, 'roots.py'))
from fractions import Fraction as Fr
import math
def myplace(M, xp, t, end):
    """Lemma 4's choice of K, n, sigma, Y, p0 by solving the linear conditions for K exactly (no scan)"""
    m, b, x, X, Pp, r, thS = ck.setup(M, xp, t, end)
    U = -(-39 * M // 100); a = (3 * U - M - 30) // 36; N = (U - 3) // 2
    if end == 'K': klo, khi, plo, phi = 2, U - 5, 1, U - 4
    else: klo, khi, plo, phi = -U, -4, 3, U
    H3 = Fr(6 * a, M); lo_p, hi_p = H3, 1 - 2 * H3 - Fr(4, 3 * M)
    K0, K1 = klo + 2 * a, khi - 2 * a
    h0 = ck.hk(m, X, t, thS, K0); d = Fr(3 * t, M); h1 = h0 + d * (K1 - K0)
    best = None
    for n in range(math.floor(min(h0, h1) / 3) - 1, math.floor(max(h0, h1) / 3) + 2):
        for sg in (1, -1):
            # sg (h - 3n) in [lo_p, hi_p]  <=>  h in [A, B]
            A, B = (3 * n + lo_p, 3 * n + hi_p) if sg == 1 else (3 * n - hi_p, 3 * n - lo_p)
            ka, kb = sorted([(A - h0) / d, (B - h0) / d])
            k1, k2 = max(K0, K0 + math.ceil(ka)), min(K1, K0 + math.floor(kb))
            if k1 <= k2 and (best is None or k1 < best[0]): best = (k1, n, sg)
    K, n, sg = best
    h = ck.hk(m, X, t, thS, K); D = sg * (h - 3 * n); assert lo_p <= D <= hi_p
    eta = Fr(b, m) * thS; ef = eta % 1
    target = H3 if sg == 1 else 1 - H3 - Fr(1, M)
    Y = math.ceil((target - ef) * M) % M; y0 = (eta + Fr(Y, M)) % 1
    assert target <= y0 < target + Fr(1, M)
    return dict(m=m, b=b, x=x, X=X, Pp=Pp, r=r, thS=thS, U=U, a=a, N=N, K=K, n=n, sg=sg, Y=Y, p0=(plo + phi) // 2,
                win=(klo, khi, plo, phi))
rnd = random.Random(31); npts = 0; bad = 0; nde = 0
Ms = []
M = 654_387_561
while len(Ms) < 4:
    if ck.isprime(M) and rt.class_set(M, rnd): Ms.append(M)
    M += 2
Ms.append(next(p for p in range(10**10 + 1, 10**10 + 10**4, 2) if ck.isprime(p) and p % 3 == 1 and rt.class_set(p, rnd)))
for M in Ms:
    for xp, t in sorted(rt.class_set(M, rnd)):
        for end in 'JK':
            P = myplace(M, xp, t, end); a = P['a']; m = P['m']; rho = Fr(P['b'], m); nde += 1
            klo, khi, plo, phi = P['win']
            assert klo <= P['K'] - 2 * a and P['K'] + 2 * a <= khi and plo <= P['p0'] - P['N'] + 1 and P['p0'] + P['N'] - 1 <= phi
            eta = rho * P['thS']
            us = sorted(set([-2 * a, -2 * a + 1, -a, 0, a, 2 * a - 1, 2 * a] + list(range(-2 * a, 2 * a + 1, max(1, a // 50))) + [rnd.randrange(-2 * a, 2 * a + 1) for _ in range(100)]))
            for u in us:
                h = ck.hk(m, P['X'], t, P['thS'], P['K'] + u)
                vlo, vhi = max(-6 * a, -6 * a - 3 * t * u), min(6 * a, 6 * a - 3 * t * u)
                for v in sorted(set([vlo, vlo + 1, vhi - 1, vhi, (vlo + vhi) // 2] + [rnd.randrange(vlo, vhi + 1) for _ in range(3)])):
                    y = (eta + Fr(P['Y'] + v, M)) % 1
                    val = y + rho * (h - 3 * P['n'])
                    npts += 1
                    if not (0 <= val < 1): bad += 1; print('VIOLATION', M, xp, end, u, v, float(val))
print('primes', Ms, 'digit-ends', nde, 'support points tested', npts, 'violations', bad)
