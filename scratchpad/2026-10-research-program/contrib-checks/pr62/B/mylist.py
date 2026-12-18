"""Referee B, PR 62: my own necessary lists (written from the mathematics, not from generate.py).

Units (XII5 Lemmas 5-9, with Lemma 9's constant c=2 for units, re-derived in CHECK-B.md):
  T = floor((E-5)/2), M* = 2b/T - 1/2, M(D) = min(M*, 4(1+D/T)b/m - 1/2), B(r) = (1+r^2/(4T^2))/sqrt(r) (r<T),
  f0 >= sqrt(m)/T. Weights c_D on a chain of divisors; exact check for EVERY divisor r of m:
      min(B(r), gamma) <= f0 + sum_{D : r | D} c_D,     f0*M* + sum c_D M(D) <= .499.
  Then some h has C_h >= gamma; r = denominator of h/m has B(r) >= gamma; theta < .01 and
      m*theta <= t := ceil( m r^(3/4) / (3.14 T sqrt(gamma)) ).
  Conditions |qX - mH| <= u: r odd q=p, u=t; r even q=2p, u=2t, H odd. Deletions by [W-D1/2] (D=27) and [W-D] (D=3).
Nonunits: parameters of section 2 and all scalar checks.
All comparisons exact (integers / Fractions; square roots only through squared comparisons or isqrt bounds).
Usage: python3 mylist.py all            -> scalar checks at all 591 bases, the direct-enumeration bases
       python3 mylist.py dump m out.txt -> unit entries + nonunit params for base m (for cert.c)
"""
import sys
from fractions import Fraction as Fr
from math import gcd, isqrt

def family():
    out = []
    for i in range(3, 60):
        for j in range(3, 40):
            m = 2**i * 3**j
            if 16_000_000 < m < 10**16:
                out.append((m, i, j))
    return sorted(out)

def Ebar(m):
    return -((-888 * m) // 10000)          # ceil(.0888 m)

def ceil_sqrt_frac(x, S):                   # rational >= sqrt(x), denominator S
    num = x.numerator * S * S
    den = x.denominator
    v = isqrt(num // den)
    while Fr(v * v, S * S) < x:
        v += 1
    return Fr(v, S)

def B2(r, T):                               # B(r)^2 exactly
    return (1 + Fr(r * r, 4 * T * T)) ** 2 / r

def units(m, i, j):
    b = m + 1
    E = Ebar(m)
    T = (E - 5) // 2
    S = 10**12
    f0 = ceil_sqrt_frac(Fr(m, T * T), S)
    Mstar = Fr(2 * b, T) - Fr(1, 2)
    def M(D):
        return min(Mstar, 4 * (1 + Fr(D, T)) * Fr(b, m) - Fr(1, 2))
    # chain of divisors: include prime powers in increasing order while B(r) > f0 and r < T
    pp = sorted([(2**a, 2) for a in range(1, i + 1)] + [(3**a, 3) for a in range(1, j + 1)])
    levels = []          # (vbound >= B(r_l), D_l)
    D = 1
    for r, p in pp:
        if r >= T:
            break
        if B2(r, T) <= f0 * f0:
            break
        D *= p
        levels.append((ceil_sqrt_frac(B2(r, T), S), D))
    levels.append((f0, m))
    # cost(gamma) = f0*M* + sum_l (min(g,v_l) - min(g,v_{l+1})) * M(D_l); find the largest gamma with cost <= .499
    def cost(g):
        c = f0 * Mstar
        for l in range(len(levels) - 1):
            c += (min(g, levels[l][0]) - min(g, levels[l + 1][0])) * M(levels[l][1])
        return c
    target = Fr(499, 1000)
    lo, hi = f0, (levels[0][0] if levels else f0)
    if cost(hi) <= target:
        gamma = hi
    else:
        lo_i, hi_i = int(lo * S), int(hi * S)
        while hi_i - lo_i > 1:
            mid = (lo_i + hi_i) // 2
            if cost(Fr(mid, S)) <= target:
                lo_i = mid
            else:
                hi_i = mid
        gamma = Fr(lo_i, S)
    assert gamma > f0, (m, 'gamma<=f0')
    weights = [(levels[l][1], min(gamma, levels[l][0]) - min(gamma, levels[l + 1][0])) for l in range(len(levels) - 1)]
    # exact check (3)
    tot = f0 * Mstar + sum(c * M(Dl) for Dl, c in weights)
    assert tot <= target and Fr(8, b**3) < Fr(1, 1000)
    listed_r = []
    for a in range(i + 1):
        for bb in range(j + 1):
            r = 2**a * 3**bb
            rhs = f0 + sum(c for Dl, c in weights if Dl % r == 0)
            if r >= T:
                ok = (f0 <= rhs)          # B = sqrt(m)/T <= f0
                assert ok
                continue
            # min(B, gamma) <= rhs  <=>  gamma <= rhs or B^2 <= rhs^2
            assert gamma <= rhs or B2(r, T) <= rhs * rhs, (m, r)
            if B2(r, T) >= gamma * gamma:
                listed_r.append(r)
    entries = {}
    for r in listed_r:
        # theta < .01 : r^{3/4}/(T sqrt gamma) < .02  <=> r^3 < .02^4 T^4 gamma^2
        assert Fr(r**3) < Fr(2, 100)**4 * T**4 * gamma**2, (m, r, 'theta')
        # t >= m r^{3/4} / (3.14 T sqrt gamma)  <=> t^4 >= m^4 r^3 / (3.14^4 T^4 gamma^2)
        bound4 = Fr(m**4 * r**3) / (Fr(314, 100)**4 * T**4 * gamma**2)
        t = isqrt(isqrt(int(bound4)))
        while Fr(t**4) < bound4:
            t += 1
        for p in range(1, 2 * r):
            if gcd(p, r) != 1:
                continue
            if r % 2:
                q, u, odd = p, t, 0
            else:
                q, u, odd = 2 * p, 2 * t, 1
            # deletion 1: q odd prime to 3: tau unit; half-integer walls D=27 (qD odd >= 3), step m/27
            if q % 2 and q % 3 and 2 * 27 * 27 * u * q <= m and m // 27 + 3 * q * 27 <= E - 6:
                continue
            # deletion 2: q = 2 mod 4 (r even), 3 not | q, H odd: integer walls D=3, step m/12
            if odd and q % 4 == 2 and q % 3 and 6 * 9 * u * q <= m and m // 12 + 4 * q * 3 <= E - 6:
                continue
            entries[(q, odd)] = max(entries.get((q, odd), 0), u)
    return gamma, f0, T, listed_r, entries

def nonunit_params(m, i, j):
    E = Ebar(m)
    out = {}
    for d, D, B0, K0, W0 in ((8, 3, 97, 14500, 148), (27, 1, 325, 18000, 57)):
        P = m // (d * D)
        assert P * d * D == m
        Q = (E - 6 - 2 * P) // D
        assert Q > K0 and P > K0, (m, d, 'Q/P')
        # (1): P even, q=2, D=1, integer walls step <= m/16 (d=8) or m/54 (d=27); pairs c+-2, c+-6: need step+12 <= E-6
        assert m // 16 + 12 <= E - 6
        # size: |tau| = d m w <= d m / B0 ; need |tau|(12 + 4/m) <= m
        assert Fr(d, B0) * (12 + Fr(4, m)) <= 1
        if P % 2:
            assert d == 8 and i == 3
            # q=1, D=3: 2|tau| q D^2 <= m with |tau| = d m w/2 <= d m/(2 B0)
            assert Fr(2 * d * 9, 2 * B0) <= 1 and P + 9 <= E - 6
        # Dirichlet: K = ceil(2.02 d D^2 / w) <= K0 (w > 1/B0), and 2*beta <= 2.02
        Kmax = -((-202 * d * D * D * B0) // 100)
        assert Kmax <= K0 and Fr(m + 1, m) <= Fr(101, 100)
        # W0: k w + 2|t|/m <= 2.02 d D^2 + 1 + 1 < W0 + 1
        assert Fr(202 * d * D * D, 100) + 2 < W0 + 1
        # adjust: 2P + qD <= E - 6 for q <= Q
        assert 2 * P + Q * D <= E - 6
        tnu = m // (Q - K0)
        out[d] = dict(P=P, Q=Q, D=D, K0=K0, W0=W0, tnu=tnu, Podd=P % 2)
    return out

if __name__ == '__main__':
    if sys.argv[1] == 'all':
        fam = family()
        assert len(fam) == 591
        direct = []
        nentries = 0
        for m, i, j in fam:
            nonunit_params(m, i, j)
            gamma, f0, T, lr, ent = units(m, i, j)
            su = sum(ent.values())
            nentries += len(ent)
            if su > m:
                direct.append((m, i, j, su))
            print(m, i, j, 'gamma=%.6f' % float(gamma), 'f0=%.6f' % float(f0), 'maxr=%d' % max(lr), 'nr=%d' % len(lr),
                  'entries=%d' % len(ent), 'sumu/m=%.4f' % (su / m), flush=True)
        print('DIRECT', len(direct), [(m, i, j) for m, i, j, _ in direct])
        print('ALLOK 591 bases, entries', nentries)
    elif sys.argv[1] == 'dump':
        m = int(sys.argv[2])
        i = (m & -m).bit_length() - 1
        j = 0
        mm = m >> i
        while mm % 3 == 0:
            mm //= 3; j += 1
        assert mm == 1
        gamma, f0, T, lr, ent = units(m, i, j)
        nu = nonunit_params(m, i, j)
        with open(sys.argv[3], 'w') as f:
            su = sum(ent.values())
            f.write('%d %d %d %d %d\n' % (m, i, j, Ebar(m), 1 if su > m else 0))
            for d in (8, 27):
                p = nu[d]
                f.write('%d %d %d %d %d %d %d\n' % (d, p['P'], p['Q'], p['D'], p['K0'], p['W0'], p['tnu']))
            f.write('%d\n' % len(ent))
            for (q, odd), u in sorted(ent.items()):
                f.write('%d %d %d\n' % (q, odd, u))
        print('dumped', m, 'entries', len(ent), 'sumu/m', sum(ent.values()) / m)
