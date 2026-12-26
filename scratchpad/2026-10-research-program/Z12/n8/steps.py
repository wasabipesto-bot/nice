# N8: exact low ratios rho_d(A) = |V_d(A)| / (b^d (K)_(2d)/b^(2d)), V_d(A) = {v < b^d : the d low digits of v^2 and of v^3
# are 2d distinct labels outside A}, K = b - |A|; and a check of the parity-forcing lemma (for d >= 1 the digit d of n^2 has the parity
# of floor(v^2/b^d), v = n mod b^d, for even b). Exact integers / Fractions. Grows the tree depth by depth.
from fractions import Fraction
import sys
def run(b, A, dmax):
    A = set(A); K = b - len(A)
    level = [(0, 0)]  # (v, used mask) at depth 0
    out = []
    for d in range(1, dmax + 1):
        bd = b ** (d - 1); nxt = []
        for v, m in level:
            for t in range(b):
                n = v + bd * t
                x = (n * n // bd) % b; y = (n ** 3 // bd) % b
                if x == y or x in A or y in A or (m >> x) & 1 or (m >> y) & 1: continue
                if b % 2 == 0 and d >= 2: assert x % 2 == (v * v // bd) % 2
                nxt.append((n, m | (1 << x) | (1 << y)))
        level = nxt
        p = Fraction(1)
        for i in range(2 * d): p *= Fraction(K - i, b)
        rho = Fraction(len(level), b ** d) / p if p else None
        out.append(rho)
    return out
for b, A, dm in [(10, [], 4), (10, [0, 2], 4), (10, [1, 3], 4), (14, [], 4), (14, [0, 2, 4], 4), (14, [1, 3, 5], 4), (9, [], 4), (15, [], 3)]:
    r = run(b, A, dm)
    print(f"b={b} A={A} rho_d=" + " ".join(f"{float(x):.4f}" for x in r) +
          "  steps=" + " ".join(f"{float(r[i+1]-r[i]):+.4f}" for i in range(len(r)-1)), flush=True)
