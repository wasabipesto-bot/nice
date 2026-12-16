# reading B: exact ends J, K from the definitions (no formula from XII5 used)
from math import gcd

def low_digits(num, den, b):
    """generator of b-adic digits of num/den (gcd(den,b)=1), digit 0 first; exact iteration."""
    inv = pow(den % b, -1, b)
    N = num
    while True:
        d = (N * inv) % b
        yield d
        N = (N - d * den) // b

def high_digits(num, den, b):
    """digits after the point of num/den, 0 <= num < den: digit 1 first."""
    r = num
    while True:
        r *= b
        yield r // den
        r %= den

def J(x, m, cap=None):
    b = m + 1
    L = -(-b // 5)
    lim = L - 1 if cap is None else min(L - 1, cap)
    sq = low_digits(x * x, m * m, b)
    cu = low_digits(-x ** 3, m ** 3, b)
    seen = set()
    v = 0
    while v < lim:
        a = next(sq); c = next(cu)
        if a in seen or c in seen or a == c:
            return v
        seen.add(a); seen.add(c)
        v += 1
    return v

def K(x, m, cap=None):
    b = m + 1
    L = -(-b // 5)
    lim = L - 1 if cap is None else min(L - 1, cap)
    # precompute leading zeros
    def lz(num, den):
        z = 0
        for d in high_digits(num, den, b):
            if d: return z
            z += 1
    z2 = lz(x * x, m * m); z3 = lz(x ** 3, m ** 3)
    sq = list()
    sqg = high_digits(x * x, m * m, b); cug = high_digits(x ** 3, m ** 3, b)
    sqd = [None]; cud = [None]  # 1-indexed
    def sqdig(j):
        while len(sqd) <= j: sqd.append(next(sqg))
        return sqd[j]
    def cudig(j):
        while len(cud) <= j: cud.append(next(cug))
        return cud[j]
    seen = set()
    best = 0
    u = 1
    # at u: square digits z2+1..u-3, cube digits z3+1..u-4
    while u <= lim:
        ok = True
        js = u - 3
        if js >= z2 + 1:
            a = sqdig(js)
            if a in seen: ok = False
            else: seen.add(a)
        jc = u - 4
        if ok and jc >= z3 + 1:
            c = cudig(jc)
            if c in seen: ok = False
            else: seen.add(c)
        if not ok: break
        best = u
        u += 1
    return max(7, best)
