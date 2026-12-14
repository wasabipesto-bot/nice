#!/usr/bin/env python3
"""XII-8 quick statistics of the end-passing pairs (run1e6/pairs.txt): class conditions modulo g*m, primality of
M = m/g, the smallest admissible min(u, v)/m, and the exceptional configuration a + c = m.
python3 -I stats0.py pairs.txt"""
import sys, math, collections
def isprime(n):
    if n < 2: return False
    for p in (2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37):
        if n % p == 0: return n == p
    d, s = n - 1, 0
    while d % 2 == 0: d //= 2; s += 1
    for a in (2, 3, 5, 7, 11, 13, 17):
        x = pow(a, d, n)
        if x in (1, n - 1): continue
        for _ in range(s - 1):
            x = x * x % n
            if x == n - 1: break
        else: return False
    return True
def cen(v, mod):
    v %= mod
    return v - mod if 2 * v > mod else v
def cls(x, m):
    g = math.gcd(x * x, m)
    best = None
    for q in range(1, 2 * g):
        t = cen(q * x ** 3, g * m)
        if best is None or abs(t) < abs(best[1]): best = (q, t)
    return g, best[0], best[1]
tab = collections.Counter(); mn = collections.defaultdict(lambda: 9.0); mx = collections.defaultdict(float)
npr = 0; nexc = collections.Counter(); ntot = 0; other = collections.Counter(); sameM = collections.Counter()
for ln in open(sys.argv[1]):
    t = ln.split()
    if not t or t[0] != 'P': continue
    b, a, c, K, J = map(int, t[1:6]); m = b - 1; L = -(-b // 5); ntot += 1
    ga, qa, ta = cls(a, m); gc, qc, tc = cls(c, m)
    pr = (ga == gc) and isprime(m // ga)
    key = (ga, qa, abs(ta), gc, qc, abs(tc), 'Mprime' if pr else 'Mcomp')
    tab[key] += 1
    if pr:
        npr += 1; g = ga
        mn[g] = min(mn[g], (L - max(K, J)) / m); mx[g] = max(mx[g], max(K, J) / m)
        if a + c == m: nexc[g] += 1
        M = m // g
        if (a - c) % M == 0: sameM[g] += 1
print('pairs', ntot, ' with gcd(a^2,m) = gcd(c^2,m) = g and m/g prime:', npr)
for k, n in sorted(tab.items(), key=lambda kv: -kv[1])[:60]: print('%6d  a:(g,q,|tau mod gm|)=(%d,%d,%d)  c:(%d,%d,%d)  %s' % ((n,) + k))
print('classes listed', len(tab))
for g in sorted(mn): print('g=%d  M prime: min (L-max(K,J))/m = %.5f  max end/m = %.5f  pairs with a+c=m: %d  with c = a mod M: %d' % (g, mn[g], mx[g], nexc[g], sameM[g]))
