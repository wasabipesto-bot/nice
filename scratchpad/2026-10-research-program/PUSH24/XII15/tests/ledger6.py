#!/usr/bin/env python3
"""XII-15 ledger, lines for Proposition 7 (the two-dimensional step for non-unit digits, bar 1/10, M_A = 1e16).

For every class (g; Q; u = |tau|/g) allowed by (S) (2Q + u <= 10, rad(g) | u, 8 | u for g = 8), g = 2..9:
  room  = 1/g - (1 - alpha1 u)_+/(2Q) - u/(2m)        (units of g; > 0 means: the forbidden arc can be kept shorter than 1)
  if room > 0.02/g: trapezoids U = U_{(iota-beta) g, beta g}, P = U_{(tbar+gamma) g + 2g/m, gamma g}, beta = 0.01,
      nu = min(0.002, 0.1 room), gamma = min(0.04, 0.3 room);   mu' = w (1 - p) - sqrt(Q) (d/m)^(1/4) B1 - (sqrt(m)/T2) B0;
      N0 = 0.5294/mu';  resultant bound N0^3 Q^3 |tau| (tau^2 + Q^2 g^3)  (must be < m);
      conclusion: u^2/(Q^2 g) is the cube of a rational c/e, and v0 = +-(e, -c)   [else the class is EXCLUDED].
  otherwise the step does not apply (the class SURVIVES; the forbidden arc may cover the circle).
Usage: ledger6.py [N]
"""
import sys, os; sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from ledger_lib import *
N = int(sys.argv[1]) if len(sys.argv) > 1 else 50000
M = 1e16; RHO = 0.0005
ok_all = True; resmax = 0.0
def cube_ratio(u, Q, g):
    for c in range(1, 40):
        for e in range(1, 40):
            if u * u * e**3 == Q * Q * g * c**3:
                from math import gcd
                if gcd(c, e) == 1: return (c, e)
    return None
surv = []; excl = []
for g in range(2, 10):
    step = 8 if g == 8 else RAD[g]
    for Q in range(1, 5):
        for u in range(step, 11, step):
            if 2 * Q + u > 10: continue
            m = M
            iota = min(0.1 - 5.0 / m, 0.1 - 1e-9); alpha1 = 0.1 - 2 * RHO - 9.0 / m
            t0 = max(0.0, 1 - alpha1 * u) / (2 * Q) + u / (2.0 * m)
            room = 1.0 / g - t0
            cr = cube_ratio(u, Q, g)
            tag = '(g;Q;|tau|) = (%d;%d;%d)' % (g, Q, g * u)
            if room <= 0.02 / g:
                surv.append((g, Q, g * u, 'arc >= 1' + ('' if cr is None else ', cube')))
                print('L6 | %-22s | g*tbar0 = %.4f >= 0.98: step not applicable; SURVIVES (cube class: %s)' % (tag, g * t0, cr is not None)); continue
            beta = 0.01; nu = min(0.002, 0.1 * room); gamma = min(0.04, 0.3 * room)
            T2 = m * min(nu / u, RHO / Q) - 1
            tbar = t0 + nu
            w = (iota - beta) * g; p = (tbar + gamma) * g + 2.0 * g / m
            assert p + gamma * g < 1 and tbar * g < 1
            B0, B1 = norms(w, beta * g, p, gamma * g, N)
            err = (sqrt(Q) * (DMAX[g] / m) ** 0.25 * B1 + sqrt(m) / T2 * B0) * UP
            mu = w * (1 - p) - err
            if mu <= 0:
                ok_all = False; print('L6 | %-22s | mu\' <= 0: FAIL' % tag); continue
            N0 = 0.5294 / mu; res = N0**3 * Q**3 * (g * u) * ((g * u)**2 + Q * Q * g**3)
            resmax = max(resmax, res)
            if res >= m: ok_all = False
            if cr is None:
                excl.append((g, Q, g * u))
                print('L6 | %-22s | g*tbar = %.4f p = %.4f w = %.4f mu\' = %.4f N0 = %.2f resultant < %.2e | u^2/(Q^2 g) not a cube: EXCLUDED' % (tag, g * tbar, p, w, mu, N0, res))
            else:
                surv.append((g, Q, g * u, 'cube c/e = %d/%d, v0 = +-(%d,-%d), r0 <= %d' % (cr[0], cr[1], cr[1], cr[0], int(N0 * N0 / (cr[0] * cr[1])**2))))
                print('L6 | %-22s | g*tbar = %.4f p = %.4f w = %.4f mu\' = %.4f N0 = %.2f resultant < %.2e | cube class c/e = %d/%d: SURVIVES with v0 = +-(%d,-%d), r0 <= (N0/|l0 n0|)^2 = %.1f' % (tag, g * tbar, p, w, mu, N0, res, cr[0], cr[1], cr[1], cr[0], (N0 / (cr[0] * cr[1]))**2))
print('L6 | largest resultant bound %.3e (M = %.0e); excluded classes: %d; surviving classes: %d' % (resmax, M, len(excl), len(surv)))
print('L6 | SURVIVING:', surv)
print('L6 | EXCLUDED :', excl)
print('ALL LINES HOLD' if ok_all else 'SOME LINE FAILS')
