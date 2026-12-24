# Audit 17 (round 12, phase 1): independent search of the interval certificates of ND §5 (V2 `arc_all`),
# with `arcLen` / `ArcOK` / `Shape39` transcribed from the Lean text of R12Defs (not from the designer's arc.py).
# For each of the 108 shapes, both sides, i = 58..63: search kappa16 in {0, side}, k0 in 0..KMAX, a0, c0, mv;
# record whether a certificate exists, the best length found, and check the same certificate at i+6 and i+12.
from fractions import Fraction as Fr
from math import floor
import sys, itertools
KMAX = int(sys.argv[1]) if len(sys.argv) > 1 else 12

def fract(x): return x - floor(x)
def arcLen(m, q, h, e, side, k16, k0, a0, c0, mv):
    al = Fr(h * abs(e), 3 * q)
    g = e * e
    b0 = al * al * m + 2 * al * e
    r0 = fract(b0); B = floor(b0)
    off = side * (B - g) - (1 if side < 0 else 0)
    cut = r0 if side < 0 else 1 - r0
    z = (Fr(e) ** 3 * Fr(k0 * (k0 - 1), 2) + (al ** 3 * m * m + 3 * al * al * e * m + 3 * al * g) * k0
         + al ** 3 * m + 3 * al * al * e + Fr(e) ** 3 * Fr(k16, 16))
    dl = floor(z) + (1 if c0 else 0) - off - (1 if a0 else 0)
    if dl % g != 0: return Fr(-1)
    p0 = (dl // g) % 48
    start = fract(r0 * (p0 - side) + side * al * al)
    mvq = 1 if mv else 0
    lo = max(max(Fr(0), cut if a0 else Fr(0)), max((1 - fract(z)) if c0 else Fr(0), start - mvq))
    hi = min(min(Fr(1), Fr(1) if a0 else cut), min(Fr(1) if c0 else 1 - fract(z), start + Fr(888, 10000) * g - mvq))
    return hi - lo
def shapes():
    out = []
    for e in (1, -1, 2, -2):
        qs = (1, 4) if abs(e) == 1 else (4, 8, 16, 32)
        for q in qs:
            for h in range(0, 3 * q // abs(e) + 1):
                if h * abs(e) > 3 * q: continue
                if q > 1 and h % 2 == 0: continue
                if h == 0 and e < 0: continue
                if h * abs(e) == 3 * q and e > 0: continue
                out.append((q, h, e))
    return out
S = shapes()
print('shapes:', len(S))
# x = alpha*m + e must be an integer in (0, m) for every i >= 58: check at i = 58
m58 = 9 * 2 ** 58
assert all(0 < Fr(h * abs(e), 3 * q) * m58 + e < m58 and (Fr(h * abs(e), 3 * q) * m58).denominator == 1 for q, h, e in S)
ncert = 0; worst = None; kmax_used = 0; shifts = 0; nonzero_k = 0; period_bad = 0
for (q, h, e), side, i in itertools.product(S, (1, -1), range(58, 64)):
    m = 9 * 2 ** i; best = None
    for k16 in (0, side):
        for k0 in range(0, KMAX + 1):
            for a0, c0, mv in itertools.product((False, True), repeat=3):
                L = arcLen(m, q, h, e, side, k16, k0, a0, c0, mv)
                if L > Fr(1, 100) and (best is None or L > best[0]): best = (L, k16, k0, a0, c0, mv)
    if best is None:
        print('NO CERTIFICATE', q, h, e, side, i); continue
    ncert += 1
    L, k16, k0, a0, c0, mv = best
    if worst is None or L < worst[0]: worst = (L, q, h, e, side, i)
    for j in (6, 12):
        if arcLen(9 * 2 ** (i + j), q, h, e, side, k16, k0, a0, c0, mv) != L: period_bad += 1
print('certified (best length > .01):', ncert, 'of', len(S) * 2 * 6)
print('least best-length over cases: %s = %.6f at (q,h,e,side,i)=%s' % (worst[0], float(worst[0]), worst[1:]))
print('period six: certificates whose length changes at i+6 or i+12:', period_bad)
