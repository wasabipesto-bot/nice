# Referee B, PR 18. My own exact code for the objects of PUSH24/V2/PROOF.md (written from the text of V2 only,
# before opening the contribution). Python standard library only. Exact integers / Fractions throughout.
from fractions import Fraction as Fr
from math import gcd
from collections import Counter


def pd(b):
    p = b - 1
    d = p if p % 2 else 2 * p
    return p, d


def coset_params(b, kp):
    p, d = pd(b)
    g = gcd(3 * kp, d * d // p)          # 𝔤 of Definition 2.3
    U = d * d // g
    return p, d, g, U


def u_by_cosets(b, kp):
    """u^{(k')} := (p-1)^{-1} sum_{delta=1}^{p-1} omega_{k'}(delta)  (Definition 2.3 + Lemma 2.5, the DEFINITION).
    omega(delta) = average over xi in K(delta) = {xi in Z/d^2 : xi = 3k'delta mod g p} of e_{floor(b xi/d^2)}.
    Returns the list of integer tallies and the common denominator. Only for b <= 256 (bytes)."""
    p, d, g, U = coset_params(b, kp)
    dd = d * d
    gp = g * p
    assert dd % gp == 0
    # digit table: digit c on xi in [ceil(c dd/b), ceil((c+1) dd/b))
    parts = []
    for c in range(b):
        lo = -((-c * dd) // b)
        hi = -((-(c + 1) * dd) // b)
        parts.append(bytes([c]) * (hi - lo))
    digs = b"".join(parts)
    assert len(digs) == dd
    size = dd // gp
    pieces = []
    for delta in range(1, p):
        xi0 = (3 * kp * delta) % gp
        sl = digs[xi0::gp]
        assert len(sl) == size
        pieces.append(sl)
    cnt = Counter(b"".join(pieces))
    den = (p - 1) * size
    return [cnt.get(c, 0) for c in range(b)], den


def u_by_law(b, kp):
    """Law of floor(b R'/U) for R' uniform on {0..U-1} minus pZ  (the DESCRIPTION proved in Lemma 2.5).
    O(b) by counting. Returns tallies and denominator."""
    p, d, g, U = coset_params(b, kp)
    assert U % p == 0
    tall = []
    for c in range(b):
        lo = -((-c * U) // b)            # ceil(cU/b)
        hi = -((-(c + 1) * U) // b)      # ceil((c+1)U/b), R' in [lo, hi)
        n_all = hi - lo
        n_mult = (hi - 1) // p - (lo - 1) // p     # multiples of p in [lo, hi-1]
        tall.append(n_all - n_mult)
    den = U - U // p
    assert sum(tall) == den
    return tall, den


def u_vec(b, method="law"):
    f = u_by_law if method == "law" else u_by_cosets
    t1, d1 = f(b, 1)
    t2, d2 = f(b, 2)
    u1 = [Fr(x, d1) for x in t1]
    u2 = [Fr(x, d2) for x in t2]
    u = [(2 * x + y) / 3 for x, y in zip(u1, u2)]
    return u1, u2, u


def offsets(p):
    """Definition 5.1: returns sigma, eps0, list t0[1..q] (index 0 unused), z, rho, w[1..p]."""
    q = p + 1
    N1 = (5 * p) // 4
    sigma = Fr(3, 20) / (N1 + Fr(1, 4))
    eps0 = sigma / 4 ** (q + 2)
    t0 = [None] + [Fr(3, 20) + (j - 1) * sigma + eps0 * (4 ** (j - 1) - 1) for j in range(1, q + 1)]
    z = t0[q]
    rho = eps0 / 12
    w = [None] + [(t0[l + 1] - t0[l]) / (z - t0[1]) for l in range(1, p + 1)]
    return sigma, eps0, t0, z, rho, w


def v2_marginals(b, u, off=None):
    """Definition 5.2 of V2. Returns dict with Q, Abar, Astar, Aprime, minimal entries."""
    p = b - 1
    sigma, eps0, t0, z, rho, w = off if off else offsets(p)
    t1 = Fr(3, 20)
    Q = Fr(5, b) - 3 * u[0]
    Abar = [Q] + [(Fr(5, b) - 3 * u[c]) / 2 for c in range(1, p)]
    As0 = Q / (2 * (1 - t1))
    Astar = [As0] + [(1 - As0) / (p - 1)] * (p - 1)
    Ap = [(Abar[c] - (1 + t1 - z) * Astar[c]) / (z - t1) for c in range(p)]
    eps = Fr(1, 20)
    return dict(Q=Q, Abar=Abar, Astar=Astar, Aprime=Ap, eps=eps, w=w, z=z, t1=t1)


def min_inner_entry(Ap, w, eps, p):
    """min over l in 1..p and residues a in 0..p-1 of (A_l)_a = A'_a + eps([a = l-1] - w_{a+1}).
    For p >= 2 the minimum over l for fixed a is at l != a+1: A'_a - eps*w_{a+1}."""
    return min(Ap[a] - eps * w[a + 1] for a in range(p))
