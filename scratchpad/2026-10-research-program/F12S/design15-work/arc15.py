"""Round 15 design, test T2: the interval certificates of three-dyadic section 7.1 ("Table").

Written by the designer from the text of section 7.1 (exact rationals). It defines the predicate ArcOK41 exactly
as the Lean definition `F12S.R15.ArcOK41` of the sketch does (round 12's `ArcOK` with alpha = h|e|/q, l = 8,
R = 512, width .084 and kappa = 0), searches the data (k0, a0, c0, move) for each of the 16 shapes, both sides,
at i = 58, and checks that the same data give the same interval at i + 1, i + 2, i + 7, i + 600 and at every
i from 14 to 57 (the period one of the text: g l^4 | m).

  g = e^2, b0 = alpha^2 m + 2 alpha e, r0 = {b0}, B = floor(b0),
  off = side*(B - g) - [side < 0], cut = r0 (low) or 1 - r0 (high),
  z = e^3 C(k0, 2) + (alpha^3 m^2 + 3 alpha^2 e m + 3 alpha g) k0 + alpha^3 m + 3 alpha^2 e + e^3 kappa16/16,
  delta = floor(z) + c0 - off - a0, required g | delta, p0 = (delta/g) mod l,
  start = {r0 (p0 - side) + side alpha^2},
  lo = max(0, a0 ? cut : 0, c0 ? 1 - {z} : 0, start - move),
  hi = min(1, a0 ? 1 : cut, c0 ? 1 : 1 - {z}, start + width g - move),
  ArcOK41  <=>  kappa16 = 0 and k0 < 512 and g | delta and hi - lo > 1/100.
"""
import sys, json
from fractions import Fraction as F
from math import floor
L = 8; R = 8 * L * L; WIDTH = F(84, 1000)

def shapes():
    out = []
    for e in (1, -1, 2, -2):
        for q in ((1,) if abs(e) == 1 else (4, 8, 16)):
            for h in range(q // abs(e) + 1):
                if q > 1 and h % 2 == 0: continue
                a = F(h * abs(e), q)
                if (a == 0 and e < 0) or (a == 1 and e > 0): continue
                out.append((q, h, e))
    return out
def frac(v): return v - floor(v)
def arc_eval(m, q, h, e, side, k16, k0, a0, c0, move):
    al = F(h * abs(e), q); g = e * e
    b0 = al * al * m + 2 * al * e; r0 = frac(b0); B = floor(b0)
    off = side * (B - g) - (1 if side < 0 else 0)
    cut = r0 if side < 0 else 1 - r0
    z = e ** 3 * F(k0 * (k0 - 1), 2) + (al ** 3 * m * m + 3 * al * al * e * m + 3 * al * g) * k0 \
        + al ** 3 * m + 3 * al * al * e + e ** 3 * F(k16, 16)
    delta = floor(z) + c0 - off - a0
    if delta % g: return False, None, None, None
    p0 = (delta // g) % L
    start = frac(r0 * (p0 - side) + side * al * al)
    lo = max(F(0), cut if a0 else F(0), 1 - frac(z) if c0 else F(0), start - move)
    hi = min(F(1), F(1) if a0 else cut, F(1) if c0 else 1 - frac(z), start + WIDTH * g - move)
    return (hi - lo > F(1, 100)), lo, hi, p0
def search(m, q, h, e, side):
    for k0 in range(R):
        for a0 in (0, 1):
            for c0 in (0, 1):
                for move in (0, 1):
                    ok, lo, hi, p0 = arc_eval(m, q, h, e, side, 0, k0, a0, c0, move)
                    if ok: return (0, k0, a0, c0, move), lo, hi, p0
    return None
def main():
    sh = shapes(); assert len(sh) == 16 and len(set(sh)) == 16
    rows = []; worst = F(1); maxk = 0; firstper = None
    for (q, h, e) in sh:
        for side in (1, -1):
            m = 3 * 2 ** 58
            res = search(m, q, h, e, side); assert res is not None, (q, h, e, side)
            data, lo, hi, p0 = res
            worst = min(worst, hi - lo); maxk = max(maxk, data[1])
            for i2 in list(range(14, 58)) + [59, 60, 65, 658]:
                ok2, lo2, hi2, p02 = arc_eval(3 * 2 ** i2, q, h, e, side, *data)
                assert ok2 and lo2 == lo and hi2 == hi and p02 == p0, (q, h, e, side, i2)
            rows.append([q, h, e, side] + list(data) + [p0, str(lo), str(hi)])
    print('shapes', len(sh), ':', sh)
    print('cases', len(rows), 'max k0', maxk, 'least interval length', float(worst))
    print('period one confirmed on every case: same data, interval and p0 at every i = 14..57 and i = 59, 60, 65, 658')
    json.dump(rows, open(sys.argv[1], 'w'))
    lean = ['(%d, %d, %d, %d, %d, %d, %s, %s, %s)' % (r[0], r[1], r[2], r[3], r[4], r[5], *('true' if v else 'false' for v in r[6:9])) for r in rows]
    open('arc15.lean.txt', 'w').write('\n'.join(lean) + '\n')
main()
