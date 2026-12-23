#!/usr/bin/env python3
"""Referee checks for W2/P12-MOMENT.md Theorems A and C (exact rationals; own code only).

usage: python3 -I check.py lemma0 BMAX | A BMAX | C BMAX | Claw BMIN BMAX | lp D b1 [b2 ...]
"""
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from fractions import Fraction as F
from reflp import ulaw, partitions, mlp, simplex


def S(lam, r):
    tot = 0
    for c in lam:
        v = 1
        for i in range(r):
            v *= (c - i)
        tot += v
    return tot


def lemma0(bmax):
    for b in range(2, bmax + 1):
        U = ulaw(b)
        E = lambda f: sum(p * f(l) for l, p in U.items())
        got = (E(lambda l: S(l, 2)), E(lambda l: S(l, 3)), E(lambda l: S(l, 4)), E(lambda l: S(l, 2) ** 2))
        want = (F(b - 1), F((b - 1) * (b - 2), b), F((b - 1) * (b - 2) * (b - 3), b * b), F((b - 1) ** 2 * (b + 2), b))
        assert got == want, (b, got, want)
    print(f"lemma0: E S2, E S3, E S4, E S2^2 match Lemma 0 exactly for 2 <= b <= {bmax}")


def closedA(b):
    return F(b - 1, 2 * b) if b % 3 == 1 else F(b * b - b + 2, 2 * b * b)


def thmA(bmax):
    for b in range(2, bmax + 1):
        U = ulaw(b)
        pand = tuple([1] * b)
        # certificate (a): P1 = sum c(c-2)(c-3) / (2b)
        P1 = lambda l: F(sum(c * (c - 2) * (c - 3) for c in l), 2 * b)
        assert all(P1(l) >= 0 for l in U) and P1(pand) == 1
        assert sum(p * P1(l) for l, p in U.items()) == F(b * b - b + 2, 2 * b * b)
        if b % 3 == 1:
            P2 = lambda l: F(sum(c * (c - 3) ** 2 for c in l) - 4, 4 * (b - 1))
            assert all(P2(l) >= 0 for l in U) and P2(pand) == 1, b
            assert sum(p * P2(l) for l, p in U.items()) == F(b - 1, 2 * b)
        # explicit law (c)
        M = closedA(b)
        law = None
        if b % 3 in (0, 2) and b >= 6:
            js = [j for j in range(0, b // 3 + 1) if (b - 3 * j) % 2 == 0]
            js_ = F(b * (b - 2), 3 * (b + 2))
            j0 = max(j for j in js if j <= js_)
            j1 = min(j for j in js if j >= js_)
            pi = F(1) if j1 == j0 else (js_ - j0) / (j1 - j0)
            lam = lambda j: tuple(sorted([3] * j + [2] * ((b - 3 * j) // 2), reverse=True))
            law = {pand: M}
            law[lam(j1)] = law.get(lam(j1), 0) + (1 - M) * pi
            law[lam(j0)] = law.get(lam(j0), 0) + (1 - M) * (1 - pi)
        elif b % 3 == 1 and b >= 4:
            eps = F(2, b + 1)
            l1 = tuple(sorted([3] * ((b - 4) // 3) + [2, 2], reverse=True))
            l2 = tuple(sorted([3] * ((b - 1) // 3) + [1], reverse=True))
            law = {pand: M, l1: (1 - M) * (1 - eps), l2: (1 - M) * eps}
        if law is not None:
            assert all(sum(l) == b for l in law) and all(v >= 0 for v in law.values()) and sum(law.values()) == 1
            for r in (2, 3):
                assert sum(v * S(l, r) for l, v in law.items()) == sum(p * S(l, r) for l, p in U.items()), (b, r)
    print(f"A: certificates P1 (all b) and P2 (b = 1 mod 3) >= 0 on every profile, = 1 at pand, E_U = closed form; "
          f"explicit laws valid and moment-matching (S2, S3 against U's exact law) for 2 <= b <= {bmax} where claimed")


def closedC(b):
    return F(2 * b * b - b + 2, b * b * (b + 2)) if b % 2 == 0 else F(2 * (b - 1), b * (b + 1))


def thmC(bmax):
    for b in range(2, bmax + 1):
        U = ulaw(b)
        pand = tuple([1] * b)
        n = b // 2
        P = lambda l: F((S(l, 2) // 2 - n) * (S(l, 2) // 2 - n - 1), n * (n + 1))
        assert all(S(l, 2) % 2 == 0 for l in U)
        assert all(P(l) >= 0 for l in U) and P(pand) == 1
        assert sum(p * P(l) for l, p in U.items()) == closedC(b), b
    print(f"C(a): certificate >= 0 on every profile, = 1 at pand, E_U P = closed form for 2 <= b <= {bmax}")


def claw(bmin, bmax):
    """Theorem C(b)'s law: (1) the report's product construction literally; (2) any coupling of X in {n, n+1},
    j in {0,1,2}, l in {0..L+2} with the required marginal means, all support profiles valid (exact feasibility LP)."""
    for b in range(bmin, bmax + 1):
        M = closedC(b)
        u = 1 / (1 - M)
        n = b // 2
        mu1 = (b - 1) * u
        p = (mu1 - 2 * n) / 2
        jbar = F((b - 1) * (b - 2), 2 * b * b) * u
        lbar = F((b - 1) * (b - 2) * (b - 3), 24 * b * b) * u
        L = lbar.numerator // lbar.denominator

        def valid(X, j, l):
            i = X - 3 * j - 6 * l
            m = b - 2 * i - 3 * j - 4 * l
            return i >= 0 and m >= 0

        def moments_ok(law):
            # law: dict (X,j,l) -> prob ; check E S2, E S2^2, E S3, E S4 against u * U-values
            E = lambda f: sum(w * f(*k) for k, w in law.items())
            ok = (E(lambda X, j, l: 2 * X) == (b - 1) * u and
                  E(lambda X, j, l: 4 * X * X) == F((b - 1) ** 2 * (b + 2), b) * u and
                  E(lambda X, j, l: 6 * j + 24 * l) == F((b - 1) * (b - 2), b) * u and
                  E(lambda X, j, l: 24 * l) == F((b - 1) * (b - 2) * (b - 3), b * b) * u and
                  sum(law.values()) == 1 and all(w >= 0 for w in law.values()))
            return ok

        # (1) literal product law
        lit = {}
        for X, wx in ((n, 1 - p), (n + 1, p)):
            for j, wj in ((0, 1 - jbar), (1, jbar)):
                for l, wl in ((L, 1 - (lbar - L)), (L + 1, lbar - L)):
                    w = wx * wj * wl
                    if w:
                        lit[(X, j, l)] = lit.get((X, j, l), 0) + w
        lit_valid = all(valid(*k) for k in lit) and moments_ok(lit)
        # (2) best coupling
        cells = [(X, j, l) for X in (n, n + 1) for j in (0, 1, 2) for l in range(0, L + 3) if valid(X, j, l)]
        A = [[F(1)] * len(cells),
             [F(1) if k[0] == n + 1 else F(0) for k in cells],
             [F(k[1]) for k in cells],
             [F(k[2]) for k in cells]]
        t = [F(1), p, jbar, lbar]
        try:
            simplex(A, t, [F(0)] * len(cells))
            # re-solve to get an explicit point: maximise nothing, read basis via a tiny exact solve
            feas = True
        except RuntimeError:
            feas = False
        print(f"b={b}: M={M}, p={p}, jbar={float(jbar):.4f}, lbar={float(lbar):.4f}, L={L}; "
              f"literal product law valid: {lit_valid}; some coupling (j<=2, l<=L+2) feasible: {feas}", flush=True)


if __name__ == "__main__":
    cmd = sys.argv[1]
    if cmd == "lemma0":
        lemma0(int(sys.argv[2]))
    elif cmd == "A":
        thmA(int(sys.argv[2]))
    elif cmd == "C":
        thmC(int(sys.argv[2]))
    elif cmd == "Claw":
        claw(int(sys.argv[2]), int(sys.argv[3]))
    elif cmd == "lp":
        D = int(sys.argv[2])
        for b in map(int, sys.argv[3:]):
            v = mlp(b, D)
            if D == 4:
                print(f"   closed form A: {closedA(b)}; equal: {v == closedA(b)}")
            if D == 5:
                print(f"   closed form C: {closedC(b)}; equal: {v == closedC(b)}")
