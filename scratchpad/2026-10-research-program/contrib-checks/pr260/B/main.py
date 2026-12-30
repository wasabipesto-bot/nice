#!/usr/bin/env python3
"""Driver: repro (the contributed table), brute (merge vs letter-by-letter), cases (own cases + mutants), sizes."""
import random
import sys
from fractions import Fraction as F
from math import gcd

from taylor import Test, draw, evaluate, mass


def floor12(x):
    return (x * 10 ** 12).__floor__()


def repro():
    print("== reproduction of the contributed table (units 1e-12, lower endpoints)")
    # (73,1): r = 0, k = 1, frozen pair (4, 8) = (2^2, 2^3) mod 73
    for (p, R, frozen, offs, temp) in [(73, 1, (4, 8), (0, 0), F(1)),
                                       (33, 2, tuple(range(1, 24)) + (25, 27, 29), (1, 0), F(1, 2))]:
        n, Mv, k = 2, F(4), 1
        b = p * R
        j = len(frozen) // 2
        i = j + n
        m = n + 3
        classes = [(b ** m - b * b + c * b + a) % R ** m for a, c in zip(frozen[-2:], offs)]
        x, y, z = b - 1, b - 2, b - 3
        T = Test([((x, y), F(2, p)), ((x, z), F(2, p))], (j + 1, i + 1), True, b)
        leaves = draw(p, R, n, k, frozen, classes, [x, y, z])
        res = evaluate(p, R, n, frozen, leaves, T, [-temp, F(0), temp], Mval=Mv)
        print("p,R", p, R, "j", j, "mass", mass(p, R, frozen), "leaves", len(leaves),
              "Pr(J)", res[0]["PJ"], "Pr(Jfinal)", res[0]["PJf"])
        for r in res:
            print("  theta", r["theta"], "increment", floor12(r["A"][0]), floor12(r["A"][1]),
                  "linear", floor12(r["theta"] * r["S"]), "final mask", floor12(r["Af"][0]), floor12(r["Af"][1]),
                  "holds", r["holds"], "ratio", float(r["main"][1] / r["bound"]) if r["bound"] else None)
        if p == 73:
            # D = max over the bin, the word class and this test at depth j
            bin_dev = abs(F(p - 3, p) - (1 - F(2 * j, b)))
            word_dev = abs(F((p - 3) * (p - 4), p * p) - (1 - F(2 * j, b)) ** n)
            test_dev = abs(T.dev(list(frozen), j))
            print("  D parts: bin", bin_dev, "word", word_dev, "test", test_dev, "max", max(bin_dev, word_dev, test_dev))


def brute():
    print("== merged enumeration vs letter-by-letter")
    cases = [(5, 2, 1, 1, (1, 2), 3), (7, 1, 1, 1, (3, 5), 0), (5, 3, 1, 1, (1, 2), 7),
             (7, 2, 1, 1, (1, 3, 5, 2), 5), (7, 2, 2, 1, (3, 4), 1), (7, 3, 1, 1, (1, 5, 4, 2), 2)]
    for p, R, n, k, frozen, cls in cases:
        b = p * R
        j = len(frozen) // 2
        i = j + n
        classes = [(frozen[-2] + R * cls) % R ** (k + n + 1), (frozen[-1] + R * (cls + 1)) % R ** (k + n + 1)]
        free = [y for y in range(1, b) if y not in frozen]
        tracked = free[-3:]
        T = Test([((tracked[0], tracked[1]), F(1, 3)), ((tracked[0], tracked[2]), F(1, 4))], (j + 1, i + 1), True, b)
        T2 = Test([((tracked[2],), F(1, 2))], (i + 1,), False, b)
        L1 = draw(p, R, n, k, frozen, classes, tracked)
        L2 = draw(p, R, n, k, frozen, classes, list(range(1, b)))
        ok = True
        for TT in (T, T2):
            r1 = evaluate(p, R, n, frozen, L1, TT, [F(1, 100)])
            r2 = evaluate(p, R, n, frozen, L2, TT, [F(1, 100)])
            for key in ("L", "S", "Sf", "PJ", "PJf", "A", "Af"):
                if r1[0][key] != r2[0][key]:
                    ok = False
        print(" ", (p, R, n, k, frozen), "leaves", len(L1), len(L2), "equal", ok)


def rand_case(rng):
    while True:
        p = rng.choice([5, 7, 9, 11, 13])
        R = rng.choice([1, 1, 2, 2, 3])
        if gcd(p, R) != 1:
            continue
        n = rng.choice([0, 1, 2]) if R <= 2 else rng.choice([0, 1])
        if p >= 11 and R == 2 and n == 2:
            pass
        k = rng.choice([0, 1, 1, 2])
        r = rng.choice([0, 1, 2, 3])
        j = r + k
        i = j + n
        b = p * R
        if 2 * (i + 1) > b:
            continue
        free = list(range(1, b))
        # load one bin near the cap sometimes, for partial survival
        rng.shuffle(free)
        if rng.random() < 0.5 and R >= 1:
            c = rng.randrange(R)
            inbin = [y for y in free if y % R == c]
            other = [y for y in free if y % R != c]
            free = inbin[: max(0, p // 2 - rng.choice([0, 1, 2]))] + other + inbin[p // 2:]
        frozen = tuple(free[: 2 * j])
        if len(frozen) < 2 * j:
            continue
        counts = [sum(1 for y in frozen if y % R == c) for c in range(R)]
        if any(counts[c] + 2 * (n + 1) > p - (1 if c == 0 else 0) for c in range(R)):
            continue
        Kmod = R ** (k + n + 1)
        classes = []
        for s in (0, 1):
            low = sum(frozen[2 * r + 2 * v + s] * b ** v for v in range(k))
            classes.append((low + R ** k * rng.randrange(R ** (n + 1))) % Kmod if R > 1 else 0)
        return p, R, n, k, r, frozen, classes


def rand_tests(rng, p, R, n, j, i, frozen, b):
    free = [y for y in range(1, b) if y not in frozen]
    tr = rng.sample(free, min(3, len(free)))
    fz = frozen[0] if frozen else tr[0]
    pool = tr + [fz, 0]
    tests = []
    x, y, z = (tr + tr)[:3]
    tests.append(("shared", Test([((x, y), F(2, p)), ((x, z), F(2, p))], (j + 1, i + 1), True, b)))
    tests.append(("open-ord", Test([((x, z), F(2, 5)), ((z, y), F(1, 2))], (i + 1, i + 2), False, b)))
    tests.append(("repeat", Test([((x, x), F(1, 2)), ((0, z), F(1, 4))], (i + 1, i + 1), True, b)))
    tests.append(("stale", Test([((fz, y), F(1, 4))], (0, i + 1), True, b)))
    tests.append(("inside", Test([((x,), F(1, 3)), ((y,), F(1, 3))], (j + 1,), True, b)))
    tests.append(("empty", Test([((), F(1))], (), rng.random() < 0.5, b)))
    for _ in range(4):
        a = rng.randrange(0, n + 2)
        dues = tuple(rng.choice([0, max(j - 1, 0), j, j + 1, i, i + 1, i + 2, 10 ** 6]) for _ in range(a))
        natoms = rng.randrange(1, 4)
        ws = [F(rng.randrange(1, 6), 6 * natoms) for _ in range(natoms)]
        atoms = [(tuple(rng.choice(pool) for _ in range(a)), w) for w in ws]
        tests.append(("rand%d" % a, Test(atoms, dues, rng.random() < 0.5, b)))
    return tr, tests


def cases(seed, count):
    rng = random.Random(seed)
    tot = dict(checks=0, holds=0, inputs_bad=0, pure_final_holds=0, mixed1_fails=0, mixed2_fails=0,
               opp_fails=0, mean2_fails=0, pw_fail=0, zero_ok=0, zero_rows=0, partialJ=0, zeromass=0)
    worst = (F(0), None)
    worst_pw = F(0)
    nonvac = []
    pern = {}
    for c in range(count):
        p, R, n, k, r, frozen, classes = rand_case(rng)
        b = p * R
        j = r + k
        i = j + n
        tr, tests = rand_tests(rng, p, R, n, j, i, frozen, b)
        try:
            leaves = draw(p, R, n, k, frozen, classes, tr + [0] + list(frozen[:1]))
        except RuntimeError as e:
            print("case", c, "skipped", e)
            continue
        W = mass(p, R, frozen)
        line = []
        for name, T in tests:
            M = T.M(p)
            B = 2 * T.arity * (M + 1) / F(p)
            tedge = 1 / ((n + 1) * B) if B > 0 else F(1)
            ths = [F(0)]
            for f in (F(1), F(1, 2), F(1, 10), F(1, 100)):
                ths += [tedge * f, -tedge * f]
            res = evaluate(p, R, n, frozen, leaves, T, ths)
            for rr in res:
                tot["checks"] += 1
                tot["holds"] += rr["holds"]
                tot["inputs_bad"] += (not rr["inputs_ok"])
                tot["pure_final_holds"] += rr["pure_final_holds"]
                tot["mixed1_fails"] += rr["mixed1_fails"]
                tot["mixed2_fails"] += rr["mixed2_fails"]
                tot["opp_fails"] += rr["opp_fails"]
                tot["mean2_fails"] += rr["mean2_fails"]
                tot["pw_fail"] += rr["pw_fail"]
                worst_pw = max(worst_pw, rr["pw_max"])
                if rr["theta"] == 0:
                    tot["zero_rows"] += 1
                    tot["zero_ok"] += rr["zero_ok"]
                if rr["factor"] is not None and rr["factor"] > worst[0]:
                    worst = (rr["factor"], (p, R, n, k, r, name, rr["theta"]))
                if rr["factor"] is not None and rr["factor"] > pern.get(n, (F(0),))[0]:
                    pern[n] = (rr["factor"], (p, R, n, k, r, name, rr["theta"]))
                if rr["factor"] is not None and rr["main"][0] > 0:
                    nonvac.append(rr["factor"])
            if res:
                line.append("%s:%.3g" % (name, float(max((x["factor"] or 0) for x in res))))
        PJ = res[0]["PJ"] if res else None
        if PJ is not None and 0 < PJ < 1:
            tot["partialJ"] += 1
        if W == 0:
            tot["zeromass"] += 1
        print("case", c, (p, R, n, k, r), "W>0" if W > 0 else "W=0", "leaves", len(leaves),
              "Pr(J)", PJ, " ".join(line))
    print("TOTALS", tot)
    print("largest needed factor c in LHS <= c t^2 (P/p) E|Z| :", float(worst[0]), "at", worst[1],
          "(stated factor 4n+1)")
    for nn in sorted(pern):
        print("  n =", nn, "largest needed factor", float(pern[nn][0]), "stated", 4 * nn + 1, "at", pern[nn][1])
    print("largest pathwise ratio to (4|v|+|u|)|u| :", float(worst_pw))


if __name__ == "__main__":
    mode = sys.argv[1]
    if mode == "repro":
        repro()
    elif mode == "brute":
        brute()
    elif mode == "cases":
        cases(int(sys.argv[2]), int(sys.argv[3]))
