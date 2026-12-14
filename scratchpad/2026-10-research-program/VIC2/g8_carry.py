"""Round 3 diagnosis: does the cube loss depend on where the parabola coordinates sit (carry rate ~ z/p)?
Reads a g7 tsv (screen, H, t) for Mersenne k; for each row computes exactly (orbits mod p^3) the cube loss
lambda = 1 - |c0 u c1 u c2| / (3g), the observed carry rate of each string (digit != top p-digit), and the predicted
mismatch M = sum over pairs of P_i(1-P_j) + P_j(1-P_i) with P = observed carry rate. Prints lambda binned by M.
usage: g8_carry.py k e tsv maxrows"""
import sys, os, statistics
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from lib import *
k, e = int(sys.argv[1]), int(sys.argv[2]); fn = sys.argv[3]; mx = int(sys.argv[4])
b = 1 << k; L = L_of(b); p = b - 1; p2 = p * p; p3 = p2 * p; E = L - 1 - e; W = 10; g = E - W
bE3 = pow(b, E, p3); b2E3 = pow(b, 2 * E, p3)
rows = [tuple(map(int, l.split())) for l in open(fn)][:mx]
out = []
for sc, H, t in rows:
    a = H * p + 1; beta = p * t - 1
    xis = [(a ** 3 * b2E3 + 3 * a * a * beta * bE3 + 3 * a * beta * beta) % p3, (a ** 3 * bE3 + 3 * a * a * beta) % p3, a ** 3 % p3]
    sets = []; P = []
    for xi in xis:
        x = xi; vals = []; c = 0
        for _ in range(g):
            d = b * x // p3; vals.append(d); c += d != x // p2; x = x * b % p3
        sets.append(vals); P.append(c / g)
    lam = 1 - len(set(sets[0]) | set(sets[1]) | set(sets[2])) / (3 * g)
    M = sum(P[i] * (1 - P[j]) + P[j] * (1 - P[i]) for i in range(3) for j in range(i + 1, 3))
    out.append((M, lam, sc / b, P))
out.sort()
q = len(out) // 5
print(f"k={k} rows={len(out)} lambda mean {statistics.mean(o[1] for o in out):.4f} min {min(o[1] for o in out):.4f}")
for i in range(5):
    seg = out[i * q:(i + 1) * q] if i < 4 else out[4 * q:]
    print(f"  M quintile {i}: M in [{seg[0][0]:.3f},{seg[-1][0]:.3f}] lambda mean {statistics.mean(o[1] for o in seg):.4f} "
          f"min {min(o[1] for o in seg):.4f}  screen mean {statistics.mean(o[2] for o in seg):.4f}")
best = min(out, key=lambda o: o[1])
print(f"  lowest lambda {best[1]:.4f} at M={best[0]:.3f} carry rates {[round(x, 3) for x in best[3]]}")
