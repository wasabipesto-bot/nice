# N8 referee: sizes of Lemma N8.3 / Theorem N8, recomputed independently.
# kappa_i = 4^n * (c^n / n!)^(1/2), n = n(i) = min(floor(i/6) - ceil(i/100) - 1, N), N = floor(log2(b)/2).
# Exact integers for n!, logs via math.log2 of exact integers (error < 1e-12 in log2).
import math, sys
from fractions import Fraction

def n_unc(i): return i // 6 - (-(-i // 100)) - 1

def log2_kappa(n, c):
    # log2(4^n) + (n*log2 c - log2 n!)/2
    return 2 * n + 0.5 * (n * math.log2(c) - LOG2FACT[n])

NMAX = 20000
LOG2FACT = [0.0] * (NMAX + 1)
f = 1
for k in range(1, NMAX + 1):
    f *= k
    LOG2FACT[k] = math.log2(f) if k < 1000 else LOG2FACT[k - 1] + math.log2(k)

# 1. j = i - n(i) >= 968 for i >= 1153 (uncapped; capping only lowers n, raising j)
bad = [i for i in range(1153, 130000) if i - n_unc(i) < 968]
print("j>=968 fails at:", bad[:5], "min j:", min(i - n_unc(i) for i in range(1153, 130000)),
      "at i =", min(range(1153, 130000), key=lambda i: i - n_unc(i)))
# n(i) - n(i-1) range and k' >= k(i-1)
diffs = {n_unc(i) - n_unc(i - 1) for i in range(1153, 130000)}
print("n(i)-n(i-1) takes values", sorted(diffs))

# 2. first i with kappa_i < 1 (uncapped), per constant c
for c in (2, 3, 4, 4.19, 5):
    first = next(i for i in range(7, 130000) if n_unc(i) >= 1 and log2_kappa(n_unc(i), c) < 0)
    print(f"c={c}: kappa_i < 1 from i={first} (n={n_unc(first)}); log2 kappa_1153 = {log2_kappa(n_unc(1153), c):.2f}")

# 3. sum over 1153 <= i < cap of kappa_i, for b = 2^8192 (N = 4096) and a larger b (N = 6000); then capped part
for N in (4096, 6000):
    for c in (2, 3, 5):
        s = 0.0; i = 1153; last = None
        while n_unc(i) < N:
            lk = log2_kappa(n_unc(i), c)
            s += 2.0 ** lk if lk > -1000 else 0.0
            i += 1
        icap = i
        lkN = log2_kappa(N, c)
        # capped range: at most b/8 steps, log2(b/8) < 2N + 2 - 3
        capped_log2 = lkN + (2 * N - 1)
        print(f"N={N} c={c}: cap starts at i={icap}; sum_(1153<=i<cap) kappa = {s:.4e}; "
              f"log2 kappa_cap = {lkN:.1f}; log2(capped total bound) = {capped_log2:.1f}")

# 4. the capped bound of the report, 2^(4.79N + 1 - N/2*log2(N/e)), at N = 4096, and exact log2 of 4^N (3^N/N!)^(1/2) * 2^(2N+1)
N = 4096
print("report form at N=4096:", 4.79 * N + 1 - N / 2 * math.log2(N / math.e),
      " exact:", log2_kappa(N, 3) + 2 * N + 1)

# 5. room in the residue constant: the best constant is c = 2 (b/H + 3)/(b/2 + 1) * H/2 <= 2(1 + 3 b^(-1/2)); largest c with
#    kappa_1153 <= 1e-12-ish and the sum still small
for c in (3.5, 4.0, 4.2, 4.3):
    s = sum(2.0 ** log2_kappa(n_unc(i), c) for i in range(1153, 30000))
    print(f"c={c}: sum_(1153<=i<30000) kappa = {s:.3e}")

# 6. E1 sums: log2 of 16^i*32*l^(-(k+1)/4) and 16^i*64*b^(-m/32), l >= 2^8191, b >= 2^8192, k = m - n(i), m = floor(i/6)
worst1 = max(4 * i + 5 - 8191 * ((i // 6 - n_unc(i)) + 1) / 4 for i in range(1152, 130000))
worst2 = max(4 * i + 6 - 8192 * (i // 6) / 32 for i in range(1152, 130000))
print(f"max log2 E1 terms over i>=1152: ell-part {worst1:.0f}, b-part {worst2:.0f}")
