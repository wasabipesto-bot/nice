#!/usr/bin/env python3
"""XII-8 statistics by cofactor: m = G*P, P the largest prime factor of m.
python3 -I stats1.py pairs.txt words.txt
For every end-passing pair and every word through the congruence: G, g = gcd(a^2, m) and gcd(c^2, m), the class
(q, tau mod g*m), whether G divides a^3, a^2 c, a c^2, c^3 (hypothesis H), v2(m), a + c = m."""
import sys, math, collections
def factor(n):
    f = {}; d = 2
    while d * d <= n:
        while n % d == 0: f[d] = f.get(d, 0) + 1; n //= d
        d += 1 if d == 2 else 2
    if n > 1: f[n] = f.get(n, 0) + 1
    return f
def cen(v, mod):
    v %= mod
    return v - mod if 2 * v > mod else v
def cls(x, m):
    g = math.gcd(x * x, m); best = None
    for q in range(1, 2 * g):
        t = cen(q * x ** 3, g * m)
        if best is None or abs(t) < abs(best[1]): best = (q, t)
    return g, best[0], abs(best[1])
def row(b, a, c):
    m = b - 1; f = factor(m); P = max(f); G = m // P
    H = all(z % G == 0 for z in (a ** 3, a * a * c, a * c * c, c ** 3))
    v2 = f.get(2, 0)
    return (G, cls(a, m), cls(c, m), 'H' if H else 'noH', 'v2=%d' % v2, 'P^2|m' if f[P] > 1 else ''), (a + c == m), P
for fn, tag in ((sys.argv[1], 'P'), (sys.argv[2], 'W')):
    tab = collections.Counter(); exc = collections.Counter(); minP = {}; seen = set()
    for ln in open(fn):
        t = ln.split()
        if not t or t[0] != tag: continue
        b, a, c = int(t[1]), int(t[2]), int(t[3])
        if tag == 'W' and (b, a, c) in seen: pass
        seen.add((b, a, c))
        k, e, P = row(b, a, c); tab[k] += 1; exc[k] += e; minP[k] = min(minP.get(k, 10 ** 9), P)
    print('==== %s: %d lines, %d distinct (b, a, c)' % (fn, sum(tab.values()), len(seen)))
    byG = collections.Counter()
    for k, n in tab.items(): byG[k[0]] += n
    print('by cofactor G:', sorted(byG.items(), key=lambda kv: -kv[1]))
    for k, n in sorted(tab.items(), key=lambda kv: (-kv[1])):
        print('%6d  G=%-4d a:(g,q,|tau|)=%s c:%s %s %s %s  a+c=m: %d  min P: %d' % (n, k[0], k[1], k[2], k[3], k[4], k[5], exc[k], minP[k]))
