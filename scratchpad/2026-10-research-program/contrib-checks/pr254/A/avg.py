# Referee A, PR 254: the averaging inequality of `joint` on small exact examples where the suffix's success and
# the prefix's success share the hidden shift digits and are NOT independent; and two mutants that must fail.
from fractions import Fraction as F
import itertools, random

def joint_mass(rows, p, d):
    # rows: (weight, good set, pre: dict H -> prob); hidden digits uniform on p^d points
    return sum(w * sum(pre[H] for H in good) / F(p**d) for w, good, pre in rows)

def check(rows, p, d, L):
    a = min(pre[H] for w, good, pre in rows for H in good)
    assert all(len(good) >= L**d for _, good, _ in rows)
    J = joint_mass(rows, p, d)
    bound = sum(w for w, _, _ in rows) * F(L, p)**d * a
    Ps = sum(w * F(len(good), p**d) for w, good, _ in rows)
    Pp = sum(w * sum(pre.values()) / F(p**d) for w, _, pre in rows)
    a_avg = min(sum(pre.values()) / F(p**d) for _, _, pre in rows)
    return J, bound, Ps * Pp, sum(w for w, _, _ in rows) * F(L, p)**d * a_avg

p, d, L = 3, 1, 1
rows = [(F(1, 2), {0}, {0: F(1, 10), 1: F(1), 2: F(1)}),
        (F(1, 2), {1}, {0: F(1), 1: F(1, 10), 2: F(1)})]
J, bound, prod, avgbound = check(rows, p, d, L)
print(f"example 1: joint={J} bound={bound} holds={bound <= J}; mutant product of unconditional={prod} "
      f"(<= joint? {prod <= J}); mutant prefix bound averaged over H={avgbound} (<= joint? {avgbound <= J})")

random.seed(254)
bad = 0; prod_fail = 0; avg_fail = 0; n = 0
for trial in range(3000):
    p = random.choice([2, 3, 5]); d = random.choice([1, 2]); L = random.randint(1, p)
    pts = list(range(p**d)); rows = []
    for _ in range(random.randint(1, 4)):
        g = set(random.sample(pts, random.randint(L**d, p**d)))
        pre = {H: F(random.randint(0, 20), 20) for H in pts}
        rows.append((F(random.randint(0, 9), 9), g, pre))
    J, bound, prod, avgb = check(rows, p, d, L)
    n += 1
    bad += bound > J; prod_fail += prod > J; avg_fail += avgb > J
print(f"random: {n} instances, averaging inequality violated {bad} times; product mutant exceeds joint in {prod_fail}; "
      f"averaged-prefix mutant exceeds joint in {avg_fail}")
