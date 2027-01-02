"""Referee B, pull request 370: exact tests on straight lines (Fractions only).

Model: fast units [i, i+1), i = 0..N-1 (fast parent at 0), slow coordinate G(x) = a*x + c
(slow parent at 0). A unit is Long (356's definition, specialised to a line) when an offset r in
[0, 1] with r = 0 or G(i+r) an integer has r + d <= 1 and floor(G) constant on [i+r, i+r+d),
d = depth(a) = 3/10(1+1/a) + 1/100. Every valid offset is kept (the Lean offset is a choice, so a
bound must hold for every choice). label = floor(G(lo)); repeat: label == i.
Prints: the largest number of repeats over the offsets c tested, for each K with a = 1 - 1/K
(Away tight), the largest gap j - i between repeats, and the mutants M1, M5, M7.
"""
from fractions import Fraction as Fr
from math import floor
import sys


def depth(a):
    return Fr(3, 10) * (1 + 1 / a) + Fr(1, 100)


def offsets(a, c, i):
    """All valid Long offsets of unit i: list of (lo, slow_lo)."""
    d = depth(a)
    out = []
    g0 = a * i + c
    n0 = floor(g0)
    if d <= 1 and a * (i + d) + c <= n0 + 1:
        out.append((Fr(i), g0))
    n = n0 + 1
    r = (n - g0) / a
    if 0 < r <= 1 and r + d <= 1 and a * (i + r + d) + c <= n + 1:
        out.append((i + r, Fr(n)))
    return out


def repeats(a, c, N):
    rep = []
    for i in range(N):
        if any(floor(s) == i for lo, s in offsets(a, c, i)):
            rep.append(i)
    return rep


def main():
    lines = []
    worst = []
    for K in list(range(3, 41)) + [48, 64, 100, 128]:
        a = 1 - Fr(1, K)
        if a < Fr(2, 3):
            continue
        N = 3 * K + 6
        best = 0
        gap = 0
        steps = 400
        for s in range(0, 2 * steps):
            c = Fr(s, steps)  # repeats cluster near x = K*c
            rep = repeats(a, c, N)
            if rep:
                best = max(best, len(rep))
                gap = max(gap, rep[-1] - rep[0])
        # own bound from the derivation in FIRST.md: #repeats < K(2 - 2*delta), delta = a*d
        delta = a * depth(a)
        own = K * (2 - 2 * delta)
        ok = best <= K and gap < K
        worst.append((K, best, gap, float(own)))
        lines.append(f"K={K:4d} a={a} max_repeats={best:4d} max_gap={gap:4d} "
                     f"bound_K={K} own_bound<{float(own):.3f} {'OK' if ok else 'FAIL'}")
        assert ok
    print("\n".join(lines))
    eqK = [k for k, b_, g, o in worst if b_ == K_dummy(k)]
    print("instances with max_repeats == K (tightening to K-1 fails there):", eqK)

    # M1: Away dropped, slope one (G(x) = x): every unit is a repeat
    a = Fr(1)
    rep = repeats(a, Fr(0), 100)
    print(f"M1 slope one, c=0, 100 units: {len(rep)} repeats (any K < 100 fails)")

    # M5: slow half width dropped. Starts: fast lo in [i, i+1/2), slow G(lo) anywhere in [i, i+1).
    # Constructed family of starts on a line of slope 1 - 1/K: count of units i admitting such a start.
    for K in (8, 16, 32, 64):
        a = 1 - Fr(1, K)
        best = 0
        for s in range(0, 400):
            c = Fr(s, 100)
            cnt = 0
            for i in range(0, 4 * K + 8):
                # exists t in [0, 1/2) with i <= a(i+t)+c < i+1
                lo_v = a * i + c           # value at t = 0
                hi_v = a * (i + Fr(1, 2)) + c  # value at t = 1/2 (excluded)
                if hi_v > i and lo_v < i + 1:
                    cnt += 1
            best = max(best, cnt)
        print(f"M5 slow start anywhere in its unit, K={K}: {best} units (> K: {'FAIL' if best > K else 'holds'})")
    # M7: fast half width dropped: fast lo in [i, i+1), slow G(lo) in [i, i+1/2)
    for K in (8, 16, 32, 64):
        a = 1 - Fr(1, K)
        best = 0
        for s in range(0, 400):
            c = Fr(s, 100)
            cnt = 0
            for i in range(0, 4 * K + 8):
                lo_v = a * i + c
                hi_v = a * (i + 1) + c
                if hi_v > i and lo_v < i + Fr(1, 2):
                    cnt += 1
            best = max(best, cnt)
        print(f"M7 fast start anywhere in its unit, K={K}: {best} units (> K: {'FAIL' if best > K else 'holds'})")


def K_dummy(k):
    return k


if __name__ == "__main__":
    sys.setrecursionlimit(10000)
    main()
