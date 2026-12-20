# PR 132 referee B: the tent averages of e(j(U(p+tn)-c)), j=1,2, at real roots, against 1/sqrt r + sqrt r/T and 1/8.
import math, cmath, random
random.seed(7)
def N(m, k): return m * m * (k * (k - 1) // 2) + m * k + 1
def tents(m, t, x, e, lo):
    X = x ** 3; A = (X - 8 * e) // (2 * m); assert X == 2 * m * A + 8 * e
    g = m // (2 * t); T = m // (100 * t); M3 = m ** 3; c = 0.5 + e * 5 / 24
    p = next(p for p in range(lo, lo + t) if (2 * e * (2 * p + g - 1) + A) % t == 0)
    W = (m + 1) * X % M3
    s = [0j, 0j]
    for h in range(1 - T, T):
        n = T + h; k = p + t * n
        fr = (W * (N(m, k) % M3) % M3) / M3 - c
        w = (T - abs(h)) / T ** 2
        s[0] += w * cmath.exp(2j * math.pi * fr); s[1] += w * cmath.exp(4j * math.pi * fr)
    out = []
    for j in (1, 2):
        r = m // math.gcd(m, 8 * j * t * t)
        out.append((abs(s[j - 1]), 1 / math.sqrt(r) + math.sqrt(r) / T, r))
    return out
def roots(m):
    M2 = 2 * m
    return [(x, 1 if pow(x, 3, M2) == 8 else -1) for x in range(1, m) if pow(x, 3, M2) in (8, M2 - 8)]
worst = 0
for m, t in ((49000000, 7), (81000018, 9)):
    rs = roots(m)
    for x, e in rs:
        for lo in (-((m + 9) // 10), 2):
            for j, (a, bd, r) in enumerate(tents(m, t, x, e, lo), 1):
                worst = max(worst, a)
                print('m=%d t=%d x=%d e=%+d lo=%d j=%d |tent|=%.5f bound=%.5f r=%d' % (m, t, x, e, lo, j, a, bd, r))
print('largest |tent| seen: %.5f (claim: each < 1/8 = 0.125)' % worst)
