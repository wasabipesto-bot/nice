# Referee A, PR 54: exact low ends J(x) on real bases b = 9*2^i + 1 at small i (outside the claim).
# J(x) = largest l such that the 2l low digits (positions 0..l-1) of the b-adic expansions of x^2/m^2 and of
# -x^3/m^3 are pairwise distinct (the low v digits of n^2, n^3 for n = [a]^u[c]^v with c = x).
# Digit j of -R/Q (0 < R < Q, Q | m^3): floor(b*((b^(-j-1) R) mod Q)/Q), b^k = 1 + k m + C(k,2) m^2 mod m^3.
# x^2/m^2 = 1 + (-(m^2-x^2)/m^2): add 1 at digit 0 (no carry since digit 0 < m when x < m).
import sys
from math import gcd

def run(i, cap):
    m = 9 * 2**i; b = m + 1; M2 = m * m; M3 = M2 * m
    E = -((-888 * m) // 10000)
    bp = lambda k, Q: (1 + k * m + (k * (k - 1) // 2) * M2) % Q
    def dneg(R, Q, j):
        return b * ((bp(-j - 1, Q) * R) % Q) // Q
    longs = []; maxJ = 0
    for x in range(1, m):
        seen = set(); l = 0; R2 = M2 - x * x; R3 = x**3
        while l < cap:
            s = dneg(R2, M2, l) + (1 if l == 0 else 0)
            c = dneg(R3, M3, l)
            if s == c or s in seen or c in seen: break
            seen.add(s); seen.add(c); l += 1
        maxJ = max(maxJ, l)
        if l >= E: longs.append((x, l))
    return m, E, longs, maxJ

S = None
for i in [int(a) for a in sys.argv[1:]]:
    m, E, longs, maxJ = run(i, None or 10**9)
    print('i=%d m=%d E=%d: %d digits with J >= E; max J = %d' % (i, m, E, len(longs), maxJ))
    for x, l in longs[:40]:
        g = gcd(x * x % m, m); d = gcd(x**3, m)
        Z = x**3 // d
        info = 'x=%d J=%d g=%d d=%d x mod 3=%d x mod 4=%d l<=m/g+4:%s' % (x, l, g, d, x % 3, x % 4, l <= m // g + 4)
        if d == 9:
            # does qZ = +-t mod m with q in {1,3,5,7}, t in {3,9}?
            hits = [(q, t) for q in (1, 3, 5, 7) for t in (3, 9) for s in (1, -1) if (q * Z - s * t) % m == 0]
            info += ' Z mod m=%d (q,t) hits %s' % (Z % m, hits)
            if i >= 9:
                A = x // 3; info += ' 3A^3 mod 512=%d' % ((3 * A**3) % 512)
        print('  ', info)
