# Referee A, pull request 316: sample-level test of `compare` (own code, standard library only).
# For F = 2 e(k.z) (|F| <= 2, l1-Lipschitz 4*pi*|k|_inf <= 8*pi*D with D = |k|_inf) the worst multiplier U with
# |U| <= 1 on realized pairs gives LHS = (1/#W) sum_d |sum_{j: d(t_j)=d} (F(Z_j) - A(t_j, Z_j))|.
# Exact: sample, floors, fractional parts, strip membership (closed, width 4*eps, eps = R*H/N, the least allowed).
# Floats: the exponentials (double precision). Compared with loss = 4H/#W + 40 pi D R (H/N)^2 + 4p (must hold),
# and with the strip-dropped mutant 4H/#W + 40 pi D R (H/N)^2 (expected to fail somewhere).
from fractions import Fraction as Q
from math import ceil, floor, pi, cos, sin
import sys

MAXN = 200  # size limit

def e(x):
    x = float(x) % 1.0
    return complex(cos(2 * pi * x), sin(2 * pi * x))

Ns = [Q(8), Q(12), Q(16), Q(20), Q(32), Q(48), Q(64), Q(100), Q(385, 3)]
xis = [Q(0), Q(1, 3), Q(-1, 7), Q(1, 2)]
Rs = [Q(1), Q(2), Q(3), Q(5), Q(8), Q(13), Q(20)]
ks = [(k1, k2) for k1 in range(-3, 4) for k2 in range(-3, 4) if (k1, k2) > (0, 0)]

cases = 0; worst = (0, None); mut_fail = 0; mut_worst = (0, None); min_margin = None
for N in Ns:
    assert N <= MAXN
    for xi in xis:
        js = list(range(ceil(N / 2 - xi), ceil(3 * N / 4 - xi)))
        ts = [(j + xi) / N for j in js]
        assert all(Q(1, 2) <= t < Q(3, 4) for t in ts) and len(ts) > 0
        nW = len(ts)
        for R in Rs:
            P = [(R * t * t, R * t ** 3) for t in ts]
            d = [(floor(x), floor(y)) for x, y in P]
            Z = [(x - floor(x), y - floor(y)) for x, y in P]
            for H in range(2, int(N / 4) + 1):
                if Q(H) / N > Q(1, 4): continue
                eps = R * H / N
                bad = sum(1 for z in Z if any(min(c, 1 - c) <= 4 * eps for c in z))
                p = Q(bad, nW)
                beta = R / N
                for k in ks:
                    D = max(abs(k[0]), abs(k[1]))
                    groups = {}
                    for idx, t in enumerate(ts):
                        z1, z2 = Z[idx]
                        base = k[0] * z1 + k[1] * z2
                        F0 = 2 * e(base)
                        slope = float(beta * (k[0] * 2 * t + k[1] * 3 * t * t))
                        A = sum(2 * e(float(base) + h * slope) for h in range(H)) / H
                        groups[d[idx]] = groups.get(d[idx], 0) + (F0 - A)
                    lhs = sum(abs(v) for v in groups.values()) / nW
                    cost = 40 * pi * D * float(R) * float(Q(H) / N) ** 2
                    noStrip = 4 * H / nW + cost
                    loss = noStrip + 4 * float(p)
                    cases += 1
                    r = lhs / loss
                    if r > worst[0]: worst = (r, (str(N), str(xi), str(R), H, k, lhs, loss))
                    m = loss - lhs
                    if min_margin is None or m < min_margin[0]: min_margin = (m, (str(N), str(xi), str(R), H, k))
                    if lhs > noStrip:
                        mut_fail += 1
                        if lhs / noStrip > mut_worst[0]:
                            mut_worst = (lhs / noStrip, (str(N), str(xi), str(R), H, k, lhs, noStrip, float(p)))
print("cases", cases)
print("compare: max LHS/loss = %.6f at" % worst[0], worst[1])
print("compare: min (loss - LHS) = %.6g at" % min_margin[0], min_margin[1])
print("strip-dropped mutant: LHS > 4H/#W + cost in %d cases; worst ratio %.4f at" % (mut_fail, mut_worst[0]), mut_worst[1])
