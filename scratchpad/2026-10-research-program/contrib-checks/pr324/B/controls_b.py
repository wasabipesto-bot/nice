# Referee B, pull request 324: the contributed controls' numbers, recomputed from their stated parameters
# with own code (definitions as in exact_b.py). Small fixed loops (size limit: the loops below only).
from fractions import Fraction as F
from math import floor, ceil, perm

def nsub(a, c): return a - c if a >= c else 0
def choices(z, n): return nsub(z, n) * nsub(nsub(z, n), 1)

# 1. normaliser steps: b = 2..40, z = 0..b, steps to depth i = 1..b//2+1; wrong denominator b(b-1)
cases = wrong = 0
for b in range(2, 41):
    for z in range(b + 1):
        for i in range(1, b//2 + 2):
            p_prev = F(perm(z, 2*i-2), b**(2*i-2)); p = F(perm(z, 2*i), b**(2*i))
            assert p == p_prev * F(choices(z, 2*i-2), b*b)
            cases += 1
            wrong += p != p_prev * F(choices(z, 2*i-2), b*(b-1))
print("normaliser steps", cases, "wrong-denominator failures", wrong)

# 2. geometric sums: T in {0,1,7,28}, width in {0,1,2,13}, q in {1/16,1/3,1/2}; C = 1
n = late = 0
for T in (0, 1, 7, 28):
    for w in (0, 1, 2, 13):
        for q in (F(1, 16), F(1, 3), F(1, 2)):
            d = T + w
            s = sum((q**i for i in range(T+1, d+1)), F(0))
            assert s + 2*q**(d+1) <= 2*q**(T+1)
            n += 1
            if w and s > 2*q**(T+2): late += 1
print("geometric cases", n, "late-start failures", late)

# 3. sample points, exact hits, closed-interval stability at s = 2d
pts = hits = unstable = 0
for b in (2, 3, 4, 7, 10):
    for d in (1, 2, 3):
        for N in (F(32), F(71, 2)):
            for xi in (F(-7, 4), F(0), F(1, 2)):
                for j in range(ceil(N/2 - xi), ceil(3*N/4 - xi)):
                    t = (j + xi) / N
                    pts += 1
                    hits += any((b**d * t**e).denominator == 1 for e in (2, 3))
                    h = F(1, b**(2*d))
                    # closed [t, t+h]: a change iff an integer a with b^d t^e < a <= b^d (t+h)^e
                    if any(floor(b**d * t**e) + 1 <= b**d * (t + h)**e for e in (2, 3)):
                        unstable += 1
print("sample points", pts, "exact hits", hits, "unstable at s=2d", unstable)
