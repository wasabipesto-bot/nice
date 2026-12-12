"""validate the square-segment model against big-integer n^2, random words (both digits even, 4 | m)."""
import sys, os, random
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from lib2 import *
from xlib import digits
random.seed(3); bad = n = 0
for _ in range(60):
    b = 4 * random.randrange(60, 400) + 1; m = b - 1; M = m // 4
    a = 2 * random.randrange(1, m // 2); c = 2 * random.randrange(1, m // 2)
    if a == c: continue
    u = random.randrange(8, 80); v = random.randrange(8, 80); L = u + v
    nn = a * ((b ** u - 1) // m) * b ** v + c * ((b ** v - 1) // m)
    d2 = digits(nn * nn, b, 2 * L)
    for name, (lo, hi, dr) in segments(u, v).items():
        for l in range(lo + 3, hi):
            dm, Z, d, f0 = seg_model(b, a, c, u, v, l); de, fr = seg_exact(b, a, c, u, v, l)
            n += 1
            if dm != de or dm != d2[l]: bad += 1; print("mismatch", b, a, c, u, v, name, l, dm, de, d2[l], float(fr))
print("positions", n, "mismatches", bad)
