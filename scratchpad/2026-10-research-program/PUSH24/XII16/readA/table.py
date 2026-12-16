#!/usr/bin/env python3
"""Reading A, XII-16: independent re-implementation of the case analysis of Theorem L / L+ / L' (and Prop M).
For synthetic m >= 2e17 with known factorisation, every one of the 15 classes admissible at m (by v_p(g)), and every
parity of A allowed by gcd(Q, A) = 1: is there ANY divisor D and ANY case of Theorem B' (my implementation, lawb.py)
giving floor(B) + 6 < ceil(m/10)?  If not, the (class, m) must be in the table.  Written before reading t6_table.py.
Usage: table.py SEED COUNT [sharp]"""
import sys, random, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from math import gcd, isqrt
from lawb import bprime, divisors_f

def is_prime(n):
    if n < 2: return False
    for p in (2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37, 41):
        if n % p == 0: return n == p
    d, s = n - 1, 0
    while d % 2 == 0: d //= 2; s += 1
    for a in (2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37, 41):
        x = pow(a, d, n)
        if x in (1, n - 1): continue
        for _ in range(s - 1):
            x = x * x % n
            if x == n - 1: break
        else: return False
    return True

def nextprime(n):
    while not is_prime(n): n += 1
    return n

def factor_small(n):
    f = {}
    for p in range(2, 200000):
        if p * p > n: break
        while n % p == 0: f[p] = f.get(p, 0) + 1; n //= p
    if n > 1: f[n] = f.get(n, 0) + 1
    return f

LO = int(os.environ.get("LO", 2 * 10**17))
CLASSES = [(2,1,8),(2,4,4),(3,1,9),(4,1,8),(4,1,16),(4,2,16),(5,1,25),(6,1,36),(7,1,49),(8,1,64),
           (9,1,27),(9,1,54),(9,2,27),(9,2,54),(9,3,27)]

def v(p, n):
    k = 0
    while n % p == 0: n //= p; k += 1
    return k

def admissible(g, fac):
    # exists x with gcd(x^2, m) = g ?  v_p(g) = min(2 v_p(x), v_p(m))
    for p in set(fac) | set(factor_small(g)):
        vg, vm = v(p, g), fac.get(p, 0)
        if vg > vm: return False
        if vg < vm and vg % 2 == 1: return False
    return True

def extra_2adic(cls, fac):
    # (4;1;16) needs v2(m) = 2 (re-derived: v2(m) >= 3, g = 4 => v2(x) = 1, v2(x^3) = 3 but v2(4mA +- 16) = 4)
    g, Q, t = cls
    if cls == (4, 1, 16) and fac.get(2, 0) != 2: return False
    return True

def isGP(m, G):
    return m % G == 0 and is_prime(m // G)

def in_table_L(cls, m, fac, Aeven, sharp):
    v2, v3 = fac.get(2, 0), fac.get(3, 0)
    m6 = m // (2**v2 * 3**v3)
    W = m // 3**v3
    g, Q, t = cls
    if cls == (3, 1, 9): return isGP(m, 3) or m == 3 * 2**v2
    if cls == (4, 1, 8): return isGP(m, 4) or isGP(m, 8) or (m == 2**v2 and Aeven)
    if cls == (4, 1, 16): return isGP(m, 4)
    if cls == (4, 2, 16): return isGP(m, 4) or isGP(m, 8) or (v2 >= 4 and v3 == 0 and m6 <= (2177 if sharp else 21510)) or (v2 >= 4 and (m >> v2) <= (2177 if sharp else 21510))
    if cls == (7, 1, 49): return m == 7 * 2**v2
    if cls == (8, 1, 64): return False
    if cls in ((9, 1, 27), (9, 3, 27)): return m == 9 * 2**v2 or (v3 >= 3 and W <= 2688)
    if cls == (9, 1, 54): return (W % 4 == 0 and W <= 10560) or (W % 2 == 1 and v3 >= 3 and W <= (10560 if sharp else 15973))
    if cls == (9, 2, 27): return isGP(m, 9) or (v3 >= 2 and (v2, v3) != (0, 2) and m6 <= (2688 if sharp else 16046))
    if cls == (9, 2, 54): return isGP(m, 9) or (W % 4 == 0 and W <= 10560) or (W % 2 == 1 and v3 >= 3 and W <= (10560 if sharp else 31886))
    raise ValueError(cls)

def in_Lplus(m, fac, sharp):
    v2, v3 = fac.get(2, 0), fac.get(3, 0)
    m6 = m // (2**v2 * 3**v3)
    return any(isGP(m, G) for G in (2, 3, 4, 5, 6, 8, 9, 10)) or m6 <= (10560 if sharp else 31886)

def excluded(m, divs, cls, A):
    g, Q, t = cls
    target = -(-m // 10)
    best = None
    for B, case, D in bprime(m, divs, g, Q, t, A):
        if best is None or B < best[0]: best = (B, case, D)
    if best is not None and int(best[0]) + 6 < target: return True, best
    return False, best

def gen(rng, count):
    out = []
    lo = LO
    for _ in range(count):
        kind = rng.randrange(7)
        if kind == 0:   # G * P
            G = rng.randrange(1, 64)
            P = nextprime(lo // G + rng.randrange(10**15))
            fac = factor_small(G); fac[P] = fac.get(P, 0) + 1
            out.append((G * P, fac))
        elif kind == 1:  # G * p * P
            G = rng.randrange(1, 40); p = rng.choice([5, 7, 11, 13, 17, 19, 23, 29, 31, 37, 41, 43, 97, 101, 1009])
            P = nextprime(lo // (G * p) + rng.randrange(10**12))
            fac = factor_small(G * p); fac[P] = fac.get(P, 0) + 1
            out.append((G * p * P, fac))
        elif kind == 2:  # balanced G * P1 * P2
            G = rng.randrange(1, 40)
            s = isqrt(lo // G) + rng.randrange(10**6)
            P1 = nextprime(s); P2 = nextprime(P1 + 2 + rng.randrange(10**5))
            fac = factor_small(G); fac[P1] = fac.get(P1, 0) + 1; fac[P2] = fac.get(P2, 0) + 1
            out.append((G * P1 * P2, fac))
        elif kind == 3:  # G * P^2
            G = rng.randrange(1, 40)
            P = nextprime(isqrt(lo // G) + 1 + rng.randrange(10**6))
            fac = factor_small(G); fac[P] = fac.get(P, 0) + 2
            out.append((G * P * P, fac))
        else:            # heavy: 2^e 3^f H, H near the thresholds or random small
            H = rng.choice([1, 5, 7, 25, 35, 49, 55, 577, 579, 961, 965, 2177, 2179, 2687, 2689, 2695, 10559, 10561, 10565,
                            11201, 11203, 15973, 15977, 16045, 16049, 21509, 21511, 31885, 31891, 5 * 7 * 11, rng.randrange(1, 40000)])
            while gcd(H, 6) != 1: H += 1
            f = rng.choice([0, 0, 1, 2, 2, 3, 4, rng.randrange(0, 30)])
            e = 0
            while 2**e * 3**f * H < lo: e += 1
            e += rng.choice([0, 0, 1, 2, 5])
            if rng.random() < 0.3:  # trade powers of 2 for powers of 3
                while e > 0 and rng.random() < 0.5:
                    e -= 1
                    while 2**e * 3**f * H < lo: f += 1
            m = 2**e * 3**f * H
            fac = factor_small(H)
            if e: fac[2] = e
            if f: fac[3] = f
            out.append((m, fac))
    return out

if __name__ == '__main__':
    seed, count = int(sys.argv[1]), int(sys.argv[2])
    sharp = len(sys.argv) > 3 and sys.argv[3] == 'sharp'
    rng = random.Random(seed)
    stats = {}; problems = []
    def bump(k): stats[k] = stats.get(k, 0) + 1
    for m, fac in gen(rng, count):
        prod = 1
        for p, e in fac.items(): prod *= p**e
        assert prod == m and m >= LO
        divs = divisors_f(fac)
        cong = (m % 5 != 0) and (m % 4 != 2)
        for cls in CLASSES:
            g, Q, t = cls
            if not admissible(g, fac) or not extra_2adic(cls, fac): continue
            for A in ((1,) if Q % 2 == 0 else (1, 2)):
                ex, best = excluded(m, divs, cls, A)
                bump('cases')
                if ex: bump('excluded'); continue
                bump('not_excluded')
                if cong:
                    if not in_table_L(cls, m, fac, A % 2 == 0, sharp):
                        problems.append(('L', m, fac, cls, A, best))
                if not in_Lplus(m, fac, sharp):
                    problems.append(('L+', m, fac, cls, A, best))
    print('seed', seed, 'count', count, 'sharp', sharp, stats)
    print('PROBLEMS', len(problems))
    for p in problems[:30]: print(p)
