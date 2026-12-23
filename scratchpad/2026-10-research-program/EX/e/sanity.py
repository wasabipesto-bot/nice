# EX-E sanity checks (exact or double precision, seconds). Written by the second reader.
import random, cmath, math, itertools
from fractions import Fraction as F
random.seed(1)
def cen(x):  # centered representative in (-1/2, 1/2]
    x = x - math.floor(x)
    return x - 1 if x > F(1, 2) else x
# 1. code reconstruction: beta_j0 = sum_i c_{j0+i} b^{-i-1} + beta_{j0+l} b^{-l}, c_j = b beta_j - beta_{j+1} integer
b = 13; bad = 0
for _ in range(300):
    q = random.choice([x for x in range(2, 5000) if math.gcd(x, b) == 1]); p = random.randrange(1, q)
    if math.gcd(p, q) != 1: continue
    a = random.randrange(b - 1); th = F(p, q) - F(a, b - 1)
    beta = [cen(th * b**j) for j in range(12)]
    c = [b * beta[j] - beta[j + 1] for j in range(11)]
    assert all(x.denominator == 1 for x in c)
    for j0 in range(3):
        for l in range(1, 8):
            assert beta[j0] == sum(c[j0 + i] / F(b**(i + 1)) for i in range(l)) + beta[j0 + l] / F(b**l)
            # all-zero block forces |beta_j0| <= 1/(2 b^l); with b^l > q(b-1) that forces beta_j0 = 0
            if all(c[j0 + i] == 0 for i in range(l)) and b**l > q * (b - 1) * 2:
                bad += (beta[j0] != 0)
print("1. code identity ok; zero-block violations:", bad)
# 2. interpolation identity phi_E(t) = sum_h K(t - h/b) phi_E(h/b), K(x) = b^-1 sum_{d<b} e(xd)
b = 31; E = random.sample(range(b), 7)
e = lambda x: cmath.exp(2j * math.pi * x)
phi = lambda t: sum(e(t * d) for d in E) / len(E)
K = lambda x: sum(e(x * d) for d in range(b)) / b
err = max(abs(phi(t) - sum(K(t - h / b) * phi(h / b) for h in range(b))) for t in [random.random() for _ in range(20)])
print("2. interpolation identity max error", err)
# 3. two-block large sieve, pointwise: sum_theta |E_sigma e(theta S)| <= (b^l + Q^2)/l!  (any alphabet)
b, M, l = 11, 6, 3
Q = int(math.isqrt(b**l // 10))
Theta = sorted({F(p, q) for q in range(1, Q + 1) if math.gcd(q, b) == 1 for p in range(q) if math.gcd(p, q) == 1})
for E in [random.sample(range(b), M), list(range(M)), [0, 2, 4, 6, 8, 10]]:
    perms = list(itertools.permutations(E)); tot = 0.0
    for th in Theta:
        s = sum(cmath.exp(2j * math.pi * float((th * sum(b**j * x for j, x in enumerate(pm))) % 1)) for pm in perms) / len(perms)
        tot += abs(s)
    print("3. E=%s |Theta|=%d sum=%.4f bound=%.4f" % (E, len(Theta), tot, (b**l + Q * Q) / math.factorial(l)))
