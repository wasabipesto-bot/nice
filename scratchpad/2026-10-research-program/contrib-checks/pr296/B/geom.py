"""Referee B, PR 296: exact-rational tests of the stability geometry, written from the recorded text.

Objects (from C4.37 §1 and the Lean definitions as printed in the compile log):
  letter(b,k,x) = floor(b^(k+1) x) - b floor(b^k x)       (k = 0..d-1)
  stable(b,d,h,t): for all u in the CLOSED [t, t+h], letters k<d of u^2, u^3 equal those of t^2, t^3.
Own criterion (derived in FIRST.md): for 0 <= t, (t+h)^q < 1, the q-string changes somewhere on [t,t+h]
  iff floor(b^d (t+h)^q) != floor(b^d t^q)  iff  an integer a has b^d t^q < a <= b^d (t+h)^q.
Everything is Fraction; no floats.
"""
import sys
from fractions import Fraction as F
from math import ceil

MAXPTS = 2_000_000          # size limit on the number of (window, point) evaluations
work = 0


def fl(x):
    return x.numerator // x.denominator


def letters(b, d, x):
    return tuple(fl(b ** (k + 1) * x) - b * fl(b ** k * x) for k in range(d))


def changed_def(b, d, q, t, u):
    return letters(b, d, t ** q) != letters(b, d, u ** q)


def changed_crit(b, d, q, t, h):
    return fl(b ** d * (t + h) ** q) != fl(b ** d * t ** q)


def frac(x):
    return x - fl(x)


def lat_dist(B, x):
    """distance from x (in [0,1)) to (1/B)Z, and whether the nearest point is a = B (wrap)."""
    y = B * x
    lo = fl(y)
    dl, du = y - lo, lo + 1 - y
    if du <= dl:
        return du / B, (lo + 1 == B)
    return dl / B, False


def lat_dist_nowrap(B, x):
    y = B * x
    lo = fl(y)
    cands = [abs(y - a) for a in (lo, lo + 1) if 0 <= a <= B - 1]
    return min(cands) / B


def window(xi, N):
    return [(j + xi) / N for j in range(ceil(N / 2 - xi), ceil(3 * N / 4 - xi))]


def window_check(xi, N, pts):
    for t in pts:
        assert F(1, 2) <= t < F(3, 4)


stats = dict(windows=0, points=0, sparse=0, unstable=[0, 0], both=0, prefix_carry=0, wrap=0,
             nowrap_fail=0, contain_fail_W4=0, contain_fail_rho=0, empty=0, crit_mismatch=0,
             grid_mismatch=0, event_fail=0, event_eq_fail=0, dminus1_differs=0, one_power_only=0)
maxratio = {2: F(0), 3: F(0)}
maxratio_arg = {2: None, 3: None}


def depth_toy_g(b, d, s):
    # largest integer g with 4 * b^(d-m-s) <= b^(-m-g), i.e. b^(s-d-g) >= 4 (mimics rho = b^(-m-gamma d/2))
    g = None
    for gg in range(0, 4 * d + 4):
        if F(b) ** (s - d - gg) >= 4:
            g = gg
    return g


def h_of(b, s):
    # s may be an integer or a half-integer (then b must be a perfect square)
    if isinstance(s, F) and s.denominator == 2:
        r = int(round(b ** 0.5))
        assert r * r == b
        return F(1, r ** int(s.numerator))
    return F(1, b ** int(s))


def run_window(b, d, s, xi, N, Z):
    global work
    h = h_of(b, s)
    pts = window(xi, N)
    window_check(xi, N, pts)
    work += len(pts) * (d + 2)
    if work > MAXPTS * 10:
        print("SIZE LIMIT"); sys.exit(2)
    stats['windows'] += 1
    stats['points'] += len(pts)
    if len(pts) == 0:
        stats['empty'] += 1
    if b ** d > len(pts):
        stats['sparse'] += 1
    g = depth_toy_g(b, d, s)
    fails, flags = set(), {}
    for t in pts:
        assert t + h < 1
        fq = {}
        for q in (2, 3):
            c1 = changed_crit(b, d, q, t, h)
            c2 = changed_def(b, d, q, t, t + h)        # definition at the right endpoint
            if c1 != c2:
                stats['crit_mismatch'] += 1
            # sampled interior points: a change inside forces a change at the endpoint (monotone)
            for kk in (1, 2, 3, 5, 8):
                if changed_def(b, d, q, t, t + h * kk / 8) and not c2:
                    stats['grid_mismatch'] += 1
            fq[q] = c2
            if c2:
                stats['unstable'][q - 2] += 1
                lt, lu = letters(b, d, t ** q), letters(b, d, (t + h) ** q)
                k0 = min(k for k in range(d) if lt[k] != lu[k])
                if k0 < d - 1:
                    stats['prefix_carry'] += 1
                if letters(b, d - 1, t ** q) == letters(b, d - 1, (t + h) ** q):
                    stats['dminus1_differs'] += 1
        if fq[2] and fq[3]:
            stats['both'] += 1
        if fq[2] != fq[3]:
            stats['one_power_only'] += 1
        flags[t] = fq
        if fq[2] or fq[3]:
            fails.add(t)
        for m in range(0, d + 1):
            B, R = b ** m, b ** (d - m)
            W4 = 4 * R * h
            for q in (2, 3):
                if not fq[q]:
                    continue
                dist, wr = lat_dist(B, frac(R * t ** q))
                if wr:
                    stats['wrap'] += 1
                if lat_dist_nowrap(B, frac(R * t ** q)) > W4:
                    stats['nowrap_fail'] += 1
                if dist > W4:
                    stats['contain_fail_W4'] += 1
                    print("CONTAIN FAIL W4", b, d, s, xi, N, m, q, t)
                if g is not None and dist > F(1, b ** (m + g)):
                    stats['contain_fail_rho'] += 1
                ratio = dist / (R * h)
                if ratio > maxratio[q]:
                    maxratio[q] = ratio
                    maxratio_arg[q] = (b, d, str(s), str(t), m)
    # events: |#A - #(A and stable)| <= #fails <= #boundary(rho_toy), several A
    if g is not None:
        m = d // 2
        B, R = b ** m, b ** (d - m)
        rho = F(1, b ** (m + g))
        bnd = {t for t in pts if any(lat_dist(B, frac(R * t ** q))[0] <= rho for q in (2, 3))}
        if not fails <= bnd:
            stats['contain_fail_rho'] += 1000
    else:
        bnd = None

    def recA(t):
        L = letters(b, d, t ** 2) + letters(b, d, t ** 3)
        return len(set(L)) == 2 * d and all(x in Z for x in L)
    events = {
        'all': set(pts), 'fails': set(fails), 'stable': set(pts) - fails, 'even': set(pts[::2]),
        'recordA': {t for t in pts if recA(t)}, 'low': {t for t in pts if t < F(5, 8)},
    }
    for name, A in events.items():
        lhs = abs(len(A) - len(A - fails))
        if lhs > len(fails):
            stats['event_fail'] += 1
        if name == 'fails' and lhs != len(fails):
            stats['event_eq_fail'] += 1
    return len(pts), len(fails), (len(bnd) if bnd is not None else None)


def main():
    out = []
    for b in (2, 3, 4, 5, 7, 9, 10):
        Z = set(range(b - ceil(3 * b / 4), b))         # |Z| = ceil(3b/4)
        for d in (1, 2, 3, 4):
            if b ** d > 20000:
                continue
            ss = [2 * d, 2 * d + 1]
            if b in (4, 9):
                ss.append(F(4 * d + 1, 2))              # real s = 2d + 1/2
            for s in ss:
                for xi in (F(0), F(1, 3), F(-2, 3), F(7, 2), F(-5)):
                    for N in (F(3), F(37), F(239, 2), F(1000), F(4097, 3)):
                        n, nf, nb = run_window(b, d, s, xi, N, Z)
                        out.append((b, d, str(s), str(xi), str(N), n, nf, nb))
    for k, v in stats.items():
        print(k, v)
    for q in (2, 3):
        print("max dist/(R h) for q=%d: %s = %.6f at (b,d,s,t,m) %s" % (q, maxratio[q], float(maxratio[q]), maxratio_arg[q]))
    print("window rows (b,d,s,xi,N,#sample,#fail,#boundary_rho_toy), first 12 and last 3:")
    for r in out[:12] + out[-3:]:
        print(r)
    print("total windows", len(out))


if __name__ == "__main__":
    main()
