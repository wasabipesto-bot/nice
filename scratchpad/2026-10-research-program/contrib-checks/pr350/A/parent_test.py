"""Referee A, PR 350: the parent-grid lemmas at small sizes (below the large-base hypotheses).

value(j, r) = m ((b (A + j) + r) / m)^q, m = b B, parent index A + j in [A, A + n), A = ceil(B/8), A + n = B.
Phases in floating point (|m| <= 2^20, relative error 1e-16: phase error below 1e-9); arc decisions with a
margin below 1e-7 are counted and reported (none decide a result below: every margin is printed).
Checks: below_peak (remainder over a cut <= total), digit_mass, the Cauchy-Schwarz step of total_sq,
the discrepancy inequality and `good` on the actual phases; and, as probes OUTSIDE the hypotheses
(P^5 <= b fails at these sizes), the one-mode and all-mode mean squares against 64 B b^2 / P^2 and
256 D^2 B b^2 / P^2 with P = 32 D.
"""
from math import cos, sin, pi, floor, ceil
from fractions import Fraction as Fr
import sys


def phases(q, A, B, b, j):
    m = b * B
    return [m * ((b * (A + j) + r) / m) ** q for r in range(b)]


def main():
    sizes = [(16, 256), (21, 441), (32, 1024)]
    D = 4
    rho = 0.25
    loss = 2 * rho + 1 / D + 8 / (D * rho)
    masks = {"w=(r%5)/4": lambda r: (r % 5) / 4, "w=1": lambda r: 1.0, "w=[r%3!=0]": lambda r: float(r % 3 != 0)}
    arcs = [(Fr(i, 4), Fr(k, 4)) for i in range(-4, 5) for k in range(5)] + [(Fr(1, 3), Fr(1, 7)), (Fr(-5, 7), Fr(5, 6))]
    out = []
    near = 0
    for b, B in sizes:
        A = ceil(B / 8)
        n = B - A
        for q in (1.5, 2 / 3):
            for mname, mf in masks.items():
                w = [mf(r) for r in range(b)]
                sum_sq_one = [0.0] * (D + 1)
                sum_tot_sq = 0.0
                worst_good = 1e9
                worst_disc = 1e9
                worst_cs = 1e9
                worst_below = 1e9
                tested_good = 0
                for j in range(n):
                    X = phases(q, A, B, b, j)
                    pre = []
                    peaks = [0.0]
                    for k in range(1, D + 1):
                        row = [(0.0, 0.0)]
                        for x, wr in zip(X, w):
                            t = 2 * pi * ((k * x) % 1.0)
                            row.append((row[-1][0] + wr * cos(t), row[-1][1] + wr * sin(t)))
                        pre.append(row)
                        pk = 0.0
                        for v in range(b + 1):
                            for u in range(v + 1):
                                d = ((row[v][0] - row[u][0]) ** 2 + (row[v][1] - row[u][1]) ** 2) ** 0.5
                                if d > pk:
                                    pk = d
                        peaks.append(pk)
                        sum_sq_one[k] += pk * pk
                    total = 2 * sum(peaks[1:])  # modes -k give the same peak (conjugate)
                    sum_tot_sq += total * total
                    cs_rhs = 2 * D * 2 * sum(p * p for p in peaks[1:])
                    worst_cs = min(worst_cs, cs_rhs - total * total)
                    do_good = (j % 97 == 0)
                    for v in range(b + 1):
                        for u in range(v + 1):
                            rem = 2 * sum(((pre[k - 1][v][0] - pre[k - 1][u][0]) ** 2 +
                                           (pre[k - 1][v][1] - pre[k - 1][u][1]) ** 2) ** 0.5 for k in range(1, D + 1))
                            worst_below = min(worst_below, total - rem)
                            Wc = sum(w[u:v])
                            assert Wc <= b  # digit_mass
                            if do_good:
                                for a, l in arcs:
                                    af, lf = float(a), float(l)
                                    h = 0.0
                                    for r in range(u, v):
                                        f = (X[r] - af) % 1.0
                                        if abs(f - lf) < 1e-7 or f < 1e-7 or f > 1 - 1e-7:
                                            near += 1
                                        if f < lf:
                                            h += w[r]
                                    err = abs(h - lf * Wc)
                                    worst_disc = min(worst_disc, loss * Wc + rem - err)
                                    worst_good = min(worst_good, loss * b + total - err)
                                    tested_good += 1
                P = 32 * D
                probe_one = max(P ** 2 * s / (64 * B * b * b) for s in sum_sq_one[1:])
                P1 = 32  # one mode k = 1 with P = 32|k|
                probe_one_k1 = P1 ** 2 * sum_sq_one[1] / (64 * B * b * b)
                probe_tot = P ** 2 * sum_tot_sq / (256 * D * D * B * b * b)
                out.append(f"b={b} B={B} A={A} n={n} q={q:.4f} {mname}: below_peak least margin {worst_below:.3e}; "
                           f"CS least margin {worst_cs:.3e}; disc least margin {worst_disc:.4f} and good least margin "
                           f"{worst_good:.4f} over {tested_good} (parent,cut,arc); probes outside hypotheses: "
                           f"one mode k=1, P=32: LHS/RHS={probe_one_k1:.3f}; all modes, P=32D={P}: LHS/RHS={probe_tot:.3f}")
                assert worst_below > -1e-9 and worst_cs > -1e-9 and worst_disc > -1e-7 and worst_good > -1e-7
    out.append(f"arc decisions within 1e-7 of an endpoint: {near}")
    print("\n".join(out))


if __name__ == "__main__":
    main()
