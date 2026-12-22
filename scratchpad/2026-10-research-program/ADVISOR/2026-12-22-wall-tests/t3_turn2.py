"""Tests C, D, E of the advisor's turn-2 answer. Usage: python3 -I t3_turn2.py [n_random_anchors]"""
import os, sys, random
from fractions import Fraction
from collections import defaultdict
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from common import root_range

# Test C
b = 40; H = b**8; a = H - b**4; tops = (6, 8, 10, 12)
def norm(x):
    r = x % 1
    return min(r, 1 - r)
vals = [(max(norm(Fraction(3*a*t*t, b**j)) for j in tops), t) for t in range(1, 41)]
best = min(e for e, t in vals)
print("test C: min M(t) =", best, float(best), "at t =", [t for e, t in vals if e == best], "; b^2*min =", b*b*best)

# Test D
def digs(x, b, lo, hi):
    return tuple((x // b**q) % b for q in range(lo, hi + 1))
def agreements(b, a, R, lo, hi):
    d = [digs((a+v)**3, b, lo, hi) for v in range(R)]
    bysum = defaultdict(list)
    for i in range(R):
        for j in range(i, R):
            bysum[i+j].append((i, j))
    cnt = 0
    for s, prs in bysum.items():
        for x in range(len(prs)):
            for y in range(x+1, len(prs)):
                (i, j), (k, l) = prs[x], prs[y]
                if all(d[i][q]+d[j][q] == d[k][q]+d[l][q] for q in range(hi-lo+1)):
                    cnt += 1
    return cnt
b = 25; H = b**5; a = H - 1000
print("test D: cube 2..6, R=10:", agreements(b, a, 10, 2, 6), "; cube 2..14, R=50:", agreements(b, a, 50, 2, 14),
      "; (cube 2..6 with R=50, outside the diameter condition:", agreements(b, a, 50, 2, 6), ")")
nr = int(sys.argv[1]) if len(sys.argv) > 1 else 0
random.seed(7)
lo, hi = root_range(25)
tot10 = tot50 = 0
for _ in range(nr):
    a = random.randrange(lo, hi - 60)
    tot10 += agreements(25, a, 10, 2, 6)
    tot50 += agreements(25, a, 50, 2, 14)
print(f"test D, {nr} random anchors in I_25: agreements (2..6, R=10) {tot10}; (2..14, R=50) {tot50}")

# Test E
b = 40; H = b**8; C = 1 + b**2 + b**3; a = H//2 + b**4*C
digit = lambda z, j: z // b**j % b
for allowed in ({2}, {2, 4}):
    acc = lambda z: digit(z, 4) in (0, 2) and digit(z, 5) in (0, 2) and digit(z, 7) in allowed
    direct = [u for u in range(800) if acc((a+u)**2)]
    affine = [u for u in range(800) if acc(a*a + 2*a*u)]
    print("test E allowed", sorted(allowed), "direct", direct, "affine", affine)
same = all(((a+u)**2 // b**4) % b**4 == ((a*a + 2*a*u) // b**4) % b**4 for u in range(800))
print("test E: square digits 4..7 equal under the tangent for all 800 inputs:", same)
