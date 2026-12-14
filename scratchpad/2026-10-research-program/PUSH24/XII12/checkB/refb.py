"""refb.py -- referee B's own digit code for XII-12 (no code shared with the author's files).

Definitions used (from PROOF-v1.md §0, re-read against bridge.c J_exact/K_exact):
  real digits of Z/m^e, index i >= 0: floor(Z * b^(i+1) / m^e) mod b          (literal, big integers)
  b-adic digits of R/m^e, position j: (R * inverse(m^e) mod b^(j+1)) // b^j    (literal, big integers)
  b-adic digits also by the exact division recurrence d = R*(m^e)^-1 mod b, R <- (R - d m^e)/b
"""
import random

def is_prime(n):
    if n < 2: return False
    for p in (2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37):
        if n % p == 0: return n == p
    d, s = n - 1, 0
    while d % 2 == 0: d //= 2; s += 1
    for a in (2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37):
        x = pow(a, d, n)
        if x in (1, n - 1): continue
        for _ in range(s - 1):
            x = x * x % n
            if x == n - 1: break
        else: return False
    return True

def cube_roots(a, M):
    """all cube roots of a mod prime M (brute force for small M, formulas otherwise)"""
    a %= M
    if M % 3 == 2: return [pow(a, (2 * M - 1) // 3, M)]
    if pow(a, (M - 1) // 3, M) != 1: return []
    if M < 3 * 10**6:
        return sorted(x for x in range(1, M) if pow(x, 3, M) == a)
    if M % 9 == 4: x = pow(a, (2 * M + 1) // 9, M)
    elif M % 9 == 7: x = pow(a, (M + 2) // 9, M)
    else: raise ValueError('M = 1 mod 9 not handled')
    assert pow(x, 3, M) == a
    g = 2
    while pow(g, (M - 1) // 3, M) == 1: g += 1
    w = pow(g, (M - 1) // 3, M)
    return sorted({x, x * w % M, x * w * w % M})

def class_digits(M):
    """[(x', t)] with 3x'^3 = t (mod M), t = +-1 -- by brute force for small M (independent of cube_roots)"""
    out = []
    if M < 3 * 10**6:
        for xp in range(1, M):
            v = 3 * pow(xp, 3, M) % M
            if v == 1: out.append((xp, 1))
            elif v == M - 1: out.append((xp, -1))
        return out
    i3 = pow(3, -1, M)
    for t in (1, -1):
        for xp in cube_roots(t * i3, M): out.append((xp, t))
    return out

# ---- literal digits ----
def real_digit(Z, e, m, i):
    b = m + 1; me = m ** e
    return (Z * b ** (i + 1) // me) % b

def real_digit_mod(Z, e, m, i):          # frac(b^i Z/m^e) = (b^i Z mod m^e)/m^e  -- elementary
    b = m + 1; me = m ** e
    return b * (Z * pow(b, i, me) % me) // me

def badic_digits(R, e, m, n):
    """first n b-adic digits of R/m^e, literally: R * (m^e)^-1 mod b^n"""
    b = m + 1; me = m ** e; mod = b ** n
    Y = R * pow(me, -1, mod) % mod
    out = []
    for _ in range(n): out.append(Y % b); Y //= b
    return out

def badic_rec(R, e, m, n):
    """same by the exact-division recurrence (definition of b-adic digits)"""
    b = m + 1; me = m ** e; inv = pow(me, -1, b)
    out = []
    for _ in range(n):
        d = R * inv % b; out.append(d); R = (R - d * me)
        assert R % b == 0; R //= b
    return out

def badic_digit_formula(R, e, m, j):
    """my own re-derivation of Lemma 1(b): T_j/b^(j+1) = w/m^e + R/(m^e b^(j+1)), w = c_j + I m^e"""
    b = m + 1; me = m ** e
    c = (-R * pow(b, -(j + 1), me)) % me
    # hypotheses: 0 < R < b^j, resp. -b^j <= R < 0 (checked without forming b^j for large j)
    if R > 0:
        assert j >= 64 or R < b ** j
        assert R < b ** min(j, 64)
        return b * c // me
    else:
        assert -R <= b ** min(j, 64)
        I = 1 if c == 0 else 0
        return (b * (c + I * me) - 1) // me

# ---- ends from the definitions (small M only) ----
def ends(M, xp):
    m = 3 * M; b = m + 1; L = (b + 4) // 5; x = 3 * xp
    n = L - 1
    s = badic_rec(x * x, 2, m, n); q = badic_rec(-x ** 3, 3, m, n)
    seen = set(); J = L - 1
    for j in range(L - 1):
        if s[j] == q[j] or s[j] in seen or q[j] in seen: J = j; break
        seen.add(s[j]); seen.add(q[j])
    S = [real_digit_mod(x * x, 2, m, i) for i in range(L + 2)]
    C = [real_digit_mod(x ** 3, 3, m, i) for i in range(L + 2)]
    z2 = 0
    while S[z2] == 0: z2 += 1
    z3 = 0
    while C[z3] == 0: z3 += 1
    K = 7
    for u in range(8, L):
        f = S[z2:u - 3] + C[z3:u - 4]
        if len(set(f)) == len(f): K = u
        else: break
    return J, K, z2, z3

# ---- closed forms of Corollary 1 ----
from fractions import Fraction as Fr
def setup(M, xp, t):
    m = 3 * M; b = m + 1; x = 3 * xp; X = x ** 3
    assert (3 * xp ** 3 - t) % M == 0
    assert (X - 9 * t) % m == 0
    P = (X - 9 * t) // m; assert P % 3 == 0
    q, s = divmod(x * x, m); assert s % 3 == 0; r = s // 3
    al0, be = divmod(m * m - x * x, m)
    return dict(M=M, m=m, b=b, x=x, X=X, P=P, Pp=P // 3, q=q, s=s, r=r, al0=al0, be=be, t=t)

def floor_rho_mod(G, D):
    return D['b'] * G // D['m'] % D['b']         # floor(rho G) mod b, rho = b/m, G a Fraction

def Sp(D, p, end):
    th = Fr(D['q']) + Fr(D['s'], D['m']) if end == 'high' else Fr(D['al0']) + Fr(D['be'], D['m'])
    return th + 3 * D['r'] * p

def Fk(D, k):
    X, m = D['X'], D['m']
    return Fr(X * (k * (k - 1) // 2)) + Fr(X * k, m) + Fr(X, m * m)

def Qk(D, k):
    return (D['X'] // 3) * (k * (k - 1) // 2) + D['Pp'] * k

def hk(D, k, end):
    thC = Fr(D['X'], D['m'] ** 2) + Fr(9 * D['t'] * k, D['m'])
    th = Fr(D['q']) + Fr(D['s'], D['m']) if end == 'high' else Fr(D['al0']) + Fr(D['be'], D['m'])
    return thC - th

def yp(D, p, end):
    v = D['b'] * Sp(D, p, end) / D['m']
    return v - (v.numerator // v.denominator)
