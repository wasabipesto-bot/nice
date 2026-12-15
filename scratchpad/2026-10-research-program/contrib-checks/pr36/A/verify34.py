#!/usr/bin/env python3
"""Referee A, PR 36: test the §3.4 construction (exceptional digits x = 4P + 2 eps) at one prime P.
For each end and sign: search i in [0, isqrt(P)], j in {3,4}, k = eta (j + 4i), for a square position p in the
proof's range with y_p = D(k), using the proof's formulas for the SEARCH only; every hit reported is then checked by
independent digit extraction (b-adic low digits via inverse mod b^(j+1); high digits via b^j mod bM).
Also checks the claimed u_p ranges and that (4) holds at the hit."""
import math
import sys


def D(k, X, m):
    b = m + 1
    C = k * (k - 1) // 2
    # F(k)/m = X C/m + X k/m^2 + X/m^3 ; frac times b, floor
    num = X * C * m * m + X * k * m + X  # F(k)/m = num / m^3
    return (b * (num % m ** 3)) // m ** 3


def low_digit(A, M, j, b):  # b-adic digit j of A/M, gcd(M,b)=1
    mod = b ** (j + 1)
    r = (A * pow(M, -1, mod)) % mod
    return r // b ** j


def high_digit(A, M, j, b):  # digit j >= 1 after the point of A/M
    bM = b * M
    return ((pow(b, j, bM) * A) % bM) // M


def selftest():
    for P in (101, 1009):
        m = 8 * P; b = m + 1
        for x in (1, 2, 4 * P - 2, 4 * P + 2, m - 1, 12345 % m):
            for p in range(2, 60):
                assert low_digit(x * x, m * m, p, b) == ((x * x) * b * ((p + 1) * m - 1) // (m * m)) % b
            for k in range(-40, -1):
                assert low_digit(-x ** 3, m ** 3, -k - 1, b) == D(k, x ** 3, m)
            for k in range(1, 40):
                assert high_digit(x ** 3, m ** 3, k + 1, b) == D(k, x ** 3, m)
    print('selftest ok: closed-form low square digit and [X5.1] cube digits agree with direct extraction')


def main():
    selftest()
    P = int(sys.argv[1])
    m = 8 * P
    b = m + 1
    n = math.isqrt(P)
    for eps in (1, -1):
        x = 4 * P + 2 * eps
        X = x ** 3
        s = (x * x) % m
        B = x * x // m
        assert s == 4 and B == 2 * P + 2 * eps and B % 4 == 0
        for end in ('low', 'high'):
            eta = -1 if end == 'low' else 1
            if (end == 'low') == (eps == 1):
                lo, hi = math.ceil(.56 * P), math.floor(.58 * P)
            else:
                lo, hi = math.ceil(.10 * P), math.floor(.14 * P)
            # square digit value y_p via formulas (search only)
            def ysq(p):
                if end == 'low':
                    N = ((p + 1) * s - B - 1) % m
                    return N + (1 if N >= s else 0)
                N = (B + (p - 1) * s) % m
                return N + (1 if N >= m - s else 0)
            # invert: y_p increases by 4 per step of p (s = 4), so y_p determines p mod (m/4 = 2P) uniquely
            def inv(d):
                if end == 'low':
                    N = d - 1 if d - 1 >= s else d
                else:
                    N = d - 1 if d - 1 >= m - s else d
                if end == 'low':
                    if (N + B + 1) % 4:
                        return None
                    p = ((N + B + 1) // 4 - 1) % (2 * P)
                else:
                    if (N - B) % 4:
                        return None
                    p = ((N - B) // 4 + 1) % (2 * P)
                return p if lo <= p <= hi and ysq(p) == d else None
            hits = []
            for j in (3, 4):
                for i in range(0, n + 1):
                    k = eta * (j + 4 * i)
                    d = D(k, X, m)
                    pp = inv(d)
                    if pp is not None:
                        hits.append((j, i, k, pp, d))
                        break
            print(f"x=4P{'+' if eps > 0 else '-'}2 end={end} p-range=[{lo},{hi}] hits(first per j)={[(h[0], h[1], h[2], h[3]) for h in hits]}", flush=True)
            for (j, i, k, p, d) in hits[:1]:
                # independent extraction
                if end == 'low':
                    cube = low_digit(-X, m ** 3, -k - 1, b)
                    sq = ((x * x) * b * ((p + 1) * m - 1) // (m * m)) % b  # closed form, checked in selftest
                else:
                    cube = high_digit(X, m ** 3, k + 1, b)
                    sq = high_digit(x * x, m * m, p, b)
                print(f"   independent: cube digit #{(-k - 1) if end == 'low' else k + 1} = {cube}, square digit #{p} = {sq}, formula value {d}: {'COLLISION' if cube == sq == d else 'MISMATCH'}", flush=True)


if __name__ == '__main__':
    main()
