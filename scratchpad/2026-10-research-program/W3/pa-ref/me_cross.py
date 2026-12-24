#!/usr/bin/env python3
# Referee: recomputation of the table of section 3.5 of W3/P4-TBA.md in the AUTHOR's convention (marks at the
# levels e*m, sharp, patterns g levels below; b = 6, m = 8, s = 2), with my own code, written after my own test
# (me_ref.py) had given its results and after I had read his program.  Digits are taken from the base-b digit
# list of the number (not by division by a power as in his program); the distance is computed over all cells.
import sys, itertools

def digits(v, b, upto):
    out = []
    for _ in range(upto + 1):
        v, r = divmod(v, b)
        out.append(r)
    return out

def tv_joint(samples, nm, npat, b, X):
    # samples: dict {(marks..., patterns...): count}; distance to (law of marks) x uniform on b^npat cells
    marg = {}
    for k, c in samples.items():
        marg[k[:nm]] = marg.get(k[:nm], 0) + c
    tot = 0.0
    for mk, mc in marg.items():
        e = mc / b ** npat
        for pat in itertools.product(range(b), repeat=npat):
            tot += abs(samples.get(mk + pat, 0) - e)
    return tot / (2 * X)

def main():
    b, m, s = 6, 8, 2
    X = b ** (m - s)
    fibres = [(1, 7), (1, 6), (5, 7), (5, 6), (2, 7), (3, 7), (4, 7)]
    G = 7
    res = {}
    for (H, a) in fibres:
        A = {g: {} for g in range(1, G + 1)}; B = {g: {} for g in range(1, G + 1)}; C = {g: {} for g in range(1, G + 1)}
        for x in range(X):
            n = H * b ** m + x * b ** s + a
            d2 = digits(n * n, b, 2 * m)
            d3 = digits(n * n * n, b, 3 * m)
            m2 = d2[2 * m]; m3 = d3[3 * m]
            for g in range(1, G + 1):
                p2 = d2[2 * m - g]; p3 = d3[3 * m - g]
                k = (m2, p3); A[g][k] = A[g].get(k, 0) + 1
                k = (m3, p2); B[g][k] = B[g].get(k, 0) + 1
                k = (m2, m3, p2, p3); C[g][k] = C[g].get(k, 0) + 1
        for g in range(1, G + 1):
            res[(H, a, g)] = (tv_joint(A[g], 1, 1, b, X), tv_joint(B[g], 1, 1, b, X), tv_joint(C[g], 2, 2, b, X))
    print("b=6 m=8 s=2 X=%d ; ranges over the seven fibres %s" % (X, fibres))
    print(" g | mark (2,2m) x pattern (3,3m-g) | mark (3,3m) x pattern (2,2m-g) | two marks x two patterns")
    for g in range(1, G + 1):
        cols = []
        for c in range(3):
            vals = [res[(H, a, g)][c] for (H, a) in fibres]
            cols.append("%.4f - %.4f" % (min(vals), max(vals)))
        print(" %d | %s | %s | %s" % (g, cols[0], cols[1], cols[2]))
    print("single fibres, g = 1..4, three columns:")
    for (H, a) in fibres:
        print("  H=%d a=%d: " % (H, a) + " ; ".join("%.4f %.4f %.4f" % res[(H, a, g)] for g in range(1, 5)))

main()
