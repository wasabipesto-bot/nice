"""Round 13 design, sanity tests of A1 `ubound_r`, A6 `inv_odd`, A7 `inv_even` by DIRECT evaluation of the cube
average at the smallest exponent i = 21 (m = 9*2^21, T = T39 m = 838019):

    U(h) = sum over |kappa| < T of (T - |kappa|)/T^2 * e(h F(k0 + kappa)/m),  F(k) = X C(k,2) + X k/m  (c0 = 0;
    the modulus does not depend on c0).

The phase is reduced exactly: h F(k)/m = N(k)/m^2 with N(k) = h X (m C(k,2) + k) mod m^2, advanced by exact
second differences.  Each evaluation is 1.68 million terms.

  A1  for the three rows and frequencies with reduced denominator r = 2^k exactly (the smallest r allowed at k),
      r = 3*2^k, r = m/d (h = 1): |U| < u_k for the largest k <= klst + 1 with 2^k <= r; the first two bounds of
      `cube_bounds` are printed beside the value.
  A6  d = 1 (r = 9, 1) and d = 9 (r = 1): N Z = t exactly for several t on both sides of the bound of NB (3);
      tested: |U| <= r^(3/2)/(T^2 sin^2(pi theta)) with theta = |t|/m, and "|U| >= gamma implies |t| <= Bodd".
  A7  d = 1, r = 2 and r = 384, N = 1: 2 N Z = m + t for several t = 2 mod 4 on both sides of the bound of NB (4);
      tested: the third bound with theta = |t|/(2m), and "|U| >= gamma implies |t| < Beven".
"""
import math, sys
from math import gcd

i = 21
m = 9 * 2**i
E = (111 * m + 1249) // 1250
T = (E - 5) // 2
m2 = m * m
UK = {9: .0442, 10: .031251, 11: .0221, 12: .015626, 13: .011049, 14: .007814, 15: .005527, 16: .003913,
      17: .002780, 18: .002001}
KF = {1: 9, 8: 9, 9: 11}
KL = {1: 14, 8: 17, 9: 17}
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


print("i = 21, m = %d, E = %d, T = %d, T/m = %.6f" % (m, E, T, T / m))

# --- A1 ----------------------------------------------------------------------------------------------------
rows = {1: (125, [9 * 2**(i - k) for k in (9, 10, 12, 14, 15)] + [3 * 2**(i - 9), 5 * 9 * 2**(i - 12), 1]),
        8: (1234567**3, [9 * 2**(i - 3 - k) for k in (9, 13, 17, 18)] + [1]),
        9: (3 * 5**3, [2**(i - k) for k in (11, 14, 17, 18)] + [1, 3])}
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
report("A1 ubound_r: %d frequencies at i = 21 (r = 2^k, 3*2^k, m/d), |U| < u_k" % n, okA1)

# --- A6 ----------------------------------------------------------------------------------------------------
okA6 = True
n = big = 0
for (d, r, h, ts, gam, Bodd) in ((1, 9, m // 9, (1, 5, 11, 29, 61, 101, 175, 179), .0442, 178),
                                 (1, 1, m, (1, 5, 35, 37), .0442, 178),
                                 (9, 1, m // 9, (3, 9, 15, 45, 51), .0221, 49)):
    for t in ts:
        Z = t                       # N = 1: N Z = t, theta = t/m
        X = d * Z
        assert h * d * r == 1 * m and gcd(Z, r) == 1 and Z % 2 == 1
        assert (Z % 3 != 0) if d == 1 else (Z % 3 == 0)
        u = Uabs(h, X, T + 2)
        th = t / m
        b3 = r ** 1.5 / (T * T * math.sin(math.pi * th) ** 2)
        n += 1
        ok = u <= b3 * (1 + 1e-9) and (u < gam or abs(t) <= Bodd)
        big += u >= gam
        okA6 &= ok
        print("  A6 d=%d r=%d t=%d  |U| = %.6f  third bound %.6f  gamma %.4f  %s"
              % (d, r, t, u, b3, gam, "ok" if ok else "VIOLATION"))
        sys.stdout.flush()
report("A6 inv_odd: %d instances at i = 21 (N Z = t exactly); third bound holds; |U| >= gamma only with "
       "|t| <= Bodd (%d instances have |U| >= gamma)" % (n, big), okA6 and big > 0)

# --- A7 ----------------------------------------------------------------------------------------------------
okA7 = True
n = big = 0
for (r, ts) in ((2, (2, 10, 50, 110, 118, 398)), (384, (2, 1006, 5998, 6002))):
    h = m // r                      # d = 1, N = 1: h d r = m
    for t in ts:
        Z = (m // 2 + t // 2) % m   # 2 Z = m + t  (H = 1)
        assert t % 4 == 2 and Z % 2 == 1 and Z % 3 != 0 and gcd(Z, r) == 1
        u = Uabs(h, Z, T + 2)
        th = t / (2.0 * m)
        b3 = r ** 1.5 / (T * T * math.sin(math.pi * th) ** 2)
        n += 1
        ok = u <= b3 * (1 + 1e-9) and (u < .0442 or abs(t) < 6000)
        big += u >= .0442
        okA7 &= ok
        print("  A7 d=1 r=%d t=%d  |U| = %.6f  third bound %.6f  gamma .0442  %s"
              % (r, t, u, b3, "ok" if ok else "VIOLATION"))
        sys.stdout.flush()
report("A7 inv_even: %d instances at i = 21 (2 Z = m + t); third bound holds; |U| >= gamma only with |t| < 6000 "
       "(%d instances have |U| >= gamma)" % (n, big), okA7 and big > 0)

print("ALL PASS" if all(res) else "SOME FAIL")
