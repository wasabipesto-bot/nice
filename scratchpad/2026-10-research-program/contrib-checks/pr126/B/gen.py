# PR 126 referee B: instance generator for lemd.c. Lines "m x Q R B1 BA BRUTE TENT".
# R_true: inverse of (s/g) modulo M = m/g (s = x^2 mod m, g = gcd(x^2, m)); R = 0 when M = 1.
import sys, random
from math import gcd, isqrt
random.seed(20261220)
mode = sys.argv[1]

def rtrue(m, x):
    s = (x * x) % m; g = gcd(s, m); M = m // g
    if M == 1: return 0, M
    return pow(s // g, -1, M), M

out = []
def emit(m, x, Q, B1, BA, BRUTE, TENT, extra=True):
    R, M = rtrue(m, x)
    out.append((m, x, Q, R, B1, BA, BRUTE, TENT))
    if extra:
        out.append((m, x, Q, R + M * random.randint(-50, 50), B1, BA, 0, 0))   # still satisfies the congruence
        out.append((m, x, Q, random.randint(-10**9, 10**9), B1, BA, 0, 0))    # arbitrary R

if mode == "small":       # every m <= 120, every x in [-2, m+1], Q in 1..4, brute-force completeness check
    for m in range(1, 121):
        for x in range(-2, m + 2):
            for Q in (1, 2, 3, 4):
                emit(m, x, Q, 5, 200, isqrt(m) + 2, 0, extra=(Q <= 2))
elif mode == "big":
    def primes_upto(n):
        s = bytearray([1]) * (n + 1); s[0] = s[1] = 0
        for i in range(2, isqrt(n) + 1):
            if s[i]: s[i*i::i] = bytearray(len(s[i*i::i]))
        return [i for i in range(n + 1) if s[i]]
    P = primes_upto(4000)
    ms = [9999991, 9999973, 2**23, 3**14, 5**10, 7**8, 11**6, 13**6, 9699690, 8648640, 7207200, 1587600, 9999999,
          10**6, 10**7, 2 * 4999999, 4 * 2499997, 8 * 1249999, 9 * 1111111, 27 * 370363, 3163 * 3167, 1009 * 1013 * 9,
          2**10 * 3**6, 2**6 * 3**4 * 5**2 * 7, 4 * 9 * 25 * 49 * 11, 2 * 3 * 5 * 7 * 11 * 13 * 17 * 19, 64 * 81 * 7 * 11,
          999999, 1000002, 4194303, 6561 * 1000 + 1, 12345678, 9765624, 5764800, 1048575, 2**20, 3 * 2**20, 1201 * 1201,
          97**3, 31**4 * 8, 1000, 1001, 4095, 30030, 510510, 360360, 65536, 59049]
    ms += [random.randint(1000, 10**7) for _ in range(150)]
    for m in ms:
        xs = set()
        while len(xs) < 4:   # units
            x = random.randint(1, m - 1)
            if gcd(x, m) == 1: xs.add(x)
        ps = [p for p in P if m % p == 0][:6]
        for p in ps:          # non-units: x shares p, p^2, a large divisor
            xs.add(p * random.randint(1, (m - 1) // p) % m or p)
            xs.add(p)
            if m % (p * p) == 0: xs.add(p * p * random.randint(1, 50))
        big = [t for t in range(2, isqrt(m) + 1) if m % t == 0]
        if big: xs.add(m // big[0]); xs.add(big[-1])
        xs |= {0, m, -1, -7, m + 3, 2 * m - 1}
        for x in sorted(xs):
            for Q in (1, 2, 3, 5):
                emit(m, x, Q, 10, 3000, 0, 4 if Q <= 2 else 0)
for t in out: print(*t)
