"""PR 174 referee A: the §3 selector (l. 209-220) at bases with many primes. For random column sets Y, build the
positive coefficients <= 4^omega(b) in the stated order (each prime assigned to the LAST distinct witness that is a
unit there) and check that the combined quadratic coefficient has reduced denominator exactly q = bB/G."""
import random
from math import gcd

def primes_of(n):
    ps, p = [], 2
    while p * p <= n:
        if n % p == 0:
            ps.append(p)
            while n % p == 0: n //= p
        p += 1
    if n > 1: ps.append(n)
    return ps

random.seed(1741)
bad = tested = maxc = 0
for b, s in [(2310, 1), (30030, 1), (510510, 1), (210, 2), (2310, 2), (30030, 2), (6, 3), (30, 3), (12, 4), (60, 2)]:
    B = b ** s; w = len(primes_of(b))
    for _ in range(400):
        n = random.choice([2, 3, 4, 6, 10])
        Y = sorted(random.sample(range(B), n)) if random.random() < 0.5 else \
            sorted({(random.randrange(B // 6) * 6 * random.choice([1, 5, 7])) % B for _ in range(n)} | {0})
        if len(Y) < 2: continue
        y0 = Y[0]; G = gcd(b * B, *[3 * (y - y0) for y in Y]); q = b * B // G
        us = [3 * (y - y0) // G for y in Y[1:]]
        pq = primes_of(q) if q > 1 else []
        wit = []
        for p in pq:
            u = next(u for u in us if u % p)
            if u not in wit: wit.append(u)
        assign = {p: max(i for i, u in enumerate(wit) if u % p) for p in pq}
        total = 0; C = 0
        for i, u in enumerate(wit):
            cands = [c for c in range(1, 4 ** w + 1) if all((total + c * u) % p for p in pq if assign[p] == i)]
            if not cands: bad += 1; break
            total += cands[0] * u; C += cands[0]
        else:
            # combined quadratic coefficient total*G/(bB): reduced denominator must be q
            if (b * B) // gcd(total * G, b * B) != q: bad += 1
            maxc = max(maxc, C / (w * 4 ** w))
        tested += 1
print("selector sets", tested, "failures", bad, "max C/(omega 4^omega)", round(maxc, 5))
