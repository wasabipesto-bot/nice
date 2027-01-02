"""Referee B, PR 356: a second, independent evaluation of hit and accept(0) on the power units, by direct
60-digit decimal computation (crossing found from its closed form, thresholds evaluated numerically, no
algebraic reduction), compared unit by unit with units.py. Margins below 1e-40 are reported, not decided.
Usage: python3 units_dec.py b q A_num A_den n
"""
import os
import sys
from decimal import Decimal as D, getcontext
from fractions import Fraction as Fr

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))  # my own folder (python3 -I drops it)
import units

getcontext().prec = 60


def pw(x, e):  # x > 0 Decimal, e Decimal
    return (x.ln() * e).exp()


def main():
    b = int(sys.argv[1]); q = sys.argv[2]
    A = Fr(int(sys.argv[3]), int(sys.argv[4])); n = int(sys.argv[5])
    Q = D(3) / 2 if q == "3/2" else D(2) / 3
    B = D(b)
    f = units.unit32 if q == "3/2" else units.unit23
    mism = close = 0
    for i in range(n):
        xf = A + i
        x = D(xf.numerator) / D(xf.denominator)
        Y = lambda t: B * pw((x + t) / B, Q)
        F = lambda t: Q * pw((x + t) / B, Q - 1)
        dep = lambda a: D(31) / 100 + D(3) / (10 * a)
        Y0 = Y(D(0)); m = int(Y0)  # Y0 > 0
        u = Y0 - m; a = F(D(0))
        margins = []
        # r = 0: Y(d(F0)) <= m+1
        g0 = D(m + 1) - Y(dep(a)); margins.append(g0); c0 = g0 >= 0
        # crossing: x + r = b ((m+1)/b)^(1/q)
        r = B * pw(D(m + 1) / B, 1 / Q) - x
        g1 = 1 - r - dep(F(r)); margins.append(g1); c1 = g1 >= 0
        h = c0 or c1
        L = 1 - a * dep(a); R = 1 - a * (1 - dep(a))
        margins += [L - u, u - R]
        acc0 = (u <= L) or (u >= R)
        e0, e1, res, _ = f(b, xf, [Fr(0)])
        if min(abs(g) for g in margins) < D(10) ** -40:
            close += 1
        elif (e0 or e1) != h or res[Fr(0)] != acc0:
            mism += 1
    print(f"b={b} q={q} A={A} n={n}: decimal vs exact mismatches {mism}, undecided (margin<1e-40) {close}")


if __name__ == "__main__":
    main()
