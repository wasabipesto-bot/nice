# Support for Proposition 5(a') (proved layout, K >= 264): for each listed b, every root class, every t, the actual
# difference of the two members (default H) equals the predicted vector exactly. usage: python3 -I provecheck_a.py b ...
import sys as _s, os as _o; _s.path.insert(0, _o.path.dirname(_o.path.abspath(__file__)))
import sys, time
from collections import Counter
from common import interval, hist, roots_of
from verify_a import pair, pval

def mul(p, q):
    r = [0] * (len(p) + len(q) - 1)
    for i, a in enumerate(p):
        for j, c in enumerate(q):
            r[i + j] += a * c
    return r

def predicted(R, Rp):
    k = Counter(x for x in mul(mul(R, R), R) if x); k.subtract(Counter(x for x in mul(mul(Rp, Rp), Rp) if x))
    v = Counter()
    for c, x in k.items():
        if x: v[c] += x; v[0] -= x
    return {a: x for a, x in v.items() if x}

for b in map(int, sys.argv[1:]):
    t0 = time.time(); m = b - 1; K, lo, hi = interval(b); bK = b ** K; A = -(-lo // bK)
    bad = 0; n = 0
    for r in roots_of(b):
        for t in [4, 6, 7] + list(range(9, m + 1)):
            R, Rp, g, H = pair(t); u = (r - A - sum(R)) % m
            hs = []
            for P in (R, Rp):
                x = A * bK + u * b ** H + pval(P, b ** g)
                L, h = hist(x, b); assert L == b and x % m == r and lo <= x < hi
                hs.append(h)
            v = {d: hs[0].get(d, 0) - hs[1].get(d, 0) for d in set(hs[0]) | set(hs[1])}
            v = {d: y for d, y in v.items() if y}
            n += 1
            if v != predicted(R, Rp):
                bad += 1
                if bad < 5: print(f"  MISMATCH b={b} r={r} t={t}", flush=True)
    print(f"b={b} K={K} classes={len(roots_of(b))} pairs={n} mismatches={bad} {time.time() - t0:.0f}s", flush=True)
