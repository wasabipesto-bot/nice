"""Referee tl2q-ref, second round: spot-check of the revised TL-2Q tables from the raw count files
(W3/tl2q/tl_*.txt, big_*.txt, W3/pt2-ref/d4_*.txt: their counts, my arithmetic), the step bound N <= 24 ln d + 13,
and an own enumeration of pair-collision probabilities (Lemma Z) at small (b, k)."""
import glob, math, re, sys
from fractions import Fraction as F
W3 = sys.argv[1]
def M(b, k):
    n = 1
    for i in range(2 * k): n *= (b - i)
    return F(n, b ** k)
data = {}
def load(path):
    b = int(re.search(r'b=(\d+)', open(path).readline()).group(1))
    T = {}
    for line in open(path):
        p = line.split()
        if p and p[0] == 'T': T[int(p[1])] = sum(map(int, p[2:]))
    if b not in data or max(T) > max(data[b]): data[b] = T
for f in glob.glob(W3 + '/tl2q/tl_*.txt') + glob.glob(W3 + '/tl2q/big_*.txt') + glob.glob(W3 + '/pt2-ref/d4_*.txt'):
    load(f)
rows = []
for b in sorted(data):
    T = data[b]; K = max(T)
    c = T[K] / M(b, K); base = F(b - 4, b - 1)
    dev = max(float(b * abs(T[k] / M(b, k) - base)) for k in T)
    P = b - 4
    for i in range(1, K): P *= (b - 2 * i)
    rows.append((b, K, float(c), float(b * (1 - c)), float(b * (c / base - 1)), dev, float(P / M(b, K))))
    print(f"b={b} K={K} c={float(c):.5f} theta={float(b*(1-c)):.2f} eps*b={float(b*(c/base-1)):+.2f} maxdev={dev:.3f} T1P/M={float(P/M(b,K)):.3g}")
def rng(lo, hi, i): v = [r[i] for r in rows if lo <= r[0] <= hi]; return (min(v), max(v), len(v))
print("theta 22..1006", rng(22, 1006, 3), "theta 26..1006", rng(26, 1006, 3))
print("maxdev 26..1006", rng(26, 1006, 5), "86..1006", rng(86, 1006, 5), "274..1006", rng(274, 1006, 5), "14..1006", rng(14, 1006, 5))
print("q=1 mod 4 with eps<0 (b>=26):", [r[0] for r in rows if r[0] >= 26 and (r[0]//2) % 4 == 1 and r[4] < 0])
print("q=3 mod 4 with eps>0 (b>=86):", [r[0] for r in rows if r[0] >= 86 and (r[0]//2) % 4 == 3 and r[4] > 0])
print("bases with depth>=4:", len([r for r in rows if r[1] >= 4]), "of which b>=22:", len([r for r in rows if r[1] >= 4 and r[0] >= 22]),
      "; depth 3:", [r[0] for r in rows if r[1] == 3])
# step bound
worst = 0
for T0 in range(12, 60):
    for d0 in range(T0 + 1, 20001):
        d, n = d0, 0
        while d > T0:
            nd = d - (d // 6) // 2
            d, n = (T0 if nd < T0 else nd), n + 1
        worst = max(worst, n - (24 * math.log(d0) + 13))
print("max over 12<=T<60, d<=20000 of N - (24 ln d + 13):", round(worst, 2))
# own enumeration of pair collisions
for b, k in ((10, 3), (14, 3), (22, 2)):
    best = 0
    L = 2 * k; cnt = {}
    for N in range(b ** k):
        s, c = N * N, N ** 3
        let = [(s // b ** i) % b for i in range(k)] + [(c // b ** i) % b for i in range(k)]
        for x in range(L):
            for y in range(x + 1, L):
                if let[x] == let[y]: cnt[(x, y)] = cnt.get((x, y), 0) + 1
    mx = max(cnt.values()) * b / b ** k
    print(f"pairs b={b} k={k}: max Pr*b = {mx:.4f} at {max(cnt, key=cnt.get)}")
