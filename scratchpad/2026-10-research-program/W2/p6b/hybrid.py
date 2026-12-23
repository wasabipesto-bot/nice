#!/usr/bin/env python3
"""Hybrid certificate for one base b below the proof's threshold (cost sample).

For each root class r of b:
  1. the cube-template pairs of the families F1, F2, F0 for every label t in {4, 6, 7, 9, ..., b-1}, members
     A b^K + u b^H + R(b^g) with g = 4, H = 4(3 deg R' + 1) (no slot lemma assumed): the actual difference of histograms is
     computed by exact arithmetic and compared with tau_t;
  2. random members of the class until the Phi-images of their differences generate
     M = {(p, q, a, c, s) : a + 2c = s (b - 1) mod 3} (rank 5, determinant 3).
If every tau_t is matched and M is generated, then Lambda_C contains T* and maps onto M, so Lambda_C = Lambda_triv
(Proposition 4 of W2/P6-TEMPLATES.md): P6(b, C) holds.
With --phi-only, step 1 is skipped (for K >= 640 it is Proposition 5(a), proved).
Usage: hybrid.py [--phi-only] b [b ...]"""
import os
import random
import sys
import time
from fractions import Fraction

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import construct as C  # noqa: E402
from gap import interval  # noqa: E402


def lattice_det5(rows):
    """|det| of the Z-span of integer 5-vectors if rank 5, else 0 (integer row reduction)"""
    rows = [list(r) for r in rows if any(r)]
    basis = []
    for col in range(5):
        piv = [r for r in rows if r[col] != 0]
        rest = [r for r in rows if r[col] == 0]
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
                    rest.append(r2)
            piv = new
        if not piv:
            return 0
        basis.append(piv[0])
        rows = rest
    d = 1
    for i, r in enumerate(basis):
        d *= abs(r[i])
    return d


def main():
    rng = random.Random(11)
    args = sys.argv[1:]
    phi_only = "--phi-only" in args
    args = [a for a in args if a != "--phi-only"]
    for b in map(int, args):
        t0 = time.time()
        m, K, A, roots = C.base_data(b)
        lo, hi = interval(b)
        g, H = 4, 56
        for r in roots:
            t1 = time.time()
            mism = []
            fit = True
            for t in ([] if phi_only else list(range(4, 8)) + list(range(9, m + 1))):
                if t == 5:
                    continue
                R, Rp, pred = C.families(t)
                u = (r - A - sum(R.values())) % m
                Hf = g * (3 * max(Rp) + 1)
                n1 = C.member(b, A, K, R, g, [(u, Hf)])
                n2 = C.member(b, A, K, Rp, g, [(u, Hf)])
                if not (lo <= n1 < hi and lo <= n2 < hi):
                    fit = False
                    break
                v = C.vsub(C.hist(n1, b), C.hist(n2, b))
                if v != pred:
                    mism.append(t)
            t2 = time.time()
            imgs = []
            href = None
            tries = 0
            d = 0
            while d != 3 and tries < 200:
                n = rng.randrange(lo, hi)
                n -= (n - r) % m
                if n < lo:
                    n += m
                if n >= hi:
                    continue
                h = C.hist(n, b)
                tries += 1
                if href is None:
                    href = h
                    continue
                imgs.append(C.Phi(C.vsub(h, href), b))
                if len(imgs) >= 5:
                    d = lattice_det5(imgs)
            t3 = time.time()
            ok = fit and not mism and d == 3
            print(f"b={b} r={r} fit={fit} tau_mismatches={len(mism)} first={mism[:5]} random_members={tries} det={d} "
                  f"{'CERT' if ok else 'NO'} tau_s={t2 - t1:.2f} phi_s={t3 - t2:.2f}", flush=True)
        print(f"b={b} total_s={time.time() - t0:.1f}", flush=True)


if __name__ == "__main__":
    main()
