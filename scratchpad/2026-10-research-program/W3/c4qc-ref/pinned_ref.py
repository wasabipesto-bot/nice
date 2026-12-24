"""Referee's own transcription of the pinned definitions (Basic.lean, Statements.lean),
written from the Lean text, not from any other program of the record."""


def digits(b, x):
    """Nat.digits b x: least significant first, no leading zeros, digits 0 = []."""
    out = []
    while x > 0:
        out.append(x % b)
        x //= b
    return out


def ln(b, x):
    return len(digits(b, x))


def dig(b, x, i):
    return x // b ** i % b


def low_digits(b, x, k):
    return [dig(b, x, i) for i in range(k)]


def root_len(b):
    return (b + 3) // 5


def root_bound(b):
    return (b - 2) // 5 + 1


def in_A(b, n):
    if not n < b ** root_bound(b):
        return False
    if ln(b, n ** 2) + ln(b, n ** 3) != b:
        return False
    m = b - 1
    return (n ** 2 + n ** 3) % m == (b * (b - 1) // 2) % m


def common_top(b, u, v, k):
    if ln(b, u) != ln(b, v):
        return []
    du = list(reversed(digits(b, u)))
    dv = list(reversed(digits(b, v)))
    out = []
    for p, q in zip(du, dv):
        if p != q:
            break
        out.append(p)
    return out[:k]


def params(b):
    L = root_len(b)
    s = L // 2
    return L, s, b ** s


def forced_digits(b, x, y):
    L, s, B = params(b)
    n = x * B + y
    return (low_digits(b, n ** 2, s) + low_digits(b, n ** 3, s)
            + common_top(b, (x * B) ** 2, (x * B + B - 1) ** 2, s)
            + common_top(b, (x * B) ** 3, (x * B + B - 1) ** 3, s))


def join_window(b, x, y):
    L, s, B = params(b)
    n = x * b ** s + y
    return [dig(b, n ** 3, L + i) for i in range(s)]


def join_passes(b, x, y):
    L, s, B = params(b)
    n = x * B + y
    if not in_A(b, n):
        return False
    f = forced_digits(b, x, y)
    if len(set(f)) != len(f):
        return False
    w = join_window(b, x, y)
    return all(d not in w for d in f)


def valid_x_range(b):
    L, s, B = params(b)
    return b ** (L - s - 1), b ** (L - s)


# pieces used by the reduced condition (definitions of the record: E, D, win)
def E(b, y):
    L, s, B = params(b)
    return low_digits(b, y ** 2, s) + low_digits(b, y ** 3, s)


def D(b, x):
    L, s, B = params(b)
    return (common_top(b, (x * B) ** 2, (x * B + B - 1) ** 2, s)
            + common_top(b, (x * B) ** 3, (x * B + B - 1) ** 3, s))


def win(b, m):
    L, s, B = params(b)
    return [dig(b, m ** 3, L + i) for i in range(s)]
