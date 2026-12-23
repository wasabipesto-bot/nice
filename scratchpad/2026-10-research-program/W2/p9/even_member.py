# The even-k three-lane member with block slopes (-2, 1, 1) and a half-density third 0 (P9-EVEN.md section 4):
#   k = 2 mod 4, m = 15 2^j (canonical j of C6A's window, or given), gam = 3, J = 1, Gamma = -3;
#   s = s0 + u with s0 the least s such that V = F - s m <= -s - 2m - 6 (third 0 steps <= -2s, third 1 steps >= s);
#   e0 = s + 3V + adj (adj in [0, 9), p + e0 = 0 mod 9), so e2 = e0 - 3V = s + adj;
#   phases a, c from fractions of p (fixed into the classes mod 3 the T-numerators need); d from the anchor.
# Modes (run on the M4 with the gmpy2/numpy interpreter for 'exact'):
#   params k u aU cU [j]              print the member
#   export k u aU cU [j] > file        brset parameter file (AGENDA/brset.c format)
#   exact  k u aU cU [j]               exact n, n^2, n^3 (gmpy2): lengths, D, exterior count; K2 (formula digit =
#                                      true digit at every used position, numpy) and the formula set G
import sys
from bre import setup, canonical_j, excluded_rows, third_consts, sq_consts, W3, W2, describe

def member(k, u, aU, cU, j=None, layout_check=True):
    b = 1 << k; p = b - 1
    if j is None:
        js = canonical_j(k, 3); assert len(js) == 1, js; j = js[0]
    m = 15 << j
    F = (p - 3 * (1 << (k - j))) // 5
    s = -(-(F + 2 * m + 6) // (m - 1))
    while F - (s - 1) * m <= -(s - 1) - 2 * m - 6: s -= 1
    s += u
    V = F - s * m
    e0 = s + 3 * V
    e0 += (-p - e0) % 9
    a = int(aU * p / 180); a -= a % 3                      # kappa0 = 0: a = 0 (mod 3)
    c = int(cU * p / 180)
    c -= (c + 1 + 1 * (s - 1)) % 3                         # kappa2 = 1, lam2 = 1: c = -1 - (s - 1) (mod 3)
    P = setup(k, j, s, e0, a, c, gam=3, J=1, ell0=-2)
    if layout_check:
        e2 = P['e2']
        assert e0 + 3 * (m - 1) + 3 <= -2 * s, "third 0 steps must be <= -2s"
        assert e2 >= s, "third 2 steps must be >= s"
        assert -(e0 + e2) - 6 * (m - 1) - 6 >= s, "third 1 steps must be >= s"
        assert P['o'] >= 0
    return P

def export(P, fh):
    p, m, s = P['p'], P['m'], P['s']
    print("p %d m %d s %d E %d L %d b %d" % (p, m, s, P['E'], P['L'], P['b']), file=fh)
    for a_ in range(3):
        u, v, w0, lam = third_consts(P, a_)
        X = sorted(excluded_rows(P, 3, a_, W3))
        print("cube %d %d %d %d %d %d %s" % (a_, u, v, w0, lam % p, len(X), " ".join(map(str, X))), file=fh)
    for h_ in range(2):
        u, y0, step = sq_consts(P, h_)
        X = sorted(excluded_rows(P, 2, h_, W2))
        print("square %d %d %d %d %d %s" % (h_, u, y0, step, len(X), " ".join(map(str, X))), file=fh)

def exact(P):
    import time
    import numpy as np
    import gmpy2
    from gmpy2 import mpz
    from bre import Hcoef, Tcoef
    t0 = time.time()
    k, p, E, s, m, L, b = P['k'], P['p'], P['E'], P['s'], P['m'], P['L'], P['b']
    coefs = [Hcoef(P, i) + p * Tcoef(P, i) for i in range(s + 1)]
    def rec(lo, hi):
        if hi - lo == 1: return mpz(coefs[lo])
        mid = (lo + hi) // 2
        return (rec(lo, mid) << (k * m * (hi - mid))) + rec(mid, hi)
    n = (mpz(P['cstar']) * p * p) << (k * (L - 3))
    n += ((mpz(1) << (k * E)) - 1) // p
    n += rec(0, s + 1)
    def digits(x):
        nb = x.bit_length(); nd = (nb + k - 1) // k
        raw = gmpy2.to_binary(x)[2:]
        buf = np.frombuffer(raw + b'\0' * 16, dtype=np.uint8)
        out = np.empty(nd, dtype=np.int64)
        mask = np.uint64((1 << k) - 1)
        CH = 1 << 22
        for i0 in range(0, nd, CH):
            i1 = min(nd, i0 + CH)
            bp = np.arange(i0, i1, dtype=np.int64) * k
            by = bp >> 3; sh = (bp & 7).astype(np.uint64)
            v = np.zeros(i1 - i0, dtype=np.uint64)
            for t in range(5):
                v |= buf[by + t].astype(np.uint64) << np.uint64(8 * t)
            out[i0:i1] = ((v >> sh) & mask).astype(np.int64)
        return out
    ln = (n.bit_length() + k - 1) // k
    n2 = n * n
    d2 = digits(n2); l2 = len(d2); del n2
    n3 = n * n; n3 *= n
    d3 = digits(n3); l3 = len(d3); del n3
    seen = np.zeros(b, dtype=bool)
    seen[d2] = True; seen[d3[:L]] = True; seen[d3[2 * L:]] = True
    ext = int(seen.sum())
    seen[d3[L:2 * L]] = True
    D = int(seen.sum())
    print("len(n)=%d L=%d len(n^2)=%d len(n^3)=%d sum=%d b=%d inI=%s" % (ln, L, l2, l3, l2 + l3, b, l2 + l3 == b))
    print("D=%d D/b=%.6f exterior_distinct=%d ext/b=%.6f ext/(b-L)=%.6f  (%.1fs)" % (
        D, D / b, ext, ext / b, ext / (b - L), time.time() - t0), flush=True)
    # K2 and the formula set, vectorised over blocks i for each row r
    G = np.zeros(b, dtype=bool); bad3 = bad2 = used3 = used2 = 0
    fam = []
    for a_ in range(3):
        X = excluded_rows(P, 3, a_, W3)
        uu, v, w0, lam = third_consts(P, a_)
        F_ = np.zeros(b, dtype=bool)
        ii = np.arange(s, dtype=np.int64)
        for r in range(m):
            if r in X: continue
            t1 = v + r * uu; X1 = t1 % p
            base = (w0 + r * v + (r * (r - 1) // 2) * uu + t1 // p) % p
            X2 = (base + lam * ii) % p
            dig = X2 + (X1 + X2 >= p) + ((X1 + X2 == p - 1) & (uu + X1 >= p))
            ys = 3 * E - (a_ * s + ii) * m - 1 - r
            bad3 += int((d3[ys] != dig).sum()); used3 += s
            F_[dig] = True
        fam.append(int(F_.sum())); G |= F_
    for h_ in range(2):
        X = excluded_rows(P, 2, h_, W2)
        uu, y0, step = sq_consts(P, h_)
        F_ = np.zeros(b, dtype=bool)
        ii = np.arange(s, dtype=np.int64)
        yy = (y0 + ii * step) % p
        for r in range(m):
            if r in X: continue
            X1 = (yy + r * uu) % p
            ok = np.ones(s, dtype=bool) if h_ == 0 else (X1 != 0)
            dig = X1 + (uu + X1 >= p)
            ys = 2 * E - (h_ * s + ii) * m - 1 - r
            bad2 += int((d2[ys[ok]] != dig[ok]).sum()); used2 += int(ok.sum())
            F_[dig[ok]] = True
        fam.append(int(F_.sum())); G |= F_
    g = int(G.sum())
    print("K2: cube mismatches %d of %d used, square mismatches %d of %d used" % (bad3, used3, bad2, used2))
    print("formula set: families T0 %d T1 %d T2 %d S0 %d S1 %d ; G=%d G/b=%.6f G/used=%.6f  (%.1fs)" % (
        fam[0], fam[1], fam[2], fam[3], fam[4], g, g / b, g / (used3 + used2), time.time() - t0), flush=True)

if __name__ == "__main__":
    mode = sys.argv[1]
    k, u = int(sys.argv[2]), int(sys.argv[3])
    aU, cU = float(sys.argv[4]), float(sys.argv[5])
    j = int(sys.argv[6]) if len(sys.argv) > 6 else None
    P = member(k, u, aU, cU, j)
    if mode == "params":
        p = P['p']
        print(describe(P))
        print("S mod 60U = %.3f U ; a, c, d in U: %.3f %.3f %.3f ; e0/s=%.3f e2/s=%.3f (e0+e2)/s=%.3f  b/m=%d m^2=%d" % (
            (P['S'] % (p // 3)) * 180 / p, P['a'] * 180 / p, P['c'] * 180 / p, P['d'] * 180 / p,
            P['e0'] / P['s'], P['e2'] / P['s'], (P['e0'] + P['e2']) / P['s'], P['b'] // P['m'], P['m'] ** 2))
    elif mode == "export":
        export(P, sys.stdout)
        print("# " + describe(P))
    elif mode == "exact":
        print(describe(P))
        exact(P)
