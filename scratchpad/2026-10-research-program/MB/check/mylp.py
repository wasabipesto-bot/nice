#!/usr/bin/env python3
"""Independent exact LP for M(b, D), written from LINE2 §1 definitions only.

Profiles = partitions of b.  Uniform law on profiles from word counts.
Statistic class S_D spanned by products of power sums p_nu(c) = prod_j sum_a c_a^{nu_j}, |nu| <= D-1.
LP: max q(1^b) s.t. sum_l q_l p_nu(l) = E_U p_nu for all nu, q >= 0.
Revised simplex in exact rationals, Bland's rule, two phases.
Output: exact optimum, and an exact check of a primal q and a dual y
(P = sum y_nu p_nu >= 1[pand] on every profile, E_U P = optimum).
Usage: mylp.py b D
"""
import sys
from fractions import Fraction as Fr
from math import factorial, prod
from collections import Counter


def partitions(n, maxpart=None):
    if maxpart is None:
        maxpart = n
    if n == 0:
        yield ()
        return
    for p in range(min(n, maxpart), 0, -1):
        for rest in partitions(n - p, p):
            yield (p,) + rest


def nwords(lam, b):
    l = len(lam)
    m = Counter(lam)
    a = factorial(b) // prod(factorial(x) for x in lam)
    lab = factorial(b) // (factorial(b - l) * prod(factorial(v) for v in m.values()))
    return a * lab


def feature(nu, lam):
    return prod(sum(x ** j for x in lam) for j in nu)


def independent_rows(rows):
    """Return indices of a maximal independent subset of rows (exact)."""
    basis = []  # list of (pivot_col, reduced row)
    keep = []
    for idx, r in enumerate(rows):
        v = [Fr(x) for x in r]
        for pc, br in basis:
            if v[pc] != 0:
                f = v[pc] / br[pc]
                v = [a - f * c for a, c in zip(v, br)]
        nz = next((j for j, x in enumerate(v) if x != 0), None)
        if nz is not None:
            basis.append((nz, v))
            keep.append(idx)
    return keep


def simplex(A, r, c):
    """max c.x, A x = r, x >= 0.  A: list of m rows (lists of n ints/Fr). Returns (opt, x, y)."""
    m, n = len(A), len(A[0])
    A = [row[:] for row in A]
    r = r[:]
    for i in range(m):
        if r[i] < 0:
            A[i] = [-x for x in A[i]]
            r[i] = -r[i]
    cols = [[A[i][j] for i in range(m)] for j in range(n)]
    # artificials n..n+m-1
    for i in range(m):
        cols.append([Fr(1) if k == i else Fr(0) for k in range(m)])
    N = n + m
    basis = list(range(n, n + m))
    Binv = [[Fr(1) if i == k else Fr(0) for k in range(m)] for i in range(m)]
    xB = [Fr(x) for x in r]

    def run(cost, allowed):
        nonlocal Binv, xB
        while True:
            cB = [cost[j] for j in basis]
            y = [sum(cB[i] * Binv[i][k] for i in range(m)) for k in range(m)]
            enter = None
            inb = set(basis)
            for j in range(N):
                if j in inb or not allowed(j):
                    continue
                d = cost[j] - sum(y[k] * cols[j][k] for k in range(m) if cols[j][k] != 0)
                if d > 0:
                    enter = j
                    break
            if enter is None:
                return y
            u = [sum(Binv[i][k] * cols[enter][k] for k in range(m) if cols[enter][k] != 0) for i in range(m)]
            best = None
            for i in range(m):
                if u[i] > 0:
                    t = xB[i] / u[i]
                    if best is None or t < best[0] or (t == best[0] and basis[i] < basis[best[1]]):
                        best = (t, i)
            if best is None:
                raise RuntimeError("unbounded")
            t, l = best
            piv = u[l]
            Binv[l] = [x / piv for x in Binv[l]]
            xB[l] = xB[l] / piv
            for i in range(m):
                if i != l and u[i] != 0:
                    f = u[i]
                    Binv[i] = [a - f * bb for a, bb in zip(Binv[i], Binv[l])]
                    xB[i] = xB[i] - f * xB[l]
            basis[l] = enter

    cost1 = [Fr(0)] * n + [Fr(-1)] * m
    run(cost1, lambda j: True)
    if any(xB[i] != 0 for i in range(m) if basis[i] >= n):
        raise RuntimeError("infeasible")
    # drive out zero artificials
    for l in range(m):
        if basis[l] >= n:
            for j in range(n):
                if j in basis:
                    continue
                ul = sum(Binv[l][k] * cols[j][k] for k in range(m))
                if ul != 0:
                    u = [sum(Binv[i][k] * cols[j][k] for k in range(m)) for i in range(m)]
                    piv = u[l]
                    Binv[l] = [x / piv for x in Binv[l]]
                    xB[l] = xB[l] / piv
                    for i in range(m):
                        if i != l and u[i] != 0:
                            f = u[i]
                            Binv[i] = [a - f * bb for a, bb in zip(Binv[i], Binv[l])]
                            xB[i] = xB[i] - f * xB[l]
                    basis[l] = j
                    break
            else:
                raise RuntimeError("dependent rows remain")
    cost2 = [Fr(x) for x in c] + [Fr(0)] * m
    y = run(cost2, lambda j: j < n)
    x = [Fr(0)] * n
    for i, j in enumerate(basis):
        x[j] = xB[i]
    # duals refer to the sign-flipped rows: undo
    return x, y


def solve(b, D):
    profs = list(partitions(b))
    W = [nwords(l, b) for l in profs]
    assert sum(W) == b ** b
    prob = [Fr(w, b ** b) for w in W]
    nus = [nu for d in range(D) for nu in partitions(d)]
    rows = [[feature(nu, l) for l in profs] for nu in nus]
    keep = independent_rows(rows)
    A = [rows[i] for i in keep]
    rhs = [sum(p * v for p, v in zip(prob, row)) for row in A]
    pand = profs.index(tuple([1] * b))
    c = [1 if j == pand else 0 for j in range(len(profs))]
    x, y = simplex(A, rhs, c)
    opt = x[pand]
    # undo sign flip on y: rows with rhs<0 were negated
    ys = [(-yy if rhs[i] < 0 else yy) for i, yy in enumerate(y)]
    # verify primal
    for i, row in enumerate(A):
        assert sum(xx * v for xx, v in zip(x, row) if xx) == rhs[i]
    assert all(xx >= 0 for xx in x)
    # verify dual certificate
    Pvals = [sum(ys[i] * A[i][j] for i in range(len(A))) for j in range(len(profs))]
    okdual = all(Pvals[j] >= (1 if j == pand else 0) for j in range(len(profs)))
    EP = sum(p * v for p, v in zip(prob, Pvals))
    assert EP == sum(ys[i] * rhs[i] for i in range(len(A)))
    supp = {"".join(map(str, profs[j])) if b < 10 else str(profs[j]): x[j] for j in range(len(profs)) if x[j]}
    return opt, okdual, EP == opt, len(profs), len(nus), len(keep), supp


if __name__ == "__main__":
    b, D = int(sys.argv[1]), int(sys.argv[2])
    opt, okd, eq, n, nr, rk, supp = solve(b, D)
    print(f"b={b} D={D} profiles={n} rows={nr} rank={rk} M={opt} ~ {float(opt):.6e} dual_ok={okd} dual_eq={eq}")
    print("  support:", {k: str(v) for k, v in supp.items()})
