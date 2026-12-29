"""Referee B, pull request 256: a second, independent evaluation, by plain enumeration of every path letter by
letter (no merging of letters, no loss formula; H and the centres recomputed from their definitions at every depth),
on small cases, compared with exact.py's merged evaluation. The word offsets are read here from the integer word
itself (digit q of w, kept in its class by adding multiples of b^q * R^(m-q), as Lean's `turn` does), not from
exact.py's offset formula.
"""
from fractions import Fraction as F
from exact import run_case
from run import make_tests, words_from, dig   # make_tests/words_from: same test data
import sys

PATH_LIMIT = 2_000_000


def brute(p, R, n, lower, w1, w2, k, tests):
    b = p * R
    m = k + n + 1
    r = len(lower) // 2
    j, i = r + k, r + k + n
    frozen = list(lower)
    for q in range(k):
        frozen += [dig(w1, q, b), dig(w2, q, b)]
    out = []   # (prob, path)
    count = [0]

    def rec(path, words, prob):
        pos = len(path) - 2 * r
        q, side = pos // 2, pos % 2
        if q == k + n + 1:
            count[0] += 1
            assert count[0] <= PATH_LIMIT
            out.append((prob, tuple(path)))
            return
        w = words[side]
        opts = {}
        for a in range(p):
            v = (w + b**q * R**(m - q) * a) % b**m
            opts[dig(v, q, b)] = v
        assert len(opts) == p and len({y % R for y in opts}) == 1
        spare = [y for y in opts if y != 0 and y not in path]
        for y in spare:
            nw = list(words)
            nw[side] = opts[y]
            rec(path + [y], nw, prob / len(spare))

    rec(list(frozen), [w1, w2], F(1))
    cap = p // 2

    def under(path, L):
        c = [0] * R
        for y in path[:L]:
            c[y % R] += 1
        return max(c) <= cap

    def H(z, l, path):
        tot = F(0)
        for tup, w in z.atoms:
            if all(y != 0 and y not in path[:2 * min(l, t)] for y, t in zip(tup, z.due)):
                tot += w
        return tot

    res = {}
    for z in tests:
        EabsZ = EJZ = EZ2 = F(0)
        for prob, path in out:
            Z = (H(z, i + 1, path) - z.centre(i + 1, b)) - (H(z, i, path) - z.centre(i, b))
            EabsZ += prob * abs(Z)
            EZ2 += prob * Z * Z
            if under(path, 2 * i):
                EJZ += prob * Z
        res[(z.name, z.weighted)] = (EabsZ, EJZ, EZ2)
    return res, len(out), sum(pr for pr, _ in out)


for (label, p, R, n, lower, sq, cu, seed) in [("n0-p9", 9, 1, 0, (1, 2), (3,), (4,), 1),
                                              ("n1-p21-R2-nearcap", 21, 2, 1, (1, 3, 5, 7, 9, 11, 13, 15, 17, 2), (), (), 5),
                                              ("n1-p23-R3", 23, 3, 1, (1, 2, 3, 4, 5, 6), (7,), (8,), 9)]:
    k = len(sq)
    w1, w2 = words_from(p, R, n, k, sq, cu, seed)
    b = p * R
    j = len(lower) // 2 + k
    frozen = list(lower) + [x for q in range(k) for x in (dig(w1, q, b), dig(w2, q, b))]
    tests = make_tests(p, R, n, j, j + n, frozen, True)
    bres, npaths, mass = brute(p, R, n, list(lower), w1, w2, k, tests)
    eres = run_case(p, R, n, list(lower), w1, w2, k, tests, [])
    agree = all(bres[key] == (st['EabsZ'], st['EJZ'], st['EZ2']) for key, st in eres['tests'].items())
    print(label, "paths", npaths, "mass", mass, "tests", len(tests), "brute == merged (E|Z|, E[JZ], E[Z^2]):", agree)
    sys.stdout.flush()
