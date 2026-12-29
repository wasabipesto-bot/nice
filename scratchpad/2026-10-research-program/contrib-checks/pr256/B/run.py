"""Referee B, pull request 256: driver. Cases, the three estimates, the further bounds, the mutants.

Usage: python3 run.py [quick|all]
"""
import sys
import random
from fractions import Fraction as F
from math import gcd
from exact import Test, run_case, rateK, G, dig

MODE = sys.argv[1] if len(sys.argv) > 1 else "all"


def words_from(p, R, n, k, sq, cu, seed):
    b = p * R
    m = k + n + 1
    rnd = random.Random(seed)
    w1 = sum(d * b**q for q, d in enumerate(sq)) + sum(rnd.randrange(b) * b**q for q in range(k, m))
    w2 = sum(d * b**q for q, d in enumerate(cu)) + sum(rnd.randrange(b) * b**q for q in range(k, m))
    return w1, w2


def make_tests(p, R, n, j, i, frozen, small):
    b = p * R
    x, y, z = b - 1, b - 2, b - 3
    f0 = frozen[0] if frozen else 1
    T = []
    for wc in (True, False):
        T += [
            Test("open", [((x, z), F(2, 5)), ((z, y), F(1, 2))], (i + 1, i + 2), wc),
            Test("mixed", [((x, y), F(1, 3)), ((x, z), F(1, 6))], (j + 1, i + 1), wc),
            Test("repeat", [((x, x), F(1, 2)), ((0, z), F(1, 4))], (i + 1, i + 1), wc),
            Test("stale", [((f0, y), F(1, 4))], (0, i + 1), wc),
            Test("fixed", [((x, z), F(1, 2))], (i, j), wc),
            Test("empty", [((), F(1))], (), wc),
            Test("zero_mass", [], (i + 1,), wc),
            Test("zero_w", [((x,), F(0)), ((y,), F(0))], (i + 1,), wc),
            Test("heavy", [((x,), F(1, 2)), ((y,), F(1, 2))], (i + 1,), wc),
            Test("frozen_hit", [((f0,), F(1, 2)), ((y,), F(1, 3))], (i + 1,), wc),
        ]
        others = [t for t in range(1, b) if t not in (x, y, z) and t not in frozen][:10]
        T.append(Test("fan", [((x, t), F(1, len(others))) for t in others], (i + 1, i + 1), wc))
    return T


def heavy_tests(p, R, n, j, i, small):
    b = p * R
    H = []
    for wc in (True, False):
        if small:
            for c in range(R):
                letters = [t for t in range(c, b, R)]
                H.append(Test("bin%d" % c, [((t,), F(1, p)) for t in letters], (10**6,), wc))
            if n == 1:
                # narrow words of length 1: letters in a class mod R^2 (record: uniform word in the class)
                for C in range(R * R):
                    letters = [t for t in range(b) if t % (R * R) == C]
                    if letters:
                        H.append(Test("narrow%d" % C, [((t,), F(1, len(letters))) for t in letters], (10**6,), wc))
    # group by name so that both centres share one enumeration
    names = sorted({z.name for z in H})
    return [[z for z in H if z.name == nm] for nm in names]


def fine_D(p, R, n, frozen, j, z, dj):
    """Least D for which the hypotheses of the small branch hold, or None if some structural one fails."""
    b = p * R
    u = 1 - F(2 * j, b)
    # Windows: some l, t in 0..n (natural subtraction)
    A = R**(n + 1)
    win = any(2 * A <= b**n and A * p**(n - l) <= b**n and A <= b**max(n - t, 0) and
              A * p**max(n - t, 0) <= b**max(n - l, 0)
              for l in range(n + 1) for t in range(n + 1))
    legal = len(set(frozen)) == len(frozen) and 0 not in frozen
    if not (win and legal and F(3, 4) <= u <= 1 and 40 * (n + 1) <= 3 * p):
        return None
    if z.a > n:
        return None
    for tup, w in z.atoms:
        if w > 0 and len(set(tup)) != len(tup):
            return None
    if not z.weighted and not all(t > j + n for t in z.due):
        return None
    used = set(frozen)
    S = {t for t in range(1, b) if t not in used}
    D = abs(dj)
    for c in range(R):
        sp = sum(1 for t in range(c, b, R) if t in S)
        D = max(D, abs(F(sp, p) - u))
    for E in sorted({1, R}):
        mod = R**n * E
        for C in range(mod):
            W = [w for w in range(C, b**n, mod)]
            if not W:
                return None
            good = 0
            for w in W:
                ds = [dig(w, q, b) for q in range(n)]
                if len(set(ds)) == n and all(d in S for d in ds):
                    good += 1
            D = max(D, abs(F(good, len(W)) - u**n))
    return D if D < F(1, 10) else None


CASES = []   # (label, p, R, n, lower, sq, cu, seed, small)


def add(label, p, R, n, lower, sq, cu, seed, small):
    CASES.append((label, p, R, n, tuple(lower), tuple(sq), tuple(cu), seed, small))


SMALL = MODE in ("all", "small")
# n = 0 (R = 1 forced by R <= p^0)
add("n0-p9-cap", 9, 1, 0, (1, 2), (3,), (4,), 1, True)
add("n0-p11-empty", 11, 1, 0, (), (), (), 2, True)
add("n0-p13", 13, 1, 0, (5, 7), (), (), 3, True)
# n = 1
add("n1-p21-R1", 21, 1, 1, (1, 2, 3, 4), (5,), (6,), 4, True)
add("n1-p21-R2-nearcap", 21, 2, 1, (1, 3, 5, 7, 9, 11, 13, 15, 17, 2), (), (), 5, True)
for s in (6, 7, 8):
    add("n1-p21-R2-seed%d" % s, 21, 2, 1, (1, 3, 5, 7, 2, 4), (9,), (10,), s, True)
add("n1-p23-R3", 23, 3, 1, (1, 2, 3, 4, 5, 6), (7,), (8,), 9, True)
add("n1-p21-R4", 21, 4, 1, (1, 5, 9, 2), (6,), (3,), 10, True)
add("n1-p25-R2", 25, 2, 1, (1, 3, 2, 4), (5,), (6,), 11, True)
add("n1-p27-R2-fine", 27, 2, 1, (1, 2), (), (), 12, True)
add("n1-p29-R2-fine", 29, 2, 1, (1, 2), (3,), (4,), 13, True)
add("n1-p29-R1-fine", 29, 1, 1, (1, 2), (), (), 14, True)
# n = 2
if MODE in ("all", "n2"):
    add("n2-p33-R2-j13", 33, 2, 2, tuple(range(1, 24)) + (25,), (27,), (29,), None, False)
    add("n2-p33-R2-j14", 33, 2, 2, tuple(range(1, 27)), (27,), (29,), None, False)
    add("n2-p53-R1", 53, 1, 2, (1, 2), (3,), (4,), None, False)
    add("n2-p73-R1-fine", 73, 1, 2, (1, 2), (3,), (4,), None, False)
    add("n2-p35-R3", 35, 3, 2, tuple(range(1, 37)), (37,), (38,), 15, False)
    add("n2-p33-R2-seed", 33, 2, 2, tuple(range(1, 23)), (23,), (24,), 16, False)
CASES = [c for c in CASES if c is not None and (SMALL or c[3] == 2)]


def contributed_words(p, R, n, sq, cu, offs):
    """The word representatives of the contributed rows, as data: digit 0 the frozen letter, digit 1 the
    offset given there, all higher digits b - 1 (b^m - (b - c) b + a with m = n + 3)."""
    b = p * R
    m = n + 3
    return tuple(b**m - (b - c) * b + a for a, c in zip((sq[0], cu[0]), offs))


def main():
    fails = []
    mutants = {k: [] for k in ("P_no_plus1", "C_one_slot", "upper_a/b", "lower_-aM/p", "per_atom",
                               "mask_last_differs", "earlier_(n-1)P/p")}
    room = {"EabsZ*b/C": F(0), "maxabs*p/P": F(0), "EZ2*pb/(PC)": F(0), "C1room": F(0), "block*p/(nP)": F(0)}
    fine_rows = []
    ncases = nchecks = 0
    for (label, p, R, n, lower, sq, cu, seed, small) in CASES:
        k = len(sq)
        j = len(lower) // 2 + k
        i = j + n
        b = p * R
        if seed is None:
            offs = {"n2-p33-R2-j13": (1, 0), "n2-p33-R2-j14": (1, 0)}.get(label, (0, 0))
            w1, w2 = contributed_words(p, R, n, sq, cu, offs)
            # offsets up to word position k + n depend only on the class mod R^(k+n+1), the same for m = n + 3
        else:
            w1, w2 = words_from(p, R, n, k, sq, cu, seed)
        frozen = list(lower)
        for q in range(k):
            frozen += [dig(w1, q, b), dig(w2, q, b)]
        tests = make_tests(p, R, n, j, i, frozen, small)
        out = []
        if R == 1 and n >= 2:
            # one enumeration per test name (both centres): few named letters, so the merged R = 1 draw stays small
            res = None
            for nm in sorted({z.name for z in tests}):
                grp = [z for z in tests if z.name == nm]
                r1 = run_case(p, R, n, list(lower), w1, w2, k, grp, out)
                if res is None:
                    res = r1
                else:
                    assert r1['total'] == res['total'] and r1['PJ'] == res['PJ'] and r1['PJl'] == res['PJl']
                    res['tests'].update(r1['tests'])
                    res['leaves'] += r1['leaves']
        else:
            res = run_case(p, R, n, list(lower), w1, w2, k, tests, out, direct=(n == 0 or label == "n1-p21-R1"))
        global_n[1] += res['direct']
        if R == 1 and label in ("n1-p21-R1", "n0-p9-cap", "n1-p29-R1-fine"):
            # cross-check of the merged R = 1 enumeration against the letter-by-letter one
            res0 = run_case(p, R, n, list(lower), w1, w2, k, tests, [], agg1=False)
            assert res0['total'] == res['total'] and res0['PJ'] == res['PJ'] and res0['PJl'] == res['PJl']
            assert res0['tests'] == res['tests']
            print("   R=1 merged enumeration equals the letter-by-letter one:", len(res['tests']), "test/centre pairs")
        for grp in heavy_tests(p, R, n, j, i, small):
            r2 = run_case(p, R, n, list(lower), w1, w2, k, grp, out)
            assert r2['total'] == res['total'] and r2['PJ'] == res['PJ'] and r2['PJl'] == res['PJl']
            res['tests'].update(r2['tests'])
            tests = tests + grp
        ncases += 1
        print("CASE", label, "p,R,n,j,i,b", (p, R, n, j, i, b), "coarse_hyp", res['coarse'], "2(i+1)<=b", res['hi'],
              "leaves", res['leaves'], "mass", res['total'], "lost", res['lost'], "Pr(J=1)", res['PJ'],
              "survival_after_last", res['PJl'], "equal_last_offsets", sorted(res['eq']), flush=True)
        if res['total'] + res['lost'] != 1:
            fails.append((label, "mass+lost != 1"))
        if res['coarse'] and res['total'] != 1:
            fails.append((label, "mass != 1 under coarse hypotheses"))
        for z in tests:
            st = res['tests'][(z.name, z.weighted)]
            a = z.a
            M, Ma, P, Cc, dj = st['M'], st['Ma'], st['P'], st['C'], st['dj']
            name = "%s/%s" % (z.name, "w" if z.weighted else "o")
            def chk(cond, what):
                global_n[0] += 1
                if not cond:
                    fails.append((label, name, what))
            if res['hi']:
                chk(st['minZ'] >= -2 * a * M / p, "range_change lower")
                chk(st['maxZ'] <= F(2 * a, b), "range_change upper")
                chk(st['maxabs'] <= P / p, "pointwise")
                chk(st['maxblock'] <= n * P / p, "earlier_block")
                if st['maxabs'] > 2 * a * M / p: mutants["P_no_plus1"].append((label, name))
                if st['maxZ'] > F(a, b): mutants["upper_a/b"].append((label, name))
                if st['minZ'] < -a * M / p: mutants["lower_-aM/p"].append((label, name))
                if st['maxabs'] > 2 * a * (Ma + 1) / p: mutants["per_atom"].append((label, name))
                if n >= 1 and st['maxblock'] > (n - 1) * P / p: mutants["earlier_(n-1)P/p"].append((label, name))
                if P: room["maxabs*p/P"] = max(room["maxabs*p/P"], st['maxabs'] * p / P)
                if P and n: room["block*p/(nP)"] = max(room["block*p/(nP)"], st['maxblock'] * p / (n * P))
            if res['coarse']:
                chk(st['EabsZ'] <= F(Cc, b), "absolute_mean")
                chk(st['EZ2'] <= P * Cc / (p * b), "second_moment")
                chk(abs(st['EJZ']) <= st['EabsZ'], "abs_mask")
                chk(abs(st['EJZ']) <= 10 * Cc * (F(1, 10) + F(1, p)) / b, "large_drift at D = 1/10")
                Gc = G(n, a)
                chk(abs(st['EJZ']) <= Gc * (max(F(1, 10), abs(dj)) + F(1, p)) / b, "four third (large)")
                C1 = (2 + 2 * 9**(n + 1)) * a
                if st['EabsZ'] > F(C1, b): mutants["C_one_slot"].append((label, name))
                if C1: room["C1room"] = max(room["C1room"], st['EabsZ'] * b / C1)
                if Cc: room["EabsZ*b/C"] = max(room["EabsZ*b/C"], st['EabsZ'] * b / Cc)
                if P and Cc: room["EZ2*pb/(PC)"] = max(room["EZ2*pb/(PC)"], st['EZ2'] * p * b / (P * Cc))
                if st['EJlZ'] != st['EJZ']: mutants["mask_last_differs"].append((label, name))
                D = fine_D(p, R, n, frozen, j, z, dj)
                if D is not None:
                    chk(abs(st['EJZ']) <= Gc * (D + F(1, p)) / b, "four third (small branch)")
                    eff = abs(st['EJZ']) * b / (D + F(1, p))
                    fine_rows.append((label, name, D, st['EJZ'], eff, Gc))
            if z.name in ("open",) and not z.weighted or (z.name == "open" and z.weighted and p == 53):
                print("  ", name, "dj", dj, "E|Z|", st['EabsZ'], "E[JZ]", st['EJZ'], "E[J_last Z]", st['EJlZ'],
                      "E[Z^2]", st['EZ2'], "max|Z|", st['maxabs'], "M", M)
            if z.name in ("zero_mass",) and not z.weighted:
                print("  ", name, "max|Z|", st['maxabs'], "P/p", P / p, "E|Z|", st['EabsZ'])
    print()
    print("CASES", ncases, "CHECKS", global_n[0], "FAILURES", len(fails), "DIRECT Z RECOMPUTATIONS", global_n[1])
    for f in fails[:50]:
        print("FAIL", f)
    print("MUTANTS (number of (case, test/centre) where the mutant bound fails):")
    for kk, v in mutants.items():
        print("  ", kk, len(v), v[:3])
    print("ROOM (largest ratio of measured value to bound):")
    for kk, v in room.items():
        print("  ", kk, v, float(v))
    print("SMALL-D BRANCH ROWS (hypotheses of uniform_drift checked exactly):", len(fine_rows))
    for row in fine_rows:
        label, name, D, ejz, eff, Gc = row
        print("  ", label, name, "D", D, float(D), "E[JZ]", ejz, "|E[JZ]|*b/(D+1/p)", float(eff),
              "G", "%.3e" % float(Gc))


global_n = [0, 0]
if __name__ == "__main__":
    main()
