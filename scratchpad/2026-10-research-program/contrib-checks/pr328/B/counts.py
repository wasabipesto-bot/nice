#!/usr/bin/env python3
# pr328 referee B: exact rational enumeration of the cell counts and the three weight bounds
# (cell_error <= 16/N, weight_error <= 4/(N w), replace_weights <= 16/(N w) for |v| <= 4),
# written from the definitions: window(xi,N,x,w) = integers j with ceil(N x - xi) <= j < ceil(N (x+w) - xi),
# start w s = 1/2 + s w, weight = #window(start s, w) / #window(1/2, 1/4) (0 if the latter is empty),
# w = 1/(4M).  Also the midpoint distances |t_j - centre(cell(t_j))| <= w/2, cell = natural floor((t-1/2)/w).
# Standard library only.  Size limit: at most LIMIT sample points in total.
import sys
from fractions import Fraction as Q
from math import ceil, floor

LIMIT = 30_000_000

def cl(x):  # exact ceiling of a Fraction
    return -((-x.numerator) // x.denominator)

def fl(x):
    return x.numerator // x.denominator

def win(xi, N, x, w):
    return cl(N * x - xi), cl(N * (x + w) - xi)   # Ico

def main():
    Ms = list(range(1, 13)) + [16, 25, 40]
    Ns = set()
    for n in range(1, 161):
        Ns.add(Q(n))
    for n in range(1, 400, 7):
        for den in (3, 7, 10, 113):
            Ns.add(Q(n * den + 1, den))
    for x in (Q(799, 100), Q(8), Q(1599, 100), Q(16), Q(3199, 100), Q(79999, 100), Q(31999, 1000)):
        Ns.add(x)
    Ns = sorted(Ns)
    base_xis = [Q(0), Q(1, 2), Q(1, 3), Q(999, 1000), Q(-5, 7), Q(17, 3), Q(-1000001, 1000), Q(1, 997)]
    stats = dict(cases=0, grid_cases=0, nogrid_cases=0, unequal=0, empty_cell=0, empty_window=0,
                 boundary_hits=0, points=0, mid_eq=0, fail_cell=0, fail_werr=0, fail_repl=0, fail_mid=0,
                 fail_count=0, fail_total=0, identity_fail=0)
    worst = dict(cell=Q(0), werr=Q(0), repl=Q(0), cell_grid=Q(0), werr_grid=Q(0), repl_grid=Q(0))
    worst_case = {}
    total_points = 0
    for M in Ms:
        w = Q(1, 4 * M)
        for N in Ns:
            xis = list(base_xis)
            # shifts that put a sample point exactly on a cell boundary (x_s integral) for a few s
            for s in (0, 1, M // 2, M - 1, M):
                x = N * (Q(1, 2) + s * w)
                xis.append(x - fl(x))           # N(1/2+sw) - xi integral
                xis.append(x - fl(x) - 3)       # the same hit, shifted by an integer
            for xi in xis:
                stats['cases'] += 1
                grid = (N * w >= 2)
                stats['grid_cases' if grid else 'nogrid_cases'] += 1
                a, b = win(xi, N, Q(1, 2), Q(1, 4))
                n = max(0, b - a)
                if n == 0:
                    stats['empty_window'] += 1
                counts = []
                for s in range(M + 3):  # cells beyond the window too (cell_error is for every j)
                    lo, hi = win(xi, N, Q(1, 2) + s * w, w)
                    counts.append(max(0, hi - lo))
                    # boundary hit: N(start)-xi integral means the point t = start lies in the sample
                    if (N * (Q(1, 2) + s * w) - xi).denominator == 1 and s <= M:
                        stats['boundary_hits'] += 1
                    # two roundings: |n_s - N w| < 1
                    if not abs(counts[-1] - N * w) < 1:
                        stats['fail_count'] += 1
                if not abs(n - N / 4) < 1:
                    stats['fail_total'] += 1
                if sum(counts[:M]) != n:
                    stats['identity_fail'] += 1
                if len(set(counts[:M])) > 1:
                    stats['unequal'] += 1
                if min(counts[:M]) == 0:
                    stats['empty_cell'] += 1
                P = [Q(c, n) if n > 0 else Q(0) for c in counts]
                cell_err = max(abs(p - 4 * w) for p in P)
                werr = sum(abs(P[s] - 4 * w) for s in range(M))
                # adversarial v with |v| <= 4: v_s = 4 sign(P_s - 4w); the supremum of the left side
                repl = sum(4 * abs(P[s] - 4 * w) for s in range(M))
                r1 = cell_err / (Q(16) / N)
                r2 = werr / (Q(4) / (N * w))
                r3 = repl / (Q(16) / (N * w))
                if r1 > 1: stats['fail_cell'] += 1
                if r2 > 1: stats['fail_werr'] += 1
                if r3 > 1: stats['fail_repl'] += 1
                for key, r in (('cell', r1), ('werr', r2), ('repl', r3)):
                    if r > worst[key]:
                        worst[key] = r; worst_case[key] = (M, str(N), str(xi), grid)
                    if grid and r > worst[key + '_grid']:
                        worst[key + '_grid'] = r; worst_case[key + '_grid'] = (M, str(N), str(xi))
                # midpoint distances for every sample point
                total_points += n
                if total_points > LIMIT:
                    print('size limit reached'); sys.exit(2)
                for j in range(a, b):
                    t = (j + xi) / N
                    s = fl((t - Q(1, 2)) / w)
                    if s < 0: s = 0
                    c = Q(1, 2) + s * w + w / 2
                    d = abs(t - c)
                    stats['points'] += 1
                    if d > w / 2 or s >= M:
                        stats['fail_mid'] += 1
                    if d == w / 2:
                        stats['mid_eq'] += 1
    print('pr328 B counts.py: exact rationals')
    print('Ms', Ms)
    print('number of N values', len(Ns), 'min', float(Ns[0]), 'max', float(Ns[-1]))
    for k, v in stats.items():
        print(k, v)
    for k, v in worst.items():
        print('worst ratio', k, float(v), str(v) if v.denominator < 10**12 else '', worst_case.get(k))

if __name__ == '__main__':
    main()
