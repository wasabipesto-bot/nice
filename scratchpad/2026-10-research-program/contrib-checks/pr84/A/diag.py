# PR 84 referee A: the diagonal application, brute force over small moduli.
# For every m in [9, 2500], unit x, Z in {1,-1}, Q in 1..6, r in 1..12 with Q(x^3 - Z) = 0 mod m and
# m | r Q^2 (x^2 - 1): D = gcd(m, rQ^2), h = m/gcd(m, x - Z). Check h | D; if h = 1 then x in {1, m-1};
# if h >= 2 then x = Z + a N with N = m/h, 1 <= a < h, gcd(a, h) = 1.  Also check the step
# "x^3 = Z and x^2 = 1 mod m/D" separately (it needs gcd(m,Q) | D).
from math import gcd
cnt = dict(cases=0, h1=0, hge2=0)
maxh = {}
for m in range(9, 2501):
    for x in range(1, m):
        if gcd(x, m) != 1: continue
        for Z in (1, -1):
            q0 = m // gcd(m, x ** 3 - Z)
            if q0 > 6: continue
            for Q in range(q0, 7, q0):
                if (Q * (x ** 3 - Z)) % m: continue
                for r in range(1, 13):
                    if (r * Q * Q * (x * x - 1)) % m: continue
                    cnt['cases'] += 1
                    D = gcd(m, r * Q * Q)
                    M = m // D
                    assert (x ** 3 - Z) % M == 0 and (x * x - 1) % M == 0
                    G = gcd(m, x - Z); h = m // G
                    assert D % h == 0, (m, x, Z, Q, r)
                    if h == 1:
                        assert x in (1, m - 1); cnt['h1'] += 1
                    else:
                        N = m // h
                        assert (x - Z) % N == 0
                        a = (x - Z) // N
                        assert 1 <= a < h and gcd(a, h) == 1, (m, x, Z, Q, r, a, h)
                        cnt['hge2'] += 1
                        maxh[(Q, r)] = max(maxh.get((Q, r), 0), h)
print(cnt)
print("largest h seen per (Q, r) for Q <= 3, r <= 10:",
      {k: v for k, v in sorted(maxh.items()) if k[0] <= 3 and k[1] <= 10})
