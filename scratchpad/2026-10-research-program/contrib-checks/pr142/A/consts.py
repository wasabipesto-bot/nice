#!/usr/bin/env python3
"""Referee A, PR 142: exact recomputation of every constant of unit-pairs (own code, standard library only).

Notation (Lean): T = scale m = 2m^3; phase(m,X,k) = X(m^2 k(k-1) + 2mk + 2); raw = (m+1)phase;
digit = (raw // T) mod (m+1); drift = 4(m+1) m l D v; W = uH^2; J = (m+W)//(2W);
Range H u: 65 <= H and ((u = 1 and H <= 231) or (u = 8 and H <= 159)).
"""
from fractions import Fraction as F
import random, sys

M0 = 16_000_000
pairs = [(1, H) for H in range(65, 232)] + [(8, H) for H in range(65, 160)]

# 1. W bounds: 65H <= W <= 202248
Ws = [u * H * H for u, H in pairs]
assert all(65 * H <= u * H * H for u, H in pairs)
print("W max", max(Ws), "at", [p for p in pairs if p[0] * p[1] ** 2 == max(Ws)], "W min", min(Ws))
assert max(Ws) == 202248

# 2. drift bound -154T <= 625 drift <= 154T with 65D <= m, |lv| <= 8:
#    625*4(m+1)m*8D <= 625*32(m+1)m*(m/65)  vs 154*2m^3  <=>  20000(m+1) <= 20020 m  <=> m >= 1000
print("drift: 625*32/65 =", F(625 * 32, 65), " 154*2 =", 308, " need (m+1)/m <=", F(308 * 65, 625 * 32))
mmin_drift = next(m for m in range(1, 10**4) if 20000 * (m + 1) <= 20020 * m)
print("drift bound holds from m =", mmin_drift)
# actual drift ratio |drift|/T = 2(m+1)u/(mH) at m = M0
dr = {(u, H): F(2 * (M0 + 1) * u, M0 * H) for u, H in pairs}
print("max actual drift/T at m=16e6:", float(max(dr.values())), max(dr, key=dr.get), " bound 154/625 =", float(F(154, 625)))

# 3. placement: 493m <= 1000 W J <= 507m.  W J in ((m-W)/2, (m+W)/2]; suffices 500 W <= 7 m
mmin_place = -(-500 * max(Ws) // 7)
print("placement generic bound holds from m =", mmin_place, "(W = 202248)")
assert mmin_place <= M0
# exact check over a full period of m mod 2W starting at M0 (worst m is the smallest), and at large m
worst = {}
for u, H in pairs:
    W = u * H * H
    lo = (1, 0); hi = (0, 1)  # (num, den) with num/den = WJ/m; lo starts at +inf, hi at 0
    for m in range(M0, M0 + 2 * W):
        J = (m + W) // (2 * W)
        n = W * J
        if n * lo[1] < lo[0] * m: lo = (n, m)
        if n * hi[1] > hi[0] * m: hi = (n, m)
        assert 493 * m <= 1000 * n <= 507 * m, (u, H, m)
        assert 100 * J * H <= m
    worst[(u, H)] = (F(*lo), F(*hi))
glo = min(worst.values(), key=lambda t: t[0])[0]
ghi = max(worst.values(), key=lambda t: t[1])[1]
print("WJ/m over one period from 16e6: min", float(glo), "max", float(ghi), " bounds .493 .507")

# 4. positions: q = k + (J+1)H + 2D with k <= H+1, D = m/H; need 10(q+5) <= m, p = k + nH >= 2
#    generic: 10JH <= m/10, 20D <= 20m/65, 10(2H+6) <= 4680  => m >= 4680*130/77
print("positions generic bound from m =", -(-4680 * 130 // 77))
mx = F(0)
for u, H in pairs:
    W = u * H * H
    for m in (M0, M0 + 1, 10**9, 10**21 + 7):
        J = (m + W) // (2 * W)
        D = F(m, H)
        q = (H + 1) + (J + 1) * H + 2 * D
        assert 10 * (q + 5) <= m
        mx = max(mx, F(10 * (q + 5), m))
print("max 10(q+5)/m over checks:", float(mx))

# 5. margin of the rectangle: |w| >= 0.493T (halfTurn: 2465T <= 5000|w|) vs failures |w| <= 2*(154/625)T = 2464/5000 T
print("rectangle: 2*154/625 =", F(308, 625), "=", F(2464, 5000), " vs 493/1000 =", F(2465, 5000),
      " margin", F(2465 - 2464, 5000), "T")
# actual combined margin at m = M0 per (u,H): distance lower bound (min WJ/m over period) - 2*actual drift ratio
marg = {p: worst[p][0] - 2 * dr[p] for p in pairs}
# also the upper side: distance of P from T is 1 - WJ/m
marg2 = {p: (1 - worst[p][1]) - 2 * dr[p] for p in pairs}
b = min(marg, key=marg.get); b2 = min(marg2, key=marg2.get)
print("actual margin (lower side) min", float(marg[b]), "at (u,H) =", b, "; upper side min", float(marg2[b2]), "at", b2)
for p in [(8, 65), (8, 159), (1, 65), (1, 231)]:
    print("  ", p, "W", p[0] * p[1] ** 2, "min WJ/m", float(worst[p][0]), "2*drift", float(2 * dr[p]), "margin", float(marg[p]))

# 6. identities (random big integers): pair shift and mixed second difference
def phase(m, X, k): return X * (m * m * k * (k - 1) + 2 * m * k + 2)
def raw(m, X, k): return (m + 1) * phase(m, X, k)
rnd = random.Random(142)
for _ in range(2000):
    D = rnd.randrange(1, 10**6); H = rnd.randrange(1, 10**4) | 1; m = D * H
    A = rnd.randrange(-10**12, 10**12); v = rnd.choice([1, -1, 8, -8, rnd.randrange(-50, 50)])
    X = m * A + v; l = rnd.choice([1, -1]); T = 2 * m**3
    # k with H | X(l(2k+2D)-1) + 2A (any k: test the identity whenever the congruence holds)
    k = rnd.randrange(-10**6, 10**6)
    c = X * (l * (2 * k + 2 * D) - 1) + 2 * A
    if c % H == 0:
        diff = raw(m, X, l * (k + 2 * D)) - raw(m, X, l * k) - 4 * (m + 1) * m * l * D * v
        assert diff % ((m + 1) * T) == 0
    J = rnd.randrange(0, 10**6)
    lhs = raw(m, X, l * (k + (J + 1) * H)) - raw(m, X, l * (k + J * H)) - raw(m, X, l * (k + H)) + raw(m, X, l * k)
    assert lhs == 2 * m * m * v * J * H * H + T * ((X + A) * J * H * H)
# pair identity with the congruence forced: solve for k (H odd, gcd(X,H)=1)
from math import gcd
cnt = 0
while cnt < 2000:
    D = rnd.randrange(1, 10**5); H = rnd.randrange(3, 10**3) | 1; m = D * H
    A = rnd.randrange(-10**9, 10**9); v = rnd.choice([1, -1, 8, -8]); X = m * A + v; l = rnd.choice([1, -1])
    if gcd(X, H) != 1: continue
    # X(l(2k+2D)-1)+2A = 2Xl k + (X(2lD-1)+2A) == 0 mod H
    k0 = (-(X * (2 * l * D - 1) + 2 * A) * pow(2 * X * l, -1, H)) % H
    k = 2 + (k0 - 2) % H
    assert 2 <= k <= H + 1
    for n in (0, 1, 7, 1000):
        t = k + n * H
        assert (X * (l * (2 * t + 2 * D) - 1) + 2 * A) % H == 0
        diff = raw(m, X, l * (t + 2 * D)) - raw(m, X, l * t) - 4 * (m + 1) * m * l * D * v
        assert diff % ((m + 1) * 2 * m**3) == 0
    cnt += 1
print("identities: pair shift and mixed second difference OK on random data")

# 7. H | c = x^2+xZ+Z^2 and H odd, for small m (all m, x, Z = +-1, +-2 with m | x^3 - Z^3, gcd(x,m)=1)
bad = 0; tested = 0
for m in range(2, 3000):
    for x in range(1, m):
        if gcd(x, m) != 1: continue
        for Z in (1, -1, 2, -2):
            if (x**3 - Z**3) % m: continue
            H = m // gcd(m, x - Z); c = x * x + x * Z + Z * Z
            tested += 1
            if c % H or H % 2 == 0: bad += 1
print("factor lemma (H | c, H odd) on m < 3000:", tested, "cases, failures", bad)
# which H in the ranges are realisable (H | x^2+xZ+Z^2 with x a unit root): primes 3 (once) and p = 1 mod 3
def realisable(H, Z):
    return any((x * x + x * Z + Z * Z) % H == 0 and gcd(x, H) == 1 for x in range(H))
r1 = [H for H in range(65, 232) if realisable(H, 1)]
r2 = [H for H in range(65, 160) if realisable(H, 2)]
print("realisable H, |Z|=1, 65..231:", len(r1), "smallest", r1[:5])
print("realisable H, |Z|=2, 65..159:", len(r2), "smallest", r2[:5])
mr = {p: marg[p] for p in pairs if (p[0] == 1 and p[1] in r1) or (p[0] == 8 and p[1] in r2)}
b3 = min(mr, key=mr.get)
print("binding realisable (u,H):", b3, "margin", float(mr[b3]))
