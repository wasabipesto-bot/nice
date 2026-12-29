"""Referee A, PR 234: own exact checks from the recorded definitions (stdlib only).
Words: 0 <= w < b^n, w = a mod R^n*D, digits units first d_j(x) = (x // b^j) % b, b = p*R.
Every size is bounded inside the script (LIMIT); no external input."""
from fractions import Fraction as Fr
from math import gcd
from collections import Counter
import sys
import functools
print = functools.partial(print, flush=True)

LIMIT = 700_000          # bound on b^(n+1) for full enumerations
SAMPLE_LIMIT = 2_000_000  # bound on words enumerated per sampled case


def dig(x, b, j):
    return x // b**j % b


def windows(p, R, n, k, t):
    # Lean structure Windows with natural subtraction
    b, M = p*R, R**n*R
    sub = lambda u, v: max(u-v, 0)
    return (2*M <= b**n and M*p**sub(n, k) <= b**n and M <= b**sub(n, t)
            and M*p**sub(n, t) <= b**sub(n, k))


def any_windows(p, R, n):
    return [(k, t) for k in range(0, n+2) for t in range(0, n+2) if windows(p, R, n, k, t)]


def part1():
    print("== part 1: window inequalities, exact integers ==")
    # exponent thresholds at R = p^rho: low rho<=k, top rho<=(n-t)/(t+1), cross rho<=(t-k)/(k+1)
    for (n, k, t) in [(800, 8, 80), (800, 8, 79), (1129, 10, 111), (800, 7, 80)]:
        print((n, k, t), "rho max: low", k, "top", Fr(n-t, t+1), "cross", Fr(t-k, k+1))
    for p in (2, 3, 5, 7, 11, 101):
        for A, (n, k, t) in [(8, (800, 8, 80)), (9, (1129, 10, 111))]:
            R0 = p**A
            Rc = R0 - 1
            while gcd(Rc, p) != 1:
                Rc -= 1
            print(p, "A", A, (n, k, t), "R=p^A:", windows(p, R0, n, k, t),
                  "largest coprime R<p^A:", windows(p, Rc, n, k, t),
                  "R=p^A+1:", windows(p, R0+1, n, k, t))
        # t = 79 at A = 8, R = p^8 and coprime R near it, and at R <= p^7
        Rc = p**8 - 1
        while gcd(Rc, p) != 1:
            Rc -= 1
        print(p, "t=79:", "R=p^8", windows(p, p**8, 800, 8, 79), "R=p^8-~1", windows(p, Rc, 800, 8, 79),
              "R=p^7", windows(p, p**7, 800, 8, 79), "R=p^(15/2) floor",
              windows(p, int_root_floor(p**15, 2), 800, 8, 80))
        # (800,8,80) at A = 9 (R2: n = 800 does not cover R up to p^9)
        print(p, "(800,8,80) at R=p^9:", windows(p, p**9, 800, 8, 80))
    # growing windows: n - ((A+1)^3 + A) and Lean's minimal n for windows_of
    for A in (0, 1, 7, 8, 9, 12, 100, 1000):
        k = A+1; t = (A+1)*k + A + 2; n = (A+1)*t + A + 10
        ok = (all(windows(p, p**A, n, k, t) for p in (2, 3)) if A <= 12 else
              ("exponents:", A <= k, A*(t+1) <= n-t, A*(k+1)+n-t <= n-k, A+1 <= n))
        print("A", A, "k,t,n", (k, t, n), "Windows at R=p^A (p=2,3):", ok,
              "n-((A+1)^3+A) =", n - ((A+1)**3 + A),
              "rho reach", A + min(Fr(2, A+2), Fr(10, t+1)))


def int_root_floor(x, r):
    lo, hi = 0, 1
    while hi**r <= x:
        hi *= 2
    while hi - lo > 1:
        mid = (lo+hi)//2
        if mid**r <= x:
            lo = mid
        else:
            hi = mid
    return lo


def count_band(T, M, a):
    return sum(1 for w in range(a % M, T, M))


def part2(cases):
    print("== part 2: exhaustive small cases ==")
    worst_fail = None
    for (p, R, n) in cases:
        assert gcd(p, R) == 1
        b = p*R
        assert b**(n+1) <= LIMIT
        T, Mo, Mn = b**n, R**n, R**(n+1)
        # counts, both D, every class
        for D, M in ((1, Mo), (R, Mn)):
            for a in range(M):
                c = count_band(T, M, a)
                assert abs(D*c - p**n) < D, (p, R, n, D, a, c)
                if D == 1:
                    assert c == p**n
        empty = sum(1 for a in range(Mn) if count_band(T, Mn, a) == 0)
        # offsets, fibres: from full words of length n+1
        naive_bad = 0
        preds = {
            "all": lambda w: True,
            "even": lambda w: w % 2 == 0,
            "carry01": lambda w: dig(w, b, 0) + dig(w, b, min(1, n-1)) >= b,  # a carry when two digits are added
            "low_half": lambda w: w < T//2,
            "mod_p": lambda w: (w * 7 + 3) % (p + 1) == 0,
        }
        massdev = Fr(0)
        for C in range(Mn):
            pref_s = {}
            cnt = {name: Counter() for name in preds}
            for x in range(C, b*T, Mn):
                s = dig(x, b, n) % R
                w = x % T
                assert pref_s.setdefault(w, s) == s  # offset determined by the prefix
                for name, P in preds.items():
                    if P(w):
                        cnt[name][s] += 1
                if s != (C // R**n) % R:
                    naive_bad += 1
            assert len(pref_s) == p**n  # prefixes = ordinary class C mod R^n
            for s in range(R):
                a = (C - T*s) % Mn
                narrow = list(range(a, T, Mn))
                assert sorted(w for w, ss in pref_s.items() if ss == s) == narrow
                for name, P in preds.items():
                    assert cnt[name][s] == p * sum(1 for w in narrow if P(w)), (name, p, R, n, C, s)
                F = len(narrow)
                assert abs(R*F - p**n) < R
                massdev = max(massdev, abs(Fr(R*F, p**n) - 1) / Fr(R, p**n))
        # atoms and collisions, ordinary (constant 1) and narrow (constant 4 under Windows)
        wk = any_windows(p, R, n)
        worst_o = Fr(0)
        for a in range(Mo):
            W = [tuple(dig(w, b, j) for j in range(n)) for w in range(a, T, Mo)]
            worst_o = max(worst_o, ratio(W, n, p))
        assert worst_o <= 1
        worst_n = Fr(0)
        for a in range(Mn):
            W = [tuple(dig(w, b, j) for j in range(n)) for w in range(a, T, Mn)]
            if W:
                worst_n = max(worst_n, ratio(W, n, p))
        if wk:
            assert worst_n <= 4
        elif worst_n > 4 and (worst_fail is None or b**n < worst_fail[0]):
            worst_fail = (b**n, (p, R, n), worst_n)
        print((p, R, n), "empty narrow classes", empty, "naive-offset mismatches", naive_bad,
              "max |R Pr-1|/(R/p^n)", massdev, "ordinary max ratio", worst_o,
              "narrow max ratio", worst_n, "Windows (k,t)", wk[:3], "...", len(wk))
    print("smallest b^n with narrow ratio > 4 (no Windows):", worst_fail)


def ratio(W, n, p):
    """max over (j, z) and (i<j) of #event * p / #W"""
    best = 0
    for j in range(n):
        c = Counter(z[j] for z in W)
        best = max(best, max(c.values()))
        for i in range(j):
            best = max(best, sum(1 for z in W if z[i] == z[j]))
    return Fr(best * p, len(W))


def part3(cases):
    print("== part 3: sampled narrow classes where Windows holds (composite R / larger p) ==")
    for (p, R, n, classes) in cases:
        b = p*R
        Mn = R**(n+1)
        wk = any_windows(p, R, n)
        worst = Fr(0)
        tot = 0
        for a in classes:
            W = [tuple(dig(w, b, j) for j in range(n)) for w in range(a % Mn, b**n, Mn)]
            tot += len(W)
            assert tot <= SAMPLE_LIMIT
            worst = max(worst, ratio(W, n, p))
        print((p, R, n), "Windows", wk[:4], "classes", len(classes), "max ratio", worst,
              "<=4:", worst <= 4)


def part4(p, R, n, na, nc):
    print("== part 4: product_loss exactly ==", (p, R, n))
    b = p*R
    T, Mo, Mn = b**n, R**n, R**(n+1)
    ds = lambda w: [dig(w, b, j) for j in range(n)]
    cn, cd = 4, 1
    worst_rel = Fr(0)
    for a in range(0, Mn, max(1, Mn//na)):
        X = list(range(a, T, Mn))
        Xp = [frozenset(ds(x)) for x in X if 0 not in ds(x) and len(set(ds(x))) == n]
        for c in range(0, Mo, max(1, Mo//nc)):
            Y = list(range(c, T, Mo))
            Yp = [frozenset(ds(y)) for y in Y if 0 not in ds(y) and len(set(ds(y))) == n]
            assert len(X)*len(Y) <= 2_000_000
            for F in (frozenset(), frozenset({1}), frozenset({1, b-1}), frozenset(range(1, n+1))):
                Xf = [x for x in Xp if not (x & F)]
                Yf = [y for y in Yp if not (y & F)]
                G = sum(1 for x in Xf for y in Yf if not (x & y))
                loss = len(Xp)*len(Yp) - G
                assert 0 <= loss
                bound = Fr((cd*n*n + (cn+cd)*n*len(F)), p)
                lhs = Fr(loss, len(X)*len(Y))
                worst_rel = max(worst_rel, lhs / bound)
                assert lhs <= bound, (a, c, F, lhs, bound)
                mut = Fr(loss, len(Xp)*len(Yp)) if Xp and Yp else Fr(0)
                if mut > bound:
                    print("  mutant (divide by #X'#Y') exceeds bound at", (a, c, sorted(F)), mut, ">", bound)
    print("  Windows", any_windows(p, R, n)[:2], "max (loss/#X#Y)/bound:", worst_rel)


def windows_any(p, R, n):
    return bool(any_windows(p, R, n))


if __name__ == "__main__":
    part1()
    part2([(3, 2, 6), (5, 2, 4), (7, 2, 4), (11, 2, 3), (2, 3, 6), (2, 5, 4), (2, 9, 3), (3, 4, 4),
           (3, 8, 3), (5, 4, 3), (5, 6, 2), (7, 6, 2), (7, 9, 2), (3, 10, 2), (2, 15, 2), (5, 3, 3)])
    part3([(17, 4, 4, list(range(0, 4**5, 97))[:8]), (37, 6, 4, [0, 1, 5, 6**5 - 1]),
           (11, 3, 4, [0, 2, 100, 242])])
    part4(5, 2, 4, 6, 4)
    part4(11, 2, 3, 2, 2)
    part4(3, 2, 6, 3, 2)
    print("DONE")
    sys.stdout.flush()
