"""Shared helpers for exact small-base tests (standard library only)."""


def ndig(m, b):
    c = 0
    while m:
        m //= b
        c += 1
    return c


def digits(m, b):
    out = []
    while m:
        out.append(m % b)
        m //= b
    return out  # little-endian


def rng(b):
    """Inclusive candidate interval [lo, hi] with len(n^2)+len(n^3) == b, or None."""
    def tot(n):
        return ndig(n * n, b) + ndig(n ** 3, b)
    z = 1
    while tot(z) < b:
        z *= 2
    l, h = 1, z
    while l < h:
        m = (l + h) // 2
        if tot(m) >= b:
            h = m
        else:
            l = m + 1
    if tot(l) != b:
        return None
    s = l
    h = 2 * z
    while tot(h) <= b:
        h *= 2
    l = s
    while l < h:
        m = (l + h + 1) // 2
        if tot(m) <= b:
            l = m
        else:
            h = m - 1
    return s, l


def is_nice(n, b):
    d = digits(n * n, b) + digits(n ** 3, b)
    return len(d) == b and len(set(d)) == b
