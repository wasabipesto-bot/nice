"""Orthogonal Vectors encoded through clause 2 (forced digits) of JoinPasses, found by SEARCH, checked exactly.

For a base b and a dimension d: marker digits a_1..a_d, two disjoint zones Z_D, Z_E without markers.
For every u in {0,1}^d a prefix x_u with D(x_u) duplicate-free, inside Z_D + markers, containing a_j iff u_j = 1;
for every v a suffix y_v with E(y_v) duplicate-free, inside Z_E + markers, containing a_j iff v_j = 1;
x = r1, y = r2 mod b-1 with r1 + r2 in R_b; x in the length interval.
Then for ALL 4^d pairs the three clauses are evaluated with the pinned definitions.
The search (depth first, random order) is NOT a proof that such entries exist in every base: it is the test.
Usage: python3 -I exp_ov.py b d seed
"""
import os
import sys
from itertools import product
from random import Random
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import pinned as P
from exp_rect import length_interval

sys.setrecursionlimit(10000)


def find_y(b, s, zone, need, r2, rng, restarts=4000):
    allowed = zone | need
    def rec(i, ylow, used):
        if i == s:
            return ylow if (ylow % (b - 1) == r2 and need <= used) else None
        if len(need - used) > 2 * (s - i):
            return None
        order = list(range(b)); rng.shuffle(order)
        for t in order[: 6 if i < s - 2 else b]:
            y = ylow + t * b ** i
            sg = P.dig(b, y * y, i); kp = P.dig(b, y ** 3, i)
            if sg == kp or sg not in allowed or kp not in allowed or sg in used or kp in used:
                continue
            r = rec(i + 1, y, used | {sg, kp})
            if r is not None:
                return r
        return None
    for _ in range(restarts):
        y = rec(0, 0, frozenset())
        if y is not None:
            return y
    return None


def find_x(b, L, s, zone, need, r1, xlo, xhi, rng, restarts=4000):
    ell = L - s; B = b ** s
    allowed = zone | need
    def tops(lo, hi):
        return (P.common_top(b, (lo * B) ** 2, (hi * B + B - 1) ** 2, s)
                + P.common_top(b, (lo * B) ** 3, (hi * B + B - 1) ** 3, s))
    def rec(k, p):
        if k == ell:
            if p % (b - 1) != r1 or not (xlo <= p <= xhi):
                return None
            f = tops(p, p)
            return p if (len(set(f)) == len(f) and set(f) <= allowed and need <= set(f)) else None
        order = list(range(b)); rng.shuffle(order)
        tried = 0
        for t in order:
            q = p * b + t
            if k == 0 and t == 0:
                continue
            lo = q * b ** (ell - k - 1); hi = (q + 1) * b ** (ell - k - 1) - 1
            lo2, hi2 = max(lo, xlo), min(hi, xhi)
            if lo2 > hi2:
                continue
            f = tops(lo2, hi2)
            if len(set(f)) != len(f) or not set(f) <= allowed:
                continue
            tried += 1
            r = rec(k + 1, q)
            if r is not None:
                return r
            if tried >= 6 and k < ell - 2:
                return None
        return None
    for _ in range(restarts):
        x = rec(0, 0)
        if x is not None:
            return x
    return None


def main():
    b, d, seed = (int(a) for a in sys.argv[1:4])
    rng = Random(seed)
    L = P.root_len(b); s = L // 2; B = b ** s
    nlo, nhi = length_interval(b)
    xlo = max(-(-nlo // B), b ** (L - s - 1)); xhi = (nhi - 1) // B - 1
    R = [r for r in range(b - 1) if (r * r + r ** 3 - b * (b - 1) // 2) % (b - 1) == 0]
    alphabet = list(range(b)); rng.shuffle(alphabet)
    markers = alphabet[:d]
    rest = alphabet[d:]
    ZD = frozenset(rest[: len(rest) // 2]); ZE = frozenset(rest[len(rest) // 2:])
    r1 = rng.randrange(b - 1); r2 = (R[0] - r1) % (b - 1)
    vecs = list(product((0, 1), repeat=d))
    X, Y = {}, {}
    for u in vecs:
        need = frozenset(a for a, bit in zip(markers, u) if bit)
        X[u] = find_x(b, L, s, ZD, need, r1, xlo, xhi, rng)
        Y[u] = find_y(b, s, ZE, need, r2, rng)
        if X[u] is None or Y[u] is None:
            print(f"b={b} d={d}: search failed for {u} (x found: {X[u] is not None}, y found: {Y[u] is not None})")
            return
    assert P.join_input(b, list(X.values()), list(Y.values()))
    orth = enc_ok = win = passes = bad = 0
    for u in vecs:
        for v in vecs:
            o = all(not (p and q) for p, q in zip(u, v))
            c1, c2, c3 = P.clauses(b, X[u], Y[v])
            jp = P.join_passes(b, X[u], Y[v])
            assert jp == (c1 and c2 and c3)
            if (c1 and c2) != o:
                bad += 1
            orth += o
            enc_ok += (c1 and c2 and o)
            win += (o and c1 and c2 and c3)
            passes += jp
    print(f"b={b} L={L} s={s} d={d} vectors={len(vecs)} pairs={len(vecs)**2} orthogonal={orth} "
          f"clauses1and2_iff_orthogonal_violations={bad} orthogonal_with_clauses1and2={enc_ok} "
          f"orthogonal_passing_window={win} JoinPasses_total={passes}", flush=True)


if __name__ == "__main__":
    main()
