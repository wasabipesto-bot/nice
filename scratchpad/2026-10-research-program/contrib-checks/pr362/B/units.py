"""Referee B, pull request 362. An independent model of the units ("successful tags") and a test of the
contribution's geometric steps on them, both powers.

Model (from C4.38 §2.1 and the Lean definitions of 358/360 read as statements): on the square-fast piece
(q = 3/2) the fast coordinate is X = B t^2 on [B/4, 4B/9], the slow one Y = B (X/B)^(3/2) = B t^3; on the
cube-fast piece (q = 2/3) X = B t^3 on [8B/27, B (199/200)^3], Y = B (X/B)^(2/3) = B t^2.  For each fast
unit [n, n+1) with ceil(B u) <= n, n + 1 <= floor(B v), the portion starts at lo = n or at the first slow
integer crossing inside the unit, has length d(a) = (3/10)(1 + 1/a) + 1/100 with a = q (lo/B)^(q-1), and is
kept ("long") when lo + d <= n + 1 and floor(Y) is constant on [lo, lo + d).  sq/cb spans: (X-span, Y-span)
on q = 3/2, (Y-span, X-span) on q = 2/3, as in `Lumen.FirstClean.sq`, `cb`.
Tests per unit: Fits of both spans (nonneg, lo + 1/2 < hi, hi <= floor(lo) + 1), Good (sq.hi <= B,
cb.lo + 1 <= sq.lo), the endpoints t = sqrt(sq/B) in [1/2, 199/200] and B t^3 = cb endpoint, the length
of [t0, t1) against 1/(4B), floors of B t^2, B t^3 at t0, at the midpoint and just below t1 (exact rationals
at points inside the interval by more than the numerical error), pairwise disjointness, distinct labels.
Decimal at 60 digits; every decision is made only with a margin above 10^-40 (counted otherwise).
Usage: python3 units.py B1 B2 ...
"""
import sys
from decimal import Decimal, getcontext
from fractions import Fraction as Q

getcontext().prec = 60
EPS = Decimal(10) ** -40
exact_ties = []


def pw(x, e):  # x > 0 Decimal, e Fraction
    return (x.ln() * Decimal(e.numerator) / Decimal(e.denominator)).exp()


def depth(a):
    return Decimal(3) / 10 * (1 + 1 / a) + Decimal(1) / 100


def model(B):
    Bd = Decimal(B)
    out = []  # (side, n, sq=(lo,hi), cb=(lo,hi))
    near = 0
    exact_ties.clear()
    for side, q, u, v in (("first", Q(3, 2), Q(1, 4), Q(4, 9)),
                          ("second", Q(2, 3), Q(8, 27), Q(199, 200) ** 3)):
        start = -((-B * u.numerator) // u.denominator)            # ceil(B u)
        stop = (B * v.numerator) // v.denominator                  # floor(B v)
        Y = lambda X: Bd * pw(X / Bd, q)
        Yinv = lambda y: Bd * pw(y / Bd, 1 / q)
        for n in range(start, stop):
            y0 = Y(Decimal(n))
            k0 = int(y0.to_integral_value())
            if (q == Q(3, 2) and n ** 3 == k0 * k0 * B) or (q == Q(2, 3) and n * n * B == k0 ** 3):
                y0 = Decimal(k0)              # exact tie: the fast boundary n is also a slow boundary
                exact_ties.append((side, n, k0))
            k = int(y0) + 1
            cands = [(Decimal(n), y0)]
            xc = Yinv(Decimal(k))
            if xc < n + 1:
                cands.append((xc, Decimal(k)))   # a slow crossing: Y(lo) = k exactly
            for lo, ylo in cands:
                a = Decimal(q.numerator) / q.denominator * pw(lo / Bd, q - 1)
                hi = lo + depth(a)
                m1 = n + 1 - hi
                if abs(ylo - round(ylo)) < EPS and ylo != round(ylo):
                    near += 1
                fl = int(ylo)
                m2 = fl + 1 - Y(hi)
                if abs(m1) < EPS or abs(m2) < EPS:
                    near += 1
                if m1 >= 0 and m2 >= 0:
                    Xs, Ys = (lo, hi), (ylo, Y(hi))
                    if side == "first":
                        out.append((side, n, Xs, Ys))
                    else:
                        out.append((side, n, Ys, Xs))
                    break
    return out, near


def fits(s):
    lo, hi = s
    return lo >= 0 and lo + Decimal(1) / 2 < hi and hi <= int(lo) + 1


def test(B):
    Bd = Decimal(B)
    units, near = model(B)
    nf = sum(1 for u in units if u[0] == "first")
    ns = len(units) - nf
    fails = {"fits": 0, "good": 0, "ends": 0, "cube_end": 0, "len": 0, "floors": 0, "order": 0}
    ivs = []
    minlen = None
    for side, n, s, c in units:
        if not (fits(s) and fits(c)):
            fails["fits"] += 1
        if not (s[1] <= Bd and c[0] + 1 <= s[0]):
            fails["good"] += 1
        t0, t1 = (s[0] / Bd).sqrt(), (s[1] / Bd).sqrt()
        if not (Decimal(1) / 2 <= t0 and t1 <= Decimal(199) / 200):
            fails["ends"] += 1
        if abs(Bd * t0 ** 3 - c[0]) > EPS or abs(Bd * t1 ** 3 - c[1]) > EPS:
            fails["cube_end"] += 1
        ln = t1 - t0
        r = ln * Bd
        if minlen is None or r < minlen[0]:
            minlen = (r, side, n)
        if not (ln > 1 / (4 * Bd)):
            fails["len"] += 1
        ds, dc = int(s[0]), int(c[0])
        if not dc < ds:
            fails["order"] += 1
        for tt in (t0 + EPS, (t0 + t1) / 2, t1 - EPS):
            t = Q(tt)
            if not (ds <= B * t * t < ds + 1 and dc <= B * t ** 3 < dc + 1):
                fails["floors"] += 1
        ivs.append((t0, t1, ds, dc))
    ivs.sort()
    overlap = sum(1 for i in range(len(ivs) - 1) if ivs[i][1] > ivs[i + 1][0])
    touching = sum(1 for i in range(len(ivs) - 1) if ivs[i][1] == ivs[i + 1][0])
    sqd = [x[2] for x in ivs]
    cbd = [x[3] for x in ivs]
    inj = (len(set(sqd)) == len(sqd), len(set(cbd)) == len(cbd))
    coef = Decimal(337879303) / 540000000
    print(f"B={B} units first={nf} second={ns} total={len(units)} total/B={Decimal(len(units))/Bd:.6f} "
          f"(358 coefficient {coef:.6f}; 358 floor 0.615) near-ties={near} fails={fails} "
          f"overlaps={overlap} touching={touching} labels injective (sq, cb)={inj} "
          f"min B*length={minlen[0]:.6f} at {minlen[1]} n={minlen[2]} (1/4 = 0.25) "
          f"exact fast=slow boundary ties={exact_ties}", flush=True)
    return units, ivs


if __name__ == "__main__":
    for a in sys.argv[1:]:
        test(int(a))
