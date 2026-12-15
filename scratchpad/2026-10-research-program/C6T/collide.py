#!/usr/bin/env python3
"""Exact loss of one cube string of a root (alpha b^E + beta)/p, p = b - 1 (C6M type): its pre-carry values are
K + a X^2 mod p for X in a window of E consecutive residues (a a unit), so the number of distinct values is the
number of distinct X^2 mod p in the window. Over all window positions: max, mean, min. Also the size of the image
of squaring, and the same for the three aligned strings together (two strings with a = 1/2 and one with a = -1:
distinct values of {X^2/2 : X in W1 or W3} and {-X^2 : X in W2} for the C6M window layout)."""
import sys
def fac(n):
    f, q = [], 2
    while q * q <= n:
        while n % q == 0:
            f.append(q); n //= q
        q += 1
    if n > 1: f.append(n)
    return f
for k in (11, 13, 14, 15):
    b = 1 << k; p = b - 1; L = (b + 3) // 5; E = L - 3
    sq = [x * x % p for x in range(p)]
    cnt = {}
    for x in range(E):
        cnt[sq[x]] = cnt.get(sq[x], 0) + 1
    best = worst = len(cnt); tot = len(cnt); arg = 0
    for x0 in range(1, p):
        o = sq[x0 - 1]; cnt[o] -= 1
        if cnt[o] == 0: del cnt[o]
        n_ = sq[(x0 + E - 1) % p]; cnt[n_] = cnt.get(n_, 0) + 1
        c = len(cnt); tot += c
        if c > best: best, arg = c, x0
        if c < worst: worst = c
    img = len(set(sq))
    print(f"k={k} p={p}={'*'.join(map(str, fac(p)))} E={E}: distinct X^2 in a window of E: max={best} ({best/E:.3f} E, at X0={arg}) "
          f"mean={tot/p:.1f} ({tot/p/E:.3f} E) min={worst}; image of squaring: {img} = {img/p:.3f} p; "
          f"three strings at most {3*best} = {3*best/b:.4f} b of 3E = {3*E/b:.4f} b")
