"""Referee B, PR 288: the weighted sum of display (2) of the record, computed directly on small shifted grids,
against the sum of its dyadic shell sums and against every stated bound (short_shell of 286 per shell, piece_bound,
dyadic_sum, subset_sum/full_sum, log_bound, twice_cutoff).

Objects, from the record (TRANSFER.md section 1/2) and the printed definitions (compile report 2026-12-30c, 284):
  t_j = (j + xi)/N, j integer; I = [1/2, 3/4); J_i = [1/2 + i w, 1/2 + (i+1) w), 0 <= i < m, m w = 1/4;
  P_i = #{j: t_j in J_i} / #{j: t_j in I};  S_i(u,v) = mean over t_j in J_i of e(R(u t^2 + v t^3));
  mass(S) = sum_i P_i sum_{(u,v) in S} |S_i(u,v)|^2;  frequencies L = {(u,v): 0 < max(|u|,|v|) <= L}.
Exact rationals for t_j, the cuts, the counts, P_i and every phase (reduced mod 1 exactly). Exponentials at PREC
digits: e(x) = cos(2 pi x) + i sin(2 pi x) with x reduced exactly to [-1/2, 1/2], pi by Machin at PREC+10 digits,
Taylor series to a term below 10^-(PREC+5). Error per evaluation of e(.) below 10^-(PREC-5) per component (Taylor
tail < 2*10^-(PREC+5); rounding: < 200 operations on numbers of size < e^pi < 24 at relative 10^-PREC); hence each
product e(u x1) e(v x2) is within 10^-(PREC-6), each mean within 2*10^-(PREC-6), each |S|^2 within 5*10^-(PREC-6),
and the mass over at most 1300 frequencies within 10^-(PREC-10).  With PREC = 70: every mass below is exact to
10^-60.  A re-run at PREC = 90 of the first grids gives the observed difference (printed). Pure stdlib."""
import sys
from decimal import Decimal as Dec, getcontext
from fractions import Fraction as F
from math import ceil, floor

PREC = int(sys.argv[1]) if len(sys.argv) > 1 else 70
ONLY = int(sys.argv[2]) if len(sys.argv) > 2 else 10 ** 9  # number of grids to run (size control)
getcontext().prec = PREC


def machin_pi():
    getcontext().prec = PREC + 10

    def atan_inv(n):
        x = Dec(1) / n
        x2 = x * x
        s, term, k = Dec(0), x, 1
        while abs(term) > Dec(10) ** -(PREC + 12):
            s += term / k
            term = -term * x2
            k += 2
        return s
    p = 16 * atan_inv(5) - 4 * atan_inv(239)
    getcontext().prec = PREC
    return +p


PI = machin_pi()
TWO_PI = 2 * PI
EPS = Dec(10) ** -(PREC + 5)


def e_of(x):
    """e(x) for a Fraction x, as (cos, sin) at PREC digits."""
    x = x - floor(x)
    if x > F(1, 2):
        x -= 1
    y = TWO_PI * Dec(x.numerator) / Dec(x.denominator)
    y2 = y * y
    c, s = Dec(0), Dec(0)
    tc, ts, k = Dec(1), y, 0
    while True:
        c += tc
        s += ts
        tc = -tc * y2 / ((2 * k + 1) * (2 * k + 2))
        ts = -ts * y2 / ((2 * k + 2) * (2 * k + 3))
        k += 1
        if k > 4 and abs(tc) < EPS and abs(ts) < EPS:
            break
    return c, s


def cbrt(x):
    x = Dec(x)
    if x == 0:
        return Dec(0)
    r = Dec(float(x) ** (1 / 3))
    for _ in range(200):
        r2 = (2 * r + x / (r * r)) / 3
        if abs(r2 - r) < Dec(10) ** -(PREC - 2):
            r = r2
            break
        r = r2
    assert abs(r ** 3 - x) <= x * Dec(10) ** -(PREC - 5)
    return r


def height(p):
    return max(abs(p[0]), abs(p[1]))


def depth(L):
    return L.bit_length()  # = 0 at 0, 1 + floor(log2 L) otherwise (checked in sums.py)


def harmonic(m):
    return sum(F(1, k) for k in range(1, m + 1))


def rate(m, R, w, Dd, Qd, Hm):
    R, w = Dec(R.numerator) / R.denominator, Dec(w.numerator) / w.denominator
    return ((32448 + 194688 * Hm) / (w * w * R) + 6912 * Dd ** 5 / (w * R * R)
            + 61406100 * PI * PI / (w * Qd * Qd))


def run(L, m, N, xi, R, label):
    w = F(1, 4 * m)
    # every hypothesis of Grid and 24 L w <= 1, exactly
    hyp = dict(R=R > 0, N=N > 0, w=w > 0, mw=m * w == F(1, 4), Nw=N * w >= 2, RN=R / N <= 1, short=24 * L * w <= 1)
    assert all(hyp.values()), hyp
    # samples of I and of each J_i, from the definition (membership tested exactly, ranges padded)
    lo, hi = floor(N / 2 - xi) - 2, ceil(3 * N / 4 - xi) + 2
    rows = [[] for _ in range(m)]
    nI = 0
    for j in range(lo, hi + 1):
        t = (j + xi) / N
        if F(1, 2) <= t < F(3, 4):
            nI += 1
            hits = [i for i in range(m) if F(1, 2) + i * w <= t < F(1, 2) + (i + 1) * w]
            assert len(hits) == 1
            rows[hits[0]].append(t)
    assert min(len(r) for r in rows) >= 1 and sum(len(r) for r in rows) == nI
    P = [F(len(r), nI) for r in rows]
    assert sum(P) == 1
    # frequencies: record's set by enumeration; my own shell index from the height
    freqs = [(u, v) for u in range(-L, L + 1) for v in range(-L, L + 1) if 0 < max(abs(u), abs(v)) <= L]
    shell = {p: height(p).bit_length() - 1 for p in freqs}
    # per-interval |S_i|^2 for every frequency (and the origin, for the mutant)
    E = {p: Dec(0) for p in freqs + [(0, 0)]}
    for i, r in enumerate(rows):
        acc = {p: [Dec(0), Dec(0)] for p in freqs + [(0, 0)]}
        for t in r:
            x1, x2 = R * t * t, R * t * t * t
            a1 = {a: e_of(a * x1) for a in range(-L, L + 1)}
            a2 = {b: e_of(b * x2) for b in range(-L, L + 1)}
            for p in acc:
                c1, s1 = a1[p[0]]
                c2, s2 = a2[p[1]]
                acc[p][0] += c1 * c2 - s1 * s2
                acc[p][1] += c1 * s2 + s1 * c2
        n = len(r)
        Pi = Dec(P[i].numerator) / P[i].denominator
        for p in acc:
            re, im = acc[p][0] / n, acc[p][1] / n
            E[p] += Pi * (re * re + im * im)
    direct = sum(E[p] for p in freqs)
    nsh = depth(L)
    pieces = [sum(E[p] for p in freqs if shell[p] == j) for j in range(nsh)]
    Hm = Dec(harmonic(m).numerator) / harmonic(m).denominator
    RD = Dec(R.numerator) / R.denominator
    cL, cR = cbrt(L), cbrt(RD)
    rL = rate(m, R, w, cL, cR, Hm)
    out = dict(label=label, L=L, m=m, N=str(N), xi=str(xi), beta=str(R / N), nI=nI,
               cnt=(min(map(len, rows)), max(map(len, rows))), unequal=len(set(P)) > 1,
               samples_x_freq=nI * len(freqs))
    out["direct"] = direct
    out["gap_pieces"] = abs(direct - sum(pieces))
    out["trivial"] = len(freqs)
    # bounds
    worst_shell = Dec(0)
    worst_piece = Dec(0)
    for j in range(nsh):
        K = 2 ** j
        assert 24 * K * w <= 1
        b286 = K * rate(m, R, w, cbrt(K), cR, Hm)  # short_shell of 286 at this K (given 286)
        assert pieces[j] <= b286
        worst_shell = max(worst_shell, pieces[j] / b286)
        bp = K * rL
        assert pieces[j] <= bp
        worst_piece = max(worst_piece, pieces[j] / bp)
    dy = (2 ** nsh - 1) * rL
    sub = 2 * L * rL
    dm = Dec(depth(m))
    up = 2 * L * ((32448 + 194688 * dm) / (Dec(w.numerator) / w.denominator) ** 2 / RD
                  + 6912 * cL ** 5 / (Dec(w.numerator) / w.denominator) / RD ** 2
                  + 61406100 * PI * PI / (Dec(w.numerator) / w.denominator) / cR ** 2)
    assert dy <= sub <= up or L == 0
    out["ratios"] = dict(shell286=worst_shell, piece=worst_piece,
                         dyadic=(direct / dy if L else None), full=(direct / sub if L else None),
                         upper=(direct / up if L else None))
    out["twice_cutoff_applies"] = (L % 2 == 0 and 48 * (L // 2) * w <= 1)
    # subsets: an asymmetric one, a single top frequency, the empty set
    asym = [p for p in freqs if p[0] > p[1] or p[1] == 0]
    out["asym"] = (sum(E[p] for p in asym), sum(sum(E[p] for p in asym if shell[p] == j) for j in range(nsh)))
    # mutants
    out["origin_minus_1"] = E[(0, 0)] - 1  # adding (0,0) adds exactly sum P_i = 1
    out["strict_lost"] = sum(E[p] for p in freqs if height(p) == L)  # mass lost by 'height < L'
    closed = sum(E[p] for p in freqs for j in range(nsh) if 2 ** j <= height(p) <= 2 ** (j + 1))
    out["closed_excess"] = closed - direct  # double counting by closed bands
    return out


def fmt(x):
    return "None" if x is None else (f"{x:.6E}" if isinstance(x, Dec) else str(x))


grids = []
for L in (0, 1, 2, 3, 4, 5, 7, 8, 9, 15, 16, 17):
    m0 = max(1, 6 * L)
    grids.append((L, m0, F(8 * m0), F(0), F(8 * m0), "edge: 24Lw=1, Nw=2, beta=1, xi=0"))
    m1 = m0 + 1
    N1 = 10 * m1 + F(3, 7)
    grids.append((L, m1, N1, F(5, 9), N1 / 7, "N=10m+3/7, xi=5/9, beta=1/7"))
    m2 = m0 + 3
    N2 = 9 * m2 + F(1, 3)
    grids.append((L, m2, N2, F(-13, 4), N2 * F(3, 5), "N=9m+1/3, xi=-13/4, beta=3/5"))
for L in (6, 8, 12):
    m3 = 6 * L
    N3 = 8 * m3 + F(1, 11)
    grids.append((L, m3, N3, F(3001, 2), N3 * F(1, 1000), "L=2D, 48Dw=1, xi=1500.5, beta=1/1000"))

worst = {}
for g in grids[:ONLY]:
    o = run(*g)
    print(f"[{o['label']}] L={o['L']} m={o['m']} N={o['N']} xi={o['xi']} beta={o['beta']} #I={o['nI']} "
          f"per-J counts {o['cnt']} unequal-weights={o['unequal']}")
    print(f"   mass={o['direct']:.25f} |mass - sum of shell sums|={fmt(o['gap_pieces'])} #S={o['trivial']}")
    print("   ratios mass/bound: " + ", ".join(f"{k}={fmt(v)}" for k, v in o["ratios"].items())
          + f"; twice_cutoff applies: {o['twice_cutoff_applies']}")
    print(f"   asymmetric subset: mass={o['asym'][0]:.15f} gap={fmt(abs(o['asym'][0]-o['asym'][1]))}; mutants: "
          f"origin adds 1 + {fmt(o['origin_minus_1'])}, strict cutoff loses {fmt(o['strict_lost'])}, "
          f"closed bands add {fmt(o['closed_excess'])}")
    for k, v in o["ratios"].items():
        if v is not None and (k not in worst or v > worst[k][0]):
            worst[k] = (v, o["label"], o["L"], o["m"])
print("largest ratio per bound:", {k: (fmt(v[0]),) + v[1:] for k, v in worst.items()})
print("grids:", min(len(grids), ONLY), "PREC:", PREC)
print("DONE")
