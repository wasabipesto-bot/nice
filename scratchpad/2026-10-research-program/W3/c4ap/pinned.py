#!/usr/bin/env python3
"""Own transcription of the pinned definitions of conjecture 4 (Statements.lean, Basic.lean), C4-AP.

Functions mirror the Lean names. Self-test: `pinned.py selftest BMAX` prints Z = |joinOutput| on complete
valid lists for 2 <= b <= BMAX, and checks the four-condition form (Lemma 1.1 of C4.3) on every pair.
"""
import sys


def digits(b, x):            # Nat.digits: least significant first, [] for 0
    out = []
    while x:
        out.append(x % b)
        x //= b
    return out


def length(b, x):
    return len(digits(b, x))


def dig(b, x, i):
    return x // b ** i % b


def low_digits(b, x, k):
    return [dig(b, x, i) for i in range(k)]


def root_len(b):
    return (b + 3) // 5


def root_bound(b, e1=2, e2=3):
    return (b - 2) // (e1 + e2) + 1


def in_A(b, n):
    if not n < b ** root_bound(b):
        return False
    if length(b, n * n) + length(b, n ** 3) != b:
        return False
    m = b - 1
    if m == 0:
        return True
    return (n * n + n ** 3) % m == (b * (b - 1) // 2) % m


def common_top(b, u, v, k):
    if length(b, u) != length(b, v):
        return []
    du, dv = digits(b, u)[::-1], digits(b, v)[::-1]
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
    return (low_digits(b, n * n, s) + low_digits(b, n ** 3, s)
            + common_top(b, (x * B) ** 2, (x * B + B - 1) ** 2, s)
            + common_top(b, (x * B) ** 3, (x * B + B - 1) ** 3, s))


def join_window(b, x, y):
    s = root_len(b) // 2
    n = x * b ** s + y
    L = root_len(b)
    return [dig(b, n ** 3, L + i) for i in range(s)]


def join_passes(b, x, y):
    s = root_len(b) // 2
    if not in_A(b, x * b ** s + y):
        return False
    f = forced_digits(b, x, y)
    if len(set(f)) != len(f):
        return False
    w = set(join_window(b, x, y))
    return not any(d in w for d in f)


def valid_ranges(b):
    L = root_len(b)
    s = L // 2
    return range(b ** (L - s - 1), b ** (L - s)), range(b ** s)


# ---- the four-condition form (Lemma 1.1 of W3/C4-PROVE.md), used by the fast programs ----

def D_list(b, x):
    s = root_len(b) // 2
    B = b ** s
    return (common_top(b, (x * B) ** 2, (x * B + B - 1) ** 2, s)
            + common_top(b, (x * B) ** 3, (x * B + B - 1) ** 3, s))


def E_list(b, y):
    s = root_len(b) // 2
    B = b ** s
    return low_digits(b, y * y % B, s) + low_digits(b, y ** 3 % B, s)


def n_bounds(b):
    """n_lo, n_hi: least n <= b^L with lambda(n) >= b, resp. >= b + 1 (b^L if none)."""
    L = root_len(b)
    top = b ** L

    def lam(n):
        return length(b, n * n) + length(b, n ** 3)

    def least(t):
        lo, hi = 0, top          # invariant: answer in [lo, hi]
        while lo < hi:
            mid = (lo + hi) // 2
            if lam(mid) >= t:
                hi = mid
            else:
                lo = mid + 1
        return lo
    return least(b), least(b + 1)


def residues_ok(b):
    m = b - 1
    if m <= 1:
        return {0}
    t = (b * (b - 1) // 2) % m
    return {r for r in range(m) if (r * r + r ** 3) % m == t}


def passes4(b, x, y, nlo, nhi, R):
    s = root_len(b) // 2
    B = b ** s
    L = root_len(b)
    n = x * B + y
    if not (nlo <= n < nhi):
        return False
    if (x + y) % (b - 1 if b > 2 else 1) not in R:
        return False
    D, E = D_list(b, x), E_list(b, y)
    F = D + E
    if len(set(F)) != len(F):
        return False
    W = n ** 3 // b ** L % B
    win = set(low_digits(b, W, s))
    return not any(d in win for d in F)


def selftest(bmax):
    for b in range(2, bmax + 1):
        X, Y = valid_ranges(b)
        nlo, nhi = n_bounds(b)
        R = residues_ok(b)
        Z = 0
        for x in X:
            for y in Y:
                p = join_passes(b, x, y)
                q = passes4(b, x, y, nlo, nhi, R)
                if p != q:
                    print("MISMATCH", b, x, y, p, q)
                    return
                Z += p
        print(b, "pairs", len(X) * len(Y), "Z", Z)


if __name__ == "__main__":
    if sys.argv[1] == "selftest":
        selftest(int(sys.argv[2]))
