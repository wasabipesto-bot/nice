"""Referee A, pr360: the controls of check.py re-done with own code (exact rationals).

The notes report: 30 shared-endpoint cases and 30 non-strict controls; 355 sampled curved portions, 95 with
only a fast boundary, 119 with only a slow boundary, 5 at the split; 2,048 masks with loss <= 2 #D.
Sampling as the notes describe it: rational t = j/m in [1/2, 199/200), a portion starting at t that is a genuine
boundary (fast coordinate integral or slow coordinate integral) in a whole fast unit of its piece, of fast
length d(a(t)) inside the fast unit and inside one slow unit (compared through p-th powers, exact).
Also: the pieces' exact slow-length margin a d(a) - 1/2 at the extreme slopes, and the threshold 7200 of the
proof of slow_width.
"""
from fractions import Fraction as Q
from itertools import combinations
from math import floor, ceil

def d(a):
    return Q(3, 10) * (1 + 1 / a) + Q(1, 100)

def sample(b, m):
    out = []
    j = ceil(Q(m, 2))
    while Q(j, m) < Q(199, 200):
        t = Q(j, m); j += 1
        left = t < Q(2, 3)
        p = 2 if left else 3           # fast power
        a = Q(3, 2) * t if left else 2 / (3 * t)
        lo, hi = (Q(1, 4), Q(4, 9)) if left else (Q(8, 27), Q(199, 200) ** 3)
        fa, sl = b * t ** p, b * t ** (5 - p)
        k, l = floor(fa), floor(sl)
        if not (b * lo <= k and k + 1 <= b * hi):   # whole fast unit of the piece
            continue
        if fa != k and sl != l:                      # genuine boundary
            continue
        g = fa + d(a)                                # fast end
        if g > k + 1:
            continue
        # slow end S(g) = b (g/b)^((5-p)/p); S(g) <= l + 1  <=>  b^p (g/b)^(5-p) <= (l+1)^p
        if b ** p * (g / b) ** (5 - p) > (l + 1) ** p:
            continue
        sq, cb = (k, l) if left else (l, k)
        out.append(dict(left=left, sq=sq, cb=cb, fast=(fa == k), slow=(sl == l), split=(t == Q(2, 3))))
    return out

def main():
    # 30 shared endpoints: spans [k+1/5, k+1) and [k+1, k+8/5): both wider than 1/2, digits k and k+1
    ok = all(floor(Q(k + 1)) == floor(Q(k) + Q(1, 5)) + 1 for k in range(30))
    # 30 non-strict controls: [k, k+1/2] and [k+1/2, k+1] both of width exactly 1/2, the same digit k
    bad = all(floor(Q(k)) == floor(Q(k) + Q(1, 2)) == k for k in range(30))
    print("shared endpoints distinct digits:", ok, "; weak-width halves share a digit:", bad)
    tot = fo = so = sp = masks = 0
    for b, m in ((10800, 180), (14400, 120), (27000, 300), (43200, 360),
                 (64000, 400), (108000, 600), (216000, 600), (1000000, 1000)):
        rows = sample(b, m)
        tot += len(rows); sp += sum(r["split"] for r in rows)
        fo += sum(r["fast"] and not r["slow"] for r in rows)
        so += sum(r["slow"] and not r["fast"] for r in rows)
        sqs = [r["sq"] for r in rows]; cbs = [r["cb"] for r in rows]
        assert len(set(sqs)) == len(sqs) and len(set(cbs)) == len(cbs)
        assert all(r["cb"] < r["sq"] < b for r in rows)
        # own masks: all subsets of 8 letters chosen as every k-th letter of the sorted union
        letters = sorted(set(sqs) | set(cbs))
        step = max(1, len(letters) // 8)
        pick = letters[::step][:8]
        for s in range(1 << len(pick)):
            D = {pick[i] for i in range(len(pick)) if s >> i & 1}
            lost = sum(1 for r in rows if r["sq"] in D or r["cb"] in D)
            assert lost <= 2 * len(D)
            masks += 1
        print(" b=%d m=%d rows=%d" % (b, m, len(rows)))
    print("total", tot, "fast-only", fo, "slow-only", so, "split", sp, "masks", masks)
    # margins
    for a in (Q(2, 3), Q(400, 597), Q(3, 4), Q(1)):
        print("a=%s  a*d(a)=%s  margin over 1/2 = %s" % (a, a * d(a), a * d(a) - Q(1, 2)))
    bstar = 48 / (Q(2, 3) * d(Q(2, 3)) - Q(1, 2))
    print("proof of slow_width needs 48/b < a d(a) - 1/2 at a = 2/3: b >", bstar)
    print("slow_width margin at b = 10000, a = 2/3:", Q(2, 3) * d(Q(2, 3)) - Q(48, 10000) - Q(1, 2))
    # abstract Model instance for the mutant 10000 -> 1000: a = F = 2/3, Y(t) = (2/3 - 16/1000) t
    eps = Q(16, 1000); a = Q(2, 3); Ys = a - eps
    print("mutant b=1000: Y(d) - Y(0) =", Ys * d(a), "<= 1/2:", Ys * d(a) <= Q(1, 2))
    # split constants
    print("left: height(b u) = b/8, gap b u - b u^(3/2) =", Q(1, 4) - Q(1, 8), "* b")
    v = Q(199, 200)
    print("right: b (v^2 - v^3) =", v ** 2 - v ** 3, "* b = b (199/200)^2/200:", v ** 2 - v ** 3 == v ** 2 / 200,
          "; >= 1 from b >=", 1 / (v ** 2 - v ** 3))
    thr = (700 * (10000 ** 2) ** 4) ** 2
    print("threshold =", thr, "= 4.9e69:", thr == 49 * 10 ** 68)
    print("clean: 615/1000 - 2*3/10 =", Q(615, 1000) - 2 * Q(3, 10))

main()
