# Referee A, PR 100: test of (3) F | L^3 t^2 + g n^3 Q^2 and (X/g)^2 = g (x^2/g)^3 on real digits (small m).
import random
from math import gcd
random.seed(100)
checked = 0
for m in random.sample(range(2000, 60000), 300):
    if m % 5 == 0 or m % 4 == 2: continue
    for _ in range(40):
        x = random.randrange(1, m); g = gcd(m, x * x)
        if g == 1: continue
        X = x ** 3; d = gcd(m, X); Z = m // d; B = x * x // g; U = X // g
        assert U * U == g * B ** 3
        if gcd(B, m // g) != 1: continue  # should not happen
        R = pow(B, -1, m // g)
        for L in range(1, 6):
            for n in range(-6, 7):
                if n == 0 or gcd(L, abs(n)) != 1: continue
                r = Z // gcd(Z, L + n * R); Fv = Z // r
                assert (L * B + n) % Fv == 0
                for Q in range(1, 8):
                    u = (Q * U) % m
                    if u > m // 2: u -= m
                    assert (L ** 3 * u * u + g * n ** 3 * Q * Q) % Fv == 0
                    checked += 1
print('checked', checked)
