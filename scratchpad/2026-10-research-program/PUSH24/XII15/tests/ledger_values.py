#!/usr/bin/env python3
"""XII-15: the individual Fourier norms behind the binding ledger lines (printed for PROOF.md section 10)."""
import sys, os; sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from ledger_lib import *
N = 200000
def show(tag, g, m, aU, bU, aP, bP, Q, extra=''):
    s0U, shU = trap_sums(aU, bU, N); s0P, shP = trap_sums(aP, bP, N)
    B0, B1 = norms(aU, bU, aP, bP, N)
    print('%s: g=%d m=%.3g U=U_{%.6f,%.6f} P=U_{%.6f,%.6f}: w+S0(U)=%.4f S_1/2(U)=%.4f 1-p+S0(P)=%.4f S_1/2(P)=%.4f B0=%.4f B1=%.4f | analytic: L(U)<=%.4f B(U)<=%.4f L(P)<=%.4f B(P)<=%.4f %s' % (
        tag, g, m, aU, bU, aP, bP, aU + s0U, shU, 1 - aP + s0P, shP, B0, B1, analytic_L(aU, bU), analytic_B(aU, bU), analytic_L(aP, bP), analytic_B(aP, bP), extra))
    return B0, B1
for (g, m) in ((1, 2e17), (2, 1e16), (3, 1e16)):
    iota = 0.1 - 5.0 / m; a0, beta, gamma = 0.035, 0.016, 0.012
    w = iota - beta; p = a0 + 2.0 / m + gamma
    B0, B1 = show('L1', g, m, w * g, beta * g, p * g, gamma * g, 1)
    T = m / 20.0 - 3; etl = etl_lower(a0, 60, 300, m / T); d = DMAX[g]
    print('    Lambda_- = %.6f  margin g(w-p)Lambda_- = %.6e  (d/m)^(1/4) B1 = %.6e  (sqrt(m)/T) B0 = %.3e' % (etl, g * (w - p) * etl, (d / m) ** 0.25 * B1, sqrt(m) / T * B0))
# pass 2 binding case g = 3, Q = 4, u = 3 at 1e16
g, m, Q, u, rho = 3, 1e16, 4, 3, 0.0005
S = slack(m, Q, u, u, rho); beta = gamma = 0.26 * S; nu = 0.03 * S
r = pass2(g, m, Q, Q, u, u, beta, gamma, nu, rho, N)
iota = 0.1 - 5.0 / m; w = iota - beta; p = r[2] + 2.0 / m + gamma
B0, B1 = show('L2', g, m, w * g, beta * g, p * g, gamma * g, Q, 'S=%.6f tbar=%.6f nu=%.6f' % (S, r[2], nu))
print('    margin g(w-p) = %.6e  error = %.6e' % (r[0], r[1]))
