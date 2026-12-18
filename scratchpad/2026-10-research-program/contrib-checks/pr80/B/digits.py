"""PR 80 referee B: class digits and scan jobs (own code, standard library only).
Class (g,Q,T): gcd(x^2,m)=g and Q x^3 = g m A +- T, i.e. Q x^3 = +-T (mod g m); well defined for x mod m.
"""
import random, sys, math

ROWS = [(3, 1, 9), (4, 1, 8), (4, 2, 16), (4, 1, 16), (7, 1, 49), (8, 1, 64)]


def factor(n):
    f = {}
    d = 2
    while d * d <= n:
        while n % d == 0:
            f[d] = f.get(d, 0) + 1
            n //= d
        d += 1 if d == 2 else 2
    if n > 1:
        f[n] = f.get(n, 0) + 1
    return f


def is_prime(n):
    if n < 2:
        return False
    for p in (2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37):
        if n % p == 0:
            return n == p
    d, s = n - 1, 0
    while d % 2 == 0:
        d //= 2; s += 1
    for a in (2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37):
        x = pow(a, d, n)
        if x in (1, n - 1):
            continue
        for _ in range(s - 1):
            x = x * x % n
            if x == n - 1:
                break
        else:
            return False
    return True


# --- polynomials over F_p, lists low->high ---
def ptrim(a):
    while a and a[-1] == 0:
        a.pop()
    return a

def pmod(a, f, p):
    a = ptrim([c % p for c in a]); f = ptrim(f[:])
    inv = pow(f[-1], p - 2, p)
    while len(a) >= len(f):
        c = a[-1] * inv % p; sh = len(a) - len(f)
        for i, fc in enumerate(f):
            a[sh + i] = (a[sh + i] - c * fc) % p
        ptrim(a)
    return a

def pmul(a, b, p):
    r = [0] * (len(a) + len(b) - 1) if a and b else []
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            r[i + j] = (r[i + j] + x * y) % p
    return r

def ppow(base, e, f, p):
    r = [1]; base = pmod(base, f, p)
    while e:
        if e & 1:
            r = pmod(pmul(r, base, p), f, p)
        base = pmod(pmul(base, base, p), f, p); e >>= 1
    return r

def pgcd(a, b, p):
    a = ptrim(a[:]); b = ptrim(b[:])
    while b:
        a, b = b, pmod(a, b, p)
    if a:
        inv = pow(a[-1], p - 2, p); a = [c * inv % p for c in a]
    return a

def roots_poly(f, p):
    """all roots in F_p of a squarefree-ish monic poly f that splits into linear factors over the gcd."""
    f = ptrim([c % p for c in f])
    if len(f) <= 1:
        return []
    if len(f) == 2:
        return [(-f[0]) * pow(f[1], p - 2, p) % p]
    while True:
        a = random.randrange(p)
        h = ppow([a, 1], (p - 1) // 2, f, p)
        h = h + [0] * (1 - len(h)) if len(h) < 1 else h
        h2 = h[:] if h else [0]
        h2[0] = (h2[0] - 1) % p
        g = pgcd(f, ptrim(h2), p)
        if 1 < len(g) < len(f):
            q = pdiv(f, g, p)
            return roots_poly(g, p) + roots_poly(q, p)

def pdiv(a, f, p):
    a = ptrim([c % p for c in a]); f = ptrim(f[:])
    inv = pow(f[-1], p - 2, p)
    q = [0] * (len(a) - len(f) + 1)
    while len(a) >= len(f):
        c = a[-1] * inv % p; sh = len(a) - len(f); q[sh] = c
        for i, fc in enumerate(f):
            a[sh + i] = (a[sh + i] - c * fc) % p
        ptrim(a)
    return q

def cube_roots_mod_p(c, p):
    """y with y^3 = c mod p, p prime."""
    c %= p
    if p < 3000:
        return [y for y in range(p) if (y * y * y - c) % p == 0]
    if c == 0:
        return [0]
    f = [(-c) % p, 0, 0, 1]
    yp = ppow([0, 1], p, f, p)
    yp = yp + [0] * (2 - len(yp))
    yp[1] = (yp[1] - 1) % p
    g = pgcd(f, ptrim(yp), p)
    rs = roots_poly(g, p) if len(g) > 1 else []
    for r in rs:
        assert (r ** 3 - c) % p == 0
    return sorted(set(rs))


def solve_prime_power(Q, c, p, e):
    """all y mod p^e with Q y^3 = c (mod p^e)."""
    if p ** e <= 3000:
        n = p ** e
        return [y for y in range(n) if (Q * y ** 3 - c) % n == 0]
    if (Q * c) % p != 0 and p != 3:
        # simple roots: Hensel
        inv = pow(Q, -1, p)
        sols = cube_roots_mod_p(c * inv, p)
        out = []
        for y in sols:
            pk = p
            for _ in range(1, e):
                pk2 = pk * p
                # Newton step
                fy = Q * y ** 3 - c
                d = 3 * Q * y * y
                y = (y - fy * pow(d, -1, pk2)) % pk2
                pk = pk2
            assert (Q * y ** 3 - c) % pk == 0
            out.append(y)
        return out
    # generic lifting from a small power
    k0 = 1
    while p ** (k0 + 1) <= 3000 and k0 + 1 <= e:
        k0 += 1
    n = p ** k0
    sols = [y for y in range(n) if (Q * y ** 3 - c) % n == 0]
    for k in range(k0, e):
        n2 = n * p
        new = []
        for y in sols:
            for t in range(p):
                z = y + t * n
                if (Q * z ** 3 - c) % n2 == 0:
                    new.append(z)
        sols = new; n = n2
        if len(sols) > 200000:
            raise RuntimeError("too many lifts")
    return sols


def crt_all(parts):
    """parts: list of (modulus, residues). return list of residues mod product."""
    res = [(0, 1)]
    for n, rs in parts:
        new = []
        for r0, n0 in res:
            inv = pow(n0, -1, n)
            for r in rs:
                t = ((r - r0) * inv) % n
                new.append((r0 + n0 * t, n0 * n))
        res = new
        if len(res) > 5000:
            res = random.sample(res, 5000)
    return [r for r, _ in res]


def class_digits(m, g, Q, T, fac=None, cap=60):
    gm = g * m
    fac = factor(gm)
    out = set()
    for sgn in (1, -1):
        c = sgn * T
        parts = []
        ok = True
        for p, e in fac.items():
            s = solve_prime_power(Q, c % p ** e, p, e)
            if not s:
                ok = False; break
            parts.append((p ** e, s))
        if not ok:
            continue
        for r in crt_all(parts):
            x = r % m
            if x == 0:
                continue
            if math.gcd(x * x, m) != g:
                continue
            X = x ** 3
            assert (Q * X - c) % gm == 0
            out.add(x)
    out = sorted(out)
    if len(out) > cap:
        random.seed(m * 1000 + g * 10 + Q)
        out = sorted(random.sample(out, cap))
    return out


def state(m, x, k):
    M3 = m ** 3; X = x ** 3
    N = X * ((k * (k - 1) // 2) * m * m + k * m + 1) % M3
    D = X * (k * m * m + m) % M3
    S = X * m * m % M3
    return N, D, S


def zlabel(m, x, k):
    M3 = m ** 3
    N = state(m, x, k)[0]
    return (m + 1) * N // M3
