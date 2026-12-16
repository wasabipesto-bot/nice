"""Referee A, PR 58, section 7: own recomputation of the 32 interval certificates (16 shapes x 2 sides), the
period-one argument (data identical for i = 58..90), and direct modular-power tests of the conclusion
(each of the 32 ends has a repeated label inside the E-window) at i = 58..63, 80, 100, 179, 300.
Also section 7.2 (x = 3 and x = m-3) by direct labels."""
from fractions import Fraction as Fr
from math import comb, isqrt
import random
import sys

l, R = 8, 512
SH = []
SH += [(1, Fr(0)), (-1, Fr(1))]                       # d = 1: x = 1, m-1
for q in (4, 8, 16):
    for h in range(1, q // 2, 2):                       # h odd, alpha = 2h/q in (0,1)
        for e in (2, -2):
            SH.append((e, Fr(2 * h, q)))
assert len(SH) == 16


def floorF(a):
    return a.numerator // a.denominator


def fracF(a):
    return a - floorF(a)


def data(i, e, al, lam, k0):
    m = 3 << i
    g = e * e
    gl = g * l
    b0 = al * al * m + 2 * al * e
    r0 = fracF(b0)
    B = floorF(b0)
    off = lam * (B - g) - (1 if lam < 0 else 0)
    cut = r0 if lam < 0 else 1 - r0
    z = e ** 3 * comb(k0, 2) + (al ** 3 * m * m + 3 * al * al * e * m + 3 * al * g) * k0 + al ** 3 * m + 3 * al * al * e
    return dict(m=m, g=g, gl=gl, r0=r0, Bmod=B % gl, off=off % gl, cut=cut, zfl=floorF(z) % gl, zfr=fracF(z))


def certificates(i, kmax=R):
    res = []
    for e, al in SH:
        for lam in (1, -1):
            best = None
            for k0 in range(kmax):
                D = data(i, e, al, lam, k0)
                gl, g = D['gl'], D['g']
                for p0 in range(l):
                    start = fracF(D['r0'] * (p0 - lam) + lam * al * al)
                    for a0 in (0, 1):
                        for c0 in (0, 1):
                            if (D['off'] + g * p0 + a0 - D['zfl'] - c0) % gl:
                                continue
                            for sh in (0, -1):
                                lo = max(Fr(0), start + sh)
                                hi = min(Fr(1), start + sh + Fr(84, 1000) * g)
                                if a0:
                                    lo = max(lo, D['cut'])
                                else:
                                    hi = min(hi, D['cut'])
                                if c0:
                                    lo = max(lo, 1 - D['zfr'])
                                else:
                                    hi = min(hi, 1 - D['zfr'])
                                if hi - lo > Fr(1, 100):
                                    cand = (k0, p0, a0, c0, sh, lo, hi)
                                    if best is None or (hi - lo) > (best[6] - best[5]) and best[0] == k0:
                                        best = cand
                if best is not None:
                    break
            res.append(((e, al, lam), best))
    return res


def period_check():
    """the data entering the certificates are the same for every i >= 58 (checked to 90)."""
    ref = None
    for i in range(58, 91):
        cur = []
        for e, al in SH:
            for lam in (1, -1):
                for k0 in range(6):
                    D = data(i, e, al, lam, k0)
                    cur.append((D['r0'], D['Bmod'], D['off'], D['cut'], D['zfl'], D['zfr']))
        if ref is None:
            ref = cur
        elif cur != ref:
            return f"differs at i={i}"
    return "identical for i = 58..90"


def labels(m, x):
    b, m2, m3 = m + 1, m * m, m ** 3
    X = x ** 3
    B, s = divmod(x * x, m)

    def cube(k):
        return b * (X * (1 + k * m + (k * (k - 1) // 2) * m2) % m3) // m3

    def square(p, lam):
        return b * (lam * x * x * (1 + (lam * p - 1) * m) % m2) // m2
    return cube, square, B, s


def find_match(i, x, lam, rng, tries=20000, small=False):
    m = 3 << i
    E = -(-84 * m // 1000)
    cube, square, B, s = labels(m, x)
    from math import gcd
    g = gcd(s, m)
    n = m // g
    inv = pow(s // g, -1, n)
    sq = isqrt(m)
    for t in range(tries):
        if small:
            k = lam * (2 * R + rng.randrange(0, 2 * sq // R) * R) + rng.randrange(6)
        else:
            k = rng.randrange(2, E - 4) if lam == 1 else -rng.randrange(1, E + 1)
        if not (2 <= k <= E - 5 if lam == 1 else -E <= k <= -1):
            continue
        D = cube(k)
        for N in (D, D - 1):
            rhs = (N - B) % m if lam == 1 else (N + B + 1) % m
            if rhs % g:
                continue
            u = (rhs // g) * inv % n
            p = (u + 1) % n if lam == 1 else (u - 1) % n
            while p < 2:
                p += n
            if p <= E - 3 and square(p, lam) == D:
                return (k, p, t + 1)
    return None


if __name__ == '__main__':
    print("period:", period_check(), flush=True)
    cs = certificates(58)
    worst = None
    maxk0 = 0
    for (e, al, lam), c in cs:
        if c is None:
            print("NO CERTIFICATE", e, al, lam)
            continue
        k0, p0, a0, c0, sh, lo, hi = c
        maxk0 = max(maxk0, k0)
        worst = hi - lo if worst is None else min(worst, hi - lo)
        print(f"shape x=({al})m+({e}) side={'high' if lam == 1 else 'low'}: k0={k0} p0={p0} a0={a0} c0={c0} "
              f"shift={sh} interval=[{float(lo):.4f},{float(hi):.4f}] length {float(hi - lo):.4f}")
    print(f"certificates found: {sum(1 for _, c in cs if c)} / 32; max k0 = {maxk0}; min length {float(worst):.4f}",
          flush=True)
    rng = random.Random(58)
    for i in [58, 59, 60, 61, 62, 63, 80, 100, 179, 300]:
        m = 3 << i
        fails = []
        nsmall = 0
        for e, al in SH:
            x = al * m + e
            assert x.denominator == 1
            x = int(x)
            for lam in (1, -1):
                r1 = find_match(i, x, lam, rng)
                r2 = find_match(i, x, lam, rng, tries=20000, small=True)
                if r1 is None:
                    fails.append((x, lam, 'window'))
                if r2 is not None:
                    nsmall += 1
        # section 7.2: x = 3 (low k=-2 vs square p=8 ; high k=2 vs p=4) and x = m-3
        cube, square, B, s = labels(m, 3)
        ok3 = cube(-2) == square(8, -1) == 81 and cube(2) == square(4, 1) == 27
        f3 = [lam for lam in (1, -1) if find_match(i, m - 3, lam, rng) is None]
        print(f"i={i}: 32 ends, random-window matches missing: {fails}; matches found with |k| <= 2 sqrt m, "
              f"k = k0 mod R (the section 7 regime): {nsmall}/32; x=3 labels (81, 27) as stated: {ok3}; "
              f"x=m-3 ends without match: {f3}", flush=True)
