"""T5: residue-class counts mod d of the digits of n^2 and n^3 for candidate words (b >= minb)."""
import sys, os; sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from lib import digits
d = int(sys.argv[3]); minb = int(sys.argv[2])
for l in open(sys.argv[1]):
    p = l.split()
    if p[0] != 'CAND' or int(p[1]) < minb: continue
    b, a, c, u, v = map(int, p[1:6]); m = b - 1
    if m % d: continue
    n = a * (b ** u - 1) // m * b ** v + c * (b ** v - 1) // m
    d2 = digits(n * n, b); d3 = digits(n ** 3, b)
    c2 = [0] * d; c3 = [0] * d
    for x in d2: c2[x % d] += 1
    for x in d3: c3[x % d] += 1
    need = [len(range(r, b, d)) for r in range(d)]
    print(f"b={b} a%{d}={a%d} c%{d}={c%d} sq={c2} cu={c3} sum={[x+y for x,y in zip(c2,c3)]} need={need}")
