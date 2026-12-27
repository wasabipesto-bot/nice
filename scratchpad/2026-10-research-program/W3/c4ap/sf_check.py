#!/usr/bin/env python3
"""Proposition SF of C4-AP.md section 3: |F_x| * |F_y|^2 <= 24 b^s for every separated family with both sides >= 2.
Exhaustive over exponent vectors: for every prime p | b, every alpha_p in [0, (2s+e) v_p] and the least gamma_p allowed
by the family conditions (with v_p(3)); a larger gamma_p only shrinks F_y. Exact integer counts. Usage: sf_check.py [BMIN] BMAX"""
import sys
from itertools import product

bmin, bmax = (int(sys.argv[1]), int(sys.argv[2])) if len(sys.argv) > 2 else (7, int(sys.argv[1]))
worst = (0, None)
fams = 0
for b in range(bmin, bmax + 1):
    L = (b + 3) // 5
    s = L // 2
    e = L - 2 * s
    n, f, p = b, [], 2
    while p * p <= n:
        if n % p == 0:
            v = 0
            while n % p == 0:
                n //= p
                v += 1
            f.append((p, v))
        p += 1
    if n > 1:
        f.append((n, 1))
    U, B = b ** (s + e), b ** s
    choices = []
    for p, v in f:
        t = 1 if p == 3 else 0
        opts = []
        for a in range((2 * s + e) * v + 1):
            if 3 * a < e * v:
                continue
            g = max(0, (s + e) * v - t - 2 * a, -(-((2 * s + e) * v - t - a) // 2))
            opts.append((p ** a, p ** g))
        choices.append(opts)
    for combo in product(*choices):
        Mx = My = 1
        for mx, my in combo:
            Mx *= mx
            My *= my
        fx = (U - 1) // Mx - (U // b - 1) // Mx
        fy = (B - 1) // My + 1
        if fx >= 2 and fy >= 2:
            fams += 1
            r = fx * fy * fy / (24 * b ** s)
            if r > worst[0]:
                worst = (r, (b, Mx, My, fx, fy))
print(f"families with both sides >= 2: {fams}; largest |F_x||F_y|^2 / (24 b^s) = {worst[0]:.4f} at {worst[1]}")
