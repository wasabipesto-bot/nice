# F12S audit-z2: small exact checks (standard library only)
from math import gcd
# 1. (9;3;27) empty: no x in [0, 9m) with gcd(m, x^2) = 9 and 9m | 3x^3 -+ 27, for 9 | m <= 20000
bad = 0; nm = 0
for m in range(9, 20001, 9):
    nm += 1
    M = 9 * m
    for x in range(0, M, 3):          # gcd = 9 forces 3 | x
        if gcd(m, x * x) != 9: continue
        r = (3 * x ** 3) % M
        if r == 27 % M or r == (-27) % M: bad += 1; print("HIT", m, x)
print("nine_three_empty: moduli", nm, "hits", bad)
# also: gcd(m, x^2) = 9 forces 9 | m (all m <= 3000, all x < m)
viol = sum(1 for m in range(2, 3001) for x in range(1, m) if gcd(m, x*x) == 9 and m % 9)
print("g=9 without 9|m:", viol)
# 2. C12.46 count: i, j >= 3, 16e6 < 2^i 3^j < 1e16
L = sorted((2**i * 3**j, i, j) for i in range(3, 60) for j in range(3, 40) if 16_000_000 < 2**i * 3**j < 10**16)
print("C12.46 count", len(L), "min", L[0], "max", L[-1])
# 3. thresholds
for s, v in [("3^15", 3**15), ("3^16", 3**16), ("3*2^22", 3*2**22), ("2^23", 2**23), ("2^24", 2**24),
             ("7*2^21", 7*2**21), ("7*2^22", 7*2**22), ("7*2^40", 7*2**40), ("7*2^41", 7*2**41),
             ("4*3^13", 4*3**13), ("9*2^20", 9*2**20), ("9*2^39", 9*2**39), ("9*2^40", 9*2**40),
             ("9*2^58", 9*2**58), ("ceil(16e6/9)", -(-16_000_000 // 9)), ("16e6/3", 16_000_000 / 3)]:
    print(s, v, "<16e6" if v < 16_000_000 else ("<9e12" if v < 9 * 10**12 else ">=9e12"))
# 4. [C12] length: nice => digits of n^2 and n^3 total b => len(n) = ceil(b/5), for every b >= 2 with a solution
bad = 0
for b in range(2, 400):
    for Lp in range(1, 200):
        lo, hi = 5 * Lp - 3, 5 * Lp
        if lo <= b <= hi and Lp != -(-b // 5): bad += 1; print("len", b, Lp)
print("length forcing exceptions:", bad)
