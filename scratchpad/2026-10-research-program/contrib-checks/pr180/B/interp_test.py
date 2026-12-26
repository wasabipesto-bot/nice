#!/usr/bin/env python3
"""Referee B, PR 180: exact test of the interpolation estimate (13)-(14) of section 4, l = 1 and l = 3.

u-free form (rho = H/|J| plays u^r): J subset [0,H), N = |J| >= 16, F of degree <= l with ||F(j)|| <= 2/b on J.
Construction as in the proof: l+1 consecutive points of J of least span S; D = Vandermonde of them.
Tested, exactly:
  I1  S <= 8 rho;  D <= (8 rho)^p,  p = l(l+1)/2;
  I2  D * Lagrange basis has integer coefficients in the ORIGINAL coordinates;
  I3  coefficients of E = D F - A (translated coordinates) <= 2 (l+1) 2^l S^p / b;
  I4  if 2(l+1)^2 2^l (8 rho)^p H^l / b <= 1/4 (the role of (13)): |E| <= 1/4 on [0,H) and |E| <= 2D/b on J;
  I5  equally spaced ranks have spacing >= H/(8 rho);
  I6  ||D [j^i] F|| <= (l+1) 2^(l+1) 8^l rho^l D / (b H^i) for 0 <= i <= l (this is (14) before the constants
      are absorbed into u^(p+1)).
Mutants that must fail: Ma D = 1; Mb H^l in place of H^i; Mc drop 8^l rho^l.
"""
import random, sys
from fractions import Fraction as Fr
from math import floor

def dist(x):
    return abs(x - floor(x + Fr(1, 2)))

def pmul(a, b):
    out = [0] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            out[i + j] += x * y
    return out

def peval(c, x):
    v = 0
    for co in reversed(c):
        v = v * x + co
    return v

def shift(c, s):   # coefficients of c(t + s) in t
    out = [0] * len(c)
    for i in reversed(range(len(c))):
        out = pmul(out, [s, 1])[:len(c)] if any(out) else out
        out[0] += c[i]
    return out

def lagrange_num(sites, i):   # prod_{k != i} (x - s_k), original coordinates
    c = [1]
    for k, s in enumerate(sites):
        if k != i:
            c = pmul(c, [-s, 1])
    return c

def interp(sites, vals):      # exact interpolant coefficients, original coordinates
    l = len(sites) - 1
    out = [Fr(0)] * (l + 1)
    for i, s in enumerate(sites):
        num = lagrange_num(sites, i)
        den = 1
        for k, t in enumerate(sites):
            if k != i: den *= (s - t)
        for m in range(l + 1):
            out[m] += Fr(vals[i] * num[m]) / den
    return out

def test_family(l, H, Fs, b, stats, tag):
    p = l * (l + 1) // 2
    J = [j for j in range(H) if all(dist(peval(F, j)) <= Fr(2) / b for F in Fs)]
    N = len(J)
    if N < 16:
        return
    rho = Fr(H, N)
    stats['fam'] += 1
    # I1
    best = min(range(N - l), key=lambda i: J[i + l] - J[i])
    sites = J[best:best + l + 1]; S = sites[-1] - sites[0]
    D = 1
    for i in range(l + 1):
        for k in range(i + 1, l + 1):
            D *= sites[k] - sites[i]
    if not (S <= 8 * rho and D <= (8 * rho) ** p): stats['I1'] += 1
    # I2
    for i in range(l + 1):
        num = lagrange_num(sites, i); den = 1
        for k, t in enumerate(sites):
            if k != i: den *= (sites[i] - t)
        if any((Fr(D) * c / den).denominator != 1 for c in num): stats['I2'] += 1
    cond13 = 2 * (l + 1) ** 2 * 2 ** l * (8 * rho) ** p * Fr(H) ** l / b <= Fr(1, 4)
    stats['cond13'] += cond13
    # I5
    k = (N - 1) // l
    ranks = [J[i * k] for i in range(l + 1)]
    if min(ranks[i + 1] - ranks[i] for i in range(l)) < Fr(H) / (8 * rho): stats['I5'] += 1
    for F in Fs:
        Fv = [peval(F, s) for s in sites]
        A = [D * c for c in interp(sites, [floor(v + Fr(1, 2)) for v in Fv])]
        if any(Fr(c).denominator != 1 for c in A): stats['I2'] += 1
        E = [D * Fr(f) - a for f, a in zip(F + [0] * (l + 1 - len(F)), A)]
        Et = shift(E, sites[0])
        if max(abs(c) for c in Et) > 2 * (l + 1) * 2 ** l * Fr(S) ** p / b: stats['I3'] += 1
        if cond13:
            if max(abs(peval(E, j)) for j in range(H)) > Fr(1, 4): stats['I4'] += 1
            if max(abs(peval(E, j)) for j in J) > 2 * Fr(D) / b: stats['I4'] += 1
            for i in range(l + 1):
                Fi = Fr(F[i]) if i < len(F) else Fr(0)
                lhs = dist(D * Fi)
                rhs = (l + 1) * 2 ** (l + 1) * 8 ** l * rho ** l * D / (b * Fr(H) ** i)
                stats['I6n'] += 1
                stats['maxr'] = max(stats['maxr'], lhs / rhs)
                if lhs > rhs: stats['I6'] += 1; stats['ex'].append((tag, l, H, i))
                if dist(Fi) > rhs: stats['Ma'] += 1
                if lhs > rhs / Fr(H) ** (l - i): stats['Mb'] += 1
                if lhs > rhs / (8 ** l * rho ** l): stats['Mc'] += 1

def main():
    seed = int(sys.argv[1]); n = int(sys.argv[2])
    rng = random.Random(seed)
    stats = dict(fam=0, I1=0, I2=0, I3=0, I4=0, I5=0, I6=0, I6n=0, Ma=0, Mb=0, Mc=0, cond13=0, maxr=Fr(0), ex=[])
    for t in range(n):
        l = rng.choice([1, 3])
        H = rng.choice([40, 64, 100, 200, 400])
        b = Fr(10) ** rng.choice([12, 20, 30, 40])
        kind = rng.randrange(5)
        fam = []
        for _ in range(rng.randint(1, 4)):
            if kind == 0:     # integer poly / q, q a small power: J = an arithmetic progression
                tt = rng.randint(1, 6); q = tt ** l
                G = [rng.randint(-50, 50) for _ in range(l)] + [rng.randint(1, 50)]
                G = [g * (tt ** (l - i)) if i < l else g for i, g in enumerate(G)]   # vanish mod q off multiples
                F = [Fr(g, q) for g in G]
            elif kind == 1:   # leading coefficient a/q with large q plus tiny perturbation on low terms
                q = rng.choice([7, 11, 13, 1009, 10007]); a = rng.randint(1, q - 1)
                F = [Fr(rng.randint(-9, 9), 1) / b ** 2 for _ in range(l)] + [Fr(a, q)]
                F = [F[i] * (q if i == 0 else 1) for i in range(l + 1)]
                F[0] = Fr(rng.randint(0, 3))
            elif kind == 2:   # integer poly plus perturbation that grows past 2/b near the end
                G = [Fr(rng.randint(-99, 99)) for _ in range(l + 1)]
                c = Fr(rng.randint(1, 5), 1) / (b * Fr(H) ** l) * rng.choice([1, 2, 4, 8])
                G[l] += c * rng.choice([1, -1])
                F = G
            elif kind == 3:   # tiny generic real-like coefficients near integers at every degree
                F = [Fr(rng.randint(-99, 99)) + Fr(rng.randint(-10 ** 6, 10 ** 6), 10 ** 6) / (b * Fr(H) ** i * 4)
                     for i in range(l + 1)]
            else:             # roots-structured: (a/q) prod (j - r_k) with q | many values
                q = rng.choice([2, 3, 4, 6, 8]); roots = [rng.randrange(H) for _ in range(l)]
                c = [Fr(1)]
                for rr in roots: c = pmul(c, [-rr, 1])
                F = [Fr(rng.randint(1, q - 1 if q > 1 else 1), q) * x for x in c]
            fam.append(F)
        test_family(l, H, fam, b, stats, kind)
    ex = stats.pop('ex')
    print({k: (float(v) if isinstance(v, Fr) else v) for k, v in stats.items()})
    print('examples of I6 failure', ex[:5])

main()
