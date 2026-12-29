"""Referee B: the contributed row (p, R, n, j) = (21, 2, 1, 8), rebuilt from its stated data (frozen letters 1..15, 17;
k = 1; word representatives b^m - (b - c) b + a with (a, c) = (15, 1), (17, 1), m = n + 3), by my own enumeration."""
from fractions import Fraction as F
from exact import run_case
from run import make_tests

p, R, n = 21, 2, 1
b = p * R
m = n + 3
lower = list(range(1, 15))
w1 = b**m - (b - 1) * b + 15
w2 = b**m - (b - 1) * b + 17
j = len(lower) // 2 + 1
tests = make_tests(p, R, n, j, j + n, lower + [15, 17], False)
res = run_case(p, R, n, lower, w1, w2, 1, tests, [])
print("(21,2,1,8): mass", res['total'], "Pr(J=1)", res['PJ'], "survival after last", res['PJl'],
      "equal offsets", sorted(res['eq']), "coarse", res['coarse'])
