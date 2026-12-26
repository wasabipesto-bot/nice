# PR 168 referee B: the "short combination" of section 1 on exact data (own reading of the construction).
# For Y (|Y| >= 2): y0 = min Y, u_y = 3(y - y0), G = gcd(bB, u_y), Q = bB/G, M = G/gcd(G,3).
# Claims tested: (a) all of Y in one class mod M, 1 <= M < B; (b) for EVERY inclusion-minimal subcover of the prime
# sets S_y = {p | Q : p does not divide u_y/G}: at most 3 columns; an overlap only with exactly 2 columns, 2 exclusive
# primes and 1 shared prime; the prescribed signed combination (no overlap: sum; odd shared prime: sum or difference,
# one of them; shared 2: coefficients 1 and 2, either way round) has gcd(bB, sum c_y u_y) = G and sum|c_y| <= 3.
# Mutants: shared 2 with coefficients (1,1); odd shared prime with the sum only.
# Usage: selector.py   (fixed list of bases, exhaustive pairs/triples where small, structured random otherwise)
import sys, random
from math import gcd
from itertools import combinations

def primes_of(n):
    ps, p = [], 2
    while p * p <= n:
        if n % p == 0:
            ps.append(p)
            while n % p == 0: n //= p
        p += 1
    if n > 1: ps.append(n)
    return ps

stats = dict(cases=0, fail_class=0, fail_main=0, overlap_cases=0, shared2=0, sharedodd=0, more3=0,
             bad_shape=0, mut11_fail=0, mutsum_fail=0, max_cols=0)

def test(b, B, Y):
    bB = b * B; y0 = min(Y); u = {y: 3 * (y - y0) for y in Y}
    G = 0
    for y in Y: G = gcd(G, u[y])
    G = gcd(G, bB); Q = bB // G; M = G // gcd(G, 3)
    stats['cases'] += 1
    if not (1 <= M < B) or any((y - y0) % M for y in Y): stats['fail_class'] += 1
    P = primes_of(Q)
    S = {y: frozenset(p for p in P if (u[y] // G) % p) for y in Y}
    cols = [y for y in Y if S[y]]
    # all inclusion-minimal subcovers
    covers = []
    for k in range(0, len(P) + 2):
        for C in combinations(cols, k):
            cov = frozenset().union(*[S[y] for y in C]) if C else frozenset()
            if cov != frozenset(P): continue
            if any(frozenset().union(*[S[z] for z in C if z != y]) == frozenset(P) for y in C) and k > 0: continue
            covers.append(C)
        if len(covers) > 50: break
    if not P: covers = [()]
    for C in covers:
        stats['max_cols'] = max(stats['max_cols'], len(C))
        if len(C) > 3: stats['more3'] += 1; continue
        counts = {p: sum(1 for y in C if p in S[y]) for p in P}
        shared = [p for p in P if counts[p] > 1]
        def ok(coef):
            tot = sum(c * u[y] for c, y in zip(coef, C))
            return gcd(bB, tot) == G
        if not shared:
            if not ok([1] * len(C)): stats['fail_main'] += 1
            continue
        stats['overlap_cases'] += 1
        excl = [p for p in P if counts[p] == 1]
        if not (len(C) == 2 and len(shared) == 1 and len(excl) == 2): stats['bad_shape'] += 1; continue
        if shared[0] == 2:
            stats['shared2'] += 1
            if not (ok([1, 2]) and ok([2, 1])): stats['fail_main'] += 1
            if not ok([1, 1]): stats['mut11_fail'] += 1
        else:
            stats['sharedodd'] += 1
            if not (ok([1, 1]) or ok([1, -1])): stats['fail_main'] += 1
            if not ok([1, 1]): stats['mutsum_fail'] += 1

random.seed(168)
for b, s in [(6, 1), (12, 1), (30, 1), (60, 1), (90, 1), (150, 1), (180, 1), (198, 1), (204, 1), (6, 2), (12, 2), (30, 2), (6, 3), (60, 2), (210, 1)]:
    B = b ** s; bB = b * B
    c0 = dict(stats)
    if B <= 240:
        for Y in combinations(range(B), 2): test(b, B, Y)
        for Y in combinations(range(B), 3): test(b, B, Y)
    else:
        for y in range(1, B): test(b, B, (0, y))
    divs = [d for d in range(1, bB + 1) if bB % d == 0]
    for _ in range(40000):
        k = random.choice([3, 4, 5])
        Y = {0}
        while len(Y) < k:
            dv = random.choice(divs); y = dv * random.randrange(1, B) // 3 if random.random() < 0.5 else dv * random.randrange(1, B)
            y %= B
            Y.add(y)
        y0 = random.randrange(B)
        Y = tuple(sorted(set((y + y0) % B for y in Y)))
        if len(Y) >= 2: test(b, B, Y)
    print(f"b={b} s={s} B={B}: " + " ".join(f"{k}={stats[k] - c0[k] if k != 'max_cols' else stats[k]}" for k in stats), flush=True)
print("TOTAL", stats)
