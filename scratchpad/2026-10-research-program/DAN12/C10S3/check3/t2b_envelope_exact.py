# Lemma 3.1^p pointwise envelope, with c and t exact rationals (cell of c and of t exact); phi1 evaluated
# at the exact difference reduced exactly to [-1/2,1/2) (Fraction -> float only for the final sin evaluation).
import math, random, sys
from fractions import Fraction as F

def phi1abs(u, b):  # u Fraction
    u = u - math.floor(u + F(1, 2))   # exact reduction to [-1/2, 1/2): avoids float cancellation near integers
    if u == 0:
        return 1.0
    uf = float(u)
    return abs(math.sin(math.pi * b * uf)) / (b * abs(math.sin(math.pi * uf)))

def gamma(j):
    return 1.0 if j <= 1 else 1.0 / (2 * (j - 1))

rng = random.Random(7)
first_fail = None
for b in [65, 67, 81, 125, 127, 243, 257, 1021]:
    worst = 0.0; wc = None; n = 0
    centres = []
    for ac in [0, 1, b // 2, b - 1, rng.randrange(b)]:
        centres.append(F(ac, b))
        centres.append(F(ac + 1, b) - F(1, 10**15 * b))
        centres.append(F(ac, b) + F(rng.randrange(1, 10**6), 10**6 * b))
    for c in centres:
        ac = math.floor(b * c)  # exact
        for a in range(b):
            for k in range(41):
                t = F(a, b) + F(k, 40 * b) * (1 - F(1, 10**12))   # t in [a/b, (a+1)/b)
                assert math.floor(b * t) == a
                v = phi1abs(t - c, b)
                j = (a - ac) % b
                g = gamma(min(j, b - j))
                n += 1
                if v / g > worst:
                    worst = v / g; wc = (str(c), str(t), a, ac, j)
    print('b=%d points=%d max |phi1|/g = %.12f %s' % (b, n, worst, 'FAIL' if worst > 1 + 1e-9 else 'ok'), wc if worst > 1 + 1e-9 else '')
    sys.stdout.flush()
