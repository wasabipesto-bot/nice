# Referee B, pull request 344: own exact checks (standard library only).
# Pieces of [1/2, 199/200) cut by the jumps of floor(D t^2), floor(D t^3), D = b^T, ordered exactly by t^6;
# endpoints enclosed by integer square and cube roots to 10^-60; grid counts in exact rationals with the Lean
# letter floor(b^(k+1) x) - b floor(b^k x) evaluated literally at every grid point.
import sys, random
from fractions import Fraction as F
from math import isqrt, ceil, floor, comb
from itertools import combinations

LO, HI = F(1, 2), F(199, 200)
LAM = HI - LO
PREC = 60
SC = 10 ** PREC


def icbrt(n):
    lo, hi = 0, 1 << ((n.bit_length() + 2) // 3 + 1)
    while hi - lo > 1:
        m = (lo + hi) // 2
        if m ** 3 <= n:
            lo = m
        else:
            hi = m
    return lo


def enc_sqrt(q):  # enclosure of sqrt(q), q rational >= 0
    m = isqrt(floor(q * SC * SC))
    return F(m, SC), F(m + 1, SC)


def enc_cbrt(q):
    m = icbrt(floor(q * SC ** 3))
    return F(m, SC), F(m + 1, SC)


def pieces(b, T):
    """List of (A, B, lo_left, hi_left, lo_right, hi_right); count of simultaneous internal cuts."""
    D = b ** T
    k_lo, k_hi = F(D ** 3, 64), F(D ** 3) * HI ** 6
    cuts = {}
    for A in range(D + 1):  # square cut at t = sqrt(A/D): key D^3 t^6 = A^3
        K = F(A ** 3)
        if k_lo < K < k_hi:
            cuts.setdefault(K, [0, 0])[0] = A
    for Bc in range(D + 1):  # cube cut at t = cbrt(B/D): key = B^2 D
        K = F(Bc * Bc * D)
        if k_lo < K < k_hi:
            cuts.setdefault(K, [0, 0])[1] = Bc
    sim = sum(1 for v in cuts.values() if v[0] and v[1])
    A, B = (D // 4), (D // 8)  # floor(D/4), floor(D/8) at t = 1/2 (exact)
    left = (LO, LO)
    out = []
    for K in sorted(cuts):
        a, c = cuts[K]
        if a and c:
            e = enc_sqrt(F(a, D)); e2 = enc_cbrt(F(c, D))
            e = (max(e[0], e2[0]), min(e[1], e2[1]))
        elif a:
            e = enc_sqrt(F(a, D))
        else:
            e = enc_cbrt(F(c, D))
        out.append((A, B, left, e))
        if a:
            assert a == A + 1; A = a
        if c:
            assert c == B + 1; B = c
        left = e
    out.append((A, B, left, (HI, HI)))
    # final addresses: A_max = ceil(D*HI^2) - 1, B_max = ceil(D*HI^3) - 1
    assert A == ceil(D * HI ** 2) - 1 and B == ceil(D * HI ** 3) - 1, (b, T)
    return out, sim


def piece_letters(b, T, A, B):
    return [(A // b ** (T - 1 - k)) % b for k in range(T)] + [(B // b ** (T - 1 - k)) % b for k in range(T)]


def letters_at(b, T, t):  # Lean's `written`, letters of positions 1..T of t^2 and t^3, literally
    res = []
    for e in (2, 3):
        x = t ** e
        P, Q = x.numerator, x.denominator
        for k in range(T):
            res.append((b ** (k + 1) * P) // Q - b * ((b ** k * P) // Q))
    return res


def clean(ls, Z):
    return len(set(ls)) == len(ls) and all(l in Z for l in ls)


def volume(pcs, b, T, Z):
    lo = hi = F(0)
    for A, B, l, r in pcs:
        if clean(piece_letters(b, T, A, B), Z):
            lo += max(F(0), r[0] - l[1]); hi += r[1] - l[0]
    return lo, hi


def grid(N, xi, closed=False):
    """All j with t=(j+xi)/N in the band (exact membership, scanning a generous range)."""
    j0 = floor(N / 2 - xi) - 2; j1 = ceil(N - xi) + 2
    pts = []
    for j in range(j0, j1 + 1):
        t = (j + xi) / N
        if LO <= t and (t <= HI if closed else t < HI):
            pts.append(t)
    if not closed:  # Lean's `wide`: Ico ceil(N/2 - xi) ceil(199N/200 - xi)
        assert len(pts) == max(0, ceil(HI * N - xi) - ceil(N / 2 - xi))
    return pts


def normalizer(b, z, T):
    num = 1
    for i in range(2 * T):
        num *= (z - i)
    return F(max(num, 0), b ** (2 * T)) if z >= 2 * T else F(0)


BT = [(b, T) for b in (1, 2, 3, 4, 6, 8, 10, 27) for T in range(3)]


def main():
    out = []
    P = out.append
    rnd = random.Random(344)
    # ---- (g) cells and simultaneous cuts
    total = 0; simt = 0; P('## cells per (b, T): pieces on [1/2,199/200), simultaneous internal cuts, 1.6001*D+3')
    cache = {}
    for b, T in BT:
        pcs, sim = pieces(b, T)
        cache[(b, T)] = pcs
        total += len(pcs); simt += sim
        # consistency: letters at a rational point inside each piece equal the piece letters
        for A, B, l, r in pcs:
            if r[0] - l[1] > F(1, 10 ** 40):
                m = (l[1] + r[0]) / 2
                assert letters_at(b, T, m) == piece_letters(b, T, A, B), (b, T, A, B)
        P(f'b={b} T={T} D={b**T} pieces={len(pcs)} sim={sim} bound={1.6001*b**T+3:.1f}')
    P(f'TOTAL cells={total} simultaneous internal cuts={simt}')
    # ---- (g) the contributed design, own code
    cc = sc = 0; worstD = 0.0; worstP = 0.0
    for b, T in BT:
        D = b ** T; pcs = cache[(b, T)]
        for Z in [set(range(b)), set(range(0, b, 2)), {0}, set(), set(range(1, b))]:
            vlo, vhi = volume(pcs, b, T, Z)
            for N in map(F, [1, 5, 27, 200, F(45, 7)]):
                for xi in [F(0), F(1, 2), F(5, 7), F(-7, 6), F(3)]:
                    pts = grid(N, xi)
                    H = sum(clean(letters_at(b, T, t), Z) for t in pts)
                    e = max(abs(H - N * vlo), abs(H - N * vhi))
                    assert e <= 2 * D - 1
                    worstD = max(worstD, float(e) / D)
                    cc += 1
                    if N >= 5:
                        W = len(pts)
                        d = max(abs(F(H, W) - vlo / LAM), abs(F(H, W) - vhi / LAM))
                        assert d <= 8 * D / N
                        worstP = max(worstP, float(d * N / D)); sc += 1
    P(f'## contributed design reproduced: count comparisons={cc} fraction comparisons={sc} all pass; '
      f'max |H-Nv|/D={worstD:.4f}, max |H/W-f|*N/D={worstP:.4f}')
    # endpoint controls at N=200, xi=0
    def cnt(lc, rc):
        return sum((LO <= F(i, 200) if lc else LO < F(i, 200)) and (F(i, 200) <= HI if rc else F(i, 200) < HI)
                   for i in range(0, 201))
    P(f'N=200 xi=0: [) {cnt(1,0)}  () {cnt(0,0)}  [] {cnt(1,1)}  (] {cnt(0,1)}')
    P(f'b=27 T=1 letters at 2/3: {letters_at(27,1,F(2,3))}; just left (2/3-10^-9): {letters_at(27,1,F(2,3)-F(1,10**9))}; '
      f'clean for {{8,12}}: {clean(letters_at(27,1,F(2,3)),{8,12})} / {clean(letters_at(27,1,F(2,3)-F(1,10**9)),{8,12})}')
    # ---- wider own tests: discrepancy, band_error, proportions (all N), start, and mutants
    Ns = [F(1, 3), F(1), F(2), F(4), F(9, 2), F(5), F(45, 7), F(27), F(200), F(1000), F(7919, 3)]
    XIs = [F(0), F(1, 2), F(5, 7), F(-7, 6), F(3), F(1234567, 1000), F(-100)]
    stats = dict(inst=0, d_fail=0, p_fail=0, band_fail=0, p_smallN=0, m2D2=0, mD=0, m4=0, closed_fail=0,
                 start_inst=0, start_fail=0, malpha_inst=0, malpha_fail=0)
    maxr4 = 0.0; maxD = 0.0; m2D2_ex = None; malpha_ex = []
    for b, T in BT:
        D = b ** T; pcs = cache[(b, T)]
        Zs = [set(range(b)), set(range(0, b, 2)), {0}, set(), set(range(1, b)), set(range(2 * b + 2))]
        for _ in range(3):
            Zs.append(set(rnd.sample(range(b), max(1, (7 * b + 9) // 10))))
        vols = [volume(pcs, b, T, Z) for Z in Zs]
        for N in Ns:
            for xi in XIs:
                pts = grid(N, xi); W = len(pts)
                Ls = [letters_at(b, T, t) for t in pts]
                ptc = grid(N, xi, closed=True); Wc = len(ptc)
                Lc = [letters_at(b, T, t) for t in ptc]
                for Z, (vlo, vhi) in zip(Zs, vols):
                    flo, fhi = vlo / LAM, vhi / LAM
                    H = sum(clean(l, Z) for l in Ls)
                    stats['inst'] += 1
                    emax = max(abs(H - N * vlo), abs(H - N * vhi)); emin = min(abs(H - N * vlo), abs(H - N * vhi))
                    if emax > 2 * D - 1: stats['d_fail'] += 1
                    maxD = max(maxD, float(emax) / D)
                    if emin > 2 * D - 2 and vhi - vlo < F(1, 10 ** 50):
                        stats['m2D2'] += 1; m2D2_ex = m2D2_ex or (b, T, sorted(Z)[:5], str(N), str(xi), H, float(N * vlo))
                    if emin > D: stats['mD'] += 1
                    if abs(W - LAM * N) > 1: stats['band_fail'] += 1
                    r = F(H, W) if W else F(0)
                    d = max(abs(r - flo), abs(r - fhi))
                    if d > 8 * D / N:
                        stats['p_fail' if N >= 5 else 'p_smallN'] += 1
                    if min(abs(r - flo), abs(r - fhi)) > 4 * D / N: stats['m4'] += 1
                    maxr4 = max(maxr4, float(d * N / D))
                    Hc = sum(clean(l, Z) for l in Lc)
                    rc = F(Hc, Wc) if Wc else F(0)
                    if (max(abs(Hc - N * vlo), abs(Hc - N * vhi)) > 2 * D - 1 or abs(Wc - LAM * N) > 1
                            or (N >= 5 and max(abs(rc - flo), abs(rc - fhi)) > 8 * D / N)):
                        stats['closed_fail'] += 1
                    if Z <= set(range(b)) and 2 * T <= len(Z) and flo > 0 and N >= 5:
                        p = normalizer(b, len(Z), T)
                        a = flo / 2
                        if 8 * D <= a * N:
                            stats['start_inst'] += 1
                            if not a <= r / p: stats['start_fail'] += 1
                        a = flo
                        if 8 * D <= a * N:
                            stats['malpha_inst'] += 1
                            if not a <= r / p:
                                stats['malpha_fail'] += 1
                                if len(malpha_ex) < 3: malpha_ex.append((b, T, len(Z), str(N), str(xi), H, W, float(flo), float(p)))
    P('## own tests (Z incl. empty, sparse, full, random 7/10, and {0..2b+1} not inside range b; N incl. 1/3..7919/3; xi incl. -100, 1234.567)')
    P(str(stats))
    P(f'max |H-Nv|/D={maxD:.4f}; max |H/W-f|*N/D={maxr4:.4f}; first 2D-2 failure: {m2D2_ex}')
    P(f'alpha-for-2alpha mutant failures (b,T,#Z,N,xi,H,W,f,p): {malpha_ex}')
    # ---- room for the mutants 2D-2 and D: R <= ceil(P/2) for D <= 10
    P('## pieces P and ceil(P/2) for D <= 10 (error < number of maximal clean runs <= ceil(P/2))')
    for b, T in [(b, 1) for b in range(2, 11)] + [(2, 2), (2, 3), (3, 2)]:
        pcs, _ = pieces(b, T)
        P(f'b={b} T={T} D={b**T} P={len(pcs)} ceil(P/2)={(len(pcs)+1)//2}')
    print('\n'.join(out))


if __name__ == '__main__':
    main()
