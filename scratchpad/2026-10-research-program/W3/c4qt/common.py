# Common definitions for C4QT (own transcription; pinned parameters as in W3/C4-Q.md section 1).
# L = floor((b+3)/5), s = L // 2, e = L - 2s, U = b^(s+e) (prefixes x in [U/b, U)), B = b^s (suffixes y in [0, B)).
# (C): (b^s x + y)^3 == y^3 (mod b^(L+s)).
# Local classification (Theorem C of C4-QT.md): at a prime p | b with a = v_p(b), t = [p == 3],
#   (S)_p: 3 v(x) >= a e, 2 v(x) + v(y) + t >= a (s + e), v(x) + 2 v(y) + t >= a (2s + e)   (v(0) = infinity)
#   (L)_p: e = 1, p = 1 mod 3, 3 v(x) < a, v(y) = a s + v(x), and
#          Q(c x', y') = (c x')^2 + 3 (c x') y' + 3 y'^2 == 0 mod p^(a - 3 v(x)),
#          c = (b / p^a)^s, x' = x / p^v(x), y' = y / p^v(y).
#   (C) at p  <=>  (S)_p or (L)_p.

def params(b):
    L = (b + 3) // 5
    s = L // 2
    e = L - 2 * s
    return L, s, e

def factor(n):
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

def vp(n, p):
    if n == 0:
        return None
    k = 0
    while n % p == 0:
        n //= p
        k += 1
    return k

def cong(b, x, y):
    L, s, e = params(b)
    z = x * b ** s
    return ((z + y) ** 3 - y ** 3) % (b ** (L + s)) == 0

def S_local(p, a, s, e, vx, vy):
    """(S)_p from valuations; vy None means y = 0."""
    t = 1 if p == 3 else 0
    if 3 * vx < a * e:
        return False
    if vy is None:
        return True
    return 2 * vx + vy + t >= a * (s + e) and vx + 2 * vy + t >= a * (2 * s + e)

def L_local(b, p, a, s, e, x, y):
    """(L)_p evaluated from the integers."""
    if e != 1 or p % 3 != 1 or y == 0:
        return False
    vx, vy = vp(x, p), vp(y, p)
    if 3 * vx >= a or vy != a * s + vx:
        return False
    k = a - 3 * vx
    m = p ** k
    c = pow(b // p ** a, s, m)
    xp = (x // p ** vx) % m
    yp = (y // p ** vy) % m
    u = (c * xp) % m
    return (u * u + 3 * u * yp + 3 * yp * yp) % m == 0

def cong_local(b, x, y):
    L, s, e = params(b)
    f = factor(b)
    for p, a in f.items():
        if not (S_local(p, a, s, e, vp(x, p), vp(y, p)) or L_local(b, p, a, s, e, x, y)):
            return False
    return True
