"""T5: the configurations left open by the advisor's section 8 (both compatible pieces of the 0.13m window narrower
than 0.138 in h): the end starts compatible, at h-distance w1 from entering the free arc, moving towards it.
For the measured K3 ends (m >= 1e5): classify by delta0 and report what the ends of such digits are and which digits
collide (cube in the initial strip = cube position < w1*M/3)."""
import math, collections
from fractions import Fraction as Fr
rows = []
for line in open('K3.out'):
    f = line.split()
    if f[0] != 'R' or f[8] == 'lead0': continue
    side, b, M, x, t, E, kind, pn, po = f[1], int(f[2]), int(f[3]), int(f[4]), int(f[5]), int(f[6]), f[8], int(f[9]), int(f[10])
    m = b - 1
    if m < 1e5: continue
    X = x ** 3
    if side == 'J':
        a0, beta = divmod(m * m - x * x, m); thS = Fr(a0) + Fr(beta, m)
        d0 = float((Fr(-X, m) + Fr(X, m * m) - thS) % 3); v = -9 * t
    else:
        q, s = divmod(x * x, m); thS = Fr(q) + Fr(s, m)
        d0 = float((Fr(X, m * m) - thS) % 3); v = 9 * t
    # distance (in h) until the free arc [1,2] is entered, and whether it is entered at all within h-range 1.17
    if 1 <= d0 <= 2: cls, w1 = 'free', 0.0
    else:
        w1 = ((1 - d0) % 3) if v > 0 else ((d0 - 2) % 3)
        cls = 'toward' if w1 <= 1.17 else 'away'
    rows.append((cls, w1, side, m, M, x, E, kind, pn, po))
c = collections.Counter(r[0] for r in rows)
print("start classes (m >= 1e5):", dict(c))
res = [r for r in rows if r[0] == 'toward' and 0.032 <= r[1] <= 0.138]
print(f"residual configuration (start compatible, 0.032 <= w1 <= 0.138): {len(res)} digit-ends")
mx = max(res, key=lambda r: r[6] / r[3])
print(f"  largest end/m there: {mx[6]/mx[3]:.4f} (w1 = {mx[1]:.3f}; (1+w1)/9 = {(1+mx[1])/9:.4f})")
strip = 0
for r in res:
    cls, w1, side, m, M, x, E, kind, pn, po = r
    # cube position of the colliding pair (step index; high end: |cube digit number|)
    if kind == 'CS': cpos = abs(pn)
    elif kind == 'SC': cpos = abs(po)
    else: cpos = None
    if cpos is not None and cpos < w1 * M / 3: strip += 1
print(f"  ended by a cube digit lying in the initial compatible strip: {strip} of {len(res)}")
ends = sorted(r[6] / r[3] for r in res)
print(f"  end/m: min {ends[0]:.4f} median {ends[len(ends)//2]:.4f} max {ends[-1]:.4f}")
fr = [r for r in rows if r[0] == 'free']
print(f"start in the free arc: {len(fr)}; largest end/m {max(r[6]/r[3] for r in fr):.4f}")
tw = [r for r in rows if r[0] == 'toward']
print(f"start compatible moving toward the free arc (any w1 <= 1.17): {len(tw)}; largest end/m {max(r[6]/r[3] for r in tw):.4f}; ends > m/9 - 0.005m: {sum(1 for r in tw if r[6]/r[3] > 1/9 - 0.005)}")
