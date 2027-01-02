"""Referee B, pull request 366: the actual curves. For fast rows Y(t) = m((k+t)/m)^q, k = b(A+j)+r, m = bB,
q = 3/2 or 2/3, evaluates at 60 significant digits (error below 1e-45 on every compared quantity; a decision
closer than 1e-40 to its tie is counted and reported) the Long predicate of 356 exactly as printed (depth at the
actual speed at the start point, half-open cell, start at 0 or at an integral slow value), the accept test of
354 with shift -2*eps, eps = 16/B (the sufficient test `minorant` uses), its mutants, the fields of 356's Model
that `freeze` supplies, and the counts of `weighted_lower`, `allowed_lower` and `joint` (with 364's Supports on
the slow row, informational only: the statements have no content at these sizes).
Usage: python3 curves.py <b> <B> <parents per power> <seed>"""
import sys, random
from decimal import Decimal as Dm, getcontext, ROUND_FLOOR
from fractions import Fraction as Q
getcontext().prec = 60
TIE = Dm("1e-40")

b, B, NPAR, SEED = (int(x) for x in sys.argv[1:5])
assert b <= B and b >= 1 and NPAR <= 12 and b <= 20000          # size limit
m = Dm(b) * Dm(B)
EPS = Dm(16) / Dm(B)
ties = 0

def pw(x, e):                      # x > 0, e in {3/2, 2/3, 1/2, -1/3, 1/3}
    if e == Q(3, 2): return x * x.sqrt()
    if e == Q(1, 2): return x.sqrt()
    return (x.ln() * Dm(e.numerator) / Dm(e.denominator)).exp()
def floor(x): return x.to_integral_value(rounding=ROUND_FLOOR)
def fract(x): return x - floor(x)
def depth(a): return Dm(3) / Dm(10) * (1 + 1 / a) + Dm(1) / Dm(100)
def rate(a): return Dm(2) / Dm(5) + Dm(19) / Dm(50) * a
def left(a): return 1 - a * depth(a)
def right(a): return 1 - a * (1 - depth(a))
def slope(q, x): return Dm(q.numerator) / Dm(q.denominator) * pw(x, q - 1)
def le(x, y):                       # x <= y with tie accounting
    global ties
    if abs(x - y) < TIE: ties += 1
    return x <= y

class Unit:
    def __init__(s, q, k):
        s.q, s.k = q, k
    def Y(s, t): return m * pw((s.k + t) / m, s.q)
    def H(s, t): return slope(s.q, (s.k + t) / m)
    def inv(s, N): return m * pw(N / m, 1 / s.q) - s.k        # Y(inv(N)) = N

def long_(u):
    """356's Long: exists r in [0,1], r = 0 or Y r integral, r + depth(F r) <= 1, floor Y const on [r, r+d)."""
    y0 = u.Y(Dm(0)); N = floor(y0) + 1
    d0 = depth(u.H(Dm(0)))
    if le(d0, Dm(1)) and le(u.Y(d0), N): return True      # Y increasing, continuous: const floor on [0,d0)
    if y0 == floor(y0): pass                                # r = 0 already is the integral start
    s1 = u.inv(N)                                           # the only integral crossing in (0, 1]
    if not le(s1, Dm(1)): return False
    d1 = depth(u.H(s1))
    return le(s1 + d1, Dm(1)) and le(u.Y(s1 + d1), N + 1)

def supports(u):
    """364's Supports on a slow unit (Y = fast coordinate, H = its slope): exists s <= t in [0,1] with
    Y t <= floor(Y s)+1 and depth(1/H s) <= Y t - Y s. Optimal s: 0 or an integral crossing (see report)."""
    y0, y1 = u.Y(Dm(0)), u.Y(Dm(1))
    starts = [(Dm(0), y0, floor(y0) + 1)]                   # (s, Y s, floor(Y s) + 1)
    N = floor(y0) + 1
    while N <= y1:
        starts.append((u.inv(N), N, N + 1)); N += 1
    for s, ys, top in starts:
        if le(depth(1 / u.H(s)), min(y1, top) - ys): return True
    return False

def accept(shift, a, y):
    f = fract(y)
    return le(f, left(a) + shift) or le(right(a) - shift, f)

def parents(q, n):
    """Fast parents P (integer) with the whole segment in the band 2/3 <= slope <= 1 and Row's B/8 <= P, P+1 <= B."""
    ok = [P for P in range(B // 8 + 1, B) if Dm(2) / 3 <= min(slope(q, Dm(P) / B), slope(q, Dm(P + 1) / B))
          and max(slope(q, Dm(P) / B), slope(q, Dm(P + 1) / B)) <= 1]
    if n >= len(ok): return ok
    idx = sorted(set([0, len(ok) - 1] + [round(i * (len(ok) - 1) / max(n - 1, 1)) for i in range(n)]))
    return [ok[i] for i in idx]

rng = random.Random(SEED)
out = []
def say(*s): out.append(" ".join(str(x) for x in s))
say("b = %d, B = %d, eps = 16/B = %s, parents per power <= %d, seed %d" % (b, B, EPS, NPAR, SEED))
tot = dict(units=0, minor_fail=0, upper_fail=0, drift_fail=0, affine_fail=0, span_fail=0, mut0=0, mut8=0, lng=0, integral_heights=0)
inst0 = None
for q in (Q(3, 2), Q(2, 3)):
    qi = 1 / q
    for P in parents(q, NPAR):
        refs = [Dm(P) / B, (Dm(P) + Dm(1) / 2) / B, Dm(P + 1) / B]
        avals = [slope(q, z) for z in refs]
        L, Y0s, maxdr, maxaf = [], [], Dm(0), Dm(0)
        for r in range(b):
            u = Unit(q, Dm(b) * P + r)
            y0 = u.Y(Dm(0))
            if abs(y0 - y0.to_integral_value()) < TIE:
                y0 = y0.to_integral_value(); tot["integral_heights"] += 1
            Y0s.append(y0)
            lg = long_(u); L.append(lg); tot["units"] += 1; tot["lng"] += lg
            h0, h1 = u.H(Dm(0)), u.H(Dm(1))
            assert Dm(2) / 3 <= min(h0, h1) and max(h0, h1) <= 1            # InBand on the closed unit
            tot["span_fail"] += not (u.Y(Dm(1)) <= y0 + 1)
            for a in avals:
                dr = max(abs(h0 - a), abs(h1 - a)); maxdr = max(maxdr, dr)
                tot["drift_fail"] += dr > EPS
                for t in (Dm(1) / 2, Dm(1)):
                    af = abs(u.Y(t) - (y0 + a * t)); maxaf = max(maxaf, af); tot["affine_fail"] += af > EPS
                if accept(-2 * EPS, a, y0) and not lg: tot["minor_fail"] += 1
                if lg and not accept(2 * EPS, a, y0): tot["upper_fail"] += 1
                if accept(Dm(0), a, y0) and not lg:
                    tot["mut0"] += 1
                    if inst0 is None: inst0 = (str(q), P, r, str(a)[:22], str(fract(y0))[:22], str(left(a))[:22], str(right(a))[:22])
                if accept(-2 * EPS / 8, a, y0) and not lg: tot["mut8"] += 1
        # counts: weighted_lower / allowed_lower with D fixed BEFORE the parent, and an adversarial D after it
        a = avals[0]; lo, hi = left(a) - 2 * EPS, right(a) + 2 * EPS
        Dfix = set(r for r in range(b) if r % 10 in (0, 3, 7))           # 3b/10 digits, chosen first
        Drnd = set(rng.sample(range(b), 3 * b // 10))
        cuts = [(0, b)]
        w = int((Dm(b) * depth(a)).to_integral_value(rounding=ROUND_FLOOR)) - 1   # ceil(b d) - 2 (d irrational-free)
        w = max(w, 0)
        for st in (0, (b - w) // 2, b - w): cuts.append((st, st + w))
        for name, D in (("fixed", Dfix), ("random", Drnd)):
            for (cu, cv) in cuts:
                Wt = sum(1 for r in range(cu, cv) if r not in D)
                F = sum(1 for r in range(cu, cv) if r not in D and L[r])
                missc = sum(1 for r in range(cu, cv) if r not in D and lo < fract(Y0s[r] - 0) < hi)
                disc = abs(Dm(missc) - (hi - lo) * Wt)
                rhs = (rate(a) - 4 * EPS) * Wt - disc
                assert F >= rhs, (q, P, cu, cv, name)                          # the line of weighted_lower
                bound = rate(a) * (cv - cu - len(D)) - disc - 64                 # allowed_lower with disc for 12b/T
                say("q=%s P=%d a=%.5f D=%s cut=[%d,%d) F=%d W=%d disc=%.2f (12b/T with T=%.0f) F-[p(v-u-#D)-disc-64]=%.2f"
                    % (q, P, a, name, cu, cv, F, Wt, disc, 12 * b / max(disc, Dm("1e-9")), F - bound))
        # adversarial mask chosen after the parent: the first 3b/10 long offsets in [0,b)
        longs = [r for r in range(b) if L[r]]
        Dadv = set(longs[:3 * b // 10])
        F = sum(1 for r in range(b) if r not in Dadv and L[r])
        say("   adversarial D after the parent (#D=%d): F=%d, p(b-#D)=%.1f: shortfall %.1f (such a parent must be in E)"
            % (len(Dadv), F, rate(a) * (b - len(Dadv)), rate(a) * (b - len(Dadv)) - F))
        # joint, informational: slow parent C = floor(B y), y = z^q, slow power 1/q, slope (1/q) y^(1/q - 1) = 1/a
        z = refs[1]; a = slope(q, z); y = pw(z, q); C = int(floor(Dm(B) * y))
        ys = [Dm(C) / B, Dm(C + 1) / B]
        assert ys[0] <= y <= ys[1]
        if not (Dm(B) / 8 <= C and C + 1 <= B):
            say("   joint: slow parent C=%d outside Row's range B/8 <= C (y = z^q = %.5f < 1/8): skipped" % (C, y))
            say("   max drift |speed-a| = %.3e (16/B = %.3e), max affine error = %.3e" % (maxdr, EPS, maxaf))
            continue
        hs = [slope(qi, t) for t in ys]
        sup = [supports(Unit(qi, Dm(b) * C + r)) for r in range(b)]
        S = sum(1 for r in range(b) if r in Dfix and sup[r])
        Sall = sum(sup)
        cu, cv = cuts[2]
        F = sum(1 for r in range(cu, cv) if r not in Dfix and L[r])
        say("   joint (informational): a=%.5f slow C=%d slope range [%.5f,%.5f] 1/a=%.5f; S(fixed D)=%d, all supporting=%d"
            " (p/a*b=%.1f); F(cut of width %d)=%d; F-S=%d vs 0.006b=%.1f"
            % (a, C, min(hs), max(hs), 1 / a, S, Sall, rate(a) / a * b, cv - cu, F, F - S, 0.006 * b))
        say("   max drift |speed-a| = %.3e (16/B = %.3e), max affine error = %.3e" % (maxdr, EPS, maxaf))
say("TOTALS", tot)
say("first instance of mutant M4 (accept with no shift, Long false):", inst0)
say("decisions within 1e-40 of a tie:", ties)
open("curves-%d-%d.out" % (b, B), "w").write("\n".join(out) + "\n")
print("\n".join(out[-6:]))
