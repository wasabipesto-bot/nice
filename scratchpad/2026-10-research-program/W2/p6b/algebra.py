#!/usr/bin/env python3
"""Finite checks behind the proof in W2/P6-TEMPLATES.md (no base b involved except through b mod 3).

1. Families F1, F2, F0: for lambda = 1..LMAX, the two polynomials have equal coefficient multisets, equal multisets
   of nonzero square coefficients, and cube multisets differing by exactly e_t - e_c - e_{t-c}.
2. The exponent sets: {0,1,3} and {0,1,6,8} are Sidon with exactly one 3-sum coincidence; {0,1,4}, {0,1,4,13} are
   Sidon and B3.
3. Lattice facts: span(tau_4, tau_6, tau_7) = {v in Z^[0,8] : sum v = 0, sum d v_d = 0, v_2 = v_5 = 0, phi_1 = phi_2 = 0};
   psi(Lambda_0 cap Z^[0,8]) has index 3 in Z^4; the five Phi-images have determinant +-3 for b = 0, 1, 2 mod 3.
4. Phi(tau_t) = 0 for every t in 9..TMAX.
Usage: algebra.py LMAX TMAX"""
import itertools
import sys
from collections import Counter
from fractions import Fraction


def coeffs(R, p):
    out = {0: 1}
    for _ in range(p):
        new = Counter()
        for e1, c1 in out.items():
            for e2, c2 in R.items():
                new[e1 + e2] += c1 * c2
        out = dict(new)
    return Counter(c for c in out.values() if c)


def msub(a, b):
    v = Counter(a)
    v.subtract(b)
    return {k: x for k, x in v.items() if x}


def fam(kind, lam):
    if kind == "F1":
        return {0: 1, 1: 1, 3: lam}, {0: 1, 1: 1, 4: lam}, 1 + 3 * lam, 1
    if kind == "F2":
        return {0: 1, 1: 2, 3: lam}, {0: 1, 1: 2, 4: lam}, 8 + 3 * lam, 8
    if kind == "F0":
        return {0: 1, 1: 1, 6: 1, 8: lam}, {0: 1, 1: 1, 4: 1, 13: lam}, 3 + 3 * lam, 3


def sums(S, k):
    d = Counter()
    for M in itertools.combinations_with_replacement(S, k):
        d[sum(M)] += 1
    return d


def rank_det(rows):
    A = [[Fraction(x) for x in r] for r in rows]
    n = len(A[0])
    rk = 0
    for c in range(n):
        piv = next((i for i in range(rk, len(A)) if A[i][c] != 0), None)
        if piv is None:
            continue
        A[rk], A[piv] = A[piv], A[rk]
        for i in range(len(A)):
            if i != rk and A[i][c] != 0:
                f = A[i][c] / A[rk][c]
                A[i] = [x - f * y for x, y in zip(A[i], A[rk])]
        rk += 1
    return rk


def det(M):
    A = [[Fraction(x) for x in r] for r in M]
    n = len(A)
    d = Fraction(1)
    for i in range(n):
        piv = next((k for k in range(i, n) if A[k][i] != 0), None)
        if piv is None:
            return 0
        if piv != i:
            A[i], A[piv] = A[piv], A[i]
            d = -d
        d *= A[i][i]
        for k in range(i + 1, n):
            f = A[k][i] / A[i][i]
            A[k] = [x - f * y for x, y in zip(A[k], A[i])]
    return d


def psi(v):
    return (v.get(2, 0), v.get(5, 0), sum(x for d, x in v.items() if d % 3 == 1),
            sum(x for d, x in v.items() if d % 3 == 2))


def tau(t):
    if t % 3 == 1:
        c = 1
    elif t % 3 == 2:
        c = 8
    else:
        c = 3
    v = Counter({t: 1, 0: 1})
    v[c] -= 1
    v[t - c] -= 1
    return {k: x for k, x in v.items() if x}


def main():
    LMAX, TMAX = int(sys.argv[1]), int(sys.argv[2])
    # 1
    for kind in ("F1", "F2", "F0"):
        for lam in range(1, LMAX + 1):
            R, Rp, t, c = fam(kind, lam)
            assert Counter(R.values()) == Counter(Rp.values())
            assert coeffs(R, 2) == coeffs(Rp, 2), (kind, lam)
            k = msub(coeffs(R, 3), coeffs(Rp, 3))
            want = Counter({t: 1})
            want[c] -= 1
            want[t - c] -= 1
            want = {a: x for a, x in want.items() if x}
            assert k == want, (kind, lam, k, want)
        print(f"{kind}: lambda 1..{LMAX}: coefficient and square multisets equal, cube difference e_t - e_c - e_(t-c)")
    # 2
    for S in ((0, 1, 3), (0, 1, 6, 8), (0, 1, 4), (0, 1, 4, 13)):
        s2 = sums(S, 2)
        s3 = sums(S, 3)
        print(f"set {S}: Sidon={max(s2.values()) == 1}, 3-sum coincidences={[(s, n) for s, n in s3.items() if n > 1]}")
    # 3a: Lambda_T(8)
    t4, t6, t7 = tau(4), tau(6), tau(7)
    basis = [[v.get(d, 0) for d in range(9)] for v in (t4, t6, t7)]
    # kernel of constraints on Z^9: sum, sum d v, v2, v5, phi1, phi2
    cons = [[1] * 9, list(range(9)), [int(d == 2) for d in range(9)], [int(d == 5) for d in range(9)],
            [int(d % 3 == 1) for d in range(9)], [int(d % 3 == 2) for d in range(9)]]
    print("rank of constraints on Z^[0,8]:", rank_det(cons), "-> kernel rank", 9 - rank_det(cons))
    for row in basis:
        assert all(sum(a * b for a, b in zip(row, cr)) == 0 for cr in cons)
    # saturation: 3x3 minors of the basis on coordinates 4, 6, 7 is unitriangular
    sub = [[row[4], row[6], row[7]] for row in basis]
    print("tau_4, tau_6, tau_7 on coordinates (4, 6, 7):", sub, "det", det(sub))
    # 3b: J
    imgs = []
    for d in range(2, 9):
        g = Counter({d: 1, 1: -d, 0: d - 1})
        imgs.append(psi(g))
    print("psi(g_d), d = 2..8:", imgs)
    print("det of psi(g_2), psi(g_5), psi(g_3), psi(g_8) + 3 psi(g_3):",
          det([imgs[0], imgs[3], imgs[1], [x + 3 * y for x, y in zip(imgs[6], imgs[1])]]))
    # 3c: the five images
    for bm in (0, 1, 2):
        c1 = int(bm == 1)
        c2 = 1 + int(bm == 2)
        rows = [(-1, -1, -c1, -c2, -1), (1, 0, c1, c2, 1), (-2, 0, -c1, -c2, -1), (-1, 0, -1, -1, 0),
                (0, 0, -3, 0, 0)]
        print(f"b = {bm} mod 3: det of the five Phi-images = {det(rows)}")
    # 4
    for t in range(9, TMAX + 1):
        v = tau(t)
        assert sum(v.values()) == 0 and sum(d * x for d, x in v.items()) == 0, t
        assert psi(v) == (0, 0, 0, 0), (t, v)
        assert max(v) == t and v[t] == 1
    print(f"tau_t for t = 9..{TMAX}: in Lambda_0, psi = 0, leading coefficient 1 at t")


if __name__ == "__main__":
    main()
