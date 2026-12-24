"""Direct transcription of the pinned definitions of conjecture 4.

Source: Z12/src-df752ab/conjectures/lean/NicenessConjectures/{Basic,Statements}.lean
(len, dig, lowDigits, rootLen, rootBound, lengthRoots, DigitSumOK, sieveRoots = A,
commonTop, forcedDigits, joinWindow, JoinPasses, JoinInput).  Natural-number
semantics: subtraction is truncated, b >= 2 throughout.
"""


def digits(b, x):
    """Nat.digits b x: least significant first, no leading zeros, digits b 0 = []."""
    out = []
    while x > 0:
        out.append(x % b)
        x //= b
    return out


def length(b, x):
    return len(digits(b, x))


def dig(b, x, i):
    return (x // b ** i) % b


def low_digits(b, x, k):
    return [dig(b, x, i) for i in range(k)]


def root_len(b):
    return (b + 3) // 5


def root_bound(b, e1, e2):
    return max(b - 2, 0) // (e1 + e2) + 1


def in_A(b, n):
    """n in A b = sieveRoots b 2 3."""
    if not n < b ** root_bound(b, 2, 3):
        return False
    if length(b, n ** 2) + length(b, n ** 3) != b:
        return False
    m = b - 1
    return (n ** 2 + n ** 3) % m == (b * (b - 1) // 2) % m


def common_top(b, u, v, k):
    du, dv = digits(b, u), digits(b, v)
    if len(du) != len(dv):
        return []
    out = []
    for p, q in zip(reversed(du), reversed(dv)):
        if p != q:
            break
        out.append(p)
    return out[:k]


def forced_digits(b, x, y):
    s = root_len(b) // 2
    B = b ** s
    n = x * B + y
    return (low_digits(b, n ** 2, s) + low_digits(b, n ** 3, s)
            + common_top(b, (x * B) ** 2, (x * B + B - 1) ** 2, s)
            + common_top(b, (x * B) ** 3, (x * B + B - 1) ** 3, s))


def join_window(b, x, y):
    s = root_len(b) // 2
    n = x * b ** s + y
    return [dig(b, n ** 3, root_len(b) + i) for i in range(s)]


def join_passes(b, x, y):
    s = root_len(b) // 2
    if not in_A(b, x * b ** s + y):
        return False
    f = forced_digits(b, x, y)
    if len(set(f)) != len(f):
        return False
    w = set(join_window(b, x, y))
    return not any(d in w for d in f)


def join_input(b, X, Y):
    L = root_len(b)
    s = L // 2
    return (len(set(X)) == len(X) and len(set(Y)) == len(Y)
            and all(b ** (L - s - 1) <= x < b ** (L - s) for x in X)
            and all(y < b ** s for y in Y))


# ---- the decomposition of section 1 of the report (used by the other scripts,
# ---- and compared with join_passes by selftest below)

def E_list(b, y):
    s = root_len(b) // 2
    return low_digits(b, y ** 2, s) + low_digits(b, y ** 3, s)


def D_list(b, x):
    s = root_len(b) // 2
    B = b ** s
    return (common_top(b, (x * B) ** 2, (x * B + B - 1) ** 2, s)
            + common_top(b, (x * B) ** 3, (x * B + B - 1) ** 3, s))


def window_value(b, x, y):
    L = root_len(b)
    s = L // 2
    n = x * b ** s + y
    return (n ** 3 // b ** L) % b ** s


def length_interval(b):
    """[n_lo, n_hi): the n < b^L with len(n^2) + len(n^3) = b."""
    L = root_len(b)

    def first(target):
        lo, hi = 0, b ** L
        while lo < hi:
            mid = (lo + hi) // 2
            if length(b, mid ** 2) + length(b, mid ** 3) >= target:
                hi = mid
            else:
                lo = mid + 1
        return lo
    return first(b), first(b + 1)


def residues(b):
    m = b - 1
    t = (b * (b - 1) // 2) % m
    return {r for r in range(m) if (r * r + r ** 3) % m == t}


def passes_decomposed(b, x, y, interval=None, res=None):
    L = root_len(b)
    s = L // 2
    B = b ** s
    n = x * B + y
    lo, hi = interval if interval else length_interval(b)
    R = res if res is not None else residues(b)
    if not lo <= n < hi:
        return False
    if (x + y) % (b - 1) not in R:
        return False
    E, D = E_list(b, y), D_list(b, x)
    F = E + D
    if len(set(F)) != len(F):
        return False
    W = window_value(b, x, y)
    wd = {dig(b, W, i) for i in range(s)}
    return not any(d in wd for d in F)


def selftest(bmax=17):
    """Compare join_passes with passes_decomposed on every valid pair, b = 2..bmax."""
    tot = npass = 0
    for b in range(2, bmax + 1):
        L = root_len(b)
        s = L // 2
        B, U = b ** s, b ** (L - s)
        iv, R = length_interval(b), residues(b)
        for x in range(U // b, U):
            for y in range(B):
                a = join_passes(b, x, y)
                c = passes_decomposed(b, x, y, iv, R)
                assert a == c, (b, x, y, a, c)
                tot += 1
                npass += a
    return tot, npass


if __name__ == "__main__":
    import sys
    bmax = int(sys.argv[1]) if len(sys.argv) > 1 else 17
    print("selftest b<=%d: pairs %d, passing %d, decomposition agrees on all" % ((bmax,) + selftest(bmax)))
