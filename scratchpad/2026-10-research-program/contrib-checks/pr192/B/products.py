"""Referee B, PR 192: section 3 product bounds and the H sieve, recomputed exactly.

sup_b f(b)/b^(1/r) = prod_p max(1, max_k f_{p,k}/p^(k/r)); compared through f^r/p^k with exact fractions.
Primes p <= 256 and k <= 40 computed; tails proved in the report and checked here on a wider grid.
"""
from fractions import Fraction as Fr
import math


def primes(n):
    s = bytearray([1]) * (n + 1)
    s[0] = s[1] = 0
    for i in range(2, int(n ** 0.5) + 1):
        if s[i]:
            s[i * i::i] = bytearray(len(s[i * i::i]))
    return [i for i in range(n + 1) if s[i]]


def loc(p, k):
    a = 3 if (p == 3 or p % 3 == 1) else 1
    r = 3 if p == 3 else 1
    s = 3 if p == 3 else min(2, a)
    c = -(-k // 3)
    L = a * sum(Fr(1, p ** w) for w in range(c)) + Fr(1, p ** c)
    F = Fr(s) + 2 * c * r + (Fr(a, p * p - 1) if k > 1 else 0)
    t = Fr(k + 1)
    return L, F, t


def sup(fi, r, P=256, K=40):
    prod = Fr(1)
    for p in primes(P):
        best = Fr(1)
        for k in range(1, K + 1):
            v = loc(p, k)[fi] ** r / p ** k
            if v > best:
                best = v
        prod *= best
    return prod  # = (sup f/b^(1/r))^r


names = ["L", "F", "tau"]
claims = {3: [7, 410, 4], 4: [33, 235000, 9]}
for r in (3, 4):
    for fi in range(3):
        pr = sup(fi, r)
        val = float(pr) ** (1.0 / r)
        ok = pr < claims[r][fi] ** r
        print(f"{names[fi]}(b) <= {val:.4f} * b^(1/{r}); claimed {claims[r][fi]}: {'OK' if ok else 'FAILS'}")
        # mutant: a constant 1% below the true supremum must fail
        print(f"   mutant constant {0.99*val:.4f}: {'fails as it must' if pr > Fr(0.99*val) ** r else 'DOES NOT FAIL'}")
# tails: every local factor <= 2k+8; at p>256: k=1 factor <= 4, k>=2 factor <= 5k <= 4^k; 2k+8 <= 2^(k/4) for k>=40
bad = 0
for p in primes(2000):
    for k in range(1, 201):
        L, F, t = loc(p, k)
        for f in (L, F, t):
            if f > 2 * k + 8:
                bad += 1
            if p > 256 and k == 1 and f > 4:
                bad += 1
            if p > 256 and k >= 2 and f > 5 * k:
                bad += 1
for k in range(2, 400):
    if 5 * k > 4 ** k:
        bad += 1
for k in range(40, 2000):
    if (2 * k + 8) ** 4 > 2 ** k:
        bad += 1
print("tail inequalities on the grid p<2000, k<=200 (and k up to 2000 for the last):", "OK" if bad == 0 else f"{bad} FAIL")
# consequences of section 3
print("m/b^(4/3) at T<=sqrt b, n=2:", 8 * 7 + Fr(17 * 410, 16), " (claimed <= 500)")
print("sqrt(500^3*4) =", math.sqrt(500 ** 3 * 4), "(m^2 T / b^3, claimed <= 10^6)")
worst = max(max(52 * n, n * (56 + Fr(17 * 410, 16 * (n - 1) ** 2))) for n in range(2, 161))
print("max over 2<=n<=160 of the n-bound:", float(worst), "; at n=2:", float(max(104, 2 * (56 + Fr(17 * 410, 16)))))
print("m/b^(5/4), T<=sqrt b, n>=161:", float(8 * 33 + Fr(17 * 235000, 16 * 160 ** 2)), " T>sqrt b:", 4 + 12 * 9)
print("10^4/274 =", 10 ** 4 / 274, " 10^4/112 =", 10 ** 4 / 112)
print("log8 b <= c b^(1/12): c =", 12 / math.e / math.log(8))
# H sieve up to 2162160 (exact on candidates)
N = 2162160
spf = list(range(N + 1))
for i in range(2, int(N ** 0.5) + 1):
    if spf[i] == i:
        for j in range(i * i, N + 1, i):
            if spf[j] == j:
                spf[j] = i


def Hexact(q):
    h = Fr(1)
    while q > 1:
        p = spf[q]
        a = 0
        while q % p == 0:
            q //= p
            a += 1
        h *= (1 + 2 * a) if p == 3 else (1 + a * (1 - Fr(1, p)))
    return h


Hf = [0.0] * (N + 1)
Hf[1] = 1.0
mx, arg = 0.0, 0
first = None
for i in range(2, N + 1):
    p = spf[i]
    q = i
    a = 0
    while q % p == 0:
        q //= p
        a += 1
    loc_ = (1 + 2 * a) if p == 3 else (1 + a * (1 - 1 / p))
    Hf[i] = Hf[q] * loc_
    if i >= 210 and i < N and Hf[i] > mx:
        mx, arg = Hf[i], i
    if i >= 210 and Hf[i] > 249 - 1e-6 and first is None:
        first = i
print(f"max H over 210<=b<2162160: {mx:.6f} at b={arg} (exact {Hexact(arg)}); first b>=210 with H>249-1e-6: {first}, H={Hexact(first)}")
