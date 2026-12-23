# Exact ratio T_k / (b^k * (b)_{2k} / b^{2k}) = T_k * b^k / (b)_{2k}, from the outputs of tk.c.
import sys
from fractions import Fraction
from math import log, lgamma, sqrt
def ff(b, n):
    r = 1
    for i in range(n): r *= b - i
    return r
rows = []
for fn in sys.argv[1:]:
    for line in open(fn):
        b, k, T = map(int, line.split())
        rows.append((b, k, T))
for b, k, T in sorted(set(rows)):
    model = Fraction(b**k * ff(b, 2*k), b**(2*k))
    ratio = Fraction(T) / model
    z = 2*k/b
    G = -z - (1-z)*log(1-z) if z < 1 else -1.0
    # ln T_k - k ln b - b G(2k/b), the o(b) term of P2
    resid = log(T) - k*log(b) - b*G
    print(f"b={b:2d} k={k:2d} T={T:9d} model={float(model):14.2f} ratio={float(ratio):.4f} 1-1/b={1-1/b:.4f} (ratio-1)*sqrt(b)={(float(ratio)-1)*sqrt(b):+.3f} lnT-k ln b-bG={resid:+.3f}")
