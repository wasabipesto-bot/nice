"""Audit INT8, independent exact-integer checks for blueprint B1.
(a) the 591 bases of C12.46 and how many satisfy the restriction of c12_46r (i <= 10 or m < 10^9);
(b) the three size leaves and four window leaves at their corners and on a grid (Fraction, exact)."""
from fractions import Fraction as F

# (a)
B = [(i, j, 2**i * 3**j) for i in range(3, 60) for j in range(3, 40) if 16_000_000 < 2**i * 3**j < 10**16]
print('C12.46 bases (i,j>=3, 1.6e7 < m < 1e16):', len(B))
print('  smallest', min(B, key=lambda t: t[2]), 'largest', max(B, key=lambda t: t[2]))
R = [t for t in B if t[0] <= 10 or t[2] < 10**9]
print('  kept by c12_46r (i <= 10 or m < 1e9):', len(R), '; removed (i >= 11 and m >= 1e9):', len(B) - len(R))
print('  of the kept: i <= 10:', sum(1 for t in R if t[0] <= 10), '; i >= 11 and m < 1e9:',
      sum(1 for t in R if t[0] >= 11))
# C12.45 restricted: i <= 10, m >= 1e16: one-parameter families
print('c12_45r families: i in 3..10 (', len(range(3, 11)), 'values of i )')

# (b) size leaves
for name, lhs, i0, f in [('size162', 2 * (2 * 3 + 3) ** 2, 8, lambda i: 2**i),
                         ('size1458', 2 * (4 * 6 + 3) ** 2, 11, lambda i: 4 * 2**(i - 2)),
                         ('size450', 2 * (2 * 6 + 3) ** 2, 11, lambda i: 4 * 2**(i - 2))]:
    print(f'{name}: lhs {lhs}, rhs at corner i={i0}: {f(i0)}, holds {lhs <= f(i0)}; at i={i0-1}: {f(i0-1)}, holds {lhs <= f(i0-1)}')

def wins(i, j):
    m = 2**i * 3**j
    c = 3**(j - 2)
    return m, {
        'winH': 500 * (2**i + 3 * (2 * 3 + 1) * 1 * c + 1),
        'winIVo Q=1': 500 * (2**(i - 2) + 6 * (4 * 6 + 1) * 1 * c + 1),
        'winIVo Q=2': 500 * (2**(i - 2) + 6 * (4 * 6 + 1) * 2 * c + 1),
        'winIVe': 500 * (2 * 2**(i - 2) + 3 * (2 * 6 + 1) * 1 * c + 1),
    }

worst = {}
for i in range(8, 160):
    for j in range(3, 160):
        m, w = wins(i, j)
        for k, v in w.items():
            if k != 'winH' and i < 11:
                continue
            r = F(v, 49 * m)
            if k not in worst or r > worst[k][0]:
                worst[k] = (r, i, j)
for k, (r, i, j) in worst.items():
    print(f'{k}: worst lhs/(49m) on grid = {float(r):.4f} at i={i}, j={j}; strict < holds: {r < 1}')
# below the corner (to see which leaf binds)
for (i, j) in [(7, 3), (10, 3), (8, 2)]:
    m, w = wins(i, j)
    print(f'below corner i={i}, j={j}:', {k: round(v / (49 * m), 4) for k, v in w.items()})
