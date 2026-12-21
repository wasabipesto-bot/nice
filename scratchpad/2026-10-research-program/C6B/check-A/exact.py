# Checker A: exact n, n^2, n^3 for the canonical members; D(n), exterior count, lengths; Lemma 5 formulas and
# Lemma 7 arcs against the true digits at every used position.  usage: exact.py k A1|A2 [noformula]
import sys, time, hashlib
import numpy as np
import gmpy2
from gmpy2 import mpz
from fractions import Fraction as Fr
from member import params, Tcoef, Hcoef, phases

def build_n(P):
    k, p, E, s, m, L = P['k'], P['p'], P['E'], P['s'], P['m'], P['L']
    # tail sum by divide and conquer: sum_{i} c_i b^{E - i m}
    coefs = [Hcoef(P, i) + p * Tcoef(P, i) for i in range(s + 1)]
    def rec(lo, hi):  # returns sum_{i in [lo,hi)} c_i b^{(hi-1-i) m}
        if hi - lo == 1: return mpz(coefs[lo])
        mid = (lo + hi) // 2
        return (rec(lo, mid) << (k * m * (hi - mid))) + rec(mid, hi)
    tail = rec(0, s + 1)            # = sum c_i b^{(s - i) m}; E - i m = (s - i) m
    n = (mpz(P['cstar']) * p * p) << (k * (L - 3))
    n += ((mpz(1) << (k * E)) - 1) // p
    n += tail
    return n

def digits(x, k):
    """all base-2^k digits of x (positions below its length), as uint32 numpy array"""
    nb = x.bit_length()
    nd = (nb + k - 1) // k
    raw = gmpy2.to_binary(x)[2:]          # little-endian magnitude
    buf = np.frombuffer(raw + b'\0' * 16, dtype=np.uint8)
    out = np.empty(nd, dtype=np.uint32)
    mask = np.uint64((1 << k) - 1)
    CH = 1 << 22
    for i0 in range(0, nd, CH):
        i1 = min(nd, i0 + CH)
        bp = np.arange(i0, i1, dtype=np.int64) * k
        by = bp >> 3; sh = (bp & 7).astype(np.uint64)
        v = np.zeros(i1 - i0, dtype=np.uint64)
        for t in range(5):
            v |= buf[by + t].astype(np.uint64) << np.uint64(8 * t)
        out[i0:i1] = ((v >> sh) & mask).astype(np.uint32)
    return out

def digits_raw(raw, nb, k):
    """as digits(), from the little-endian magnitude bytes, without copying them"""
    nd = (nb + k - 1) // k
    buf = np.frombuffer(raw, dtype=np.uint8); nby = len(buf)
    out = np.empty(nd, dtype=np.uint32)
    mask = np.uint64((1 << k) - 1)
    CH = 1 << 22
    for i0 in range(0, nd, CH):
        i1 = min(nd, i0 + CH)
        bp = np.arange(i0, i1, dtype=np.int64) * k
        by = bp >> 3; sh = (bp & 7).astype(np.uint64)
        v = np.zeros(i1 - i0, dtype=np.uint64)
        for t in range(5):
            idx = by + t; ok = idx < nby
            v |= np.where(ok, buf[np.minimum(idx, nby - 1)], 0).astype(np.uint64) << np.uint64(8 * t)
        out[i0:i1] = ((v >> sh) & mask).astype(np.uint32)
    return out

def main():
    k = int(sys.argv[1]); which = sys.argv[2]; doform = len(sys.argv) < 4
    ell0, a, c = phases(k, which)
    P = params(k, ell0, a, c)
    b, p, L, E, s, m = P['b'], P['p'], P['L'], P['E'], P['s'], P['m']
    t0 = time.time()
    n = build_n(P)
    h = hashlib.sha256(gmpy2.to_binary(n)).hexdigest()[:16]
    ln = (n.bit_length() + k - 1) // k
    print(f"k={k} {which} j={P['j']} m={m} s={s} V={P['V']} E={E} o={P['o']} L={L} c*={P['cstar']} a={a} c={c} d={P['d']}")
    print(f"  len(n)={ln} (L={L}) sha={h} build {time.time()-t0:.1f}s", flush=True)
    if not doform:   # lean path (k = 29): never hold both digit arrays
        n2 = n * n
        nb2 = n2.bit_length(); raw = gmpy2.to_binary(n2)[2:]; del n2
        d2 = digits_raw(raw, nb2, k); del raw
        l2 = len(d2)
        seen_ext = np.zeros(b, dtype=bool); seen_ext[d2] = True; del d2
        n3 = n * n; n3 *= n; del n
        nb3 = n3.bit_length(); raw = gmpy2.to_binary(n3)[2:]; del n3
        d3 = digits_raw(raw, nb3, k); del raw
        l3 = len(d3)
        print(f"  len(n^2)={l2} len(n^3)={l3} sum={l2+l3} b={b} inIb={l2+l3==b} (2L-1={2*L-1}, 3L-2={3*L-2})", flush=True)
        seen_ext[d3[:L]] = True; seen_ext[d3[2 * L:]] = True
        ext = int(seen_ext.sum())
        seen_ext[d3[L:2 * L]] = True; del d3
        D = int(seen_ext.sum())
        print(f"  D={D} D/b={D/b:.6f}  exterior={ext} ext/b={ext/b:.6f}  ({time.time()-t0:.1f}s)", flush=True)
        return
    n2 = n * n
    d2 = digits(n2, k); del n2
    n3 = n * n * n
    d3 = digits(n3, k); del n3
    l2, l3 = len(d2), len(d3)
    print(f"  len(n^2)={l2} len(n^3)={l3} sum={l2+l3} b={b} inIb={l2+l3==b} (2L-1={2*L-1}, 3L-2={3*L-2})", flush=True)
    seen_ext = np.zeros(b, dtype=bool)
    seen_ext[d2] = True
    seen_ext[d3[:L]] = True
    seen_ext[d3[2 * L:]] = True
    ext = int(seen_ext.sum())
    seen_mid = np.zeros(b, dtype=bool); seen_mid[d3[L:2 * L]] = True
    D = int((seen_ext | seen_mid).sum())
    del seen_mid, seen_ext
    print(f"  D={D} D/b={D/b:.6f}  exterior={ext} ext/b={ext/b:.6f}  ({time.time()-t0:.1f}s)", flush=True)
    if doform:
        formula_check(P, d2, d3)

def formula_check(P, d2, d3):
    k, b, p, E, s, m, o = P['k'], P['b'], P['p'], P['E'], P['s'], P['m'], P['o']
    rho = o % m; rho2 = (2 * o) % m
    X2 = set(range(m - 9, m))
    X1 = X2 | {(m - 1 - rho - dl) % m for dl in range(9)}
    X0 = X1 | {(m - 1 - rho2 - dl) % m for dl in range(9)}
    Y1 = set(range(m - 6, m)); Y0 = Y1 | {(m - 1 - rho - dl) % m for dl in range(6)}
    Xs = [X0, X1, X2]
    lam = P['lam']; v0, v2, w1, v1c = P['v0'], P['v2'], P['w1'], P['v1c']
    w0 = [P['a'], P['d'], P['c']]
    ii = np.arange(s, dtype=np.int64)
    bad = 0; tot = 0
    # arcs of Part 2 Lemma 7 (scaled by 1620)
    Q = 1620
    U = Fr(p, 180); nu = Fr(p, 3); V = P['V']; bm = Fr(b, m)
    K0 = (m - 1) * (V + Fr(2, 3)) - Fr(V, 3) + Fr((m - 1) * (m - 2), 2)
    K2 = (m - 1) * (Fr(m, 2) - Fr(1, 3)) - Fr(V, 3)
    K1 = (m - 1) * (V + Fr(4, 3)) - Fr(2 * V, 3) + (m - 1) * (m - 2)
    pos = lambda x: max(0, x); neg = lambda x: max(0, -x)
    dt = Fr(V * V, 3) - 2 * s - 1 - P['a'] - P['c']
    arcs = {
        'S1': (20 * U - Fr(2 * s, 9) - Fr(2 * m, 3), 32 * U - Fr(2 * s, 9) - 2 * bm),
        'S0': (40 * U + Fr(2 * s, 9), 52 * U + Fr(2 * s, 9) + m - 2 * bm + Fr(1, 9)),
        'T0': (P['a'] - neg(lam[0]) * (s - 1), P['a'] + 12 * U - 2 * bm - Fr(s, 3) + K0 + pos(lam[0]) * (s - 1) + 1),
        'T2': (P['c'] - neg(lam[2]) * (s - 1), P['c'] + 12 * U - 2 * bm - Fr(s, 3) + K2 + pos(lam[2]) * (s - 1) + 1),
        'T1': (dt - 24 * U + 4 * bm + Fr(2 * s, 3) - K1 - neg(lam[1]) * (s - 1), dt + pos(lam[1]) * (s - 1) + 1),
    }
    out_arc = {}
    sets = {}
    def arc_test(name, dig):
        al, be = arcs[name]
        r = (dig.astype(np.int64) % p) * Q
        A = int(al * Q); assert al * Q == A, name
        Bq = be * Q; NU = int(nu * Q); assert nu * Q == NU
        x = (r - A) % NU
        return int((x > Bq - A).sum())
    fam = {0: 'T0', 1: 'T1', 2: 'T2'}
    for a_ in range(3):
        vals = []
        for r in range(m):
            if r in Xs[a_]: continue
            C2 = r * (r - 1) // 2
            if a_ == 0: phi = r * v0 + C2; th = p - v0 - r
            elif a_ == 2: phi = r * v2 + C2; th = p - v2 - r
            else: phi = r * w1 - 2 * C2; th = p - 1 - v1c + 2 * r
            x = (w0[a_] + phi) % p
            Y = (x + lam[a_] * ii) % p
            dig = Y + (Y >= th)
            ypos = 3 * E - (a_ * s + ii) * m - 1 - r
            true = d3[ypos].astype(np.int64)
            bad += int((true != dig).sum()); tot += s
            vals.append(dig)
        allv = np.concatenate(vals)
        out_arc[fam[a_]] = arc_test(fam[a_], allv)
        sets[fam[a_]] = np.unique(allv)
    # squares: y_{0,i} = (2h + i st) mod p ; y_{1,i} = (y10 - i st) mod p
    st = (m + 2 * P['J'] * p) // 3
    y0 = (2 * P['h'] + ii * (st % p)) % p
    y10 = (2 * P['z'] + (s - 1) * st + m - 1) % p
    y1 = (y10 - ii * (st % p)) % p
    for hh, Ys, nm in ((0, Y0, 'S0'), (1, Y1, 'S1')):
        vals = []
        for r in range(m):
            if r in Ys: continue
            if hh == 0:
                X = (y0 + r) % p; dig = X + (X == p - 1); keep = np.ones(s, bool)
            else:
                X = (y1 - r) % p; dig = X + 1; keep = X != 0
            ypos = 2 * E - (hh * s + ii) * m - 1 - r
            true = d2[ypos].astype(np.int64)
            bad += int((true[keep] != dig[keep]).sum()); tot += int(keep.sum())
            vals.append(dig[keep])
        allv = np.concatenate(vals)
        out_arc[nm] = arc_test(nm, allv)
        sets[nm] = np.unique(allv)
    print(f"  Lemma 5 formulas vs true digits: {bad} mismatches in {tot} used positions")
    print(f"  Lemma 7(a) arc violations: {out_arc}")
    print("  family sizes:", {kk: len(v) for kk, v in sets.items()})
    names = list(sets)
    inter = {}
    for i in range(len(names)):
        for jj in range(i + 1, len(names)):
            x = len(np.intersect1d(sets[names[i]], sets[names[jj]], assume_unique=True))
            if x: inter[names[i] + '&' + names[jj]] = x
    print("  nonzero intersections:", inter, flush=True)

if __name__ == '__main__':
    main()
