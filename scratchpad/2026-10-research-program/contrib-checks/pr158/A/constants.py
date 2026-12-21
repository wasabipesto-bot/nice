"""Referee A, PR 158: constants of NOTES.md sections 2-4, own code (standard library only).
Decimal ln/exp are correctly rounded; prec 50."""
from decimal import Decimal as D, getcontext
from fractions import Fraction as Fr
import math
getcontext().prec = 50

# c = -int_0^{1/5} ln(1-2x) dx = (0.4 + 0.6 ln 0.6)/2
c = (D("0.4") + D("0.6") * D("0.6").ln()) / 2
print("c =", c)
# closed form check by antiderivative: int_0^a ln(1-2x) dx = (-2a - (1-2a) ln(1-2a))/2
a = D(1) / 5
print("c (antiderivative) =", -((-2 * a - (1 - 2 * a) * (1 - 2 * a).ln()) / 2))
print("-G(0.4)/2 with G(z) = -z-(1-z)ln(1-z):", -(-D("0.4") - D("0.6") * D("0.6").ln()) / 2)

# chord constant 5 ln(5/3) and ln(5/3) < ln 2
k5 = 5 * (D(5) / 3).ln()
print("5 ln(5/3) =", k5, " ln(5/3) =", (D(5) / 3).ln(), "< ln 2 =", D(2).ln())
# convexity check on a grid (sanity; the inequality is the chord of a convex function vanishing at 0)
mx = max(-math.log(1 - 2 * x) - float(k5) * x for x in [i / 100000 * 0.2 for i in range(100001)])
print("max over grid of -ln(1-2x) - 5ln(5/3) x on [0,1/5]:", mx)


# (4): Pr(t > j) <= min(1, 2^{1-j/2} + sum_{odd n>=3} n^{-j/2});  C = sup_j 2^{j/2} * that
def oddsum(s, N=200_000):
    # sum_{odd n >= 3} n^{-s}, tail bounded by integral
    tot = 0.0
    for n in range(3, N, 2):
        tot += n ** (-s)
    tail = (N - 2) ** (1 - s) / (2 * (s - 1)) if s > 1 else float('inf')
    return tot + tail


Cj = []
for j in range(1, 80):
    s = j / 2
    term = 2 ** (1 - s) + (oddsum(s) if s > 1 else float('inf'))
    pr = min(1.0, term)
    Cj.append((2 ** s * pr, j))
C = max(Cj)
print("C in (4) (sup_j 2^{j/2} min(1, union bound)):", C, " first values:", [round(x, 3) for x, _ in Cj[:8]])
Cv = C[0] * 1.000001

# E[t^2 (5/3)^{t/2}] <= sum_j j^2 (5/3)^{j/2} Pr(t=j), Pr(t=j) <= min(1, C 2^{-(j-1)/2})
# (crude: each Pr(t=j) bounded separately; the true sum of Pr is 1)
S = 0.0
for j in range(1, 2000):
    S += j * j * (5 / 3) ** (j / 2) * min(1.0, Cv * 2 ** (-(j - 1) / 2))
K1 = float(k5) / 2 * S
print("sum_j j^2 (5/3)^{j/2} min(1, C 2^{-(j-1)/2}) =", S)
print("K1: b*E[1/F_t(0) - 1] <= (5ln(5/3)/2)*that =", K1)

# F_k(1)/F_k(0) for k <= L: sum_{i<k} 1/(b-2i) <= (b-2)/(3b+4) < 1/3; exact max over b <= 5000
mxr = 0.0
for b in range(2, 5001):
    L = (b + 3) // 5
    s = sum(1 / (b - 2 * i) for i in range(1, L))
    mxr = max(mxr, s)
print("max_{b<=5000} sum_{1<=i<L} 1/(b-2i) =", mxr, "(claim O(1); bound 1/3)")


# log F_L(0) + c b: exact-ish (float sums) over b, and the analytic bound 1.2 ln(5/3)
def logF(b, j, u=0):
    return sum(math.log(1 - (2 * i - u) / b) for i in range(1, j))


cf = float(c)
vals = []
for b in list(range(5, 3001)) + [10007, 100003, 1000003]:
    L = (b + 3) // 5
    vals.append((logF(b, L) + cf * b, b))
print("log F_L(0) + c b: min", min(vals), "max", max(vals), " analytic upper bound 1.2 ln(5/3) =", 1.2 * math.log(5 / 3))

# (b-2)prod(b-2i)/b^L = (1-2/b) F_L(0): TB.1 constant range
v2 = [(math.log(1 - 2 / b) + logF(b, (b + 3) // 5) + cf * b, b) for b in range(5, 3001)]
print("ln(TB.1 bound / b^L) + c b over 5<=b<=3000: min", min(v2), "max", max(v2))

# Explicit final constant: T_L <= b^L F_L(0) [ (1-pi) + pi e^{1/3} + e^{1/3} K1 / b ]
for b in (10, 100, 1000):
    print(f"b={b}: factor (even) = {0.5 + 0.5 * math.exp(1/3) + math.exp(1/3) * K1 / b:.3f}, (odd) = {1 + math.exp(1/3) * K1 / b:.3f}")

# P2 rate at L doubles c: G(0.4) = -2c
G = -D("0.4") - D("0.6") * D("0.6").ln()
print("G(0.4) =", G, " -2c =", -2 * c)
