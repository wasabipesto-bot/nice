# Referee A, PR 102 §§1-3: exact tests of the algebra on real digits (random m, x, Q).
import random
from math import gcd, lcm
from fractions import Fraction as Fr
random.seed(7)
n = 0; nz = 0
while n < 20000:
    m = random.randrange(10**3, 10**8)
    if m % 5 == 0 or m % 4 == 2: continue
    x = random.randrange(1, m)
    g = gcd(m, x*x)
    if g == 1: continue
    X = x**3; d = gcd(m, X)
    assert X % g == 0
    Q = random.randrange(1, 12)
    A = round(Fr(Q*X, g*m)); u = Q*X//g - m*A
    if gcd(Q, A) != 1 or u == 0: continue
    t = abs(u)
    B = gcd(Q, t)
    assert B == gcd(Q, m)
    e = gcd(m, Q*Q*X); em = lcm(d, B); ep = gcd(d*B*B, g*Q*t)
    assert e % em == 0 and ep % e == 0
    Z = m//e
    Y = x*x//g
    if gcd(Y, m//g) != 1:
        continue
    R = pow(Y, -1, m//g)
    assert (m//g) % Z == 0
    for _ in range(5):
        i = random.randrange(-40, 41); j = random.randrange(-40, 41)
        den = Fr(Q*Q*(i + j*R)*X, m).denominator
        assert den == Z//gcd(Z, i + j*R)
    for L in range(1, 6):
        for nn in range(-6, 7):
            if nn == 0 or gcd(L, nn) != 1: continue
            H0 = gcd(Z, L + nn*R)
            v = L**3*t*t + g*nn**3*Q*Q
            assert v % H0 == 0
            nz += 1
    # step divisibility of §1 (Lemma G steps 3,2,7,8,3 for g=3,4,7,8,9)
    st = {3: 3, 4: 2, 7: 7, 8: 8, 9: 3}.get(g)
    if st:
        assert (X//g) % st == 0 and t % gcd(g, Q*st) == 0
    n += 1
print("digits", n, "polynomial divisibilities", nz, "all passed")
