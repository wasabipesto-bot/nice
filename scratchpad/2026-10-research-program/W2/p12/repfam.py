"""Best lower bound on M(b, D) obtainable from representers in span{u_j : 0 <= j <= b}, u_j(c) = e_j(c)/C(b, j)
(the family of MB Lemma 3 / the laws U_t), with the EXACT maximum over profiles (no Lemma 4 loss).  Floating point
(HiGHS); evidence only.
  psi(c) = sum_j delta_j u_j(c);  E_U[P psi] = P(pand) for P in S_D  <=>  sum_j (delta_j / beta_j) p(j) = p(b) for
  deg p <= k = D - 1, beta_j = b^j/(b)_j  (E_U[P u_j] beta_j = E_{U_j} P = sum_s (j)_s/(b)_s p_s).
  M(b, D) >= 1 / min_delta max_c psi(c).
Also the Lemma-4 version min sum_j delta_j^+ (= the bound with u_j <= 1, u_j >= 0), for comparison.
Usage: python repfam.py b D [D ...]
"""
import sys, time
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


def urows(b):
    rows = []
    for lam in partitions(b):
        e = [1] + [0] * b
        for c in lam:
            for j in range(b, 0, -1):
                e[j] += c * e[j - 1]
        rows.append([e[j] / comb(b, j) for j in range(b + 1)])
    return np.array(rows)


def run(b, D, U):
    k = D - 1
    n = b + 1
    lnbeta = np.array([j * log(b) - (lgamma(b + 1) - lgamma(b - j + 1)) for j in range(n)])
    invbeta = np.exp(-lnbeta)
    x = np.array([2 * j / b - 1 for j in range(n)])
    T = np.array([[cos(s * acos(max(-1.0, min(1.0, xi)))) for xi in x] for s in range(k + 1)])
    Aeq = np.hstack([T * invbeta[None, :], np.zeros((k + 1, 1))])
    beq = T[:, -1]  # T_s(b) = 1
    # variables delta_0..delta_b (free), tau
    Aub = np.hstack([U, -np.ones((U.shape[0], 1))])
    c = np.zeros(n + 1); c[-1] = 1
    t0 = time.time()
    res = linprog(c, A_ub=Aub, b_ub=np.zeros(U.shape[0]), A_eq=Aeq, b_eq=beq,
                  bounds=[(None, None)] * n + [(0, None)], method='highs')
    t1 = time.time()
    # Lemma-4 type: min sum delta^+ ; delta = p - m, p, m >= 0
    c2 = np.concatenate([np.ones(n), np.zeros(n)])
    A2 = np.hstack([T * invbeta[None, :], -T * invbeta[None, :]])
    res2 = linprog(c2, A_eq=A2, b_eq=beq, bounds=[(0, None)] * (2 * n), method='highs')
    # monotone relaxation: u_j(c) is nonincreasing in j with u_0 = u_1 = 1 (Newton), so max_c psi <= max_{J>=1} sum_{j<=J} delta_j
    Lt = np.tril(np.ones((n, n)))[1:, :]  # rows J = 1..b
    A3 = np.hstack([Lt, -np.ones((n - 1, 1))])
    res3 = linprog(c, A_ub=A3, b_ub=np.zeros(n - 1), A_eq=Aeq, b_eq=beq,
                   bounds=[(None, None)] * n + [(None, None)], method='highs')
    W = res3.fun if res3.status == 0 else float('nan')
    exW = float(np.max(U @ res3.x[:n])) if res3.status == 0 else float('nan')
    tau = res.fun if res.status == 0 else float('nan')
    v = res2.fun if res2.status == 0 else float('nan')
    argmax = ''
    if res.status == 0:
        vals = U @ res.x[:n]
        top = np.argsort(-vals)[:3]
        argmax = ", ".join(f"{vals[i]/tau:.4f}" for i in top)
    print(f"b={b} D={D}: span-u representer: M >= 1/tau = {1/tau:.6e} (ln/b = {-log(tau)/b:.4f}); "
          f"Lemma-4 version 1/V = {1/v:.6e} (ln/b = {-log(v)/b:.4f}); status {res.status},{res2.status}; "
          f"top psi/tau {argmax}; monotone relaxation 1/W = {1/W:.6e} (ln/b = {-log(W)/b:.4f}; exact max over profiles of that delta: ln/b = {-log(exW)/b:.4f}; status {res3.status}); lp {t1-t0:.1f}s", flush=True)


if __name__ == '__main__':
    b = int(sys.argv[1])
    U = urows(b)
    for D in map(int, sys.argv[2:]):
        run(b, D, U)
