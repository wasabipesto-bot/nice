#!/usr/bin/env python3
"""vk.py: the best smoothed count sum_{n in P} q(X(n))^2 over real polynomials q of degree <= k with q(0) = 1,
from the exact histogram of X (number of pairs of equal digits). Exact rational arithmetic.

min_{q(0)=1, deg q <= k} sum_x h(x) q(x)^2 = 1 / sum_{j<=k} pi_j(0)^2 / ||pi_j||^2,
pi_j the monic orthogonal polynomials of the measure h (three-term recurrence, values kept on the support).
Usage: vk.py <histfile> <label> <b> <|E|-independent closed form inputs are computed here>
"""
import sys
from fractions import Fraction
from math import factorial, sqrt, log10

hist_file, label, b = sys.argv[1], sys.argv[2], int(sys.argv[3])
xs, ws = [], []
for line in open(hist_file):
    x, w = line.split()
    xs.append(int(x)); ws.append(int(w))
N = sum(ws)
assert 0 not in xs, "a nice number is present"
m = len(xs)
prev = [Fraction(0)] * m
cur = [Fraction(1)] * m
z_prev, z_cur = Fraction(0), Fraction(1)
h_prev = None
S = Fraction(0)
vals = []
kmin = None
for j in range(m + 1):
    h = sum(w * c * c for w, c in zip(ws, cur))
    if h == 0:
        vals.append((j, Fraction(0)))
        if kmin is None:
            kmin = j
        break
    S += z_cur * z_cur / h
    V = 1 / S
    vals.append((j, V))
    if kmin is None and V < 1:
        kmin = j
    a = sum(w * x * c * c for w, x, c in zip(ws, xs, cur)) / h
    bb = h / h_prev if h_prev is not None else Fraction(0)
    nxt = [(x - a) * c - bb * p for x, c, p in zip(xs, cur, prev)]
    z_next = (0 - a) * z_cur - bb * z_prev
    prev, cur = cur, nxt
    z_prev, z_cur = z_cur, z_next
    h_prev = h

# closed form: Cauchy-Schwarz (Parseval) aggregate
G = b ** b
E = (b - 2) * factorial(b - 1)
delta = E / G
mu = delta * N
vcs_log10 = 0.5 * (log10(E) + log10(N) + log10(1 - delta) + log10(1 - N / G))
print(f"b={b} set={label} |P|={N} support of X: {m} values, min X={min(xs)}, max X={max(xs)}; "
      f"model mean mu={mu:.3e}; V_CS = mu + 10^{vcs_log10:.2f}")
show = [k for k in (0, 1, 2, 3, 4, 5, 6, 8, 10, 12, 15, 20, 25, 30) if k < len(vals)]
print(f"b={b} set={label} V_k: " + "  ".join(f"k={k}:{float(vals[k][1]):.4g}" for k in show))
print(f"b={b} set={label} k_min={kmin} (V_{kmin}={float(vals[kmin][1]):.4g}"
      + (f", V_{kmin-1}={float(vals[kmin-1][1]):.4g}" if kmin and kmin >= 1 else "") + f"); V_1/|P|={float(vals[1][1])/N:.4f}")
