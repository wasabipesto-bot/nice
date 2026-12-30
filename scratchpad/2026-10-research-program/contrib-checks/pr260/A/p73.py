# Referee A, pull request 260: independent recomputation of the contributed p = 73, R = 1 row (NOTES "Controls").
# My reading of the continued draw of C4.51 at R = 1: one bin; every new letter uniform among the spare letters
# (nonzero, unused), square then cube, n + 1 = 3 new pairs, no kill (the cap floor(p/2) = 36 is never reached by
# 8 letters, so J = 1). Frozen pair (4, 8) at depth j = 1 (2 letters). The nonzero alphabet is 1..72 (72 letters),
# so 70 letters are spare after the frozen pair.
# Test (as the notes describe it): letters x, y, z = 72, 71, 70; atoms (x, y), (x, z), weight 2/p each; deadlines
# (j + 1, i + 1) = (2, 4); weighted centre u_l = (4/p) * lambda_min(l,2) * lambda_min(l,4), lambda_l = 1 - 2l/b.
# Output: A = E[J (e^(t(delta_(i+1) - d)) - e^(t(delta_i - d)))], the linear term t E[J Z], in units 10^-12, lower
# endpoints, d = delta_j(frozen path), for t = -1, 0, 1.
from fractions import Fraction as F
from math import perm
from itertools import permutations
p, n = 73, 2
b = p
j = 1; i = j + n
SPARE = 70; NEW = 2*(n+1)            # 6 new letters
x, y, z = 72, 71, 70
def lam(l): return 1 - F(2*l, b)
def dev_from_hits(hx, hy, hz, depth):
    # hX = index (0-based among new letters) where X is drawn, or None. Frozen pair occupies path positions 0, 1.
    l = min(depth, j + 1)
    def before(h, depth_):  # X drawn among the first 2*depth_ letters of the path
        return h is not None and 2 + h < 2*depth_
    alive = (0 if before(hx, l) else 1) * ((0 if before(hy, depth) else 1) + (0 if before(hz, depth) else 1))
    return F(2*alive, p) - F(4, p)*lam(l)*lam(depth)
d = F(4, p) - F(4, p)*lam(1)*lam(1)
# hit patterns: positions for x, y, z in {None, 0..5}, distinct where not None
pats = []
opts = [None] + list(range(NEW))
tot = F(0)
for hx in opts:
    for hy in opts:
        for hz in opts:
            used = [h for h in (hx, hy, hz) if h is not None]
            if len(set(used)) != len(used): continue
            hcount = len(used)
            pr = F(perm(SPARE - 3, NEW - hcount), perm(SPARE, NEW))
            tot += pr
            pats.append((pr, dev_from_hits(hx, hy, hz, i), dev_from_hits(hx, hy, hz, i + 1)))
assert tot == 1, tot
N = 60
FACT = [1]
for q in range(1, N + 3): FACT.append(FACT[-1]*q)
def expo(xv):
    assert abs(xv) <= 1
    s = F(0); term = F(1)
    for q in range(N + 1):
        s += term; term = term*xv/(q + 1)
    return s, 2*abs(xv)**(N + 1)/FACT[N + 1]
B = F(2*n*(4 + 1), p)
print("d = delta_j(frozen) =", d, "; patterns", len(pats))
for t in (F(-1), F(0), F(1)):
    A = F(0); err = F(0); S = F(0); L = F(0)
    for pr, a, h in pats:
        hv, he = expo(t*(h - d)); lv, le = expo(t*(a - d))
        A += pr*(hv - lv); err += pr*(he + le)
        S += pr*(h - a); L += pr*abs(h - a)
        assert abs(a - d) <= n*B and abs(h - a) <= B
    lo = (A - err)*10**12; lin = t*S*10**12
    rem = (4*n + 1)*t*t*B*L
    print("t=%s: A lower endpoint %d (enclosure width %.1e), linear %d, |A - tS| = %.6e <= (4n+1)t^2 B E|Z| = %.6e: %s"
          % (t, lo.numerator // lo.denominator, float(2*err*10**12), lin.numerator // lin.denominator,
             float(abs(A - t*S)), float(rem), abs(A - t*S) + err <= rem))
