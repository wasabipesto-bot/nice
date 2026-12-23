# Exact checks for P15 (pure Python, small parameters).
from itertools import product
from math import comb, factorial, prod
def ff(x, r): return prod(range(x - r + 1, x + 1)) if r > 0 else 1
# (1) nu(R, A) closed form vs brute force over all words of length n over [b]
def nu_closed(b, n, r, a):
    if n < 2 * r: return 0
    return factorial(n) // (2**r * factorial(n - 2 * r)) * ff(b - r - a, n - 2 * r)
def nu_brute(b, n, R, A):
    c = 0
    for w in product(range(b), repeat=n):
        cnt = [w.count(x) for x in range(b)]
        if all(cnt[x] == 2 for x in R) and all(cnt[x] == 0 for x in A) and all(cnt[x] <= 1 for x in range(b) if x not in R): c += 1
    return c
bad = 0; tests = 0
for b in range(3, 7):
    for n in range(0, 7):
        for R in [(), (0,), (0, 1)]:
            for A in [(), (b - 1,), (b - 1, b - 2)]:
                if set(R) & set(A) or len(R) + len(A) > b: continue
                tests += 1
                if nu_closed(b, n, len(R), len(A)) != nu_brute(b, n, R, A): bad += 1; print("MISMATCH", b, n, R, A)
print("(1) nu formula: tests", tests, "mismatches", bad)
# (2) sign identity with prescribed doubled labels R excluded from the signs.
#  For words o (old), w (new) and a split s: R -> {0,1,2} (copies of x in o; 2 - s(x) in w):
#  2^{N_o + N_w} * avg_eps[ T_o(eps) T_w(eps) ] = 1[o, w have the split's R counts, non-R labels distinct within each,
#  non-R labels of o and w disjoint], where T_o = 1[R counts of o = s, non-R labels of o distinct with sign +1],
#  T_w likewise with sign -1, N_o = len(o) - sum s, N_w = len(w) - sum (2 - s).
def check_sign(b, lo, lw, R):
    bad = 0; tests = 0
    others = [x for x in range(b) if x not in R]
    for s in product(range(3), repeat=len(R)):
        No = lo - sum(s); Nw = lw - sum(2 - t for t in s)
        if No < 0 or Nw < 0: continue
        for o in product(range(b), repeat=lo):
            for w in product(range(b), repeat=lw):
                lhs = 0
                for eps in product((1, -1), repeat=len(others)):
                    sg = dict(zip(others, eps))
                    To = all(o.count(x) == t for x, t in zip(R, s)) and all(o.count(y) <= 1 and (o.count(y) == 0 or sg[y] == 1) for y in others)
                    Tw = all(w.count(x) == 2 - t for x, t in zip(R, s)) and all(w.count(y) <= 1 and (w.count(y) == 0 or sg[y] == -1) for y in others)
                    lhs += To and Tw
                lhs = lhs * 2**(No + Nw) / 2**len(others)
                rhs = (all(o.count(x) == t for x, t in zip(R, s)) and all(w.count(x) == 2 - t for x, t in zip(R, s))
                       and all(o.count(y) <= 1 and w.count(y) <= 1 and o.count(y) + w.count(y) <= 1 for y in others))
                tests += 1
                if abs(lhs - rhs) > 1e-12: bad += 1
    return tests, bad
for (b, lo, lw, R) in [(4, 2, 2, (0,)), (4, 3, 2, (1,)), (5, 2, 3, (0, 3)), (5, 3, 3, (2,))]:
    print("(2) sign identity b=%d |o|=%d |w|=%d R=%s:" % (b, lo, lw, R), "tests %d mismatches %d" % check_sign(b, lo, lw, R))
# (3) constants: kappa_r and exact model shares, and the requirement C_X < 25/6
from fractions import Fraction as F
for k in [5, 10, 20, 40]:
    b = 2**k; L = (b + 3) // 5; ne = b - L; m = b // 2
    k0 = F(L * L, m * (m - 1)); k1 = F(4 * ff(ne, 2) * L, ff(b, 3)); k2 = F(ff(ne, 4), ff(b, 4))
    cx = (4 - k0) / (k1 + k2)
    print("(3) b=2^%d kappa0=%.6f kappa1=%.6f kappa2=%.6f  C_X threshold=(4-kappa0)/(kappa1+kappa2)=%.6f" % (k, k0, k1, k2, cx))
print("(3) limit threshold", (4 - F(4, 25)) / (F(64, 125) + F(256, 625)), "=", float((4 - F(4, 25)) / (F(64, 125) + F(256, 625))))
