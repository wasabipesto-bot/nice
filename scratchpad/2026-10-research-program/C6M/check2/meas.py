# C6M check2: measured character sums against the bounds used (Lemma 6.1: incomplete Gauss sums over R against
# sqrt(p)(|R|/p + lambda_p); Lemma 5.4: sums over the conics Q_ij against 4 sqrt p), at the real parameters.
# usage: python3 meas.py k nfreq
import sys, os, math, cmath, random
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from mine import par

k, nf = int(sys.argv[1]), int(sys.argv[2])
P = par(k); p, h, d, E, M, K = (P[x] for x in 'p h d E M K'.split())
random.seed(k)
i2 = pow(2, -1, p)
a = {1: i2, 2: p - 1, 3: i2}
x0 = {1: (3 * h - i2) % p, 2: (-(M + 1) * i2) % p, 3: (-E - 3 * d - i2) % p}   # X_i(r) = r + x0_i
lam = sum(1 / math.sin(math.pi * t / p) for t in range(1, p)) / p
nR = E - 11
tw = [cmath.exp(2j * math.pi * t / p) for t in range(p)]
# Lemma 6.1 inner sums
worst6 = 0
for i in (1, 2, 3):
    ys = [(K + a[i] * (r + x0[i]) ** 2) % p for r in range(nR)]
    for _ in range(nf):
        eta = random.randrange(1, p)
        s = abs(sum(tw[eta * y % p] for y in ys))
        worst6 = max(worst6, s / (math.sqrt(p) * (nR / p + lam)))
print(f'k = {k}: Lemma 6.1 inner sums |sum_(r in R) e(eta y_i(r)/p)| / (sqrt p (|R|/p + lambda)), {nf} random eta per string: max {worst6:.4f}')
# conic sums
sq = {}
for x in range(p):
    sq.setdefault(x * x % p, []).append(x)
worstQ = 0
for i in (1, 2, 3):
    for j in (1, 2, 3):
        iaj = pow(a[j], -1, p)
        pts = [(U, V) for U in range(p) for V in sq.get((1 + a[i] * U * U) * iaj % p, [])]
        for t in range(nf):
            al, be, ga = random.randrange(p), random.randrange(p), random.randrange(p)
            if t < 3:   # include degenerate frequencies
                al, be, ga = [(1, 0, 0), (0, 1, 0), (0, 0, 1)][t]
            # phase alpha r + beta s + gamma y with r = U - x0_i, s = V - x0_j, y = K + a_i U^2
            s = abs(sum(tw[(al * (U - x0[i]) + be * (V - x0[j]) + ga * (K + a[i] * U * U)) % p] for U, V in pts))
            worstQ = max(worstQ, s / math.sqrt(p))
print(f'k = {k}: conic sums over Q_ij (9 pairs, {nf} frequencies each incl. (1,0,0),(0,1,0),(0,0,1)): max |sum|/sqrt p = {worstQ:.4f} (bound 4)')
