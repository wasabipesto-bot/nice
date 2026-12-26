"""PR 174 referee A: the exact grid step of NOTES §3 (l. 245-250), from the definition. For every pair y < y' and
every two-column fibre F (both window digits fixed), the points of F in one residue class mod Q number at most
3(1 + bB/(QD)), where 3(y'-y)/(bB) = A/Q and A(y+y')/B = K0/D in lowest terms. Also m_fibre <= Q*3(1+bB/(QD))."""
from math import gcd
from itertools import combinations

def window(b, B, y, x): return ((x * B + y) ** 3 // (b * B * B)) % B

fails = 0; worst = 0.0; pairs = 0
for b, s in [(b, 1) for b in range(2, 41)] + [(b, 2) for b in range(2, 10)] + [(2, 3), (3, 3), (4, 3)]:
    B = b ** s
    dig = {y: [window(b, B, y, x) for x in range(B, b * B)] for y in range(B)}
    for y, z in combinations(range(B), 2):
        g = gcd(3 * (z - y), b * B); A, Q = 3 * (z - y) // g, b * B // g
        g2 = gcd(A * (y + z), B); D = B // g2
        bound = 3 * (1 + b * B / (Q * D))
        cnt = {}
        for i, (d1, d2) in enumerate(zip(dig[y], dig[z])):
            key = (d1, d2, (B + i) % Q); cnt[key] = cnt.get(key, 0) + 1
        mx = max(cnt.values())
        if mx > bound: fails += 1
        worst = max(worst, mx / bound); pairs += 1
print("grid step: pairs", pairs, "failures", fails, "max ratio", round(worst, 4))
