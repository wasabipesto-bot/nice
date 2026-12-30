"""Referee A, PR 266: own exact checks, written from the recorded definitions (stdlib only).

Objects (from the Lean sources as read): root path at depth j = low j digit pairs, square first, of
R^j * (v * y^e mod p^j), y = a0 + p*k, k < p^(j-1); mass = 0 on zero / repeat / bin count > p//2,
else prod_c p^k_c / (p - [c=0])_(k_c); spare(c) = nonzero unused letters of bin c (letters = c mod R);
fraction = #spare/p; density = 1 - 2j/b; bad <=> exists c, density - fraction >= 1/10.
Family bin test at deadline t, depth j: value = #spare(first 2 min(j,t) letters)/p, centre = density(min(j,t)).
"""
from fractions import Fraction as F
from itertools import product
import random

CAP = 3_000_000  # size limit: total paths enumerated in this script
used_paths = 0


def tick(k=1):
    global used_paths
    used_paths += k
    if used_paths > CAP:
        raise SystemExit("size limit reached")


def falling(m, k):
    r = 1
    for i in range(k):
        r *= m - i
    return r


def mass_product(p, R, row):
    if 0 in row or len(set(row)) != len(row):
        return F(0)
    cnt = {}
    for x in row:
        cnt[x % R] = cnt.get(x % R, 0) + 1
    if max(cnt.values()) > p // 2:
        return F(0)
    w = F(1)
    for c, k in cnt.items():
        w *= F(p ** k, falling(p - (1 if c == 0 else 0), k))
    return w


def mass_sequential(p, R, row):
    used = {}
    seen = set()
    w = F(1)
    for x in row:
        c = x % R
        k = used.get(c, 0)
        if x == 0 or x in seen or not k < p // 2:
            return F(0)
        avail = p - (1 if c == 0 else 0)
        w *= F(p, avail - k)
        used[c] = k + 1
        seen.add(x)
    return w


def root_row(p, R, j, v, y):
    P, b = p ** j, p * R
    nums = [R ** j * ((v * pow(y, e, P)) % P) for e in (2, 3)]
    row = []
    for k in range(j):
        for x in nums:
            row.append(x // b ** k % b)
    return row


def spare(p, R, letters, c):
    s = set(letters)
    return sum(1 for x in range(c, p * R, R) if x != 0 and x not in s)


def density(b, j):
    return 1 - F(2 * j, b)


def is_bad(p, R, row, j, strict=False):
    b = p * R
    for c in range(R):
        g = density(b, j) - F(spare(p, R, row[:2 * j], c), p)
        if (g > F(1, 10)) if strict else (g >= F(1, 10)):
            return True
    return False


def bad_bins(p, R, row, j):
    b = p * R
    return sum(1 for c in range(R)
               if density(b, j) - F(spare(p, R, row[:2 * j], c), p) >= F(1, 10))


def bin_devs(p, R, row, j, t, centre_at=None):
    """dev of family bin test (c, deadline t) at depth j; centre_at overrides the centre depth (mutant)."""
    b = p * R
    m = min(j, t)
    cen = density(b, m if centre_at is None else centre_at)
    return [F(spare(p, R, row[:2 * m], c), p) - cen for c in range(R)]


def inverse(R, j, p):
    P = p ** j
    return pow(R ** j, -1, P)


# ---------------------------------------------------------------- detect on paths
def detect_check(label, p, R, j, rows, s_list):
    out = {"paths": 0, "bad": 0, "fail": 0, "equality": 0, "two_bad_pos": 0,
           "upper_only": 0, "mut_dead0_fail": 0, "mut_strict_fail": 0, "mut_centre_s_fail": 0}
    for row in rows:
        out["paths"] += 1
        bad = is_bad(p, R, row, j)
        for s in s_list:
            devs = bin_devs(p, R, row, j, s)
            Dbins = max(abs(x) for x in devs)
            if bad:
                if Dbins < F(1, 10):
                    out["fail"] += 1
                if Dbins == F(1, 10) and s == s_list[0]:
                    out["equality"] += 1
                if not Dbins > F(1, 10) and s == s_list[0]:
                    out["mut_strict_fail"] += 1
                d0 = max(abs(x) for x in bin_devs(p, R, row, j, 0))
                if d0 < F(1, 10) and s == s_list[0]:
                    out["mut_dead0_fail"] += 1
                if s > j:
                    dc = max(abs(x) for x in bin_devs(p, R, row, j, s, centre_at=s))
                    if dc < F(1, 10):
                        out["mut_centre_s_fail"] += 1
            elif Dbins >= F(1, 10) and s == s_list[0]:
                out["upper_only"] += 1
        if bad:
            out["bad"] += 1
            if bad_bins(p, R, row, j) >= 2 and mass_product(p, R, row) > 0:
                out["two_bad_pos"] += 1
    print(label, out)
    return out


def roots(p, R, j, a0, vshift=0):
    v = inverse(R, j, p) + vshift * p ** j
    for k in range(p ** (j - 1)):
        tick()
        yield root_row(p, R, j, v, a0 + p * k)


def table_row(p, R, j, a0, logbase=3):
    """killed, surviving bad, exceptional, total; exceptional*base^b <= nu V_bins at t = 10 b log(base)."""
    b = p * R
    n_roots = p ** (j - 1)
    killed = sbad = 0
    exc = tot = Vsum = perbin = F(0)
    v1 = inverse(R, j, p)
    v2 = v1 + p ** j
    seq_mismatch = rep_mismatch = 0
    pattern_min_gap = None
    for k in range(n_roots):
        tick()
        y = a0 + p * k
        row = root_row(p, R, j, v1, y)
        if row != root_row(p, R, j, v2, y):
            rep_mismatch += 1
        w = mass_product(p, R, row)
        if w != mass_sequential(p, R, row):
            seq_mismatch += 1
        bad = is_bad(p, R, row, j)
        if w == 0:
            killed += 1
        elif bad:
            sbad += 1
        if w > 0:
            g = max(density(b, j) - F(spare(p, R, row, c), p) for c in range(R))
            pattern_min_gap = g if pattern_min_gap is None else min(pattern_min_gap, g)
        tot += w
        if bad:
            exc += w
            perbin += w * bad_bins(p, R, row, j)
        V = F(0)
        for dv in bin_devs(p, R, row, j, j + 3):
            e = dv * b * 10
            assert e.denominator == 1
            V += F(logbase) ** int(e) + F(logbase) ** (-int(e))
        if bad:
            assert w * F(logbase) ** b <= w * V
        Vsum += w * V
    exc /= n_roots
    tot /= n_roots
    perbin /= n_roots
    Vsum /= n_roots
    ok = exc * F(logbase) ** b <= Vsum
    print(f"row p={p} R={R} j={j} a0={a0}: roots {n_roots} killed {killed} surviving_bad {sbad} "
          f"exceptional {exc} total {tot} | E*{logbase}^b<=nuV_bins {ok} | "
          f"per-bin mutant {perbin} (differs: {perbin != exc}) | /total mutant {exc / tot if tot else None} "
          f"(differs: {tot != 0 and exc / tot != exc}) | min over live roots of max gap {pattern_min_gap} "
          f"| two inverse reps differ on {rep_mismatch} roots | product vs sequential mismatches {seq_mismatch}")
    return killed, sbad, exc, tot


def synthetic(p, R, j):
    b = p * R
    for row in product(range(b), repeat=2 * j):
        tick()
        yield list(row)


# ---------------------------------------------------------------- constants
def avoid_constant(n):
    cost = n * n + 5 * n * n + (2 * n + 1)
    return (8 * (F(3, 2) ** (2 * (n + 1)) - 1) * (2 * (n + 1)) + (4 + cost)) * F(4, 3) ** (2 * n + 1)


def rateK(n):
    return 3 * n * (avoid_constant(n) + 1) + 4 * n * n * (3 ** (2 * (n + 1)) + (n + 1))


def coarse(n, a):
    return (2 + 4 * 3 ** (2 * (n + 1))) * a


def coeff(n, M):
    const = max(rateK(n), 10 * coarse(n, n))
    return const + (4 * n + 1) * (2 * n * (M + 1)) * coarse(n, n), const


def log10_of_fraction(x):
    # floor(x) digits and leading digits, exact integer part
    q = x.numerator // x.denominator
    s = str(q)
    return len(s), s[:6]


def block(a):
    return (a + 1) * ((a + 1) * (a + 1) + a + 2) + a + 10


def main():
    print("== constants (exact)")
    for (lab, n, H, a) in [("fixed", 800, 1, 8), ("growing a=0", block(0), 1, 0), ("growing a=9", block(9), 10, 9)]:
        C, const = coeff(n, 4)
        L = (a + 1) * (n + 46)
        thr = 10000 * H * L
        digits, lead = log10_of_fraction(100 * C)
        taylor_share = 1 - const / C
        print(f"{lab}: n={n} H={H} L={L} 10000HL={thr}; 100*coeff(n,4): integer part has {digits} digits, "
              f"leading {lead}; Taylor term share of coeff = {float(taylor_share):.6f}; "
              f"rateK vs 10*coarse: {'rateK' if rateK(n) >= 10 * coarse(n, n) else '10*coarse'}; "
              f"scale ((n+1)*2n*5)^2 = {((n + 1) * 2 * n * 5) ** 2}")
    print("block(0..9):", [block(a) for a in range(10)])
    print("== cubic: (X/20)^5 >= 30 X^3 at X = 10000:", F(10000, 20) ** 5, ">=", 30 * 10000 ** 3,
          F(10000, 20) ** 5 >= 30 * 10000 ** 3, "; least X with X^2 >= 96e6 is about", 96_000_000 ** 0.5)
    print("== error control, p=2 R=1 N=2 (a=0, needs (a+3)N=6 <= i)")
    for i, E in [(4, F(1, 4)), (6, F(1, 8))]:
        p, R, N = 2, 1, 2
        meets = E ** N <= F(1, p ** i)
        print(f"i={i} E={E}: E^N<=p^-i {meets}; 2E={2 * E}; old 1/b={F(1, p * R)} ok {2 * E <= F(1, p * R)}; "
              f"new 1/(pb)={F(1, p * p * R)} ok {2 * E <= F(1, p * p * R)}; (2pb)^N<=p^i {(2 * p * p * R) ** N <= p ** i}")
    print("== table rows (a0 = 2, j = 3)")
    for (p, R) in [(11, 3), (13, 4), (17, 4), (23, 3)]:
        table_row(p, R, 3, 2)
    print("== further root rows")
    for (p, R, j, a0) in [(7, 1, 1, 3), (7, 1, 2, 3), (11, 1, 3, 2), (5, 4, 3, 2), (3, 20, 7, 1), (13, 2, 3, 5)]:
        table_row(p, R, j, a0)
    print("== detect on root paths (deadlines s = j and j+4; centre mutant at s = j+4)")
    for (p, R, j, a0) in [(11, 3, 3, 2), (13, 4, 3, 2), (23, 3, 3, 2), (5, 4, 3, 2), (3, 20, 7, 1), (7, 1, 1, 3),
                          (11, 1, 3, 2), (13, 2, 3, 5), (17, 4, 3, 3)]:
        detect_check(f"roots p={p} R={R} j={j} a0={a0}", p, R, j, list(roots(p, R, j, a0, 1)), [j, j + 4])
    print("== detect on all synthetic paths (every sequence of 2j letters, zeros and repeats included)")
    for (p, R, j) in [(5, 4, 1), (5, 4, 2), (20, 2, 1), (3, 20, 1), (7, 3, 2), (2, 5, 2), (11, 1, 2)]:
        detect_check(f"synthetic p={p} R={R} j={j}", p, R, j, synthetic(p, R, j), [j, j + 4])
    print("== telescope and index ranges")
    random.seed(266)
    for trial in range(200):
        d = random.randint(0, 30)
        s = d + random.randint(0, 30)
        Lq = F(random.randint(0, 50), random.randint(1, 50))
        f = {d: F(random.randint(-100, 100), 7)}
        for i in range(d, s):
            f[i + 1] = f[i] - Lq + F(random.randint(0, 40), 9)
        assert f[d] - (s - d) * Lq <= f[s]
    print("telescope: 200 synthetic sequences ok")
    for (n, H) in [(800, 1), (block(9), 10), (block(0), 1)]:
        width = 100 * H
        for d in [2000 * H * ((0 + 1) * (n + 46)), width * (2 * n + 20) - 1, width * (2 * n + 20)]:
            for s in [d, d + 1, d + 2 * width + 3]:
                js = []
                for i in range(d, s):
                    M, Lw = i // width, (i + 1) // width
                    assert M >= n and Lw >= n + 1
                    assert (i - M) + (M - n) == i - n == (i + 1 - Lw) + (Lw - (n + 1))
                    js.append(i - n)
                assert js == list(range(d - n, s - n)) and all(1 <= x for x in js)
    print("index ranges: lower depth i-n equal on both sides at every step, first d-n >= 1, last s-1-n, empty at s=d")
    print("paths enumerated:", used_paths)


if __name__ == "__main__":
    main()
