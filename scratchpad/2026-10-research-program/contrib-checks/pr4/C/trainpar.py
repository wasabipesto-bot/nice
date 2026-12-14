#!/usr/bin/env python3
"""Referee C: parameters for train.c: m = 3p (p prime, p = 2 mod 3) near a target, a with a^3 = 9 (mod 3m)."""
import sys
def is_prime(n):
    i = 2
    while i*i <= n:
        if n % i == 0: return False
        i += 1
    return n > 1
target = int(sys.argv[1])
p = target // 3
while not (p % 3 == 2 and is_prime(p)): p += 1
m = 3*p
y = pow(pow(3, -1, p), (2*p - 1)//3, p)
assert (3*y**3 - 1) % p == 0
a = 3*y
assert 0 < a < m and (a**3 - 9) % (3*m) == 0
print(m, a)
