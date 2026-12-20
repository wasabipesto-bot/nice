#!/usr/bin/env python3
"""Round 5, blueprint B1: exact-integer check of the arithmetic leaves of F12S/sketch/SmoothBig.lean and the
count of what is left of the fields c12_45 and c12_46.  Run on eventeo."""
from math import gcd

def isprime(n):
    if n < 2: return False
    p = 2
    while p * p <= n:
        if n % p == 0: return False
        p += 1
    return True

# S5 sizes
assert all(2 * (2 * 3 + 3) ** 2 <= 2 ** i for i in range(8, 400))            # size162
assert not 2 * (2 * 3 + 3) ** 2 <= 2 ** 7
assert all(2 * (4 * 6 + 3) ** 2 <= 4 * 2 ** (i - 2) for i in range(11, 400))  # size1458
assert not 2 * (4 * 6 + 3) ** 2 <= 4 * 2 ** (10 - 2)
assert all(2 * (2 * 6 + 3) ** 2 <= 4 * 2 ** (i - 2) for i in range(11, 400))  # size450
print("S5 sizes: 162 <= 2^i from i = 8 (fails at 7); 1458 <= 2^i from i = 11 (fails at 10); 450 <= 2^i at i >= 11: ok")

# S3, S4, S6 on a grid, and the least margins (relative to 49 m)
worst = {}
for i in range(8, 160):
    for j in range(3, 160):
        m = 2 ** i * 3 ** j
        assert m == 9 * 3 ** (j - 2) * 2 ** i and m == 9 * 3 ** (j - 2) * (4 * 2 ** (i - 2))
        lhs = 500 * (2 ** i + 3 * (2 * 3 + 1) * 1 * 3 ** (j - 2) + 1)
        assert lhs < 49 * m
        worst['winH'] = max(worst.get('winH', (0,)), (lhs / (49 * m), i, j))
        if i >= 11:
            for Q in (1, 2):
                lhs = 500 * (2 ** (i - 2) + 6 * (4 * 6 + 1) * Q * 3 ** (j - 2) + 1)
                assert lhs < 49 * m
                worst['winIVo Q=%d' % Q] = max(worst.get('winIVo Q=%d' % Q, (0,)), (lhs / (49 * m), i, j))
            lhs = 500 * (2 * 2 ** (i - 2) + 3 * (2 * 6 + 1) * 1 * 3 ** (j - 2) + 1)
            assert lhs < 49 * m
            worst['winIVe'] = max(worst.get('winIVe', (0,)), (lhs / (49 * m), i, j))
print("S3, S4 identities and S6 windows hold for 8 (11) <= i < 160, 3 <= j < 160; largest lhs/(49m) and where:")
for k, v in sorted(worst.items()): print("   %-12s %.6f at i = %d, j = %d" % (k, v[0], v[1], v[2]))
print("   (each difference 49m - lhs is increasing in 2^i and in 3^(j-2) from these corners: see DESIGN-ROUND5 §3.2)")

# S7
assert all(gcd(2 ** i, 3) == 1 for i in range(0, 300)) and all((3 ** k) % 2 == 1 for k in range(0, 300))
# S1, S2 on a grid: Adm and none of the exception shapes of C12.57
def exc57_shape(m):
    for G in (3, 4, 8):
        if m % G == 0 and isprime(m // G): return 'GP'
    k = m
    while k % 2 == 0: k //= 2
    if k in (1, 3, 7): return 'pow2 family'
    return None
cnt = 0
for i in range(2, 60):
    for j in range(2, 40):
        m = 2 ** i * 3 ** j
        if m > 10 ** 20: continue
        assert m % 5 != 0 and m % 4 != 2
        if m > 16000000:
            assert exc57_shape(m) is None, (i, j); cnt += 1
print("S1, S2: Adm and no exception shape of C12.57 at %d moduli 2^i 3^j (i >= 2, j >= 2, 16,000,000 < m <= 10^20)" % cnt)

# what is left of the two fields
left45 = [i for i in range(3, 11)]
tot46 = left46 = 0
for i in range(3, 60):
    for j in range(3, 40):
        m = 2 ** i * 3 ** j
        if 16000000 < m < 10 ** 16:
            tot46 += 1
            if i <= 10 or m < 10 ** 9: left46 += 1
print("c12_45: left as hypothesis: i in", left45, "(8 one-parameter families) of all i >= 3")
print("c12_46: bases in its range:", tot46, "; left as hypothesis (i <= 10 or m < 10^9):", left46, "; proved by smooth_big:", tot46 - left46)
