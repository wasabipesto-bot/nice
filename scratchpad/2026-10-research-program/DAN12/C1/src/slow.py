#!/usr/bin/env python3
"""Slow exact reference for pairs.c's diagnostic mode, and an exact counter for small bases.
Python integers only; nothing shared with the C code.
usage: slow.py BASE NLO NHI   -> one line of totals in the names the C log uses
  cand      candidates: n in [NLO, NHI] with n + n^2 = b(b-1)/2 (mod b-1) and len(n) + len(n^2) = b
  csum      sum mod 2^64 over candidates of  f0*K1 + (f1 ^ (f1 << 7)) + n*K2  (f0 = n^2 mod b^12, f1 = n^2 div b^12)
  s0        low 12 digits of n^2 put at most 2 digits into every pair
  s1        those 12 digits and the digits of n put at most 2 digits into every pair
  pb        pair-balanced (every pair exactly 2 of the b digits)
  lev       pair-balanced by level j = 0..m (number of pairs with the even label twice)
  maxp      histogram over candidates of the largest number of digits in any one pair (0..b)
"""
import sys

K1 = 0x9E3779B97F4A7C15
K2 = 0xC2B2AE3D27D4EB4F
M64 = (1 << 64) - 1


def digits(x, b):
    ds = []
    while x:
        x, d = divmod(x, b)
        ds.append(d)
    return ds                                  # least significant first


def main():
    b, lo, hi = int(sys.argv[1]), int(sys.argv[2]), int(sys.argv[3])
    h = b - 1
    m = b // 2
    t = (b * (b - 1) // 2) % h
    R = b ** 12
    cand = csum = s0 = s1 = pb = 0
    lev = [0] * (m + 1)
    maxp = [0] * (b + 1)
    for n in range(lo, hi + 1):
        if (n + n * n) % h != t:
            continue
        dn, dq = digits(n, b), digits(n * n, b)
        if len(dn) + len(dq) != b:
            continue
        cand += 1
        q = n * n
        f0, f1 = q % R, q // R
        csum = (csum + ((f0 * K1) & M64) + ((f1 ^ (f1 << 7)) & M64) + ((n * K2) & M64)) & M64
        low = dq[:12]        # C1: true digits only (the C1 pairs.c subtracts the padding of a short low limb; identical for b >= 18)
        pc = [0] * m
        for d in low:
            pc[d // 2] += 1
        ok0 = max(pc) <= 2
        for d in dn:
            pc[d // 2] += 1
        ok1 = ok0 and max(pc) <= 2
        s0 += ok0
        s1 += ok1
        cnt = [0] * b
        for d in dn + dq:
            cnt[d] += 1
        pcount = [cnt[2 * i] + cnt[2 * i + 1] for i in range(m)]
        maxp[max(pcount)] += 1
        if all(c == 2 for c in pcount):
            pb += 1
            ev = sum(1 for i in range(m) if cnt[2 * i] == 2)
            od = sum(1 for i in range(m) if cnt[2 * i + 1] == 2)
            assert ev == od, (n, ev, od)
            lev[ev] += 1
    print(f"cand={cand} s0={s0} s1={s1} pb={pb} csum={csum} lev={','.join(map(str, lev))} maxp={','.join(map(str, maxp))}")


if __name__ == "__main__":
    main()
