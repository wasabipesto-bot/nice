# sanity: nice 69 base 10; low-end formula of D(k) vs b-adic iteration; high end vs long division; J,K vs big ints
import sys, os, random
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from lib2 import *
assert is_nice(69, 10)
random.seed(1)
bad = 0; n = 0
for _ in range(200):
    b = random.randrange(50, 3000); m = b - 1
    x = random.randrange(2, m)
    N = 60
    D, P, m3 = cube_digit_seq(x, b, -N, N - 1)
    low = badic_digits(-x ** 3, m ** 3, b, N)   # digit j of -x^3/m^3 <-> k = -j-1
    high = high_digits(x ** 3, m ** 3, b, N)    # digit j (1-based) <-> k = j-1
    for j in range(N):
        n += 2
        if D[N + (-j - 1)] != low[j]: bad += 1
        if D[N + j] != high[j]: bad += 1
print("D(k) both ends vs definitions:", n, "positions,", bad, "mismatches")
# forced digits / J against real words
bad = 0; cnt = 0
for _ in range(150):
    b = random.randrange(60, 700); m = b - 1; L = -(-b // 5)
    a = random.randrange(1, b); c = random.randrange(0, b)
    if a == c: continue
    u = random.randrange(8, L); v = L - u
    if v < 1: continue
    Ru = (b ** u - 1) // m; Rv = (b ** v - 1) // m
    n_ = a * Ru * b ** v + c * Rv
    s2 = digits_of(n_ * n_, b); s3 = digits_of(n_ ** 3, b)
    # low end: low v digits equal b-adic
    if s2[:v] != badic_digits(c * c, m * m, b, v) or s3[:v] != badic_digits(-c ** 3, m ** 3, b, v): bad += 1
    # high end: digits after point of n^2/b^(2L) = top digits of n^2 padded to 2L
    s2p = (s2 + [0] * (2 * L))[:2 * L][::-1]; s3p = (s3 + [0] * (3 * L))[:3 * L][::-1]
    if s2p[:u - 3] != high_digits(a * a, m * m, b, u - 3) or s3p[:u - 4] != high_digits(a ** 3, m ** 3, b, u - 4): bad += 1
    cnt += 1
print("real words:", cnt, "forced-digit mismatches", bad)
