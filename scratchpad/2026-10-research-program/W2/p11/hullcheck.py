# hullcheck.py: numerical check of the quantities in the proof of Theorem 1 of P11-CEILING.md
# (the hull bound for the three-lane family of C6B Part 1: q = 3, gamma = 6, any integer ell0, any phases).
# Formula level only (C6B Part 1 Lemmas 5, 6): digits at used positions from the digit formula; nothing is
# compared with big-integer digits here (Part 1 section 7 did that at k <= 23).
# Usage: python3 -I hullcheck.py k j ell0 a_num a_den c_num c_den   (phases a = a_num p / a_den etc.)
import sys
sys.path.insert(0, '/home/claude/projects/nice/scratchpad/2026-10-research-program/AGENDA')
import br

def arcs_union_size(p, arcs):
    """arcs: list of (start, length) on Z/p; returns size of the union and a bytearray mask."""
    mask = bytearray(p)
    for st, ln in arcs:
        st %= p
        if ln >= p:
            return p, bytearray([1]) * p
        e = st + ln
        if e <= p:
            mask[st:e] = b'\x01' * ln
        else:
            mask[st:p] = b'\x01' * (p - st)
            mask[0:e - p] = b'\x01' * (e - p)
    return sum(mask), mask

def main():
    k, j, ell0, an, ad, cn, cd = map(int, sys.argv[1:8])
    P = br.setup(k, j, gam=6, q=3, j0=1, ell0=ell0, t=0, a_frac=(an, ad), c_frac=(cn, cd))
    p, m, s, E, b, V = P['p'], P['m'], P['s'], P['E'], P['b'], P['V']
    lam = P['lam']; e0, e2 = P['e0'], P['e2']
    v0, v2 = P['v0'], P['v2']; w1 = p - v0 - v2
    a, c, d = P['a'], P['c'], P['d']
    C2 = lambda r: r * (r - 1) // 2
    def ell(at, r):
        rho, t = r % 3, r // 3
        if at == 0: return a + rho * v0 + t * e0 + C2(r)
        if at == 2: return c + rho * v2 + t * e2 + C2(r)
        return d + rho * w1 - t * (e0 + e2) - 2 * C2(r)
    # lifted lane extents over ALL rows (superset of used rows), and consistency with the digit formula
    arcsO = []
    ext1 = []
    bad = 0
    for at in (0, 2, 1):
        la = lam[at]
        for rho in range(3):
            rows = list(range(rho, m, 3))
            lo = min(ell(at, r) + min(0, la) * (s - 1) for r in rows)
            hi = max(ell(at, r) + max(0, la) * (s - 1) for r in rows)
            if at in (0, 2):
                arcsO.append((lo, hi - lo + 2))          # enlarged by one at the top (carry)
            else:
                ext1.append((lo, hi))
            # spot check: Y = lifted mod p equals the pre-carry value of br's formula at a few (i, r)
            u, vv, w0, _ = br.third_consts(P, at)
            for r in rows[::max(1, len(rows) // 7)]:
                for i in (0, s // 2, s - 1):
                    t1 = vv + r * u
                    X2 = (w0 + la * i + r * vv + C2(r) * u + t1 // p) % p
                    if (ell(at, r) + la * i) % p != X2: bad += 1
    # square lane arcs
    sqarcs = []
    for h_ in range(2):
        u, y0, step = br.sq_consts(P, h_)
        for l in range(3):
            nl = -(-(s - l) // 3)
            yl = (y0 + l * step) % p
            if h_ == 0: sqarcs.append((yl, nl * m))
            else: sqarcs.append((yl - nl * m + 2, nl * m))   # digits X + 1, X in (yl - nl m, yl]
    arcsO += sqarcs
    Hsize, Hmask = arcs_union_size(p, arcsO)
    sum_arc_len = sum(l for _, l in arcsO)
    # formula digits at used positions
    fam = [bytearray(p + 1) for _ in range(5)]
    used = 0
    for at in range(3):
        X = br.excluded_rows(P, 3, at, br.W3)
        for r in range(m):
            if r in X: continue
            for i in range(s):
                fam[at][br.cube_digit(P, at, i, r)] = 1
            used += s
    for h_ in range(2):
        X = br.excluded_rows(P, 2, h_, br.W2)
        u, y0, step = br.sq_consts(P, h_)
        for i in range(s):
            yy = (y0 + i * step) % p
            for r in range(m):
                if r in X: continue
                if h_ == 1 and (yy + r * u) % p == 0: continue
                fam[3 + h_][br.square_digit(P, h_, i, r)] = 1
                used += 1
    O_out = 0; T1_out = 0; G = 0
    for x in range(p + 1):
        inO = fam[0][x] or fam[2][x] or fam[3][x] or fam[4][x]
        if inO or fam[1][x]: G += 1
        if x < p:
            if inO and not Hmask[x]: O_out += 1
            if fam[1][x] and not Hmask[x]: T1_out += 1
    # middle extents: pairwise disjoint mod p?
    def overl(e1, e2):
        L1 = e1[1] - e1[0] + 1; L2 = e2[1] - e2[0] + 1
        dd = (e2[0] - e1[0]) % p
        return not (dd >= L1 and (p - dd) >= L2)
    disj = not any(overl(ext1[x], ext1[y]) for x in range(3) for y in range(3) if x < y)
    l1 = abs(lam[1]); l0 = abs(lam[0]); l2 = abs(lam[2])
    Hbound = 4 * E + 6 * m * m + 25 * m + 3 * (l0 + l2) * s + 12
    T1bound = (p - Hsize) / 2 + 18 + (36 * l1 + 72) * s
    Hstar = 2 * m * m + 8 * m + (l1 + 1) * s + 6
    U = b - used
    final = 0.9 * b + 30 * b / m + (145 + 36 * l1 + 1.5 * (l0 + l2)) * s + 3 * m * m + 17.5 * m + 25
    print("k=%d j=%d m=%d s=%d E=%d V=%d ell0=%d lam=%s a/p=%.4f c/p=%.4f e0=%d e2=%d" % (
        k, j, m, s, E, V, ell0, lam, a / p, c / p, e0, e2))
    print("  formula-check mismatches=%d  H*: %d < p/5=%d : %s  middle extents disjoint: %s" % (
        bad, Hstar, p // 5, Hstar < p / 5, disj))
    print("  |H|=%d (%.4f p) sum of arc lengths=%d bound=%d ok=%s ; digits of O outside H=%d" % (
        Hsize, Hsize / p, sum_arc_len, Hbound, sum_arc_len <= Hbound, O_out))
    print("  |T1 \\ H|=%d  (1/2)|H^c|=%.0f  bound=%.0f ok=%s" % (T1_out, (p - Hsize) / 2, T1bound, T1_out <= T1bound))
    print("  G=%d (%.4f b) used=%d U=%d G/used=%.4f ; G+U+1=%d <= (p+|H|)/2+T1err+U+1=%.0f : %s ; theorem bound %.0f (%.4f b)" % (
        G, G / b, used, U, G / used, G + U + 1, (p + Hsize) / 2 + 18 + (36 * l1 + 72) * s + U + 1,
        G + U + 1 <= (p + Hsize) / 2 + 18 + (36 * l1 + 72) * s + U + 1, final, final / b))

main()
