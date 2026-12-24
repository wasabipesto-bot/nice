"""The window-collapse family of section 4 of W3/C4-PROVE.md, by exact computation.

For a base b (with s >= 2) and a digit a the script builds
  X = { x0 + i*b^h : 0 <= i < I },   h = ceil((s+e)/2),   Y = { y0 + j : 0 <= j < J }
such that for every pair the leading digit of (xB)^2 and (xB+B-1)^2 is a (so a is a
forced digit) and the top window digit (digit L+s-1 of n^3) is a as well (Lemma W).
The squares have length 2L - kappa: kappa = 0 if for some digit a the whole prefix range
lies in the length interval of A_b, otherwise kappa = 1 (printed).
It then
  1. checks the claim of Lemma W on the four corners and on random pairs of X x Y,
  2. takes the sublists X' (one residue class mod b-1, D(x) without repeat) and
     Y' (one residue class, E(y) without repeat), capped at CAP entries each,
  3. counts the pairs of X' x Y' with disjoint digit sets (= pairs satisfying
     (i),(ii),(iii) of Lemma 1.1; these are the leaf pairs a tree join must test),
  4. evaluates the pinned JoinPasses on those pairs (up to VER of them): expected 0 passes,
  5. looks for sublists X'' x Y'' in which EVERY pair satisfies (i),(ii),(iii).
Usage: python3 -I exhibit.py b [a] [CAP] [VER] [seed]
"""
import os
import random
import sys
import time
from math import isqrt

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import pinned as P


def main():
    b = int(sys.argv[1])
    a_arg = int(sys.argv[2]) if len(sys.argv) > 2 else 0
    CAP = int(sys.argv[3]) if len(sys.argv) > 3 else 6000
    VER = int(sys.argv[4]) if len(sys.argv) > 4 else 300000
    seed = int(sys.argv[5]) if len(sys.argv) > 5 else 1
    rnd = random.Random(seed)
    t0 = time.time()
    L = P.root_len(b); s = L // 2; e = L - 2 * s
    B, U = b ** s, b ** (L - s)
    N = U * B * B
    h = (s + e + 1) // 2
    g = s + e - h
    step = b ** h
    nlo, nhi = P.length_interval(b)
    R = P.residues(b)
    print("b=%d L=%d s=%d e=%d h=%d g=%d  |R_b|=%d  n_lo/b^L=%.6f n_hi/b^L=%.6f" % (
        b, L, s, e, h, g, len(R), nlo / b ** L, nhi / b ** L))

    def xrange_for(a, kappa=0):
        """multiples of b^h with a*b^(2L-1-kappa) <= (xB)^2 and (xB+B-1)^2 < (a+1)*b^(2L-1-kappa)."""
        lo_sq = a * b ** (2 * L - 1 - kappa)
        hi_sq = (a + 1) * b ** (2 * L - 1 - kappa)
        x = isqrt((lo_sq - 1) // (B * B)) + 1 if lo_sq > 0 else 0
        while (x * B) ** 2 < lo_sq:
            x += 1
        while x > 0 and ((x - 1) * B) ** 2 >= lo_sq:
            x -= 1
        xlo = -(-x // step) * step
        # largest x with (xB+B-1)^2 < hi_sq
        y = isqrt(hi_sq - 1)          # largest v with v^2 < hi_sq
        xhi = (y - (B - 1)) // B
        xhi = (xhi // step) * step
        return xlo, xhi

    valid = []
    kappa = 0
    for kappa in (0, 1):
        for a in range(1, b):
            xlo, xhi = xrange_for(a, kappa)
            if xlo > xhi or xlo < U // b or xhi >= U:
                continue
            if xlo * B >= nlo and xhi * B + B - 1 < nhi:
                valid.append(a)
        if valid:
            break
    print("kappa=%d" % kappa)
    print("digits a whose whole prefix range lies in the length interval: %s" % (
        ("%d..%d (%d values)" % (valid[0], valid[-1], len(valid))) if valid else "none"))
    if not valid:
        return
    a = a_arg if a_arg in valid else valid[len(valid) // 2]
    xlo, xhi = xrange_for(a, kappa)
    x0 = xlo
    print("a=%d  prefix range: %d multiples of b^h" % (a, (xhi - xlo) // step + 1))

    def f(x, y):
        return 3 * x * y * y * B + y ** 3

    def cond(x, y, k, num_lo, num_hi, den):
        """k*N + num_lo*N/den <= f(x,y) < k*N + num_hi*N/den   (exact)."""
        v = f(x, y) - k * N
        return num_lo * N <= den * v < num_hi * N

    # y0: smallest y >= ceil(sqrt(b^(s-1))) + 1 with frac(psi(x0,y)) in [(a+1/4)/b, (a+1/2)/b]
    ys = isqrt(b ** (s - 1)) + 2
    k = f(x0, ys) // N
    y0 = None
    for kk in range(k, k + 4 * b):
        # solve 3*x0*y^2*B ~ (kk + (a+3/8)/b) * N
        target = (8 * b * kk + 8 * a + 3) * N // (8 * b)
        y = isqrt(target // (3 * x0 * B))
        for cand in range(max(ys, y - 3), y + 4):
            if f(x0, cand) // N == kk and cond(x0, cand, kk, 4 * a + 1, 4 * a + 2, 4 * b):
                y0 = cand; k = kk
                break
        if y0 is not None:
            break
    if y0 is None:
        print("no y0 found"); return
    # J: largest with psi(x0, y0+J-1) - k < (a+3/4)/b ; I: largest with psi(x1, y1) - k < (a+1)/b
    lo, hi = 1, B - y0
    while lo < hi:
        mid = (lo + hi + 1) // 2
        if cond(x0, y0 + mid - 1, k, 4 * a, 4 * a + 3, 4 * b):
            lo = mid
        else:
            hi = mid - 1
    J = lo
    y1 = y0 + J - 1
    lo, hi = 1, (xhi - x0) // step + 1
    while lo < hi:
        mid = (lo + hi + 1) // 2
        if cond(x0 + (mid - 1) * step, y1, k, 4 * a, 4 * a + 4, 4 * b):
            lo = mid
        else:
            hi = mid - 1
    I = lo
    x1 = x0 + (I - 1) * step
    print("family: x0=%d step=b^%d I=%d ; y0=%d J=%d ; k=%d ; y0^2/B=%.4f" % (x0, h, I, y0, J, k, y0 * y0 / B))
    assert P.join_input(b, [x0, x1], [y0, y1])

    # 1. Lemma W on corners and random pairs
    def lemma_w(x, y):
        n = x * B + y
        top = P.dig(b, n ** 3, L + s - 1)
        ct = P.common_top(b, (x * B) ** 2, (x * B + B - 1) ** 2, s)
        return top == a and len(ct) >= 1 and ct[0] == a and not P.join_passes(b, x, y)
    pairs = [(x0, y0), (x0, y1), (x1, y0), (x1, y1)]
    for _ in range(20000):
        pairs.append((x0 + rnd.randrange(I) * step, y0 + rnd.randrange(J)))
    bad = sum(1 for (x, y) in pairs if not lemma_w(x, y))
    print("Lemma W check (corners + 20000 random pairs of X x Y): %d violations" % bad)

    # 2. sublists
    m = b - 1
    def mask(lst):
        r = 0
        for d in lst:
            if (r >> d) & 1:
                return None
            r |= 1 << d
        return r
    # choose the residue classes: scan a window of the family
    scanI = min(I, 40 * m)
    scanJ = min(J, 40 * m)
    cx = [0] * m; cy = [0] * m
    for i in range(scanI):
        x = x0 + i * step
        if mask(P.D_list(b, x)) is not None:
            cx[x % m] += 1
    for j in range(scanJ):
        y = y0 + j
        if mask(P.E_list(b, y)) is not None:
            cy[y % m] += 1
    best = None
    for r1 in range(m):
        for r in R:
            r2 = (r - r1) % m
            v = min(cx[r1], cy[r2])
            if best is None or v > best[0]:
                best = (v, r1, r2)
    _, r1, r2 = best
    Xs, Hs = [], []
    i = (r1 - x0) % m
    while i < I and len(Xs) < CAP:
        x = x0 + i * step
        mk = mask(P.D_list(b, x))
        if mk is not None:
            Xs.append(x); Hs.append(mk)
        i += m
    nx_scanned = (i - ((r1 - x0) % m)) // m
    Ys, Gs = [], []
    j = (r2 - y0) % m
    while j < J and len(Ys) < CAP:
        y = y0 + j
        mk = mask(P.E_list(b, y))
        if mk is not None:
            Ys.append(y); Gs.append(mk)
        j += m
    ny_scanned = (j - ((r2 - y0) % m)) // m
    print("sublists: X' = %d prefixes (class %d mod %d, D without repeat; %d scanned), "
          "Y' = %d suffixes (class %d, E without repeat; %d scanned)" % (
              len(Xs), r1, m, nx_scanned, len(Ys), r2, ny_scanned))
    assert P.join_input(b, Xs, Ys)

    # 3. forced-compatible pairs
    comp = []
    Q = 0
    for ix, hx in enumerate(Hs):
        for iy, gy in enumerate(Gs):
            if hx & gy == 0:
                Q += 1
                if len(comp) < VER:
                    comp.append((ix, iy))
    print("pairs of X' x Y': %d ; with (i),(ii),(iii) [leaf pairs of the tree join]: Q = %d (share %.4f)" % (
        len(Xs) * len(Ys), Q, Q / max(1, len(Xs) * len(Ys))))

    # 4. pinned JoinPasses on those pairs
    npass = nA = nnodup = 0
    for (ix, iy) in comp:
        x, y = Xs[ix], Ys[iy]
        nA += P.in_A(b, x * B + y)
        F = P.forced_digits(b, x, y)
        nnodup += (len(set(F)) == len(F))
        npass += P.join_passes(b, x, y)
    print("pinned evaluation on %d of them: in A_b %d, forcedDigits Nodup %d, JoinPasses true %d" % (
        len(comp), nA, nnodup, npass))

    # 5. all-compatible sublists (greedy from random seeds)
    bestb = (0, [], [])
    if Q:
        allpairs = comp if Q <= VER else comp
        for _ in range(60):
            ix, iy = allpairs[rnd.randrange(len(allpairs))]
            SX, SY = [ix], [iy]
            UX, UY = Hs[ix], Gs[iy]
            cx_ = [i_ for i_ in range(len(Xs)) if i_ != ix and Hs[i_] & UY == 0]
            cy_ = [j_ for j_ in range(len(Ys)) if j_ != iy and Gs[j_] & UX == 0]
            while cx_ or cy_:
                # add on the smaller side when possible, the element that enlarges the union least
                side = 'x' if (cx_ and (len(SX) <= len(SY) or not cy_)) else 'y'
                if side == 'x':
                    i_ = min(cx_, key=lambda t: bin(Hs[t] & ~UX).count('1'))
                    SX.append(i_); UX |= Hs[i_]
                    cx_.remove(i_)
                    cy_ = [j_ for j_ in cy_ if Gs[j_] & UX == 0]
                else:
                    j_ = min(cy_, key=lambda t: bin(Gs[t] & ~UY).count('1'))
                    SY.append(j_); UY |= Gs[j_]
                    cy_.remove(j_)
                    cx_ = [i_ for i_ in cx_ if Hs[i_] & UY == 0]
                if len(SX) + len(SY) > 600:
                    break
            if min(len(SX), len(SY)) > bestb[0] or (min(len(SX), len(SY)) == bestb[0] and len(SX) * len(SY) > len(bestb[1]) * len(bestb[2])):
                bestb = (min(len(SX), len(SY)), SX, SY)
        SX, SY = bestb[1], bestb[2]
        ok = all(Hs[i_] & Gs[j_] == 0 for i_ in SX for j_ in SY)
        npass2 = sum(P.join_passes(b, Xs[i_], Ys[j_]) for i_ in SX for j_ in SY)
        allc = all(P.in_A(b, Xs[i_] * B + Ys[j_]) and len(set(P.forced_digits(b, Xs[i_], Ys[j_]))) == len(P.forced_digits(b, Xs[i_], Ys[j_]))
                   for i_ in SX for j_ in SY)
        print("all-compatible sublists found: |X''| = %d, |Y''| = %d (every pair in A_b with forcedDigits Nodup: %s, masks: %s); JoinPasses true on %d of %d pairs" % (
            len(SX), len(SY), allc, ok, npass2, len(SX) * len(SY)))
        print("X'' =", sorted(Xs[i_] for i_ in SX))
        print("Y'' =", sorted(Ys[j_] for j_ in SY))
    print("seconds: %.1f" % (time.time() - t0))


if __name__ == "__main__":
    main()
