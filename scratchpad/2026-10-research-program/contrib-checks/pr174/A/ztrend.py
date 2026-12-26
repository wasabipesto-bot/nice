"""PR 174 referee A: trend of (5), Z = m^2/(bBM) <= b^{o(1)}, on two-column fibres from the definition
(n = 2: G = gcd(bB, 3(y'-y)), M = G/gcd(G,3)). Prints max Z over pairs per (b, s)."""
from math import gcd
from itertools import combinations

def window(b, B, y, x): return ((x * B + y) ** 3 // (b * B * B)) % B

for b, s in [(b, 1) for b in range(2, 61)] + [(b, 2) for b in range(2, 13)] + [(b, 3) for b in range(2, 6)]:
    B = b ** s
    dig = {y: [window(b, B, y, x) for x in range(B, b * B)] for y in range(B)}
    best = (0, None)
    for y, z in combinations(range(B), 2):
        cnt = {}
        for key in zip(dig[y], dig[z]): cnt[key] = cnt.get(key, 0) + 1
        m = max(cnt.values()); G = gcd(b * B, 3 * (z - y)); M = G // gcd(G, 3)
        Z = m * m / (b * B * M)
        if Z > best[0]: best = (Z, (y, z, m, M))
    print(f"b={b} s={s} maxZ={best[0]:.4f} at {best[1]}")
