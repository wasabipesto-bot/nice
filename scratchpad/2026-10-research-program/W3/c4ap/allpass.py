#!/usr/bin/env python3
"""Largest all-pass rectangles on complete valid lists, unrestricted and single-mask (C4-AP.md section 4).

For a base b: alive prefixes/suffixes of the complete valid lists, the pass graph (four-condition form of pinned.py,
which pinned.py's self-test ties to the Lean transcription), then
  - deg: the largest |X| with |Y| = 1 and the largest |Y| with |X| = 1;
  - mm:  the exact largest m with an m x m all-pass rectangle (depth-first search, exhaustive unless a node cap is hit,
         then reported as a lower bound with '+');
  - SM:  single-mask rectangles: inside every compatible key-class pair (set D(x) = H, x mod b-1; set E(y) = G,
         y mod b-1; H, G disjoint; residues compatible) the largest min side and the largest product (exhaustive over
         subsets of the smaller side), and the class sizes;
  - model: first-moment figure for the single-mask side: the largest k with C(p,k) C(q,k) rho^(k^2) >= 1 over class
         pairs, rho = (1 - |H u G|/b)^s (independent uniform window digits).
Usage: allpass.py b [nodecap]
"""
import sys
import time
from itertools import combinations
from math import comb
sys.path.insert(0, __file__.rsplit('/', 1)[0])
from pinned import (root_len, valid_ranges, n_bounds, residues_ok, D_list, E_list, low_digits)


def build(b):
    L = root_len(b)
    s = L // 2
    B = b ** s
    m = b - 1 if b > 2 else 1
    X, Y = valid_ranges(b)
    nlo, nhi = n_bounds(b)
    R = residues_ok(b)
    xs = []
    for x in X:
        D = D_list(b, x)
        if len(set(D)) == len(D) and x * B + B - 1 >= nlo and x * B < nhi:
            xs.append((x, D))
    ys = []
    for y in Y:
        E = E_list(b, y)
        if len(set(E)) == len(E):
            ys.append((y, E))
    xmask = [sum(1 << d for d in D) for _, D in xs]
    byres = {}
    for i, (x, _) in enumerate(xs):
        byres.setdefault(x % m, []).append(i)
    nbr = []
    bL = b ** L
    for y, E in ys:
        em = sum(1 << d for d in E)
        bits = 0
        for r in R:
            for i in byres.get((r - y) % m, ()):
                if xmask[i] & em:
                    continue
                x = xs[i][0]
                n = x * B + y
                if not (nlo <= n < nhi):
                    continue
                W = n ** 3 // bL % B
                wm = 0
                for _ in range(s):
                    wm |= 1 << (W % b)
                    W //= b
                if wm & (xmask[i] | em):
                    continue
                bits |= 1 << i
        nbr.append(bits)
    return L, s, m, R, xs, ys, xmask, nbr


def max_min_side(nbr, cap):
    """largest m with m suffixes sharing >= m prefix neighbours; returns (m, exact?)"""
    nodes = [0]
    hit = [False]
    order = sorted(range(len(nbr)), key=lambda i: -(nbr[i]).bit_count())

    def exists(mm):
        cand = [i for i in order if (nbr[i]).bit_count() >= mm]

        def dfs(start, C, depth):
            if depth == mm:
                return True
            for k in range(start, len(cand)):
                nodes[0] += 1
                if nodes[0] > cap:
                    hit[0] = True
                    return False
                C2 = C & nbr[cand[k]]
                if (C2).bit_count() >= mm and len(cand) - k >= mm - depth:
                    if dfs(k + 1, C2, depth + 1):
                        return True
            return False
        return dfs(0, -1, 0)
    best = 0
    mm = 1
    while True:
        if exists(mm):
            best = mm
            mm += 1
        else:
            break
    return best, not hit[0]


def single_mask(b, s, m, R, xs, ys, nbr):
    xcls, ycls = {}, {}
    for i, (x, D) in enumerate(xs):
        xcls.setdefault((frozenset(D), x % m), []).append(i)
    for j, (y, E) in enumerate(ys):
        ycls.setdefault((frozenset(E), y % m), []).append(j)
    best_min, best_prod, best_model = 0, 0, 0
    witness = None
    for (G, r2), J in ycls.items():
        for (H, r1), I in xcls.items():
            if (r1 + r2) % m not in R or H & G:
                continue
            imask = sum(1 << i for i in I)
            rows = [nbr[j] & imask for j in J]
            if not any(rows):
                continue
            # exhaustive over subsets of the suffix side (classes are small)
            if len(J) > 16:
                raise SystemExit("suffix class too large for subset enumeration")
            for k in range(1, len(J) + 1):
                for sub in combinations(range(len(J)), k):
                    C = imask
                    for t in sub:
                        C &= rows[t]
                    c = (C).bit_count()
                    if c == 0:
                        continue
                    if min(k, c) > best_min or (min(k, c) == best_min and k * c > best_prod):
                        witness = ([xs[i][0] for i in I if C >> i & 1], [ys[J[t]][0] for t in sub])
                    best_min = max(best_min, min(k, c))
                    best_prod = max(best_prod, k * c)
            rho = (1 - len(H | G) / b) ** s
            p, q = len(I), len(J)
            k = 1
            while k <= min(p, q) and comb(p, k) * comb(q, k) * rho ** (k * k) >= 1:
                k += 1
            best_model = max(best_model, k - 1)
    sx = max(len(v) for v in xcls.values()) if xcls else 0
    sy = max(len(v) for v in ycls.values()) if ycls else 0
    return best_min, best_prod, best_model, sx, sy, witness


def main():
    b = int(sys.argv[1])
    cap = min(int(sys.argv[2]) if len(sys.argv) > 2 else 20_000_000, 5_000_000)
    t0 = time.time()
    L, s, m, R, xs, ys, xmask, nbr = build(b)
    Z = sum((v).bit_count() for v in nbr)
    degy = max(((v).bit_count() for v in nbr), default=0)
    degx = 0
    if xs:
        cnt = [0] * len(xs)
        for v in nbr:
            i = 0
            while v:
                if v & 1:
                    cnt[i] += 1
                v >>= 1
                i += 1
        degx = max(cnt)
    mm, exact = max_min_side(nbr, cap)
    smin, sprod, smodel, sx, sy, wit = single_mask(b, s, m, R, xs, ys, nbr)
    print(f"b={b} L={L} s={s} alive_x={len(xs)} alive_y={len(ys)} Z={Z} maxX_at_|Y|=1:{degy} "
          f"maxY_at_|X|=1:{degx} max_min_side={mm}{'' if exact else '+'} "
          f"SM_max_min={smin} SM_max_product={sprod} SM_model_side={smodel} "
          f"largest_key_class_x={sx} y={sy} secs={time.time() - t0:.1f}")
    if wit:
        print(f"  SM witness X={wit[0]} Y={wit[1]}")


if __name__ == "__main__":
    main()
