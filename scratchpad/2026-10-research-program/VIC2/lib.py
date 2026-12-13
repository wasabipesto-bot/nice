"""Exact digit tools for base b = 2^k (VIC2). Standard library only."""


def L_of(b):
    return (b + 3) // 5


def digits(x, k):
    """Base-2^k digits of x, most significant first, as ints."""
    s = format(x, 'b')
    r = (-len(s)) % k
    s = '0' * r + s
    return [int(s[i:i + k], 2) for i in range(0, len(s), k)]


def chunks(x, k):
    s = format(x, 'b')
    r = (-len(s)) % k
    s = '0' * r + s
    return [s[i:i + k] for i in range(0, len(s), k)]


def nlen(x, k):
    return -(-x.bit_length() // k)


def in_Ib(n, k):
    b = 1 << k
    return nlen(n * n, k) + nlen(n * n * n, k) == b


def D(n, k):
    """Number of distinct base-2^k digit values among n^2 and n^3."""
    a = n * n
    return len(set(chunks(a, k)) | set(chunks(a * n, k)))


def D_checked(n, k):
    """Independent check by divmod loop."""
    b = 1 << k
    seen = set()
    for x in (n * n, n ** 3):
        while x:
            x, r = divmod(x, b)
            seen.add(r)
    return len(seen)


def iroot(x, r):
    """floor(x ** (1/r)) for integer x >= 0."""
    if x < 2:
        return x
    y = 1 << (-(-x.bit_length() // r))  # >= true root
    while True:
        z = ((r - 1) * y + x // y ** (r - 1)) // r
        if z >= y:
            break
        y = z
    while y ** r > x:
        y -= 1
    while (y + 1) ** r <= x:
        y += 1
    return y


def ceil_root(x, r):
    y = iroot(x, r)
    return y if y ** r == x else y + 1


def root_interval(k):
    """[lo, hi) of the n with len(n^2) + len(n^3) = b (closed form via integer roots)."""
    b = 1 << k
    L = L_of(b)
    lo, hi = None, None
    for l2 in (2 * L - 1, 2 * L):
        l3 = b - l2
        a = max(ceil_root(b ** (l2 - 1), 2), ceil_root(b ** (l3 - 1), 3))
        c = min(ceil_root(b ** l2, 2), ceil_root(b ** l3, 3))
        if a < c:
            lo = a if lo is None else min(lo, a)
            hi = c if hi is None else max(hi, c)
    return lo, hi


def root_interval_bisect(k):
    """Old bisection version (for checking at small k)."""
    b = 1 << k
    L = L_of(b)
    lo0, hi0 = b ** (L - 1), b ** L
    def first(pred):
        lo, hi = lo0, hi0
        while lo < hi:
            m = (lo + hi) // 2
            if pred(m):
                hi = m
            else:
                lo = m + 1
        return lo
    tot = lambda n: nlen(n * n, k) + nlen(n * n * n, k)
    return first(lambda n: tot(n) >= b), first(lambda n: tot(n) > b)


def windows(n, k):
    """Digit lists of the five natural windows (sq low, sq high, cube 0,1,2), least significant first."""
    b = 1 << k
    L = L_of(b)
    s = digits(n * n, k)[::-1]
    c = digits(n ** 3, k)[::-1]
    return [s[:L], s[L:], c[:L], c[L:2 * L], c[2 * L:]]
