"""Referee B, PR 228: driver.  python3 main228.py ident5 | ident7 | table | mut | tests"""
import sys, math, random
from fractions import Fraction as Fr
from draw228 import (lhs, rhs, lean_drawn, same, total, weight, left_at, respects, paired_U,
                     pairs_digits, rep, inv_c)

part = sys.argv[1]


def ident(cases):
    for (p, R, a0, r, m, k) in cases:
        i, j = r + m, r + k
        L = lhs(p, R, a0, r, m, k)
        M, st = rhs(p, R, a0, i, j)
        N = lean_drawn(p, R, a0, r, m, k)
        K, st2 = rhs(p, R, a0, i, j, frozenset({"nokill"}))
        d1, n1 = same(L, M)
        d2, n2 = same(M, N)
        d3, _ = same(M, K)
        print("p=%d R=%d a0=%d r=%d m=%d k=%d (i=%d j=%d l=%d): paths %d; LHS!=mine %d; "
              "mine!=Lean-literal %d; mass %s; stops %d partial %d; unkilled+survival: "
              "differs %d, undefined steps %d"
              % (p, R, a0, r, m, k, i, j, m - k, n1, d1, d2, total(M), st["stops"],
                 st["partial"], d3, st2["undefined"]), flush=True)


if part == "ident5":
    cases = []
    for R in (1, 2, 3, 4, 6):
        for a0 in (2, 3):
            for rmk in ((1, 2, 0), (1, 2, 1), (1, 2, 2), (2, 1, 0), (1, 3, 1), (2, 2, 1), (0, 3, 1)):
                cases.append((5, R, a0) + rmk)
    for a0 in (0, 7):
        for rmk in ((1, 2, 0), (1, 3, 1)):
            cases.append((5, 4, a0) + rmk)
    ident(cases)

if part == "ident7":
    cases = []
    for R in (2, 3, 4, 5, 6):
        for a0 in (2, 5):
            for rmk in ((1, 2, 0), (1, 2, 1), (2, 1, 0), (1, 2, 2)):
                cases.append((7, R, a0) + rmk)
    for (p, R, a0) in ((5, 7, 2), (5, 7, 3), (5, 9, 2), (4, 3, 1), (6, 5, 1), (9, 2, 2), (9, 4, 3)):
        for rmk in ((1, 2, 0), (1, 2, 1), (2, 1, 1)):
            cases.append((p, R, a0) + rmk)
    ident(cases)

if part == "table":
    for (p, R, i, j) in ((5, 3, 2, 1), (5, 4, 4, 3), (5, 4, 4, 2), (5, 6, 4, 2), (7, 4, 4, 2),
                         (7, 6, 3, 3)):
        r, m, k = 1, i - 1, j - 1
        O = lhs(p, R, 2, r, m, k, refresh=False)
        L = lhs(p, R, 2, r, m, k)
        M, st = rhs(p, R, 2, i, j)
        d, n = same(L, M)
        print("(%d,%d,%d,%d): observed %s | drawn %s | stops %d | partial %d | refreshed=drawn on "
              "%d paths, %d differ" % (p, R, i, j, total(O), total(M), st["stops"], st["partial"], n, d),
              flush=True)

if part == "mut":
    cases = [(5, 4, 2, 1, 3, 1), (5, 6, 2, 1, 3, 1), (5, 3, 2, 1, 2, 0), (7, 4, 2, 1, 2, 0),
             (5, 2, 3, 1, 2, 0)]
    muts = ["renorm", "cube_first", "stale", "cap_up", "cap_down", "no_delete", "zero_p",
            "wrong_word", "inverse_c"]
    for (p, R, a0, r, m, k) in cases:
        i, j = r + m, r + k
        L = lhs(p, R, a0, r, m, k)
        M, _ = rhs(p, R, a0, i, j)
        line = ["p=%d R=%d a0=%d i=%d j=%d: true %d" % (p, R, a0, i, j, same(L, M)[0])]
        for mu in muts:
            X, _ = rhs(p, R, a0, i, j, frozenset({mu}))
            line.append("%s %d" % (mu, same(L, X)[0]))
        S = lhs(p, R, a0, r, m, k, same_offset=True)
        line.append("same_offset %d" % same(S, M)[0])
        print("; ".join(line), flush=True)

if part == "tests":
    rng = random.Random(228)
    for (p, R, a0, r, m, k) in ((5, 4, 2, 1, 3, 1), (5, 6, 3, 2, 2, 0), (7, 3, 2, 1, 2, 1)):
        i, j, b, l = r + m, r + k, p * R, m - k
        O = lhs(p, R, a0, r, m, k, refresh=False)   # original roots: observed
        F = lhs(p, R, a0, r, m, k)                  # refreshed (step) side of delta
        D, _ = rhs(p, R, a0, i, j)                  # my killed draw
        allp = set(O) | set(F) | set(D)
        # fixed tests
        for U in (set(), {1}, {R + 1, 2 * R + 3}, {0}, {0, 1}):
            U = {u % b for u in U}
            test = lambda path: 1 if all(left_at(path, i, i)(u) for u in U) else 0
            gap = sum(O[x] * test(x) for x in O) - sum(D[x] * test(x) for x in D)
            delta = sum(paired_U(x, p, R, U | {0}) * O[x] / weight(x, p, R) for x in O) - \
                sum(paired_U(x, p, R, U | {0}) * F[x] / weight(x, p, R) for x in F)
            print("p=%d R=%d a0=%d i=%d j=%d U=%s: gap %s delta %s equal %s"
                  % (p, R, a0, i, j, sorted(U), gap, delta, gap == delta), flush=True)
        # timed tests: tuples of lengths 1..3, deadlines 0..i+1 on both sides of the split
        for trial in range(3):
            n = trial + 1
            tuples = [tuple(rng.randrange(b) for _ in range(n)) for _ in range(5)]
            dues = [tuple(rng.randrange(i + 2) for _ in range(n)) for _ in range(5)]
            ws = [Fr(rng.randrange(1, 5), 25) for _ in range(5)]
            U = {rng.randrange(1, b)}
            mism = 0
            for x in allp:
                h1 = sum(w for w, tu, du in zip(ws, tuples, dues)
                         if all(left_at(x, dd, i)(d) for d, dd in zip(tu, du)))
                h2 = sum(w for w, tu, du in zip(ws, tuples, dues) if respects(x, r, tu, du))
                mism += h1 != h2
            for t in (0.7, -1.3):
                u = 0.3
                def H(x):
                    return float(sum(w for w, tu, du in zip(ws, tuples, dues)
                                     if all(left_at(x, dd, i)(d) for d, dd in zip(tu, du))))
                def Hr(x):
                    return float(sum(w for w, tu, du in zip(ws, tuples, dues) if respects(x, r, tu, du)))
                test = lambda x: 1 if all(left_at(x, i, i)(uu) for uu in U) else 0
                gap = sum(float(O[x]) * test(x) * math.exp(t * (H(x) - u)) for x in O) - \
                    sum(float(D[x]) * test(x) * math.exp(t * (H(x) - u)) for x in D)
                tim = sum(float(paired_U(x, p, R, U | {0}) * O[x] / weight(x, p, R)) *
                          math.exp(t * (Hr(x) - u)) for x in O) - \
                    sum(float(paired_U(x, p, R, U | {0}) * F[x] / weight(x, p, R)) *
                        math.exp(t * (Hr(x) - u)) for x in F)
                print("  timed len %d t=%+.1f: statistic mismatches %d of %d paths; gap %.15f "
                      "timed %.15f diff %.1e" % (n, t, mism, len(allp), gap, tim, abs(gap - tim)),
                      flush=True)

if part == "mut2":
    # one offset for both words can only be detected when the lift direction (2a0, 3a0^2) is
    # parallel to the diagonal, i.e. 3 a0 = 2 mod p; elsewhere lifts x diagonal fill T^2.
    for (p, R, a0, r, m, k) in ((5, 4, 4, 1, 3, 1), (5, 6, 4, 1, 3, 1), (5, 7, 4, 1, 2, 0),
                                (7, 4, 3, 1, 2, 0), (7, 6, 3, 1, 2, 0), (7, 4, 2, 1, 2, 0)):
        i, j = r + m, r + k
        L = lhs(p, R, a0, r, m, k)
        M, _ = rhs(p, R, a0, i, j)
        S = lhs(p, R, a0, r, m, k, same_offset=True)
        print("p=%d R=%d a0=%d (3a0-2 mod p = %d) i=%d j=%d: paths %d, true differs %d, "
              "same_offset differs %d" % (p, R, a0, (3 * a0 - 2) % p, i, j, len(set(L) | set(M)),
                                          same(L, M)[0], same(S, M)[0]), flush=True)
