"""Self-tests on ivory (a few seconds).

T1  pinned.join_passes against the four-condition form (i)-(iv), every valid pair, bases 2..13.
T2  the line lemma: for every base 3..23, every y_low < b^i (i = 1, 2) with gcd(y_low mod b, b) = 1 and every
    digit t, digit i of (y_low + t b^i)^2 and ^3 equal c_i + 2 y0 t and c'_i + 3 y0^2 t (mod b), and the b
    pairs are exactly the solutions of 3 y0 (sigma - c_i) = 2 (kappa - c'_i) (mod b).
T3  the window difference identity (L = 2s bases): W(x+P, y) - W(x, y) mod B.
"""
import os
import sys
from math import gcd
from random import Random
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import pinned as P


def four_conditions(b, x, y):
    L = P.root_len(b); s = L // 2; B = b ** s
    n = x * B + y
    lam = lambda m: P.length(b, m * m) + P.length(b, m ** 3)
    c1 = lam(n) == b and n < b ** L
    R = {r for r in range(max(b - 1, 1)) if (r * r + r ** 3 - b * (b - 1) // 2) % max(b - 1, 1) == 0}
    c2 = (x + y) % max(b - 1, 1) in R
    E = P.low_digits(b, y * y, s) + P.low_digits(b, y ** 3, s)
    D = (P.common_top(b, (x * B) ** 2, (x * B + B - 1) ** 2, s)
         + P.common_top(b, (x * B) ** 3, (x * B + B - 1) ** 3, s))
    F = E + D
    c3 = len(set(F)) == len(F)
    W = n ** 3 // b ** L % B
    wd = {P.dig(b, W, i) for i in range(s)}
    c4 = not (wd & set(F))
    return c1 and c2 and c3 and c4


def t1():
    tot = passing = 0
    for b in range(2, 14):
        L = P.root_len(b); s = L // 2
        for x in range(b ** (L - s - 1), b ** (L - s)):
            for y in range(b ** s):
                a = P.join_passes(b, x, y)
                assert a == four_conditions(b, x, y), (b, x, y)
                tot += 1; passing += a
    print("T1 pairs", tot, "passing", passing, "agreement on all")


def t2():
    cnt = 0
    for b in range(3, 24):
        for i in (1, 2):
            for ylow in range(b ** i):
                y0 = ylow % b
                if gcd(y0, b) != 1:
                    continue
                c = P.dig(b, ylow ** 2, i); c3 = P.dig(b, ylow ** 3, i)
                pairs = set()
                for t in range(b):
                    y = ylow + t * b ** i
                    sg = P.dig(b, y * y, i); kp = P.dig(b, y ** 3, i)
                    assert sg == (c + 2 * y0 * t) % b and kp == (c3 + 3 * y0 * y0 * t) % b
                    pairs.add((sg, kp))
                line = {(sg, kp) for sg in range(b) for kp in range(b)
                        if (3 * y0 * (sg - c) - 2 * (kp - c3)) % b == 0}
                assert pairs == line and len(pairs) == b, (b, i, ylow)
                cnt += 1
    print("T2 cases", cnt, "line lemma holds on all")


def t3():
    rng = Random(4)
    cnt = 0
    for b in (17, 18, 22, 27, 28, 32, 37, 38, 47, 57, 58):
        L = P.root_len(b)
        if L % 2:
            continue
        s = L // 2; B = b ** s
        for _ in range(2000):
            x = rng.randrange(B // b, B); y = rng.randrange(B)
            Pp = rng.randrange(1, B - x) if x < B - 1 else 0
            if Pp == 0:
                continue
            W0 = (x * B + y) ** 3 // B ** 2 % B
            W1 = ((x + Pp) * B + y) ** 3 // B ** 2 % B
            # exact: n^3 // B^2 mod B = 3 x^2 y + (3 x y^2 B + y^3) // B^2  (mod B)
            f = lambda xx: (3 * xx * xx * y + (3 * xx * y * y * B + y ** 3) // B ** 2) % B
            assert W0 == f(x) and W1 == f(x + Pp)
            lhs = (W1 - W0) % B
            rhs = (3 * y * Pp * (2 * x + Pp) + (3 * Pp * y * y) // B) % B
            assert (lhs - rhs) % B in (0, 1), (b, x, y, Pp)
            cnt += 1
    print("T3 cases", cnt, "window difference identity holds (carry 0 or 1) on all")


if __name__ == "__main__":
    t1(); t2(); t3()
