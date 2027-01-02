"""Referee B, PR 358: direct count of fast units carrying a long cell (356's `Long`, rebuilt from the
definition), on both pieces, against sum of rate(slope at the unit's left end) and against c*b.
Float decisions; any decision with margin < 1e-9 is redone at 60 digits (Decimal) and reported.
Usage: python3 count.py b [b ...]   (b integer)"""
import sys
from math import floor, ceil, sqrt
from fractions import Fraction as Fr
from decimal import Decimal as D, getcontext
getcontext().prec = 60
C = Fr(337879303, 540000000)
BANDS = [(1.5, Fr(1, 4), Fr(4, 9)), (2 / 3, Fr(8, 27), Fr(199, 200) ** 3)]

def depth(a): return 0.3 * (1 + 1 / a) + 0.01

def long_float(q, b, k):
    """Return (is_long, min_margin, candidates) for unit [k, k+1] in fast units."""
    G = lambda x: b * (x / b) ** q
    Gi = lambda y: b * (y / b) ** (1 / q)
    sl = lambda x: q * (x / b) ** (q - 1)
    y0, y1 = G(k), G(k + 1)
    cands = [(0.0, floor(y0))] + [(Gi(m) - k, m) for m in range(floor(y0) + 1, floor(y1) + 1)]
    best = False; marg = 1.0
    for r, m in cands:
        dd = depth(sl(k + r))
        m1 = 1 - r - dd
        m2 = (m + 1) - G(k + r + dd) if m1 >= 0 else -1.0
        marg = min(marg, abs(m1), abs(m2) if m1 >= 0 else 1.0)
        if m1 >= 0 and m2 >= 0: best = True
    return best, marg

def long_dec(q, b, k):
    qd = D(3) / 2 if q == 1.5 else D(2) / 3
    bd = D(b)
    G = lambda x: bd * (x / bd) ** qd
    Gi = lambda y: bd * (y / bd) ** (1 / qd)
    sl = lambda x: qd * (x / bd) ** (qd - 1)
    dep = lambda a: D(3) / 10 * (1 + 1 / a) + D(1) / 100
    y0, y1 = G(D(k)), G(D(k + 1))
    f0 = int(y0.to_integral_value(rounding="ROUND_FLOOR")); f1 = int(y1.to_integral_value(rounding="ROUND_FLOOR"))
    cands = [(D(0), f0)] + [(Gi(D(m)) - k, m) for m in range(f0 + 1, f1 + 1)]
    best = False; marg = D(1)
    for r, m in cands:
        dd = dep(sl(k + r)); m1 = 1 - r - dd
        if m1 < 0: marg = min(marg, -m1); continue
        m2 = (m + 1) - G(k + r + dd); marg = min(marg, abs(m1), abs(m2))
        if m2 >= 0: best = True
    return best, marg

def run(b):
    tot = 0; out = []
    for q, u, v in BANDS:
        A = ceil(b * u); B = floor(b * v); n = B - A
        cnt = 0; rate = 0.0; near = 0; tiny = D(1)
        for i in range(n):
            k = A + i
            ok, m = long_float(q, b, k)
            if m < 1e-9:
                near += 1; ok, md = long_dec(q, b, k); tiny = min(tiny, md)
            cnt += ok
            rate += 0.4 + 0.38 * q * (k / b) ** (q - 1)
        tot += cnt
        out.append((q, A, n, cnt, rate, near, tiny))
    c = float(C)
    print(f"b={b}: total {tot}  total/b {tot/b:.6f}  c*b {c*b:.1f}  total-c*b {tot-c*b:+.1f}")
    for q, A, n, cnt, rate, near, tiny in out:
        print(f"   q={q:.4f} A={A} n={n} #Long={cnt} sum rate={rate:.2f} diff={cnt-rate:+.2f} near-ties(<1e-9)={near} smallest exact margin={float(tiny):.3e}")

if __name__ == "__main__":
    for s in sys.argv[1:]: run(int(s))
