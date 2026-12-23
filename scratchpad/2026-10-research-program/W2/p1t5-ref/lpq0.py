# lpq0.py (referee): Theorem F's last step redone with the four-cap family bound (exact LP, pairs.F_lp without the
# min(., 0)). The LP value V(q) = min{v.m : m >= 0, q - E <= sum m <= q, the four Lemma-8 caps <= (q+1)/2} is a convex
# function of q (parametric right-hand side), so if V(Q+1) >= V(Q) it is nondecreasing on [Q, oo). For each odd i the
# script finds the least Q such that, for every type and class (w, y): both families' V are nondecreasing at Q and the
# pair sum (with min(V, 0) for special r0 with x = y) is >= 0 at Q. That Q is then a valid threshold for every q >= Q.
import sys
sys.path.insert(0, '.')
from fractions import Fraction as Fr
import pairs

def ok_class(i, d, w, y, Q):
    tot = Fr(0)
    for x in (0, 1):
        a, b = pairs.F_lp_raw(i, d, w, x, y, Q), pairs.F_lp_raw(i, d, w, x, y, Q + 1)
        if b < a:
            return False
        tot += min(a, Fr(0)) if (d == 1 and x == y) else a
    return tot >= 0

def ok(i, Q):
    if 2 * i >= Q: return False
    types = [1] + list(range(2, 2 * i)) + ['inf']
    return all(ok_class(i, d, w, y, Q) for d in types for w in range(0, 2 * i - 3) for y in (0, 1))

def ok_withfail(i, Q):
    bad = []
    types = [1] + list(range(2, 2 * i)) + ['inf']
    for d in types:
        for w in range(0, 2 * i - 3):
            for y in (0, 1):
                if not ok_class(i, d, w, y, Q): bad.append((d, w, y))
    return bad

if __name__ == '__main__':
    for i in map(int, sys.argv[1:]):
        lo, hi = 2 * i + 1, 12 * i * i - 10 * i + 1
        assert ok(i, hi), ('not ok at q0', i)
        while lo < hi:
            m = (lo + hi) // 2
            if ok(i, m): hi = m
            else: lo = m + 1
        print(f"i={i}: four-cap LP threshold Q = {lo} (one-cap q0 = {12*i*i-10*i+1}); classes failing at Q-1: {ok_withfail(i, lo - 1)[:12]}", flush=True)
