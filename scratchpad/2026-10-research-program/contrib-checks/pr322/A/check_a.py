#!/usr/bin/env python3
# Referee A, pull request 322: own exact checks of the conventions of clean-step.
# Standard library only; exact rationals (fractions.Fraction); one file.
# Written from the Lean definitions as read, not from the contributed check.py.
# Small cases only: they lie OUTSIDE the record's large-scale hypotheses and test conventions and identities.
import math, random
from fractions import Fraction as Q
from decimal import Decimal, getcontext

LIMIT = 60_000_000          # size limit: abort beyond this many elementary steps
ops = 0
def tick(k=1):
    global ops
    ops += k
    if ops > LIMIT:
        raise SystemExit("size limit reached")

fl = math.floor
def fract(x): return x - fl(x)
def nsub(a, c): return a - c if a >= c else 0          # Lean natural subtraction

# ---- Lean objects, as read in the sources ----
def mark(Z, n, S): return 1 if (S <= Z and len(S) == n) else 0
def choices(z, n): return nsub(z, n) * nsub(nsub(z, n), 1)
def factor(b, z, n): return Q(choices(z, 2*n), b*b)
def readPair(b, n, u):       # Bins.digits b n u.1 u.2: position j, even -> square slot, digit j/2 from the units
    return tuple(((u[0] if j % 2 == 0 else u[1]) // b**(j//2)) % b for j in range(2*n))
def letters(b, n, u): return frozenset(readPair(b, n, u))
def toNat(k): return k if k > 0 else 0
def address(P, z): return (toNat(fl(P*z[0])), toNat(fl(P*z[1])))
def combine(L, u, j): return (j[0] + L*u[0], j[1] + L*u[1])
def torus(z): return (fract(z[0]), fract(z[1]))
def curve(R, t): return (R*t*t, R*t**3)
def sdigits(R, t): c = curve(R, t); return (fl(c[0]), fl(c[1]))   # Shift.digits
def headPair(k): return (toNat(k[0]), toNat(k[1]))
def full(b, i, t): return address(b**i, (t*t, t**3))
def window(xi, N, closed=False):
    lo = math.ceil(N*Q(1, 2) - xi)
    hi = math.ceil(N*Q(3, 4) - xi)
    if closed and (N*Q(3, 4) - xi) == hi:   # add t = 3/4 when it is a grid point
        hi += 1
    return range(lo, hi)
def sample(xi, N, j): return (j + xi) / N
def ok(F, x): return len(set(x)) == len(x) and not any(a in F for a in x)
def clean(F, x, y): return 1 if (ok(F, x) and ok(F, y) and not (set(x) & set(y))) else 0
def forbidden(b, Z): return frozenset(a for a in range(b) if a not in Z)
def passAt(b, i, Z, t):
    S = letters(b, i, full(b, i, t))
    return 1 if (S <= Z and len(S) == 2*i) else 0

# ---- the record's objects, computed independently (long division with floors) ----
def frac_digits(b, n, x):
    out, y = [], fract(x)
    for _ in range(n):
        y *= b; d = fl(y); out.append(d); y -= d
    return out
def record_pass(b, i, Z, t, drop_cube_zero=False):
    sq, cu = frac_digits(b, i, t*t), frac_digits(b, i, t**3)
    if drop_cube_zero:
        while cu and cu[0] == 0: cu = cu[1:]
    w = sq + cu
    return 1 if (len(set(w)) == len(w) and set(w) <= Z) else 0
def record_prob(b, i, Z, N, xi, closed=False, drop=False):
    W = window(xi, N, closed)
    return Q(sum(record_pass(b, i, Z, sample(xi, N, j), drop) for j in W), len(W)) if len(W) else Q(0)

def subsets(U):
    U = list(U)
    for k in range(1 << len(U)):
        yield frozenset(U[j] for j in range(len(U)) if k >> j & 1)

def part1():
    print("== Part 1: add_one, add_pair (exhaustive: b = 2..5, all Z in range b, all S in range(b+1), #S <= n <= b+2)")
    cases = fails1 = fails2 = depleted = mut_bb1 = mut_sq = diag_pass = 0
    for b in range(2, 6):
        for Z in subsets(range(b)):
            z = len(Z)
            for S in subsets(range(b + 1)):
                for n in range(len(S), b + 3):
                    tick(b*b)
                    cases += 1
                    l1 = sum(mark(Z, n + 1, S | {a}) for a in range(b))
                    r1 = nsub(z, n) * mark(Z, n, S)
                    fails1 += (l1 != r1)
                    l2 = 0
                    for a1 in range(b):
                        for a2 in range(b):
                            v = mark(Z, n + 2, S | {a1, a2})
                            l2 += v
                            if a1 == a2: diag_pass += v
                    r2 = choices(z, n) * mark(Z, n, S)
                    fails2 += (l2 != r2)
                    depleted += (mark(Z, n, S) == 1 and z - n < 2)
                    mut_bb1 += (Q(l2, b*b) != Q(l2, b*(b - 1)))
                    mut_sq += ((z - n)**2 * mark(Z, n, S) != l2)
    print(f"cases {cases}; add_one failures {fails1}; add_pair failures {fails2}; diagonal pairs passing {diag_pass}")
    print(f"clean used sets with fewer than two letters left {depleted}")
    print(f"mutant denominator b(b-1): differs in {mut_bb1} cases; mutant (z-n)^2: differs in {mut_sq} cases")
    # the hypothesis Z subset of range b is needed: Z = {0, b}
    b, Z, S, n = 3, frozenset({0, 3}), frozenset(), 0
    print("hypothesis Z in range b dropped, b=3, Z={0,3}, S={}, n=0: sum =",
          sum(mark(Z, 1, S | {a}) for a in range(b)), "vs (#Z-n)*mark =", nsub(len(Z), n) * mark(Z, n, S))

def ts_for(b):
    ts = set()
    for N, xi in ((Q(32), Q(0)), (Q(105, 2), Q(-5, 4)), (Q(77, 3), Q(1, 3)), (Q(64), Q(1, 2))):
        for j in window(xi, N): ts.add(sample(xi, N, j))
    for e in range(1, 5):                        # b-adic t: t^2, t^3 terminate; b^r t^2 integer for r large
        for k in range(math.ceil(b**e / 2), math.ceil(3 * b**e / 4)):
            ts.add(Q(k, b**e))
    ts.add(Q(1, 2))
    return sorted(ts)

def part2():
    print("== Part 2: position, sliced, readPair against long division, join (b = 2..7, r, m = 0..3)")
    pos_cases = pos_fail = int_hits = sl_fail = rd_fail = join_cases = join_fail = 0
    for b in range(2, 8):
        for t in ts_for(b):
            for x in (t*t, t**3):
                for r in range(4):
                    for m in range(4):
                        tick(1)
                        pos_cases += 1
                        y = b**r * x
                        int_hits += (fract(y) == 0)
                        pos_fail += (fl(b**(r + m) * x) != fl(b**m * fract(y)) + b**m * fl(y))
            for r in range(4):
                for m in range(4):
                    tick(4)
                    lhs = full(b, r + m, t)
                    rhs = combine(b**m, headPair(sdigits(Q(b)**r, t)), address(b**m, torus(curve(Q(b)**r, t))))
                    sl_fail += (lhs != rhs)
                    i = r + m
                    w = readPair(b, i, lhs)
                    sq, cu = frac_digits(b, i, t*t), frac_digits(b, i, t**3)
                    want = tuple((sq if j % 2 == 0 else cu)[i - 1 - j // 2] for j in range(2 * i))
                    rd_fail += (w != want)
    rng = random.Random(322)
    for b in range(2, 8):
        for r in range(4):
            for m in range(4):
                for _ in range(40):
                    tick(8)
                    u = (rng.randrange(3 * b**(r + 1)), rng.randrange(3 * b**(r + 1)))   # u may exceed b^r
                    v = (rng.randrange(b**m), rng.randrange(b**m))
                    join_cases += 1
                    join_fail += (letters(b, r + m, combine(b**m, u, v)) != letters(b, r, u) | letters(b, m, v))
    print(f"position: {pos_cases} cases, {pos_fail} failures, {int_hits} with b^r x an integer")
    print(f"sliced: {sl_fail} failures; readPair(full) against long-division digits (units first, square first): {rd_fail} failures")
    print(f"join: {join_cases} random cases with v in nodes(b^m), u arbitrary: {join_fail} failures")
    b, r, m, u, v = 3, 1, 1, (0, 0), (3, 0)          # v outside nodes(b^m)
    print("join with v = (3,0) outside nodes(3): letters", sorted(letters(b, r + m, combine(b**m, u, v))),
          "vs union", sorted(letters(b, r, u) | letters(b, m, v)))
    # boundary example, b = 10, t = 1/2: t^2 = 0.25, t^3 = 0.125 (terminating, floors)
    print("b=10, t=1/2, i=3: readPair(full) =", readPair(10, 3, full(10, 3, Q(1, 2))), "(positions: j even = square)")

def delta_terms(b, r, m1, N, xi, Z, W=None):
    """Redraw.delta b m1 (b^r) N xi p q (clean F), p = readPair b r o headPair, q = readPair b m1; returns the two
    sums (first term, refreshed term) over the window, before division by #W."""
    F = forbidden(b, Z)
    R = Q(b)**r
    W = window(xi, N) if W is None else W
    s1, s2 = Q(0), Q(0)
    for j in W:
        t = sample(xi, N, j)
        x = readPair(b, r, headPair(sdigits(R, t)))
        z = torus(curve(R, t))
        u = address(b**(m1 - 1), z)
        s1 += clean(F, x, readPair(b, m1, address(b**m1, z)))
        tot = 0
        for a1 in range(b):
            for a2 in range(b):
                tot += clean(F, x, readPair(b, m1, combine(b, u, (a1, a2))))
        tick(b*b + 4)
        s2 += Q(tot, b*b)
    return s1, s2, len(W)

def part3():
    print("== Part 3: equal_gap (delta of 320 with p = readPair b r o headPair, q = readPair b (m+1)) against")
    print("   prob(r+m+1) - factor*prob(r+m), prob from long-division digits; both terms separately")
    configs = fail_total = fail_t1 = fail_t2 = nonzero = lean_vs_record = 0
    mut = {"b(b-1)": 0, "(z-n)^2": 0, "L without max": 0, "cube zero dropped": 0, "closed window": 0}
    mut_live = {k: 0 for k in mut}
    samples = ((Q(32), Q(0)), (Q(105, 2), Q(-5, 4)), (Q(64), Q(0)), (Q(77, 3), Q(1, 3)), (Q(48), Q(1, 2)))
    rng = random.Random(3221)
    for b in range(2, 8):
        if b <= 5:
            Zs = list(subsets(range(b)))
        else:
            Zs = [frozenset(), frozenset(range(b)), frozenset(range(1, b)), frozenset(range(0, b, 2))]
            Zs += [frozenset(rng.sample(range(b), k)) for k in (2, 3, 4, 5, 5, 6, 6)]
        for r in range(3):
            for m in range(3):
                if r + m + 1 > 3: continue
                for N, xi in samples:
                    W = window(xi, N)
                    for Z in Zs:
                        z = len(Z)
                        s1, s2, cnt = delta_terms(b, r, m + 1, N, xi, Z)
                        d = (s1 - s2) / cnt
                        p1 = record_prob(b, r + m + 1, Z, N, xi)
                        p0 = record_prob(b, r + m, Z, N, xi)
                        lp1 = Q(sum(passAt(b, r + m + 1, Z, sample(xi, N, j)) for j in W), len(W))
                        lean_vs_record += (lp1 != p1)
                        f = factor(b, z, r + m)
                        configs += 1
                        fail_t1 += (s1 / cnt != p1)
                        fail_t2 += (s2 / cnt != f * p0)
                        fail_total += (d != p1 - f * p0)
                        nonzero += (d != 0)
                        n = 2 * (r + m)
                        muts = {
                            "b(b-1)": Q(choices(z, n), b * (b - 1)),
                            "(z-n)^2": Q(nsub(z, n)**2, b * b),
                            "L without max": Q((z - n) * (z - n - 1), b * b),
                        }
                        for k, fm in muts.items():
                            mut[k] += (d != p1 - fm * p0); mut_live[k] += (fm != f)
                        q1 = record_prob(b, r + m + 1, Z, N, xi, drop=True)
                        q0 = record_prob(b, r + m, Z, N, xi, drop=True)
                        mut["cube zero dropped"] += (d != q1 - f * q0); mut_live["cube zero dropped"] += (q1 != p1 or q0 != p0)
                        c1 = record_prob(b, r + m + 1, Z, N, xi, closed=True)
                        c0 = record_prob(b, r + m, Z, N, xi, closed=True)
                        mut["closed window"] += (d != c1 - f * c0); mut_live["closed window"] += (c1 != p1 or c0 != p0)
    print(f"configurations {configs} (b = 2..7, r + m + 1 <= 3, five samples incl. t = 3/4 on the grid at N = 64, 48)")
    print(f"equal_gap failures {fail_total}; first term != prob(r+m+1): {fail_t1}; refreshed term != factor*prob(r+m): {fail_t2}")
    print(f"nonzero gaps {nonzero}; Lean passAt-prob != long-division prob: {lean_vs_record}")
    for k in mut:
        print(f"mutant {k}: equal_gap fails in {mut[k]} configurations (mutant differs from Lean object in {mut_live[k]})")

def part4():
    print("== Part 4: factor (Lean, natural subtraction) against the record's p_i/p_(i-1), p_i = (z)_(2i)/b^(2i)")
    def ff(z, k):
        p = 1
        for s in range(k): p *= (z - s)
        return p
    agree = undefined = lean_zero_when_undef = bad = 0
    for z in range(0, 61):
        for i in range(1, 32):
            lean = choices(z, 2 * (i - 1))
            den = ff(z, 2 * i - 2)
            if den == 0:
                undefined += 1
                lean_zero_when_undef += (lean == 0)
                assert z < 2 * i - 2
            else:
                if Q(ff(z, 2 * i), den) == lean: agree += 1
                else: bad += 1
    print(f"(z, i) with p_(i-1) != 0: {agree} agree, {bad} differ; with p_(i-1) = 0 (exactly z < 2i-2): {undefined},"
          f" Lean factor 0 in {lean_zero_when_undef} of them")
    print("  (b cancels: both sides carry the same 1/b^2)")

def part5():
    print("== Part 5: size of 4^i*C0*b^(-gamma*i/2) (Decimal, 60 digits)")
    getcontext().prec = 60
    pi = Decimal("3.14159265358979323846264338327950288419716939937510582097494")
    C0 = 96 + 40 * pi + 72 * pi**2 + (16 * pi**2 + 1024 * pi + 837).sqrt()
    ln4, ln10 = Decimal(4).ln(), Decimal(10).ln()
    print("C0 =", +C0)
    # nontrivial iff ln b > (2/(gamma i))*(i ln 4 + ln C0); gamma < 1/500 strictly
    inf_lnb = 1000 * ln4
    print("below the trivial bound 1 only if ln b > 2 ln4/gamma + 2 ln C0/(gamma i); since gamma < 1/500:")
    print("  necessary b > 4^1000 = 2^2000, log10 =", +(inf_lnb / ln10), "(infimum over the admissible gamma, i; not attained)")
    g, i = Decimal(100) / Decimal(50001), 50001
    lnb = 2 * ln4 / g + 2 * C0.ln() / (g * i)
    print("  at gamma = 100/50001, i = 50001 (gamma*i = 100): b >", "10^" + str(+(lnb / ln10)))
    # at the smallest admissible point
    b = 500010
    lg = i * ln4 + C0.ln() - (g * i / 2) * Decimal(b).ln()
    print("at b = 500,010, i = 50,001, gamma = 100/50001: log10 of the bound =", +(lg / ln10))
    def log10_p(b, z, i):
        return Decimal(math.lgamma(z + 1) - math.lgamma(z - 2 * i + 1) - 2 * i * math.log(b)) / ln10
    print("  log10 p_i there: Z = all digits", +log10_p(b, b, i), "; z = ceil(3b/4)", +log10_p(b, -(-3 * b // 4), i))
    # relative to the main term: 4^i C0 b^(-gamma i/2) < p_i
    for name, base in (("record's p_i >= 4^(-i)", Decimal(16)), ("z = 3b/4, p_i ~ (3/4)^(2i)", Decimal(4) / Decimal("0.5625")),
                       ("elementary p_i > (11/20)^(2i)", Decimal(4) / Decimal("0.3025"))):
        lnb = 2 * base.ln() * 500
        print(f"  error < p_i ({name}) needs b^(gamma/2) > {+base:.6} * C0^(1/i): b > 10^{+(lnb / ln10):.2f} at least")
    print("  relative error 16^i C0 b^(-gamma i/2) < 1 (the division step of the record): b > 2^4000, log10 =",
          +(2000 * ln4 / ln10))

if __name__ == "__main__":
    part1(); part2(); part3(); part4(); part5()
    print("elementary steps", ops)
