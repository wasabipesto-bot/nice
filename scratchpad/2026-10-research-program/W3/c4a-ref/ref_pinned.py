"""Referee's own transcription of the pinned definitions of conjecture 4.

Written from Z12/src-df752ab/conjectures/lean/NicenessConjectures/{Basic,Statements}.lean
only (not from W3/c4a/pinned.py). Natural-number semantics: // is Lean's Nat division,
subtraction is truncated where Lean's is (marked tsub).
"""


def tsub(a, b):
    return a - b if a >= b else 0


def nat_digits(b, x):
    # Mathlib Nat.digits b x, least significant first, no leading zeros, [] for 0 (b >= 2)
    out = []
    while x > 0:
        out.append(x % b)
        x //= b
    return out


def length(b, x):  # len
    return len(nat_digits(b, x))


def dig(b, x, i):
    return x // b ** i % b


def low_digits(b, x, k):
    return [dig(b, x, i) for i in range(k)]


def root_len(b):
    return (b + 3) // 5


def root_bound(b, e1, e2):
    return tsub(b, 2) // (e1 + e2) + 1


def in_A(b, n):
    # sieveRoots b 2 3 = (range (b^rootBound)).filter (len n^2 + len n^3 = b) .filter DigitSumOK
    if not (n < b ** root_bound(b, 2, 3)):
        return False
    if length(b, n ** 2) + length(b, n ** 3) != b:
        return False
    m = tsub(b, 1)
    lhs = n ** 2 + n ** 3
    rhs = b * tsub(b, 1) // 2
    if m == 0:  # Nat.ModEq 0 a b : a = b ... (a % 0 = a); never hit for b >= 2
        return lhs == rhs
    return lhs % m == rhs % m


def common_top(b, u, v, k):
    if length(b, u) == length(b, v):
        ru = list(reversed(nat_digits(b, u)))
        rv = list(reversed(nat_digits(b, v)))
        out = []
        for p, q in zip(ru, rv):
            if p == q:
                out.append(p)
            else:
                break
        return out[:k]
    return []


def forced_digits(b, x, y):
    s = root_len(b) // 2
    B = b ** s
    n = x * B + y
    return (low_digits(b, n ** 2, s) + low_digits(b, n ** 3, s)
            + common_top(b, (x * B) ** 2, (x * B + B - 1) ** 2, s)
            + common_top(b, (x * B) ** 3, (x * B + B - 1) ** 3, s))
    # note: x*B + B - 1 is Nat arithmetic; B >= 1 so no truncation


def join_window(b, x, y):
    s = root_len(b) // 2
    n = x * b ** s + y
    L = root_len(b)
    return [dig(b, n ** 3, L + i) for i in range(s)]


def nodup(l):
    return len(set(l)) == len(l)


def join_passes(b, x, y):
    s = root_len(b) // 2
    n = x * b ** s + y
    if not in_A(b, n):
        return False
    f = forced_digits(b, x, y)
    if not nodup(f):
        return False
    w = join_window(b, x, y)
    return all(d not in w for d in f)


def join_output(b, X, Y):
    # (X ×ˢ Y) for lists: List.product, x-major order
    return [(x, y) for x in X for y in Y if join_passes(b, x, y)]


def join_input(b, X, Y):
    s = root_len(b) // 2
    L = root_len(b)
    return (nodup(X) and nodup(Y)
            and all(b ** tsub(tsub(L, s), 1) <= x < b ** tsub(L, s) for x in X)
            and all(y < b ** s for y in Y))


# conjecture 3 objects (for Proposition 3.2)
def cube_middle(b, n):
    L = root_len(b)
    return [dig(b, n ** 3, L + i) for i in range(L)]


def cube_exterior(b, n):
    L = root_len(b)
    return nat_digits(b, n ** 2) + [dig(b, n ** 3, i) for i in range(length(b, n ** 3))
                                    if (i < L or 2 * L <= i)]


def middle_uses_leftover(b, n):
    ext = cube_exterior(b, n)
    return nodup(ext) and all(d not in ext for d in cube_middle(b, n))
