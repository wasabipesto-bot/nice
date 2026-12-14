#!/usr/bin/env python3
"""Referee: small exact/float tests of big_mode (exhaustive b <= 14) and chain_fourier (synthetic
additive systems), and the Fourier facts used in §5.7.  Usage: python3 -I check_binary_small.py"""
import cmath, math, random, itertools
random.seed(11)
def ee(x): return cmath.exp(2j * math.pi * x)
def sres(M): return list(range(-(M // 2), M - M // 2))
fails = 0
# big_mode: for every b <= 14, every Sf with b <= 20|Sf| <= 19b, H := smallest integer >= 1 with
# sum_h |F(h)| <= H b; claim: exists h0 != 0 in sres b with b <= 32 H |F(h0)|
nb = 0; worst = 0.0
for b in range(1, 15):
    for r in range(0, b + 1):
        if not (b <= 20 * r <= 19 * b): continue
        for Sf in itertools.combinations(range(b), r):
            Fh = {h: abs(sum(ee(h * d / b) for d in Sf)) for h in sres(b)}
            H = max(1, math.ceil(sum(Fh.values()) / b - 1e-12))
            best = max(Fh[h] for h in sres(b) if h != 0)
            if not (b <= 32 * H * best + 1e-9):
                fails += 1; print("FAIL big_mode", b, Sf)
            worst = max(worst, b / (32 * H * best))
            nb += 1
print("big_mode:", nb, "sets, worst b/(32 H max|F|) =", round(worst, 4))
# chain_fourier: z(h) = lam*h on S inside (-b/6, b/6): every relation mod b is an integer relation
nc = 0; maxerr = 0.0
for _ in range(300):
    b = random.randrange(7, 60)
    pool = [h for h in sres(b) if 6 * abs(h) < b]
    S = random.sample(pool, random.randrange(1, min(len(pool), 6) + 1))
    h0 = random.choice(pool)
    lam = complex(random.uniform(-2, 2), random.uniform(-2, 2))
    a = {h: complex(random.uniform(-1, 1), random.uniform(-1, 1)) for h in S}
    z = {h: lam * h for h in S + [h0]}
    P = [sum(a[h] * ee(h * d / b) for h in S) for d in range(b)]
    D = [sum(z[h] * a[h] * ee(h * d / b) for h in S) for d in range(b)]
    coef = lambda g: sum(g[d] * ee(-h0 * d / b) for d in range(b)) / b
    lhs = z[h0] * (3 * coef([p * p for p in P]) - 2 * coef([p ** 3 for p in P]))
    rhs = 6 * coef([D[d] * (P[d] - P[d] ** 2) for d in range(b)])
    maxerr = max(maxerr, abs(lhs - rhs)); nc += 1
    if abs(lhs - rhs) > 1e-8: fails += 1; print("FAIL chain", b, S, h0)
print("chain_fourier:", nc, "synthetic systems, max |lhs - rhs| =", maxerr)
# P - P^2 = (P - f)(1 - P - f) when f^2 = f
for _ in range(1000):
    P = complex(random.uniform(-3, 3), random.uniform(-3, 3)); f = random.choice([0, 1])
    if abs((P - P * P) - (P - f) * (1 - P - f)) > 1e-9: fails += 1
print("TOTAL FAILURES:", fails)
