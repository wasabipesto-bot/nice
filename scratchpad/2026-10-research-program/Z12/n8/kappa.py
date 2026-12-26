# N8: the per-step coefficient of the adapted tail-law step at b = 2l (exact rational logs via lgamma is enough here):
# kappa_d = F_d * sqrt(c^n / n!), n = n_d = floor(d/6) - ceil(d/100) - 1, F_d = number of frequencies (4^n, or 2^(n+1)).
# Prints, for c = 3 and 5 and both frequency counts, the first d with kappa_d < 1 and the least d0 >= 1152 with
# sum_{d > d0} kappa_d <= 0.005 (tail summed to d = 60000; terms beyond decay superexponentially).
import math
def n_of(d): return d // 6 - (-(-d // 100)) - 1
def logk(d, c, two_pow):
    n = n_of(d)
    if n < 1: return float('inf')
    lf = (2 * n if two_pow == 4 else n + 1) * math.log(2)
    return lf + 0.5 * (n * math.log(c) - math.lgamma(n + 1))
for c in (3, 5):
    for fp in (4, 2):
        first = next(d for d in range(1, 60000) if logk(d, c, fp) < 0)
        tail = [math.exp(min(0.0, logk(d, c, fp))) if logk(d, c, fp) < 50 else float('inf') for d in range(0, 60001)]
        # suffix sums
        suf = [0.0] * 60002
        for d in range(60000, -1, -1): suf[d] = suf[d + 1] + (tail[d] if logk(d, c, fp) < 0 else float('inf'))
        d0 = next(d for d in range(1152, 60000) if suf[d + 1] <= 0.005)
        print(f"c={c} freqs={'4^n' if fp == 4 else '2^(n+1)'}: kappa<1 from d={first} (n={n_of(first)}); "
              f"d0={d0} (n={n_of(d0)}), sum_(d>1152) kappa = {suf[1153]:.3e}")
for d in (1152, 1500, 2000, 2500):
    print(d, n_of(d), f"log2 kappa(c=5,4^n) = {logk(d, 5, 4)/math.log(2):.1f}", f"log2 kappa(c=5,2^(n+1)) = {logk(d, 5, 2)/math.log(2):.1f}")
