#!/usr/bin/env python3
"""Independent exact check of a claimed witness for the constructive form of conjecture 6, from the pinned
definitions (Basic.lean): b = 2^k, I_b = {n < b^((b-2)//5 + 1) : len_b(n^2) + len_b(n^3) = b},
D(n) = number of distinct base-b digits of n^2 and n^3 (no leading padding). Plain integers, repeated division.
usage: verify.py k file_with_one_hex_line"""
import sys
k = int(sys.argv[1]); b = 2 ** k
n = int(open(sys.argv[2]).read().strip(), 16)
def digs(x):
    out = []
    while x > 0:
        x, r = divmod(x, b)
        out.append(r)
    return out
sq, cu = digs(n * n), digs(n * n * n)
inrange = 0 < n < b ** ((b - 2) // 5 + 1)
lensum = len(sq) + len(cu)
D = len(set(sq) | set(cu))
ok = inrange and lensum == b and 4 * D >= 3 * b
print(f"k={k} b={b} n<b^((b-2)//5+1): {inrange} len(n^2)={len(sq)} len(n^3)={len(cu)} sum={lensum} (=b: {lensum == b}) "
      f"D={D} 4D={4*D} 3b={3*b} WITNESS={'YES' if ok else 'NO'}")
