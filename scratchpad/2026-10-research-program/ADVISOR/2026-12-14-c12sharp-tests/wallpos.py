"""Where do the walls sit relative to the free arc?  For each K3 digit-end: wall class S = S0 (mod M),
tau(S-1)+2P = 0 (mod M), tau = 9t; wall centres at cube position k = S/2.  Report delta(k) = theta(k) - theta_S mod 3
at the wall centres (theta(k) = X(km+1)/m^2 mod 3, theta_S as in predict.py)."""
import sys, collections
from fractions import Fraction as Fr
vals = collections.Counter()
for line in open(sys.argv[1]):
    f = line.split()
    if f[0] != 'R' or f[8] == 'lead0': continue
    side, b, M, x, t = f[1], int(f[2]), int(f[3]), int(f[4]), int(f[5])
    m = b - 1; X = x ** 3; tau = 9 * t; P = (X - tau) // m
    S0 = (1 - 2 * P * pow(tau, -1, M)) % M
    if side == 'J':
        a0, beta = divmod(m * m - x * x, m); thS = Fr(a0) + Fr(beta, m)
    else:
        q, s = divmod(x * x, m); thS = Fr(q) + Fr(s, m)
    out = []
    for S in (S0, S0 + M):
        k = Fr(S, 2)
        d = (Fr(X) * (k * m + 1) / (m * m) - thS) % 3
        out.append(round(float(d), 3))
    vals[tuple(out)] += 1
print("delta at the two wall centres per period (count):")
for k, v in vals.most_common(12): print("  ", k, v)
print("distinct patterns:", len(vals))
