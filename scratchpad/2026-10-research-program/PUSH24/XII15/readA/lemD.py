# Lemma D(iii) collinearity of small vectors and Lemma R' on adversarial moduli, exhaustive in x.
from math import gcd, isqrt
ms = [720, 840, 1260, 2520, 5040, 1024, 4096, 729, 2187, 3125, 2401, 2310, 30030 // 10, 4 * 1009, 9 * 401, 8 * 499, 27 * 101, 12 * 307, 36 * 97, 6561, 8192, 7776, 6912, 5184]
B = 25; nsv = 0; bad = 0; rbad = 0; rtests = 0
for m in ms:
    for x in range(1, m):
        X = x ** 3; g = gcd(x * x, m); d = gcd(X, m); M = m // g; s = x * x % m
        R = 0 if M == 1 else pow(s // g, -1, M)
        for Q in (1, 2, 3):
            small = []
            for l in range(-B, B + 1):
                for n in range(0, B + 1):
                    if (l, n) == (0, 0) or (n == 0 and l < 0): continue
                    r = m // gcd(m, Q * Q * (l + n * R) * X)
                    if r * r * Q * Q * (l * l + n * n) < m / d:  # r < (m/d)^{1/2}/(Q|v|)
                        small.append((l, n))
            nsv += len(small)
            for (l, n) in small[1:]:
                if l * small[0][1] - n * small[0][0] != 0: bad += 1
            # Lemma R' for every v in a box, with tau the centred residue of Q X mod g m
            tau = Q * X % (g * m)
            if tau > g * m // 2: tau -= g * m
            for (l, n) in [(1, -1), (1, -4), (2, -1), (3, 5), (-2, 7)]:
                r0 = m // gcd(m, Q * Q * (l + n * R) * X); rtests += 1
                if (r0 * Q ** 3 * tau * (l ** 3 * tau ** 2 + n ** 3 * Q ** 2 * g ** 3)) % m: rbad += 1
print("small vectors", nsv, "non-collinear", bad, "R' tests", rtests, "R' failures", rbad)
