"""Referee A, PR 148: own checks (standard library only; written from the mathematics, not from recover.py).

1. Size lemma: I_b = {x < b^L : len(x^2) + len(x^3) = b} is an integer interval (the total length is
   nondecreasing in x); check b^(L-1) <= min I_b and 4 * max I_b < b^L, for 16 <= b <= 400, 5 does not divide b.
2. Rigidity at several cutoff pairs (cs for the square, cc for the cube), counted as offsets from the claimed
   (L-2, 2L-3): pairs x < y in I_b with equal half-digits from the cutoffs up, searched over
   y - x = 1 .. DMAX for many x (endpoints of I_b, random, and the points where a collision is most likely).
"""
import random, sys

def ln(b, u):
    n = 0
    while u:
        n += 1
        u //= b
    return n

def tot(b, x):
    return ln(b, x * x) + ln(b, x ** 3)

def first(lo, hi, pred):
    while lo < hi:
        mid = (lo + hi) // 2
        if pred(mid):
            hi = mid
        else:
            lo = mid + 1
    return lo

def Ib(b):
    L = (b + 3) // 5
    top = b ** ((b - 2) // 5 + 1)
    assert top == b ** L
    lo = first(0, top, lambda x: tot(b, x) >= b)
    hi = first(lo, top, lambda x: tot(b, x) >= b + 1)  # one past the last
    return L, lo, hi - 1

def same(b, c, X, Y):
    X //= b ** c
    Y //= b ** c
    while X or Y:
        if (X % b) // 2 != (Y % b) // 2:
            return False
        X //= b
        Y //= b
    return True

def part1():
    print("part 1: size lemma")
    bad = []
    for b in range(16, 401):
        if b % 5 == 0:
            continue
        L, lo, hi = Ib(b)
        if hi < lo:
            print(f"  b={b}: I_b empty")
            continue
        okl = b ** (L - 1) <= lo
        oku = 4 * hi < b ** L
        if not (okl and oku):
            bad.append((b, okl, oku))
    print("  failures (b, lower ok, upper ok):", bad)
    print("  largest failing b:", max(x[0] for x in bad) if bad else None)

def part2(bases, shifts, nx, dmax, seed):
    rng = random.Random(seed)
    print(f"part 2: collisions, offsets (ds, dc) from (L-2, 2L-3), y-x in 1..{dmax}, {nx} x per base")
    found = {s: [] for s in shifts}
    for b in bases:
        L, lo, hi = Ib(b)
        D = b ** (L - 1)
        xs = {lo, hi, max(lo, hi - dmax)}
        # points where the cube step 3x^2 is near b^(2L-1) and the square step 2x near b^L, b^(L-1) multiples
        import math
        for tgt in (math.isqrt(b ** (2 * L - 1) // 3), b ** L // 2, b ** L // 6, b ** L // 8):
            for d in range(-2, 3):
                v = tgt + d * (hi - lo) // 1000
                if lo <= v <= hi:
                    xs.add(v)
        while len(xs) < nx:
            xs.add(rng.randint(lo, hi))
        for (ds, dc) in shifts:
            cs, cc = L - 2 + ds, 2 * L - 3 + dc
            hits = 0
            ex = None
            for x in xs:
                x2, x3 = x * x, x ** 3
                for d in range(1, dmax + 1):
                    y = x + d
                    if y > hi:
                        break
                    if same(b, cs, x2, y * y) and same(b, cc, x3, y ** 3):
                        hits += 1
                        if ex is None:
                            ex = (x, d)
            if hits:
                found[(ds, dc)].append((b, hits, ex))
    for s in shifts:
        lst = found[s]
        print(f"  offsets {s}: bases with a collision {len(lst)} of {len(bases)}; first examples:",
              [(b, h, e[1]) for b, h, e in lst[:6]])
    return found

if __name__ == "__main__":
    which = sys.argv[1]
    if which == "1":
        part1()
    else:
        bases = [b for b in range(64, int(sys.argv[2]) + 1) if b % 5 not in (0, 1)] + [int(v) for v in sys.argv[5:]]
        import os
        shifts = [(0, 0), (1, 1), (2, 1), (1, 2), (2, 2), (1, 0), (0, 1)]
        if os.environ.get("SHIFTS"):
            shifts = [tuple(int(t) for t in p.split(",")) for p in os.environ["SHIFTS"].split()]
        part2(bases, shifts, int(sys.argv[3]), int(sys.argv[4]), 148)
