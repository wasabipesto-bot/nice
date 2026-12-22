"""Random blocks at larger bases: the collinearity lemma at the edge of its condition, and just past it.
Usage: python3 -I t2_random.py b p q nblocks seed"""
import os, sys, random
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from common import root_range
from t1_collinear import block
b, p, q, nb, seed = map(int, sys.argv[1:6])
random.seed(seed)
lo, hi = root_range(b)
for scale, label in ((1.0, 'T at the area condition'), (3.0, 'T three times past it')):
    stats = dict(blocks=0, noncol=0, mism=0, te_fail=0, unc=0, maxpts=0)
    for _ in range(nb):
        a = random.randrange(lo, hi - 10**6)
        # largest T with (T-1)*E_cube < 1, E_cube ~ 3a(T-1)^2 / b^q  =>  T-1 ~ (b^q/(3a))^(1/3)
        t = int((b ** q / (3 * a)) ** (1 / 3))
        while t > 1 and (t) * (3 * a * t * t + t ** 3) >= b ** q:
            t -= 1
        T = max(2, int((t + 1) * scale))
        stats['blocks'] += 1
        for (D, e) in ((b ** p, 2), (b ** q, 3)):
            col, npts, m, runs, un, te = block(a, T, D, e)
            if e == 3:
                stats['noncol'] += not col; stats['mism'] += m; stats['te_fail'] += not te
                stats['unc'] += un > 0; stats['maxpts'] = max(stats['maxpts'], npts)
    print(f"b={b} p={p} q={q} {label}: {stats}")
