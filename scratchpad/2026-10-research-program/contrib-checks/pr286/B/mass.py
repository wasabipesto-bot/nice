"""Referee B, PR 286: the weighted mass over a shell computed directly, against split_bound, three_counts and
K*rate (short_shell / clipped_bound). Written from TRANSFER.md §1-2.3 and the printed statements of C4.75, C4.77.

Exact: grid t_j = (j + xi)/N (N, xi, R rational), pieces J_i = [1/2 + i w, 1/2 + (i+1) w), w = 1/(4m),
P_i = #J_i / #I, S_i = mean over J_i of e(R(u t^2 + v t^3)); the phase is an exact rational reduced mod 1, and
cos/sin are evaluated at PREC digits by Taylor series after reduction to |theta| <= pi/4 (octant symmetry).
Error: each e(.) has absolute error < 10^-(PREC-5); |S_i|^2 then has error < 4*10^-(PREC-5) and the mass over
#S frequencies has error < 4*#S*10^-(PREC-5) (stated in the output). Bounds: pi and cube roots at PREC digits.
"""
import sys
from decimal import Decimal as Dm, getcontext
from fractions import Fraction as F
from math import floor, ceil

PREC = 60
getcontext().prec = PREC + 10
MAX_TERMS = 30_000_000  # size limit: sample-frequency evaluations per run


def pi_dec():
    getcontext().prec = PREC + 20

    def arctan_inv(x):
        x = Dm(x)
        x2 = x * x
        term = 1 / x
        s = term
        n = 1
        sign = -1
        eps = Dm(10) ** (-(PREC + 18))
        while True:
            term = term / x2
            n += 2
            t = term / n
            if t < eps:
                break
            s += sign * t
            sign = -sign
        return s
    p = 16 * arctan_inv(5) - 4 * arctan_inv(239)
    getcontext().prec = PREC + 10
    return +p


PI = pi_dec()


def cbrt(x):  # real cube root of positive rational, Newton at high precision
    x = Dm(x.numerator) / Dm(x.denominator) if isinstance(x, F) else Dm(x)
    y = Dm(float(x) ** (1 / 3))
    for _ in range(12):
        y = (2 * y + x / (y * y)) / 3
    return y


def cos_sin_frac(r):
    """cos and sin of 2*pi*r for a Fraction r in [0,1), by octant reduction and Taylor series."""
    # r in [0,1): k = floor(8 r), s = 8r - k in [0,1)
    k8 = floor(8 * r)
    s = 8 * r - k8  # Fraction in [0,1)
    # angle = (k8 + s) * pi/4. Reduce: if s > 1/2 use complement within the octant via the next multiple.
    if s > F(1, 2):
        k8 += 1
        s = s - 1  # now s in (-1/2, 0]
    th = (Dm(s.numerator) / Dm(s.denominator)) * PI / 4  # |th| <= pi/8
    th2 = th * th
    c = Dm(1); sn = th
    tc = Dm(1); ts = th
    n = 0
    eps = Dm(10) ** (-(PREC + 8))
    while True:
        n += 1
        tc = -tc * th2 / ((2 * n - 1) * (2 * n))
        ts = -ts * th2 / ((2 * n) * (2 * n + 1))
        c += tc; sn += ts
        if abs(tc) < eps and abs(ts) < eps:
            break
    # rotate by k8 * pi/4
    k = k8 % 8
    h = Dm(2).sqrt() / 2
    rot = [(Dm(1), Dm(0)), (h, h), (Dm(0), Dm(1)), (-h, h), (Dm(-1), Dm(0)), (-h, -h), (Dm(0), Dm(-1)), (h, -h)][k]
    cr, sr = rot
    return c * cr - sn * sr, sn * cr + c * sr


def samples(N, xi, m):
    """My own pieces: all j with 1/2 <= (j+xi)/N < 3/4, assigned by direct comparison with the cuts."""
    w = F(1, 4 * m)
    jlo = floor(N / 2 - xi) - 2
    jhi = ceil(3 * N / 4 - xi) + 2
    pieces = [[] for _ in range(m)]
    tot = 0
    for j in range(jlo, jhi + 1):
        t = (j + xi) / N
        if not (F(1, 2) <= t < F(3, 4)):
            continue
        tot += 1
        found = [i for i in range(m) if F(1, 2) + i * w <= t < F(1, 2) + (i + 1) * w]
        assert len(found) == 1
        pieces[found[0]].append(t)
    return pieces, tot


def band(K):
    return [(u, v) for u in range(-2 * K, 2 * K + 1) for v in range(-2 * K, 2 * K + 1)
            if K <= max(abs(u), abs(v)) < 2 * K]


def exceptional(K, beta, u, v):
    """Vertex in closed [1/4,1] and (3) with radius 2 min(beta, K^(-1/3)), closed."""
    if v == 0:
        return False
    c = F(-u, 3 * v)
    if not (F(1, 4) <= c <= 1):
        return False
    X = beta * u * u / (3 * v)
    d = X - floor(X); d = min(d, 1 - d)
    if beta ** 3 * K <= 1:
        return d <= 2 * beta
    return d ** 3 * K <= 8


def harmonic(m):
    return sum(F(1, n) for n in range(1, m + 1))


def run_case(K, m, N, xi, R, out, tag, extra_sets=True):
    w = F(1, 4 * m)
    beta = R / N
    # hypotheses of Grid and 24Kw <= 1, exact
    grid_ok = R > 0 and N > 0 and w > 0 and m * w == F(1, 4) and N * w >= 2 and beta <= 1
    short_ok = 24 * K * w <= 1
    # every field of Data (data_of_short), exact or via exact cube comparisons
    scales = (R * K / N ** 2 <= F(1, 4)) and (beta * w * 16 * K <= 1)
    y = 24 * beta * K * w * w
    off_beta = y <= beta
    off_root = y ** 3 * K <= 1  # y <= 1/D
    cubic_ok = 96 * beta * K * w * w <= 1
    data_ok = scales and off_beta and off_root and cubic_ok and beta <= 1
    pieces, tot = samples(N, xi, m)
    P = [F(len(pc), tot) for pc in pieces]
    assert sum(P) == 1
    S = band(K)
    work = tot * len(S)
    if work > MAX_TERMS:
        out.write(f"{tag} SIZE LIMIT work={work}\n")
        return None
    # per frequency, per piece: |S_i|^2 at PREC digits
    t2 = [[R * t * t for t in pc] for pc in pieces]
    t3 = [[R * t * t * t for t in pc] for pc in pieces]
    sq = {}
    for (u, v) in S:
        row = []
        for i, pc in enumerate(pieces):
            n = len(pc)
            cs = Dm(0); ss = Dm(0)
            for a, b in zip(t2[i], t3[i]):
                ph = u * a + v * b
                r = ph - floor(ph)
                c, s = cos_sin_frac(r)
                cs += c; ss += s
            row.append((cs * cs + ss * ss) / (n * n))
        sq[(u, v)] = row
    Pd = [Dm(p.numerator) / Dm(p.denominator) for p in P]
    Hm = harmonic(m)
    Hd = Dm(Hm.numerator) / Dm(Hm.denominator)
    Rd = Dm(R.numerator) / Dm(R.denominator)
    wd = Dm(w.numerator) / Dm(w.denominator)
    Kd = Dm(K)
    D = cbrt(F(K)); Q = cbrt(R)
    B = (2704 + 16224 * Hd) / (wd * wd * Rd * Kd)
    U = 36 * wd * (4 * D / (Rd * wd)) ** 2
    a = 1 / (Q * D)
    V = 36 * wd * (57 * a / wd) ** 2
    rate = (32448 + 194688 * Hd) / (wd * wd * Rd) + 6912 * D ** 5 / (wd * Rd * Rd) + 61406100 * PI * PI / (wd * Q * Q)
    E = {p for p in S if exceptional(K, beta, *p)}
    # per frequency checks against mode_off / mode_cubic
    worst_off = Dm(0); worst_cub = Dm(0)
    for p in S:
        en = sum(Pd[i] * sq[p][i] for i in range(m))
        if p not in E:
            worst_off = max(worst_off, en / (B + U))
        worst_cub = max(worst_cub, en / (B + V))
    errbound = 4 * len(S) * Dm(10) ** (-(PREC - 5))
    sets = [("full", S)]
    if extra_sets:
        for L in sorted({0, K - 1, K, K + K // 2, 2 * K - 2, 2 * K - 1, 2 * K, 3 * K}):
            if L < 0:
                continue
            C = [p for p in S if max(abs(p[0]), abs(p[1])) <= L]
            expect = 0 if L < K else ((2 * min(L, 2 * K - 1) + 1) ** 2 - (2 * K - 1) ** 2)
            assert len(C) == expect, (K, L, len(C), expect)
            sets.append((f"clip{L}", C))
        sets.append(("empty", []))
        sets.append(("E_only", [p for p in S if p in E]))
        sets.append(("mod5", [p for p in S if (p[0] - 2 * p[1]) % 5 < 2]))
    res = []
    for name, X in sets:
        # mass in the Lean order: sum_i P_i sum_p |S_i|^2  and the other order
        m1 = sum(Pd[i] * sum((sq[p][i] for p in X), Dm(0)) for i in range(m))
        m2 = sum((sum(Pd[i] * sq[p][i] for i in range(m)) for p in X), Dm(0))
        assert abs(m1 - m2) < errbound + Dm(10) ** (-(PREC - 2))
        nE = sum(1 for p in X if p in E)
        split = len(X) * B + (len(X) - nE) * U + nE * V
        three = 12 * Kd * Kd * B + 12 * Kd * Kd * U + 525 * PI * PI * D ** 5 * V
        short = Kd * rate
        # mutant: weights normalised by own count (each P_i = 1)
        mut_w = sum(sum((sq[p][i] for p in X), Dm(0)) for i in range(m))
        res.append((name, len(X), nE, m1, split, three, short, mut_w))
        out.write(f"{tag} set={name} #S={len(X)} #E={nE} mass={m1:.12E} split={split:.6E} three={three:.6E} "
                  f"Krate={short:.6E} r_split={m1 / split if split else 0:.4E} r_short={m1 / short:.4E} "
                  f"r_trivial={(m1 / len(X)) if X else 0:.4E} mutW_sumP={m} mutW_mass={mut_w:.6E} "
                  f"r_mutW={mut_w / short:.4E}\n")
        if not (m1 <= split + errbound and split <= three * (1 + Dm(10) ** -(PREC - 10))
                and abs(three - short) <= short * Dm(10) ** -(PREC - 10)):
            out.write(f"{tag} set={name} VIOLATION a={m1 <= split + errbound} b={split <= three} c={abs(three - short) / short:.2E}\n")
    out.write(f"{tag} K={K} m={m} N={N} xi={xi} R={R} beta={beta} tot={tot} grid={grid_ok} short={short_ok} "
              f"data={data_ok} scales={scales} off_beta={off_beta} off_root={off_root} cubic={cubic_ok} "
              f"maxP/w={max(P) / w} #E={len(E)} 525pi2D5={525 * PI * PI * D ** 5:.4E} worst_off={worst_off:.4E} "
              f"worst_cubic={worst_cub:.4E} err<{errbound:.1E} three/short-1={(three / short - 1):.1E}\n")
    out.flush()
    return res


def main():
    which = sys.argv[1]
    total_terms = 0
    with open(f"mass_{which}.txt", "w") as out:
        out.write(f"PREC={PREC} digits; pi={str(PI)[:30]}...\n")
        cases = []
        if which == "main":
            for K in range(1, 9):
                for (mm, Nf, xi, bnum) in [(6 * K, 2, F(0), F(1)), (6 * K, F(5, 2), F(7, 11), F(1, 3)),
                                           (6 * K + 1, F(13, 6), F(1, 2), F(3, 4)), (6 * K, 3, F(-5, 3), F(1, 16))]:
                    w = F(1, 4 * mm)
                    N = Nf / w  # so Nw = Nf
                    cases.append((K, mm, N, xi, bnum * N))
            # beta exactly K^(-1/3) for K = 1, 8 and on both sides
            for K, b in [(8, F(1, 2)), (8, F(51, 100)), (8, F(49, 100)), (1, F(1)), (1, F(99, 100))]:
                mm = 6 * K; w = F(1, 4 * mm); N = 2 / w
                cases.append((K, mm, N, F(1, 3), b * N))
        else:  # mutants of the scale hypotheses: Grid without 24Kw <= 1, and R > N
            for K, mm, Nf, bnum in [(1, 1, 8, F(1)), (2, 2, 4, F(1)), (3, 6, 2, F(1)), (1, 6, 2, F(2)), (2, 12, 2, F(3))]:
                w = F(1, 4 * mm); N = Nf / w
                cases.append((K, mm, N, F(0), bnum * N))
        for (K, mm, N, xi, R) in cases:
            w = F(1, 4 * mm)
            est = (N / 4 + 2) * (12 * K * K)
            total_terms += est
            if total_terms > MAX_TERMS:
                out.write("SIZE LIMIT reached\n")
                break
            run_case(K, mm, N, xi, R, out, f"[K={K} m={mm} Nw={N * w} xi={xi} beta={R / N}]",
                     extra_sets=(which == "main"))
    open(f"done_mass_{which}", "w").write("done\n")


main()
