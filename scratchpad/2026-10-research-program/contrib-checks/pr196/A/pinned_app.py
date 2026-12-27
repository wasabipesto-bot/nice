"""PR 196, referee A: the application to the pinned definitions, on complete valid lists at b = 7..20 and
samples at b = 21..40 (own transcription rdefs.py, written from W3/C4-PROVE.md section 1).
For every passing pair: y^2 mod b = dig(n^2, 0) is the first forced digit and is not in the window
(positions L..L+s-1 of n^3); for every pair with b | y: not passing (two forced zeros)."""
import sys, os, random
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from rdefs import params, joinpasses, dig, El
random.seed(7)
tot = npass = bad = nby = 0
for b in range(7, 41):
    L, s, e, B, U = params(b)
    if s < 1: continue
    if (U - U // b) * B <= 160000:
        pairs = [(x, y) for x in range(U // b, U) for y in range(B)]
    else:
        pairs = [(random.randrange(U // b, U), random.randrange(B)) for _ in range(15000)]
    for x, y in pairs:
        tot += 1
        n = x * B + y
        p = joinpasses(b, x, y)
        if y % b == 0:
            nby += 1
            if p: bad += 1
        if p:
            npass += 1
            f = y * y % b
            win = [dig(b, n ** 3, L + i) for i in range(s)]
            if f != dig(b, n * n, 0) or f != El(b, y)[0] or f in win: bad += 1
print(f"pairs {tot}, passing {npass}, pairs with b | y {nby}, violations {bad}")
