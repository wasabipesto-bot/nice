"""Independent probe for the gap computation (own derivations; shares no code with lib5/lib7).

Digits:  low square of x^2/m^2 (b-adic) = 1 + (-theta), theta = (m^2 - x^2)/m^2; digits of -theta are
y'_k = floor(b {b^{-k-1} theta}) = A_k + [A_k >= s], A_k = (alpha0 + (k+1) s) mod m, alpha0 = (-q-1) mod m.
low cube of -X/m^3: floor(b R_k / m^3), R_k = X b^{-(k+1)} mod m^3 (walked by multiplication with b^{-1} mod m^3).
high square j>=1: A_j = (q + (j-1)s) mod m, digit A + [A + s >= m]; high cube: R_j = X b^{j-1} mod m^3.
"""
import sys, random
sys.dont_write_bytecode = True

# ------------------------------------------------------------------ brute digits (definitions)
def brute_low(b, x, n):
    m = b - 1; P = b ** n
    Z2 = (x * x * pow(m * m, -1, P)) % P
    Z3 = (-(x ** 3) * pow(m ** 3, -1, P)) % P
    S, C = [], []
    for _ in range(n):
        S.append(Z2 % b); Z2 //= b; C.append(Z3 % b); Z3 //= b
    return S, C

def brute_high(b, x, n):
    m = b - 1; S, C = [], []
    r = x * x
    for _ in range(n):
        r *= b; S.append(r // (m * m)); r %= m * m
    r = x ** 3
    for _ in range(n):
        r *= b; C.append(r // m ** 3); r %= m ** 3
    return S, C

def J_brute(b, x, L):
    S, C = brute_low(b, x, L)
    seen = set(); v = 0
    for j in range(L - 1):
        if S[j] == C[j] or S[j] in seen or C[j] in seen: break
        seen.add(S[j]); seen.add(C[j]); v = j + 1
    return v

def K_brute(b, x, L):
    m = b - 1
    S, C = brute_high(b, x, L + 3)
    z2 = 0
    while S[z2] == 0: z2 += 1
    z3 = 0
    while C[z3] == 0: z3 += 1
    best = 7
    for u in range(8, L):
        vals = S[z2:u - 3] + C[z3:u - 4]
        if len(vals) != len(set(vals)): break
        best = u
    return min(best, L - 1) if L - 1 >= 8 else L - 1

# ------------------------------------------------------------------ fast probe
def probe(b, x, E0, compat=False):
    """returns (low_undecided, high_undecided, steps, witness) ; witness = list of (end, cube_pos, sq_pos, value)."""
    m = b - 1; m2 = m * m; m3 = m2 * m
    q, s = divmod(x * x, m)
    assert s != 0
    sinv = pow(s, -1, m)
    X = x ** 3
    steps = 0; wit = []
    # low
    alpha0 = (-q - 1) % m
    yp0 = ((alpha0 + s) % m); yp0 += (yp0 >= s)
    yp1 = ((alpha0 + 2 * s) % m); yp1 += (yp1 >= s)
    assert not (yp0 == m and yp1 == m)
    S01, _ = brute_low(b, x, 2)
    sq01 = [(0, S01[0])] if compat else [(0, S01[0]), (1, S01[1])]
    binv = pow(b, -1, m3)
    R = X * binv % m3
    low = True
    for j in range(E0):
        steps += 1
        c = b * R // m3
        hit = None
        for (k, v) in sq01:
            if v == c and k < E0: hit = k
        if hit is None:
            A = c if c < s else (c - 1 if c - 1 >= s else None)
            if A is not None:
                k = ((A - alpha0) * sinv - 1) % m
                if 2 <= k < E0: hit = k
        if hit is not None:
            low = False; wit.append(('low', j, hit, c)); break
        R = R * binv % m3
    # high
    S, C = brute_high(b, x, 3)
    z2 = 0
    while S[z2] == 0: z2 += 1
    z3 = 0
    while C[z3] == 0: z3 += 1
    jlo2, jhi2, jlo3, jhi3 = z2 + 1, E0 - 3, z3 + 1, E0 - 4
    R = X * pow(b, jlo3 - 1, m3) % m3
    high = True
    for j in range(jlo3, jhi3 + 1):
        steps += 1
        c = b * R // m3
        A = c if c < m - s else (c - 1 if c - 1 >= m - s else None)
        if A is not None:
            jj = 1 + ((A - q) * sinv) % m
            if jlo2 <= jj <= jhi2:
                high = False; wit.append(('high', j, jj, c)); break
        R = R * b % m3
    return low, high, steps, wit

# ------------------------------------------------------------------ cube roots: Cantor-Zassenhaus on x^3 - tau
def _pmod(a, f, p):
    a = a[:]
    while len(a) >= len(f):
        if a[-1] == 0: a.pop(); continue
        c = a[-1] * pow(f[-1], -1, p) % p; sh = len(a) - len(f)
        for i in range(len(f)): a[sh + i] = (a[sh + i] - c * f[i]) % p
        a.pop()
    while a and a[-1] == 0: a.pop()
    return a
def _pmul(a, b_, f, p):
    r = [0] * (len(a) + len(b_) - 1) if a and b_ else []
    for i, x in enumerate(a):
        for j, y in enumerate(b_): r[i + j] = (r[i + j] + x * y) % p
    return _pmod(r, f, p)
def _ppow(a, e, f, p):
    r = [1]; a = _pmod(a, f, p)
    while e:
        if e & 1: r = _pmul(r, a, f, p)
        a = _pmul(a, a, f, p); e >>= 1
    return r
def _pgcd(a, b_, p):
    while b_:
        a, b_ = b_, _pmod(a, b_, p)
    if a:
        c = pow(a[-1], -1, p); a = [x * c % p for x in a]
    return a
def _pdiv(a, b_, p):
    a = a[:]; qd = [0] * max(1, len(a) - len(b_) + 1)
    while len(a) >= len(b_) and a:
        c = a[-1] * pow(b_[-1], -1, p) % p; sh = len(a) - len(b_); qd[sh] = c
        for i in range(len(b_)): a[sh + i] = (a[sh + i] - c * b_[i]) % p
        a.pop()
        while a and a[-1] == 0: a.pop()
    return qd
def roots_mod(f, p, rng):
    """distinct roots in F_p of monic squarefree f that splits; f given low->high."""
    if len(f) == 1: return []
    if len(f) == 2: return [(-f[0]) * pow(f[1], -1, p) % p]
    while True:
        d = rng.randrange(p)
        h = _ppow([d, 1], (p - 1) // 2, f, p)
        h = (h + [0])[:max(len(h), 1)]
        h[0] = (h[0] - 1) % p
        while h and h[-1] == 0: h.pop()
        g = _pgcd(f, h, p) if h else f
        if 1 < len(g) < len(f):
            return roots_mod(g, p, rng) + roots_mod(_pdiv(f, g, p), p, rng)
def cube_roots(tau, p, rng):
    f = [(-tau) % p, 0, 0, 1]
    xp = _ppow([0, 1], p, f, p)           # x^p mod f
    xp = xp + [0] * (2 - len(xp)) if len(xp) < 2 else xp
    h = xp[:]; h[1] = (h[1] - 1) % p
    while h and h[-1] == 0: h.pop()
    g = _pgcd(f, h, p) if h else f        # product of linear factors
    rs = sorted(roots_mod(g, p, rng))
    for r in rs: assert pow(r, 3, p) == tau % p
    return rs
