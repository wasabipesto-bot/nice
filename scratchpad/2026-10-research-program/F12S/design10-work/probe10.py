# design-10 probe (ours): tests of three frozen statements on small instances (exact integer arithmetic).
import random
from math import isqrt, gcd
random.seed(10)
# X0 sq_prog: square m x eps a = floor((m+1) * frac(x^2 (eps + m a) / m^2)) == A0 + ((l + a s) mod m) (mod m+1)
def square(m, x, e, a):
    num = x * x * (e + m * a); M2 = m * m
    return ((m + 1) * (num % M2)) // M2
bad = 0; tests = 0
for _ in range(3000):
    m = random.randint(2, 400); x = random.randint(1, m - 1); s = x * x % m; q2 = x * x // m
    for e in (1, -1):
        A0, l = ((-s, q2 + s) if e == 1 else (s + 1, -s - q2 - 1))
        for a in range(-30, 30):
            tests += 1
            if (square(m, x, e, a) - (A0 + (l + a * s) % m)) % (m + 1) != 0: bad += 1
print("X0 sq_prog: tests", tests, "failures", bad)
# X6 lemmaR on small primes
def lemR(M, al, be, ga, s, c, T1, T2, T3, t0, p0, y0):
    Q = lambda t: al * (t * (t - 1) // 2) + be * t + ga
    w1 = lambda t: max(0, T1 - abs(t - t0)); w2 = lambda p: max(0, T2 - abs(p - p0))
    w3 = lambda y: sum(max(0, T3 - abs(yy - y0)) for yy in range(y0 - T3, y0 + T3 + 1) if (yy - y) % M == 0)
    lhs = sum(w1(t) * w2(p) * w3(Q(t)) for t in range(t0 - T1, t0 + T1 + 1) for p in range(p0 - T2, p0 + T2 + 1)
              if (Q(t) - c - p * s) % M == 0)
    main = T1 * T1 / M * sum(w2(p) * w3(c + p * s) for p in range(p0 - T2, p0 + T2 + 1))
    return abs(lhs - main), M ** 0.5 * T1 * T2 * T3
worst = 0
for _ in range(400):
    M = random.choice([3, 5, 7, 11, 13, 17, 19, 23])
    al = random.choice([a for a in range(1, 3 * M) if a % M]); s = random.choice([a for a in range(1, 3 * M) if a % M])
    args = (M, al, random.randint(-50, 50), random.randint(-50, 50), s, random.randint(-50, 50),
            random.randint(1, M), random.randint(1, M), random.randint(1, M), random.randint(-9, 9), random.randint(-9, 9), random.randint(-9, 9))
    d, bnd = lemR(*args); worst = max(worst, d / bnd)
print("X6 lemmaR: worst |count - main| / bound = %.3f (<= 1 required)" % worst)
# F3 length count over a range of P (P need not be prime for the arithmetic)
def cdiv(p, q): return (p + q - 1) // q
viol = [P for P in range(4000000, 4000000 + 200000) if ((P + 1) // 2 + 140 - 1) + (cdiv(3 * P, 10) - 150 - 1) >= cdiv(4 * P + 1, 5)]
print("F3 even+odd length count violations in [4e6, 4.2e6):", len(viol), "least slack",
      min(cdiv(4 * P + 1, 5) - ((P + 1) // 2 + 139 + cdiv(3 * P, 10) - 151) for P in range(4000001, 4200000, 2)))
