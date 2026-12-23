#!/usr/bin/env python3
"""Square pairs: polynomials R, R' with nonnegative coefficients <= cmax, degree <= D, the same multiset of nonzero
coefficients (and R(0), R'(0) >= 1).  delta = multiset(nonzero coeffs of R^2) - multiset(... of R'^2).
psi(delta) = (delta_2, delta_5, sum_{s = 1 mod 3} delta_s, sum_{s = 2 mod 3} delta_s).
Prints, for each psi value reached, the pair with the smallest max{s : delta_s != 0}, and checks whether the psi values
of pairs with that max <= S generate J = {(p, q, a, c) : a + 2c = 0 mod 3}.
Usage: sqpairs.py D cmax"""
import itertools
import sys
from collections import Counter


def conv(a, b):
    out = [0] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        if x:
            for j, y in enumerate(b):
                if y:
                    out[i + j] += x * y
    return out


def hnf_rank_index(vecs):
    """Return (rank, |det of the row lattice| if full rank 4) by integer row reduction."""
    rows = [list(v) for v in vecs if any(v)]
    basis = []
    col = 0
    n = 4
    for col in range(n):
        piv = [r for r in rows if r[col] != 0]
        rows = [r for r in rows if r[col] == 0]
        while len(piv) > 1:
            piv.sort(key=lambda r: abs(r[col]))
            p = piv[0]
            new = [p]
            for r in piv[1:]:
                q = r[col] // p[col]
                r2 = [x - q * y for x, y in zip(r, p)]
                if r2[col] != 0:
                    new.append(r2)
                elif any(r2):
                    rows.append(r2)
            piv = new
        if piv:
            basis.append(piv[0])
    det = 1
    for b in basis:
        det *= abs(b[basis.index(b) if False else 0] if False else 1)
    # recompute determinant from pivots
    det = 1
    for i, b in enumerate(basis):
        # pivot column = first nonzero
        pc = next(k for k, x in enumerate(b) if x)
        det *= abs(b[pc])
    return len(basis), det


def main():
    D, cmax = int(sys.argv[1]), int(sys.argv[2])
    groups = {}
    for tail in itertools.product(range(cmax + 1), repeat=D):
        R = [1] + list(tail)
        while R[-1] == 0:
            R.pop()
        if R[::-1] < R:
            continue
        key = tuple(sorted(x for x in R if x))
        R2 = conv(R, R)
        groups.setdefault(key, []).append((tuple(R), Counter(x for x in R2 if x)))
    best = {}
    for key, lst in groups.items():
        for (Ra, ha), (Rb, hb) in itertools.combinations(lst, 2):
            d = Counter(ha)
            d.subtract(hb)
            d = {s: x for s, x in d.items() if x}
            if not d:
                continue
            S = max(d)
            psi = (d.get(2, 0), d.get(5, 0), sum(x for s, x in d.items() if s % 3 == 1),
                   sum(x for s, x in d.items() if s % 3 == 2))
            for sg in (1, -1):
                ps = tuple(sg * x for x in psi)
                cand = (S, len(Ra) + len(Rb), Ra, Rb, sg, d)
                if ps not in best or cand[:2] < best[ps][:2]:
                    best[ps] = cand
    for S in range(1, 40):
        vecs = [ps for ps, c in best.items() if c[0] <= S]
        r, det = hnf_rank_index(vecs)
        print(f"S={S}: psi values {len(vecs)}, rank {r}, index {det}")
        if r == 4 and det == 3:
            break
    show = sorted(best.items(), key=lambda kv: (kv[1][0], kv[1][1]))[:40]
    for ps, (S, L, Ra, Rb, sg, d) in show:
        print("psi", ps, "S", S, "R", "".join(map(str, Ra)), "R'", "".join(map(str, Rb)), "sign", sg,
              "delta", sorted(d.items()))


if __name__ == "__main__":
    main()
