"""Referee A, PR 96: numerical control (floating point, not a certificate) of the combined bound (3).
For row (g,d) and real moduli Z >= Z0 = M/d of awkward shapes, with R chosen adversarially by CRT (for each prime
power q || Z the class of R mod q maximising the summed slopes C_P), and random R: the actual clipped box cost
    sum_{P, 1<=k<=K_P} 2 x_{kN} y_{kL} [min(alpha(kP), sqrt(k) c_P) - s]_+    (both signs of n)
against   joint = sum_P B_P + theta log2 Z0 + sum_q [H_q - theta]_+ log2 p   (as computed by ledger.py).
Usage: python3 test_joint.py g d
"""
import sys, os, random
from math import gcd, sqrt, log2, pi, sin
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from ledger import row, ONE

g, d = int(sys.argv[1]), int(sys.argv[2])
M = 16_000_000
o = row(g, d, M, caps=False, verbose=True)
jointhi = o['joint'].hi / ONE
a = 0.5 - 1 / M
w = 0.076 * g
h = 0.023999 * g
T0 = M / 20 - 3
Z0 = M / d
Y = 1 / (2 * pi * pi * a * a)
S = sqrt(Z0) / T0
b0 = 1 / (4 * sqrt(T0))
s = S - b0
x = [w] + [abs(sin(pi * w * j) * sin(pi * h * j)) / (pi * pi * h * j * j) for j in range(1, 4097)]
y = [2 * a / 3] + [Y / (i * i) for i in range(1, 4097)]
pairs = []
for L in range(1, 65):
    for N in range(1, 65):
        if gcd(L, N) == 1:
            K = min(64 // L, 64 // N)
            c = ((L * L + N * N) / Z0) ** 0.25
            B = sum(2 * x[k * N] * y[k * L] * max(0, sqrt(k / Z0) - s) for k in range(1, K + 1))
            E = sum(2 * x[k * N] * y[k * L] * max(0, sqrt(k) * c - s) for k in range(1, K + 1))
            U = 0.5 * log2(Z0 * (L * L + N * N))
            pairs.append((L, N, K, c, max(0.0, (E - B) / U)))


def factor(n):
    f = {}
    p = 2
    while p * p <= n:
        while n % p == 0:
            f[p] = f.get(p, 0) + 1
            n //= p
        p += 1
    if n > 1:
        f[n] = f.get(n, 0) + 1
    return f


def cost(Z, R):
    tot = 0.0
    for (L, N, K, c, C) in pairs:
        for n in (N, -N):
            G = gcd(Z, (L + n * R) % Z)
            r = Z // G
            for k in range(1, K + 1):
                al = sqrt(gcd(k, r) / r)
                tot += 2 * x[k * N] * y[k * L] * max(0.0, min(al, sqrt(k) * c) - s)
    return tot


def adversarial_R(Z):
    fac = factor(Z)
    res = []
    for p, e in fac.items():
        q = p ** e
        best, bu = -1, 1
        # choose class mod q maximising sum over prime powers p^a | q of slopes hitting (weighted by log p)
        sums = {}
        for (L, N, K, c, C) in pairs:
            if L % p == 0 or N % p == 0:
                continue
            for n in (N, -N):
                u = (-L * pow(n, -1, q)) % q
                sums[u] = sums.get(u, 0) + C
        if sums:
            bu = max(sums, key=sums.get)
        res.append((bu, q))
    # CRT
    R, mod = 0, 1
    for u, q in res:
        t = ((u - R) * pow(mod, -1, q)) % q
        R += mod * t
        mod *= q
    if gcd(R, Z) != 1:
        R += 1 if gcd(R + 1, Z) == 1 else 0
    return R % Z


random.seed(96)
# moduli Z >= Z0 of awkward shapes (5 not dividing, coprime to 3 when 27 | m is irrelevant for the test)
cands = []
base = int(Z0) + 1
smooth = [2 ** 6 * 3 ** 2 * 7 * 11 * 13 * 17, 2 ** 3 * 7 * 11 * 13 * 17 * 19, 3 * 7 * 11 * 13 * 17 * 19 * 23,
          2 ** 20, 3 ** 13, 7 ** 7, 2 ** 4 * 3 ** 3 * 7 ** 2 * 11 * 13 * 19, 2 * 3 * 7 * 11 * 13 * 17 * 19 * 23]
for z in smooth:
    k = 1
    while z * k < Z0:
        k += 1
    cands.append(z * k if (z * k) % 5 else z * (k + 1))
cands.append(next(n for n in range(base, base + 10 ** 6) if all(n % p for p in range(2, int(n ** .5) + 1))))
worst = 0
for Z in cands:
    Ra = adversarial_R(Z)
    ca = cost(Z, Ra)
    cr = max(cost(Z, r) for r in [random.randrange(1, Z) for _ in range(20)] if gcd(r, Z) == 1) if True else 0
    worst = max(worst, ca, cr)
    print('Z=%d factor=%s  adversarial R cost=%.1f ppm  max random=%.1f ppm  joint=%.1f ppm  ratio=%.3f' % (
        Z, factor(Z), ca * 1e6, cr * 1e6, jointhi * 1e6, max(ca, cr) / jointhi), flush=True)
print('worst ratio', worst / jointhi)
