"""Family m = 4P, P = (z^2 + z + 1)/7 prime, a = 2z, c = m - 2 (consultation lead 1).
Prints 'b a c' and 'b c a' for every odd z with 7 | z^2 + z + 1, P prime, b = 4P + 1 not = 1 (mod 5), MLO <= m <= MHI.
Also prints to stderr per member: z, z mod 70, checks a^3 = 8 (mod 4m), c^3 = -8 (mod 4m), gcd(a^2, m) = 4.
usage: python3 -I family.py MLO MHI [EVERY]   (EVERY: keep every k-th member, default 1)"""
import sys
from math import gcd, isqrt
def isprime(n):
    if n < 2: return False
    for p in (2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37):
        if n % p == 0: return n == p
    d = n - 1; s = 0
    while d % 2 == 0: d //= 2; s += 1
    for a in (2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37):
        x = pow(a, d, n)
        if x in (1, n - 1): continue
        for _ in range(s - 1):
            x = x * x % n
            if x == n - 1: break
        else: return False
    return True
lo, hi = int(sys.argv[1]), int(sys.argv[2]); every = int(sys.argv[3]) if len(sys.argv) > 3 else 1
z = 1; k = 0
while True:
    z += 2
    if (z * z + z + 1) % 7: continue
    P = (z * z + z + 1) // 7; m = 4 * P
    if m > hi: break
    if m < lo or not isprime(P): continue
    b = m + 1
    if b % 5 == 1:
        print('# z=%d m=%d b=1 mod 5 skipped' % (z, m), file=sys.stderr); continue
    k += 1
    if (k - 1) % every: continue
    a, c = 2 * z, m - 2
    ok = (a ** 3 - 8) % (4 * m) == 0 and (c ** 3 + 8) % (4 * m) == 0 and gcd(a * a, m) == 4
    print('# z=%d z%%70=%d m=%d checks=%s' % (z, z % 70, m, ok), file=sys.stderr)
    print(b, a, c); print(b, c, a)
