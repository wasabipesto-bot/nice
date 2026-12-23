# Referee's checks for P15 (independent of EX/p15/verify.py and ratios.py).
# (A) kappa_r from first principles: sum over the compatible pairs of nu(R,A) * (b-1) * L!/b^L, divided by M1/|A_b|,
#     with nu computed by a direct combinatorial count (choose positions of the doubled copies, then fill the rest
#     injectively from the allowed labels), exact fractions.
# (B) model shares f0, f1, f2 of level-one words by the number of doubled labels with both copies in the exterior,
#     by exact enumeration of the positions of the four copies (small b) and by the closed forms (large b).
# (C) the sign identity with prescribed doubled labels, exhaustive, own parameters.
# (D) measured ratios from the referee's counts (file given as argv[1]).
import sys, re
from fractions import Fraction as F
from itertools import product, combinations
from math import comb, factorial

def ff(x, r):
    p = 1
    for i in range(r): p *= (x - i)
    return p

def nu_direct(b, ne, r, a):
    # positions: choose 2 positions for each of the r doubled labels (ordered labels), rest injective from b - r - a labels
    ways = 1; left = ne
    for _ in range(r): ways *= comb(left, 2); left -= 2
    ways *= ff(b - r - a, left)
    return F(ways, b**ne)

def kappas(b):
    L = (b + 3) // 5; ne = b - L; m = b // 2
    mid = F((b - 1) * factorial(L), b**L)                      # (b-1) L!/b^L, completion bound with #arr <= L!
    M1_over_A = F(m * (m - 1), 4) * (b - 1) * F(factorial(b), b**b)
    # r = 2: pairs (a,c), a != c: m(m-1) of them, R = {2a,2c+1}, A = {2a+1,2c}
    k2 = m * (m - 1) * nu_direct(b, ne, 2, 2) * mid / M1_over_A
    # r = 1: R = {2a} with A = {2a+1, 2c}, or R = {2c+1} with A = {2c, 2a+1}: 2 m(m-1) pairs
    k1 = 2 * m * (m - 1) * nu_direct(b, ne, 1, 2) * mid / M1_over_A
    # r = 0: sum over D of #odd(D)#even(D) <= (L/2)^2, times Pr(X) L!/b^L (b-1) (C1.3 Theorem B)
    k0 = F(L * L, 4) * nu_direct(b, ne, 0, 0) * mid / M1_over_A
    return L, k0, k1, k2

print("(A) kappa_r from first principles (exact), and the C threshold (4 - k0)/(k1 + k2)")
for k in [3, 5, 6, 7, 9, 10]:
    b = 2**k; L, k0, k1, k2 = kappas(b)
    print("  b=2^%d L=%d k0=%.6f k1=%.6f k2=%.6f  thr=%.6f  0.512-form: k1 + k2 = %.6f" % (k, L, k0, k1, k2, (4 - k0) / (k1 + k2), k1 + k2))
print("  limits: 4/25 = %.6f, 64/125 = %.6f, 256/625 = %.6f, (4 - 4/25)/(64/125 + 256/625) = %s = %.6f" %
      (4/25, 64/125, 256/625, (4 - F(4, 25)) / (F(64, 125) + F(256, 625)), float((4 - F(4, 25)) / (F(64, 125) + F(256, 625)))))
print("  0.16 + 1.0*(0.512 + 0.4096) = %.4f ; margin 4/that = %.4f" % (0.16 + 0.512 + 0.4096, 4 / (0.16 + 0.512 + 0.4096)))

print("(B) model shares by enumeration of the four copy positions")
def shares_enum(b):
    L = (b + 3) // 5; ne = b - L; cnt = [0, 0, 0]; tot = 0
    # positions 0..ne-1 exterior, ne..b-1 middle; copies x1,x2 of label 2a, y1,y2 of label 2c+1: distinct ordered positions
    for P in product(range(b), repeat=4):
        if len(set(P)) < 4: continue
        tot += 1
        r = (P[0] < ne and P[1] < ne) + (P[2] < ne and P[3] < ne)
        cnt[r] += 1
    return [F(c, tot) for c in cnt]
for b in [8, 10, 12]:
    s = shares_enum(b); L = (b + 3) // 5; ne = b - L
    f2 = F(ff(ne, 4), ff(b, 4)); f1 = 2 * (F(ff(ne, 2), ff(b, 2)) - f2); f0 = 1 - f1 - f2
    print("  b=%d enum f0,f1,f2 = %s  closed = %s  equal=%s" % (b, [str(x) for x in s], [str(f0), str(f1), str(f2)], s == [f0, f1, f2]))
q = F(4, 5); print("  limits q=4/5: f2=q^4=%.4f f1=2q^2(1-q^2)=%.4f f0=(1-q^2)^2=%.4f; kappa1/f1 -> 2/(1+q) = %.4f" %
                   (q**4, 2*q**2*(1-q**2), (1-q**2)**2, 2/(1+q)))

print("(C) sign identity with prescribed doubled labels, exhaustive")
def check(b, lo, lw, R):
    others = [x for x in range(b) if x not in R]; tests = bad = 0
    for o in product(range(b), repeat=lo):
        co = [o.count(x) for x in range(b)]
        for w in product(range(b), repeat=lw):
            cwn = [w.count(x) for x in range(b)]
            for s in product(range(3), repeat=len(R)):
                No = lo - sum(s); Nw = lw - sum(2 - t for t in s)
                if No < 0 or Nw < 0: continue
                acc = 0
                for eps in product((1, -1), repeat=len(others)):
                    sg = dict(zip(others, eps))
                    To = all(co[x] == t for x, t in zip(R, s)) and all(co[y] == 0 or (co[y] == 1 and sg[y] == 1) for y in others)
                    Tw = all(cwn[x] == 2 - t for x, t in zip(R, s)) and all(cwn[y] == 0 or (cwn[y] == 1 and sg[y] == -1) for y in others)
                    acc += 1 if (To and Tw) else 0
                lhs = F(acc * 2**(No + Nw), 2**len(others))
                rhs = 1 if (all(co[x] == t and cwn[x] == 2 - t for x, t in zip(R, s)) and all(co[y] + cwn[y] <= 1 for y in others)) else 0
                tests += 1; bad += lhs != rhs
            # summed over s: indicator that o+w has each R label exactly twice and the others at most once
    return tests, bad
for par in [(4, 3, 3, (0, 2)), (5, 2, 2, (1, 3)), (6, 3, 2, (0,)), (5, 4, 2, (4,))]:
    t, bd = check(*par); print("  b=%d |o|=%d |w|=%d R=%s: tests %d mismatches %d" % (par + (t, bd)))

if len(sys.argv) > 1:
    print("(D) measured ratios from the referee's counts")
    for line in open(sys.argv[1]):
        g = dict(re.findall(r'(\w+)=(\S+)', line)); b = int(g['b']); nA = int(g['nA'])
        if nA == 0 or b % 2: continue
        L = (b + 3) // 5; ne = b - L; m = b // 2
        X = list(map(int, g['X'].split(',')))
        T0, T1, T2 = int(g['T0']), int(g['T1']), int(g['T2'])
        P = [nu_direct(b, ne, 0, 0), comb(b, 1) * nu_direct(b, ne, 1, 0), comb(b, 2) * nu_direct(b, ne, 2, 0)]
        M0 = m * (m - 1) * nu_direct(b, ne, 0, 2); M1 = 2 * m * (m - 1) * nu_direct(b, ne, 1, 2); M2 = m * (m - 1) * nu_direct(b, ne, 2, 2)
        print("  b=%2d nA=%10d X0 %.2f X1 %.2f X2 %.2f | S0 %.2f (%d) S1 %.2f (%d) S2 %.2f (%d)" % (
            b, nA, X[0] / (nA * P[0]), X[1] / (nA * P[1]), X[2] / (nA * P[2]),
            T0 / (nA * M0), T0, T1 / (nA * M1), T1, T2 / (nA * M2), T2))
