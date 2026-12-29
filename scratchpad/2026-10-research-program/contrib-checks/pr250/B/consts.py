"""Referee B, PR 250: exact constants (own code). K_n of C4.57 as quoted in the notes, C_n = rateK."""
from fractions import Fraction as Fr
def Kn(n):
    T = 2 * (n + 1)
    return (8 * (Fr(3, 2) ** T - 1) * T + 4 + 6 * n * n + 2 * n + 1) * Fr(4, 3) ** (2 * n + 1)
def digits(x):  # number of digits of floor(x); 10^(d-1) <= x < 10^d
    q = x.numerator // x.denominator
    d = len(str(q))
    assert 10 ** (d - 1) <= x < 10 ** d
    return d
for n in (1, 2, 3, 800, 1129):
    K = Kn(n)
    parts = dict(single=3 * n * (K + 1), double=4 * n * n * 9 ** (n + 1), budget=4 * n * n * (n + 1))
    C = sum(parts.values())
    if n <= 3:
        print(f"n={n} K={float(K):.6g} C={float(C):.6g}")
    else:
        print(f"n={n}: 10^{digits(K)-1} <= K < 10^{digits(K)}; 10^{digits(C)-1} <= C < 10^{digits(C)}; "
              f"single part 10^{digits(parts['single'])-1}.., double part 10^{digits(Fr(parts['double']))-1}..; "
              f"9^(n+1) has {len(str(9**(n+1)))} digits")
    if n == 800:
        # thresholds: expected_loss relative error K(D+1/p) < 1 needs D+1/p < 1/K ; uniform coefficient C(D+1/p)
        import math
        lk = math.log10(K.numerator) - math.log10(K.denominator)
        lc = math.log10(C.numerator) - math.log10(C.denominator)
        print(f"  log10 K = {lk:.4f}, log10 C = {lc:.4f}, log10 4*800^2*9^801 = {math.log10(4*800*800)+801*math.log10(9):.4f}")
