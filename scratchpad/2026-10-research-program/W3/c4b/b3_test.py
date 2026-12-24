"""Test of Theorem B3 against the pinned definitions.

For each base b in a range and random (y0, T) satisfying the hypotheses: run the digit-by-digit construction with a
random qualifying digit at each step; at each step count the qualifying digits by trying all b and compare with
a_i = b - (g2 + g3)(|T| + 2i) - g; at the end check with pinned.low_digits that E(y) has no repeat and misses T.
Usage: python3 -I b3_test.py bmin bmax reps seed
"""
import os
import sys
from math import gcd
from random import Random
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import pinned as P


def main():
    bmin, bmax, reps, seed = (int(a) for a in sys.argv[1:5])
    rng = Random(seed)
    runs = steps = tight = 0
    minslack = None
    for b in range(bmin, bmax + 1):
        s = P.root_len(b) // 2
        if s < 1:
            continue
        g2, g3 = gcd(2, b), gcd(3, b)
        units = [u for u in range(1, b) if gcd(u, b) == 1 and (u * u - u ** 3) % b != 0]
        for _ in range(reps):
            y0 = rng.choice(units)
            g = gcd(3 * y0 - 2, b)
            tmax = (b - g - 1) // (g2 + g3) - 2 * (s - 1)      # a_(s-1) >= 1  <=>  |T| <= tmax
            if tmax < 0:
                continue
            s0, k0 = y0 * y0 % b, y0 ** 3 % b
            pool = [dgt for dgt in range(b) if dgt not in (s0, k0)]
            T = set(rng.sample(pool, min(tmax, len(pool))))
            y, used = y0, {s0, k0}
            for i in range(1, s):
                good = []
                for t in range(b):
                    yy = y + t * b ** i
                    sg, kp = P.dig(b, yy * yy, i), P.dig(b, yy ** 3, i)
                    if sg != kp and sg not in T and kp not in T and sg not in used and kp not in used:
                        good.append((t, sg, kp))
                a_i = b - (g2 + g3) * (len(T) + 2 * i) - g
                assert len(good) >= a_i and len(good) >= 1, (b, y0, i, len(good), a_i)
                slack = len(good) - a_i
                minslack = slack if minslack is None else min(minslack, slack)
                tight += (slack == 0)
                t, sg, kp = rng.choice(good)
                y += t * b ** i
                used |= {sg, kp}
                steps += 1
            E = P.low_digits(b, y * y, s) + P.low_digits(b, y ** 3, s)
            assert len(set(E)) == 2 * s and not (set(E) & T) and y < b ** s
            runs += 1
    print(f"bases {bmin}..{bmax} reps {reps}: runs {runs} steps {steps} all counts >= a_i, "
          f"min slack {minslack}, steps with equality {tight}; every E(y) duplicate-free and disjoint from T")


if __name__ == "__main__":
    main()
