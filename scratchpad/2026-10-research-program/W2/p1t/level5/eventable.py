# eventable.py (W2/P1T level 5, route for even levels): grandparent flip. For even i, a grandparent g at depth i-2
# (in Y_{i-2}) with w_g odd letters among its 2(i-2) letters and parities (x_g, y_g) has children p (parents, depth i-1)
# with w_p = o_g = w_g + x_g + y_g; each parent family is bounded by F of oddtable.py (same member analysis, level i).
# G(g) >= min over allocations n_xy >= 0 (tau1-units) with sum >= q - E_g, sum <= q, row/column caps A (Lemma 8 at
# depth i-2) of sum n_xy * F(i, type, o_g, x, y, q); the LP is solved exactly by vertex enumeration.
# Then the theta_g pair sums G(w,0,y) + G(w,1,y) are evaluated at large q (their sign for large q is reported).
import sys, itertools
from fractions import Fraction as Fr
sys.path.insert(0, '.')
from oddtable import F
def solve(A4, b4):
    # Gaussian elimination, 4x4 Fractions; returns None if singular
    M = [list(map(Fr, r)) + [Fr(v)] for r, v in zip(A4, b4)]
    n = 4
    for c in range(n):
        piv = next((r for r in range(c, n) if M[r][c] != 0), None)
        if piv is None: return None
        M[c], M[piv] = M[piv], M[c]
        for r in range(n):
            if r != c and M[r][c] != 0:
                f = M[r][c] / M[c][c]
                M[r] = [a - f*bb for a, bb in zip(M[r], M[c])]
    return [M[r][n] / M[r][r] for r in range(n)]
def lpmin(cost, q, Eg):
    A = Fr(q + 1, 2)
    # variables n00, n01, n10, n11 ; constraints a.x <= b
    cons = [([1,1,0,0], A), ([0,0,1,1], A), ([1,0,1,0], A), ([0,1,0,1], A),
            ([1,1,1,1], q), ([-1,-1,-1,-1], -(q - Eg)),
            ([-1,0,0,0], 0), ([0,-1,0,0], 0), ([0,0,-1,0], 0), ([0,0,0,-1], 0)]
    best = None
    for comb in itertools.combinations(cons, 4):
        x = solve([c[0] for c in comb], [c[1] for c in comb])
        if x is None: continue
        if all(sum(a*v for a, v in zip(c[0], x)) <= c[1] for c in cons):
            val = sum(cc*v for cc, v in zip(cost, x))
            if best is None or val < best: best = val
    return best
def G(i, typ, w, x, y, q):
    ev = 2*(i - 2) - w
    Eg = (ev if x == 0 else w) + (ev if y == 0 else w) + (1 if (x == y and typ != 'special') else 0)
    og = w + x + y
    cost = [F(i, typ, og, a, b, q) for a, b in ((0,0), (0,1), (1,0), (1,1))]
    val = lpmin(cost, q, Eg)
    if typ == 'special' and x == y: val = min(val, Fr(0))
    return val
if __name__ == '__main__':
    i = int(sys.argv[1]); qs = [int(v) for v in sys.argv[2:]]
    types = ['plain', 'special'] + list(range(2, 2*i))
    for typ in types:
        bad = []
        for w in range(0, 2*i - 5):
            for y in (0, 1):
                vals = [G(i, typ, w, 0, y, q) + G(i, typ, w, 1, y, q) for q in qs]
                if any(v < 0 for v in vals): bad.append(((w, y), [float(v) for v in vals]))
        print(f"i={i} type={typ}: pairs negative at some q in {qs}: {len(bad)} {bad[:3]}")
