# Check the §2 reflection tests directly on the digits my sampler could not certify: find the centre from the
# congruence and look at the two pairs of cube digits. Cube digit D(k) = floor(b*{F(k)/m}) with
# F(k)/m = X C(k,2)/m + X k/m^2 + X/m^3 (k<0: low position -k-1; k>=1: high position k+1), checked against probe.py.
import sys
from math import gcd
sys.path.insert(0, sys.argv[1])
from probe import low_cube, high_cube
def Dk(x, m, k):
    b = m + 1; X = x ** 3; Q = m ** 3
    num = (X * k * (k - 1) // 2 * m * m + X * k * m + X) % Q
    return b * num // Q
def centred(a, m):
    a %= m; return a - m if a > m // 2 else a
for i in (14, 57, 58, 63):
    m = 9 << i; b = m + 1; E = -(-888 * m // 10000)
    # sanity of Dk against direct digits
    for x in (m - 2, 12345):
        assert all(Dk(x, m, -(k + 1)) == low_cube(x, m, k) for k in range(0, 30))
        assert all(Dk(x, m, k) == high_cube(x, m, k + 1) for k in range(1, 30))
    for x in (m - 2, 2 * (m // 3) - 2, m // 3 - 2, m // 3 + 2, 2 * (m // 3) + 2, 2, m - 3):
        X = x ** 3; d = gcd(X, m); Z = X // d
        done = False
        for q in range(1, 9):
            t = centred(q * Z, m); H = (q * Z - t) // m
            if abs(t) > 1000: continue
            if gcd(q, H) != 1: continue
            for side, lo_k, hi_k in (("low", -E + 2, -2), ("high", 2, E - 6)):
                if q % 2 == 0 and H % 2 == 1 and t % 4 == 2:
                    D = 2 if d == 9 else 9; M = m // (d * D)
                    # t(2z-1) + 2H == 0 mod M  (eta = 1, W = 0 at ends)
                    tt = t // 2  # odd
                    # 2 tt z == tt - H mod M/2
                    rhs = (tt - H) % (M // 2); assert rhs % 2 == 0
                    z0 = (rhs // 2) * pow(tt, -1, M // 4) % (M // 4)
                    z = z0 + ((lo_k + 2 * q * D) - z0 + (M // 4) - 1) // (M // 4) * (M // 4)
                    assert z + 2 * q * D <= hi_k
                    hits = [j for j in (1, 2) if Dk(x, m, z + j * q * D) == Dk(x, m, z - j * q * D)]
                    print(f"i={i} x=m-{m-x} d={d} q={q} t={t} integer test {side}: centre {z}, colliding j = {hits}")
                    done = True
                elif d == 8 and q % 2 == 1:
                    D = 9; M = m // 72
                    z0 = (-H) * pow(t, -1, M) % M
                    z = z0 + ((lo_k + 3 * q * D) - z0 + M - 1) // M * M
                    s = (q * D - 1) // 2
                    p1 = Dk(x, m, z - s) == Dk(x, m, z + s + 1)
                    p3 = Dk(x, m, z - 3 * s - 1) == Dk(x, m, z + 3 * s + 2)
                    print(f"i={i} x=m-{m-x} d={d} q={q} t={t} half-integer test {side}: centre {z}+1/2, pair1 {p1}, pair3 {p3}")
                    done = True
            if done: break
        if not done: print(f"i={i} x=m-{m-x} d={d}: no reflection test applies (q<=8)")
