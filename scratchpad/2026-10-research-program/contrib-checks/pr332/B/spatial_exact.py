#!/usr/bin/env python3
"""Referee B, PR 332: exact check of the spatial identity
   int_{[0,1)^2} |A(t,z)|^2 dz = sum_k |a_k|^2 |p_k(t)|^2
from the definitions, in the cyclotomic field Q(zeta_M), no floating point.

A(t,z) = H^-1 sum_{h<H} F(z + h*beta*(2t, 3t^2)),  F(z) = sum_{|k|inf<=D} a_k e(k.z),
p_k(t) = H^-1 sum_{h<H} e(h*beta*(2 k1 t + 3 k2 t^2)).
The spatial integral of the trigonometric polynomial |A(t,.)|^2 (degree <= 2D) is computed as the exact mean
over the q x q grid with q = 2D+1 > 2D (sum_{j<q} e(n j/q) = q[q|n] and |n| <= 2D < q gives n = 0: the grid mean
of a polynomial of degree <= 2D is its constant term, which is its integral over the unit square, because
int_0^1 e(nx) dx = 0 for every integer n != 0). A is evaluated POINTWISE from its definition at each node; no
expansion in modes is used on the left. Elements of Q(zeta_M) are dicts exponent -> integer (group ring Z[Z/M]);
zero tests reduce modulo the cyclotomic polynomial Phi_M. Everything is scaled by H^2 q^2 to stay integral.
"""
import sys, random, cmath
from fractions import Fraction as Fr
from math import gcd

LIMIT_M = 5000           # size limit: largest cyclotomic order allowed
sys.setrecursionlimit(10000)

def lcm(a, b): return a * b // gcd(a, b)

_phi_cache = {}
def poly_divexact(num, den):
    # integer polynomials as lists, lowest degree first; exact division
    num = num[:]; out = [0] * (len(num) - len(den) + 1)
    for i in range(len(out) - 1, -1, -1):
        c = num[i + len(den) - 1] // den[-1]
        out[i] = c
        for j, d in enumerate(den): num[i + j] -= c * d
    assert all(x == 0 for x in num), "inexact division"
    return out

def cyclotomic(n):
    if n in _phi_cache: return _phi_cache[n]
    p = [-1] + [0] * (n - 1) + [1]           # x^n - 1
    for d in range(1, n):
        if n % d == 0: p = poly_divexact(p, cyclotomic(d))
    _phi_cache[n] = p
    return p

def is_zero(el, M):
    # el: dict exp->int, exponents mod M. Zero in Q(zeta_M) iff divisible by Phi_M.
    assert M <= LIMIT_M
    poly = [0] * M
    for e, c in el.items(): poly[e % M] += c
    phi = cyclotomic(M); dphi = len(phi) - 1
    for i in range(M - 1, dphi - 1, -1):     # Phi monic
        c = poly[i]
        if c:
            for j in range(dphi + 1): poly[i - dphi + j] -= c * phi[j]
    return all(x == 0 for x in poly[:dphi])

def add(x, y, s=1):
    r = dict(x)
    for e, c in y.items():
        r[e] = r.get(e, 0) + s * c
        if r[e] == 0: del r[e]
    return r

def mul(x, y, M):
    r = {}
    for e1, c1 in x.items():
        for e2, c2 in y.items():
            e = (e1 + e2) % M
            r[e] = r.get(e, 0) + c1 * c2
    return {e: c for e, c in r.items() if c}

def conj(x, M): return {(-e) % M: c for e, c in x.items()}

def scal(x, s): return {e: s * c for e, c in x.items()} if s else {}

def zeta(xfrac, M):
    v = xfrac * M
    assert v.denominator == 1, ("order too small", xfrac, M)
    return {int(v) % M: 1}

def numeric(x, M):
    return sum(c * cmath.exp(2j * cmath.pi * e / M) for e, c in x.items())

def gauss(re, im, M):
    # Gaussian integer re + i im, with i = zeta_M^(M/4)
    d = {}
    if re: d[0] = re
    if im: d[(M // 4) % M] = d.get((M // 4) % M, 0) + im
    return d

def box(D): return [(u, v) for u in range(-D, D + 1) for v in range(-D, D + 1)]

def order_for(t, beta, q):
    M = 4 * q
    for x in (beta * 2 * t, beta * 3 * t * t, Fr(1, q)):
        M = lcm(M, x.denominator)
    return M

def check_case(D, H, beta, t, a, q=None, conjugate=True):
    """Returns (exact_equal, lhs_numeric, rhs_numeric) for H^2 q^2 * (grid mean of |A|^2) vs H^2 q^2 * diagonal."""
    if q is None: q = 2 * D + 1
    M = order_for(t, beta, q)
    assert M <= LIMIT_M, M
    ks = box(D)
    lhs = {}
    for j1 in range(q):
        for j2 in range(q):
            z1, z2 = Fr(j1, q), Fr(j2, q)
            HA = {}
            for h in range(H):
                m1, m2 = z1 + h * beta * 2 * t, z2 + h * beta * 3 * t * t   # z + h*beta*V(t)
                for k in ks:
                    if a.get(k, (0, 0)) == (0, 0): continue
                    term = mul(gauss(*a[k], M), zeta(k[0] * m1 + k[1] * m2, M), M)
                    HA = add(HA, term)
            sq = mul(HA, conj(HA, M) if conjugate else HA, M)
            lhs = add(lhs, sq)
    rhs = {}
    for k in ks:
        re, im = a.get(k, (0, 0))
        n2 = re * re + im * im
        if n2 == 0: continue
        HP = {}
        for h in range(H):
            HP = add(HP, zeta(h * beta * (2 * k[0] * t + 3 * k[1] * t * t), M))
        rhs = add(rhs, scal(mul(HP, conj(HP, M), M), n2 * q * q))
    diff = add(lhs, rhs, -1)
    scale = H * H * q * q
    return is_zero(diff, M), numeric(lhs, M) / scale if scale else 0, numeric(rhs, M) / scale if scale else 0, M

def main():
    rnd = random.Random(332)
    out = []
    ts = [Fr(1, 2), Fr(3, 5), Fr(2, 3), Fr(5, 8), Fr(7, 10), Fr(1, 3), Fr(-3, 4)]
    betas = [Fr(1, 3), Fr(-2, 5), Fr(0), Fr(3, 7), Fr(-1, 6), Fr(5, 4)]
    n_ok = n_all = 0
    # 1. random mixed examples
    for D in (0, 1, 2):
        for H in (1, 2, 3, 4):
            for t in ts:
                for beta in betas:
                    if order_for(t, beta, 2 * D + 1) > 1500: continue
                    a = {k: (rnd.randint(-3, 3), rnd.randint(-3, 3)) for k in box(D)}
                    ok, l, r, M = check_case(D, H, beta, t, a)
                    n_all += 1; n_ok += ok
                    if not ok: out.append(f"FAIL D={D} H={H} t={t} beta={beta} lhs={l} rhs={r}")
    out.append(f"mixed random cases: {n_ok}/{n_all} exact equalities (D in 0..2, H in 1..4, 7 t, 6 beta of both signs and 0)")
    # 2. degenerate cases
    D = 2
    a1 = {(1, -2): (2, 1)}
    a2 = {(1, 2): (1, 1), (-1, -2): (3, -2)}
    a3 = {(0, 0): (5, -1)}
    for name, a, H, beta, t in [
        ("single mode (1,-2)", a1, 3, Fr(-2, 5), Fr(5, 8)),
        ("opposite modes +-(1,2)", a2, 4, Fr(1, 3), Fr(3, 5)),
        ("constant F", a3, 4, Fr(3, 7), Fr(2, 3)),
        ("H = 1", {k: (1, k[0]) for k in box(2)}, 1, Fr(3, 7), Fr(2, 3)),
        ("beta = 0", {k: (k[1], 1) for k in box(2)}, 4, Fr(0), Fr(5, 8)),
    ]:
        ok, l, r, M = check_case(D, H, beta, t, a)
        out.append(f"{name}: exact={ok} lhs={l.real:.12f}{l.imag:+.1e}i rhs={r.real:.12f}{r.imag:+.1e}i (M={M})")
    # opposite modes: |p_-k| = |p_k| exactly
    t, beta, H, M = Fr(3, 5), Fr(1, 3), 4, order_for(Fr(3, 5), Fr(1, 3), 5)
    def HP(k):
        P = {}
        for h in range(H): P = add(P, zeta(h * beta * (2 * k[0] * t + 3 * k[1] * t * t), M))
        return P
    pk, pm = HP((1, 2)), HP((-1, -2))
    out.append(f"p_(-k) = conj(p_k) exactly for k=(1,2): {is_zero(add(pm, conj(pk, M), -1), M)}")
    # 3. mutant: conjugation omitted (A^2 in place of |A|^2)
    a = {k: (rnd.randint(-3, 3), rnd.randint(-3, 3)) for k in box(2)}
    ok, l, r, M = check_case(2, 3, Fr(-2, 5), Fr(5, 8), a, conjugate=False)
    out.append(f"MUTANT conjugation omitted: exact equality={ok} (must be False) lhs={l:.6f} rhs={r:.6f}")
    ok, l, r, M = check_case(2, 3, Fr(-2, 5), Fr(5, 8), a2, conjugate=False)
    out.append(f"MUTANT conjugation omitted, opposite modes: exact equality={ok} lhs={l:.6f} rhs={r:.6f}")
    # 4. mutant: undersized grid q = 4 for frequencies (+-2, 0) (notes' control): F = 1 + e(2x) + e(-2x)
    aN = {(0, 0): (1, 0), (2, 0): (1, 0), (-2, 0): (1, 0)}
    ok, l, r, M = check_case(2, 1, Fr(0), Fr(1, 2), aN, q=4)
    out.append(f"MUTANT undersized grid q=4, F=1+e(2x)+e(-2x), H=1: equality={ok} grid mean={l.real:.6f} diagonal={r.real:.6f}")
    ok, l, r, M = check_case(2, 1, Fr(0), Fr(1, 2), aN, q=5)
    out.append(f"  same with q=5 (> 2D): equality={ok} grid mean={l.real:.6f} diagonal={r.real:.6f}")
    ok, l, r, M = check_case(2, 3, Fr(1, 3), Fr(3, 5), a, q=4)
    out.append(f"MUTANT undersized grid q=4 on a random D=2 example, H=3: equality={ok} lhs={l.real:.6f} rhs={r.real:.6f}")
    # 5. H = 0: with totalised division A = 0 and p = 0; both sides 0 (formal)
    out.append("H = 0: both sides are 0 by totalised division (the scaled check is vacuous: scale H^2 q^2 = 0); not computed")
    print("\n".join(out))

if __name__ == "__main__":
    main()
