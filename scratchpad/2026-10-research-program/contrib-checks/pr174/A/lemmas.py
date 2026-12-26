"""PR 174 referee A: exact tests of the finite lemmas of NOTES §2, §3, §5-§7 (own code, standard library)."""
from fractions import Fraction as F
from math import gcd, isqrt
from itertools import combinations
import random

def primes_of(n):
    ps, p = [], 2
    while p * p <= n:
        if n % p == 0:
            ps.append(p)
            while n % p == 0: n //= p
        p += 1
    if n > 1: ps.append(n)
    return ps

def window(b, B, y, x): return ((x * B + y) ** 3 // (b * B * B)) % B

fails = []
# T1: x^2 + beta x = gamma mod p^e has at most 2 p^(e/2) roots (NOTES §3, "For clarity ...")
worst = 0
for p, emax in ((2, 11), (3, 7), (5, 5), (7, 4), (11, 3)):
    for e in range(1, emax + 1):
        q = p ** e
        for beta in range(q):
            h = {}
            for x in range(q):
                v = (x * x + beta * x) % q
                h[v] = h.get(v, 0) + 1
            mx = max(h.values())
            if mx * mx > 4 * q: fails.append(("T1", p, e, beta, mx))
            worst = max(worst, mx / (2 * q ** 0.5))
print("T1 unit quadratic roots: max ratio to 2p^(e/2) =", round(worst, 4))

def omega(n): return len(primes_of(n)) if n > 1 else 0

# T2: §2 one-column profile count and the two-column counts
def part_outside(b, t):
    o = b
    while gcd(o, t) > 1: o //= gcd(o, t)
    return o

def col(b, B, y):
    g = gcd(y, B); return y // g, B // g    # u, t with y/B = u/t (y = 0: u = 0, t = 1)

def test2(b, s):
    B = b ** s; w = omega(b); worst1 = worst2 = 0
    info = {}
    for y in range(B):
        u, t = col(b, B, y); N = b * t * t; out = part_outside(b, t)
        cls = {}
        for x in range(N):
            c = (t * x + u) ** 3; J = t * t * x ** 3 + 3 * t * u * x * x + 3 * u * u * x
            assert c == u ** 3 + t * J
            d = gcd(out, c)
            cls.setdefault((d, J % N), 0); cls[(d, J % N)] += 1
        for (d, J), k in cls.items():
            if k ** 3 > 27 ** w * d * d: fails.append(("T2a", b, s, y, d, k))
        # count of prefixes with one digit and one profile d <= L
        L = F(b * t * t, B)
        prof = {}
        for x in range(B, b * B):
            d = gcd(out, (t * x + u) ** 3)
            key = (window(b, B, y, x), d); prof[key] = prof.get(key, 0) + 1
        info[y] = (u, t, out, L)
        for (dig, d), k in prof.items():
            if d <= L:
                bound = 2 * 3 ** w * (b + F(b * t * t, B))
                if k > bound: fails.append(("T2b", b, s, y, d, k))
                worst1 = max(worst1, k / bound)
    for y1, y2 in combinations(range(B), 2):
        (u1, t1, o1, L1), (u2, t2, o2, L2) = info[y1], info[y2]
        T = t1 * t2 // gcd(t1, t2)
        cnt = {}
        for x in range(B, b * B):
            d1 = gcd(o1, (t1 * x + u1) ** 3); d2 = gcd(o2, (t2 * x + u2) ** 3)
            if d1 > L1 and d2 > L2:
                key = (window(b, B, y1, x), window(b, B, y2, x), d1, d2); cnt[key] = cnt.get(key, 0) + 1
        bound = 3 ** w * (min(T * T, b ** (2 / 3)) + B)
        for k in cnt.values():
            if k > bound: fails.append(("T2c", b, s, y1, y2, k))
            worst2 = max(worst2, k / bound)
    return worst1, worst2

for b, s in [(b, 1) for b in range(2, 41)] + [(b, 2) for b in range(2, 8)] + [(2, 3), (3, 3)]:
    w1, w2 = test2(b, s)
    if b in (12, 30, 36, 40, 7) or s > 1: print("T2", b, s, "max/bound one-col", round(float(w1), 4), "pair", round(float(w2), 4))

# T3: §3 several digits: per target mod QD at most 2^omega(Q) sqrt(Q) classes; T | 6ADQ/gcd(Q,b)
for b, s in [(b, 1) for b in range(2, 31)] + [(b, 2) for b in range(2, 9)]:
    B = b ** s
    for y, z in combinations(range(B), 2):
        d = z - y; g = gcd(3 * d, b * B); A, Q = 3 * d // g, b * B // g
        g2 = gcd(A * (y + z), B); K0, D = A * (y + z) // g2, B // g2
        T = col(b, B, y)[1] * col(b, B, z)[1] // gcd(col(b, B, y)[1], col(b, B, z)[1])
        if (6 * A * D * Q // gcd(Q, b)) % T: fails.append(("T3T", b, s, y, z))
        if Q * D > 40000: continue
        h = {}
        for x in range(Q * D):
            v = (A * D * x * x + K0 * x) % (Q * D); h[v] = h.get(v, 0) + 1
        if max(h.values()) ** 2 > 4 ** omega(Q) * Q: fails.append(("T3c", b, s, y, z))
print("T3 done")

# T4: (4), theta_y (§7) and the §6 slope, exact rationals
random.seed(174)
for _ in range(3000):
    b = random.randint(2, 60); y = random.randrange(b); r = random.randrange(b); k = random.randint(1, b - 1)
    P = lambda x, yy: F(x * b + yy, b) ** 3 / b
    th = F(3 * (2 * r * b * y + y * y), b * b)
    if (P(r + b * k, y) - P(r, y) - k * th).denominator != 1: fails.append(("T4theta", b, y, r, k))
    u, t = col(b, b, y); j = random.randint(1, b - 1); x0 = r + b * random.randint(0, b)
    inc = P(x0 + b * j, y) - P(x0, y)
    if (inc - F(3 * j * u * (2 * r * t + u), t * t)).denominator != 1: fails.append(("T4step", b, y, r, j))
    d = random.randint(1, b * b); xs = random.randint(b, b * b); x1 = random.randint(b, b * b)
    I = lambda x, yy: P(x + d, yy) - P(x, yy)
    diff = [I(x1, yy) - I(xs, yy) - F(6 * d * (x1 - xs), b * b) * yy for yy in (0, 1, b - 1)]
    if len(set(diff)) != 1: fails.append(("T4slope", b, d))
print("T4 done")
print("FAILS", len(fails), fails[:20])
