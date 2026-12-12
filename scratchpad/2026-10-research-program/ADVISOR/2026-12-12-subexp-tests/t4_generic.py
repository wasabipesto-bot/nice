"""Generic residues: how far does simultaneous rational approximation of the two affine-zone slopes compress the
top-of-zone blocks?  For low residue y (M = b^s), alpha2 = 2y/M, alpha3 = 3y^2/M (mod 1) are the slopes of
frac(n^2/M^2), frac(n^3/M^2) in x.  With D phases x = r + D j, phase drift per step is ||D alpha_r||, so the exact
run count over a range of H values is J(D) = sum over phases of runs; formula model J~(D) = D + Q H (||D a2|| + ||D a3||).
Part 1: exact J(D) against the model on small cases.  Part 2: min_D J~(D) for sampled y at b = 40, 64 (H large),
against H and against the prediction 3 (Q H)^(2/3).
usage: python3 -I t4_generic.py"""
import sys, os, random, math
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from common import rng, ndig
random.seed(7)


def nd(v, M):  # ||v / M|| as a fraction of 1, v integer numerator
    r = v % M
    return min(r, M - r) / M


def exact_J(b, s, w, y, x0, x1, D):
    M = b ** s; M2 = M * M; sh = b ** (2 * s - w)
    H = x1 - x0 + 1
    blk = [(((M * x + y) ** 2 % M2) // sh, ((M * x + y) ** 3 % M2) // sh) for x in range(x0, x1 + 1)]
    J = 0
    for r in range(D):
        prev = None
        for i in range(r, H, D):
            if blk[i] != prev:
                J += 1; prev = blk[i]
    return J


def model_J(b, s, w, y, H, D):
    M = b ** s; Q = b ** w
    return D + Q * H * (nd(D * 2 * y, M) + nd(D * 3 * y * y, M))


print("part 1: exact runs vs model (b, s, w, y, H, D, exact, model)")
for b, s in ((24, 2), (25, 2), (33, 2)):
    lo, hi = rng(b); M = b ** s
    for _ in range(3):
        y = random.randrange(M)
        x0 = -(-(lo - y) // M); x1 = min((hi - y) // M, x0 + 20000)
        H = x1 - x0 + 1
        best = min(range(1, 200), key=lambda D: model_J(b, s, 1, y, H, D))
        for D in sorted({1, best, 2 * best}):
            print(b, s, 1, y, H, D, exact_J(b, s, 1, y, x0, x1, D), round(model_J(b, s, 1, y, H, D)))
print("part 2: sampled generic y, model minimum over D <= Dmax")
for b, s, w, Dmax in ((40, 3, 1, 300000), (64, 6, 1, 3000000), (64, 6, 2, 3000000)):
    lo, hi = rng(b); M = b ** s; Q = b ** w
    H = (hi - lo) // M
    pred = 3 * (Q * H) ** (2 / 3)
    res = []
    for _ in range(4):
        y = random.randrange(M)
        a2 = 2 * y % M; a3 = 3 * y * y % M
        best = None
        for D in range(1, Dmax + 1):
            r2 = D * a2 % M; r3 = D * a3 % M
            e = (min(r2, M - r2) + min(r3, M - r3)) / M
            J = D + Q * H * e
            if best is None or J < best[0]:
                best = (J, D)
        res.append(best)
    print(f"b={b} s={s} w={w} H={H:.3e} pred 3(QH)^(2/3)={pred:.3e}; per y (J*, D*): " +
          ", ".join(f"({j:.2e}, {d})" for j, d in res) + f"; H/J* = " + ", ".join(f"{H/j:.1f}" for j, _ in res))
