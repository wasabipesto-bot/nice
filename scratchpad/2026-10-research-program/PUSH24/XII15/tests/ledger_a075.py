#!/usr/bin/env python3
"""XII-15: the ledger of passes 1 and 2 and of the two-dimensional pruning at the bar ALPHA = 3/40, non-unit digits only
(PROOF.md section 13.2).  Same inequalities as ledger.py / ledger6.py with 1/10 replaced by ALPHA:
iota = ALPHA - 5/m, alpha1 = ALPHA - 2 rho - 9/m, T >= ALPHA m/2 - 3, g <= 13, allowed classes 2Q + u <= 13.
Usage: ledger_a075.py [N]"""
import sys, os; sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import ledger_lib as L
from ledger_lib import *
from math import gcd
L.ALPHA = 0.075
NMAX = 13                      # floor(1/ALPHA)
N = int(sys.argv[1]) if len(sys.argv) > 1 else 200000
NS = 5000
Q1, KAPPA = 80, 400
A0, BETA1, GAMMA1 = 0.026, 0.012, 0.009
RHO, C1, C2 = 0.0005, 0.26, 0.03
print('bar ALPHA = %g; Q1 = %d, kappa = %d, pass 1 (a0, beta, gamma) = (%g, %g, %g); pass 2 rho = %g, beta = gamma = %g S, nu = %g S' % (L.ALPHA, Q1, KAPPA, A0, BETA1, GAMMA1, RHO, C1, C2))
worst = 0.0; worst_adm = 0.0
for g in range(2, 14):
    f = lambda m: (lambda r: r[0] > r[1])(pass1(g, m, A0, BETA1, GAMMA1, Q1, KAPPA, 20000))
    mm = min_m(f, 1e6, 1e34)
    print('L1 | pass 1, g = %2d (d <= %2d) | least m %s' % (g, DMAX[g], ('%.3e' % mm) if mm else 'none'), flush=True)
    worst = max(worst, mm or 1e99)
    if g in (3, 4, 7, 8, 9, 11, 12, 13): worst_adm = max(worst_adm, mm or 1e99)
QR = [(q, q) for q in range(1, 10)] + [(10, 14), (15, 24), (25, Q1)]
ncase = 0
for g in range(2, 14):
    us = [u for u in range(1, 16) if u % RAD[g] == 0]
    UR = [(u, u) for u in us] + [(16, KAPPA)]
    wc = None
    for (Qa, Qb) in QR:
        for (ulo, uhi) in UR:
            if Qa == Qb and ulo == uhi and 2 * Qa + ulo <= NMAX: continue
            def f(m):
                S = slack(m, Qa, ulo, uhi, RHO)
                if S <= 0: return False
                r = pass2(g, m, Qa, Qb, ulo, uhi, C1 * S, C1 * S, C2 * S, RHO, NS)
                return r[0] > r[1]
            mm = min_m(f, 1e6, 1e34); ncase += 1
            if wc is None or (mm or 1e99) > wc[0]: wc = (mm or 1e99, Qa, Qb, ulo, uhi)
    print('L2 | pass 2, g = %2d: worst case Q in [%d,%d], u in [%d,%d] | least m %s' % (g, wc[1], wc[2], wc[3], wc[4], ('%.3e' % wc[0]) if wc[0] < 1e98 else 'none'), flush=True)
    worst = max(worst, wc[0])
    if g in (3, 4, 7, 8, 9, 11, 12, 13): worst_adm = max(worst_adm, wc[0])
print('L2 | %d cases' % ncase)
print('least threshold for passes 1 and 2 at the bar 3/40: all g >= 2: %.3e; g in {3,4,7,8,9,11,12,13} (5 does not divide m, m != 2 mod 4): %.3e' % (worst, worst_adm))
# ---- the two-dimensional pruning (Proposition 7) at this bar, evaluated at M = the threshold above rounded up ----
from math import log10, ceil
M = 10 ** ceil(log10(worst))
def cube_ratio(u, Q, g):
    for c in range(1, 60):
        for e in range(1, 60):
            if gcd(c, e) == 1 and u * u * e**3 == Q * Q * g * c**3: return (c, e)
    return None
surv = []; excl = []; fail = 0
for g in range(2, 14):
    step = 8 if g == 8 else RAD[g]
    for Q in range(1, 7):
        for u in range(step, NMAX + 1, step):
            if 2 * Q + u > NMAX: continue
            m = M
            iota = min(L.ALPHA - 5.0 / m, L.ALPHA - 1e-9); alpha1 = L.ALPHA - 2 * RHO - 9.0 / m
            t0 = max(0.0, 1 - alpha1 * u) / (2 * Q) + u / (2.0 * m)
            room = 1.0 / g - t0
            cr = cube_ratio(u, Q, g)
            if room <= 0.02 / g:
                surv.append((g, Q, g * u, 'arc' + ('*' if cr else ''))); continue
            beta = 0.0075; nu = min(0.002, 0.1 * room); gamma = min(0.04, 0.3 * room)
            T2 = m * min(nu / u, RHO / Q) - 1
            tbar = t0 + nu
            w = (iota - beta) * g; p = (tbar + gamma) * g + 2.0 * g / m
            assert p + gamma * g < 1 and tbar * g < 1
            B0, B1 = norms(w, beta * g, p, gamma * g, 50000)
            mu = w * (1 - p) - (sqrt(Q) * (DMAX[g] / m) ** 0.25 * B1 + sqrt(m) / T2 * B0) * UP
            N0 = 0.5294 / mu if mu > 0 else float('inf'); res = N0**3 * Q**3 * (g * u) * ((g * u)**2 + Q * Q * g**3)
            if mu <= 0 or res >= m: fail += 1; print('L6 | (%d;%d;%d): FAIL mu %.4f res %.2e' % (g, Q, g * u, mu, res)); continue
            if cr is None: excl.append((g, Q, g * u))
            else: surv.append((g, Q, g * u, 'cube %d/%d, r0 <= %d' % (cr[0], cr[1], int((N0 / (cr[0] * cr[1]))**2))))
print('L6 | two-dimensional pruning at M = %.0e: classes allowed by 2Q + u <= %d: %d; excluded: %d; surviving: %d; failures: %d' % (M, NMAX, len(excl) + len(surv), len(excl), len(surv), fail))
print('L6 | SURVIVING (g, Q, |tau|, why):', surv)
