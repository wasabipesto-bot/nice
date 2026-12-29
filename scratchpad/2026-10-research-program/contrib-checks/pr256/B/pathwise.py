"""Referee B, pull request 256: the pathwise statements on EVERY path (zeros and repeats allowed, as in Lean's
`Path`), including the boundary 2(i+1) = b: range_change, pointwise, earlier_block, and their mutants.
"""
import itertools
import random
from fractions import Fraction as F
from exact import Test

PATH_LIMIT = 300_000   # size limit per (b, length)


def use_of(path):
    u = {}
    for idx, y in enumerate(path):
        if y not in u:
            u[y] = idx
    return u


def rand_test(rnd, b, a, i, weighted):
    natoms = rnd.randrange(0, 5)
    atoms = []
    ws = [F(rnd.randrange(0, 4), 1) for _ in range(natoms)]
    tot = sum(ws) or F(1)
    scale = F(rnd.randrange(1, 4), 3)
    for t in range(natoms):
        tup = tuple(rnd.randrange(b) for _ in range(a))
        atoms.append((tup, ws[t] / tot * scale))
    due = tuple(rnd.choice([0, 1, i, i + 1, i + 2, 10**6]) for _ in range(a))
    return Test("rand", atoms, due, weighted)


def main():
    rnd = random.Random(2026)
    fails = []
    mut = {"P_no_plus1": 0, "upper_a/b": 0, "lower_-aM/p": 0, "per_atom": 0, "earlier_(n-1)P/p": 0}
    checks = 0
    tests_done = 0
    # (p, R, i): 2(i+1) <= b, equality included
    for (p, R, i) in [(3, 2, 2), (2, 3, 2), (5, 1, 1), (7, 1, 2), (3, 1, 0), (2, 2, 1), (4, 1, 1)]:
        b = p * R
        assert 2 * (i + 1) <= b
        L = 2 * (i + 1)
        assert b**L <= PATH_LIMIT
        paths = list(itertools.product(range(b), repeat=L))
        uses = [use_of(pa) for pa in paths]
        for trial in range(40 if len(paths) < 5000 else 6):
            a = rnd.randrange(0, 4)
            for weighted in (True, False):
                z = rand_test(rnd, b, a, i, weighted)
                tests_done += 1
                M = z.M(p)
                Ma = z.M_atom(p)
                P = 2 * a * (M + 1)
                for u in uses:
                    Z = z.dev(i + 1, u, b) - z.dev(i, u, b)
                    checks += 1
                    if not (-2 * a * M / p <= Z <= F(2 * a, b)):
                        fails.append(("range_change", p, R, i, z.atoms, z.due, weighted, Z))
                    if abs(Z) > P / p:
                        fails.append(("pointwise", p, R, i, Z))
                    # earlier_block: j + n = i + 1 <= b/2, n = i + 1 - j, every j
                    for j in range(0, i + 2):
                        n = i + 1 - j
                        blk = abs(z.dev(i + 1, u, b) - z.dev(j, u, b))
                        if blk > n * P / p:
                            fails.append(("earlier_block", p, R, j, n, blk))
                        if n >= 1 and blk > (n - 1) * P / p:
                            mut["earlier_(n-1)P/p"] += 1
                    if abs(Z) > 2 * a * M / p:
                        mut["P_no_plus1"] += 1
                    if Z > F(a, b):
                        mut["upper_a/b"] += 1
                    if Z < -a * M / p:
                        mut["lower_-aM/p"] += 1
                    if abs(Z) > 2 * a * (Ma + 1) / p:
                        mut["per_atom"] += 1
    print("pathwise: tests", tests_done, "path evaluations", checks, "failures", len(fails))
    for f in fails[:20]:
        print("FAIL", f)
    print("mutant failures (path, test) counts:", mut)


main()
