"""Part B2 calibration: run the identical statistic of b2_joint.py on i.i.d. uniform digits (same X, same
set of positions, same configurations) to see how many |z| >= 6 events pure noise produces, so that the
real-digit counts can be read against it."""
import os, sys, random, math, itertools
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import b2_joint
from common import *

if __name__ == '__main__':
    for (b, s, T) in [(12, 2, 4), (10, 2, 4), (7, 2, 5)]:
        a, X, G, rows = b2_joint.run(b, s, T)
        real = {j: sum(1 for r in rows if len(r['J']) == j and r['z'] >= 6) for j in (2, 3)}
        Js = [r['J'] for r in rows]
        sims = {2: [], 3: []}
        for rep in range(5):
            rng = random.Random(100 + rep)
            Dd = {q: [rng.randrange(b) for _ in range(X)] for q in G}
            c = {2: 0, 3: 0}
            for J in Js:
                j = len(J); p = b ** (-j)
                cnt = {}
                cols = [Dd[q] for q in J]
                for i in range(X):
                    k = tuple(cc[i] for cc in cols); cnt[k] = cnt.get(k, 0) + 1
                exp = X * p; sd = math.sqrt(X * p * (1 - p))
                vals = list(cnt.values()) + [0] * (b**j - len(cnt))
                if max(abs(v - exp) for v in vals) / sd >= 6:
                    c[j] += 1
            for j in (2, 3):
                sims[j].append(c[j])
        print(f"b={b} s={s} T={T}: #(z>=6) real digits j=2: {real[2]}, j=3: {real[3]};  iid-uniform replicas j=2: {sims[2]}, j=3: {sims[3]}")
        sys.stdout.flush()
