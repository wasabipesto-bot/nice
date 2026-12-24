# Tests of Lemma T0 of C4-QE and of what "Lemma S holds" can mean (my own program).
# (S1) b^e | x^3, (S2) b^(s+e) | 3 x^2 y, (S3) b^(2s+e) | 3 x y^2.
# Part A (exhaustive over integers): every b in [7, Bmax], every valid x (U/b <= x < U) and every y in [1, B):
#   the valuation profiles (v_p over p | b, capped at a_p(2s+e), which preserves every condition) are collected;
#   then for every set X of at most two x-profiles and every set Y of at most two y-profiles (all, when the
#   number of combinations is below a budget; otherwise X or Y singletons) such that all pairs satisfy (S1)-(S3),
#   the family conditions WITH v_p(3) are checked at the minima (the claim) and WITHOUT it (the mutant).
# Part G (the gloss): smallest pairs (x, y), x valid, y in [0, B), with n^3 = y^3 mod b^(L+s) but some of
#   (S1)-(S3) false; and with equal pinned windows but n^3 != y^3 mod b^(L+s).
import os, sys, itertools
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from pinned import params, prime_factors, vp, join_window

def S_ok(b, s, e, x, y):
    return (x ** 3) % (b ** e) == 0 and (3 * x * x * y) % (b ** (s + e)) == 0 and (3 * x * y * y) % (b ** (2 * s + e)) == 0

def S_prof(ps, fac, s, e, px, py):
    for i, p in enumerate(ps):
        a = fac[p]; t = 1 if p == 3 else 0
        al, ga = px[i], py[i]
        if not (3 * al >= a * e and t + 2 * al + ga >= a * (s + e) and t + al + 2 * ga >= a * (2 * s + e)):
            return False
    return True

def fam(ps, fac, s, e, al_v, ga_v, with3):
    for i, p in enumerate(ps):
        a = fac[p]; t = (1 if p == 3 else 0) if with3 else 0
        al, ga = al_v[i], ga_v[i]
        if not (3 * al >= a * e and 2 * al + ga + t >= a * (s + e) and al + 2 * ga + t >= a * (2 * s + e)):
            return False
    return True

def part_a(Bmax, budget):
    for b in range(7, Bmax + 1):
        L, s, e = params(b)
        U, B = b ** (s + e), b ** s
        fac = prime_factors(b); ps = sorted(fac)
        caps = [fac[p] * (2 * s + e) for p in ps]
        def prof(n):
            return tuple(min(vp(n, p), c) for p, c in zip(ps, caps))
        PX = {}
        for x in range(U // b, U):
            PX.setdefault(prof(x), x)
        PY = {}
        for y in range(1, B):
            PY.setdefault(prof(y), y)
        # sanity: S on integers == S on capped profiles (checked on the representatives)
        bad = 0
        for px, x in PX.items():
            for py, y in PY.items():
                if S_ok(b, s, e, x, y) != S_prof(ps, fac, s, e, px, py):
                    bad += 1
        lx, ly = list(PX), list(PY)
        Xs = [(p,) for p in lx]; Ys = [(p,) for p in ly]
        X2 = list(itertools.combinations(lx, 2)); Y2 = list(itertools.combinations(ly, 2))
        full = (len(Xs) + len(X2)) * (len(Ys) + len(Y2)) <= budget
        combos = []
        if full:
            combos = [(X, Y) for X in Xs + X2 for Y in Ys + Y2]
            kind = 'all X,Y of size <= 2'
        else:
            combos = [(X, Y) for X in Xs + X2 for Y in Ys] + [(X, Y) for X in Xs for Y in Y2]
            kind = 'sizes (<=2)x1 and 1x2'
        n_sep = 0; fail = 0; mut = 0; first_mut = None
        for X, Y in combos:
            if all(S_prof(ps, fac, s, e, px, py) for px in X for py in Y):
                n_sep += 1
                al_v = [min(px[i] for px in X) for i in range(len(ps))]
                ga_v = [min(py[i] for py in Y) for i in range(len(ps))]
                if not fam(ps, fac, s, e, al_v, ga_v, True):
                    fail += 1
                if not fam(ps, fac, s, e, al_v, ga_v, False):
                    mut += 1
                    if first_mut is None:
                        first_mut = ([PX[p] for p in X], [PY[p] for p in Y])
        print('b=%d s=%d e=%d profiles x/y=%d/%d (rep. mismatch %d) %s: separated sets=%d claim fails=%d mutant(no v_p(3)) fails=%d first=%s'
              % (b, s, e, len(lx), len(ly), bad, kind, n_sep, fail, mut, first_mut), flush=True)

def part_g(Bmax):
    for b in range(7, Bmax + 1):
        L, s, e = params(b)
        U, B = b ** (s + e), b ** s
        mod = b ** (L + s)
        first_c = None; first_w = None; nc = 0; nw = 0; npairs = 0
        for x in range(U // b, U):
            for y in range(0, B):
                n = x * B + y
                cong = (n ** 3 - y ** 3) % mod == 0
                sok = S_ok(b, s, e, x, y)
                npairs += 1
                if cong and not sok:
                    nc += 1
                    if first_c is None:
                        first_c = (x, y)
                if not cong and join_window(b, x, y) == join_window(b, 0, y):
                    nw += 1
                    if first_w is None:
                        first_w = (x, y)
        print('b=%d s=%d e=%d pairs=%d: congruence without (S1)-(S3): %d first %s; equal window without congruence: %d first %s'
              % (b, s, e, npairs, nc, first_c, nw, first_w), flush=True)

if __name__ == '__main__':
    if sys.argv[1] == 'A':
        part_a(int(sys.argv[2]), int(sys.argv[3]))
    else:
        part_g(int(sys.argv[2]))
