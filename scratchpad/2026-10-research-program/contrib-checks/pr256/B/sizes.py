"""Referee B, pull request 256: sizes of the constants, exact integers and fractions."""
from fractions import Fraction as F
from exact import K_avoid, rateK, G


def digits_of(x):
    """number of decimal digits of the integer part of a positive Fraction"""
    return len(str(x.numerator // x.denominator))


for n, a in [(800, 800), (800, 1), (1129, 1129), (1, 1), (2, 2), (2, 1), (0, 0)]:
    C = (2 + 4 * 9**(n + 1)) * a
    K = K_avoid(n)
    Fn = rateK(n)
    Gc = G(n, a)
    print("n", n, "a", a)
    print("   C digits", len(str(C)) if C else 0, " K_n digits", digits_of(K) if K >= 1 else 0,
          " F_n digits", digits_of(Fn) if Fn >= 1 else 0)
    print("   10C < F_n", 10 * C < Fn, " G = F_n", Gc == Fn)
    if n == 800 and a == 800:
        print("   10^770 < F_n < 10^771", 10**770 < Fn < 10**771, " 10^767 <= C < 10^768", 10**767 <= C < 10**768)
    if Gc:
        r = F(C) / Gc
        print("   C/G (third bound beats the second only if D + 1/p < C/G):", float(r))
    # second estimate beats the pathwise one (C/b < P/p) iff R > C/P, P = 2a(M+1); with M = 4 (narrow tests)
    if a:
        for M in (1, 4):
            P = 2 * a * (M + 1)
            th = F(C, P)
            print("   M=%d: E|Z| <= C/b improves on |Z| <= P/p iff R > C/P, about 10^%d" % (M, len(str(th.numerator // th.denominator)) - 1))
