"""Referee A, PR 140: my own certificate for the six digits x = (m/6) r + d, r in {1,3,5}, d = +-3,
m = 972 (2t+1).  Written from the definitions in the package (Lumen.Wall.digit / raw / phase / scale,
Lumen.Dyadic.sq / cu, digit_cert); the contributed odd.py is not run or copied.

Output: a Lean file (stdout) with theorems r1n r1p r3n r3p r5n r5p of the form
  (t : Z) (ht : 9000 <= t) : exists w, Seven.hit (972 + 1944*t) (x0 + x1*t) w
and a log (stderr) of every witness and every check.
"""
import sys
from fractions import Fraction as Fr
from math import gcd

T0 = 10 ** 7
TESTS = [9000, 9001, 9002, 9841, 10000, 12345, 29524, 88573, 10 ** 5 + 1, 10 ** 6 + 7, 797161,
         10 ** 7 + 1, 3 ** 20 // 2, 10 ** 9 + 7, 10 ** 12 + 3]


def mof(t):
    return 972 * (2 * t + 1)


def xof(t, r, d):
    return 162 * (2 * t + 1) * r + d


def cube_lab(m, x, k):
    N = (m + 1) * x ** 3 * (m * m * k * (k - 1) + 2 * m * k + 2)
    D = 2 * m ** 3
    Q = N // D
    return Q % (m + 1), Q // (m + 1)


def sq_lab(m, x, s, a):
    N = (m + 1) * (x * x * (s + m * a))
    D = m * m
    Q = N // D
    return Q % (m + 1), Q // (m + 1)


def square_addresses(m, x, s, Z, lo, hi):
    """all a in [lo, hi] with sq label Z (exact: label = floor((m+1) F / m^2), F = x^2 (s + m a) mod m^2)."""
    h, e = divmod(s * x * x, m)
    x2 = x * x
    g = gcd(x2, m)
    inv = pow(x2 // g, -1, m // g)
    out = []
    w0 = max(0, Z * m // (m + 1) - 3)
    for w in range(w0, min(m, w0 + 8)):
        if (m + 1) * (m * w + e) // (m * m) != Z:
            continue
        if (w - h) % g:
            continue
        a = ((w - h) // g * inv) % (m // g)
        while a < lo:
            a += m // g
        while a <= hi:
            assert sq_lab(m, x, s, a)[0] == Z
            out.append(a)
            a += m // g
    return out


def ok_at(t, r, d, l, al, be, ga, de):
    m, x = mof(t), xof(t, r, d)
    k = l * (al * t + be)
    a = ga * t + de
    if l == 1:
        if not (1 <= a and 10 * (a + 4) <= m and 2 <= k and 10 * (k + 5) <= m):
            return False
        return cube_lab(m, x, k)[0] == sq_lab(m, x, 1, a)[0]
    if not (3 <= a and 10 * (a + 2) <= m and -m <= 10 * k and k <= -1):
        return False
    return cube_lab(m, x, k)[0] == sq_lab(m, x, -1, a)[0]


def find(r, d, l):
    t = T0
    m, x = mof(t), xof(t, r, d)
    s = l
    for be_abs in range(0, 80):
        for al in range(1, 195):
            for be in ([be_abs, -be_abs] if be_abs else [0]):
                k = l * (al * t + be)
                if l == 1 and not (2 <= k and 10 * (k + 5) <= m):
                    continue
                if l == -1 and not (-m <= 10 * k and k <= -1):
                    continue
                Z = cube_lab(m, x, k)[0]
                lo = 1 if l == 1 else 3
                hi = (m // 10 - 4) if l == 1 else (m // 10 - 2)
                for a in square_addresses(m, x, s, Z, lo, hi):
                    for ga in (a // t - 1, a // t, a // t + 1):
                        de = a - ga * t
                        if ga < 0 or abs(de) > 10 ** 6:
                            continue
                        if all(ok_at(tt, r, d, l, al, be, ga, de) for tt in TESTS + list(range(T0 + 1, T0 + 7))):
                            return al, be, ga, de
    return None


# ---- exact polynomials in one variable: lists of Fractions / ints, index = degree
def padd(p, q):
    n = max(len(p), len(q))
    return [(p[i] if i < len(p) else 0) + (q[i] if i < len(q) else 0) for i in range(n)]


def pmul(p, q):
    out = [0] * (len(p) + len(q) - 1)
    for i, a in enumerate(p):
        for j, b in enumerate(q):
            out[i + j] += a * b
    return out


def pscale(p, c):
    return [c * a for a in p]


def peval(p, t):
    return sum(c * t ** i for i, c in enumerate(p))


def ptrim(p):
    p = list(p)
    while len(p) > 1 and p[-1] == 0:
        p.pop()
    return p


def interp(points):
    """Lagrange interpolation in exact rationals; points: list of (t, value)."""
    res = [Fr(0)]
    for i, (ti, vi) in enumerate(points):
        basis = [Fr(1)]
        den = Fr(1)
        for j, (tj, _) in enumerate(points):
            if j != i:
                basis = pmul(basis, [Fr(-tj), Fr(1)])
                den *= (ti - tj)
        res = padd(res, pscale(basis, Fr(vi) / den))
    res = ptrim(res)
    assert all(c.denominator == 1 for c in res), res
    return [int(c) for c in res]


def shift(p, s):
    """p(u + s)"""
    out = [0]
    for i, c in enumerate(p):
        term = [c]
        for _ in range(i):
            term = pmul(term, [s, 1])
        out = padd(out, term)
    return ptrim(out)


def lean_poly(p, v='t'):
    parts = []
    for i, c in enumerate(p):
        if c == 0:
            continue
        mono = '' if i == 0 else (v if i == 1 else f'{v}^{i}')
        parts.append(f'({c})' + ('' if i == 0 else '*' + mono))
    return '(' + (' + '.join(parts) if parts else '0') + ')'


def fit(fn, label):
    pts = [(t, fn(t)) for t in range(10000, 10007)]
    p = interp(pts)
    for tt in TESTS + [20000, 123457]:
        assert peval(p, tt) == fn(tt), (label, tt)
    return p


def check_ineq(Np, Dp, zp, qp, mp, label):
    """polynomials in t; returns coefficient lists in u = t - 9000 of P1 = N - D(z+(m+1)q), P2 = D(z+(m+1)q+1) - N"""
    inner = padd(zp, pmul(padd(mp, [1]), qp))
    P1 = ptrim(padd(Np, pscale(pmul(Dp, inner), -1)))
    P2 = ptrim(padd(pmul(Dp, padd(inner, [1])), pscale(Np, -1)))
    U1, U2 = shift(P1, 9000), shift(P2, 9000)
    ok1 = all(c >= 0 for c in U1)
    ok2 = all(c >= 0 for c in U2) and U2[0] > 0
    print(f'  {label}: P1(u) coeffs nonneg {ok1} (deg {len(U1)-1}), P2(u) coeffs nonneg and const>0 {ok2} (deg {len(U2)-1})',
          file=sys.stderr)
    assert ok1 and ok2
    return U1, U2


def main():
    log = sys.stderr
    mp = [972, 1944]
    out = ['import SevenCheck', '',
           '/- Referee A of PR 140: certificate for the six digits r in {1,3,5}, d = +-3, written by my own',
           '   generator (gen_cert.py) from the package definitions. Not the contributed OddCert. -/',
           'namespace Lumen.FourThree', 'open F12S Lumen.Dyadic', 'set_option maxHeartbeats 4000000', '']
    for r in (1, 3, 5):
        for d in (-3, 3):
            name = f'r{r}' + ('n' if d < 0 else 'p')
            xp = [162 * r + d, 324 * r]
            wit = {}
            for l in (1, -1):
                w = find(r, d, l)
                print(f'{name} l={l}: k = {l}*({w[0]}*t + {w[1]}), a = {w[2]}*t + {w[3]}', file=log)
                assert w is not None
                wit[l] = w
            proofs = []
            tup = []
            for l in (1, -1):
                al, be, ga, de = wit[l]
                kp = [l * be, l * al]
                ap = [de, ga]
                tup.append((ap, kp))
                Z = fit(lambda t: cube_lab(mof(t), xof(t, r, d), l * (al * t + be))[0], name + ' Z')
                qc = fit(lambda t: cube_lab(mof(t), xof(t, r, d), l * (al * t + be))[1], name + ' qc')
                Z2 = fit(lambda t: sq_lab(mof(t), xof(t, r, d), l, ga * t + de)[0], name + ' Z2')
                qs = fit(lambda t: sq_lab(mof(t), xof(t, r, d), l, ga * t + de)[1], name + ' qs')
                assert Z == Z2
                print(f'  l={l}: label Z = {Z}, cube turns deg {len(qc)-1}, square turns deg {len(qs)-1}', file=log)
                # cube: N = (m+1) X (m^2 k(k-1) + 2 m k + 2), D = 2 m^3, X = x^3
                X3 = pmul(pmul(xp, xp), xp)
                m2 = pmul(mp, mp)
                inner = padd(padd(pmul(m2, pmul(kp, padd(kp, [-1]))), pscale(pmul(mp, kp), 2)), [2])
                Nc = pmul(pmul(padd(mp, [1]), X3), inner)
                Dc = pscale(pmul(m2, mp), 2)
                check_ineq(Nc, Dc, Z, qc, mp, name + f' cube l={l}')
                # square: N = (m+1) x^2 (s + m a), D = m^2
                Ns = pmul(padd(mp, [1]), pmul(pmul(xp, xp), padd([l], pmul(mp, ap))))
                check_ineq(Ns, m2, Z, qs, mp, name + f' square l={l}')
                # z <= m and 0 <= z must be linear for omega
                assert len(Z) <= 2
                proofs.append((Z, qc, qs, kp, ap, l))
            M = '(972 + 1944*t)'
            Xs = f'({xp[0]} + {xp[1]}*t)'
            (A, K), (C, J) = tup
            out.append(f'theorem {name} (t : ℤ) (ht : 9000 ≤ t) :')
            out.append(f'    ∃ w, Seven.hit {M} {Xs} w := by')
            for idx, (Z, qc, qs, kp, ap, l) in enumerate(proofs):
                sgn = '1' if l == 1 else '(-1)'
                out.append(f'  have c{idx} : cu {M} {Xs} {lean_poly(kp)} = {lean_poly(Z)} := by')
                out.append('    unfold cu F12S.C70.lab Lumen.Wall.digit')
                out.append(f'    apply digit_cert _ _ _ {lean_poly(qc)} _ (by unfold Lumen.Wall.scale; positivity) (by omega) (by omega)')
                out.append('    all_goals')
                out.append('      obtain ⟨u, hu, rfl⟩ : ∃ u : ℤ, 0 ≤ u ∧ t = u + 9000 := ⟨t - 9000, by omega, by omega⟩')
                out.append('      unfold Lumen.Wall.raw Lumen.Wall.phase Lumen.Wall.scale')
                out.append('      ring_nf')
                out.append('      positivity')
                out.append(f'  have s{idx} : Lumen.Dyadic.sq {M} {Xs} {sgn} {lean_poly(ap)} = {lean_poly(Z)} := by')
                out.append('    unfold Lumen.Dyadic.sq')
                out.append(f'    apply digit_cert _ _ _ {lean_poly(qs)} _ (by positivity) (by omega) (by omega)')
                out.append('    all_goals')
                out.append('      obtain ⟨u, hu, rfl⟩ : ∃ u : ℤ, 0 ≤ u ∧ t = u + 9000 := ⟨t - 9000, by omega, by omega⟩')
                out.append('      ring_nf')
                out.append('      positivity')
            out.append(f'  refine ⟨({lean_poly(A)}, {lean_poly(K)}, {lean_poly(C)}, {lean_poly(J)}), Or.inl ?_, Or.inl ?_⟩')
            out.append('  · dsimp only')
            out.append('    exact ⟨by omega, by omega, by omega, by omega, c0.trans s0.symm⟩')
            out.append('  · dsimp only')
            out.append('    exact ⟨by omega, by omega, by omega, by omega, c1.trans s1.symm⟩')
            out.append('')
            out.append(f'#print axioms {name}')
            out.append('')
    out.append('end Lumen.FourThree')
    print('\n'.join(out))


if __name__ == '__main__':
    main()
