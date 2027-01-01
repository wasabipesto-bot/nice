"""PR 328 referee A: exact rational check of the cell counts against 4wn (CTWeights).

Own program, written from the definitions as printed:
  window(xi, N, x, w) = {j in Z : x <= (j + xi)/N < x + w}  (enumerated directly, then compared with the
  ceiling form Ico ceil(N x - xi) ceil(N (x + w) - xi));  start w s = 1/2 + s w;  w = 1/(4M);
  weight s = #window(start s, w) / #window(1/2, 1/4), with Lean's x/0 = 0.
Checks per case: union of the M cell windows = the window of I, disjoint; |n_s - 4wn| < 1 + 4w <= 2;
n >= N/8; |weight_s - 4w| <= 16/N for s < M AND for s = M, M+1 (Lean's statement is for every j : N);
sum_{s<M} |weight_s - 4w| <= 4/(Nw); the worst weighted error over values in [-4, 4] <= 16/(Nw).
Mutants at the end.  Standard library only; size limit: at most 20000 cases.
"""
from fractions import Fraction as Q
from math import ceil, floor

HALF, QUART = Q(1, 2), Q(1, 4)
LIMIT = 20000


def window(xi, n, x, w):
    lo, hi = n * x - xi, n * (x + w) - xi
    js = [j for j in range(floor(lo) - 2, ceil(hi) + 3) if x <= (j + xi) / n < x + w]
    assert js == list(range(ceil(lo), ceil(hi))), (xi, n, x, w)
    return js


def div(a, b):
    return Q(0) if b == 0 else Q(a) / Q(b)


def case(n, xi, m):
    w = Q(1, 4 * m)
    whole = window(xi, n, HALF, QUART)
    cells = [window(xi, n, HALF + s * w, w) for s in range(m + 2)]
    inside = [j for s in range(m) for j in cells[s]]
    assert sorted(inside) == whole and len(set(inside)) == len(inside)
    cnt = len(whole)
    res = {"n": cnt, "counts": [len(c) for c in cells[:m]]}
    dev = [abs(len(cells[s]) - 4 * w * cnt) for s in range(m + 2)]
    res["dev"] = max(dev[:m])
    wt = [div(len(cells[s]), cnt) for s in range(m + 2)]
    err = [abs(x - 4 * w) for x in wt]
    res["cell"] = max(err) / (Q(16) / n)          # ratio to the bound of cell_error, all j <= M+1
    res["sum"] = sum(err[:m]) / (Q(4) / (n * w))  # ratio to weight_error's bound
    worst = sum(4 * e for e in err[:m])           # sup over |v_s| <= 4 of |sum (wt_s - 4w) v_s|
    res["rep"] = worst / (Q(16) / (n * w))
    res["nw"] = n * w
    res["nlow"] = cnt >= n / 8
    res["devok"] = all(d < 1 + 4 * w for d in dev) and 1 + 4 * w <= 2
    res["cells"] = cells
    return res


def shifts(n, m):
    w = Q(1, 4 * m)
    out = [Q(0), Q(1, 3), Q(-7, 4), Q(13, 5), Q(99, 100), Q(5, 2)]
    for s in range(m + 1):                       # exact boundary hits, both end points included
        x = n * (HALF + s * w)
        out.append(x - floor(x))
    return out


def main():
    total = bad = unequal = hits = 0
    maxima = {"dev": Q(0), "cell": Q(0), "sum": Q(0), "rep": Q(0)}
    for m in (1, 2, 3, 4, 5, 7, 12):
        w = Q(1, 4 * m)
        ns = [8 * m, 8 * m + Q(1, 3), 8 * m + Q(5, 7), 9 * m + Q(2, 3), 12 * m + Q(1, 2),
              16 * m - Q(1, 9), 24 * m + Q(11, 13), Q(1000) + Q(2, 7), Q(4097, 3)]
        for n in ns:
            assert n * w >= 2
            for xi in shifts(n, m):
                total += 1
                assert total <= LIMIT
                r = case(n, xi, m)
                ok = r["devok"] and r["nlow"] and r["cell"] <= 1 and r["sum"] <= 1 and r["rep"] <= 1
                bad += not ok
                unequal += len(set(r["counts"])) > 1
                # a boundary hit: some sample point lies exactly on a cell boundary 1/2 + s w, s = 0..M
                pts = {(j + xi) / n for j in range(ceil(n / 2 - xi) - 1, ceil(3 * n / 4 - xi) + 1)}
                hits += any(HALF + s * w in pts for s in range(m + 1))
                for k in maxima:
                    maxima[k] = max(maxima[k], r[k])
    print(f"valid grids (Mw=1/4, Nw>=2): {total} cases, {bad} failures, {unequal} unequal count vectors, "
          f"{hits} with a sample point exactly on a cell boundary")
    print(f"  max |n_s - 4wn| = {maxima['dev']} (= {float(maxima['dev']):.4f}; bound 1+4w <= 2)")
    print(f"  max ratio to 16/N (cells s = 0..M+1): {float(maxima['cell']):.4f}")
    print(f"  max ratio to 4/(Nw): {float(maxima['sum']):.4f};  max ratio to 16/(Nw): {float(maxima['rep']):.4f}")

    # the notes' own cases, zero shift, three cells
    print("N=24, xi=0, M=3:", case(Q(24), Q(0), 3)["counts"], " N=28:", case(Q(28), Q(0), 3)["counts"])
    r = case(Q(28), Q(0), 3)
    print("  N=28 weights:", [str(Q(c, r['n'])) for c in r["counts"]], "against 4w = 1/3")
    # both end cells, a boundary hit at 1/2 and one at 3/4 (3/4 excluded, 1/2 included)
    n, m = Q(40), 5
    r = case(n, Q(0), m)
    print(f"N=40, xi=0, M=5: window {r['cells'][0][0]}..{r['cells'][m - 1][-1]}, counts {r['counts']}, "
          f"first point t={Q(r['cells'][0][0], 40)}, the point t=3/4 (j=30) in window: "
          f"{30 in window(Q(0), n, HALF, QUART)}, in cell M: {30 in r['cells'][m]}")

    # the notes' case set, rebuilt from its description (M = 1..10, N = 8M + 5k/3 for k < 12, six shifts)
    tot = une = badn = 0
    for m in range(1, 11):
        for k in range(12):
            n = 8 * m + Q(5 * k, 3)
            for xi in (Q(0), Q(1, 3), Q(-7, 4), Q(13, 5), n / 2 - floor(n / 2), 3 * n / 4 - floor(3 * n / 4)):
                r = case(n, xi, m)
                tot += 1
                une += len(set(r["counts"])) > 1
                badn += not (r["devok"] and r["nlow"] and r["cell"] <= 1 and r["sum"] <= 1 and r["rep"] <= 1)
    print(f"notes' case set rebuilt: {tot} cases, {une} unequal count vectors, {badn} failures")

    print("MUTANTS")
    # M1: factor four dropped in the weight target (w in place of 4w): must fail 16/N
    fails = 0
    for m in (2, 3, 5, 12):
        n = Q(1000) + Q(2, 7)
        r = case(n, Q(1, 3), m)
        w = Q(1, 4 * m)
        fails += max(abs(Q(c, r["n"]) - w) for c in r["counts"]) > Q(16) / n
    print(f"  M1 weight target w in place of 4w: fails 16/N in {fails} of 4 cases")
    # M2: count weights equal to 4w exactly (no replacement cost): fails on the notes' unequal example
    r = case(Q(28), Q(0), 3)
    v = [Q(4), Q(-4), Q(-4)]
    d = sum(Q(c, r["n"]) * x for c, x in zip(r["counts"], v)) - sum(Q(1, 3) * x for x in v)
    print(f"  M2 count weights = 4w exactly: N=28 difference with v=(4,-4,-4) is {d} (nonzero: fails); "
          f"bound 16/(Nw) = {Q(16) / (Q(28) * Q(1, 12))}")
    print("  (equal weights 1/M ARE 4w, since Mw = 1/4: that mutant is the same object, not a mutant)")
    # M3: Nw below 2, Lean's x/0 = 0 convention: do the three weight bounds fail?
    tot3 = fail3 = 0
    for m in (1, 2, 3, 5, 12):
        w = Q(1, 4 * m)
        for n in (Q(1, 2), Q(3), Q(7), Q(79, 10), 8 * m - Q(1, 100), Q(1, 2) / w, Q(3, 2) / w, 2 / w - Q(1, 1000)):
            if n * w >= 2:
                continue
            for xi in shifts(n, m):
                tot3 += 1
                r = case(n, xi, m)
                fail3 += not (r["cell"] <= 1 and r["sum"] <= 1 and r["rep"] <= 1)
    print(f"  M3 Nw < 2: {tot3} cases, {fail3} failures of the three bounds (none = room: the bounds do not need Nw >= 2)")


if __name__ == "__main__":
    main()
