"""Test 3 of turn 2: the advisor's lookup test on the open configuration (end starts in a compatible strip of h-width
w1 in [0.032, 0.138] moving toward the free arc).  For each such digit-end of K3.out: for cube positions k of the
initial strip in order, compute the unique square position p = r^(-1)(Q(k)+n) mod M (n with -1 < h(k)-3n < 1), lift it
into the square window of the end (positions 1..0.39M, position 0 excluded), test 0 <= y + (b/m)(h-3n) < 1, and verify
every success by the digit definitions.  Prediction: k_lookup < 500 for nearly all, all < 4096; 0.39*w1*k_lookup O(1)."""
import math
from fractions import Fraction as Fr

def cube_digit(b, X, k):
    m = b - 1
    F = Fr(X * k * (k - 1), 2) + Fr(X * k, m) + Fr(X, m * m)
    return int(b * ((F / m) % 1))

def square_digit(b, thS, r, p):
    m = b - 1
    return int(Fr(b, m) * (thS + 3 * r * p)) % b

rows = []
for line in open('K3.out'):
    f = line.split()
    if f[0] != 'R' or f[8] == 'lead0': continue
    side, b, M, x, t, E = f[1], int(f[2]), int(f[3]), int(f[4]), int(f[5]), int(f[6])
    m = b - 1
    if m < 1e5: continue
    X = x ** 3
    if side == 'J':
        a0, beta = divmod(m * m - x * x, m); thS = Fr(a0) + Fr(beta, m)
        d0 = (Fr(-X, m) + Fr(X, m * m) - thS) % 3; v = -9 * t
    else:
        q, s = divmod(x * x, m); thS = Fr(q) + Fr(s, m)
        d0 = (Fr(X, m * m) - thS) % 3; v = 9 * t
    if 1 <= d0 <= 2: continue
    w1 = float(((1 - d0) % 3) if v > 0 else ((d0 - 2) % 3))
    if 0.032 <= w1 <= 0.138:
        rows.append((side, b, M, x, t, E, w1, thS))

print(f"open-configuration digit-ends: {len(rows)}")
res = []
for side, b, M, x, t, E, w1, thS in rows:
    m = b - 1; X = x ** 3; P = (X - 9 * t) // m; r = (x * x % m) // 3
    assert pow(r, 3, M) == 3
    ri = pow(r, -1, M); eta = Fr(b, m) * thS
    Wn = int(0.39 * M)
    plo, phi = (2, Wn + 1) if side == 'J' else (1, Wn - 1)     # low: p = j'+1, j' >= 1; high: p = j-1, j >= 2
    found = None
    for step in range(0, 4096):
        k = -step - 1 if side == 'J' else step
        h = Fr(9 * t * k, m) + Fr(X, m * m) - thS
        n = math.floor(h / 3 + Fr(1, 2))
        if not (-1 < h - 3 * n < 1): continue
        Q = ((X // 3) * k * (k - 1) // 2 + (P // 3) * k) % M
        p = ri * ((Q + n) % M) % M
        if not (plo <= p <= phi):
            continue
        y = (eta + Fr(r * p, M)) % 1
        val = y + Fr(b, m) * (h - 3 * n)
        if 0 <= val < 1:
            ok = cube_digit(b, X, k) == square_digit(b, thS, r, p)
            found = (step, p, ok)
            break
    res.append((side, b, M, x, w1, E, found))
    st = found[0] if found else None
    print(f"{side} b={b} M={M} x={x} w1={w1:.3f} measured end={E} lookup: step={st} p={found[1] if found else None} "
          f"verified={found[2] if found else None} 0.39*w1*step={0.39 * w1 * st if found else float('nan'):.2f}")
steps = sorted(r[6][0] for r in res if r[6])
print(f"found {len(steps)} of {len(res)}; all verified: {all(r[6][2] for r in res if r[6])}; "
      f"step min {steps[0]} median {steps[len(steps)//2]} max {steps[-1]}; >= 500: {sum(1 for s in steps if s >= 500)}")
