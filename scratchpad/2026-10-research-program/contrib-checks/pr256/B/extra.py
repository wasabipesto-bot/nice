"""Referee B, pull request 256: the small-discrepancy branch at R = 1 and large p, where the bound G(D+1/p)/b can be
compared with the measured values. At R = 1 the ordinary and narrow classes are all words < p^n, the good words
number (|S|)_n exactly, Windows holds with l = t = 0. Exact fractions.
"""
from fractions import Fraction as F
from math import perm
from exact import Test, run_case, G, rateK


def fine_D_R1(p, n, frozen, j, z, dj):
    b = p
    u = 1 - F(2 * j, b)
    legal = len(set(frozen)) == len(frozen) and 0 not in frozen
    if not (legal and F(3, 4) <= u <= 1 and 40 * (n + 1) <= 3 * p and z.a <= n):
        return None
    for tup, w in z.atoms:
        if w > 0 and len(set(tup)) != len(tup):
            return None
    if not z.weighted and not all(t > j + n for t in z.due):
        return None
    S = p - 1 - len(frozen)
    D = max(abs(dj), abs(F(S, p) - u), abs(F(perm(S, n), p**n) - u**n))
    return D if D < F(1, 10) else None


for (p, n, lower, sq, cu) in [(10007, 1, (1, 2), (3,), (4,)), (10007, 2, (1, 2), (3,), (4,)),
                              (1000003, 2, (1, 2, 5, 6), (3,), (4,)), (1000000007, 2, (1, 2), (3,), (4,))]:
    b = p
    k = len(sq)
    j = len(lower) // 2 + k
    i = j + n
    x, y, zz = b - 1, b - 2, b - 3
    frozen = list(lower) + [sq[0], cu[0]]
    tests = []
    for wc in (True, False):
        tests += [Test("open", [((x, zz), F(2, 5)), ((zz, y), F(1, 2))], (i + 1, i + 2), wc),
                  Test("mixed", [((x, y), F(1, 3)), ((x, zz), F(1, 6))], (j + 1, i + 1), wc),
                  Test("single", [((x,), F(1, 2)), ((y,), F(1, 2))], (i + 1,), wc),
                  Test("empty", [((), F(1))], (), wc)]
    w1 = sq[0] + 7 * b
    w2 = cu[0] + 9 * b
    res = run_case(p, 1, n, list(lower), w1, w2, k, tests, [])
    assert res['total'] == 1 and res['coarse']
    print("p", p, "n", n, "j", j, "Pr(J=1)", res['PJ'])
    for z in tests:
        st = res['tests'][(z.name, z.weighted)]
        D = fine_D_R1(p, n, frozen, j, z, st['dj'])
        nm = "%s/%s" % (z.name, "w" if z.weighted else "o")
        if D is None:
            print("   ", nm, "small branch hypotheses fail; E|Z|*b =", float(st['EabsZ'] * b))
            continue
        bound = G(n, z.a) * (D + F(1, p)) / b
        print("   ", nm, "D = %.3e" % float(D), "|E[JZ]|*b = %.3e" % float(abs(st['EJZ']) * b),
              "E|Z|*b = %.3e" % float(st['EabsZ'] * b), "G(D+1/p) = %.3e" % float(bound * b),
              "holds", abs(st['EJZ']) <= bound, "eff |E[JZ]|*b/(D+1/p) = %.3f" % float(abs(st['EJZ']) * b / (D + F(1, p))),
              "G = %.4g" % float(G(n, z.a)), "F_n(D+1/p) < E|Z|*b/100:", rateK(n) * (D + F(1, p)) < st['EabsZ'] * b / 100)
