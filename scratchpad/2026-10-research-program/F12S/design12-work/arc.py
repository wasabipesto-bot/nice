"""Round 12 design, test T2: the interval certificates of nine-dyadic section 5 ("Table").

Written by the designer of round 12 from the text of section 5 (exact rationals). It defines the predicate
ArcOK exactly as the Lean definition `F12S.R12.ArcOK` of the sketch does, searches the data
(kappa16, k0, a0, c0, move) for every shape (alpha, e), both sides and i = 58..63, and checks that the same
data pass at i + 6, i + 12 and i + 600 (the period of the text).

Shape: x = alpha*m + e, e in {1, -1, 2, -2}, alpha = h|e|/(3q), q in {1, 4} (|e| = 1) or {4, 8, 16, 32}
(|e| = 2), 0 <= h <= 3q/|e|, h odd when q > 1, without (alpha = 0, e < 0) and (alpha = 1, e > 0).
side = 1 (high end) or -1 (low end).  l = 48, R = 18432, width = .0888.

  g = e^2, b0 = alpha^2 m + 2 alpha e, r0 = {b0}, B = floor(b0),
  off = side*(B - g) - [side < 0], cut = r0 (low) or 1 - r0 (high),
  kappa = kappa16/16 with kappa16 in {0, side},
  z = e^3 C(k0, 2) + (alpha^3 m^2 + 3 alpha^2 e m + 3 alpha g) k0 + alpha^3 m + 3 alpha^2 e + e^3 kappa,
  delta = floor(z) + c0 - off - a0, required g | delta, p0 = (delta/g) mod l,
  start = {r0 (p0 - side) + side alpha^2},
  lo = max(0, a0 ? cut : 0, c0 ? 1 - {z} : 0, start - move),
  hi = min(1, a0 ? 1 : cut, c0 ? 1 : 1 - {z}, start + width g - move),
  ArcOK  <=>  g | delta  and  hi - lo > 1/100.
"""
import sys, json
from fractions import Fraction as F
from math import floor

L = 48
R = 8 * L * L
WIDTH = F(888, 10000)


def shapes():
    out = []
    for e in (1, -1, 2, -2):
        for q in ((1, 4) if abs(e) == 1 else (4, 8, 16, 32)):
            for h in range(3 * q // abs(e) + 1):
                if q > 1 and h % 2 == 0:
                    continue
                a = F(h * abs(e), 3 * q)
                if (a == 0 and e < 0) or (a == 1 and e > 0):
                    continue
                out.append((q, h, e))
    return out


def frac(v):
    return v - floor(v)


def arc_eval(m, q, h, e, side, k16, k0, a0, c0, move):
    """returns (ok, lo, hi, p0)"""
    al = F(h * abs(e), 3 * q)
    g = e * e
    b0 = al * al * m + 2 * al * e
    r0 = frac(b0)
    B = floor(b0)
    off = side * (B - g) - (1 if side < 0 else 0)
    cut = r0 if side < 0 else 1 - r0
    kap = F(k16, 16)
    z = e ** 3 * (k0 * (k0 - 1) // 2) + (al ** 3 * m * m + 3 * al * al * e * m + 3 * al * g) * k0 \
        + al ** 3 * m + 3 * al * al * e + e ** 3 * kap
    delta = floor(z) + c0 - off - a0
    if delta % g:
        return False, None, None, None
    p0 = (delta // g) % L
    start = frac(r0 * (p0 - side) + side * al * al)
    lo = max(F(0), cut if a0 else F(0), 1 - frac(z) if c0 else F(0), start - move)
    hi = min(F(1), F(1) if a0 else cut, F(1) if c0 else 1 - frac(z), start + WIDTH * g - move)
    return (hi - lo > F(1, 100)), lo, hi, p0


def search(m, q, h, e, side):
    for k16 in (0, side):
        for k0 in range(512):
            for a0 in (0, 1):
                for c0 in (0, 1):
                    for move in (0, 1):
                        ok, lo, hi, p0 = arc_eval(m, q, h, e, side, k16, k0, a0, c0, move)
                        if ok:
                            return (k16, k0, a0, c0, move), lo, hi, p0
    return None


def main():
    sh = shapes()
    assert len(sh) == 108 and len(set(sh)) == 108
    rows = []
    worst = F(1)
    maxk = 0
    shifted = 0
    for (q, h, e) in sh:
        for side in (1, -1):
            for i in range(58, 64):
                m = 9 * 2 ** i
                res = search(m, q, h, e, side)
                assert res is not None, (q, h, e, side, i)
                data, lo, hi, p0 = res
                worst = min(worst, hi - lo)
                maxk = max(maxk, data[1])
                shifted += data[0] != 0
                for extra in (6, 12, 600):
                    ok2, lo2, hi2, p02 = arc_eval(9 * 2 ** (i + extra), q, h, e, side, *data)
                    assert ok2 and lo2 == lo and hi2 == hi and p02 == p0, (q, h, e, side, i, extra)
                rows.append([q, h, e, side, i % 6] + list(data) + [p0, str(lo), str(hi)])
    print('shapes', len(sh), 'cases', len(rows), 'shifted', shifted, 'max k0', maxk,
          'least interval length', float(worst))
    print('period 6 confirmed on every case at i+6, i+12, i+600 (same data, same interval, same p0)')
    json.dump(rows, open(sys.argv[1], 'w'))


if __name__ == '__main__':
    main()
