"""Own class construction for XII8 reading C (cube roots mod a prime, CRT)."""
import math, random

def isprime(n):
    if n < 2: return False
    for q in (2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37):
        if n % q == 0: return n == q
    d = n-1; s = 0
    while d % 2 == 0: d //= 2; s += 1
    for a in (2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37):
        x = pow(a, d, n)
        if x in (1, n-1): continue
        for _ in range(s-1):
            x = x*x % n
            if x == n-1: break
        else: return False
    return True

def cube_roots(r, p):
    """all x mod p with x^3 = r (p prime > 3, r != 0 mod p)"""
    r %= p
    if (p-1) % 3: return [pow(r, (2*p-1)//3, p)]
    if pow(r, (p-1)//3, p) != 1: return []
    s = 0; q = p-1
    while q % 3 == 0: q //= 3; s += 1
    g = 2
    while pow(g, (p-1)//3, p) == 1: g += 1
    c = pow(g, q, p)            # generator of the 3-Sylow subgroup (order 3^s)
    uinv = pow(3, -1, q) if q > 1 else 0
    x0 = pow(r, uinv, p) if q > 1 else 1
    # x0^3 = r * (r^q)^t ; correct with an element of the Sylow subgroup
    target = r*pow(pow(x0, 3, p), -1, p) % p   # need y^3 = target, y in Sylow
    y = 1; found = None
    c3 = pow(c, 3, p); cur = 1
    for i in range(3**s):
        if cur == target: found = pow(c, i, p); break
        cur = cur*c3 % p
    assert found is not None
    x = x0*found % p
    om = pow(c, 3**(s-1), p)
    res = sorted({x, x*om % p, x*om*om % p})
    for z in res: assert pow(z, 3, p) == r
    return res

TAU = {3: [9, -9], 8: [8, -8, 24, -24], 9: [27, -27], 4: [8, -8, 16, -16, 24, -24, 32, -32]}
GG = {3: 3, 8: 4, 9: 9, 4: 4}

def in_class(x, G, M):
    m = G*M; g = GG[G]
    if math.gcd(x*x, m) != g: return None
    lhs = (2*x**3 if G == 9 else x**3)
    for t in TAU[G]:
        if (lhs-t) % (g*m) == 0: return t
    return None

def klass(G, M):
    """dict digit -> tau, built from cube roots mod M (own construction), each verified by definition"""
    m = G*M; out = {}
    if G == 3:
        for t in (1, -1):
            for r in cube_roots(t*pow(3, -1, M), M):
                x = 3*r
                if 0 < x < m: out[x] = 9*t
    elif G in (8, 4):
        mod2 = 4 if G == 8 else 2
        ts = (1, -1, 3, -3) if G == 8 else (1, -1, 2, -2, 3, -3, 4, -4)
        for t in ts:
            if t % M == 0: continue
            for r in cube_roots(t, M):
                # x' = r mod M, x' = t mod mod2 ; x' < mod2*M
                xp = (r*mod2*pow(mod2, -1, M) + (t % mod2)*M*pow(M, -1, mod2)) % (mod2*M) if mod2 > 1 else r
                # Lemma 6 also needs x'^3 = t mod mod2*M: check
                if (xp**3-t) % (mod2*M): continue
                x = 2*xp
                if 0 < x < m: out[x] = 8*t
    elif G == 9:
        for t in (1, -1):
            for r in cube_roots(t*pow(2, -1, M), M):
                xp = (r*3*pow(3, -1, M) + ((-t) % 3)*M*pow(M, -1, 3)) % (3*M)
                if (2*xp**3-t) % (3*M): continue
                x = 3*xp
                if 0 < x < m: out[x] = 27*t
    for x, t in out.items():
        assert in_class(x, G, M) == t, (G, M, x, t)
    return out

def brute(G, M):
    m = G*M
    return {x: in_class(x, G, M) for x in range(1, m) if in_class(x, G, M) is not None}
