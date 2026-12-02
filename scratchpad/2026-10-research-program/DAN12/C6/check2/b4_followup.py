"""B4 follow-up: the b=37 seed-2 run sat 2.8 se below the Bonferroni bound. Re-run that a with 40,000 samples,
and per position report the digit-value frequency of the most common value (vs 1/b) to locate any bias."""
import os, sys, random, math
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import b4_distinct as B
from common import *
for (b, seed) in [(37, 2), (37, 1), (23, 1)]:
    r = B.run(b, 40000, seed)
    print(f"b={b} seed={seed} a={r['a']} g={r['g']} meanD_G={r['meanDG']:.3f}±{r['seDG']:.3f} LB={r['LB']:.3f} indep={r['indep']:.3f} z_LB={r['z']:.1f} z_ind={r['z_ind']:.1f}")
    # per-position max frequency, exhaustive-free: sample
    rng = random.Random(99); L, t, lo, hi = B.I_bounds(b); s = r['s']; a = r['a']
    xlo = -((a - lo) // b**s); xhi = (hi - 1 - a) // b**s
    from collections import Counter
    cnt = {}
    N = 20000
    for _ in range(N):
        n = rng.randint(xlo, xhi) * b**s + a
        for e, top in ((2, 2*L-2), (3, 3*L-3)):
            m = n**e
            for i in range(s+1, top+1):
                cnt.setdefault((e, i), Counter())[digit(m, i, b)] += 1
    worst = sorted(((max(c.values())/N*b, k) for k, c in cnt.items()), reverse=True)[:6]
    print("   most-skewed positions (max freq * b, (e,t)):", [(round(w,2), k) for w,k in worst], " top square pos", 2*L-2, "top cube pos", 3*L-3)
