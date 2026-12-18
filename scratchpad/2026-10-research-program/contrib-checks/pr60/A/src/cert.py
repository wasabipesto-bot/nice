"""PR 60 referee A: own recomputation of the section 4 interval certificates (exact rationals).
Derivation (mine, see CHECK-A.md): x = h m/l + r, g = r^2, l in {6, 9, 12}; B, s = divmod(x^2, m);
square N_p = [off + p s]_m with off = lam (B - s) - [lam < 0]; for p = p0 mod l, N_p = off + p0 s (mod g l) and
N_p/m = start + g p/m + O(10/m) (mod 1), start = {r0 (p0 - lam) + lam a^2}, r0 = (s - g)/m.
Cube: for k = k0 (mod R), R = 8 l^2, F(k) = bracket(k) + delta(k), bracket(k) = z (mod g l),
z = X C(k0,2) + Z k0 + a^3 m + 3 a^2 r + r^3 kappa, Z = a^3 m^2 + 3 a^2 r m + 3 a g.
Certificate: kappa, k0, p0, bits a0 (square) c0 (cube) with off + p0 s + a0 = floor(z) + c0 (mod g l), and an interval
of length > 1/100 inside the arc [start, start + alpha g] (or shifted by -1), on side a0 of the square cut and side c0
of 1 - {z}.
Search: kappa in {0} (and lam/16 if l = 6), k0 over ALL residues 0..R-1 (taking the first that works in order k0 = 0,1,..),
p0 over all residues mod l (no inversion).
Also checks: the residue classes of m = 2^i 3^j (i, j >= 3) modulo P = g l^4 by direct enumeration of i, j up to 200,
the periodicity of all certificate data under m -> m + P at an actual large family member of each class
that has one, and counts cases."""
from fractions import Fraction as Fr
from math import floor, gcd
import sys

ALPHA = Fr(888, 10000)

def shapes(l):
    if l == 6:
        return [(h, r) for r in (2, -2) for h in (1, 3, 5)]
    if l == 9:
        return [(h, r) for r in (1, -1) for h in (1, 2, 4, 5, 7, 8)]
    return [(h, r) for r in (1, -1) for h in range(1, 12, 2)]

def frac(q):
    return q - floor(q)

def data(m, l, h, r, lam, kappa, k0):
    g = r * r
    a = Fr(h, l)
    x = h * m // l + r
    assert (h * m) % l == 0
    B, s = divmod(x * x, m)
    assert gcd(s, m) == g, (m, x, s)
    r0 = Fr(s - g, m)
    assert (l * r0).denominator == 1 and r0 == frac(a * a * m + 2 * a * r)
    off = lam * (B - s) - (1 if lam < 0 else 0)
    X = x ** 3
    Z = a ** 3 * m * m + 3 * a * a * r * m + 3 * a * g
    z = X * (k0 * (k0 - 1) // 2) + Z * k0 + a ** 3 * m + 3 * a * a * r + r ** 3 * kappa
    return g, a, x, B, s, r0, off, z

def search(m, l, h, r, lam):
    R = 8 * l * l
    kappas = [Fr(0)] + ([Fr(lam, 16)] if l == 6 else [])
    for kappa in kappas:
        for k0 in range(R):
            g, a, x, B, s, r0, off, z = data(m, l, h, r, lam, kappa, k0)
            gl = g * l
            fz, zf = floor(z), frac(z)
            cut = Fr(s, m) if lam < 0 else Fr(m - s, m)
            for a0 in (0, 1):
                for c0 in (0, 1):
                    for p0 in range(l):
                        if (off + p0 * s + a0 - fz - c0) % gl:
                            continue
                        start = frac(r0 * (p0 - lam) + lam * a * a)
                        for shift in (0, -1):
                            lo = max(Fr(0), start + shift, cut if a0 else Fr(0), 1 - zf if c0 else Fr(0))
                            hi = min(Fr(1), start + shift + ALPHA * g, Fr(1) if a0 else cut, Fr(1) if c0 else 1 - zf)
                            if hi - lo > Fr(1, 100):
                                return (kappa, k0, p0, a0, c0, lo, hi)
    return None

def key(m, l, h, r, lam):
    """data that must be periodic: r0, off mod gl, s mod gl, floor(z) mod gl, {z} for k0 in a few values"""
    out = []
    for kappa in ([Fr(0)] + ([Fr(lam, 16)] if l == 6 else [])):
        for k0 in (0, 1, 2, 3, 7, 30):
            g, a, x, B, s, r0, off, z = data(m, l, h, r, lam, kappa, k0)
            gl = g * l
            out.append((r0, off % gl, s % gl, floor(z) % gl, frac(z)))
    return out

def main():
    total = {}
    for l in (6, 9, 12):
        g = 4 if l == 6 else 1
        P = g * l ** 4
        # classes by direct enumeration of exponents; keep smallest and a large (>= 1e16) member of each class
        small, large = {}, {}
        for i in range(3, 201):
            for j in range(3, 201):
                m = 2 ** i * 3 ** j
                c = m % P
                if c not in small or m < small[c]:
                    small[c] = m
                if m >= 10 ** 16 and (c not in large or m < large[c]):
                    large[c] = m
        # closure of 216 under x2, x3 mod P (the contribution's orbit), compared
        orb = {216 % P}
        todo = [216 % P]
        while todo:
            c = todo.pop()
            for v in (2 * c % P, 3 * c % P):
                if v not in orb:
                    orb.add(v); todo.append(v)
        print(f'l {l} P {P} classes(direct) {len(small)} orbit {len(orb)} equal {set(small) == orb} '
              f'classes with a member >= 1e16: {len(large)}', flush=True)
        cases = found = kap = maxk0 = per = 0
        for c in sorted(small):
            m = small[c]
            for h, r in shapes(l):
                for lam in (-1, 1):
                    cases += 1
                    res = search(m, l, h, r, lam)
                    if res is None:
                        print('  NO CERTIFICATE', l, c, m, h, r, lam, flush=True)
                        continue
                    found += 1
                    kap += res[0] != 0
                    maxk0 = max(maxk0, res[1])
                    if c in large:
                        M = large[c]
                        if key(M, l, h, r, lam) != key(m, l, h, r, lam):
                            print('  PERIODICITY FAILS', l, c, m, M, h, r, lam, flush=True)
                        else:
                            per += 1
        print(f'l {l} cases {cases} certified {found} kappa_nonzero {kap} max_k0 {maxk0} '
              f'periodicity_checked_at_member>=1e16 {per}', flush=True)
        total[l] = (cases, found)
    print('total', total, sum(v[0] for v in total.values()), sum(v[1] for v in total.values()))

main()
