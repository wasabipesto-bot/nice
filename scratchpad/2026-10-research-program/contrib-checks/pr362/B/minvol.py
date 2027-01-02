"""Referee B, pull request 362. Exact minimum of vol(E) over all alphabets at small b.

E = {t in [1/2, 199/200): floor(b t^2) in Z, floor(b t^3) in Z, floor(b t^2) != floor(b t^3)}.
Removing more letters only shrinks E, so the minimum over Z omitting at most k = floor(3b/10) letters of
{0..b-1} is the minimum over omitted sets D of size exactly k (letters that occur in no cell are useless
to the adversary).  Exhaustive over D for each b given; the minimiser is re-evaluated at 60 digits.
Also reports vol(E) for Z = everything (no omission) and the equal-digit volume.
Usage: python3 minvol.py b1 b2 ...
"""
import os
import sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from itertools import combinations
from decimal import Decimal
from fractions import Fraction as Q
from cells import cells, check_cells

TARGET = Decimal(3) / 800


def run(b):
    cs = cells(b)
    bad = check_cells(b, cs)
    k = (3 * b) // 10
    used = sorted({c[2] for c in cs} | {c[3] for c in cs})
    idx = {a: i for i, a in enumerate(used)}
    # float copy for the search, Decimal for the certificate
    fc = [(float(r - l), (1 << idx[x]) | (1 << idx[y]), x != y) for (l, r, x, y) in cs]
    eqvol = sum((r - l) for (l, r, x, y) in cs if x == y)
    full = sum((r - l) for (l, r, x, y) in cs if x != y)
    best, bestD = 9.0, None
    kk = min(k, len(used))
    for D in combinations(range(len(used)), kk):
        m = 0
        for i in D:
            m |= 1 << i
        v = 0.0
        for (ln, mk, ne) in fc:
            if ne and not (mk & m):
                v += ln
        if v < best:
            best, bestD = v, D
    Dl = [used[i] for i in bestD]
    exact = sum((r - l) for (l, r, x, y) in cs if x != y and x not in Dl and y not in Dl)
    err = Decimal(10) ** (-55) * len(cs)
    ok = exact - err >= TARGET
    print(f"b={b} k={k} cells={len(cs)} badcells={bad} letters_used={len(used)} "
          f"vol(E,no omission)={full:.12f} equal-digit vol={eqvol:.12f} "
          f"min vol(E)={exact:.15f} (+-{err:.0e}) at D={Dl}  >=3/800: {ok}", flush=True)


if __name__ == "__main__":
    for a in sys.argv[1:]:
        run(int(a))
