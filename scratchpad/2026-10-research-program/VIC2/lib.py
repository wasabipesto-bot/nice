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


def root_interval(k):
    """[lo, hi) of n with len(n^2)+len(n^3) = b, by bisection on the integer conditions."""
    b = 1 << k
    L = L_of(b)
    lo0, hi0 = b ** (L - 1), b ** L
    # total length is nondecreasing in n; find first n with total >= b and first with total > b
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
    a = first(lambda n: tot(n) >= b)
    c = first(lambda n: tot(n) > b)
    return a, c


def windows(n, k):
    """Digit lists of the five natural windows (sq low, sq high, cube 0,1,2), least significant first."""
    b = 1 << k
    L = L_of(b)
    s = digits(n * n, k)[::-1]
    c = digits(n ** 3, k)[::-1]
    return [s[:L], s[L:], c[:L], c[L:2 * L], c[2 * L:]]
