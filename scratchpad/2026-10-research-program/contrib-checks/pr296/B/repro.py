"""Referee B, PR 296: the notes' control numbers, recomputed with own code from the notes' description
(parameters as the notes and check.py state them: b in {3,4,5,7}, d in {3,4}, shift in {0,-2/3,1/2,27},
N in {33, 239/2, 257}, s in {2d, 2d+1}, m = 1, toy width b^(-m-1)); exact rationals."""
from fractions import Fraction as F
from math import ceil


def fl(x):
    return x.numerator // x.denominator


def letters(b, d, x):
    return tuple(fl(b ** (k + 1) * x) - b * fl(b ** k * x) for k in range(d))


def dist(B, x):
    y = B * (x - fl(x))
    lo = fl(y)
    return min(y - lo, lo + 1 - y) / B


windows = sparse = 0
chg = [0, 0]
prefix = 0
contain_bad = 0
for b in (3, 4, 5, 7):
    for d in (3, 4):
        for xi in (F(0), F(-2, 3), F(1, 2), F(27)):
            for N in (F(33), F(239, 2), F(257)):
                pts = [(j + xi) / N for j in range(ceil(N / 2 - xi), ceil(3 * N / 4 - xi))]
                for s in (2 * d, 2 * d + 1):
                    windows += 1
                    sparse += b ** d > len(pts)
                    h = F(1, b ** s)
                    for t in pts:
                        u = t + h
                        for i, q in enumerate((2, 3)):
                            if letters(b, d, t ** q) != letters(b, d, u ** q):
                                chg[i] += 1
                                if dist(b, b ** (d - 1) * t ** q) > F(1, b * b):
                                    contain_bad += 1
                            if letters(b, d - 1, t ** q) != letters(b, d - 1, u ** q):
                                prefix += 1
print("windows", windows, "sparse", sparse, "square changes", chg[0], "cube changes", chg[1],
      "changes within the first d-1 letters", prefix, "outside toy strip", contain_bad)
cnt = 0
for b in range(10, 121):
    for d in range(1, b // 10 + 1):
        for n in range(ceil(F(3 * b, 4)), b + 1):
            cnt += 1
print("falling-factorial grid size (10<=b<=120, 1<=d<=b//10, ceil(3b/4)<=n<=b):", cnt)
# the two named examples
t = F(3, 4) - F(1, 256)
print("b=2,d=4,t=3/4-1/256,h=2^-8: 2^4 (t+h)^2 =", 16 * (t + F(1, 256)) ** 2, "letters", letters(2, 4, t * t), "->",
      letters(2, 4, F(9, 16)), "; open window [t,t+h) end:", letters(2, 4, (t + F(1, 256) - F(1, 2 ** 20)) ** 2))
x = F(9, 13)
y = 9 * x ** 3
print("b=3,d=3,t=9/13,h=3^-6: 9t^3 =", y, "frac", y - fl(y), "dist to (1/3)Z", dist(3, y), "<= 1/9:", dist(3, y) <= F(1, 9),
      "; cube letters", letters(3, 3, x ** 3), "->", letters(3, 3, (x + F(1, 729)) ** 3))
