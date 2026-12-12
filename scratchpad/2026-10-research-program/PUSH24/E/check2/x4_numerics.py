"""Checker experiment X4-X6 for PUSH24/E/PROOF.md.
X4: (S) => 3 lam + kap <= m at j = j_max (Remark E1.2), the size of the edge b - g there, exact integers.
X5: E2 / LLN inequalities: mu2 <= mu^2, |mu - b/e| <= 1 + (b - g), model variance of N_r, N4 with exact logs,
    the constant of 6.3 ("q up to b/(2.4e5 log2 b)").
X6: Remark E1.3 at s = lam (b^(lam+1) | a forces a = 0): position (2, s+lam) is x^2 mod b, not constant.
Run: nice -n 19 timeout 300 python3 -I x4_numerics.py"""
import math
from fractions import Fraction as Fr
from math import log, log2, lgamma, comb

def params(b, j, rho, sigma):
    ell = b.bit_length() - 1
    d = 3 * j + rho; kap = 26 * d + 1
    W = 160 * j + 53 * rho + sigma + 5
    lam = 4 * (W * (ell + 1) + j + 4)
    return d, kap, W, lam

print("X4: largest j allowed by (S), and the edge there")
for b in (2 ** 100 + 2, 2 ** 100 + 3, 2 ** 101 + 1, 2 ** 200 + 2, 3 ** 100 + 1):
    if b % 5 == 1: b += 1
    for (rho, sigma, h) in ((1, 0, 0), (2, 1, 0), (30, 100, 5)):
        # largest integer j with b >= 64 (W + h) log2 b (exact test via b^? : use float log2 of a big int, margin checked)
        lb = log2(b)
        jmax = int((b / (64 * lb) - 53 * rho - sigma - 5 - h) // 160)
        while 64 * (160 * (jmax + 1) + 53 * rho + sigma + 5 + h) * lb <= b: jmax += 1
        while 64 * (160 * jmax + 53 * rho + sigma + 5 + h) * lb > b: jmax -= 1
        d, kap, W, lam = params(b, jmax, rho, sigma)
        L = (b + 3) // 5; m = L - 1 - h
        ok = 3 * lam + kap <= m
        s = lam
        g = 5 * m - 2 * kap - 2 - 2 * s - 2 * lam
        # also j_max + 1 is genuinely excluded by admissibility? (the real constraint is 3lam+kap<=m)
        lo, hi = jmax, 4 * jmax + 10  # bisection: largest j with 3 lam + kap <= m
        while lo < hi:
            mid = (lo + hi + 1) // 2
            d2, k2, W2, l2 = params(b, mid, rho, sigma)
            if 3 * l2 + k2 <= m: lo = mid
            else: hi = mid - 1
        jj = lo
        print(f"  log2 b={lb:.2f} rho={rho} sigma={sigma} h={h}: j_max(S)={jmax:.4e} = b/({b/(jmax*lb):.0f} log2 b);"
              f" 3lam+kap<=m: {ok}; g/b at s=lam: {g/b:.4f}; largest j with s=lam admissible ~ {jj:.4e} (ratio {jj/jmax:.4f})")

print("X5a: mu2 <= mu^2 and |mu - b/e| <= 1 + (b-g), exact over 2<=g<=b<=200")
viol = 0; n = 0
for b in range(2, 201):
    for g in range(1, b + 1):
        mu = Fr(b) * Fr(b - 1, b) ** g
        mu2 = Fr(b * (b - 1)) * Fr(b - 2, b) ** g
        n += 1
        if mu2 > mu * mu: viol += 1
        if abs(float(mu) - b / math.e) > 1 + (b - g) + 1e-12: viol += 1
print(f"  {n} (b, g) pairs, violations: {viol}")

print("X5b: model variance of N_r (exactly r occurrences), g = b, vs b (the 'same argument' remark of 6.1)")
for b in (10, 50, 200, 1000):
    g = b
    for r in (0, 1, 2, 3):
        p1 = comb(g, r) * Fr(1, b) ** r * Fr(b - 1, b) ** (g - r)
        # P(Y_u = r, Y_v = r), u != v: multinomial
        p2 = Fr(math.factorial(g), math.factorial(r) ** 2 * math.factorial(g - 2 * r)) * Fr(1, b) ** (2 * r) * Fr(b - 2, b) ** (g - 2 * r) if 2 * r <= g else Fr(0)
        mean = b * p1
        var = mean + b * (b - 1) * p2 - mean * mean
        print(f"  b={b} r={r}: mean/b={float(mean)/b:.4f} var/b={float(var)/b:.4f}  mu2<=mu^2: {b*(b-1)*p2 <= mean*mean}")

print("X5c: N4 (K = ceil(e^2 q + rho ln b) => q^K/K! <= b^-rho) at b = 2^100, 2^1000, exact lgamma")
bad = 0
for lnb in (100 * log(2), 1000 * log(2), 64 * log(2)):
    for q in list(range(1, 60)) + [100, 1000, 10 ** 5]:
        for rho in (1, 2, 3, 7, 50, 1000):
            K = math.ceil(math.e ** 2 * q + rho * lnb)
            if K * log(q) - lgamma(K + 1) > -rho * lnb: bad += 1
print(f"  violations: {bad}")
print("X5d: 6.3 constant: q_max = j_max/(2 e^2) ->", f"b/({10240 * 2 * math.e ** 2:.0f} log2 b) (PROOF says b/(2.4e5 log2 b))")

print("X6: Remark E1.3 with s = lam, a = 0")
b, lam = 7, 2
s = lam; T = 5; m = s + T; X = b ** T
cnt = [0] * b
for x in range(X):
    n = 3 * b ** m + x * b ** s
    cnt[(n * n // b ** (s + lam)) % b] += 1
print(f"  b={b} s=lam={lam} a=0 H=3: digit (2, s+lam) histogram {cnt} (not constant; x^2 mod b: squares only)")
