#!/usr/bin/env python3
"""Referee B, pull request 262: exact sizes from the recorded constant definitions."""
from fractions import Fraction as F
import math, sys
sys.set_int_max_str_digits(100000)

def coeff(n, M):
    cost = n*n + 5*n*n + (2*n + 1)
    avoid = (8*(F(3, 2)**(2*(n+1)) - 1)*(2*(n+1)) + (4 + cost))*F(4, 3)**(2*n+1)
    rateK = 3*n*(avoid + 1) + 4*n*n*(3**(2*(n+1)) + (n+1))
    coarse = (2 + 4*3**(2*(n+1)))*n
    constant = max(rateK, 10*coarse)
    step = 2*n*(M+1)
    return constant + (4*n+1)*step*coarse, rateK, 10*coarse

def block(A):
    return (A+1)*((A+1)*(A+1)+A+2)+A+10

def log10F(x):
    return math.log10(x.numerator) - math.log10(x.denominator) if isinstance(x, F) else math.log10(x)

for n in (1, 2, 13, 800, 1129):
    C, rk, tc = coeff(n, 4)
    fl = C.numerator // C.denominator
    print(f"n={n}: coeff(n,4) floor has {len(str(fl))} digits, log10 = {log10F(C):.6f}; "
          f"constant = {'rateK' if rk >= tc else '10*coarse'}; ((n+1)*2n(M+1))^2 = {((n+1)*2*n*5)**2}")
C800 = coeff(800, 4)[0]
print("10^775 <= coeff(800,4) < 10^776:", 10**775 <= C800 < 10**776)
th = 10000*9*846
print("fixed threshold ln p >=", th)
lg = log10F(C800) - th/math.log(10)
print(f"C/b at the smallest admitted b (= p = e^{th}): log10 = {lg:.1f}")
for A in (0, 1, 2, 9):
    n = block(A)
    t = 10000*(A+1)**2*(n+46)
    print(f"growing A={A}: n=block={n}, ln p >= {t}, log10 p >= {t/math.log(10):.1f}, log10 coeff(n,4) = {log10F(coeff(n,4)[0]):.1f}")
# temperature bound: t <= p^(1/4) * e^(K s / b) <= p^(1/4) * e^(K/8) when 8s <= b; K <= ln p / 100
print("exponent of p in the largest temperature with 8s<=b: 1/4 + 1/800 =", F(1,4)+F(1,800), "<= 26/100:", F(1,4)+F(1,800) <= F(26,100))
