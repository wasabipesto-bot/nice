"""Exhaustive check of Lemma W of W3/C4-PROVE.md at small bases.

For each base b in the given list (s >= 1) the script takes EVERY prefix x in [U/b, U)
that is a multiple of b^h (W1) and for which some digit a in 1..b-1 and some kappa in {0,1}
satisfy (W2):  a*b^(2L-1-kappa) <= (xB)^2  and  (xB+B-1)^2 < (a+1)*b^(2L-1-kappa),
and EVERY suffix y < B with (W3):  a/b <= frac(psi(x,y)) < (a+1)/b,
psi = (3*x*y^2*B + y^3)/N, tested exactly as  a*N <= b*r < (a+1)*N,  r = (3xy^2B + y^3) mod N.
On each such pair it evaluates the pinned definitions (pinned.py) and counts a violation if
  the first entry of commonTop b ((xB)^2) ((xB+B-1)^2) s is not a,  or
  dig b (n^3) (L+s-1) is not a,  or  join_passes(b, x, y) is true.
It also counts how many of these pairs satisfy (i), (ii), (iii) of Lemma 1.1 (pairs that only
the window removes).
Usage: python3 -I lemma_w_check.py b [b ...]
"""
import os
import sys
import time

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import pinned as P


def run(b):
    t0 = time.time()
    L = P.root_len(b)
    s = L // 2
    e = L - 2 * s
    if s == 0:
        print("b=%d s=0: nothing to check" % b)
        return
    h = (s + e + 1) // 2
    B, U = b ** s, b ** (L - s)
    N = U * B * B
    step = b ** h
    iv, R = P.length_interval(b), P.residues(b)
    n_w12 = n_pairs = n_w3 = bad = n_fc = 0
    kappas = set()
    x = ((U // b + step - 1) // step) * step
    while x < U:
        lo_sq, hi_sq = (x * B) ** 2, (x * B + B - 1) ** 2
        found = None
        for kappa in (0, 1):
            unit = b ** (2 * L - 1 - kappa)
            a = lo_sq // unit
            if 1 <= a <= b - 1 and hi_sq < (a + 1) * unit:
                found = (a, kappa)
                break
        if found:
            a, kappa = found
            kappas.add(kappa)
            n_w12 += 1
            c3 = 3 * x * B
            D = P.D_list(b, x)
            d_ok = len(set(D)) == len(D)
            for y in range(B):
                n_pairs += 1
                r = (c3 * y * y + y ** 3) % N
                if a * N <= b * r < (a + 1) * N:
                    n_w3 += 1
                    ct = P.common_top(b, lo_sq, hi_sq, s)
                    n = x * B + y
                    if (not ct or ct[0] != a or P.dig(b, n ** 3, L + s - 1) != a
                            or P.join_passes(b, x, y)):
                        bad += 1
                    if d_ok and iv[0] <= n < iv[1] and (x + y) % (b - 1) in R:
                        E = P.E_list(b, y)
                        F = E + D
                        if len(set(F)) == len(F):
                            n_fc += 1
        x += step
    print("b=%d L=%d s=%d e=%d h=%d kappa seen=%s  prefixes with (W1),(W2): %d  pairs scanned: %d  "
          "pairs with (W3): %d  of these with (i),(ii),(iii): %d  violations of Lemma W: %d  sec=%.1f"
          % (b, L, s, e, h, sorted(kappas), n_w12, n_pairs, n_w3, n_fc, bad, time.time() - t0))
    sys.stdout.flush()


if __name__ == "__main__":
    for arg in sys.argv[1:]:
        run(int(arg))
