"""Predicted end of a class digit from the coset drift alone (c12sharp), compared with the measured end.
For g | x^2 (g = gcd(x^2, m)): the residue mod g of a cube digit at cube position k is floor(theta_k + xi) with
theta_k = Omega_k mod g, Omega_k = X(km+1)/m^2 and xi = digit/b; the residue of a square digit of value xi is
floor(theta_S + xi) with theta_S = alpha0 + beta/m (low end; m^2 - x^2 = alpha0 m + beta) or q + s/m (high end,
x^2 = q m + s).  A cube digit can equal a square digit only if floor(theta_k + xi) = floor(theta_S + xi) mod g, which is
possible for some xi iff delta_k = (theta_k - theta_S) mod g lies outside [1, g - 1].  Predicted end = first step at
which delta leaves [1, g-1] (in end units: J = j, K = cube digit number + 4), counted from the start of the end.
usage: python3 -I predict.py FILE g"""
import sys, math
from fractions import Fraction as Fr
fn, g = sys.argv[1], int(sys.argv[2])
out = []
for line in open(fn):
    f = line.split()
    if f[0] != 'R' or f[8] == 'lead0': continue
    side, b, x, E, kind = f[1], int(f[2]), int(f[4]), int(f[6]), f[8]
    m = b - 1; X = x ** 3
    entQ = int(f[16])
    if side == 'J':
        N0 = m * m - x * x; a0, beta = divmod(N0, m)
        thS = Fr(a0) + Fr(beta, m)
        # cube digit j of the low end is at k = -j-1; Omega_k = X k / m + X / m^2
        d0 = (Fr(X * (-1), m) + Fr(X, m * m) - thS) % g       # delta at j = 0
        v = (-Fr(X, m)) % g                                    # change of delta per step j
        conv = lambda j: j
    else:
        q, s = divmod(x * x, m)
        thS = Fr(q) + Fr(s, m)
        # cube digit number n >= 1 of the high end is at k = n - 1; first used digit number ~ 1..3; take n = 1
        d0 = (Fr(X, m * m) - thS) % g                          # k = 0
        v = Fr(X, m) % g
        conv = lambda j: j + 1 + 4                             # step j <-> cube digit number j+1 <-> u = n + 4
    if v > g / 2: v -= g                                       # signed velocity (small)
    # first j >= 0 with delta outside [1, g-1]
    if not (1 <= d0 <= g - 1):
        jp = 0
    else:
        if v > 0: jp = math.floor((g - 1 - d0) / v) + 1
        else: jp = math.floor((d0 - 1) / (-v)) + 1
    pred = conv(jp)
    out.append((side, b, x, E, kind, pred, entQ, float(d0), float(v * m)))
# report
n = len(out)
sharp = [o for o in out if o[4] in ('CS', 'SC', 'S=C')]
over = [o for o in out if o[3] > o[5] + 3 * math.sqrt(o[1])]
print(f"{fn}: {n} digit-ends; velocity*m values: {sorted(set(round(o[8], 6) for o in out))[:8]}")
print(f"ends exceeding predicted + 3 sqrt(m): {len(over)}")
for o in over[:10]: print("   ", o)
big = [o for o in out if o[1] > 1e6]
r = sorted((o[3] - o[5]) / math.sqrt(o[1]) for o in big if o[4] in ('CS', 'SC', 'S=C'))
print(f"m > 1e6, ends by square-cube: n={len(r)}; (E - pred)/sqrt(m): min {r[0]:.2f}, 5% {r[len(r)//20]:.2f}, median {r[len(r)//2]:.2f}, 95% {r[19*len(r)//20]:.2f}, max {r[-1]:.2f}")
rc = sorted((o[3] - o[5]) / o[1] for o in big if o[4] == 'CC')
if rc: print(f"m > 1e6, ends by cube-cube: n={len(rc)}; (E - pred)/m: min {rc[0]:.4f} median {rc[len(rc)//2]:.4f} max {rc[-1]:.4f}")
pm = max(o[5] / o[1] for o in out if o[1] > 1e6)
print(f"largest predicted end / m (m > 1e6): {pm:.5f}; largest measured: {max(o[3]/o[1] for o in big):.5f}")
# long ends: predicted vs measured
L = [o for o in big if o[3] >= 0.05 * o[1]]
print(f"long ends (>= 0.05 m, m > 1e6): {len(L)}; of which ended within pred +- 3 sqrt(m): {sum(1 for o in L if abs(o[3]-o[5]) <= 3*math.sqrt(o[1]))}; ended well before pred (CC or other): {sum(1 for o in L if o[3] < o[5] - 3*math.sqrt(o[1]))}")
print("m > 1e6 with E > pred + 3 sqrt(m): (side, b, x, E, kind, pred, entQ, delta0, v*m)")
for o in big:
    if o[3] > o[5] + 3 * math.sqrt(o[1]): print("   ", o, f"E/m={o[3]/o[1]:.4f}")
