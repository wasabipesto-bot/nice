#!/usr/bin/env python3
"""Method 1 of W2/P6-TEMPLATES.md section 7: certificates for every admissible b in [BLO, BHI] with K >= 640.

For each root class r of b it draws members n = A*b^K + Y of the class, A uniform in [A0, A1] (A0 = ceil(b^theta0),
A1 = largest A with (A + 1) b^K <= hi(I_b)), Y uniform in [0, b^L) with Y = r - A (mod b - 1), L = 20; it computes the
histograms of n^2, n^3 exactly, the Phi-images (v_2, v_5, phi_1, phi_2, s) of the differences h(n_i) - h(n_0), and
stops as soon as they span a rank-5 lattice of determinant 3 (= M).  At most LIMIT members per class; a class not
certified within LIMIT is listed as NOCERT, never retried.
Output lines:  CERT b r K | A_0:Y_0 A_1:Y_1 ...   (n_i = A_i b^K + Y_i, decimal)   or   NOCERT b r K draws
Usage: cert.py BLO BHI SEED LIMIT OUT [ONLY]   (ONLY: file whose NOCERT lines name the classes to treat; second pass)"""
import os
import random
import sys
import time

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import construct as C  # noqa: E402
from gap import interval  # noqa: E402
from hybrid import lattice_det5  # noqa: E402

L = 20


def main():
    blo, bhi, seed, limit, out = int(sys.argv[1]), int(sys.argv[2]), int(sys.argv[3]), int(sys.argv[4]), sys.argv[5]
    rng = random.Random(seed)
    only = None
    if len(sys.argv) > 6:
        only = set()
        for ln in open(sys.argv[6]):
            w = ln.split()
            if w and w[0] == "NOCERT":
                only.add((int(w[1]), int(w[2])))
    t0 = time.time()
    nb = nc = ncert = 0
    nocert = []
    with open(out, "w") as f:
        for b in range(blo, bhi + 1):
            if b % 5 == 1 or b % 4 == 3:
                continue
            if only is not None and not any(bb == b for bb, _ in only):
                continue
            m, K, A0, roots = C.base_data(b)
            assert K >= 640
            lo, hi = interval(b)
            assert A0 * b ** K >= lo
            A1 = hi // b ** K - 1
            assert A1 >= A0 and (A1 + 1) * b ** K <= hi
            nb += 1
            for r in roots:
                if only is not None and (b, r) not in only:
                    continue
                nc += 1
                mem, hs, imgs, d = [], [], [], 0
                while len(mem) < limit and d != 3:
                    A = rng.randint(A0, A1)
                    Y = rng.randrange(b ** L)
                    Y -= (Y - (r - A)) % m
                    if Y < 0:
                        Y += m
                    n = A * b ** K + Y
                    assert n % m == r % m and lo <= n < hi
                    h = C.hist(n, b)  # asserts n in I_b by the digit count
                    mem.append((A, Y))
                    hs.append(h)
                    if len(hs) > 1:
                        imgs.append(C.Phi(C.vsub(h, hs[0]), b))
                        if len(imgs) >= 5:
                            d = lattice_det5(imgs)
                if d == 3:
                    ncert += 1
                    f.write(f"CERT {b} {r} {K} | " + " ".join(f"{a}:{y}" for a, y in mem) + "\n")
                else:
                    nocert.append((b, r))
                    f.write(f"NOCERT {b} {r} {K} {len(mem)}\n")
            f.flush()
    with open(out + ".summary", "w") as g:
        g.write(f"range {blo}-{bhi} seed {seed} draw_limit {limit} L {L}\n")
        g.write(f"bases {nb} classes {nc} certified {ncert} not_certified {len(nocert)}\n")
        g.write("not_certified_list " + " ".join(f"{b}:{r}" for b, r in nocert) + "\n")
        g.write(f"wall_s {time.time() - t0:.1f}\n")


if __name__ == "__main__":
    main()
