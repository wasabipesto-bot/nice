#!/usr/bin/env python3
"""Template experiment for the uniform route (report, section 'The route through templates').

For every 0/1 polynomial R with R(0) = 1 and degree <= D, compute the coefficient multisets of R^2 and R^3.
Pairs (R, R') with the same number of ones and the same multiset of nonzero coefficients of R^2 give the vector
  H(R^3) - H(R'^3),  H(Q) = sum over nonzero coefficients c of Q of e_c  (label 0 dropped),
which lies in the difference lattice of every root class once the template lemma applies.
Question: the largest B such that every e_{c+1} - e_c - e_1 (1 <= c < B) lies in the lattice T_D spanned by
these vectors (then T_D contains the whole kernel L_B of v -> sum c v_c on labels 1..B).
Usage: template.py D [COEFMAX]   (COEFMAX: 1 for 0/1 polynomials, 2 for coefficients 0..2)
"""
import itertools
import sys
from collections import defaultdict


def conv(a, b):
    out = [0] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        if x:
            for j, y in enumerate(b):
                if y:
                    out[i + j] += x * y
    return out


def egcd(a, b):
    x0, y0, x1, y1 = 1, 0, 0, 1
    while b:
        q, a, b = a // b, b, a % b
        x0, x1 = x1, x0 - q * x1
        y0, y1 = y1, y0 - q * y1
    if a < 0:
        a, x0, y0 = -a, -x0, -y0
    return a, x0, y0


class HNF:
    """Row Hermite basis; columns processed in the order given by `order` (list of column indices)."""

    def __init__(self, order):
        self.order = order
        self.rows = {}

    def add(self, v):
        v = dict((c, x) for c, x in v.items() if x)
        for c in self.order:
            x = v.get(c, 0)
            if not x:
                continue
            if c not in self.rows:
                if x < 0:
                    v = {k: -y for k, y in v.items()}
                self.rows[c] = v
                return True
            r = self.rows[c]
            a = r[c]
            g, s, t = egcd(a, x)
            keys = set(r) | set(v)
            nr = {k: s * r.get(k, 0) + t * v.get(k, 0) for k in keys}
            nv = {k: (a // g) * v.get(k, 0) - (x // g) * r.get(k, 0) for k in keys}
            self.rows[c] = {k: y for k, y in nr.items() if y}
            v = {k: y for k, y in nv.items() if y}
        return False


def main():
    D = int(sys.argv[1])
    cmax = int(sys.argv[2]) if len(sys.argv) > 2 else 1
    groups = defaultdict(list)
    for tail in itertools.product(range(cmax + 1), repeat=D):
        R = [1] + list(tail)
        R2 = conv(R, R)
        R3 = conv(R2, R)
        key = (tuple(sorted(R)), tuple(sorted(x for x in R2 if x)))
        h = defaultdict(int)
        for c in R3:
            if c:
                h[c] += 1
        groups[key].append(dict(h))
    vecs = []
    maxlab = 0
    for key, hs in groups.items():
        h0 = hs[0]
        for h in hs[1:]:
            v = defaultdict(int)
            for c, x in h.items():
                v[c] += x
            for c, x in h0.items():
                v[c] -= x
            v = {c: x for c, x in v.items() if x}
            if v:
                vecs.append(v)
                maxlab = max(maxlab, max(v))
    order = list(range(maxlab, 0, -1))  # high labels first
    H = HNF(order)
    for v in vecs:
        H.add(v)
    # L_B subset of T iff the pivots at labels 2..B exist and equal 1
    B = 1
    while B + 1 <= maxlab and (B + 1) in H.rows and H.rows[B + 1][B + 1] == 1:
        B += 1
    c = 9
    while c <= maxlab and c in H.rows and H.rows[c][c] == 1:
        c += 1
    print(f"unit pivots at every label 9..{c - 1}; first label >= 9 without a unit pivot: {c}")
    pivots = sorted(H.rows)
    nonunit = [(c, H.rows[c][c]) for c in pivots if H.rows[c][c] != 1]
    print(f"D={D} coefmax={cmax} polynomials={(cmax + 1) ** D} groups={len(groups)} "
          f"difference_vectors={len(vecs)} max_label={maxlab} rank={len(H.rows)}")
    print(f"largest B with L_B in T: {B}")
    print(f"labels without a pivot (<= 60): {[c for c in range(1, min(maxlab, 60) + 1) if c not in H.rows]}")
    print(f"non-unit pivots (label, pivot) first 20: {nonunit[:20]}")


if __name__ == "__main__":
    main()
