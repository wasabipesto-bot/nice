# count the chkCT calls that pass the early filter (the "cube roots") per exponent, from the definition of chkCT
from math import gcd
def tp(c):
    f = 1
    while c % 2 == 0: c //= 2; f *= 2
    return f
def roots(i):
    m = 3 * 2 ** i; n = 0
    calls = [(1, j // gcd(j, 3), 83) for j in range(1, 6)] + [(2, j // gcd(j, 3), 83) for j in range(1, 48)] + [(3, 9 * j, 31) for j in range(1, 6)]
    for (h, c, B) in calls:
        for t in range(-B, B + 1):
            T = (m + t) % m; f = tp(c)
            if T % f == 0 and (T // f) % 2 == 1 and T % gcd(3, c) == 0: n += 1
    if i <= 24:
        for u in range(74000):
            T = (m + 12 * u - 443994) % m
            if T % 2 == 0 and (T // 2) % 2 == 1 and T % 3 == 0: n += 1
    return n
r = {i: roots(i) for i in range(23, 58)}
print("roots i=23,24,25:", r[23], r[24], r[25], " total:", sum(r.values()))
