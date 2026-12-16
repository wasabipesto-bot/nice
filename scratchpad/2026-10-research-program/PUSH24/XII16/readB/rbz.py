"""Reading B's own exact helpers (no code shared with the prover).

Z(k) = floor(b * {F(k)/m}), F(k) = X*C(k,2) + X*k/m + X/m^2, computed as
num(k) = X*(C(k,2)*m^2 + k*m + 1) mod m^3, Z = floor(b*num/m^3).
"""
from math import gcd, isqrt


def Zfun(m, x):
    X = x ** 3
    M3 = m ** 3
    b = m + 1

    def Z(k):
        c2 = k * (k - 1) // 2
        num = (X * (c2 * m * m + k * m + 1)) % M3
        return (b * num) // M3
    return Z


def digits_frac(num, den, b, n):
    """first n digits after the point of num/den in base b (0 <= num < den)"""
    out = []
    r = num
    for _ in range(n):
        r *= b
        out.append(r // den)
        r %= den
    return out


def low_digits_neg(R, Q, b, n):
    """low n b-adic digits of -R/Q, gcd(Q,b)=1: y with y*Q = -R mod b^n"""
    bn = b ** n
    y = (-R * pow(Q, -1, bn)) % bn
    out = []
    for _ in range(n):
        out.append(y % b)
        y //= b
    return out


def divisors(n):
    ds = []
    i = 1
    while i * i <= n:
        if n % i == 0:
            ds.append(i)
            if i * i != n:
                ds.append(n // i)
        i += 1
    return sorted(ds)


def factor(n):
    f = {}
    p = 2
    while p * p <= n:
        while n % p == 0:
            f[p] = f.get(p, 0) + 1
            n //= p
        p += 1 if p == 2 else 2
    if n > 1:
        f[n] = f.get(n, 0) + 1
    return f


def is_prime(n):
    if n < 2:
        return False
    for p in (2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37):
        if n % p == 0:
            return n == p
    d, s = n - 1, 0
    while d % 2 == 0:
        d //= 2
        s += 1
    for a in (2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37):
        y = pow(a, d, n)
        if y in (1, n - 1):
            continue
        for _ in range(s - 1):
            y = y * y % n
            if y == n - 1:
                break
        else:
            return False
    return True
