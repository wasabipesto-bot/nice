# Shared helpers for the Theorem 1 referee tests (standard library only).

def ndig(x, b):
    c = 0
    while x:
        x //= b
        c += 1
    return c


def root_interval(b):
    """Return (s, e): the roots of base b are exactly the integers s <= n < e."""
    f = lambda n: ndig(n * n, b) + ndig(n ** 3, b)
    hi = b ** ((b + 3) // 5 + 1)

    def first(pred):
        a, c = 1, hi
        while a < c:
            m = (a + c) // 2
            if pred(m):
                c = m
            else:
                a = m + 1
        return a

    return first(lambda n: f(n) >= b), first(lambda n: f(n) > b)


def digit(x, t, b):
    return (x // b ** t) % b


def floor_sum(n, m, a, c):
    """sum_{i=0}^{n-1} floor((a*i + c)/m) for integers n >= 0, m > 0 (any sign of a, c)."""
    if n <= 0:
        return 0
    ans = 0
    while True:
        if a < 0 or a >= m:
            q, a = divmod(a, m)
            ans += q * n * (n - 1) // 2
        if c < 0 or c >= m:
            q, c = divmod(c, m)
            ans += q * n
        y_max = a * n + c
        if y_max < m:
            return ans
        n, c = divmod(y_max, m)
        m, a = a, m


def forms(e, a, T, P, b, H):
    """Tangent data for n = a + u, 0 <= u < T, power e, lowest tested position P.
    Returns (N0, S, EM, M): G(u) = (N0 + S*u)/M, E = EM/M, with G <= (a+u)^e / M <= G + E
    on the block (the bounds of the source: E2 = T^2/b^P, E3 = 3*H*T^2/b^P)."""
    M = b ** P
    if e == 2:
        return a * a, 2 * a, T * T, M
    return a ** 3, 3 * a * a, 3 * H * T * T, M


def count_pts_prefix(m, N0, S, EM, M):
    """# of u in [0, m) with an integer z, N0+S*u <= z*M <= N0+S*u+EM (valid when EM < M:
    at most one z per u)."""
    return floor_sum(m, M, S, N0 + EM) - floor_sum(m, M, S, N0 - 1)


def extreme_points(T, N0, S, EM, M):
    """First and last u in [0,T) carrying a point of S, by floor sums + binary search
    (no enumeration). Returns None if S is empty."""
    tot = count_pts_prefix(T, N0, S, EM, M)
    if tot == 0:
        return None

    def first_with(k):  # smallest m with prefix count >= k  -> u = m-1
        lo, hi = 1, T
        while lo < hi:
            mid = (lo + hi) // 2
            if count_pts_prefix(mid, N0, S, EM, M) >= k:
                hi = mid
            else:
                lo = mid + 1
        return lo - 1

    u1 = first_with(1)
    u2 = first_with(tot)
    z1 = -((-(N0 + S * u1)) // M)  # ceil
    z2 = -((-(N0 + S * u2)) // M)
    return (u1, z1), (u2, z2)
