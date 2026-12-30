# Referee A: exact coefficients of prefix triple tests (P (7), admissible by P (8)), own program.
# For random tests: interval J on the b^-4 mesh in [0,b^2], slope alpha on the mesh in [1/2,2]
# with ||q alpha|| >= 6/b for 1<=q<=floor(sqrt b), intercept beta on the mesh in [0,b^2), digit e.
# Checks: sum_l d_l = 3 w; w <= |J|/b^2 + 2/b; max d_l <= (sqrt b + 14)/b;
#         per-slot index counts: slot r <= 1, slot c <= 12, slot f <= sqrt(b) + 1.
import random, math
from fractions import Fraction as F

random.seed(7)

def dist(x):
    fl = math.floor(x)
    return min(x - fl, fl + 1 - x)

def admissible(alpha, b):
    return all(dist(q * alpha) >= F(6, b) for q in range(1, math.isqrt(b) + 1))

def test(b, stress=False):
    mesh = b**4
    while True:
        if stress:
            q0 = math.isqrt(b) + 1
            alpha = F(round((1 + F(1, q0) + F(random.randint(0, 3), b * b)) * mesh), mesh)
        else:
            alpha = F(random.randint(mesh // 2, 2 * mesh), mesh)
        if admissible(alpha, b):
            break
    beta = F(random.randrange(b * b * mesh), mesh)
    e = random.randrange(b)
    x, y = sorted(random.randrange(b * b * mesh + 1) for _ in range(2))
    J = (F(x, mesh), F(y, mesh))
    d = [F(0)] * b
    w = F(0)
    idx = {'r': [set() for _ in range(b)], 'c': [set() for _ in range(b)], 'f': [set() for _ in range(b)]}
    for r in range(b):
        v0 = b * r + e
        lo = max(F(0), J[0] - v0); hi = min(F(1), J[1] - v0)
        if lo >= hi:
            continue
        # breakpoints where alpha*(v0+t)+beta crosses an integer
        y0 = alpha * v0 + beta
        cuts = {lo, hi}
        n = math.floor(y0 + alpha * lo) + 1
        while True:
            t = (n - y0) / alpha
            if t >= hi:
                break
            if t > lo:
                cuts.add(t)
            n += 1
        cuts = sorted(cuts)
        for t0, t1 in zip(cuts, cuts[1:]):
            N = math.floor(y0 + alpha * (t0 + t1) / 2)
            Nm = N % (b * b); c, f = Nm // b, Nm % b
            if len({r, c, f}) == 3:
                coef = (t1 - t0) / b
                w += coef
                for l_ in (r, c, f):
                    d[l_] += coef
                idx['r'][r].add(r); idx['c'][c].add(r); idx['f'][f].add(r)
    J_len = J[1] - J[0]
    return alpha, w, d, J_len, idx

allok = True
for b in (196, 400, 900):
    worst = 0.0; maxc = 0; maxf = 0
    for it in range(12):
        alpha, w, d, J_len, idx = test(b, stress=(it % 2 == 1))
        ok = (sum(d) == 3 * w and w <= J_len / (b * b) + F(2, b) and w <= 1)
        bound = (math.sqrt(b) + 14) / b
        worst = max(worst, float(max(d)) / bound)
        mc = max(len(sl) for sl in idx['c']); mf = max(len(sl) for sl in idx['f'])
        mr = max(len(sl) for sl in idx['r'])
        maxc = max(maxc, mc); maxf = max(maxf, mf)
        ok = ok and mr <= 1 and mc <= 12 and mf <= math.sqrt(b) + 1 and float(max(d)) <= bound
        allok = allok and ok
    print(f"b={b}: 12 tests (6 random slopes, 6 slopes near 1+1/(floor(sqrt b)+1)), sum d_l = 3w exactly and mass bounds: {allok}; max d_l / ((sqrt b+14)/b) = {worst:.3f};"
          f" max #indices in slot c = {maxc} (bound 12), in slot f = {maxf} (bound {math.sqrt(b)+1:.0f})")
print("ALL OK" if allok else "FAILURE")
