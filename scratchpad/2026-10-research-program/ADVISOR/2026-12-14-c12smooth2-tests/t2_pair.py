"""t2: turn-3 (a) regression: compatible Pareto frontier of curvature numerators for a = 66, a' = 132 at m = 9,000,024,
computed by brute force over unit digits' X mod lcm(r, r') (cube test by enumeration), and by the answer's rule (36)."""
from math import gcd
m = 9000024
def data(a):
    M = m // a; c = gcd(a, M); return a // c, M // c   # r, w
r1, w1 = data(66); r2, w2 = data(132)
dist = lambda z, r: min(z % r, (-z) % r)
# brute force: X = x^3 for x a unit mod lcm(r1, r2) (units of m restricted: x prime to every prime of m)
Lc = r1 * r2 // gcd(r1, r2)
primes = [2, 3, 11, 73, 467]
pairs = set()
for x in range(1, Lc * 6):
    if any(x % p == 0 for p in primes): continue
    X = x ** 3
    pairs.add((dist(X * w1, r1), dist(X * w2, r2)))
front = sorted(p for p in pairs if not any((q[0] <= p[0] and q[1] <= p[1] and q != p) for q in pairs))
print('r, w:', (r1, w1), (r2, w2), 'compatible pairs', len(pairs), 'Pareto frontier', front)
