# Referee A, pull request 274: own checks of the first-derivative (Kuzmin-Landau) statements.
# Standard library only. Hypotheses in exact rationals (fractions.Fraction); sums in decimal arithmetic.
# Error: every e(theta) is computed from theta mod 1 (exact rational reduction) at PREC working digits by Taylor
# series on |x| <= pi; each cos/sin has absolute error below 10^-(PREC-8); a sum of at most MAX_N terms then has
# error below MAX_N*10^-(PREC-8) < 10^-50. Comparisons below use the margin TOL = 10^-40.
import sys
from decimal import Decimal as D, getcontext
from fractions import Fraction as Q
import random

PREC = 64
getcontext().prec = PREC
TOL = D(10) ** -40
MAX_N = 400          # size limit: no sequence longer than this
MAX_SEQ = 20000      # size limit: number of sequences in part A

def compute_pi():
    getcontext().prec = PREC + 10
    three = D(3)
    lasts, t, s, n, na, d, da = 0, three, 3, 1, 0, 0, 24
    while s != lasts:
        lasts = s
        n, na = n + na, na + 8
        d, da = d + da, da + 32
        t = (t * n) / d
        s += t
    getcontext().prec = PREC
    return +s

PI = compute_pi()
TWOPI = 2 * PI

def dec(fr):
    return D(fr.numerator) / D(fr.denominator)

def cos_sin(x):
    # x Decimal with |x| <= 3.2 ; Taylor series
    x2 = x * x
    c, s = D(1), x
    tc, ts = D(1), x
    k = 1
    eps = D(10) ** -(PREC + 2)
    while True:
        tc = -tc * x2 / ((2 * k - 1) * (2 * k))
        ts = -ts * x2 / ((2 * k) * (2 * k + 1))
        c += tc
        s += ts
        if abs(tc) < eps and abs(ts) < eps:
            break
        k += 1
    return c, s

def wave(theta):
    # e(theta) = exp(2 pi i theta), theta a Fraction
    r = theta - (theta.numerator // theta.denominator)    # in [0,1)
    if r > Q(1, 2):
        r -= 1
    return cos_sin(TWOPI * dec(r))

def cot_pi(x):
    # cot(pi x), x a Fraction in (0,1)
    r = x - (x.numerator // x.denominator)
    if r > Q(1, 2):
        r -= 1
    c, s = cos_sin(PI * dec(r))
    return c / s

def sin_pi(x):
    r = x - (x.numerator // x.denominator)
    if r > Q(1, 2):
        r -= 1
    return cos_sin(PI * dec(r))[1]

def cabs(z):
    return (z[0] * z[0] + z[1] * z[1]).sqrt()

def csum(zs):
    return (sum((z[0] for z in zs), D(0)), sum((z[1] for z in zs), D(0)))

def cmul(a, b):
    return (a[0] * b[0] - a[1] * b[1], a[0] * b[1] + a[1] * b[0])

def csub(a, b):
    return (a[0] - b[0], a[1] - b[1])

def cadd(a, b):
    return (a[0] + b[0], a[1] + b[1])

def qhalf(delta):
    return cot_pi(delta / 2)

def hyp_discrete(f, a, delta):
    # the hypotheses of first_difference, exactly: differences for j+1<n, monotone for j+2<n
    n = len(f)
    d = [f[j + 1] - f[j] for j in range(n - 1)]
    strip = all(a + delta <= x <= a + 1 - delta for x in d)
    up = all(d[j] <= d[j + 1] for j in range(len(d) - 1))
    down = all(d[j] >= d[j + 1] for j in range(len(d) - 1))
    return strip and (up or down) and 0 < delta <= Q(1, 2)

def telescope_residual(f, a, drop_last=False):
    # S = w0 z0 + sum_{j=0}^{n-3} (w_{j+1}-w_j) z_{j+1} - (w_{n-2}-1) z_{n-1};  w_j = (1 + i q(x_j))/2
    n = len(f)
    z = [wave(t) for t in f]
    S = csum(z)
    x = [f[j + 1] - f[j] - a for j in range(n - 1)]
    w = [(D(1) / 2, cot_pi(t) / 2) for t in x]
    rhs = cmul(w[0], z[0])
    for j in range(n - 2):
        rhs = cadd(rhs, cmul(csub(w[j + 1], w[j]), z[j + 1]))
    if not drop_last:
        rhs = csub(rhs, cmul(csub(w[n - 2], (D(1), D(0))), z[n - 1]))
    # pair identity w_j z_{j+1} = (w_j - 1) z_j
    pair = max(cabs(csub(cmul(w[j], z[j + 1]), cmul(csub(w[j], (D(1), D(0))), z[j]))) for j in range(n - 1))
    # endpoint moduli and variation
    edge0 = cabs(w[0]) - D(1) / (2 * abs(sin_pi(x[0])))
    var = sum((abs(w[j + 1][1] - w[j][1]) for j in range(n - 2)), D(0))
    var_tel = abs(w[n - 2][1] - w[0][1])
    return cabs(csub(S, rhs)), pair, abs(edge0), abs(var - var_tel)

out = []
def say(*a):
    s = " ".join(str(t) for t in a)
    out.append(s)
    print(s, flush=True)

# ---------- identities of the constant ----------
say("== constant: 2B + q(delta) = q(delta/2) <= 2/(pi delta), and >= 1")
worst_id = D(0)
for dd in [Q(1, 2), Q(1, 3), Q(1, 4), Q(2, 5), Q(1, 7), Q(1, 50), Q(1, 101), Q(1, 1000), Q(49, 100), Q(1, 10**6)]:
    B = D(1) / (2 * sin_pi(dd))
    lhs = 2 * B + cot_pi(dd)
    rhs = qhalf(dd)
    up = D(2) / (PI * dec(dd))
    worst_id = max(worst_id, abs(lhs - rhs))
    assert rhs <= up and rhs >= 1 - TOL
    say("delta", dd, "q(d/2)", str(rhs)[:22], "2/(pi d)", str(up)[:22], "slack", str(up - rhs)[:12])
say("max |2B+q(d)-q(d/2)| =", worst_id)

# ---------- part A: discrete sums ----------
say("== A: monotone sequences in one strip")
rng = random.Random(274)
deltas = [Q(1, 2), Q(1, 3), Q(1, 4), Q(1, 7), Q(1, 50), Q(1, 101)]
avals = [-2, 0, 3]
starts = [Q(0), Q(-5, 7), Q(13, 3)]
lengths = [0, 1, 2, 3, 4, 5, 10, 37, 120, 200]

def patterns(delta, a, m):
    lo, hi = a + delta, a + 1 - delta
    pats = {}
    if m == 0:
        return {"none": []}
    pats["const_lo"] = [lo] * m
    pats["const_hi"] = [hi] * m
    pats["const_mid"] = [Q(2 * a + 1, 2)] * m
    if m >= 2:
        ramp = [lo + (hi - lo) * Q(j, m - 1) for j in range(m)]
        pats["ramp_up"] = ramp
        pats["ramp_down"] = ramp[::-1]
        sq = [lo + (hi - lo) * Q(j * j, (m - 1) ** 2) for j in range(m)]
        pats["square_up"] = sq
        pats["square_down"] = sq[::-1]
        rs = sorted(lo + (hi - lo) * Q(rng.randrange(0, 10**6 + 1), 10**6) for _ in range(m))
        pats["random_up"] = rs
        pats["random_down"] = rs[::-1]
        h = m // 2
        pats["two_step"] = [lo] * h + [hi] * (m - h)
    return pats

count = 0
worst = (D(0), None)
worst_tel = D(0); worst_pair = D(0); worst_edge = D(0); worst_var = D(0)
mut_qd = 0; mut_1pd = 0
lowtol_hits = 0
for delta in deltas:
    for a in avals:
        for st in starts:
            for n in lengths:
                for name, xs in patterns(delta, a, max(n - 1, 0)).items():
                    if n == 0:
                        f = []
                    else:
                        f = [st]
                        for x in xs:
                            f.append(f[-1] + x)
                    assert len(f) == n and n <= MAX_N
                    assert hyp_discrete(f, a, delta)
                    count += 1
                    assert count <= MAX_SEQ
                    S = cabs(csum([wave(t) for t in f])) if f else D(0)
                    K = qhalf(delta)
                    assert S <= K + TOL, (delta, a, st, n, name, S, K)
                    if K - S < D(10) ** -30:
                        lowtol_hits += 1
                    r = S / K
                    if r > worst[0]:
                        worst = (r, (str(delta), a, str(st), n, name))
                    if S > cot_pi(delta) + TOL:
                        mut_qd += 1
                    if S > D(1) / (PI * dec(delta)) + TOL:
                        mut_1pd += 1
                    if n >= 2:
                        t1, t2, t3, t4 = telescope_residual(f, a)
                        worst_tel = max(worst_tel, t1); worst_pair = max(worst_pair, t2)
                        worst_edge = max(worst_edge, t3); worst_var = max(worst_var, t4)
say("sequences:", count, "all within q(delta/2) + 1e-40")
say("max |S|/q(delta/2) =", str(worst[0])[:30], "at", worst[1])
say("cases attaining q(delta/2) within 1e-30:", lowtol_hits)
say("telescope identity, max residual:", worst_tel)
say("pair identity w z_{j+1} = (w-1) z_j, max residual:", worst_pair)
say("endpoint |w_0| = 1/(2 sin pi x_0), max residual:", worst_edge)
say("variation = |q(x_last)-q(x_0)|/2 (monotone telescopes), max residual:", worst_var)
say("mutant q(delta) in place of q(delta/2): violated in", mut_qd, "sequences")
say("mutant 1/(pi delta): violated in", mut_1pd, "sequences")

# lengths 0..200 on one family, a negative translate and a starting phase
say("== A2: every length 0..200, ramp up and down, delta = 1/4 and 1/50, a = -1, start = 2/9")
w2 = D(0)
for delta in [Q(1, 4), Q(1, 50)]:
    for n in range(0, 201):
        for direction in (1, -1):
            m = max(n - 1, 0)
            lo, hi = -1 + delta, -delta
            xs = [lo + (hi - lo) * Q(j, m - 1) for j in range(m)] if m >= 2 else [lo] * m
            if direction < 0:
                xs = xs[::-1]
            f = [Q(2, 9)] if n else []
            for x in xs:
                f.append(f[-1] + x)
            f = f[:n]
            assert hyp_discrete(f, -1, delta)
            S = cabs(csum([wave(t) for t in f])) if f else D(0)
            K = qhalf(delta)
            assert S <= K + TOL
            w2 = max(w2, S / K)
            if n >= 2:
                t1 = telescope_residual(f, -1)[0]
                assert t1 < TOL
say("all 804 sequences within the bound; max ratio", str(w2)[:25])

# n = 0, 1, 2 by hand values
say("== small n: n=1 gives |S|=1 <= q(delta/2) (equality at delta=1/2):", str(qhalf(Q(1, 2)))[:25])
say("   n=2, increment 1/2, delta=1/2: |1+e(1/2)| =", cabs(csum([wave(Q(0)), wave(Q(1, 2))])))

# ---------- part B: last term dropped from the identity (mutant) ----------
f = [Q(0), Q(1, 3), Q(2, 3) + Q(1, 3)]
t1 = telescope_residual([Q(0), Q(1, 4), Q(3, 4), Q(3, 2)], 0, drop_last=True)[0]
say("== B: mutant identity without -(w_{n-2}-1) z_{n-1}: residual", str(t1)[:25], "(must be > 0)")
assert t1 > D(1) / 4

# ---------- part C: equality family ----------
say("== C: equality family, m = 1..50, delta = 1/(2m+1), 2m+1 terms")
worstC = D(0)
for m in range(1, 51):
    delta = Q(1, 2 * m + 1)
    f = [Q(0)]
    for j in range(2 * m):
        f.append(f[-1] + (delta if j < m else 1 - delta))
    assert len(f) == 2 * m + 1 and hyp_discrete(f, 0, delta)
    S = cabs(csum([wave(t) for t in f]))
    K = qhalf(delta)
    worstC = max(worstC, abs(S - K))
    assert S > cot_pi(delta) + D(1) / 10 and S > D(1) / (PI * dec(delta))
say("max | |S| - q(delta/2) | over m=1..50:", worstC)
say("m=1: |S| =", str(cabs(csum([wave(Q(0)), wave(Q(1, 3)), wave(Q(1))])))[:25], " sqrt3 =", str(D(3).sqrt())[:25])
say("mutants q(delta) and 1/(pi delta) fail on every m = 1..50 (asserted)")

# ---------- part D: the two failing families of the notes ----------
say("== D: failing families at delta = 1/4, 2m terms")
for m in [1, 2, 3, 8, 50, 128]:
    for kind in ("alternating", "increasing"):
        xs = [Q(1, 4) if (kind == "alternating" and j % 2 == 0) else Q(3, 4) for j in range(2 * m - 1)] \
            if kind == "alternating" else [Q(2 * j + 1, 4) for j in range(2 * m - 1)]
        f = [Q(0)]
        for x in xs:
            f.append(f[-1] + x)
        # exact: phases are quarter turns
        quarters = [int((t * 4) % 4) for t in f]
        assert all((t * 4).denominator == 1 for t in f)
        zr = [(1, 0), (0, 1), (-1, 0), (0, -1)]
        sx = sum(zr[qq][0] for qq in quarters); sy = sum(zr[qq][1] for qq in quarters)
        mono = all(xs[j] <= xs[j + 1] for j in range(len(xs) - 1)) or all(xs[j] >= xs[j + 1] for j in range(len(xs) - 1))
        one_strip = len({(x - Q(1, 4)).__floor__() for x in xs}) == 1 and all(Q(1, 4) <= x - x.__floor__() <= Q(3, 4) for x in xs)
        hyp = hyp_discrete(f, 0, Q(1, 4))
        say(" m", m, kind, "|S|^2 =", sx * sx + sy * sy, "(2m^2 =", 2 * m * m, ") monotone", mono,
            "dist>=1/4 from Z", all(Q(1, 4) <= x - x.__floor__() <= Q(3, 4) for x in xs), "first_difference hyp", hyp)
say(" q(1/8)^2 = 3+2sqrt2 =", str(qhalf(Q(1, 4)) ** 2)[:20])

# ---------- part E: strip crossing an integer (mutant) ----------
say("== E: monotone increments crossing an integer (strip [1/4, 7/4]): bound q(1/8) must fail")
for n in [10, 40, 160, 400]:
    m = n - 1
    xs = [Q(1, 4) + Q(3, 2) * Q(j, m - 1) for j in range(m)]
    f = [Q(0)]
    for x in xs:
        f.append(f[-1] + x)
    S = cabs(csum([wave(t) for t in f]))
    say(" n", n, "|S| =", str(S)[:12], "q(1/8) =", str(qhalf(Q(1, 4)))[:12], "fails" if S > qhalf(Q(1, 4)) else "holds")

# ---------- part F: shifted grids ----------
say("== F: shifted grids, hypotheses of shifted_grid checked exactly")

def grid_case(k, xi, N, R, u, v, n):
    ts = [(k + j + xi) / N for j in range(n)]
    if n <= 1:
        return ("vacuous", ts)
    t0, t1 = ts[0], ts[-1]
    b0, b1 = 2 * u + 6 * v * t0, 2 * u + 6 * v * t1
    if not ((b0 >= 0 and b1 >= 0) or (b0 <= 0 and b1 <= 0)):
        return ("bend changes sign", ts)
    s0, s1 = R / N * (2 * u * t0 + 3 * v * t0 * t0), R / N * (2 * u * t1 + 3 * v * t1 * t1)
    lo, hi = min(s0, s1), max(s0, s1)
    a = lo.__floor__()
    delta = min(lo - a, a + 1 - hi)
    if delta <= 0:
        return ("no strip", ts)
    delta = min(delta, Q(1, 2))
    return ("ok", ts, a, delta)

def grid_sum(R, u, v, ts):
    return cabs(csum([wave(R * (u * t * t + v * t ** 3)) for t in ts]))

cnt = {"ok": 0, "vacuous": 0, "bend changes sign": 0, "no strip": 0}
worstF = D(0); worstFq = D(0)
neg_k_ok = 0
for k in (-40, -7, 0, 13):
    for xi in (Q(0), Q(2, 3), Q(-5, 4), Q(37, 100)):
        for N in (Q(19), Q(53, 2), Q(1000, 7)):
            for R in (Q(1), Q(8), Q(53), Q(1000)):
                for u in range(-3, 4):
                    for v in range(-2, 3):
                        for n in (1, 2, 3, 7, 30):
                            res = grid_case(k, xi, N, R, u, v, n)
                            cnt[res[0]] += 1
                            if res[0] != "ok":
                                continue
                            _, ts, a, delta = res
                            # second hypothesis check of the exact derivative on a fine rational subdivision
                            for i in range(1, 8):
                                t = ts[0] + (ts[-1] - ts[0]) * Q(i, 8)
                                s = R / N * (2 * u * t + 3 * v * t * t)
                                assert a + delta <= s <= a + 1 - delta
                            S = grid_sum(R, u, v, ts)
                            assert S <= qhalf(delta) + TOL
                            assert S <= D(2) / (PI * dec(delta)) + TOL
                            worstF = max(worstF, S / (D(2) / (PI * dec(delta))))
                            worstFq = max(worstFq, S / qhalf(delta))
                            if k < 0:
                                neg_k_ok += 1
say("grid cases:", cnt, "with negative k among ok:", neg_k_ok)
say("max |S|/(2/(pi delta)) =", str(worstF)[:20], " max |S|/q(delta/2) =", str(worstFq)[:20])

# reproduce the contributed script's grid count (its parameter list, re-implemented)
c274 = 0; inc = 0; dec_ = 0
for k in (-14, -4, 1, 9):
    for xi in (Q(0), Q(2, 3)):
        for N in (Q(19), Q(53, 2)):
            for R in (1, 8, 53):
                for u in range(-2, 3):
                    for v in range(-2, 3):
                        for n in (2, 5, 9):
                            ts = [(k + j + xi) / N for j in range(n)]
                            l, r = [2 * u + 6 * v * t for t in (ts[0], ts[-1])]
                            if l * r < 0:
                                continue
                            ss = sorted(R / N * (2 * u * t + 3 * v * t * t) for t in (ts[0], ts[-1]))
                            a = ss[0].__floor__()
                            d = min(ss[0] - a, a + 1 - ss[1])
                            if d <= 0:
                                continue
                            c274 += 1
                            if l + r >= 0:
                                inc += 1
                            else:
                                dec_ += 1
say("contributed grid enumeration re-implemented: cases", c274, "increasing", inc, "decreasing", dec_)
# contributed discrete enumeration count
from itertools import combinations_with_replacement
cseq = 0
for d in (Q(1, 2), Q(1, 4), Q(1, 50)):
    for a in (-3, 0, 5):
        for st in range(3):
            alphabet = sorted({a + d, a + 1 - d, a + Q(1, 2), a + Q(1, 4) + d / 2})
            for n in range(1, 9):
                for seq in combinations_with_replacement(alphabet, n):
                    cseq += len({seq, seq[::-1]})
say("contributed discrete enumeration re-implemented: sequences", cseq)

# vertex splits: grids that straddle t0 = -u/(3v), split into the two sides
say("== F2: grids across a vertex, split at t0 = -u/(3v)")
vt = 0; vt_fail_whole = 0
worstV = D(0)
for (u, v) in [(-3, 2), (3, -2), (-6, 4), (5, -3), (-9, 5)]:
    t0 = Q(-u, 3 * v)
    for N in (Q(200), Q(1001, 3)):
        for R in (Q(7), Q(13, 2), Q(40)):
            for xi in (Q(0), Q(1, 3), Q(-7, 9)):
                k = (t0 * N).__floor__() - 12
                n = 25
                ts = [(k + j + xi) / N for j in range(n)]
                assert ts[0] < t0 < ts[-1] or t0 in ts
                for tie in ("left", "right"):
                    left = [t for t in ts if (t < t0 or (t == t0 and tie == "left"))]
                    right = [t for t in ts if t not in left]
                    tot = D(0); ok = True; bounds = D(0)
                    for side in (left, right):
                        kk = (side[0] * N - xi)
                        assert kk.denominator == 1
                        res = grid_case(int(kk), xi, N, R, u, v, len(side))
                        if res[0] == "vacuous":
                            bounds += 1
                            continue
                        if res[0] != "ok":
                            ok = False
                            break
                        _, tsd, a, delta = res
                        assert tsd == side
                        S = grid_sum(R, u, v, side)
                        assert S <= D(2) / (PI * dec(delta)) + TOL
                        bounds += D(2) / (PI * dec(delta))
                    if ok:
                        vt += 1
                        whole = grid_sum(R, u, v, ts)
                        assert whole <= bounds + TOL
                        worstV = max(worstV, whole / bounds)
                    whole_case = grid_case(k, xi, N, R, u, v, n)
                    if whole_case[0] == "bend changes sign":
                        vt_fail_whole += 1
say("vertex splits with both sides admissible:", vt, " (unsplit grid excluded by the sign hypothesis in", vt_fail_whole, "of 180)")
say("max |S_whole| / (sum of the side bounds) =", str(worstV)[:20])

# ---------- mutant: strip on the derivative in t rather than in the index ----------
say("== G: mutant: strip on F'(t) (in t) instead of (R/N)F'(t) (in the index)")
R, u, v, N = Q(1), 1, 0, Q(1000)
ts = [(j + Q(0)) / N for j in range(500)]  # t in [0, 0.5): F'(t) = 2t in [0,1) -- choose window where F'(t) in [1/4,3/4]
ts = [t for t in ts if Q(1, 8) <= t <= Q(3, 8)]
Fp = [2 * u * t for t in ts]
assert all(Q(1, 4) <= s <= Q(3, 4) for s in Fp)
S = grid_sum(R, u, v, ts)
say(" n =", len(ts), "F'(t) in [1/4,3/4], |S| =", str(S)[:12], " vs 2/(pi/4) =", str(D(8) / PI)[:8],
    "fails" if S > D(8) / PI else "holds")

say("DONE")
with open("kl_check.out", "w") as fh:
    fh.write("\n".join(out) + "\n")
