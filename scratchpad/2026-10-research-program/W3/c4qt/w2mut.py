# Mutants for Lemma W0, Proposition W1, Proposition W2 (each must fail somewhere).
import random
from common import params
from w2 import W, C

rng = random.Random(5)
# W0 mutant: interval of length b^(L-1) instead of b^L.
bad = 0
for b in range(7, 120):
    L, s, e = params(b)
    U, B = b ** (s + e), b ** s
    for _ in range(40):
        x = rng.randrange(U // b, U); y = rng.choice([0, 1, rng.randrange(B)])
        D = (x * B + y) ** 3 - y ** 3
        rho = (y ** 3) % b ** L
        ok = (B * ((D // B) % b ** (2 * s + e)) + rho) % (b ** (L + s)) < b ** (L - 1)
        bad += ok != W(b, x, y)
print('W0 mutant (length b^(L-1)): failures %d' % bad)
# W1 mutant: b^(e+1) | x^3.
bad = 0
for b in range(7, 30):
    L, s, e = params(b)
    U = b ** (s + e)
    bad += sum(1 for x in range(U // b, U) if W(b, x, 0) != ((x ** 3) % b ** (e + 1) == 0))
print('W1 mutant (b^(e+1) | x^3): failures %d' % bad)
# W2 mutant: drop the size condition 3xB <= b^L - 2.
bad = 0
for b in range(12, 36):
    L, s, e = params(b)
    U, B = b ** (s + e), b ** s
    X = [x for x in range(U // b, U) if (x ** 3) % (b ** e) == 0 and (3 * x * x) % (b ** (s + e)) == 0]
    bad += sum(1 for x in X if not (W(b, x, 1) and not C(b, x, 1)))
print('W2 mutant (no size condition): failures %d' % bad)
