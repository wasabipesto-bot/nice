"""Referee's own transcription of the pinned definitions (conjecture 4), written from
W3/C4-PROVE.md section 1 (notation, Lemma 1.1 statement) and the Lean names it cites.
Independent of W3/c4a/pinned.py and of W3/c4wqr/ (not imported)."""


def ndigits(b, m):          # Nat.digits, least significant first, [] for 0
    out = []
    while m:
        m, r = divmod(m, b)
        out.append(r)
    return out


def dig(b, m, i):
    return (m // b ** i) % b


def params(b):
    L = (b + 3) // 5
    s = L // 2
    e = L - 2 * s
    return L, s, e, b ** s, b ** (s + e)   # L, s, e, B, U


def common_top(b, u, v, k):
    du, dv = ndigits(b, u), ndigits(b, v)
    if len(du) != len(dv):
        return []
    out = []
    for p, q in zip(du[::-1], dv[::-1]):
        if p != q or len(out) == k:
            break
        out.append(p)
    return out


def Dl(b, x):
    L, s, e, B, U = params(b)
    a, c = x * B, x * B + B - 1
    return common_top(b, a * a, c * c, s) + common_top(b, a ** 3, c ** 3, s)


def El(b, y):
    L, s, e, B, U = params(b)
    return [dig(b, y * y, i) for i in range(s)] + [dig(b, y ** 3, i) for i in range(s)]


def lam(b, n):
    return len(ndigits(b, n * n)) + len(ndigits(b, n ** 3))


def in_A(b, n):
    L = (b + 3) // 5
    rb = max(b - 2, 0) // 5 + 1          # rootBound b 2 3
    if n >= b ** rb:
        return False
    if lam(b, n) != b:
        return False
    m = b - 1
    return (n * n + n ** 3) % m == (b * (b - 1) // 2) % m


def joinpasses(b, x, y):
    """Direct pinned form: n in A b, forcedDigits Nodup, window disjoint from forced."""
    L, s, e, B, U = params(b)
    n = x * B + y
    if not in_A(b, n):
        return False
    f = [dig(b, n * n, i) for i in range(s)] + [dig(b, n ** 3, i) for i in range(s)] + Dl(b, x)
    if len(set(f)) != len(f):
        return False
    w = {dig(b, n ** 3, L + i) for i in range(s)}
    return not (w & set(f))


def nlo_nhi(b):
    L = (b + 3) // 5

    def first(t):
        lo, hi = 0, b ** L
        while lo < hi:
            mid = (lo + hi) // 2
            if lam(b, mid) >= t:
                hi = mid
            else:
                lo = mid + 1
        return lo
    return first(b), first(b + 1)


def Rb(b):
    m = b - 1
    t = (b * (b - 1) // 2) % m
    return {r for r in range(m) if (r * r + r ** 3) % m == t}


def window_val(b, x, y):
    L, s, e, B, U = params(b)
    n = x * B + y
    return (n ** 3 // b ** L) % B
