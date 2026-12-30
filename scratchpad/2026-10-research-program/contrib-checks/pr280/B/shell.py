"""Referee B, PR 280: exact enumeration of the resonant pairs of C4.37 §2.2, written from the record.

Record (TRANSFER.md §2.2): k = (u, v), K <= max(|u|,|v|) < 2K, v != 0, t0 = -u/(3v) in [1/4, 1],
||beta u^2/(3v)|| <= 2 delta, delta = min(beta, K^(-1/3)).  beta = p/q rational > 0.
R = K^(1/3) is never computed: beta <= 1/R iff p^3 K <= q^3; ||X|| <= 2/R iff d^3 K <= 8 den^3.
Integers only in the hot loop.  Size limits: K <= KMAX, total inner iterations <= ITER_LIMIT.
"""
import sys
from fractions import Fraction as F
from math import isqrt

KMAX = 30_000_000
ITER_LIMIT = 2_500_000_000
PI2_LO = F(98696044, 10**7)      # pi^2 = 9.86960440108... ; lower enclosure
PI2_HI = F(98696045, 10**7)
_iters = 0


def small_regime(p, q, K):
    """delta = beta exactly when beta <= K^(-1/3)."""
    return p**3 * K <= q**3


def is_cube(K):
    m = round(K ** (1 / 3))
    for c in (m - 1, m, m + 1):
        if c >= 0 and c**3 == K:
            return c
    return None


def cone_rows(K):
    """For each b = |v| in [1, 2K-1]: the magnitudes a = |u| allowed by the vertex and shell conditions.
    u = -sign(v) a (t0 > 0 forces opposite signs, u = 0 excluded since t0 >= 1/4).
    1/4 <= a/(3b) <= 1  <=>  3b <= 4a and a <= 3b.  Shell: max(a,b) >= K, a < 2K."""
    for b in range(1, 2 * K):
        lo = (3 * b + 3) // 4
        hi = min(3 * b, 2 * K - 1)
        if b < K:
            lo = max(lo, K)
        if lo <= hi:
            yield b, lo, hi


def enumerate_shell(K, p, q, want_pairs=False):
    """Count pairs with v > 0 (u < 0); the v < 0 half is the image under (u,v) -> (-u,-v), X -> -X."""
    global _iters
    assert 1 <= K <= KMAX
    small = small_regime(p, q, K)
    cnt = 0
    rowmax = 0
    rowmax_b = None
    ties = eq_rad = t_left = t_right = lower_edge = 0
    m_open = m_strict = m_half = 0       # mutants: vertex interval open; (3) strict; radius delta
    wit_max_d = wit_max_b = 0             # max #u per (v, integer z) at radius 2 delta / 2 beta
    pairs = [] if want_pairs else None
    rows = []
    for b, lo, hi in cone_rows(K):
        _iters += hi - lo + 1
        assert _iters <= ITER_LIMIT
        den = 3 * q * b
        rc = 0
        wd = {}
        wb = {}
        for a in range(lo, hi + 1):
            num = p * a * a
            r = num % den
            d = r if 2 * r <= den else den - r
            if small:
                ok = d * q <= 2 * p * den
                eq = d * q == 2 * p * den
                half = d * q <= p * den
            else:
                d3 = d**3 * K
                e3 = den**3
                ok = d3 <= 8 * e3
                eq = d3 == 8 * e3
                half = d3 <= e3
            # witness counts (cover with overlaps): every integer z with |X - z| <= radius
            # X = num/den >= 0 here (v > 0 gives X = beta a^2/(3b) >= 0 ... sign of X is sign of v)
            if ok:
                z0 = num // den
                for z in range(z0 - 2, z0 + 3):
                    dz = abs(num - z * den)
                    inrad = (dz * q <= 2 * p * den) if small else (dz**3 * K <= 8 * den**3)
                    if inrad:
                        wd[z] = wd.get(z, 0) + 1
            # radius 2 beta cover (the contribution's cover), independent of ok; small K only (cost)
            if K > 400:
                continue_cover = False
            else:
                continue_cover = True
            z0 = num // den
            zlo = (num * q - 2 * p * den) // (den * q) - 1
            for z in (range(zlo, z0 + 2 * p // q + 3) if continue_cover else ()):
                if abs(num - z * den) * q <= 2 * p * den:
                    wb[z] = wb.get(z, 0) + 1
            if not ok:
                continue
            rc += 1
            if want_pairs:
                pairs.append((-a, b))
            if 2 * d == den:
                ties += 1
            if eq:
                eq_rad += 1
                m_strict += 1
            if 4 * a == 3 * b:
                t_left += 1
                m_open += 1
            elif a == 3 * b:
                t_right += 1
                m_open += 1
            if max(a, b) == K:
                lower_edge += 1
            if not half:
                m_half += 1
        if wd:
            wit_max_d = max(wit_max_d, max(wd.values()))
        if wb:
            wit_max_b = max(wit_max_b, max(wb.values()))
        rows.append((b, rc))
        if rc > rowmax:
            rowmax, rowmax_b = rc, b
        cnt += rc
    # both signs of v
    res = dict(K=K, beta=F(p, q), small=small, count=2 * cnt, rowmax=rowmax, rowmax_b=rowmax_b,
               ties=2 * ties, eq_rad=2 * eq_rad, t_left=2 * t_left, t_right=2 * t_right,
               lower_edge=2 * lower_edge, m_open=2 * m_open, m_strict=2 * m_strict, m_half=2 * m_half,
               wit_d=wit_max_d, wit_b=wit_max_b, nv=2 * len(rows))
    if want_pairs:
        res["pairs"] = set(pairs) | {(-u, -v) for (u, v) in pairs}
    res["rows"] = rows
    return res


def literal_set(K, p, q):
    """Record (3) literally over the box |u|,|v| <= 2K+2 in Fractions (small K only)."""
    assert K <= 60
    beta = F(p, q)
    small = beta**3 * K <= 1
    out = set()
    B = 2 * K + 2
    for u in range(-B, B + 1):
        for v in range(-B, B + 1):
            if v == 0 or not (K <= max(abs(u), abs(v)) < 2 * K):
                continue
            t0 = F(-u, 3 * v)
            if not (F(1, 4) <= t0 <= 1):
                continue
            X = beta * u * u / (3 * v)
            fl = X.numerator // X.denominator
            dist = min(X - fl, fl + 1 - X)
            ok = dist <= 2 * beta if small else dist**3 * K <= 8
            if ok:
                out.add((u, v))
    return out


def bounds_check(res):
    """Exact: count <= 525 pi^2 K^(5/3) <=> count^3 <= (525 pi^2)^3 K^5 (pi^2 lower enclosure => 'holds')."""
    K = res["K"]
    c = res["count"]
    r = res["rowmax"]
    tot_ok = F(c) ** 3 <= (525 * PI2_LO) ** 3 * K**5
    row_ok = F(r) ** 3 <= (105 * PI2_LO) ** 3 * K**2
    beta = res["beta"]
    sp_ok = None
    if res["small"]:
        sp_ok = (r <= 9 * (8 * beta * K + 1)) and (r**3 <= 81**3 * K**2)
    return tot_ok, row_ok, sp_ok


def fmt(res):
    K = res["K"]
    tot_ok, row_ok, sp_ok = bounds_check(res)
    ratio = res["count"] / K ** (5 / 3)
    rrat = res["rowmax"] / K ** (2 / 3)
    return ("K=%d beta=%s reg=%s count=%d count/K^(5/3)=%.4f rowmax=%d (v=%s) rowmax/K^(2/3)=%.4f "
            "tot<=525pi2R5:%s row<=105pi2R2:%s spacing9(8bK+1)&81R2:%s ties=%d eq2delta=%d t=1/4:%d t=1:%d "
            "max=K:%d wit2delta=%d wit2beta=%d mut_open=%d mut_strict=%d mut_delta=%d nv=%d") % (
        K, res["beta"], "spacing" if res["small"] else "fourier", res["count"], ratio, res["rowmax"],
        res["rowmax_b"], rrat, tot_ok, row_ok, sp_ok, res["ties"], res["eq_rad"], res["t_left"],
        res["t_right"], res["lower_edge"], res["wit_d"], res["wit_b"], res["m_open"], res["m_strict"],
        res["m_half"], res["nv"])


def betas_for(K):
    out = []
    for s in ("1", "3/4", "1/2", "1/3", "1/4", "1/6", "1/9", "1/200", "2/3", "5/7", "1/5", "3/10"):
        x = F(s)
        out.append((x.numerator, x.denominator))
    out.append((1, 10 * K))
    m = is_cube(K)
    if m is not None:
        Q = 10**6 * m
        out += [(1, m), (10**6 - 1, Q), (10**6 + 1, Q)]   # 1/R exactly, just above, just below
    else:
        Q = 10**6
        lo, hi = 1, Q
        while lo < hi:                                     # max p with p^3 K <= Q^3
            mid = (lo + hi + 1) // 2
            if mid**3 * K <= Q**3:
                lo = mid
            else:
                hi = mid - 1
        out += [(lo, Q), (lo + 1, Q)]                      # beta <= 1/R < beta'
    seen = set()
    res = []
    for p, q in out:
        f = F(p, q)
        if f not in seen and 0 < f <= 1:
            seen.add(f)
            res.append((f.numerator, f.denominator))
    return res


if __name__ == "__main__":
    mode = sys.argv[1]
    if mode == "literal":          # set equality, literal record vs magnitude enumeration
        kmax = int(sys.argv[2])
        bad = 0
        n = 0
        for K in range(1, kmax + 1):
            for p, q in betas_for(K):
                A = literal_set(K, p, q)
                B = enumerate_shell(K, p, q, want_pairs=True)["pairs"]
                n += 1
                if A != B:
                    bad += 1
                    print("MISMATCH", K, p, q, len(A), len(B), sorted(A ^ B)[:5])
        print("literal-vs-enumeration cases=%d mismatches=%d" % (n, bad))
    elif mode == "grid":           # every K in [k0, k1] with the beta list
        k0, k1 = int(sys.argv[2]), int(sys.argv[3])
        for K in range(k0, k1 + 1):
            for p, q in betas_for(K):
                print(fmt(enumerate_shell(K, p, q)), flush=True)
    elif mode == "one":            # one K, explicit betas p/q,...
        K = int(sys.argv[2])
        for s in sys.argv[3:]:
            x = F(s)
            print(fmt(enumerate_shell(K, x.numerator, x.denominator)), flush=True)
    elif mode == "edge":           # K near 8000: beta on both sides of 1/R, and beta = 1; rows printed
        for K in map(int, sys.argv[2:]):
            bl = betas_for(K)
            tail = bl[-3:] if is_cube(K) is not None else bl[-2:]
            for p, q in tail + [(1, 1)]:
                res = enumerate_shell(K, p, q)
                print(fmt(res), flush=True)
                rd = dict(res["rows"])
                sel = sorted({(K + 2) // 3, (K + 1) // 2, (2 * K + 2) // 3, K, (3 * K) // 2, 2 * K - 1})
                print("  rows K=%d beta=%s: %s" % (K, F(p, q), " ".join("v=%d:%d" % (b, rd.get(b, 0)) for b in sel)), flush=True)
    print("iterations", _iters)
