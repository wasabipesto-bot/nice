#!/usr/bin/env python3
"""Exact check of the reduction in 2026-12-01-middle-join.md: point (u, v) -> x, line (a, b, c) -> y, and
floor(xy/R^2) mod p = h(au + bv + c) mod p; the interval test on frac(xy/B) passes every incidence."""
import random
random.seed(7)
def isprime(n):
    if n < 2: return False
    i = 2
    while i * i <= n:
        if n % i == 0: return False
        i += 1
    return True
bad = trials = inc_pass = noninc_pass = noninc = 0
for rep in range(300):
    M = random.choice([4, 8, 16]); H = random.choice([5, 20, 60])
    p = max(3 * H * H, 2 * M * M) + 1
    while not isprime(p): p += 1
    h = random.randrange(1, p)
    R = p ** 3; B = p * R * R; L = p // (M * M)
    for _ in range(40):
        u, v, a, b = (random.randint(-H, H) for _ in range(4))
        c = -(a * u + b * v) if random.random() < 0.3 else random.randint(-H, H)
        if abs(c) > H: continue
        x = (u % p) + (v % p) * R + R * R
        y = ((h * c) % p) + ((h * b) % p) * R + ((h * a) % p) * R * R
        assert 0 <= x < B and 0 <= y < B
        mid = (x * y // (R * R)) % p
        want = (h * (a * u + b * v + c)) % p
        trials += 1; bad += mid != want
        frac_pass = ((x * y) % B) * p < L * B
        assert frac_pass == (want < L)
        if a * u + b * v + c == 0:
            assert frac_pass; inc_pass += 1
        else:
            noninc += 1; noninc_pass += frac_pass
print("trials", trials, "identity violations", bad, "incidences passing", inc_pass, "non-incidences passing", noninc_pass, "of", noninc)
assert bad == 0
