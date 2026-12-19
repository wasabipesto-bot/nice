# Referee B, PR 102: §2 arithmetic and (5) on real digits (lines m x J K L g d Q t sgn ...).
# Checks: B = gcd(Q,t) = gcd(Q,m); e = gcd(m,Q^2 X) = d*gcd(m/d,Q^2); lcm(d,B) | e | gcd(dB^2, gQt);
# r(i,j) = m/gcd(m, Q^2 (i+jR) X) equals Z/gcd(Z, i+jR), Z = m/e, for |i|,|j| <= 6;
# (5): H0 = Z/r(L,n) divides L^3 t^2 + g n^3 Q^2 for 1 <= L <= 6, 1 <= |n| <= 6, gcd(L,n) = 1.
import sys
from math import gcd
def lcm(a, b): return a * b // gcd(a, b)
n = bad = 0
for fn in sys.argv[1:]:
    for line in open(fn):
        f = line.split()
        m, x = int(f[0]), int(f[1]); g, d, Q, t, sg = map(int, f[5:10])
        u = sg * t; X = x ** 3
        assert gcd(m, x * x) == g and gcd(m, X) == d and (Q * X // g - u) % m == 0
        A = (Q * X // g - u) // m; assert gcd(Q, A) == 1
        B = gcd(Q, t); ok = (B == gcd(Q, m))
        e = gcd(m, Q * Q * X); ok &= (e == d * gcd(m // d, Q * Q))
        em, ep = lcm(d, B), gcd(d * B * B, g * Q * t)
        ok &= (e % em == 0) and (ep % e == 0)
        Z = m // e; Mg = m // g; R = pow(x * x // g, -1, Mg)
        for i in range(-6, 7):
            for j in range(-6, 7):
                if i == 0 and j == 0: continue
                r1 = m // gcd(m, Q * Q * (i + j * R) * X)
                r2 = Z // gcd(Z, i + j * R)
                ok &= (r1 == r2)
        for L in range(1, 7):
            for nn in range(-6, 7):
                if nn == 0 or gcd(L, abs(nn)) != 1: continue
                H0 = gcd(Z, L + nn * R)
                ok &= ((L ** 3 * t * t + g * nn ** 3 * Q * Q) % H0 == 0)
        n += 1
        if not ok:
            bad += 1
            if bad < 10: print("FAIL", line.strip())
print("digits", n, "failures", bad)
