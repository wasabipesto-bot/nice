"""exp5.py -- referee B: Lemma 4 (placement) built exactly as the text says, for real class digits, both ends;
(iii) tested on the boundary and at random points of the difference hexagon S. Usage: python3 exp5.py SEED"""
import sys, os, random, math
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from fractions import Fraction as Fr
from refb import *
rng = random.Random(int(sys.argv[1]) if len(sys.argv) > 1 else 5)

def frac(q): return q - (q.numerator // q.denominator)

def place(D, end):
    M, m, b, t = D['M'], D['m'], D['b'], D['t']
    U = -(-39 * M // 100); a = (3 * U - M - 30) // 36; N = (U - 3) // 2
    H3 = Fr(6 * a, M); dl = Fr(4, 3 * M)
    klo, khi = (2, U - 5) if end == 'high' else (-U, -4)
    plo, phi = (1, U - 4) if end == 'high' else (3, U)
    S = khi - klo; nK = S - 4 * a + 1
    Ks = [klo + 2 * a, khi - 2 * a]
    hs = [hk(D, K, end) for K in Ks]
    alpha = min(hs); ell = Fr(3 * (S - 4 * a), M)
    gamma = 1 + 4 * H3 + 2 * dl
    assert ell >= gamma + Fr(6, M), 'covering condition'
    best = None
    n0 = math.floor(alpha / 3) - 1
    for n in range(n0, n0 + 4):
        for sg, lo, hi in ((1, 3 * n + H3, 3 * n + 1 - 2 * H3 - dl), (-1, 3 * n - 1 + 2 * H3 + dl, 3 * n - H3)):
            i = max(0, math.ceil((lo - alpha) * M / 3))
            v = alpha + Fr(3 * i, M)
            if i <= S - 4 * a and v <= hi and (best is None or i < best[0]): best = (i, n, sg)
    assert best is not None, 'no admissible K'
    i, n, sg = best
    # the K with h(K) = alpha + 3i/M
    K = (Ks[0] + i) if hs[0] == alpha else (Ks[1] - i)
    hK = hk(D, K, end); assert hK == alpha + Fr(3 * i, M)
    DK = sg * (hK - 3 * n); assert H3 <= DK <= 1 - 2 * H3 - dl
    eta = Fr(b, m) * (Fr(D['q']) + Fr(D['s'], m) if end == 'high' else Fr(D['al0']) + Fr(D['be'], m))
    f = frac(eta)
    tgt = H3 if sg == 1 else 1 - H3 - Fr(1, M)
    Y = math.ceil((tgt - f) * M) % M
    y0 = frac(f + Fr(Y, M)); assert tgt <= y0 < tgt + Fr(1, M)
    p0 = (plo + phi) // 2
    assert plo <= p0 - (N - 1) and p0 + (N - 1) <= phi
    assert klo <= K - 2 * a and K + 2 * a <= khi
    return dict(U=U, a=a, N=N, K=K, n=n, sg=sg, Y=Y, p0=p0, H3=H3)

def test3(D, end, P, u, v):
    M, m, b = D['M'], D['m'], D['b']
    rinv = pow(D['r'], -1, M)
    p = rinv * ((P['Y'] + v) % M) % M
    val = yp(D, p, end) + Fr(b, m) * (hk(D, P['K'] + u, end) - 3 * P['n'])
    return 0 <= val < 1

tot = dict(digits=0, ends=0, points=0, fail=0)
for M0 in (10_000, 100_000, 1_000_000, 660_000_000):
    M, got = M0, 0
    while got < 2:
        M += 1
        if not is_prime(M) or M % 3 != 2: continue
        got += 1
        for (xp, t) in class_digits(M):
            D = setup(M, xp, t); tot['digits'] += 1
            for end in ('high', 'low'):
                P = place(D, end); tot['ends'] += 1; a = P['a']; tt = D['t']
                pts = []
                for _ in range(400):
                    u = rng.randint(-2 * a, 2 * a)
                    vlo = max(-6 * a, -6 * a - 3 * tt * u); vhi = min(6 * a, 6 * a - 3 * tt * u)
                    pts += [(u, vlo), (u, vhi), (u, rng.randint(vlo, vhi))]
                for u in (-2 * a, 0, 2 * a):
                    vlo = max(-6 * a, -6 * a - 3 * tt * u); vhi = min(6 * a, 6 * a - 3 * tt * u)
                    pts += [(u, vlo), (u, vhi)]
                for (u, v) in pts:
                    tot['points'] += 1
                    if not test3(D, end, P, u, v): tot['fail'] += 1; print('FAIL', M, xp, end, u, v, P)
        print('M', M, 'a', P['a'], 'N', P['N'], 'last placement', {k: P[k] for k in ('K', 'n', 'sg', 'Y', 'p0')}, flush=True)
print('EXP5', tot)
