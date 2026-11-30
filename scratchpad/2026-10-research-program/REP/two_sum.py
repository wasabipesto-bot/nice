#!/usr/bin/env python3
"""REP.1 (2026-11-30): does conditioning on EACH power's digit sum (n^2 mod b-1 and n^3 mod b-1), instead of only on
their total, change the predicted number of strings with d missing digits? Exact count over all strings of L2 + L3 = b
uniform digits by a dynamic programme over the symbols 0..b-1 with a defect budget (at most DMAX missing symbols, hence
at most DMAX extra copies), tracking how many digits went to the square's part, the square's part sum and the cube's
part sum mod b-1. Output per base: P(d | both sums) / P(d | total sum), averaged over the residues r of n mod b-1.
The leading and low digits' structure is left out on purpose: this isolates the digit-sum split."""
import sys, math, numpy as np
from math import factorial as F
DMAX = 3
def lens(b):
    k, r = b // 5, b % 5
    return {0: (2*k, 3*k), 2: (2*k+1, 3*k+1), 3: (2*k+1, 3*k+2), 4: (2*k+2, 3*k+2)}.get(r)
def counts(b):
    L2, L3 = lens(b); m = b - 1
    # A[z][e][n1][s1][s2]: weight of assignments of the symbols processed so far (weights 1/(i! j!))
    A = np.zeros((DMAX+1, DMAX+1, L2+1, m, m)); A[0, 0, 0, 0, 0] = 1.0
    for v in range(b):
        rv = v % m
        B = np.zeros_like(A)
        # multiplicity 0: one more missing symbol
        B[1:] += A[:-1]
        for mult in range(1, DMAX + 2):
            ex = mult - 1
            if ex > DMAX: break
            for i in range(mult + 1):          # i copies in the square's part, j in the cube's
                j = mult - i; w = 1.0 / (F(i) * F(j))
                src = A[:, :DMAX+1-ex, :L2+1-i]
                if src.size == 0: continue
                t = np.roll(np.roll(src, (i * rv) % m, axis=3), (j * rv) % m, axis=4)
                B[:, ex:, i:] += w * t
        A = B
    # strings: n1 must be L2 (then n2 = b - z + e - L2 must be L3, i.e. z == e)
    out = {}
    for d in range(DMAX + 1):
        out[d] = A[d, d, L2] * (F(L2) * F(L3))        # exact counts as floats: N(d, s1, s2)
    return L2, L3, m, out
def partsum_counts(L, b):
    m = b - 1; w = np.zeros(m); w[0] = 1.0
    step = np.zeros(m)
    for v in range(b): step[v % m] += 1
    for _ in range(L):
        w = np.array([sum(w[(s - t) % m] * step[t] for t in range(m)) for s in range(m)])
    return w                                         # number of L-digit strings with sum = s mod m
if __name__ == '__main__':
    bases = [int(x) for x in sys.argv[1:]] or [b for b in range(12, 51) if b % 5 != 1]
    print("base R  L2 L3 | ratio two-sum / total-sum at d = 0, 1, 2, 3 (averaged over n mod b-1) | check: sum over all d<=3 strings vs total-sum model d=0 (R_b factor)")
    for b in bases:
        L2, L3, m, N = counts(b)
        W2, W3 = partsum_counts(L2, b), partsum_counts(L3, b)
        M = np.outer(W2, W3)                         # all strings with part sums (a, c)
        tgt = (b * (b - 1) // 2) % m
        R = sum(1 for r in range(m) if (r*r + r**3) % m == tgt)
        res = []
        for d in range(DMAX + 1):
            Nd = N[d]
            # total-sum model: P(d | S = s) = sum_a N(a, s-a) / sum_a M(a, s-a)
            Nt = np.array([sum(Nd[a, (s - a) % m] for a in range(m)) for s in range(m)])
            Mt = np.array([sum(M[a, (s - a) % m] for a in range(m)) for s in range(m)])
            p_tot = sum(Nt[(r*r + r**3) % m] / Mt[(r*r + r**3) % m] for r in range(m)) / m
            p_two = sum(Nd[(r*r) % m, (r**3) % m] / M[(r*r) % m, (r**3) % m] for r in range(m)) / m
            res.append((p_two / p_tot) if p_tot > 0 else float('nan'))
        # sanity: total number of permutations
        chk = N[0].sum() / F(b)
        print(f"{b:3d} {R:2d}  {L2:2d} {L3:2d} | " + "  ".join(f"{x:7.4f}" for x in res) + f" | perms/b! = {chk:.6f}", flush=True)
