"""Self-test of the 70-digit wave() against float cmath (agreement to 1e-12 expected)."""
import sys, cmath, math
sys.path.insert(0, '.')
from fractions import Fraction as F
import b284
bad = 0
for k in range(1, 400):
    fr = F(k*k*7919 + 3, 997) - 2 * k
    c, s = b284.wave(fr)
    z = cmath.exp(2j*math.pi*float(fr % 1))
    if abs(float(c) - z.real) > 1e-12 or abs(float(s) - z.imag) > 1e-12: bad += 1
c, s = b284.wave(F(1, 8)); print("e(1/8):", str(c)[:30], str(s)[:30])
c, s = b284.wave(F(1, 3)); print("e(1/3) re:", str(c)[:30])
print("pi:", str(b284.PI)[:60]); print("bad", bad)
