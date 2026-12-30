"""Referee A, PR 266, second run: centre mutant at a live deadline s = j + ceil(b/20) (so 8s <= b where possible),
equality cases on legal paths (positive mass), and a search for equality on real root paths at p = 5.
Imports the definitions of ref_a.py (same folder)."""
import os, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from fractions import Fraction as F
from itertools import product
import ref_a as A


def run(label, p, R, j, rows):
    b = p * R
    s = j + -(-b // 20)
    out = {"paths": 0, "bad": 0, "detect_fail": 0, "centre_mutant_fail": 0, "equality_legal": 0,
           "strict_mutant_fail_legal": 0, "s": s, "8s<=b": 8 * s <= b}
    for row in rows:
        out["paths"] += 1
        if not A.is_bad(p, R, row, j):
            continue
        out["bad"] += 1
        D = max(abs(x) for x in A.bin_devs(p, R, row, j, s))
        if D < F(1, 10):
            out["detect_fail"] += 1
        Dm = max(abs(x) for x in A.bin_devs(p, R, row, j, s, centre_at=s))
        if Dm < F(1, 10):
            out["centre_mutant_fail"] += 1
        if A.mass_product(p, R, row) > 0 and D == F(1, 10):
            out["equality_legal"] += 1
            if not D > F(1, 10):
                out["strict_mutant_fail_legal"] += 1
    print(label, out)


def main():
    for (p, R, j) in [(5, 4, 1), (5, 4, 2), (20, 2, 1), (7, 3, 2), (2, 5, 2)]:
        run(f"synthetic p={p} R={R} j={j}", p, R, j,
            ([list(r) for r in product(range(p * R), repeat=2 * j)]))
    for (p, R, j, a0) in [(11, 3, 3, 2), (13, 4, 3, 2), (17, 4, 3, 2), (23, 3, 3, 2), (13, 2, 3, 5)]:
        run(f"roots p={p} R={R} j={j} a0={a0}", p, R, j, list(A.roots(p, R, j, a0)))
    hits = []
    for R in (4, 8, 12):
        for j in range(1, 6):
            for a0 in range(1, 5):
                for row in A.roots(5, R, j, a0):
                    if A.mass_product(5, R, row) > 0:
                        g = max(A.density(5 * R, j) - F(A.spare(5, R, row, c), 5) for c in range(R))
                        if g == F(1, 10):
                            hits.append((R, j, a0, row))
    print("equality on positive-mass root paths at p=5, R in (4,8,12), j<=5, all a0:", len(hits),
          hits[:3])
    print("paths enumerated:", A.used_paths)


if __name__ == "__main__":
    main()
