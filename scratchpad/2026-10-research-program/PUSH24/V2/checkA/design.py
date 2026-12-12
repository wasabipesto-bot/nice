# Referee A: Definitions 2.6, 5.1, 5.2, 5.3 computed exactly (Fractions) from the definitions.
import sys
sys.path.insert(0, '.')
from fractions import Fraction as Fr
from math import gcd

def consts(b):
    p = b - 1; d = p if p % 2 else 2 * p
    return p, d

def u_law(b, kp):
    """u^{(k')} = average over delta = 1..p-1 of omega_{k'}(delta) = law of floor(b R'/U), R' uniform on [0,U) minus pZ
    (the identification with the definition is verified by brute force in t4_arith.py for b < 34)."""
    p, d = consts(b)
    g = gcd(3 * kp, d * d // p); U = d * d // g
    tot = U - U // p
    out = []
    for c in range(b):
        lo = -((-c * U) // b); hi = -((-(c + 1) * U) // b) - 1      # R' in [lo, hi]
        cnt = (hi - lo + 1) - (hi // p - (lo - 1) // p)
        out.append(Fr(cnt, tot))
    assert sum(out) == 1
    return out

def u_vec(b):
    u1 = u_law(b, 1); u2 = u_law(b, 2)
    return [(2 * u1[c] + u2[c]) / 3 for c in range(b)]

def offsets(b):
    p = b - 1; q = p + 1
    N1 = (5 * p) // 4
    sigma = Fr(3, 20) / (N1 + Fr(1, 4))
    eps0 = sigma / 4 ** (q + 2)
    t0 = [None] + [Fr(3, 20) + (j - 1) * sigma + eps0 * (4 ** (j - 1) - 1) for j in range(1, q + 1)]
    z = t0[q]; rho = eps0 / 12
    wts = [None] + [(t0[l + 1] - t0[l]) / (z - t0[1]) for l in range(1, p + 1)]
    return dict(p=p, q=q, sigma=sigma, eps0=eps0, t0=t0, z=z, rho=rho, wts=wts)

def marginals(b, full=True):
    p = b - 1
    o = offsets(b); u = u_vec(b)
    t1 = Fr(3, 20); z = o['z']; eps = Fr(1, 20)
    Q = Fr(5, b) - 3 * u[0]
    Abar = [Q] + [(Fr(5, b) - 3 * u[c]) / 2 for c in range(1, p)]
    assert sum(Abar) == 1 and u[0] == u[p]
    Astar = [Q / (2 * (1 - t1))] + [(1 - Q / (2 * (1 - t1))) / (p - 1)] * (p - 1)
    Ap = [(Abar[c] - (1 + t1 - z) * Astar[c]) / (z - t1) for c in range(p)]
    wv = [o['wts'][a + 1] for a in range(p)]          # w read as a vector on residues 0..p-1
    res = dict(o); res.update(u=u, Q=Q, Abar=Abar, Astar=Astar, Aprime=Ap, eps=eps, wv=wv)
    if full:
        res['A'] = [None] + [[Ap[a] + eps * ((1 if a == l - 1 else 0) - wv[a]) for a in range(p)] for l in range(1, p + 1)]
    return res

def IC(b):
    """returns (holds?, min over all entries of A_* and A_1..A_p of entry*(2(p-1)))"""
    p = b - 1
    r = marginals(b, full=False)
    thr = Fr(1, 2 * (p - 1))
    mn = min(r['Astar'])
    # min over l of (A_l)_a = A'_a - eps*w_{a+1} (some l != a+1 exists since p >= 2); (A_l)_a for l = a+1 is larger by eps
    for a in range(p):
        mn = min(mn, r['Aprime'][a] - r['eps'] * r['wv'][a])
    return mn >= thr, mn / thr
