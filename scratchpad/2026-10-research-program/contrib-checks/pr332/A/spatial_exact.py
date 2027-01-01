"""Referee A, PR 332: exact check of the spatial identity
   int_[0,1)^2 |A(t,z)|^2 dz = sum_k |a_k|^2 |p_k(t)|^2
with A(t,z) = H^-1 sum_{h<H} F(z + h*beta*(2t, 3t^2)), F = sum_{|k|inf<=D} a_k e(k.z),
p_k(t) = H^-1 sum_{h<H} e(h*beta*(2k1 t + 3k2 t^2)).
All arithmetic is exact: t, beta rational, so every phase is a rational number p/n and e(p/n) = zeta_n^p;
numbers are elements of Q[x]/(x^n - 1) (x = zeta_n, i = x^(n/4), conj: x -> x^-1), and equality is tested
in Q(zeta_n) by exact division by the cyclotomic polynomial Phi_n.
Left side computed two independent ways:
  (I) exact integral: expand A from its DEFINITION as a trig polynomial in z (summing over h and k), form
      |A|^2 = A * conj(A) frequency by frequency, and take the zero-frequency coefficient (int e(m.z) dz over
      [0,1)^2 equals 1 if m = 0 and 0 otherwise, for integer m);
  (G) exact grid mean over q^2 nodes (j1/q, j2/q), q = 2D+1, evaluating A at each node from its definition.
Right side from the pulse definition. Mutants: grid q = 2D, conjugation omitted, factor four on one side.
"""
import sys
from fractions import Fraction as Fr
from math import gcd
from itertools import product

MAXN = 1500  # size limit on the cyclotomic order

def lcm(a, b):
    return a * b // gcd(a, b)

_phi_cache = {}
def cyclotomic(n):
    """integer coefficients of Phi_n, low degree first"""
    if n in _phi_cache:
        return _phi_cache[n]
    num = [-1] + [0] * (n - 1) + [1]  # x^n - 1
    for d in range(1, n):
        if n % d == 0:
            num = polydiv_exact(num, cyclotomic(d))
    _phi_cache[n] = num
    return num

def polydiv_exact(a, b):
    a = a[:]
    db = len(b) - 1
    q = [0] * (len(a) - db)
    for i in range(len(a) - 1, db - 1, -1):
        c = a[i] // b[-1]
        q[i - db] = c
        if c:
            for j in range(db + 1):
                a[i - db + j] -= c * b[j]
    assert all(v == 0 for v in a[:db]), "non exact"
    return q

def reduce_mod(vec, n):
    """vec: dict exponent->Fraction (exponents mod n); return remainder mod Phi_n as tuple"""
    ph = cyclotomic(n)
    d = len(ph) - 1
    a = [Fr(0)] * n
    for e, c in vec.items():
        a[e % n] += c
    for i in range(n - 1, d - 1, -1):
        c = a[i]
        if c:
            for j in range(d + 1):
                a[i - d + j] -= c * ph[j]
    return tuple(a[:d])

# ring elements: dict exponent(mod n) -> Fraction
def add(u, v, n):
    w = dict(u)
    for e, c in v.items():
        w[e] = w.get(e, 0) + c
    return {e: c for e, c in w.items() if c != 0}

def mul(u, v, n):
    w = {}
    for e1, c1 in u.items():
        for e2, c2 in v.items():
            e = (e1 + e2) % n
            w[e] = w.get(e, 0) + c1 * c2
    return {e: c for e, c in w.items() if c != 0}

def conj(u, n):
    return {(-e) % n: c for e, c in u.items()}

def scal(u, s):
    return {e: c * s for e, c in u.items() if c * s != 0}

def cplx(re, im, n):
    """rational complex number re + i im"""
    u = {}
    if re:
        u[0] = Fr(re)
    if im:
        u[(n // 4) % n] = u.get((n // 4) % n, 0) + Fr(im)
    return u

def root(phase, n):
    """e(phase), phase rational with denominator dividing n"""
    e = phase * n
    assert e.denominator == 1
    return {int(e) % n: Fr(1)}

def slope(k, t):
    return 2 * k[0] * t + 3 * k[1] * t * t

def run_case(D, H, beta, t, coeffs, out):
    box = [(u, v) for u in range(-D, D + 1) for v in range(-D, D + 1)]
    q = 2 * D + 1
    n = lcm(4, lcm(q, 2 * D if D > 0 else 1))
    for k in box:
        n = lcm(n, (beta * slope(k, t)).denominator)
    if n > MAXN:
        out.append(f"skip D={D} H={H} beta={beta} t={t}: n={n} > {MAXN}")
        return None
    a = {k: cplx(*coeffs.get(k, (0, 0)), n) for k in box}
    invH = Fr(1, H)
    # right side from the pulse definition
    pulse = {}
    for k in box:
        s = {}
        for h in range(H):
            s = add(s, root(h * beta * slope(k, t), n), n)
        pulse[k] = scal(s, invH)
    rhs = {}
    for k in box:
        rhs = add(rhs, mul(mul(a[k], conj(a[k], n), n), mul(pulse[k], conj(pulse[k], n), n), n), n)
    # (I) A from its definition as trig polynomial in z: F(z + s) = sum_k a_k e(k.s) e(k.z)
    A = {}  # frequency -> ring element
    for h in range(H):
        shift = (h * beta * 2 * t, h * beta * 3 * t * t)
        for k in box:
            ph = k[0] * shift[0] + k[1] * shift[1]
            A[k] = add(A.get(k, {}), scal(mul(a[k], root(ph, n), n), invH), n)
    sq = {}  # |A|^2 by frequency
    for k1, c1 in A.items():
        for k2, c2 in A.items():
            m = (k1[0] - k2[0], k1[1] - k2[1])
            sq[m] = add(sq.get(m, {}), mul(c1, conj(c2, n), n), n)
    lhs_int = sq.get((0, 0), {})
    # (G) grid mean with q nodes per side, evaluating A at nodes from the definition
    def grid_mean(qq, conjugate=True):
        tot = {}
        for j1, j2 in product(range(qq), range(qq)):
            val = {}
            for h in range(H):
                for k in box:
                    ph = k[0] * (Fr(j1, qq) + h * beta * 2 * t) + k[1] * (Fr(j2, qq) + h * beta * 3 * t * t)
                    val = add(val, mul(a[k], root(ph, n), n), n)
            val = scal(val, invH)
            tot = add(tot, mul(val, conj(val, n) if conjugate else val, n), n)
        return scal(tot, Fr(1, qq * qq))
    lhs_grid = grid_mean(q)
    R = reduce_mod(rhs, n)
    okI = reduce_mod(lhs_int, n) == R
    okG = reduce_mod(lhs_grid, n) == R
    mut_grid = reduce_mod(grid_mean(2 * D), n) == R if D > 0 else None
    mut_conj = reduce_mod(grid_mean(q, conjugate=False), n) == R
    mut_four = reduce_mod(scal(lhs_int, Fr(4)), n) == R
    rhs_zero = all(c == 0 for c in R)
    out.append(f"D={D} H={H} beta={beta} t={t} n={n}: integral==rhs {okI}; grid(q={q})==rhs {okG}; "
               f"MUTANTS equal? grid q={2*D}: {mut_grid}, no conjugation: {mut_conj}, four on left only: {mut_four}"
               f"{' (rhs zero)' if rhs_zero else ''}")
    return okI and okG

def main():
    out = []
    coeff_sets = {
        "constant": {(0, 0): (1, 2)},
        "opposite": {(-1, 0): (0, 1), (1, 0): (1, 1)},
        "mixed1": {(-1, 1): (Fr(7, 10), 0), (1, -1): (0, Fr(3, 2)), (0, 0): (Fr(-1, 2), 0), (0, 1): (Fr(1, 4), Fr(-1, 10))},
        "mixed2": {(2, 0): (1, -1), (-2, 0): (0, 1), (1, 2): (Fr(2, 3), Fr(1, 5)), (-2, -1): (-1, 0), (0, -2): (0, Fr(-3, 7))},
    }
    ts = [Fr(1, 2), Fr(5, 8), Fr(2, 3), Fr(3, 4), Fr(-1, 3)]
    betas = [Fr(2, 5), Fr(-2, 5), Fr(1, 3), Fr(-3, 4), Fr(0), Fr(5, 2)]
    Hs = [1, 2, 3, 5]
    good = bad = 0
    for name, cs in coeff_sets.items():
        D = max(max(abs(u), abs(v)) for (u, v) in cs)
        out.append(f"# coefficients {name} (D={D}): {cs}")
        for t in ts:
            for beta in betas:
                for H in Hs:
                    if (H + len(ts) * 0) and (Hs.index(H) + betas.index(beta) + ts.index(t)) % 3 and H != 1:
                        continue  # thin the grid of cases to keep the run short
                    r = run_case(D, H, beta, t, cs, out)
                    if r is True:
                        good += 1
                    elif r is False:
                        bad += 1
    out.append(f"SUMMARY: identity exact in {good} cases, failed in {bad}")
    print("\n".join(out))

if __name__ == "__main__":
    main()
