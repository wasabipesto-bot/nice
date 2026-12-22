"""Line 2 of AGENDA/ROUND2-2026-12-22.md: the largest pandigital mass of a distribution on count profiles that matches
the uniform model on every symmetric polynomial of the digit counts of degree < D. Exact rational simplex.

Usage: python3 -I momlp.py b D [blocks]   -> prints one result block; writes out_b{b}_D{D}[_blk].txt next to it
       (resumable: an existing output file is printed and not recomputed).

Model: a word of b digits, each uniform on {0..b-1}, independent. Counts c_a = #{positions with digit a}, sum b.
Profile = the multiset of the nonzero counts = a partition lam of b.
Basis of symmetric polynomials of degree <= D-1 in the counts: F_mu(c) = sum over ordered tuples of DISTINCT labels
(a_1..a_l) of prod_i (c_{a_i})_{mu_i} (falling factorials), mu a partition with |mu| <= D-1 (F_empty = 1).
Uniform expectation: E F_mu = (b)_l * (b)_{|mu|} / b^{|mu|}.
LP: variables q_lam >= 0; sum_lam q_lam F_mu(lam) = E F_mu for all such mu (mu = empty gives total mass 1);
maximise q_{(1^b)}.
Option 'blocks': also impose, for every m with m | b and 1 < m < b, the label-symmetrised block law of LADDER.1: the
share of ordered partitions of the labels into m blocks of b/m labels in which every block receives exactly b/m digits,
with its uniform value b!/((b/m)!^m m^b).
"""
import os, sys
from fractions import Fraction as Fr
from math import factorial, comb
from functools import lru_cache


def partitions(n, maxp=None):
    if maxp is None:
        maxp = n
    if n == 0:
        yield ()
        return
    for k in range(min(n, maxp), 0, -1):
        for rest in partitions(n - k, k):
            yield (k,) + rest


def ff(x, k):
    r = 1
    for i in range(k):
        r *= x - i
    return r


def F(mu, lam):
    """sum over injective maps parts(mu) -> labels of prod (c_label)_{part}; zero labels contribute 0 unless mu empty."""
    l = len(mu)
    if l == 0:
        return 1
    dp = {0: 1}
    for c in lam:  # only labels with nonzero count can carry a part
        new = dict(dp)
        for mask, v in dp.items():
            for i in range(l):
                if not mask >> i & 1:
                    w = ff(c, mu[i])
                    if w:
                        new[mask | 1 << i] = new.get(mask | 1 << i, 0) + v * w
        dp = new
    return dp.get((1 << l) - 1, 0)


def EF(mu, b):
    s = sum(mu)
    return Fr(ff(b, len(mu)) * ff(b, s), b ** s)


def model_prob(lam, b):
    """uniform-model probability of the profile lam."""
    words = factorial(b)
    for c in lam:
        words //= factorial(c)
    mult = {}
    for c in lam:
        mult[c] = mult.get(c, 0) + 1
    labelings = factorial(b) // factorial(b - len(lam))
    for v in mult.values():
        labelings //= factorial(v)
    return Fr(words * labelings, b ** b)


def block_share(lam, b, m):
    """share of ordered partitions of the b labels into m blocks of size s = b/m with every block sum = s."""
    s = b // m
    counts = list(lam) + [0] * (b - len(lam))

    @lru_cache(maxsize=None)
    def go(i, state):  # state: sorted tuple of (size, sum) of the m blocks
        if i == b:
            return 1 if all(z == s and t == s for z, t in state) else 0
        tot = 0
        seen = set()
        for j, (z, t) in enumerate(state):
            if z < s and t + counts[i] <= s and (z, t) not in seen:
                seen.add((z, t))
                mult = sum(1 for x in state if x == (z, t))
                ns = list(state)
                ns[j] = (z + 1, t + counts[i])
                tot += mult * go(i + 1, tuple(sorted(ns)))
        return tot
    good = go(0, tuple((0, 0) for _ in range(m)))
    total = factorial(b) // factorial(s) ** m
    return Fr(good, total)


def simplex_max(A, r, cobj):
    """max cobj.x s.t. A x = r, x >= 0; exact; two-phase, Bland's rule. Returns (value, x, y) with y the dual."""
    m, n = len(A), len(A[0])
    # make r >= 0
    A = [row[:] for row in A]
    r = r[:]
    for i in range(m):
        if r[i] < 0:
            A[i] = [-v for v in A[i]]
            r[i] = -r[i]
    # tableau with artificials n..n+m-1
    T = [A[i] + [Fr(1) if j == i else Fr(0) for j in range(m)] + [r[i]] for i in range(m)]
    basis = [n + i for i in range(m)]
    N = n + m

    def pivot(pr, pc):
        pv = T[pr][pc]
        T[pr] = [v / pv for v in T[pr]]
        for i in range(m):
            if i != pr and T[i][pc] != 0:
                f = T[i][pc]
                T[i] = [a - f * bb for a, bb in zip(T[i], T[pr])]
        basis[pr] = pc

    def run(cost, allowed):
        while True:
            # reduced costs for maximisation: c_j - c_B B^-1 A_j
            cb = [cost[j] for j in basis]
            best = None
            for j in range(N):
                if not allowed(j) or j in basis:
                    continue
                red = cost[j] - sum(cb[i] * T[i][j] for i in range(m))
                if red > 0:
                    best = j
                    break  # Bland
            if best is None:
                return
            rows = [(T[i][-1] / T[i][best], basis[i], i) for i in range(m) if T[i][best] > 0]
            if not rows:
                raise RuntimeError('unbounded')
            pr = min(rows)[2]
            pivot(pr, best)

    cost1 = [Fr(0)] * n + [Fr(-1)] * m
    run(cost1, lambda j: True)
    if any(T[i][-1] != 0 for i in range(m) if basis[i] >= n):
        raise RuntimeError('infeasible')
    # drive zero artificials out of the basis (or drop redundant rows)
    for i in range(m):
        if basis[i] >= n:
            for j in range(n):
                if T[i][j] != 0 and j not in basis:
                    pivot(i, j)
                    break
    cost2 = cobj + [Fr(0)] * m
    run(cost2, lambda j: j < n)
    x = [Fr(0)] * n
    for i in range(m):
        if basis[i] < n:
            x[basis[i]] = T[i][-1]
    val = sum(c * v for c, v in zip(cobj, x))
    # dual: y solves y^T B = c_B over the basic columns, read from the artificial columns of the final tableau:
    # y_k = c_B . (column of artificial k in tableau) (B^-1 = artificial block), sign-adjusted for flipped rows.
    cb = [cost2[j] if basis[i] < n else Fr(0) for i, j in enumerate(basis)]
    y = [sum(cb[i] * T[i][n + k] for i in range(m)) for k in range(m)]
    return val, x, y


def main():
    b, D = int(sys.argv[1]), int(sys.argv[2])
    blocks = len(sys.argv) > 3 and sys.argv[3] == 'blocks'
    here = os.path.dirname(os.path.abspath(__file__))
    out = os.path.join(here, f"out_b{b}_D{D}{'_blk' if blocks else ''}.txt")
    if os.path.exists(out):
        print(open(out).read(), end='')
        return
    profs = list(partitions(b))
    mus = [mu for d in range(D) for mu in partitions(d)]
    rows, rhs, names = [], [], []
    for mu in mus:
        rows.append([Fr(F(mu, lam)) for lam in profs])
        rhs.append(EF(mu, b))
        names.append('F' + str(mu))
    if blocks:
        for mm in range(2, b):
            if b % mm == 0:
                rows.append([block_share(lam, b, mm) for lam in profs])
                rhs.append(Fr(factorial(b), factorial(b // mm) ** mm * mm ** b))
                names.append(f'block{mm}')
    # sanity: the model's own profile distribution satisfies every constraint
    q0 = [model_prob(lam, b) for lam in profs]
    assert sum(q0) == 1
    for row, rr, nm in zip(rows, rhs, names):
        assert sum(a * q for a, q in zip(row, q0)) == rr, nm
    # keep a maximal independent subset of the rows (exact elimination), in order
    keep, basisrows = [], []
    for k, row in enumerate(rows):
        v = row[:] + [rhs[k]]
        for (piv, br) in basisrows:
            if v[piv] != 0:
                f = v[piv] / br[piv]
                v = [a - f * c for a, c in zip(v, br)]
        nz = [j for j in range(len(profs)) if v[j] != 0]
        if nz:
            basisrows.append((nz[0], v))
            keep.append(k)
        else:
            assert v[-1] == 0, 'inconsistent'
    A = [rows[k] for k in keep]
    r = [rhs[k] for k in keep]
    pand = profs.index(tuple([1] * b))
    cobj = [Fr(0)] * len(profs)
    cobj[pand] = Fr(1)
    val, x, y = simplex_max(A, r, cobj)
    model = q0[pand]
    # dual polynomial P = sum y_k * row_k; check P >= 1[pand] on all profiles and E P = val
    P = [sum(y[i] * A[i][j] for i in range(len(A))) for j in range(len(profs))]
    dual_ok = all(P[j] >= (1 if j == pand else 0) for j in range(len(profs)))
    dual_val = sum(yi * ri for yi, ri in zip(y, r))
    deg = max((sum(eval(names[keep[i]][1:])) if names[keep[i]].startswith('F') else -1)
              for i in range(len(A)) if y[i] != 0) if any(y) else 0
    lines = [f"b={b} D={D}{' +blocks' if blocks else ''}: profiles {len(profs)}, constraints {len(rows)} "
             f"(independent {len(A)})",
             f"  model pandigital mass {float(model):.6e}; LP max {float(val):.6e} = {val if val.denominator < 10**12 else '...'};"
             f" ratio {float(val / model):.6e}",
             f"  dual check: P >= 1[pandigital] on every profile: {dual_ok}; E_model P = {float(dual_val):.6e}"
             f" (equals LP max: {dual_val == val}); dual uses degree up to {deg}",
             "  optimal support: " + "; ".join(f"{''.join(str(c) if c < 10 else '(' + str(c) + ')' for c in profs[j])}"
                                               f":{float(x[j]):.4g}" for j in range(len(profs)) if x[j] != 0),
             "  dual multipliers: " + "; ".join(f"{names[keep[i]]}={float(y[i]):.4g}" for i in range(len(A)) if y[i] != 0)]
    s = "\n".join(lines) + "\n"
    open(out, 'w').write(s)
    print(s, end='')


if __name__ == '__main__':
    main()
