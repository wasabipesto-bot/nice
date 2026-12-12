"""Shared helpers for X2 experiments (standard library only)."""


def ndig(v, b):
    c = 0
    while v:
        v //= b; c += 1
    return c


def nice_range(b):
    f = lambda n: ndig(n * n, b) + ndig(n ** 3, b)
    lo, hi = 1, b ** b
    while lo < hi:  # min n with f >= b
        m = (lo + hi) // 2
        if f(m) >= b:
            hi = m
        else:
            lo = m + 1
    nmin = lo
    if f(nmin) != b:
        return None
    lo, hi = nmin, b ** b
    while lo < hi:  # max n with f <= b
        m = (lo + hi + 1) // 2
        if f(m) <= b:
            lo = m
        else:
            hi = m - 1
    return nmin, lo


def is_nice(n, b):
    seen = 0
    for v in (n * n, n ** 3):
        while v:
            d = v % b; v //= b
            if seen >> d & 1:
                return False
            seen |= 1 << d
    return seen == (1 << b) - 1
