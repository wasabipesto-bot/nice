# The lane bound L(k) <= G(k) <= D(n_k) (PROOF Lemma 6.2): computed from O(1) explicit lane extents per k.
# Also checks the hypotheses H1-H3 of Lemmas 5.1-5.3 for that k.
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from c6a_lib import *
from union import W2, W3


def jcanon(k):
    b = 1 << k; mu = 5 if k % 2 else 15
    for j in valid_js(k):
        m = mu << j
        if 216 * m ** 3 >= b and 27 * m ** 3 < 512 * b:
            return j
    return None


def canonical(k):
    j = jcanon(k)
    return None if j is None else setup(k, j, a_num=16, c_num=28, den=360)


def modp_pieces(lo, hi, p):
    """Lifted integer interval [lo, hi] (hi - lo + 1 <= p) -> pieces in [0, p-1]."""
    assert hi - lo + 1 <= p
    q = lo // p
    a, b_ = lo - q * p, hi - q * p
    if b_ < p:
        return [(a, b_)]
    return [(a, p - 1), (0, b_ - p)]


def inter(I, J):
    return max(0, min(I[1], J[1]) - max(I[0], J[0]) + 1)


def lanes_cube(P, w3=W3):
    """For each third: per lane (number of used rows, lifted extent lo, hi); the theta range; checks H1.
    O(q |X|) operations (no loop over all m rows)."""
    p, s, m = P['p'], P['s'], P['m']
    v0, v2, V, delta = P['v0'], P['v2'], P['V'], P['delta']
    e0 = s + 6 * V + delta; e2 = s - 6 * V + delta; e1 = s + delta
    assert 12 * v0 == p + e0 and 12 * v2 == p + e2 and 6 * (v0 + v2) == p + e1
    assert e0 % 2 == 1                       # consecutive third-0 tops have opposite parity
    # H1a: in-lane separations >= s (third 0: each 12-step >= s; then same-parity tops differ by >= 2s)
    assert e0 + 66 >= s and e2 + 66 >= s and e1 + 30 >= s
    w1 = p - v0 - v2
    out = []
    for a_ in range(3):
        X = excluded_rows(P, 3, a_, w3)
        q = 6 if a_ == 1 else 12
        lanes = []
        usedrows_min, usedrows_max = None, None
        for rho in range(q):
            first = rho
            while first < m and first in X: first += q
            if first >= m: continue
            last = rho + ((m - 1 - rho) // q) * q
            while last in X: last -= q
            nrows = (last - first) // q + 1 - sum(1 for x in X if x % q == rho and first < x < last)
            def ell(r):
                t = (r - rho) // q
                C2 = r * (r - 1) // 2
                if a_ == 0: return P['a'] + rho * v0 + t * e0 + C2
                if a_ == 2: return P['c'] + rho * v2 + t * e2 + C2
                return P['d'] + rho * w1 - t * e1 - 2 * C2
            for r in (first, last):          # Lemma 4.1 consistency
                u, v, w0, lam = third_consts(P, a_)
                phi = r * v + (r * (r - 1) // 2) * u + (v + r * u) // p
                assert (w0 + phi - ell(r)) % p == 0
            if a_ == 0: lo, hi = ell(first) - 2 * (s - 1), ell(last)
            elif a_ == 2: lo, hi = ell(first), ell(last) + s - 1
            else: lo, hi = ell(last), ell(first) + s - 1
            if a_ == 0:
                assert lo // p == hi // p        # H1b: no wrap (parity of the lifted value is the parity of Y)
            lanes.append((nrows, lo, hi))
            usedrows_min = first if usedrows_min is None else min(usedrows_min, first)
            usedrows_max = last if usedrows_max is None else max(usedrows_max, last)
        # theta range (Lemma 5.2): thirds 0, 2: theta = p - v - r; third 1: theta = p - v1c + 2r - 1
        u, v, w0, lam = third_consts(P, a_)
        if a_ == 1:
            assert v - 2 * (m - 1) >= 2
            th = (p - v + 2 * usedrows_min - 1, p - v + 2 * usedrows_max - 1)
        else:
            assert 1 + v + m < p
            th = (p - v - usedrows_max, p - v - usedrows_min)
        out.append(dict(lanes=lanes, theta=th, nrows=sum(l[0] for l in lanes)))
    return out


def lane_bound(P, w2=W2, w3=W3):
    p, s, m, b = P['p'], P['s'], P['m'], P['b']
    T = lanes_cube(P, w3)
    # H1c: lanes of one third pairwise disjoint mod p
    cube_ext = []   # (third, piece in [0, p]) after the carry enlargement (+1 at the top)
    for a_, th in enumerate(T):
        pcs = []
        for nr, lo, hi in th['lanes']:
            assert hi - lo + 1 < p
            pcs.extend(modp_pieces(lo, hi, p))
        pcs.sort()
        for x, y in zip(pcs, pcs[1:]):
            assert x[1] < y[0], "lanes of a third overlap"
        for lo, hi in pcs:
            cube_ext.append((a_, (lo, hi + 1)))
    # square lanes (Lemma 4.3) in digit space, enlarged by one at the top
    from union2 import square_lanes, lane_ranges_mod_p
    sq = square_lanes(P, w2)
    rngs = []
    NS = 0
    sq_ext = []
    for idx, ln in enumerate(sq):
        h_, Y, n, holes = ln
        assert n * m < p
        rr = lane_ranges_mod_p(p, m, ln)
        rngs.extend((lo, hi, idx) for lo, hi in rr)
        NS += n * (m - len(holes))
        for lo, hi in rr:
            sq_ext.append((lo, hi + 1))
    rngs.sort()
    # H2: different lanes are >= 2 apart (circularly), so their digit sets are disjoint
    for x, y in zip(rngs, rngs[1:] + [(rngs[0][0] + p, rngs[0][1] + p, rngs[0][2])]):
        if x[2] != y[2]:
            assert x[1] + 1 < y[0], "square lanes overlap or touch"
        else:
            assert x[1] < y[0]
    NS -= 6          # at most one X1 = 0 position per lane of the lower half is not used (conservative)
    NC = sum(th['nrows'] * s for th in T)
    Theta = sum(max(0, th['theta'][1] - th['theta'][0] - 1) for th in T)
    ov_sq = sum(inter(I, J) for _, I in cube_ext for J in sq_ext)
    ov_cc = 0
    for i in range(len(cube_ext)):
        for j in range(i + 1, len(cube_ext)):
            if cube_ext[i][0] != cube_ext[j][0]:
                ov_cc += inter(cube_ext[i][1], cube_ext[j][1])
    L = NS + NC - Theta - ov_sq - ov_cc
    return dict(L=L, NS=NS, NC=NC, Theta=Theta, ov_sq=ov_sq, ov_cc=ov_cc)


if __name__ == "__main__":
    k0, k1 = int(sys.argv[1]), int(sys.argv[2])
    for k in range(k0, k1 + 1):
        if k % 4 == 0: continue
        P = canonical(k)
        if P is None:
            print(f"k={k}: no canonical j"); continue
        try:
            r = lane_bound(P)
        except AssertionError as e:
            print(f"k={k} j={P['j']} m={P['m']} s={P['s']}: hypothesis fails ({e})"); continue
        b = P['b']
        print(f"k={k} j={P['j']} m={P['m']} s={P['s']} L/b={r['L']/b:.6f} (L >= 3b/4: {4*r['L'] >= 3*b}) "
              f"NS/b={r['NS']/b:.4f} NC/b={r['NC']/b:.4f} ovsq/b={r['ov_sq']/b:.4f} ovcc/b={r['ov_cc']/b:.5f} Theta={r['Theta']}",
              flush=True)
