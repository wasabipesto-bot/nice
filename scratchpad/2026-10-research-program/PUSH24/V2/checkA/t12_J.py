import sys
sys.path.insert(0, '.')
from design import *
for b in (20, 24, 26, 36, 39):
    r = marginals(b, full=True); p = b - 1; q = p + 1
    def S(t):
        t1 = t[1]; tq = t[q]
        out = [(1 - t1) * r['Astar'][0]]
        for c in range(1, p):
            out.append((1 + t1 - tq) * r['Astar'][c] + sum((t[l + 1] - t[l]) * r['A'][l][c] for l in range(1, p + 1)))
        out.append(sum((t[l + 1] - t[l]) * r['A'][l][0] for l in range(1, p + 1)) + (2 * t1 - tq) * r['Astar'][0])
        return out
    s0 = S(r['t0'])
    J = [[None] * p for _ in range(p)]       # J[c][j-1]
    for j in range(1, p + 1):
        t = list(r['t0']); t[j] += 1; s1 = S(t)
        for c in range(p): J[c][j - 1] = s1[c] - s0[c]
    # invert by Gauss-Jordan with Fractions
    A = [J[c] + [Fr(1 if c == k else 0) for k in range(p)] for c in range(p)]
    for col in range(p):
        piv = next(rw for rw in range(col, p) if A[rw][col] != 0)
        A[col], A[piv] = A[piv], A[col]
        pv = A[col][col]; A[col] = [x / pv for x in A[col]]
        for rw in range(p):
            if rw != col and A[rw][col] != 0:
                f = A[rw][col]; A[rw] = [x - f * y for x, y in zip(A[rw], A[col])]
    inv = [row[p:] for row in A]
    mx = max(abs(x) for row in inv for x in row)       # = sup |J^{-1} r|_inf / ||r||_1
    iota = (1 + 3 / r['Astar'][0]) / r['eps']
    assert mx <= iota
    print('b=%d: J invertible; max |entry of J^-1| = %.1f <= iota = %.1f <= 120p = %d' % (b, float(mx), float(iota), 120 * p))
