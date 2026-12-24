# My own transcription of the pinned digit definitions (Basic.lean, Statements.lean).
# Written for the second referee of C4-QC / C4-QE; not taken from any other file.

def digits(b, n):
    """Nat.digits b n: least significant first; zero has none."""
    out = []
    while n > 0:
        out.append(n % b)
        n //= b
    return out

def ln(b, n):
    return len(digits(b, n))

def dig(b, n, i):
    return (n // b ** i) % b

def low_digits(b, n, k):
    return [dig(b, n, i) for i in range(k)]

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

def root_len(b):
    return (b + 3) // 5

def params(b):
    L = root_len(b)
    s = L // 2
    e = L - 2 * s
    return L, s, e

def join_window(b, x, y):
    L, s, e = params(b)
    n = x * b ** s + y
    return [dig(b, n ** 3, L + i) for i in range(s)]

def vp(n, p):
    if n == 0:
        return None  # infinite
    k = 0
    while n % p == 0:
        n //= p
        k += 1
    return k

def prime_factors(n):
    f = {}
    d = 2
    while d * d <= n:
        while n % d == 0:
            f[d] = f.get(d, 0) + 1
            n //= d
        d += 1
    if n > 1:
        f[n] = f.get(n, 0) + 1
    return f
