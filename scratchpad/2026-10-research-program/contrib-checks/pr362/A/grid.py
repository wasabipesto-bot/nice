"""Referee A, PR 362: own recount of the check.py controls (grid points, digit ties,
hit proportions) in exact integer arithmetic, and comparison of each grid proportion
with the volume fraction of volume.py (C4.106 bound 8b/N) at the same alphabets."""
from fractions import Fraction as Q
from decimal import Decimal
import os
import sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))  # run with -I: add own folder
import volume  # noqa: E402

LO, HI = Q(1, 2), Q(199, 200)


def ceil_q(x):
    return -((-x.numerator) // x.denominator)


def window(N, xi):
    # wide N xi = Ico ceil(N/2 - xi) ceil(199N/200 - xi)  (C4.103's `wide`)
    return range(ceil_q(N / 2 - xi), ceil_q(199 * N / 200 - xi))


def run(b, N, xi, alphabets):
    n = ties = 0
    hits = [0] * len(alphabets)
    for j in window(N, xi):
        t = (j + xi) / N
        assert LO <= t < HI
        p, q = t.numerator, t.denominator
        x2, r2 = divmod(b * p * p, q * q)
        x3, r3 = divmod(b * p ** 3, q ** 3)
        n += 1
        if r2 == 0 or r3 == 0:
            ties += 1
        if x2 != x3:
            for i, Z in enumerate(alphabets):
                if x2 in Z and x3 in Z:
                    hits[i] += 1
    return n, ties, hits


def main():
    total = total_ties = combos = 0
    worst = None
    maxdev = Decimal(0)
    for b in (8, 10, 12, 20, 27, 32, 64):
        k = 3 * b // 10
        alph = [set(range(b)) - {(a + r) % b for r in range(k)} for a in (0, b // 4, b // 2, b - k)]
        ps, _ = volume.pieces(b)
        fr = [volume.vol(ps, set(range(b)) - Z) / (Decimal(99) / 200) for Z in alph]
        for N, xi in ((Q(3200 * b), Q(0)), (3200 * b + Q(1, 2), Q(7, 5)), (Q(3200 * b + 5), Q(-5, 2))):
            n, ties, hits = run(b, N, xi, alph)
            total += n
            total_ties += ties
            for i, h in enumerate(hits):
                combos += 1
                r = Q(h, n)
                if worst is None or r < worst[0]:
                    worst = (r, b, N, xi, i)
                dev = abs(Decimal(h) / Decimal(n) - fr[i])
                bound = Decimal(8 * b) / (Decimal(N.numerator) / Decimal(N.denominator))
                assert dev <= bound, (b, N, xi, i, dev, bound)
                maxdev = max(maxdev, dev / bound)
            print(f"b={b} N={N} xi={xi} points={n} ties={ties} hits={hits} "
                  f"min ratio={float(min(Q(h, n) for h in hits)):.5f}")
    print(f"TOTAL points={total} ties={total_ties} combinations={combos}")
    print(f"worst ratio={worst[0]} ~ {float(worst[0]):.6f} at b={worst[1]} N={worst[2]} xi={worst[3]} alphabet#{worst[4]}; >= 1/200: {worst[0] >= Q(1, 200)}")
    print(f"max |grid proportion - volume fraction| / (8b/N) = {maxdev:.6f} (must be <= 1)")


if __name__ == '__main__':
    main()
