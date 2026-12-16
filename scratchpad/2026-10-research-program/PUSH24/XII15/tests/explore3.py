import sys, os; sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from ledger_lib import *
from math import gcd
N = 20000
# pass 1 thresholds per g for a few parameter sets
for (a0, beta, gamma, Q1, kappa) in ((0.035, 0.016, 0.012, 80, 1000), (0.035, 0.016, 0.012, 60, 1000), (0.035, 0.016, 0.012, 44, 1000), (0.035, 0.016, 0.012, 60, 300)):
    out = []
    for g in range(1, 11):
        f = lambda m: (lambda r: r[0] > r[1])(pass1(g, m, a0, beta, gamma, Q1, kappa, N))
        out.append('%d:%.3g' % (g, min_m(f, 1e6, 1e30)))
    print('pass1', (a0, beta, gamma, Q1, kappa), ' '.join(out), flush=True)
# 2D step for g = 1
m = 1e18
for (Q, u) in ((1, 1), (2, 2), (3, 3), (1, 8), (5, 1), (4, 2), (1, 4), (2, 6)):
    best = None
    for rho in (0.0005,):
        for beta in (0.01, 0.015, 0.02, 0.03):
            for gamma in (0.01, 0.02, 0.04, 0.08):
                nu = 0.002
                iota = 0.1 - 5.0 / m; alpha1 = 0.1 - 2 * rho - 9.0 / m
                T2 = m * min(nu / u, rho / Q) - 1
                tbar = max(0.0, 1 - alpha1 * u) / (2 * Q) + u / (2.0 * m) + nu
                w = iota - beta; p = tbar + 2.0 / m + gamma
                if p + gamma >= 1: continue
                B0, B1 = norms(w, beta, p, gamma, N)
                err = (sqrt(Q) * m ** -0.25 * B1 + sqrt(m) / T2 * B0) * UP
                mu = w * (1 - p) - err
                if mu <= 0: continue
                lam11 = line_sum(w, beta, p, gamma, 1, 1, 5000)
                R0 = (lam11 / mu) ** 2
                if best is None or R0 < best[0]: best = (R0, beta, gamma, mu, lam11, 0.5294 / mu)
    print('2D', (Q, u), best, flush=True)
