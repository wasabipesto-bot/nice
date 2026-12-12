"""Independent check of BLUEPRINT-6 D1 (lead_ok) and D4.10 (greedy step), exact integers.
Run: nice -n 19 timeout 300 python3 -I c1_lead_greedy.py"""
import random
from math import gcd, isqrt

random.seed(611)


def length(b, m):
    n = 0
    while m:
        m //= b
        n += 1
    return n


def digit(b, i, m):
    return m // b ** i % b


def table(b):
    L = (b + 3) // 5
    t = (b + 3) % 5
    r = isqrt(b)
    c0, l2, l3 = {0: (1, 2 * L - 1, 3 * L - 2), 1: (r - 1, 2 * L - 1, 3 * L - 1),
                  2: (r + 1, 2 * L, 3 * L - 1), 3: (b - 1, 2 * L, 3 * L)}[t]
    return L, t, c0, l2, l3


# ---- D1: lengths are monotone in n, so the two endpoints of [c0 b^(L-1), (c0+1) b^(L-1)) decide.
fails = []
for b in range(2, 6001):
    if b % 5 == 1:
        continue
    L, t, c0, l2, l3 = table(b)
    ok = l2 + l3 == b and 1 <= c0 < b and L >= 1
    if ok:
        lo, hi = c0 * b ** (L - 1), (c0 + 1) * b ** (L - 1) - 1
        ok = (length(b, lo ** 2) == l2 == length(b, hi ** 2) and length(b, lo ** 3) == l3 == length(b, hi ** 3))
    if not ok:
        fails.append((b, t))
print("D1 endpoint test b in 2..6000 (b%5!=1): failures", len(fails), "largest failing b:",
      max(f[0] for f in fails) if fails else None, "list:", fails[:40])

# uniqueness of L: for which L' can an L'-digit n have l2+l3=b ?  5L'-3 <= b <= 5L'
for b in range(10, 3000):
    if b % 5 == 1:
        continue
    Ls = [Lp for Lp in range(1, b) if 5 * Lp - 3 <= b <= 5 * Lp]
    assert Ls == [(b + 3) // 5], (b, Ls)
print("D1: the root length L is forced: only L = (b+3)//5 is compatible with l2+l3=b (b<3000)")

# ---- D4.10: exact bad-digit counts, split by the three conditions, b divisible by 2,3,5,6,30 and b = 1 mod 5
worst = {}
tot = 0
for b in list(range(16, 200)) + [210, 240, 256, 300, 330, 360, 420, 510, 625, 900]:
    for lam in (1, 2):
        s = lam + b // 10
        for _ in range(2):
            a = random.randrange(b ** (lam - 1)) * b + (b - 1)
            pre = a
            U = set()
            for k in range(lam, s):
                c2, c3 = a * a // b ** k, a ** 3 // b ** k
                bad2 = bad3 = badeq = 0
                good = []
                for d in range(b):
                    m = a + d * b ** k
                    y2, y3 = digit(b, k, m * m), digit(b, k, m ** 3)      # the true digits, not the formula
                    assert y2 == (c2 + 2 * a * d) % b and y3 == (c3 + 3 * a * a * d) % b
                    bad2 += y2 in U
                    bad3 += y3 in U
                    badeq += y2 == y3
                    if y2 not in U and y3 not in U and y2 != y3:
                        good.append(d)
                assert bad2 <= gcd(2, b) * len(U) and bad3 <= gcd(3, b) * len(U) and badeq <= gcd(5, b)
                key = gcd(30, b)
                worst[key] = max(worst.get(key, 0), badeq)
                assert b - len(good) <= 10 * (k - lam) + 5 < b
                a += random.choice(good) * b ** k
                U |= {digit(b, k, a * a), digit(b, k, a ** 3)}
            vals = {digit(b, i, a * a) for i in range(lam, s)} | {digit(b, i, a ** 3) for i in range(lam, s)}
            assert len(vals) == 2 * (s - lam) and a % b ** lam == pre and a < b ** s
            tot += 1
print("D4.10: %d full completions; max #d with digit_k(m^2)=digit_k(m^3), by gcd(30,b):" % tot,
      dict(sorted(worst.items())))

# what breaks without a' = -1 mod b: equality count = gcd(a(2-3a), b) can be large
big = 0
for b in (30, 60, 90, 120):
    for a0 in range(b):
        lim = gcd(a0 * (2 - 3 * a0), b)
        big = max(big, lim)
print("without the prefix condition the 'equal digits' condition can exclude up to", big,
      "of b values of d (b in 30..120); with a = -1 mod b it is gcd(5,b) <= 5")
