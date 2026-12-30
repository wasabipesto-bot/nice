#!/usr/bin/env python3
# Referee B, pull request 276: own checks, written from the recorded text (TRANSFER.md §2.1, §2.3)
# and from the statements as the assignment quotes them. Standard library only.
# Hypotheses, partitions, counts and bounds: exact rationals (Fraction).
# Sums: Decimal at 80 significant digits; phases reduced mod 1 EXACTLY (rational), then cos/sin of
# 2*pi*y, |y| <= 1/2, by Taylor series truncated below 1e-85; pi by Machin to 1e-85.
# Error per term < 1e-70 in each coordinate; for n <= 300 terms the error of |S| is < 1e-66.
# A comparison is reported "confirmed" only with margin > 1e-40.
import sys, random
from fractions import Fraction as Fr
from decimal import Decimal as D, getcontext
getcontext().prec = 80
NMAX = 300          # size limit: number of terms per sum
CASEMAX = 40000     # size limit: number of cases per section
TRIALS = int(sys.argv[1]) if len(sys.argv) > 1 else 1500
EPS = D(10) ** -85
TOL = D(10) ** -40

def _atan_inv(x):
    x = D(x); x2 = x * x; term = 1 / x; s = term; k = 1; sign = -1
    while True:
        term = term / x2; t = term / (2 * k + 1)
        if t < EPS: break
        s += sign * t; sign = -sign; k += 1
    return s
PI = 16 * _atan_inv(5) - 4 * _atan_inv(239)

def cos_sin(theta):
    # Taylor for cos and sin of a Decimal |theta| <= pi
    c = D(0); s = D(0); term = D(1); k = 0
    while True:
        if k % 4 == 0: c += term
        elif k % 4 == 1: s += term
        elif k % 4 == 2: c -= term
        else: s -= term
        k += 1
        term = term * theta / k
        if abs(term) < EPS and k > 2: break
    return c, s

def wave(x):
    # e(x) = exp(2 pi i x) for a rational x; exact reduction: y = x - round(x), q = round(4y),
    # e(y) = i^q * e(y - q/4) with |y - q/4| <= 1/8, so |theta| <= pi/4 in the series
    x = Fr(x)
    y = x - round(x)
    q = round(4 * y); z = y - Fr(q, 4)
    th = 2 * PI * D(z.numerator) / D(z.denominator)
    c, s = cos_sin(th)
    for _ in range(q % 4):
        c, s = -s, c
    return c, s

def wsum(phases):
    assert len(phases) <= NMAX
    re = D(0); im = D(0)
    for f in phases:
        c, s = wave(f); re += c; im += s
    return re, im

def wsum_w(ws, idx):
    re = D(0); im = D(0)
    for j in idx:
        re += ws[j][0]; im += ws[j][1]
    return re, im

def absval(z):
    return (z[0] * z[0] + z[1] * z[1]).sqrt()

def dec(q):
    q = Fr(q); return D(q.numerator) / D(q.denominator)

def floor_fr(x):
    return x.numerator // x.denominator

def qcot(x):  # q(x) = cos(pi x)/sin(pi x)
    c, s = cos_sin(PI * dec(x)); return c / s

out = []
def say(*a):
    line = " ".join(str(x) for x in a); out.append(line); print(line, flush=True)

# ---------------------------------------------------------------- section 1: `discrete`
def gaps_ok(d, mu):
    g = [d[j + 1] - d[j] for j in range(len(d) - 1)]
    return all(x >= mu for x in g) or all(-x >= mu for x in g)

def partition(d, delta, strict=True):
    # charge j < m to a = floor(d_j); low [a, a+delta), mid [a+delta, a+1-delta], high (a+1-delta, a+1)
    pieces = {}
    member = [0] * len(d)
    for j, x in enumerate(d):
        a = floor_fr(x)
        lo = (x < a + delta) if strict else (x <= a + delta)
        hi = (x > a + 1 - delta) if strict else (x >= a + 1 - delta)
        mid = (a + delta <= x <= a + 1 - delta)
        for name, flag in (("low", lo), ("mid", mid), ("high", hi)):
            if flag:
                pieces.setdefault((a, name), []).append(j); member[j] += 1
    return pieces, member

stats = {"cases": 0, "boundary_hits": 0, "half_hits": 0, "empty_fibre_jumps": 0, "neg_incr": 0,
         "both_dirs": set(), "n_seen": set()}
worst = {}
def note(key, ratio, where):
    if key not in worst or ratio > worst[key][0]:
        worst[key] = (ratio, where)
minmargin = {}
def margin(key, m, where):
    if key not in minmargin or m < minmargin[key][0]:
        minmargin[key] = (m, where)

FAIL = []
def check_discrete(f0, d, delta, tag):
    mu = delta * delta
    m = len(d); f = [Fr(f0)]
    for x in d: f.append(f[-1] + x)
    n = len(f)
    assert n <= NMAX
    stats["cases"] += 1; stats["n_seen"].add(n)
    assert gaps_ok(d, mu), tag
    V = (max(d) - min(d)) if d else Fr(0)
    if len(d) >= 2: stats["both_dirs"].add(1 if d[1] > d[0] else -1)
    if any(x < 0 for x in d): stats["neg_incr"] += 1
    # partition, exactly
    pieces, member = partition(d, delta)
    if any(c != 1 for c in member): FAIL.append(("coverage", tag))
    for j, x in enumerate(d):
        a = floor_fr(x)
        if x == a + delta or x == a + 1 - delta: stats["boundary_hits"] += 1
        if delta == Fr(1, 2) and x == a + Fr(1, 2): stats["half_hits"] += 1
    floors = sorted({floor_fr(x) for x in d})
    if floors and floors[-1] - floors[0] + 1 > len(floors): stats["empty_fibre_jumps"] += 1
    if len(floors) > V + 2: FAIL.append(("floors", tag))
    for (a, name), js in pieces.items():
        if name in ("low", "high"):
            if len(js) > 1 + delta / mu: FAIL.append(("narrow", tag, a, name, len(js)))
        else:
            if js != list(range(js[0], js[-1] + 1)): FAIL.append(("mid not a run", tag))
            run = js
            # first_difference hypotheses on the TERMS l..r: differences d_l..d_{r-1}
            diffs = [d[j] for j in run[:-1]]
            if not all(a + delta <= x <= a + 1 - delta for x in diffs): FAIL.append(("strip", tag))
            if not (all(diffs[i] <= diffs[i + 1] for i in range(len(diffs) - 1)) or
                    all(diffs[i] >= diffs[i + 1] for i in range(len(diffs) - 1))): FAIL.append(("mono", tag))
    # sums
    ws = [wave(x) for x in f]
    S = wsum_w(ws, range(n)); aS = absval(S)
    tot = [D(0), D(0)]
    for a in floors:
        fib = [D(0), D(0)]
        for name in ("low", "mid", "high"):
            js = pieces.get((a, name), [])
            z = wsum_w(ws, js)
            fib[0] += z[0]; fib[1] += z[1]
            if name == "mid" and js:
                am = absval(z); qb = qcot(delta / 2)
                if am > qb + TOL: FAIL.append(("mid > q(delta/2)", tag, a))
                note("mid*delta", am * dec(delta), tag)
                margin("mid vs q(delta/2)", qb - am, tag)
        af = absval(fib)
        if af > dec(4 / delta) + TOL: FAIL.append(("band", tag, a))
        note("fibre*delta", af * dec(delta), tag)
        tot[0] += fib[0]; tot[1] += fib[1]
    if n > 0:
        c, s = ws[-1]; tot[0] += c; tot[1] += s
    if abs(tot[0] - S[0]) > TOL or abs(tot[1] - S[1]) > TOL: FAIL.append(("reassembly", tag))
    bound = 1 + (V + 2) * 4 / delta
    if aS > dec(bound) - TOL: FAIL.append(("discrete", tag, str(aS)[:12], str(dec(bound))[:12]))
    margin("discrete", dec(bound) - aS, (tag, n))
    note("|S|/bound", aS / dec(bound), (tag, n))
    if aS > n + TOL: FAIL.append(("simple", tag))
    # mutants (bounds that should be weaker statements' failures)
    mut = {"M1 3/delta a band": 1 + (V + 2) * 3 / delta,
           "M2 V+1 floors": 1 + (V + 1) * 4 / delta,
           "M3 last term uncharged": (V + 2) * 4 / delta}
    for k, b in mut.items():
        note("ratio " + k, aS / dec(b), (tag, n))
    # mutant partition: non-strict outer pieces
    _, mem2 = partition(d, delta, strict=False)
    if any(c != 1 for c in mem2): stats.setdefault("M6 double counted cases", 0); stats["M6 double counted cases"] += 1
    return aS

random.seed(276)
DELTAS = [Fr(1, 2), Fr(1, 3), Fr(2, 5), Fr(1, 4), Fr(1, 5), Fr(2, 7), Fr(1, 7), Fr(1, 10), Fr(3, 20), Fr(1, 16)]
say("## section 1: discrete")
# F0: n = 0, 1, 2, 3 explicitly
for delta in DELTAS:
    mu = delta * delta
    S0 = wsum([]); assert absval(S0) == 0
    check_discrete(Fr(1, 3), [], delta, "n1")
    for d0 in (Fr(0), Fr(-5, 2), delta, 1 - delta, Fr(7)):
        check_discrete(Fr(0), [d0], delta, "n2")
        check_discrete(Fr(0), [d0, d0 + mu], delta, "n3up")
        check_discrete(Fr(0), [d0, d0 - mu], delta, "n3down")
# F1: arithmetic increments (gap exactly mu and larger), both directions, negative starts, boundary starts
for delta in DELTAS:
    mu = delta * delta
    for step in (mu, 3 * mu / 2, 2 * mu, 5 * mu, mu + Fr(1, 997)):
        for sgn in (1, -1):
            for d0 in (Fr(0), delta, -3 + delta, 1 - delta, Fr(-7, 3), Fr(5, 11), -40 + 1 - delta):
                for n in (4, 17, 60, 150, 300):
                    if n > NMAX: continue
                    d = [d0 + sgn * step * j for j in range(n - 1)]
                    for f0 in (Fr(0), Fr(1, 7)):
                        check_discrete(f0, d, delta, "arith")
# F2: random gaps >= mu, jumps over empty fibres, both directions
for delta in DELTAS:
    mu = delta * delta
    for trial in range(30):
        n = random.choice([5, 20, 80, 200, 300])
        sgn = random.choice([1, -1])
        big = random.choice([0, 1, 3])
        d = [Fr(random.randint(-500, 500), random.randint(1, 50))]
        for j in range(n - 2):
            g = mu + Fr(random.randint(0, 40), 40) * mu
            if big and random.random() < 0.1: g += Fr(random.randint(1, 7 * big), random.randint(1, 3))
            d.append(d[-1] + sgn * g)
        check_discrete(Fr(random.randint(0, 99), 100), d, delta, "random")
# F3: delta = 1/2 hits on a + 1/2 (gap 1/4 from a half-integer start)
for n in range(2, 120):
    for sgn in (1, -1):
        d = [Fr(1, 2) + sgn * Fr(1, 4) * j for j in range(n - 1)]
        check_discrete(Fr(0), d, Fr(1, 2), "half")
# F4: adversarial: near-integer runs on both sides of an integer, jumps chosen to realign the phase
def adversarial(delta, blocks, jumps_grid=40):
    mu = delta * delta
    d = []; f = [Fr(0)]
    k = 0
    while len(d) < NMAX - 2 and blocks > 0:
        x = k + 1 - delta + mu / 3 if not d else max(d[-1] + mu, k + 1 - delta + mu / 3)
        while x < k + 1 + delta and len(d) < NMAX - 2:
            d.append(x); f.append(f[-1] + x); x += mu
        blocks -= 1; k += 1
        # one jump term into the next block's approach, chosen on a grid to align phases
        lo = d[-1] + mu; hi = k + 1 - delta
        if hi <= lo or len(d) >= NMAX - 3: continue
        best = None
        for i in range(jumps_grid + 1):
            y = lo + (hi - lo) * Fr(i, jumps_grid)
            ph = f[-1] + y
            # alignment score: phase of new start against the first block's start (0)
            sc = abs(float((ph - round(ph))))
            if best is None or sc < best[0]: best = (sc, y)
        d.append(best[1]); f.append(f[-1] + best[1])
    return d
for delta in DELTAS:
    for blocks in (1, 2, 3, 5, 10, 40):
        d = adversarial(delta, blocks)
        if len(d) >= 1 and gaps_ok(d, delta * delta):
            check_discrete(Fr(0), d, delta, "adversarial")
say("cases", stats["cases"], "n seen", min(stats["n_seen"]), "to", max(stats["n_seen"]),
    "boundary hits", stats["boundary_hits"], "hits at delta=1/2", stats["half_hits"],
    "cases with jumps over empty fibres", stats["empty_fibre_jumps"], "cases with negative increments", stats["neg_incr"],
    "directions", sorted(stats["both_dirs"]))
say("M6 (non-strict outer pieces) double-counted a term in", stats.get("M6 double counted cases", 0), "cases")
# M4: drop mu <= 1/4: n = 2, d0 integer, mu > 64
for mu in (Fr(65), Fr(100), Fr(400)):
    z = absval(wsum([Fr(0), Fr(3)]))
    import math
    b = 1 + 8 / D(mu.numerator).sqrt() * D(mu.denominator).sqrt()
    say("M4 mu", mu, "n=2 d0=3: |S| =", str(z)[:6], "bound without mu<=1/4 =", str(b)[:8], "FAILS" if z > b else "holds")
# M5: direction changes: gaps alternate +mu, -mu
for delta in (Fr(1, 4), Fr(1, 10)):
    mu = delta * delta
    for n in (50, 300):
        d = [Fr(0) if j % 2 == 0 else mu for j in range(n - 1)]
        f = [Fr(0)]
        for x in d: f.append(f[-1] + x)
        z = absval(wsum(f)); V = mu; b = 1 + (V + 2) * 4 / delta
        say("M5 delta", delta, "n", n, "|S| =", str(z)[:8], "bound =", str(dec(b))[:8], "FAILS" if z > dec(b) else "holds")

# ---------------------------------------------------------------- section 2: second_derivative / variation
say("## section 2: second_derivative (quadratic and cubic phases)")
def sqrt_dec(q): return dec(q).sqrt()
def poly_check(coef, r, n, M, tag):
    # F(x) = sum coef[i] x^i (rationals), samples F(r + j), j < n
    def F(x): return sum(c * x ** i for i, c in enumerate(coef))
    def F2(x): return sum(i * (i - 1) * c * x ** (i - 2) for i, c in enumerate(coef) if i >= 2)
    def F1(x): return sum(i * c * x ** (i - 1) for i, c in enumerate(coef) if i >= 1)
    f = [F(r + j) for j in range(n)]
    m = max(n - 1, 0)
    lo, hi = F2(Fr(r)), F2(Fr(r) + m)   # F'' affine for cubic: extremes at the ends of the closed span
    if m == 0:
        mu = abs(F2(Fr(r))) if F2(Fr(r)) != 0 else Fr(1); C = Fr(1)
    else:
        if lo * hi <= 0: return None
        mu = min(abs(lo), abs(hi)); C = max(abs(lo), abs(hi)) / mu
    # exact second differences (the gap of `derivative_gaps`, constant one)
    d = [f[j + 1] - f[j] for j in range(n - 1)]
    if not gaps_ok(d, mu): FAIL.append(("derivative gaps", tag))
    if d and max(d) - min(d) > M * C * mu: FAIL.append(("diameter", tag))
    aS = absval(wsum(f))
    sm = sqrt_dec(mu)
    bound = 4 * dec(C) * dec(M) * sm + 9 / sm
    if aS > bound - TOL: FAIL.append(("second_derivative", tag, n, str(mu)))
    reg = "small" if mu <= Fr(1, 4) else "large"
    margin("second_derivative " + reg, bound - aS, (tag, n, str(mu), str(r)))
    note("second_derivative ratio " + reg, aS / bound, (tag, n, str(mu), str(r)))
    if reg == "small" and n >= 1:
        V = M * C * mu
        b2 = 1 + (dec(V) + 2) * 4 / sm
        if aS > b2 - TOL: FAIL.append(("variation", tag))
        if V <= 1:
            if aS > 13 / sm - TOL: FAIL.append(("small_span", tag))
    stats2[reg] = stats2.get(reg, 0) + 1
    return aS
stats2 = {}
alphas = [Fr(1, 4), Fr(1, 9), Fr(1, 100), Fr(1, 3), Fr(1, 50), Fr(2, 7), Fr(1, 4) + Fr(1, 1000), Fr(1, 2),
          Fr(1), Fr(2), Fr(7, 3), Fr(10), Fr(1, 1000)]
for al in alphas:
    for sg in (1, -1):
        for beta in (Fr(0), Fr(1, 2), Fr(-3, 7), Fr(5)):
            for L in (0, 3, -11):           # integer linear perturbation
                for r in (Fr(0), Fr(1, 3), Fr(-7, 2), Fr(1000) + Fr(1, 7)):   # change of origin
                    for n in (0, 1, 2, 3, 10, 57, 200, 300):
                        M = max(1, n - 1)
                        coef = [Fr(0), beta + L, sg * al / 2]
                        poly_check(coef, r, n, M, "quad")
                        if n == 57: poly_check(coef, r, n, M + 13, "quadM")
# resonant: alpha = 2, beta integer, r integer: all phases integer, |S| = n
for n in (1, 2, 10, 100, 300):
    z = poly_check([Fr(0), Fr(3), Fr(1)], Fr(0), n, max(1, n - 1), "resonant")
# alpha = 1/q^2 with derivative crossing integers at samples
for q in (2, 3, 5, 10):
    for n in (50, 300):
        poly_check([Fr(0), Fr(1, 2 * q * q), Fr(1, 2 * q * q)], Fr(0), n, max(1, n - 1), "gauss")
# cubic, C > 1, both signs of curvature
for c3 in (Fr(1, 6000), Fr(-1, 6000), Fr(1, 60000), Fr(1, 600)):
    for c2 in (Fr(1, 200), Fr(-1, 200), Fr(1, 20)):
        for r in (Fr(0), Fr(5, 3), Fr(-1, 2)):
            for n in (2, 20, 100, 300):
                poly_check([Fr(1, 9), Fr(1, 3), c2, c3], r, n, max(1, n - 1), "cubic")
say("second_derivative cases by regime", stats2)

# ---------------------------------------------------------------- section 3: grid_sum
say("## section 3: grid_sum")
stats3 = {"cases": 0, "skipped": 0, "tight_mu": 0, "tight_var": 0}
def grid_case(k, u, v, xi, R, N, n, w=None, tag="grid", mutant=False):
    t = [(k + j + xi) / N for j in range(n)]
    m = max(n - 1, 0)
    t0 = (k + xi) / N; t1 = (k + m + xi) / N
    b0 = 2 * u + 6 * v * t0; b1 = 2 * u + 6 * v * t1
    if m > 0:
        if b0 * b1 <= 0: return None
        B = min(abs(b0), abs(b1)); U = max(abs(b0), abs(b1))
    else:
        B = Fr(1); U = Fr(0)
    if w is None: w = Fr(m) / N
    h1 = R * B / N ** 2 <= Fr(1, 4); h2 = Fr(m) / N <= w; h3 = R / N * w * U <= 1
    if not mutant and not (h1 and h2 and h3):
        stats3["skipped"] += 1; return None
    f = [R * (u * x ** 2 + v * x ** 3) for x in t]
    aS = absval(wsum(f))
    S2 = aS * aS
    rhs2 = dec(169 * N ** 2 / (R * B))          # (13N/sqrt(RB))^2, exact rational
    bound = rhs2.sqrt()
    if mutant: return aS, bound
    stats3["cases"] += 1
    if R * B / N ** 2 == Fr(1, 4): stats3["tight_mu"] += 1
    if R / N * w * U == 1: stats3["tight_var"] += 1
    if S2 > rhs2 - TOL: FAIL.append(("grid_sum", tag, k, u, v, str(xi), str(R), str(N), n))
    margin("grid_sum", bound - aS, (tag, k, u, v, str(xi), str(R), str(N), n))
    note("grid_sum ratio", aS / bound, (tag, k, u, v, str(xi), str(R), str(N), n))
    return aS
for trial in range(TRIALS):
    if stats3["cases"] >= CASEMAX: break
    k = random.randint(-300, 300); u = random.randint(-40, 40); v = random.randint(-15, 15)
    xi = Fr(random.randint(-99, 99), random.randint(1, 37))
    N = Fr(random.randint(20, 4000), random.randint(1, 9))
    n = random.choice([0, 1, 2, 3, 15, 60, 150, 300])
    m = max(n - 1, 0)
    t0 = (k + xi) / N; t1 = (k + m + xi) / N
    b0 = 2 * u + 6 * v * t0; b1 = 2 * u + 6 * v * t1
    if m > 0 and b0 * b1 <= 0: continue
    B = min(abs(b0), abs(b1)) if m else Fr(1); U = max(abs(b0), abs(b1)) if m else Fr(1)
    if B == 0: continue
    w = Fr(m) / N if m else Fr(1)
    Rmax = min(N ** 2 / (4 * B), N / (w * U) if U > 0 else N ** 2 / (4 * B))
    for frac in (Fr(1), Fr(1, 2), Fr(1, 10)):   # frac = 1: one constraint attained with equality
        grid_case(k, u, v, xi, Rmax * frac, N, n, w)
# changes of origin: same t-points written with k and xi traded (k + xi fixed)
for (k, xi) in ((5, Fr(1, 3)), (4, Fr(4, 3)), (6, Fr(-2, 3)), (-1, Fr(19, 3))):
    grid_case(k, 3, 2, xi, Fr(50), Fr(1000, 3), 150, tag="origin")
say("grid cases", stats3)
# mutant G1: drop (R/N) w U <= 1 (keep R B / N^2 <= 1/4): look for |S| > 13 N / sqrt(RB)
g1 = None
for N in (Fr(400), Fr(2000), Fr(5000)):
    for u in (1, 3, 20):
        for v in (0, 1):
            for n in (100, 300):
                for scale in (2, 5, 20, 100):
                    k, xi = 0, Fr(0)
                    t0 = Fr(0); t1 = Fr(n - 1) / N
                    b0 = 2 * u; b1 = 2 * u + 6 * v * t1
                    B = min(abs(b0), abs(b1)); U = max(abs(b0), abs(b1)); w = Fr(n - 1) / N
                    R = min(N ** 2 / (4 * B), scale * N / (w * U))
                    res = grid_case(k, u, v, xi, R, N, n, w, mutant=True)
                    if res and (g1 is None or res[0] / res[1] > g1[0]):
                        g1 = (res[0] / res[1], N, u, v, n, scale, str(R)[:20], R / N * w * U)
say("G1 (variation hypothesis dropped): max |S|/(13N/sqrt(RB)) =", str(g1[0])[:8], "at N,u,v,n,scale =", g1[1:6],
    "(R/N)wU =", str(float(g1[7]))[:8])
# mutant G2: drop R B / N^2 <= 1/4, n = 2, resonant
res = grid_case(0, 1, 0, Fr(0), Fr(10 ** 6), Fr(1), 2, w=Fr(1), mutant=True)
say("G2 (mu <= 1/4 dropped, n = 2, u = 1, R = 10^6, N = 1): |S| =", str(res[0])[:8], "bound =", str(res[1])[:10],
    "FAILS" if res[0] > res[1] else "holds")

say("## worst ratios |sum| / bound (largest seen)")
for k, v in sorted(worst.items()):
    say(k, str(v[0])[:10], v[1])
say("## smallest margins bound - |sum|")
for k, v in sorted(minmargin.items()):
    say(k, str(v[0])[:14], v[1])
say("## qcot checks: q(delta/2) <= 2/(pi delta) <= 1/delta")
for delta in DELTAS:
    a = qcot(delta / 2); b = 2 / (PI * dec(delta))
    say(delta, str(a)[:12], str(b)[:12], "ok" if a <= b <= 1 / dec(delta) else "FAIL")
say("## FAILURES:", len(FAIL))
for x in FAIL[:50]: say(x)
