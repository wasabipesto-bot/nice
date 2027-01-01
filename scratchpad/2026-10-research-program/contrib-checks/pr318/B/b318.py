# Referee B, PR 318: own checks from the definitions (exact rationals; Gaussian rationals for complex values).
# Small cases only: they are far outside the record's range and test conventions, not the estimate.
import sys
from fractions import Fraction as Q
from itertools import product
from math import ceil, floor

LIMIT_POINTS = 5000  # size limit per sample


class G:  # Gaussian rational
    __slots__ = ("re", "im")

    def __init__(s, re, im=0):
        s.re, s.im = Q(re), Q(im)

    def __add__(s, o):
        o = o if isinstance(o, G) else G(o)
        return G(s.re + o.re, s.im + o.im)

    __radd__ = __add__

    def __sub__(s, o):
        o = o if isinstance(o, G) else G(o)
        return G(s.re - o.re, s.im - o.im)

    def __mul__(s, o):
        o = o if isinstance(o, G) else G(o)
        return G(s.re * o.re - s.im * o.im, s.re * o.im + s.im * o.re)

    __rmul__ = __mul__

    def div(s, n):
        return G(s.re / n, s.im / n)

    def n2(s):
        return s.re * s.re + s.im * s.im

    def __eq__(s, o):
        o = o if isinstance(o, G) else G(o)
        return s.re == o.re and s.im == o.im

    def __hash__(s):
        return hash((s.re, s.im))

    def __repr__(s):
        return "(%.6g%+.6gi)" % (float(s.re), float(s.im))


UNITS = [G(1), G(0, 1), G(-1), G(0, -1), G(Q(3, 5), Q(4, 5)), G(Q(-5, 13), Q(12, 13)), G(Q(1, 2)), G(0)]


def window(N, xi):
    # Lean: Ico ceil(N*1/2 - xi) ceil(N*(3/4) - xi); checked against brute force below
    return list(range(ceil(N / 2 - xi), ceil(3 * N / 4 - xi)))


def window_brute(N, xi):
    lo = floor(N / 2 - xi) - 3
    hi = ceil(3 * N / 4 - xi) + 3
    return [j for j in range(lo, hi) if Q(1, 2) <= (j + xi) / N < Q(3, 4)]


def slice_digits(x, b, n):
    """first n base-b fractional digits of x in [0,1) by long division (floor convention)."""
    ds = []
    for _ in range(n):
        x = x * b
        d = floor(x)
        ds.append(d)
        x -= d
    return ds


def num(ds, b):
    v = 0
    for d in ds:
        v = v * b + d
    return v


def floors(t, b, r, m):
    R = Q(b) ** r
    Y = (R * t * t, R * t ** 3)
    k = (floor(Y[0]), floor(Y[1]))
    z = (Y[0] - k[0], Y[1] - k[1])
    P = b ** (m - 1) if m >= 1 else 1  # Lean natural subtraction: m-1 = 0 at m = 0
    u = (floor(P * z[0]), floor(P * z[1]))
    a = (floor(b ** m * z[0]), floor(b ** m * z[1]))
    return k, z, u, a


def corner(b, m, u, e):
    B = b ** m
    return (Q(b * u[0] + e[0], B), Q(b * u[1] + e[1], B))


# ---------------------------------------------------------------- tests on [0,1)^2
def flat_table(b, m, seed):
    B = b ** m
    return {(x, y): UNITS[(seed + 3 * x + 5 * y + x * y * seed) % 7] for x in range(B) for y in range(B)}


def phi_floor(tab, B):
    return lambda z: tab[(floor(B * z[0]), floor(B * z[1]))]


def phi_ceil(tab, B):  # constant on (.,.] squares; index -1 wraps (torus)
    return lambda z: tab[((ceil(B * z[0]) - 1) % B, (ceil(B * z[1]) - 1) % B)]


def corner_mean(phi, b, m, u):
    s = G(0)
    for e in product(range(b), repeat=2):
        s = s + phi(corner(b, m, u, e))
    return s.div(b * b)


def area_mean(phi, b, m, u, M):
    """exact area mean over parent u for phi constant on the OPEN cells of the b^M mesh (M >= m):
    evaluate at cell centres (no boundary convention involved)."""
    Bm = b ** M
    P = b ** (m - 1)
    side = Bm // P  # cells per parent side
    s = G(0)
    for x in range(u[0] * side, (u[0] + 1) * side):
        for y in range(u[1] * side, (u[1] + 1) * side):
            s = s + phi((Q(2 * x + 1, 2 * Bm), Q(2 * y + 1, 2 * Bm)))
    return s.div(side * side)


def out(*a):
    print(*a)
    sys.stdout.flush()


# ---------------------------------------------------------------- part A: digit slicing vs floors
def part_A():
    cases = 0
    pts = 0
    hits = {"child_line": 0, "parent_line": 0, "corner": 0, "z_zero": 0, "t_half": 0}
    for b, r, m, N, xi in product((2, 3, 4, 5, 10), (0, 1, 2, 3), (1, 2, 3),
                                  (Q(16), Q(57, 2), Q(64), Q(100), Q(125, 3)),
                                  (Q(0), Q(-1, 4), Q(-3), Q(7, 3), Q(1, 2), Q(-11, 5))):
        W = window(N, xi)
        assert W == window_brute(N, xi), (N, xi)
        assert len(W) <= LIMIT_POINTS and W
        cases += 1
        for j in W:
            t = (j + xi) / N
            assert Q(1, 2) <= t < Q(3, 4)
            if t == Q(1, 2):
                hits["t_half"] += 1
            k, z, u, a = floors(t, b, r, m)
            for c, x in enumerate((t * t, t ** 3)):
                ds = slice_digits(x, b, r + m)
                assert num(ds[:r], b) == k[c]                     # prefix pair = first r digits
                assert num(ds[r:r + m], b) == a[c]                # child index = next m digits
                assert num(ds[r:r + m - 1], b) == u[c]            # parent index = next m-1 digits
                assert a[c] - b * u[c] == ds[r + m - 1]           # offset in parent = digit r+m
                assert 0 <= z[c] < 1
            # the child containing z is the corner with e = a - b u; every corner lies in its own child
            e0 = (a[0] - b * u[0], a[1] - b * u[1])
            assert 0 <= e0[0] < b and 0 <= e0[1] < b
            for e in product(range(b), repeat=2):
                cc = corner(b, m, u, e)
                assert 0 <= cc[0] < 1 and 0 <= cc[1] < 1
                assert (floor(b ** m * cc[0]), floor(b ** m * cc[1])) == (b * u[0] + e[0], b * u[1] + e[1])
                assert (floor(b ** (m - 1) * cc[0]), floor(b ** (m - 1) * cc[1])) == u
            B = b ** m
            cl = (B * z[0]).denominator == 1 or (B * z[1]).denominator == 1
            hits["child_line"] += cl
            hits["parent_line"] += ((B // b) * z[0]).denominator == 1 or ((B // b) * z[1]).denominator == 1
            hits["corner"] += (B * z[0]).denominator == 1 and (B * z[1]).denominator == 1
            hits["z_zero"] += z[0] == 0 or z[1] == 0
            pts += 1
    out("A digit slicing: %d cases, %d sample points, all assertions hold; boundary hits %s" % (cases, pts, hits))


# ---------------------------------------------------------------- part B: corner mean vs area mean
def part_B():
    res = {"flat_eq": 0, "flat_n": 0, "fine_neq": 0, "fine_n": 0, "ceil_neq": 0, "ceil_n": 0,
           "ur_neq": 0, "ur_n": 0}
    for b, m, seed in product((2, 3, 4, 5), (1, 2, 3), range(3)):
        if b ** (2 * m) > 20000:
            continue
        B = b ** m
        tab = flat_table(b, m, seed)
        phi = phi_floor(tab, B)
        fine = flat_table(b, m + 1, seed + 1)
        phif = phi_floor(fine, B * b)             # not flat at b^-m
        phic = phi_ceil(tab, B)                    # flat for (.,.] squares
        for u in product(range(b ** (m - 1)), repeat=2):
            am = area_mean(phi, b, m, u, m)
            res["flat_n"] += 1
            res["flat_eq"] += corner_mean(phi, b, m, u) == am
            res["fine_n"] += 1
            res["fine_neq"] += corner_mean(phif, b, m, u) != area_mean(phif, b, m, u, m + 1)
            res["ceil_n"] += 1
            res["ceil_neq"] += corner_mean(phic, b, m, u) != area_mean(phic, b, m, u, m)
            # upper-right corners for the floor convention (wrong corner)
            s = G(0)
            for e in product(range(b), repeat=2):
                cc = corner(b, m, u, e)
                s = s + phi(((cc[0] + Q(1, B)) % 1, (cc[1] + Q(1, B)) % 1))
            res["ur_n"] += 1
            res["ur_neq"] += s.div(b * b) != am
    out("B corner vs area mean: %s" % res)
    # Flat in Lean's sense fails for the ceiling-convention test: two points with equal floors, different values
    b, m = 3, 2
    B = b ** m
    tab = flat_table(b, m, 0)
    phic = phi_ceil(tab, B)
    z1, z2 = (Q(4, B), Q(1, 7)), (Q(4, B) + Q(1, 1000), Q(1, 7))
    assert floor(B * z1[0]) == floor(B * z2[0]) and floor(B * z1[1]) == floor(B * z2[1])
    out("B ceil-convention test violates Lean Flat (equal floors, values %s vs %s)" % (phic(z1), phic(z2)))


# ---------------------------------------------------------------- part C: the left side, area vs corner forms
def lhs(b, r, m, N, xi, U, phi, M=None, mean="corner"):
    W = window(N, xi)
    s = G(0)
    for j in W:
        t = (j + xi) / N
        k, z, u, a = floors(t, b, r, m)
        mu = corner_mean(phi, b, m, u) if mean == "corner" else area_mean(phi, b, m, u, M)
        s = s + U(k, t) * (phi(z) - mu)
    return s.div(len(W)), len(W)


def part_C():
    n = eq = nonreal = varying = const0 = 0
    mx = 0.0
    for b, r, m, N, xi, seed in product((2, 3, 4), (0, 2, 3), (1, 2), (Q(32), Q(113, 2)),
                                        (Q(0), Q(-1, 4), Q(-3), Q(5, 2)), (0, 1)):
        B = b ** m
        phi = phi_floor(flat_table(b, m, seed), B)
        U = lambda k, t, s=seed: UNITS[(3 * k[0] + k[1] + s) % 7]
        v1, w = lhs(b, r, m, N, xi, U, phi)
        v2, _ = lhs(b, r, m, N, xi, U, phi, M=m, mean="area")
        n += 1
        eq += v1 == v2
        nonreal += v1.im != 0
        ks = set()
        for j in window(N, xi):
            ks.add(U(floors((j + xi) / N, b, r, m)[0], None))
        varying += len(ks) > 1
        mx = max(mx, float(v1.n2()) ** 0.5)
        cphi = lambda z: G(0, 1)
        c1, _ = lhs(b, r, m, N, xi, U, cphi)
        const0 += c1 == G(0)
    out("C left side: %d cases; corner form == area form exactly in %d; nonreal %d; varying multiplier %d; "
        "constant test gives 0 in %d; max |left side| %.4f (no hypothesis of the record holds here)"
        % (n, eq, nonreal, varying, const0, mx))
    # a test not flat at b^-m: corner form != area form on the sample
    b, r, m, N, xi = 3, 2, 1, Q(113, 2), Q(-1, 4)
    phif = phi_floor(flat_table(b, m + 1, 2), b ** (m + 1))
    U = lambda k, t: G(1)
    v1, _ = lhs(b, r, m, N, xi, U, phif)
    v2, _ = lhs(b, r, m, N, xi, U, phif, M=m + 1, mean="area")
    out("C non-flat test (b=3, r=2, m=1): corner form %s, area form %s, differ: %s" % (v1, v2, v1 != v2))


# ---------------------------------------------------------------- part D: obstruction, one-digit multiplier
def part_D():
    rows = []
    for b, r, m, N, xi in product((2, 3, 4, 6, 10), (0, 1, 2), (1, 2, 3), (Q(64), Q(301, 3)), (Q(0), Q(-7, 4))):
        if b ** m > 1000:
            continue
        B = b ** m
        phi = lambda z: G((-1) ** floor(B * z[0]))
        # multiplier that reads the sign of the child digit (digit r+m of t^2): not a prefix function
        Ug = lambda k, t: G((-1) ** floor(B * (Q(b) ** r * t * t - floors(t, b, r, m)[0][0])))
        v, w = lhs(b, r, m, N, xi, Ug, phi)
        rows.append((b, m, v))
        if b % 2 == 0:
            assert v == G(1), (b, r, m, v)
    even = [x for x in rows if x[0] % 2 == 0]
    odd = [x for x in rows if x[0] % 2 == 1]
    out("D obstruction (sign of the child digit): even b: left side exactly 1 in %d/%d cases; odd b: min %.4f max %.4f"
        % (sum(v == G(1) for _, _, v in even), len(even), min(float(v.re) for _, _, v in odd),
           max(float(v.re) for _, _, v in odd)))
    # is the sign multiplier a function of the prefix pair? find two sample points with equal k, different sign
    b, r, m, N, xi = 4, 1, 2, Q(301, 3), Q(0)
    B = b ** m
    seen = {}
    clash = None
    for j in window(N, xi):
        t = (j + xi) / N
        k, z, u, a = floors(t, b, r, m)
        s = (-1) ** a[0]
        if k in seen and seen[k] != s:
            clash = (k, j)
            break
        seen[k] = s
    out("D sign multiplier is not a function of the prefix pair (b=4,r=1,m=2): clash at %s" % (clash,))
    # one digit beyond the prefix: reads digit r+1 of t^2, t^3 (first digit pair of z)
    out("D one-digit-beyond multipliers: best |E G f| over G reading (k, first z-digit pair) vs over G reading k only")
    for b, r, m, N, xi in ((2, 2, 1, Q(400), Q(0)), (4, 1, 1, Q(400), Q(-1, 3)), (2, 2, 2, Q(400), Q(0)),
                           (4, 1, 2, Q(400), Q(-1, 3)), (3, 2, 2, Q(900), Q(1, 7)), (2, 3, 3, Q(1600), Q(0))):
        B = b ** m
        phi = lambda z: G((-1) ** floor(B * z[0]) * (1 if b % 2 == 0 else 1))
        cells1, cells0 = {}, {}
        W = window(N, xi)
        for j in W:
            t = (j + xi) / N
            k, z, u, a = floors(t, b, r, m)
            f = phi(z) - corner_mean(phi, b, m, u)
            d1 = (floor(b * z[0]), floor(b * z[1]))
            cells1[(k, d1)] = cells1.get((k, d1), G(0)) + f
            cells0[k] = cells0.get(k, G(0)) + f
        best1 = sum(float(v.n2()) ** 0.5 for v in cells1.values()) / len(W)
        best0 = sum(float(v.n2()) ** 0.5 for v in cells0.values()) / len(W)
        out("   b=%d r=%d m=%d #W=%d: one digit beyond %.4f, prefix only %.4f" % (b, r, m, len(W), best1, best0))


# ---------------------------------------------------------------- part E: mutants
def part_E():
    # M1: Flat dropped. phi = indicator of the sample points z_j that are not child corners.
    for b, r, m, N, xi in ((2, 2, 1, Q(64), Q(0)), (3, 1, 2, Q(113, 2), Q(-1, 4)), (10, 2, 2, Q(200), Q(1, 3))):
        W = window(N, xi)
        S = set()
        for j in W:
            k, z, u, a = floors((j + xi) / N, b, r, m)
            if not ((b ** m * z[0]).denominator == 1 and (b ** m * z[1]).denominator == 1):
                S.add(z)
        phi = lambda z: G(1) if z in S else G(0)
        v, w = lhs(b, r, m, N, xi, lambda k, t: G(1), phi)
        out("E M1 (Flat dropped) b=%d r=%d m=%d: left side %s = #non-corner/#W = %d/%d" % (b, r, m, v, len(
            [j for j in W if floors((j + xi) / N, b, r, m)[1] in S]), w))
    # M2: bounded dropped: U = M constant; left side = M |E f|
    b, r, m, N, xi = 3, 1, 2, Q(113, 2), Q(-1, 4)
    phi = phi_floor(flat_table(b, m, 1), b ** m)
    v, w = lhs(b, r, m, N, xi, lambda k, t: G(1), phi)
    out("E M2 (bounded dropped) b=3 r=1 m=2: E f = %s, nonzero: %s; with U = M the left side is M*|E f|, unbounded in M"
        % (v, v != G(0)))
    # M3: exponent -x in place of -x/2 in combine: a-p = B^(-x/2), p = z = 0
    B, x, A, D, C = Q(4), 2, Q(1), Q(0), Q(0)
    lhs_a = B ** Q(-x, 2) if x % 2 == 0 else None
    out("E M3 (combine with B^(-x)): |a| = %s > (A+D+sqrt C) B^(-x) = %s: %s" % (lhs_a, (A + D) * B ** (-x),
                                                                              lhs_a > (A + D) * B ** (-x)))
    # M4: test constant on parents: f == 0 identically
    zero = True
    for b, m in ((2, 2), (3, 2), (4, 3), (2, 1)):
        P = b ** (m - 1)
        tab = {(x, y): UNITS[(x + 2 * y) % 7] for x in range(P) for y in range(P)}
        phi = lambda z, tab=tab, P=P: tab[(floor(P * z[0]), floor(P * z[1]))]
        for j in window(Q(77), Q(-2, 9)):
            k, z, u, a = floors((j + Q(-2, 9)) / 77, b, 2, m)
            zero &= phi(z) - corner_mean(phi, b, m, u) == G(0)
    out("E M4 (test constant on parents): difference test identically 0 on all samples: %s (cannot fail)" % zero)
    # M6: m = 0 in Lean's differenceTest equals m = 1 (natural subtraction)
    out("E M6 (m = 0): Lean b^(0-1) = b^0 = 1 = b^(1-1): differenceTest b 0 = differenceTest b 1 as functions")


# ---------------------------------------------------------------- part F: the contributed counts, own code
def part_F():
    roots = [G(1), G(0, 1), G(-1), G(0, -1)]
    fine = coarse = vary = nonreal = 0
    rows = 0
    for b, m, r, N, xi, constant in product((2, 3, 4), (1, 2), (0, 2, 3), (Q(32), Q(113, 2)),
                                            (Q(0), Q(-1, 4), Q(-3)), (True, False)):
        B = b ** m
        phi_i = (lambda x, y: G(0, 1)) if constant else (lambda x, y: roots[(x + 2 * y + x * y) % 4])
        phi = lambda z: phi_i(floor(B * z[0]), floor(B * z[1]))
        U = lambda k, t: roots[(3 * k[0] + k[1]) % 4]
        v, w = lhs(b, r, m, N, xi, U, phi)
        vals = set()
        for j in window(N, xi):
            k, z, u, a = floors((j + xi) / N, b, r, m)
            vals.add(U(k, None))
            fine += (B * z[0]).denominator == 1 or (B * z[1]).denominator == 1
            coarse += z[0] == 0 or z[1] == 0
        vary += len(vals) > 1
        nonreal += v.im != 0
        if constant:
            assert v == G(0)
        rows += 1
    out("F contributed grid, own code: %d cases, fine hits %d, coarse hits %d, varying multipliers %d, nonreal sums %d"
        % (rows, fine, coarse, vary, nonreal))
    ok = 0
    for b, x, h, off in product((2, 7, 29), (2, 4), (1, 7), (-1, 0, 1)):
        Gs = Q(b) ** x
        R = Q(b) ** (3 * x)
        N = Q(3 * h * Gs * R + off, 3)
        H = floor((1 / Gs) / (R / N))
        assert H * R / N <= 1 / Gs < (H + 1) * R / N
        ok += H == h - (off < 0)
    out("F steps = floor(G^-1/beta) at the thresholds: %d/36 as the notes say" % ok)


if __name__ == "__main__":
    for p in sys.argv[1:] or "ABCDEF":
        {"A": part_A, "B": part_B, "C": part_C, "D": part_D, "E": part_E, "F": part_F}[p]()
