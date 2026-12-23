#!/usr/bin/env python3
"""Split-histogram variant of P6: separate weightings on the digits of n^2 and of n^3.
Vector of n: (h2_1..h2_{b-1}, h3_1..h3_{b-1}) with h2_d (h3_d) = number of digits d in n^2 (n^3); the counts of 0
are determined by the (constant) digit lengths. Trivial lattice: {(v, v') : sum d v_d = 0, sum d v'_d = 0 mod b-1},
index (b-1)^2 in Z^(2b-2). Output 'CERT2S b Q r | n_0 .. n_K | subsets' with gcd of (2b-2)-minors = (b-1)^2.
Usage: split_gen.py B_MIN B_MAX OUT   (root classes mod b-1 only)"""
import random, sys
sys.path.insert(0, __file__.rsplit('/', 1)[0] if '/' in __file__ else '.')
from gen2 import interval, roots_mod_m, certify


def hist2(n, b):
    out = []
    for x in (n * n, n ** 3):
        h = [0] * b
        while x:
            x, d = divmod(x, b)
            h[d] += 1
        out.append(h)
    return out


def main():
    bmin, bmax, outf = int(sys.argv[1]), int(sys.argv[2]), sys.argv[3]
    with open(outf, 'w') as f:
        for b in range(bmin, bmax + 1):
            iv = interval(b)
            if iv is None or not roots_mod_m(b):
                continue
            lo, hi = iv
            m = b - 1
            rng = random.Random(31337 * b)
            nf = 0
            for r in roots_mod_m(b):
                first = lo + ((r - lo) % m)
                size = (hi - first) // m + 1
                want = 2 * b + 40
                ts = list(range(size)) if size <= want else rng.sample(range(size), want)
                ns = [first + m * t for t in ts]
                h2, h3 = hist2(ns[0], b)
                vecs = []
                for n in ns[1:]:
                    g2, g3 = hist2(n, b)
                    vecs.append([g2[d] - h2[d] for d in range(1, b)] + [g3[d] - h3[d] for d in range(1, b)])
                subsets, err = certify(vecs, m * m, rng)
                if subsets is None:
                    nf += 1
                    f.write(f"FAIL {b} {m} {r} size={size} {err}\n")
                else:
                    f.write(f"CERT2S {b} {m} {r} | " + " ".join(map(str, ns)) + " | "
                            + " ; ".join(" ".join(str(i + 1) for i in S) for S in subsets) + "\n")
                f.flush()
            f.write(f"DONE {b} fails={nf}\n")


if __name__ == '__main__':
    main()
