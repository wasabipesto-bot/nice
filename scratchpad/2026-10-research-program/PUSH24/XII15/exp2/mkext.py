#!/usr/bin/env python3
"""extra bases: m = 7P sample (log-uniform 1e4..1.6e7) and m = G*p1*P with small p1 (deterministic)."""
import math, random
random.seed(4242)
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
        else: return False
    return True
def np_(n):
    while not isprime(n): n += 1
    return n
tags = {}
for i in range(150):
    t = math.exp(math.log(1e4) + (math.log(1.6e7) - math.log(1e4)) * random.random())
    m = 7 * np_(int(t / 7))
    if m <= 16000000: tags.setdefault(m + 1, "GP:7s")
for G in (3, 4, 8, 9):
    for p1 in (11, 13, 31, 101, 1009):
        for t in (1e6, 1.2e7):
            m = G * p1 * np_(int(t / G / p1))
            tags.setdefault(m + 1, f"GpP:{G}:{p1}")
fam = set(int(l.split()[0]) for l in open('fam_tags.txt'))
with open('ext_tags.txt', 'w') as f:
    for b in sorted(tags):
        if b not in fam: f.write(f"{b} {tags[b]}\n")
with open('ext_bases.txt', 'w') as f:
    for b in sorted(tags):
        if b not in fam: f.write(f"{b}\n")
print(len(tags), round(sum(b * 0.56e-6 for b in tags)), "s")
