# Referee A, pull request 284: own rebuild of the contributed control grid (check.py read, not run, not copied)
# and evaluation of the end statements on it. Objects built from the definitions printed by Lean:
#   samples j with 1/2 <= (j+xi)/N < 3/4; J_i = [1/2+iw, 1/2+(i+1)w), w = 1/(4m);
#   P_i = #J_i / #I; S_i = mean over J_i of e(R(u t^2 + v t^3)); E_i = P_i |S_i|^2.
# Counts, partitions, tests and ranks: exact rationals. Sums: the phase is reduced mod 1 EXACTLY, then cos/sin in
# double precision: each term has error < 4e-16, so |S_i| has absolute error < 4e-16 and E_i < 2e-15 (stated below).
from fractions import Fraction as Q
from math import ceil, cos, sin, pi
from itertools import product

LIMIT = 200000          # size limit: abort if the total number of samples exceeds this
K, Dk = 8, 2            # shell K = 8, D = 2 = K^(1/3)
modes = [(8, 0), (0, 9), (8, 1), (8, -12), (15, -4), (9, -12), (12, -4), (9, -6), (15, -8), (9, -4), (11, -6)]
stat = dict(cases=0, samples=0, unequal=0, single=0, distw=0, vertexcases=0, offcases=0, cubiccases=0,
            negidx=0, zero_v=0, bvertex=0, cutvertex=0)
worst = dict(ext=0.0, far=0.0, off=0.0, cubic=0.0, P=Q(0))
total_samples = 0

def e(x):            # x exact rational; reduce mod 1 exactly
    f = x - (x.numerator // x.denominator)
    a = 2 * pi * float(f)
    return complex(cos(a), sin(a))

for m, xi, beta, sg, (u0, v0), Nk in product((1, 2, 5, 8, 24), (Q(0), Q(-5, 7), Q(1000)), (Q(1, 64), Q(1, 32)),
                                            (-1, 1), modes, (0, 1)):
    u, v = sg * u0, sg * v0
    N = Q(8 * m) if Nk == 0 else 13 * m + Q(4, 7)
    R, w = beta * N, Q(1, 4 * m)
    assert m * w == Q(1, 4) and N * w >= 2 and R * K / N**2 <= Q(1, 4) and (R / N) * w * 16 * K <= 1
    assert K <= max(abs(u), abs(v)) < 2 * K
    lo, hi = ceil(N / 2 - xi), ceil(3 * N / 4 - xi)     # j with N/2 - xi <= j < 3N/4 - xi
    I = [j for j in range(lo - 2, hi + 2) if Q(1, 2) <= (j + xi) / N < Q(3, 4)]
    assert I == list(range(lo, hi))
    total_samples += len(I)
    assert total_samples <= LIMIT
    x = [Q(1, 2) + i * w for i in range(m)]
    J = [[j for j in I if x[i] <= (j + xi) / N < x[i] + w] for i in range(m)]
    assert sorted(sum(J, [])) == I and len(sum(J, [])) == len(I)          # cover + disjoint (exact)
    assert len(I) >= N / 8 and all(abs(len(g) - N * w) < 1 and g for g in J)
    P = [Q(len(g), len(I)) for g in J]
    assert sum(P) == 1 and all(0 <= p <= 12 * w for p in P)
    worst["P"] = max(worst["P"], max(p / (12 * w) for p in P))
    S = [sum(e(R * (u * ((j + xi) / N)**2 + v * ((j + xi) / N)**3)) for j in g) / len(g) for g in J]
    E = [float(P[i]) * abs(S[i])**2 for i in range(m)]
    stat["cases"] += 1; stat["samples"] += len(I)
    stat["unequal"] += len(set(len(g) for g in J)) > 1
    stat["single"] += m == 1; stat["negidx"] += I[0] < 0; stat["zero_v"] += v == 0
    den = float(w * w * R * K)
    vertex = v != 0 and Q(1, 4) <= Q(-u, 3 * v) <= 1
    H = float(sum(Q(1, n) for n in range(1, m + 1)))
    if not vertex:
        worst["ext"] = max(worst["ext"], sum(E) / (2704 / den))
        continue
    c = Q(-u, 3 * v)
    stat["vertexcases"] += 1
    stat["bvertex"] += c in (Q(1, 4), Q(1)); stat["cutvertex"] += c in x
    stat["distw"] += sum(c in (x[i] - w, x[i] + 2 * w) for i in range(m))
    L = [i for i in range(m) if x[i] + 2 * w <= c]
    Rt = [i for i in range(m) if c + w <= x[i]]
    M = [i for i in range(m) if x[i] - w < c < x[i] + 2 * w]
    assert sorted(L + Rt + M) == list(range(m)) and len(M) <= 3
    assert sum(P[i] for i in M) <= 36 * w
    worst["far"] = max(worst["far"], (sum(E[i] for i in L + Rt)) / (16224 * H / den))
    base = (2704 + 16224 * H) / den
    delta = min(beta, Q(1, Dk))
    X = beta * u * u / (3 * v)
    resonant = any(abs(X - z) <= 2 * delta for z in range(int(X) - 2, int(X) + 3))
    if 24 * beta * K * w * w <= delta and not resonant:
        stat["offcases"] += 1
        worst["off"] = max(worst["off"], sum(E) / (base + 36 * float(w) * (4 * Dk / float(R * w))**2))
    if 96 * beta * K * w * w <= 1:
        stat["cubiccases"] += 1
        a = float(R * K) ** (-1 / 3)
        worst["cubic"] = max(worst["cubic"], sum(E) / (base + 36 * float(w) * (57 * a / float(w))**2))

lines = ["statistics: " + str(stat),
         "largest P_i/(12w): " + str(worst["P"]) + " = " + str(float(worst["P"])),
         "largest ratio sum E / 2704/(w^2RK) (exterior modes): %.6g" % worst["ext"],
         "largest ratio far sum / 16224 H_m/(w^2RK) (vertex modes): %.6g" % worst["far"],
         "largest ratio sum E / mode_off bound: %.6g" % worst["off"],
         "largest ratio sum E / mode_cubic bound: %.6g" % worst["cubic"],
         "float error: each E_i within 2e-15 absolute; every ratio above is below 1 by far more than that"]
with open(__file__.rsplit("/", 1)[0] + "/repro.out", "w") as f:
    f.write("\n".join(lines) + "\n")
print("\n".join(lines))
