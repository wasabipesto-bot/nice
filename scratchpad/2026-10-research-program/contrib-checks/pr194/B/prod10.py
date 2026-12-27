"""Referee B, PR 194: (10) recomputed exactly. sup over T and j of sqrt2 * prod F_{p,k,j} / T^(1/3), via
8 * prod_p max(1, max_{k,j} F^6 / p^(2k)) compared with c^6. Primes p < 64 (and a check to p < 1000), k <= 40.
Also: the tails, the mutant without the discount 2^(1/2) at j = k (must exceed the budget), and the endpoint numbers
of sections 2 and 7."""
from fractions import Fraction as Fr
import math


def primes(n):
    return [p for p in range(2, n) if all(p % d for d in range(2, int(p ** 0.5) + 1))]


def F(p, k, j, disc=True):
    rho = 4 if p == 2 else 2
    s = sum(Fr(1, p ** i) for i in range((k + j) // 2 + 1))
    v = (1 + j * math.gcd(6, p)) * rho * s
    return v, (j == k and disc)


def sup6(P, disc=True, K=40):
    prod = Fr(8)
    for p in primes(P):
        best = Fr(1)
        for k in range(1, K + 1):
            for j in range(0, k + 1):
                v, half = F(p, k, j, disc)
                x = v ** 6 / p ** (2 * k)
                if half:
                    x = x / 8  # (2^(1/2))^6
                if x > best:
                    best = x
        prod *= best
    return prod


for P in (64, 1000):
    s = sup6(P)
    print(f"primes < {P}: (C A / T^(1/3)) sup = {float(s) ** (1 / 6):.4f}; 1764^6 < value < 1765^6: {1764 ** 6 < s < 1765 ** 6}; <= 1800: {s <= 1800 ** 6}")
s = sup6(64, disc=False)
print(f"mutant without the discount at j = k: {float(s) ** (1 / 6):.1f} (> 1800: {s > 1800 ** 6})")
# tails
bad = 0
for p in primes(3000):
    for k in range(1, 300):
        for j in (0, k // 2, k):
            v, half = F(p, k, j)
            val = v / (math.sqrt(2) if half else 1)
            if p >= 64:
                if float(2 * Fr(64, 63) * (1 + j)) < float(v) - 1e-12:
                    bad += 1
                if k == 1 and val >= 4:
                    bad += 1
                if k >= 2 and 2 * (64 / 63) * (1 + k) >= 4 ** k:
                    bad += 1
            if k >= 40 and not (float(v) <= 8 * (1 + 3 * k) < 2 ** (k / 3)):
                bad += 1
print("tails (p < 3000, k < 300):", "OK" if bad == 0 else f"{bad} FAIL")
# section 2 and 7 numbers
b12 = 2162160 ** (1 / 12)
print("b^(1/12) at 2162160:", b12, "; 21 + 11.25 b^(1/12) < 0.52 * 44.5 b^(1/12):", 21 + 11.25 * b12 < 0.52 * 44.5 * b12)
print("1/(1 - 1/5 - 0.52) * 39 =", 39 / 0.28, "; 112^2 sqrt 3 =", 112 ** 2 * math.sqrt(3), "< 28^3 =", 28 ** 3, "; 140*28 =", 140 * 28)
print("sum 10 + 1152 + 480 + 7200 =", 10 + 1152 + 480 + 7200)
print("log8 b <= 2.123 b^(1/12); J+1 <= 2 + log8 b: 5(2 + log8 b) + 11 <= 21 + 5*2.123 b^(1/12) =", 21, "+", 5 * 2.123)
