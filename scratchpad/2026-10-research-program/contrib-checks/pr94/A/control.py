"""Referee A control for PR 94: real (m, x) of the rational-shift families; my certificate's witness k
(from `cert one`) is checked against condition (1) computed directly from the definitions (exact
Fractions), and for the high end the collision D(k) = square digit is checked from long-division digits."""
import random, subprocess, sys
from fractions import Fraction as Fr
from math import gcd

M, MHI = 16_000_000, 10**9 - 1
rng = random.Random(9401)
cases = []
for Z in (1, -1, 2, -2):
    cap, ordc = (231, 100) if abs(Z) == 1 else (159, 64)
    hs = [h for h in range(1 if abs(Z) == 2 else 10, cap + 1)]
    for _ in range(60):
        h = rng.choice(hs + [cap, cap, ordc, ordc + 1, 1 if abs(Z) == 2 else 10])
        for _try in range(400):
            a = 0 if (h == 1 and Z > 0) else (1 if h == 1 else rng.randrange(1, h))
            if h > 1 and gcd(a, h) != 1: continue
            lo, hi = -(-M // h), MHI // h
            N = rng.choice([lo, hi, rng.randrange(lo, hi + 1)]) + rng.randrange(0, 50)
            m, x = h * N, Z + a * N
            if not (M <= m <= MHI and 1 <= x < m and gcd(x, m) == 1): continue
            if m // gcd(m, x - Z) != h: continue
            if h > ordc and (x**3 - Z**3) % m: continue
            if h > 1 and (x * x - Z * Z) % m == 0: continue  # skipped rows (small-square case)
            cases.append((h, Z, a, N, rng.choice((-1, 1))))
            break

ok = bad = none = digit_checked = 0
for (h, Z, a, N, eps) in cases:
    out = subprocess.run(["./cert", "one", str(h), str(Z), str(a), str(N), str(eps)],
                         capture_output=True, text=True).stdout.split()
    if out[0] == "NONE":
        none += 1; print("NONE", h, Z, a, N, eps); continue
    k, i, u, n, addr_c = int(out[0]), int(out[1]), int(out[2]), int(out[3]), float(out[4])
    m, x = h * N, Z + a * N
    b, X, E = m + 1, (Z + a * N) ** 3, -(-m // 10)
    assert (2 <= k <= E - 5) if eps > 0 else (-E <= k <= -1)
    R = pow(x * x, -1, m)
    C = k * (k - 1) // 2
    F = X * (C + Fr(k, m) + Fr(1, m * m))
    A = F - eps * Fr(x * x, m)
    zz = (F / m + eps * Fr(x * x, m)) % 1
    good = None
    for j in (A.numerator // A.denominator, A.numerator // A.denominator + 1):
        t = A - j
        addr = Fr(R * j % m, m)
        if Fr(1, b) < zz < 1 - Fr(1, b) and 0 < zz + t < 1 and Fr(7, m) <= addr <= Fr(1, 10) - Fr(7, m):
            good = (j, t, addr)
    if good is None:
        bad += 1; print("BAD", h, Z, a, N, eps, k); continue
    j, t, addr = good
    if abs(float(addr) - addr_c) > 1e-9:
        print("ADDR-MISMATCH", h, Z, a, N, eps, float(addr), addr_c); bad += 1; continue
    ok += 1
    if eps > 0 and digit_checked < 40:
        # cube digit D(k) = floor(b * {F/m}) ; square digit j' = rho + 1 of (x/m)^2, rho = R j mod m
        Dk = (b * (F / m % 1)).numerator // (b * (F / m % 1)).denominator
        rho = R * j % m
        pos = rho + 1
        sq = (pow(b, pos, b * m * m) * x * x % (b * m * m)) // (m * m)
        assert Dk == sq, ("digit", h, Z, a, N, k)
        digit_checked += 1
print("cases", len(cases), "ok", ok, "bad", bad, "none", none, "high-end digit collisions verified", digit_checked)
