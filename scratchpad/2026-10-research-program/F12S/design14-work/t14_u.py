"""Round 14 design, sanity tests of A1 `ubound_r14`, A6 `inv_odd14`, A7 `inv_even14` by DIRECT evaluation of the
cube average at the smallest exponent i = 23 (m = 3*2^23, T = T41 m):

    U(h) = sum over |kappa| < T of (T - |kappa|)/T^2 * e(h F(k0 + kappa)/m),  F(k) = X C(k,2) + X k/m  (c0 = 0;
    the modulus does not depend on c0).

The phase is reduced exactly: h F(k)/m = N(k)/m^2 with N(k) = h X (m C(k,2) + k) mod m^2, advanced by exact
second differences.  Each evaluation is 2.1 million terms.

  A1  for the three rows and frequencies with reduced denominator r = 2^k exactly (the smallest r allowed at k),
      r = 3*2^k, r = m/d (h = 1): |U| < u_k for the largest k <= klst + 1 with 2^k <= r; the first two bounds of
      `cube_bounds` are printed beside the value.
  A6  d = 1 (r = 3, 1) and d = 3 (r = 1): N Z = t exactly for several t on both sides of the bound of TD (5);
      tested: |U| <= r^(3/2)/(T^2 sin^2(pi theta)) with theta = |t|/m, and "|U| >= gamma implies |t| <= Bodd".
  A7  d = 1 (r = 2, 384) and d = 3 (r = 128), N = 1: 2 N Z = m + t for several t = 2 mod 4 on both sides of the
      bound; tested: the third bound with theta = |t|/(2m), and "|U| >= gamma implies |t| < Beven".

This is a test of statements of the Lean package conj12s, which is a Lean check of the assembly of a written
proof from named hypotheses and NOT a Lean proof of conjecture 12.
"""
import math, sys
from math import gcd

i = 23
m = 3 * 2**i
E = (84 * m + 999) // 1000
T = (E - 5) // 2
m2 = m * m
UK = {8: .0626, 9: .0442, 10: .031251, 11: .0221, 12: .015626, 13: .011049, 14: .007813, 15: .005526,
      16: .003911, 17: .002773}
KF = {1: 9, 8: 9, 3: 8}
KL = {1: 14, 8: 16, 3: 16}
GAM = {1: .0442, 8: .0442, 3: .0626}
res = []


def report(name, ok, detail=""):
    res.append(ok)
    print(("PASS " if ok else "FAIL ") + name + ("   " + detail if detail else ""))
    sys.stdout.flush()


def Uabs(h, X, k0):
    A = (h * X) % m2
    k = k0 - T + 1
    N = (A * (m * (k * (k - 1) // 2) + k)) % m2
    D1 = (A * (m * k + 1)) % m2
    D2 = (A * m) % m2
    re = im = 0.0
    c = 2 * math.pi / m2
    cos, sin = math.cos, math.sin
    for kap in range(-T + 1, T):
        w = T - (kap if kap >= 0 else -kap)
        ang = c * N
        re += w * cos(ang)
        im += w * sin(ang)
        N += D1
        if N >= m2:
            N -= m2
        D1 += D2
        if D1 >= m2:
            D1 -= m2
    return math.hypot(re, im) / (T * T)


print("i = 23, m = %d, E = %d, T = %d, T/m = %.6f" % (m, E, T, T / m))

# --- A1 ----------------------------------------------------------------------------------------------------
rows = {1: (125, [3 * 2**(i - k) for k in (9, 10, 12, 14, 15)] + [2**(i - 9), 5 * 3 * 2**(i - 12), 1]),
        8: (1234567**3, [3 * 2**(i - 3 - k) for k in (9, 13, 16, 17)] + [1]),
        3: (9 * 5**3, [2**(i - k) for k in (8, 11, 14, 16, 17)] + [1, 3])}
okA1 = True
n = 0
for d, (Z, hs) in rows.items():
    X = d * Z
    for idx, h in enumerate(hs):
        k0 = T + 2 if idx % 2 == 0 else 1234567
        r = m // gcd(h * X, m)
        ks = min(r.bit_length() - 1, KL[d] + 1)
        if ks < KF[d]:
            continue
        u = Uabs(h, X, k0)
        b1 = (1 + r * r / (4.0 * T * T)) / math.sqrt(r)
        b2 = math.sqrt(r) / T if r >= T else float("inf")
        n += 1
        ok = u < UK[ks]
        okA1 &= ok
        print("  A1 d=%d h=%d r=%d k=%d  |U| = %.6f  u_k = %.6f  first bound %.6f  second %.6f  %s"
              % (d, h, r, ks, u, UK[ks], b1, b2, "ok" if ok else "VIOLATION"))
        sys.stdout.flush()
report("A1 ubound_r14: %d frequencies at i = 23 (r = 2^k, 3*2^k, m/d), |U| < u_k" % n, okA1)

# --- A6 ----------------------------------------------------------------------------------------------------
okA6 = True
n = big = 0
for (d, r, h, ts, Bodd) in ((1, 3, m // 3, (1, 5, 11, 29, 61, 79, 83, 85), 83),
                            (1, 1, m, (1, 5, 35, 37), 83),
                            (3, 1, m // 3, (3, 9, 15, 27, 29, 31, 33), 31)):
    for t in ts:
        Z = t                       # N = 1: N Z = t, theta = t/m
        X = d * Z
        assert h * d * r == 1 * m and gcd(Z, r) == 1 and Z % 2 == 1
        u = Uabs(h, X, T + 2)
        th = t / m
        b3 = r ** 1.5 / (T * T * math.sin(math.pi * th) ** 2)
        n += 1
        ok = u <= b3 * (1 + 1e-9) and (u < GAM[d] or abs(t) <= Bodd)
        big += u >= GAM[d]
        okA6 &= ok
        print("  A6 d=%d r=%d t=%d  |U| = %.6f  third bound %.6f  gamma %.4f  %s"
              % (d, r, t, u, b3, GAM[d], "ok" if ok else "VIOLATION"))
        sys.stdout.flush()
report("A6 inv_odd14: %d instances at i = 23 (N Z = t exactly); third bound holds; |U| >= gamma only with "
       "|t| <= Bodd (%d instances have |U| >= gamma)" % (n, big), okA6 and big > 0)

# --- A7 ----------------------------------------------------------------------------------------------------
okA7 = True
n = big = 0
for (d, r, ts, Bev) in ((1, 2, (2, 10, 50, 110, 118, 398), 6300), (1, 384, (2, 1006, 6298, 6302), 6300),
                        (3, 128, (2, 1006, 2306, 2310), 2310)):
    h = m // (d * r)                # N = 1: h d r = m
    for t in ts:
        Z = (m // 2 + t // 2) % m   # 2 Z = m + t  (H = 1)
        assert h * d * r == m and t % 4 == 2 and Z % 2 == 1 and gcd(Z, r) == 1
        u = Uabs(h, d * Z, T + 2)
        th = t / (2.0 * m)
        b3 = r ** 1.5 / (T * T * math.sin(math.pi * th) ** 2)
        n += 1
        ok = u <= b3 * (1 + 1e-9) and (u < GAM[d] or abs(t) < Bev)
        big += u >= GAM[d]
        okA7 &= ok
        print("  A7 d=%d r=%d t=%d  |U| = %.6f  third bound %.6f  gamma %.4f  %s"
              % (d, r, t, u, b3, GAM[d], "ok" if ok else "VIOLATION"))
        sys.stdout.flush()
report("A7 inv_even14: %d instances at i = 23 (2 Z = m + t); third bound holds; |U| >= gamma only with |t| < Beven "
       "(%d instances have |U| >= gamma)" % (n, big), okA7 and big > 0)

print("ALL PASS" if all(res) else "SOME FAIL")
