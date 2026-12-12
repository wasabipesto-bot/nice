"""T1: test the closed digit formulas against big-integer digits."""
import random
import sys, os; sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from lib import *
random.seed(1)
bad = 0; tests = 0
for trial in range(400):
    b = random.randrange(5, 3000); m = b - 1
    c = random.randrange(1, m); a = random.randrange(1, m)
    V = 40
    n = c * (b ** V - 1) // m
    d2 = digits(n * n % b ** V, b, V); d3 = digits(n ** 3 % b ** V, b, V)
    f2 = [low_sq(b, c, k) for k in range(V)]; f2[0] += 1   # +1 at position 0 (c^2/m^2 = 1 - r/m^2)
    f3 = [low_cu(b, c, k) for k in range(V)]
    # carry from the +1 only if f2[0] == b
    if f2[0] == b:
        f2[0] = 0; f2[1] += 1
    tests += 1
    if d2[:V - 2] != f2[:V - 2] or d3[:V - 2] != f3[:V - 2]:
        bad += 1; print('LOW MISMATCH', b, c)
    # recurrence version
    S, C = J_seq(b, c, V + 1)
    if S[:V - 2] != d2[:V - 2] or C[:V - 2] != d3[:V - 2]:
        bad += 1; print('REC MISMATCH', b, c)
    # high end: digits of floor(a^2 b^P / m^2)
    P = 40
    h2 = digits(a * a * b ** P // (m * m), b, P)[::-1]
    h3 = digits(a ** 3 * b ** P // m ** 3, b, P)[::-1]
    g2 = [high_sq(b, a, j) for j in range(1, P + 1)]
    g3 = [high_cu(b, a, j) for j in range(1, P + 1)]
    if h2 != g2 or h3 != g3:
        bad += 1; print('HIGH MISMATCH', b, a)
print('tests', tests, 'mismatches', bad)
