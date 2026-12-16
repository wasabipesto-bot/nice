#!/usr/bin/env python3
"""XII-15: cross-check of the binding line 1 by an independent evaluation: partial sums with 1,000,000 terms (math.fsum),
without any tail, must lie below the ledger's values (200,000 terms + tail) and within the tail bound of them."""
import sys, os; sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from math import sin, pi, sqrt, fsum
from ledger_lib import trap_sums, etl_lower
def direct(a, b, N):
    t0 = []; th = []
    for n in range(1, N + 1):
        v = abs(sin(pi * a * n) * sin(pi * b * n)) / (pi * pi * b * n * n)
        t0.append(v); th.append(v * sqrt(n))
    return 2 * fsum(t0), 2 * fsum(th)
m = 2e17
for (name, a, b) in (('U', 0.1 - 5 / m - 0.016, 0.016), ('P', 0.035 + 2 / m + 0.012, 0.012)):
    d0, dh = direct(a, b, 1000000)
    l0, lh = trap_sums(a, b, 200000)
    print('%s = U_{%.6f,%.6f}: direct partial sums (1e6 terms) S0 >= %.6f, S_1/2 >= %.6f; ledger bounds S0 <= %.6f, S_1/2 <= %.6f; tail bounds at 2e5: %.6f, %.6f' % (name, a, b, d0, dh, l0, lh, 2 / (pi * pi * b * 200000), 4 / (pi * pi * b * sqrt(200000))))
    assert d0 <= l0 and dh <= lh and l0 - d0 <= 2 / (pi * pi * b * 200000) * 1.01 and lh - dh <= 4 / (pi * pi * b * sqrt(200000)) * 1.01
T = m / 20 - 3
print('Lambda_- = %.6f (a0 = .035, Q1 = 60, kappa = 300, m/T = %.6f)' % (etl_lower(0.035, 60, 300, m / T), m / T))
print('by hand: a0 - (pi^2/6) a0 e^2 - (1/(3 a0 Q1^2)) (1 + (pi^2/4) e^2) with e = %.6f: %.6f' % (m / T / 300, 0.035 - (pi * pi / 6) * 0.035 * (m / T / 300)**2 - (1 / (3 * 0.035 * 3600)) * (1 + (pi * pi / 4) * (m / T / 300)**2)))
