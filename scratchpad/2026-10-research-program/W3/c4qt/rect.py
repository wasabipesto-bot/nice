# Largest congruence rectangles at a base b, exactly, through local profiles (Theorem C of C4-QT.md) and CRT counts.
# A local profile of x at p | b: its valuation v (exact: x < U), and when (L)_p is possible (e = 1, p = 1 mod 3,
# 3v < a) also the class r = c x / p^v mod p^(a-3v). Of y: valuation v (or 'inf' for y = 0), and when
# v = a s + xi with 3 xi < a (e = 1, p = 1 mod 3) the class y / p^v mod p^(a-3xi).
# (C) holds for a pair iff the local profiles are compatible at every p (Theorem C; checked by check_class.py).
# Hence a rectangle of profiles is a product over p of local rectangles, and every maximal one is a product of
# local maximal ones. Each local set of profiles is a signed sum of residue classes; global counts by CRT.
# Output per base: the largest |X||Y| with |X|, |Y| >= 2; the same among rectangles containing a pair with some (L)_p
# (outside every separated family); the largest |X||Y| with X nonempty and Y containing a nonzero suffix; ratios
# to b^(s + e/3).
import sys, itertools
from common import params, factor, S_local

def units(m, p):
    return [r for r in range(m) if r % p]

def local(b, p, a, s, e, U, B):
    c_full = b // p ** a
    lam_ok = (e == 1 and p % 3 == 1)
    # x profiles
    vmax = 0
    while p ** (vmax + 1) <= U - 1:
        vmax += 1
    XP = []
    for v in range(vmax + 1):
        if lam_ok and 3 * v < a:
            k = a - 3 * v
            m = p ** k
            cinv = pow(pow(c_full, s, m), -1, m)
            for r in units(m, p):
                XP.append((v, r, [((p ** v * (r * cinv % m)) % p ** (v + k), p ** (v + k), 1)]))
        else:
            XP.append((v, None, [(0, p ** v, 1), (0, p ** (v + 1), -1)]))
    # y profiles
    wmax = 0
    while p ** (wmax + 1) <= B - 1:
        wmax += 1
    YP = []
    for v in range(wmax + 1):
        xi = v - a * s
        if lam_ok and 0 <= xi and 3 * xi < a:
            k = a - 3 * xi
            m = p ** k
            for r in units(m, p):
                YP.append((v, r, [(p ** v * r, p ** (v + k), 1)]))
        else:
            YP.append((v, None, [(0, p ** v, 1), (0, p ** (v + 1), -1)]))
    YP.append((None, None, [(0, p ** (wmax + 1), 1)]))
    def comp(px, py):
        vx, rx = px[0], px[1]
        vy, ry = py[0], py[1]
        if S_local(p, a, s, e, vx, vy):
            return True
        if rx is not None and ry is not None and vy == a * s + vx:
            m = p ** (a - 3 * vx)
            return (rx * rx + 3 * rx * ry + 3 * ry * ry) % m == 0
        return False
    N = [frozenset(j for j, py in enumerate(YP) if comp(px, py)) for px in XP]
    masks = set(n for n in N if n)
    closed = set(masks)
    fr = list(masks)
    while fr:
        new = []
        for S in fr:
            for m in masks:
                t = S & m
                if t and t not in closed:
                    closed.add(t)
                    new.append(t)
        fr = new
    bic = []
    for S in closed:
        A = [i for i, n in enumerate(N) if S <= n]
        bic.append((A, sorted(S)))
    return XP, YP, bic

def terms(profs, idx):
    d = {}
    for i in idx:
        for (r, m, c) in profs[i][2]:
            d[(r, m)] = d.get((r, m), 0) + c
    return [(r, m, c) for (r, m), c in d.items() if c]

def crt(rs):
    R, M = 0, 1
    for r, m in rs:
        # moduli are powers of distinct primes
        t = ((r - R) * pow(M, -1, m)) % m
        R, M = R + M * t, M * m
    return R, M

def count(lo, hi, tl):
    tot = 0
    for combo in itertools.product(*tl):
        coef = 1
        for (_, _, c) in combo:
            coef *= c
        R, M = crt([(r, m) for (r, m, _) in combo])
        tot += coef * (((hi - 1 - R) // M) - ((lo - 1 - R) // M))
    return tot

def run(b):
    L, s, e = params(b)
    U, B = b ** (s + e), b ** s
    f = factor(b)
    ps = sorted(f)
    loc = {p: local(b, p, f[p], s, e, U, B) for p in ps}
    bound = b ** (s + e / 3)
    best = (0, None); bestL = (0, None); bestNZ = (0, None); bestLNZ = (0, None)
    ntup = 0
    for tup in itertools.product(*[loc[p][2] for p in ps]):
        ntup += 1
        tx = []; txS = []; ty = []
        zero_in = True
        for p, (A, S) in zip(ps, tup):
            XP, YP, _ = loc[p]
            tx.append(terms(XP, A))
            txS.append(terms(XP, [i for i in A if XP[i][1] is None]))
            ty.append(terms(YP, S))
            if (len(YP) - 1) not in S:
                zero_in = False
        nx = count(U // b, U, tx)
        if nx == 0:
            continue
        ny = count(0, B, ty)
        if ny == 0:
            continue
        nxS = count(U // b, U, txS)
        lam = nx - nxS > 0
        nnz = ny - (1 if zero_in else 0)
        prod = nx * ny
        desc = (nx, ny, tuple((p, len(A), len(S)) for p, (A, S) in zip(ps, tup)))
        if nx >= 2 and ny >= 2:
            if prod > best[0]:
                best = (prod, desc)
            if lam and prod > bestL[0]:
                bestL = (prod, desc)
        if nnz >= 1:
            if prod > bestNZ[0]:
                bestNZ = (prod, desc)
            if lam and prod > bestLNZ[0]:
                bestLNZ = (prod, desc)
    print('b=%d s=%d e=%d f=%s tuples=%d | max(both>=2) %d r=%.4f %s | with (L) %d r=%.4f %s | Y nonzero %d r=%.4f %s | (L), Y nonzero %d r=%.4f %s'
          % (b, s, e, f, ntup, best[0], best[0] / bound, best[1], bestL[0], bestL[0] / bound, bestL[1],
             bestNZ[0], bestNZ[0] / bound, bestNZ[1], bestLNZ[0], bestLNZ[0] / bound, bestLNZ[1]), flush=True)

if __name__ == '__main__':
    bs = []
    for a in sys.argv[1:]:
        if '-' in a:
            u, v = a.split('-')
            bs += list(range(int(u), int(v) + 1))
        else:
            bs.append(int(a))
    for b in bs:
        run(b)
