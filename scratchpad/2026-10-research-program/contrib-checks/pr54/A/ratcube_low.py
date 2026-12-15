# Referee A, PR 54: direct test of the section 5 conclusion at the LOW end for the 108 rational-cube shapes, on real
# m = 9*2^i (i = 57, 58, 59). From the digit definitions only: low digit j of -R/Q is floor(b*((b^(-j-1) R) mod Q)/Q),
# b^k = 1 + k m + C(k,2) m^2 mod m^3. Square digits: x^2/m^2 = 1 + (-(m^2-x^2)/m^2) (+1 at digit 0).
# For random cube positions k in [0, E) solve for a square position p with equal digit; verify directly.
import random, sys
sys.path.insert(0, '.')
from shapes import shapes
random.seed(54)
def test(i, tries=4000):
    m = 9 * 2**i; b = m + 1; M2 = m * m; M3 = M2 * m
    E = -((-888 * m) // 10000)
    bp = lambda k, Q: (1 + k * m + (k * (k - 1) // 2) * M2) % Q
    dneg = lambda R, Q, j: b * ((bp(-j - 1, Q) * R) % Q) // Q
    fails = []; tot = 0
    for (x, e, q, h, s) in sorted(shapes(m)):
        R2 = M2 - x * x; R3 = x**3; a2, r2 = divmod(R2, m)
        from math import gcd
        g = gcd(r2, m); mg = m // g; inv = pow(r2 // g, -1, mg)
        sq = lambda p: dneg(R2, M2, p) + (1 if p == 0 else 0)
        found = None
        for n in range(tries):
            k = random.randrange(0, E)
            c = dneg(R3, M3, k)
            for N in (c, c - 1):
                # alpha2 - (p+1) r2 = N mod m  ->  (p+1) r2 = alpha2 - N mod m
                rhs = (a2 - N) % m
                if rhs % g: continue
                p1 = ((rhs // g) * inv) % mg
                for p in range(p1 - 1, E, mg):
                    if p < 0: continue
                    if sq(p) == c: found = (k, p, n + 1); break
                if found: break
            if found: break
        tot += 1
        if not found: fails.append(x)
        else: res.append((i, x, e, q, s) + found)
    return tot, fails
res = []
for i in (57, 58, 59):
    tot, fails = test(i)
    tries = [r[-1] for r in res if r[0] == i]
    print('i=%d: %d shapes tested at the low end, %d without a square-cube collision in %d random cube positions; tries needed: max %d, mean %.1f' % (i, tot, len(fails), 4000, max(tries), sum(tries) / len(tries)))
    if fails: print('   no collision found for', fails)
