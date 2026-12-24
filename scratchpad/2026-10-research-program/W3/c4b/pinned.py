"""Direct transcription of the pinned Lean definitions (Statements.lean 62-122, Basic.lean).

Every function mirrors one Lean definition; nothing is optimised away.
Nat.digits b x: least significant first, no leading zeros, digits b 0 = [].
"""


def digits(b, x):
    out = []
    while x > 0:
        out.append(x % b)
        x //= b
    return out


def length(b, x):          # Lean: len
    return len(digits(b, x))


def dig(b, x, i):
    return x // b ** i % b


def low_digits(b, x, k):   # Lean: lowDigits
    return [dig(b, x, i) for i in range(k)]


def root_len(b):
    return (b + 3) // 5


def root_bound(b, e1=2, e2=3):
    return (b - 2) // (e1 + e2) + 1 if b >= 2 else 1


def in_A(b, n):
    """n in A b = sieveRoots b 2 3."""
    if not n < b ** root_bound(b):
        return False
    if length(b, n ** 2) + length(b, n ** 3) != b:
        return False
    m = b - 1
    if m == 0:
        return True
    return (n ** 2 + n ** 3) % m == (b * (b - 1) // 2) % m


def common_top(b, u, v, k):
    if length(b, u) != length(b, v):
        return []
    du = digits(b, u)[::-1]
    dv = digits(b, v)[::-1]
    out = []
    for p, q in zip(du, dv):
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
    n = x * b ** s + y
    if not in_A(b, n):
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


def join_output(b, X, Y):
    return [(x, y) for x in X for y in Y if join_passes(b, x, y)]


def clauses(b, x, y):
    """The three clauses separately: (in A, forced Nodup, window disjoint from forced)."""
    s = root_len(b) // 2
    n = x * b ** s + y
    f = forced_digits(b, x, y)
    w = set(join_window(b, x, y))
    return in_A(b, n), len(set(f)) == len(f), not any(d in w for d in f)
