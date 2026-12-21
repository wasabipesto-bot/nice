"""PR 140 referee B: certified repeats for the 24 listed digits x = (m/6) r + d, m = 4*3^j, by random-access digits
(ref.py, validated against the literal definitions).  Own search; no contributed code used.

A certificate at the HIGH end is a pair of equal digits among {square fracDig p : z2+1 <= p <= bar-3} and
{cube fracDig n : z3+1 <= n <= bar-4}; then HighOK(bar) is false, so K < bar.
At the LOW end, a pair of equal digits among {y_i, z_i : 0 <= i <= bar-1}; then LowOK(bar) is false, so J < bar.

modes:
  scan j N        : for the six odd digits (d = +-3, r = 1,3,5), every square-cube match with cube position
                    (high: fracDig n, low: index i) <= N; prints them (for fitting affine families in u)
  gap j [j ...]   : for the 18 other digits, cube-cube repeats at distance G = m/18 (d = +-2) or m/36 (d = +-3),
                    searched over the whole window n in [3, bar-4-G] near n0 = m/(180|d^3|) +- 2000, both ends
"""
import sys
from math import gcd
sys.path.insert(0, '.')
from ref import hi_sq, hi_cu, lo_y, lo_z, lead0

def solve_lin(A, c, m, kmin):
    g = gcd(A, m)
    if c % g:
        return None
    mg = m // g
    k0 = (c // g) * pow(A // g, -1, mg) % mg if mg > 1 else 0
    if k0 < kmin:
        k0 += (kmin - k0 + mg - 1) // mg * mg
    return k0

def high_square_pos(m, x, Z, pmin):
    """smallest square fracDig position p >= pmin with digit Z (checked directly), or None"""
    X2 = x * x
    A0, A1 = X2 % m, X2 // m % m
    best = None
    for s, carry in ((Z, 0), (Z - 1, 1)):
        if not 0 <= s < m:
            continue
        k = solve_lin(A0, (s - A1) % m, m, max(pmin - 1, 0))
        if k is None:
            continue
        p = k + 1
        if hi_sq(m, x, p) == Z and (best is None or p < best):
            best = p
    return best

def low_square_idx(m, x, Z, imin):
    """smallest y index i >= max(imin,2) with y_i = Z (checked directly), or None"""
    b = m + 1
    X2 = x * x
    A0, A1 = X2 % m, X2 // m % m
    w = (A0 - 1 - Z) % b
    if w >= m:
        return None
    k = solve_lin(A0, (A1 - w) % m, m, max(imin, 2))
    if k is None:
        return None
    return k if lo_y(m, x, k) == Z else None

def digits(j):
    m = 4 * 3 ** j
    for r in range(7):
        for d in (2, -2, 3, -3):
            x = m // 6 * r + d
            if 0 < x < m:
                yield m, r, d, x

def scan(j, N):
    for m, r, d, x in digits(j):
        if not (abs(d) == 3 and r % 2 == 1):
            continue
        bar = (m + 9) // 10
        u = (3 ** (j - 5) - 1) // 2
        b = m + 1
        z2 = lead0(b, x * x, m * m); z3 = lead0(b, x ** 3, m ** 3)
        hits = []
        for n in range(z3 + 1, N + 1):
            Z = hi_cu(m, x, n)
            p = high_square_pos(m, x, Z, z2 + 1)
            if p is not None and p <= bar - 3 and n <= bar - 4:
                hits.append((n, p, Z))
                if len(hits) >= 4: break
        print('j=%d u=%d r=%d d=%d HIGH' % (j, u, r, d), hits, flush=True)
        hits = []
        for i in range(0, N + 1):
            Z = lo_z(m, x, i)
            k = low_square_idx(m, x, Z, 0)
            if k is not None and k <= bar - 1 and i <= bar - 1:
                hits.append((i, k, Z))
                if len(hits) >= 4: break
        print('j=%d u=%d r=%d d=%d LOW ' % (j, u, r, d), hits, flush=True)

def gap(j, W=2000):
    out = []
    for m, r, d, x in digits(j):
        if abs(d) == 3 and r % 2 == 1:
            continue
        bar = (m + 9) // 10
        G = m // 18 if abs(d) == 2 else m // 36
        n0 = m // (180 * abs(d) ** 3)
        res = []
        for name, f, lo, hi in (('HIGH', hi_cu, 3, bar - 4 - G), ('LOW', lo_z, 0, bar - 1 - G)):
            found = None
            for n in range(max(lo, n0 - W), min(hi, n0 + W) + 1):
                if f(m, x, n) == f(m, x, n + G):
                    found = n; break
            res.append((name, found))
        ok = all(f is not None for _, f in res)
        print('j=%d r=%d d=%+d G=%d n0=%d %s %s' % (j, r, d, G, n0, res, 'OK' if ok else 'NO CERT'), flush=True)

def example(j):
    """NOTES.md's worked example, r = 1, d = -3, m = 972 + 1944u: high square address u-3 (fracDig u-2) and cube
    position 5+12u (fracDig 6+12u) at label 63u-1; low square address 63+133u (y index 62+133u) and cube position
    -37-72u (z index 36+72u) at label 541+1143u. Checked directly against the digit definitions."""
    m = 4 * 3 ** j; u = (3 ** (j - 5) - 1) // 2; assert m == 972 + 1944 * u
    x = m // 6 - 3; bar = (m + 9) // 10; b = m + 1
    z2 = lead0(b, x * x, m * m); z3 = lead0(b, x ** 3, m ** 3)
    hs, hc = hi_sq(m, x, u - 2), hi_cu(m, x, 6 + 12 * u)
    ly, lz = lo_y(m, x, 62 + 133 * u), lo_z(m, x, 36 + 72 * u)
    okh = hs == hc == 63 * u - 1 and u - 2 >= z2 + 1 and u - 2 <= bar - 3 and 6 + 12 * u <= bar - 4
    okl = ly == lz == 541 + 1143 * u and 62 + 133 * u <= bar - 1 and 36 + 72 * u <= bar - 1
    print('example j=%d u=%d high %d %d %s low %d %d %s' % (j, u, hs, hc, okh, ly, lz, okl), flush=True)

if __name__ == '__main__':
    if sys.argv[1] == 'example':
        for a in sys.argv[2:]:
            example(int(a))
    elif sys.argv[1] == 'scan':
        scan(int(sys.argv[2]), int(sys.argv[3]))
    elif sys.argv[1] == 'gap':
        for a in sys.argv[2:]:
            gap(int(a))
