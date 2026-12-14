# Lemma 5/6 dichotomy stress test: xi random or near a/q; T at the lemma's minimum; Z must be the multiples-of-q0
# subset with one fraction, and q0*xi - a = t/(3M) with |t| <= 3MB/T.  Exact rationals.
import random
from fractions import Fraction as Fr
from math import gcd, floor
random.seed(7)
B = 20; bad = 0; nz = 0; N = 0
for trial in range(200000):
    M = random.choice([1000003, 1000033, 1299709, 1777771]); n = 3*M
    T = random.choice([700, 701, 1000, 5000, 398247])
    if random.random() < 0.7:
        q = random.randint(1, 17); a = random.randrange(0, q)
        y = (a*n)//q + random.randint(-int(3*n*B/T/q)-3, int(3*n*B/T/q)+3)
        y %= n
    else:
        y = random.randrange(1, n)
    if y % M == 0: continue
    xi = Fr(y, n); N += 1
    Z = []
    for j in range(1, 18):
        aj = round(j*xi); d = abs(j*xi - aj)
        if T*d <= B: Z.append((j, aj))
    if not Z: continue
    nz += 1
    fr = {Fr(aj, j) for j, aj in Z}
    if len(fr) != 1: bad += 1; print('two fractions', M, T, y, Z); continue
    f = fr.pop(); q0 = f.denominator; a = f.numerator
    t = q0*y - n*a
    ok = all(j % q0 == 0 for j, _ in Z) and t != 0 and abs(t) <= 3*M*B/T
    g = gcd(q0, abs(t))
    while g % 3 == 0: g //= 3
    ok = ok and g == 1 and (q0 % 3 or t % 3 == 0) and (q0 % 9 or t % 9)
    if not ok: bad += 1; print('bad', M, T, y, q0, t)
print('samples', N, 'with small frequency', nz, 'violations', bad)
