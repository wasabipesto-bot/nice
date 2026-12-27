"""Referee rebuild of the algorithm of Theorem K* (C4-WQR section 4) and comparison with
a brute-force pinned join.  Steps as written there: drop dead entries; prefix classes by
(set D(x), x mod (b-1)), suffix classes by (set E(y), y mod (b-1)); remove the prefixes
outside the band {x : n_lo <= xB, xB + B - 1 < n_hi} and test the (<= 2, Lemma B)
outside prefixes that meet [n_lo, n_hi) against all of Y with the pinned test; for each
compatible class pair (band part) check that it is a RANGE-FREE single-mask input
(every pair satisfies (i), (ii), (iii)), then list it by the window ALONE against
F = H u G: directly if min side < tau, else by the blocks of Lemma U (each block checked
to be of size in [p, 2p) and both sides >= tau).  Union compared with brute force.
Usage: kstar.py mode b [args]; mode 'full' (complete lists) or 'sub' (X = a block of
prefixes of length nx starting at the band's lower end + offset, Y = random ny suffixes)."""
import sys, os, random
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from collections import defaultdict
from rdefs import params, Dl, El, joinpasses, nlo_nhi, Rb, window_val, dig


def kstar(b, X, Y, tau, delta=0.25):
    L, s, e, B, U = params(b)
    lo, hi = nlo_nhi(b)
    R = Rb(b)
    m = b - 1
    pc, sc = defaultdict(list), defaultdict(list)
    for x in X:
        D = Dl(b, x)
        if len(set(D)) == len(D):
            pc[(frozenset(D), x % m)].append(x)
    for y in Y:
        E = El(b, y)
        if len(set(E)) == len(E):
            sc[(frozenset(E), y % m)].append(y)
    band = lambda x: lo <= x * B and x * B + B - 1 < hi
    meets = lambda x: x * B + B - 1 >= lo and x * B < hi
    # Lemma B over the WHOLE prefix range, not only X
    partial = [x for x in range(U // b, U) if meets(x) and not band(x)] if U <= 2 * 10 ** 6 else None
    got = set()
    boundary = [x for x in X if meets(x) and not band(x)]
    for x in boundary:
        for y in Y:
            if joinpasses(b, x, y):
                got.add((x, y))
    stats = dict(pairs=0, small=0, large=0, blocks=0, sumq=0, sumqp=0.0, rf_viol=0, blockviol=0)
    for (H, r1), xs0 in pc.items():
        xs = [x for x in xs0 if band(x)]
        if not xs:
            continue
        for (G, r2), ys in sc.items():
            if H & G or (r1 + r2) % m not in R:
                continue
            stats["pairs"] += 1
            F = H | G
            # range-free single mask: every pair satisfies (i), (ii), (iii)
            for x in xs:
                for y in ys:
                    n = x * B + y
                    if not (lo <= n < hi and (x + y) % m in R):
                        stats["rf_viol"] += 1
            p, q = min(len(xs), len(ys)), max(len(xs), len(ys))
            stats["sumq"] += q
            stats["sumqp"] += q * p ** (1 - delta)

            def listwin(xl, yl):
                for y in yl:
                    for x in xl:
                        W = window_val(b, x, y)
                        if not any(dig(b, W, i) in F for i in range(s)):
                            got.add((x, y))
            if p < tau:
                stats["small"] += 1
                listwin(xs, ys)
            else:
                stats["large"] += 1
                short, long_ = (xs, ys) if len(xs) <= len(ys) else (ys, xs)
                k = q // p
                cuts = [q * i // k for i in range(k + 1)]
                for i in range(k):
                    blk = long_[cuts[i]:cuts[i + 1]]
                    stats["blocks"] += 1
                    if not (p <= len(blk) < 2 * p and len(blk) >= tau):
                        stats["blockviol"] += 1
                    if short is xs:
                        listwin(xs, blk)
                    else:
                        listwin(blk, ys)
    ref = {(x, y) for x in X for y in Y if joinpasses(b, x, y)}
    KX, KY = len(pc), len(sc)
    M = max(len(X), len(Y))
    holder = (KX ** delta + KY ** delta) * M ** (2 - delta)
    return (f"b={b} s={s} e={e} |X|={len(X)} |Y|={len(Y)} tau={tau} Z={len(ref)} equal={got == ref} "
            f"KX={KX} KY={KY} classpairs={stats['pairs']} small={stats['small']} large={stats['large']} "
            f"blocks={stats['blocks']} blockviol={stats['blockviol']} rangefree_viol={stats['rf_viol']} "
            f"boundaryX={len(boundary)} partial_prefixes_whole_range={None if partial is None else len(partial)} "
            f"sumq={stats['sumq']}<=KY|X|+KX|Y|={KY*len(X)+KX*len(Y)}:{stats['sumq'] <= KY*len(X)+KX*len(Y)} "
            f"sumqp^(1-d)<=Holder:{stats['sumqp'] <= holder}")


if __name__ == "__main__":
    mode, b = sys.argv[1], int(sys.argv[2])
    L, s, e, B, U = params(b)
    if mode == "full":
        X, Y = list(range(U // b, U)), list(range(B))
        for tau in [int(t) for t in sys.argv[3:]]:
            print(kstar(b, X, Y, tau))
    else:
        nx, ny, off, seed = (int(a) for a in sys.argv[3:7])
        random.seed(seed)
        lo, hi = nlo_nhi(b)
        x0 = max(U // b, -(-lo // B) - 1) + off
        X = list(range(x0, min(U, x0 + nx)))
        Y = random.sample(range(B), min(ny, B))
        for tau in [int(t) for t in sys.argv[7:]]:
            print(kstar(b, X, Y, tau))
