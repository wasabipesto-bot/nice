"""Span-u representer family (W2/p12), second version: the reproduction identities are eliminated EXACTLY
(gamma_0..gamma_k affine in the free gamma_j, j > k), the profile constraints psi(c) <= tau are computed with exact
integers and rounded once to float, the LP min tau is solved in floating point (HiGHS), and the resulting gamma is then
CHECKED EXACTLY: reproduction sum_j gamma_j (j)_s = (b)_s (s <= k) holds by construction (verified), and max_c psi(c)
is computed exactly over every profile of b.  The printed bound M(b, D) >= 1/max_c psi is therefore exact for that
(b, D), whatever the float LP's accuracy (the float only affects how close to the family's optimum it is).
Usage: python repcg2.py b D [D ...]
"""
import sys, os, time
from fractions import Fraction as Fr
from math import comb, log, gcd
import numpy as np
from scipy.optimize import linprog


def partitions(n, maxp=None):
    if maxp is None:
        maxp = n
    if n == 0:
        yield ()
        return
    for k in range(min(n, maxp), 0, -1):
        for rest in partitions(n - k, k):
            yield (k,) + rest


def ff(x, k):
    r = 1
    for i in range(k):
        r *= x - i
    return r


def esym(b):
    profs = list(partitions(b))
    E = []
    for lam in profs:
        e = [1] + [0] * b
        for c in lam:
            for j in range(b, 0, -1):
                e[j] += c * e[j - 1]
        E.append(e)
    return profs, E


def lcm(a, b):
    return a * b // gcd(a, b)


def run(b, D, profs, E, out):
    t0 = time.time()
    k = D - 1
    n = b + 1
    free = list(range(k + 1, n))
    nf = len(free)
    beta = [Fr(b ** j, ff(b, j)) for j in range(n)]
    aff = {}
    for j in free:
        v = [Fr(0)] * (nf + 1); v[1 + free.index(j)] = Fr(1); aff[j] = v
    for s in range(k, -1, -1):
        v = [Fr(0)] * (nf + 1); v[0] = Fr(ff(b, s))
        for j in range(s + 1, n):
            w = ff(j, s)
            if w:
                v = [a - w * x for a, x in zip(v, aff[j])]
        aff[s] = [a / ff(s, s) for a in v]
    H = [[beta[j] / comb(b, j) * aff[j][f] for f in range(nf + 1)] for j in range(n)]
    Ld = [1] * (nf + 1)
    for f in range(nf + 1):
        for j in range(n):
            Ld[f] = lcm(Ld[f], H[j][f].denominator)
    N = [[int(H[j][f] * Ld[f]) for f in range(nf + 1)] for j in range(n)]
    G = np.empty((len(E), nf + 1))
    for i, e in enumerate(E):
        for f in range(nf + 1):
            G[i, f] = sum(e[j] * N[j][f] for j in range(n) if e[j]) / Ld[f]  # int/int: correctly rounded
    t1 = time.time()
    # rows: sum_f G[c,1+f] z_f - tau <= -G[c,0]; scale each row
    sc = np.maximum(1.0, np.abs(G).max(axis=1))
    Aub = np.hstack([G[:, 1:], -np.ones((len(E), 1))]) / sc[:, None]
    bub = -G[:, 0] / sc
    cvec = np.zeros(nf + 1); cvec[-1] = 1
    res = linprog(cvec, A_ub=Aub, b_ub=bub, bounds=[(None, None)] * (nf + 1), method='highs',
                  options={'primal_feasibility_tolerance': 1e-10, 'dual_feasibility_tolerance': 1e-10})
    t2 = time.time()
    if res.status != 0:
        print(f"b={b} D={D}: float LP status {res.status} {res.message}", flush=True, file=out)
        return
    tau_f = res.fun
    z = [Fr(float(v)) for v in res.x[:nf]]
    gam = [aff[j][0] + sum(aff[j][1 + f] * z[f] for f in range(nf)) for j in range(n)]
    rep = all(sum(gam[j] * ff(j, s) for j in range(n)) == ff(b, s) for s in range(k + 1))
    w = [gam[j] * beta[j] / comb(b, j) for j in range(n)]
    L = 1
    for x in w:
        L = lcm(L, x.denominator)
    W = [int(x * L) for x in w]
    vals = [sum(Wj * ej for Wj, ej in zip(W, e)) for e in E]
    imax = max(range(len(vals)), key=lambda i: vals[i])
    mx = Fr(vals[imax], L)
    pand = profs.index(tuple([1] * b))
    lnb = -log(float(mx)) / b if mx > 0 else float('nan')
    print(f"b={b} D={D}: float LP tau = {tau_f:.6e}; exact check: reproduction {rep}, max_c psi = {float(mx):.6e} "
          f"(at profile {'.'.join(map(str, profs[imax][:10]))}{'...' if len(profs[imax]) > 10 else ''}), "
          f"psi(pand) = {float(Fr(vals[pand], L)):.6e}; CERTIFIED M(b,D) >= {float(1 / mx):.6e} (ln/b = {lnb:.4f}); "
          f"times {t1 - t0:.0f}s + {t2 - t1:.0f}s + {time.time() - t2:.0f}s", flush=True, file=out)


if __name__ == '__main__':
    b = int(sys.argv[1])
    profs, E = esym(b)
    for D in map(int, sys.argv[2:]):
        run(b, D, profs, E, sys.stdout)
