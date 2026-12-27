#!/usr/bin/env python3
"""Sizes of the twin-zero (TZ) families of C4-AP.md, section 2.

Family TZ(b; P, Q, gamma): b = P*Q, gcd(P, Q) = 1, P >= 3, Q >= 2;
  s = L // 2, e = L - 2s, L = (b + 3) // 5;
  gamma with 2*gamma >= s and 3*gamma >= s (twins), gamma <= s;
  alpha = max(ceil(e/3), ceil((s + e - gamma)/2), 2s + e - 2*gamma);
  Mx = P^(2s+e) * Q^alpha, My = Q^gamma.
Prefix side: F_x = multiples of Mx in [b^(L-s-1), b^(L-s)).
Suffix side: one twin class eta = eta0 (mod P^s), y = Q^gamma * eta, y^3 < b^L.
  Its size is at least floor((floor(C / Q^gamma) - (P^s - 1)) / P^s) + 1, C = icbrt(b^L - 1),
  and at least floor(size / (b - 1)) of it lies in one prescribed class mod b - 1.

Usage:
  tz_sizes.py scan BMAX      float scan: for each b the best (P, gamma) by min(log2 Fx, log2 Yclass)
  tz_sizes.py exact b P g    exact integers for one family
"""
import sys
from math import gcd, log2, ceil


def params(b):
    L = (b + 3) // 5
    s = L // 2
    return L, s, L - 2 * s


def alpha_of(s, e, g):
    return max(-(-e // 3), -(-(s + e - g) // 2), 2 * s + e - 2 * g)


def icbrt(n):
    if n <= 0:
        return 0
    x = 1 << ((n.bit_length() + 2) // 3)
    while True:
        y = (2 * x + n // (x * x)) // 3
        if y >= x:
            break
        x = y
    while x * x * x > n:
        x -= 1
    while (x + 1) ** 3 <= n:
        x += 1
    return x


def exact(b, P, g):
    L, s, e = params(b)
    Q = b // P
    a = alpha_of(s, e, g)
    Mx = P ** (2 * s + e) * Q ** a
    My = Q ** g
    lo, hi = b ** (L - s - 1), b ** (L - s)
    fx = (hi - 1) // Mx - (lo - 1) // Mx
    C = icbrt(b ** L - 1)
    top = C // My
    Ps = P ** s
    ycls = (top - (Ps - 1)) // Ps + 1 if top >= Ps - 1 else 0
    return dict(b=b, P=P, Q=Q, L=L, s=s, e=e, gamma=g, alpha=a, Fx=fx, Ytwin=ycls,
                Yres=ycls // (b - 1))


def float_sizes(b, P, g):
    L, s, e = params(b)
    Q = b / P
    a = alpha_of(s, e, g)
    lfx = (L - s) * log2(b) - (2 * s + e) * log2(P) - a * log2(Q)   # log2(U / Mx)
    ly = (L / 3) * log2(b) - g * log2(Q) - s * log2(P)               # log2(b^(L/3) / (Q^g P^s))
    return lfx, ly - log2(b - 1)


def scan(bmax):
    first = {}
    rows = []
    for b in range(7, bmax + 1):
        if b % 5 == 1 or b % 4 == 3:
            continue
        L, s, e = params(b)
        best = None
        divs = [d for d in range(1, int(b ** 0.5) + 1) if b % d == 0]
        divs = sorted(set(divs + [b // d for d in divs]))
        for P in divs:
            if P < 3 or gcd(P, b // P) != 1 or b // P < 2:
                continue
            lP, lQ = log2(P), log2(b / P)
            gmin = max(-(-s // 2), -(-s // 3))
            # crossing of the two linear sizes (alpha = 2s + e - 2 gamma branch)
            gx = ((L / 3) * log2(b) - s * lP - log2(b - 1) - (L - s) * log2(b) + (2 * s + e) * lP
                  + (2 * s + e) * lQ) / (3 * lQ)
            cands = {min(s, max(gmin, int(gx) + d)) for d in (-2, -1, 0, 1, 2)}
            for g in sorted(cands):
                lfx, lyr = float_sizes(b, P, g)
                m = min(lfx, lyr)
                if best is None or m > best[0]:
                    best = (m, P, g, lfx, lyr)
        if best is None:
            continue
        m, P, g, lfx, lyr = best
        for thr in (0, 10, 32, 64, 128):
            if m >= thr and thr not in first:
                first[thr] = (b, P, g, round(lfx, 1), round(lyr, 1))
        if b in (100, 200, 300, 500, 750, 1000, 1500, 2000, 3000, 4000, 5000, 6000, 8000, 10000):
            rows.append((b, s, e, P, g, round(lfx, 1), round(lyr, 1)))
    print("first base where the best TZ family has both log2 sizes >= threshold "
          "(threshold: b, P, gamma, log2|F_x|, log2|Y twin class in one residue|):")
    for thr in sorted(first):
        print(" ", thr, first[thr])
    print("best family at selected bases (b, s, e, P, gamma, log2|F_x|, log2|Y class/residue|):")
    for r in rows:
        print(" ", r)


if __name__ == "__main__":
    if sys.argv[1] == "scan":
        scan(int(sys.argv[2]))
    else:
        print(exact(int(sys.argv[2]), int(sys.argv[3]), int(sys.argv[4])))
