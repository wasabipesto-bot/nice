#!/usr/bin/env python3
"""Referee B's own exact experiments for pull request 2 (two-run words, continuity argument).

Python 3 standard library only.  Nothing here is taken from the contribution's code.
Every digit is obtained from the big integers n^2 and n^3 by division; the phase formula
is re-derived below and compared with those digits.

  refB_exact.py A   deficits of class words (all cube coefficients "fixed") at three sizes
  refB_exact.py B   laws (7) and (9) of the contribution on real class words
  refB_exact.py C   exhaustive minimum deficit over all two-run words, small bases
"""
import sys, time
from math import gcd

# ---------------------------------------------------------------- digits
def to_digits(N, b, k, pw):
    """exactly k base-b digits of N, low first (N < b^k)."""
    if k <= 48:
        out = []
        for _ in range(k):
            N, r = divmod(N, b)
            out.append(r)
        assert N == 0
        return out
    h = k // 2
    p = pw.get(h)
    if p is None:
        p = pw[h] = b ** h
    hi, lo = divmod(N, p)
    return to_digits(lo, b, h, pw) + to_digits(hi, b, k - h, pw)

def word(b, a, c, u, v):
    m = b - 1
    L = u + v
    num = a * b ** L + (c - a) * b ** v - c
    n, r = divmod(num, m)
    assert r == 0
    return n

def power_digits(b, n, L, pw):
    """padded digit lists (low first) of n^2 (2L places) and n^3 (3L places)."""
    n2 = n * n
    n3 = n2 * n
    return to_digits(n2, b, 2 * L, pw), to_digits(n3, b, 3 * L, pw)

def strip(d):
    k = len(d)
    while k > 0 and d[k - 1] == 0:
        k -= 1
    return d[:k]

def deficit(b, a, c, u, v, pw):
    n = word(b, a, c, u, v)
    s, q = power_digits(b, n, u + v, pw)
    s, q = strip(s), strip(q)
    D = len(set(s) | set(q))
    return b - D, len(s) + len(q)

# ---------------------------------------------------------------- arithmetic helpers
def is_prime(n):
    if n < 2:
        return False
    if n % 2 == 0:
        return n == 2
    i = 3
    while i * i <= n:
        if n % i == 0:
            return False
        i += 2
    return True

def cube_roots(t, M):
    t %= M
    return [y for y in range(M) if (y * y % M) * y % M == t]

def class_digits(G, m_target):
    """smallest m = G*M >= m_target (M prime) that has class digits; returns (m, [a...]).
    G=3: a^3 = 9 (mod 3m), gcd(a^2,m)=3.  G=8: a^3 = 8 (mod 4m), gcd(a^2,m)=4.
    G=9: 2a^3 = 27 (mod 9m), gcd(a^2,m)=9."""
    M = m_target // G
    while True:
        M += 1
        if not is_prime(M) or M % 3 != 1 or M < 50:
            continue
        m = G * M
        out = []
        if G == 3:
            inv3 = pow(3, -1, M)
            for y in cube_roots(inv3, M):
                a = 3 * y
                if a ** 3 % (3 * m) == 9 and gcd(a * a, m) == 3:
                    out.append(a)
        elif G == 8:
            for y in cube_roots(1, M):
                # x' = y (mod M), x' = 1 (mod 4), 0 < x' < 4M
                x = next(z for z in range(y, 4 * M, M) if z % 4 == 1)
                a = 2 * x
                if a ** 3 % (4 * m) == 8 and gcd(a * a, m) == 4:
                    out.append(a)
        elif G == 9:
            inv2 = pow(2, -1, M)
            for y in cube_roots(inv2, M):
                x = next(z for z in range(y, 3 * M, M) if z % 3 == 2)
                a = 3 * x
                if 2 * a ** 3 % (9 * m) == 27 and gcd(a * a, m) == 9:
                    out.append(a)
        if out:
            return m, sorted(out)

# ---------------------------------------------------------------- part A
def part_A():
    fracs = [0.1, 0.2, 0.3, 0.4, 0.45, 0.5, 0.55, 0.6, 0.7, 0.8, 0.9]
    print("# part A: deficit (b - D)/b of class words; columns: family m b L a c total-length-b | ratio at u/L in", fracs)
    for G in (3, 8, 9):
        for target in (3000, 30000, 300000):
            m, digs = class_digits(G, target)
            b = m + 1
            L = -(-b // 5)
            pw = {}
            pairs = []
            a0 = digs[0]
            pairs.append(("a+c=m", a0, m - a0))
            if len(digs) > 1:
                pairs.append(("generic", digs[0], digs[1]))
            if G == 8:
                pairs.append(("a=2,c=m-2", 2, m - 2))
            if target >= 300000:
                use = [0.3, 0.5, 0.7]
                pairs = pairs[:1] + pairs[2:3]
            else:
                use = fracs
            for name, a, c in pairs:
                row = []
                t0 = time.time()
                for f in use:
                    u = max(1, min(L - 1, round(f * L)))
                    d, tot = deficit(b, a, c, u, L - u, pw)
                    row.append("%.4f" % (d / b))
                # minimum over a finer grid of splits at the two smaller sizes
                extra = ""
                if target <= 30000:
                    step = 1 if target <= 3000 else max(1, L // 60)
                    best = None
                    for u in range(1, L, step):
                        d, tot = deficit(b, a, c, u, L - u, pw)
                        if best is None or d < best[0]:
                            best = (d, u)
                    extra = " | min over splits (step %d): %d = %.4f b at u/L=%.3f" % (step, best[0], best[0] / b, best[1] / L)
                print("G=%d %-10s m=%d b=%d L=%d a=%d c=%d | %s%s | %.1fs" %
                      (G, name, m, b, L, a, c, " ".join(row), extra, time.time() - t0), flush=True)

# ---------------------------------------------------------------- part B
def expansion(b, a, c, L, v, p):
    """coefficients Z_e of (a b^L + (c-a) b^v - c)^p, by exponent."""
    base = {L: a, v: c - a, 0: -c}
    cur = {0: 1}
    for _ in range(p):
        nxt = {}
        for e1, z1 in cur.items():
            for e2, z2 in base.items():
                nxt[e1 + e2] = nxt.get(e1 + e2, 0) + z1 * z2
        cur = nxt
    return cur

def segments(Z, p, L):
    """list of (lo, hi, above) : positions lo <= k < hi between consecutive exponents;
    above = list of (e, Z_e) with e >= hi."""
    exps = sorted(Z)
    assert exps[-1] == p * L
    out = []
    for i in range(len(exps) - 1):
        lo, hi = exps[i], exps[i + 1]
        above = [(e, Z[e]) for e in exps[i + 1:]]
        out.append((lo, hi, above))
    return out

def phase_num(k, above, m, p):
    """integer T with F/m = T/m^p (mod 1 after reduction mod m^p is NOT done here)."""
    X = sum(z for e, z in above)
    W1 = sum((e - k - 1) * z for e, z in above)          # W - (k+1) X
    if p == 2:
        return X + W1 * m, X                              # F m = X + (W-(k+1)X) m
    Pk = sum(z * ((e - k - 1) * (e - k - 2) // 2) for e, z in above)
    return X + W1 * m + Pk * m * m, X                     # F m^2

def part_B(G, target, kind, frac, R, nb, explicit=None, do7=True):
    if explicit is None:
        m, digs = class_digits(G, target)
        b = m + 1
        L = -(-b // 5)
        a = digs[0]
        c = (m - a) if kind == "a+c=m" else digs[1]
    else:
        m, a, c = explicit
        b = m + 1
        L = -(-b // 5)
    u = round(frac * L)
    v = L - u
    pw = {}
    n = word(b, a, c, u, v)
    sq, cu = power_digits(b, n, L, pw)
    print("\n# part B: G=%d %s m=%d b=%d L=%d a=%d c=%d u=%d v=%d R=%d (m mod R=%d) y-bins=%d" %
          (G, kind, m, b, L, a, c, u, v, R, m % R, nb))
    d_all = len(set(strip(sq)) | set(strip(cu)))
    print("deficit of this word: %d = %.4f b" % (b - d_all, (b - d_all) / b))

    # --- formula (1) against the real digits
    bad = zero = tested = 0
    blocks = {2: [], 3: []}
    for p, digs_p in ((2, sq), (3, cu)):
        Z = expansion(b, a, c, L, v, p)
        mp = m ** p
        for (lo, hi, above) in segments(Z, p, L):
            k0 = lo + p + 1
            if hi - k0 < 50:
                continue
            labels = []
            wvals = []
            Xseg = None
            for k in range(k0, hi):
                T, X = phase_num(k, above, m, p)
                Xseg = X
                ph = T % mp
                tested += 1
                if ph == 0:
                    zero += 1
                    dform = digs_p[k]
                else:
                    dform = (b * ph) // mp
                    if dform != digs_p[k]:
                        bad += 1
                labels.append(digs_p[k])
                if p == 3:
                    # w = F mod R, F = T/m^2
                    wvals.append((T % (R * m * m)) / (m * m))
            blocks[p].append((lo, hi, Xseg, labels, wvals))
    print("formula (1): %d positions tested, %d zero phases, %d mismatches" % (tested, zero, bad))

    # --- cells
    def cell(d):
        return (d % R, min(nb - 1, d * nb // b))
    cell_size = {}
    for d in range(b):
        cell_size[cell(d)] = cell_size.get(cell(d), 0) + 1
    cells = sorted(cell_size)

    # --- law (7): predicted cell masses from w alone, Y and l uniform and independent
    tot_pred = dict.fromkeys(cells, 0.0)
    tot_act = dict.fromkeys(cells, 0)
    mR = m % R
    print("cube segments: [lo,hi) len  X mod m (centred)  L1 error of (7)  [noise scale sqrt(cells/len)]")
    for (lo, hi, X, labels, wvals) in (blocks[3] if do7 else []):
        act = dict.fromkeys(cells, 0)
        for d in labels:
            act[cell(d)] += 1
        pred = dict.fromkeys(cells, 0.0)
        for w in wvals:
            for j in range(nb):
                y0, y1 = j / nb, (j + 1) / nb
                n0 = int(w + y0)
                cut = n0 + 1 - w
                l1 = max(0.0, min(y1, cut) - y0)
                l2 = max(0.0, y1 - max(y0, cut))
                for l in range(R):
                    if l1 > 0:
                        pred[((n0 - mR * l) % R, j)] += l1 / R
                    if l2 > 0:
                        pred[((n0 + 1 - mR * l) % R, j)] += l2 / R
        n_c = len(labels)
        err = sum(abs(act[k] - pred[k]) for k in cells) / n_c
        xr = X % m
        if xr > m // 2:
            xr -= m
        print("  [%d,%d) %6d  X=%-12d  %.4f  [%.4f]" % (lo, hi, n_c, xr, err, (len(cells) / n_c) ** 0.5))
        for k in cells:
            tot_pred[k] += pred[k]
            tot_act[k] += act[k]

    # --- total cube density per cell (per label)
    fp = [tot_pred[k] / cell_size[k] for k in cells]
    fa = [tot_act[k] / cell_size[k] for k in cells]
    mid = sum(1 for x in fp if 0.1 < x < 0.9)
    if do7:
      print("total cube density per label in a cell: predicted min %.3f max %.3f; actual min %.3f max %.3f; "
          "cells with 0.1<f<0.9 (predicted): %d of %d" % (min(fp), max(fp), min(fa), max(fa), mid, len(cells)))
    if R <= 9 and do7:
        for r in range(R):
            print("  r=%d  f by y-bin (actual):   " % r + " ".join("%.2f" % (tot_act[(r, j)] / cell_size[(r, j)]) for j in range(nb)))
            print("       f by y-bin (law (7)):  " + " ".join("%.2f" % (tot_pred[(r, j)] / cell_size[(r, j)]) for j in range(nb)))

    # --- law (9): product law of cube positions against the image of each square block
    print("product law (9): cube segment x square block: hits/len, predicted sum(rho*Q)/len, L1 gap sum|hits-rho*Q|/len")
    tot_h = tot_p = 0.0
    ncube = 0
    lin = list(blocks[2]) + [blk for blk in blocks[3] if blk[2] % m == 0]
    quad = [blk for blk in blocks[3] if blk[2] % m != 0]
    print("  linear blocks: %d square blocks + %d cube segments with m | X; quadratic cube segments: %d" %
          (len(blocks[2]), len(lin) - len(blocks[2]), len(quad)))
    for ci, (lo, hi, X, labels, wvals) in enumerate(quad):
        n_c = len(labels)
        ncube += n_c
        Q = dict.fromkeys(cells, 0)
        for d in labels:
            Q[cell(d)] += 1
        line = []
        for (slo, shi, sX, slabels, _) in lin:
            S = set(slabels)
            rho = dict.fromkeys(cells, 0)
            for d in S:
                rho[cell(d)] += 1
            hits = dict.fromkeys(cells, 0)
            for d in labels:
                if d in S:
                    hits[cell(d)] += 1
            h = sum(hits.values()) / n_c
            pr = sum(rho[k] / cell_size[k] * Q[k] for k in cells) / n_c
            gap = sum(abs(hits[k] - rho[k] / cell_size[k] * Q[k]) for k in cells) / n_c
            tot_h += h * n_c
            tot_p += pr * n_c
            line.append("%.3f/%.3f/%.3f" % (h, pr, gap))
        print("  cube [%d,%d): " % (lo, hi) + "  ".join(line))
    print("all quadratic-vs-linear collisions: actual %.4f m, product law %.4f m" % (tot_h / m, tot_p / m))

# ---------------------------------------------------------------- part C
def part_C(bases):
    print("# part C: exhaustive minimum of b - D over all two-run words [a]^u[c]^v, L = ceil(b/5), 1<=a<b, 0<=c<b, u,v>=1")
    for b in bases:
        t0 = time.time()
        m = b - 1
        L = -(-b // 5)
        rep = [(b ** k - 1) // m for k in range(L + 1)]
        best = None
        hist = {}
        nw = 0
        for v in range(1, L):
            rv = rep[v]
            top = rep[L] - rv
            for a in range(1, b):
                at = a * top
                for c in range(b):
                    n = at + c * rv
                    n2 = n * n
                    n3 = n2 * n
                    S = set()
                    while n2:
                        n2, r = divmod(n2, b)
                        S.add(r)
                    while n3:
                        n3, r = divmod(n3, b)
                        S.add(r)
                    d = b - len(S)
                    nw += 1
                    if d <= 12:
                        hist[d] = hist.get(d, 0) + 1
                    if best is None or d < best[0]:
                        best = (d, a, c, L - v, v)
        print("b=%d L=%d words=%d min deficit=%d (%.4f b) at a=%d c=%d u=%d v=%d; words with deficit<=12: %s | %.0fs" %
              (b, L, nw, best[0], best[0] / b, best[1], best[2], best[3], best[4],
               sorted(hist.items()), time.time() - t0), flush=True)

if __name__ == "__main__":
    which = sys.argv[1]
    if which == "A":
        part_A()
    elif which == "B":
        part_B(3, 30000, "a+c=m", 0.6, 3, 10)
        part_B(3, 30000, "a+c=m", 0.6, 6, 10)
        part_B(3, 30000, "generic", 0.6, 3, 10)
        part_B(8, 30000, "a+c=m", 0.6, 8, 10)
        part_B(9, 30000, "a+c=m", 0.5, 9, 10)
        part_B(3, 300000, "a+c=m", 0.6, 3, 10)
    elif which == "B2":
        m23 = 2 ** 12 * 3 ** 4            # 331776
        mp = 331777
        while not is_prime(mp):
            mp += 1
        part_B(0, 0, "a=5,c=7, m=2^12*3^4", 0.6, 12, 10, explicit=(m23, 5, 7))
        part_B(0, 0, "a=2,c=3, m=2^12*3^4", 0.6, 12, 10, explicit=(m23, 2, 3))
        part_B(0, 0, "a=2,c=3, m=2^12*3^4", 0.6, 72, 5, explicit=(m23, 2, 3), do7=False)
        part_B(0, 0, "a=2,c=3, m prime", 0.6, 12, 10, explicit=(mp, 2, 3))
        part_B(0, 0, "a=c=5 (repdigit), m=2^12*3^4", 0.6, 12, 10, explicit=(m23, 5, 5))
    elif which == "B3":
        # the two places where B2 showed a gap: cells too coarse for the block's g (9 and 54)
        m23 = 2 ** 12 * 3 ** 4
        part_B(0, 0, "a=5,c=7, m=2^12*3^4", 0.6, 36, 10, explicit=(m23, 5, 7), do7=False)
        part_B(0, 0, "a=2,c=3, m=2^12*3^4", 0.6, 216, 5, explicit=(m23, 2, 3), do7=False)
    elif which == "C":
        part_C([int(x) for x in sys.argv[2:]])
