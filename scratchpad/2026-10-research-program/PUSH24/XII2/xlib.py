"""XII-2 library (2026-12-12), standard library only, written from the definitions (not from the liaison's lib.py).

J(c): low end. n = c(b^v - 1)/m is congruent to -c/m mod b^v, so the low v digits of n^2, n^3 are the low v digits of
      the b-adic integers c^2/m^2 and -c^3/m^3; computed here as c^2 * m^-2 mod b^V (modular inverse), not by carries.
K(a): high end, the C12 definition: forced digits = digits 1..u-3 of (a/m)^2 and 1..u-4 of (a/m)^3 after the point,
      leading zeros removed; K = largest u <= L-1 with the forced digits distinct, K >= 7 by convention, K(m) = 2.
Family F(m): 4 | m, M = m/4, x = 2r, 0 < r < 2M, r^3 = t (mod 2M), t in {+-1, +-2}  (x^3 = P m + 8t with 4 | P).
"""

def digits(x, b, n=None):
    """base-b digits of x >= 0, low first, divide and conquer; padded/truncated to n if given."""
    if n is None:
        n = 1
        while b ** n <= x:
            n *= 2
    out = []
    def rec(y, k):  # emit exactly k digits of y (y < b^k)
        if k <= 32:
            for _ in range(k):
                y, r = divmod(y, b); out.append(r)
            return
        h = k // 2
        hi, lo = divmod(y, pw(h))
        rec(lo, h); rec(hi, k - h)
    cache = {}
    def pw(h):
        if h not in cache:
            cache[h] = b ** h
        return cache[h]
    rec(x % b ** n, n)
    if x >= b ** n and n is not None:
        pass
    return out

def ndig(x, b):
    n = 0; y = 1
    while y <= x:
        y *= b; n += 1
    return n

def low_digits(b, c, V):
    """first V digits (low first) of the b-adic c^2/m^2 and -c^3/m^3."""
    m = b - 1; B = b ** V
    i2 = pow(m * m, -1, B); i3 = pow(m ** 3, -1, B)
    s = (c * c * i2) % B
    q = (-(c ** 3) * i3) % B
    return digits(s, b, V), digits(q, b, V)

def J(b, c, L):
    V = L - 1
    S, C = low_digits(b, c, V)
    seen = set(); v = 0
    for j in range(V):
        s, q = S[j], C[j]
        if s == q or s in seen or q in seen:
            break
        seen.add(s); seen.add(q); v = j + 1
    return v

def high_digits(b, a, N):
    """digits 1..N after the point of (a/m)^2 and (a/m)^3 (index 0 = digit 1)."""
    m = b - 1; B = b ** N
    s = (a * a * B) // (m * m) % B
    q = (a ** 3 * B) // (m ** 3) % B
    return digits(s, b, N)[::-1], digits(q, b, N)[::-1]

def K(b, a, L):
    m = b - 1
    if a == m:
        return min(2, L - 1)
    if L - 1 < 8:
        return L - 1
    N = L
    S, C = high_digits(b, a, N)
    z2 = 0
    while S[z2] == 0: z2 += 1
    z3 = 0
    while C[z3] == 0: z3 += 1
    # forced digits at u: square indices z2 .. u-4 (digit numbers z2+1..u-3), cube z3 .. u-5
    def ok(u):
        vals = S[z2:u - 3] + C[z3:u - 4]
        return len(vals) == len(set(vals))
    if not ok(8):
        return 7
    u = 8
    while u < L - 1 and ok(u + 1):  # incremental would be faster; fine for tests
        u += 1
    return u

def K_fast(b, a, L):
    """same as K, incremental."""
    m = b - 1
    if a == m:
        return min(2, L - 1)
    if L - 1 < 8:
        return L - 1
    S, C = high_digits(b, a, L)
    z2 = 0
    while S[z2] == 0: z2 += 1
    z3 = 0
    while C[z3] == 0: z3 += 1
    vals = S[z2:5] + C[z3:4]
    if len(vals) != len(set(vals)):
        return 7
    seen = set(vals); u = 8
    while u < L - 1:
        d1 = S[u - 3]; d2 = C[u - 4]   # new digits when u -> u+1: square digit number u-2, cube u-3
        if d1 in seen or d2 in seen or d1 == d2:
            break
        seen.add(d1); seen.add(d2); u += 1
    return u

def family(b):
    """[(x, t, p)] for the g = 4, tau = 8t, 4 | P family; empty unless 4 | m."""
    m = b - 1
    if m % 4:
        return []
    M = m // 4; out = []
    for r in range(1, 2 * M):
        c3 = pow(r, 3, 2 * M)
        for t in (1, -1, 2, -2):
            if c3 == t % (2 * M):
                out.append((2 * r, t, (r ** 3 - t) // (2 * M)))
    return out

def factor(n):
    f = {}; d = 2
    while d * d <= n:
        while n % d == 0:
            f[d] = f.get(d, 0) + 1; n //= d
        d += 1 if d == 2 else 2
    if n > 1:
        f[n] = f.get(n, 0) + 1
    return f

def is_prime(n):
    if n < 2: return False
    return factor(n) == {n: 1}

def K_atleast(b, a, L, need):
    """True iff K(a) >= need (need >= 9), by long division with early exit; same definition as K."""
    m = b - 1; m2 = m * m; m3 = m2 * m
    if a == m or L - 1 < 8:
        return K(b, a, L) >= need
    r2, r3 = a * a, a ** 3
    S = []; C = []
    def nxt2():
        nonlocal r2
        r2 *= b; S.append(r2 // m2); r2 %= m2
    def nxt3():
        nonlocal r3
        r3 *= b; C.append(r3 // m3); r3 %= m3
    for _ in range(5): nxt2()
    for _ in range(4): nxt3()
    z2 = 0
    while S[z2] == 0: z2 += 1
    z3 = 0
    while C[z3] == 0: z3 += 1
    vals = S[z2:5] + C[z3:4]
    if len(vals) != len(set(vals)):
        return 7 >= need
    seen = set(vals); u = 8
    while u < need:
        nxt2(); nxt3()
        d1 = S[u - 3]; d2 = C[u - 4]
        if d1 in seen or d2 in seen or d1 == d2:
            return False
        seen.add(d1); seen.add(d2); u += 1
    return True
