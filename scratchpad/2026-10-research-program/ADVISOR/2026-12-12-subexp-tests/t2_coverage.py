"""Turn-1 idea (resonant progressions) tested for coverage and cost, exactly, at small bases.

For a base b and low depth s (M = b^s): for every low residue y whose 2s low output digits are distinct, x runs
over the exact candidate range of n = M x + y.  The "affine zone" blocks are the top w digits below position 2s
of n^2 and of n^3 (positions 2s-w .. 2s-1), which for fixed y are floor(Q * frac(alpha_r x + beta_r)), Q = b^w.

For each y and each d <= DMAX, J(d) = number of maximal runs of constant (block2, block3) along the d phases
x = r + d j (Lemma 1's segments, counted exactly, i.e. the best any crossing-based segmentation can do with that
d).  J* = min_d J(d).  A run is rejected if its blocks repeat a digit internally, hit the low mask, or each other.

Costs per y (unit = one segment or one integer touched):
  visit   = H_y                 (touch every x; what a pair loop does when every x is a top)
  join    = tops in range       (x whose high certificate at depth t = L - s is internally distinct: the pairs a
                                 two-end join with s + t = L tests); T_y = those also disjoint from the low mask
  seg     = J* + S_y            (segments, then touch every x in the surviving segments)
  seg_or  = J* + |S_y ∩ T_y|    (same with a free oracle for intersecting surviving segments with the top list)
Also: Z = sum |T_y passing| (two-end survivors) and how many of them the block test removes.
usage: python3 -I t2_coverage.py b s w DMAX"""
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from common import rng, ndig, digits


def lead_cert(lo, hi, b, e):
    a, z = lo ** e, hi ** e
    if ndig(a, b) != ndig(z, b):
        return []
    da, dz = digits(a, b)[::-1], digits(z, b)[::-1]
    out = []
    for p, q in zip(da, dz):
        if p != q:
            break
        out.append(p)
    return out


def main():
    b, s, w, DMAX = map(int, sys.argv[1:5])
    lo, hi = rng(b)
    L = ndig(hi, b)
    M = b ** s
    M2 = M * M
    Q = b ** w
    sh = b ** (2 * s - w)
    tot = dict(y=0, visit=0, join=0, seg=0, seg_or=0, Z=0, Zkill=0, J1=0, Jstar=0, rej=0)
    comp_hist = {}
    for y in range(M):
        m2, m3 = (y * y) % M, (y ** 3) % M
        low = [(m2 // b ** i) % b for i in range(s)] + [(m3 // b ** i) % b for i in range(s)]
        if len(set(low)) != 2 * s:
            continue
        lowset = set(low)
        x0 = max(0, -(-(lo - y) // M))
        x1 = (hi - y) // M
        if x1 < x0:
            continue
        H = x1 - x0 + 1
        # blocks and ok-flags per x
        blk = []
        ok = []
        top_ok = []
        top_in = []
        for x in range(x0, x1 + 1):
            n = M * x + y
            b2 = ((n * n) % M2) // sh
            b3 = ((n ** 3) % M2) // sh
            blk.append((b2, b3))
            dd = [(b2 // b ** i) % b for i in range(w)] + [(b3 // b ** i) % b for i in range(w)]
            ok.append(len(set(dd)) == 2 * w and not (set(dd) & lowset))
            # top = x exactly when L - t = s; high cert over the prefix interval [M x, M x + M - 1] clipped
            plo, phi = max(lo, M * x), min(hi, M * x + M - 1)
            hc = lead_cert(plo, phi, b, 2) + lead_cert(plo, phi, b, 3)
            top_in.append(len(set(hc)) == len(hc))
            top_ok.append(top_in[-1] and not (set(hc) & lowset))
        best = None
        for d in range(1, min(DMAX, H) + 1):
            J = 0
            for r in range(d):
                prev = None
                for i in range(r, H, d):
                    if blk[i] != prev:
                        J += 1
                        prev = blk[i]
            if d == 1:
                J1 = J
            if best is None or J < best:
                best = J
        S = sum(ok)
        T = sum(top_ok)
        ST = sum(1 for i in range(H) if ok[i] and top_ok[i])
        tot['y'] += 1
        tot['visit'] += H
        tot['join'] += sum(top_in)
        tot['seg'] += best + S
        tot['seg_or'] += best + ST
        tot['Z'] += T
        tot['Zkill'] += T - ST
        tot['J1'] += J1
        tot['Jstar'] += best
        tot['rej'] += H - S
        c = H / best
        k = 1 if c < 1.5 else 2 if c < 3 else 4 if c < 6 else 8 if c < 12 else 16
        comp_hist[k] = comp_hist.get(k, 0) + H
    print(f"b={b} L={L} s={s} w={w} DMAX={DMAX} lowres={tot['y']} N_in_lowres={tot['visit']}")
    print(f"  segments: J(d=1)={tot['J1']} J*={tot['Jstar']}  mean H/J* = {tot['visit']/tot['Jstar']:.2f}")
    print(f"  integers rejected by the blocks: {tot['rej']} ({tot['rej']/tot['visit']:.3f})")
    print(f"  two-end survivors at t=L-s: Z={tot['Z']}, removed by blocks {tot['Zkill']} ({tot['Zkill']/max(1,tot['Z']):.3f})")
    print(f"  costs: visit={tot['visit']} join(pairs)={tot['join']} seg={tot['seg']} seg_oracle={tot['seg_or']}")
    print(f"  ratios: seg/join={tot['seg']/tot['join']:.3f} seg_oracle/join={tot['seg_or']/tot['join']:.3f}")
    print("  share of integers by per-residue compression H/J* bucket (<1.5,<3,<6,<12,>=12):",
          {k: round(v / tot['visit'], 3) for k, v in sorted(comp_hist.items())})


main()
