# Probe the class (b, r) that Part B could not certify ("gcd 2*m after 8"): is there a congruence mod p on it?
# usage: python3 -I probe364.py b r NMEM SEED p [p ...]
# Draws NMEM members uniformly from the class (own interval, own digits), forms the differences h(n_i) - h(n_0) on
# labels 1..m and computes their rank over F_p for each p; for m odd Lambda_triv mod 2 has rank m, so rank m - 1 over
# F_2 means a mod-2 congruence on the class. Prints a kernel vector w (a weighting with sum_d w(d) h_d(n) constant mod
# p on the drawn members) when the rank is deficient.
import sys as _s, os as _o; _s.path.insert(0, _o.path.dirname(_o.path.abspath(__file__)))
import sys, random, time
from common import interval, hist

b, r, N, seed = map(int, sys.argv[1:5]); ps = list(map(int, sys.argv[5:]))
m = b - 1; K, lo, hi = interval(b); rng = random.Random(seed)
nmin = lo + ((r - lo) % m); cnt = (hi - 1 - nmin) // m + 1
print(f"b={b} r={r} K={K} class size {cnt}", flush=True)
H = []
t0 = time.time()
for i in range(N):
    n = nmin + m * rng.randrange(cnt)
    L, h = hist(n, b); assert L == b and n % m == r
    H.append(h)
rows = [[h.get(d, 0) - H[0].get(d, 0) for d in range(1, m + 1)] for h in H[1:]]
print(f"histograms {time.time() - t0:.1f}s", flush=True)

def rank_kernel(rows, p):
    A = [[x % p for x in row] for row in rows]
    piv_cols, R = [], []
    for row in A:
        row = row[:]
        for (c, prow) in zip(piv_cols, R):
            if row[c]:
                f = row[c]
                row = [(x - f * y) % p for x, y in zip(row, prow)]
        nz = next((c for c in range(m) if row[c]), None)
        if nz is None: continue
        inv = pow(row[nz], p - 2, p); row = [x * inv % p for x in row]
        # reduce existing rows at nz
        R = [[(x - pr[nz] * y) % p for x, y in zip(pr, row)] if pr[nz] else pr for pr in R]
        piv_cols.append(nz); R.append(row)
    free = [c for c in range(m) if c not in set(piv_cols)]
    kern = []
    for f in free:
        w = [0] * m; w[f] = 1
        for c, prow in zip(piv_cols, R):
            w[c] = (-prow[f]) % p
        kern.append(w)
    return len(piv_cols), kern

for p in ps:
    rk, kern = rank_kernel(rows, p)
    print(f"p={p}: rank {rk} of m={m}; kernel dimension {len(kern)}", flush=True)
    for w in kern[:3]:
        lab = {d + 1: x for d, x in enumerate(w) if x}
        print(f"  kernel weighting (labels 1..m; w(0)=0): {lab}", flush=True)
