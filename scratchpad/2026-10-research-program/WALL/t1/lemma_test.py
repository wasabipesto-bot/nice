# Referee tests of the collinearity lemma and its use in Theorem 1 (standard library only).
# Usage: python3 lemma_test.py exhaustive B1 B2 | random B1 B2 SEED | cubic SEED | testA
import sys, os, random
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from fractions import Fraction as Fr
from math import floor, ceil
from common import root_interval, forms, extreme_points, digit


def tmax(e, P, b, H):
    """Largest T >= 1 with T*E(T) < 1 for the source's E (0 if none)."""
    M = b ** P
    lo, hi = 0, 1
    while True:
        _, _, EM, _ = forms(e, 0, hi, P, b, H)
        if hi * EM < M:
            lo, hi = hi, hi * 2
        else:
            break
    while hi - lo > 1:
        mid = (lo + hi) // 2
        _, _, EM, _ = forms(e, 0, mid, P, b, H)
        if mid * EM < M:
            lo = mid
        else:
            hi = mid
    return lo


def check_block(e, a, T, P, b, H, top, check_fs=True, digits=True):
    """Returns dict: hyp (T*E<1), npts, multi (two points over one u), noncol, bad (corrected
    floor wrong), raw (uncorrected lower tangent wrong), pieces, choices (list), fsok."""
    N0, S, EM, M = forms(e, a, T, P, b, H)
    hyp = T * EM < M
    pts = []
    for u in range(T):
        g = N0 + S * u
        zlo = -((-g) // M)
        zhi = (g + EM) // M
        for z in range(zlo, zhi + 1):
            pts.append((u, z))
    multi = len({u for u, _ in pts}) < len(pts)
    noncol = False
    if len(pts) >= 3:
        (x0, y0), (x1, y1) = pts[0], pts[-1]
        for (x, y) in pts[1:-1]:
            if (x1 - x0) * (y - y0) - (y1 - y0) * (x - x0) != 0:
                noncol = True
                break
    fsok = None
    if check_fs and EM < M:
        ext = extreme_points(T, N0, S, EM, M)
        fsok = (ext is None and not pts) or (ext is not None and pts and ext[0] == pts[0] and ext[1] == pts[-1])
    res = dict(hyp=hyp, npts=len(pts), multi=multi, noncol=noncol, fsok=fsok)
    if multi:  # the rule is undefined (vertical line); count as failure of the method
        res.update(bad=None, raw=None, pieces=None, choices=None, digbad=None)
        return res
    if pts:
        (u1, z1), (u2, z2) = pts[0], pts[-1]
    choices, bad, raw, digbad = [], 0, 0, 0
    for u in range(T):
        n = a + u
        ne = n ** e
        g = N0 + S * u
        if not pts:
            up = False
        elif u1 == u2:
            up = ne >= M * z1
        else:
            up = ne * (u2 - u1) >= M * (z1 * (u2 - u1) + (z2 - z1) * (u - u1))
        num = g + EM if up else g
        choices.append(up)
        true = ne // M
        if num // M != true:
            bad += 1
        if g // M != true:
            raw += 1
        if digits:
            for j in range(0, top - P + 1):
                if (num // (M * b ** j)) % b != digit(ne, P + j, b):
                    digbad += 1
                    break
    pieces = 1 + sum(1 for i in range(1, T) if choices[i] != choices[i - 1]) if T else 0
    res.update(bad=bad, raw=raw, pieces=pieces, choices=choices, digbad=digbad)
    return res


def blocks(s, e_, T, off):
    out = []
    if off:
        out.append((s, min(off, e_ - s)))
    x = s + off
    while x < e_:
        out.append((x, min(T, e_ - x)))
        x += T
    return out


class Tally:
    def __init__(self):
        self.d = dict(blocks=0, hyp=0, noncol=0, multi=0, bad_blocks=0, bad_inputs=0, raw_inputs=0,
                      maxpieces=0, digbad=0, fsfail=0, maxpts=0)

    def add(self, r):
        d = self.d
        d['blocks'] += 1
        d['hyp'] += r['hyp']
        d['noncol'] += r['noncol']
        d['multi'] += r['multi']
        d['maxpts'] = max(d['maxpts'], r['npts'])
        if r['fsok'] is False:
            d['fsfail'] += 1
        if r['bad'] is None:
            d['bad_blocks'] += 1
            return
        d['bad_blocks'] += r['bad'] > 0
        d['bad_inputs'] += r['bad']
        d['raw_inputs'] += r['raw']
        d['digbad'] += r['digbad']
        d['maxpieces'] = max(d['maxpieces'], r['pieces'])

    def __str__(self):
        return ' '.join(f'{k}={v}' for k, v in self.d.items())


def exhaustive(b):
    L = (b + 3) // 5
    H = b ** L
    s, e_ = root_interval(b)
    print(f'# base {b}: L={L} H={H} roots [{s},{e_}) count {e_ - s}', flush=True)
    # (1) each power and lowest position separately, T = Tmax, two alignments; violations at Tmax+1, 2Tmax, 4Tmax
    for e in (2, 3):
        Ps = range(1, 2 * L) if e == 2 else range(L + 1, 3 * L)
        top = 2 * L if e == 2 else 3 * L
        for P in Ps:
            T = tmax(e, P, b, H)
            if T < 2:
                continue
            for label, TT, offs in (('ok', T, (0, T // 2)), ('viol+1', T + 1, (0,)),
                                    ('viol2x', 2 * T, (0,)), ('viol4x', 4 * T, (0,))):
                if TT > (e_ - s):
                    continue
                tl = Tally()
                for off in offs:
                    for (a, t) in blocks(s, e_, TT, off):
                        tl.add(check_block(e, a, t, P, b, H, top, check_fs=(label == 'ok'), digits=(label == 'ok')))
                print(f'e={e} P={P} T={TT} {label}: {tl}', flush=True)
    # (2) theorem configurations: alpha = i/L, p0 = ceil(alpha L), q0 = ceil((1+alpha) L),
    #     T = floor(H^(alpha/3)/2); merged pieces for square and cube on common blocks
    for i in range(1, L + 1):
        p0, q0 = i, L + i
        T = 1
        while (T + 1) ** 3 * 8 <= b ** i:  # floor(H^(alpha/3)/2) with H^alpha = b^i
            T += 1
        if T < 2:
            print(f'theorem alpha={i}/{L}: T={T} < 2, skipped')
            continue
        mx, nbad, hypok, nb = 0, 0, True, 0
        for (a, t) in blocks(s, e_, T, 0):
            r2 = check_block(2, a, t, p0, b, H, 2 * L, check_fs=False)
            r3 = check_block(3, a, t, q0, b, H, 3 * L, check_fs=False)
            hypok &= r2['hyp'] and r3['hyp']
            nbad += (r2['bad'] or 0) + (r3['bad'] or 0) + (r2['digbad'] or 0) + (r3['digbad'] or 0)
            ch = list(zip(r2['choices'], r3['choices']))
            pc = 1 + sum(1 for k in range(1, len(ch)) if ch[k] != ch[k - 1])
            mx = max(mx, pc)
            nb += 1
        print(f'theorem alpha={i}/{L}: p0={p0} q0={q0} T={T} blocks={nb} hyp_all={hypok} wrong={nbad} max_merged_pieces={mx}', flush=True)


def random_blocks(b, seed, nper=40):
    rnd = random.Random(seed)
    L = (b + 3) // 5
    H = b ** L
    s, e_ = root_interval(b)
    print(f'# base {b}: L={L} roots [{s},{e_})', flush=True)
    for e in (2, 3):
        # positions with Tmax in [300, 3000] (enumerable)
        Ps = [P for P in (range(1, 2 * L) if e == 2 else range(L + 1, 3 * L)) if 300 <= tmax(e, P, b, H) <= 3000]
        top = 2 * L if e == 2 else 3 * L
        for P in Ps:
            T = tmax(e, P, b, H)
            M = b ** P
            starts = []
            for _ in range(nper):
                starts.append(('uniform', rnd.randrange(s, e_ - 8 * T)))
            # slope e*a^(e-1)/M with small denominator; and G(0) integral
            for den in (1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 12):
                for _ in range(nper // 8):
                    if e == 2:
                        # 2a/M = k/den  <=>  a = k*M/(2*den)  (need divisibility)
                        if (M) % (2 * den) == 0 or (M * 1) % den == 0:
                            unit = M // (2 * den) if M % (2 * den) == 0 else M // den
                            k = rnd.randrange(s // unit + 1, max(s // unit + 2, (e_ - 8 * T) // unit))
                            starts.append((f'den{den}', k * unit))
                    else:
                        # 3a^2/M small-denominator: a multiple of b^ceil(P/2) makes a^2 = 0 mod b^P
                        unit = b ** ((P + 1) // 2)
                        if unit < e_:
                            k = rnd.randrange(max(1, s // unit), max(2, (e_ - 8 * T) // unit))
                            starts.append(('alignedP/2', k * unit + rnd.choice((0, den))))
            # G(0) integral: a multiple of b^ceil(P/e)
            unit = b ** (-(-P // e))
            for _ in range(nper // 4):
                if unit < e_:
                    k = rnd.randrange(max(1, s // unit), max(2, (e_ - 8 * T) // unit))
                    starts.append(('G0int', k * unit))
            for label, TT in (('ok', T), ('viol+1', T + 1), ('viol2x', 2 * T), ('viol8x', 8 * T)):
                tl = Tally()
                fam = {}
                for (f, a) in starts:
                    if not (s <= a and a + TT <= e_):
                        continue
                    r = check_block(e, a, TT, P, b, H, top, check_fs=(label == 'ok'), digits=(label == 'ok'))
                    tl.add(r)
                    fam.setdefault(f, [0, 0])
                    fam[f][0] += 1
                    fam[f][1] += r['noncol'] or (r['bad'] is None) or (r['bad'] or 0) > 0
                print(f'e={e} P={P} T={TT} {label}: {tl} | families (blocks, failing): {fam}', flush=True)


def cubic(seed, trials=1500):
    """The lemma for general rational cubics (inflection inside the block), exact Fractions."""
    rnd = random.Random(seed)
    stats = {'ok': [0, 0, 0, 0, 0], 'viol': [0, 0, 0, 0, 0]}  # trials, noncol/multi, bad blocks, maxpieces, raw-wrong blocks
    for t in range(trials):
        T = rnd.randrange(5, 400)
        m = Fr(rnd.randrange(0, 4 * T), 4)            # inflection point, inside the block
        den = rnd.choice([1, 2, 3, 5, 7, 12, 97, 1009, rnd.randrange(1, 10 ** 6)])
        c1 = Fr(rnd.randrange(-5 * den, 5 * den), den)  # slope, often small denominator
        c0 = Fr(rnd.randrange(-10 ** 6, 10 ** 6), rnd.choice([1, 2, 6, 10 ** 6 + 3]))
        shape = [Fr(rnd.randrange(-1000, 1001), 1000) for _ in range(2)]
        kap = [((u - m) ** 3 * shape[0] + (u - m) ** 2 * shape[1] * T) for u in range(T)]
        lo, hi = min(kap), max(kap)
        for kind in ('ok', 'viol'):
            if hi == lo:
                continue
            target = Fr(rnd.randrange(1, 999), 1000) if kind == 'ok' else Fr(rnd.randrange(1001, 8000), 1000)
            scale = target / (T * (hi - lo))           # so that T*E = target
            F = [c0 + c1 * u + scale * k for u, k in zip(range(T), kap)]
            G = [c0 + c1 * u + scale * lo for u in range(T)]
            E = scale * (hi - lo)
            pts = []
            for u in range(T):
                for z in range(ceil(G[u]), floor(G[u] + E) + 1):
                    pts.append((u, z))
            st = stats[kind]
            st[0] += 1
            multi = len({u for u, _ in pts}) < len(pts)
            noncol = False
            if len(pts) >= 3:
                (x0, y0), (x1, y1) = pts[0], pts[-1]
                noncol = any((x1 - x0) * (y - y0) - (y1 - y0) * (x - x0) != 0 for x, y in pts[1:-1])
            if multi or noncol:
                st[1] += 1
            if multi:
                st[2] += 1
                continue
            ch, bad, raw = [], 0, 0
            for u in range(T):
                if not pts:
                    up = False
                else:
                    (u1, z1), (u2, z2) = pts[0], pts[-1]
                    h = z1 if u1 == u2 else z1 + Fr(z2 - z1, u2 - u1) * (u - u1)
                    up = F[u] >= h
                ch.append(up)
                val = floor(G[u] + E) if up else floor(G[u])
                bad += val != floor(F[u])
                raw += floor(G[u]) != floor(F[u])
            st[2] += bad > 0
            st[3] = max(st[3], 1 + sum(1 for i in range(1, T) if ch[i] != ch[i - 1]))
            st[4] += raw > 0
    for k, v in stats.items():
        print(f'cubic {k}: trials={v[0]} noncollinear_or_multi={v[1]} blocks_with_wrong_floor={v[2]} '
              f'max_pieces={v[3]} blocks_where_uncorrected_tangent_wrong={v[4]}')


def testA():
    b, L = 25, 5
    H = b ** L
    p, q, T = 5, 9, 50
    lo = H - 1000
    exact = sum(1 for n in range(lo, H) if digit(n * n, p, b) == digit(n ** 3, q, b))
    unc = cor = 0
    for a in range(lo, H, T):
        r2 = check_block(2, a, T, p, b, H, 2 * L, check_fs=False, digits=False)
        r3 = check_block(3, a, T, q, b, H, 3 * L, check_fs=False, digits=False)
        N2, S2, E2, M2 = forms(2, a, T, p, b, H)
        N3, S3, E3, M3 = forms(3, a, T, q, b, H)
        for u in range(T):
            unc += ((N2 + S2 * u) // M2) % b == ((N3 + S3 * u) // M3) % b
            v2 = (N2 + S2 * u + (E2 if r2['choices'][u] else 0)) // M2
            v3 = (N3 + S3 * u + (E3 if r3['choices'][u] else 0)) // M3
            cor += v2 % b == v3 % b
    print(f'testA: exact={exact} uncorrected_tangent_left_endpoint={unc} corrected={cor}')
    t = 362
    n = H - t
    print(f'  t=362: exact cube digit {digit(n**3, q, b)}')


def testB():
    """Whole root interval of base 25, blocks of 50, square position 5, cube position 9."""
    b, L = 25, 5
    H = b ** L
    s, e_ = root_interval(b)
    T2, T3, mx, nb = Tally(), Tally(), 0, 0
    for (a, t) in blocks(s, e_, 50, 0):
        r2 = check_block(2, a, t, 5, b, H, 2 * L)
        r3 = check_block(3, a, t, 9, b, H, 3 * L)
        T2.add(r2)
        T3.add(r3)
        ch = list(zip(r2['choices'], r3['choices']))
        mx = max(mx, 1 + sum(1 for k in range(1, len(ch)) if ch[k] != ch[k - 1]))
    print(f'testB square: {T2}')
    print(f'testB cube: {T3}')
    print(f'testB max merged pieces: {mx}')


if __name__ == '__main__':
    mode = sys.argv[1]
    if mode == 'testB':
        testB()
    if mode == 'exhaustive':
        for b in map(int, sys.argv[2:]):
            exhaustive(b)
    elif mode == 'random':
        seed = int(sys.argv[4])
        for b in map(int, sys.argv[2:4]):
            random_blocks(b, seed)
    elif mode == 'cubic':
        cubic(int(sys.argv[2]))
    elif mode == 'testA':
        testA()
