# qpoly.py (W2/P1T level 3): is T_2(2q) or T_3(2q) a (quasi-)polynomial in q?  For each residue class of q mod M
# (M = 1, 4, 3, 12, 8, 24) fit a polynomial of degree d through the first d+1 primes of the class (exact Fractions)
# and report whether it predicts every further prime of the class.  Data: tk outputs of the first assignment.
import sys, re
from fractions import Fraction
T = {}
for fn in sys.argv[1:]:
    for line in open(fn):
        m = re.match(r'b=(\d+) ', line)
        if not m: continue
        b = int(m.group(1))
        if b % 2 or b < 10: continue
        q = b // 2
        if any(q % d == 0 for d in range(2, int(q**0.5) + 1)): continue
        T[q] = {int(k): int(v) for k, v in re.findall(r' T(\d+)=(\d+)', line)}
def lagrange(xs, ys, x):
    s = Fraction(0)
    for i, (xi, yi) in enumerate(zip(xs, ys)):
        p = Fraction(yi)
        for j, xj in enumerate(xs):
            if j != i: p *= Fraction(x - xj, xi - xj)
        s += p
    return s
for k, d in ((2, 2), (2, 3), (3, 3), (3, 4)):
    for M in (1, 3, 4, 8, 12, 24):
        fails = 0; tested = 0
        for c in range(M):
            qs = sorted(q for q in T if q % M == c and k in T[q])
            if len(qs) < d + 3: continue
            xs, ys = qs[:d+1], [T[q][k] for q in qs[:d+1]]
            for q in qs[d+1:]:
                tested += 1
                if lagrange(xs, ys, q) != T[q][k]: fails += 1
        print(f"T_{k}(2q), degree {d}, period {M}: {tested} predictions, {fails} wrong")
