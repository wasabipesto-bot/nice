"""Auditor's own tests of V1 (shapes), V2 (certificates, period), V3 (the walk) for round 15 (TD 7.1).

mode 'shapes':  brute force over the digits of the rows d = 1, 8 at i = 8..14 with a relation of CubeTab41 and
                gcd(H, q) = 1: the set of (q, h, e) with q x = h|e| m + q e, against the 16 shapes of R15V2T58.
mode 'cert I..': arcLen41 implemented from the Lean definition (R15Defs), the 32 certificates parsed from
                R15V2T58.lean, evaluated at every exponent given; and ALL admitted certificates at i = 58 counted.
mode 'walk N SEED I..': V3 semantics.  For N certificates admitted by ArcOK41 at m = 3*2^58 (a random sample plus,
                per shape and side, the admitted one with the shortest interval and the one with the largest k0),
                at each exponent I: the walk k = k0 + 2 side R + j side R, j = 0..floor(2 sqrt m / R); every step whose
                cube label D has D/m inside [lo + .004, hi - .004] must have a square address of the same end's
                window with the same label (the text: "the target ... lies on the certified square arc and in the
                correct class"); also: at least one hit on the walk.  Counts violations.
"""
import sys, re, random
from fractions import Fraction as F
from math import isqrt, gcd, floor

def ffloor(v): return v.numerator // v.denominator
def fract(v): return v - ffloor(v)

def arcLen41(m, q, h, e, side, k16, k0, a0, c0, mv):
    al = F(h * abs(e), q); g = e * e
    b0 = al ** 2 * m + 2 * al * e; r0 = fract(b0); B = ffloor(b0)
    off = side * (B - g) - (1 if side < 0 else 0)
    cut = r0 if side < 0 else 1 - r0
    z = F(e ** 3) * F(k0 * (k0 - 1), 2) + (al ** 3 * m * m + 3 * al ** 2 * e * m + 3 * al * g) * k0 \
        + al ** 3 * m + 3 * al ** 2 * e + F(e ** 3 * k16, 16)
    dl = ffloor(z) + (1 if c0 else 0) - off - (1 if a0 else 0)
    if dl % g: return F(-1), None
    p0 = (dl // g) % 8
    start = fract(r0 * (p0 - side) + side * al ** 2)
    mvq = 1 if mv else 0
    lo = max(max(F(0), cut if a0 else F(0)), max(1 - fract(z) if c0 else F(0), start - mvq))
    hi = min(min(F(1), F(1) if a0 else cut), min(F(1) if c0 else 1 - fract(z), start + F(84, 1000) * g - mvq))
    return hi - lo, (lo, hi)

def ArcOK(m, *c):
    k16, k0 = c[4], c[5]
    L, _ = arcLen41(m, *c)
    return k16 == 0 and k0 < 512 and L > F(1, 100)

def parse_certs():
    import os
    loc = os.path.join(os.path.dirname(os.path.abspath(__file__)), 'R15V2T58.lean')
    s = open(loc if os.path.exists(loc) else '../../design15-work/runs/R15V2T58.lean').read()
    out = []
    for name, side in (('v2_L58p', 1), ('v2_L58n', -1)):
        blk = s[s.index('def ' + name):]; blk = blk[blk.index('['):blk.index(']')]
        for t in re.findall(r'\(([^()]*)\)', blk):
            f = [v.strip() for v in t.split(',')]
            q, h, e, k16, k0 = map(int, f[:5]); a0, c0, mv = (v == 'true' for v in f[5:8])
            out.append((q, h, e, side, k16, k0, a0, c0, mv))
    assert len(out) == 32
    s2 = s[s.index('def v2_shapes41'):]; s2 = s2[s2.index('['):s2.index(']')]
    shapes = [tuple(map(int, t.split(','))) for t in re.findall(r'\(([^()]*)\)', s2)]
    return out, shapes

def shape41(q, h, e):
    return ((((e in (1, -1)) and q == 1) or ((e in (2, -2)) and q in (4, 8, 16))) and h * abs(e) <= q and
            (q <= 1 or h % 2 == 1) and not (h == 0 and e < 0) and not (h * abs(e) == q and e > 0))

def mode_shapes():
    _, shapes = parse_certs()
    for i in range(8, 15):
        m = 3 * 2 ** i; found = set()
        for d, xs in ((1, lambda y: y), (8, lambda y: 2 * y)):
            for y in range(1, m, 2):
                if y % 3 == 0: continue
                x = xs(y)
                if not (1 <= x < m): continue
                pairs = [(1, 1)] if d == 1 else [(4, 4), (8, 8), (16, 16)]
                for q, at in pairs:
                    for t in (at, -at):
                        if (q * y ** 3 - t) % m: continue
                        H = (q * y ** 3 - t) // m
                        if gcd(H, q) != 1: continue
                        sols = [(hh, e) for e in (1, -1, 2, -2) for hh in range(0, 17)
                                if q * x == hh * abs(e) * m + q * e and shape41(q, hh, e)]
                        assert sols, (i, d, x, q, t)
                        for hh, e in sols: found.add((q, hh, e))
        print('i=%d: shapes from digits %d, equal to v2_shapes41: %s, missing %s, extra %s' % (
            i, len(found), found == set(shapes), set(shapes) - found, found - set(shapes)))
    allsh = sorted((q, h, e) for q in (1, 4, 8, 16) for h in range(17) for e in (1, -1, 2, -2) if shape41(q, h, e))
    print('every (q, h <= 16, e) with Shape41: %d, equal to v2_shapes41 as a set: %s' % (len(allsh), set(allsh) == set(shapes)))

def mode_cert(exps):
    certs, shapes = parse_certs()
    for i in exps:
        m = 3 * 2 ** i
        lens = [arcLen41(m, *c[:4], *c[4:])[0] for c in certs]
        ok = all(ArcOK(m, *c) for c in certs)
        print('i=%d: designer certificates all ArcOK41: %s, least length %s' % (i, ok, float(min(lens))))
    m = 3 * 2 ** 58; n = 0; per = {}
    for (q, h, e) in shapes:
        for side in (1, -1):
            for k0 in range(512):
                for a0 in (False, True):
                    for c0 in (False, True):
                        for mv in (False, True):
                            L, _ = arcLen41(m, q, h, e, side, 0, k0, a0, c0, mv)
                            if L > F(1, 100):
                                n += 1; per[(q, h, e, side)] = per.get((q, h, e, side), 0) + 1
    print('admitted certificates at i=58 (kappa16 = 0, k0 < 512): %d; per shape-side min %d max %d; every shape-side has one: %s'
          % (n, min(per.values()), max(per.values()), len(per) == 32))

def mode_walk(N, seed, exps):
    certs, shapes = parse_certs()
    rng = random.Random(seed)
    m58 = 3 * 2 ** 58
    adm = []
    for (q, h, e) in shapes:
        for side in (1, -1):
            loc = []
            for k0 in range(512):
                for a0 in (False, True):
                    for c0 in (False, True):
                        for mv in (False, True):
                            L, _ = arcLen41(m58, q, h, e, side, 0, k0, a0, c0, mv)
                            if L > F(1, 100): loc.append((L, (q, h, e, side, 0, k0, a0, c0, mv)))
            loc.sort()
            adm.extend(c for _, c in loc)
            pick = [loc[0][1], max(loc, key=lambda t: t[1][5])[1]]
            for c in pick:
                if c not in certs: certs.append(c)
    sample = certs[:N] if N <= len(certs) else certs + rng.sample(adm, N - len(certs))
    print('certificates tested: %d (32 designer + %d shortest/largest-k0 + random)' % (len(sample), len(certs) - 32), flush=True)
    for i in exps:
        m = 3 * 2 ** i; b = m + 1; E = (84 * m + 999) // 1000; m2, m3 = m * m, m ** 3; R = 512
        J = (2 * isqrt(m)) // R
        viol = 0; nohit = 0; inside_steps = 0
        for c in sample:
            q, h, e, side = c[:4]
            L, (lo, hi) = arcLen41(m, *c)
            assert L > F(1, 100), ('certificate not admitted at', i, c)
            x = (h * abs(e) * m) // q + e
            assert (h * abs(e) * m) % q == 0 and 0 < x < m
            x2, x3 = x * x, x ** 3
            eps, A = side, (1 if side == 1 else 3)
            klo, khi = (2, E - 5) if side == 1 else (-E, -1)
            g = gcd(x2, m); N0 = m // g; ix = pow((x2 // g) % N0, -1, N0)
            chi, clo = divmod((x2 * eps) % m2, m)
            lo_n = lo + F(4, 1000); hi_n = hi - F(4, 1000)
            lo_i = ffloor(lo_n * m) + 1; hi_i = ffloor(hi_n * m)
            hit_any = False
            for j in range(J + 1):
                k = c[5] + 2 * side * R + j * side * R
                assert klo <= k <= khi
                D = (b * ((x3 * (m2 * (k * (k - 1) // 2) + m * k + 1)) % m3)) // m3
                inside = lo_i <= D <= hi_i
                if not inside and hit_any: continue
                hit = False
                for u in (D, D - 1):
                    if not (0 <= u < m): continue
                    if (b * (m * u + clo)) // m2 != D: continue
                    if (u - chi) % g: continue
                    a = (((u - chi) // g) * ix) % N0
                    a += ((A - a + N0 - 1) // N0) * N0
                    if a <= A + E - 5:
                        hit = True; break
                hit_any |= hit
                if inside:
                    inside_steps += 1
                    if not hit:
                        viol += 1
            nohit += not hit_any
        print('i=%d J=%d: certificates %d, steps inside the inset interval %d, of them WITHOUT a square hit %d; '
              'certificates whose walk has no hit at all %d' % (i, J, len(sample), inside_steps, viol, nohit), flush=True)

if __name__ == '__main__':
    md = sys.argv[1]
    if md == 'shapes': mode_shapes()
    elif md == 'cert': mode_cert(list(map(int, sys.argv[2:])))
    elif md == 'walk': mode_walk(int(sys.argv[2]), int(sys.argv[3]), list(map(int, sys.argv[4:])))
