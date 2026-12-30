"""Referee B, pull request 268: the contributed numbers, recomputed with my own objects (lemmas.py).
The histories are the ones the notes name (read in check.py, not run): paths (1..8), (R, 2R, .., 8R),
(0,0,1,2,3,2,0,2) at depths 0..4; p = 17, n = 3, R = 1, 2."""
from fractions import Fraction as F
import lemmas as L

p, n, s = 17, 3, 4
total = changed = bound_fail = zero_eq_fail = 0
for R in (1, 2):
    b = p * R
    paths = [tuple(range(1, 9)), tuple(R * k for k in range(1, 9)), (0, 0, 1, 2, 3, 2, 0, 2)]
    checks = 0
    for E, c in ((1, 1), (R, 4)):
        for C in range(R**n * E):
            z = L.word_test(p, R, n, E, C, s)
            zr = L.word_test(p, R, n, E, C, s, renormalise=True)
            dfc = L.deficit(z, b)
            assert 0 < dfc <= F(n * n * c, p)
            for path in paths:
                for i in range(5):
                    v, vr = L.value(z, i, path), L.value(zr, i, path)
                    checks += 1
                    changed += v != vr
                    dv = v - L.centre(z, i, b)
                    if abs(dv) > dfc + F(n * c + i * L.stepsize(n, c), p):
                        bound_fail += 1
                    if i == 0:
                        zl = L.total(z) - v
                        if dv != -dfc - zl:
                            zero_eq_fail += 1
    print(f"R={R}: class/history checks {checks}")
    total += checks
print(f"total {total}; values changed under the renormalised denominator {changed}; "
      f"bound deficit + nc/p + 2inc... failures {bound_fail}; depth-0 identity failures {zero_eq_fail}")

# deadlines (0,1,4): weighted test, atoms (u,u+1,u+2), u < p, weight 1/(2p), p = 17, R = 2
p, R = 17, 2
b = p * R
z = dict(name="mixed", arity=3, due=(0, 1, 4), weighted=True,
         atoms=[(F(1, 2 * p), (u, u + 1, u + 2)) for u in range(p)])
vals = [L.value(z, 4, tuple(range(1, 9))), L.value(z, 4, tuple(range(8, 0, -1)))]
d0 = L.dev(z, 0, tuple(range(1, 9)), b)
print("deadline values at depth 4, two orders:", vals, "; depth-0 deviation", d0,
      "; charge M =", L.charge_M(z, p))
# signed pairs at t = log 2 for the empty weighted (dev 0) and empty ordinary (dev -1) tests
for name, z in (("vacant", L.vacant()), ("empty ordinary", L.empty_ordinary())):
    dv = L.dev(z, 3, tuple(range(1, 7)), b)
    print(name, "dev", dv, "pair 2^dev + 2^-dev =", F(2) ** int(dv) + F(2) ** int(-dv))

# path classification with the notes' convention: zero or a repeat anywhere -> illegal; else over the cap -> cap
from itertools import product
tot = [0, 0, 0]
first_kill_cap_but_illegal = 0
for p, R, i in [(5, 2, 2), (7, 2, 2), (17, 1, 1)]:
    for path in product(range(p * R), repeat=2 * i):
        w, _, kind = L.mass_and_factors(p, R, path)
        cnt = {}
        for x in path:
            cnt[x % R] = cnt.get(x % R, 0) + 1
        if 0 in path or len(set(path)) < len(path):
            tot[2] += 1
            assert w == 0
            first_kill_cap_but_illegal += kind == "cap"
        elif max(cnt.values()) > p // 2:
            tot[1] += 1
            assert w == 0
        else:
            tot[0] += 1
            assert w > 0
print("paths live / over cap / illegal (notes' convention):", tot, "of", sum(tot),
      "; illegal paths that the first-killing-letter convention calls cap:", first_kill_cap_but_illegal)
