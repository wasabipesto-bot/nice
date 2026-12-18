"""PR 62 referee A: own generator of the necessary lists (from the text's mathematics, not from generate.py).

Units (PROOF.md section 3, XII5 Lemmas 5-9 with the c1 = 2 count that I re-derived): choose gamma and weights on
a chain of divisors, verify the covering inequality for EVERY divisor r of m and the mass inequality exactly in
rationals; list r | m, r < T, B_up(r) >= gamma; for each p < 2r prime to r the condition
   r odd : |p Z - m H| <= t_r,     r even: |2p Z - m H| <= 2 t_r, H odd,
with t_r >= m*arcsin(u_r)/pi, u_r = r^(3/4)/(T sqrt(gamma)), certified by exact rational inequalities.
Option DEL=1 applies the deletions of section 3.3; default DEL=0 keeps every entry (more conservative).
Nonunits (section 2.3): parameters K0, W0, t = floor(m/(Q-K0)) and the scalar hypotheses checked per base.

Output, one block per base:
  B m i j E mode n          (mode U: n unit entries follow 'q par u'; mode A: all units enumerated directly)
  N e d D P K0 W0 t         (two lines, e = 2, 3)
"""
import sys
from fractions import Fraction as Fr
from math import gcd, isqrt

S = 10**12
PI_LO = Fr(314159, 100000)
C1 = int(sys.argv[2]) if len(sys.argv) > 2 else 2
DEL = int(sys.argv[3]) if len(sys.argv) > 3 else 0


def sqrt_dn(q):  # lower bound of sqrt of a positive Fraction
    return Fr(isqrt(q.numerator * q.denominator * S * S // 1), q.denominator * S)


def sqrt_up(q):
    return Fr(isqrt(q.numerator * q.denominator * S * S) + 1, q.denominator * S)


def family(lo, hi):
    out = []
    for i in range(3, 64):
        for j in range(3, 41):
            m = 2**i * 3**j
            if lo < m < hi:
                out.append((m, i, j))
    return sorted(out)


def units(m, i, j, E):
    b = m + 1
    T = (E - 5) // 2
    n2 = (T + 1) // 2
    Mstar = Fr(b, n2) - Fr(1, 2)

    def M(D):
        N = 1 + (T - 1) // D
        return min(Fr(C1 * N * b * D, m), Fr(b)) / n2 - Fr(1, 2)

    f0 = sqrt_up(Fr(m, T * T))
    divs = sorted(2**a * 3**c for a in range(i + 1) for c in range(j + 1))

    def Bup(r):
        if r >= T:
            return f0
        return (1 + Fr(r * r, 4 * T * T)) / sqrt_dn(Fr(r))

    # chain levels: breakpoints = prime powers; D_k = 2^a 3^c with 2^a, 3^c <= bp_k
    bps = sorted(set([2**a for a in range(1, i + 1)] + [3**c for c in range(1, j + 1)]))
    levels = []  # (bp, D)
    for bp in bps:
        a = max(a for a in range(i + 1) if 2**a <= bp)
        c = max(c for c in range(j + 1) if 3**c <= bp)
        levels.append((bp, 2**a * 3**c))
    level_of = {}
    for r in divs:
        a = (r & -r).bit_length() - 1
        c = 0
        rr = r >> a
        while rr % 3 == 0:
            rr //= 3
            c += 1
        top = max(2**a, 3**c)
        level_of[r] = 0 if top == 1 else bps.index(top) + 1  # level 0: r = 1 (covered by all D)

    def weights(gamma):
        # V_k = max over r at level >= k of min(B(r),gamma) - f0, nonincreasing; c_k = V_k - V_{k+1}
        need = [Fr(0)] * (len(levels) + 2)
        for r in divs:
            v = min(Bup(r), gamma) - f0
            if v > 0:
                lv = max(level_of[r], 1)
                need[lv] = max(need[lv], v)
        V = [Fr(0)] * (len(levels) + 2)
        for k in range(len(levels), 0, -1):
            V[k] = max(need[k], V[k + 1])
        w = {}
        for k in range(1, len(levels) + 1):
            c = V[k] - V[k + 1]
            if c > 0:
                D = levels[k - 1][1]
                w[D] = w.get(D, 0) + c
        cost = f0 * Mstar + sum(c * M(D) for D, c in w.items())
        return w, cost

    target = Fr(1, 2) - Fr(8, b**3)
    # bisection on gamma (float guide, exact acceptance)
    lo, hi = float(f0) * 1.000001, 2.0
    best = None
    for _ in range(60):
        mid = (lo + hi) / 2
        g = Fr(mid).limit_denominator(10**15)
        if g <= f0:
            lo = mid
            continue
        w, cost = weights(g)
        if cost < target:
            best = (g, w, cost)
            lo = mid
        else:
            hi = mid
    assert best is not None
    gamma, w, cost = best
    assert gamma > f0 and cost < target
    # explicit covering check at every divisor
    for r in divs:
        lhs = min(Bup(r), gamma)
        rhs = f0 + sum(c for D, c in w.items() if D % r == 0)
        assert lhs <= rhs, (m, r)
    entries = {}
    for r in divs:
        if r >= T or Bup(r) < gamma:
            continue
        u2 = None
        # t: smallest integer with u^2 <= Y = t^2 pi^2/(m^2 + t^2 pi^2), u^2 = r^1.5/(T^2 gamma)
        # i.e. r^3 <= Y^2 T^4 gamma^2
        uf = r**0.75 / (T * float(gamma) ** 0.5)
        assert uf < 0.5
        t = int(m * uf / (3.14159 * (1 - uf * uf) ** 0.5)) + 1

        def ok(t):
            Y = Fr(t * t) * PI_LO**2 / (m * m + Fr(t * t) * PI_LO**2)
            return Fr(r**3) <= Y * Y * T**4 * gamma * gamma
        while not ok(t):
            t += 1
        while t > 1 and ok(t - 1):
            t -= 1
        assert ok(t) and t < m
        for p in range(1, 2 * r):
            if gcd(p, r) != 1:
                continue
            if r % 2:
                q, par, u = p, 0, t
            else:
                q, par, u = 2 * p, 1, 2 * t
            if DEL:
                if q % 3 and q % 2 and 2 * 27**2 * u * q <= m and m // 27 + 3 * q * 27 <= E - 6:
                    continue
                if q % 3 and q % 4 == 2 and par and 6 * 9 * u * q <= m and m // 12 + 4 * q * 3 <= E - 6:
                    continue
            key = (q, par)
            entries[key] = max(entries.get(key, 0), u)
    return gamma, entries


def nonunit(m, E, e):
    d = e**3
    D = 3 if e == 2 else 1
    B0, K0, W0 = (97, 14500, 148) if e == 2 else (325, 18000, 57)
    P = m // (d * D)
    assert m % (d * D) == 0
    Q = (E - 6 - 2 * P) // D
    assert Q > K0 and P > K0
    # Dirichlet K <= K0 given w > 1/B0, beta = b/m
    assert Fr(202, 100) * d * D * D * B0 <= K0 - 1  # ceil(2.02 d D^2 / w) <= K0
    assert Fr(m + 1, m) < Fr(101, 100)
    # W0: k w + 2|t|/m <= 2.02 d D^2 + w + 2/(Q-K0) < W0 + 1
    assert Fr(202, 100) * d * D * D + 1 + Fr(2, Q - K0) < W0 + 1
    # windows: two consecutive centres with gap qD <= Q D: 2P + Q D <= E - 6
    assert 2 * P + Q * D <= E - 6
    # claim (1) arithmetic
    if P % 2 == 0:
        # w <= 1/B0 -> |tau| (12 + 4/m) <= m with tau = d t, |t| = m w / 2 ... (t = 2Z - m, |t| = m w)
        assert d * Fr(m, B0) * (12 + Fr(4, m)) <= m
        assert m // 16 + 12 <= E - 6
    else:
        assert e == 2
        assert 2 * d * Fr(m, 2 * B0) * 9 <= m and P + 9 <= E - 6
    t = m // (Q - K0)
    return d, D, P, K0, W0, t


def main():
    lo, hi = int(float(sys.argv[1].split(':')[0])), int(float(sys.argv[1].split(':')[1]))
    fam = family(lo, hi)
    for m, i, j in fam:
        E = (888 * m + 9999) // 10000
        assert E * 10000 >= 888 * m and (E - 1) * 10000 < 888 * m
        gamma, ent = units(m, i, j, E)
        # size estimate of the unit list (number of Z values, before cube filter)
        zc = 0
        for (q, par), u in ent.items():
            nh = (q + 1) if not par else (q + 1) // 2
            zc += nh * (2 * u // q + 1)
        direct = zc // 3 > m // 3
        print('B', m, i, j, E, 'A' if direct else 'U', 0 if direct else len(ent),
              '%.6g' % float(gamma), zc, file=sys.stdout)
        if not direct:
            for (q, par), u in sorted(ent.items()):
                print(q, par, u)
        for e in (2, 3):
            print('N', e, *nonunit(m, E, e))


if __name__ == '__main__':
    main()
