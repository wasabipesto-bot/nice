# Referee A, PR 54: control for ratcube_low.py: the same random collision search on x = m-3 (a genuine long low
# end at every small i tested, J = 2^(i+1) - 2) and on x = m-1 (a rational-cube shape) at i = 58.
import random
random.seed(7)
from math import gcd
i = 58; m = 9 * 2**i; b = m + 1; M2 = m * m; M3 = M2 * m; E = -((-888 * m) // 10000)
bp = lambda k, Q: (1 + k * m + (k * (k - 1) // 2) * M2) % Q
dneg = lambda R, Q, j: b * ((bp(-j - 1, Q) * R) % Q) // Q
for x in (m - 3, m - 1):
    R2 = M2 - x * x; R3 = x**3; a2, r2 = divmod(R2, m); g = gcd(r2, m); mg = m // g; inv = pow(r2 // g, -1, mg)
    hits = 0
    for n in range(4000):
        k = random.randrange(0, E); c = dneg(R3, M3, k)
        for N in (c, c - 1):
            rhs = (a2 - N) % m
            if rhs % g: continue
            p1 = ((rhs // g) * inv) % mg
            for p in range(max(p1 - 1, 0), E, mg):
                if dneg(R2, M2, p) + (p == 0) == c: hits += 1
    print('x = m-%d: g=%d, collisions in 4000 random cube positions: %d' % (m - x, g, hits))
