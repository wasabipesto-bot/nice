# Lemma A from the definitions: digits by long division / b-adic inverse, every lift with |t|<1, several addresses.
from math import gcd, floor
from fractions import Fraction as Fr
def hi_digit(num, den, b, j): return b * (pow(b, j - 1, den) * num % den) // den
def lo_digit(num, den, b, K):  # digit K of the b-adic expansion of num/den
    mod = b ** (K + 1); v = num * pow(den, -1, mod) % mod; return v // b ** K
tests = fails = 0; hitw = 0
for m in list(range(2, 61)) + [72, 96, 100, 108, 120, 128, 144, 180, 216, 243, 256]:
    b = m + 1
    for x in range(1, m):
        X = x ** 3; s = x * x % m; q2 = x * x // m; g = gcd(x * x, m); M = m // g
        R = 0 if M == 1 else pow(s // g, -1, M)
        for k in range(-8, 9):
            F = Fr(X * (k * (k - 1) // 2)) + Fr(X * k, m) + Fr(X, m * m)
            z = (F / m) % 1; D = floor(b * z)
            for eps in (1, -1):
                V = F - eps * Fr(x * x, m)
                zp = (z + eps * Fr(s, m)) % 1
                for jp in range(floor(V / g) - 1, floor(V / g) + 2):
                    t = V - g * jp
                    if not (-1 < t < 1): continue
                    if not (-zp <= t < 1 - zp): continue
                    if not (Fr(1, b) <= zp < 1 - Fr(1, b)): continue
                    tests += 1
                    if floor(zp + t) != 0 or floor(z + eps * Fr(s, m) + t) != floor(z + eps * Fr(s, m)): hitw += 0
                    r0 = (R * jp) % M
                    for rep in range(3):
                        if eps == 1:
                            j = r0 + 1 + rep * M
                            if hi_digit(x * x, m * m, b, j) != D: fails += 1; print("FAIL hi", m, x, k, jp, j)
                        else:
                            kap = (r0 - 1) % M + rep * M
                            while kap < 2: kap += M
                            if lo_digit(x * x, m * m, b, kap) != D: fails += 1; print("FAIL lo", m, x, k, jp, kap)
print("Lemma A cases", tests, "failures", fails)
