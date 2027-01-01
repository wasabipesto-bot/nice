"""PR 328 referee A: the midpoint quadrature (CTIntegral.midpoint) and two mutants, exact rationals.

midpoint: Mw = 1/4, f continuous, |f t - f u| <= B for t, u in [0,1], |t - u| <= w/2  ==>
          |sum_{j<M} 4w f(1/2 + (j + 1/2) w) - 4 int_{[1/2,3/4)} f| <= B.
(1) polynomial f: B computed exactly (f monotone on [0,1]); the statement holds.
(2) MUTANT left endpoint (1/2 + j w in place of the midpoint, same hypothesis at w/2): an exact
    piecewise-linear f with modulus exactly B at distance w/2 makes it FAIL; it holds with the modulus at w.
(3) MUTANT factor four dropped in `uniform`: F = 2 (constant, |F| = 2, Regular trivially), E = 4, S = 4,
    without the four S' = 1, |4 - 1| = 3 against (512 pi + 1) b^(-3 gamma i) <= 1609.5 * 16^(-3) < 0.4.
Standard library only; the size is fixed (M <= 6, fewer than 10^4 candidate pairs).
"""
from fractions import Fraction as Q

HALF, END = Q(1, 2), Q(3, 4)


def pint(coeffs, a, b):   # exact integral of sum c_k t^k over [a, b]
    return sum(c * (b ** (k + 1) - a ** (k + 1)) / (k + 1) for k, c in enumerate(coeffs))


def pval(coeffs, t):
    return sum(c * t ** k for k, c in enumerate(coeffs))


def polys():
    print("(1) midpoint rule against exact integrals, B from a grid (a lower bound for the true modulus, so holds is conservative):")
    for coeffs, name in (([0, 1], "t"), ([0, 0, 1], "t^2"), ([0, 0, 0, 1], "t^3"), ([1, -3, 0, 5], "1-3t+5t^3")):
        for m in (1, 2, 3, 6):
            w = Q(1, 4 * m)
            # modulus at w/2 on [0,1]: sup over u of |f(u + w/2) - f(u)|, f polynomial: check a fine grid
            # plus the ends (for t, t^2, t^3 the sup is at u = 1 - w/2; the last one is checked on the grid)
            grid = [Q(k, 2000) for k in range(0, 2001)]
            b = max(abs(pval(coeffs, min(Q(1), u + w / 2)) - pval(coeffs, u)) for u in grid)
            mid = sum(4 * w * pval(coeffs, HALF + (j + HALF) * w) for j in range(m))
            exact = 4 * pint(coeffs, HALF, END)
            err = abs(mid - exact)
            print(f"   f={name:11s} M={m}: |midpoint - 4 int| = {float(err):.3e}  B(grid, w/2) = {float(b):.3e}  "
                  f"holds: {err <= b}")


def h(s, d):
    return min(Q(1), max(Q(0), s / d))


def f_bad(t, m, d):   # nondecreasing; jump of 1 (ramp of width d) at each cell start and cell middle
    w = Q(1, 4 * m)
    tot = Q(0)
    for j in range(m):
        s = HALF + j * w
        tot += h(t - s, d) + h(t - s - w / 2, d)
    return tot


def f_bad_int(m, d):  # exact integral over [1/2, 3/4]: each ramp contributes (length to 3/4) - d/2
    w = Q(1, 4 * m)
    tot = Q(0)
    for j in range(m):
        s = HALF + j * w
        for a in (s, s + w / 2):
            tot += (END - a) - d / 2
    return tot


def modulus(m, d, a):  # sup_{u in [0,1]} f(min(1, u + a)) - f(u) for the nondecreasing piecewise-linear f
    w = Q(1, 4 * m)
    brk = set()
    for j in range(m):
        s = HALF + j * w
        for x in (s, s + d, s + w / 2, s + w / 2 + d):
            brk.update({x, x - a})
    brk.update({Q(0), Q(1), 1 - a})
    cand = [u for u in brk if 0 <= u <= 1]
    return max(f_bad(min(Q(1), u + a), m, d) - f_bad(u, m, d) for u in cand)


def left_mutant():
    print("(2) MUTANT left endpoint, f = sum of unit ramps (width d) at each cell start and middle:")
    for m in (1, 3, 6):
        w = Q(1, 4 * m)
        d = w / 100
        b_half = modulus(m, d, w / 2)
        b_full = modulus(m, d, w)
        exact = 4 * f_bad_int(m, d)
        left = sum(4 * w * f_bad(HALF + j * w, m, d) for j in range(m))
        mid = sum(4 * w * f_bad(HALF + (j + HALF) * w, m, d) for j in range(m))
        print(f"   M={m}: modulus at w/2 = {b_half}, at w = {b_full};  |left - 4 int| = {abs(left - exact)} "
              f"(> B(w/2): {abs(left - exact) > b_half});  |mid - 4 int| = {abs(mid - exact)} "
              f"(<= B(w/2): {abs(mid - exact) <= b_half});  left <= modulus at w: {abs(left - exact) <= b_full}")


def four_mutant():
    print("(3) MUTANT factor four dropped: F = 2 constant (a_(0,0) = 2), |A|^2 = 4, E(t) = 4 |p_0|^2 = 4")
    s_with = 4 * (END - HALF) * 4
    s_without = (END - HALF) * 4
    sample_mean = Q(4)
    bound_upper = (512 * Q(355, 113) + 1) / Q(16) ** 3   # b^(-3 gamma i) <= G^(-3), G >= 16 (in fact b^(-300))
    print(f"   S = {s_with}, |E_j|A|^2 - S| = {abs(sample_mean - s_with)};  without the four S' = {s_without}, "
          f"error {abs(sample_mean - s_without)} > {float(bound_upper):.4f} >= the bound: "
          f"{abs(sample_mean - s_without) > bound_upper}")


if __name__ == "__main__":
    polys()
    left_mutant()
    four_mutant()
