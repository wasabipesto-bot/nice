#!/usr/bin/env python3
"""Referee A, PR 18 -- my own exact recomputation, written from the definitions of PUSH24/V2/PROOF.md
(Notation 2.0, Definitions 2.3, 2.6, 5.1, 5.2, 5.3, Lemmas 2.5, 5.1, 5.4) and from the mathematics of the
contribution's PROOF.md sections 1-3.  Not derived from the contributed check.py.  Standard library only.

usage: design.py LO HI MODE
  MODE = full   : everything, including the O(p^2) direct evaluations (meant for b <= 215)
  MODE = light  : closed-form counts and the O(p) checks only (for sample bases above 215)
One line per base on stdout; any failed claim raises AssertionError naming the claim (nothing is skipped silently:
claims that are EXPECTED to fail somewhere, i.e. the old IC, are recorded as data, not asserted).
"""
import sys
from fractions import Fraction as Fr
from math import gcd

OLD_EXC = {21, 22, 23, 25, 27, 28, 29, 31, 33, 34, 35, 37, 40, 43, 46, 52, 58, 64, 70}


def pd(b):
    p = b - 1
    return p, (p if p % 2 else 2 * p)


def U_of(b, kp):
    p, d = pd(b)
    g = gcd(3 * kp, d * d // p)          # Definition 2.3
    return g, d * d // g


def coset_counts(b, kp):
    """Definition 2.3 / Lemma 2.5: u^(k') = mean over delta = 1..p-1 of omega_k'(delta); all cosets have the
    same size d^2/(g p), so the mean is the pooled count divided by the pooled size."""
    p, d = pd(b)
    d2 = d * d
    g, U = U_of(b, kp)
    mod = g * p
    assert d2 % mod == 0, "g p | d^2"
    cnt = [0] * b
    starts = set()
    for delta in range(1, p):
        r0 = (3 * kp * delta) % mod
        assert r0 != 0 and r0 not in starts, "Lemma 2.4(b): cosets disjoint, 0 not in them"
        starts.add(r0)
        for xi in range(r0, d2, mod):
            cnt[b * xi // d2] += 1
    tot = (p - 1) * (d2 // mod)
    assert sum(cnt) == tot
    return cnt, tot


def floor_counts_brute(b, kp):
    p, d = pd(b)
    g, U = U_of(b, kp)
    cnt = [0] * b
    for R in range(U):
        if R % p:
            cnt[b * R // U] += 1
    return cnt, U - U // p


def floor_counts_closed(b, kp):
    p, d = pd(b)
    g, U = U_of(b, kp)

    def below(x):                       # number of R in [0, x) with p not dividing R
        return x - (x + p - 1) // p

    cnt = []
    for c in range(b):
        lo = -((-c * U) // b)
        hi = -((-(c + 1) * U) // b)
        cnt.append(below(hi) - below(lo))
    return cnt, U - U // p


def offsets(b):
    """Definition 5.1."""
    p = b - 1
    q = p + 1
    N1 = (5 * p) // 4
    sigma = Fr(3, 20) / (N1 + Fr(1, 4))
    eps0 = sigma / 4 ** (q + 2)
    t = [None] + [Fr(3, 20) + (j - 1) * sigma + eps0 * (4 ** (j - 1) - 1) for j in range(1, q + 1)]
    z = t[q]
    s = z - t[1]
    w = [None] + [(t[l + 1] - t[l]) / s for l in range(1, p + 1)]
    return N1, sigma, eps0, t, z, s, w


def run(b, mode):
    p, d = pd(b)
    q = p + 1
    out = {"b": b}
    # ---- the cube law u (Definition 2.6) ------------------------------------------------------------------
    laws = []
    for kp in (1, 2):
        g, U = U_of(b, kp)
        assert U % p == 0
        r = U // p
        assert 3 * r >= p, "3r >= p"
        cl, tot = floor_counts_closed(b, kp)
        assert tot == (p - 1) * r
        if mode == "full":
            cc, ctot = coset_counts(b, kp)
            fb, ftot = floor_counts_brute(b, kp)
            # Lemma 2.5: coset law = floor law (as probability vectors); also my closed form
            assert [Fr(x, ctot) for x in cc] == [Fr(x, ftot) for x in fb], "Lemma 2.5: coset law = floor law"
            assert fb == cl and ftot == tot, "closed-form count"
        assert cl == cl[::-1], "symmetry u_c = u_{p-c}"
        assert max(cl) <= r, "contribution (1): each bin has at most r elements"
        h = r // (p + 1)
        assert cl[0] >= r - 2 * h - 1, "contribution: zero bin >= r - 2h - 1"
        assert p * (2 * h + 1) <= 3 * r, "contribution: p(2h+1) <= 3r"
        # V2 Lemma 2.5 bound
        assert all(abs(Fr(x, tot) - Fr(1, b)) <= Fr(6, p * (p - 1)) for x in cl), "Lemma 2.5: |u-1/b| <= 6/(p(p-1))"
        laws.append([Fr(x, tot) for x in cl])
        out["r%d" % kp] = r
        out["zero%d" % kp] = "%d>=%d" % (cl[0], r - 2 * h - 1)
    u = [(2 * a + c) / 3 for a, c in zip(laws[0], laws[1])]
    assert sum(u) == 1 and u == u[::-1]
    assert all((p - 1) * x <= 1 for x in u), "contribution (1a)"
    assert p * (p - 1) * u[0] >= p - 3, "contribution (1b)"
    out["p(p-1)u0-(p-3)"] = float(p * (p - 1) * u[0] - (p - 3))
    out["max(p-1)u"] = float((p - 1) * max(u))
    # ---- offsets, Lemma 5.1(a) ----------------------------------------------------------------------------
    N1, sigma, eps0, t, z, s, w = offsets(b)
    assert Fr(12, 100) / (p + Fr(2, 10)) <= sigma <= Fr(12, 100) / (p - Fr(4, 10)), "5.1(a) sigma"
    assert Fr(27, 100) - Fr(24, 1000) / p <= z <= Fr(27, 100) + Fr(52, 1000) / p, "5.1(a) z"
    if p % 2:
        assert z >= Fr(27, 100), "5.1(a) z >= 0.27 for odd p"
    assert sum(w[1:]) == 1 and min(w[1:]) > 0
    assert max(w[1:]) <= Fr(67, 64 * p), "5.1(a) w_l <= 67/(64p)"
    assert Fr(237, 2000) <= s <= Fr(1, 8), "contribution: 237/2000 <= s <= 1/8"
    assert (p - 1) * max(w[1:]) <= Fr(67, 64), "contribution: (p-1)w <= 67/64"
    assert 1 - 3 * z >= eps0 and z < 2 * t[1], "5.1(b) tail"
    assert all(t[j] < t[j + 1] for j in range(1, q)) and t[1] > 0
    out["s"] = float(s)
    out["p*maxw"] = float(p * max(w[1:]))
    # ---- Definition 5.2 (old) and its replacement (new) ---------------------------------------------------
    eps = Fr(1, 20)
    lowb = Fr(1, 2 * (p - 1))
    Q = Fr(5, b) - 3 * u[0]
    Abar = [Q] + [(Fr(5, b) - 3 * u[c]) / 2 for c in range(1, p)]
    assert sum(Abar) == 1 and min(Abar) > 0, "Abar is a probability vector"
    t1 = t[1]
    assert t1 == Fr(3, 20) and 1 + t1 - z == 1 - s
    # old
    oAs0 = Q / (2 * (1 - t1))
    oAstar = [oAs0] + [(1 - oAs0) / (p - 1)] * (p - 1)
    oAprime = [(Abar[c] - (1 + t1 - z) * oAstar[c]) / (z - t1) for c in range(p)]
    assert sum(oAstar) == 1 and sum(oAprime) == 1
    old_min_star = min(oAstar)
    old_min_l = min(oAprime[c] - eps * w[c + 1] for c in range(p))     # entry c of A_l for any l-1 != c
    old_ok = (old_min_star >= lowb) and (old_min_l >= lowb)
    out["old_IC"] = old_ok
    out["old_min*(p-1)"] = float(min(old_min_star, old_min_l) * (p - 1))
    # new
    X = 10 * Q / 17
    assert X == oAs0, "new (A_*)_0 equals old (A_*)_0"
    Y = (Q - (1 - s) * X) / s
    assert Y == oAprime[0], "new A'_0 equals old A'_0"
    Aprime = [Y] + [(1 - Y) / (p - 1)] * (p - 1)
    Astar = [(Abar[c] - s * Aprime[c]) / (1 - s) for c in range(p)]
    assert Astar[0] == X
    assert sum(Astar) == 1 and sum(Aprime) == 1
    # the contribution's chain (2) and "Interior bound", each line
    assert (p - 1) * Q >= Fr(3, 2), "(2a)"
    assert all((p - 1) * a >= Fr(3, 4) for a in Abar[1:]), "(2b)"
    assert Q <= Fr(5, p + 1) - Fr(3 * (p - 3), p * (p - 1)) <= Fr(11, 100), "(2c)"
    assert (p - 1) * X >= Fr(15, 17) and X <= Fr(11, 170)
    assert Y == (1 + Fr(7, 10) / s) * X and X <= Y < Fr(447, 1000)
    assert all((p - 1) * a >= Fr(553, 1000) for a in Aprime)
    assert all((1 - s) * (p - 1) * Astar[c] >= Fr(5, 8) for c in range(1, p))
    new_min_star = min(Astar)
    new_min_l_formula = min(Aprime[c] - eps * w[c + 1] for c in range(p))
    assert new_min_star >= lowb and new_min_l_formula >= lowb, "NEW interior condition"
    assert max(Astar) < 1 and max(Aprime) + eps < 1
    newmin = min(new_min_star, new_min_l_formula) * (p - 1)
    out["new_min*(p-1)"] = float(newmin)
    out["new_min_exact"] = "%d/%d" % (newmin.numerator, newmin.denominator)
    out["new_min_where"] = "A_*" if new_min_star <= new_min_l_formula else "A_l"
    out["(p-1)X"] = float((p - 1) * X)
    out["Y"] = float(Y)
    iota = (1 + 3 / X) / eps
    assert iota <= 120 * p and 2 * X <= 1
    out["iota/p"] = float(iota / p)
    if mode == "full":
        # all p states, all p coordinates, directly from A_l := A' + eps(e_{l-1} - w)
        Al = [None] + [[Aprime[c] + eps * ((1 if c == l - 1 else 0) - w[c + 1]) for c in range(p)]
                       for l in range(1, p + 1)]
        mn = min(min(row) for row in Al[1:])
        assert mn == new_min_l_formula, "min over (l, c) of (A_l)_c is the formula"
        assert all(sum(row) == 1 for row in Al[1:]) and mn >= lowb
        assert max(max(row) for row in Al[1:]) < 1
        # Definition 5.3 at t0, evaluated directly (state by state)
        S = [None] * (p + 1)
        S[0] = (1 - t[1]) * Astar[0]
        dl = [None] + [t[l + 1] - t[l] for l in range(1, p + 1)]
        for c in range(1, p):
            S[c] = (1 + t[1] - t[q]) * Astar[c] + sum(dl[l] * Al[l][c] for l in range(1, p + 1))
        S[p] = sum(dl[l] * Al[l][0] for l in range(1, p + 1)) + (2 * t[1] - t[q]) * Astar[0]
        assert sum(S) == 1 and min(S) > 0
        assert all(2 * S[c] + 3 * u[c] == Fr(5, b) for c in range(b)), "Lemma 5.4(b): 2S(t0) + 3u = (5/b) 1"
        # derivative columns dS/dt_j, j = 1..q, from Definition 5.3 (coefficient of t_j), full length b
        seq = [Astar] + Al[1:] + [Astar]          # states 0..q
        cols = []
        for j in range(1, q + 1):
            diff = [seq[j - 1][c] - seq[j][c] for c in range(p)]     # state j-1 ends, state j begins at t_j
            col = [0] * (p + 1)
            for c in range(1, p):
                col[c] = diff[c]
            # residue 0: state 0 shows digit 0 on (0,t_1); states 1..p show p; state q shows p on (t_q, 2t_1)
            # and 0 on (2t_1, 1).  S_0 = t_1 A*_0 + (1 - 2 t_1) A*_0 ;  S_p = sum dl (A_l)_0 + (2t_1 - t_q) A*_0
            if j == 1:
                col[0] = -Astar[0]
                col[p] = -Al[1][0] + 2 * Astar[0]
            elif j == q:
                col[0] = 0
                col[p] = Al[p][0] - Astar[0]
            else:
                col[0] = 0
                col[p] = Al[j - 1][0] - Al[j][0]
            assert sum(col) == 0, "Lemma 5.4(a) differentiated"
            assert sum(abs(x) for x in col) <= 3, "Lemma 5.4(c): column norm <= 3"
            cols.append(col)
        out["max_col_norm"] = float(max(sum(abs(x) for x in col) for col in cols))
        # structure of J (rows c = 0..p-1, columns j = 1..p)
        assert cols[0][0] == -X
        for j in range(2, p + 1):
            col = cols[j - 1]
            for c in range(p):
                want = 0 if c == 0 else eps * ((1 if c == j - 2 else 0) - (1 if c == j - 1 else 0))
                assert col[c] == want, "J structure"
        # solve J tau = r by the back-substitution of Lemma 5.4(c) for the worst-case r, and check J tau = r
        # for every unit vector r (O(p^2) each is too much for all c at large p: do c = 0, 1, p-1 and 3 others)
        def Jmul(tau):          # tau[1..p]
            res = [cols[0][c] * tau[1] for c in range(p)]
            for j in range(2, p + 1):
                if j - 2 >= 1:
                    res[j - 2] += eps * tau[j]
                res[j - 1] -= eps * tau[j]
            return res
        def solve(r):
            tau = [None] * (p + 2)
            tau[1] = -r[0] / X
            tau[p + 1] = 0
            rp = [None] + [r[c] - cols[0][c] * tau[1] for c in range(1, p)]
            acc = 0
            for c in range(p - 1, 0, -1):
                acc += rp[c]
                tau[c + 1] = -acc / eps
            return tau[:p + 1]
        worst = 0
        for c in sorted({0, 1, 2, p // 2, p - 2, p - 1}):
            r = [0] * p
            r[c] = 1
            tau = solve(r)
            assert Jmul(tau) == r, "J tau = r"
            worst = max(worst, max(abs(x) for x in tau[1:]))
        assert worst <= iota
        out["max|Jinv|(sampled)/iota"] = float(worst / iota)
    return out


if __name__ == "__main__":
    lo, hi, mode = int(sys.argv[1]), int(sys.argv[2]), sys.argv[3]
    bad_old = []
    for b in range(lo, hi + 1):
        o = run(b, mode)
        if not o["old_IC"]:
            bad_old.append(b)
        print(" ".join("%s=%s" % (k, (("%.6f" % v) if isinstance(v, float) else v)) for k, v in o.items()), flush=True)
    print("RANGE %d..%d mode=%s : all asserted claims hold; old IC fails at %s" % (lo, hi, mode, bad_old))
    exp = sorted(x for x in OLD_EXC if lo <= x <= hi)
    print("old-exception list in this range as V2 states it: %s ; equal: %s" % (exp, exp == bad_old))
