"""X1 E1: one lattice call for an interior window, exact LLL (fractions), standard library only.

Problem: f(x) = (n0 + x)^delta, x in [0, X); window = digits s..s+w-1 of f(x); prescribe them (value v):
f(x) mod M in [v*W, (v+1)*W), M = b^(s+w), W = b^s.  Plant a solution x0 and ask whether LLL on the
linearised lattice (monomials x, x^2, ..., x^delta, and the error y) recovers it.

Linearisation: z_j = x^j (j = 1..delta) as independent unknowns with |z_j| < X^j, y in [0, W).
Lattice volume heuristic: unique (findable) when X^(1+2+...+delta) * W < M, i.e. w > (delta(delta+1)/2) * u.
The information bound for any output-poly method is X * W / M <= poly, i.e. w >= u.
"""
import random
import sys
from fractions import Fraction


def lll(B, delta=Fraction(3, 4)):
    B = [list(r) for r in B]
    n = len(B)

    def dot(a, c):
        return sum(x * y for x, y in zip(a, c))

    def gso(B):
        Bs = []
        mu = [[Fraction(0)] * n for _ in range(n)]
        for i in range(n):
            v = [Fraction(x) for x in B[i]]
            for j in range(i):
                mu[i][j] = Fraction(dot(B[i], Bs[j])) / dot(Bs[j], Bs[j])
                v = [a - mu[i][j] * c for a, c in zip(v, Bs[j])]
            Bs.append(v)
        return Bs, mu

    Bs, mu = gso(B)
    k = 1
    while k < n:
        for j in range(k - 1, -1, -1):
            q = round(mu[k][j])
            if q:
                B[k] = [a - q * c for a, c in zip(B[k], B[j])]
                Bs, mu = gso(B)
        if dot(Bs[k], Bs[k]) >= (delta - mu[k][k - 1] ** 2) * dot(Bs[k - 1], Bs[k - 1]):
            k += 1
        else:
            B[k], B[k - 1] = B[k - 1], B[k]
            Bs, mu = gso(B)
            k = max(k - 1, 1)
    return B


def trial(b, deg, u, s, w, rng):
    X = b ** u
    W = b ** s
    M = b ** (s + w)
    from math import comb
    if MODE == 'shift':  # f(x) = (n0 + x)^deg: top coefficient 1 (x = the low part of n)
        n0 = rng.randrange(b ** (u + 3), b ** (u + 4))
        c = [comb(deg, j) * n0 ** (deg - j) % M for j in range(deg + 1)]
    else:  # generic: every coefficient uniform mod M (x = a middle block times a generic unit)
        c = [rng.randrange(M) for _ in range(deg + 1)]
    fx = lambda x: sum(cj * x ** j for j, cj in enumerate(c)) % M
    x0 = rng.randrange(X)
    v = fx(x0) // W
    A = v * W
    # f(x) = sum_j c_j x^j ; condition sum_{j>=1} c_j z_j - y = A - c_0 (mod M), y in [0, W)
    d = (A - c[0]) % M
    # unknowns z_1..z_deg, y; y = sum c_j z_j - d + kM ; centre y at W/2 (scale by 2 to stay integral)
    K = 2 * X ** (deg * (deg + 1) // 2) * W  # common scale
    wts = [K // X ** j for j in range(1, deg + 1)]
    wy = K // W
    dim = deg + 2
    rows = []
    for j in range(deg):
        r = [0] * dim
        r[j] = wts[j]
        r[deg] = c[j + 1] * wy * 2
        rows.append(r)
    r = [0] * dim
    r[deg] = M * wy * 2
    rows.append(r)
    r = [0] * dim
    r[deg] = (-2 * d - W) * wy
    r[deg + 1] = K
    rows.append(r)
    red = lll(rows)
    # look for x0 among small combinations of the reduced basis having last coordinate +-K
    found = set()
    import itertools
    for coeffs in itertools.product((-2, -1, 0, 1, 2), repeat=dim):
        vec = [sum(cf * red[i][k] for i, cf in enumerate(coeffs)) for k in range(dim)]
        if abs(vec[-1]) != K:
            continue
        sgn = 1 if vec[-1] == K else -1
        z1 = sgn * vec[0] // wts[0]
        if 0 <= z1 < X and fx(z1) // W == v:
            found.add(z1)
    nsol_expected = X * W / M
    return x0 in found, len(found), nsol_expected


MODE = 'generic'


def main():
    global MODE
    MODE = sys.argv[5] if len(sys.argv) > 5 else 'generic'
    rng = random.Random(12)
    b = int(sys.argv[1]) if len(sys.argv) > 1 else 10
    trials = int(sys.argv[2]) if len(sys.argv) > 2 else 30
    print(f"base {b}; trials per cell {trials}; s = 3 (window starts at digit 3); coefficients: {MODE}")
    print("deg  u  w   w/u  lin-bound(w>)  hit-rate  mean#found  E#solutions")
    us = [int(a) for a in sys.argv[3].split(',')] if len(sys.argv) > 3 else [1, 2]
    degs = [int(a) for a in sys.argv[4].split(',')] if len(sys.argv) > 4 else [2, 3]
    for deg in degs:
        for u in us:
            tri = deg * (deg + 1) // 2
            for w in range(u, tri * u + 3 + (u if u >= 6 else 0), max(1, u // 2)):
                hits = 0
                fsum = 0
                for _ in range(trials):
                    h, nf, ne = trial(b, deg, u, 3, w, rng)
                    hits += h
                    fsum += nf
                print(f"{deg:3d} {u:2d} {w:2d} {w/u:5.2f}  {tri*u:6d}        {hits/trials:6.2f}   {fsum/trials:7.2f}   {ne:9.3g}")
                sys.stdout.flush()


if __name__ == "__main__":
    main()
