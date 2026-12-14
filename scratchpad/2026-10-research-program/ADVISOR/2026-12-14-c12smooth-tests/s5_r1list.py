"""s5: every smooth base of r1 (cut m/40) with an end >= m/40: factorisation of m, the part of m coprime to 6, max end/m,
and the class of the longest digit; plus the same for the scaling sample r3 restricted to m not of the form 2^i 3^j * (1,7,11)."""
import math, sys
from collections import defaultdict
def fac(n):
    f, d = {}, 2
    while d * d <= n:
        while n % d == 0: f[d] = f.get(d, 0) + 1; n //= d
        d += 1
    if n > 1: f[n] = f.get(n, 0) + 1
    return f
for fn in sys.argv[1:]:
    E = defaultdict(list)
    for ln in open(fn):
        p = ln.split()
        if p and p[0] == 'E': E[int(p[1])].append((int(p[4]), int(p[2]), p[3]))
    co = defaultdict(list)
    for b in sorted(E):
        m = b - 1; f = fac(m); r = m
        while r % 2 == 0: r //= 2
        while r % 3 == 0: r //= 3
        e, x, s = max(E[b]); g = math.gcd(x * x % m, m); t = pow(x, 3, m); t = t - m if t > m // 2 else t
        co[r].append((round(e / m, 4), b, g, t))
    print(fn, 'bases with an end >= cut:', len(E))
    for r in sorted(co): print('  6-free part', r, 'count', len(co[r]), 'max end/m', max(co[r])[0], 'examples (end/m, b, g, x^3 mod m):', sorted(co[r])[-3:])
