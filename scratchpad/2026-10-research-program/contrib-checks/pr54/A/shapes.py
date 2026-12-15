# Referee A, PR 54: the 108 rational-cube digit shapes of section 5 vs brute force on real m (own code).
from fractions import Fraction as Fr
def shapes(m):
    out = set()
    for e, qs in ((1, (1, 4)), (2, (4, 8, 16, 32))):
        for q in qs:
            for h in range(0, 3 * q // 1 + 1):
                a = Fr(h * e, 3 * q)
                if a > 1: continue
                if q > 1 and h % 2 == 0: continue
                for s in (1, -1):
                    x = a * m + s * e
                    assert x.denominator == 1
                    if 0 < x < m: out.add((int(x), e, q, h, s))
    return out
for i in (20, 21, 24):
    m = 9 * 2**i
    sh = shapes(m); xs = {t[0] for t in sh}
    print('i=%d: %d shapes, %d distinct digits' % (i, len(sh), len(xs)))
    brute = set()
    # x = y: y odd, prime to 3, y^3 = +-1 mod m/q, q in {1, 4}; x = 2y: q in {4, 8, 16, 32}
    for (mult, qs) in ((1, (1, 4)), (2, (4, 8, 16, 32))):
        for q in qs:
            Mq = m // q
            # solutions of y^3 = eps mod Mq are y = eps mod Mq/3; enumerate by brute force over y residues mod m/q... use the
            # direct test on every candidate y in range (cheap filter: y = +-1 mod 2^(i-v2 q))
            step = 2**(i - (q.bit_length() - 1))
            for base in (1, step - 1):
                for y in range(base, m // mult + 1, step):
                    if y % 2 == 0 or y % 3 == 0: continue
                    if pow(y, 3, Mq) in (1, Mq - 1):
                        x = mult * y
                        if 0 < x < m: brute.add(x)
    print('  brute-force digits:', len(brute), ' equal to shapes:', brute == xs)
from math import gcd
xs = {t[0] for t in shapes(m)}  # m, brute from the last loop pass (i = 24)
extra = sorted(brute - xs)
for x in extra:
    d = gcd(x**3, m); Z = x**3 // d
    # reduced pair: smallest q > 0 with q Z = +-q mod m (i.e. the ratio t/q = +-1), q | 32
    red = [q for q in (1, 2, 4, 8, 16, 32) if (q * Z - q) % m == 0 or (q * Z + q) % m == 0]
    c = round(Fr(x, m) * 96); print('extra x = (%s)m %+d, d=%d, smallest q with qZ = +-q mod m: %s' % (Fr(c, 96), x - c * m // 96, d, red[0]))
