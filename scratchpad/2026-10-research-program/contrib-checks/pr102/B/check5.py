# Referee B, PR 102: exact check of the §5 identities (PROOF.md lines 296-321) on real digits of the family
# m = hN, x = z + aN, with the actual inverse R of Y = x^2/4 modulo m/4, in exact rational arithmetic.
import random, sys
from fractions import Fraction as Fr
from math import gcd, comb
rng = random.Random(5)
fails = 0; tested = 0; maxdev = [Fr(0), Fr(0)]
for trial in range(4000):
    h, Q = rng.choice([(3, 3), (9, 3), (4, 4)])
    N = rng.randrange(16_000_000 // h + 1, (10**9 - 1) // h)
    m = h * N
    if m % 5 == 0 or m % 4 == 2: continue
    a = rng.randrange(1, h)
    if gcd(a, h) != 1: continue
    z = rng.choice([2, -2])
    x = z + a * N
    if gcd(m, x * x) != 4: continue
    X = x ** 3
    if (Q * X - 4 * Q * z) % (4 * m): continue
    A = (Q * X - 4 * Q * z) // (4 * m)
    if gcd(Q, A) != 1: continue
    c = 2 * z * a + a * a * N; psi = 3 * z * a * a + a ** 3 * N; Ep = 12 * a + N * psi
    assert x * x == 4 + c * N and X == z ** 3 + Ep * N
    assert A * 4 * h == Q * Ep
    Y = x * x // 4; Mg = m // 4
    if gcd(Y, Mg) != 1: continue
    R = pow(Y, -1, Mg)
    if (4 * R - 4) % N: print("B not integral", m, x); fails += 1; continue
    B = (4 * R - 4) // N
    assert (B * Y + c) % h == 0
    lam = Fr(1, m)
    for eps in (1, -1):
        for j in (2, 3, rng.randrange(2, 50001)):
            k = eps * j; K = comb(k, 2) if k >= 0 else k * (k - 1) // 2
            F = X * (K + Fr(k, m) + Fr(1, m * m))
            A0 = F - eps * Fr(x * x, m)
            P = h * Ep * k + psi - eps * c * h
            v = ((P + 2 * h * h) % (4 * h * h)) - 2 * h * h
            Jn = Fr(X, 4) * K + Fr(P - v, 4 * h * h)
            if Jn.denominator != 1: print("J not integer", m, x, k); fails += 1; continue
            Jv = int(Jn)
            V = h * h * Ep * K + h * psi * k + a ** 3 + eps * c * h * h
            Ap = V - eps * (c * h * h + a * a * h) + B * Jv * h * h
            l = A0 - 4 * Jv
            sig = (z ** 3 * k + Fr(12 * a, h) - 4 * eps) * lam + z ** 3 * lam ** 2
            dl = (z ** 3 * K + Fr(12 * a * k, h) + Fr(3 * z * a * a, h * h) + 4 * eps) * lam + (z ** 3 * k + Fr(12 * a, h)) * lam ** 2 + z ** 3 * lam ** 3
            ok1 = (l == Fr(v, h * h) + sig)
            ok2 = (F / m + eps * Fr(x * x, m) == Fr(V, h ** 3) + dl)
            ok3 = (Fr(4 * R * Jv, m) == Fr(Ap, h ** 3) + dl - eps * (4 + Fr(2 * z * a, h) + 4 * lam) * lam - l * lam)
            # bounds of line 319
            b1 = abs(dl - z ** 3 * K * lam) <= Fr(12 * j + 12, 16_000_000)
            b2 = abs(sig) <= Fr(8 * j + 18, 16_000_000)
            tested += 1
            if not (ok1 and ok2 and ok3 and b1 and b2):
                fails += 1
                if fails < 10: print("FAIL", h, Q, m, x, eps, j, ok1, ok2, ok3, b1, b2)
print("tested", tested, "fails", fails)
