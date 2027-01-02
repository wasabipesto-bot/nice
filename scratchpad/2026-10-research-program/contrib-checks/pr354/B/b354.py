"""Referee B, pull request 354: own exact checks (standard library only).
Sections: S1 geometry of the record's test; S2 cutoff identities (formulas, separated, split_test);
S3 level bands (bin, sandwich, consecutive); S4 the moving lemma and the two-cut count on actual phases
with certified fixed errors; S5 mutants that must fail; S6 the contributed controls redone; S7 thresholds.
Every decision at a cutoff is exact (integers / Fractions); phases enter only through exact integer
comparisons or through certified 10^-40 enclosures."""
from fractions import Fraction as Fr
import math, random, sys, time

MAXN = 6000  # size limit: no window longer than this is processed
random.seed(354)
out = []
def say(*a):
    s = " ".join(str(x) for x in a); out.append(s); print(s, flush=True)

def d(a): return Fr(3, 10) * (1 + 1 / a) + Fr(1, 100)
def L(a): return 1 - a * d(a)
def U(a): return 1 - a * (1 - d(a))
def p(a): return Fr(2, 5) + Fr(19, 50) * a
def fract(y): return y - math.floor(y)

# ---------------- S1: geometry -------------------------------------------------------------
def longest_fast(u, a):
    """full fast unit [0,1), slow coordinate u + a x, 0 < a <= 1: longest piece inside one slow unit"""
    if u + a <= 1: return Fr(1)
    c = (1 - u) / a
    return max(c, 1 - c)

def longest_slow(v, a):
    """full slow unit, fast range [v, v + 1/a), a <= 1: longest piece inside one fast unit (fast length)"""
    end = v + 1 / a; pieces = []; s = v
    while s < end:
        nxt = min(math.floor(s) + 1, end); pieces.append(nxt - s); s = nxt
    return max(pieces)

def s1():
    t0 = time.time(); cases = bad = bad_slow = bad_ineq = 0
    A = [Fr(2, 3) + Fr(k, 180) for k in range(61)]
    for a in A:
        dd = d(a)
        if not (Fr(1, 2) < a * dd <= dd < 1 and p(a) > Fr(13, 20) and L(a) < U(a)
                and p(a) == L(a) + 1 - U(a) and L(a) == Fr(7, 10) - Fr(31, 100) * a
                and U(a) == Fr(13, 10) - Fr(69, 100) * a and 2 * dd > 1 / a):
            bad_ineq += 1
        eps = Fr(1, 10**9)
        us = [Fr(j, 720) for j in range(720)] + [L(a), U(a), L(a) + eps, L(a) - eps, U(a) + eps, U(a) - eps, 1 - a]
        for u in us:
            cases += 1
            if (longest_fast(u, a) >= dd) != (u <= L(a) or u >= U(a)): bad += 1
        vs = [Fr(j, 720) for j in range(720)] + [1 - dd, 1 + dd - 1 / a, 1 - dd + eps, 1 + dd - 1 / a - eps]
        for v in vs:
            if (longest_slow(v, a) >= dd) != (v <= 1 - dd or v >= 1 + dd - 1 / a): bad_slow += 1
        # measure of the slow-order set
        assert (1 - dd) + (1 - (1 + dd - 1 / a)) == p(a) / a
    say(f"S1 geometry: {len(A)} slopes, {cases} fast-order phases (ties L, U and +-1e-9 included): "
        f"{bad} mismatches; slow-order (record's v-test, not in Lean): {bad_slow} mismatches; "
        f"record inequalities 1/2<ad<=d<1, p>13/20, L<U, p=L+1-U, 2d>1/a: {bad_ineq} failures; "
        f"min U-L = {min(U(a) - L(a) for a in A)} at a=1 ({time.time() - t0:.1f}s)")

# ---------------- S2: formulas, separated, split_test ----------------------------------------
def cut(c, t, y):
    f = fract(y)
    return 1 if (f < t or (c and f == t)) else 0

def accept(z, a, y):
    f = fract(y)
    return 1 if (f <= L(a) + z or U(a) - z <= f) else 0

def s2():
    t0 = time.time(); n = bad_sep = bad_split = 0; gap = None
    A = [Fr(2, 3) + Fr(k, 900) for k in range(301)]
    Z = [Fr(m, 100) - Fr(1, 10) for m in range(21)]
    for a in A:
        for z in Z:
            l, r = L(a) + z, U(a) - z
            if not (0 <= l < r <= 1): bad_sep += 1
            g = r - l; gap = g if gap is None or g < gap else gap
            for y0 in (Fr(0), l, r, (l + r) / 2, l - Fr(1, 10**12), r - Fr(1, 10**12), l + Fr(1, 10**12),
                       Fr(999, 1000), (1 + r) / 2):
                for shift in (-3, 0, 7):
                    y = y0 + shift; n += 1
                    lhs = accept(z, a, y) - (p(a) + 2 * z)
                    rhs = (cut(True, l, y) - l) - (cut(False, r, y) - r)
                    if lhs != rhs: bad_split += 1
    say(f"S2 cutoffs: {len(A)}x{len(Z)} (a,z) pairs incl. a=2/3,1 and z=+-1/10: separated fails {bad_sep}; "
        f"minimal gap (U-z)-(L+z) = {gap} (at a=1, z=1/10); split_test identity on {n} points "
        f"(ties y=L+z, y=U-z, integer shifts): {bad_split} failures ({time.time() - t0:.1f}s)")

# ---------------- S3: bands --------------------------------------------------------------------
def binK(K, y): return math.floor(y * K)

def fibers_consecutive(theta, K):
    for k in range(K + 1):
        idx = [i for i, t in enumerate(theta) if binK(K, t) == k]
        if idx and idx[-1] - idx[0] + 1 != len(idx): return False
    return True

def rand_monotone(n, vals, inc=True):
    s = sorted(random.choice(vals) for _ in range(n))
    return s if inc else s[::-1]

def s3():
    t0 = time.time(); seqs = bad_cons = bad_sand = 0; nonmono_fail = 0
    for K in (1, 2, 3, 7, 10, 25):
        vals = [Fr(j, K) for j in range(K + 1)] + [Fr(j, 7 * K) for j in range(7 * K + 1)] + [Fr(0), Fr(1)]
        for trial in range(300):
            n = random.randint(0, 40)
            for inc in (True, False):
                th = rand_monotone(n, vals, inc); seqs += 1
                if not fibers_consecutive(th, K): bad_cons += 1
                for t in th:
                    k = binK(K, t)
                    if not (0 <= k <= K and Fr(k, K) <= t <= min(Fr(1), Fr(k + 1, K))): bad_sand += 1
            th = [random.choice(vals) for _ in range(random.randint(3, 40))]
            if not fibers_consecutive(th, K): nonmono_fail += 1
    say(f"S3 bands: {seqs} monotone sequences (both directions, plateaus, values at k/K, 0, 1), K in 1,2,3,7,10,25: "
        f"consecutive fails {bad_cons}, sandwich fails {bad_sand}; unordered controls: {nonmono_fail}/1800 "
        f"have a non-consecutive fiber ({time.time() - t0:.1f}s)")

# ---------------- S4: phases, certified fixed error, moving and two cuts ----------------------
def icbrt_big(N):
    if N < 2: return N
    x = 1 << ((N.bit_length() + 2) // 3)
    while True:
        y = (2 * x + N // (x * x)) // 3
        if y >= x: break
        x = y
    while x ** 3 > N: x -= 1
    while (x + 1) ** 3 <= N: x += 1
    return x

class Phase:
    """phase of y = b((k)/b)^q, integers k, b > 0; exact comparisons of fract(y) with rationals"""
    def __init__(s, q, k, b):
        s.q, s.k, s.b = q, k, b
        s.exact = None                              # exact fract(y) when y is rational
        if q == Fr(3, 2):
            s.m = math.isqrt(k**3 // b)             # floor(y), y^2 = k^3/b
            s.h = math.isqrt(k**3 * 10**240 // b)   # floor(10^120 y)
            r = Fr(k**3, b); sn, sd = math.isqrt(r.numerator), math.isqrt(r.denominator)
            if sn * sn == r.numerator and sd * sd == r.denominator: s.exact = Fr(sn, sd) - s.m
        else:
            s.m = icbrt_big(b * k * k)              # y^3 = b k^2
            s.h = icbrt_big(b * k * k * 10**360)
            if s.m**3 == b * k * k: s.exact = Fr(0)
        s.F120 = s.h - s.m * 10**120                # 10^120 fract(y) in [F120, F120 + 1)
        s.F = s.F120 // 10**80                      # 10^40 fract(y) in [F, F + 1)
        s.zero = s.exact == 0
    def le(s, t):  # fract(y) <= t exactly, t rational in [0,1]
        r = s.m + Fr(t)
        if s.q == Fr(3, 2): return Fr(s.k**3, s.b) <= r * r
        return s.b * s.k * s.k <= r**3
    def lt(s, t):
        r = s.m + Fr(t)
        if s.q == Fr(3, 2): return Fr(s.k**3, s.b) < r * r
        return s.b * s.k * s.k < r**3
    def cut(s, c, t): return 1 if (s.le(t) if c else s.lt(t)) else 0
    def accept(s, z, a): return 1 if (s.le(L(a) + z) or not s.lt(U(a) - z)) else 0

S = 10**40
def fixed_error2(ph):
    """certified enclosure [lo, hi] of E = sup over t in [0,1], both conventions, all index intervals,
    of |sum(cut - t)|.  Between consecutive phase values every interval sum is affine in t, so the sup is
    attained as a limit at t = 0, 1 or a phase value (inclusive from the right, strict from the left).
    Exact ties occur only between rational phases and are decided exactly; irrational phases are ordered
    by 10^-120 enclosures, which must be separated."""
    n = len(ph)
    order = sorted(range(n), key=lambda i: (ph[i].F120 if ph[i].exact is None else math.floor(ph[i].exact * 10**120)))
    G = [0] * n; g = 0; ties = 0
    for pos in range(n):
        i = order[pos]
        if pos:
            j = order[pos - 1]; a_, b_ = ph[j], ph[i]
            if a_.exact is not None and b_.exact is not None:
                assert a_.exact <= b_.exact
                if a_.exact < b_.exact: g += 1
                else: ties += 1
            else:
                va = a_.F120 if a_.exact is None else math.floor(a_.exact * 10**120)
                vb = b_.F120 if b_.exact is None else math.floor(b_.exact * 10**120)
                assert vb - va >= 2, "irrational phases not separated at 1e-120"
                g += 1
        G[i] = g
    # representatives per group, with 10^-40 enclosures
    rep = {}
    for i in range(n):
        x = ph[i]
        if x.exact is not None: tl, tu = math.floor(x.exact * S), math.ceil(x.exact * S)
        else: tl, tu = x.F, x.F + 1
        rep[G[i]] = (tl, tu)
    lo_best = hi_best = 0
    cands = [(0, 0, 'zero'), (S, S, 'one')] + [(rep[k][0], rep[k][1], k) for k in sorted(rep)]
    for (tl, tu, j) in cands:
        for c in (False, True):
            C = 0; mx_u = mn_u = mx_l = mn_l = 0
            for v in range(1, n + 1):
                i = v - 1
                if j == 'zero': cv = 1 if (c and ph[i].zero) else 0
                elif j == 'one': cv = 1
                else: cv = 1 if (G[i] < j or (c and G[i] == j)) else 0
                C += cv
                up = C * S - v * tl
                lw = C * S - v * tu
                if up > mx_u: mx_u = up
                if lw < mn_l: mn_l = lw
                if lw > mx_l: mx_l = lw
                if up < mn_u: mn_u = up
            hi_best = max(hi_best, mx_u - mn_l); lo_best = max(lo_best, mx_l - mn_u)
    fixed_error2.ties = ties
    return Fr(lo_best, S), Fr(hi_best, S)

def moving_err(ph, theta, c):
    return sum(x.cut(c, t) for x, t in zip(ph, theta)) - sum(theta)

def band_errs(ph, theta, c, K):
    res = []
    for k in range(K + 1):
        idx = [i for i, t in enumerate(theta) if binK(K, t) == k]
        if idx: res.append((k, len(idx), abs(sum(ph[i].cut(c, theta[i]) - theta[i] for i in idx))))
    return res

def rat_down(xf, den=10**12): return Fr(math.floor(xf * den), den)

def slopes_actual(q, A, b, n):
    """monotone rational slopes in [2/3,1] close to q((A+i)/b)^(q-1) (rounded down, clamped)"""
    s = []
    for i in range(n):
        v = float(q) * ((A + i) / b) ** (float(q) - 1)
        s.append(min(Fr(1), max(Fr(2, 3), rat_down(v))))
    # enforce exact monotonicity after rounding
    inc = q == Fr(3, 2)
    for i in range(1, n):
        if inc and s[i] < s[i - 1]: s[i] = s[i - 1]
        if not inc and s[i] > s[i - 1]: s[i] = s[i - 1]
    return s

def s4():
    t0 = time.time()
    checks = fails = band_checks = band_fails = 0
    worst_ratio = Fr(0); truth = []
    setups = []
    for b in (500, 2000, 4000):
        setups.append((Fr(3, 2), -(-b // 4), b, (4 * b) // 9 - (-(-b // 4)) + 1))   # left piece a in [3/4,1]
        setups.append((Fr(2, 3), -(-8 * b // 27), b, b - (-(-8 * b // 27)) + 1))     # right piece a in [2/3,1]
    for b in (729, 2000):
        setups.append((Fr(3, 2), -(-b // 8), b, b - (-(-b // 8)) + 1))    # whole window (slopes free)
        setups.append((Fr(2, 3), -(-b // 8), b, b - (-(-b // 8)) + 1))
    for (q, A, b, n) in setups:
        n = min(n, MAXN)
        ph = [Phase(q, A + i, b) for i in range(n)]
        Elo, Ehi = fixed_error2(ph)
        seqs = []
        if n and A + n - 1 <= b and 8 * A >= b:
            if (q == Fr(3, 2) and 81 * A >= 16 * b and 9 * (A + n - 1) <= 4 * b) or (q == Fr(2, 3) and 27 * A >= 8 * b):
                seqs.append(("actual", slopes_actual(q, A, b, n)))
        vals = [Fr(2, 3) + Fr(j, 300) for j in range(101)]
        for r_ in range(6):
            seqs.append((f"rand{r_}", rand_monotone(n, vals, r_ % 2 == 0)))
        seqs.append(("const2/3", [Fr(2, 3)] * n)); seqs.append(("const1", [Fr(1)] * n))
        # a step sequence whose cutoffs L(a)+z sit exactly on k/K
        for K in (1, 4, 10, 30):
            for z in (Fr(-1, 10), Fr(0), Fr(1, 10)):
                for (name, a_seq) in seqs + [("fiberedge", sorted(
                        [min(Fr(1), max(Fr(2, 3), (Fr(7, 10) + z - Fr(random.randint(3, 6) * K // 10 + random.randint(0, 1), K)) * Fr(100, 31)))
                         for _ in range(n)]))]:
                    thl = [L(a) + z for a in a_seq]; thr = [U(a) - z for a in a_seq]
                    bound_lo = (K + 1) * Elo + Fr(n, K)
                    for (th, c) in ((thl, True), (thr, False), (thl, False), (thr, True)):
                        e = abs(moving_err(ph, th, c)); checks += 1
                        if e > bound_lo: fails += 1
                        for (k, nk, be) in band_errs(ph, th, c, K):
                            band_checks += 1
                            if be > Elo + Fr(nk, K): band_fails += 1
                    acc = sum(x.accept(z, a) for x, a in zip(ph, a_seq)); ratesum = sum(p(a) + 2 * z for a in a_seq)
                    e2 = abs(acc - ratesum); checks += 1
                    if e2 > 2 * bound_lo: fails += 1
                    worst_ratio = max(worst_ratio, e2 / (2 * bound_lo))
                    if z == 0 and K == 1 and name in ("actual", "const1"):
                        truth.append((str(q), A, b, n, name, float(e2), float(e2) / math.sqrt(b)))
        say(f"S4 q={q} A={A} b={b} n={n}: E certified in [{float(Elo):.6f}, {float(Ehi):.6f}] "
            f"(width {float(Ehi - Elo):.1e}); exact ties {fixed_error2.ties}; rational phases {sum(1 for x in ph if x.exact is not None)}; E/sqrt(b) = {float(Elo) / math.sqrt(b):.3f}")
    say(f"S4 totals: {checks} moving / two-cut inequalities (K in 1,4,10,30; z in -1/10,0,1/10; both conventions "
        f"on each cut; actual, random monotone both directions, constant 2/3 and 1, cutoffs on k/K): {fails} failures; "
        f"{band_checks} band_error instances: {band_fails} failures; largest two-cut error / bound = {float(worst_ratio):.4f}")
    for t in truth:
        say(f"S4 truth (z=0): q={t[0]} A={t[1]} b={t[2]} n={t[3]} slopes={t[4]}: |count - sum p| = {t[5]:.4f} = {t[6]:.3f} sqrt(b)")
    say(f"S4 time {time.time() - t0:.1f}s")

# ---------------- S5: mutants --------------------------------------------------------------
class RatPt:
    def __init__(s, v): s.v = Fr(v)
    def cut(s, c, t): return 1 if (s.v < t or (c and s.v == t)) else 0
    def accept(s, z, a): return 1 if (s.v <= L(a) + z or U(a) - z <= s.v) else 0

def fixed_rat(pts):
    best = Fr(0)
    for t in {Fr(0), Fr(1), *pts}:
        for c in (False, True):
            P = mx = mn = Fr(0)
            for x in pts:
                P += (1 if (x < t or (c and x == t)) else 0) - t
                mx = max(mx, P); mn = min(mn, P)
            best = max(best, mx - mn)
    return best

def s5():
    t0 = time.time()
    # M1: drop monotonicity (low-discrepancy synthetic points, theta_i = x_i)
    m, n = 987, 987
    pts = [Fr((i * 610) % m, m) for i in range(n)]
    E = fixed_rat(pts); worst = None
    for K in (1, 2, 4, 8, 16, 32):
        e = sum(1 for x in pts) - sum(pts)  # inclusive cut at theta=x is always 1
        bound = (K + 1) * E + Fr(n, K)
        worst = (K, e, bound) if worst is None or bound < worst[2] else worst
    say(f"M1 (Trend dropped, theta_i = x_i, x_i = 610 i mod 987 / 987): E = {E} = {float(E):.3f}; error {worst[1]} "
        f"> best bound (K+1)E+n/K = {float(worst[2]):.2f} at K={worst[0]}: FAILS exactly")
    # M1b: nonmonotone adversarial slopes on actual phases, end statement's structural bound 2((K+1)E+n/K)
    q, b = Fr(3, 2), 5000; A = -(-b // 8); n = min(MAXN, b - A + 1)
    ph = [Phase(q, A + i, b) for i in range(n)]
    Elo, Ehi = fixed_error2(ph)
    adv = []
    for x in ph:
        in23, in1 = x.accept(0, Fr(2, 3)), x.accept(0, Fr(1))
        adv.append(Fr(2, 3) if (in23 or not in1) else Fr(1))
    err = sum(x.accept(0, a) for x, a in zip(ph, adv)) - sum(p(a) for a in adv)
    bestK = min(range(1, 200), key=lambda K: 2 * ((K + 1) * Ehi + Fr(n, K)))
    bnd = 2 * ((bestK + 1) * Ehi + Fr(n, bestK))
    say(f"M1b (nonmonotone slopes chosen per phase, actual phases q=3/2 b={b} A={A} n={n}): two-cut error {float(err):.2f}"
        f" vs best structural bound {float(bnd):.2f} (K={bestK}): {'FAILS' if err > bnd else 'not decided at this size'}")
    # M2 / M5: tightened constants in moving and two_cuts, exhaustive small search on rational points
    vals = [Fr(j, 6) for j in range(7)]
    found = {"KE+n/K": None, "(K+1)E+n/(2K)": None, "(K+1)E/2+n/K": None}
    tried = 0
    for trial in range(40000):
        nn = random.randint(1, 7); K = random.randint(1, 4)
        pts = [random.choice(vals[:-1]) for _ in range(nn)]
        th = rand_monotone(nn, vals, random.random() < .5)
        c = random.random() < .5
        E = fixed_rat(pts); tried += 1
        e = abs(sum(RatPt(x).cut(c, t) for x, t in zip(pts, th)) - sum(th))
        assert e <= (K + 1) * E + Fr(nn, K)
        for name, bd in (("KE+n/K", K * E + Fr(nn, K)), ("(K+1)E+n/(2K)", (K + 1) * E + Fr(nn, 2 * K)),
                         ("(K+1)E/2+n/K", (K + 1) * E / 2 + Fr(nn, K))):
            if e > bd and found[name] is None:
                found[name] = (pts, th, c, K, E, e, bd)
    for name, v in found.items():
        if v is None: say(f"M2 moving with {name}: no failure in {tried} random small cases (not decided)")
        else:
            pts, th, c, K, E, e, bd = v
            say(f"M2 moving with {name}: FAILS exactly: x={[str(x) for x in pts]} theta={[str(t) for t in th]} "
                f"{'inclusive' if c else 'strict'} K={K} E={E}: error {e} > {bd}")
    # M5: two_cuts with factor 1 instead of 2
    Avals = [Fr(2, 3), Fr(3, 4), Fr(5, 6), Fr(9, 10), Fr(1)]
    found5 = None; tried5 = 0
    for trial in range(20000):
        nn = random.randint(1, 8); K = random.randint(1, 4); z = random.choice([Fr(-1, 10), Fr(0), Fr(1, 10)])
        a_seq = rand_monotone(nn, Avals, random.random() < .5)
        cand = sorted({L(a) + z for a in Avals} | {U(a) - z for a in Avals} | {Fr(0), Fr(1, 2), Fr(9, 10)})
        cand = [x for x in cand if 0 <= x < 1]
        pts = [random.choice(cand) for _ in range(nn)]
        E = fixed_rat(pts); tried5 += 1
        e = abs(sum(RatPt(x).accept(z, a) for x, a in zip(pts, a_seq)) - sum(p(a) + 2 * z for a in a_seq))
        assert e <= 2 * ((K + 1) * E + Fr(nn, K))
        if e > (K + 1) * E + Fr(nn, K):
            found5 = (pts, a_seq, z, K, E, e); break
    if found5:
        pts, a_seq, z, K, E, e = found5
        say(f"M5 two_cuts with factor 1: FAILS exactly: x={[str(x) for x in pts]} a={[str(a) for a in a_seq]} z={z} K={K} "
            f"E={E}: error {e} > {(K + 1) * E + Fr(len(pts), K)}")
    else: say(f"M5 two_cuts with factor 1: no failure in {tried5} cases (not decided)")
    # M3: |z| <= 3/25
    a, z = Fr(1), Fr(3, 25)
    l, r = L(a) + z, U(a) - z
    y = (l + r) / 2
    lhs = accept(z, a, y) - (p(a) + 2 * z); rhs = (cut(True, l, y) - l) - (cut(False, r, y) - r)
    say(f"M3 |z|<=3/25: at a=1, z=3/25: L+z={l} > U-z={r} (separated fails); split_test at y={y}: {lhs} != {rhs}: FAILS exactly")
    # M4: slope range widened
    a1 = Fr(2, 5); a2 = Fr(8, 5)
    say(f"M4 slopes in [2/5,1]: U(2/5) = {U(a1)} > 1 (separated third clause fails at z=0); "
        f"slopes in [2/3,8/5]: L(8/5)={L(a2)} > U(8/5)={U(a2)} (tests overlap): FAILS exactly")
    # M6: sandwich with half width
    K = 4; t = Fr(19, 20); k = binK(K, t)
    say(f"M6 sandwich upper end k/K+1/(2K): t={t}, K={K}, bin={k}: {t} > {Fr(k, K) + Fr(1, 2 * K)}: FAILS exactly")
    # M7: consecutive without Trend
    th = [Fr(1, 10), Fr(9, 10), Fr(1, 10)]
    say(f"M7 consecutive without Trend: theta={[str(x) for x in th]}, K=2: fiber 0 = indices 0 and 2, not consecutive: "
        f"{'FAILS exactly' if not fibers_consecutive(th, 2) else 'holds'}")
    # R1: convention swap on the left cut (strict) -- the end bound is kept
    viol = 0
    for trial in range(5000):
        nn = random.randint(1, 8); K = random.randint(1, 4); z = random.choice([Fr(-1, 10), Fr(0), Fr(1, 10)])
        a_seq = rand_monotone(nn, Avals, random.random() < .5)
        cand = sorted({L(a) + z for a in Avals} | {U(a) - z for a in Avals} | {Fr(0)})
        pts = [random.choice([x for x in cand if 0 <= x < 1]) for _ in range(nn)]
        E = fixed_rat(pts)
        acc = sum(1 if (x < L(a) + z or U(a) - z <= x) else 0 for x, a in zip(pts, a_seq))
        if abs(acc - sum(p(a) + 2 * z for a in a_seq)) > 2 * ((K + 1) * E + Fr(nn, K)): viol += 1
    say(f"R1 left cut strict instead of weak: {viol} violations of 2((K+1)E+n/K) in 5000 tie-heavy cases: ROOM (both conventions are in Fixed)")
    # R2: Fixed with one convention only: sup over t is the same for both conventions
    diff = 0
    for trial in range(3000):
        pts = [random.choice(vals[:-1]) for _ in range(random.randint(1, 7))]
        def fx(cc):
            best = Fr(0)
            for t in {Fr(0), Fr(1), *pts, *[(x + Fr(1, 10**6)) for x in pts], *[(x - Fr(1, 10**6)) for x in pts]}:
                if not (0 <= t <= 1): continue
                P = mx = mn = Fr(0)
                for x in pts:
                    P += (1 if (x < t or (cc and x == t)) else 0) - t; mx = max(mx, P); mn = min(mn, P)
                best = max(best, mx - mn)
            return best
        if abs(fx(True) - fx(False)) > Fr(10, 10**6): diff += 1
    say(f"R2 Fixed for one convention only: the two suprema differ by more than 1e-5 in {diff}/3000 cases: ROOM "
        f"(the sup over t of either convention is a limit of the other)")
    say(f"S5 time {time.time() - t0:.1f}s")

# ---------------- S6: the contributed controls, own code ---------------------------------------
def s6():
    t0 = time.time(); count = 0; bad = 0
    from itertools import combinations_with_replacement as cwr
    for n in range(7):
        pts = [Fr((3 * i + 1) % 4, 4) for i in range(n)]
        E = fixed_rat(pts)
        for ts in cwr([Fr(j, 4) for j in range(5)], n):
            for K in (1, 3, 8):
                for th in (list(ts), list(ts)[::-1]):
                    count += 1
                    if not fibers_consecutive(th, K): bad += 1
                    for c in (False, True):
                        e = abs(sum(RatPt(x).cut(c, t) for x, t in zip(pts, th)) - sum(th))
                        if e > (K + 1) * E + Fr(n, K): bad += 1
    say(f"S6 meshes: {count} (n<=6, cutoffs from quarters, K in 1,3,8, both orders; both conventions each): {bad} failures")
    cases = 0
    for a in (Fr(2, 3), Fr(7, 10), Fr(5, 6), Fr(1)):
        for z in (Fr(-1, 10), Fr(0), Fr(1, 10)):
            l, r = L(a) + z, U(a) - z
            assert 0 < l < r < 1 and 1 + l - r == p(a) + 2 * z
            for y in (Fr(0), l, (l + r) / 2, r, (1 + r) / 2):
                assert accept(z, a, y) == 1 + cut(True, l, y) - cut(False, r, y); cases += 1
    say(f"S6 two-cut cases: {cases}, all identities hold")
    pts = [Fr((25 * i) % 64, 64) for i in range(1024)]
    E = fixed_rat(pts); K = 8
    say(f"S6 negative control: E = {E}, bound (K+1)E+n/K = {(K + 1) * E + Fr(1024, K)}, inclusive moving error "
        f"{1024 - sum(pts)} ({time.time() - t0:.1f}s)")

# ---------------- S7: thresholds --------------------------------------------------------------
def s7():
    say("S7 b0(K) = (700 K^8)^2: " + ", ".join(f"K={K}: {(700 * K**8)**2:.3e}" for K in (1, 2, 51, 74, 88)))
    # content: 50b/K < trivial bound at the longest window n = floor(7b/8)+1 ~ 7b/8
    for name, frac in (("some slope sequence (trivial 0.78 n)", Fr(39, 50)), ("every slope sequence (trivial 0.6533 n)", Fr(49, 75))):
        K = 1
        while not 50 < K * frac * Fr(7, 8): K += 1
        say(f"S7 unshifted says more than the trivial bound for {name} only from K={K}, b >= {(700 * K**8)**2:.4e}")
    K = 1
    while not 50 < K * Fr(98, 100) * Fr(7, 8): K += 1
    say(f"S7 first_count (z=1/10, a=1, trivial 0.98 n): content only from K={K}, b >= {(700 * K**8)**2:.4e}")
    say("S7 largest K at b: K = floor((b/490000)^(1/16)); 50b/K / b at b=1e40: "
        f"{50 / math.floor((1e40 / 490000) ** (1 / 16)):.3f}, at b=1e60: {50 / math.floor((1e60 / 490000) ** (1 / 16)):.4f}")
    # 50 from 2(2K*12b/K^2 + b/K)
    K = Fr(7); b = Fr(10)
    assert 2 * (2 * K * (12 * b / K**2) + b / K) == 50 * b / K
    say("S7 constant: 2((K+1)E + n/K) <= 2(2K*12b/K^2 + b/K) = 50b/K (exact identity checked); "
        "with K+1 kept: 2(K+1)12b/K^2 + 2b/K = (26K+24)b/K^2, i.e. 50b/K at K=1, tends to 26b/K")

if __name__ == "__main__":
    which = sys.argv[1:] or ["s1", "s2", "s3", "s6", "s7", "s5", "s4"]
    for w in which: globals()[w]()
