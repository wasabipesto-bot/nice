# Exact bias of the parity of square digit g: E_{n mod b^g} (-1)^{floor(n^2/b^g)}  (Lemma N8.1: n mod b^g determines it)
# Also the 2-adic Gauss quantity E_{n mod 2^F} e(-n^2/2^F) modulus, for comparison.
import sys
from fractions import Fraction
def bias(b, g):
    M = b**g; s = 0
    for n in range(M):
        s += 1 - 2*(((n*n)//M) & 1)
    return Fraction(s, M)
for b, gmax in [(6,7),(10,6),(14,5),(22,4),(4,9),(8,6)]:
    row = []
    for g in range(1, gmax+1):
        if b**g > 2_000_000: break
        x = bias(b, g)
        row.append(f"g={g}: {float(x):+.5f}")
    print(f"b={b}: " + "  ".join(row))
