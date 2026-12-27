#!/usr/bin/env python3
"""Random-digit model for the prefix side of the TZ3 families (C4-AP.md section 2) [J].

P1 = 3, Q = b^q (real), P2 = b/(3Q); exponents as in tz3.py; q optimised on a grid of 400 values for each target.
N_X(Z0) = |F_x|/(b-1) * (b-2s-1)_(2s) / b^(2s)   (2s prefix labels distinct, outside E0 u {0})
N_X(H)  = |F_x|/(b-1) * (2s)! / b^(2s)           (one prescribed set H: single mask)
Y/res   = b^(L/3) / (My * 3^s) / (b-1)          (one twin class in the zero window, one residue mod b-1)
The band I and the shorter D-lists are ignored.
"""
import sys
from math import lgamma, log, log2
sys.path.insert(0, __file__.rsplit('/', 1)[0])
from tz3 import exps


def best(b):
    L, s, e, (a1, _), (a2, g2), (a0, gq) = exps(b)
    l2 = 1 / log(2)
    dz = (lgamma(b - 2 * s) - lgamma(b - 4 * s) - 2 * s * log(b)) * l2
    dh = (lgamma(2 * s + 1) - 2 * s * log(b)) * l2
    lb, lP1 = log2(b), log2(3)
    out = {}
    for i in range(1, 400):
        q = i / 400
        lQ = q * lb
        lP2 = lb - lP1 - lQ
        if lP2 <= 0:
            continue
        lfx = (s + e) * lb - a1 * lP1 - a2 * lP2 - a0 * lQ - log2(b - 1)
        ly = (L / 3) * lb - g2 * lP2 - gq * lQ - s * lP1 - log2(b - 1)
        for key, d in (("Q", dz), ("SM", dh)):
            v = min(lfx + d, ly)
            if key not in out or v > out[key][0]:
                out[key] = (v, round(q, 3), round(lfx + d, 1), round(ly, 1))
    return s, out


def main():
    grid = [int(10 ** (k / 16)) for k in range(48, 193)]
    seen = {}
    print("b, s | (Q): log2 min(N_X(Z0), Y/res) (q, log2 N_X, log2 Y/res) | SM: log2 min(N_X(H), Y/res) (...)")
    for k, b in enumerate(grid):
        s, o = best(b)
        for key, val in (("Q>=0", o["Q"][0]), ("Q>=64", o["Q"][0] - 64), ("SM>=0", o["SM"][0]),
                         ("SM>=b/100", o["SM"][0] - b / 100)):
            if val >= 0 and key not in seen:
                seen[key] = b
        if k % 16 == 0:
            print(f"{b:>14} {s:>12} | {o['Q'][0]:>16.1f} {o['Q'][1:]} | {o['SM'][0]:>16.1f} {o['SM'][1:]}")
    print("first grid base with:", seen)


if __name__ == "__main__":
    main()
