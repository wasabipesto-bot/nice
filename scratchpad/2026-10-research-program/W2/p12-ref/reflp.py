#!/usr/bin/env python3
"""Referee's own exact LP for M(b, D) (written independently of W2/p12 and MB/ code).

M(b, D) = max q(pand) over laws q on partitions of b with E_q f = E_U f for every
label-symmetric polynomial f of degree < D in the counts.  Rows used here: the power-sum
monomials p_nu(lambda) = prod_r p_{nu_r}(lambda), p_r = sum_a c_a^r, nu with parts >= 2 and
|nu| <= D - 1, plus the constant 1 (p_1 = b is constant on profiles, so these span S_D as
functions on profiles).  U's profile law is computed exactly from multinomial counts.

Solver: dense tableau simplex in Fractions (two phases, Dantzig rule with a Bland fallback).
The result is then certified independently of the pivoting: primal x >= 0 with A x = t on ALL
rows, and the dual polynomial P = sum y_r f_r is checked to satisfy P(lambda) >= [lambda = pand]
on EVERY profile, with E_U P (recomputed from U's law directly) equal to the primal value.

usage: python3 -I reflp.py D b1 [b2 ...]
"""
import sys
from fractions import Fraction as F
from math import factorial
from collections import Counter


def partitions(n, maxpart=None):
    if maxpart is None:
        maxpart = n
    if n == 0:
        yield ()
        return
    for k in range(min(n, maxpart), 0, -1):
        for rest in partitions(n - k, k):
            yield (k,) + rest


def ulaw(b):
    """exact probability of each profile under b^b uniform words"""
    out = {}
    tot = 0
    for lam in partitions(b):
        l = len(lam)
        mult = Counter(lam)
        # words with a given count vector: b!/prod c!; label assignments: b!/((b-l)! prod m_k!)
        w = factorial(b)
        for c in lam:
            w //= factorial(c)
        lab = factorial(b) // factorial(b - l)
        for k, m in mult.items():
            lab //= factorial(m)
        out[lam] = w * lab
        tot += w * lab
    assert tot == b ** b, "profile law does not sum to b^b"
    return {lam: F(v, b ** b) for lam, v in out.items()}


def rowspec(D):
    specs = [()]
    for s in range(2, D):
        for nu in partitions(s):
            if min(nu) >= 2:
                specs.append(nu)
    return specs


def feat(lam, nu):
    v = 1
    for r in nu:
        v *= sum(c ** r for c in lam)
    return v


def simplex(A, t, c):
    """max c.x s.t. A x = t, x >= 0 (A: list of rows of Fractions). returns (value, basis, rows kept)"""
    m = len(A)
    n = len(A[0])
    # make rhs >= 0
    A = [row[:] for row in A]
    t = t[:]
    for i in range(m):
        if t[i] < 0:
            A[i] = [-a for a in A[i]]
            t[i] = -t[i]
    # tableau with artificials n..n+m-1
    T = [A[i] + [F(1) if j == i else F(0) for j in range(m)] + [t[i]] for i in range(m)]
    basis = [n + i for i in range(m)]
    N = n + m

    def run(obj, allowed):
        # obj: list length N (maximise). reduced cost r_j = obj_j - c_B B^-1 A_j
        degenerate = 0
        while True:
            cb = [obj[bj] for bj in basis]
            best = None
            bestv = F(0)
            use_bland = degenerate > 50
            for j in range(N):
                if not allowed(j) or j in basis_set:
                    continue
                r = obj[j] - sum(cb[i] * T[i][j] for i in range(len(T)) if cb[i] != 0)
                if r > 0:
                    if use_bland:
                        best = j
                        break
                    if r > bestv:
                        bestv, best = r, j
            if best is None:
                return
            j = best
            # ratio test
            piv = None
            pr = None
            for i in range(len(T)):
                a = T[i][j]
                if a > 0:
                    ratio = T[i][-1] / a
                    if pr is None or ratio < pr or (ratio == pr and basis[i] < basis[piv]):
                        pr, piv = ratio, i
            if piv is None:
                raise RuntimeError("unbounded")
            degenerate = degenerate + 1 if pr == 0 else 0
            pivot(piv, j)

    def pivot(i, j):
        a = T[i][j]
        T[i] = [v / a for v in T[i]]
        for k in range(len(T)):
            if k != i and T[k][j] != 0:
                f = T[k][j]
                rowi = T[i]
                T[k] = [vk - f * vi for vk, vi in zip(T[k], rowi)]
        basis_set.discard(basis[i])
        basis[i] = j
        basis_set.add(j)

    basis_set = set(basis)
    obj1 = [F(0)] * n + [F(-1)] * m
    run(obj1, lambda j: True)
    if any(T[i][-1] != 0 for i in range(len(T)) if basis[i] >= n):
        raise RuntimeError("infeasible")
    # drive artificials out or drop redundant rows
    i = 0
    while i < len(T):
        if basis[i] >= n:
            jj = next((j for j in range(n) if T[i][j] != 0 and j not in basis_set), None)
            if jj is None:
                basis_set.discard(basis[i])
                del T[i]
                del basis[i]
                continue
            pivot(i, jj)
        i += 1
    obj2 = list(c) + [F(0)] * m
    run(obj2, lambda j: j < n)
    val = sum(c[basis[i]] * T[i][-1] for i in range(len(T)))
    return val, basis[:], len(T)


def solve_lin(M, rhs):
    """exact Gaussian elimination, square nonsingular M"""
    k = len(M)
    a = [M[i][:] + [rhs[i]] for i in range(k)]
    for col in range(k):
        p = next(r for r in range(col, k) if a[r][col] != 0)
        a[col], a[p] = a[p], a[col]
        pv = a[col][col]
        a[col] = [v / pv for v in a[col]]
        for r in range(k):
            if r != col and a[r][col] != 0:
                f = a[r][col]
                a[r] = [x - f * y for x, y in zip(a[r], a[col])]
    return [a[i][k] for i in range(k)]


def mlp(b, D, verbose=True):
    U = ulaw(b)
    profs = list(U.keys())
    pand = tuple([1] * b)
    specs = rowspec(D)
    A = [[F(feat(lam, nu)) for lam in profs] for nu in specs]
    t = [sum(U[lam] * A[r][j] for j, lam in enumerate(profs)) for r in range(len(specs))]
    c = [F(1) if lam == pand else F(0) for lam in profs]
    val, basis, kept = simplex(A, t, c)
    # ---- independent certification from the final basis ----
    # choose kept rows: find a set of rows on which basis columns are nonsingular
    n = len(profs)
    cols = basis
    # select rows greedily giving a nonsingular square system
    rows = []
    import itertools
    # rank-based greedy selection
    def rank(rs):
        Mx = [[A[r][j] for j in cols] for r in rs]
        Mx = [row[:] for row in Mx]
        rk = 0
        ncol = len(cols)
        for col in range(ncol):
            p = next((i for i in range(rk, len(Mx)) if Mx[i][col] != 0), None)
            if p is None:
                continue
            Mx[rk], Mx[p] = Mx[p], Mx[rk]
            for i in range(len(Mx)):
                if i != rk and Mx[i][col] != 0:
                    f = Mx[i][col] / Mx[rk][col]
                    Mx[i] = [x - f * y for x, y in zip(Mx[i], Mx[rk])]
            rk += 1
        return rk
    for r in range(len(specs)):
        if rank(rows + [r]) > len(rows):
            rows.append(r)
        if len(rows) == len(cols):
            break
    assert len(rows) == len(cols), "basis not square-nonsingular"
    B = [[A[r][j] for j in cols] for r in rows]
    xB = solve_lin(B, [t[r] for r in rows])
    assert all(x >= 0 for x in xB), "primal not >= 0"
    x = [F(0)] * n
    for j, v in zip(cols, xB):
        x[j] = v
    for r in range(len(specs)):  # every row, including the dropped dependent ones
        assert sum(A[r][j] * x[j] for j in cols) == t[r], "primal violates a row"
    BT = [[B[i][k] for i in range(len(rows))] for k in range(len(cols))]
    y = solve_lin(BT, [c[j] for j in cols])
    Pvals = [sum(y[i] * A[rows[i]][j] for i in range(len(rows))) for j in range(n)]
    minslack = min(Pvals[j] - c[j] for j in range(n))
    assert minslack >= 0, "dual infeasible"
    EUP = sum(U[profs[j]] * Pvals[j] for j in range(n))
    assert EUP == x[profs.index(pand)] == val, "duality gap"
    supp = [profs[j] for j in cols if x[j] > 0]
    if verbose:
        print(f"b={b} D={D}: profiles {n}, rows {len(specs)} (rank {len(rows)}); M = {val} = {float(val):.10g}; "
              f"certified: primal feasible on all rows, dual P >= 1[pand] on all {n} profiles, E_U P = M; "
              f"support {[ '.'.join(map(str, s)) if len(s) < 12 else str(s[:6])+'..' for s in supp]}", flush=True)
    return val


if __name__ == "__main__":
    D = int(sys.argv[1])
    for b in map(int, sys.argv[2:]):
        mlp(b, D)
