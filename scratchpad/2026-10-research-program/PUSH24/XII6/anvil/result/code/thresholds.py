"""Exact boundary arithmetic for the statements closed by the run (own code).  python3 -I thresholds.py"""
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
def isprime(n):
    if n < 2: return False
    i = 2
    while i * i <= n:
        if n % i == 0: return False
        i += 1
    return True
B = 16_000_000
def prevprime(n):
    while not isprime(n): n -= 1
    return n
def nextprime(n):
    while not isprime(n): n += 1
    return n
print('run: every b with 10^6 < b <= %d, b %% 5 != 1' % B)
for G, thr, name in ((1, 6_880_923, 'P (Theorem P from m >= 6,880,923; Lean from b >= 2^24)'),
                     (3, 3_700_000, '3P (C12.16, P >= 3,700,000)'), (4, 4_000_000, '4P (C12.32, P >= 4,000,000)'),
                     (7, 2_285_715, '7P (C12.33, 7P >= 16,000,000 i.e. P >= 2,285,715)'),
                     (8, 2_000_000, '8P (C12.34, P >= 2,000,000)'), (9, 1_000_000, '9P (C12.13, P >= 10^6)')):
    q = prevprime(thr - 1)        # largest prime below the threshold
    b = G * q + 1
    lo = (1_000_000 - 1) // G      # b <= 10^6 iff G P + 1 <= 10^6
    print('%s: largest prime below threshold P=%d, b = %d*%d+1 = %d, b <= %d: %s, b %% 5 = %d; smallest prime >= threshold %d; largest P with G P + 1 <= %d: P <= %d; primes P with G P + 1 > %d and P < threshold: %s' % (
        name, q, G, q, b, B, b <= B, b % 5, nextprime(thr), B, (B - 1) // G, B,
        [p for p in range((B - 1) // G + 1, thr) if isprime(p)][:10]))
    print('   below the run: G P + 1 <= 10^6 iff P <= %d (covered by the verification to 10^6, C12.1 + C12.9)' % lo)
for k, b in [('2^%d' % e, 2 ** e + 1) for e in range(20, 24)] + [('3^%d' % e, 3 ** e + 1) for e in range(13, 16)] + \
        [('4*3^%d' % j, 4 * 3 ** j + 1) for j in range(12, 14)] + [('9*2^%d' % i, 9 * 2 ** i + 1) for i in range(17, 21)] + \
        [('3*2^%d' % i, 3 * 2 ** i + 1) for i in range(19, 23)]:
    print('row member %s: b = %d, in (10^6, 1.6e7]: %s, b %% 5 = %d' % (k, b, 10 ** 6 < b <= B, b % 5))
print('next members above the run: 2^24+1=%d, 3^16+1=%d, 4*3^14+1=%d, 9*2^21+1=%d, 3*2^23+1=%d' % (2 ** 24 + 1, 3 ** 16 + 1, 4 * 3 ** 14 + 1, 9 * 2 ** 21 + 1, 3 * 2 ** 23 + 1))
print('largest members at or below 10^6: 2^19+1=%d, 3^12+1=%d, 4*3^11+1=%d, 9*2^16+1=%d, 3*2^18+1=%d' % (2 ** 19 + 1, 3 ** 12 + 1, 4 * 3 ** 11 + 1, 9 * 2 ** 16 + 1, 3 * 2 ** 18 + 1))
