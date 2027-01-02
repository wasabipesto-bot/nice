"""Referee B, pull request 362. Own reproduction of the numbers that the contributed check.py reports
(822,124 grid points, 84 alphabet-grid checks, 15 digit ties) and of its assertions, written from the
Lean definitions (`Lumen.GridRows.wide` = Ico ceil(N/2 - xi) ceil(199N/200 - xi), `sample` = (j + xi)/N,
`event b 1 Z` = floor(b t^2), floor(b t^3) distinct and in Z), not from check.py's code.
Also: the good fraction against 1/200 and against vol-based expectations; exact rationals throughout.
"""
from fractions import Fraction as Q
from math import ceil, floor


def window(N, xi):
    return range(ceil(N / 2 - xi), ceil(Q(199, 200) * N - xi))


def run():
    total = ties = checks = 0
    worst = None
    for b in (8, 10, 12, 20, 27, 32, 64):
        k = (3 * b) // 10
        alphs = []
        for a in (0, b // 4, b // 2, b - k):
            om = {(a + r) % b for r in range(k)}
            alphs.append(set(range(b)) - om)
        grids = ((Q(3200 * b), Q(0)), (Q(3200 * b) + Q(1, 2), Q(7, 5)), (Q(3200 * b + 5), Q(-5, 2)))
        for N, xi in grids:
            js = window(N, xi)
            hits = [0] * len(alphs)
            for j in js:
                t = (j + xi) / N
                assert Q(1, 2) <= t < Q(199, 200)
                x2, x3 = b * t * t, b * t ** 3
                fx, fy = floor(x2), floor(x3)
                if x2 == fx or x3 == fy:
                    ties += 1
                if fx != fy:
                    for i, Z in enumerate(alphs):
                        if fx in Z and fy in Z:
                            hits[i] += 1
            n = len(js)
            total += n
            for h in hits:
                checks += 1
                fr = Q(h, n)
                if worst is None or fr < worst[0]:
                    worst = (fr, b, N, xi)
                assert 200 * h >= n
    print(f"grid points {total}, digit ties {ties}, alphabet-grid checks {checks}, "
          f"least good fraction {float(worst[0]):.6f} at b={worst[1]}, N={worst[2]}, xi={worst[3]} (>= 1/200)")
    # the constants
    assert (Q(15, 1000) * Q(1, 4)) == Q(3, 800)
    assert Q(3, 800) / Q(99, 200) == Q(1, 132)
    assert Q(1, 132) - Q(8, 3200) == Q(268, 52800) and Q(268, 52800) > Q(1, 200)
    print("0.015 * 1/4 = 3/800; (3/800)/(99/200) = 1/132; 1/132 - 8/3200 = 67/13200 > 1/200 = 66/13200")
    # letter convention at t = 1 (outside the band) and the fake alphabet
    t = Q(1)
    letter = floor(10 * t) - 10 * floor(t)
    print(f"letter at t=1, b=10: {letter} (raw floor(10 t) = {floor(10 * t)}); "
          f"Z = {{10..16}}: 10*#Z = {10 * 7} = 7b, disjoint from range(10): event never holds")


if __name__ == "__main__":
    run()
