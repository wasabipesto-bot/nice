# Reader B-M4: own census of the lemma bounds for MixGF (exact integer / Fraction arithmetic).
import sys
from fractions import Fraction as Fr
from math import isqrt

def factor(n):
    f = {}
    d = 2
    while d * d <= n:
        while n % d == 0:
            f[d] = f.get(d, 0) + 1
            n //= d
        d += 1
    if n > 1:
        f[n] = f.get(n, 0) + 1
    return f

def ceil_div(a, b):
    return -((-a) // b)

def g3_run(m, use=("c", "b", "T", "Q")):
    """Upper bound on the cube run (before +6) for a G3 digit; returns (bound as Fraction, lemma)."""
    M = m // 3
    fac = factor(M)
    f = fac.get(2, 0)
    Q = M >> f
    best = (Fr(M), "none")  # trivial
    # G3W(c): odd prime d | M (M even), e0 = d, s = 4d, sigma = 2M/d
    if "c" in use and f >= 1:
        for d in fac:
            if d == 2:
                continue
            s = 4 * d
            sp = s * ceil_div(16, s)
            if 9 * sp * sp <= 4 * M:
                bd = Fr(M, d) + d + sp
                if bd < best[0]:
                    best = (bd, "c%d" % d)
    # G3W(b): odd divisor d of Q (d=1 allowed), f>=1, e0 = 2^{f+1} d, s = 2^{f+2} d, sigma = 2Q/d
    if "b" in use and f >= 1:
        divs = [1]
        for pr, e in fac.items():
            if pr == 2:
                continue
            divs = [x * pr ** i for x in divs for i in range(e + 1)]
        for d in divs:
            s = 2 ** (f + 2) * d
            sp = s * ceil_div(16, s)
            if 9 * sp * sp <= 4 * M:
                bd = Fr(Q, d) + 2 ** (f + 1) * d + sp
                if bd < best[0]:
                    best = (bd, "b%d" % d)
    # T3: prime D || M, H = M/D
    if "T" in use:
        win = ceil_div(29 * M, 100)
        for D, e in fac.items():
            if D == 2 or e != 1:
                continue
            H = M // D
            w = Fr(18 * D * (m + 1), m * m)
            if 4 * w >= 1:
                continue
            N = (win - 1 - 2 * D) // H
            n = (N - 1) // 2
            if n >= 1 and Fr(n * n, D) >= 2 * w:
                bd = Fr(win - 1)
                if bd < best[0]:
                    best = (bd, "T%d" % D)
    # Q3: prime D >= 37, D^2 | M: run < 8M/D
    if "Q" in use:
        for D, e in fac.items():
            if D >= 37 and e >= 2:
                bd = Fr(ceil_div(8 * M, D) - 1)
                if bd < best[0]:
                    best = (bd, "Q%d" % D)
    return best

def f_run(m):
    M4 = m // 4
    assert M4 % 3 == 0
    # F3: sigma = M4/3, Ebar = 24; J <= sigma/2 + 24 ; needs m >= 3888 (|tau| = 16 worst case)
    assert 3 * 18 * 18 * 16 <= 4 * m
    return Fr(M4, 6) + 24

def closed(b):
    m = b - 1
    L = ceil_div(b, 5)
    g, lem = g3_run(m)
    fr = f_run(m)
    # K = J-bound + 6 for each digit; either order
    tot = max(g + 6 + fr, fr + 6 + g)
    return tot < L, lem, tot, L

if __name__ == "__main__":
    lo, hi = int(sys.argv[1]), int(sys.argv[2])
    nb = 0; opn = []; lems = {}
    for b in range(lo, hi + 1):
        m = b - 1
        if m % 12 or m % 9 == 0:
            continue
        nb += 1
        ok, lem, tot, L = closed(b)
        lems[lem[0]] = lems.get(lem[0], 0) + 1
        if not ok:
            opn.append((b, lem, float(tot), L))
    print("bases", nb, "open", len(opn), "lemma-used counts", lems)
    for o in opn[:50]:
        print(o, "m/3 =", (o[0] - 1) // 3, factor((o[0] - 1) // 3))
