# s0test.py (brief C4M): tests of Theorem S0 (blocks are affine) and Lemma AB (columns of an affine block), e = 0,
# on EVERY maximal (W*) rectangle with |X| >= 2, |Y| >= 1 (depth-first search over Y with closure, as in cm.c),
# from the pinned definitions.  Usage: python3 s0test.py b s      (e = 0: B = U = b^s, N = B^2)
# Lift: H_y(x) = (Z - y^3)/B, Z = (xB+y)^3 mod B*N; equal windows = equal Z // N.
# S0: split X (sorted) into blocks: maximal runs whose consecutive gaps are <= k/6 (k = |Y|); claim: on each block every
#     column lift is affine (all points (x, H_y(x)) collinear).   Mutant: gaps <= k/2.
# AB: for a block X' with |X'| >= 2, content M (gcd of differences), R = span/M, slope Lam_y = (H(x'1)-H(x'0))*M/(x'1-x'0):
#     claims Lam_y integer, Lam_y == 3 M y^2 (mod B), |Lam_y| < B/R, and (column has a carry on X') iff B does not divide 3My^2.
#     Mutant: Lam_y == 3 M^2 y^2 (mod B).
import sys
from math import gcd
from fractions import Fraction
b, s = map(int, sys.argv[1:3])
B = b ** s; U = B; N = B * U; MM = B * N
xs = list(range(U // b, U))
Z = {}
for x in xs:
    for y in range(B):
        Z[(x, y)] = (x * B + y) ** 3 % MM
win = lambda x, y: Z[(x, y)] // N
lift = lambda x, y: (Z[(x, y)] - y ** 3) // B
st = dict(LTclasses=0, LTfail=0, LTmut=0, LTmaxratio=0.0, G0rects=0, G0fail=0, G0mut=0, ABpaircols=0, ABtriplecols=0, collineartriples=0, rects=0, blocks=0, S0fail=0, S0mut=0, ABfail=0, ABmut=0, carrycols=0, bigblocks=0)
seen = set()
def ab(Xb, Y, key):
    # Lemma AB on a set Xb (|Xb| >= 2) that is affine in every column of Y; returns False if not affine somewhere
    M = 0
    for c in Xb[1:]: M = gcd(M, c - Xb[0])
    R = (Xb[-1] - Xb[0]) // M
    for y in Y:
        H0 = lift(Xb[0], y); lam = Fraction(lift(Xb[1], y) - H0, Xb[1] - Xb[0])
        if not all(lift(c, y) - H0 == lam * (c - Xb[0]) for c in Xb): return False
    for y in Y:
        H0 = lift(Xb[0], y); lam = Fraction(lift(Xb[1], y) - H0, Xb[1] - Xb[0]); Lam = lam * M
        carry = any(lift(c, y) != H0 for c in Xb)
        ok = Lam.denominator == 1 and (int(Lam) - 3 * M * y * y) % B == 0 and abs(Lam) * R < B \
             and (carry == ((3 * M * y * y) % B != 0))
        st[key] += 1
        if not ok: st['ABfail'] += 1
        if Lam.denominator != 1 or (int(Lam) - 3 * M * M * y * y) % B != 0: st['ABmut'] += 1
    return True
def test(X, Y):
    k = len(Y)
    st['rects'] += 1
    # Proposition LT: every (C*)-class C (|C| >= 2) of X w.r.t. Y has |Y| <= 3^(2/3) M(C) + 1; mutant |Y| <= M(C)/2 + 1
    cls = {}
    for x in X: cls.setdefault(tuple(Z[(x, y)] for y in Y), []).append(x)
    for C in cls.values():
        if len(C) < 2: continue
        Mc = 0
        for c in C[1:]: Mc = gcd(Mc, c - C[0])
        st['LTclasses'] += 1
        if k > 3 ** (2 / 3) * Mc + 1 + 1e-9: st['LTfail'] += 1
        if k > Mc / 2 + 1: st['LTmut'] += 1
        st['LTmaxratio'] = max(st['LTmaxratio'], (k - 1) / Mc)
    K = len(X)
    if K >= 3 and k >= 1:
        # Theorem G0: a consecutive triple of least span w; K k < 12 B + K g; mutant: k <= 2(w - 1) (g dropped)
        w, i = min((X[i + 2] - X[i], i) for i in range(K - 2))
        x1, x2, x3 = X[i], X[i + 1], X[i + 2]
        h = gcd(x2 - x1, x3 - x2); al, be = (x2 - x1) // h, (x3 - x2) // h
        g = gcd(3 * h * h * al * be * (al + be), B)
        st['G0rects'] += 1
        if not (w * (K - 2) < 2 * B and K * k < 12 * B + K * g and k <= 2 * (w - 1) + g): st['G0fail'] += 1
        if k > 2 * (w - 1): st['G0mut'] += 1
    for i in range(len(X)):
        for j in range(i + 1, len(X)):
            ab([X[i], X[j]], Y, 'ABpaircols')
            for l in range(j + 1, len(X)):
                if ab([X[i], X[j], X[l]], Y, 'ABtriplecols'): st['collineartriples'] += 1
    for thr, key in ((k / 6, 'S0fail'), (k / 2, 'S0mut')):
        blocks = [[X[0]]]
        for a, c in zip(X, X[1:]):
            if c - a <= thr: blocks[-1].append(c)
            else: blocks.append([c])
        for Xb in blocks:
            if len(Xb) < 2: continue
            if key == 'S0fail': st['blocks'] += 1
            if len(Xb) >= 3 and key == 'S0fail': st['bigblocks'] += 1
            M = 0
            for c in Xb[1:]: M = gcd(M, c - Xb[0])
            R = (Xb[-1] - Xb[0]) // M
            for y in Y:
                H0 = lift(Xb[0], y); H1 = lift(Xb[1], y)
                lam = Fraction(H1 - H0, Xb[1] - Xb[0])
                aff = all(lift(c, y) - H0 == lam * (c - Xb[0]) for c in Xb)
                if not aff: st[key] += 1; continue
                if key != 'S0fail': continue
                Lam = lam * M
                carry = any(lift(c, y) != H0 for c in Xb)
                st['carrycols'] += carry
                ok = Lam.denominator == 1 and (int(Lam) - 3 * M * y * y) % B == 0 and abs(Lam) * R < B \
                     and (carry == ((3 * M * y * y) % B != 0))
                if not ok: st['ABfail'] += 1
                if Lam.denominator != 1 or (int(Lam) - 3 * M * M * y * y) % B != 0: st['ABmut'] += 1
def dfs(C, Ysel, last):
    # closure
    Ycl = [y for y in range(B) if len({win(x, y) for x in C}) == 1]
    key = (tuple(C), tuple(Ycl))
    if key not in seen:
        seen.add(key); test(sorted(C), Ycl)
    for y in range(last + 1, B):
        groups = {}
        for x in C: groups.setdefault(win(x, y), []).append(x)
        if len(groups) == 1: continue
        for g in groups.values():
            if len(g) >= 2: dfs(g, Ysel + [y], y)
dfs(xs, [], -1)
print(f"b={b} s={s} e=0: {st}")
