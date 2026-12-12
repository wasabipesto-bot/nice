"""Exact check of the advisor's Lemma 1 (both congruences), Lemma 2 (grid) and Lemma 3 (cubic lift) on random data."""
from fractions import Fraction as F
import random, math
random.seed(1)
bad = 0; cnt = 0; bad2 = 0; cnt2 = 0; bad3 = 0
for _ in range(3000):
    b = random.randint(5, 40); s = random.randint(1, 4); M = b**s
    d = random.randint(1, 60); c = random.randint(-50, 50)
    # need d*y = a*M + c with integer y: choose a so that a*M + c divisible by d
    sols = [a for a in range(-d, 2*d) if (a*M + c) % d == 0]
    if not sols: continue
    a = random.choice(sols); y = (a*M + c)//d; delta = F(c, d)
    for _ in range(5):
        x = random.randint(-1000, 10**6)
        n = M*x + y
        lhs2 = F(n*n, M*M) % 1
        rhs2 = (F(y*y, M*M) + F(2*a*x, d) + 2*delta*x/M) % 1
        lhs3 = F(n**3, M*M) % 1
        rhs3 = (F(y**3, M*M) + F(3*a*(a*M+2*c)*x, d*d) + 3*delta*delta*x/M) % 1
        cnt += 1; bad += (lhs2 != rhs2) + (lhs3 != rhs3)
        # Lemma 3: frac(n^3/M^3) vs F_r(x), r = x mod d^2
        r = x % (d*d); u = x + F(a, d); ur = r + F(a, d)
        Fr = (ur**3 % 1) + 3*delta/M*u**2 + 3*delta**2/M**2*u + delta**3/M**3
        bad3 += (F(n**3, M**3) % 1) != (Fr % 1)
    # Lemma 2 grid: gcd(d,6M)=1, gcd(c,d)=1
    if math.gcd(d, 6*M) == 1 and math.gcd(c, d) == 1 and d > 1:
        cnt2 += 1
        pts = {}
        for r in range(d*d):
            A = (F(y*y, M*M) + F(2*a*r, d)) % 1
            B = (F(y**3, M*M) + F(3*a*(a*M+2*c)*r, d*d)) % 1
            pts.setdefault(A, set()).add(B)
        okg = len(pts) == d and all(len(v) == d for v in pts.values())
        for A, v in pts.items():
            vs = sorted(v); gaps = {(vs[(i+1) % d] - vs[i]) % 1 for i in range(d)}
            okg = okg and gaps == {F(1, d)}
        bad2 += not okg
print(f"Lemma 1: {cnt} checks x 2 congruences, mismatches {bad}; Lemma 3 mismatches {bad3}; Lemma 2 grid: {cnt2} cases, failures {bad2}")
