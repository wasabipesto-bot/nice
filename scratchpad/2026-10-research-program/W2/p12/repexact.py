"""Exact certificate from the span-u representer family (W2/p12).  The float LP of repfam.py proposes delta; this script
rebuilds the LP vertex EXACTLY (rational Gaussian elimination on the active constraints) and then checks, in exact
arithmetic, (1) the reproduction identities sum_j (delta_j/beta_j) (j)_s = (b)_s for s = 0..k (k = D - 1), and
(2) psi(c) = sum_j delta_j e_j(c)/C(b, j) <= tau on EVERY profile c of b.  If both hold, M(b, D) >= 1/tau is PROVED for
that (b, D) (MB Lemma 3's representer argument with the family u_j: E_U[P psi] = P(pand) for P in S_D, see the report).
Usage: python repexact.py b D [D ...]     (needs numpy/scipy for the proposal only)
"""
import sys, time
from fractions import Fraction as Fr
from math import comb, log, lgamma, acos, cos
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
    profs, E = [], []
    for lam in partitions(b):
        e = [1] + [0] * b
        for c in lam:
            for j in range(b, 0, -1):
                e[j] += c * e[j - 1]
        profs.append(lam)
        E.append(e)
    return profs, E


def solve_exact(A, r):
    """Gaussian elimination over Fractions; A square list of lists. Returns x or None if singular."""
    n = len(A)
    M = [row[:] + [r[i]] for i, row in enumerate(A)]
    for col in range(n):
        piv = next((i for i in range(col, n) if M[i][col] != 0), None)
        if piv is None:
            return None
        M[col], M[piv] = M[piv], M[col]
        pv = M[col][col]
        M[col] = [v / pv for v in M[col]]
        for i in range(n):
            if i != col and M[i][col] != 0:
                f = M[i][col]
                M[i] = [a - f * c for a, c in zip(M[i], M[col])]
    return [M[i][n] for i in range(n)]


def run(b, D, profs, E):
    k = D - 1
    n = b + 1
    U = np.array([[E[i][j] / comb(b, j) for j in range(n)] for i in range(len(profs))])
    lnbeta = np.array([j * log(b) - (lgamma(b + 1) - lgamma(b - j + 1)) for j in range(n)])
    invbeta = np.exp(-lnbeta)
    x = np.array([2 * j / b - 1 for j in range(n)])
    T = np.array([[cos(s * acos(max(-1.0, min(1.0, xi)))) for xi in x] for s in range(k + 1)])
    Aeq = np.hstack([T * invbeta[None, :], np.zeros((k + 1, 1))])
    Aub = np.hstack([U, -np.ones((U.shape[0], 1))])
    c = np.zeros(n + 1); c[-1] = 1
    res = linprog(c, A_ub=Aub, b_ub=np.zeros(U.shape[0]), A_eq=Aeq, b_eq=T[:, -1],
                  bounds=[(None, None)] * n + [(0, None)], method='highs',
                  options={'primal_feasibility_tolerance': 1e-10, 'dual_feasibility_tolerance': 1e-10})
    if res.status != 0:
        print(f"b={b} D={D}: float LP status {res.status}", flush=True)
        return
    tau_f = res.fun
    vals = U @ res.x[:n]
    order = np.argsort(-vals)
    # exact rows
    beta = [Fr(b ** j, ff(b, j)) for j in range(n)]
    eq_rows = [[Fr(ff(j, s)) / beta[j] for j in range(n)] + [Fr(0)] for s in range(k + 1)]
    eq_rhs = [Fr(ff(b, s)) for s in range(k + 1)]
    # pick active profiles greedily (largest psi first) keeping the system independent
    rows, rhs = [r[:] for r in eq_rows], eq_rhs[:]
    chosen = []

    def indep(rowset):
        # rank test by elimination (Fractions)
        Mx = [r[:] for r in rowset]
        rank = 0
        cols = len(Mx[0])
        for col in range(cols):
            piv = next((i for i in range(rank, len(Mx)) if Mx[i][col] != 0), None)
            if piv is None:
                continue
            Mx[rank], Mx[piv] = Mx[piv], Mx[rank]
            for i in range(len(Mx)):
                if i != rank and Mx[i][col] != 0:
                    f = Mx[i][col] / Mx[rank][col]
                    Mx[i] = [a - f * cc for a, cc in zip(Mx[i], Mx[rank])]
            rank += 1
        return rank == len(Mx)

    for i in order:
        if len(rows) == n + 1:
            break
        if vals[i] < tau_f * (1 - 1e-4):
            break
        cand = [Fr(E[i][j], comb(b, j)) for j in range(n)] + [Fr(-1)]
        if indep(rows + [cand]):
            rows.append(cand); rhs.append(Fr(0)); chosen.append(i)
    sol = solve_exact(rows, rhs) if len(rows) == n + 1 else None
    how = 'exact vertex'
    if sol is None:
        # fallback: keep the float delta_j (as exact binary fractions) for j > k and solve the reproduction identities
        # exactly for delta_0..delta_k (triangular: (j)_s = 0 for j < s)
        how = 'float delta, exact repair of delta_0..delta_k'
        gam = [Fr(float(res.x[j])) / beta[j] for j in range(n)]
        # equation s: sum_{j>=s} gam_j (j)_s = (b)_s; solve s = k, k-1, ..., 0 for gam_s (gam_j, j > s, final by then)
        gam2 = gam[:]
        for s in range(k, -1, -1):
            rest = sum(gam2[j] * ff(j, s) for j in range(s + 1, n))
            gam2[s] = (Fr(ff(b, s)) - rest) / ff(s, s)
        sol = [gam2[j] * beta[j] for j in range(n)] + [Fr(tau_f)]
    delta, tau = sol[:n], sol[n]
    ok_rep = all(sum(delta[j] / beta[j] * ff(j, s) for j in range(n)) == ff(b, s) for s in range(k + 1))
    worst, argw = None, None
    den = [comb(b, j) for j in range(n)]
    for i, e in enumerate(E):
        v = sum(delta[j] * e[j] / den[j] for j in range(n))
        if worst is None or v > worst:
            worst, argw = v, i
    ok = ok_rep and worst <= tau and tau > 0
    print(f"b={b} D={D}: float tau = {tau_f:.6e}; {how}; tau = {float(tau):.6e}; reproduction exact: {ok_rep}; "
          f"max_c psi = {float(worst):.6e} at {profs[argw][:8]}...; certificate valid: {ok}; "
          f"=> M(b,D) >= {float(1/worst) if worst and worst > 0 else float('nan'):.6e} "
          f"(ln/b = {-log(float(worst))/b if worst and worst > 0 else float('nan'):.4f}) [exact, if reproduction exact]",
          flush=True)


if __name__ == '__main__':
    b = int(sys.argv[1])
    profs, E = esym(b)
    for D in map(int, sys.argv[2:]):
        run(b, D, profs, E)
