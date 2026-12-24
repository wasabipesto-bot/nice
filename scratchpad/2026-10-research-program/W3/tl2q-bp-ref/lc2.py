"""Referee tl2q-bp-ref: Lemma C'' of TL-2Q-BP at small parameters, with lc.py (the referee's own Lemma C checker).
For d < q/2 put eps := 1 - d/q (the largest eps allowed), beta = 2 eps - 1, n = 2 or 3, j = d - n, |U| = 2j.
Checks per (U, c): Lemma C holds (lc.check), the bracket 2D/F' + max(D^2, F')/(F'(F'-1)) < 3 (D exact),
|theta| < eps^-2, f_min >= beta q + 2n, and every factor of Lambda <= q (I_{n-l} + 2l + 1)/(beta q)^2."""
import sys, random, itertools
from fractions import Fraction as Fr
sys.argv_orig = list(sys.argv); sys.argv = [sys.argv[0], "none"]
exec(open('lc.py').read().split("mode = sys.argv[1]")[0])
random.seed(11)
def run2(b, n, d, nU):
    q = b // 2; j = d - n; eps = Fr(q - d, q); beta = 2 * eps - 1
    assert eps > Fr(1, 2)
    sets = []
    for p in (0, 1):  # one parity as full as allowed (adversarial for parity)
        par = [s for s in range(b) if s % 2 == p]
        k = min(2 * j, q - 2 * n)
        rest = [s for s in range(b) if s % 2 != p]
        sets.append(set(par[:k]) | set(rest[:2 * j - k]))
    for r in range(4):  # a class mod 4 first
        cls = [s for s in range(b) if s % 4 == r]; others = [s for s in range(b) if s % 4 != r]
        U = set(cls[:2 * j]); U |= set(others[:2 * j - len(U)]); sets.append(U)
    while len(sets) < nU: sets.append(set(random.sample(range(b), 2 * j)))
    nc = bad = 0; worst = 0; maxbr = 0
    for U in sets:
        S = [s for s in range(b) if s not in U]
        f = [sum(1 for s in S if s % 2 == p) for p in (0, 1)]
        if min(f) < beta * q + 2 * n: bad += 1; print("f_min fails", sorted(U)); continue
        for c2, c3 in itertools.product(range(2 ** n), repeat=2):
            r = check(b, U, n, c2, c3, do_tau=(n == 2), direct=(n == 2))
            if r is None: continue
            nc += 1
            Fp = b - 2 * j - 2 * (n - 1)
            # D exact: recompute from the bound's ingredients: theta bound = Lam * bracket
            br = r['bound'] / r['Lam'] if r['Lam'] else 0
            maxbr = max(maxbr, br)
            if br >= 3 or abs(r['theta']) >= eps ** -2 or r['bad']: bad += 1; print("FAIL", b, n, d, sorted(U), c2, c3, r['bad'], float(br))
            worst = max(worst, abs(r['theta']))
            for l in range(n - 1):
                h = n - l; I = max(imb(S, h, 0), imb(S, h, 1))
                fac = Fr(max(f) * (I + 2 * l + 1), (min(f) - 2 * l) * (min(f) - 2 * l - 1))
                if fac > Fr(q * (I + 2 * l + 1)) / (beta * q) ** 2: bad += 1; print("factor chain fails", sorted(U))
    print(f"b={b} n={n} d={d} eps={float(eps):.3f}: cases {nc}, failures {bad}; max bracket {float(maxbr):.3f} (<3 claimed); "
          f"max |theta| {float(worst):.4f} (< eps^-2 = {float(eps**-2):.3f})", flush=True)
for b, n, d, nU in [tuple(map(int, a.split(","))) for a in sys.argv_orig[1:]] or ((26, 2, 6, 40), (34, 2, 8, 40), (38, 2, 9, 30), (34, 3, 8, 12), (38, 3, 9, 8)):
    run2(b, n, d, nU)
