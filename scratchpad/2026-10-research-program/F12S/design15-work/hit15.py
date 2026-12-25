"""Round 15 design, test T9: the conclusion of three-dyadic section 7.1 on real instances (V3 `arc_hit41`, V4).

For each of the 16 shapes x = alpha*m + e, both sides, at one exponent i (argument 2; m = 3*2^i), walk the cube
positions of the text, k = k0 + 2*lam*R + j*lam*R, j = 0, 1, ..., floor(2*sqrt(m)/R) (k0 from arc15.json, the
designer's table; kappa = 0), and look for a square address a of the SAME end's window with

    digit m (phase m x k / m) = square m x eps a          (the Lean definitions of Lumen.Address, exact integers)

High side: eps = 1, a in [1, E-4], k in [2, E-5].  Low side: eps = -1, a in [3, E-2], k in [-E, -1].
E = ceil(.084 m).  A hit is what `arc_hit41` (V3) and `cube_end41` (V4) assert to exist.
"""
import sys, json
from math import isqrt, gcd
i = int(sys.argv[2]); m = 3 * 2 ** i; b = m + 1
E = (84 * m + 999) // 1000
R = 512
rows = json.load(open(sys.argv[1])); assert len(rows) == 32
def cube_digit(x3, k):
    num = (x3 * (m * m * (k * (k - 1) // 2) + m * k + 1)) % (m ** 3)
    return (b * num) // (m ** 3)
def square_digit(x2, eps, a):
    num = (x2 * (eps + m * a)) % (m * m)
    return (b * num) // (m * m)
hits = 0; worst = 0
for (q, h, e, side, k16, k0, a0, c0, mv, p0, lo, hi) in rows:
    x = (h * abs(e) * m) // q + e
    assert (h * abs(e) * m) % q == 0 and 0 < x < m
    x2, x3 = x * x, x ** 3
    eps = side; A = 1 if side == 1 else 3
    klo, khi = (2, E - 5) if side == 1 else (-E, -1)
    g = gcd(x2, m); N0 = m // g
    inv = pow((x2 // g) % N0, -1, N0)
    chi, clo = divmod((x2 * eps) % (m * m), m)
    J = (2 * isqrt(m)) // R
    found = None
    for j in range(J + 1):
        k = k0 + 2 * side * R + j * side * R
        if not (klo <= k <= khi): break
        D = cube_digit(x3, k)
        for u in (D, D - 1):
            if u < 0 or u >= m: continue
            carry = 1 if m * (u + clo) + clo >= m * m else 0
            if u + carry != D or (u - chi) % g: continue
            a = (((u - chi) // g) * inv) % N0
            a += ((A - a + N0 - 1) // N0) * N0
            if a <= A + E - 5:
                assert square_digit(x2, eps, a) == D
                found = (j, k, a); break
        if found: break
    hits += found is not None
    if found: worst = max(worst, found[0] / max(J, 1))
    if len(sys.argv) > 3:
        print((q, h, e, side, k0), ('hit at j=%d of %d' % (found[0], J)) if found else 'NO HIT in %d steps' % J, flush=True)
print('i', i, 'cases', len(rows), 'hits', hits, 'largest j/J of a hit %.3f' % worst, 'J', (2 * isqrt(m)) // R)
