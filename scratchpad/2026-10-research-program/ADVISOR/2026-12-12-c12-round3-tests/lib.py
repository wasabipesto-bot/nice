"""XII library: exact digit formulas for two-run roots (2026-12-12).  Standard library only."""
from math import comb

def digits(x, b, n=None):
    d = []
    while x:
        x, r = divmod(x, b); d.append(r)
    if n is not None:
        d = (d + [0] * n)[:n]
    return d  # low first

def low_sq(b, c, k):
    """digit k of the b-adic number -r/m^2, r = m^2 - c^2 (low digits of n^2 except the +1 at k = 0)."""
    m = b - 1; M = m * m
    r = (c * c * ((k + 1) * m) - c * c) % M
    return b * r // M

def low_cu(b, c, k):
    m = b - 1; M = m ** 3
    r = (c ** 3 * (1 - (k + 1) * m + comb(k + 2, 2) * m * m)) % M
    return b * r // M

def high_sq(b, a, j):
    """j-th digit (j >= 1) after the point of (a/m)^2."""
    m = b - 1; M = m * m
    r = (a * a * (1 + (j - 1) * m)) % M
    return b * r // M

def high_cu(b, a, j):
    m = b - 1; M = m ** 3
    r = (a ** 3 * (1 + (j - 1) * m + comb(j - 1, 2) * m * m)) % M
    return b * r // M

def J(b, c, L):
    """largest v <= L-1 with the 2v low digits of n^2, n^3 distinct (carry recurrence, as in C12)."""
    c2 = c * c; c3 = c2 * c; k2 = k3 = 0; seen = set(); v = 0
    for j in range(L - 1):
        t = c2 * (j + 1) + k2; s = t % b; k2 = t // b
        t = c3 * ((j + 1) * (j + 2) // 2) + k3; q = t % b; k3 = t // b
        if s == q or s in seen or q in seen:
            break
        seen.add(s); seen.add(q); v = j + 1
    return v

def J_seq(b, c, L):
    c2 = c * c; c3 = c2 * c; k2 = k3 = 0; S = []; C = []
    for j in range(L - 1):
        t = c2 * (j + 1) + k2; S.append(t % b); k2 = t // b
        t = c3 * ((j + 1) * (j + 2) // 2) + k3; C.append(t % b); k3 = t // b
    return S, C

def K(b, a, L):
    """K(a) exactly as in DAN12/C12/verify_director.py (forced leading digits distinct)."""
    m = b - 1
    if a == m:
        return min(2, L - 1)
    if L - 1 < 8:
        return L - 1
    m2 = m * m; m3 = m2 * m
    st = {'r2': a * a, 'r3': a ** 3}
    sq = [None]; cu = [None]
    def ext2():
        t = st['r2'] * b; sq.append(t // m2); st['r2'] = t % m2
    def ext3():
        t = st['r3'] * b; cu.append(t // m3); st['r3'] = t % m3
    for _ in range(5): ext2()
    for _ in range(4): ext3()
    z2 = 0
    while z2 < 2 and sq[z2 + 1] == 0: z2 += 1
    z3 = 0
    while z3 < 3 and cu[z3 + 1] == 0: z3 += 1
    seen = set(); ok = True
    for k in range(z2 + 1, 6):
        if sq[k] in seen: ok = False
        seen.add(sq[k])
    for k in range(z3 + 1, 5):
        if cu[k] in seen: ok = False
        seen.add(cu[k])
    if not ok:
        return 7
    u = 8
    while u < L - 1:
        u += 1
        ext2(); ext3()
        d = sq[u - 3]
        if d in seen: u -= 1; break
        seen.add(d)
        d = cu[u - 4]
        if d in seen: u -= 1; break
        seen.add(d)
    return u
