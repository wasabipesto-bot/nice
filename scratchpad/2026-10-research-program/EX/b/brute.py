"""Independent check of permphase.c: enumerate all M! bijections directly, exact residues, one config."""
import cmath
import itertools
import math
import sys

b = int(sys.argv[1])
D = [int(x) for x in sys.argv[2].split(",")]
M = len(D)
for pq in sys.argv[3:]:
    p, q = map(int, pq.split("/"))
    hist = [0] * q
    for perm in itertools.permutations(D):
        S = sum(b**j * d for j, d in enumerate(perm))
        hist[(p * S) % q] += 1
    E = sum(c * cmath.exp(2j * math.pi * k / q) for k, c in enumerate(hist)) / math.factorial(M)
    print(pq, f"{abs(E):.6f}")
