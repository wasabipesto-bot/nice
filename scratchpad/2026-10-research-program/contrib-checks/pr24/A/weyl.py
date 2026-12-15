"""PR 24 referee A: the intermediate bound behind (5), tested where it is not trivial.
|sum_{i<N} e(al*C(i,2)+be*i)|^2 <= N + 2N^2/d + 2(N+d)(1+ln d), d = exact denominator of al (= d_j)."""
import cmath, math, random
from fractions import Fraction as Fr
from math import comb, gcd
random.seed(5)
worst = 0.0
cnt = 0
fails = []
for _ in range(400):
    m = random.randint(50, 1500)
    d = random.choice([dd for dd in range(1, m + 1) if m % dd == 0])
    k = random.choice([kk for kk in range(d) if gcd(kk, d) == 1] or [0])
    al = Fr(k, d)
    be = Fr(random.randint(0, m * m * m), m * m * m)
    N = random.choice([m, random.randint(1, m)])
    # exact phases mod 1 as floats from fractions
    s = 0
    for i in range(N):
        t = al * comb(i, 2) + be * i
        s += cmath.exp(2j * math.pi * float(t - math.floor(t)))
    lhs = abs(s) ** 2
    rhs = N + 2 * N * N / al.denominator + 2 * (N + al.denominator) * (1 + math.log(al.denominator))
    cnt += 1
    worst = max(worst, lhs / rhs)
    if lhs > rhs * (1 + 1e-9):
        fails.append((m, al, be, N))
print(f"tested {cnt}, worst ratio {worst:.4f}, failures {fails[:3]}")
