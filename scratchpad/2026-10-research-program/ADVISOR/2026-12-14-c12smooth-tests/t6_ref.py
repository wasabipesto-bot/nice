"""t6: independent Python transcription of the turn-2 normalised test (same rules as cov2.c, written from the text of the
answer, sections 2 and 4), all digits with g <= 9 of one base; prints the uncertified digits so cov2.c can be diffed.
Run on the compute host (minutes per base).  Usage: t6_ref.py b num den"""
import sys
from math import gcd
b, num, den = map(int, sys.argv[1:4]); m = b - 1; N = -(-num * m // den) - 6
divs = sorted(d for d in range(1, m + 1) if m % d == 0)
unc = []
for x in range(1, m):
    if gcd(x * x % m, m) > 9: continue
    X = x ** 3; d = gcd(X, m); n = m // d; Y = X // d
    ok = False
    for a in divs:
        if a < 2 or n % a: continue
        D = d * a; M = m // D
        if N < a + 3 * M: continue
        z = (Y * M) % a; zz = min(z, a - z)
        if zz == 0: continue
        for j in range(1, (N - 3 * M) // a + 1):
            # ||j alpha||, alpha = Y/m + Y(a-1)/2, as R/(2m)
            w2 = (2 * j * Y + m * j * Y * (a - 1)) % (2 * m)
            R = min(w2, 2 * m - w2)
            if 4 * b * D * R >= 2 * m * m or gcd(j, M) != 1: continue
            S = (N - a * j) // M
            if S < 3: break
            H = (S - 1) ** 2 // 4
            if b * D * R * a < m * m * min(a - zz, H * zz): ok = True; break
        if ok: break
    if not ok: unc.append(x)
print('B', b, 'uncertified', len(unc))
for x in unc: print('U', b, x)
