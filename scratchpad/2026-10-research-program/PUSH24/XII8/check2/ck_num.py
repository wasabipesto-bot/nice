"""check2: numbers of PROOF.md recomputed from the text (not from thresh.py / lib8.py).
  Lemma A bounds and cube tables; Corollary A; Lemma 5(c); Lemma 8 (an independent rigorous grid bound, with a
  different interval method: per term, the max of sinc^2(j x) over the x-interval bounded by dense sampling + a
  per-term Lipschitz constant on the sample spacing)."""
import math, sys
from fractions import Fraction

def Fh(t):
    t = abs(t); return (2 - t + math.sin(math.pi * t) / math.pi) / 4 if t <= 2 else 0.0

def icbrt(n):
    s = -1 if n < 0 else 1; n = abs(n); r = round(n ** (1 / 3))
    for c in (r - 1, r, r + 1):
        if c >= 0 and c ** 3 == n: return s * c
    return None

out = []
# ---- Lemma A
rows = {3: dict(lam_eta=39, h=360, mult=9, ts=[1, -1], J=5, form='3'),
        8: dict(lam_eta=61, h=496, mult=8, ts=[1, -1, 3, -3], J=15, form='8'),
        9: dict(lam_eta=25, h=702, mult=27, ts=[1, -1], J=17, form='9'),
        4: dict(lam_eta=29, h=240, mult=8, ts=[1, -1, 2, -2, 3, -3, 4, -4], J=7, form='4')}
for G, r in rows.items():
    # |eta| <= floor((h-1)/mult)
    eta = (r['h'] - 1) // r['mult']
    tmax = max(abs(t) for t in r['ts'])
    if G in (3,):
        lhs = (eta + 2 * r['J'] * tmax) ** 3; rhs = 27 * r['J'] ** 3
    elif G in (8, 4):
        lhs = (eta + 2 * r['J'] * tmax) ** 3; rhs = 27 * r['J'] ** 3 * tmax ** 3
    else:
        lhs = 8 * (eta + r['J'] * tmax) ** 3; rhs = 27 * r['J'] ** 3
    # cube condition table: t_a^2 t_c a rational cube <=> |t_a| = |t_c|
    cubes_ok = all((icbrt(ta * ta * tc) is not None) == (abs(ta) == abs(tc)) for ta in r['ts'] for tc in r['ts'])
    # exhaustive check of the identity step: for every (eta, j, ta, tc) with LHS == RHS exactly, eta + 2 j ta (resp.) = 3 j sigma ta
    out.append('LemmaA G=%d: |eta|<=%d (stated %d), bounds %d + %d = %d; cube table ok: %s' % (G, eta, r['lam_eta'], lhs, rhs, lhs + rhs, cubes_ok))
# exhaustive identity check: every exact equality has the claimed form
bad = 0
for G, r in rows.items():
    eta = (r['h'] - 1) // r['mult']
    for j in range(1, r['J'] + 1):
        for ta in r['ts']:
            for tc in r['ts']:
                for e in range(-eta, eta + 1):
                    if G in (3, 8, 4):
                        L_ = (e + 2 * j * ta) ** 3; R_ = 27 * j ** 3 * (ta * ta * tc if G in (8, 4) else tc)
                        if L_ == R_:
                            s = tc // ta if abs(tc) == abs(ta) else None
                            if s is None or e + 2 * j * ta != 3 * j * s * ta: bad += 1
                    else:
                        if 8 * (e + j * ta) ** 3 == 27 * j ** 3 * tc and 2 * (e + j * ta) != 3 * j * tc: bad += 1
out.append('LemmaA: exact equalities not of the claimed form: %d' % bad)

# ---- Corollary A
def E(theta, G, m):
    return 8 * math.sqrt(m / G) * (m + 1) / ((theta * m - 4) * ((m + 1) / 5 - theta * m - 4))
for G, Mb, h in ((3, 400000, 360), (8, 5903327, 496), (9, 725356, 702), (4, 1206830, 240)):
    m = G * Mb; b = m + 1; cG = G * m / (0.07 * m - 5)
    RA = (G - 0.5 + 4 * G / b) * (cG / h) ** 2
    e = E(0.07, G, m); eps = 3 * math.pi ** 2 / (4 * b ** 3)
    out.append('CorA G=%d M=%d: R_A=%.4f E=%.4f sum=%.4f' % (G, Mb, RA, e, RA + e + eps))
# monotonicity of E in m on a log grid (as a sanity check of Lemma 5(a))
for G in (3, 4, 8, 9):
    for th in (0.07, 0.0885):
        vals = [E(th, G, 10 ** (4 + k / 50)) for k in range(300)]
        out.append('E decreasing G=%d theta=%.4f on [1e4,1e10): %s' % (G, th, all(vals[i] > vals[i + 1] for i in range(len(vals) - 1))))
# ---- Lemma 5(c)
for G in (3, 4, 8, 9):
    s = sum(2 * Fh(j / G) for j in range(1, 2 * G))
    out.append('Lemma5c G=%d: sum_{j>=1} 2F(j/G) = %.12f (G - 1/2 = %.1f)' % (G, s, G - 0.5))

# ---- Lemma 8, independent bound
def sinc2(t):
    if t == 0: return 1.0
    s = math.sin(math.pi * t) / (math.pi * t); return s * s

def maxsinc2(t0, t1, ns=24):
    """rigorous upper bound of sinc^2 on [t0, t1] (t0 <= t1): max of ns+1 samples + (spacing/2) * Lipschitz(pi)"""
    if t1 - t0 <= 0: return sinc2(t0)
    h = (t1 - t0) / ns
    return max(sinc2(t0 + i * h) for i in range(ns + 1)) + math.pi * h / 2   # |d/dt sinc^2| <= 2 |sinc||sinc'| <= pi

def lemma8(G, C, step, theta, m0, cells):
    idx = [i for i in range(1, 2 * G) if step * i < 2 * G]
    Ft = {i: Fh(step * i / G) + 1.0 / m0 for i in idx}
    kap = {i: (math.pi * i * C / m0 / math.sin(math.pi * i * C / m0)) ** 2 for i in idx}
    odd = 0.0
    if step == 2:
        Tmin = (theta * m0 - 4) / 2
        odd = sum(2 * (Fh(j / G) + 1.0 / m0) for j in range(1, 2 * G, 2)) / (Tmin * math.sin(math.pi * 0.49)) ** 2
    eps = 3 * math.pi ** 2 / (4 * (m0 + 1) ** 3)
    ymax = 0.1 + 0.5 / m0; dy = (ymax - theta) / cells
    worst = (-1, None)
    for n in range(cells):
        y0 = theta + n * dy; y1 = y0 + dy
        x0 = C * (y0 / 2 - 2.0 / m0); x1 = C * y1 / 2
        S = sum(2 * Ft[i] * kap[i] * maxsinc2(i * x0, i * x1, 4) for i in idx)
        val = S + odd + max(E(y0, G, m0), E(y1, G, m0)) + eps
        if val > worst[0]: worst = (val, y0)
    return worst

ROWS = [(3, 30, 1, 0.07, 1101000), (8, 30, 1, 0.07, 447000), (9, 15, 2, 0.0885, 949000),
        (4, 20, 1, 0.07, 1922000), (4, 40, 1, 0.07, 976000), (4, 60, 1, 0.07, 802000), (4, 80, 1, 0.07, 811000)]
cells = int(sys.argv[1]) if len(sys.argv) > 1 else 20000
for G, C, st, th, m0 in ROWS:
    v, y = lemma8(G, C, st, th, m0, cells)
    v2, y2 = lemma8(G, C, st, th, m0 - 1000, cells)
    out.append('Lemma8 G=%d C=%d theta=%.4f m0=%d cells=%d: bound %.5f at y=%.4f;  at m0-1000: %.5f' % (G, C, th, m0, cells, v, y, v2))
print('\n'.join(out))
