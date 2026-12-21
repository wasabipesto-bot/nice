# Checker A: the canonical member, written from C6B/PROOF-PART1.md section 1 only (not from br.py).
from fractions import Fraction as Fr

def iroot(x, e):
    """floor of x^(1/e) for integer x >= 0"""
    lo, hi = 0, 1
    while hi ** e <= x: hi *= 2
    while hi - lo > 1:
        mid = (lo + hi) // 2
        if mid ** e <= x: lo = mid
        else: hi = mid
    return lo

def canonical_j(k):
    b = 1 << k; p = b - 1
    js = []
    for j in range(3, k):
        if (p - 6 * (1 << (k - j))) % 5 != 0: continue
        m = 5 << j
        if 216 * m ** 3 >= b and 27 * m ** 3 < 512 * b:   # b/216 <= m^3 < 512 b/27
            js.append(j)
    return js

def params(k, ell0, a, c, j=None):
    assert k % 2 == 1
    b = 1 << k; p = b - 1; L = (b + 3) // 5
    if j is None:
        js = canonical_j(k)
        assert len(js) == 1, (k, js)
        j = js[0]
    m = 5 << j
    F5 = p - 6 * (1 << (k - j)); assert F5 % 5 == 0 and F5 > 0
    F = F5 // 5; s = F // m; E = s * m; V = F - E
    J = 1 if (p - m) % 3 == 0 else 2
    assert (J * p - m) % 3 == 0
    Ds = (J * p - m) // 3
    e0 = s + 3 * V
    while e0 % 3 != 2: e0 += 1
    assert (p + e0) % 3 == 0
    v0 = (p + e0) // 3; v2 = v0 - V; e2 = e0 - 3 * V
    v1c = p - 1 - v0 - v2; w1 = v1c + 1
    i3 = pow(3, -1, p)
    h = v0 * i3 % p
    z = (-(v2 + m)) * i3 % p
    k0 = (3 * h - v0) // p; assert 3 * h - v0 == k0 * p
    k2 = (v2 + m + 3 * z) // p; assert v2 + m + 3 * z == k2 * p
    beta = m * (m - 1) // 2
    lam = (ell0, -2 - 2 * ell0, ell0 + 2)
    T0 = (a - k0 - 3 * h * h) * i3 % p
    Ts = (-k2 - m * v2 - beta - c - lam[2] * (s - 1) + 3 * z * z) * i3 % p
    T1 = (ell0 - m * v0 - beta - J - 6 * h * Ds) * i3 % p   # T_iota for iota = 1; T_iota = T1 - 3(iota-1)D*^2 * 3^-1
    D2 = Ds * Ds % p
    if k % 4 == 1: cstar = iroot(b, 5)
    else: cstar = iroot(b * b, 5)
    o = L - 3 - E
    d = (V * V * i3 - 2 * s - 1 - a - c) % p
    return dict(k=k, b=b, p=p, L=L, j=j, m=m, F=F, s=s, E=E, V=V, J=J, Ds=Ds, e0=e0, e2=e2, v0=v0, v2=v2,
                v1c=v1c, w1=w1, h=h, z=z, k0=k0, k2=k2, beta=beta, lam=lam, a=a, c=c, d=d, T0=T0, Ts=Ts, T1=T1,
                D2=D2, i3=i3, cstar=cstar, o=o, ell0=ell0)

def Tcoef(P, i):
    p, s = P['p'], P['s']
    if i == 0: return P['T0']
    if i == s: return P['Ts']
    # T_i = (ell0 - m v0 - beta - J - 6 h D* - 3(i-1) D*^2) * 3^-1  =  T1 - (i-1) D*^2  (mod p)
    return (P['T1'] - (i - 1) * P['D2']) % p

def Hcoef(P, i):
    if i == 0: return P['h']
    if i == P['s']: return P['z']
    return P['Ds']

def phases(k, which):
    p = (1 << k) - 1
    if which == 'A2': return 1, (56 * p) // 180, (68 * p) // 180
    return -1, (53 * p) // 180, (67 * p) // 180
