"""Referee B, pull request 346: own evaluation of the pair sum of `pair` at high precision.

S(b,B,h,r,s,A,n,q) = sum_{j<n} e(h m (b(A+j)+s)/m)^q) * conj e(h m ((b(A+j)+r)/m)^q),  m = bB,
evaluated as sum_j e(D_j), D_j = h m (y_j^q - x_j^q) (an exact identity: e(a) conj e(c) = e(a - c)).
Decimal arithmetic at PREC digits; all parameters are exact rationals (Fraction) converted once.
Usage: python3 pairsum.py MODE [PREC]   (modes: selfpi, grid, own, mutants, search)
Standard library only.  Output: plain text lines.
"""
import sys
from decimal import Decimal, getcontext
from fractions import Fraction as F

PREC = int(sys.argv[2]) if len(sys.argv) > 2 else 60
getcontext().prec = PREC + 10

# pi to 100 digits (checked against Machin's formula in mode selfpi)
PI = Decimal("3.141592653589793238462643383279502884197169399375105820974944592307816406286"
             "208998628034825342117068")
PI_LO = F(314159265358979, 10**14)          # rational lower bound for pi
PI_HI = F(314159265358980, 10**14)          # rational upper bound for pi


def dec(x):
    x = F(x)
    return Decimal(x.numerator) / Decimal(x.denominator)


def machin_pi():
    def arctan_inv(k):
        x = Decimal(1) / k
        x2 = x * x
        term, total, n, sign = x, x, 1, 1
        eps = Decimal(10) ** (-(PREC + 8))
        while abs(term) > eps:
            term *= x2
            n += 2
            sign = -sign
            total += sign * term / n
        return total
    return 16 * arctan_inv(5) - 4 * arctan_inv(239)


def cbrt(x):
    y = Decimal(float(x) ** (1.0 / 3.0))
    for _ in range(8):
        y = y - (y * y * y - x) / (3 * y * y)
    return y


def power(x, q):
    if q == F(3, 2):
        return x * x.sqrt()
    if q == F(2, 3):
        return cbrt(x * x)
    if q == 1:
        return x
    if q == 2:
        return x * x
    raise ValueError(q)


def dpower(x, q):
    """derivative q x^(q-1)"""
    if q == F(3, 2):
        return Decimal(3) / 2 * x.sqrt()
    if q == F(2, 3):
        return Decimal(2) / 3 / cbrt(x)
    if q == 1:
        return Decimal(1)
    if q == 2:
        return 2 * x
    raise ValueError(q)


def expi(f):
    """(cos 2 pi f, sin 2 pi f) at working precision"""
    f = f - f.to_integral_value()
    t = 2 * PI * f / 64
    t2 = t * t
    c, s = Decimal(1), t
    term_c, term_s = Decimal(1), t
    for k in range(1, 20):
        term_c = -term_c * t2 / ((2 * k - 1) * (2 * k))
        term_s = -term_s * t2 / ((2 * k) * (2 * k + 1))
        c += term_c
        s += term_s
    for _ in range(6):
        c, s = 2 * c * c - 1, 2 * s * c
    return c, s


class Pair:
    """Exact parameters; evaluates D_j, prefix sums, derivative samples."""

    def __init__(self, b, B, h, r, s, A, q):
        self.b, self.B, self.h, self.r, self.s, self.A, self.q = map(F, (b, B, h, r, s, A, q))
        self.m = self.b * self.B

    def coords(self, t):
        x = (self.b * t + self.r) / self.m
        y = (self.b * t + self.s) / self.m
        return x, y

    def D(self, j):
        x, y = self.coords(self.A + j)
        return dec(self.h * self.m) * (power(dec(y), self.q) - power(dec(x), self.q))

    def Dprime(self, t):
        x, y = self.coords(t)
        return dec(self.h * self.b) * (dpower(dec(y), self.q) - dpower(dec(x), self.q))

    def z(self):
        return abs(self.h) * (self.s - self.r) / self.B

    def bound(self):
        """10B/(pi|h|(s-r)) as Decimal"""
        return 10 / (PI * dec(self.z()))

    def hyp(self, const=32, lo_div=8, s_max_mult=1):
        b, B, h, r, s, A = self.b, self.B, self.h, self.r, self.s, self.A
        return (b > 0 and B > 0 and h != 0 and 0 <= r < s <= s_max_mult * b
                and const * abs(h) * (s - r) <= B and B / lo_div <= A)

    def prefix(self, n):
        """list of prefix sums P_0..P_n (complex Decimal pairs) and the list of D_j"""
        P = [(Decimal(0), Decimal(0))]
        Ds = []
        re, im = Decimal(0), Decimal(0)
        for j in range(n):
            d = self.D(j)
            Ds.append(d)
            c, s = expi(d)
            re += c
            im += s
            P.append((re, im))
        return P, Ds


def mod(p):
    return (p[0] * p[0] + p[1] * p[1]).sqrt()


def diameter(P):
    """max |P_k2 - P_k1| over all pairs (k1 < k2) via convex hull on floats, then recomputed in Decimal."""
    pts = sorted(set((float(p[0]), float(p[1]), i) for i, p in enumerate(P)))

    def cross(o, a, b):
        return (a[0] - o[0]) * (b[1] - o[1]) - (a[1] - o[1]) * (b[0] - o[0])
    lower, upper = [], []
    for p in pts:
        while len(lower) >= 2 and cross(lower[-2], lower[-1], p) <= 0:
            lower.pop()
        lower.append(p)
    for p in reversed(pts):
        while len(upper) >= 2 and cross(upper[-2], upper[-1], p) <= 0:
            upper.pop()
        upper.append(p)
    hull = lower[:-1] + upper[:-1]
    best, bi, bj = -1.0, 0, 0
    for a in range(len(hull)):
        for c in range(a + 1, len(hull)):
            d = (hull[a][0] - hull[c][0]) ** 2 + (hull[a][1] - hull[c][1]) ** 2
            if d > best:
                best, bi, bj = d, hull[a][2], hull[c][2]
    i, j = min(bi, bj), max(bi, bj)
    diff = (P[j][0] - P[i][0], P[j][1] - P[i][1])
    return mod(diff), i, j


# ---------------------------------------------------------------- drivers

def sgn_diff(pr):
    s1 = 1 if pr.h > 0 else -1
    return s1 if pr.q != F(2, 3) else -s1


def strip_check2(pr, Ds):
    z = dec(pr.z())
    sg = sgn_diff(pr)
    ok, mono, prev, lo, hi = True, True, None, None, None
    for j in range(len(Ds) - 1):
        d = sg * (Ds[j + 1] - Ds[j])
        lo = d if lo is None or d < lo else lo
        hi = d if hi is None or d > hi else hi
        if not (z / 5 <= d <= 16 * z):
            ok = False
        if prev is not None and d > prev:
            mono = False
        prev = d
    return ok, mono, lo, hi


def fmt(x, k=6):
    return f"{float(x):.{k}f}"


def run_config(tag, pr, n, const=32, lo_div=8, s_max_mult=1, checkpoints=None):
    """evaluate one configuration; print one line; return max ratio over all sub-ranges"""
    assert pr.A + n <= pr.B
    hyp = pr.hyp(const, lo_div, s_max_mult)
    P, Ds = pr.prefix(n)
    bound = pr.bound()
    full = mod(P[-1])
    pmax = max(mod(p) for p in P)
    dia, i, j = diameter(P)
    ok, mono, lo, hi = strip_check2(pr, Ds)
    z = dec(pr.z())
    cps = ""
    if checkpoints:
        cps = " cp=" + ",".join(fmt(mod(P[c]) / bound, 4) for c in checkpoints)
    print(f"{tag} b={pr.b} B={pr.B} h={pr.h} r={pr.r} s={pr.s} A={pr.A} q={pr.q} n={n} hyp={hyp} "
          f"z={fmt(z)} bound={fmt(bound, 3)} |S_n|={fmt(full, 4)} maxprefix={fmt(pmax, 4)} "
          f"maxsub={fmt(dia, 4)}[{i},{j}] ratio={fmt(dia / bound)} strip={ok} mono={mono} "
          f"dmin/z={fmt(lo / z, 4) if lo is not None else '-'} dmax/z={fmt(hi / z, 4) if hi is not None else '-'}{cps}",
          flush=True)
    return dia / bound, full, bound


def args_in_domain(pr, n):
    """exact: all coordinates x_j, y_j (j<n) in [1/8, 1]; monotone in j so the ends decide"""
    if n == 0:
        return True
    x0, _ = pr.coords(pr.A)
    _, y1 = pr.coords(pr.A + n - 1)
    return F(1, 8) <= x0 and y1 <= 1


def mode_grid():
    """the contributed control's configurations, enumerated from its description; own evaluation"""
    configs = []
    for b in (64, 128):
        for B in (b, b * b):
            A = B // 8
            for h in (-2, -1, 1, 2):
                gap = min(b, B // (32 * abs(h)))
                pairs = sorted({(0, 1), (b - 1, b), (0, gap), (b - gap, b)})
                for (r, s) in pairs:
                    for q in (F(3, 2), F(2, 3)):
                        configs.append((b, B, h, r, s, A, q))
    sums = 4 * len(configs)
    samples = sum(2 * (B - A) - 1 for (b, B, h, r, s, A, q) in configs)
    print(f"GRID configs={len(configs)} sums(4 checkpoints each)={sums} slope samples={samples}")
    worst = 0
    bad_slope = 0
    for c in configs:
        b, B, h, r, s, A, q = c
        pr = Pair(*c)
        n = B - A
        assert args_in_domain(pr, n)
        rat, _, _ = run_config("grid", pr, n, checkpoints=(0, 1, n // 2, n))
        worst = max(worst, rat)
        # slope samples: t = A+j and A+j+1/2, t <= B-1
        z = dec(pr.z())
        prev = None
        for jj in range(n):
            for t in (F(A + jj), F(A + jj) + F(1, 2)):
                if t > B - 1:
                    continue
                d = abs(pr.Dprime(t))
                if not (z / 5 <= d <= 16 * z) or (prev is not None and d > prev):
                    bad_slope += 1
                prev = d
    print(f"GRID max ratio over all sub-ranges = {fmt(worst)}; slope samples failing strip or monotonicity = {bad_slope}")


def mode_own():
    """own configurations: non-integer parameters, edges r = 0 and s = b, B/b various, long ranges"""
    cf = [
        # (b, B, h, r, s, A, q, n)
        (128, 128, 1, 0, 4, 16, F(3, 2), 112),          # smallest j = 1 base where the bound beats n
        (128, 128, 1, 124, 128, 16, F(2, 3), 112),
        (128, 128, -1, 0, 4, 16, F(2, 3), 112),
        (12, 144, 1, 8, 12, 18, F(3, 2), 126),            # j = 2, b = 12
        (12, 144, -1, 0, 4, 18, F(2, 3), 126),
        (F(201, 2), F(4001, 4), F(7, 10), F(201, 2) - 44, F(201, 2), F(4001, 32), F(3, 2), 875),
        (F(201, 2), F(4001, 4), F(-13, 10), F(3, 10), F(3, 10) + 24, F(4001, 32) + F(1, 3), F(2, 3), 874),
        (1000, 400, 1, F(1000) - F(25, 2), 1000, 50, F(3, 2), 350),   # B < b
        (1000, 400, -1, 0, F(25, 2), 50, F(2, 3), 350),
        (10, 10000, 3, 0, 10, 1250, F(3, 2), 8750),        # j = 4, b = 10
        (10, 10000, -3, 0, 10, 1250, F(2, 3), 8750),
        (10, 10000, F(13, 4), 0, 10, 1250, F(2, 3), 8750),
        (2000, 2000, 1, 0, F(125, 2), 250, F(2, 3), 1750),  # z = 1/32 exactly
        (2000, 2000, -1, 1938, 2000, 250, F(3, 2), 1750),   # s = b, z = 62/2000
        (2000, 2000, 1, 0, 1, 250, F(2, 3), 1750),          # adjacent digits
        (2000, 2000, 1, 0, 3, 250, F(2, 3), 1750),
        (2000, 2000, 1, 0, 3, 1000, F(2, 3), 1000),         # range ending at x = 1 only
        (2000, 2000, 1, 0, 3, 250, F(2, 3), 500),           # range near 1/8 only
        (4096, 4096, 1, 0, 2, 512, F(2, 3), 3584),
        (4096, 4096, 1, 0, 2, 512, F(3, 2), 3584),
        (4096, 4096, F(1, 3), 0, 6, 512, F(2, 3), 3584),
        (F(3, 2), 6000, 1, 0, F(3, 2), 750, F(2, 3), 5250),  # b = 3/2, s = b
        (1, 8, 1, 0, F(1, 4), 1, F(3, 2), 0),               # n = 0
        (1, 8, 1, 0, F(1, 4), 1, F(3, 2), 1),               # n = 1
        (1, 8, -1, 0, F(1, 4), 1, F(2, 3), 7),              # full range, tiny B
    ]
    worst = 0
    for c in cf:
        pr = Pair(*c[:7])
        n = c[7]
        assert pr.hyp(), c
        assert pr.A + n <= pr.B and args_in_domain(pr, n), c
        rat, _, _ = run_config("own", pr, n)
        worst = max(worst, rat)
    print(f"OWN max ratio over all sub-ranges = {fmt(worst)}")


def mode_mutants():
    # q = 1: D_j = h(s - r) exactly, sum = n e(h(s-r)), modulus n
    b, B, h, r, s, A, n = 128, 128, 1, 0, 4, 16, 112
    # exact: D_j = h m ((b(A+j)+s) - (b(A+j)+r))/m = h (s - r)
    print(f"MUT q=1 exact: D_j = h(s-r) = {F(h)*(s-r)} for every j, |S| = n = {n}; "
          f"bound 10B/(pi|h|(s-r)) < {F(10*B, h*(s-r)) / PI_LO} (pi > {PI_LO}) = {float(F(10*B, h*(s-r)) / PI_LO):.4f} < {n}: FAILS")
    run_config("MUT q=1", Pair(b, B, h, r, s, A, 1), n)
    # q = 2
    for c in [(128, 128, 1, 0, 4, 16, 2, 112), (2000, 2000, 1, 0, F(125, 2), 250, 2, 1750),
              (2000, 2000, 1, 0, 1, 250, 2, 1750), (4096, 4096, -1, 0, 2, 512, 2, 3584)]:
        run_config("MUT q=2", Pair(*c[:7]), c[7])
    # 16 in place of 32: z in (1/32, 1/16]
    for c in [(2048, 2048, 1, 0, 128, 256, F(2, 3), 1792), (2048, 2048, -1, 1920, 2048, 256, F(3, 2), 1792),
              (2048, 2048, 1, 0, 100, 256, F(3, 2), 1792), (2048, 2048, -1, 0, 100, 256, F(2, 3), 1792)]:
        pr = Pair(*c[:7])
        assert pr.hyp(const=16) and not pr.hyp(const=32)
        run_config("MUT 16", pr, c[7], const=16)
    # B/16 <= A
    for c in [(2048, 2048, 1, 0, 64, 128, F(2, 3), 1920), (2048, 2048, -1, 0, 64, 128, F(3, 2), 1920),
              (2048, 2048, 1, 0, 3, 128, F(2, 3), 1920)]:
        pr = Pair(*c[:7])
        assert pr.hyp(lo_div=16) and not pr.hyp()
        run_config("MUT B/16", pr, c[7], lo_div=16)
    # s <= 2b
    for c in [(64, 2048, 1, 64, 128, 256, F(2, 3), 1792), (64, 2048, -1, 100, 128, 256, F(3, 2), 1792),
              (4, 8, 1, 7, F(29, 4), 1, F(2, 3), 7)]:
        pr = Pair(*c[:7])
        assert pr.hyp(s_max_mult=2) and not pr.hyp()
        run_config("MUT s<=2b", pr, c[7], s_max_mult=2)


def mode_search():
    """where the shortness constant bites: z = |h|(s-r)/B = 1/c for c below 32, long ranges"""
    B = b = 4096
    for q in (F(2, 3), F(3, 2)):
        for c in (16, 8, 6, 5, 4, F(7, 2), 3, F(5, 2), 2, F(3, 2), 1):
            s = F(B) / c
            pr = Pair(b, B, 1, 0, s, B // 8, q)
            rat, full, bound = run_config(f"SHORT c={c}", pr, B - B // 8, const=c)
    # the largest ratio: small z, long ranges (loops of the partial-sum spiral near x = 1)
    for (b, B, h, r, s, q) in [(16384, 16384, 1, 0, F(128, 5), F(2, 3)), (16384, 16384, -1, 0, F(128, 5), F(2, 3)),
                               (16384, 16384, 1, 0, F(128, 5), F(3, 2)), (16384, 16384, 1, 0, 512, F(2, 3))]:
        pr = Pair(b, B, h, r, s, B // 8, q)
        rat, full, bound = run_config("LARGEST", pr, B - B // 8)
        print(f"LARGEST ratio to the bound 10B/(pi|h|(s-r)) = {fmt(rat)}; to the mutant bound 5B/(pi|h|(s-r)) = {fmt(2 * rat)}")


def mode_prec():
    """|S_n| printed to 55 significant digits, for comparison between two working precisions"""
    for c in [(128, 128, 1, 124, 128, 16, F(2, 3), 112), (10, 10000, -3, 0, 10, 1250, F(2, 3), 8750),
              (128, 16384, 2, 0, 128, 2048, F(3, 2), 14336), (16384, 16384, 1, 0, 512, 2048, F(2, 3), 14336)]:
        P, _ = Pair(*c[:7]).prefix(c[7])
        print(f"prec={PREC} {c[:2]} |S_n| = {+mod(P[-1]):.55g}", flush=True)


if __name__ == "__main__":
    mode = sys.argv[1]
    if mode == "selfpi":
        d = abs(machin_pi() - PI)
        print(f"PI check at prec {PREC}: |machin - PI| = {d:.3e}; PI_LO < PI < PI_HI: {dec(PI_LO) < PI < dec(PI_HI)}")
        c, s = expi(Decimal(1) / 8)
        print(f"expi(1/8): c - sqrt(1/2) = {c - (Decimal(1)/2).sqrt():.3e}, s - c = {s - c:.3e}")
        x = Decimal(2)
        print(f"cbrt(2)^3 - 2 = {cbrt(x)**3 - 2:.3e}")
    else:
        {"grid": mode_grid, "own": mode_own, "prec": mode_prec, "mutants": mode_mutants, "search": mode_search}[mode]()
