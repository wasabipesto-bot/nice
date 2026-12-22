"""Shared helpers for the 2026-12-22 wall consultation tests (standard library only)."""


def ndig(x, b):
    c = 0
    while x:
        x //= b
        c += 1
    return max(c, 1)


def digits(x, b, width=None):
    out = []
    while x:
        x, r = divmod(x, b)
        out.append(r)
    if width is not None:
        out += [0] * (width - len(out))
    return out  # out[t] = digit t


def root_range(b):
    """[lo, hi) of n with l(n^2) + l(n^3) == b (the function is nondecreasing in n)."""
    f = lambda n: ndig(n * n, b) + ndig(n ** 3, b)
    lo, hi = 1, 1
    while f(hi) < b:
        hi *= 2
    a, c = 1, hi  # first n with f >= b
    while a < c:
        m = (a + c) // 2
        if f(m) >= b:
            c = m
        else:
            a = m + 1
    first = a
    a, c = first, hi * 2  # first n with f > b
    while f(c) <= b:
        c *= 2
    while a < c:
        m = (a + c) // 2
        if f(m) > b:
            c = m
        else:
            a = m + 1
    if f(first) != b:
        return first, first
    return first, a


def in_A(n, b):
    return (n * n * (n + 1)) % (b - 1) == (b * (b - 1) // 2) % (b - 1)
