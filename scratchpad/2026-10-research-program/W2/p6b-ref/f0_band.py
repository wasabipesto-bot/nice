# Which bases in [lo, hi] fail the F0 check of the hybrid layout (re-implemented from W2/p6b/hybrid.py lines 63-79)?
# One class per base (the first root), t = 6, 9, 12, 30. usage: python3 -I f0_band.py DIR lo hi
import sys
sys.path.insert(0, sys.argv[1])
from roots import hist, polyval, diff, family
lo, hi = int(sys.argv[2]), int(sys.argv[3])
fails = []
for b in range(lo, hi + 1):
    if b % 5 == 1 or b % 4 == 3: continue
    m = b - 1; K = (b - 2) // 5
    roots = [r for r in range(m) if (r * r * (r + 1) - b * (b - 1) // 2) % m == 0]
    if not roots: continue
    A = 1
    while hist(A * b ** K, b)[0] != b: A += 1
    r = roots[0]; bad = []
    for t in (6, 9, 12, 30):
        R, Rp, c = family(t); Hf = 4 * (3 * (len(Rp) - 1) + 1); u = (r - A - sum(R)) % m
        v = diff(hist(A * b ** K + u * b ** Hf + polyval(R, b ** 4), b)[1], hist(A * b ** K + u * b ** Hf + polyval(Rp, b ** 4), b)[1])
        pred = {t: 1, 0: 1, c: -2} if 2 * c == t else {t: 1, 0: 1, c: -1, t - c: -1}
        if v != pred: bad.append(t)
    if bad: fails.append((b, K, bad))
print(f"range {lo}-{hi}: F0-route failures (first class, t in 6,9,12,30): {len(fails)}")
print("bases:", [f[0] for f in fails])
print("K values:", sorted(set(f[1] for f in fails)))
