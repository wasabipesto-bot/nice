"""Rectangles on which clauses 1 and 2 of JoinPasses hold for EVERY pair by construction; the window clause counted.

For a base b: split the alphabet into two halves Z_D, Z_E (random); build NX prefixes with D(x) duplicate-free
inside Z_D (depth-first on the digits of x from the top, pruned with the digits common to the whole cylinder), and NY
suffixes with E(y) duplicate-free inside Z_E (digit by digit from the bottom), x = r1 and y = r2 mod b-1 with
r1 + r2 in R_b, x in the length interval.  Then every pair is checked with the pinned definitions (pinned.clauses).
Usage: python3 -I exp_rect.py b NX NY seed
"""
import os
import sys
from random import Random
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import pinned as P

sys.setrecursionlimit(10000)


def lam(b, n):
    return P.length(b, n * n) + P.length(b, n ** 3)


def length_interval(b):
    L = P.root_len(b)
    def least(target):
        lo, hi = 0, b ** L
        while lo < hi:
            mid = (lo + hi) // 2
            if lam(b, mid) >= target:
                hi = mid
            else:
                lo = mid + 1
        return lo
    return least(b), least(b + 1)        # n_lo <= n < n_hi


def build_Y(b, s, ZE, r2, count, rng, tries=200000):
    out = set()
    def rec(i, ylow, used):
        if i == s:
            return ylow if ylow % (b - 1) == r2 else None
        order = list(range(b)); rng.shuffle(order)
        for t in order:
            y = ylow + t * b ** i
            sg = P.dig(b, y * y, i); kp = P.dig(b, y ** 3, i)
            if sg == kp or sg not in ZE or kp not in ZE or sg in used or kp in used:
                continue
            r = rec(i + 1, y, used | {sg, kp})
            if r is not None:
                return r
        return None
    n = 0
    while len(out) < count and n < tries:
        n += 1
        y = rec(0, 0, frozenset())
        if y is None:
            break
        out.add(y)
    return sorted(out)


def build_X(b, L, s, ZD, r1, xlo, xhi, count, rng, tries=200000):
    ell = L - s; B = b ** s
    out = set()
    def ok(lo, hi):
        a = P.common_top(b, (lo * B) ** 2, (hi * B + B - 1) ** 2, s)
        c = P.common_top(b, (lo * B) ** 3, (hi * B + B - 1) ** 3, s)
        f = a + c
        return len(set(f)) == len(f) and all(d in ZD for d in f)
    def rec(k, p):
        if k == ell:
            return p if (p % (b - 1) == r1 and xlo <= p <= xhi and ok(p, p)) else None
        order = list(range(b)); rng.shuffle(order)
        for t in order:
            q = p * b + t
            if k == 0 and t == 0:
                continue
            lo = q * b ** (ell - k - 1); hi = (q + 1) * b ** (ell - k - 1) - 1
            lo2, hi2 = max(lo, xlo), min(hi, xhi)
            if lo2 > hi2 or not ok(lo2, hi2):
                continue
            r = rec(k + 1, q)
            if r is not None:
                return r
        return None
    n = 0
    while len(out) < count and n < tries:
        n += 1
        x = rec(0, 0)
        if x is None:
            break
        out.add(x)
    return sorted(out)


def main():
    b, NX, NY, seed = (int(a) for a in sys.argv[1:5])
    rng = Random(seed)
    L = P.root_len(b); s = L // 2; B = b ** s
    nlo, nhi = length_interval(b)
    xlo, xhi = -(-nlo // B), (nhi - 1) // B - 1      # every n = xB + y, y < B, inside [nlo, nhi)
    xlo = max(xlo, b ** (L - s - 1))
    R = [r for r in range(b - 1) if (r * r + r ** 3 - b * (b - 1) // 2) % (b - 1) == 0]
    alphabet = list(range(b)); rng.shuffle(alphabet)
    ZD = frozenset(alphabet[: b // 2]); ZE = frozenset(alphabet[b // 2:])
    r1 = rng.randrange(b - 1); r2 = (R[0] - r1) % (b - 1)
    Y = build_Y(b, s, ZE, r2, NY, rng)
    X = build_X(b, L, s, ZD, r1, xlo, xhi, NX, rng)
    assert P.join_input(b, X, Y)
    n12 = nwin = npass = 0
    model = 0.0
    sizes = []
    for x in X:
        for y in Y:
            c1, c2, c3 = P.clauses(b, x, y)
            if c1 and c2:
                n12 += 1
                nwin += c3
                F = len(P.forced_digits(b, x, y))
                sizes.append(F)
                model += (1 - F / b) ** s
            npass += P.join_passes(b, x, y)
    assert npass == nwin or n12 < len(X) * len(Y)
    print(f"b={b} L={L} s={s} |R_b|={len(R)} |X|={len(X)} |Y|={len(Y)} pairs={len(X)*len(Y)} "
          f"clauses1and2={n12} window_also={nwin} JoinPasses={npass} "
          f"rate={nwin/max(n12,1):.5f} model={model/max(n12,1):.5f} "
          f"forced_min={min(sizes) if sizes else 0} forced_max={max(sizes) if sizes else 0}", flush=True)


if __name__ == "__main__":
    main()
