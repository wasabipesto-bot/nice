"""Referee A, pull request 256: exact constants (own code, from the Lean definitions as read).

coarse n a = (2 + 4*3^(2(n+1)))*a                      (AbsoluteMean.coarse)
Avoid.constant n = (8*((3/2)^(2(n+1)) - 1)*2(n+1) + 4 + cost n n) * (4/3)^(2n+1)
cost n f = n*n + 5*n*f + (2n+1)                         (CountLaw.cost)
rateK n = 3n(K_n + 1) + 4n^2(3^(2(n+1)) + (n+1))       (TupleRate.rateK)
constant n a = max(rateK n, 10*coarse n a)              (AbsoluteDrift.constant)
"""
from fractions import Fraction as Fr


def cost(n, f):
    return n * n + 5 * n * f + (2 * n + 1)


def K(n):
    h = 2 * (n + 1)
    return (8 * (Fr(3, 2) ** h - 1) * h + 4 + cost(n, n)) * Fr(4, 3) ** (2 * n + 1)


def rateK(n):
    return 3 * n * (K(n) + 1) + 4 * n * n * (9 ** (n + 1) + (n + 1))


def coarse(n, a):
    return (2 + 4 * 9 ** (n + 1)) * a


def digits_floor(x):
    """number of decimal digits of floor(x), x a positive Fraction"""
    return len(str(x.numerator // x.denominator))


def log10_bracket(x):
    """integer e with 10^e <= x < 10^(e+1), exact"""
    e = digits_floor(x) - 1
    assert Fr(10) ** e <= x < Fr(10) ** (e + 1)
    return e


n = a = 800
C = coarse(n, a)
Kn = K(n)
F = rateK(n)
G = max(F, 10 * C)
print("n = a = 800")
print("C = coarse: digits", len(str(C)), " 10^%d <= C < 10^%d" % (log10_bracket(Fr(C)), log10_bracket(Fr(C)) + 1))
print("K_800 = Avoid.constant 800: 10^%d <= K < 10^%d" % (log10_bracket(Kn), log10_bracket(Kn) + 1))
print("F_800 = rateK 800: 10^%d <= F < 10^%d" % (log10_bracket(F), log10_bracket(F) + 1))
print("10C < F_800:", 10 * C < F, "  so G = F_800:", G == F)
r = Fr(C) / F
print("C/F_800 = %.6e  (third bound beats E|Z|<=C/b only if D+1/p < C/G)" % float(r))
print("a/n^2 =", float(Fr(a, n * n)))
# the two summands of F
t1 = 3 * n * (Kn + 1)
t2 = 4 * n * n * (9 ** (n + 1) + n + 1)
print("share of 3n(K+1) in F_800: %.3e" % float(t1 / F))
print("content thresholds: |Z|<=P/p needs p > 2a(M+1); E|Z| needs b > C (b > 10^%d);" % log10_bracket(Fr(C)),
      "E[JZ] small branch needs b > F*(D+1/p) and D+1/p < C/F to beat the mean bound")
# smallest n for which 10*coarse(n,n) <= rateK(n) (G = F_n at a = n), and at a = 1
for aa in ("n", 1):
    first = None
    for m in range(0, 60):
        av = m if aa == "n" else 1
        if 10 * coarse(m, av) <= rateK(m):
            first = m
            break
    print("smallest n with 10*coarse(n,a) <= rateK(n), a =", aa, ":", first)
# where 10*coarse > rateK, i.e. G = 10C: list n <= 12 at a = n
print("n, 10C(n,n) > rateK(n)?:", [(m, 10 * coarse(m, m) > rateK(m)) for m in range(0, 13)])
# p = 53 weighted 'open' starting discrepancy, recomputed from the recorded definitions
b, j = 53, 2
lam = 1 - Fr(2 * j, b)
w = Fr(2, 5) + Fr(1, 2)
start = w - w * lam * lam
print("p=53 weighted open start discrepancy:", start, start > Fr(1, 10))
# small-n constants used by check.py rows
for m in (0, 1, 2):
    print("n=%d: K=%s rateK~%.4g coarse(a=2)=%d" % (m, float(K(m)), float(rateK(m)), coarse(m, 2)))
