"""PR 308 referee A: exact checks of phase/expansion, square_poly, square_zero/power_dc, grid_mean, and mutants.

All arithmetic is exact: every phase is rational, so every value lies in the cyclotomic field Q(zeta_n),
represented as an integer vector modulo the n-th cyclotomic polynomial (monic, integer), n a multiple of 4
so that i = zeta^(n/4) and Gaussian-integer coefficients are exact. To stay in integers, the factor 1/H is
never divided out: we compare H*A and H^2*|A|^2 (and q^2 times grid means). Standard library only.
"""
import sys
from fractions import Fraction as Fr
from itertools import product
from math import lcm

MAX_N = 3000          # size limit on the cyclotomic order
MAX_CASES = 400       # size limit on the number of cases

_cyc = {}


def polydiv_exact(num, den):
    num = num[:]
    q = [0] * (len(num) - len(den) + 1)
    for s in range(len(num) - len(den), -1, -1):
        c = num[s + len(den) - 1] // den[-1]
        q[s] = c
        for k, d in enumerate(den):
            num[s + k] -= c * d
    assert all(x == 0 for x in num)
    return q


def cyclo(n):
    if n in _cyc:
        return _cyc[n]
    p = [-1] + [0] * (n - 1) + [1]
    for d in range(1, n):
        if n % d == 0:
            p = polydiv_exact(p, cyclo(d))
    _cyc[n] = p
    return p


class Field:
    def __init__(self, n):
        assert n % 4 == 0 and n <= MAX_N
        self.n = n
        self.phi = cyclo(n)
        self.deg = len(self.phi) - 1

    def reduce(self, v):
        v = v[:]
        for s in range(len(v) - 1, self.deg - 1, -1):
            c = v[s]
            if c:
                for k, d in enumerate(self.phi):
                    v[s - self.deg + k] -= c * d
        return v[:self.deg] + [0] * max(0, self.deg - len(v))

    def zero(self):
        return [0] * self.deg

    def root(self, x):  # e(x) for rational x with denominator dividing n
        e = x * self.n
        assert e.denominator == 1
        v = [0] * self.n
        v[int(e) % self.n] = 1
        return self.reduce(v)

    def gauss(self, re, im):  # re + i*im, integers
        v = [0] * self.n
        v[0] += re
        v[self.n // 4] += im
        return self.reduce(v)

    def add(self, x, y):
        return [a + b for a, b in zip(x, y)]

    def sub(self, x, y):
        return [a - b for a, b in zip(x, y)]

    def scal(self, c, x):
        return [c * a for a in x]

    def mul(self, x, y):
        v = [0] * (2 * self.deg)
        for i, a in enumerate(x):
            if a:
                for j, b in enumerate(y):
                    if b:
                        v[i + j] += a * b
        return self.reduce(v)

    def conj(self, x):
        v = [0] * self.n
        for i, a in enumerate(x):
            v[(-i) % self.n] += a
        return self.reduce(v)

    def iszero(self, x):
        return all(a == 0 for a in x)


def box(L):
    return list(product(range(-L, L + 1), repeat=2))


def slope(k, t):
    return k[0] * (2 * t) + k[1] * (3 * t * t)


def run_case(D, a, H, beta, t, zs, qs, log, sign=+1):
    """a: dict k -> (re, im) Gaussian integers on box(D). Returns dict of check results."""
    dens = [beta.denominator, t.denominator ** 2, 4] + [z.denominator for zz in zs for z in zz]
    dens += [q for q in qs]
    n = 4
    for d in dens:
        n = lcm(n, d)
    # phases h*beta*slope: denominators divide beta.den * t.den^2 (*2,*3 numerators only)
    n = lcm(n, beta.denominator * t.denominator ** 2)
    F = Field(n)
    A = {k: F.gauss(*a.get(k, (0, 0))) for k in box(D)}
    # H * pulse_k = block_H(beta*slope)
    blk = {k: [F.root(h * beta * slope(k, t)) for h in range(H)] for k in box(D)}
    blk = {k: sum_list(F, v) for k, v in blk.items()}
    Hshift = {k: F.mul(A[k], blk[k]) for k in box(D)}           # H * shifted_k
    res = {}

    def char(k, z):
        return F.root(k[0] * z[0] + k[1] * z[1])

    def HA_direct(z):  # H * meanShift at z, by translating the point (sign=+1 is the contribution's move)
        tot = F.zero()
        for h in range(H):
            zz = (z[0] + sign * h * beta * 2 * t, z[1] + sign * h * beta * 3 * t * t)
            for k in box(D):
                tot = F.add(tot, F.mul(A[k], char(k, zz)))
        return tot

    def HA_formula(z):
        tot = F.zero()
        for k in box(D):
            tot = F.add(tot, F.mul(Hshift[k], char(k, z)))
        return tot

    # H^2 * squareCoeff(shifted)
    sq = {}
    for u in box(D):
        for v in box(D):
            l = (u[0] - v[0], u[1] - v[1])
            sq[l] = F.add(sq.get(l, F.zero()), F.mul(Hshift[u], F.conj(Hshift[v])))
    res["support_in_box_2D"] = all(max(abs(l[0]), abs(l[1])) <= 2 * D for l in sq)
    res["nonzero_at_height_2D"] = any(max(abs(l[0]), abs(l[1])) == 2 * D and not F.iszero(c)
                                      for l, c in sq.items())
    diag = F.zero()  # H^2 * diagonal
    for k in box(D):
        diag = F.add(diag, F.mul(Hshift[k], F.conj(Hshift[k])))
    res["square_zero"] = F.iszero(F.sub(sq[(0, 0)], diag))
    exp_ok = sq_ok = True
    conj_mut_ok = True
    for z in zs:
        d1, d2 = HA_direct(z), HA_formula(z)
        exp_ok &= F.iszero(F.sub(d1, d2))
        mod2 = F.mul(d1, F.conj(d1))
        p2 = F.zero()
        pm = F.zero()
        for l, c in sq.items():
            p2 = F.add(p2, F.mul(c, char(l, z)))
            pm = F.add(pm, F.mul(F.conj(c), char(l, z)))  # mutant: conjugate on the other factor
        sq_ok &= F.iszero(F.sub(mod2, p2))
        conj_mut_ok &= F.iszero(F.sub(mod2, pm))
    res["expansion"] = exp_ok
    res["square_poly"] = sq_ok
    res["mutant_conj_other_factor_holds"] = conj_mut_ok
    for q in qs:
        tot = F.zero()
        for j1 in range(q):
            for j2 in range(q):
                d1 = HA_formula((Fr(j1, q), Fr(j2, q)))
                tot = F.add(tot, F.mul(d1, F.conj(d1)))
        # quadrature = tot / q^2 ; compare q^2 * diag
        res[f"grid_q{q}"] = F.iszero(F.sub(tot, F.scal(q * q, diag)))
    # pulse = 1 test (exact resonance / H = 1): H*pulse == H
    res["all_pulse_one"] = all(F.iszero(F.sub(blk[k], F.gauss(H, 0))) for k in box(D))
    res["n"] = n
    return res


def sum_list(F, vs):
    tot = F.zero()
    for v in vs:
        tot = F.add(tot, v)
    return tot


def main():
    import random
    rng = random.Random(30801)
    zs = [(Fr(1, 8), Fr(2, 5)), (Fr(-3, 10), Fr(7, 6)), (Fr(0), Fr(0)), (Fr(5, 4), Fr(-1, 3))]
    cases = []
    for D in (0, 1, 2):
        corner = {(D, D): (1, 0), (-D, -D): (0, 1), (D, -D): (2, -1)}
        randa = {k: (rng.randint(-3, 3), rng.randint(-3, 3)) for k in box(D)}
        for a in (randa, corner):
            for H in (1, 2, 3, 5):
                for beta, t in ((Fr(1, 5), Fr(1, 2)), (Fr(-1, 4), Fr(2, 3)), (Fr(1, 3), Fr(-1, 2)),
                                (Fr(0), Fr(3, 4)), (Fr(4), Fr(1, 2)), (Fr(1, 2), Fr(3, 2))):
                    cases.append((D, a, H, beta, t))
    assert len(cases) <= MAX_CASES
    counts = {}
    fails = []
    maxn = 0
    for (D, a, H, beta, t) in cases:
        qs = [2 * D + 1, 2 * D + 2] if D > 0 else [1, 2]
        r = run_case(D, a, H, beta, t, zs, qs, None)
        maxn = max(maxn, r.pop("n"))
        for key in ("expansion", "square_poly", "square_zero", "support_in_box_2D") + tuple(f"grid_q{q}" for q in qs):
            counts[key] = counts.get(key, 0) + 1
            if not r[key]:
                fails.append((key, D, H, str(beta), str(t)))
        if a is not randa and D > 0:  # corner data
            counts["corner_nonzero_2D"] = counts.get("corner_nonzero_2D", 0) + (1 if r["nonzero_at_height_2D"] else 0)
        if H == 1 and not r["all_pulse_one"]:
            fails.append(("H1_pulse", D, H, str(beta), str(t)))
        if r["mutant_conj_other_factor_holds"] and D > 0 and a is randa:
            counts["conj_mutant_survived"] = counts.get("conj_mutant_survived", 0) + 1
    counts.setdefault("conj_mutant_survived", 0)
    print(f"cases {len(cases)}, largest cyclotomic order {maxn}")
    print("checks run:", counts)
    print("failures:", fails if fails else "none")

    # resonance: t=1/2, beta=4: beta*slope = 4*(k1 + 3k2/4) = 4k1 + 3k2 integer -> pulse = 1 for all k
    r = run_case(1, {(1, 0): (1, 0), (0, 1): (0, 1)}, 5, Fr(4), Fr(1, 2), zs[:1], [], None)
    print("exact resonance beta=4, t=1/2, H=5: all pulses equal one:", r["all_pulse_one"])

    # sign mutant: translate by -h*beta*P'(t) and compare with the + formula
    r = run_case(1, {(1, 0): (1, 0), (0, 1): (0, 1)}, 3, Fr(1, 5), Fr(1, 2), zs, [], None, sign=-1)
    print("mutant: move with minus sign, expansion still equal (expected False):", r["expansion"])

    # alias at q = 2D: modes +-(2,0), unit coefficients, H = 1: grid of order 4 vs 5
    a = {(2, 0): (1, 0), (-2, 0): (1, 0)}
    r = run_case(2, a, 1, Fr(0), Fr(1, 2), zs[:1], [4, 5], None)
    print("alias +-(2,0), H=1: q=4 equals diagonal:", r["grid_q4"], "; q=5 equals diagonal:", r["grid_q5"])
    F = Field(4)
    # explicit values: on q=4, e(2x)+e(-2x) = 2(-1)^j -> |.|^2 = 4 at every node; diagonal = 2
    print("  (by hand: q=4 mean 4, diagonal 2)")

    # square before average: unit wave k=(1,0), H=2, beta=1/2, t=1/2: beta*slope = 1/2 -> pulse = 0
    r = run_case(1, {(1, 0): (1, 0)}, 2, Fr(1, 2), Fr(1, 2), zs, [3], None)
    print("half-period step, H=2: square_zero holds:", r["square_zero"], "; grid q=3 equals diagonal:", r["grid_q3"])
    # diagonal is zero here (pulse 0); average of |F|^2 before averaging is 1
    D = 1
    n = 4
    Fd = Field(n)
    hb = [Fd.root(h * Fr(1, 2)) for h in range(2)]
    print("  H*pulse for k=(1,0):", sum_list(Fd, hb), "(zero vector means pulse = 0, so |A|^2 has mean 0, while mean|F|^2 = 1)")

    # grid sizes between 2D+1 and 4D are enough: D=2, q=5,6,7,8 with random data
    rng2 = random.Random(7)
    a = {k: (rng2.randint(-2, 2), rng2.randint(-2, 2)) for k in box(2)}
    r = run_case(2, a, 3, Fr(1, 5), Fr(1, 2), zs[:1], [3, 4, 5, 6, 8], None)
    print("D=2 random, H=3: grid q -> equals diagonal:", {q: r[f"grid_q{q}"] for q in (3, 4, 5, 6, 8)})


if __name__ == "__main__":
    sys.setrecursionlimit(10000)
    main()
