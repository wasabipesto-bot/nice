"""Round 12 design, test T9: the conclusion of nine-dyadic section 5 on real instances.

For every shape x = alpha*m + e (108 shapes), both sides, at one exponent i (argument; m = 9*2^i), walk the cube
positions of the text, k = kappa*m + k0 + 2*lam*R + j*lam*R, j = 0, 1, ..., floor(2*sqrt(m)/R) (kappa, k0 from
arc.json, the designer's table), and look for a square address a of the SAME end's window with

    digit m (phase m x k / m) = square m x eps a          (the Lean definitions of Lumen.Address, exact integers)

High side: eps = 1, a in [1, E-4], k in [2, E-5].  Low side: eps = -1, a in [3, E-2], k in [-E, -1].
E = ceil(.0888 m).  A hit is what `arc_hit` (V3) and `cube_end` (V4) assert to exist.  Output: one line per case
(the first j with a hit and the walk length), then the count of cases with a hit.
"""
import sys, json
from math import isqrt, gcd

i = int(sys.argv[2])
m = 9 * 2 ** i
b = m + 1
E = (111 * m + 1249) // 1250
R = 18432
rows = [r for r in json.load(open(sys.argv[1])) if r[4] == i % 6]
assert len(rows) == 216

def cube_digit(x3, k):
    # digit m (phase m x k / m), phase/m = x^3 (m^2 C(k,2) + m k + 1) / m^3
    num = (x3 * (m * m * (k * (k - 1) // 2) + m * k + 1)) % (m ** 3)
    return (b * num) // (m ** 3)

def square_digit(x2, eps, a):
    num = (x2 * (eps + m * a)) % (m * m)
    return (b * num) // (m * m)

hits = 0
out = open(sys.argv[3], 'w')
for (q, h, e, side, _, k16, k0, a0, c0, mv, p0, lo, hi) in rows:
    x = (h * abs(e) * m) // (3 * q) + e
    assert (h * abs(e) * m) % (3 * q) == 0 and 0 < x < m
    x2, x3 = x * x, x ** 3
    eps = side
    A = 1 if side == 1 else 3
    klo, khi = (2, E - 5) if side == 1 else (-E, -1)
    g = gcd(x2, m)
    N0 = m // g
    inv = pow((x2 // g) % N0, -1, N0)
    chi, clo = divmod((x2 * eps) % (m * m), m)
    J = (2 * isqrt(m)) // R
    kap = (k16 * m) // 16
    found = None
    for j in range(J + 1):
        k = kap + k0 + 2 * side * R + j * side * R
        if not (klo <= k <= khi):
            break
        D = cube_digit(x3, k)
        for u in (D, D - 1):
            if u < 0 or u >= m:
                continue
            carry = 1 if m * (u + clo) + clo >= m * m else 0
            if u + carry != D or (u - chi) % g:
                continue
            a = (((u - chi) // g) * inv) % N0
            a += ((A - a + N0 - 1) // N0) * N0
            if a <= A + E - 5:
                assert square_digit(x2, eps, a) == D
                found = (j, k, a)
                break
        if found:
            break
    hits += found is not None
    out.write('%s %s\n' % ((q, h, e, side, k16, k0), ('hit at j=%d of %d' % (found[0], J)) if found else 'NO HIT in %d steps' % J))
    out.flush()
out.write('cases %d hits %d\n' % (len(rows), hits))
out.close()
