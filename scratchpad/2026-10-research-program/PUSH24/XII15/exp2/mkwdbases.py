#!/usr/bin/env python3
"""bases for the [W-D] direct test: composite cofactors and other shapes, 2*10^4 <= m <= 2*10^5 (deterministic)."""
import random
random.seed(99)
def isprime(n):
    if n < 2: return False
    p = 2
    while p * p <= n:
        if n % p == 0: return False
        p += 1
    return True
def np_(n):
    while not isprime(n): n += 1
    return n
out = []
for G in (1, 3, 4, 7, 8, 9, 12, 5, 20):
    for tgt in (3e4, 1e5, 2e5):
        for small in (11, 31, None):
            p1 = np_(small) if small else np_(int((tgt / G) ** 0.5 * 0.8))
            p2 = np_(int(tgt / G / p1))
            out.append(G * p1 * p2)
for G in (7, 12, 16, 15, 20, 45):
    for tgt in (5e4, 2e5): out.append(G * np_(int(tgt / G)))
out += [2**10*3**4, 2**15*3, 2**6*3**6, 3**11, 2**17, 2**8*3**3*5*7, 2**4*3**2*5**3, 7**6, 101**2, 307**2, 5**7, 2**5*5**4]
for m in sorted(set(out)): print(m + 1)
