#!/usr/bin/env python3
"""XII-15 exp2: base lists (b = m + 1) for the targeted families.  Deterministic.  Writes fam_*.txt (one b per line,
with a tag file fam_tags.txt "b tag")."""
import math, random

random.seed(20261216)


def isprime(n):
    if n < 2: return False
    for p in (2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37):
        if n % p == 0: return n == p
    d, s = n - 1, 0
    while d % 2 == 0: d //= 2; s += 1
    for a in (2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37):
        x = pow(a, d, n)
        if x in (1, n - 1): continue
        for _ in range(s - 1):
            x = x * x % n
            if x == n - 1: break
        else:
            return False
    return True


def nextprime(n):
    while not isprime(n): n += 1
    return n


MAXM = 16000000
tags = {}


def add(m, tag):
    if 1000 <= m <= MAXM and m + 1 not in tags:
        tags[m + 1] = tag


# F1: m = G*P, P prime > G, G = 1..30, six sizes, plus extra G = 7
for G in range(1, 31):
    for tgt in (3e5, 1e6, 3e6, 6e6, 1e7, 1.6e7):
        P = nextprime(int(tgt / G * (0.97 + 0.03 * random.random())))
        while G * P > MAXM: P = nextprime(P // 2)
        add(G * P, f"GP:{G}")
for i in range(40):
    tgt = math.exp(math.log(1e5) + (math.log(1.6e7) - math.log(1e5)) * random.random())
    P = nextprime(int(tgt / 7))
    if 7 * P <= MAXM: add(7 * P, "GP:7x")
# F2: balanced semiprime cofactor m = G*P1*P2, P1 <= P2 <= 2 P1
for G in (1, 2, 3, 4, 5, 6, 7, 8, 9, 12):
    for tgt in (2e5, 1e6, 3e6, 6e6, 1e7, 1.6e7):
        s = math.sqrt(tgt / G)
        P1 = nextprime(int(s * (0.75 + 0.2 * random.random())))
        P2 = nextprime(int(tgt / G / P1))
        if P2 < P1: P1, P2 = P2, P1
        add(G * P1 * P2, f"SP:{G}")
# F3: 2^i 3^j (all), other 7-smooth (sample), prime powers p^k, k >= 2 (sample for k = 2)
sm = []
for i in range(25):
    for j in range(16):
        for k in range(11):
            for l in range(9):
                v = 2 ** i * 3 ** j * 5 ** k * 7 ** l
                if 2e5 <= v <= 4e6: sm.append((v, i, j, k, l))
for v, i, j, k, l in sm:
    if k == 0 and l == 0: add(v, "SM:23")
rest = [s for s in sm if s[3] or s[4]]
random.shuffle(rest)
for v, i, j, k, l in rest[:120]:
    add(v, "SM:2357")
pp = []
p = 2
while p * p <= MAXM:
    if isprime(p):
        q = p * p
        while q <= MAXM:
            if q >= 2e5: pp.append(q)
            q *= p
    p += 1
hi = [q for q in pp if q <= 4e6]
sq = [q for q in hi if math.isqrt(q) ** 2 == q and isprime(math.isqrt(q))]
other = [q for q in hi if q not in set(sq)]
random.shuffle(sq)
for q in other + sq[:60]:
    add(q, "PP")
with open("fam_tags.txt", "w") as f:
    for b in sorted(tags):
        f.write(f"{b} {tags[b]}\n")
with open("fam_bases.txt", "w") as f:
    for b in sorted(tags):
        f.write(f"{b}\n")
cost = sum(b * 0.56e-6 for b in tags)
print(len(tags), "bases; predicted cpu s", round(cost))
from collections import Counter
print(Counter(t.split(':')[0] for t in tags.values()))
