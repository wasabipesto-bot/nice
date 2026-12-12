"""Lemma 5 (small run count forces ||D alpha_i|| <= J/(Q (H-J))) and Lemma 6 (cube block at 3s-1: J >= H - 2M/Q - gcd(6yD, M))
checked by exact run counting.  usage: python3 -I t7_lemma56.py"""
import sys, os, math, random
from fractions import Fraction as F
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from common import rng
random.seed(5)


def runs(vals, D):
    H = len(vals); J = 0
    for r in range(D):
        prev = None
        for i in range(r, H, D):
            if vals[i] != prev:
                J += 1; prev = vals[i]
    return J


def nd(v, M):
    v %= M
    return F(min(v, M - v), M)


viol5 = chk5 = 0
for b, s in ((20, 2), (24, 2), (25, 2), (33, 2)):
    lo, hi = rng(b); M = b ** s; M2 = M * M; Q = b; sh = b ** (2 * s - 1)
    for y in random.sample(range(M), 40):
        x0 = -(-(lo - y) // M); x1 = min((hi - y) // M, x0 + 6000)
        xs = range(x0, x1 + 1); H = len(xs)
        v2 = [((M * x + y) ** 2 % M2) // sh for x in xs]
        v3 = [((M * x + y) ** 3 % M2) // sh for x in xs]
        both = list(zip(v2, v3))
        for D in range(1, 80):
            J = runs(both, D)
            if J < H:
                chk5 += 1
                bound = F(J, Q * (H - J))
                if nd(2 * D * y, M) > bound or nd(3 * D * y * y, M) > bound:
                    viol5 += 1
print(f"Lemma 5: {chk5} (y, D) cases with J < H, violations {viol5}")

viol6 = chk6 = 0; best_ratio = 0
for b, s in ((20, 2), (24, 2), (25, 2)):
    lo, hi = rng(b); M = b ** s; M3 = M ** 3; Q = b; sh = b ** (3 * s - 1)
    for y in random.sample([y for y in range(M) if math.gcd(y, b) == 1], 25):
        x0 = -(-(lo - y) // M); x1 = min((hi - y) // M, x0 + M - 1)  # H <= M
        xs = range(x0, x1 + 1); H = len(xs)
        v = [((M * x + y) ** 3 % M3) // sh for x in xs]
        for D in range(1, min(H, 300)):
            J = runs(v, D); chk6 += 1
            if J < H - 2 * M / Q - math.gcd(6 * y * D, M) or J < D:
                viol6 += 1
            best_ratio = max(best_ratio, H / J)
print(f"Lemma 6: {chk6} (y, D) cases, violations {viol6}; best H/J seen {best_ratio:.2f}")
